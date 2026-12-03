module

public import QBDMathlib.Ch16.Defs
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

@[expose] public section

namespace QBDMathlib.Ch16
open MeasureTheory Set
open scoped Interval

theorem split_flux (q : ℝ) :
    q = max q 0 - max (-q) 0 ∧ 0 ≤ max q 0 ∧ 0 ≤ max (-q) 0 := by
  refine ⟨?_, le_max_right _ _, le_max_right _ _⟩
  rcases le_total 0 q with h | h
  · rw [max_eq_left h, max_eq_right (neg_nonpos.mpr h), sub_zero]
  · rw [max_eq_right h, max_eq_left (neg_nonneg.mpr h), zero_sub, neg_neg]

theorem integrated_flux {α : Type*} [MeasurableSpace α] {μ : Measure α}
    (q : α → ℝ) (hpos : Integrable (fun x => max (q x) 0) μ)
    (hneg : Integrable (fun x => max (-q x) 0) μ) :
    (∫ x, q x ∂μ) = (∫ x, max (q x) 0 ∂μ) - ∫ x, max (-q x) 0 ∂μ := by
  rw [← integral_sub hpos hneg]
  exact integral_congr_ae (Filter.Eventually.of_forall fun x => (split_flux (q x)).1)

theorem shell_balance (S production Φin Φout : ℝ → ℝ) {t₀ t₁ : ℝ}
    (hderiv : ∀ t ∈ uIcc t₀ t₁, HasDerivAt S (production t + Φin t - Φout t) t)
    (hint : IntervalIntegrable (fun t => Φin t - Φout t + production t) volume t₀ t₁) :
    S t₁ - S t₀ = ∫ t in t₀..t₁, (Φin t - Φout t + production t) := by
  symm
  refine intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t ht => ?_) hint
  convert hderiv t ht using 1
  ring

end QBDMathlib.Ch16
