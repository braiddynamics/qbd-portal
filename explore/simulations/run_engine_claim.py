#!/usr/bin/env python3
"""Tick parity of the paper engines, then the unstopped multi-seed bulk run.

Uses code/model and the paper C++ tick. Does not modify either source.
"""
from __future__ import annotations

import argparse
import math
import os
import random
import subprocess
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
CODE_ROOT = os.path.abspath(os.path.join(HERE, "..", "..", "code"))
EXPLORE_OUT = os.path.abspath(os.path.join(HERE, "..", "outputs"))
CPP_SRC = os.path.join(HERE, "engine_claim.cpp")
CPP_EXE = os.path.join(HERE, "build", "engine_claim.exe")
if CODE_ROOT not in sys.path:
    sys.path.insert(0, CODE_ROOT)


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
    paper = os.path.join(CODE_ROOT, "cpp", "vacuum_phase_engine.cpp")
    newest = max(os.path.getmtime(CPP_SRC), os.path.getmtime(paper))
    if os.path.exists(CPP_EXE) and os.path.getmtime(CPP_EXE) >= newest:
        return CPP_EXE
    cmd = ["g++", "-O3", "-std=c++20", "-pthread", CPP_SRC, "-o", CPP_EXE]
    print("Compiling engine claim harness (paper sources are not edited)", flush=True)
    print(" ", " ".join(cmd), flush=True)
    subprocess.check_call(cmd)
    return CPP_EXE


def edges_of(G):
    return sorted((u, v, data.get("H", 0)) for u, v, data in G.edges(data=True))


def cycle_keys(G):
    from model.utils import find_all_3_cycles
    keys = []
    for cycle in find_all_3_cycles(G):
        keys.append(tuple(sorted(tuple(edge) for edge in cycle)))
    return set(keys)


def cpp_cycle_key(u, v, w):
    return tuple(sorted(((u, v), (v, w), (w, u))))


def render(label: str, done: int, total: int, started: float, tty: bool, last_len: list) -> None:
    elapsed = time.perf_counter() - started
    eta = elapsed * (total - done) / done if done else -1.0
    pct = int(100 * done / total) if total else 100
    line = f"{label} {done:3d}/{total:<3d} {bar(pct)} {pct:3d}%  el {format_hms(elapsed)}  eta {format_hms(eta)}"
    if len(line) < last_len[0]:
        line = line + " " * (last_len[0] - len(line))
    last_len[0] = len(line.rstrip())
    if tty:
        sys.stdout.write("\r" + line)
        sys.stdout.flush()
    else:
        print(line, flush=True)


def run_parity(exe: str, args, dump_path: str) -> int:
    from model.dynamics import (
        _calculate_add_proposals,
        _calculate_del_proposals,
        apply_filtered_proposals,
        build_stress_map,
        compute_add_rates,
    )
    from model.graph_setup import generate_zpi_vacuum, inject_energic_event
    from model.observables import get_n3_count

    cmd = [
        exe, "--parity",
        "--nodes", str(args.parity_nodes),
        "--steps", str(args.parity_steps),
        "--seed", str(args.seed),
        "--mu", str(args.mu),
        "--lambda", str(args.lambda_),
        "--out", dump_path,
    ]
    print("C++ paper tick trajectory:", " ".join(cmd), flush=True)
    subprocess.check_call(cmd)

    lines = open(dump_path, encoding="utf-8").read().splitlines()
    cursor = 0

    def take():
        nonlocal cursor
        line = lines[cursor]
        cursor += 1
        return line

    mismatch = int(take().split()[1])
    take()  # N
    n_edges = int(take().split()[1])
    cpp_edges = [tuple(int(x) for x in take().split()) for _ in range(n_edges)]
    n_cycles = int(take().split()[1])
    cpp_cycles = set()
    for _ in range(n_cycles):
        u, v, w = (int(x) for x in take().split())
        cpp_cycles.add(cpp_cycle_key(u, v, w))
    n_sites = int(take().split()[1])
    cpp_sites = set()
    for _ in range(n_sites):
        u, v, h, _nv, _nw, _nu = (int(x) for x in take().split())
        cpp_sites.add((u, v, h))
    n_ticks = int(take().split()[1])
    cpp_ticks = []
    for _ in range(n_ticks):
        _tag, _step, n3, n_e = take().split()
        tick_edges = [tuple(int(x) for x in take().split()) for _ in range(int(n_e))]
        cpp_ticks.append((int(n3), tick_edges))

    G, levels = generate_zpi_vacuum(args.parity_nodes)
    G = inject_energic_event(G, levels)
    py_edges = edges_of(G)
    py_cycles = cycle_keys(G)
    py_sites = set()
    for (u, v), _rate in compute_add_rates(G, math.log(2.0), args.mu, {}).items():
        h_new = 1 + max((data.get("H", 0) for _, _, data in G.in_edges(u, data=True)), default=0)
        py_sites.add((u, v, h_new))

    print()
    print(f"Initial edges match: {py_edges == cpp_edges}  python {len(py_edges)}  cpp {len(cpp_edges)}")
    print(f"Cycle sets match:    {py_cycles == cpp_cycles}  python {len(py_cycles)}  cpp {len(cpp_cycles)}")
    print(f"Legal sites match:   {py_sites == cpp_sites}  python {len(py_sites)}  cpp {len(cpp_sites)}")
    print(f"Instrumented twin vs paper tick mismatch step: {mismatch} (0 means match)")

    random.seed(args.seed)
    tty = sys.stdout.isatty()
    started = time.perf_counter()
    last_len = [0]
    first_diff = None
    py_history = []
    for step in range(1, args.parity_steps + 1):
        cycles, stress = build_stress_map(G)
        adds = _calculate_add_proposals(G, math.log(2.0), args.mu, stress)
        dels = _calculate_del_proposals(G, math.log(2.0), args.mu, args.lambda_, cycles, stress)
        apply_filtered_proposals(G, adds, dels)
        snapshot = edges_of(G)
        py_history.append((get_n3_count(G), snapshot))
        if first_diff is None and py_history[-1] != cpp_ticks[step - 1]:
            first_diff = step
        render("parity", step, args.parity_steps, started, tty, last_len)
    if tty:
        print()

    structure_ok = py_edges == cpp_edges and py_cycles == cpp_cycles and py_sites == cpp_sites and mismatch == 0
    ticks_ok = first_diff is None
    print(f"Tick histories match: {ticks_ok}" + ("" if ticks_ok else f"  first difference at tick {first_diff}"))
    if not ticks_ok:
        py_n3, py_e = py_history[first_diff - 1]
        cpp_n3, cpp_e = cpp_ticks[first_diff - 1]
        print(f"  python N3={py_n3} edges={len(py_e)}   cpp N3={cpp_n3} edges={len(cpp_e)}")
        print("  Same integer seed does not mean the same uniforms: Python random is MT19937,")
        print("  the paper engine draws mt19937_64, and deletion order follows each engine's cycle scan.")
    if structure_ok and ticks_ok:
        print("[PASS] engines agree on the graph, the legal moves, and this trajectory")
        return 0
    if structure_ok:
        print("[STRUCTURE PASS] move sets agree. Trajectories do not. Bulk run stays on the C++ tick.")
        return 0
    print("[FAIL] the engines disagree on the initial graph or the legal-move set")
    return 2


def main() -> int:
    parser = argparse.ArgumentParser(description="Engine parity, then unstopped multi-seed bulk evolution")
    parser.add_argument("--seed", type=int, default=7)
    parser.add_argument("--mu", type=float, default=0.3989422804014327)
    parser.add_argument("--lambda", dest="lambda_", type=float, default=1.718281828459045)
    parser.add_argument("--parity-nodes", type=int, default=24)
    parser.add_argument("--parity-steps", type=int, default=10)
    parser.add_argument("--sizes", type=str, default="80,160")
    parser.add_argument("--runs", type=int, default=8)
    parser.add_argument("--steps", type=int, default=800)
    parser.add_argument("--rho-above", type=float, default=0.16)
    parser.add_argument("--rho-below", type=float, default=0.08)
    parser.add_argument("--threads", type=int, default=max(1, (os.cpu_count() or 2) - 1))
    parser.add_argument("--outdir", type=str, default=EXPLORE_OUT)
    parser.add_argument("--skip-bulk", action="store_true")
    args = parser.parse_args()

    os.makedirs(args.outdir, exist_ok=True)
    exe = compile_cpp()
    dump_path = os.path.join(args.outdir, "parity_cpp_dump.txt")
    status = run_parity(exe, args, dump_path)
    if status != 0 or args.skip_bulk:
        return status

    stamp = time.strftime("%Y%m%d-%H%M%S")
    traj = os.path.join(args.outdir, f"bulk_traj_{stamp}.csv")
    flux = os.path.join(args.outdir, f"bulk_flux_{stamp}.csv")
    cmd = [
        exe, "--bulk",
        "--sizes", args.sizes,
        "--runs", str(args.runs),
        "--steps", str(args.steps),
        "--rho-above", str(args.rho_above),
        "--rho-below", str(args.rho_below),
        "--seed", str(args.seed),
        "--threads", str(args.threads),
        "--mu", f"{args.mu:.16g}",
        "--lambda", f"{args.lambda_:.16g}",
        "--traj", traj,
        "--flux", flux,
    ]
    print()
    print("Launching bulk run", flush=True)
    print(" ", " ".join(cmd), flush=True)
    return subprocess.call(cmd)


if __name__ == "__main__":
    raise SystemExit(main())
