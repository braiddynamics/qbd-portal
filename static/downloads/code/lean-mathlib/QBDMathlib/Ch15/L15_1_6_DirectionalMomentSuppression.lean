module

public import Mathlib.Analysis.InnerProductSpace.Rayleigh
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Tactic

@[expose] public section

namespace QBDMathlib.Ch15

open ContinuousLinearMap InnerProductSpace
open scoped BigOperators RealInnerProductSpace

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

noncomputable def directionalMoment (n : E) : E →L[ℝ] E := rankOne ℝ n n

theorem directionalMoment_quadratic (n v : E) (hn : ‖n‖ = 1) :
    0 ≤ ⟪directionalMoment n v, v⟫ ∧ ⟪directionalMoment n v, v⟫ ≤ ‖v‖ ^ 2 := by
  have h := norm_inner_le_norm (𝕜 := ℝ) n v
  rw [hn, one_mul, Real.norm_eq_abs] at h
  have habs := abs_le.mp h
  have hs : ⟪v, n⟫ = ⟪n, v⟫ := real_inner_comm _ _
  simp only [directionalMoment, inner_left_rankOne_apply, hs]
  constructor
  · exact mul_self_nonneg _
  · nlinarith [mul_nonneg (sub_nonneg.mpr habs.2) (by linarith [habs.1] : 0 ≤ ‖v‖ + ⟪n, v⟫)]

noncomputable def weightedMoment {ι : Type*} [Fintype ι] (w : ι → ℝ) (n : ι → E) : E →L[ℝ] E :=
  (Fintype.card ι : ℝ)⁻¹ • ∑ i, w i • directionalMoment (n i)

noncomputable def momentMean {ι : Type*} [Fintype ι] (n : ι → E) : E →L[ℝ] E :=
  weightedMoment (fun _ => 1) n

private theorem mean_quadratic {ι : Type*} [Fintype ι] [Nonempty ι]
    (n : ι → E) (hn : ∀ i, ‖n i‖ = 1) (v : E) :
    0 ≤ ⟪momentMean n v, v⟫ ∧ ⟪momentMean n v, v⟫ ≤ ‖v‖ ^ 2 := by
  have hc : 0 < (Fintype.card ι : ℝ) := by exact_mod_cast Fintype.card_pos
  simp only [momentMean, weightedMoment, one_smul, smul_apply, sum_apply, real_inner_smul_left, sum_inner]
  constructor
  · exact mul_nonneg (by positivity) (Finset.sum_nonneg fun i _ => (directionalMoment_quadratic _ v (hn i)).1)
  · calc
      _ ≤ (Fintype.card ι : ℝ)⁻¹ * ∑ _i : ι, ‖v‖ ^ 2 :=
        mul_le_mul_of_nonneg_left (Finset.sum_le_sum fun i _ => (directionalMoment_quadratic _ v (hn i)).2)
          (by positivity)
      _ = ‖v‖ ^ 2 := by simp [hc.ne']

noncomputable def bridgeFraction (bridge bulk : ℝ) : ℝ := bridge / (bridge + bulk)

noncomputable def blend (f : ℝ) (bridge bulk : E →L[ℝ] E) : E →L[ℝ] E :=
  f • bridge + (1 - f) • bulk

private theorem blend_sub (f : ℝ) (B M : E →L[ℝ] E) : blend f B M - M = f • (B - M) := by
  simp [blend, sub_smul, smul_sub]
  abel

theorem bridge_quadratic {ι κ : Type*} [Fintype ι] [Nonempty ι]
    [Fintype κ] [Nonempty κ] (n : ι → E) (b : κ → E)
    (hn : ∀ i, ‖n i‖ = 1) (hb : ∀ i, ‖b i‖ = 1) {f : ℝ} (hf : 0 ≤ f) (v : E) :
    |⟪(blend f (momentMean b) (momentMean n) - momentMean n) v, v⟫| ≤ f * ‖v‖ ^ 2 := by
  obtain ⟨hn₀, hn₁⟩ := mean_quadratic n hn v
  obtain ⟨hb₀, hb₁⟩ := mean_quadratic b hb v
  rw [blend_sub]
  simp only [smul_apply, sub_apply, real_inner_smul_left, inner_sub_left, abs_mul,
    abs_of_nonneg hf]
  have habs : |⟪momentMean b v, v⟫ - ⟪momentMean n v, v⟫| ≤ ‖v‖ ^ 2 :=
    abs_le.mpr ⟨by linarith, by linarith⟩
  exact mul_le_mul_of_nonneg_left habs hf

private theorem mean_symmetric {ι : Type*} [Fintype ι] (n : ι → E) :
    (momentMean n).IsSymmetric := by
  intro x y
  change ⟪momentMean n x, y⟫ = ⟪x, momentMean n y⟫
  simp only [momentMean, weightedMoment, one_smul, smul_apply, sum_apply, real_inner_smul_left,
    real_inner_smul_right, sum_inner, inner_sum, directionalMoment,
    inner_left_rankOne_apply, inner_right_rankOne_apply]

theorem bridge_operator_norm {ι κ : Type*} [Fintype ι] [Nonempty ι]
    [Fintype κ] [Nonempty κ] (n : ι → E) (b : κ → E)
    (hn : ∀ i, ‖n i‖ = 1) (hb : ∀ i, ‖b i‖ = 1) {f : ℝ} (hf : 0 ≤ f) :
    ‖blend f (momentMean b) (momentMean n) - momentMean n‖ ≤ f := by
  let D := blend f (momentMean b) (momentMean n) - momentMean n
  have hs : D.IsSymmetric := by
    have e : D = f • (momentMean b - momentMean n) := blend_sub ..
    rw [e]
    intro x y
    change ⟪(f • (momentMean b - momentMean n)) x, y⟫ = ⟪x, (f • (momentMean b - momentMean n)) y⟫
    simp only [smul_apply, sub_apply, real_inner_smul_left, real_inner_smul_right,
      inner_sub_left, inner_sub_right]
    have sb : ⟪momentMean b x, y⟫ = ⟪x, momentMean b y⟫ := mean_symmetric b x y
    have sn : ⟪momentMean n x, y⟫ = ⟪x, momentMean n y⟫ := mean_symmetric n x y
    rw [sb, sn]
  change ‖D‖ ≤ f
  rw [D.norm_eq_iSup_rayleighQuotient hs]
  apply ciSup_le
  intro v
  by_cases hv : v = 0
  · simpa [hv] using hf
  · rw [rayleighQuotient, reApplyInnerSelf_apply, abs_div, abs_sq,
      div_le_iff₀ (sq_pos_of_ne_zero (norm_ne_zero_iff.mpr hv))]
    exact bridge_quadratic n b hn hb hf v

private theorem weighted_norm {ι : Type*} [Fintype ι] [Nonempty ι]
    (n : ι → E) (w : ι → ℝ) (hn : ∀ i, ‖n i‖ = 1) {B : ℝ}
    (hw : ∀ i, |w i| ≤ B) : ‖weightedMoment w n‖ ≤ B := by
  have hc : 0 < (Fintype.card ι : ℝ) := by exact_mod_cast Fintype.card_pos
  rw [weightedMoment, norm_smul, Real.norm_eq_abs, abs_of_nonneg (by positivity)]
  calc
    _ ≤ (Fintype.card ι : ℝ)⁻¹ * ∑ i : ι, ‖w i • directionalMoment (n i)‖ :=
      mul_le_mul_of_nonneg_left (norm_sum_le _ _) (by positivity)
    _ ≤ (Fintype.card ι : ℝ)⁻¹ * ∑ _i : ι, B := by
      apply mul_le_mul_of_nonneg_left _ (by positivity)
      apply Finset.sum_le_sum
      intro i _
      simpa [directionalMoment, norm_smul, norm_rankOne, hn i, Real.norm_eq_abs] using hw i
    _ = B := by simp [hc.ne']

theorem signed_bridge_operator_norm {ι κ : Type*} [Fintype ι] [Nonempty ι]
    [Fintype κ] [Nonempty κ] (n : ι → E) (b : κ → E) (w : ι → ℝ) (z : κ → ℝ)
    (hn : ∀ i, ‖n i‖ = 1) (hb : ∀ i, ‖b i‖ = 1) {B f : ℝ} (hf : 0 ≤ f)
    (hw : ∀ i, |w i| ≤ B) (hz : ∀ i, |z i| ≤ B) :
    ‖blend f (weightedMoment z b) (weightedMoment w n) - weightedMoment w n‖ ≤ 2 * B * f := by
  rw [blend_sub, norm_smul, Real.norm_eq_abs, abs_of_nonneg hf]
  calc
    _ ≤ f * (‖weightedMoment z b‖ + ‖weightedMoment w n‖) :=
      mul_le_mul_of_nonneg_left (norm_sub_le _ _) hf
    _ ≤ f * (B + B) :=
      mul_le_mul_of_nonneg_left (add_le_add (weighted_norm b z hb hz) (weighted_norm n w hn hw)) hf
    _ = _ := by ring

theorem orthogonal_moments_sharp (e₁ e₂ : E) (h₁ : ‖e₁‖ = 1) (h₂ : ‖e₂‖ = 1)
    (h : ⟪e₁, e₂⟫ = 0) :
    let D := directionalMoment e₂ - directionalMoment e₁
    D e₁ = -e₁ ∧ D e₂ = e₂ ∧ ‖D‖ = 1 := by
  dsimp only
  have h' : ⟪e₂, e₁⟫ = 0 := by simpa [real_inner_comm e₂ e₁] using h
  have a : (directionalMoment e₂ - directionalMoment e₁) e₁ = -e₁ := by
    simp [directionalMoment, h', h₁]
  have b : (directionalMoment e₂ - directionalMoment e₁) e₂ = e₂ := by
    simp [directionalMoment, h, h₂]
  refine ⟨a, b, le_antisymm ?_ ?_⟩
  · have hupper := bridge_operator_norm (fun _ : Unit => e₁) (fun _ : Unit => e₂)
      (fun _ => h₁) (fun _ => h₂) (f := 1) zero_le_one
    simpa [blend, momentMean, weightedMoment] using hupper
  · have hl := (directionalMoment e₂ - directionalMoment e₁).le_opNorm e₂
    simpa [b, h₂] using hl

theorem planar_moments_sharp :
    let e₁ := EuclideanSpace.single (0 : Fin 2) (1 : ℝ)
    let e₂ := EuclideanSpace.single (1 : Fin 2) (1 : ℝ)
    let D := directionalMoment e₂ - directionalMoment e₁
    D e₁ = -e₁ ∧ D e₂ = e₂ ∧ ‖D‖ = 1 := by
  dsimp only
  apply orthogonal_moments_sharp
  · simp [PiLp.norm_single]
  · simp [PiLp.norm_single]
  · norm_num [EuclideanSpace.inner_single_left, PiLp.single_apply]

theorem single_bridge_count {bulk c L : ℝ} (hc : 0 < c) (hL : 0 < L)
    (h : c * L ^ 3 ≤ bulk) : bridgeFraction 1 bulk ≤ c⁻¹ * (L ^ 3)⁻¹ := by
  have hp : 0 < c * L ^ 3 := by positivity
  rw [bridgeFraction, ← mul_inv, ← one_div]
  exact one_div_le_one_div_of_le hp (by linarith)

theorem chain_bridge_count {bridge bulk b c L : ℝ} (hb : 0 ≤ bridge) (hc : 0 < c) (hL : 0 < L)
    (h : c * L ^ 3 ≤ bulk) (hbridge : bridge ≤ b * L) :
    bridgeFraction bridge bulk ≤ b / c * (L ^ 2)⁻¹ := by
  have hp : 0 < c * L ^ 3 := by positivity
  unfold bridgeFraction
  calc
    _ ≤ (b * L) / (c * L ^ 3) := div_le_div₀ (hb.trans hbridge) hbridge hp (by linarith)
    _ = _ := by field_simp

end QBDMathlib.Ch15
