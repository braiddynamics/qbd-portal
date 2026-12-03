module
public import QBDMathlib.Ch17.L17_3_4_BosonicBRSTNilpotency
@[expose] public section

namespace QBDMathlib.Ch17

def betaGammaCharge (weight : ℝ) : ℝ := 2 * (6 * weight^2 - 6 * weight + 1)

theorem betaGamma_wick_coefficient (weight : ℝ) :
    (weight-1)^2 + weight^2 + 4*weight*(weight-1) = betaGammaCharge weight / 2 := by
  unfold betaGammaCharge
  ring

theorem betaGammaCharge_three_halves : betaGammaCharge (3/2) = 11 := by
  norm_num [betaGammaCharge]

theorem superstring_ghost_balance : bcCharge 2 + betaGammaCharge (3/2) = -15 := by
  rw [bcCharge_two, betaGammaCharge_three_halves]
  norm_num

noncomputable def superCoefficient (c r : ℝ) : ℝ := (c - 15) / 3 * (r^2 - 1/4)

theorem super_coefficient_criterion (c r : ℝ) (hr : r^2 ≠ 1/4) :
    superCoefficient c r = 0 ↔ c = 15 := by
  unfold superCoefficient
  rw [mul_eq_zero]
  have h : r^2 - 1/4 ≠ 0 := sub_ne_zero.mpr hr
  rw [or_iff_left h, div_eq_zero_iff, or_iff_left (by norm_num : (3 : ℝ) ≠ 0), sub_eq_zero]

theorem super_spin_sector_criteria (c : ℝ) :
    (superCoefficient c (3/2) = 0 ↔ c = 15) ∧
    (superCoefficient c 1 = 0 ↔ c = 15) := by
  constructor <;> apply super_coefficient_criterion <;> norm_num

theorem right_critical_dimension (D : ℝ) : D * (3/2) = 15 ↔ D = 10 := by
  constructor <;> intro h <;> linarith

end QBDMathlib.Ch17
