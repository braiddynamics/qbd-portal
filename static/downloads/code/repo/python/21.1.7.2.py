# §21.1.7.2 — B4 Sublink Cores, Sphaleron Portals, Freeze-Out, and Self-Scattering
from fractions import Fraction
from math import exp, expm1, gcd, log, log1p, pi, sqrt
from pathlib import Path

import numpy as np
from scipy.integrate import solve_ivp

lines = [
    "-" * 76,
    "§21.1.7.2 B4 Sublink Cores, Sphaleron Portals, Freeze-Out, and Self-Scattering",
    "-" * 76,
]

# 1. Exact alternating crossing counts and interior 3-strand cores C_B(k)
beta = [(1, +1), (2, -1), (3, +1), (2, -1)]
lines.append("k  slots  c(D_k)  lk(3,C_B)  core C_B(k)     comp(C_B)")
for k in (1, 2, 3, 4):
    slots = [1, 2, 3, 4]
    counts = {(i, j): 0 for i in range(1, 5) for j in range(i + 1, 5)}
    columns = [[] for _ in slots]
    core_word = []
    for vertex, (pos, sgn) in enumerate(beta * k):
        a, b = slots[pos - 1], slots[pos]
        counts[(min(a, b), max(a, b))] += sgn
        columns[pos - 1].append(vertex)
        columns[pos].append(vertex)
        if a != 3 and b != 3:
            c_pos = sum(1 for x in slots[:pos - 1] if x != 3) + 1
            core_word.append((c_pos, sgn))
        slots[pos - 1], slots[pos] = b, a
    length = sum(abs(v) for v in counts.values())
    assert length == 4 * k and sum(counts.values()) == 0
    assert core_word == [(1, +1), (2, +1)] * k
    if k >= 2:
        assert all(len(c) >= 2 for c in columns)
        for removed in range(length):
            paths = [set(c) - {removed} for c in columns]
            assert all(u & v for u, v in zip(paths, paths[1:]))
    lk = (counts[(1, 3)] + counts[(2, 3)] + counts[(3, 4)]) // 2
    assert lk == -k
    n_comp = gcd(k, 3)
    labels = "".join(map(str, slots))
    lines.append(
        f"{k}  {labels}   {length:6d}  {lk:9d}  (s1 s2)^{k:<7d}  {n_comp:9d}"
    )

m_p = 0.938272088  # GeV (PDG)
kappa_B = m_p / 3.0
m_B4 = 16.0 * kappa_B
ratio_exact = 16.0 / 3.0
planck_ratio = 0.1200 / 0.02237
planck_err = planck_ratio * sqrt((0.0012 / 0.1200) ** 2 + (0.00015 / 0.02237) ** 2)
rel_diff_pct = 100.0 * (ratio_exact - planck_ratio) / planck_ratio
sigma_diff = (ratio_exact - planck_ratio) / planck_err
lines.append(
    f"kappa_B = m_p/3 = {kappa_B * 1e3:.3f} MeV   m_B4 = (16/3)*m_p = {m_B4:.6f} GeV"
)
lines.append(
    f"m_B4/m_p = 16/3 = {ratio_exact:.6f} vs Planck {planck_ratio:.4f} +/- {planck_err:.4f} "
    f"({rel_diff_pct:+.2f}%, {sigma_diff:+.2f} sigma)"
)

# 2. Exact extended SM + B4 sphaleron chemical equilibrium vs cogenesis
A_mat = np.array([
    [1, -1,  0,  0,  0,  1,  0],  # u-Yukawa
    [1,  0, -1,  0,  0, -1,  0],  # d-Yukawa
    [0,  0,  0,  1, -1, -1,  0],  # e-Yukawa
    [3,  0,  0,  1,  0,  0,  0],  # EW sphaleron
    [3,  6, -3, -3, -3,  2,  0],  # Hypercharge neutrality (N_f=3, N_H=1)
    [0,  1,  2,  0,  0,  0, -1],  # Baryon portal: mu_4 = mu_uR + 2*mu_dR
], dtype=float)
sol_mu = np.r_[1.0, np.linalg.solve(A_mat[:, 1:], -A_mat[:, 0])]
mu_Q, mu_uR, mu_dR, mu_L, mu_eR, mu_H, mu_4 = [
    Fraction(v).limit_denominator(100) for v in sol_mu
]
assert mu_4 == -(mu_L + mu_H) == Fraction(33, 7)
B_val = 3 * (2 * mu_Q + mu_uR + mu_dR)
L_val = 3 * (2 * mu_L + mu_eR)
assert B_val / (B_val - L_val) == Fraction(28, 79)

lines.extend([
    "-" * 76,
    f"Extended sphaleron: mu_4/mu_Q = {mu_4}  B/mu_Q = {B_val}  C_sph = {B_val/(B_val-L_val)}",
    "Channel                   A/Y_B (exact)   Omega_c/Omega_b   vs Planck",
])
for c4, label in [
    (1, "Portal c_4=1 (1 Weyl)   "),
    (2, "Portal c_4=2 (1 Dirac)  "),
    (3, "Portal c_4=3 (3 Weyl)   "),
]:
    r_ay = c4 * mu_4 / B_val
    om = r_ay * Fraction(16, 3)
    pct = 100.0 * (float(om) - planck_ratio) / planck_ratio
    lines.append(f"{label}  {str(r_ay):>7s} = {float(r_ay):.4f}   {str(om):>5s} = {float(om):.4f}   {pct:+6.1f}%")
lines.append(
    f"Cogenesis (B-D = 0)             1 = 1.0000    16/3 = {ratio_exact:.4f}   {rel_diff_pct:+6.2f}%"
)

# 3. Asymmetric freeze-out ODE & Bullet Cluster self-scattering compliance
A_linked = 8.693e-11  # Y_B from locked Ch. 20
g_star_f = 25.0       # Near T_f ~ 200 MeV (m_B4 / 25)
c_eq = (45.0 / (2.0 * pi**4 * g_star_f)) * 2.0 * sqrt(pi / 2.0)


def solve_freezeout(A_val, lam_val, X_end=200.0):
    def y_eq(x):
        return c_eq * (x ** 1.5) * exp(-x)

    def rhs(x, y):
        ye = y_eq(x)
        return [-lam_val / (x * x) * (y[0] * (y[0] + A_val) - ye * (ye + A_val))]

    sol = solve_ivp(rhs, (10.0, X_end), [y_eq(10.0)], method="Radau", rtol=1e-11, atol=1e-25)
    assert sol.success and sol.t[-1] == X_end
    y_end = float(sol.y[0, -1])
    logq = -log1p(A_val / y_end) - A_val * lam_val / X_end
    z_inf = A_val * exp(logq) / (-expm1(logq))
    tail_width = lam_val * c_eq * c_eq * (X_end / 2.0 + 0.25) * exp(-2.0 * X_end)
    return 2.0 * y_end / A_val, 2.0 * z_inf / A_val, 2.0 * tail_width / A_val


lines.extend([
    "-" * 76,
    f"Asymmetric freeze-out (A = Y_B = {A_linked:.3e}, g_* = {g_star_f:.1f}, X = 200)",
    "lambda       2*y(X)/A       2*z_inf/A      tail width     R = (16/3)(1+2z/A)",
])
for lam_val in (5.0e11, 1.0e12, 1.4e12, 1.6e12, 2.0e12, 1.0e13):
    end_r, lo_r, w_r = solve_freezeout(A_linked, lam_val)
    lines.append(
        f"{lam_val:9.2e}   {end_r:12.5e}   {lo_r:12.5e}   {w_r:10.3e}     {ratio_exact * (1.0 + lo_r):.6f}"
    )

M_Pl = 1.22089e19            # GeV
hbar_c_cm = 1.973269804e-14  # GeV cm
GeV_to_g = 1.78266192e-24
pref = sqrt(pi / 45.0) * sqrt(g_star_f) * M_Pl * m_B4
sv_min = 1.4e12 / pref
sv_min_pb = sv_min * (hbar_c_cm ** 2) / 1e-36
lines.extend([
    "-" * 76,
    f"1% asymptotic threshold (lambda = 1.4e12): <sigma v>_min = {sv_min:.3e} GeV^-2 = {sv_min_pb:.3f} pb",
    "Geometric scale           lambda        sigma (mb)    sigma/m_B4 (cm^2/g)",
])
for name, sigma_gev2 in [
    ("Compton (pi/m_B4^2)     ", pi / (m_B4 ** 2)),
    ("Confinement (pi/0.25^2) ", pi / (0.25 ** 2)),
]:
    lam_g = pref * sigma_gev2
    sigma_cm2 = sigma_gev2 * (hbar_c_cm ** 2)
    sigma_mb = sigma_cm2 / 1e-27
    sigma_over_m = sigma_cm2 / (m_B4 * GeV_to_g)
    assert sigma_over_m < 1.0
    lines.append(f"{name}  {lam_g:10.3e}    {sigma_mb:10.4f}    {sigma_over_m:12.3e}")

lines.extend(["-" * 76, "status: pass", "-" * 76])
output = "\n".join(lines) + "\n"
print(output, end="")
Path("code/repo/python/outputs/21.1.7.2.txt").write_text(output, encoding="utf-8")
