# §20.2.4.2 — Electroweak Sphaleron Chemical Equilibrium
import numpy as np

print("N_f   rank   exact      SVD coefficient")
for nf in (1, 2, 3, 4):
    A = np.array([
        [2, -1, -1, 0, 0, 0],
        [-1, 1, 0, 0, 0, -1],
        [-1, 0, 1, 0, 0, 1],
        [0, 0, 0, -1, 1, 1],
        [3, 0, 0, 1, 0, 0],
        [nf, 2 * nf, -nf, -nf, -nf, 2],
    ])
    _, singular, vt = np.linalg.svd(A)
    rank = np.count_nonzero(singular > 1e-12)
    assert rank == 5
    mu = vt[-1] / vt[-1, 0]
    assert np.max(abs(A @ mu)) < 1e-11
    num, den = 8 * nf + 4, 22 * nf + 13
    for scale in (0, -1, 1):
        q, u, d, ell, charged, higgs = scale * mu
        B = nf * (2 * q + u + d)
        L = nf * (2 * ell + charged)
        assert abs(den * B - num * (B - L)) < 1e-10
    ratio = B / (B - L)
    assert abs(ratio - num / den) < 1e-12
    print(f"{nf:3d}   {rank:4d}   {num}/{den:<3d}     {ratio:.10f}")
    if nf == 3:
        assert np.allclose(7 * mu, [7, -5, 19, -21, -9, -12], atol=1e-11, rtol=0)
