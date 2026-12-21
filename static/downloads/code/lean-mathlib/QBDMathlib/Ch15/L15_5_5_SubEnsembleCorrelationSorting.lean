module

public import QBDMathlib.Ch15.L15_5_3_InterferenceObstruction
public import QBDMathlib.Ch15.L15_5_4_BoundaryConditionedFixedPoint
public import QBDMathlib.Ch15.L15_1_5_BellStabilizerCertification

@[expose] public section

namespace QBDMathlib.Ch15

open QBDMathlib.Core.QuantumGates
open Matrix
open scoped BigOperators

theorem balanced_idler_outcomes :
    (idlerProjector (outer ketPlus) * rhoPhiPlus).trace = 1 / 2 ∧
    (idlerProjector (outer ketMinus) * rhoPhiPlus).trace = 1 / 2 ∧
    partialTraceB (condMap (idlerProjector (outer ketPlus)) rhoPhiPlus) = outer ketPlus ∧
    partialTraceB (condMap (idlerProjector (outer ketMinus)) rhoPhiPlus) = outer ketMinus := by
  refine ⟨?_, ?_, conditional_plus, conditional_minus⟩
  · rw [bell_idler_weight, ket_plus_projector.2, mul_one]
  · rw [bell_idler_weight, ket_minus_projector.2, mul_one]

noncomputable def ketTheta (θ : ℝ) : Qubit → ℂ := ![bellScale, bellScale * phaseFactor θ]

noncomputable def screenProbability (θ : ℝ) (v : Qubit → ℂ) : ℝ :=
  ‖star (ketTheta θ) ⬝ᵥ v‖ ^ 2

private theorem screen_overlaps (θ : ℝ) :
    (star (ketTheta θ) ⬝ᵥ ketPlus) = (1 + star (phaseFactor θ)) / 2 ∧
    (star (ketTheta θ) ⬝ᵥ ketMinus) = (1 - star (phaseFactor θ)) / 2 := by
  have hb := bellScale_mul_self
  constructor
  · simp [dotProduct, ketTheta, ketPlus_eq_bellScale, Fin.sum_univ_two, bellScale_conj]
    simp only [starRingEnd_apply]
    linear_combination (1 + star (phaseFactor θ)) * hb
  · simp [dotProduct, ketTheta, ketMinus, Fin.sum_univ_two, bellScale_conj]
    simp only [starRingEnd_apply]
    linear_combination (1 - star (phaseFactor θ)) * hb

theorem conditional_fringes (θ : ℝ) :
    screenProbability θ ketPlus = (1 + Real.cos θ) / 2 ∧
    screenProbability θ ketMinus = (1 - Real.cos θ) / 2 := by
  obtain ⟨hp, hm⟩ := screen_overlaps θ
  have hphase := phase_unit θ
  have hsum := phase_sum θ
  push_cast at hsum
  have e (z : ℂ) : ((‖z‖ ^ 2 : ℝ) : ℂ) = z * star z := by
    simpa only [Complex.ofReal_pow, starRingEnd_apply] using (Complex.mul_conj' z).symm
  constructor
  · apply Complex.ofReal_injective
    rw [screenProbability, hp, e]
    push_cast
    simp [star_div₀, star_add]
    simp only [starRingEnd_apply]
    linear_combination (1 / 4 : ℂ) * hphase + (1 / 4 : ℂ) * hsum
  · apply Complex.ofReal_injective
    rw [screenProbability, hm, e]
    push_cast
    simp [star_div₀, star_sub]
    simp only [starRingEnd_apply]
    linear_combination (1 / 4 : ℂ) * hphase - (1 / 4 : ℂ) * hsum

noncomputable def fringeVisibility (maximum minimum : ℝ) : ℝ :=
  (maximum - minimum) / (maximum + minimum)

theorem conditional_visibility :
    (∀ θ, 0 ≤ screenProbability θ ketPlus ∧ screenProbability θ ketPlus ≤ 1 ∧
      0 ≤ screenProbability θ ketMinus ∧ screenProbability θ ketMinus ≤ 1) ∧
    screenProbability 0 ketPlus = 1 ∧ screenProbability Real.pi ketPlus = 0 ∧
    screenProbability Real.pi ketMinus = 1 ∧ screenProbability 0 ketMinus = 0 ∧
    fringeVisibility (screenProbability 0 ketPlus) (screenProbability Real.pi ketPlus) = 1 ∧
    fringeVisibility (screenProbability Real.pi ketMinus) (screenProbability 0 ketMinus) = 1 := by
  refine ⟨fun θ => ?_, ?_⟩
  · rw [(conditional_fringes θ).1, (conditional_fringes θ).2]
    have hlo := Real.neg_one_le_cos θ
    have hhi := Real.cos_le_one θ
    exact ⟨by linarith, by linarith, by linarith, by linarith⟩
  · norm_num [(conditional_fringes 0).1, (conditional_fringes 0).2,
      (conditional_fringes Real.pi).1, (conditional_fringes Real.pi).2, fringeVisibility]

theorem aggregate_fringe (θ : ℝ) :
    (1 / 2 : ℝ) * screenProbability θ ketPlus + (1 / 2 : ℝ) * screenProbability θ ketMinus = 1 / 2 := by
  rw [(conditional_fringes θ).1, (conditional_fringes θ).2]
  ring

theorem aggregate_visibility : fringeVisibility (1 / 2) (1 / 2) = 0 := by
  norm_num [fringeVisibility]

theorem balanced_matrix_recombination :
    (1 / 2 : ℂ) • outer ketPlus + (1 / 2 : ℂ) • outer ketMinus = partialTraceB rhoPhiPlus := by
  rw [bell_partial_traceB]
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [ketPlus_eq_bellScale, ketMinus, outer, Matrix.one_apply, bellScale_star, bellScale_conj,
      bellScale_mul_self, neg_mul, mul_neg]

end QBDMathlib.Ch15
