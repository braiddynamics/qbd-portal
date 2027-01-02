# §23.2.9.2 — 1D Vlasov-Poisson Sheet Binding and Caustic Density Cap
from pathlib import Path
import numpy as np


def evolve_sheets(m_sheets, n_steps):
    q0 = -0.5 + (np.arange(m_sheets) + 0.5) / m_sheets
    a_i, a_c, a_f = 0.05, 1.0, 5.0
    tau_i, tau_f = np.log(a_i), np.log(a_f)
    dtau = (tau_f - tau_i) / n_steps

    x = q0 - (a_i / (2.0 * np.pi * a_c)) * np.sin(2.0 * np.pi * q0)
    v_tau = -(a_i / (2.0 * np.pi * a_c)) * np.sin(2.0 * np.pi * q0)
    p = np.exp(0.5 * tau_i) * v_tau

    def accel_p(x_arr, tau):
        order = np.argsort(x_arr)
        q_ord = np.empty_like(x_arr)
        q_ord[order] = q0
        return -1.5 * np.exp(0.5 * tau) * (q_ord - x_arr)

    tau = tau_i
    ap = accel_p(x, tau)
    for _ in range(n_steps):
        p += 0.5 * dtau * ap
        tau_mid = tau + 0.5 * dtau
        x += dtau * np.exp(-0.5 * tau_mid) * p
        tau += dtau
        ap = accel_p(x, tau)
        p += 0.5 * dtau * ap

    x_zeld = q0 - (a_f / (2.0 * np.pi * a_c)) * np.sin(2.0 * np.pi * q0)
    v_final = np.exp(-0.5 * tau_f) * p
    in_core = np.abs(x) < 0.05
    u_core = np.mean(v_final[in_core])
    p_core = float(np.mean((v_final[in_core] - u_core) ** 2))
    mid = (q0 > 0.0) & (q0 <= 0.25)
    return (
        float(np.min(x_zeld[mid])),
        float(np.min(x[mid])),
        float(np.mean(in_core)),
        float(np.mean(np.abs(x_zeld) < 0.05)),
        p_core,
    )


if __name__ == "__main__":
    lines = [
        "§23.2.9.2 1D Vlasov-Poisson Sheet Binding and Caustic Density Cap",
        "M | N | zeld_min/L | vp_min/L | core_vp | core_zeld | P_core/(LH)^2",
    ]
    r400 = evolve_sheets(400, 4000)
    r800 = evolve_sheets(800, 8000)
    for m, n, r in [(400, 4000, r400), (800, 8000, r800)]:
        lines.append(
            f"{m:3d} | {n:4d} | {r[0]:+.5f} | {r[1]:+.5f} | {r[2]:.4f} | {r[3]:.4f} | {r[4]:.6f}"
        )
    if abs(r800[1]) >= 0.05 or abs(r800[0]) <= 0.50 or r800[4] <= 0.0:
        raise ValueError("Sheet binding check failed")
    if abs(r800[1] - r400[1]) > 0.002 or abs(r800[2] - r400[2]) > 0.01:
        raise ValueError("Resolution convergence failed")

    rho_m_bar = 0.3138 * 8.53e-30  # g/cm^3 at h=0.6736
    rho_caustic = 1.0e8 * rho_m_bar
    rho_pl = 5.155e93  # g/cm^3
    decades = float(np.log10(rho_pl / rho_caustic))
    lines += [
        f"caustic_cap={rho_caustic:.3e} g/cm^3 rho_Pl={rho_pl:.3e} g/cm^3 decades={decades:.2f}",
        "status: pass",
    ]
    output = "\n".join(lines) + "\n"
    print(output, end="")
    path = Path("code/repo/python/outputs/23.2.9.2.txt")
    if path.parent.is_dir():
        path.write_text(output, encoding="utf8")
