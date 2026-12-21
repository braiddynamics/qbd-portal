module

public import QBDMathlib.Ch15.L15_4_2_QuantumTeleportation

@[expose] public section

namespace QBDMathlib.Ch15

open QBDMathlib.Core.Matrix
open QBDMathlib.Core.QuantumGates
open Matrix
open scoped BigOperators

noncomputable def pauliTwirl (T : OneQubit) : OneQubit :=
  (1 / 4 : ℂ) • (T + pauliX * T * pauliX + pauliY * T * pauliY + pauliZ * T * pauliZ)

theorem pauli_twirl_exact (T : OneQubit) :
    pauliTwirl T = (T.trace / 2) • 1 := by
  ext i j
  simp only [pauliTwirl, Matrix.smul_apply, Matrix.add_apply, Matrix.mul_apply, Matrix.trace,
    Matrix.diag_apply, Fin.sum_univ_two, smul_eq_mul]
  fin_cases i <;> fin_cases j <;>
    norm_num [pauliX, pauliY, pauliZ, Matrix.one_apply] <;>
    ring_nf <;> simp [Complex.I_sq] <;> ring

theorem uncorrected_branches_twirl (ρ : OneQubit) :
    (∑ m : Fin 4, (1 / 4 : ℂ) • (teleportCorrection m * ρ * star (teleportCorrection m))) =
      pauliTwirl ρ := by
  have hXZ : (pauliX * pauliZ) * ρ * star (pauliX * pauliZ) = pauliY * ρ * pauliY := by
    rw [pauliX_mul_Z, star_smul, pauliY_star, Matrix.smul_mul, Matrix.smul_mul, Matrix.mul_smul,
      smul_smul]
    simp [Complex.I_mul_I]
  simp only [Fin.sum_univ_succ, Fin.sum_univ_zero, teleportCorrection, Matrix.cons_val_zero,
    Matrix.cons_val_succ, pauliI, star_one, pauliZ_star, pauliX_star, one_mul, mul_one,
    hXZ, add_zero, pauliTwirl, ← smul_add]
  congr 1
  abel

theorem receiver_marginal (ρ : OneQubit) (hρ : ρ.trace = 1) :
    pauliTwirl ρ = (1 / 2 : ℂ) • 1 := by rw [pauli_twirl_exact, hρ]

theorem receiver_effect (ρ E : OneQubit) (hρ : ρ.trace = 1) :
    (pauliTwirl ρ * E).trace = E.trace / 2 := by
  rw [receiver_marginal ρ hρ, Matrix.smul_mul, one_mul, Matrix.trace_smul, smul_eq_mul]
  ring

noncomputable def referenceTwirl {α : Type*} [Fintype α] [DecidableEq α]
    (ρ : Matrix (α × Qubit) (α × Qubit) ℂ) : Matrix (α × Qubit) (α × Qubit) ℂ :=
  let X := tensor (1 : Matrix α α ℂ) pauliX
  let Y := tensor (1 : Matrix α α ℂ) pauliY
  let Z := tensor (1 : Matrix α α ℂ) pauliZ
  (1 / 4 : ℂ) • (ρ + X * ρ * X + Y * ρ * Y + Z * ρ * Z)

theorem reference_decoupling {α : Type*} [Fintype α] [DecidableEq α]
    (ρ : Matrix (α × Qubit) (α × Qubit) ℂ) :
    referenceTwirl ρ = tensor (partialTraceB_gen ρ) ((1 / 2 : ℂ) • 1) := by
  ext ⟨i, a⟩ ⟨j, b⟩
  have h : idlerBlock (referenceTwirl ρ) i j = pauliTwirl (idlerBlock ρ i j) := by
    have left (A B : Matrix (α × Qubit) (α × Qubit) ℂ) :
        idlerBlock (A + B) i j = idlerBlock A i j + idlerBlock B i j := rfl
    have scale (A : Matrix (α × Qubit) (α × Qubit) ℂ) :
        idlerBlock ((1 / 4 : ℂ) • A) i j = (1 / 4 : ℂ) • idlerBlock A i j := rfl
    simp only [referenceTwirl, scale, left, idlerBlock_right, idlerBlock_left, pauliTwirl]
  rw [pauli_twirl_exact] at h
  have e := congrArg (fun A : OneQubit => A a b) h
  simpa [idlerBlock, partialTraceB_gen, tensor, Matrix.kroneckerMap_apply, smul_eq_mul, div_eq_mul_inv,
    mul_assoc] using e

end QBDMathlib.Ch15
