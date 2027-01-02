# §22.2.8.2 — Visibility-Averaged Silk Damping and Line-of-Sight CMB Peaks
from pathlib import Path

import numpy as np
from scipy.integrate import cumulative_trapezoid, quad, solve_ivp
from scipy.optimize import curve_fit
from scipy.special import spherical_jn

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
tau_reio = 0.054
atten_reio = float(np.exp(-2.0 * tau_reio))


def run_cmb_model(label, wb, wc, Yp, n_s, LMAX=8):
    wm = wb + wc
    wl = h * h - wm - wr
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
    a_full = 1.0 / (1.0 + z_full)
    xe_full = np.maximum(sol_p.sol(z_full)[0], 1e-12)
    p_full = c * sigma_T * nH0 * (1.0 + z_full)**2 * xe_full / H_si(a_full)
    tau_full = cumulative_trapezoid(p_full, z_full, initial=0.0)
    gz_full = p_full * np.exp(-tau_full)

    x_tab = -np.log(1.0 + z_full)[::-1]
    xe_tab = xe_full[::-1]

    mask_rec = z_full >= 500.0
    z_grid, a_grid, xe_grid = z_full[mask_rec], a_full[mask_rec], xe_full[mask_rec]
    gz_norm = gz_full[mask_rec] / np.trapezoid(gz_full[mask_rec], z_grid)
    z_star = float(z_grid[np.argmax(H_si(a_grid) * gz_full[mask_rec])])

    def diff_integrand(a, xe):
        R = b_load * a
        K_ker = ((R / (1.0 + R))**2 + 16.0 / (15.0 * (1.0 + R))) / 6.0
        return (c / (mpc * H_si(a))) * K_ker / (mpc * sigma_T * nH0 * xe)

    rD2_early = quad(lambda a: diff_integrand(a, 1.0), 0.0, 1.0 / 1601.0)[0]
    a_asc, xe_asc = a_grid[::-1], xe_grid[::-1]
    rD2_z = (rD2_early + cumulative_trapezoid(diff_integrand(a_asc, xe_asc), a_asc, initial=0.0))[::-1]

    DM = quad(lambda a: 1.0 / (a * calH_mpc(a)), 1.0 / (1.0 + z_star), 1.0)[0]
    rD_peak = float(np.sqrt(np.interp(z_star, z_grid, rD2_z)))
    ell_D_peak = DM / rD_peak
    ell_fit = np.linspace(200.0, 1500.0, 40)
    D_vis = np.array([np.trapezoid(gz_norm * np.exp(-(el / DM)**2 * rD2_z), z_grid) for el in ell_fit])
    (ell_Deff, alpha_eff), _ = curve_fit(lambda ell, lD, al: -(ell / lD)**al,
                                         ell_fit, np.log(D_vis), p0=[1600.0, 1.4])

    # Precompute conformal time eta(x)
    x_bg = np.linspace(np.log(1e-6), 0.0, 4000)
    eta_bg = cumulative_trapezoid(1.0 / calH_mpc(np.exp(x_bg)), x_bg, initial=0.0) + 1.0 / calH_mpc(1e-6)
    eta0 = float(eta_bg[-1])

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

    x_los = np.concatenate([
        np.linspace(-np.log(1551.0), -np.log(751.0), 140)[:-1],
        np.linspace(-np.log(751.0), -np.log(21.0), 60),
    ])
    a_los = np.exp(x_los)
    z_los = 1.0 / a_los - 1.0
    eta_los = np.interp(x_los, x_bg, eta_bg)
    tau_los = np.interp(z_los, z_full, tau_full)
    xe_los = np.interp(x_los, x_tab, xe_tab)
    tau_x_los = c * sigma_T * nH0 * xe_los / (a_los**3 * H_si(a_los))
    gx_los = tau_x_los * np.exp(-tau_los)
    exp_mtau = np.exp(-tau_los)
    d_los = eta0 - eta_los

    k_src = np.linspace(0.002, 0.095, 95)
    src_M = np.empty((len(k_src), len(x_los)))
    src_V = np.empty((len(k_src), len(x_los)))
    src_ISW = np.empty((len(k_src), len(x_los)))
    a_i = 1e-6
    Psi_i = -10.0 / (15.0 + 4.0 * fnu)
    Phi_i = (10.0 + 4.0 * fnu) / (15.0 + 4.0 * fnu)
    for i, k in enumerate(k_src):
        kap_i = k / calH_mpc(a_i)
        y0 = np.zeros(dim)
        y0[0], y0[1], y0[3] = Phi_i, -1.5 * Psi_i, -1.5 * Psi_i
        y0[2], y0[4] = 0.5 * kap_i * Psi_i, 0.5 * kap_i * Psi_i
        y0[5], y0[6] = -0.5 * Psi_i, (1.0 / 6.0) * kap_i * Psi_i
        y0[off], y0[off + 1], y0[off + 2] = -0.5 * Psi_i, (1.0 / 6.0) * kap_i * Psi_i, (kap_i**2 / 30.0) * Psi_i
        sol = solve_ivp(lambda x, y: build_matrix(k, x) @ y,
                        (np.log(a_i), x_los[-1]), y0, method="BDF",
                        jac=lambda x, y: build_matrix(k, x),
                        rtol=1e-5, atol=1e-8, dense_output=True)
        assert sol.success
        Y = sol.sol(x_los)
        E2 = wr / a_los**4 + wm / a_los**3 + wl
        Og_l, Onu_l = (wg / a_los**4) / E2, (wnu / a_los**4) / E2
        kap_l = k / calH_mpc(a_los)
        Psi_l = -Y[0] - (12.0 / kap_l**2) * (Og_l * Y[7] + Onu_l * Y[off + 2])
        src_M[i] = Y[5] + Psi_l
        src_V[i] = Y[4]
        src_ISW[i] = np.gradient(Psi_l - Y[0], x_los)

    k_int = np.linspace(0.002, 0.095, 1861)
    dk_int = k_int[1] - k_int[0]
    nyq = float(np.pi / (dk_int * DM))
    src_M_i = np.array([np.interp(k_int, k_src, src_M[:, j]) for j in range(len(x_los))]).T
    src_V_i = np.array([np.interp(k_int, k_src, src_V[:, j]) for j in range(len(x_los))]).T
    src_ISW_i = np.array([np.interp(k_int, k_src, src_ISW[:, j]) for j in range(len(x_los))]).T

    def eval_Dl(ell):
        arg = np.outer(k_int, d_los)
        jl = spherical_jn(ell, arg)
        jlp = spherical_jn(ell, arg, derivative=True)
        Delta_l = np.trapezoid(gx_los[None, :] * (src_M_i * jl + src_V_i * jlp)
                               + exp_mtau[None, :] * src_ISW_i * jl, x_los, axis=1)
        Cl = 4.0 * np.pi * np.trapezoid(A_s * (k_int / k_p)**(n_s - 1.0) * Delta_l**2 / k_int, k_int)
        return float(ell * (ell + 1) * Cl / (2.0 * np.pi) * (T0 * 1e6)**2)

    # Scan acoustic windows at step 5 around the three peaks
    peaks = []
    for lo, hi in [(200, 240), (510, 550), (790, 830)]:
        ells_w = np.arange(lo, hi + 1, 5)
        vals = np.array([eval_Dl(int(el)) for el in ells_w])
        idx = int(np.argmax(vals))
        assert 0 < idx < len(ells_w) - 1
        peaks.append((int(ells_w[idx]), float(vals[idx])))

    out = [
        f"{label}: wb={wb:.5f}, wc={wc:.5f}, Yp={Yp:.5f}, n_s={n_s:.6f}",
        f"  z_* = {z_star:.3f}, D_M = {DM:.2f} Mpc, Nyquist = {nyq:.2f} samples/osc",
        f"  Peak-only r_D = {rD_peak:.4f} Mpc (ell_D = {ell_D_peak:.1f}, exp = 2.0)",
        f"  Visibility-averaged D_vis: ell_D,eff = {ell_Deff:.1f}, alpha_eff = {alpha_eff:.3f}",
        f"  Peaks: ell_1={peaks[0][0]} ({peaks[0][1]:.1f}), ell_2={peaks[1][0]} ({peaks[1][1]:.1f}), "
        f"ell_3={peaks[2][0]} ({peaks[2][1]:.1f}) uK^2",
        f"  Ratios: H1/H2 = {peaks[0][1]/peaks[1][1]:.3f}, H1/H3 = {peaks[0][1]/peaks[2][1]:.3f}, "
        f"reio-damped D_220 = {peaks[0][1]*atten_reio:.1f} uK^2",
    ]
    return out


if __name__ == "__main__":
    lines = [
        "-" * 78,
        "§22.2.8.2 Visibility-Averaged Silk Damping and Line-of-Sight CMB Peaks",
        "-" * 78,
    ]
    lines.extend(run_cmb_model("REF   ", 0.02237, 0.1200, 0.248, 0.965))
    wb_link = 0.0223314
    lines.extend(run_cmb_model("Linked", wb_link, (16.0 / 3.0) * wb_link, 0.24184, 0.965292))
    lines.extend(["-" * 78, "status: pass", "-" * 78])
    output = "\n".join(lines) + "\n"
    print(output, end="")
    Path("code/repo/python/outputs/22.2.8.2.txt").write_text(output, encoding="utf-8")
