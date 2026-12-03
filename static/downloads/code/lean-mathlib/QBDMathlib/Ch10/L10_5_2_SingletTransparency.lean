module

public import QBDMathlib.Ch10.Defs
public import Mathlib.Analysis.Normed.Algebra.MatrixExponential
public import Mathlib.Analysis.Matrix.Normed
public import Mathlib.Analysis.SpecialFunctions.Exponential
public import Mathlib.LinearAlgebra.Matrix.Kronecker

@[expose] public section

namespace QBDMathlib.Ch10

open Matrix Complex
open scoped Kronecker Matrix.Norms.Operator
noncomputable section

/-- Exponentiation preserves a scalar action on the image of a right factor. -/
theorem exp_mul_of_eigen {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
    (H P : A) (z : ℂ) (h : H * P = z • P) :
    NormedSpace.exp H * P = Complex.exp z • P := by
  have powers (n : ℕ) : H ^ n * P = z ^ n • P := by
    induction n with
    | zero => simp
    | succ n ih => rw [pow_succ', mul_assoc, ih, mul_smul_comm, h, smul_smul, pow_succ]
  rw [Complex.exp_eq_exp_ℂ]
  simp only [NormedSpace.exp_eq_tsum ℂ]
  rw [← (NormedSpace.expSeries_summable' (𝕂 := ℂ) H).tsum_mul_right P]
  simp_rw [smul_mul_assoc, powers, smul_smul]
  exact (NormedSpace.expSeries_summable' (𝕂 := ℂ) z).tsum_smul_const P

def probeHamiltonian [Fintype G] (ρ : G → Matrix N N ℂ) (B : G → Matrix K K ℂ) :
    Matrix (N × K) (N × K) ℂ := ∑ a, ρ a ⊗ₖ B a

theorem singlet_probe_annihilates [Fintype G] [Fintype N] [Fintype K]
    (ρ : G → Matrix N N ℂ) (B : G → Matrix K K ℂ) (P : Matrix N N ℂ)
    (h : ∀ a, ρ a * P = 0) [DecidableEq K] :
    probeHamiltonian ρ B * (P ⊗ₖ (1 : Matrix K K ℂ)) = 0 := by
  rw [probeHamiltonian, Finset.sum_mul]
  simp [← Matrix.mul_kronecker_mul, h]

set_option backward.isDefEq.respectTransparency false in
theorem singlet_probe_evolution [Fintype G] [Fintype N] [Fintype K]
    [DecidableEq N] [DecidableEq K]
    (ρ : G → Matrix N N ℂ) (B : G → Matrix K K ℂ) (P : Matrix N N ℂ)
    (h : ∀ a, ρ a * P = 0) (t : ℝ) :
    NormedSpace.exp ((-I * t) • probeHamiltonian ρ B) *
      (P ⊗ₖ (1 : Matrix K K ℂ)) = P ⊗ₖ (1 : Matrix K K ℂ) := by
  have hh : ((-I * (t : ℂ)) • probeHamiltonian ρ B) * (P ⊗ₖ (1 : Matrix K K ℂ)) =
      (0 : ℂ) • (P ⊗ₖ (1 : Matrix K K ℂ)) := by
    rw [smul_mul_assoc, singlet_probe_annihilates ρ B P h, smul_zero, zero_smul]
  simpa only [Complex.exp_zero, one_smul] using exp_mul_of_eigen _ _ 0 hh

end
end QBDMathlib.Ch10
