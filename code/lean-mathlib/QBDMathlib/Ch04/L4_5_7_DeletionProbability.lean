module

public import QBDMathlib.Ch04.L4_4_2_InformationModulus
public import QBD.Ch04.L4_5_7_IsolatedCycleStress
public import Mathlib.Algebra.BigOperators.Option

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

theorem deletion_baseline {T : ℝ} (temperature : 0 < T) :
    thermoAcceptance T 0 (-informationModulus) = 1 / 2 := by
  rw [zero_energy_temperature_cancels temperature, informationModulus, Real.exp_neg,
    Real.exp_log (by norm_num)]
  norm_num

theorem deletion_probability_bounds {μ catalyst s : ℝ} (cat : 0 ≤ catalyst) (stress : 0 ≤ s) :
    0 < deletionProbability μ catalyst s ∧ deletionProbability μ catalyst s ≤ 1 := by
  unfold deletionProbability deletionTension additionTension
  have product := mul_nonneg cat stress
  exact ⟨lt_min (by norm_num) (by positivity), min_le_left _ _⟩

theorem deletion_to_addition_ratio (μ catalyst s : ℝ) :
    deletionProbability μ catalyst s / additionProbability μ s =
      min (Real.exp (μ * s)) ((1 + catalyst * s) / 2) := by
  unfold deletionProbability deletionTension additionProbability additionTension
  rw [← min_div_div_right (Real.exp_pos _).le]
  congr 1
  · rw [one_div, ← Real.exp_neg]
    congr 1
    ring
  · field_simp [Real.exp_ne_zero]

theorem triangle_deletion_law (q : ℝ) (q₀ : 0 ≤ q) (q₁ : q ≤ 1) :
    (∀ x, 0 ≤ triangleDeletionWeight q x) ∧ ∑ x, triangleDeletionWeight q x = 1 := by
  constructor
  · intro x
    cases x <;> simp [triangleDeletionWeight] <;> linarith
  · rw [Fintype.sum_option]
    simp [triangleDeletionWeight]
    ring

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.deletion_baseline
#print axioms QBDMathlib.Ch04.deletion_probability_bounds
#print axioms QBDMathlib.Ch04.deletion_to_addition_ratio
#print axioms QBDMathlib.Ch04.triangle_deletion_law
