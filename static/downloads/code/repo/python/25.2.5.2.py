# §25.2.5.2 — Four-Loop Relative Gibbs Weights
from itertools import product
from math import exp, pi
import numpy as np

L = 3
N = L**3
columns = np.eye(N).reshape(L, L, L, N)
lap = sum(2 * columns - np.roll(columns, 1, i) - np.roll(columns, -1, i)
          for i in range(3)).reshape(N, N)
M = np.kron(np.eye(3), lap + 0.25 * np.eye(N)) / (4 * pi**2)
G = np.linalg.inv(M)
epsilon = 2 * pi**2 / 12.25

def loop(x, y, z):
    m = np.zeros((L, L, L))
    m[x, y, z] = 1
    curl = np.stack((0 * m, np.roll(m, -1, 2) - m, m - np.roll(m, -1, 1)))
    div = sum(np.roll(c, -1, i) - c for i, c in enumerate(curl))
    assert not div.any()
    for i, c in enumerate(curl):
        assert not c.sum(axis=tuple(j for j in range(3) if j != i)).any()
    return curl.ravel()

def energy(rows):
    return np.sum((rows @ G) * rows, axis=1) / 2

g = loop(0, 0, 0)
S, T = np.flatnonzero(g), np.flatnonzero(g == 0)
assert len(S) == 4
cross = G[np.ix_(T, S)]
schur = G[np.ix_(S, S)] - cross.T @ np.linalg.solve(G[np.ix_(T, T)], cross)
assert np.max(abs(schur - np.linalg.inv(M[np.ix_(S, S)]))) < 1e-12
cost = g[S] @ schur @ g[S] / 2
bare = g @ G @ g / 2
floor = epsilon * (g @ g)
assert floor <= cost <= bare
sites = [(1, 1, 1), (2, 1, 1), (1, 2, 1), (2, 2, 2)]
basis = np.stack([loop(*site) for site in sites])
assert np.linalg.matrix_rank(basis) == 4 and not basis[:, S].any()
assert np.linalg.norm(basis @ G @ g) > 0
print("§25.2.5.2 Four-Loop Relative Gibbs Weights")
print(f"bare {bare:.8f}   relaxed {cost:.8f}   lower {floor:.8f}")
print("cutoff  count  beta   ratio           comparison")
for k in (1, 2, 4):
    coeff = np.array(list(product(range(-k, k + 1), repeat=4)))
    assert len(coeff) == (2 * k + 1)**4
    rows = coeff @ basis
    free, shifted = energy(rows), energy(rows + g)
    for beta in (0.2, 0.5, 1.0):
        ratio = np.exp(-beta * shifted).sum() / np.exp(-beta * free).sum()
        bound = exp(-beta * cost)
        assert ratio <= bound + 1e-13
        print(f"{k:6d}  {len(rows):5d}  {beta:.1f}    {ratio:.8e}  {bound:.8e}")
print("status: pass")
