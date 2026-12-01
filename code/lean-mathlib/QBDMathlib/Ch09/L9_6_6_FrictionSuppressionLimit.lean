module

public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Analysis.SpecialFunctions.Exp
public import Mathlib.Topology.Algebra.Order.Field
public import Mathlib.Tactic

@[expose] public section

namespace QBDMathlib.Ch09

noncomputable section

open Filter
open scoped Topology

def syndromeFriction (μ σ : ℝ) : ℝ := Real.exp (-μ * σ)

theorem friction_strictAnti {μ : ℝ} (hμ : 0 < μ) : StrictAnti (syndromeFriction μ) :=
  fun _ _ h => Real.exp_lt_exp.mpr (mul_lt_mul_of_neg_left h (neg_neg_of_pos hμ))

theorem friction_tendsto_zero {μ : ℝ} (hμ : 0 < μ) :
    Tendsto (syndromeFriction μ) atTop (𝓝 0) := by
  change Tendsto (fun σ : ℝ => Real.exp (-μ * σ)) atTop (𝓝 0)
  simpa only [Function.comp_def, neg_mul, id_eq] using
    Real.tendsto_exp_neg_atTop_nhds_zero.comp (tendsto_id.const_mul_atTop hμ)

def criticalStress (μ r : ℝ) : ℝ := -μ⁻¹ * Real.log r

theorem friction_threshold {μ r : ℝ} (hμ : 0 < μ) (hr : 0 < r) (hr₁ : r < 1) :
    0 < criticalStress μ r ∧
    (∀ σ, criticalStress μ r < σ ↔ syndromeFriction μ σ < r) ∧
    ∃! σ, syndromeFriction μ σ = r := by
  have hEq : syndromeFriction μ (criticalStress μ r) = r := by
    unfold syndromeFriction criticalStress
    rw [show -μ * (-μ⁻¹ * Real.log r) = Real.log r by field_simp, Real.exp_log hr]
  refine ⟨mul_pos_of_neg_of_neg (neg_neg_of_pos (inv_pos.mpr hμ)) (Real.log_neg hr hr₁),
    ?_, ⟨criticalStress μ r, hEq, ?_⟩⟩
  · intro σ
    have hσ : criticalStress μ r < σ ↔ syndromeFriction μ σ < syndromeFriction μ (criticalStress μ r) :=
      (friction_strictAnti hμ).lt_iff_gt.symm
    rw [hEq] at hσ
    exact hσ
  · intro σ h
    exact (friction_strictAnti hμ).injective (h.trans hEq.symm)

end

end QBDMathlib.Ch09
