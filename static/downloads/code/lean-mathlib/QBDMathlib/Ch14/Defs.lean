module

public import Mathlib.Analysis.Calculus.ContDiff.Operations
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public import Mathlib.LinearAlgebra.Matrix.Reindex

@[expose] public section

open scoped BigOperators Matrix

namespace QBDMathlib.Ch14

abbrev SpatialIndex := Fin 3
abbrev SpacetimeIndex := Fin 4
abbrev SplitIndex := Fin 1 ⊕ SpatialIndex

def spacetimeIndex : SplitIndex ≃ SpacetimeIndex := finSumFinEquiv

def timeBlock (t : ℝ) : Matrix (Fin 1) (Fin 1) ℝ := Matrix.of fun _ _ => t

def shiftColumn (β : SpatialIndex → ℝ) : Matrix SpatialIndex (Fin 1) ℝ :=
  Matrix.of fun i _ => β i

noncomputable def minkowski : Matrix SpacetimeIndex SpacetimeIndex ℝ :=
  Matrix.diagonal fun i => if i = 0 then -1 else 1

/-- The ADM metric in time/spatial block order. -/
noncomputable def admBlocks (N : ℝ) (β : SpatialIndex → ℝ)
    (g : Matrix SpatialIndex SpatialIndex ℝ) : Matrix SplitIndex SplitIndex ℝ :=
  let B := shiftColumn β
  Matrix.fromBlocks (timeBlock (-(N ^ 2)) + Bᵀ * (g * B)) (Bᵀ * g) (g * B) g

noncomputable def admMetric (N : ℝ) (β : SpatialIndex → ℝ)
    (g : Matrix SpatialIndex SpatialIndex ℝ) : Matrix SpacetimeIndex SpacetimeIndex ℝ :=
  Matrix.reindex spacetimeIndex spacetimeIndex (admBlocks N β g)

/-- The finite mollified average, with the normalization included in the weights. -/
noncomputable def localCausalAverage {X V : Type*} [Fintype V]
    (ψ : X → V → ℝ) (f : V → ℝ) (x : X) : ℝ :=
  ∑ v, ψ x v * f v

noncomputable def quadraticForm {ι : Type*} [Fintype ι]
    (g : Matrix ι ι ℝ) (v : ι → ℝ) : ℝ :=
  v ⬝ᵥ (g *ᵥ v)

end QBDMathlib.Ch14
