# §22.1.7.2 — Visibility Modes and Optical Depth
from pathlib import Path

import numpy as np
from scipy.integrate import cumulative_trapezoid, solve_ivp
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


def profile(tag, dz, tol, start=1600):
    sol, H, n, rhs = history(tag, start, tol)
    wb, wc, Y = runs[tag]
    grid = np.linspace(500, 1600, round(1100/dz)+1)

    def p(z):
        return n(z)*sol(z)[0]*sigma*c/((1+z)*H(z))

    def slope(z, conformal):
        state = sol(z)
        u = 1+z
        dlogH = (4*wr*u**3 + 3*(wb+wc)*u**2)/(2*(H(z)/H100)**2)
        return rhs(z, state)[0]/state[0]+2/u-p(z)-(0 if conformal else dlogH)

    opacity = p(grid)
    tau = cumulative_trapezoid(opacity, grid, initial=0)
    offset = 0.054+0.1*501*opacity[0]
    g = opacity*np.exp(-tau-offset)
    mass = np.exp(-offset)-np.exp(-tau[-1]-offset)
    error = abs(np.trapezoid(g, grid)-mass)

    def mode(conformal):
        values = slope(grid, conformal)
        flips = np.flatnonzero(np.diff(np.signbit(values)))
        if len(flips) != 1 or not values[0] > 0 > values[-1]:
            raise ArithmeticError("Inspect competing modes")
        i = flips[0]
        root = brentq(lambda z: slope(z, conformal), grid[i], grid[i+1])
        sample = g*H(grid) if conformal else g
        if abs(grid[np.argmax(sample)]-root) > dz:
            raise ArithmeticError("Grid maximum disagrees")
        return root

    ratio = opacity*(1+grid)
    if not np.all(np.diff(ratio) > 0) or not offset < 1 < tau[-1]:
        raise ArithmeticError("Check unity brackets")
    rate = brentq(lambda z: (1+z)*p(z)-1, 500, 1600)
    epochs = [np.interp(1-offset, tau, grid), np.interp(1, tau, grid),
              mode(False), mode(True), rate]
    return np.array(epochs), offset, mass, error, 1051*p(1050), 901*p(900)


if __name__ == "__main__":
    lines = ["ID   tau500   integral   tau=1     no offset   z-mode    eta-mode   rate=1"]
    for tag in runs:
        coarse = profile(tag, 0.1, 1e-7)[0]
        fine, offset, mass, error, high, low = profile(tag, 0.025, 1e-9)
        early = profile(tag, 0.025, 1e-9, 1800)[0]
        change = np.max(abs(coarse-fine))
        shift = np.max(abs(early-fine))
        lines.append(f"{tag} {offset:.6f} {mass:.6f} " + " ".join(f"{z:10.5f}" for z in fine))
        lines.append(f"  max |dz|: refinement {change:.3e}, start {shift:.3e}")
        lines.append(f"  integral error {error:.3e}, rate/H at 1050, 900: {high:.6f} {low:.6f}")
        if not (error < 1e-6 and change < 0.001 and high > 1 > low):
            raise ArithmeticError("Visibility check failed")
    output = "\n".join(lines + ["status: pass"]) + "\n"
    print(output, end="")
    path = Path("code/repo/python/outputs/22.1.7.2.txt")
    if path.parent.is_dir():
        path.write_text(output, encoding="utf8")
