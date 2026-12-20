module

public import QBD.Ch03.L3_1_8_GlobalConnectivity

@[expose] public section

namespace QBD.Ch03.VacuumTopology

universe u

variable {N : Nat} (G : VacuumTopology N)

theorem exclusion_of_disconnected_states :
    ¬ ∃ a b, ¬ Nonempty (Walk G.undirected a b) := by
  rintro ⟨a, b, disconnected⟩
  obtain ⟨p, _⟩ := G.weakly_connected a b
  exact disconnected ⟨p⟩

end QBD.Ch03.VacuumTopology

#print axioms QBD.Ch03.VacuumTopology.exclusion_of_disconnected_states
