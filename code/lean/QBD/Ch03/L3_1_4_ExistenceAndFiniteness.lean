module

public import QBD.Ch03.Defs

@[expose] public section

namespace QBD.Ch03.VacuumTopology

universe u

variable {N : Nat} (G : VacuumTopology N)

/-- Every vacuum contains at least one vertex. -/
theorem vertex_count_positive (G : VacuumTopology N) : 1 ≤ N :=
  Nat.succ_le_of_lt (Nat.lt_of_le_of_lt (Nat.zero_le _) G.r.isLt)

theorem outdegree_le (v : Fin N) : G.outdegree v ≤ N := by
  simpa only [VacuumTopology.outdegree, d_out, outNeighbors, List.length_finRange] using
    List.length_filter_le (fun x => G.E (v, x)) (List.finRange N)

/-- Exact geometric sum `1 + B + … + B^D`. -/
def branchingBudget (B : Nat) : Nat → Nat
  | 0 => 1
  | d + 1 => branchingBudget B d + B ^ (d + 1)

private def layer (start : Fin N) : Nat → List (Fin N)
  | 0 => [start]
  | d + 1 => (G.children start).flatMap fun child => layer child d

private def layersThrough (start : Fin N) : Nat → List (Fin N)
  | 0 => G.layer start 0
  | d + 1 => layersThrough start d ++ G.layer start (d + 1)

private theorem mem_layer {a b : Fin N} (p : Walk G.directed a b) : b ∈ G.layer a p.length := by
  induction p with
  | nil => simp [layer, Walk.length]
  | cons edge rest ih =>
    exact List.mem_flatMap.mpr ⟨_, by simp [children, outNeighbors, show G.E (_, _) = true from edge], ih⟩

private theorem layer_bound (d : Nat) (v : Fin N) : (G.layer v d).length ≤ G.branching ^ d := by
  have sumBound (xs : List (Fin N)) {f : Fin N → Nat} {bound : Nat} (le : ∀ x, f x ≤ bound) :
      (xs.map f).sum ≤ xs.length * bound := by
    induction xs with
    | nil => simp
    | cons x rest ih =>
      have head := le x
      simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.succ_mul]
      omega
  induction d generalizing v with
  | zero => simp [layer]
  | succ d ih =>
    rw [layer, List.length_flatMap, Nat.pow_succ']
    exact Nat.le_trans (sumBound (G.children v) ih) (Nat.mul_le_mul_right _ (G.bounded_branching v))

private theorem layers_bound (start : Fin N) (d : Nat) :
    (G.layersThrough start d).length ≤ branchingBudget G.branching d := by
  induction d with
  | zero => simp [layersThrough, layer, branchingBudget]
  | succ d ih =>
    rw [layersThrough, List.length_append, branchingBudget]
    exact Nat.add_le_add ih (G.layer_bound (d + 1) start)

private theorem mem_layers {start v : Fin N} {d k : Nat} (bound : k ≤ d)
    (present : v ∈ G.layer start k) : v ∈ G.layersThrough start d := by
  induction d with
  | zero => simpa [Nat.eq_zero_of_le_zero bound, layersThrough] using present
  | succ d ih =>
    by_cases top : k = d + 1
    · exact List.mem_append_right _ (top ▸ present)
    · exact List.mem_append_left _ (ih (by omega))

/-- Bounded branching and root reachability bound the vertex count by the sum of level budgets. -/
theorem existence_and_finiteness : 1 ≤ N ∧ N ≤ branchingBudget G.branching G.horizon := by
  have covered : List.finRange N ⊆ G.layersThrough G.r G.horizon := by
    intro v _
    obtain ⟨p, bound⟩ := G.reachable v
    exact G.mem_layers bound (G.mem_layer p)
  have len := (List.nodup_finRange N).length_le_of_subset covered
  rw [List.length_finRange] at len
  exact ⟨G.vertex_count_positive, Nat.le_trans len (G.layers_bound G.r G.horizon)⟩

end QBD.Ch03.VacuumTopology

#print axioms QBD.Ch03.VacuumTopology.vertex_count_positive
#print axioms QBD.Ch03.VacuumTopology.outdegree_le
#print axioms QBD.Ch03.VacuumTopology.existence_and_finiteness
