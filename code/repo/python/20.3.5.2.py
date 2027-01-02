# §20.3.5.2 — Octet Mass Splitting Verification
import numpy as np

# 1. Counterexample falsifying the old double-twist pair-credit rule
# C(beta) = sum |W_i| - sum_{id i<j} 2|W_i| * 1_{|W_i| >= 2}, with W(u)=+2, W(d)=-1, c_s spectator
def C_pair(flavors, cs=5):
    w_map = {"u": 2, "d": 1, "s": cs}
    costs = [w_map[q] for q in flavors]
    total = sum(costs)
    credit = 0
    for i in range(3):
        for j in range(i + 1, 3):
            if flavors[i] == flavors[j] and costs[i] >= 2:
                credit += 2 * costs[i]
    return total - credit

dC_np = C_pair(("u", "d", "d")) - C_pair(("u", "u", "d"))
dC_Sig = C_pair(("d", "d", "s")) - C_pair(("u", "u", "s"))
dC_Xi = C_pair(("d", "s", "s")) - C_pair(("u", "s", "s"))
assert dC_np == 3 and dC_Sig == 2 and dC_Xi == -1
print(f"Old pair-credit rule: dC(n-p)={dC_np:+d}, dC(Sig--Sig+)={dC_Sig:+d}, dC(Xi--Xi0)={dC_Xi:+d} (wrong sign)")

# 2. 1-loop nf=3 QCD RG running from 2 GeV MS-bar (2.54 MeV) to constituent scale 0.85 GeV
dm_2GeV = 4.70 - 2.16
alpha_2GeV, alpha_had = 0.30, 0.55
dm_rg = dm_2GeV * (alpha_had / alpha_2GeV)**(4.0 / 9.0)
print(f"1-loop nf=3 QCD RG: (m_d - m_u)_2GeV = {dm_2GeV:.2f} MeV -> dM(0.85 GeV) = {dm_rg:.3f} MeV")

# 3. Color-hyperfine + single constituent splitting dM = 3.30 MeV (calibrated by Delta - N = 293 MeV)
M0, Ms, dM = 260.0, 450.0, 3.30
A_hyp = (2.0 / 3.0) * 293.0 * M0**2
dE_np = dM * (1.0 - A_hyp / (2.0 * M0**3))
dE_Sig = dM * (2.0 - (A_hyp / (2.0 * M0**3)) * (1.0 - 2.0 * M0 / Ms))
dE_Xi = dM * (1.0 + A_hyp / (Ms * M0**2))

# Exact Coleman-Glashow identity
cg_err = abs((dE_Sig - dE_Xi) - dE_np)
assert cg_err < 1e-12
print(f"Coleman-Glashow residual: {cg_err:.2e} MeV   (dE_strong(n-p) = {dE_np:+.3f} MeV)")

rows = [
    ("n - p", dE_np, -0.76, 1.2933),
    ("Sigma- - Sigma+", dE_Sig, +0.17, 8.079),
    ("Xi- - Xi0", dE_Xi, +0.86, 6.850),
]
print("\nDoublet          strong(MeV)   EM(MeV)   total(MeV)   PDG(MeV)")
for name, strong, em, pdg in rows:
    tot = strong + em
    print(f"{name:15s}  {strong:+10.3f}   {em:+7.2f}   {tot:+10.3f}   {pdg:+8.4f}")
