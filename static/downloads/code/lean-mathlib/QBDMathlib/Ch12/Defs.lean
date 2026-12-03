module

public import Mathlib.Analysis.Normed.Group.Continuity
public import Mathlib.Analysis.Normed.Group.Real
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.BigOperators.Field
public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Topology.Algebra.Ring.Real

@[expose] public section

open scoped BigOperators

namespace QBDMathlib.Ch12

structure WeightedGraph (V : Type*) where
  adjacency : V → V → ℝ
  symmetric : ∀ u v, adjacency u v = adjacency v u
  nonneg : ∀ u v, 0 ≤ adjacency u v

namespace WeightedGraph

variable {V : Type*} [Fintype V] (G : WeightedGraph V)

noncomputable def degree (u : V) : ℝ := ∑ v, G.adjacency u v
noncomputable def totalDegree : ℝ := ∑ u, G.degree u

noncomputable def transition [DecidableEq V] (u v : V) : ℝ :=
  if G.degree u = 0 then if u = v then 1 else 0
  else G.adjacency u v / G.degree u

noncomputable def stationary (u : V) : ℝ := G.degree u / G.totalDegree

noncomputable def diffusionScale (d : ℕ) (ell : ℝ) : ℝ := 2 * (d + 2) / ell ^ 2

noncomputable def weightedLaplacian [DecidableEq V] (d : ℕ) (ell : ℝ)
    (f : V → ℝ) (u : V) : ℝ :=
  diffusionScale d ell * (f u - ∑ v, G.transition u v * f v)

noncomputable def weightedInner (f g : V → ℝ) : ℝ :=
  ∑ u, G.stationary u * (f u * g u)

noncomputable def dirichletForm [DecidableEq V] (d : ℕ) (ell : ℝ) (f g : V → ℝ) : ℝ :=
  G.weightedInner f (G.weightedLaplacian d ell g)

end WeightedGraph

end QBDMathlib.Ch12
