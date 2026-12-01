module

public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Analysis.Complex.Exponential
public import Mathlib.Tactic

@[expose] public section

namespace QBDMathlib.Ch09

noncomputable section

def eftMediatorMass : ℝ := 10 ^ 15
def eftCoupling : ℝ := 1 / 42
def eftProtonMass : ℝ := 0.938
def eftHbar : ℝ := 6.582 / 10 ^ 25
def secondsPerYear : ℝ := 3.156 * 10 ^ 7
def protonLifetimeLimit : ℝ := 2.4 * 10 ^ 34

def eftWidth : ℝ := eftCoupling ^ 2 * eftProtonMass ^ 5 / eftMediatorMass ^ 4

def eftLifetime : ℝ := eftHbar / (eftWidth * secondsPerYear)

theorem eft_lifetime_bounds : 5.0664 * (10 : ℝ) ^ 31 < eftLifetime ∧
    eftLifetime < 5.0666 * (10 : ℝ) ^ 31 := by
  norm_num [eftLifetime, eftHbar, eftWidth, eftCoupling, eftProtonMass, eftMediatorMass,
    secondsPerYear]

theorem eft_lifetime_pos : 0 < eftLifetime :=
  lt_trans (by positivity) eft_lifetime_bounds.1

theorem proton_lifetime_threshold (ΔS : ℝ) :
    protonLifetimeLimit < eftLifetime * Real.exp ΔS ↔
      Real.log (protonLifetimeLimit / eftLifetime) < ΔS := by
  rw [mul_comm eftLifetime, ← div_lt_iff₀ eft_lifetime_pos,
    Real.log_lt_iff_lt_exp (div_pos (by unfold protonLifetimeLimit; positivity) eft_lifetime_pos)]

/-- Eight Taylor terms with Mathlib's certified absolute remainder bound. -/
theorem exp_taylor8_error {x : ℝ} (hx : |x| ≤ 1) :
    |Real.exp x - ∑ i ∈ Finset.range 8, x ^ i / i.factorial| ≤
      |x| ^ 8 * (9 / (40320 * 8)) := by
  have h := Real.exp_bound (n := 8) hx (by decide)
  norm_num [Nat.factorial] at h ⊢
  exact h

theorem exp_615_bounds : (468 : ℝ) < Real.exp (6.15) ∧ Real.exp (6.15) < 470 := by
  have h := exp_taylor8_error (x := (6.15 : ℝ) / 8) (by norm_num)
  obtain ⟨hu, hl⟩ := abs_sub_le_iff.mp h
  norm_num [Finset.sum_range_succ, Nat.factorial] at hu hl
  have ha : (2.15705 : ℝ) < Real.exp ((6.15 : ℝ) / 8) := by linarith
  have hb : Real.exp ((6.15 : ℝ) / 8) < 2.15708 := by linarith
  have he : Real.exp (6.15 : ℝ) = Real.exp ((6.15 : ℝ) / 8) ^ (8 : ℕ) := by
    rw [← Real.exp_nat_mul]
    congr 1
    norm_num
  rw [he]
  constructor
  · exact lt_trans (by norm_num : (468 : ℝ) < (2.15705 : ℝ) ^ (8 : ℕ))
      (pow_lt_pow_left₀ ha (by norm_num) (by decide))
  · exact lt_trans (pow_lt_pow_left₀ hb (Real.exp_pos _).le (by decide))
      (by norm_num : (2.15708 : ℝ) ^ (8 : ℕ) < 470)

theorem exp_617_bounds : (477 : ℝ) < Real.exp (6.17) ∧ Real.exp (6.17) < 479 := by
  have h := exp_taylor8_error (x := (6.17 : ℝ) / 8) (by norm_num)
  obtain ⟨hu, hl⟩ := abs_sub_le_iff.mp h
  norm_num [Finset.sum_range_succ, Nat.factorial] at hu hl
  have ha : (2.16245 : ℝ) < Real.exp ((6.17 : ℝ) / 8) := by linarith
  have hb : Real.exp ((6.17 : ℝ) / 8) < 2.16248 := by linarith
  have he : Real.exp (6.17 : ℝ) = Real.exp ((6.17 : ℝ) / 8) ^ (8 : ℕ) := by
    rw [← Real.exp_nat_mul]
    congr 1
    norm_num
  rw [he]
  constructor
  · exact lt_trans (by norm_num : (477 : ℝ) < (2.16245 : ℝ) ^ (8 : ℕ))
      (pow_lt_pow_left₀ ha (by norm_num) (by decide))
  · exact lt_trans (pow_lt_pow_left₀ hb (Real.exp_pos _).le (by decide))
      (by norm_num : (2.16248 : ℝ) ^ (8 : ℕ) < 479)

theorem proton_log_enclosure :
    6.15 < Real.log (protonLifetimeLimit / eftLifetime) ∧
      Real.log (protonLifetimeLimit / eftLifetime) < 6.17 := by
  have hL : 0 < protonLifetimeLimit := by unfold protonLifetimeLimit; positivity
  have hRatio : 0 < protonLifetimeLimit / eftLifetime := div_pos hL eft_lifetime_pos
  have hLo : (470 : ℝ) < protonLifetimeLimit / eftLifetime := by
    apply (lt_div_iff₀ eft_lifetime_pos).2
    unfold protonLifetimeLimit
    linarith [eft_lifetime_bounds.2]
  have hHi : protonLifetimeLimit / eftLifetime < (477 : ℝ) := by
    apply (div_lt_iff₀ eft_lifetime_pos).2
    unfold protonLifetimeLimit
    linarith [eft_lifetime_bounds.1]
  exact ⟨(Real.lt_log_iff_exp_lt hRatio).2 (exp_615_bounds.2.trans hLo),
    (Real.log_lt_iff_lt_exp hRatio).2 (hHi.trans exp_617_bounds.1)⟩

end

end QBDMathlib.Ch09
