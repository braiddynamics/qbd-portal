module

public import QBD.Ch05.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch04

namespace QBD.Ch05

theorem frozen_addition_two_path {N : Nat} (G : TimestampedGraph (Fin N))
    (outcome : FrozenTickOutcome G) {u v : Fin N}
    (proposed : frozenAdditions G outcome (u, v)) :
    ∃ w, G.toDiGraph.TwoPath v w u := by
  obtain ⟨site, _, endpoints⟩ := proposed
  obtain ⟨⟨x, w, y⟩, admissible⟩ := site
  change (y, x) = (u, v) at endpoints
  cases endpoints
  exact ⟨w, admissible.1.1⟩

/-- No outcome proposes the pair when its undirected old neighborhood has no two-step path. -/
theorem strict_locality {N : Nat} (G : TimestampedGraph (Fin N))
    (outcome : FrozenTickOutcome G) {u v : Fin N}
    (far : ¬ ∃ w, (G.edges (v, w) ∨ G.edges (w, v)) ∧
      (G.edges (w, u) ∨ G.edges (u, w))) : ¬ frozenAdditions G outcome (u, v) := by
  intro proposed
  obtain ⟨w, path⟩ := frozen_addition_two_path G outcome proposed
  exact far ⟨w, Or.inl path.2.2.2.1, Or.inl path.2.2.2.2⟩

end QBD.Ch05

#print axioms QBD.Ch05.frozen_addition_two_path
#print axioms QBD.Ch05.strict_locality
