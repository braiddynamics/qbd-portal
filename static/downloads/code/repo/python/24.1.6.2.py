# §24.1.6.2 — Quadratic Stellar Mass Benchmark
from math import pi, sqrt
from scipy.integrate import solve_ivp
from scipy.optimize import minimize_scalar

G, c, K, MS = 6.67430e-8, 29979245800, 168000, 1.98847e33
unit = sqrt(K / G)


def star(y, tol):
    """Return stellar mass, radius and central sound speed in solar, km and c units."""
    uc = y * 1e15 * K / c**2

    def rhs(r, state):
        u, m = state
        assert r > 2*m
        du = -(1+u)*(m+4*pi*r**3*u**2) / (2*r*(r-2*m))
        return du, 4*pi*r*r*u

    def surface(r, state):
        return state[0]

    surface.terminal = True
    r0 = .01 * sqrt(tol)
    sol = solve_ivp(rhs, (r0, 3), [uc, 4*pi*r0**3*uc/3], events=surface,
                    method="DOP853", rtol=tol, atol=tol*1e-3)
    assert sol.status == 1
    return sol.y[1, -1]*unit*c**2/G/MS, sol.t[-1]*unit/1e5, sqrt(2*uc)


print("§24.1.6.2 Quadratic Stellar Mass Benchmark")
print("rtol  rho_c/1e15    M/M_sun      R/km    sound/c")
peaks = []
for tol in (1e-9, 1e-12):
    opt = minimize_scalar(lambda y: -star(y, tol)[0], bounds=(1.4, 2.65),
                          method="bounded", options={"xatol": 1e-8})
    assert opt.success
    row = (opt.x, *star(opt.x, tol))
    assert row[3] < 1 and row[1] > star(10**.3, tol)[0]
    for delta in (-.01, .01):
        assert row[1] > star(opt.x + delta, tol)[0]
    peaks.append(row)
    print(f"{tol:.0e} {row[0]:.8f} {row[1]:.8f} {row[2]:.7f} {row[3]:.7f}")
assert max(abs(x-y) for x, y in zip(*peaks)) < 1e-6
print("status: pass")
