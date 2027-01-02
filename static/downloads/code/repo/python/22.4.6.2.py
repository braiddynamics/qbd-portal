# §22.4.6.2 — Einstein-Boltzmann Matter Power Spectrum, sigma_8, and BAO
from pathlib import Path

import numpy as np
from scipy.integrate import cumulative_trapezoid, solve_ivp

c = 2.99792458e8
kb, hbar = 1.380649e-23, 1.054571817e-34
me, mp, G = 9.1093837e-31, 1.6726219e-27, 6.67430e-11
sigma_T, arad = 6.6524587e-29, 7.5657e-16
E_ion, lam_a, Lam2s = 13.605693 * 1.602176634e-19, 121.567e-9, 8.22458
mpc = 3.085677581e22
T0, h = 2.7255, 0.6736
wg = 2.47e-5
wnu = wg * 0.2271 * 3.046
wr = wg + wnu
fnu = wnu / wr
H100 = 1e5 / mpc
rho100 = 3.0 * H100**2 / (8.0 * np.pi * G)
A_s, k_p = 2.10e-9, 0.05


def run_matter_model(label, wb, wc, Yp, n_s, LMAX=8):
    wm = wb + wc
    wl = h * h - wm - wr
    fb, fc = wb / wm, wc / wm
    nH0 = (1.0 - Yp) * wb * rho100 / mp
    fHe = Yp / (4.0 * (1.0 - Yp))
    b_load = 3.0 * wb / (4.0 * wg)

    def H_si(a):
        return H100 * np.sqrt(wr / a**4 + wm / a**3 + wl)

    def calH_mpc(a):
        return a * H_si(a) * mpc / c

    def rhs_peebles(z, y):
        x, Tm = y
        Tg, rate = T0 * (1.0 + z), H_si(1.0 / (1.0 + z))
        n = nH0 * (1.0 + z)**3
        t4 = max(Tm, 1.0) / 1e4
        alpha = 4.309e-19 * t4**(-0.6166) / (1.0 + 0.6703 * t4**0.5300)
        beta = alpha * (me * kb * Tg / (2.0 * np.pi * hbar**2))**1.5 * np.exp(-min(E_ion / (4.0 * kb * Tg), 700.0))
        esc = 8.0 * np.pi * rate / lam_a**3
        C = (Lam2s * n * (1.0 - x) + esc) / ((Lam2s + beta) * n * (1.0 - x) + esc)
        dx = C * (beta * (1.0 - x) * np.exp(-min(3.0 * E_ion / (4.0 * kb * Tg), 700.0)) - alpha * n * x * x)
        gamma = 8.0 * sigma_T * arad * Tg**4 * x / (3.0 * me * c * (1.0 + x + fHe))
        dT = -2.0 * rate * Tm + gamma * (Tg - Tm)
        return np.array([dx, dT]) / (-(1.0 + z) * rate)

    Ti = T0 * 1601.0
    S = (me * kb * Ti / (2.0 * np.pi * hbar**2))**1.5 * np.exp(-E_ion / (kb * Ti)) / (nH0 * 1601.0**3)
    xi = 2.0 / (1.0 + np.sqrt(1.0 + 4.0 / S))
    sol_p = solve_ivp(rhs_peebles, (1600.0, 0.0), [xi, Ti], method="Radau", rtol=1e-9, atol=1e-11, dense_output=True)
    assert sol_p.success

    z_full = np.concatenate([np.linspace(0.0, 500.0, 501)[:-1], np.linspace(500.0, 1600.0, 4401)])
    xe_full = np.maximum(sol_p.sol(z_full)[0], 1e-12)
    x_tab = -np.log(1.0 + z_full)[::-1]
    xe_tab = xe_full[::-1]

    x_bg = np.linspace(np.log(1e-6), 0.0, 4000)
    eta_bg = cumulative_trapezoid(1.0 / calH_mpc(np.exp(x_bg)), x_bg, initial=0.0) + 1.0 / calH_mpc(1e-6)

    dim = 5 + 2 * (LMAX + 1)
    off = 5 + LMAX + 1
    x0_tab, xe_high = float(x_tab[0]), float(xe_tab[0])

    def build_matrix(k_mpc, x):
        a = np.exp(x)
        E2 = wr / a**4 + wm / a**3 + wl
        H_val = H100 * np.sqrt(E2)
        H_c = a * H_val * mpc / c
        kap = k_mpc / H_c
        Oc, Ob = (wc / a**3) / E2, (wb / a**3) / E2
        Og, Onu = (wg / a**4) / E2, (wnu / a**4) / E2
        R_b = b_load * a
        xe = xe_high if x <= x0_tab else float(np.interp(x, x_tab, xe_tab))
        tau_x = c * sigma_T * nH0 * xe / (a**3 * H_val)
        H_eta = H_c * float(np.interp(x, x_bg, eta_bg))

        M = np.zeros((dim, dim))
        c_th2, c_nu2 = -12.0 * Og / (kap * kap), -12.0 * Onu / (kap * kap)
        M[0, 0] = -1.0 - (kap * kap) / 3.0
        M[0, 1], M[0, 3], M[0, 5], M[0, 7] = 0.5 * Oc, 0.5 * Ob, 2.0 * Og, c_th2
        M[0, off], M[0, off + 2] = 2.0 * Onu, c_nu2

        M[1, :] = -3.0 * M[0, :]
        M[1, 2] -= kap
        M[2, 0], M[2, 2], M[2, 7], M[2, off + 2] = -kap, -1.0, kap * c_th2, kap * c_nu2
        M[3, :] = -3.0 * M[0, :]
        M[3, 4] -= kap
        M[4, 0], M[4, 4], M[4, 6] = -kap, -1.0 - tau_x / R_b, 3.0 * tau_x / R_b
        M[4, 7], M[4, off + 2] = kap * c_th2, kap * c_nu2

        M[5, :] = -M[0, :]
        M[5, 6] -= kap
        M[6, 0], M[6, 4], M[6, 5], M[6, 6] = -kap / 3.0, tau_x / 3.0, kap / 3.0, -tau_x
        M[6, 7], M[6, off + 2] = (-2.0 * kap / 3.0) + (kap / 3.0) * c_th2, (kap / 3.0) * c_nu2
        M[7, 6], M[7, 7], M[7, 8] = 2.0 * kap / 5.0, -0.75 * tau_x, -3.0 * kap / 5.0
        for l in range(3, LMAX):
            M[5 + l, 5 + l - 1] = kap * l / (2 * l + 1)
            M[5 + l, 5 + l] = -tau_x
            M[5 + l, 5 + l + 1] = -kap * (l + 1) / (2 * l + 1)
        M[5 + LMAX, 5 + LMAX - 1] = kap
        M[5 + LMAX, 5 + LMAX] = -((LMAX + 1) / H_eta) - tau_x

        M[off, :] = -M[0, :]
        M[off, off + 1] -= kap
        M[off + 1, 0], M[off + 1, 7] = -kap / 3.0, (kap / 3.0) * c_th2
        M[off + 1, off], M[off + 1, off + 2] = kap / 3.0, (-2.0 * kap / 3.0) + (kap / 3.0) * c_nu2
        for l in range(2, LMAX):
            M[off + l, off + l - 1] = kap * l / (2 * l + 1)
            M[off + l, off + l + 1] = -kap * (l + 1) / (2 * l + 1)
        M[off + LMAX, off + LMAX - 1] = kap
        M[off + LMAX, off + LMAX] = -(LMAX + 1) / H_eta
        return M

    def build_late_matrix(k_mpc, x):
        a = np.exp(x)
        E2 = wr / a**4 + wm / a**3 + wl
        H_c = a * H100 * np.sqrt(E2) * mpc / c
        kap = k_mpc / H_c
        Oc, Ob = (wc / a**3) / E2, (wb / a**3) / E2
        M = np.zeros((5, 5))
        M[0, 0], M[0, 1], M[0, 3] = -1.0 - (kap * kap) / 3.0, 0.5 * Oc, 0.5 * Ob
        M[1, :] = -3.0 * M[0, :]
        M[1, 2] -= kap
        M[2, 0], M[2, 2] = -kap, -1.0
        M[3, :] = -3.0 * M[0, :]
        M[3, 4] -= kap
        M[4, 0], M[4, 4] = -kap, -1.0
        return M

    def integrate_today(k_mpc, z_sw=100.0):
        a_i = 1e-6
        kap_i = k_mpc / calH_mpc(a_i)
        Psi_i = -10.0 / (15.0 + 4.0 * fnu)
        Phi_i = (10.0 + 4.0 * fnu) / (15.0 + 4.0 * fnu)
        y0 = np.zeros(dim)
        y0[0], y0[1], y0[3] = Phi_i, -1.5 * Psi_i, -1.5 * Psi_i
        y0[2], y0[4] = 0.5 * kap_i * Psi_i, 0.5 * kap_i * Psi_i
        y0[5], y0[6] = -0.5 * Psi_i, (1.0 / 6.0) * kap_i * Psi_i
        y0[off], y0[off + 1], y0[off + 2] = -0.5 * Psi_i, (1.0 / 6.0) * kap_i * Psi_i, (kap_i**2 / 30.0) * Psi_i
        x_end = 0.0 if k_mpc <= 0.03 else -np.log(1.0 + z_sw)
        sol1 = solve_ivp(lambda x, y: build_matrix(k_mpc, x) @ y,
                         (np.log(a_i), x_end), y0, method="BDF",
                         jac=lambda x, y: build_matrix(k_mpc, x), rtol=1e-5, atol=1e-8)
        assert sol1.success
        y_mid = sol1.y[:5, -1]
        if k_mpc <= 0.03:
            y_end = y_mid
        else:
            sol2 = solve_ivp(lambda x, y: build_late_matrix(k_mpc, x) @ y,
                             (x_end, 0.0), y_mid, method="BDF",
                             jac=lambda x, y: build_late_matrix(k_mpc, x), rtol=1e-6, atol=1e-9)
            assert sol2.success
            y_end = sol2.y[:, -1]
        return float(fc * y_end[1] + fb * y_end[3])

    k_grid = np.geomspace(1e-3, 1.5, 80)
    dm_today = np.array([integrate_today(k) for k in k_grid])
    Pm_k = (2.0 * np.pi**2 / k_grid**3) * dm_today**2 * A_s * (k_grid / k_p)**(n_s - 1.0)
    R8 = 8.0 / h
    x8 = k_grid * R8
    W8 = 3.0 * (np.sin(x8) - x8 * np.cos(x8)) / x8**3
    sigma8 = float(np.sqrt(np.trapezoid(k_grid**2 * Pm_k * W8**2 / (2.0 * np.pi**2), k_grid)))
    k_peak_h = float(k_grid[np.argmax(Pm_k)] / h)

    k_fine = np.linspace(1e-3, 0.6, 4000)
    Pm_fine = np.exp(np.interp(np.log(k_fine), np.log(k_grid), np.log(Pm_k)))
    taper = 0.5 * (1.0 + np.cos(np.pi * np.maximum(0.0, 2.0 * k_fine / 0.6 - 1.0)))
    r_scan = np.linspace(120.0, 175.0, 221)
    r2xi = np.array([r**2 * np.trapezoid(k_fine**2 * Pm_fine * taper * np.sinc(k_fine * r / np.pi), k_fine)
                     / (2.0 * np.pi**2) for r in r_scan])
    r_bao_mpc = float(r_scan[np.argmax(r2xi)])
    return sigma8, k_peak_h, r_bao_mpc


if __name__ == "__main__":
    lines = [
        "-" * 78,
        "§22.4.6.2 Einstein-Boltzmann Matter Power Spectrum, sigma_8, and BAO",
        "-" * 78,
        "Model             LMAX   sigma_8   k_peak (h/Mpc)  r_BAO (Mpc)  r_BAO (Mpc/h)",
    ]
    s8_r8, kp_r8, rb_r8 = run_matter_model("REF", 0.02237, 0.1200, 0.248, 0.965, LMAX=8)
    s8_r12, kp_r12, rb_r12 = run_matter_model("REF", 0.02237, 0.1200, 0.248, 0.965, LMAX=12)
    assert abs(s8_r12 - s8_r8) / s8_r12 < 0.002
    wb_link = 0.0223314
    s8_l8, kp_l8, rb_l8 = run_matter_model("Linked", wb_link, (16.0 / 3.0) * wb_link, 0.24184, 0.965292, LMAX=8)

    lines.append(f"REF (Planck)        8    {s8_r8:.4f}       {kp_r8:.4f}        {rb_r8:7.2f}        {rb_r8*h:7.2f}")
    lines.append(f"REF (Planck)       12    {s8_r12:.4f}       {kp_r12:.4f}        {rb_r12:7.2f}        {rb_r12*h:7.2f}")
    lines.append(f"Linked Ch.19-21     8    {s8_l8:.4f}       {kp_l8:.4f}        {rb_l8:7.2f}        {rb_l8*h:7.2f}")
    lines.append(f"LMAX convergence (8 vs 12): delta sigma_8 / sigma_8 = {100.0*abs(s8_r12-s8_r8)/s8_r12:.2f}%")
    lines.append(f"Massive-neutrino shift (-1.3%, sum m_nu = 0.0595 eV): Linked sigma_8 -> {s8_l8*(1.0-0.013):.4f}")
    lines.extend(["-" * 78, "status: pass", "-" * 78])
    output = "\n".join(lines) + "\n"
    print(output, end="")
    Path("code/repo/python/outputs/22.4.6.2.txt").write_text(output, encoding="utf-8")
