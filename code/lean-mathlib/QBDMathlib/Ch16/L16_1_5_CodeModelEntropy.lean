module

public import QBDMathlib.Ch16.L16_1_3_IsometricEncoding
public import Mathlib.Analysis.Matrix.Spectrum
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Basic

@[expose] public section

namespace QBDMathlib.Ch16
open QBDMathlib.Core.Matrix
open Matrix
open scoped BigOperators

private theorem partialTrace_sum {ι A B : Type*} [Fintype ι] [Fintype B]
    (M : ι → Matrix (A × B) (A × B) ℂ) :
    partialTrace (∑ i, M i) = ∑ i, partialTrace (M i) := by
  ext a b
  simp only [partialTrace, Matrix.sum_apply]
  exact Finset.sum_comm

private theorem partialTrace_tensor [Fintype B] (M : Matrix A A ℂ) (N : Matrix B B ℂ) :
    partialTrace (M ⊗ₘ N) = N.trace • M := by
  ext i j
  simp [partialTrace, kroneckerMap_apply, trace, Finset.mul_sum, mul_comm]

private theorem tensor_sandwich [Fintype a] [Fintype b]
    (W : Matrix A a ℂ) (V : Matrix B b ℂ) (M : Matrix a a ℂ) (N : Matrix b b ℂ) :
    (W ⊗ₘ V) * (M ⊗ₘ N) * (Wᴴ ⊗ₘ Vᴴ) = (W * M * Wᴴ) ⊗ₘ (V * N * Vᴴ) := by
  rw [← mul_kronecker_mul, ← mul_kronecker_mul]

theorem partialTrace_isometric [Fintype a] [Fintype b] [Fintype B] [DecidableEq b]
    (W : Matrix A a ℂ) (V : Matrix B b ℂ) (hv : Vᴴ * V = 1)
    (ρ : Matrix (a × b) (a × b) ℂ) :
    partialTrace ((W ⊗ₘ V) * ρ * (Wᴴ ⊗ₘ Vᴴ)) = W * partialTrace ρ * Wᴴ := by
  let block (u v : b) : Matrix a a ℂ := fun i j => ρ (i, u) (j, v)
  have expand : ρ = ∑ u, ∑ v, block u v ⊗ₘ (Matrix.single u v 1 : Matrix b b ℂ) := by
    ext i j
    rcases i with ⟨i, r⟩
    rcases j with ⟨j, s⟩
    simp only [Matrix.sum_apply]
    change ρ (i, r) (j, s) =
      ∑ u, ∑ v, ρ (i, u) (j, v) * (if u = r ∧ v = s then 1 else 0)
    simp only [ite_and, mul_ite, mul_one, mul_zero]
    symm
    rw [Finset.sum_eq_single r]
    · simp
    · intro u _ hu
      simp [hu]
    · simp
  have traceBlock (u v : b) :
      (V * (Matrix.single u v 1 : Matrix b b ℂ) * Vᴴ).trace =
        (Matrix.single u v 1 : Matrix b b ℂ).trace := by
    rw [trace_mul_comm, ← Matrix.mul_assoc, hv, Matrix.one_mul]
  have traceSingle (u v : b) : (Matrix.single u v 1 : Matrix b b ℂ).trace =
      if u = v then 1 else 0 := by
    by_cases h : u = v
    · subst v
      simp [Matrix.trace, Matrix.single]
    · have hn (k : b) : ¬ (u = k ∧ v = k) := fun hk => h (hk.1.trans hk.2.symm)
      simp [Matrix.trace, Matrix.single, h, hn]
  have traceExpand : partialTrace ρ = ∑ u, block u u := by
    ext i j
    rw [Matrix.sum_apply]
    rfl
  rw [traceExpand, expand]
  simp_rw [Matrix.mul_sum, Matrix.sum_mul, partialTrace_sum, tensor_sandwich,
    partialTrace_tensor, traceBlock, traceSingle]
  simp

/-- The density matrix of the normalized diagonal maximally entangled vector. -/
noncomputable def bellDensity (D : ℕ) : Matrix (Fin D × Fin D) (Fin D × Fin D) ℂ :=
  fun i j => if i.1 = i.2 ∧ j.1 = j.2 then (D : ℂ)⁻¹ else 0

noncomputable def bellVector (D : ℕ) (i : Fin D × Fin D) : ℂ :=
  if i.1 = i.2 then ((Real.sqrt D : ℝ) : ℂ)⁻¹ else 0

theorem bellDensity_outer (D : ℕ) (i j : Fin D × Fin D) :
    bellDensity D i j = bellVector D i * star (bellVector D j) := by
  by_cases hi : i.1 = i.2 <;> by_cases hj : j.1 = j.2 <;>
    simp [bellDensity, bellVector, hi, hj]
  rw [← mul_inv, ← pow_two, ← Complex.ofReal_pow, Real.sq_sqrt (by positivity),
    Complex.ofReal_natCast]

noncomputable def logicalBell (ρ : Matrix (L × R) (L × R) ℂ) (D : ℕ) :
    Matrix ((L × Fin D) × (R × Fin D)) ((L × Fin D) × (R × Fin D)) ℂ :=
  fun i j => ρ (i.1.1, i.2.1) (j.1.1, j.2.1) *
    bellDensity D (i.1.2, i.2.2) (j.1.2, j.2.2)

theorem partialTrace_logicalBell [Fintype R] (ρ : Matrix (L × R) (L × R) ℂ) (D : ℕ) :
    partialTrace (logicalBell ρ D) =
      partialTrace ρ ⊗ₘ ((D : ℂ)⁻¹ • (1 : Matrix (Fin D) (Fin D) ℂ)) := by
  ext i j
  rcases i with ⟨i, u⟩
  rcases j with ⟨j, v⟩
  by_cases huv : u = v
  · subst v
    simp [partialTrace, logicalBell, bellDensity, Fintype.sum_prod_type, Matrix.kroneckerMap_apply,
      Matrix.smul_apply, ← Finset.sum_mul]
  · simp only [partialTrace, logicalBell, bellDensity, Fintype.sum_prod_type,
      Matrix.kroneckerMap_apply, Matrix.one_apply, Matrix.smul_apply]
    have h (k : Fin D) : ¬ (u = k ∧ v = k) := fun hk => huv (hk.1.trans hk.2.symm)
    simp [h, huv]

theorem factored_encoding_partialTrace [Fintype L] [Fintype R] [Fintype Ac] [DecidableEq R]
    (ρ : Matrix (L × R) (L × R) ℂ) (D : ℕ)
    (W : Matrix A (L × Fin D) ℂ) (V : Matrix Ac (R × Fin D) ℂ) (hv : Vᴴ * V = 1) :
    partialTrace ((W ⊗ₘ V) * logicalBell ρ D * (Wᴴ ⊗ₘ Vᴴ)) =
      W * (partialTrace ρ ⊗ₘ ((D : ℂ)⁻¹ • (1 : Matrix (Fin D) (Fin D) ℂ))) * Wᴴ := by
  rw [partialTrace_isometric W V hv, partialTrace_logicalBell]

/-- Equality of characteristic polynomials records multiplicities, including the
additional zero eigenvalues introduced by the encoding isometry. -/
theorem isometric_diagonal_spectrum [Fintype a] [Fintype A] [DecidableEq a] [DecidableEq A]
    (W : Matrix A a ℂ) (hw : Wᴴ * W = 1)
    (d : a → ℂ) (hdim : Fintype.card a ≤ Fintype.card A) :
    (W * diagonal d * Wᴴ).charpoly =
      Polynomial.X ^ (Fintype.card A - Fintype.card a) *
        ∏ i, (Polynomial.X - Polynomial.C (d i)) := by
  rw [Matrix.mul_assoc, charpoly_mul_comm_of_le _ _ hdim,
    Matrix.mul_assoc (diagonal d), hw, Matrix.mul_one, charpoly_diagonal]

theorem boundary_spectrum [Fintype A] [DecidableEq A] {m D : ℕ}
    (W : Matrix A (Fin m × Fin D) ℂ) (hW : Wᴴ * W = 1)
    (ρL : Matrix (Fin m) (Fin m) ℂ) (hL : ρL.IsHermitian)
    (hdim : Fintype.card (Fin m × Fin D) ≤ Fintype.card A) :
    (W * (ρL ⊗ₘ ((D : ℂ)⁻¹ • (1 : Matrix (Fin D) (Fin D) ℂ))) * Wᴴ).charpoly =
      Polynomial.X ^ (Fintype.card A - Fintype.card (Fin m × Fin D)) *
        ∏ ij : Fin m × Fin D, (Polynomial.X - Polynomial.C
          ((hL.eigenvalues ij.1 / (D : ℝ) : ℝ) : ℂ)) := by
  let U : Matrix (Fin m) (Fin m) ℂ := hL.eigenvectorUnitary
  let I : Matrix (Fin D) (Fin D) ℂ := 1
  let diagonalValues : Matrix (Fin m) (Fin m) ℂ :=
    diagonal (fun i => (hL.eigenvalues i : ℂ))
  have hU : Uᴴ * U = 1 := Unitary.coe_star_mul_self hL.eigenvectorUnitary
  have hρ : ρL = U * diagonalValues * Uᴴ := by
    simpa [U, diagonalValues, Matrix.star_eq_conjTranspose, Matrix.mul_assoc,
      Function.comp_def] using hL.spectral_theorem
  have hI : Iᴴ * I = 1 := by simp [I]
  let E := W * (U ⊗ₘ I)
  have hE : Eᴴ * E = 1 := matrix_isometry_mul _ _ hW (matrix_isometry_tensor _ _ hU hI)
  have hs : (D : ℂ)⁻¹ • I = diagonal (fun _ : Fin D => (D : ℂ)⁻¹) := by
    ext i j
    by_cases h : i = j <;> simp [I, h]
  have hdiag : diagonalValues ⊗ₘ ((D : ℂ)⁻¹ • I) =
      diagonal (fun ij : Fin m × Fin D => ((hL.eigenvalues ij.1 / (D : ℝ) : ℝ) : ℂ)) := by
    rw [hs]
    dsimp only [diagonalValues, tensor]
    rw [diagonal_kronecker_diagonal]
    simp [div_eq_mul_inv]
  have hTensor : ρL ⊗ₘ ((D : ℂ)⁻¹ • I) =
      (U ⊗ₘ I) * (diagonalValues ⊗ₘ ((D : ℂ)⁻¹ • I)) * (U ⊗ₘ I)ᴴ := by
    rw [tensor_adjoint, tensor_sandwich, ← hρ]
    simp [I]
  change (W * (ρL ⊗ₘ ((D : ℂ)⁻¹ • I)) * Wᴴ).charpoly = _
  rw [hTensor, hdiag]
  simpa only [E, conjTranspose_mul, Matrix.mul_assoc] using
    isometric_diagonal_spectrum E hE _ hdim

theorem replicated_entropy {m D : ℕ} (hD : 0 < D) (p : Fin m → ℝ)
    (hp : ∀ i, 0 ≤ p i) (hn : ∑ i, p i = 1) :
    shannonEntropy (fun ij : Fin m × Fin D => p ij.1 / D) = shannonEntropy p + Real.log D := by
  have hD' : (D : ℝ) ≠ 0 := by exact_mod_cast hD.ne'
  have component (i : Fin m) :
      (D : ℝ) * (p i / D * Real.log (p i / D)) =
      p i * Real.log (p i) - p i * Real.log D := by
    rcases (hp i).eq_or_lt with h | h
    · simp [← h]
    · rw [Real.log_div h.ne' hD']
      field_simp
  simp only [shannonEntropy_eq_neg_sum, Fintype.sum_prod_type, Finset.sum_const, Finset.card_univ,
    Fintype.card_fin, nsmul_eq_mul, component]
  rw [Finset.sum_sub_distrib, ← Finset.sum_mul, hn, one_mul]
  ring

theorem pure_logical_entropy {m D : ℕ} (hD : 0 < D) (p : Fin m → ℝ)
    (hp : ∀ i, 0 ≤ p i) (hn : ∑ i, p i = 1) (hpure : shannonEntropy p = 0) :
    shannonEntropy (fun ij : Fin m × Fin D => p ij.1 / D) = Real.log D := by
  rw [replicated_entropy hD p hp hn, hpure, zero_add]

/-- On a Hermitian matrix the complex roots are real, and zeros contribute no entropy. -/
noncomputable def vonNeumannEntropy [Fintype A] [DecidableEq A] (ρ : Matrix A A ℂ) : ℝ :=
  -(ρ.charpoly.roots.map (fun x => x.re * Real.log x.re)).sum

theorem vonNeumannEntropy_eq_shannon [Fintype A] [DecidableEq A]
    {ρ : Matrix A A ℂ} (hρ : ρ.IsHermitian) :
    vonNeumannEntropy ρ = shannonEntropy hρ.eigenvalues := by
  rw [vonNeumannEntropy, hρ.roots_charpoly_eq_eigenvalues, Multiset.map_map]
  have reOfReal (x : ℝ) : (RCLike.ofReal (K := ℂ) x).re = x :=
    RCLike.ofReal_re (K := ℂ) x
  simp only [shannonEntropy_eq_neg_sum, Finset.sum, Function.comp_apply, reOfReal]

theorem boundary_vonNeumannEntropy [Fintype A] [DecidableEq A]
    {m D : ℕ} (hD : 0 < D) (W : Matrix A (Fin m × Fin D) ℂ) (hW : Wᴴ * W = 1)
    (ρL : Matrix (Fin m) (Fin m) ℂ) (hL : ρL.IsHermitian)
    (hdim : Fintype.card (Fin m × Fin D) ≤ Fintype.card A)
    (hp : ∀ i, 0 ≤ hL.eigenvalues i) (hn : ∑ i, hL.eigenvalues i = 1) :
    vonNeumannEntropy (W * (ρL ⊗ₘ ((D : ℂ)⁻¹ • (1 : Matrix (Fin D) (Fin D) ℂ))) * Wᴴ) =
      vonNeumannEntropy ρL + Real.log D := by
  classical
  let q := fun ij : Fin m × Fin D => hL.eigenvalues ij.1 / (D : ℝ)
  let δ := Fintype.card A - Fintype.card (Fin m × Fin D)
  rw [vonNeumannEntropy_eq_shannon hL, ← replicated_entropy hD _ hp hn,
    vonNeumannEntropy, boundary_spectrum W hW ρL hL hdim]
  change -(((Polynomial.X ^ δ * ∏ ij, (Polynomial.X - Polynomial.C (q ij : ℂ))).roots).map
    (fun x => x.re * Real.log x.re)).sum = shannonEntropy q
  have hprod : (∏ ij, (Polynomial.X - Polynomial.C (q ij : ℂ))) ≠ 0 := by
    simp [Finset.prod_ne_zero_iff, Polynomial.X_sub_C_ne_zero]
  rw [Polynomial.roots_mul (mul_ne_zero (pow_ne_zero _ Polynomial.X_ne_zero) hprod),
    Polynomial.roots_pow, Polynomial.roots_X, Polynomial.roots_prod _ Finset.univ hprod]
  simp only [Polynomial.roots_X_sub_C, Multiset.bind_singleton, Multiset.map_add,
    Multiset.map_nsmul, Multiset.sum_add, Multiset.sum_nsmul, Multiset.map_singleton,
    Multiset.sum_singleton, Complex.zero_re, zero_mul, smul_zero, zero_add, Multiset.map_map,
    Function.comp_apply, Complex.ofReal_re, shannonEntropy_eq_neg_sum, Finset.sum]

theorem factored_encoding_vonNeumannEntropy [Fintype R] [DecidableEq R]
    [Fintype A] [DecidableEq A] [Fintype Ac] {m D : ℕ} (hD : 0 < D)
    (ρ : Matrix (Fin m × R) (Fin m × R) ℂ)
    (W : Matrix A (Fin m × Fin D) ℂ) (V : Matrix Ac (R × Fin D) ℂ)
    (hW : Wᴴ * W = 1) (hV : Vᴴ * V = 1)
    (hL : (partialTrace ρ).IsHermitian)
    (hdim : Fintype.card (Fin m × Fin D) ≤ Fintype.card A)
    (hp : ∀ i, 0 ≤ hL.eigenvalues i) (hn : ∑ i, hL.eigenvalues i = 1) :
    vonNeumannEntropy (partialTrace ((W ⊗ₘ V) * logicalBell ρ D * (Wᴴ ⊗ₘ Vᴴ))) =
      vonNeumannEntropy (partialTrace ρ) + Real.log D := by
  rw [factored_encoding_partialTrace ρ D W V hV]
  exact boundary_vonNeumannEntropy hD W hW _ hL hdim hp hn

end QBDMathlib.Ch16
