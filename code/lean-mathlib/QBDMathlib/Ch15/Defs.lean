module

public import QBDMathlib.Core.QuantumGates
public import Mathlib.Analysis.Matrix.Order
public import Mathlib.LinearAlgebra.Matrix.Kronecker
public import Mathlib.Tactic

@[expose] public section

namespace QBDMathlib.Ch15

open QBDMathlib.Core.QuantumGates
open Matrix
open scoped BigOperators

abbrev Qubit := Fin 2
abbrev PairIndex := Qubit × Qubit
abbrev OneQubit := Matrix Qubit Qubit ℂ
abbrev TwoQubit := Matrix PairIndex PairIndex ℂ

def tensor {m n p q : Type*} (A : Matrix m n ℂ) (B : Matrix p q ℂ) :
    Matrix (m × p) (n × q) ℂ := Matrix.kroneckerMap (· * ·) A B

local infixr:70 " ⊗ₘ " => tensor

theorem tensor_mul {m n : Type*} [Fintype m] [Fintype n]
    (A C : Matrix m m ℂ) (B D : Matrix n n ℂ) :
    (A ⊗ₘ B) * (C ⊗ₘ D) = (A * C) ⊗ₘ (B * D) :=
  (Matrix.mul_kronecker_mul A C B D).symm

@[simp] theorem tensor_one {m n : Type*} [DecidableEq m] [DecidableEq n] [Fintype m] [Fintype n] :
    (1 : Matrix m m ℂ) ⊗ₘ (1 : Matrix n n ℂ) = 1 := Matrix.one_kronecker_one

theorem tensor_star {m n : Type*} [Fintype m] [Fintype n]
    (A : Matrix m m ℂ) (B : Matrix n n ℂ) :
    star (A ⊗ₘ B) = star A ⊗ₘ star B := by
  ext i j
  change star (A j.1 i.1 * B j.2 i.2) = star (A j.1 i.1) * star (B j.2 i.2)
  rw [star_mul, mul_comm]

def pauliI : OneQubit := 1
def pauliY : OneQubit := !![0, -Complex.I; Complex.I, 0]

theorem pauliX_sq : pauliX * pauliX = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [pauliX, Matrix.mul_apply, Fin.sum_univ_two, Matrix.one_apply]

theorem pauliY_sq : pauliY * pauliY = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [pauliY, Matrix.mul_apply, Fin.sum_univ_two, Matrix.one_apply, Complex.I_mul_I]

theorem pauliZ_sq : pauliZ * pauliZ = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [pauliZ, Matrix.mul_apply, Fin.sum_univ_two, Matrix.one_apply]

theorem pauliX_mul_Z : pauliX * pauliZ = (-Complex.I) • pauliY := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [pauliX, pauliY, pauliZ, Matrix.mul_apply, Fin.sum_univ_two, Complex.I_mul_I]

theorem pauliZ_mul_X : pauliZ * pauliX = -(pauliX * pauliZ) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [pauliX, pauliZ, Matrix.mul_apply, Fin.sum_univ_two]

theorem pauliI_star : star pauliI = pauliI := by simp [pauliI]

theorem pauliX_star : star pauliX = pauliX := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [pauliX, Matrix.star_apply]

theorem pauliY_star : star pauliY = pauliY := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [pauliY, Matrix.star_apply]

theorem pauliZ_star : star pauliZ = pauliZ := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [pauliZ, Matrix.star_apply]

theorem pauliX_trace : pauliX.trace = 0 := by simp [pauliX, Matrix.trace, Fin.sum_univ_two]
theorem pauliY_trace : pauliY.trace = 0 := by simp [pauliY, Matrix.trace, Fin.sum_univ_two]
theorem pauliZ_trace : pauliZ.trace = 0 := by simp [pauliZ, Matrix.trace, Fin.sum_univ_two]

noncomputable def bellScale : ℂ := ((Real.sqrt 2 : ℝ) : ℂ)⁻¹

theorem bellScale_star : star bellScale = bellScale := by simp [bellScale]

theorem bellScale_conj : (starRingEnd ℂ) bellScale = bellScale := bellScale_star

theorem bellScale_ne_zero : bellScale ≠ 0 := by
  unfold bellScale
  exact inv_ne_zero (Complex.ofReal_ne_zero.mpr (Real.sqrt_pos.mpr (by norm_num)).ne')

theorem bellScale_mul_self : bellScale * bellScale = (1 / 2 : ℂ) := by
  have h : ((Real.sqrt 2 : ℝ) : ℂ) ^ 2 = 2 := by
    exact_mod_cast Real.sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num)
  rw [bellScale, ← mul_inv, ← pow_two, h, one_div]

theorem ketPlus_eq_bellScale : ketPlus = ![bellScale, bellScale] := rfl

noncomputable def phiPlus (i : PairIndex) : ℂ :=
  if i.1 = i.2 then bellScale else 0

def outer {n : Type*} (u : n → ℂ) : Matrix n n ℂ :=
  fun i j => u i * star (u j)

noncomputable def rhoPhiPlus : TwoQubit := outer phiPlus

def partialTraceB (ρ : TwoQubit) : OneQubit := fun i j => ∑ b, ρ (i, b) (j, b)
def partialTraceA (ρ : TwoQubit) : OneQubit := fun i j => ∑ a, ρ (a, i) (a, j)

def expectation {n : Type*} [Fintype n] (ψ : n → ℂ) (A : Matrix n n ℂ) : ℂ :=
  star ψ ⬝ᵥ (A *ᵥ ψ)

end QBDMathlib.Ch15
