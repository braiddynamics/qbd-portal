# §22.3.7.2 — Two-Fluid Baryon Infall ODE
from pathlib import Path

import numpy as np
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq

wr = 2.47e-5*(1+0.2271*3.046)
h = 0.6736
old = 0.0493/0.3138
ref = 0.02237/0.14237
linked = 0.022331370/(0.022331370+0.119634508)


def ratio(x, fb):
    d = 3-2/np.sqrt(x)
    return 1-d/((1-fb)*x+fb*d)


def solve(fb, zi, seed, wm, rad, vacuum, tol):
    # N = log(a/ai). The two slopes are derivatives with respect to N.
    ai = 1/(1+zi)
    def H2(a):
        return rad/a**4+wm/a**3+vacuum

    def rhs(N, state):
        a = ai*np.exp(N)
        dc, vc, db, vb = state
        r, m = rad/a**4, wm/a**3
        drag = 2-(4*r+3*m)/(2*H2(a))
        force = 1.5*m/H2(a)*((1-fb)*dc+fb*db)
        return vc, force-drag*vc, vb, force-drag*vb

    last = np.log(1/ai)
    sol = solve_ivp(rhs, (0, last), [1., 1., seed, 0.],
                    method="DOP853", rtol=tol, atol=tol/100, dense_output=True)
    if not sol.success:
        raise RuntimeError(sol.message)
    x = np.geomspace(1, 1/ai, 401)
    dc, vc, db, vb = sol.sol(np.log(x))
    inv = x**2*np.sqrt(H2(ai*x)/H2(ai))*(vc-vb)
    err = np.max(abs(inv-1))
    gap = 1-seed+quad(lambda N: np.exp(-2*N)*np.sqrt(H2(ai)/H2(ai*np.exp(N))),
                      0, last, epsabs=1e-12, epsrel=1e-12)[0]
    if err > 1e-5 or abs(dc[-1]-db[-1]-gap) > 1e-6:
        raise ArithmeticError("Relative motion check failed")
    if rad == vacuum == seed == 0:
        if np.max(abs(db/dc-ratio(x, fb))) > 1e-6:
            raise ArithmeticError("EdS mismatch")

    def recovery(u):
        c, _, b, _ = sol.sol(np.log(u))
        return b/c
    threshold = brentq(lambda u: recovery(u)-0.90, 1, 100)
    return np.array([recovery(30), threshold, (1+zi)/threshold-1, recovery(1/ai)]), err


if __name__ == "__main__":
    lines = ["EdS fraction    ratio(30)   x90        analytic gap bound"]
    for label, f in [("test", 0.), ("old", old), ("REF", ref), ("linked", linked)]:
        root = brentq(lambda x: ratio(x, f)-0.9, 1, 100)
        lines.append(f"{label:7} {f:.7f} {ratio(30,f):.8f} {root:10.6f} {f/(4*(1-f)):.8f}")

    cases = [("EdS", old, 1090., 0., 1., 0., 0.),
             ("vacuum", old, 1090., 0., 0.3138, 0., 0.6862),
             ("seed 1%", old, 1090., 0.01, 0.3138, 0., 0.6862),
             ("REF dust+L", ref, 1089.69592, 0., 0.14237, 0., h*h-0.14237),
             ("REF", ref, 1089.69592, 0., 0.14237, wr, h*h-0.14237-wr),
             ("REF later", ref, 1060., 0., 0.14237, wr, h*h-0.14237-wr)]
    for tag, z in [("L01", 1089.72494), ("L10", 1089.34036)]:
        matter = 0.022331370+0.119634508
        cases.append((tag, linked, z, 0., matter, wr, h*h-matter-wr))
    lines.append("ID         ratio(30)   x90        z90        ratio(1/ai)  inv err  refinement")
    for name, *args in cases:
        coarse, _ = solve(*args, 1e-8)
        fine, err = solve(*args, 1e-11)
        change = np.max(abs(coarse-fine))
        if not change < 1e-5:
            raise ArithmeticError("Refinement failed")
        r, x90, z90, today = fine
        lines.append(f"{name:10} {r:.8f} {x90:10.6f} {z90:10.6f}  {today:.8f}  "
                     f"{err:.2e} {change:.2e}")
    output = "\n".join(lines+["status: pass"]) + "\n"
    print(output, end="")
    path = Path("code/repo/python/outputs/22.3.7.2.txt")
    if path.parent.is_dir():
        path.write_text(output, encoding="utf8")
