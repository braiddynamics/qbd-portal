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

def maintenanceRate (a μ cσ cρ ρstar N : ℝ) : ℝ :=
  a * N * Real.exp (-μ * (cσ * (cρ * N - ρstar)))

def deletionRate (d N : ℝ) : ℝ := d * N

private theorem maintenance_rate_factor (a μ cσ cρ ρstar N : ℝ) :
    maintenanceRate a μ cσ cρ ρstar N =
      (a * Real.exp (μ * cσ * ρstar)) * Real.exp (-(μ * cσ * cρ) * N) * N := by
  unfold maintenanceRate
  rw [show -μ * (cσ * (cρ * N - ρstar)) =
    μ * cσ * ρstar + (-(μ * cσ * cρ) * N) by ring, Real.exp_add]
  ring

theorem maintenance_below_deletion_iff {a d μ cσ cρ ρstar N : ℝ}
    (hN : 0 < N) (ha : 0 < a) (hd : 0 < d) (hμ : 0 < μ) (hσ : 0 < cσ) (hρ : 0 < cρ) :
    maintenanceRate a μ cσ cρ ρstar N < deletionRate d N ↔
      Real.log (a * Real.exp (μ * cσ * ρstar) / d) / (μ * cσ * cρ) < N := by
  have hk : 0 < μ * cσ * cρ := by positivity
  have hr : 0 < a * Real.exp (μ * cσ * ρstar) / d := by positivity
  rw [maintenance_rate_factor, deletionRate, mul_lt_mul_iff_of_pos_right hN, neg_mul, Real.exp_neg,
    ← div_eq_mul_inv, div_lt_iff₀ (Real.exp_pos _),
    mul_comm d (Real.exp (μ * cσ * cρ * N)), ← div_lt_iff₀ hd,
    ← Real.log_lt_iff_lt_exp hr, div_lt_iff₀ hk, mul_comm N]

theorem maintenance_deletion_ratio_limit (a ρstar : ℝ) {d μ cσ cρ : ℝ}
    (hd : 0 < d) (hμ : 0 < μ) (hσ : 0 < cσ) (hρ : 0 < cρ) :
    Tendsto (fun N => maintenanceRate a μ cσ cρ ρstar N / deletionRate d N)
      atTop (𝓝 0) := by
  have hk : 0 < μ * cσ * cρ := by positivity
  have h : Tendsto (fun N : ℝ => Real.exp (-(μ * cσ * cρ) * N)) atTop (𝓝 0) :=
    friction_tendsto_zero hk
  have hm : Tendsto (fun N : ℝ => (a * Real.exp (μ * cσ * ρstar) / d) *
      Real.exp (-(μ * cσ * cρ) * N)) atTop (𝓝 0) := by
    simpa using h.const_mul (a * Real.exp (μ * cσ * ρstar) / d)
  refine hm.congr' ?_
  filter_upwards [eventually_gt_atTop (0 : ℝ)] with N hN
  rw [maintenance_rate_factor, deletionRate]
  field_simp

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
