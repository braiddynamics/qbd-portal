# §22.1.5.2 — Ionization Fraction Evolution
from pathlib import Path

import numpy as np
from scipy.integrate import solve_ivp
from scipy.optimize import brentq

# SI units. Physical densities are omega_j = Omega_j h^2.
c, kb, hbar = 2.99792458e8, 1.380649e-23, 1.054571817e-34
me, mp, G = 9.1093837e-31, 1.6726219e-27, 6.67430e-11
sigma, arad = 6.6524587e-29, 7.5657e-16
ion, wave, decay = 13.605693*1.602176634e-19, 121.567e-9, 8.22458
T0, h = 2.7255, 0.6736
H100 = 1e5 / 3.085677581e22
rho100 = 3*H100**2 / (8*np.pi*G)
wr = 2.47e-5 * (1 + 0.2271*3.046)
photons = 2*1.202056903159594/np.pi**2 * (kb*T0/(hbar*c))**3
wb_link = mp*6.10575086397e-10*photons/rho100
wc_link = wb_link * (1.6*np.pi/0.938272)
runs = {"REF": (0.02237, 0.1200, 0.248),
        "L01": (wb_link, wc_link, 0.2483765279),
        "L10": (wb_link, wc_link, 0.2368548369)}


def history(tag, start=1600, tol=1e-9):
    wb, wc, Y = runs[tag]
    wm = wb + wc
    fHe = Y/(4*(1-Y))

    def H(z):
        return H100*np.sqrt(wr*(1+z)**4 + wm*(1+z)**3 + (h*h-wr-wm))

    def hydrogen(z):
        return (1-Y)*wb*rho100/mp*(1+z)**3

    def phase(T):
        return (me*kb*T/(2*np.pi*hbar**2))**1.5

    def rhs(z, state):
        x, Tm = state
        Tg, rate, n = T0*(1+z), H(z), hydrogen(z)
        t4 = Tm/1e4
        alpha = 4.309e-19*t4**(-0.6166)/(1+0.6703*t4**0.5300)
        beta = alpha*phase(Tg)*np.exp(-ion/(4*kb*Tg))
        neutral = n*(1-x)
        escape = 8*np.pi*rate/wave**3
        C = (decay*neutral+escape)/((decay+beta)*neutral+escape)
        dx = C*(beta*(1-x)*np.exp(-3*ion/(4*kb*Tg))-alpha*n*x*x)
        gamma = 8*sigma*arad*Tg**4*x/(3*me*c*(1+x+fHe))
        dT = -2*rate*Tm + gamma*(Tg-Tm)
        return np.array([dx, dT])/(-(1+z)*rate)

    Ti = T0*(1+start)
    S = phase(Ti)*np.exp(-ion/(kb*Ti))/hydrogen(start)
    xi = 2/(1+np.sqrt(1+4/S))
    sol = solve_ivp(rhs, (start, 500), [xi, Ti], method="Radau",
                    rtol=tol, atol=tol/100, dense_output=True)
    if not sol.success:
        raise RuntimeError(sol.message)
    x, T = sol.sol(np.linspace(500, start, 4401))
    if not (np.all((x > 0) & (x <= 1)) and np.all(T > 0)):
        raise ArithmeticError("Unphysical sample")
    return sol.sol, H, hydrogen, rhs


def diagnostics(tag, start, tol):
    sol, H, n, rhs = history(tag, start, tol)
    half, tenth = [brentq(lambda z: sol(z)[0]-level, 500, start)
                   for level in (0.5, 0.1)]
    return np.array([half, tenth, sol(600)[0], *sol(1090)])


if __name__ == "__main__":
    lines = ["ID    omega_b     omega_c      Y_p        Omega_Lambda",
             *[f"{tag}  {b:.9f} {d:.9f} {Y:.9f}  {1-(b+d+wr)/h**2:.9f}"
               for tag, (b, d, Y) in runs.items()],
             "ID   start   z(0.5)     z(0.1)      xe(600)     xe(1090)   Tm(1090) K"]
    for tag in runs:
        coarse = diagnostics(tag, 1600, 1e-7)
        base = diagnostics(tag, 1600, 1e-9)
        early = diagnostics(tag, 1800, 1e-9)
        for start, row in [(1600, base), (1800, early)]:
            a, b, x, y, T = row
            lines.append(f"{tag}  {start}  {a:10.5f} {b:10.5f}  {x:.7e}  {y:.7f}  {T:.5f}")
        err = np.max(abs(coarse/base-1))
        shift = np.max(abs(early/base-1))
        lines.append(f"  max relative change: tolerance {err:.3e}, start {shift:.3e}")
        if not (err < 1e-5 and base[0] > base[1] > 600):
            raise ArithmeticError("Ionization check failed")
    output = "\n".join(lines + ["status: pass"]) + "\n"
    print(output, end="")
    path = Path("code/repo/python/outputs/22.1.5.2.txt")
    if path.parent.is_dir():
        path.write_text(output, encoding="utf8")
