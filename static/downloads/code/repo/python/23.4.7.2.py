# §23.4.7.2 — Periodic Cancellation and Relativistic LTB Backreaction
from fractions import Fraction as F
from pathlib import Path

import numpy as np
from scipy.integrate import simpson, solve_ivp
from scipy.interpolate import CubicSpline
from scipy.special import erf


def average(poly, lo, hi):
    terms = (c * (hi ** (k + 3) - lo ** (k + 3)) / (k + 3) for k, c in enumerate(poly))
    return 3 * sum(terms) / (hi**3 - lo**3)


def square(poly):
    result = [0] * (2 * len(poly) - 1)
    for i, x in enumerate(poly):
        for j, y in enumerate(poly):
            result[i + j] += x * y
    return result


def radial(lo):
    hi = F(1)
    p, q = [1, 0, -3], [1, 0, -1]
    theta = [x + 2 * y for x, y in zip(p, q)]
    diff = [x - y for x, y in zip(p, q)]
    mean = average(theta, lo, hi)
    bare = F(2, 3) * (average(square(theta), lo, hi) - mean**2)
    shear = F(2, 3) * average(square(diff), lo, hi)
    boundary = -6 * hi**3 * lo**3 * (hi**2 - lo**2) ** 2 / (hi**3 - lo**3) ** 2
    if bare - shear != boundary:
        raise ValueError("Boundary and moment calculations disagree")
    return mean, bare, shear, boundary


def periodic_3d_check():
    n3d = 24
    lbox = 2.0 * np.pi
    grid = np.linspace(0.0, lbox, n3d, endpoint=False)
    x, y, z = np.meshgrid(grid, grid, grid, indexing="ij")
    psi = (
        0.7 * np.cos(x) * np.cos(y)
        + 0.5 * np.sin(y + 2 * z)
        - 0.4 * np.cos(2 * x - z)
        + 0.3 * np.sin(x + y + z)
    )
    psi_k = np.fft.fftn(psi)
    k1 = np.fft.fftfreq(n3d, d=lbox / (2.0 * np.pi * n3d))
    kx, ky, kz = np.meshgrid(k1, k1, k1, indexing="ij")
    kvec = [kx, ky, kz]
    vij = np.zeros((3, 3, n3d, n3d, n3d))
    for i in range(3):
        for j in range(3):
            vij[i, j] = np.fft.ifftn(-kvec[i] * kvec[j] * psi_k).real
    th = vij[0, 0] + vij[1, 1] + vij[2, 2]
    tr_v2 = sum(vij[i, j] * vij[j, i] for i in range(3) for j in range(3))
    var_t = float((2.0 / 3.0) * (np.mean(th**2) - np.mean(th) ** 2))
    sh_t = float(np.mean(tr_v2 - th**2 / 3.0))
    return var_t, sh_t, var_t - sh_t, sh_t / var_t


def ltb_void_check(n_sh):
    om, ol, ai = 0.3138, 0.6862, 1.0 / 101.0
    c_over_h0 = 2997.92458
    q = np.linspace(0.0, 35.0, n_sh)
    mass = q**3 - 0.048 * 12**3 * np.sqrt(np.pi) / 2.0 * erf((q / 12.0) ** 3)
    e_ai = np.sqrt(om / ai**3 + ol)
    r0 = ai * q
    ratio = np.ones_like(q)
    ratio[0] = 1.0 - 0.048
    ratio[1:] = mass[1:] / q[1:] ** 3
    v0 = e_ai * r0 * (1.0 - (ratio - 1.0) / 3.0)
    e_shell = np.zeros_like(q)
    e_shell[1:] = v0[1:] ** 2 - om * mass[1:] / r0[1:] - ol * r0[1:] ** 2
    k_ltb = -e_shell / c_over_h0**2
    w_ltb = 1.0 / np.sqrt(1.0 - k_ltb)
    dw_dq = CubicSpline(q, w_ltb).derivative()(q)
    m_pos = mass[1:]

    def rhs_void(a, y):
        r, v = y[: n_sh - 1], y[n_sh - 1 :]
        ea = np.sqrt(om / a**3 + ol)
        return np.r_[v, -0.5 * om * m_pos / r**2 + ol * r] / (a * ea)

    sol = solve_ivp(
        rhs_void, (ai, 1.0), np.r_[r0[1:], v0[1:]], method="DOP853", rtol=1e-12, atol=1e-14
    )
    r = np.r_[0.0, sol.y[: n_sh - 1, -1]]
    v = np.r_[0.0, sol.y[n_sh - 1 :, -1]]

    v3 = w_ltb[-1] * r[-1] ** 3 - simpson(r**3 * dw_dq, x=q)
    i_th = 3.0 * (w_ltb[-1] * r[-1] ** 2 * v[-1] - simpson(r**2 * v * dw_dq, x=q))
    i_cb = 6.0 * (w_ltb[-1] * r[-1] * v[-1] ** 2 - simpson(r * v**2 * dw_dq, x=q))
    h_d = (i_th / v3) / 3.0
    q_ltb = i_cb / v3 - 6.0 * h_d**2
    om_q = q_ltb / (6.0 * h_d**2)
    h_b = v[-1] / r[-1]
    q_lead = -(6.0 / (w_ltb[-1] * r[-1] ** 3)) * simpson(dw_dq * r * (v - h_b * r) ** 2, x=q)
    om_q_lead = q_lead / (6.0 * h_b**2)
    return (
        float(np.min(k_ltb)),
        float(np.max(np.abs(w_ltb - 1.0))),
        float(h_d),
        float(q_ltb),
        float(om_q),
        float(om_q_lead),
    )


if __name__ == "__main__":
    lines = [
        "§23.4.7.2 Periodic Cancellation and Relativistic LTB Backreaction",
        "inner radius | mean theta | variance term | shear term | Q",
    ]
    for lo in [F(0), F(1, 2)]:
        data = radial(lo)
        lines.append(" | ".join(map(str, (lo, *data))))
    if radial(F(0)) != (0, F(8, 7), F(8, 7), 0):
        raise ValueError("Full ball check failed")

    var_t, sh_t, q_t3, s_t3 = periodic_3d_check()
    if abs(q_t3) > 1e-13 or abs(s_t3 - 1.0) > 1e-13:
        raise ValueError("3D periodic cancellation failed")
    lines.append(
        f"T3_3D: 2/3Var={var_t:.10f} 2<sigma^2>={sh_t:.10f} Q_T3={q_t3:+.3e} s={s_t3:.15f}"
    )

    r401 = ltb_void_check(401)
    r1265 = ltb_void_check(1265)
    for n_sh, rv in [(401, r401), (1265, r1265)]:
        lines.append(
            f"LTB n={n_sh:4d}: min_k={rv[0]:.4e} max|W-1|={rv[1]:.4e} "
            f"H_D/H0={rv[2]:.8f} Q_LTB/H0^2={rv[3]:+.6e} "
            f"Omega_Q={rv[4]:+.6e} lead={rv[5]:+.6e}"
        )
    if abs(r1265[4] - r401[4]) / abs(r1265[4]) > 1e-5:
        raise ValueError("LTB shell convergence failed")
    if abs(r1265[4] - r1265[5]) / abs(r1265[4]) > 1e-4:
        raise ValueError("LTB O(W') analytic check failed")

    f, hv, hf = F("0.8"), F("1.2"), F("0.2")
    h = f * hv + (1 - f) * hf
    bare = 6 * (f * hv**2 + (1 - f) * hf**2 - h**2)
    if h != 1 or bare != 6 * f * (1 - f) * (hv - hf) ** 2:
        raise ValueError("Two-region variance check failed")
    lines += [
        f"two_region_algebra: H/H0={h} bare/H0^2={bare} df/dt/H0={3*f*(hv-h)} (s=1 => Omega_Q=0)",
        "status: pass",
    ]
    output = "\n".join(lines) + "\n"
    print(output, end="")
    path = Path("code/repo/python/outputs/23.4.7.2.txt")
    if path.parent.is_dir():
        path.write_text(output, encoding="utf8")
