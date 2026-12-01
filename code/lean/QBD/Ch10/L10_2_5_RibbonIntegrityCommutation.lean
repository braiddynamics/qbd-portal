module

public import QBD.Ch10.L10_2_3_GeometricCommutation

@[expose] public section

namespace QBD.Ch10

theorem ribbon_star_even [DecidableEq V] {G : SimpleGraph V n}
    (p : RibbonPlaquette G) (v : V) : overlapSize p.edges (G.star v) % 2 = 0 := by
  rcases p.degree v with h | h <;> simp [h]

theorem ribbon_commutes [DecidableEq V] {G : SimpleGraph V n}
    (p : RibbonPlaquette G) (c : Support n) (v : V) :
    pauliCommutes (pureZ p.edges) (pureZ c) ∧
      pauliCommutes (pureZ p.edges) (G.vertexCheck v) :=
  ⟨geometric_commute _ _, (geometric_vertex_commutes_iff _ _).2 (ribbon_star_even p v)⟩

end QBD.Ch10
