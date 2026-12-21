module

public import QBDMathlib.Ch16.L16_7_7_OrthogonalMixture

@[expose] public section

namespace QBDMathlib.Ch16.Cut
open QBDMathlib.Core.Matrix
open Matrix
open scoped Kronecker
noncomputable section

open scoped ComplexOrder
variable {S A B : Type*} [Fintype S] [DecidableEq S] [Fintype A] [Fintype B]
variable (c : Code S A B)

variable {ρ : Op (Logical c)}

omit [DecidableEq S] in
theorem mass_sum (ht : ρ.trace = 1) : ∑ s, mass c ρ s = 1 := by
  have eq : ∑ s, (marginal c ρ s).trace = ρ.trace := by
    simp only [Matrix.trace, diag_apply, marginal, Matrix.sum_apply, submatrix_apply,
      Fintype.sum_sigma, Fintype.sum_prod_type]
  rw [← Complex.one_re, ← ht, ← eq, Complex.re_sum]
  rfl

theorem offset_trace (ρ : Op (Logical c)) :
    (ρ * offset c).trace.re = ∑ s, mass c ρ s * shannonEntropy (c.μ s) := by
  have eq : offset c = diagonal (fun x : Logical c => (shannonEntropy (c.μ x.1) : ℂ)) := by
    ext x y
    by_cases h : x = y
    · subst y
      simp [offset, sectorProjection, Matrix.sum_apply]
    · simp [offset, sectorProjection, Matrix.sum_apply, h]
  rw [eq, Matrix.trace, Fintype.sum_sigma, Complex.re_sum]
  apply Finset.sum_congr rfl
  intro s _
  simp [mass, marginal, Matrix.trace, diag_apply, Fintype.sum_prod_type, Matrix.mul_diagonal,
    Matrix.sum_apply, Complex.re_sum, Finset.sum_mul]

theorem recorded_sector_entropy [DecidableEq A] (hρ : ρ.PosSemidef ∧ ρ.trace = 1) :
    vonNeumannEntropy (retained c ρ) = shannonEntropy (mass c ρ) +
      (∑ s, mass c ρ s * dataEntropy c ρ s) + (ρ * offset c).trace.re := by
  have h := hρ.1
  have hq (s : S) (hp : 0 < mass c ρ s) : ∑ x, weights c h s x = 1 := by
    simp only [weights, Fintype.sum_prod_type, ← Finset.mul_sum, c.norm, mul_one,
      logical_sum c h s hp]
  have eq := orthogonal_mixture (modes c h) (modes_iso c h) (modes_orth c h)
    (mass c ρ) (weights c h) (mass_nonneg c h) hq
  have block (s : S) :
      c.W s * (marginal c ρ s ⊗ₘ ancilla c s) * (c.W s)ᴴ =
      (mass c ρ s : ℂ) •
        (modes c h s * diagonal (fun x => (weights c h s x : ℂ)) * (modes c h s)ᴴ) := by
    rw [← block_diagonal c h, ← Matrix.smul_mul, ← Matrix.mul_smul,
      ← smul_kronecker, rescale c h]
  rw [block_reduction, Finset.sum_congr rfl (fun s _ => block s), eq, offset_trace, add_assoc,
    ← Finset.sum_add_distrib]
  congr 1
  apply Finset.sum_congr rfl
  intro s _
  rcases (mass_nonneg c h s).eq_or_lt with he | hp
  · rw [← he]; simp
  have he : dataEntropy c ρ s = shannonEntropy (logicalWeights c h s) := by
    have hb := vonNeumannEntropy_eq_shannon (base_psd c h s).isHermitian
    change vonNeumannEntropy (base c ρ s) = shannonEntropy (logicalWeights c h s) at hb
    rw [← hb]
    simp [dataEntropy, base, hp]
  rw [he, ← mul_add, ← product_entropy _ _ (logical_sum c h s hp) (c.norm s)]
  rfl

theorem flat_bell [DecidableEq A] [Unique S] (hρ : ρ.PosSemidef ∧ ρ.trace = 1)
    (flat : ∀ k, c.μ default k = (c.d default : ℝ)⁻¹) :
    vonNeumannEntropy (retained c ρ) =
    vonNeumannEntropy (marginal c ρ default) + Real.log (c.d default) := by
  have hm := mass_sum c hρ.2
  rw [Fintype.sum_unique] at hm
  have ha : shannonEntropy (c.μ default) = Real.log (c.d default) := by
    have e : ∀ k, Real.log (c.μ default k) = -Real.log (c.d default) :=
      fun k => by rw [flat, Real.log_inv]
    simp only [shannonEntropy_eq_neg_sum, e, ← Finset.sum_mul, c.norm, one_mul, neg_neg]
  rw [recorded_sector_entropy c hρ, offset_trace, Fintype.sum_unique, Fintype.sum_unique, ha]
  simp [shannonEntropy_eq_neg_sum, hm, dataEntropy, normalized]

end
end QBDMathlib.Ch16.Cut
