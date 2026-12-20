module

public import QBD.Ch03.L3_1_9_PathUniquenessAndSparsity

@[expose] public section

namespace QBD.Ch03.VacuumTopology

universe u

variable {N : Nat} (G : VacuumTopology N)

theorem exclusion_of_redundant_dags : G.edgeCount = N - 1 ∧ ¬ N - 1 < G.edgeCount := by
  have count := G.tree_edge_count.1.trans G.tree_edge_count.2
  exact ⟨count, by rw [count]; exact Nat.lt_irrefl _⟩

/-- An indegree sum above the tree budget forces a vertex with multiple parents. -/
theorem excess_edges_force_reconvergence {N : Nat} (E : FinDiGraph N) (r : Fin N)
    (root : d_in E r = 0) (nonroot : ∀ v : Fin N, v ≠ r → 1 ≤ d_in E v)
    (excess : N - 1 < ((List.finRange N).map (d_in E)).sum) :
    ∃ v : Fin N, 2 ≤ d_in E v := by
  classical
  apply Classical.byContradiction
  intro h
  let outside : Fin N → Bool := fun v => !(v == r)
  have weights : d_in E = fun v => if outside v then 1 else 0 := by
    funext v
    by_cases same : v = r
    · simp [outside, same, root]
    · have lower := nonroot v same
      have upper : ¬ 2 ≤ d_in E v := fun hv => h ⟨v, hv⟩
      simp [outside, same, show d_in E v = 1 by omega]
  rw [weights, sum_indicator] at excess
  have total := List.length_eq_countP_add_countP (fun v => v == r) (l := List.finRange N)
  have rootOnce := (List.nodup_finRange N).count_of_mem (List.mem_finRange r)
  rw [List.count_eq_countP] at rootOnce
  rw [List.length_finRange, rootOnce] at total
  change N = 1 + (List.finRange N).countP outside at total
  omega

end QBD.Ch03.VacuumTopology

#print axioms QBD.Ch03.VacuumTopology.exclusion_of_redundant_dags
#print axioms QBD.Ch03.VacuumTopology.excess_edges_force_reconvergence
