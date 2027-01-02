# §25.1.6.2 — Discrete London Slab and Flux Unit
from math import asinh, cosh, exp, pi, sqrt
import numpy as np
from scipy.linalg import solve_banded

e = 1.602176634e-19
h = 6.62607015e-34
m_e = 9.1093837015e-31
mu = 4 * pi * 1e-7
density = 3.0e28
mass, q = 2 * m_e, -2 * e
hbar = h / (2 * pi)
length = sqrt(mass / (mu * density * q**2))
flux_unit = h / (2 * e)
limit = 1 / cosh(10) - exp(-10)
print("§25.1.6.2 Discrete London Slab and Flux Unit")
print(f"lambda_L (nm) = {1e9 * length:.7f}")
print(f"Phi_0 (Wb) = {flux_unit:.10e}")
print(f"continuum endpoint offset = {limit:.10e}")
print("N      N*gamma       slab end          half end          offset")
previous = 1.0
for N in (50, 100, 500, 1000):
    a = 10 * length / N
    J = hbar**2 * density * a / mass
    kappa = hbar**2 / (mu * q**2 * a)
    eta2 = J / kappa
    assert abs(eta2 - (10 / N)**2) < 1e-15
    bands = np.zeros((3, N + 1))
    bands[0, 2:] = -1
    bands[1, 0] = 1
    bands[1, 1:] = 2 + eta2
    bands[2, :N] = -1
    bands[2, N - 1] = -2
    rhs = np.zeros(N + 1)
    rhs[0] = 1
    field = solve_banded((1, 1), bands, rhs)
    gamma = 2 * asinh(a / (2 * length))
    u = N * gamma
    profile = np.cosh((N - np.arange(N + 1)) * gamma) / cosh(u)
    assert np.max(abs(field - profile)) < 1e-11
    half = exp(-u)
    offset = field[-1] - half
    assert 0 < offset - limit < previous
    previous = offset - limit
    print(f"{N:4d}   {u:.8f}    {field[-1]:.10e}  {half:.10e}  {offset:.10e}")

theta = np.array([0, 1.5, 1, 0.5]) * pi
m = np.array([1, 0, 0, 0])
A = np.full(4, -pi / 4)
v = np.roll(theta, -1) - theta - A - 2 * pi * m
current = q * J * v / hbar
flux = hbar * A.sum() / q
correction = hbar**2 * current.sum() / (q**2 * J)
assert abs(flux / flux_unit - 0.5) < 1e-14
assert abs((flux + correction) / flux_unit - m.sum()) < 1e-14
print(f"loop flux and fluxoid (Phi_0) = {flux/flux_unit:.6f} "
      f"{(flux + correction)/flux_unit:.6f}")
print("status: pass")
