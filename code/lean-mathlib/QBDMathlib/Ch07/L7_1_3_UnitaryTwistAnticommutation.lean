module

public import QBD.Ch07.L7_1_3_UnitaryTwistAnticommutation
public import QBDMathlib.Ch07.Defs
public import Mathlib.Tactic.FinCases

@[expose] public section

open QBD.Ch07

namespace QBDMathlib.Ch07

open QBDMathlib.Core.QuantumGates

theorem rung_basis_spin (bits : Fin n → Bool) :
    SpinOperator n (Finsupp.single bits 1) =
      Finsupp.single bits (spinSign (List.ofFn bits) : ℂ) := by
  rw [SpinOperator, Finsupp.lsum_single]
  simp

theorem pauli_half_twist_unitary : pauliX.conjTranspose * pauliX = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [pauliX, Matrix.conjTranspose_apply, Matrix.mul_apply, Fin.sum_univ_two]

theorem pauli_half_twist_anticommutes :
    pauliX * pauliZ = -(pauliZ * pauliX) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [pauliX, pauliZ, Matrix.mul_apply, Fin.sum_univ_two]

theorem spinor_rotation_unitary (angle : ℝ) :
    (spinorRotation angle).conjTranspose * spinorRotation angle = 1 := by
  rw [spinorRotation, Matrix.diagonal_conjTranspose, Matrix.diagonal_mul_diagonal]
  ext i j
  by_cases h : i = j
  · subst j
    simp only [Matrix.diagonal_apply_eq, Matrix.one_apply_eq]
    let z := Circle.exp (if i = 0 then -(angle / 2) else angle / 2)
    change star (z : ℂ) * (z : ℂ) = 1
    rw [Complex.star_def, ← Circle.coe_inv_eq_conj, ← Circle.coe_mul, inv_mul_cancel, Circle.coe_one]
  · simp [Matrix.diagonal, h]

theorem spinor_rotation_periods :
    spinorRotation (2 * Real.pi) = -1 ∧ spinorRotation (4 * Real.pi) = 1 := by
  have hp : (2 * Real.pi) / 2 = Real.pi := by ring
  have htp : (4 * Real.pi) / 2 = 2 * Real.pi := by ring
  constructor <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [spinorRotation, Matrix.diagonal, hp, htp, Complex.exp_neg, Complex.exp_two_pi_mul_I]

end QBDMathlib.Ch07

#print axioms QBDMathlib.Ch07.rung_basis_spin
#print axioms QBDMathlib.Ch07.pauli_half_twist_unitary
#print axioms QBDMathlib.Ch07.pauli_half_twist_anticommutes
#print axioms QBDMathlib.Ch07.spinor_rotation_unitary
#print axioms QBDMathlib.Ch07.spinor_rotation_periods
