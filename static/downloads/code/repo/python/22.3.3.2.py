# §22.3.3.2 — Mészáros Growth ODE Integration
from pathlib import Path

import numpy as np
from scipy.integrate import solve_ivp


def basis(y):
    s = np.sqrt(1+y)
    L = 2*np.log1p(s)-np.log(y)
    D = 1+1.5*y
    return np.array([[D, D*L-3*s],
                     [1.5*y, 1.5*y*L-D/s-1.5*y/s]])


def rhs(N, state):
    y = np.exp(N)
    D, V = state
    return V, y*(3*D-V)/(2*(1+y))


def check(y0, slope, tol):
    # The state is (D, y D'). Include equality explicitly.
    t = np.unique(np.r_[np.linspace(np.log(y0), np.log(10), 501), 0.0])
    sol = solve_ivp(rhs, (t[0], t[-1]), [1., slope], t_eval=t,
                    method="DOP853", rtol=tol, atol=tol/100)
    if not sol.success:
        raise RuntimeError(sol.message)
    coeff = np.linalg.solve(basis(y0), [1., slope])
    y = np.exp(t)
    matrices = np.array([basis(u) for u in y])
    exact = matrices @ coeff
    err = np.max(abs(sol.y.T-exact)/(1+abs(exact)))
    det_err = np.max(abs(np.linalg.det(matrices)*np.sqrt(1+y)+1))
    if det_err > 1e-11 or err > 100*tol:
        raise ArithmeticError("Fundamental matrix check failed")
    return sol.y[0, np.searchsorted(t, 0.)], sol.y[0, -1], err, det_err


if __name__ == "__main__":
    lines = ["y0     slope     D(1)         D(10)        coarse err   fine err    det err"]
    for y0 in (0.1, 0.01, 0.001, 0.0001):
        for slope in (0., 1.):
            coarse = check(y0, slope, 1e-7)[2]
            eq, end, fine, det = check(y0, slope, 1e-11)
            lines.append(f"{y0:.4f}   {slope:.0f}    {eq:11.7f}  {end:12.7f}    "
                         f"{coarse:.2e}     {fine:.2e}    {det:.2e}")
    output = "\n".join(lines+["status: pass"]) + "\n"
    print(output, end="")
    path = Path("code/repo/python/outputs/22.3.3.2.txt")
    if path.parent.is_dir():
        path.write_text(output, encoding="utf8")
