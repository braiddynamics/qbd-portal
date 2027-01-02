# §19.7.3.2 — Jacobian Eigenvalue Verification
from math import e, exp, pi, sqrt

c = 6 / sqrt(2 * pi)
lam = e - 1

def flux(r):
    return (1 / 64 + 9 * r * r) * exp(-c * r) - r / 2 - 3 * lam * r * r

lo, hi = 0.037, 0.038
print(f"initial fluxes: {flux(lo):+.10e} {flux(hi):+.10e}")
assert flux(lo) > 0 > flux(hi)
for _ in range(36):
    mid = (lo + hi) / 2
    if flux(mid) > 0:
        lo = mid
    else:
        hi = mid
assert flux(lo) >= 0 >= flux(hi)
r = (lo + hi) / 2
b = 1 / 64 + 9 * r * r
p = exp(-c * r)
gain = (18 * r - c * b) * p
loss = 0.5 + 6 * lam * r
jac = gain - loss
print(f"root: {r:.12f}   width: {hi - lo:.3e}")
print(f"B: {b:.12f}   p: {p:.12f}")
print(f"gain slope: {gain:.12f}   loss slope: {loss:.12f}")
print(f"J: {jac:.12f}   relaxation timescale |J|^-1: {-1 / jac:.12f}")
for h in (1e-4, 1e-5, 1e-6):
    slope = (flux(r + h) - flux(r - h)) / (2 * h)
    print(f"h={h:.0e}   slope={slope:.12f}   error={abs(slope - jac):.3e}")
assert abs(slope - jac) < 1e-9 and jac < 0
print("drift time    negative mode    positive mode")
for s in (0, 3, 6, 9, 12):
    y = 0.001 * exp(jac * s)
    print(f"{s:10d}    {-y:13.9f}    {y:13.9f}")
