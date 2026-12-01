module

public import QBDMathlib.Ch12.L12_2_3_DirectionalMeasures
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.Normed.Lp.MeasurableSpace
public import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap

@[expose] public section

open MeasureTheory
open scoped InnerProductSpace

namespace QBDMathlib.Ch12

abbrev Velocity := EuclideanSpace ℝ (Fin 4)

noncomputable def meanDrift {E : Type*} [Fintype E] (W : EdgeWeights E)
    (v : E → Velocity) : Velocity := ∑ e, W.prob e • v e

theorem meanDrift_margin {E : Type*} [Fintype E] (W : EdgeWeights E)
    (v : E → Velocity) (τ : Velocity) (c : ℝ) (h : ∀ e, c ≤ ⟪v e, τ⟫_ℝ) :
    c ≤ ⟪meanDrift W v, τ⟫_ℝ := by
  simp only [meanDrift, sum_inner, real_inner_smul_left]
  calc
    c = ∑ e, W.prob e * c := by rw [← Finset.sum_mul, W.sum_prob, one_mul]
    _ ≤ _ := Finset.sum_le_sum fun e _ => mul_le_mul_of_nonneg_left (h e) (W.prob_nonneg e)

theorem meanDrift_ne_zero {E : Type*} [Fintype E] (W : EdgeWeights E)
    (v : E → Velocity) (τ : Velocity) {c : ℝ} (hc : 0 < c)
    (h : ∀ e, c ≤ ⟪v e, τ⟫_ℝ) : meanDrift W v ≠ 0 := by
  intro hz
  have hh := meanDrift_margin W v τ c h
  rw [hz, inner_zero_left] at hh
  exact hc.not_ge hh

theorem integral_drift_margin (μ : Measure Velocity) [IsProbabilityMeasure μ]
    (τ : Velocity) (c : ℝ) (hv : Integrable (fun v : Velocity => v) μ)
    (h : ∀ᵐ v ∂μ, c ≤ ⟪v, τ⟫_ℝ) :
    c ≤ ⟪∫ v, v ∂μ, τ⟫_ℝ := by
  let L := (innerSL ℝ τ)
  have hi : Integrable (fun v : Velocity => L v) μ := L.integrable_comp hv
  have hm := integral_mono_ae (integrable_const c) hi
    (h.mono fun v hv => by simpa [L, real_inner_comm τ v] using hv)
  rw [integral_const, probReal_univ, one_smul, L.integral_comp_comm hv] at hm
  simpa [L, real_inner_comm τ] using hm

theorem integral_drift_ne_zero (μ : Measure Velocity) [IsProbabilityMeasure μ]
    (τ : Velocity) {c : ℝ} (hc : 0 < c) (hv : Integrable (fun v : Velocity => v) μ)
    (h : ∀ᵐ v ∂μ, c ≤ ⟪v, τ⟫_ℝ) :
    (∫ v, v ∂μ) ≠ (0 : Velocity) := by
  intro hz
  have hh := integral_drift_margin μ τ c hv h
  rw [hz, inner_zero_left] at hh
  exact hc.not_ge hh

end QBDMathlib.Ch12
