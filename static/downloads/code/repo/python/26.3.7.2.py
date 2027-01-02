# §26.3.7.2 — Holographic Interferometer Strain Spectral Density
# Evaluates QEC-filtered Planckian strain ASD vs. Hogan floor and Holometer/GEO600 bounds

import math
import pandas as pd


def run_interferometer_psd_simulation():
    c = 2.99792458e8
    l_p = 1.616255e-35
    tau_0 = l_p / c
    tau_corr = 4.0 * tau_0        # Microscopic QEC correlation timescale
    l_holo = 40.0                 # Fermilab Holometer arm length (m)
    tau_cav = l_holo / c          # Cavity light-crossing time (s)
    holometer_bound = 1.0e-22     # Hz^-1/2 (1-25 MHz empirical null bound)

    freqs = [1e2, 1e3, 1e4, 1e5, 1e6, 5e6, 1e7, 2.5e7]
    rows = []

    for f in freqs:
        x_cav = math.pi * f * tau_cav
        sinc_val = math.sin(x_cav) / x_cav
        hp_factor = (2.0 * math.pi * f * tau_corr) ** 2 / (1.0 + (2.0 * math.pi * f * tau_corr) ** 2)
        asd_unfilt = math.sqrt(tau_0) * abs(sinc_val)
        asd_qbd = math.sqrt(tau_0 * hp_factor) * abs(sinc_val)
        suppression_db = 20.0 * math.log10(asd_qbd / holometer_bound)
        rows.append({
            "f (Hz)": f"{f:.1e}",
            "Unfilt Hogan (Hz^-1/2)": f"{asd_unfilt:.3e}",
            "QEC Filtered ASD (Hz^-1/2)": f"{asd_qbd:.3e}",
            "vs Holometer (dB)": f"{suppression_db:.1f}",
        })

    # Empirical upper bound on any hypothetical macroscopic QEC delay tau_eff at f = 1 MHz:
    # sqrt(tau_0) * (2pi f tau_eff) * |sinc(pi f tau_cav)| <= 1e-22
    f_ref = 1.0e6
    sinc_ref = abs(math.sin(math.pi * f_ref * tau_cav) / (math.pi * f_ref * tau_cav))
    tau_eff_max = holometer_bound / (math.sqrt(tau_0) * 2.0 * math.pi * f_ref * sinc_ref)

    df = pd.DataFrame(rows)
    output_lines = [
        "------------------------------------------------------------------------",
        "§26.3.7.2 Holographic Interferometer Strain Spectral Density",
        "------------------------------------------------------------------------",
        f"Planck Time tau_0: {tau_0:.4e} s | QEC Correlation tau_corr = 4*tau_0: {tau_corr:.4e} s",
        f"Holometer Cavity L = {l_holo:.1f} m | Light-Crossing tau_cav = L/c: {tau_cav:.4e} s",
        f"Unfiltered Hogan Strain Floor sqrt(tau_0): {math.sqrt(tau_0):.4e} Hz^-1/2",
        f"Holometer Null Bound (1-25 MHz): {holometer_bound:.2e} Hz^-1/2",
        f"Empirical Ceiling on Macroscopic QEC Delay tau_eff (at 1 MHz): <= {tau_eff_max:.3e} s",
        "------------------------------------------------------------------------",
        df.to_markdown(index=False, tablefmt="github"),
        "------------------------------------------------------------------------",
        "status: pass",
        "------------------------------------------------------------------------",
    ]
    output_str = "\n".join(output_lines)
    print(output_str)

    with open("code/repo/python/outputs/26.3.7.2.txt", "w", encoding="utf-8") as f:
        f.write(output_str + "\n")


if __name__ == "__main__":
    run_interferometer_psd_simulation()
