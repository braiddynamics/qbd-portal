# §23.3.3.2 — Nonlinear Void Relaxation
from pathlib import Path

import numpy as np
from scipy.integrate import solve_ivp
from scipy.optimize import brentq

A, B, seed = 6 / np.sqrt(2 * np.pi), 6 * (np.e - 1), 1 / 64


def drift(x):
    return (seed + 9*x*x)*np.exp(-A*x) - (1 + B*x)*x/2


def slope(x):
    return (18*x - A*(seed + 9*x*x))*np.exp(-A*x) - 0.5 - B*x


def evolve(x, tol):
    sol = solve_ivp(lambda s, y: drift(y), (0, 40), [x], method="DOP853",
                    t_eval=np.linspace(0, 40, 401), rtol=tol, atol=tol/100,
                    max_step=0.5)
    if not sol.success:
        raise RuntimeError(sol.message)
    return sol.y[0]


if __name__ == "__main__":
    root = brentq(drift, 0., 0.1, xtol=1e-15)
    j = slope(root)
    step = 1e-6
    fd = (drift(root + step) - drift(root - step))/(2*step)
    if abs(drift(root)) > 1e-14 or abs(j - fd) > 1e-9 or j >= 0:
        raise ValueError("Root or slope check failed")
    lines = ["§23.3.3.2 Nonlinear Void Relaxation",
             f"rho*={root:.12f} J={j:.12f} tau={-1/j:.9f}",
             "initial       s=5          s=15         s=40"]
    worst = 0.
    for initial in [0.005, 0.015, 0.025, 0.050, 0.075, 0.100, root + 0.01]:
        y = evolve(initial, 1e-12)
        worst = max(worst, np.max(np.abs(evolve(initial, 1e-9) - y)))
        distance = (y - root)*np.sign(initial - root)
        if np.min(distance) < 0 or np.max(np.diff(distance)) > 0:
            raise ValueError("Sampled basin check failed")
        lines.append(f"{initial:.9f}  {y[50]:.9f}  {y[150]:.9f}  {y[400]:.9f}")
    if worst > 1e-9:
        raise ValueError("Time refinement failed")
    lines += [f"max refinement difference={worst:.2e}",
              f"s=15 deviation: nonlinear={y[150]-root:.10f} "
              f"linear={0.01*np.exp(15*j):.10f}", "status: pass"]
    output = "\n".join(lines) + "\n"
    print(output, end="")
    path = Path("code/repo/python/outputs/23.3.3.2.txt")
    if path.parent.is_dir():
        path.write_text(output, encoding="utf8")
