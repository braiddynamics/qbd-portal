module
public import QBDMathlib.Ch17.Defs
@[expose] public section

namespace QBDMathlib.Ch17

noncomputable section

def yMinus : ℝ := (3 - 2 * Real.sqrt 2) / 2
def yPlus : ℝ := (3 + 2 * Real.sqrt 2) / 2

def thermalMass (α y : ℝ) : ℝ := (y + 1 / (4 * y) - 3) / α

theorem thermal_clear (y : ℝ) (hy : 0 < y) :
    y + 1 / (4 * y) - 3 = 0 ↔ 4 * y^2 - 12 * y + 1 = 0 := by
  have h : 4 * y ≠ 0 := by positivity
  rw [← mul_right_inj' h]
  field_simp
  ring_nf

theorem thermal_root_forms :
    yMinus = (Real.sqrt 2 - 1)^2 / 2 ∧ yPlus = (Real.sqrt 2 + 1)^2 / 2 := by
  have hs := Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)
  unfold yMinus yPlus
  constructor <;> nlinarith

theorem thermal_roots (y : ℝ) :
    y^2 - 3*y + 1/4 = (y - yPlus) * (y - yMinus) := by
  unfold yPlus yMinus
  nlinarith only [Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)]

theorem thermal_root_order : 0 < yMinus ∧ yMinus < yPlus := by
  have hp : 0 < Real.sqrt 2 := by positivity
  have hlt : Real.sqrt 2 < 3/2 := by
    nlinarith [Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)]
  unfold yMinus yPlus
  constructor <;> linarith

theorem thermal_mass_factor (α y : ℝ) (hα : 0 < α) (hy : 0 < y) :
    α * y * thermalMass α y = (y - yPlus) * (y - yMinus) := by
  rw [← thermal_roots]
  unfold thermalMass
  field_simp
  ring

theorem thermal_instability (α y : ℝ) (hα : 0 < α) (hy : 0 < y) :
    thermalMass α y < 0 ↔ yMinus < y ∧ y < yPlus := by
  have hp : 0 < α * y := mul_pos hα hy
  have h := thermal_mass_factor α y hα hy
  have hs : thermalMass α y < 0 ↔ α * y * thermalMass α y < 0 := by
    simpa only [mul_zero] using (mul_lt_mul_iff_right₀ (b := thermalMass α y) (c := 0) hp).symm
  rw [hs, h, mul_neg_iff]
  have ho := thermal_root_order.2
  constructor
  · rintro (⟨h₁, h₂⟩ | ⟨h₁, h₂⟩) <;> constructor <;> linarith
  · rintro ⟨h₁, h₂⟩
    exact Or.inr ⟨by linarith, by linarith⟩

theorem thermal_massless_roots (α y : ℝ) (hα : 0 < α) (hy : 0 < y) :
    thermalMass α y = 0 ↔ y = yMinus ∨ y = yPlus := by
  have hαy : α * y ≠ 0 := (mul_pos hα hy).ne'
  rw [← mul_right_inj' hαy, mul_zero, thermal_mass_factor α y hα hy,
    mul_eq_zero, sub_eq_zero, sub_eq_zero, or_comm]

theorem hagedorn_inverse_temperature (α : ℝ) :
    2 * Real.pi * Real.sqrt α * Real.sqrt yPlus =
      Real.pi * (2 + Real.sqrt 2) * Real.sqrt α := by
  have hs : 0 ≤ (2 + Real.sqrt 2) / 2 := by positivity
  have hq : ((2 + Real.sqrt 2) / 2)^2 = yPlus := by
    unfold yPlus
    nlinarith only [Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)]
  rw [← hq, Real.sqrt_sq hs]
  ring

end

end QBDMathlib.Ch17
