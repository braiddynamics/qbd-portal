module

public import Mathlib.Analysis.Matrix.Order
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.LinearAlgebra.Matrix.Kronecker
public import Mathlib.Tactic

@[expose] public section

namespace QBDMathlib.Ch16

open Matrix
open scoped BigOperators

abbrev tensor {m n p q : Type*} (A : Matrix m n ℂ) (B : Matrix p q ℂ) :
    Matrix (m × p) (n × q) ℂ := Matrix.kroneckerMap (· * ·) A B

scoped infixr:70 " ⊗ₘ " => tensor

def partialTrace {A B : Type*} [Fintype B] (ρ : Matrix (A × B) (A × B) ℂ) :
    Matrix A A ℂ := fun i j => ∑ b, ρ (i, b) (j, b)

noncomputable def shannonEntropy {ι : Type*} [Fintype ι] (p : ι → ℝ) : ℝ :=
  -∑ i, p i * Real.log (p i)

def matrixInner {ι : Type*} [Fintype ι] (v w : ι → ℂ) : ℂ :=
  star v ⬝ᵥ w

end QBDMathlib.Ch16
