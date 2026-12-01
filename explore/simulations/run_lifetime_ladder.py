#!/usr/bin/env python3
"""Geometric-phase lifetime ladder.

This runner does not modify the paper engine or the shared model.

  cpp     compiles simulations/lifetime_ladder.cpp (a separate copy of the
          rewrite rule) and runs the size ladder. Progress and ETA are drawn
          by that program on this console.
  python  imports code/model read-only and runs a smaller ladder with the
          same console progress. The two engines do not share an RNG, so
          this is a statistical cross-check, not a tick-for-tick lock.
"""
from __future__ import annotations

import argparse
import math
import os
import random
import statistics
import subprocess
import sys
import threading
import time
from multiprocessing import Pool, Value
from typing import Dict, List, Optional, Sequence, Tuple

HERE = os.path.dirname(os.path.abspath(__file__))
CODE_ROOT = os.path.abspath(os.path.join(HERE, "..", "..", "code"))
EXPLORE_OUT = os.path.abspath(os.path.join(HERE, "..", "outputs"))
CPP_SRC = os.path.join(HERE, "lifetime_ladder.cpp")
CPP_EXE = os.path.join(HERE, "build", "lifetime_ladder.exe")
if CODE_ROOT not in sys.path:
    sys.path.insert(0, CODE_ROOT)

TICKS = None  # set in worker processes


def format_hms(seconds: float) -> str:
    if seconds < 0 or math.isnan(seconds) or math.isinf(seconds):
        return "--:--:--"
    s = int(seconds + 0.5)
    return f"{s // 3600:02d}:{(s % 3600) // 60:02d}:{s % 60:02d}"


def bar(pct: int, width: int = 18) -> str:
    pct = max(0, min(100, pct))
    filled = pct * width // 100
    chars = []
    for i in range(width):
        if filled >= width or i < filled:
            chars.append("=")
        elif i == filled:
            chars.append(">")
        else:
            chars.append(" ")
    return "[" + "".join(chars) + "]"


def compile_cpp() -> str:
    os.makedirs(os.path.dirname(CPP_EXE), exist_ok=True)
    if os.path.exists(CPP_EXE) and os.path.getmtime(CPP_EXE) >= os.path.getmtime(CPP_SRC):
        return CPP_EXE
    cmd = ["g++", "-O3", "-std=c++20", "-pthread", CPP_SRC, "-o", CPP_EXE]
    print("Compiling lifetime ladder (paper engine is not touched)")
    print(" ", " ".join(cmd), flush=True)
    subprocess.check_call(cmd)
    return CPP_EXE


def run_cpp(args: argparse.Namespace, traj_csv: str, summary_csv: str) -> int:
    exe = compile_cpp()
    cmd = [
        exe,
        "--lifetime",
        "--sizes", args.sizes,
        "--runs", str(args.runs),
        "--steps", str(args.steps),
        "--mu", str(args.mu),
        "--lambda", str(args.lambda_),
        "--seed", str(args.seed),
        "--threads", str(args.threads),
        "--quiet-ticks", str(args.quiet_ticks),
        "--horizons", args.horizons,
        "--csv", traj_csv,
        "--summary", summary_csv,
    ]
    print("Launching", " ".join(cmd), flush=True)
    # Inherit the console so the C++ carriage-return progress stays visible.
    return subprocess.call(cmd)


def _init_worker(tick_counter) -> None:
    global TICKS
    TICKS = tick_counter


def _evolve_sampled(G, config: dict, horizons: Sequence[int]) -> Tuple[int, int, bool, Dict[int, int]]:
    from model.dynamics import (
        _calculate_add_proposals,
        _calculate_del_proposals,
        apply_filtered_proposals,
        build_stress_map,
    )
    from model.observables import get_n3_count

    T = config.get("T_VACUUM", math.log(2.0))
    mu = config["MU"]
    lam = config["LAMBDA"]
    max_steps = config["SIMULATION_STEPS"]
    horizon_set = set(horizons)
    n3_at: Dict[int, Optional[int]] = {h: None for h in horizons}
    local_ticks = 0

    def bump() -> None:
        nonlocal local_ticks
        local_ticks += 1
        if local_ticks % 20 == 0 and TICKS is not None:
            with TICKS.get_lock():
                TICKS.value += 20

    for step in range(max_steps):
        tick = step + 1
        all_cycles, stress_map = build_stress_map(G)
        proposals_add = _calculate_add_proposals(G, T, mu, stress_map)
        proposals_del = _calculate_del_proposals(G, T, mu, lam, all_cycles, stress_map)
        changed = apply_filtered_proposals(G, proposals_add, proposals_del)
        bump()
        if tick in horizon_set:
            n3_at[tick] = get_n3_count(G)
        if not changed:
            final = get_n3_count(G)
            for h in horizons:
                if n3_at[h] is None:
                    n3_at[h] = final
            if TICKS is not None and local_ticks % 20:
                with TICKS.get_lock():
                    TICKS.value += local_ticks % 20
            return final, tick, True, {h: int(n3_at[h] or 0) for h in horizons}

    final = get_n3_count(G)
    for h in horizons:
        if n3_at[h] is None:
            n3_at[h] = final
    if TICKS is not None and local_ticks % 20:
        with TICKS.get_lock():
            TICKS.value += local_ticks % 20
    return final, max_steps, False, {h: int(n3_at[h] or 0) for h in horizons}


def _python_worker(task: tuple) -> dict:
    seed, n_nodes, steps, mu, lam, horizons = task
    random.seed(seed)
    from model.graph_setup import generate_zpi_vacuum, inject_energic_event

    G, levels = generate_zpi_vacuum(n_nodes)
    G = inject_energic_event(G, levels)
    config = {"T_VACUUM": math.log(2.0), "MU": mu, "LAMBDA": lam, "SIMULATION_STEPS": steps}
    n3, taken, halted, n3_at = _evolve_sampled(G, config, horizons)
    if n3 <= 0:
        kind = "extinct"
    elif halted:
        kind = "frozen"
    else:
        kind = "censored"
    return {
        "N": n_nodes,
        "seed": seed,
        "n3_final": n3,
        "steps": taken,
        "rho3": n3 / n_nodes,
        "exit": kind,
        "n3_at": n3_at,
    }


def _write_python_outputs(rows: List[dict], horizons: Sequence[int], traj_csv: str, summary_csv: str, sizes: Sequence[int]) -> None:
    import csv

    horizon_fields = [f"n3_after_t{h}" for h in horizons]
    with open(traj_csv, "w", newline="", encoding="utf-8") as f:
        fields = ["N", "seed", "n3_final", "steps", "rho3", "exit"] + horizon_fields
        w = csv.DictWriter(f, fieldnames=fields)
        w.writeheader()
        for row in rows:
            flat = {k: row[k] for k in ("N", "seed", "n3_final", "steps", "rho3", "exit")}
            for h in horizons:
                flat[f"n3_after_t{h}"] = row["n3_at"].get(h, "")
            w.writerow(flat)

    with open(summary_csv, "w", newline="", encoding="utf-8") as f:
        fields = [
            "N", "runs", "extinct", "frozen", "censored",
            "median_steps_extinct", "mean_steps_extinct",
            "mean_rho_qsd", "mean_n3_qsd", "fano_n3",
        ] + [f"S_t{h}" for h in horizons]
        w = csv.DictWriter(f, fieldnames=fields)
        w.writeheader()
        by_n: Dict[int, List[dict]] = {n: [] for n in sizes}
        for row in rows:
            by_n[row["N"]].append(row)
        prev_tau = None
        prev_n = None
        prev_rho = None
        print("-" * 78)
        print("Lifetime ratios (median extinction tick). Growth with N is a metastable well.")
        for n in sizes:
            group = by_n[n]
            extinct_steps = [r["steps"] for r in group if r["exit"] == "extinct"]
            qsd = [r for r in group if r["exit"] != "extinct"]
            n3_vals = [r["n3_final"] for r in group]
            mean_n3 = statistics.fmean(n3_vals) if n3_vals else 0.0
            var = statistics.pvariance(n3_vals) if len(n3_vals) > 1 else 0.0
            # sample variance
            if len(n3_vals) > 1:
                var = statistics.variance(n3_vals)
            summary = {
                "N": n,
                "runs": len(group),
                "extinct": sum(r["exit"] == "extinct" for r in group),
                "frozen": sum(r["exit"] == "frozen" for r in group),
                "censored": sum(r["exit"] == "censored" for r in group),
                "median_steps_extinct": statistics.median(extinct_steps) if extinct_steps else 0.0,
                "mean_steps_extinct": statistics.fmean(extinct_steps) if extinct_steps else 0.0,
                "mean_rho_qsd": statistics.fmean(r["rho3"] for r in qsd) if qsd else 0.0,
                "mean_n3_qsd": statistics.fmean(r["n3_final"] for r in qsd) if qsd else 0.0,
                "fano_n3": (var / mean_n3) if mean_n3 else 0.0,
            }
            for h in horizons:
                alive = sum(1 for r in group if r["n3_at"].get(h, 0) > 0)
                summary[f"S_t{h}"] = alive / len(group) if group else 0.0
            w.writerow(summary)
            tau = summary["median_steps_extinct"]
            rho = summary["mean_rho_qsd"]
            if prev_tau is not None:
                if prev_tau > 0 and summary["extinct"] and extinct_steps:
                    ratio = tau / prev_tau
                    ratio_txt = f"tau ratio {ratio:.2f}"
                else:
                    ratio_txt = "tau ratio unavailable (a size has no extinctions)"
                print(f"  N={n} / N={prev_n}  {ratio_txt}    rho_QSD {prev_rho:.4f} -> {rho:.4f}")
            prev_tau, prev_n, prev_rho = tau, n, rho
        print("=" * 78)


def run_python(args: argparse.Namespace, traj_csv: str, summary_csv: str) -> int:
    sizes = [int(x) for x in args.sizes.split(",") if x.strip()]
    horizons = [int(x) for x in args.horizons.split(",") if x.strip()]
    horizons = sorted({h for h in horizons if 1 <= h <= args.steps})
    if not horizons or horizons[-1] != args.steps:
        horizons.append(args.steps)

    print("=" * 78)
    print("QBD geometric-phase lifetime ladder (Python model, import only)")
    print("code/model and code/cpp/vacuum_phase_engine.cpp are not modified.")
    print("Python RNG is not the C++ mt19937_64 stream.")
    print("-" * 78)
    print(f"  sizes: {sizes}")
    print(f"  runs/size: {args.runs}  max ticks: {args.steps}  workers: {args.threads}")
    print(f"  mu: {args.mu}  lambda: {args.lambda_}  seed: {args.seed}")
    print(f"  horizons: {horizons}")
    print(f"  trajectories: {traj_csv}")
    print(f"  summary:      {summary_csv}")
    print("=" * 78, flush=True)

    tick_counter = Value("q", 0)
    rows: List[dict] = []
    live = {
        "size_index": 1,
        "n": sizes[0],
        "done": 0,
        "extinct": 0,
        "frozen": 0,
        "censored": 0,
        "size_started": time.perf_counter(),
        "future": sizes[1:],
    }
    state_lock = threading.Lock()
    stop = threading.Event()
    wall_start = time.perf_counter()
    tty = sys.stdout.isatty()
    last_len = {"n": 0}
    completed_sec: List[Tuple[int, float]] = []

    def scale_exponent() -> float:
        if len(completed_sec) < 2:
            return 1.5
        n0, s0 = completed_sec[-2]
        n1, s1 = completed_sec[-1]
        if s0 <= 0 or n1 <= n0:
            return 1.5
        alpha = math.log(s1 / s0) / math.log(n1 / n0)
        return min(3.5, max(0.5, alpha))

    def render() -> None:
        with state_lock:
            finished = live["done"]
            ext = live["extinct"]
            frz = live["frozen"]
            cen = live["censored"]
            size_index = live["size_index"]
            n_cur = live["n"]
            size_started = live["size_started"]
            future = list(live["future"])
        now = time.perf_counter()
        elapsed = now - wall_start
        per = args.runs
        pct = int(100 * finished / per) if per else 100
        eta = -1.0
        if finished >= 1:
            sec_per = (now - size_started) / finished
            remain = max(0, per - finished) * sec_per
            alpha = scale_exponent()
            for n_fut in future:
                scale = (n_fut / n_cur) ** alpha if n_cur else 1.0
                remain += per * sec_per * scale
            eta = remain
        ticks = tick_counter.value
        rate = ticks / elapsed if elapsed > 0.05 else 0.0
        line = (
            f"{size_index}/{len(sizes)} N={n_cur:<4d} {finished:3d}/{per:<3d} {bar(pct)} {pct:3d}%  "
            f"el {format_hms(elapsed)}  eta {format_hms(eta)}  {rate:6.0f} tick/s  "
            f"ext {ext} frz {frz} cen {cen}"
        )
        pad = last_len["n"]
        if len(line) < pad:
            line = line + (" " * (pad - len(line)))
        last_len["n"] = len(line.rstrip())
        if tty:
            sys.stdout.write("\r" + line)
            sys.stdout.flush()
        else:
            print(line, flush=True)

    def heartbeat() -> None:
        while not stop.wait(0.25):
            render()

    thread = threading.Thread(target=heartbeat, daemon=True)
    thread.start()
    try:
        with Pool(processes=max(1, args.threads), initializer=_init_worker, initargs=(tick_counter,)) as pool:
            for si, n_nodes in enumerate(sizes):
                tasks = [
                    (args.seed + si * 1000003 + i, n_nodes, args.steps, args.mu, args.lambda_, tuple(horizons))
                    for i in range(args.runs)
                ]
                with state_lock:
                    live["size_index"] = si + 1
                    live["n"] = n_nodes
                    live["done"] = 0
                    live["extinct"] = 0
                    live["frozen"] = 0
                    live["censored"] = 0
                    live["size_started"] = time.perf_counter()
                    live["future"] = sizes[si + 1:]
                size_rows = []
                for row in pool.imap_unordered(_python_worker, tasks):
                    size_rows.append(row)
                    with state_lock:
                        live["done"] += 1
                        live[row["exit"]] += 1
                rows.extend(size_rows)
                elapsed_size = time.perf_counter() - live["size_started"]
                completed_sec.append((n_nodes, elapsed_size / max(1, args.runs)))
                render()
                if tty:
                    print(flush=True)
    finally:
        stop.set()
        thread.join(timeout=1.0)
    rows.sort(key=lambda r: (r["N"], r["seed"]))
    _write_python_outputs(rows, horizons, traj_csv, summary_csv, sizes)
    print(f"trajectories: {traj_csv}")
    print(f"summary:      {summary_csv}")
    return 0


def main() -> int:
    p = argparse.ArgumentParser(description="Geometric-phase lifetime ladder (new harness only)")
    p.add_argument("--engine", choices=("cpp", "python"), default="cpp")
    p.add_argument("--sizes", type=str, default=None, help="Comma-separated N. Default depends on engine.")
    p.add_argument("--runs", type=int, default=None)
    p.add_argument("--steps", type=int, default=None)
    p.add_argument("--mu", type=float, default=0.3989422804014327)
    p.add_argument("--lambda", dest="lambda_", type=float, default=1.718281828459045)
    p.add_argument("--seed", type=int, default=0)
    p.add_argument("--threads", type=int, default=max(1, os.cpu_count() or 1))
    p.add_argument("--quiet-ticks", type=int, default=1)
    p.add_argument("--horizons", type=str, default="25,50,100,200,400,800,1500")
    p.add_argument("--outdir", type=str, default=EXPLORE_OUT)
    args = p.parse_args()

    if args.engine == "cpp":
        if args.sizes is None:
            args.sizes = "40,80,160,320,640"
        if args.runs is None:
            args.runs = 32
        if args.steps is None:
            args.steps = 1500
    else:
        if args.sizes is None:
            args.sizes = "24,40"
        if args.runs is None:
            args.runs = 8
        if args.steps is None:
            args.steps = 250

    os.makedirs(args.outdir, exist_ok=True)
    stamp = time.strftime("%Y%m%d-%H%M%S")
    traj_csv = os.path.join(args.outdir, f"lifetime_traj_{args.engine}_{stamp}.csv")
    summary_csv = os.path.join(args.outdir, f"lifetime_summary_{args.engine}_{stamp}.csv")

    if args.engine == "cpp":
        return run_cpp(args, traj_csv, summary_csv)
    return run_python(args, traj_csv, summary_csv)


if __name__ == "__main__":
    raise SystemExit(main())
