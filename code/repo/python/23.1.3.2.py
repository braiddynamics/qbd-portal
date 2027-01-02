# §23.1.3.2 — Doroshkevich Eigenvalue Monte Carlo
from pathlib import Path
import numpy as np


def draw(n, sigma, seed):
    rng = np.random.default_rng(seed)
    t, u, v, xy, xz, yz = sigma * rng.standard_normal((6, n))
    x, y = u / np.sqrt(15), v / np.sqrt(45)
    a = np.empty((n, 3, 3))
    a[:, 0, 0] = t / 3 + x + y
    a[:, 1, 1] = t / 3 - x + y
    a[:, 2, 2] = t / 3 - 2 * y
    for i, j, z in [(0, 1, xy), (0, 2, xz), (1, 2, yz)]:
        a[:, i, j] = a[:, j, i] = z / np.sqrt(15)
    return a, t


def counts(eig, growth):
    roots = np.full_like(eig, np.inf)
    np.divide(1., eig, out=roots, where=eig > 0)
    by_root = (roots <= growth).sum(axis=1)
    by_threshold = (eig >= 1. / growth).sum(axis=1)
    np.testing.assert_array_equal(by_root, by_threshold)
    return by_root


if __name__ == "__main__":
    n, sigma, seed = 100000, 1., 42
    a, trace = draw(n, sigma, seed)
    lam = np.linalg.eigvalsh(a)[:, ::-1]
    np.testing.assert_allclose(lam.sum(axis=1), trace, rtol=0., atol=1e-13)
    vals = a[:, [0, 1, 2, 0, 0, 1], [0, 1, 2, 1, 2, 2]]
    target = np.diag([2., 2., 2., 1., 1., 1.])
    target[:3, :3] += 1.
    err = np.max(np.abs(vals.T @ vals / n - target * sigma**2 / 15))
    if err >= 0.005:
        raise ValueError("Second moment diagnostic outside tolerance")
    cases = np.array([[.5, .2, .1], [.5, .2, -.1], [.5, .5, .1]])
    np.testing.assert_array_equal(counts(cases, 2.), [1, 1, 2])
    np.testing.assert_array_equal(counts(cases, 5.), [2, 2, 2])
    np.testing.assert_array_equal(counts(cases, 10.), [3, 2, 3])
    lines = ["§23.1.3.2 Doroshkevich Eigenvalue Monte Carlo",
             f"N={n} sigma_s={sigma} seed={seed}",
             f"trace second moment={trace @ trace / n:.6f}",
             f"max absolute entry second moment error={err:.6f}",
             "D_f              C=0     C=1     C=2     C=3"]

    def row(label, count):
        bins = np.bincount(count, minlength=4)
        lines.append(f"{label:<12}" + "".join(f"{v:8d}" for v in bins))

    previous = np.zeros(n, dtype=int)
    positive = (lam > 0).sum(axis=1)
    for growth in [1., 2., 5., 10.]:
        reached = counts(lam, growth)
        if np.any((previous > reached) | (reached > positive)):
            raise ValueError("Crossing count outside nested thresholds")
        row(str(growth), reached)
        previous = reached
    row("sign limit", positive)
    output = "\n".join(lines + ["status: pass"]) + "\n"
    print(output, end="")
    path = Path("code/repo/python/outputs/23.1.3.2.txt")
    if path.parent.is_dir():
        path.write_text(output, encoding="utf8")
