module

public import QBD.Ch03.Defs

@[expose] public section

namespace QBD.Ch03.VacuumTopology

universe u

variable {N : Nat} (G : VacuumTopology N)

private theorem first_entry {V : Type u} {H : DiGraph V} {a b : V}
    (p : Walk H a b) {inside : V → Prop} [DecidablePred inside]
    (outside : ¬ inside a) (entered : inside b) :
    ∃ x y, ¬ inside x ∧ inside y ∧ H.Adj x y := by
  induction p with
  | nil => exact False.elim (outside entered)
  | @cons x y _ edge _ ih =>
    by_cases next : inside y
    · exact ⟨x, y, outside, next, edge⟩
    · exact ih next entered

/-- The first root-path edge entering a closed walk conflicts with an incoming edge
from inside that walk. The argument applies to every positive-length closed walk. -/
theorem no_directed_cycle (v : Fin N) (c : Walk G.directed v v) : ¬0 < c.length := by
  intro hc
  have rootOutside : G.r ∉ c.vertices := by
    intro hr
    obtain ⟨x, _, hxr⟩ := c.closed_predecessor hc hr
    have ht : G.E (x, G.r) = true := hxr
    rw [G.root_no_incoming x] at ht
    contradiction
  obtain ⟨p, _⟩ := G.reachable v
  obtain ⟨y, z, hy, hz, hyz⟩ :=
    first_entry p (inside := fun x => x ∈ c.vertices) rootOutside c.end_mem
  obtain ⟨x, hx, hxz⟩ := c.closed_predecessor hc hz
  exact hy (G.non_reconvergence x y z hxz hyz ▸ hx)

end QBD.Ch03.VacuumTopology

#print axioms QBD.Ch03.VacuumTopology.no_directed_cycle
