module

public import QBDMathlib.Ch10.T10_5_1_LogicalZGate
public import QBDMathlib.Ch10.L10_1_6_BasisMeasurability

@[expose] public section

namespace QBDMathlib.Ch10

open Matrix Complex
open scoped Kronecker Matrix.Norms.Operator
noncomputable section

def P₁₁ : PointerMatrix := P₁ ⊗ₖ P₁

theorem controlled_projector_idempotent : P₁₁ * P₁₁ = P₁₁ := by
  simp only [P₁₁, ← Matrix.mul_kronecker_mul, (color_spectral_projectors 1).2.2.2.1]

theorem exp_projector {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
    (P : A) (z : ℂ) (hP : P * P = P) :
    NormedSpace.exp (z • P) = 1 + (Complex.exp z - 1) • P := by
  have h₁ := exp_mul_of_eigen (z • P) P z (by rw [smul_mul_assoc, hP])
  have h₂ := exp_mul_of_eigen (z • P) (1 - P) 0 (by
    rw [smul_mul_assoc, mul_sub, mul_one, hP, sub_self, smul_zero, zero_smul])
  rw [Complex.exp_zero, one_smul, mul_sub, mul_one, h₁] at h₂
  calc
    _ = (NormedSpace.exp (z • P) - Complex.exp z • P) + Complex.exp z • P :=
      (sub_add_cancel _ _).symm
    _ = _ := by
      rw [h₂, sub_smul, one_smul]
      abel

def CZ : PointerMatrix := 1 - (2 : ℂ) • P₁₁

set_option backward.isDefEq.respectTransparency false in
theorem controlled_phase_exponential (J t : ℝ) :
    NormedSpace.exp ((-I * ((J : ℂ) * t)) • P₁₁) =
      1 + (Complex.exp (-I * ((J : ℂ) * t)) - 1) • P₁₁ :=
  exp_projector _ _ controlled_projector_idempotent

theorem calibrated_controlled_phase (J t : ℝ) (h : J * t = Real.pi) :
    NormedSpace.exp ((-I * ((J : ℂ) * t)) • P₁₁) = CZ := by
  have hc : (J : ℂ) * t = Real.pi := by exact_mod_cast h
  rw [controlled_phase_exponential, hc, show -I * (Real.pi : ℂ) = -((Real.pi : ℂ) * I) by ring,
    Complex.exp_neg_pi_mul_I, CZ, show (-1 : ℂ) - 1 = -2 by norm_num, neg_smul, sub_eq_add_neg]

end
end QBDMathlib.Ch10
