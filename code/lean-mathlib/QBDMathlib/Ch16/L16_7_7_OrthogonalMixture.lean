module

public import QBDMathlib.Ch16.L16_7_5_BlockSpectrum
public import QBDMathlib.Ch16.L16_7_6_ProductEntropy

@[expose] public section

namespace QBDMathlib.Ch16.Cut
open Matrix
open scoped Kronecker
noncomputable section

open scoped ComplexOrder
variable {S A B : Type*} [Fintype S] [DecidableEq S] [Fintype A] [Fintype B]
variable (c : Code S A B)

omit [Fintype S] [DecidableEq S] in
private theorem diagonal_entropy [DecidableEq A] {J : Type*} [Fintype J] [DecidableEq J]
    (W : Matrix A J ℂ) (hw : Wᴴ * W = 1) (q : J → ℝ) :
    vonNeumannEntropy (W * diagonal (fun j => (q j : ℂ)) * Wᴴ) = shannonEntropy q := by
  rw [vonNeumannEntropy, isometric_diagonal_spectrum W hw _ (iso_card W hw)]
  have hprod : (∏ i, (Polynomial.X - Polynomial.C (q i : ℂ))) ≠ 0 := by
    simp [Finset.prod_ne_zero_iff, Polynomial.X_sub_C_ne_zero]
  rw [Polynomial.roots_mul (mul_ne_zero (pow_ne_zero _ Polynomial.X_ne_zero) hprod),
    Polynomial.roots_pow, Polynomial.roots_X, Polynomial.roots_prod _ Finset.univ hprod]
  simp only [Polynomial.roots_X_sub_C, Multiset.bind_singleton, Multiset.map_add,
    Multiset.map_nsmul, Multiset.sum_add, Multiset.sum_nsmul, Multiset.map_singleton,
    Multiset.sum_singleton, Complex.zero_re, zero_mul, smul_zero, zero_add, Multiset.map_map,
    Function.comp_apply, Complex.ofReal_re, shannonEntropy_eq_neg_sum, Finset.sum]

variable {I : S → Type*} [∀ s, Fintype (I s)] [∀ s, DecidableEq (I s)]

theorem orthogonal_mixture [DecidableEq A]
    (W : ∀ s, Matrix A (I s) ℂ) (hw : ∀ s, (W s)ᴴ * W s = 1)
    (ho : ∀ s t, s ≠ t → (W s)ᴴ * W t = 0)
    (p : S → ℝ) (q : ∀ s, I s → ℝ) (hp : ∀ s, 0 ≤ p s)
    (hq : ∀ s, 0 < p s → ∑ i, q s i = 1) :
    vonNeumannEntropy (∑ s, (p s : ℂ) •
      (W s * diagonal (fun i => (q s i : ℂ)) * (W s)ᴴ)) =
    shannonEntropy p + ∑ s, p s * shannonEntropy (q s) := by
  let Z : Matrix A (Sigma I) ℂ := fun a x => W x.1 a x.2
  have hz : Zᴴ * Z = 1 := by
    ext ⟨s,i⟩ ⟨t,j⟩
    change ((W s)ᴴ * W t) i j = _
    by_cases h : s = t
    · subst t
      rw [hw]
      simp [Matrix.one_apply]
    · rw [ho _ _ h]
      simp [h]
  let r : Sigma I → ℝ := fun x => p x.1 * q x.1 x.2
  have eq : (∑ s, (p s : ℂ) • (W s * diagonal (fun i => (q s i : ℂ)) * (W s)ᴴ)) =
      Z * diagonal (fun x => (r x : ℂ)) * Zᴴ := by
    ext a b
    rw [Matrix.sum_apply, Matrix.mul_apply, Fintype.sum_sigma]
    apply Finset.sum_congr rfl
    intro s _
    rw [Matrix.smul_apply, smul_eq_mul, Matrix.mul_apply, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    rw [Matrix.mul_diagonal, Matrix.mul_diagonal]
    rw [conjTranspose_apply, conjTranspose_apply]
    simp only [r, Z, Complex.ofReal_mul]
    ring
  rw [eq, diagonal_entropy Z hz, shannonEntropy_eq_neg_sum, Fintype.sum_sigma]
  have row (s : S) : (∑ i, r ⟨s,i⟩ * Real.log (r ⟨s,i⟩)) =
      p s * Real.log (p s) + p s * ∑ i, q s i * Real.log (q s i) := by
    rcases (hp s).eq_or_lt with he | he
    · simp [r, ← he]
    simp only [r, log_product, Finset.sum_add_distrib, ← Finset.sum_mul, ← Finset.mul_sum,
      hq s he, one_mul]
  simp only [row, Finset.sum_add_distrib, shannonEntropy_eq_neg_sum, mul_neg, Finset.sum_neg_distrib,
    neg_add]

end
end QBDMathlib.Ch16.Cut
