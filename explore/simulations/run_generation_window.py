#!/usr/bin/env python3
"""Detection window for three generations, as stated in section 9.3.5.

The benchmark assigns equal formation prefactors and equal cost spacing alpha.
Relative weights are P_n / P_1 = exp(-(n - 1) * mu * alpha). Detection keeps a
generation when that ratio is at least epsilon. The proof's cutoff for accepting
the first three and rejecting every later candidate is

    exp(-3 * mu * alpha) < epsilon <= exp(-2 * mu * alpha).

This script reprints the stated point (mu = 0.40, alpha = 1) and scans mu.
It does not modify the monograph or the graph engine.
"""
from __future__ import annotations

import argparse
import csv
import math
import os
import sys
import time


def ratio(n: int, mu: float, alpha: float) -> float:
    """P_n / P_1 for equal prefactors and spacing alpha."""
    return math.exp(-(n - 1) * mu * alpha)


def window_bounds(mu: float, alpha: float) -> tuple[float, float]:
    """Exclusive floor (fourth generation) and inclusive ceiling (third)."""
    return ratio(4, mu, alpha), ratio(3, mu, alpha)


def selects_exactly_three(mu: float, alpha: float, epsilon: float, n_max: int = 8) -> bool:
    floor, ceiling = window_bounds(mu, alpha)
    if not (floor < epsilon <= ceiling):
        return False
    for n in range(1, 4):
        if ratio(n, mu, alpha) < epsilon:
            return False
    for n in range(4, n_max + 1):
        if ratio(n, mu, alpha) >= epsilon:
            return False
    return True


def parse_floats(spec: str) -> list[float]:
    return [float(part) for part in spec.split(",") if part.strip()]


def mu_grid(mu_min: float, mu_max: float, step: float) -> list[float]:
    if step <= 0 or mu_max < mu_min:
        raise SystemExit("mu scan needs mu_max >= mu_min and step > 0")
    values = []
    cursor = mu_min
    # Inclusive end, with a small pad so 0.60 is not dropped by binary drift.
    while cursor <= mu_max + step * 0.5:
        values.append(round(cursor, 10))
        cursor += step
    return values


def fixed_epsilon_interval(epsilon: float, alpha: float) -> tuple[float, float]:
    """Friction values on which this epsilon keeps exactly three generations.

    exp(-3 mu alpha) < epsilon <= exp(-2 mu alpha)
    is equivalent to -ln(epsilon) / (3 alpha) < mu <= -ln(epsilon) / (2 alpha)
    when 0 < epsilon < 1 and alpha > 0.
    """
    if not (0.0 < epsilon < 1.0) or alpha <= 0.0:
        raise SystemExit("fixed-epsilon interval needs 0 < epsilon < 1 and alpha > 0")
    log_eps = -math.log(epsilon)
    return log_eps / (3.0 * alpha), log_eps / (2.0 * alpha)


def main() -> int:
    parser = argparse.ArgumentParser(description="Section 9.3.5 three-generation detection window")
    parser.add_argument("--mu", type=float, default=0.40, help="Benchmark friction")
    parser.add_argument("--alpha", type=float, default=1.0, help="Cost spacing used in the proof")
    parser.add_argument("--mu-min", type=float, default=0.20)
    parser.add_argument("--mu-max", type=float, default=0.65)
    parser.add_argument("--mu-step", type=float, default=0.025)
    parser.add_argument("--generations", type=int, default=8, help="Highest candidate checked past the fourth")
    parser.add_argument("--outdir", type=str, default=os.path.join(os.path.dirname(__file__), "..", "outputs"))
    args = parser.parse_args()

    if args.alpha <= 0 or args.mu <= 0 or args.generations < 4:
        print("alpha and mu must be positive, and at least four generations are required.", file=sys.stderr)
        return 1

    started = time.perf_counter()
    mus = mu_grid(args.mu_min, args.mu_max, args.mu_step)
    if args.mu not in mus:
        mus.append(args.mu)
        mus.sort()

    print("=" * 78)
    print("Section 9.3.5 detection window")
    print("Equal prefactors, cost spacing alpha, weights exp(-(n-1)*mu*alpha)")
    print("-" * 78)
    print(f"  benchmark mu = {args.mu:.2f}    alpha = {args.alpha:.4g}")
    print(f"  scan mu in [{args.mu_min:.2f}, {args.mu_max:.2f}] step {args.mu_step:.3f}   ({len(mus)} points)")
    print(f"  candidates checked: generations 1..{args.generations}")
    print("=" * 78, flush=True)

    proof_p3 = math.exp(-0.80)
    proof_p4 = math.exp(-1.20)
    bench_p3 = ratio(3, args.mu, args.alpha)
    bench_p4 = ratio(4, args.mu, args.alpha)
    bench_floor, bench_ceiling = window_bounds(args.mu, args.alpha)
    # Probe just inside the window, and one step outside each end.
    inside = (bench_floor + bench_ceiling) / 2.0
    below = math.nextafter(bench_floor, 0.0)
    above = math.nextafter(bench_ceiling, 2.0)

    print()
    print("Benchmark point stated in section 9.3.5 (mu=0.40, alpha=1)")
    print(f"  P3/P1 = exp(-0.80) = {bench_p3:.6f}    section prints 0.4493")
    print(f"  P4/P1 = exp(-1.20) = {bench_p4:.6f}    section prints 0.3010")
    print(f"  window: {bench_floor:.6f} < epsilon <= {bench_ceiling:.6f}")
    print(f"  width:  {bench_ceiling - bench_floor:.6f}")
    print(f"  epsilon at mid-window ({inside:.6f}) keeps generations 1-3 and drops 4..{args.generations}: "
          f"{selects_exactly_three(args.mu, args.alpha, inside, args.generations)}")
    print(f"  epsilon just below the floor accepts the fourth: "
          f"{ratio(4, args.mu, args.alpha) >= below}")
    print(f"  epsilon just above the ceiling rejects the third: "
          f"{ratio(3, args.mu, args.alpha) < above}")
    print(flush=True)

    mu_lo, mu_hi = fixed_epsilon_interval(inside, args.alpha)
    print(f"One threshold, the mid-window value {inside:.6f} from mu={args.mu:.2f},")
    print(f"keeps exactly three generations for mu in ({mu_lo:.4f}, {mu_hi:.4f}].")
    print(flush=True)

    rows = []
    print()
    print(f"{'mu':>8}  {'P2/P1':>8}  {'P3/P1':>8}  {'P4/P1':>8}  {'eps low':>8}  {'eps high':>8}  {'width':>8}  three-only")
    print("-" * 78)
    for index, mu in enumerate(mus, start=1):
        floor, ceiling = window_bounds(mu, args.alpha)
        probe = (floor + ceiling) / 2.0
        holds = selects_exactly_three(mu, args.alpha, probe, args.generations)
        row = {
            "mu": mu,
            "alpha": args.alpha,
            "P2_over_P1": ratio(2, mu, args.alpha),
            "P3_over_P1": ratio(3, mu, args.alpha),
            "P4_over_P1": ratio(4, mu, args.alpha),
            "P5_over_P1": ratio(5, mu, args.alpha),
            "epsilon_low_exclusive": floor,
            "epsilon_high_inclusive": ceiling,
            "width": ceiling - floor,
            "probe_epsilon": probe,
            "exactly_three": holds,
        }
        rows.append(row)
        print(
            f"{mu:8.3f}  {row['P2_over_P1']:8.4f}  {row['P3_over_P1']:8.4f}  {row['P4_over_P1']:8.4f}  "
            f"{floor:8.4f}  {ceiling:8.4f}  {row['width']:8.4f}  {'yes' if holds else 'no'}",
            flush=True,
        )
        if index == 1 or index == len(mus) or abs(mu - args.mu) < 1e-12:
            elapsed = time.perf_counter() - started
            print(f"  ... {index}/{len(mus)} points   elapsed {elapsed:.3f}s", flush=True)

    open_rows = [row for row in rows if row["exactly_three"]]
    elapsed = time.perf_counter() - started
    print("-" * 78)
    print(f"Points with a non-empty three-generation window: {len(open_rows)}/{len(rows)}")
    print(f"Elapsed {elapsed:.3f}s")

    benchmark_ok = (
        abs(bench_p3 - proof_p3) < 1e-12
        and abs(bench_p4 - proof_p4) < 1e-12
        and abs(args.mu - 0.40) < 1e-12
        and abs(args.alpha - 1.0) < 1e-12
        and abs(bench_p3 - 0.4493) < 5e-4
        and abs(bench_p4 - 0.3010) < 5e-4
        and selects_exactly_three(args.mu, args.alpha, inside, args.generations)
        and ratio(4, args.mu, args.alpha) >= below
        and ratio(3, args.mu, args.alpha) < above
        and len(open_rows) == len(rows)
    )
    print(f"[{'PASS' if benchmark_ok else 'FAIL'}] section 9.3.5 benchmark digits and window")

    outdir = os.path.abspath(args.outdir)
    os.makedirs(outdir, exist_ok=True)
    stamp = time.strftime("%Y%m%d-%H%M%S")
    csv_path = os.path.join(outdir, f"generation_window_{stamp}.csv")
    with open(csv_path, "w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=list(rows[0].keys()))
        writer.writeheader()
        writer.writerows(rows)
    print(f"CSV: {csv_path}")
    print("=" * 78)
    return 0 if benchmark_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
