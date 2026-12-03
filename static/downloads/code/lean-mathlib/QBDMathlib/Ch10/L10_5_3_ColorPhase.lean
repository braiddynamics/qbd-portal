module

public import QBDMathlib.Ch10.Defs
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

@[expose] public section

namespace QBDMathlib.Ch10

open Matrix Complex
noncomputable section

def colorHolonomy (θ : ℝ) : LogicalMatrix := Matrix.diagonal ![1, Complex.exp (θ * I)]

theorem phase_conj_product (θ : ℝ) :
    (starRingEnd ℂ) (Complex.exp ((θ : ℂ) * I)) * Complex.exp ((θ : ℂ) * I) = 1 := by
  rw [← Complex.exp_conj]
  simp only [map_mul, Complex.conj_ofReal, Complex.conj_I, ← Complex.exp_add]
  rw [show (θ : ℂ) * -I + (θ : ℂ) * I = 0 by ring, Complex.exp_zero]

theorem color_holonomy_unitary (θ : ℝ) :
    (colorHolonomy θ).conjTranspose * colorHolonomy θ = 1 ∧
    colorHolonomy θ * (colorHolonomy θ).conjTranspose = 1 := by
  have h := phase_conj_product θ
  constructor <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [colorHolonomy, Matrix.mul_apply, Fin.sum_univ_two, h, mul_comm (Complex.exp _)]

theorem color_holonomy_basis (θ : ℝ) :
    colorHolonomy θ *ᵥ ket0 = ket0 ∧
    colorHolonomy θ *ᵥ ket1 = Complex.exp ((θ : ℂ) * I) • ket1 := by
  constructor <;> funext i <;> fin_cases i <;>
    simp [colorHolonomy, Matrix.mulVec_diagonal, ket0, ket1]

theorem color_holonomy_logical_z (k : ℤ) : colorHolonomy (Real.pi + 2 * Real.pi * k) = σZ := by
  have h : Complex.exp (((Real.pi + 2 * Real.pi * k : ℝ) : ℂ) * I) = -1 := by
    push_cast
    rw [show ((Real.pi : ℂ) + 2 * Real.pi * k) * I =
      (Real.pi : ℂ) * I + (k : ℂ) * (2 * Real.pi * I) by ring,
      Complex.exp_add, Complex.exp_pi_mul_I, Complex.exp_int_mul_two_pi_mul_I, mul_one]
  push_cast at h
  ext i j
  fin_cases i <;> fin_cases j <;> simp [colorHolonomy, σZ, h]

theorem pauliZ_square : σZ * σZ = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [σZ, Matrix.mul_apply, Fin.sum_univ_two]

end
end QBDMathlib.Ch10
