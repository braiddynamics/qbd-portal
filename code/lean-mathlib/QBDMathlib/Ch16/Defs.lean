module

public import Mathlib.Analysis.Matrix.Order
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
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

/-- Two-power scalar expansion along the positive radial coordinate. -/
structure AsymptoticScalarData where
  d : ℝ
  m : ℝ
  R : ℝ
  Δ : ℝ
  φ₀ : ℝ
  φNorm : ℝ
  field : ℝ → ℝ
  remainder : ℝ → ℝ
  indicial : Δ * (Δ - d) = m ^ 2 * R ^ 2
  aboveBreitenlohner : d / 2 < Δ
  expansion : ∀ z > 0, field z = z ^ (d - Δ) * φ₀ + z ^ Δ * φNorm + remainder z
  remainder_little_o :
    Filter.Tendsto (fun z => remainder z / z ^ Δ) (nhdsWithin 0 (Set.Ioi 0)) (nhds 0)

/-- Componentwise normalizable metric data for the Brown–York limit. -/
structure FeffermanGrahamData where
  d : ℝ
  R : ℝ
  G : ℝ
  η : ℝ
  h : ℝ
  trh : ℝ
  g : ℝ → ℝ
  g' : ℝ → ℝ
  q : ℝ → ℝ
  r₁ : ℝ → ℝ
  r₂ : ℝ → ℝ
  hR : 0 < R
  hg : Filter.Tendsto g (nhdsWithin 0 (Set.Ioi 0)) (nhds η)
  hg' : ∀ z > 0, g' z = d * z ^ (d - 1) * h + r₁ z
  hq : ∀ z > 0, q z = d * z ^ (d - 1) * trh + r₂ z
  hr₁ : Filter.Tendsto (fun z => r₁ z / z ^ (d - 1)) (nhdsWithin 0 (Set.Ioi 0)) (nhds 0)
  hr₂ : Filter.Tendsto (fun z => r₂ z / z ^ (d - 1)) (nhdsWithin 0 (Set.Ioi 0)) (nhds 0)

end QBDMathlib.Ch16
