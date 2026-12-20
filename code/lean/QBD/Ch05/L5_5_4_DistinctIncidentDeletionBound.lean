module

public import QBD.Ch05.Defs

@[expose] public section

namespace QBD.Ch05

/-- Each distinct incident deletion can account for at most the given multiplicity
of triangle selections. The list has one entry per deleted incident edge. -/
theorem distinct_incident_deletion_bound {E : Type u} (deleted : List E)
    (selections : E → Nat) (multiplicity : Nat)
    (bounded : ∀ e ∈ deleted, selections e ≤ multiplicity) :
    (deleted.map selections).sum ≤ multiplicity * deleted.length := by
  induction deleted with
  | nil => simp
  | cons e rest ih =>
      have head := bounded e (by simp)
      have tail := ih (fun edge mem => bounded edge (by simp [mem]))
      simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.mul_succ]
      omega

/-- Through a fixed outgoing edge, a closing triangle has at most Δ-1 possible
incoming neighbors at the root, and conversely for a fixed incoming edge. -/
theorem incident_triangle_neighbor_bounds {N Δ : Nat} (G : FinDiGraph N) (v : Fin N)
    (degree : d_tot G v ≤ Δ) :
    (∀ a, G (v, a) = true → (inNeighbors G v).length ≤ Δ - 1) ∧
      (∀ b, G (b, v) = true → (outNeighbors G v).length ≤ Δ - 1) := by
  constructor
  · intro a edge
    have mem : a ∈ outNeighbors G v := by simp [outNeighbors, edge]
    have pos := List.length_pos_of_mem mem
    unfold d_tot d_in d_out at degree
    omega
  · intro b edge
    have mem : b ∈ inNeighbors G v := by simp [inNeighbors, edge]
    have pos := List.length_pos_of_mem mem
    unfold d_tot d_in d_out at degree
    omega

end QBD.Ch05

#print axioms QBD.Ch05.distinct_incident_deletion_bound
#print axioms QBD.Ch05.incident_triangle_neighbor_bounds
