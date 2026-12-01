module

public import QBDMathlib.Ch12.L12_2_4_RiemannSumApproximation
public import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
public import Mathlib.MeasureTheory.Measure.OpenPos
public import Mathlib.MeasureTheory.Function.LocallyIntegrable

@[expose] public section

open Filter MeasureTheory
open scoped Topology

namespace QBDMathlib.Ch12

theorem tensorAverage_field_equation {E : Type*} [Fintype E] {d : ℕ}
    (W : EdgeWeights E) (n : E → Fin d → ℝ) (G T : E → ℝ) (κ : ℝ)
    (h : ∀ e, G e = κ * T e) :
    tensorAverage W n G = κ • tensorAverage W n T := by
  ext i j
  simp only [tensorAverage, h, Matrix.smul_apply, smul_eq_mul, Finset.mul_sum]
  exact Finset.sum_congr rfl fun _ _ => by ring

/-- Test with the continuous discrepancy itself on the compact comparison space. -/
theorem pointwise_field_equation_of_weak_limits {X : Type*}
    [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X] [BorelSpace X]
    (ν : Measure X) [IsFiniteMeasure ν] [ν.IsOpenPosMeasure]
    (νt : ℕ → Measure X) (G T : X → ℝ) (Gt Tt : ℕ → X → ℝ) (κ : ℝ)
    (hG : Continuous G) (hT : Continuous T)
    (hfinite : ∀ t x, Gt t x = κ * Tt t x)
    (hweakG : ∀ φ : X → ℝ, Continuous φ →
      Tendsto (fun t => ∫ x, φ x * Gt t x ∂νt t) atTop (𝓝 (∫ x, φ x * G x ∂ν)))
    (hweakT : ∀ φ : X → ℝ, Continuous φ →
      Tendsto (fun t => ∫ x, φ x * Tt t x ∂νt t) atTop (𝓝 (∫ x, φ x * T x ∂ν))) :
    ∀ x, G x = κ * T x := by
  let D : X → ℝ := fun x => G x - κ * T x
  have hD : Continuous D := hG.sub (continuous_const.mul hT)
  have hi {f : X → ℝ} (hf : Continuous f) : Integrable f ν := by
    simpa using hf.continuousOn.integrableOn_compact' (μ := ν) isCompact_univ MeasurableSet.univ
  have heq : (∫ x, D x * G x ∂ν) = κ * ∫ x, D x * T x ∂ν := by
    apply tendsto_nhds_unique (hweakG D hD)
    convert (hweakT D hD).const_mul κ using 1
    funext t
    rw [← integral_const_mul]
    refine integral_congr_ae (Eventually.of_forall fun x => ?_)
    change D x * Gt t x = κ * (D x * Tt t x)
    rw [hfinite]
    ring
  have hsq : (∫ x, D x ^ 2 ∂ν) = 0 := by
    have hp : (fun x => D x ^ 2) = fun x => D x * G x - κ * (D x * T x) := by
      funext x
      unfold D
      ring
    have hDG : Integrable (fun x => D x * G x) ν := hi (hD.mul hG)
    have hDT : Integrable (fun x => D x * T x) ν := hi (hD.mul hT)
    rw [hp, integral_sub hDG (hDT.const_mul κ), integral_const_mul, heq, sub_self]
  intro x
  by_contra hx
  have hne : D x ≠ 0 := sub_ne_zero.mpr hx
  have hs : IsOpen (Function.support fun x => D x ^ 2) :=
    isOpen_ne_fun (hD.pow 2) continuous_const
  have hp : 0 < ν (Function.support fun x => D x ^ 2) :=
    hs.measure_pos ν ⟨x, pow_ne_zero 2 hne⟩
  have := (integral_pos_iff_support_of_nonneg (fun x => sq_nonneg (D x))
    (hi (hD.pow 2))).mpr hp
  linarith

end QBDMathlib.Ch12
