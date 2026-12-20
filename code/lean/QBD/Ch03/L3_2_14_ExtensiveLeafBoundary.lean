module

public import QBD.Ch03.L3_1_9_PathUniquenessAndSparsity

@[expose] public section

namespace QBD.Ch03.VacuumTopology

universe u

variable {N : Nat} (G : VacuumTopology N)

-- Distinctness is preserved by mapping with a left inverse.
/-- An injective map preserves the absence of duplicates. -/
theorem nodup_map_of_left_inverse {α β : Type} {xs : List α}
    (f : α → β) (key : β → α) (hkey : ∀ x, key (f x) = x) (hs : xs.Nodup) :
    (xs.map f).Nodup := by
  unfold List.Nodup
  rw [List.pairwise_map]
  exact hs.imp (fun h eq => h (by simpa only [hkey] using congrArg key eq))

-- Distinct groups with distinct entries each have distinct combined entries.
/-- If each entry determines its grouping key, flattening duplicate-free groups
over duplicate-free keys preserves distinctness. -/
theorem nodup_grouped {α β : Type} {xs : List α} (group : α → List β) (key : β → α)
    (hs : xs.Nodup) (hg : ∀ x, (group x).Nodup)
    (hkey : ∀ x y, y ∈ group x → key y = x) : (xs.flatMap group).Nodup := by
  unfold List.Nodup
  rw [List.pairwise_flatMap]
  refine ⟨fun x _ => hg x, hs.imp ?_⟩
  intro x y h a ha b hb eq
  exact h ((hkey x a ha).symm.trans ((congrArg key eq).trans (hkey y b hb)))

-- Directed edges enumerated by their sources.
private def edgesBySource : List (Fin N × Fin N) :=
  (List.finRange N).flatMap (fun v => (G.children v).map (fun x => (v, x)))

-- The source-grouped edge enumeration reflects adjacency.
/-- The source-grouped list contains exactly the directed edges of the graph. -/
private theorem mem_edgesBySource {x y : Fin N} : (x, y) ∈ G.edgesBySource ↔ G.D x y := by
  simp only [edgesBySource, children, outNeighbors, List.mem_flatMap, List.mem_finRange, true_and,
    List.mem_map, List.mem_filter, Prod.mk.injEq, D]
  constructor
  · rintro ⟨v, a, ha, rfl, rfl⟩
    exact ha
  · intro h
    exact ⟨x, y, h, rfl, rfl⟩

-- The source-grouped edge list is duplicate-free.
/-- The source identifies its group, and each child occurs once within that group. -/
private theorem edgesBySource_nodup : G.edgesBySource.Nodup := by
  apply nodup_grouped _ Prod.fst (List.nodup_finRange N)
  · intro v
    exact nodup_map_of_left_inverse _ Prod.snd (fun _ => rfl)
      ((List.nodup_finRange N).filter fun x => G.E (v, x))
  · intro v e he
    obtain ⟨x, _, rfl⟩ := List.mem_map.mp he
    rfl

-- Outdegree handshaking.
/-- Counting each edge at its source gives the same total as counting at its target. -/
theorem edge_count_eq_outdegree_sum :
    G.edgeCount = ((List.finRange N).map G.outdegree).sum := by
  have equalLength : G.edges.length = G.edgesBySource.length := by
    apply Nat.le_antisymm
    · exact G.edges_nodup.length_le_of_subset (fun {e} h => by
        rcases e with ⟨x, y⟩
        exact G.mem_edgesBySource.mpr (G.mem_edges.mp h))
    · exact G.edgesBySource_nodup.length_le_of_subset (fun {e} h => by
        rcases e with ⟨x, y⟩
        exact G.mem_edges.mpr (G.mem_edgesBySource.mp h))
  rw [edgeCount, equalLength, edgesBySource, List.length_flatMap]
  simp only [List.length_map]
  rfl

-- Leaf routing exclusion (§3.2.14).
/-- A leaf has no outgoing edge and therefore cannot start a two-path
or serve as its middle vertex. -/
theorem leaf_routing_exclusion (v : Fin N) (h : G.outdegree v = 0) :
    (∀ x y, ¬(G.D v x ∧ G.D x y)) ∧ (∀ x y, ¬(G.D x v ∧ G.D v y)) := by
  have noEdge (x : Fin N) (hx : G.D v x) : False := by
    have hx' : x ∈ G.children v := List.mem_filter.mpr ⟨List.mem_finRange x, hx⟩
    have empty : G.children v = [] := List.length_eq_zero_iff.mp h
    rw [empty] at hx'
    exact List.not_mem_nil hx'
  exact ⟨fun x _ hp => noEdge x hp.1, fun _ y hp => noEdge y hp.2⟩

-- An internal vertex has a positive outdegree.
def isInternal (v : Fin N) : Bool := decide (0 < G.outdegree v)

-- The number of internal vertices includes the root when it has children.
def internalCount : Nat := (List.finRange N).countP G.isInternal

-- Leaves are precisely the vertices of outdegree zero.
def leafCount : Nat := (List.finRange N).countP (fun v => ¬G.isInternal v)

/-- Summing a fixed weight on selected entries multiplies their count by that weight. -/
theorem sum_selected {α : Type} (p : α → Bool) (weight : Nat) (xs : List α) :
    (xs.map (fun x => if p x then weight else 0)).sum = weight * xs.countP p := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    by_cases h : p x <;> simp [h, ih, Nat.mul_add, Nat.add_comm]

-- Addition of two vertex weights.
/-- The sum of pointwise sums equals the sum of the two totals. -/
theorem sum_weights_add {α : Type} (f g : α → Nat) (xs : List α) :
    (xs.map (fun x => f x + g x)).sum = (xs.map f).sum + (xs.map g).sum := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [ih, Nat.add_assoc, Nat.add_left_comm]

-- Exact finite counts for a regular outward fragment.
structure BetheCounts (b : Nat) : Prop where
  partition : N = G.internalCount + G.leafCount
  internal_positive : 1 ≤ G.internalCount
  indegree_sum : G.edgeCount = ((List.finRange N).map G.indegree).sum
  outdegree_sum : G.edgeCount = ((List.finRange N).map G.outdegree).sum
  edge_count : G.edgeCount = N - 1
  branching_count : G.edgeCount = (b - 1) * G.internalCount + 1
  handshaking : N - 1 = (b - 1) * G.internalCount + 1
  internal_scaled : (b - 1) * G.internalCount = N - 2
  leaf_count : G.leafCount = (b - 2) * G.internalCount + 2
  leaf_scaled : (b - 1) * G.leafCount = (b - 2) * N + 2

-- Extensive leaf boundary (§3.2.14).
/-- The root adds one to the uniform internal outdegree contribution.
Equating the indegree and outdegree sums yields both exact leaf formulas. -/
theorem bethe_handshaking {b : Nat} (h : G.RegularBranching b) : G.BetheCounts b := by
  have partition : N = G.internalCount + G.leafCount := by
    simpa only [List.length_finRange, internalCount, leafCount] using
      List.length_eq_countP_add_countP G.isInternal (l := List.finRange N)
  have rootInternal : G.isInternal G.r = true := by
    have hb := h.degree_bound
    simp [isInternal, h.root_degree, show 0 < b by omega]
  have positive : 1 ≤ G.internalCount := by
    apply Nat.succ_le_of_lt
    exact List.countP_pos_iff.mpr ⟨G.r, List.mem_finRange G.r, rootInternal⟩
  have rootOnce := (List.nodup_finRange N).count_of_mem (List.mem_finRange G.r)
  rw [List.count_eq_countP] at rootOnce
  have weights : G.outdegree = fun v =>
      (if G.isInternal v then b - 1 else 0) + (if v == G.r then 1 else 0) := by
    funext v
    by_cases hr : v = G.r
    · subst v
      simp only [rootInternal, beq_self_eq_true, ite_true, h.root_degree]
      have := h.degree_bound
      omega
    · by_cases hp : 0 < G.outdegree v
      · simp [hr, isInternal, h.internal_degree v hr hp]
      · simp [hr, isInternal, show G.outdegree v = 0 by omega]
  have branch : G.edgeCount = (b - 1) * G.internalCount + 1 := by
    rw [G.edge_count_eq_outdegree_sum, weights, sum_weights_add, sum_selected, sum_indicator,
      rootOnce, internalCount]
  have edgesN := G.tree_edge_count.1.trans G.tree_edge_count.2
  have handshake := edgesN.symm.trans branch
  have hb := h.degree_bound
  have factor : b - 1 = (b - 2) + 1 := by omega
  have leaves : G.leafCount = (b - 2) * G.internalCount + 2 := by
    rw [factor, Nat.add_mul, Nat.one_mul] at handshake
    omega
  refine ⟨partition, positive, G.tree_edge_count.1, G.edge_count_eq_outdegree_sum,
    edgesN, branch, handshake, by omega, leaves, ?_⟩
  calc
    (b - 1) * G.leafCount = (b - 2) * G.leafCount + G.leafCount := by
      rw [factor, Nat.add_mul, Nat.one_mul]
    _ = (b - 2) * N + 2 := by
      have expanded := congrArg (fun n => (b - 2) * n) partition
      change (b - 2) * N = (b - 2) * (G.internalCount + G.leafCount) at expanded
      rw [Nat.mul_add] at expanded
      omega

-- Exact leaf and internal counts for the trivalent case.
/-- At coordination three, there are two more leaves than internal vertices. -/
theorem trivalent_counts (h : G.RegularBranching 3) :
    G.leafCount = G.internalCount + 2 ∧ 2 * G.internalCount = N - 2 ∧
    2 * G.leafCount = N + 2 := by
  have counts := G.bethe_handshaking h
  exact ⟨by simpa using counts.leaf_count, counts.internal_scaled,
    by simpa using counts.leaf_scaled⟩

end QBD.Ch03.VacuumTopology

#print axioms QBD.Ch03.VacuumTopology.edge_count_eq_outdegree_sum
#print axioms QBD.Ch03.VacuumTopology.leaf_routing_exclusion
#print axioms QBD.Ch03.VacuumTopology.bethe_handshaking
#print axioms QBD.Ch03.VacuumTopology.trivalent_counts
