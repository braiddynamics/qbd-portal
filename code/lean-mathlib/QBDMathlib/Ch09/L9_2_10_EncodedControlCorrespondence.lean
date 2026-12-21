module

public import QBDMathlib.Ch09.Defs
public import Mathlib.Analysis.SpecialFunctions.Exponential
public import Mathlib.Analysis.Calculus.Deriv.Mul
public import Mathlib.Analysis.Matrix.Normed
public import Mathlib.Analysis.Normed.Algebra.MatrixExponential

@[expose] public section

namespace QBDMathlib.Ch09

open QBDMathlib.Ch08 (E F)

open Matrix
open scoped Matrix Norms.Operator

attribute [local instance 100] LieRing.ofAssociativeRing

noncomputable section

variable {ι : Type*} [Fintype ι]

structure AdmittedControls (W : Matrix ι (Fin 5) ℂ) where
  isometry : W.conjTranspose * W = 1
  exchange : Fin 4 → Matrix ι ι ℂ
  imbalance : Fin 4 → Matrix ι ι ℂ
  exchange_hermitian : ∀ k, (exchange k).conjTranspose = exchange k
  imbalance_hermitian : ∀ k, (imbalance k).conjTranspose = imbalance k
  exchange_action : ∀ k, exchange k * W = W * X k
  imbalance_action : ∀ k, imbalance k * W = W * Z k

def compression (W : Matrix ι (Fin 5) ℂ) (T : Matrix ι ι ℂ) : M5 :=
  W.conjTranspose * (T * W)

theorem compress_intertwiner (W : Matrix ι (Fin 5) ℂ)
    (hW : W.conjTranspose * W = 1) {T : Matrix ι ι ℂ} {L : M5}
    (h : T * W = W * L) : compression W T = L := by
  rw [compression, h, ← Matrix.mul_assoc, hW, Matrix.one_mul]

theorem encoded_control_correspondence {W : Matrix ι (Fin 5) ℂ}
    (admitted : AdmittedControls W) (k : Fin 4) :
    compression W (admitted.exchange k) = X k ∧
    compression W (admitted.imbalance k) = Z k :=
  ⟨compress_intertwiner W admitted.isometry (admitted.exchange_action k),
    compress_intertwiner W admitted.isometry (admitted.imbalance_action k)⟩

theorem exchange_imbalance_commutator (k : Fin 4) :
    ⁅Complex.I • X k, Complex.I • Z k⁆ = (2 : ℂ) • (Complex.I • Y k) := by
  have h : k.castSucc ≠ k.succ := by simp [Fin.ext_iff]
  have mul (a b c d : Fin 5) : E a b * E c d = if b = c then E a d else 0 := by
    by_cases hbc : b = c
    · subst c
      simp [E, Matrix.single_mul_single_same]
    · simp [E, hbc, Matrix.single_mul_single_of_ne (1 : ℂ) a b c hbc (1 : ℂ)]
  change (Complex.I • X k) * (Complex.I • Z k) - (Complex.I • Z k) * (Complex.I • X k) = _
  simp only [Matrix.smul_mul, Matrix.mul_smul, smul_smul, Y, QBDMathlib.Ch08.Y, mul_neg,
    Complex.I_mul_I, neg_neg, one_smul, neg_one_smul]
  simp [X, Z, F, QBDMathlib.Ch08.X, QBDMathlib.Ch08.Z, Matrix.add_mul, Matrix.mul_add,
    Matrix.sub_mul, Matrix.mul_sub, mul, h, h.symm]
  module

section Exponential

variable [DecidableEq ι]

private theorem commute_of_exp_smul_commute {B : Type*} [NormedRing B] [NormedAlgebra ℝ B]
    [CompleteSpace B] {T U : B}
    (h : ∀ t : ℝ, Commute (NormedSpace.exp (t • T)) U) : Commute T U := by
  have hd : HasDerivAt (fun t : ℝ => NormedSpace.exp (t • T)) T 0 := by
    simpa using hasDerivAt_exp_smul_const T (0 : ℝ)
  have heq : (fun t : ℝ => NormedSpace.exp (t • T) * U) =
      fun t => U * NormedSpace.exp (t • T) := funext (fun t => (h t).eq)
  have h₁ := hd.mul_const U
  have h₂ := HasDerivAt.const_mul U hd
  rw [heq] at h₁
  exact h₁.unique h₂

/-- The two derivatives are taken independently at zero, first in the left
parameter and then in the right parameter. -/
theorem generators_commute_of_unitary_groups (T U : Matrix ι ι ℂ)
    (h : ∀ t s : ℝ, Commute (NormedSpace.exp (t • (Complex.I • T)))
      (NormedSpace.exp (s • (Complex.I • U)))) : ⁅T, U⁆ = 0 := by
  have hleft (s : ℝ) : Commute (Complex.I • T) (NormedSpace.exp (s • (Complex.I • U))) :=
    commute_of_exp_smul_commute (fun t => h t s)
  have hgen := (commute_of_exp_smul_commute (fun s => (hleft s).symm)).symm.eq
  simp only [Matrix.smul_mul, Matrix.mul_smul, smul_smul, Complex.I_mul_I, neg_one_smul] at hgen
  change T * U - U * T = 0
  exact sub_eq_zero.mpr (neg_injective hgen)

end Exponential

variable [DecidableEq ι]

/-- Operators which map the range of the isometry into itself. -/
def preserving (W : Matrix ι (Fin 5) ℂ) : LieSubalgebra ℝ (Matrix ι ι ℂ) where
  carrier := {T | ∃ L : M5, T * W = W * L}
  zero_mem' := ⟨0, by simp⟩
  add_mem' := by
    rintro T U ⟨L, hL⟩ ⟨N, hN⟩
    exact ⟨L + N, by simp [Matrix.add_mul, Matrix.mul_add, hL, hN]⟩
  smul_mem' := by
    rintro r T ⟨L, hL⟩
    exact ⟨r • L, by simp [Matrix.smul_mul, Matrix.mul_smul, hL]⟩
  lie_mem' := by
    rintro T U ⟨L, hL⟩ ⟨N, hN⟩
    refine ⟨L * N - N * L, ?_⟩
    change (T * U - U * T) * W = _
    rw [Matrix.sub_mul, Matrix.mul_sub, Matrix.mul_assoc T U W, Matrix.mul_assoc U T W,
      hN, hL, ← Matrix.mul_assoc T W N, ← Matrix.mul_assoc U W L, hL, hN,
      Matrix.mul_assoc W L N, Matrix.mul_assoc W N L]

def compressLie (W : Matrix ι (Fin 5) ℂ) (hW : W.conjTranspose * W = 1) :
    preserving W →ₗ⁅ℝ⁆ M5 where
  toFun T := compression W T.val
  map_add' T U := by simp [compression, Matrix.add_mul, Matrix.mul_add]
  map_smul' r T := by simp [compression, Matrix.smul_mul, Matrix.mul_smul]
  map_lie' {T U} := by
    obtain ⟨L, hL⟩ := T.property
    obtain ⟨N, hN⟩ := U.property
    change compression W (T.val * U.val - U.val * T.val) = _
    rw [compress_intertwiner W hW hL, compress_intertwiner W hW hN]
    apply compress_intertwiner W hW
    change (T.val * U.val - U.val * T.val) * W = W * (L * N - N * L)
    rw [Matrix.sub_mul, Matrix.mul_sub, Matrix.mul_assoc T.val U.val W,
      Matrix.mul_assoc U.val T.val W, hN, hL, ← Matrix.mul_assoc T.val W N,
      ← Matrix.mul_assoc U.val W L, hL, hN, Matrix.mul_assoc W L N, Matrix.mul_assoc W N L]

end

end QBDMathlib.Ch09
