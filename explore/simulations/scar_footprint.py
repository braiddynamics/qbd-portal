"""Curvature post-pass on frozen scars dumped by scar_geometry.cpp.

Causal Ollivier-Ricci uses the lazy measure of monograph 11.2 (alpha = beta = 1/3)
and the exact 1-Wasserstein distance on the undirected shortest-path metric.
Forman-Ricci is the unit-weight edge formula 4 - deg(u) - deg(v), plus the
triangle-augmented form 4 - deg(u) - deg(v) + 3 t(e).
"""

from __future__ import annotations

import csv
import sys
import time
from collections import defaultdict, deque
from pathlib import Path

import numpy as np
from scipy.optimize import linprog


ALPHA = 1.0 / 3.0
BETA = 1.0 / 3.0


def format_hms(seconds: float) -> str:
    if seconds < 0:
        return "--:--:--"
    seconds = int(seconds + 0.5)
    return f"{seconds // 3600:02d}:{(seconds % 3600) // 60:02d}:{seconds % 60:02d}"


def bar(pct: int, width: int = 18) -> str:
    filled = pct * width // 100
    body = "".join("=" if i < filled or filled >= width else (">" if i == filled else " ") for i in range(width))
    return f"[{body}]"


class Graph:
    def __init__(self, n: int, edges: list[tuple[int, int, int]], tick: int, n3: int):
        self.n = n
        self.tick = tick
        self.n3 = n3
        self.edges = edges
        self.succ: list[list[int]] = [[] for _ in range(n)]
        self.pred: list[list[int]] = [[] for _ in range(n)]
        und: list[set[int]] = [set() for _ in range(n)]
        for u, v, _h in edges:
            self.succ[u].append(v)
            self.pred[v].append(u)
            und[u].add(v)
            und[v].add(u)
        self.und = [sorted(s) for s in und]

    @staticmethod
    def load(path: Path) -> "Graph":
        n = tick = n3 = 0
        edges = []
        for line in path.read_text().splitlines():
            parts = line.split()
            if not parts:
                continue
            if parts[0] == "N":
                n = int(parts[1])
            elif parts[0] == "tick":
                tick = int(parts[1])
            elif parts[0] == "n3":
                n3 = int(parts[1])
            elif parts[0] == "edges":
                continue
            else:
                edges.append((int(parts[0]), int(parts[1]), int(parts[2])))
        return Graph(n, edges, tick, n3)


def pairwise_dist(g: Graph) -> np.ndarray:
    dist = np.full((g.n, g.n), np.int32(1_000_000), dtype=np.int32)
    for s in range(g.n):
        dist[s, s] = 0
        q = deque([s])
        while q:
            u = q.popleft()
            for v in g.und[u]:
                if dist[s, v] > dist[s, u] + 1:
                    dist[s, v] = dist[s, u] + 1
                    q.append(v)
    return dist


def core_shell(g: Graph, core: int) -> np.ndarray:
    dist = np.full(g.n, -1, dtype=np.int16)
    q = deque(range(core))
    for s in range(core):
        dist[s] = 0
    while q:
        u = q.popleft()
        for v in g.und[u]:
            if dist[v] >= 0:
                continue
            dist[v] = dist[u] + 1
            q.append(v)
    return dist


def mean_distance(dist: np.ndarray, nodes: range | list[int]) -> float:
    nodes = list(nodes)
    if len(nodes) < 2:
        return float("nan")
    block = dist[np.ix_(nodes, nodes)]
    mask = np.triu(np.ones((len(nodes), len(nodes)), dtype=bool), 1)
    finite = block[mask]
    finite = finite[finite < 10**5]
    return float(finite.mean()) if finite.size else float("nan")


def lazy_measure(g: Graph, u: int) -> dict[int, float]:
    mass: dict[int, float] = defaultdict(float)
    mass[u] += ALPHA
    inn, out = g.pred[u], g.succ[u]
    if not inn:
        mass[u] += BETA
    else:
        share = BETA / len(inn)
        for x in inn:
            mass[x] += share
    if not out:
        mass[u] += BETA
    else:
        share = BETA / len(out)
        for x in out:
            mass[x] += share
    return mass


def wasserstein(mu: dict[int, float], nu: dict[int, float], dist: np.ndarray) -> float:
    supp = sorted(set(mu) | set(nu))
    index = {node: i for i, node in enumerate(supp)}
    m = len(supp)
    if m == 1:
        return 0.0
    c = np.empty(m * m, dtype=float)
    for i, x in enumerate(supp):
        for j, y in enumerate(supp):
            c[i * m + j] = float(dist[x, y])
    rows = []
    rhs = []
    for i, x in enumerate(supp):
        row = np.zeros(m * m)
        row[i * m:(i + 1) * m] = 1.0
        rows.append(row)
        rhs.append(mu.get(x, 0.0))
    for j, y in enumerate(supp[:-1]):
        row = np.zeros(m * m)
        row[j::m] = 1.0
        rows.append(row)
        rhs.append(nu.get(y, 0.0))
    res = linprog(c, A_eq=np.vstack(rows), b_eq=np.array(rhs), bounds=(0, None), method="highs")
    if not res.success:
        raise RuntimeError(res.message)
    return float(res.fun)


def forman_tables(g: Graph):
    deg = [len(neis) for neis in g.und]
    tri = {}
    for u, v, _h in g.edges:
        a, b = (u, v) if u < v else (v, u)
        common = len(set(g.und[u]) & set(g.und[v]))
        tri[(u, v)] = (4 - deg[u] - deg[v], 4 - deg[u] - deg[v] + 3 * common)
    return tri


def ollivier_on(g: Graph, dist: np.ndarray, edges: list[tuple[int, int]], label: str) -> dict[tuple[int, int], float]:
    measures = [lazy_measure(g, i) for i in range(g.n)]
    out = {}
    total = max(1, len(edges))
    started = time.perf_counter()
    last = started
    tty = sys.stdout.isatty()
    last_len = 0
    for done, (u, v) in enumerate(edges, start=1):
        w1 = wasserstein(measures[u], measures[v], dist)
        out[(u, v)] = 1.0 - w1
        now = time.perf_counter()
        if now - last >= (0.25 if tty else 1.0) or done == total:
            elapsed = now - started
            eta = elapsed * (total - done) / done
            pct = int(100 * done / total)
            rate = done / elapsed if elapsed else 0.0
            text = (
                f"{label} {done:4d}/{total:<4d} {bar(pct)} {pct:3d}%  "
                f"el {format_hms(elapsed)}  eta {format_hms(eta)}  {rate:6.0f} edge/s"
            )
            if tty:
                if len(text) < last_len:
                    text = text + " " * (last_len - len(text))
                last_len = len(text)
                print("\r" + text, end="", flush=True)
            else:
                print(text, flush=True)
            last = now
    if tty:
        print()
    return out


def stats(values: list[float]) -> str:
    if not values:
        return "n=0"
    arr = np.array(values)
    return f"n={len(arr):4d}  mean {arr.mean():7.3f}  std {arr.std():6.3f}  frac>0.2 {(arr > 0.2).mean():5.2f}  frac<-0.2 {(arr < -0.2).mean():5.2f}"


def sanity() -> None:
    edges = [(0, 1, 1), (1, 2, 1), (2, 0, 1)]
    g = Graph(3, edges, 0, 1)
    dist = pairwise_dist(g)
    k = 1.0 - wasserstein(lazy_measure(g, 0), lazy_measure(g, 1), dist)
    print(f"Sanity directed triangle K(0,1) = {k:.4f}  (identical uniform measures, expect 1)")


def main() -> None:
    outdir = Path(sys.argv[1] if len(sys.argv) > 1 else "explore/outputs/scars")
    sanity()
    clean = Graph.load(outdir / "clean_bethe_N160.txt")
    clean_set = {(u, v) for u, v, _h in clean.edges}
    manifest = list(csv.DictReader((outdir / "manifest.csv").open()))
    peaks = [row for row in manifest if row["role"] == "peak"]
    frozens = [row for row in manifest if row["role"] == "frozen"]

    print("\nCurvature on N=160: clean Bethe, live burst, frozen scar")
    clean_dist = pairwise_dist(clean)
    clean_k = ollivier_on(clean, clean_dist, [(u, v) for u, v, _h in clean.edges], "clean ")
    clean_f = forman_tables(clean)
    print(f"  clean tree   edges {len(clean.edges):4d}  mean dist {mean_distance(clean_dist, range(clean.n)):.3f}")
    print(f"    Ollivier {stats(list(clean_k.values()))}")
    print(f"    Forman   {stats([clean_f[e][0] for e in clean_k])}")

    for row in peaks + frozens:
        g = Graph.load(outdir / row["path"])
        dist = pairwise_dist(g)
        edges = [(u, v) for u, v, _h in g.edges]
        kmap = ollivier_on(g, dist, edges, f"{row['role'][:6]:6s}")
        fmap = forman_tables(g)
        chords = [e for e in edges if e not in clean_set]
        tree = [e for e in edges if e in clean_set]
        kind = row["role"]
        print(
            f"  {kind} seed {row['seed']}  tick {g.tick}  N3 {g.n3}  edges {len(edges)}"
            f"  mean dist {mean_distance(dist, range(g.n)):.3f}"
            f"  (clean {mean_distance(clean_dist, range(clean.n)):.3f})"
        )
        print(f"    Ollivier all   {stats(list(kmap.values()))}")
        print(f"    Ollivier tree  {stats([kmap[e] for e in tree])}")
        print(f"    Ollivier chord {stats([kmap[e] for e in chords])}")
        print(f"    Forman   all   {stats([fmap[e][0] for e in edges])}")
        print(f"    Forman   chord {stats([fmap[e][0] for e in chords])}")
        print(f"    Forman+tri chord {stats([fmap[e][1] for e in chords])}")
        print(f"    Forman+tri all   {stats([fmap[e][1] for e in edges])}")

    print("\nBoundary shells on the N=640 embedding (shell-1 edges and core chords)")
    for row in manifest:
        if row["role"] not in {"embed_t0_scar", "embed_t0_control", "embed_end_scar", "embed_end_control"}:
            continue
        g = Graph.load(outdir / row["path"])
        shell = core_shell(g, 160)
        dist = pairwise_dist(g)
        want = []
        for u, v, _h in g.edges:
            du, dv = int(shell[u]), int(shell[v])
            if du == 0 and dv == 0 and (u, v) not in clean_set:
                want.append((u, v))
            elif min(du, dv) <= 1 and max(du, dv) <= 2:
                want.append((u, v))
        # unique, stable
        want = list(dict.fromkeys(want))
        kmap = ollivier_on(g, dist, want, row["role"][:12])
        fmap = forman_tables(g)
        chords = [e for e in want if e[0] < 160 and e[1] < 160]
        shell1 = [e for e in want if min(int(shell[e[0]]), int(shell[e[1]])) == 1]
        print(
            f"  {row['role']} seed {row['seed']}  tick {g.tick}  N3 {g.n3}"
            f"  core mean dist {mean_distance(dist, list(range(160))):.3f}"
        )
        print(f"    Ollivier core-chords {stats([kmap[e] for e in chords])}")
        print(f"    Ollivier shell1      {stats([kmap[e] for e in shell1])}")
        print(f"    Forman   shell1      {stats([fmap[e][0] for e in shell1])}")

    activity = outdir / "boundary_activity.csv"
    if activity.exists():
        print("\nRewrite rates (events per node per tick, live ticks only)")
        rows = list(csv.DictReader(activity.open()))
        grouped: dict[tuple[str, str], list[dict]] = defaultdict(list)
        for row in rows:
            grouped[(row["arm"], row["seed"])].append(row)
        seeds = sorted({row["seed"] for row in rows})
        for seed in seeds:
            for arm in ("scar", "control"):
                recs = grouped.get((arm, seed), [])
                live = [r for r in recs if int(r["n3"]) > 0]
                use = live or recs
                n = max(1, len(use))
                def total(key: str) -> int:
                    return sum(int(r[key]) for r in use)
                print(
                    f"  {arm:7s} seed {seed}  live ticks {len(live):3d}/{len(recs):3d}"
                    f"  events core {total('core_events'):4d}  boundary {total('boundary_events'):4d}"
                    f"  shell1 {total('shell1_events'):4d}  shell2 {total('shell2_events'):4d}"
                    f"  far {total('far_events'):4d}"
                    f"  chords left {recs[-1]['scar_chords_left'] if recs else '?'}"
                    f"  core N3 end {recs[-1]['core_n3'] if recs else '?'}"
                )


if __name__ == "__main__":
    main()
