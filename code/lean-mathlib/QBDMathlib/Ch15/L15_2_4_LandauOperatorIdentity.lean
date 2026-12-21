module

public import QBDMathlib.Ch15.L15_1_4_StabilizerCommutation
public import QBD.Ch15.L15_2_4_LandauIdentityCore

@[expose] public section

namespace QBDMathlib.Ch15

open QBDMathlib.Core.Matrix
open QBD.Ch15
open QBDMathlib.Core.QuantumGates
open Matrix

theorem tensor_sub_left {m n p q : Type*} (A C : Matrix m n ℂ) (B : Matrix p q ℂ) :
    tensor (A - C) B = tensor A B - tensor C B := by
  ext i j
  simp [tensor, sub_mul]

theorem tensor_sub_right {m n p q : Type*} (A : Matrix m n ℂ) (B D : Matrix p q ℂ) :
    tensor A (B - D) = tensor A B - tensor A D := by
  ext i j
  simp [tensor, mul_sub]

def tensorCHSH {m n : Type*} (A₁ A₂ : Matrix m m ℂ) (B₁ B₂ : Matrix n n ℂ) :=
  tensor A₁ (B₁ + B₂) + tensor A₂ (B₁ - B₂)

theorem tensor_landau {m n : Type*} [Fintype m] [Fintype n] [DecidableEq m] [DecidableEq n]
    (A₁ A₂ : Matrix m m ℂ) (B₁ B₂ : Matrix n n ℂ)
    (ha₁ : A₁ * A₁ = 1) (ha₂ : A₂ * A₂ = 1) (hb₁ : B₁ * B₁ = 1) (hb₂ : B₂ * B₂ = 1) :
    tensorCHSH A₁ A₂ B₁ B₂ * tensorCHSH A₁ A₂ B₁ B₂ =
      4 * 1 - tensor (QBD.Ch15.commutator A₁ A₂) (QBD.Ch15.commutator B₁ B₂) := by
  let IA : Matrix m m ℂ := 1
  let IB : Matrix n n ℂ := 1
  have a (A : Matrix m m ℂ) (h : A * A = 1) : tensor A IB * tensor A IB = 1 := by
    simp [tensor_mul, h, IB]
  have b (B : Matrix n n ℂ) (h : B * B = 1) : tensor IA B * tensor IA B = 1 := by
    simp [tensor_mul, h, IA]
  have c (A : Matrix m m ℂ) (B : Matrix n n ℂ) : tensor A IB * tensor IA B =
      tensor IA B * tensor A IB := tensor_disjoint_commutes A B
  have h := landau_identity (tensor A₁ IB) (tensor A₂ IB) (tensor IA B₁) (tensor IA B₂)
    (a A₁ ha₁) (a A₂ ha₂) (b B₁ hb₁) (b B₂ hb₂)
    (c A₁ B₁) (c A₁ B₂) (c A₂ B₁) (c A₂ B₂)
  have addB : tensor IA (B₁ + B₂) = tensor IA B₁ + tensor IA B₂ :=
    Matrix.kronecker_add _ _ _
  simp only [chsh, ← addB, ← tensor_sub_right, tensor_mul, IA, IB, mul_one, one_mul,
    QBD.Ch15.commutator, ← tensor_sub_left, ← tensor_sub_right] at h
  simpa only [tensorCHSH, mul_one, QBD.Ch15.commutator] using h

theorem pauli_ZX_commutator : QBD.Ch15.commutator pauliZ pauliX = (2 : ℂ) • (pauliZ * pauliX) := by
  unfold QBD.Ch15.commutator
  rw [show pauliX * pauliZ = -(pauliZ * pauliX) by rw [pauliZ_mul_X, neg_neg],
    sub_neg_eq_add, two_smul]

theorem pauli_landau :
    tensorCHSH pauliZ pauliX pauliZ pauliX * tensorCHSH pauliZ pauliX pauliZ pauliX =
      4 * 1 - (4 : ℂ) • tensor (pauliZ * pauliX) (pauliZ * pauliX) := by
  rw [tensor_landau _ _ _ _ pauliZ_sq pauliX_sq pauliZ_sq pauliX_sq, pauli_ZX_commutator]
  congr 1
  ext i j
  simp [tensor, smul_eq_mul]
  ring

theorem tensor_ZX_sq :
    tensor (pauliZ * pauliX) (pauliZ * pauliX) * tensor (pauliZ * pauliX) (pauliZ * pauliX) = 1 := by
  have h : (pauliZ * pauliX) * (pauliZ * pauliX) = -1 := by
    have flip : pauliX * pauliZ * pauliX = -pauliZ := by
      rw [show pauliX * pauliZ = -(pauliZ * pauliX) by rw [pauliZ_mul_X, neg_neg],
        neg_mul, Matrix.mul_assoc, pauliX_sq, mul_one]
    rw [Matrix.mul_assoc, ← Matrix.mul_assoc pauliX, flip, mul_neg, pauliZ_sq]
  rw [tensor_mul, h]
  trans tensor (1 : OneQubit) (1 : OneQubit)
  · ext i j
    simp [tensor]
  · exact tensor_one

end QBDMathlib.Ch15
