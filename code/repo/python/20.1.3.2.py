# §20.1.3.2 — Coupled Friedmann Reheating Integration
import numpy as np
from scipy.integrate import solve_ivp
from scipy.optimize import brentq

c_fric = 6.0 / np.sqrt(2.0 * np.pi)
lam = np.e - 1.0
g_star = 106.75
M_P = 2.435e18  # Reduced Planck mass [GeV]

def F_master(rho):
    return (1.0 / 64.0 + 9.0 * rho**2) * np.exp(-c_fric * rho) - 0.5 * rho - 3.0 * lam * rho**2

rho_star = brentq(F_master, 0.01, 0.1, xtol=1e-15)
r2_min = 5.09972647565036
eta0 = 1e-7
gamma0 = r2_min * (1.0 - eta0)

def G_quad(rho):
    return gamma0 * np.maximum(0.0, rho - rho_star)**2 * np.exp(-c_fric * rho)

def H_tri_s(rho):
    return (F_master(rho) + G_quad(rho)) / (3.0 * rho)

# Locked Ch. 19 triangle-volume exit inputs at N = 55 pivot
N_L = 6844.85935168729
omega0 = M_P / N_L
rho_exit = 0.14071695937745
rho_m = 0.137404208590165
h_exit = H_tri_s(rho_exit)
h_m = H_tri_s(rho_m)
H_exit = h_exit * omega0
H_m = h_m * omega0
rho_end = 3.0 * M_P**2 * H_exit**2

def rhs(s, y):
    rho, u_rad, ne = y
    dr = F_master(rho)
    u_ex = max(0.0, (rho - rho_star) / (rho_exit - rho_star))
    du_ex = dr / (rho_exit - rho_star)
    hs = h_exit * np.sqrt(max(0.0, u_ex + u_rad))
    du_rad = -4.0 * hs * u_rad - du_ex
    return [dr, du_rad, hs]

sol9 = solve_ivp(rhs, (0.0, 40.0), [rho_exit, 0.0, 0.0], method="Radau", rtol=1e-9, atol=1e-12, dense_output=True)
sol11 = solve_ivp(rhs, (0.0, 40.0), [rho_exit, 0.0, 0.0], method="Radau", rtol=1e-11, atol=1e-14, dense_output=True)
assert sol9.success and sol11.success

s_grid = np.linspace(0.0, 40.0, 4001)
y11 = sol11.sol(s_grid)
assert float(np.max(np.abs(sol9.sol(s_grid)[1] - y11[1]))) < 1e-8

i_pk = int(np.argmax(y11[1]))
u_pk = float(y11[1, i_pk])
s_pk = float(s_grid[i_pk])
dN_pk = float(y11[2, i_pk])
T_rh_ode = (30.0 * (u_pk * rho_end) / (np.pi**2 * g_star))**0.25
T_rh_join = (90.0 / (np.pi**2 * g_star))**0.25 * np.sqrt(M_P * H_m)
rel_diff = abs(T_rh_ode - T_rh_join) / T_rh_join
assert rel_diff < 0.035

print(f"omega0 = {omega0:.6e} GeV   H_exit = {H_exit:.6e} GeV   H_m = {H_m:.6e} GeV")
print(f"peak: s = {s_pk:.2f}   dN = {dN_pk:.5f}   u_rad = {u_pk:.5f}   rho = {y11[0, i_pk]:.6f}")
print(f"T_RH (coupled ODE) = {T_rh_ode:.6e} GeV")
print(f"T_RH (eps1=2 join) = {T_rh_join:.6e} GeV   rel_diff = {100.0 * rel_diff:.2f}%")
for s_val in (0.0, 2.0, 5.0, 7.68, 15.0, 30.0):
    rv, uv, nv = sol11.sol(s_val)
    print(f"s={s_val:5.2f}  rho={rv:.6f}  u_ex={(rv-rho_star)/(rho_exit-rho_star):.5f}  u_rad={uv:.5f}  dN={nv:.5f}")
