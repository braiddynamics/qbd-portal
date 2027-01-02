# §22.4.3.2 — Baryon Drag and Sound Horizons
from pathlib import Path

import numpy as np
from scipy.integrate import solve_ivp, quad, cumulative_trapezoid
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


def drag(tag, step, tol):
    wb, wc, Y = runs[tag]
    sol, H, n, _ = history(tag, tol=tol)
    b = 3*wb/(4*2.47e-5)
    floor = sol(500)[0]
    ionized = 1+Y/(4*(1-Y))

    def unit(z):
        return c*sigma*n(z)/((1+z)*H(z))

    def integral(z, power):
        return quad(lambda u: unit(u)*((1+u)/b)**power, 0, z, epsabs=1e-12)[0]

    # Excess reionization optical depth above a constant residual electron fraction.
    extra = ionized-floor
    zr = brentq(lambda z: extra*integral(z, 0)-0.054, 0, 30)
    low = floor*integral(500, 1)+extra*integral(zr, 1)
    grid = np.linspace(500, 1600, round(1100/step)+1)
    p = unit(grid)*sol(grid)[0]
    tau = cumulative_trapezoid(p*(1+grid)/b, grid, initial=0)
    if not (0 < low < 1 < tau[-1] and np.all(np.diff(tau) > 0)):
        raise ArithmeticError("Missing drag bracket")
    zd = np.interp(1-low, tau, grid)
    cut = np.interp(1, tau, grid)
    mode = {"REF": 1089.69592, "L01": 1089.72494, "L10": 1089.34036}[tag]

    def sound(z):
        def integrand(a):
            bg = wr+(wb+wc)*a+(h*h-wr-wb-wc)*a**4
            return 2997.92458/np.sqrt(3*(1+b*a)*bg)
        return quad(integrand, 0, 1/(1+z), epsabs=1e-10, epsrel=1e-11)[0]

    if not zd < cut < mode:
        raise ArithmeticError("Check epoch ordering")
    return np.array([zr, low, cut, zd, sound(zd), sound(mode)])


if __name__ == "__main__":
    lines = ["ID   z_re      low drag    cut root    z_d         rs(d) Mpc  rs(*) Mpc   dz"]
    for tag in runs:
        coarse = drag(tag, 0.1, 1e-7)
        fine = drag(tag, 0.025, 1e-9)
        shift = abs(fine[3]-coarse[3])
        if shift > 1e-3:
            raise ArithmeticError("Drag refinement failed")
        zr, low, cut, zd, sd, ss = fine
        lines.append(f"{tag} {zr:.6f}  {low:.8f} {cut:.6f} {zd:.6f}  "
                     f"{sd:.6f} {ss:.6f} {shift:.2e}")
    output = "\n".join(lines+["status: pass"]) + "\n"
    print(output, end="")
    path = Path("code/repo/python/outputs/22.4.3.2.txt")
    if path.parent.is_dir():
        path.write_text(output, encoding="utf8")
