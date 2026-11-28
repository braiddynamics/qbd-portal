import QBD.Ch03.L3_1_9_PathUniquenessAndSparsity

namespace QBD.Ch03.VacuumTopology

universe u

variable {N : Nat} (G : VacuumTopology N)

theorem exclusion_of_redundant_dags : G.edgeCount = N - 1 ∧ ¬ N - 1 < G.edgeCount := by
  have count := G.tree_edge_count.1.trans G.tree_edge_count.2
  exact ⟨count, by rw [count]; exact Nat.lt_irrefl _⟩

end QBD.Ch03.VacuumTopology

#print axioms QBD.Ch03.VacuumTopology.exclusion_of_redundant_dags
