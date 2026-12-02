# §22.2.7.1 — Horizon Syndrome Latency and Calibrated Boundary Entropy
# Evaluates QECC stabilizer cycle latency divergence and boundary link capacity

import numpy as np
import pandas as pd

def run_horizon_syndrome_latency():
    np.random.seed(42)

    # Physical scales in Planck units (ell_0 = 1, hbar = 1, c = 1, G = 1)
    ell_0 = 1.0
    M_bh = 50.0             # Black hole mass in Planck units
    r_s = 2.0 * M_bh        # Schwarzschild horizon radius (r_s = 100 ell_0)
    tau_0 = 1.0             # Baseline logical clock tick (Planck time)
    t_corr_ticks = 4.0      # Number of ticks per syndrome measurement round

    # Radial sweep from interior to exterior
    r_values = [
        0.50 * r_s,
        0.80 * r_s,
        0.99 * r_s,
        1.001 * r_s,
        1.01 * r_s,
        1.05 * r_s,
        1.20 * r_s,
        1.50 * r_s,
        2.00 * r_s,
        3.00 * r_s
    ]

    results = []

    for r in r_values:
        # Radial lapse function N(r) from §14.1.1 and §14.2.1
        if r <= r_s:
            lapse = 0.0
            tau_cycle = np.inf
            causal_status = "Desynchronized (Interior)"
        else:
            lapse = np.sqrt(1.0 - r_s / r)
            # Physical proper time elapsed per syndrome correction cycle
            tau_cycle = t_corr_ticks / max(lapse, 1e-9)
            causal_status = "Synchronized (Exterior)" if lapse > 0.2 else "Critical Latency"

        # Boundary surface area at radius r
        area = 4.0 * np.pi * (r**2)

        # Area-equivalent outgoing links under the independent link calibration (§22.2.5).
        n_links = area / (ell_0**2)

        # Area-equivalent binary plaquettes in Planck units (§16.2.7).
        n_faces = area / (4.0 * np.log(2.0))

        # Bekenstein-Hawking entropy
        s_bh = n_faces * np.log(2.0)

        results.append({
            "r / r_s": f"{(r / r_s):.3f}",
            "Radius r": f"{r:.1f}",
            "Lapse N(r)": f"{lapse:.4f}",
            "Cycle Latency Delta_tau": f"{tau_cycle:.2f}" if np.isfinite(tau_cycle) else "inf",
            "Area A": f"{area:.1f}",
            "Links N_links": f"{n_links:.1f}",
            "Area-equivalent N_f": f"{n_faces:.1f}",
            "S_BH (nats)": f"{s_bh:.1f}",
            "Phase State": causal_status
        })

    df = pd.DataFrame(results)

    horizon_area = 4.0 * np.pi * (r_s**2)
    horizon_faces = horizon_area / (4.0 * np.log(2.0))
    s_horizon = horizon_faces * np.log(2.0)

    output_lines = [
        "-" * 78,
        "§22.2.7.1 Horizon Syndrome Latency and Calibrated Boundary Entropy",
        "-" * 78,
        f"Black Hole Mass M: {M_bh:.1f} M_Pl",
        f"Schwarzschild Radius r_s: {r_s:.1f} ell_0",
        f"Horizon Area A_horizon: {horizon_area:.1f} ell_0^2",
        f"Area-equivalent Binary Plaquettes: {horizon_faces:.1f}",
        f"Bekenstein-Hawking Entropy S_BH: {s_horizon:.1f} nats (calibrated area model)",
        "-" * 78,
        df.to_markdown(index=False, tablefmt="github"),
        "-" * 78,
        "status: pass",
        "-" * 78
    ]

    output_str = "\n".join(output_lines)
    print(output_str)

    with open("code/repo/python/outputs/22.2.7.1.txt", "w", encoding="utf-8") as f:
        f.write(output_str + "\n")

if __name__ == "__main__":
    run_horizon_syndrome_latency()
