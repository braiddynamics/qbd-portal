import QBDMathlib.Ch09.L9_5_2_TensionVerification
import QBDMathlib.Ch09.L9_5_4_ActionMassProportionality
import QBD.Ch09.L9_5_3_MinimalActionPathway

namespace QBDMathlib.Ch09

noncomputable section

open QBD.Ch09

theorem proton_stability (costs : ChannelCosts) (protonCost : Nat)
    (hμ : costs.positron < costs.muon) (hτ : costs.muon < costs.tau)
    (hK : costs.pion < costs.kaon) {κ a ε : ℝ}
    (hκ : 0 < κ) (ha : 0 < a) (hε : 0 < ε) (b N : ℝ)
    (suppression : Real.log (protonLifetimeLimit / eftLifetime) < instantonAction κ a b N) :
    (∀ channel, costs.change protonCost .positronPion ≤ costs.change protonCost channel ∧
      (costs.change protonCost channel = costs.change protonCost .positronPion ↔
        channel = .positronPion)) ∧
    Real.exp (-instantonAction κ a b N) =
      Real.exp (-κ * b) * Real.exp (-(κ * a / ε) * (ε * N)) ∧
    protonLifetimeLimit < eftLifetime * Real.exp (instantonAction κ a b N) :=
  ⟨positron_pion_unique_minimum costs protonCost hμ hτ hK,
    (action_mass_proportionality hκ ha hε b N).2.2,
    (proton_lifetime_threshold _).2 suppression⟩

end

end QBDMathlib.Ch09
