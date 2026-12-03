module

public import QBDMathlib.Ch15.Defs

@[expose] public section

namespace QBDMathlib.Ch15

open Matrix
open scoped BigOperators

noncomputable def ketZero : Qubit → ℂ := ![1, 0]
noncomputable def ketPlus : Qubit → ℂ := ![bellScale, bellScale]
noncomputable def ketMinus : Qubit → ℂ := ![bellScale, -bellScale]

noncomputable def phiMinus (i : PairIndex) : ℂ :=
  if i = (0, 0) then bellScale else if i = (1, 1) then -bellScale else 0

noncomputable def psiPlus (i : PairIndex) : ℂ :=
  if i.1 = i.2 then 0 else bellScale

noncomputable def psiMinus (i : PairIndex) : ℂ :=
  if i = (0, 1) then bellScale else if i = (1, 0) then -bellScale else 0

noncomputable def bellBasis : Fin 4 → PairIndex → ℂ := ![phiPlus, phiMinus, psiPlus, psiMinus]

def teleportCorrection : Fin 4 → OneQubit := ![pauliI, pauliZ, pauliX, pauliX * pauliZ]

theorem correction_unitary (m : Fin 4) :
    star (teleportCorrection m) * teleportCorrection m = 1 ∧
      teleportCorrection m * star (teleportCorrection m) = 1 := by
  fin_cases m <;>
    simp [teleportCorrection, pauliI, pauliX_star, pauliZ_star, pauliX_sq, pauliZ_sq,
      star_mul, Matrix.mul_assoc]
  constructor
  · rw [← Matrix.mul_assoc pauliX pauliX, pauliX_sq, one_mul, pauliZ_sq]
  · rw [← Matrix.mul_assoc pauliZ pauliZ, pauliZ_sq, one_mul, pauliX_sq]

theorem teleportation_expansion (ψ : Qubit → ℂ) (c a b : Qubit) :
    ψ c * phiPlus (a, b) =
      (1 / 2 : ℂ) * ∑ m : Fin 4, bellBasis m (c, a) * (teleportCorrection m *ᵥ ψ) b := by
  fin_cases c <;> fin_cases a <;> fin_cases b <;>
    norm_num [Fin.sum_univ_succ, bellBasis, teleportCorrection, phiPlus, phiMinus, psiPlus, psiMinus,
      pauliI, pauliX, pauliZ, Matrix.mulVec, Matrix.mul_apply, Matrix.one_apply, dotProduct] <;> ring

def ketNormSq {ι : Type*} [Fintype ι] (v : ι → ℂ) : ℂ := star v ⬝ᵥ v

noncomputable def teleportBranch (ψ : Qubit → ℂ) (m : Fin 4) : Qubit → ℂ :=
  fun b => (1 / 2 : ℂ) * (teleportCorrection m *ᵥ ψ) b

theorem teleport_branch_probability (ψ : Qubit → ℂ) (hψ : ketNormSq ψ = 1) (m : Fin 4) :
    ketNormSq (teleportBranch ψ m) = 1 / 4 := by
  simp only [ketNormSq, dotProduct, Fin.sum_univ_two, Pi.star_apply] at hψ
  fin_cases m <;> norm_num [ketNormSq, teleportBranch, teleportCorrection, pauliI, pauliX,
    pauliZ, Matrix.mulVec, Matrix.mul_apply, Matrix.one_apply, dotProduct, Fin.sum_univ_two,
    star_mul] <;> simp only [starRingEnd_apply] <;> linear_combination (1 / 4 : ℂ) * hψ

noncomputable def correctedBranch {ι : Type*} [Fintype ι]
    (U ρ : Matrix ι ι ℂ) : Matrix ι ι ℂ :=
  star U * ((1 / 4 : ℂ) • (U * ρ * star U)) * U

theorem corrected_branch {ι : Type*} [Fintype ι] [DecidableEq ι]
    (U ρ : Matrix ι ι ℂ) (hU : star U * U = 1) :
    correctedBranch U ρ = (1 / 4 : ℂ) • ρ := by
  rw [correctedBranch, Matrix.mul_smul, Matrix.smul_mul, ← Matrix.mul_assoc (star U) (U * ρ),
    ← Matrix.mul_assoc (star U) U, hU, one_mul, Matrix.mul_assoc, hU, mul_one]

theorem teleport_recovery (ρ : OneQubit) :
    ∑ m : Fin 4, correctedBranch (teleportCorrection m) ρ = ρ := by
  simp_rw [corrected_branch _ _ (correction_unitary _).1]
  simp [← Nat.cast_smul_eq_nsmul ℂ, smul_smul]

theorem teleport_reference_recovery {ι : Type*} [Fintype ι] [DecidableEq ι]
    (ρ : Matrix (ι × Qubit) (ι × Qubit) ℂ) :
    ∑ m : Fin 4, correctedBranch (tensor (1 : Matrix ι ι ℂ) (teleportCorrection m)) ρ = ρ := by
  have h m : star (tensor (1 : Matrix ι ι ℂ) (teleportCorrection m)) *
      tensor (1 : Matrix ι ι ℂ) (teleportCorrection m) = 1 := by
    rw [tensor_star, star_one, tensor_mul, one_mul, (correction_unitary m).1, tensor_one]
  simp_rw [corrected_branch _ _ (h _)]
  simp [← Nat.cast_smul_eq_nsmul ℂ, smul_smul]

def idlerBlock {α β : Type*} (ρ : Matrix (α × β) (α × β) ℂ) (i j : α) : Matrix β β ℂ :=
  fun a b => ρ (i, a) (j, b)

def partialTraceB_gen {α β : Type*} [Fintype β] (ρ : Matrix (α × β) (α × β) ℂ) :
    Matrix α α ℂ := fun i j => (idlerBlock ρ i j).trace

theorem idlerBlock_left {α β : Type*} [Fintype α] [Fintype β] [DecidableEq α]
    (P : Matrix β β ℂ) (ρ : Matrix (α × β) (α × β) ℂ) (i j : α) :
    idlerBlock (tensor (1 : Matrix α α ℂ) P * ρ) i j = P * idlerBlock ρ i j := by
  classical
  ext a b
  simp [idlerBlock, tensor, Matrix.mul_apply, Matrix.one_apply, Matrix.kroneckerMap_apply,
    Fintype.sum_prod_type, ite_mul]

theorem idlerBlock_right {α β : Type*} [Fintype α] [Fintype β] [DecidableEq α]
    (P : Matrix β β ℂ) (ρ : Matrix (α × β) (α × β) ℂ) (i j : α) :
    idlerBlock (ρ * tensor (1 : Matrix α α ℂ) P) i j = idlerBlock ρ i j * P := by
  classical
  ext a b
  simp [idlerBlock, tensor, Matrix.mul_apply, Matrix.one_apply, Matrix.kroneckerMap_apply,
    Fintype.sum_prod_type, ite_mul, mul_ite]

end QBDMathlib.Ch15
