module

public import QBDMathlib.Ch12.L12_3_4_NullBoundary
public import Mathlib.Analysis.InnerProductSpace.Projection.FiniteDimensional
public import Mathlib.Data.Matrix.Mul

@[expose] public section

open Matrix
open scoped Matrix InnerProductSpace

namespace QBDMathlib.Ch12

noncomputable def effectiveMetric (u : Velocity) (θ : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  -(Real.tan θ ^ 2) • vecMulVec u.ofLp u.ofLp + (1 - vecMulVec u.ofLp u.ofLp)

theorem effectiveMetric_transpose (u : Velocity) (θ : ℝ) :
    (effectiveMetric u θ)ᵀ = effectiveMetric u θ := by
  simp [effectiveMetric, transpose_vecMulVec]

private theorem velocity_dot (v u : Velocity) : v.ofLp ⬝ᵥ u.ofLp = ⟪v, u⟫_ℝ := by
  simp only [EuclideanSpace.inner_eq_star_dotProduct, star_trivial, dotProduct_comm]

private theorem metric_mulVec (u v : Velocity) (θ : ℝ) :
    effectiveMetric u θ *ᵥ v.ofLp =
      v.ofLp + (-(Real.tan θ ^ 2) - 1) • (⟪v, u⟫_ℝ • u.ofLp) := by
  ext i
  have hh : (vecMulVec u.ofLp u.ofLp *ᵥ v.ofLp) i = ⟪v, u⟫_ℝ * u i := by
    simp only [mulVec, dotProduct, vecMulVec_apply]
    trans u i * ∑ j, v j * u j
    · rw [Finset.mul_sum]
      exact Finset.sum_congr rfl fun _ _ => by ring
    · rw [← velocity_dot, dotProduct]
      exact mul_comm _ _
  simp only [effectiveMetric, add_mulVec, sub_mulVec, smul_mulVec, one_mulVec,
    Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, hh]
  ring

theorem effectiveMetric_longitudinal (u : Velocity) (θ : ℝ) (hu : ‖u‖ = 1) :
    effectiveMetric u θ *ᵥ u.ofLp = -(Real.tan θ ^ 2) • u.ofLp := by
  rw [metric_mulVec, real_inner_self_eq_norm_sq, hu]
  ext i
  simp
  ring

theorem effectiveMetric_transverse (u w : Velocity) (θ : ℝ) (hw : ⟪w, u⟫_ℝ = 0) :
    effectiveMetric u θ *ᵥ w.ofLp = w.ofLp := by
  simp [metric_mulVec, hw]

theorem temporal_eigenvalue_neg {θ : ℝ} (h₁ : 0 < θ) (h₂ : θ < Real.pi / 2) :
    -(Real.tan θ ^ 2) < 0 := by
  have hp : 0 < Real.tan θ := by
    rw [Real.tan_eq_sin_div_cos]
    exact div_pos (Real.sin_pos_of_pos_of_lt_pi h₁ (by linarith [Real.pi_pos]))
      (acute_cos_pos h₁ h₂)
  exact neg_neg_of_pos (sq_pos_of_pos hp)


theorem effectiveMetric_negative_eigenspace (u v : Velocity) {θ : ℝ} (hu : ‖u‖ = 1) :
    effectiveMetric u θ *ᵥ v.ofLp = -(Real.tan θ ^ 2) • v.ofLp ↔ v ∈ ℝ ∙ u := by
  rw [Submodule.mem_span_singleton]
  constructor
  · intro h
    rw [metric_mulVec] at h
    refine ⟨⟪v, u⟫_ℝ, ?_⟩
    apply WithLp.ofLp_injective 2
    funext i
    have hi := congrFun h i
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul] at hi
    have hp : (1 + Real.tan θ ^ 2) * (v.ofLp i - ⟪v, u⟫_ℝ * u.ofLp i) = 0 := by
      linear_combination hi
    have hne : 1 + Real.tan θ ^ 2 ≠ 0 := by positivity
    exact (sub_eq_zero.mp ((mul_eq_zero.mp hp).resolve_left hne)).symm
  · rintro ⟨c, rfl⟩
    change effectiveMetric u θ *ᵥ (c • u.ofLp) = -(Real.tan θ ^ 2) • (c • u.ofLp)
    rw [mulVec_smul, effectiveMetric_longitudinal u θ hu]
    simp only [smul_smul, mul_comm c]

theorem effectiveMetric_positive_eigenspace (u v : Velocity) (θ : ℝ) (hu : ‖u‖ = 1) :
    effectiveMetric u θ *ᵥ v.ofLp = v.ofLp ↔ v ∈ (ℝ ∙ u)ᗮ := by
  rw [Submodule.mem_orthogonal_singleton_iff_inner_left]
  refine ⟨fun h => ?_, effectiveMetric_transverse u v θ⟩
  have hh := congrArg (fun w => w ⬝ᵥ u.ofLp) h
  simp only [metric_mulVec, add_dotProduct, smul_dotProduct, velocity_dot,
    real_inner_self_eq_norm_sq, hu, one_pow, smul_eq_mul, mul_one] at hh
  have hp : (-(Real.tan θ ^ 2) - 1) * ⟪v, u⟫_ℝ = 0 := by linear_combination hh
  exact (mul_eq_zero.mp hp).resolve_left (by nlinarith [sq_nonneg (Real.tan θ)])

theorem effectiveMetric_eigenspace_dimensions (u : Velocity) (hu : ‖u‖ = 1) :
    Module.finrank ℝ (ℝ ∙ u) = 1 ∧ Module.finrank ℝ (ℝ ∙ u)ᗮ = 3 := by
  have hne : u ≠ 0 := by intro h; simp [h] at hu
  have hspan : Module.finrank ℝ (ℝ ∙ u) = 1 := finrank_span_singleton hne
  refine ⟨hspan, ?_⟩
  have hsum := (ℝ ∙ u).finrank_add_finrank_orthogonal
  rw [hspan, finrank_euclideanSpace_fin] at hsum
  omega

theorem effectiveMetric_quadratic (u v : Velocity) (θ : ℝ) :
    v.ofLp ⬝ᵥ (effectiveMetric u θ *ᵥ v.ofLp) = lorentzQuadratic u θ v := by
  rw [metric_mulVec, dotProduct_add, dotProduct_smul, dotProduct_smul, velocity_dot,
    velocity_dot, real_inner_self_eq_norm_sq]
  simp only [smul_eq_mul, lorentzQuadratic]
  ring

theorem effectiveMetric_nondegenerate (u : Velocity) {θ : ℝ} (hu : ‖u‖ = 1)
    (h₁ : 0 < θ) (h₂ : θ < Real.pi / 2) (v : Velocity)
    (hv : effectiveMetric u θ *ᵥ v.ofLp = 0) : v = 0 := by
  have hh := congrArg (fun w => w ⬝ᵥ u.ofLp) hv
  simp only [metric_mulVec, add_dotProduct, smul_dotProduct, zero_dotProduct, velocity_dot,
    real_inner_self_eq_norm_sq, hu, one_pow, smul_eq_mul, mul_one] at hh
  have hprod : -(Real.tan θ ^ 2) * ⟪v, u⟫_ℝ = 0 := by linear_combination hh
  have hz := (mul_eq_zero.mp hprod).resolve_left (temporal_eigenvalue_neg h₁ h₂).ne
  rw [effectiveMetric_transverse u v θ hz] at hv
  exact WithLp.ofLp_injective _ hv

theorem effectiveMetric_doubleCone (u v : Velocity) {θ : ℝ} (h₁ : 0 < θ)
    (h₂ : θ < Real.pi / 2) :
    v.ofLp ⬝ᵥ (effectiveMetric u θ *ᵥ v.ofLp) ≤ 0 ↔
      v ∈ causalCone u θ ∨ -v ∈ causalCone u θ := by
  have hc := acute_cos_pos h₁ h₂
  have hneg : lorentzQuadratic u θ (-v) = lorentzQuadratic u θ v := by
    simp [lorentzQuadratic]
  have hforward (w : Velocity) (hw : w ∈ causalCone u θ) : 0 ≤ ⟪w, u⟫_ℝ :=
    (mul_nonneg (norm_nonneg _) hc.le).trans hw
  rw [effectiveMetric_quadratic]
  constructor
  · intro h
    rcases le_total 0 ⟪v, u⟫_ℝ with hp | hn
    · exact Or.inl ((causalCone_iff_quadratic u v hc hp).mpr h)
    · exact Or.inr ((causalCone_iff_quadratic u (-v) hc (by simpa using hn)).mpr (hneg ▸ h))
  · rintro (h | h)
    · exact (causalCone_iff_quadratic u v hc (hforward v h)).mp h
    · rw [← hneg]
      exact (causalCone_iff_quadratic u (-v) hc (hforward (-v) h)).mp h

end QBDMathlib.Ch12
