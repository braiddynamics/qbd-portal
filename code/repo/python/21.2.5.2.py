# §21.2.5.2 — Null-Cone Sequestering, Homeostasis, and Horizon Plaquette Capacity
from math import exp, log, pi, sqrt
from pathlib import Path

import numpy as np
from scipy.integrate import solve_ivp
from scipy.optimize import brentq

lines = [
    "-" * 76,
    "§21.2.5.2 Null-Cone Sequestering, Homeostasis, and Horizon Plaquette Capacity",
    "-" * 76,
]

# 1. Exact null-cone trace-free sequestering of local vacuum stress (units of V_local = M_Pl^4)
eta_metric = np.diag([-1.0, 1.0, 1.0, 1.0])
M_Pl = 1.22089e19  # GeV
T_vac_unit = -eta_metric  # T_vac / V_local = -g_munu
null_vectors = [
    np.array([1.0, 1.0, 0.0, 0.0]),
    np.array([5.0, 3.0, 4.0, 0.0]),
    np.array([3.0, 2.0, 2.0, 1.0]),
]
max_null_contraction = max(abs(float(k @ T_vac_unit @ k)) for k in null_vectors)
T_tracefree = T_vac_unit - 0.25 * np.trace(eta_metric @ T_vac_unit) * eta_metric
max_tf_entry = float(np.max(np.abs(T_tracefree)))
assert max_null_contraction == 0.0 and max_tf_entry == 0.0
lines.append(
    f"Null-cone UV sequestering (T_vac/V_local = -g): "
    f"max |k^T (-g) k| = {max_null_contraction:.2e}, max |T_tf| = {max_tf_entry:.2e}"
)

# 2. Canonical Master Equation homeostasis and relaxation continuity bound
seed, b, lam = 1.0 / 64.0, 6.0 / sqrt(2.0 * pi), exp(1.0) - 1.0
matter, vacuum = 0.3138, 0.6862


def birth(rho):
    return (seed + 9.0 * rho * rho) * np.exp(-b * rho)


def loss(rho):
    return rho / 2.0 + 3.0 * lam * rho * rho


def flux(rho):
    return birth(rho) - loss(rho)


star = brentq(flux, 0.037, 0.038, xtol=1e-15)
J = exp(-b * star) * (18.0 * star - b * (seed + 9.0 * star * star)) - 0.5 - 6.0 * lam * star
assert J < 0.0 and abs(flux(star)) < 1e-15
lines.append(f"rho* = {star:.12f}   J = {J:.12f}")
lines.append(f"J_+(rho*) = {birth(star):.11f}   J_-(rho*) = {loss(star):.11f}")

u0, clock = -log(11.0), 1.0e4


def E_rate(u):
    return np.sqrt(matter * np.exp(-3.0 * u) + vacuum)


def drift(u, rho):
    return clock * flux(rho) / E_rate(u)


sol = solve_ivp(
    drift, (u0, 0.0), [1.01 * star], method="Radau",
    rtol=1e-12, atol=1e-15, dense_output=True
)
assert sol.success and sol.t[-1] == 0.0
lines.extend(["-" * 76, "Transient relaxation continuity check (1% excess at a = 1/11)"])
lines.append("a             rho_3           |w + 1|")
for a in (1.0 / 11.0, 0.095, 0.1, 0.25, 1.0):
    t = u0 if a == 1.0 / 11.0 else log(a)
    r_val = float(sol.sol(t)[0])
    dev = abs(float(drift(t, r_val)) / (3.0 * r_val))
    label = f"{dev:.7e}" if dev >= 1e-10 else "<1e-10"
    lines.append(f"{a:.9f}   {r_val:.10f}    {label}")
assert abs(r_val - star) < 1e-12 and dev < 1e-10

# 3. Global de Sitter binary-plaquette capacity and Sorkin 4-volume scale
H0_s = 67.36 * 1000.0 / 3.085677581e22
H0 = H0_s * 6.582119569e-25  # GeV
H_inf = H0 * sqrt(vacuum)
L_dS = 1.0 / H_inf
rho_crit = 3.0 * (M_Pl ** 2) * (H0 ** 2) / (8.0 * pi)
rho_L = vacuum * rho_crit
N_f_max = (3.0 / (8.0 * log(2.0))) * (M_Pl ** 4 / rho_L)
S_dS = N_f_max * log(2.0)
# Sorkin 4-volume Poisson fluctuation scale for V_4 ~ H_0^-4
V_4 = H0 ** (-4)
delta_rho_sorkin = (M_Pl ** 2) / sqrt(V_4)

lines.extend([
    "-" * 76,
    f"H_0 = {H0:.9e} GeV   H_inf = {H_inf:.9e} GeV   L_dS = {L_dS:.9e} GeV^-1",
    f"rho_Lambda = {rho_L:.9e} GeV^4 = {rho_L / M_Pl**4:.9e} M_Pl^4",
    f"N_f^max = {N_f_max:.6e} binary plaquettes   S_dS/k_B = {S_dS:.6e} nats",
    f"Sorkin scale M_Pl^2 / sqrt(H_0^-4) = {delta_rho_sorkin:.6e} GeV^4 = {delta_rho_sorkin / M_Pl**4:.6e} M_Pl^4",
    "-" * 76,
    "status: pass",
    "-" * 76,
])
output = "\n".join(lines) + "\n"
print(output, end="")
Path("code/repo/python/outputs/21.2.5.2.txt").write_text(output, encoding="utf-8")
