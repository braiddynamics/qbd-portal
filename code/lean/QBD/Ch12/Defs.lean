module

public import QBD.Ch11.Defs

@[expose] public section

namespace QBD.Ch12

/-- A symmetric spatial adjacency on a finite vertex set. -/
structure WeightedGraph (V : Type) extends QBD.Ch11.Enumeration V where
  adjacency : V → V → Rat
  symmetric : ∀ u v, adjacency u v = adjacency v u
  nonneg : ∀ u v, 0 ≤ adjacency u v

namespace WeightedGraph

variable {V : Type} (G : WeightedGraph V)

def degree (u : V) : Rat := (G.vertices.map (G.adjacency u)).sum

/-- An isolated vertex is an absorbing state. -/
def transition [DecidableEq V] (u v : V) : Rat :=
  if G.degree u = 0 then if u = v then 1 else 0
  else G.adjacency u v / G.degree u

def weightedLaplacian [DecidableEq V] (d : Nat) (ell : Rat)
    (f : V → Rat) (u : V) : Rat :=
  (2 * (d + 2) / ell ^ 2) *
    (f u - (G.vertices.map fun v => G.transition u v * f v).sum)

end WeightedGraph

abbrev EdgeScalar (E : Type) := E → Rat

end QBD.Ch12
