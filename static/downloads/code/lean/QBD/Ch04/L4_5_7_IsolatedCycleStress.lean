module

public import QBD.Ch04.L4_4_3_ClosurePathCounts

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

def isolatedTriangle : TimestampedGraph (Fin 3) := ⟨closedTriad, fun _ => 0⟩

theorem canonical_triad_vertex_participation (v : Fin 3) :
    vertexStress isolatedTriangle v = 1 := by
  have all : ∀ u : Fin 3, vertexStress isolatedTriangle u = 1 := by decide
  exact all v

theorem isolated_3cycle_self_stress_eq_two :
    deletionStress isolatedTriangle 0 1 2 = 2 := by decide

end QBD.Ch04

#print axioms QBD.Ch04.canonical_triad_vertex_participation
#print axioms QBD.Ch04.isolated_3cycle_self_stress_eq_two
