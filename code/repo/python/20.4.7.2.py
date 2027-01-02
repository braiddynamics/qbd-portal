# §20.4.7.2 — Six-Species Kinetic BBN Integration
import warnings
import numpy as np
from scipy.integrate import solve_ivp, quad

warnings.simplefilter("error", RuntimeWarning)

MeV_to_s = 6.582119569e-22
M_Pl_MeV = 1.22089e22
m_e = 0.51099895
m_N = 938.9187
Q_np = 1.293332
B_d = 2.224575
tau_n = 879.4
zeta3 = 1.202056903159594
p_cut = np.sqrt(Q_np**2 - m_e**2)

def fermi_inv(x):
    if x > 700.0:
        return 0.0
    if x < -700.0:
        return 1.0
    return 1.0 / (1.0 + np.exp(x))

J0, _ = quad(lambda e: e * np.sqrt(e**2 - 1.0) * (Q_np / m_e - e)**2, 1.0, Q_np / m_e)

def weak_rates(Tg, Tnu):
    def f_np(p):
        E = np.sqrt(p**2 + m_e**2)
        t1 = (E + Q_np)**2 * fermi_inv(E / Tg) * fermi_inv(-(E + Q_np) / Tnu)
        t2 = (E - Q_np)**2 * fermi_inv(-E / Tg) * fermi_inv((E - Q_np) / Tnu)
        return p**2 * (t1 + t2) / m_e**5

    def f_pn(p):
        E = np.sqrt(p**2 + m_e**2)
        t1 = (E + Q_np)**2 * fermi_inv(-E / Tg) * fermi_inv((E + Q_np) / Tnu)
        t2 = (E - Q_np)**2 * fermi_inv(E / Tg) * fermi_inv(-(E - Q_np) / Tnu)
        return p**2 * (t1 + t2) / m_e**5

    pmax = max(35.0 * max(Tg, Tnu), p_cut + 20.0 * max(Tg, Tnu))
    r_np = (quad(f_np, 0.0, p_cut, epsrel=1e-9)[0] + quad(f_np, p_cut, pmax, epsrel=1e-9)[0]) / (J0 * tau_n)
    r_pn = (quad(f_pn, 0.0, p_cut, epsrel=1e-9)[0] + quad(f_pn, p_cut, pmax, epsrel=1e-9)[0]) / (J0 * tau_n)
    return r_np, r_pn

# Verify exact detailed balance at T = 1.0 MeV and cold free-neutron decay
rnp_1, rpn_1 = weak_rates(1.0, 1.0)
assert abs(rpn_1 / rnp_1 - np.exp(-Q_np / 1.0)) < 1e-10
rnp_cold, rpn_cold = weak_rates(0.005, 0.0035)
assert abs(rnp_cold * tau_n - 1.0) < 1e-5 and rpn_cold < 1e-50

def ee_thermo(Tg):
    ze = m_e / Tg
    if ze > 50.0:
        return 0.0, 0.0, 0.0
    xmax = 40.0 + ze

    def f_r(x):
        E = np.sqrt(x**2 + ze**2)
        return x**2 * E * fermi_inv(E)

    def f_p(x):
        E = np.sqrt(x**2 + ze**2)
        return (x**4 / (3.0 * E)) * fermi_inv(E)

    def f_d(x):
        E = np.sqrt(x**2 + ze**2)
        fe = fermi_inv(E)
        return x**2 * ze**2 * fe * (1.0 - fe)

    return quad(f_r, 0.0, xmax)[0], quad(f_p, 0.0, xmax)[0], quad(f_d, 0.0, xmax)[0]

def nuclear_rates(Tg, eta_eff):
    T9 = Tg / 0.08617333262
    hbar_c_cm = 1.973269804e-11
    n_B = eta_eff * (2.0 * zeta3 / np.pi**2) * (Tg / hbar_c_cm)**3
    NA = 6.02214076e23
    sv_pn = 4.742e4 * (1.0 - 0.8504 * T9**0.5 + 0.4895 * T9 - 0.09623 * T9**1.5 + 0.008471 * T9**2) / NA
    sv_dp = 2.65e3 * T9**(-2 / 3) * np.exp(-min(3.720 * T9**(-1 / 3), 700.0)) * (1.0 + 0.112 * T9**(1 / 3) + 1.99 * T9**(2 / 3)) / NA
    sv_ddn = 3.95e8 * T9**(-2 / 3) * np.exp(-min(4.259 * T9**(-1 / 3), 700.0)) * (1.0 + 0.098 * T9**(1 / 3) + 0.765 * T9**(2 / 3)) / NA
    sv_ddp = 4.17e8 * T9**(-2 / 3) * np.exp(-min(4.258 * T9**(-1 / 3), 700.0)) * (1.0 + 0.098 * T9**(1 / 3) + 0.518 * T9**(2 / 3)) / NA
    sv_he3n = 7.21e8 * (1.0 - 0.508 * T9**0.5 + 0.228 * T9) / NA
    sv_td = (1.063e11 * T9**(-2 / 3) * np.exp(-min(4.559 * T9**(-1 / 3) + (T9 / 0.0754)**2, 700.0))
             + 8.047e8 * T9**(-1.5) * np.exp(-min(0.4857 / T9, 700.0))) / NA
    sv_he3d = (5.021e10 * T9**(-2 / 3) * np.exp(-min(7.144 * T9**(-1 / 3) + (T9 / 0.270)**2, 700.0))
               + 3.406e8 * T9**(-1.5) * np.exp(-min(2.175 / T9, 700.0))) / NA
    lam_gd = sv_pn * (4.0 / 3.0) * (m_N * Tg / (4.0 * np.pi))**1.5 * np.exp(-min(B_d / Tg, 700.0)) / hbar_c_cm**3
    rev_he3n = sv_he3n * np.exp(-min(0.7638 / Tg, 700.0))
    return (n_B * sv_pn, lam_gd, n_B * sv_dp, n_B * sv_ddn, n_B * sv_ddp,
            n_B * sv_he3n, n_B * rev_he3n, n_B * sv_td, n_B * sv_he3d)

def run_bbn(eta_late):
    u_grid = np.linspace(np.log(1.0 / 5.0), np.log(1.0 / 0.003), 300)
    Tg_grid = np.exp(-u_grid)
    Ir0, Ip0, _ = ee_thermo(5.0)
    s_init = 1.0 + (45.0 / (2.0 * np.pi**4)) * (Ir0 + Ip0)
    dt_du = np.empty_like(u_grid)
    s_grid = np.empty_like(u_grid)
    rnp_grid = np.empty_like(u_grid)
    rpn_grid = np.empty_like(u_grid)
    for idx, Tg in enumerate(Tg_grid):
        Ir, Ip, dI = ee_thermo(Tg)
        s_fac = 1.0 + (45.0 / (2.0 * np.pi**4)) * (Ir + Ip)
        s_grid[idx] = s_fac
        Tnu = Tg * (s_fac / s_init)**(1.0 / 3.0)
        rho_tot = ((np.pi**2 / 15.0) * Tg**4 + (2.0 / np.pi**2) * Tg**4 * Ir
                   + 3.0 * (7.0 / 8.0) * (np.pi**2 / 15.0) * Tnu**4)
        H = np.sqrt(8.0 * np.pi * rho_tot / 3.0) / M_Pl_MeV / MeV_to_s
        dln_s = 3.0 + (45.0 / (2.0 * np.pi**4)) * dI / s_fac
        dt_du[idx] = dln_s / (3.0 * H)
        rnp_grid[idx], rpn_grid[idx] = weak_rates(Tg, Tnu)

    def get_rates(u):
        Tg = np.exp(-u)
        dtd = float(np.interp(u, u_grid, dt_du))
        sf = float(np.interp(u, u_grid, s_grid))
        rnp = float(np.interp(u, u_grid, rnp_grid))
        rpn = float(np.interp(u, u_grid, rpn_grid))
        return dtd, rnp, rpn, nuclear_rates(Tg, eta_late * sf)

    def rhs(u, Y):
        Yn, Yp, Yd, Yt, Yh3, Ya = Y
        dtd, rnp, rpn, (l_pn, l_gd, l_dp, l_ddn, l_ddp, l_h3n, l_tp, l_td, l_h3d) = get_rates(u)
        f_weak = rpn * Yp - rnp * Yn
        f_pn = l_pn * Yp * Yn - l_gd * Yd
        f_dp = l_dp * Yd * Yp
        f_ddn = 0.5 * l_ddn * Yd**2
        f_ddp = 0.5 * l_ddp * Yd**2
        f_h3n = l_h3n * Yh3 * Yn - l_tp * Yt * Yp
        f_td = l_td * Yt * Yd
        f_h3d = l_h3d * Yh3 * Yd
        return dtd * np.array([
            f_weak - f_pn + f_ddn - f_h3n + f_td,
            -f_weak - f_pn - f_dp + f_ddp + f_h3n + f_h3d,
            f_pn - f_dp - 2.0 * f_ddn - 2.0 * f_ddp - f_td - f_h3d,
            f_ddp + f_h3n - f_td,
            f_dp + f_ddn - f_h3n - f_h3d,
            f_td + f_h3d,
        ])

    def jac(u, Y):
        Yn, Yp, Yd, Yt, Yh3, Ya = Y
        dtd, rnp, rpn, (l_pn, l_gd, l_dp, l_ddn, l_ddp, l_h3n, l_tp, l_td, l_h3d) = get_rates(u)
        J = np.zeros((6, 6))
        J[0] = [-rnp - l_pn * Yp - l_h3n * Yh3, rpn - l_pn * Yn + l_tp * Yt, l_gd + l_ddn * Yd + l_td * Yt, l_tp * Yp + l_td * Yd, -l_h3n * Yn, 0.0]
        J[1] = [rnp - l_pn * Yp + l_h3n * Yh3, -rpn - l_pn * Yn - l_dp * Yd - l_tp * Yt, l_gd - l_dp * Yp + l_ddp * Yd + l_h3d * Yh3, -l_tp * Yp, l_h3n * Yn + l_h3d * Yd, 0.0]
        J[2] = [l_pn * Yp, l_pn * Yn - l_dp * Yd, -l_gd - l_dp * Yp - 2.0 * (l_ddn + l_ddp) * Yd - l_td * Yt - l_h3d * Yh3, -l_td * Yd, -l_h3d * Yd, 0.0]
        J[3] = [l_h3n * Yh3, -l_tp * Yt, l_ddp * Yd - l_td * Yt, -l_tp * Yp - l_td * Yd, l_h3n * Yn, 0.0]
        J[4] = [-l_h3n * Yh3, l_dp * Yd + l_tp * Yt, l_dp * Yp + l_ddn * Yd - l_h3d * Yh3, l_tp * Yp, -l_h3n * Yn - l_h3d * Yd, 0.0]
        J[5] = [0.0, 0.0, l_td * Yt + l_h3d * Yh3, l_td * Yd, l_h3d * Yd, 0.0]
        return dtd * J

    Yn0 = 1.0 / (1.0 + np.exp(Q_np / 5.0))
    sol = solve_ivp(rhs, (u_grid[0], u_grid[-1]), [Yn0, 1.0 - Yn0, 0.0, 0.0, 0.0, 0.0],
                    method="Radau", jac=jac, rtol=1e-10, atol=1e-15, dense_output=True)
    assert sol.success
    Y_end = sol.y[:, -1]
    Y_vals = sol.sol(u_grid)
    i_dp = int(np.argmax(Y_vals[2]))
    bsum = float(np.dot(Y_end, [1, 1, 2, 3, 3, 4]))
    assert abs(bsum - 1.0) < 1e-12
    return 4.0 * Y_end[5], Y_end[2] / Y_end[1], float(np.exp(-u_grid[i_dp])), float(Y_vals[2, i_dp] / Y_vals[0, i_dp]), bsum

print(f"Weak checks: detailed-balance err={abs(rpn_1/rnp_1 - np.exp(-Q_np)):.2e}, cold r_np*tau_n={rnp_cold*tau_n:.6f}")
for label, eta_v in [("Linked Ch.20 (6.10575e-10)", 6.10575e-10), ("Planck Ref   (6.12000e-10)", 6.12000e-10)]:
    Yp, DH, Td, rd, bsum = run_bbn(eta_v)
    print(f"{label}: Y_p={Yp:.5f}, D/H={DH:.4e}, T_peak(d)={Td:.4f} MeV, Yd/Yn@peak(Yd)={rd:.4f}, sum={bsum:.12f}")
