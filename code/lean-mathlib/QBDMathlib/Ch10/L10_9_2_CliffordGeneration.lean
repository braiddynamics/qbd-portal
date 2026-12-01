module

public import QBDMathlib.Ch10.L10_8_8_GateSetUniversality
public import QBDMathlib.Ch10.T10_7_1_ControlledZGate

@[expose] public section

namespace QBDMathlib.Ch10

open Matrix Complex
open scoped Kronecker
noncomputable section

def CNOT : PointerMatrix := pointerUnitary

theorem gate_s_conjugates_x : gateS * σX * gateS.conjTranspose = σY := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [gateS, phaseGate, σX, σY, Matrix.mul_apply, Fin.sum_univ_two]

theorem gate_s_adjoint : gateS.conjTranspose = gateS ^ 3 := by
  rw [show (3 : ℕ) = 2 + 1 by decide, pow_succ, gate_s_square]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [gateS, phaseGate, σZ, Matrix.mul_apply, Fin.sum_univ_two]

theorem cz_projector_blocks : CZ = P₀ ⊗ₖ (1 : LogicalMatrix) + P₁ ⊗ₖ σZ := by
  rw [cz_diagonal]
  ext ⟨a,b⟩ ⟨c,d⟩
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    simp [P₀, P₁, σZ]

theorem controlled_z_to_cnot :
    ((1 : LogicalMatrix) ⊗ₖ hadamard) * CZ * ((1 : LogicalMatrix) ⊗ₖ hadamard) = CNOT := by
  rw [cz_projector_blocks, Matrix.mul_add, Matrix.add_mul]
  simp only [← Matrix.mul_kronecker_mul, Matrix.one_mul, Matrix.mul_one, hadamard_square,
    hadamard_conjugates_z, CNOT, pointerUnitary]

def cnotTarget (a b : Fin 2) : Fin 2 := if a = 0 then b else 1 - b

theorem cnot_basis (a b : Fin 2) :
    CNOT *ᵥ twoBasis a b = twoBasis a (cnotTarget a b) := by
  funext ⟨i,j⟩
  fin_cases a <;> fin_cases b <;> fin_cases i <;> fin_cases j <;>
    norm_num [CNOT, pointerUnitary, twoBasis, cnotTarget, P₀, P₁, σX, Matrix.mulVec,
      dotProduct, Fintype.sum_prod_type, Fin.sum_univ_two, Matrix.one_apply]

theorem clifford_generation :
    gateT ^ 2 = gateS ∧ gateS ^ 2 = σZ ∧ hadamard * σZ * hadamard = σX ∧
    gateS * σX * gateS.conjTranspose = σY ∧ gateS.conjTranspose = gateS ^ 3 ∧
    ((1 : LogicalMatrix) ⊗ₖ hadamard) * CZ * ((1 : LogicalMatrix) ⊗ₖ hadamard) = CNOT ∧
    (∀ a b, CNOT *ᵥ twoBasis a b = twoBasis a (cnotTarget a b)) :=
  ⟨gate_t_square, gate_s_square, hadamard_conjugates_z, gate_s_conjugates_x,
    gate_s_adjoint, controlled_z_to_cnot, cnot_basis⟩

end
end QBDMathlib.Ch10
