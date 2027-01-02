# §20.2.5.2 — Strong-Washout Boltzmann ODE Integration
import numpy as np
from scipy.integrate import solve_ivp
from scipy.optimize import brentq
from scipy.special import kn

g_star = 106.75
v_ew = 174.104  # GeV (v / sqrt(2))
m_star = 1.08e-3  # eV
Y_N_eq0 = 45.0 / (np.pi**4 * g_star)
C_sph = 28.0 / 79.0
s_over_ng = 7.0402

# 3-generation neutrino masses from Ch. 9 ceiling M3 = 2.36e16 GeV
M3 = 2.36e16
m1 = (v_ew**2 / M3) * 1e9  # eV
m2 = np.sqrt(m1**2 + (7.42e-5))  # eV
m3 = np.sqrt(m1**2 + (2.453e-3))  # eV
sum_mnu = m1 + m2 + m3
M2_ceil = v_ew**2 / (m3 * 1e-9)
print(f"3-gen masses (meV): m1={m1*1e3:.3f}, m2={m2*1e3:.3f}, m3={m3*1e3:.3f}, sum={sum_mnu:.4f} eV")
print(f"Perturbative ceiling (|Y|<=1): M2 <= {M2_ceil:.4e} GeV")

def solve_boltzmann(K, z_i=0.05, z_f=40.0, thermal_init=False):
    def Y_eq(z):
        return 0.5 * Y_N_eq0 * z**2 * kn(2, z)

    def rhs(z, y):
        YN, YBL_over_eps = y
        D = K * z * kn(1, z) / kn(2, z)
        W = 0.25 * K * z**3 * kn(1, z)
        return [-D * (YN - Y_eq(z)), D * (YN - Y_eq(z)) - W * YBL_over_eps]

    y0 = [Y_eq(z_i) if thermal_init else 0.0, 0.0]
    sol = solve_ivp(rhs, (z_i, z_f), y0, method="Radau", rtol=1e-11, atol=1e-15)
    assert sol.success
    I_val = float(sol.y[1, -1])
    return I_val, I_val / Y_N_eq0

print("\nStrong-washout attractor sweep:")
for K_test in (10.19, 14.0, 20.0):
    I_z, kf_z = solve_boltzmann(K_test, thermal_init=False)
    I_t, kf_t = solve_boltzmann(K_test, thermal_init=True)
    assert abs(I_z - I_t) / I_t < 1e-3
    eps_req = 6.12e-10 / (s_over_ng * C_sph * I_t)
    M1_min = eps_req / ((3.0 / (16.0 * np.pi)) * (m3 * 1e-9 / v_ew**2) * (np.sqrt(3.0) / 2.0))
    print(f"K={K_test:5.2f}: I(zero)={I_z:.5e}, I(th)={I_t:.5e} (kappa_f={kf_t:.5f}), "
          f"eps_req={eps_req:.4e}, M1_min={M1_min:.4e} GeV")

# Concrete 2x2 Casas-Ibarra realization at K = 14.0 with arg[(Y^dag Y)_12^2] = 2*pi/3
M2_bench = 3.0e14
I_14, _ = solve_boltzmann(14.0, thermal_init=True)

def build_ci(th_r, th_i, M1_val):
    z = th_r + 1j * th_i
    R = np.array([[np.cos(z), np.sin(z)], [-np.sin(z), np.cos(z)]], dtype=complex)
    D_m = np.diag(np.sqrt([m2 * 1e-9, m3 * 1e-9]))
    D_M = np.diag(np.sqrt([M1_val, M2_bench]))
    Y = (1.0 / v_ew) * D_m @ R @ D_M
    H = Y.conj().T @ Y
    mt1 = float(np.real(H[0, 0]) * v_ew**2 / M1_val * 1e9)  # eV
    x = (M2_bench / M1_val)**2
    if x > 1e4:
        f_loop = np.sqrt(x) * (-1.5 / x - (5.0 / 6.0) / x**2 - (11.0 / 12.0) / x**3)
    else:
        f_loop = np.sqrt(x) * (1.0 - (1.0 + x) * np.log1p(1.0 / x) + 1.0 / (1.0 - x))
    # Standard nonresonant hierarchical loop factor (-3/(2*sqrt(x)) for x >> 1)
    eps1 = -1.0 / (8.0 * np.pi * np.real(H[0, 0])) * np.imag(H[0, 1]**2) * f_loop
    phase = float(np.angle(H[0, 1]**2) % (2.0 * np.pi))
    return Y, H, mt1, eps1, phase

# Fix th_r = pi/4 and solve th_i for K = mt1/m_star = 14.0, then adjust th_r for phase = 2*pi/3
# Note: for R(z), H_01 = (sqrt(M1*M2)/v^2) * (m3 - m2) * cos(z)*sin(z) ... actually (Y^dag Y)_01
# = (sqrt(M1*M2)/v^2) * [m2 cos(z*) sin(z) - m3 sin(z*) cos(z)].
# Solve (th_r, th_i) so mt1/m_star = 14.0 and arg(H_01^2) = 2*pi/3!
from scipy.optimize import root

def ci_eqs(p):
    tr, ti = p
    _, _, mt1, _, ph = build_ci(tr, ti, 4.0e10)
    return [mt1 / m_star - 14.0, ph - 2.0 * np.pi / 3.0]

sol_ci = root(ci_eqs, [0.8, 0.3], tol=1e-13)
assert sol_ci.success
tr_sol, ti_sol = sol_ci.x

# Scale M1 so eta_B = 6.12e-10
def eta_residual(log10_M1):
    _, _, _, e1, _ = build_ci(tr_sol, ti_sol, 10.0**log10_M1)
    return s_over_ng * C_sph * e1 * I_14 - 6.12e-10

M1_bench = 10.0**brentq(eta_residual, 10.0, 12.0, xtol=1e-12)
Y_ci, H_ci, mt1_ci, eps1_ci, ph_ci = build_ci(tr_sol, ti_sol, M1_bench)
eta_ci = s_over_ng * C_sph * eps1_ci * I_14
max_Y = float(np.max(np.abs(Y_ci)))
# Verify exact Type-I seesaw reconstruction: v^2 Y M^-1 Y^T = diag(m2, m3)
m_rec = v_ew**2 * Y_ci @ np.diag([1.0 / M1_bench, 1.0 / M2_bench]) @ Y_ci.T
assert np.max(np.abs(m_rec - np.diag([m2 * 1e-9, m3 * 1e-9]))) < 1e-20
assert max_Y < 1.0 and abs(ph_ci - 2.0 * np.pi / 3.0) < 1e-10 and abs(eta_ci - 6.12e-10) < 1e-14

print(f"\nCasas-Ibarra benchmark (M1={M1_bench:.4e} GeV, M2={M2_bench:.1e} GeV):")
print(f"theta = {tr_sol:.6f} + {ti_sol:.6f}i   K = {mt1_ci/m_star:.4f}   arg[(Y^dag Y)_12^2]/pi = {ph_ci/np.pi:.6f}")
print(f"max|Y_ij| = {max_Y:.5f} (< 1)   eps1 = {eps1_ci:.5e}   eta_B = {eta_ci:.6e}")
