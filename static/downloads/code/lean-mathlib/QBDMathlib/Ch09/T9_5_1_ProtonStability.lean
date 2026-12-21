module

public import QBDMathlib.Ch09.L9_5_2_TensionVerification
public import QBDMathlib.Ch09.L9_5_4_ActionMassProportionality
public import QBD.Ch09.L9_5_3_MinimalActionPathway

@[expose] public section

namespace QBDMathlib.Ch09

noncomputable section

open QBD.Ch09

def unsuppressedThresholdMass : ℝ :=
  eftMediatorMass * (protonLifetimeLimit / eftLifetime) ^ (1 / 4 : ℝ)

def unsuppressedEftLifetime (MX : ℝ) : ℝ := eftLifetime * (MX / eftMediatorMass) ^ 4

theorem eft_lifetime_ratio_bounds :
    473.6 < protonLifetimeLimit / eftLifetime ∧ protonLifetimeLimit / eftLifetime < 473.8 := by
  constructor
  · apply (lt_div_iff₀ eft_lifetime_pos).2
    unfold protonLifetimeLimit
    linarith [eft_lifetime_bounds.2]
  · apply (div_lt_iff₀ eft_lifetime_pos).2
    unfold protonLifetimeLimit
    linarith [eft_lifetime_bounds.1]

private theorem threshold_fourth_power :
    ((protonLifetimeLimit / eftLifetime) ^ (1 / 4 : ℝ)) ^ (4 : ℕ) =
      protonLifetimeLimit / eftLifetime := by
  have h : 0 ≤ protonLifetimeLimit / eftLifetime :=
    (lt_trans (by norm_num : (0 : ℝ) < 473.6) eft_lifetime_ratio_bounds.1).le
  rw [← Real.rpow_mul_natCast h]
  norm_num

theorem unsuppressed_threshold_enclosure :
    4.66 * 10 ^ 15 < unsuppressedThresholdMass ∧
      unsuppressedThresholdMass < 4.67 * 10 ^ 15 := by
  have hr : 0 ≤ protonLifetimeLimit / eftLifetime :=
    (lt_trans (by norm_num : (0 : ℝ) < 473.6) eft_lifetime_ratio_bounds.1).le
  have hroot := Real.rpow_nonneg hr (1 / 4 : ℝ)
  have lo : (4.66 : ℝ) ^ (4 : ℕ) < ((protonLifetimeLimit / eftLifetime) ^ (1 / 4 : ℝ)) ^ (4 : ℕ) := by
    rw [threshold_fourth_power]
    exact (by norm_num : (4.66 : ℝ) ^ 4 < 473.6).trans eft_lifetime_ratio_bounds.1
  have hi : ((protonLifetimeLimit / eftLifetime) ^ (1 / 4 : ℝ)) ^ (4 : ℕ) < (4.67 : ℝ) ^ (4 : ℕ) := by
    rw [threshold_fourth_power]
    exact eft_lifetime_ratio_bounds.2.trans (by norm_num)
  have hM : 0 < eftMediatorMass := by norm_num [eftMediatorMass]
  unfold unsuppressedThresholdMass
  constructor
  · rw [mul_comm (4.66 : ℝ)]
    exact mul_lt_mul_of_pos_left ((pow_lt_pow_iff_left₀ (by norm_num) hroot (by decide)).1 lo) hM
  · rw [mul_comm (4.67 : ℝ)]
    exact mul_lt_mul_of_pos_left ((pow_lt_pow_iff_left₀ hroot (by norm_num) (by decide)).1 hi) hM

theorem unsuppressed_eft_above_limit {MX : ℝ} (hMX : unsuppressedThresholdMass < MX) :
    protonLifetimeLimit < unsuppressedEftLifetime MX := by
  have hM : 0 < eftMediatorMass := by norm_num [eftMediatorMass]
  have hr : 0 ≤ protonLifetimeLimit / eftLifetime :=
    (lt_trans (by norm_num : (0 : ℝ) < 473.6) eft_lifetime_ratio_bounds.1).le
  have hroot : (protonLifetimeLimit / eftLifetime) ^ (1 / 4 : ℝ) < MX / eftMediatorMass := by
    apply (lt_div_iff₀ hM).2
    simpa [unsuppressedThresholdMass, mul_comm] using hMX
  have hpow := pow_lt_pow_left₀ hroot (Real.rpow_nonneg hr _) (by decide : 4 ≠ 0)
  rw [threshold_fourth_power] at hpow
  simpa [unsuppressedEftLifetime, mul_comm eftLifetime, div_mul_cancel₀ _ eft_lifetime_pos.ne']
    using mul_lt_mul_of_pos_left hpow eft_lifetime_pos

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
