# §20.1.5.2 — Relativistic Degrees of Freedom Counting

import numpy as np
import pandas as pd

def calculate_degrees_of_freedom():
    # Two transverse states per gauge field and four real Higgs components.
    g_boson_gut = 2*(8 + 3 + 1) + 2*2
    g_fermion_gut = 6*3*2*2 + 3*2*2 + 3*2
    g_star_gut = g_boson_gut + (7/8) * g_fermion_gut  # 28 + (7/8)*90 = 106.75

    # Below QCD crossover (T ~ 100 MeV):
    # Relativistic species: photons (2), pions pi^+/-,0 (3) -> g_b = 5
    #                       e^+/- (4), mu^+/- (4), 3 neutrinos (6) -> g_f = 14
    g_boson_qcd = 2.0 + 3.0                          # Photons (2) + pions (3) = 5
    g_fermion_qcd = 4.0 + 4.0 + 6.0                  # e^+/- (4) + mu^+/- (4) + 3 neutrinos (6) = 14
    g_star_qcd = g_boson_qcd + (7/8) * g_fermion_qcd  # 5 + (7/8)*14 = 17.25

    # Low-energy BBN epoch (T ~ 1 MeV):
    # Relativistic species: photons (2), e+ e- (4), 3 neutrino-antineutrino pairs (6)
    g_boson_bbn = 2.0                                # Photons
    g_fermion_bbn = 4.0 + 6.0                        # e+ e- (4) + 3 neutrinos (6)
    g_star_bbn = g_boson_bbn + (7/8) * g_fermion_bbn  # 2.0 + (7/8)*10.0 = 10.75

    # Post-annihilation CMB epoch (T < 0.1 MeV, neutrinos decoupled):
    g_star_cmb = 2.0 + (7/8) * 6.0 * ((4/11)**(4/3))  # 2.0 + 1.363 = 3.363

    assert (g_star_gut, g_star_qcd, g_star_bbn) == (106.75, 17.25, 10.75)
    assert round(g_star_cmb, 3) == 3.363

    epochs = [
        {
            "Cosmological Epoch": "GUT / Reheating (T > 100 GeV)",
            "Bosonic Modes g_b": g_boson_gut,
            "Fermionic Modes g_f": g_fermion_gut,
            "Derived g_*": f"{g_star_gut:.2f}",
            "Standard Value": "106.75"
        },
        {
            "Cosmological Epoch": "Below QCD Crossover (T ~ 100 MeV)",
            "Bosonic Modes g_b": g_boson_qcd,
            "Fermionic Modes g_f": g_fermion_qcd,
            "Derived g_*": f"{g_star_qcd:.2f}",
            "Standard Value": "17.25"
        },
        {
            "Cosmological Epoch": "Weak Freeze-Out / BBN (T ~ 1 MeV)",
            "Bosonic Modes g_b": g_boson_bbn,
            "Fermionic Modes g_f": g_fermion_bbn,
            "Derived g_*": f"{g_star_bbn:.2f}",
            "Standard Value": "10.75"
        },
        {
            "Cosmological Epoch": "Post-e+e- Annihilation (T < 0.1 MeV)",
            "Bosonic Modes g_b": 2.00,
            "Fermionic Modes g_f": "6.00 (decoupled)",
            "Derived g_*": f"{g_star_cmb:.3f}",
            "Standard Value": "3.363"
        }
    ]

    df_epochs = pd.DataFrame(epochs)

    output_lines = [
        "-" * 72,
        "§20.1.5.2 Relativistic Degrees of Freedom Counting",
        "-" * 72,
        f"GUT Scale Relativistic Degrees of Freedom g_* (GUT): {g_star_gut:.2f}",
        f"Below QCD Crossover Degrees of Freedom g_* (100 MeV): {g_star_qcd:.2f}",
        f"Weak Freeze-Out Degrees of Freedom g_* (BBN): {g_star_bbn:.2f}",
        f"Post-Annihilation Degrees of Freedom g_* (CMB): {g_star_cmb:.3f}",
        "-" * 72,
        df_epochs.to_markdown(index=False, tablefmt="github"),
        "-" * 72,
        "status: pass",
        "-" * 72
    ]
    output_str = "\n".join(output_lines)
    print(output_str)
    with open("code/repo/python/outputs/20.1.5.2.txt", "w", encoding="utf-8") as f:
        f.write(output_str + "\n")

if __name__ == "__main__":
    calculate_degrees_of_freedom()
