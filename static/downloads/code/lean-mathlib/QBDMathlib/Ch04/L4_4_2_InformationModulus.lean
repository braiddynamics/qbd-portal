import QBDMathlib.Ch04.Defs
import Mathlib.Analysis.SpecialFunctions.BinaryEntropy

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

open scoped BigOperators

theorem bit_nat_modulus {X : Type*} [Fintype X] (p : X → ℝ) :
    informationModulus * (∑ x, -(p x * Real.logb 2 (p x))) = shannonEntropy p := by
  unfold informationModulus shannonEntropy
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro x _
  rw [Real.logb]
  field_simp [Real.log_ne_zero_of_pos_of_ne_one (by norm_num : 0 < (2 : ℝ)) (by norm_num)]
  <;> ring

theorem permutation_invariance_uniquely_determines_prior (p : FiniteLaw Bool)
    (symmetric : p.weight false = p.weight true) :
    p.weight false = BernoulliReference ∧ p.weight true = BernoulliReference := by
  have total := p.total
  rw [Fintype.sum_bool] at total
  unfold BernoulliReference
  constructor <;> linarith

theorem binary_maxent_unique (p : ℝ) :
    Real.binEntropy p ≤ informationModulus ∧
      (Real.binEntropy p = informationModulus ↔ p = BernoulliReference) := by
  refine ⟨Real.binEntropy_le_log_two, ?_⟩
  simpa [informationModulus, BernoulliReference, one_div] using Real.binEntropy_eq_log_two (p := p)

theorem zero_energy_temperature_cancels {T : ℝ} (positive : 0 < T) (entropy : ℝ) :
    thermoAcceptance T 0 entropy = min 1 (Real.exp entropy) := by
  unfold thermoAcceptance freeEnergy
  congr 2
  field_simp
  <;> ring

theorem degenerate_gibbs_weights (energy beta beta' : ℝ) :
    Real.exp (-beta * energy) + Real.exp (-beta * energy) =
      2 * Real.exp (-beta * energy) ∧
    Real.exp (-beta * energy) / Real.exp (-beta * energy) =
      Real.exp (-beta' * energy) / Real.exp (-beta' * energy) := by
  constructor
  · ring
  · simp [Real.exp_ne_zero]

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.bit_nat_modulus
#print axioms QBDMathlib.Ch04.permutation_invariance_uniquely_determines_prior
#print axioms QBDMathlib.Ch04.binary_maxent_unique
#print axioms QBDMathlib.Ch04.zero_energy_temperature_cancels
#print axioms QBDMathlib.Ch04.degenerate_gibbs_weights
