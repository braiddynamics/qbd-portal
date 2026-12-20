module

public import QBDMathlib.Ch10.L10_5_2_SingletTransparency
public import QBDMathlib.Ch10.T10_6_1_HadamardGate

@[expose] public section

namespace QBDMathlib.Ch10

open QBDMathlib.Core.QuantumGates

open Matrix Complex
open scoped Kronecker Matrix.Norms.Operator
noncomputable section

theorem exp_involution {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
    (S : A) (hS : S * S = 1) (u : ℝ) :
    NormedSpace.exp ((-((u : ℂ) * I)) • S) =
      (Real.cos u : ℂ) • (1 : A) - ((Real.sin u : ℂ) * I) • S := by
  let z : ℂ := -((u : ℂ) * I)
  have hp : S * (1 + S) = 1 + S := by rw [mul_add, mul_one, hS, add_comm]
  have hm : S * (1 - S) = -(1 - S) := by rw [mul_sub, mul_one, hS, neg_sub]
  have ep := exp_mul_of_eigen (z • S) (1 + S) z (by rw [smul_mul_assoc, hp])
  have em := exp_mul_of_eigen (z • S) (1 - S) (-z)
    (by
      rw [smul_mul_assoc, hm]
      exact (smul_neg z (1 - S)).trans (neg_smul z (1 - S)).symm)
  have h : (2 : ℂ) • NormedSpace.exp (z • S) =
      Complex.exp z • (1 + S) + Complex.exp (-z) • (1 - S) := by
    rw [← ep, ← em, mul_add, mul_sub, mul_one]
    module
  have ez : Complex.exp z = (Real.cos u : ℂ) - (Real.sin u : ℂ) * I := by
    rw [show z = (-(u : ℂ)) * I by simp [z], Complex.exp_mul_I, Complex.cos_neg,
      Complex.sin_neg, ← Complex.ofReal_cos, ← Complex.ofReal_sin]
    ring
  have enz : Complex.exp (-z) = (Real.cos u : ℂ) + (Real.sin u : ℂ) * I := by
    rw [show -z = (u : ℂ) * I by simp [z], Complex.exp_mul_I,
      ← Complex.ofReal_cos, ← Complex.ofReal_sin]
  rw [ez, enz] at h
  change NormedSpace.exp (z • S) = _
  have scaled := congrArg (fun x : A => (2 : ℂ)⁻¹ • x) h
  rw [smul_smul, inv_mul_cancel₀ (by norm_num : (2 : ℂ) ≠ 0), one_smul] at scaled
  rw [scaled]
  module

def syndromeInteraction [Fintype N] [DecidableEq N] (S : Matrix N N ℂ) (g t : ℝ) :
    Matrix (N × Fin 2) (N × Fin 2) ℂ :=
  NormedSpace.exp ((-I * t) • (g • (S ⊗ₖ σZ)))

set_option backward.isDefEq.respectTransparency false in
theorem syndrome_coupling_formula [Fintype N] [DecidableEq N] (S : Matrix N N ℂ)
    (hS : S * S = 1) (g t : ℝ) :
    syndromeInteraction S g t =
      (Real.cos (g*t) : ℂ) • 1 - ((Real.sin (g*t) : ℂ) * I) • (S ⊗ₖ σZ) := by
  have hs : (S ⊗ₖ σZ) * (S ⊗ₖ σZ) = 1 := by
    rw [← Matrix.mul_kronecker_mul, hS, pauliZ_square, Matrix.one_kronecker_one]
  have hg : g • (S ⊗ₖ σZ) = (g : ℂ) • (S ⊗ₖ σZ) := by
    ext i j
    simp [Complex.real_smul]
  rw [syndromeInteraction, hg, smul_smul]
  have hgt : (-I * (t : ℂ)) * (g : ℂ) = -(((g*t : ℝ) : ℂ) * I) := by push_cast; ring
  rw [hgt]
  exact exp_involution _ hs (g*t)

theorem syndrome_coupling_commutes [Fintype N] [DecidableEq N] (S : Matrix N N ℂ)
    (hS : S * S = 1) (g t : ℝ) :
    Commute (syndromeInteraction S g t) (S ⊗ₖ (1 : LogicalMatrix)) := by
  rw [syndrome_coupling_formula S hS]
  apply Commute.sub_left
  · exact (Commute.one_left _).smul_left _
  · apply Commute.smul_left
    show (S ⊗ₖ σZ) * (S ⊗ₖ (1 : LogicalMatrix)) =
      (S ⊗ₖ (1 : LogicalMatrix)) * (S ⊗ₖ σZ)
    rw [← Matrix.mul_kronecker_mul, ← Matrix.mul_kronecker_mul, Matrix.mul_one, Matrix.one_mul]

def syndromePointer (sign : ℂ) (u : ℝ) : Fin 2 → ℂ :=
  ((Real.cos u : ℂ) • (1 : LogicalMatrix) -
    ((Real.sin u : ℂ) * I * sign) • σZ) *ᵥ ketPlus

private theorem kronecker_mulVec_product [Fintype N] (A : Matrix N N ℂ) (B : LogicalMatrix)
    (v : N → ℂ) (w : Fin 2 → ℂ) (p : N × Fin 2) :
    ((A ⊗ₖ B) *ᵥ (fun ij => v ij.1 * w ij.2)) p = (A *ᵥ v) p.1 * (B *ᵥ w) p.2 := by
  simp only [Matrix.mulVec, dotProduct, Fintype.sum_prod_type]
  rw [Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro i _
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  change (A p.1 i * B p.2 j) * (v i * w j) = _
  ring

theorem syndrome_pointer_branch [Fintype N] [DecidableEq N] (S : Matrix N N ℂ)
    (hS : S * S = 1) (g t : ℝ) (sign : ℂ) (v : N → ℂ) (hv : S *ᵥ v = sign • v) :
    syndromeInteraction S g t *ᵥ (fun ij => v ij.1 * ketPlus ij.2) =
      fun ij => v ij.1 * syndromePointer sign (g*t) ij.2 := by
  funext p
  rw [syndrome_coupling_formula S hS]
  simp only [Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec, Pi.smul_apply,
    Pi.sub_apply, kronecker_mulVec_product, hv, smul_eq_mul, syndromePointer]
  ring

theorem syndrome_pointers_orthogonal :
    dotProduct (star (syndromePointer 1 (Real.pi / 4))) (syndromePointer (-1) (Real.pi / 4)) = 0 := by
  let a : ℂ := Real.sqrt 2 / 2
  have ha : star a = a := by simp [a]
  have hs : star invSqrtTwo = invSqrtTwo := by simp [invSqrtTwo]
  rw [dotProduct, Fin.sum_univ_two]
  simp only [syndromePointer, Real.cos_pi_div_four, Real.sin_pi_div_four, Matrix.sub_mulVec,
    Matrix.smul_mulVec, Matrix.one_mulVec, Pi.star_apply, Pi.sub_apply, Pi.smul_apply,
    Matrix.mulVec, dotProduct, Fin.sum_univ_two, σZ, ketPlus_unfold, ket0, ket1]
  push_cast
  change _ = (0 : ℂ)
  simp [← show a = (Real.sqrt 2 : ℂ) / 2 by simp [a], ha, hs, Complex.conj_I]
  linear_combination (2 * (a * invSqrtTwo)^2) * Complex.I_mul_I

end
end QBDMathlib.Ch10
