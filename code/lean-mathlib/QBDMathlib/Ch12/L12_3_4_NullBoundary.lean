module

public import QBDMathlib.Ch12.L12_3_3_CausalDrift
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.Analysis.Convex.Basic

@[expose] public section

open scoped InnerProductSpace

namespace QBDMathlib.Ch12

noncomputable def causalCone (u : Velocity) (θ : ℝ) : Set Velocity :=
  {v | ‖v‖ * Real.cos θ ≤ ⟪v, u⟫_ℝ}

noncomputable def lorentzQuadratic (u : Velocity) (θ : ℝ) (v : Velocity) : ℝ :=
  -(Real.tan θ ^ 2) * ⟪v, u⟫_ℝ ^ 2 + (‖v‖ ^ 2 - ⟪v, u⟫_ℝ ^ 2)

theorem causalCone_closed (u : Velocity) (θ : ℝ) : IsClosed (causalCone u θ) :=
  isClosed_le (continuous_norm.mul continuous_const) (continuous_id.inner continuous_const)

theorem causalCone_nonneg_combination (u : Velocity) {θ : ℝ} (hc : 0 ≤ Real.cos θ)
    {v w : Velocity} (hv : v ∈ causalCone u θ) (hw : w ∈ causalCone u θ)
    {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) :
    a • v + b • w ∈ causalCone u θ := by
  change ‖v‖ * Real.cos θ ≤ ⟪v, u⟫_ℝ at hv
  change ‖w‖ * Real.cos θ ≤ ⟪w, u⟫_ℝ at hw
  change ‖a • v + b • w‖ * Real.cos θ ≤ ⟪a • v + b • w, u⟫_ℝ
  calc
    _ ≤ (‖a • v‖ + ‖b • w‖) * Real.cos θ :=
      mul_le_mul_of_nonneg_right (norm_add_le _ _) hc
    _ = a * (‖v‖ * Real.cos θ) + b * (‖w‖ * Real.cos θ) := by
      rw [norm_smul, norm_smul, Real.norm_eq_abs, Real.norm_eq_abs,
        abs_of_nonneg ha, abs_of_nonneg hb]
      ring
    _ ≤ _ := by
      rw [inner_add_left, real_inner_smul_left, real_inner_smul_left]
      exact add_le_add (mul_le_mul_of_nonneg_left hv ha) (mul_le_mul_of_nonneg_left hw hb)

theorem causalCone_convex (u : Velocity) {θ : ℝ} (hc : 0 ≤ Real.cos θ) :
    Convex ℝ (causalCone u θ) :=
  fun _ hv _ hw _ _ ha hb _ => causalCone_nonneg_combination u hc hv hw ha hb

theorem causalCone_pointed (u : Velocity) {θ : ℝ} (hc : 0 < Real.cos θ) :
    {v | v ∈ causalCone u θ ∧ -v ∈ causalCone u θ} = {0} := by
  ext v
  change (‖v‖ * Real.cos θ ≤ ⟪v, u⟫_ℝ ∧
    ‖-v‖ * Real.cos θ ≤ ⟪-v, u⟫_ℝ) ↔ v = 0
  rw [norm_neg, inner_neg_left]
  constructor
  · rintro ⟨hv, hn⟩
    by_contra h
    have hp := mul_pos (norm_pos_iff.mpr h) hc
    linarith
  · rintro rfl
    simp

theorem acute_cos_pos {θ : ℝ} (h₁ : 0 < θ) (h₂ : θ < Real.pi / 2) :
    0 < Real.cos θ :=
  Real.cos_pos_of_mem_Ioo ⟨by linarith [Real.pi_pos], h₂⟩

private theorem quadratic_mul_cos_sq (u : Velocity) {θ : ℝ} (hc : Real.cos θ ≠ 0)
    (v : Velocity) :
    lorentzQuadratic u θ v * Real.cos θ ^ 2 =
      (‖v‖ * Real.cos θ) ^ 2 - ⟪v, u⟫_ℝ ^ 2 := by
  have ht : Real.tan θ ^ 2 * Real.cos θ ^ 2 = Real.sin θ ^ 2 := by
    rw [Real.tan_eq_sin_div_cos]
    field_simp
  unfold lorentzQuadratic
  linear_combination -⟪v, u⟫_ℝ ^ 2 * ht -
    ⟪v, u⟫_ℝ ^ 2 * Real.sin_sq_add_cos_sq θ

theorem causalCone_iff_quadratic (u v : Velocity) {θ : ℝ} (hc : 0 < Real.cos θ)
    (hv : 0 ≤ ⟪v, u⟫_ℝ) : v ∈ causalCone u θ ↔ lorentzQuadratic u θ v ≤ 0 := by
  change ‖v‖ * Real.cos θ ≤ ⟪v, u⟫_ℝ ↔ _
  have hp : 0 < Real.cos θ ^ 2 := by positivity
  calc
    _ ↔ (‖v‖ * Real.cos θ) ^ 2 ≤ ⟪v, u⟫_ℝ ^ 2 :=
      (sq_le_sq₀ (mul_nonneg (norm_nonneg _) hc.le) hv).symm
    _ ↔ lorentzQuadratic u θ v * Real.cos θ ^ 2 ≤ 0 := by
      rw [quadratic_mul_cos_sq u hc.ne', sub_nonpos]
    _ ↔ _ := by
      simpa only [zero_mul] using (mul_le_mul_iff_of_pos_right hp :
        lorentzQuadratic u θ v * Real.cos θ ^ 2 ≤ 0 * Real.cos θ ^ 2 ↔
          lorentzQuadratic u θ v ≤ 0)

theorem quadratic_eq_zero_on_boundary (u v : Velocity) {θ : ℝ} (hc : 0 < Real.cos θ)
    (hv : ‖v‖ * Real.cos θ = ⟪v, u⟫_ℝ) : lorentzQuadratic u θ v = 0 := by
  have h := quadratic_mul_cos_sq u hc.ne' v
  rw [hv, sub_self, mul_eq_zero] at h
  exact h.resolve_right (pow_ne_zero 2 hc.ne')


theorem quadratic_eq_zero_on_frontier (u v : Velocity) {θ : ℝ} (hc : 0 < Real.cos θ)
    (hv : v ∈ frontier (causalCone u θ)) : lorentzQuadratic u θ v = 0 := by
  have hm := frontier_subset_closure hv
  rw [(causalCone_closed u θ).closure_eq] at hm
  have hw : ‖v‖ * Real.cos θ ≤ ⟪v, u⟫_ℝ := hm
  refine quadratic_eq_zero_on_boundary u v hc (le_antisymm hw (le_of_not_gt ?_))
  intro hlt
  have hopen : IsOpen {w : Velocity | ‖w‖ * Real.cos θ < ⟪w, u⟫_ℝ} :=
    isOpen_lt (continuous_norm.mul continuous_const) (continuous_id.inner continuous_const)
  have hin : v ∈ interior (causalCone u θ) := by
    apply mem_interior_iff_mem_nhds.mpr
    refine Filter.mem_of_superset (hopen.mem_nhds hlt) ?_
    intro w hw
    change ‖w‖ * Real.cos θ ≤ ⟪w, u⟫_ℝ
    exact le_of_lt (show ‖w‖ * Real.cos θ < ⟪w, u⟫_ℝ from hw)
  exact hv.2 hin

end QBDMathlib.Ch12
