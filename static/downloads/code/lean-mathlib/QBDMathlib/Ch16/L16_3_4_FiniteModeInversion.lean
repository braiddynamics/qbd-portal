module

public import QBDMathlib.Ch16.L16_1_3_IsometricEncoding
public import Mathlib.Analysis.InnerProductSpace.PiL2

@[expose] public section

namespace QBDMathlib.Ch16
open Matrix
open scoped InnerProductSpace

/-- The positive-rank part of a rectangular SVD. U and V retain exactly the
columns indexed by positive singular values, so zero singular slots contribute nothing. -/
structure RetainedSVD (M N : Type*) (r : ℕ) [Fintype M] [Fintype N] where
  U : Matrix M (Fin r) ℂ
  V : Matrix N (Fin r) ℂ
  σ : Fin r → ℝ
  positive : ∀ j, 0 < σ j
  left_orthonormal : Uᴴ * U = 1
  right_orthonormal : Vᴴ * V = 1

namespace RetainedSVD
variable {M N : Type*} [Fintype M] [Fintype N] {r : ℕ}

noncomputable def sample (S : RetainedSVD M N r) : Matrix M N ℂ :=
  S.U * diagonal (fun j => (S.σ j : ℂ)) * S.Vᴴ

noncomputable def pseudoInverse (S : RetainedSVD M N r) : Matrix N M ℂ :=
  S.V * diagonal (fun j => (S.σ j : ℂ)⁻¹) * S.Uᴴ

theorem inverse_sample (S : RetainedSVD M N r) :
    S.pseudoInverse * S.sample = S.V * S.Vᴴ := by
  have hd : diagonal (fun j => (S.σ j : ℂ)⁻¹) * diagonal (fun j => (S.σ j : ℂ)) =
      (1 : Matrix (Fin r) (Fin r) ℂ) := by
    rw [diagonal_mul_diagonal]
    simp [inv_mul_cancel₀, (S.positive _).ne']
  unfold pseudoInverse sample
  simp only [Matrix.mul_assoc]
  rw [← Matrix.mul_assoc S.Uᴴ S.U, S.left_orthonormal, Matrix.one_mul,
    ← Matrix.mul_assoc (diagonal _) (diagonal _), hd, Matrix.one_mul]

theorem sample_projector [DecidableEq N] (S : RetainedSVD M N r) :
    let P := S.pseudoInverse * S.sample
    Pᴴ = P ∧ P * P = P ∧
      LinearMap.range P.mulVecLin = LinearMap.range S.V.mulVecLin := by
  dsimp only
  rw [inverse_sample]
  obtain ⟨hh, hi, hf⟩ := matrix_range_projector S.V S.right_orthonormal
  refine ⟨hh, hi, ?_⟩
  ext x
  constructor
  · rintro ⟨y, rfl⟩
    exact ⟨S.Vᴴ *ᵥ y, by rw [mulVecLin_apply, mulVecLin_apply, mulVec_mulVec]⟩
  · rintro ⟨y, rfl⟩
    refine ⟨S.V *ᵥ y, ?_⟩
    simp only [mulVecLin_apply, mulVec_mulVec, hf]

theorem sample_fixes_projector (S : RetainedSVD M N r) :
    S.sample * (S.pseudoInverse * S.sample) = S.sample := by
  rw [inverse_sample]
  unfold sample
  simp only [Matrix.mul_assoc]
  rw [← Matrix.mul_assoc S.Vᴴ S.V, S.right_orthonormal, Matrix.one_mul]

theorem exact_row [DecidableEq N] (S : RetainedSVD M N r) (u : N → ℂ) :
    (∃ K : M → ℂ, K ᵥ* S.sample = u) ↔ u ᵥ* (1 - S.pseudoInverse * S.sample) = 0 := by
  rw [vecMul_sub, vecMul_one, sub_eq_zero]
  constructor
  · rintro ⟨K, rfl⟩
    rw [vecMul_vecMul, S.sample_fixes_projector]
  · intro h
    exact ⟨u ᵥ* S.pseudoInverse, by rw [vecMul_vecMul, ← h]⟩

theorem exact_decoder [DecidableEq N] (S : RetainedSVD M N r) (u : N → ℂ)
    (h : u ᵥ* (1 - S.pseudoInverse * S.sample) = 0) :
    (u ᵥ* S.pseudoInverse) ᵥ* S.sample = u := by
  rw [vecMul_sub, vecMul_one, sub_eq_zero] at h
  rw [vecMul_vecMul, ← h]

end RetainedSVD

noncomputable def modeNorm {ι : Type*} [Fintype ι] (u : ι → ℂ) : ℝ :=
  ‖(WithLp.toLp 2 u : EuclideanSpace ℂ ι)‖

theorem modeNorm_sq {ι : Type*} [Fintype ι] (u : ι → ℂ) :
    modeNorm u ^ 2 = ∑ j, ‖u j‖ ^ 2 := EuclideanSpace.norm_sq_eq _

theorem modeNorm_nonneg {ι : Type*} [Fintype ι] (u : ι → ℂ) : 0 ≤ modeNorm u :=
  norm_nonneg _

theorem modeNorm_star {ι : Type*} [Fintype ι] (u : ι → ℂ) :
    modeNorm (star u) = modeNorm u := by
  apply (sq_eq_sq₀ (modeNorm_nonneg _) (modeNorm_nonneg _)).mp
  simp [modeNorm_sq, Pi.star_apply]

theorem mode_inner_bound {ι : Type*} [Fintype ι] (u v : ι → ℂ) :
    ‖matrixInner u v‖ ≤ modeNorm u * modeNorm v := by
  simpa [modeNorm, matrixInner, EuclideanSpace.inner_eq_star_dotProduct, dotProduct_comm] using
    (norm_inner_le_norm (𝕜 := ℂ) (WithLp.toLp 2 u : EuclideanSpace ℂ ι) (WithLp.toLp 2 v))

theorem mode_dot_bound {ι : Type*} [Fintype ι] (u v : ι → ℂ) :
    ‖u ⬝ᵥ v‖ ≤ modeNorm u * modeNorm v := by
  simpa [matrixInner, modeNorm_star] using mode_inner_bound (star u) v

private theorem modeNorm_sq_inner {ι : Type*} [Fintype ι] (u : ι → ℂ) :
    modeNorm u ^ 2 = (matrixInner u u).re := by
  rw [modeNorm, norm_sq_eq_re_inner (𝕜 := ℂ), EuclideanSpace.inner_eq_star_dotProduct]
  change (u ⬝ᵥ star u).re = (star u ⬝ᵥ u).re
  rw [dotProduct_comm]

private theorem modeNorm_isometry [Fintype M] [Fintype N] [DecidableEq N]
    (W : Matrix M N ℂ) (hW : Wᴴ * W = 1) (x : N → ℂ) :
    modeNorm (W *ᵥ x) = modeNorm x := by
  apply (sq_eq_sq₀ (modeNorm_nonneg _) (modeNorm_nonneg _)).mp
  rw [modeNorm_sq_inner, modeNorm_sq_inner, matrixInner_mulVec W hW]

private theorem modeNorm_adjoint_le [Fintype M] [Fintype N] [DecidableEq N]
    (W : Matrix M N ℂ) (hW : Wᴴ * W = 1) (x : M → ℂ) :
    modeNorm (Wᴴ *ᵥ x) ≤ modeNorm x := by
  let y := Wᴴ *ᵥ x
  have he : matrixInner (W *ᵥ y) x = matrixInner y y := by
    unfold matrixInner
    rw [star_mulVec, dotProduct_mulVec]
  have hc := mode_inner_bound (W *ᵥ y) x
  rw [he, modeNorm_isometry W hW] at hc
  have hself : ‖matrixInner y y‖ = modeNorm y ^ 2 := by
    let v : EuclideanSpace ℂ N := WithLp.toLp 2 y
    have eq : matrixInner y y = (‖v‖ ^ 2 : ℝ) := by
      rw [Complex.ofReal_pow]
      have hi := inner_self_eq_norm_sq_to_K (𝕜 := ℂ) v
      rw [EuclideanSpace.inner_eq_star_dotProduct] at hi
      change y ⬝ᵥ star y = _ at hi
      rw [dotProduct_comm] at hi
      exact hi
    rw [eq, Complex.norm_real, Real.norm_of_nonneg (sq_nonneg _)]
    rfl
  rw [hself] at hc
  have hy := modeNorm_nonneg y
  change modeNorm y ≤ modeNorm x
  by_contra! h
  nlinarith [mul_pos (lt_of_le_of_lt (modeNorm_nonneg x) h) (sub_pos.mpr h)]

theorem RetainedSVD.decoder_norm_sq {M N : Type*} [Fintype M] [Fintype N] {r : ℕ}
    (S : RetainedSVD M N r) (u : N → ℂ) :
    modeNorm (u ᵥ* S.pseudoInverse) ^ 2 = ∑ j, ‖(u ᵥ* S.V) j‖ ^ 2 / S.σ j ^ 2 := by
  let a := (u ᵥ* S.V) ᵥ* diagonal (fun j => (S.σ j : ℂ)⁻¹)
  have he : u ᵥ* S.pseudoInverse = star (S.U *ᵥ star a) := by
    unfold RetainedSVD.pseudoInverse
    rw [star_mulVec, star_star, ← vecMul_vecMul, ← vecMul_vecMul]
  rw [he, modeNorm_star, modeNorm_isometry S.U S.left_orthonormal, modeNorm_star, modeNorm_sq]
  refine Finset.sum_congr rfl (fun j _ => ?_)
  change ‖((u ᵥ* S.V) ᵥ* diagonal (fun i => (S.σ i : ℂ)⁻¹)) j‖ ^ 2 = _
  rw [vecMul_diagonal, norm_mul, norm_inv, Complex.norm_real, Real.norm_of_nonneg (S.positive j).le,
    div_eq_mul_inv, mul_pow, inv_pow]

theorem RetainedSVD.decoder_stability {M N : Type*} [Fintype M] [Fintype N] {r : ℕ}
    (S : RetainedSVD M N r) (u : N → ℂ) {s : ℝ} (hs : 0 < s)
    (hmin : ∀ j, s ≤ S.σ j) :
    modeNorm (u ᵥ* S.pseudoInverse) ≤ modeNorm u / s := by
  have hc : modeNorm (u ᵥ* S.V) ≤ modeNorm u := by
    have he : S.Vᴴ *ᵥ star u = star (u ᵥ* S.V) := by
      rw [star_vecMul]
    simpa [he, modeNorm_star] using modeNorm_adjoint_le S.V S.right_orthonormal (star u)
  apply (sq_le_sq₀ (modeNorm_nonneg _) (div_nonneg (modeNorm_nonneg _) hs.le)).mp
  rw [S.decoder_norm_sq, div_pow]
  calc
    _ ≤ ∑ j, ‖(u ᵥ* S.V) j‖ ^ 2 / s ^ 2 := by
      refine Finset.sum_le_sum fun j _ => ?_
      exact div_le_div_of_nonneg_left (sq_nonneg _) (sq_pos_of_pos hs)
        (by nlinarith [hmin j, S.positive j])
    _ = modeNorm (u ᵥ* S.V) ^ 2 / s ^ 2 := by rw [← Finset.sum_div, modeNorm_sq]
    _ ≤ _ := div_le_div_of_nonneg_right
      ((sq_le_sq₀ (modeNorm_nonneg _) (modeNorm_nonneg _)).mpr hc) (sq_nonneg _)

theorem RetainedSVD.decoder_stability_last {M N : Type*} [Fintype M] [Fintype N]
    {r : ℕ} (S : RetainedSVD M N (r + 1)) (hdescending : Antitone S.σ) (u : N → ℂ) :
    modeNorm (u ᵥ* S.pseudoInverse) ≤ modeNorm u / S.σ (Fin.last r) :=
  S.decoder_stability u (S.positive _) (fun _ => hdescending (Fin.le_last _))

theorem RetainedSVD.sample_rank_zero {M N : Type*} [Fintype M] [Fintype N]
    (S : RetainedSVD M N 0) : S.sample = 0 := by
  ext i j
  simp [RetainedSVD.sample, Matrix.mul_apply]

/-- Coordinate inclusion of the positive singular slots into a full matrix index. -/
def singularInclusion {r n : ℕ} (hr : r ≤ n) : Matrix (Fin n) (Fin r) ℂ :=
  fun i j => if i = Fin.castLE hr j then 1 else 0

theorem singularInclusion_isometry {r n : ℕ} (hr : r ≤ n) :
    (singularInclusion hr)ᴴ * singularInclusion hr = 1 := by
  ext i j
  rw [Matrix.mul_apply, Matrix.one_apply]
  simp only [singularInclusion, Matrix.conjTranspose_apply]
  rw [Finset.sum_eq_single (Fin.castLE hr i)]
  · by_cases hij : i = j
    · subst j
      simp
    · have hh : Fin.castLE hr i ≠ Fin.castLE hr j := fun h => hij (Fin.ext (congrArg (fun k : Fin n => k.val) h))
      simp [hij, hh]
  · intro k _ hk
    simp [hk]
  · simp

theorem singularInclusion_projector {r n : ℕ} (hr : r ≤ n) :
    singularInclusion hr * (singularInclusion hr)ᴴ =
      diagonal (fun i : Fin n => if i.val < r then 1 else 0) := by
  ext i j
  rw [Matrix.mul_apply, Matrix.diagonal_apply]
  by_cases hi : i.val < r
  · let k : Fin r := ⟨i.val, hi⟩
    have hk : Fin.castLE hr k = i := Fin.ext rfl
    rw [Finset.sum_eq_single k]
    · simp [singularInclusion, conjTranspose_apply, hk, hi, eq_comm]
    · intro l _ hl
      have hn : i ≠ Fin.castLE hr l := fun he =>
        hl (Fin.ext (congrArg (fun i : Fin n => i.val) (he.symm.trans hk.symm)))
      simp [singularInclusion, hn]
    · simp
  · have hn (k : Fin r) : i ≠ Fin.castLE hr k := by
      intro he
      exact hi (congrArg Fin.val he ▸ k.isLt)
    simp [singularInclusion, hn, hi]

noncomputable def rectangularSingularValues {r m n : ℕ} (hm : r ≤ m) (hn : r ≤ n)
    (s : Fin r → ℂ) : Matrix (Fin m) (Fin n) ℂ :=
  singularInclusion hm * diagonal s * (singularInclusion hn)ᴴ

theorem rectangularSingularValues_apply {r m n : ℕ} (hm : r ≤ m) (hn : r ≤ n)
    (s : Fin r → ℂ) (i : Fin m) (j : Fin n) :
    rectangularSingularValues hm hn s i j =
      if hi : i.val < r then if i.val = j.val then s ⟨i.val, hi⟩ else 0 else 0 := by
  unfold rectangularSingularValues
  rw [Matrix.mul_apply]
  simp only [Matrix.mul_diagonal, singularInclusion, Matrix.conjTranspose_apply]
  split_ifs with hi he
  · let k : Fin r := ⟨i.val, hi⟩
    have hmi : Fin.castLE hm k = i := Fin.ext rfl
    have hnj : Fin.castLE hn k = j := Fin.ext he
    rw [Finset.sum_eq_single k]
    · simp [hmi, hnj, k]
    · intro l _ hl
      have hn' : i ≠ Fin.castLE hm l := fun h => hl
        (Fin.ext (congrArg (fun i : Fin m => i.val) (h.symm.trans hmi.symm)))
      simp [hn']
    · simp
  · apply Finset.sum_eq_zero
    intro k _
    by_cases hk : i = Fin.castLE hm k
    · have hj : j ≠ Fin.castLE hn k := by
        intro hh
        exact he ((congrArg Fin.val hk).trans (congrArg Fin.val hh).symm)
      simp [hj]
    · simp [hk]
  · apply Finset.sum_eq_zero
    intro k _
    have hn' : i ≠ Fin.castLE hm k := fun h => hi ((congrArg Fin.val h).symm ▸ k.isLt)
    simp [hn']

noncomputable def retainSVD {r m n : ℕ} (hm : r ≤ m) (hn : r ≤ n)
    (U : Matrix (Fin m) (Fin m) ℂ) (V : Matrix (Fin n) (Fin n) ℂ)
    (hU : Uᴴ * U = 1) (hV : Vᴴ * V = 1) (σ : Fin r → ℝ) (hσ : ∀ i, 0 < σ i) :
    RetainedSVD (Fin m) (Fin n) r :=
  ⟨U * singularInclusion hm, V * singularInclusion hn, σ, hσ,
    matrix_isometry_mul U _ hU (singularInclusion_isometry hm),
    matrix_isometry_mul V _ hV (singularInclusion_isometry hn)⟩

theorem full_svd_matrices {r m n : ℕ} (hm : r ≤ m) (hn : r ≤ n)
    (U : Matrix (Fin m) (Fin m) ℂ) (V : Matrix (Fin n) (Fin n) ℂ)
    (hU : Uᴴ * U = 1) (hV : Vᴴ * V = 1) (σ : Fin r → ℝ) (hσ : ∀ i, 0 < σ i) :
    let S := retainSVD hm hn U V hU hV σ hσ
    S.sample = U * rectangularSingularValues hm hn (fun j => (σ j : ℂ)) * Vᴴ ∧
    S.pseudoInverse = V * rectangularSingularValues hn hm (fun j => (σ j : ℂ)⁻¹) * Uᴴ ∧
    S.pseudoInverse * S.sample = V * diagonal (fun i : Fin n => if i.val < r then 1 else 0) * Vᴴ := by
  dsimp only
  constructor
  · simp only [RetainedSVD.sample, retainSVD, rectangularSingularValues, conjTranspose_mul,
      Matrix.mul_assoc]
  constructor
  · simp only [RetainedSVD.pseudoInverse, retainSVD, rectangularSingularValues, conjTranspose_mul,
      Matrix.mul_assoc]
  rw [RetainedSVD.inverse_sample]
  simp only [retainSVD, conjTranspose_mul, Matrix.mul_assoc]
  rw [← Matrix.mul_assoc (singularInclusion hn), singularInclusion_projector]

end QBDMathlib.Ch16
