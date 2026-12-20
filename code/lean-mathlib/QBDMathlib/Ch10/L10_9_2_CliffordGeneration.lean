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
    ((1 : LogicalMatrix) ⊗ₖ QBDMathlib.Core.QuantumGates.hadamard) * CZ *
      ((1 : LogicalMatrix) ⊗ₖ QBDMathlib.Core.QuantumGates.hadamard) = CNOT := by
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

theorem hadamard_conjugates_y :
    QBDMathlib.Core.QuantumGates.hadamard * σY * QBDMathlib.Core.QuantumGates.hadamard = -σY := by
  rw [hadamard_unfold, Matrix.smul_mul, Matrix.smul_mul, Matrix.mul_smul, smul_smul,
    ← pow_two, invSqrtTwo_square]
  ext i j
  fin_cases i <;> fin_cases j <;> norm_num [σY, Matrix.mul_apply, Fin.sum_univ_two] <;> ring

theorem gate_s_conjugates_y : gateS * σY * gateS.conjTranspose = -σX := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [gateS, phaseGate, σX, σY, Matrix.mul_apply, Fin.sum_univ_two, Complex.I_mul_I]

theorem gate_s_conjugates_z : gateS * σZ * gateS.conjTranspose = σZ := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [gateS, phaseGate, σZ, Matrix.mul_apply, Fin.sum_univ_two, Complex.I_mul_I]

theorem cnot_adjoint : CNOT.conjTranspose = CNOT := by
  ext ⟨a, b⟩ ⟨c, d⟩
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    simp [CNOT, pointerUnitary, P₀, P₁, σX]

theorem cnot_square : CNOT * CNOT = 1 := by
  have h : CNOT * CNOT.conjTranspose = 1 := pointer_is_unitary.2
  rwa [cnot_adjoint] at h

private theorem cnot_conjugates_of_intertwines {A B : PointerMatrix}
    (h : CNOT * A = B * CNOT) : CNOT * A * CNOT = B := by
  rw [h, Matrix.mul_assoc, cnot_square, Matrix.mul_one]

theorem cnot_conjugates_x_first :
    CNOT * (σX ⊗ₖ (1 : LogicalMatrix)) * CNOT = σX ⊗ₖ σX := by
  apply cnot_conjugates_of_intertwines
  ext ⟨a, b⟩ ⟨c, d⟩
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    norm_num [CNOT, pointerUnitary, P₀, P₁, σX, Matrix.mul_apply,
      Fintype.sum_prod_type, Fin.sum_univ_two, Matrix.one_apply]

theorem cnot_conjugates_x_second :
    CNOT * ((1 : LogicalMatrix) ⊗ₖ σX) * CNOT = (1 : LogicalMatrix) ⊗ₖ σX := by
  apply cnot_conjugates_of_intertwines
  ext ⟨a, b⟩ ⟨c, d⟩
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    norm_num [CNOT, pointerUnitary, P₀, P₁, σX, Matrix.mul_apply,
      Fintype.sum_prod_type, Fin.sum_univ_two, Matrix.one_apply]

theorem cnot_conjugates_z_first :
    CNOT * (σZ ⊗ₖ (1 : LogicalMatrix)) * CNOT = σZ ⊗ₖ (1 : LogicalMatrix) := by
  apply cnot_conjugates_of_intertwines
  ext ⟨a, b⟩ ⟨c, d⟩
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    norm_num [CNOT, pointerUnitary, P₀, P₁, σX, σZ, Matrix.mul_apply,
      Fintype.sum_prod_type, Fin.sum_univ_two, Matrix.one_apply]

theorem cnot_conjugates_z_second :
    CNOT * ((1 : LogicalMatrix) ⊗ₖ σZ) * CNOT = σZ ⊗ₖ σZ := by
  apply cnot_conjugates_of_intertwines
  ext ⟨a, b⟩ ⟨c, d⟩
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    norm_num [CNOT, pointerUnitary, P₀, P₁, σX, σZ, Matrix.mul_apply,
      Fintype.sum_prod_type, Fin.sum_univ_two, Matrix.one_apply]

def CNOT₂₁ : PointerMatrix := (1 : LogicalMatrix) ⊗ₖ P₀ + σX ⊗ₖ P₁

def SWAP : PointerMatrix := CNOT * CNOT₂₁ * CNOT

theorem cnot₂₁_basis (a b : Fin 2) :
    CNOT₂₁ *ᵥ twoBasis a b = twoBasis (cnotTarget b a) b := by
  funext ⟨i, j⟩
  fin_cases a <;> fin_cases b <;> fin_cases i <;> fin_cases j <;>
    norm_num [CNOT₂₁, twoBasis, cnotTarget, P₀, P₁, σX, Matrix.mulVec,
      dotProduct, Fintype.sum_prod_type, Fin.sum_univ_two, Matrix.one_apply]

theorem swap_basis (a b : Fin 2) : SWAP *ᵥ twoBasis a b = twoBasis b a := by
  rw [SWAP, ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec, cnot_basis, cnot₂₁_basis,
    cnot_basis]
  fin_cases a <;> fin_cases b <;> rfl

theorem logical_block_schur (W : LogicalMatrix)
    (hZ : W * σZ = σZ * W) (hX : W * σX = σX * W) :
    ∃ c : ℂ, W = c • (1 : LogicalMatrix) := by
  have z01 := congrArg (fun M : LogicalMatrix => M 0 1) hZ
  have z10 := congrArg (fun M : LogicalMatrix => M 1 0) hZ
  have x01 := congrArg (fun M : LogicalMatrix => M 0 1) hX
  simp [Matrix.mul_apply, Fin.sum_univ_two, σZ, σX] at z01 z10 x01
  refine ⟨W 0 0, ?_⟩
  ext i j
  fin_cases i <;> fin_cases j <;> simp
  · linear_combination -z01 / 2
  · linear_combination z10 / 2
  · exact x01.symm

theorem block_schur {m : ℕ} (W : Matrix (Fin 2 × Fin m) (Fin 2 × Fin m) ℂ)
    (hZ : W * (σZ ⊗ₖ (1 : Matrix (Fin m) (Fin m) ℂ)) = (σZ ⊗ₖ 1) * W)
    (hX : W * (σX ⊗ₖ (1 : Matrix (Fin m) (Fin m) ℂ)) = (σX ⊗ₖ 1) * W) :
    ∃ A : Matrix (Fin m) (Fin m) ℂ, W = (1 : LogicalMatrix) ⊗ₖ A := by
  refine ⟨fun i j => W (0, i) (0, j), ?_⟩
  ext ⟨a, i⟩ ⟨b, j⟩
  have z01 := congrArg (fun M : Matrix _ _ ℂ => M (0, i) (1, j)) hZ
  have z10 := congrArg (fun M : Matrix _ _ ℂ => M (1, i) (0, j)) hZ
  have x01 := congrArg (fun M : Matrix _ _ ℂ => M (0, i) (1, j)) hX
  simp [Matrix.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_two, Matrix.one_apply,
    σZ, σX, mul_ite, ite_mul, eq_comm] at z01 z10 x01
  change W (a, i) (b, j) = (1 : LogicalMatrix) a b * W (0, i) (0, j)
  fin_cases a <;> fin_cases b <;> simp
  · linear_combination z01 / 2
  · linear_combination z10 / 2
  · exact x01.symm

theorem clifford_generation :
    gateT ^ 2 = gateS ∧ gateS ^ 2 = σZ ∧
      QBDMathlib.Core.QuantumGates.hadamard * σZ * QBDMathlib.Core.QuantumGates.hadamard = σX ∧
    gateS * σX * gateS.conjTranspose = σY ∧ gateS.conjTranspose = gateS ^ 3 ∧
    ((1 : LogicalMatrix) ⊗ₖ QBDMathlib.Core.QuantumGates.hadamard) * CZ *
      ((1 : LogicalMatrix) ⊗ₖ QBDMathlib.Core.QuantumGates.hadamard) = CNOT ∧
    (∀ a b, CNOT *ᵥ twoBasis a b = twoBasis a (cnotTarget a b)) :=
  ⟨gate_t_square, gate_s_square, hadamard_conjugates_z, gate_s_conjugates_x,
    gate_s_adjoint, controlled_z_to_cnot, cnot_basis⟩

end
end QBDMathlib.Ch10
