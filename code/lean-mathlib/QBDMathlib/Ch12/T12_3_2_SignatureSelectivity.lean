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

private theorem symmetric_quadratic_add_smul
    {M : Matrix (Fin 4) (Fin 4) ℝ} (hM : Mᵀ = M)
    (x y : Fin 4 → ℝ) (a b : ℝ) :
    (a • x + b • y) ⬝ᵥ (M *ᵥ (a • x + b • y)) =
      a ^ 2 * (x ⬝ᵥ (M *ᵥ x)) + 2 * a * b * (x ⬝ᵥ (M *ᵥ y)) +
        b ^ 2 * (y ⬝ᵥ (M *ᵥ y)) := by
  have hsym := dotProduct_transpose_mulVec M x y
  rw [hM] at hsym
  simp only [mulVec_add, mulVec_smul, add_dotProduct, dotProduct_add, smul_dotProduct,
    dotProduct_smul, smul_eq_mul, ← hsym]
  ring

theorem null_cone_determines_metric_up_to_scale
    (u : Velocity) {θ : ℝ} (hu : ‖u‖ = 1) (h₁ : 0 < θ) (h₂ : θ < Real.pi / 2)
    (M : Matrix (Fin 4) (Fin 4) ℝ) (hM : Mᵀ = M)
    (hnull : ∀ n : Velocity, ‖n‖ = 1 → ⟪n, u⟫_ℝ = 0 →
      (u + Real.tan θ • n).ofLp ⬝ᵥ (M *ᵥ (u + Real.tan θ • n).ofLp) = 0 ∧
      (u - Real.tan θ • n).ofLp ⬝ᵥ (M *ᵥ (u - Real.tan θ • n).ofLp) = 0) :
    let c := -(u.ofLp ⬝ᵥ (M *ᵥ u.ofLp)) / Real.tan θ ^ 2
    (∀ n : Velocity, ⟪n, u⟫_ℝ = 0 → u.ofLp ⬝ᵥ (M *ᵥ n.ofLp) = 0) ∧
    (∀ n : Velocity, ⟪n, u⟫_ℝ = 0 → n.ofLp ⬝ᵥ (M *ᵥ n.ofLp) = c * ‖n‖ ^ 2) ∧
    M = c • effectiveMetric u θ := by
  intro c
  have htSq : 0 < Real.tan θ ^ 2 := neg_lt_zero.mp (temporal_eigenvalue_neg h₁ h₂)
  have ht : Real.tan θ ≠ 0 := by
    intro hz
    simp [hz] at htSq
  have hc : c * Real.tan θ ^ 2 = -(u.ofLp ⬝ᵥ (M *ᵥ u.ofLp)) :=
    div_mul_cancel₀ _ htSq.ne'
  have hunit (n : Velocity) (hn : ‖n‖ = 1) (hnu : ⟪n, u⟫_ℝ = 0) :
      u.ofLp ⬝ᵥ (M *ᵥ n.ofLp) = 0 ∧ n.ofLp ⬝ᵥ (M *ᵥ n.ofLp) = c := by
    obtain ⟨hp, hm⟩ := hnull n hn hnu
    have hp' := symmetric_quadratic_add_smul hM u.ofLp n.ofLp 1 (Real.tan θ)
    have hm' := symmetric_quadratic_add_smul hM u.ofLp n.ofLp 1 (-Real.tan θ)
    simp only [one_smul] at hp' hm'
    rw [WithLp.ofLp_add, WithLp.ofLp_smul, hp'] at hp
    rw [sub_eq_add_neg, ← neg_smul, WithLp.ofLp_add, WithLp.ofLp_smul, hm'] at hm
    have hmix : Real.tan θ * (u.ofLp ⬝ᵥ (M *ᵥ n.ofLp)) = 0 := by
      linear_combination (hp - hm) / 4
    have hspace : Real.tan θ ^ 2 * (n.ofLp ⬝ᵥ (M *ᵥ n.ofLp) - c) = 0 := by
      linear_combination (hp + hm) / 2 - hc
    exact ⟨(mul_eq_zero.mp hmix).resolve_left ht,
      sub_eq_zero.mp ((mul_eq_zero.mp hspace).resolve_left htSq.ne')⟩
  have htransverse (n : Velocity) (hnu : ⟪n, u⟫_ℝ = 0) :
      u.ofLp ⬝ᵥ (M *ᵥ n.ofLp) = 0 ∧ n.ofLp ⬝ᵥ (M *ᵥ n.ofLp) = c * ‖n‖ ^ 2 := by
    by_cases hn : n = 0
    · simp [hn]
    have hnPos : 0 < ‖n‖ := norm_pos_iff.mpr hn
    let e : Velocity := ‖n‖⁻¹ • n
    have heNorm : ‖e‖ = 1 := by
      simp [e, norm_smul, inv_mul_cancel₀ hnPos.ne']
    have heOrth : ⟪e, u⟫_ℝ = 0 := by simp [e, real_inner_smul_left, hnu]
    have hscale : (‖n‖ • e).ofLp = n.ofLp := by
      rw [show ‖n‖ • e = n by simp [e, smul_smul, mul_inv_cancel₀ hnPos.ne']]
    obtain ⟨hmix, hquad⟩ := hunit e heNorm heOrth
    rw [← hscale]
    simp only [WithLp.ofLp_smul, mulVec_smul, smul_dotProduct, dotProduct_smul,
      smul_eq_mul, hmix, hquad, mul_zero]
    exact ⟨True.intro, by ring⟩
  refine ⟨fun n hn => (htransverse n hn).1, fun n hn => (htransverse n hn).2, ?_⟩
  let N := c • effectiveMetric u θ
  have hN : Nᵀ = N := by simp [N, effectiveMetric_transpose]
  have hlong : u.ofLp ⬝ᵥ (N *ᵥ u.ofLp) = u.ofLp ⬝ᵥ (M *ᵥ u.ofLp) := by
    simp only [N, smul_mulVec, effectiveMetric_longitudinal u θ hu, dotProduct_smul,
      velocity_dot, real_inner_self_eq_norm_sq, hu, one_pow, smul_eq_mul, mul_one]
    linarith only [hc]
  have hquadratic (v : Velocity) : v.ofLp ⬝ᵥ (M *ᵥ v.ofLp) = v.ofLp ⬝ᵥ (N *ᵥ v.ofLp) := by
    let a := ⟪v, u⟫_ℝ
    let w := v - a • u
    have hw : ⟪w, u⟫_ℝ = 0 := by
      simp [w, a, inner_sub_left, real_inner_smul_left, hu]
    have hv : v.ofLp = a • u.ofLp + (1 : ℝ) • w.ofLp := by
      have hdecomp : v = a • u + w := by simp [w]
      simpa only [WithLp.ofLp_add, WithLp.ofLp_smul, one_smul] using
        congrArg (fun z : Velocity => z.ofLp) hdecomp
    have hNu : u.ofLp ⬝ᵥ (N *ᵥ w.ofLp) = 0 := by
      have hwu : ⟪u, w⟫_ℝ = 0 := (real_inner_comm w u).trans hw
      simp [N, smul_mulVec, effectiveMetric_transverse u w θ hw, dotProduct_smul,
        velocity_dot, hwu]
    have hNw : w.ofLp ⬝ᵥ (N *ᵥ w.ofLp) = c * ‖w‖ ^ 2 := by
      simp [N, smul_mulVec, effectiveMetric_transverse u w θ hw, dotProduct_smul,
        velocity_dot]
    obtain ⟨hMu, hMw⟩ := htransverse w hw
    rw [hv, symmetric_quadratic_add_smul hM, symmetric_quadratic_add_smul hN,
      hlong, hMu, hNu, hMw, hNw]
  have hquad (x : Fin 4 → ℝ) : x ⬝ᵥ (M *ᵥ x) = x ⬝ᵥ (N *ᵥ x) :=
    hquadratic (WithLp.toLp 2 x)
  have hbilinear (x y : Fin 4 → ℝ) : x ⬝ᵥ (M *ᵥ y) = x ⬝ᵥ (N *ᵥ y) := by
    have hsum := hquad ((1 : ℝ) • x + (1 : ℝ) • y)
    rw [symmetric_quadratic_add_smul hM, symmetric_quadratic_add_smul hN, hquad x, hquad y]
      at hsum
    linarith
  ext i j
  simpa [N, single_dotProduct, mulVec_single_one] using hbilinear (Pi.single i 1) (Pi.single j 1)

theorem null_cone_forces_lorentzian_signature
    (u : Velocity) {θ : ℝ} (hu : ‖u‖ = 1) (h₁ : 0 < θ) (h₂ : θ < Real.pi / 2)
    (M : Matrix (Fin 4) (Fin 4) ℝ) (hM : Mᵀ = M)
    (hnull : ∀ n : Velocity, ‖n‖ = 1 → ⟪n, u⟫_ℝ = 0 →
      (u + Real.tan θ • n).ofLp ⬝ᵥ (M *ᵥ (u + Real.tan θ • n).ofLp) = 0 ∧
      (u - Real.tan θ • n).ofLp ⬝ᵥ (M *ᵥ (u - Real.tan θ • n).ofLp) = 0)
    (hpos : ∃ w : Velocity, w ≠ 0 ∧ ⟪w, u⟫_ℝ = 0 ∧ 0 < w.ofLp ⬝ᵥ (M *ᵥ w.ofLp)) :
    let c := -(u.ofLp ⬝ᵥ (M *ᵥ u.ofLp)) / Real.tan θ ^ 2
    0 < c ∧ M *ᵥ u.ofLp = (-(c * Real.tan θ ^ 2)) • u.ofLp ∧
    -(c * Real.tan θ ^ 2) < 0 ∧
    ∀ w : Velocity, ⟪w, u⟫_ℝ = 0 → M *ᵥ w.ofLp = c • w.ofLp := by
  intro c
  obtain ⟨_, hquad, hmetric⟩ := null_cone_determines_metric_up_to_scale u hu h₁ h₂ M hM hnull
  obtain ⟨w, _, hwu, hpositive⟩ := hpos
  rw [hquad w hwu] at hpositive
  have hc : 0 < c := pos_of_mul_pos_left hpositive (sq_nonneg ‖w‖)
  have hneg : -(c * Real.tan θ ^ 2) < 0 :=
    neg_neg_of_pos (mul_pos hc (neg_lt_zero.mp (temporal_eigenvalue_neg h₁ h₂)))
  refine ⟨hc, ?_, hneg, ?_⟩
  · nth_rw 1 [hmetric]
    rw [smul_mulVec, effectiveMetric_longitudinal u θ hu, smul_smul, mul_neg]
  · intro v hv
    nth_rw 1 [hmetric]
    rw [smul_mulVec, effectiveMetric_transverse u v θ hv]

end QBDMathlib.Ch12
