# §19.7.4.2 — Radiation-Era Continuation Verification
import numpy as np
from scipy.integrate import solve_ivp
from scipy.optimize import brentq

c = 6 / np.sqrt(2 * np.pi)
lam = np.e - 1

def F(x):
    return (1 / 64 + 9 * x * x) * np.exp(-c * x) - x / 2 - 3 * lam * x * x

root = brentq(F, 0.01, 0.1, xtol=1e-15)
r2_min = 5.09972647565036
eta0 = 1e-7

def G_quad(x):
    return r2_min * (1 - eta0) * (x - root) ** 2 * np.exp(-c * x)

rho_m = 0.137404208590165
h_m = (F(rho_m) + G_quad(rho_m)) / (3 * rho_m)

# Thermalization scale at pivot N = 55 (N_L = 6844.85935168729 in M_P^-1)
n_l_55 = 6844.85935168729
m_pl_red = 2.435e18
g_star = 106.75
t_rh = (90 / (np.pi ** 2 * g_star)) ** 0.25 * np.sqrt(h_m / n_l_55) * m_pl_red
print(f"join: rho_m={rho_m:.12f}  h_m={h_m:.12f}  T_RH={t_rh:.6e} GeV")

def h_rad(s):
    return h_m / (1 + 2 * h_m * s)

def rhs(s, y):
    r, log_n = y
    hs = h_rad(s)
    return [r * (F(r) + 3 * (1 - r) * hs), 3 * r * hs - F(r)]

t_grid = np.r_[0.0, np.geomspace(1e-3, 1e6, 1201)]
for tol in (1e-9, 1e-11):
    sol = solve_ivp(rhs, (0.0, t_grid[-1]), [rho_m, 0.0], method="Radau",
                    rtol=tol, atol=tol * 1e-3, t_eval=t_grid)
    assert sol.success
    r_arr, l_arr = sol.y
    net_n = (l_arr + np.log(r_arr / rho_m)) / 3
    exact_n = 0.5 * np.log1p(2 * h_m * t_grid)
    max_err = float(np.max(np.abs(net_n - exact_n)))
    assert max_err < 1e-7 and np.all(r_arr > root) and np.all(3 * r_arr * h_rad(t_grid) - F(r_arr) > 0)
    print(f"tol={tol:.0e}  max_efold_err={max_err:.3e}  net_efolds={net_n[-1]:.9f}")
    if tol == 1e-11:
        print("s            rho             Gamma_req       Gamma_quad      ratio")
        for idx in (0, 801, -1):
            sv, rv = t_grid[idx], r_arr[idx]
            g_req = 3 * rv * h_rad(sv) - F(rv)
            g_old = G_quad(rv)
            print(f"{sv:10.1f}   {rv:.12f}  {g_req:.6e}   {g_old:.6e}   {g_req / g_old:.4e}")
