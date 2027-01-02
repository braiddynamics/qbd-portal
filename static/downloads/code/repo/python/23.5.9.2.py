# §23.5.9.2 — Relic Transport, Gravitational Proxy, and Halo Bound
from decimal import Decimal, getcontext
from math import exp, expm1, log, log1p, pi, sqrt
from pathlib import Path

from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq

hubble = 299792.458 / 67.36  # c/H0 in Mpc
om = 0.3138
threshold = 30.0  # EeV, break in the illustrative proton loss length


def scale(z):
    return hubble / sqrt(om * (1 + z) ** 3 + 1 - om)


def distance(z, physical):
    return quad(lambda u: scale(u) / (1 + u) ** physical, 0.0, z, epsabs=1e-11, epsrel=1e-12)[0]


def redshift(d, physical=0):
    z = brentq(lambda x: distance(x, physical) - d, 0.0, 2.0, xtol=1e-15)
    if abs(distance(z, physical) - d) > 1e-9:
        raise ValueError("Distance inversion failed")
    return z


def proton(energy, z, step):
    end = log1p(z)
    if energy <= threshold:
        return energy * exp(-end - distance(z, 1) / 1000.0)

    def rhs(x, y):
        length = 13.5 + 40 / (1 + (exp(y[0]) / 100.0) ** 2.5)
        return [-1 - scale(expm1(end - x)) / length]

    def crossing(x, y):
        return y[0] - log(threshold)

    crossing.terminal = True
    crossing.direction = -1
    sol = solve_ivp(
        rhs, (0.0, end), [log(energy)], method="DOP853",
        events=crossing, max_step=step, rtol=1e-11, atol=1e-13
    )
    if not sol.success:
        raise RuntimeError(sol.message)
    if sol.t_events[0].size:
        remaining = end - sol.t_events[0][0]
        return threshold * exp(-remaining - distance(expm1(remaining), 1) / 1000.0)
    return exp(sol.y[0, -1])


if __name__ == "__main__":
    getcontext().prec = 55
    M = Decimal("6e11")
    m3 = Decimal("0.93827208816")
    m4 = (Decimal(16) * m3) / Decimal(3)  # Locked Ch. 21 hadronic crossing mass
    e4 = (M * M + m4 * m4 - m3 * m3) / (2 * M)
    e3 = M - e4
    if abs((e4**2 - m4**2) - (e3**2 - m3**2)) > Decimal("1e-25"):
        raise ValueError("Recoil mismatch")
    lines = [
        "§23.5.9.2 Relic Transport, Gravitational Proxy, and Halo Bound",
        f"m_B4={m4:.6f} GeV E4={e4:.13f} E3={e3:.13f} GeV",
        f"K4/M={(e4-m4)/M:.13f} gamma4={e4/m4:.4f}",
    ]
    m = float(m4)
    excess = 2 * 6.3e-13 * (1.5e11 + sqrt((1.5e11) ** 2 - m * m))
    s_cmb = m * m + excess
    g_gev2 = 6.70883e-39
    hbar_c_cm = 1.973269804e-14
    area_cmb = (g_gev2 * hbar_c_cm) ** 2 * s_cmb
    length = 1 / (411 * area_cmb * 3.085677581e24)
    lines += [
        f"head-on CMB: excess={excess:.6f} s={s_cmb:.8f} GeV^2",
        f"area proxy={area_cmb:.6e} cm^2 length scale={length:.6e} Mpc",
        f"c/H0={hubble:.6f} Mpc ratio={length/hubble:.6e}",
        "chi/Mpc    z_emit    path/Mpc    proton/EeV    B4/EeV    loss cap/eV",
    ]
    worst = 0.0
    for d in [10, 25, 50, 100, 200, 500, 1000]:
        z = redshift(d)
        path = distance(z, 1)
        ep = proton(150.0, z, 0.0005)
        worst = max(worst, abs(ep - proton(150.0, z, 0.002)))
        free = 150.0 / (1 + z)
        if not 0 < ep <= free or not 0 < path < d:
            raise ValueError("Energy or path ordering failed")
        lines.append(
            f"{d:6d}  {z:.8f}  {path:10.5f}  {ep:12.6f}  {free:10.6f}  {path*1e-33:.5e}"
        )
    if worst > 1e-7:
        raise ValueError("Step refinement failed")

    # Dimensional gravitational proxy for 300 EeV B4 on N-14
    s_air_300 = 2.0 * 14.0 * 3.0e11
    sigma_grav_proxy = (g_gev2 * hbar_c_cm) ** 2 * s_air_300
    n_col_n14 = 1033.0 / (14.0 * 1.660539e-24)
    p4_grav_proxy = n_col_n14 * sigma_grav_proxy

    # Local extragalactic B3 exposure vs Milky Way NFW halo dominance
    zmax = redshift(10.0, 1)
    edge = proton(float(e3) / 1e9, zmax, 0.0005)
    if edge <= 100.0:
        raise ValueError("Band acceptance failed")
    l_eff = quad(lambda z: scale(z) * exp(-distance(z, 1) / 10) / (1 + z), 0.0, zmax, epsabs=1e-11)[0]
    if abs(l_eff - 10 * (1 - exp(-1))) > 1e-9:
        raise ValueError("Local exposure integral failed")

    d_mw = 0.4 * (20.0 * 3.085677581e21) / (4.0 * pi)
    rho_dm_bar = 0.264 * 4.80e-6
    d_eg = rho_dm_bar * (l_eff * 3.085677581e24) / (4.0 * pi)
    tau5_over_f5 = d_mw / (float(M) * 1.0e-21)
    t0_sec = 4.35e17
    lines += [
        f"max proton step change={worst:.2e} EeV",
        f"P4_grav_proxy(300 EeV, N14): sigma~{sigma_grav_proxy:.3e} cm^2 P4~{p4_grav_proxy:.3e}",
        f"local zmax={zmax:.9f} edge={edge:.6f} EeV l_eff={l_eff:.9f} Mpc",
        f"D_MW={d_mw:.4e} D_EG={d_eg:.4e} GeV/(cm^2 sr) MW/EG={d_mw/d_eg:.1f}x",
        f"Auger bound (M5=6e11 GeV): tau_5/f_5 >= {tau5_over_f5:.4e} s ({tau5_over_f5/t0_sec:.3e} t_0)",
        "status: pass",
    ]
    output = "\n".join(lines) + "\n"
    print(output, end="")
    path = Path("code/repo/python/outputs/23.5.9.2.txt")
    if path.parent.is_dir():
        path.write_text(output, encoding="utf8")
