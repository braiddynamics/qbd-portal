module

public import QBD.Ch03.L3_2_14_ExtensiveLeafBoundary
public import QBD.Ch03.L3_1_5_ExclusionOfReflexivityAndReciprocity

@[expose] public section

namespace QBD.Ch03.VacuumTopology

universe u

variable {N : Nat} (G : VacuumTopology N)

-- The entries of a directed two-path in traversal order.
abbrev Triple (N : Nat) := Fin N × Fin N × Fin N

-- All two-edge walks through one middle vertex.
def twoPathsThrough (v : Fin N) : List (Triple N) :=
  (G.parents v).flatMap (fun x => (G.children v).map (fun y => (x, v, y)))

-- All two-edge walks, enumerated by their middle vertex.
def twoPaths : List (Triple N) :=
  (List.finRange N).flatMap G.twoPathsThrough

-- Test the three vertices for pairwise distinctness.
def distinctVertices (t : Triple N) : Bool :=
  t.1 != t.2.1 && t.2.1 != t.2.2 && t.1 != t.2.2

-- Enumerate simple directed two-paths.
def simpleTwoPaths : List (Triple N) := G.twoPaths.filter distinctVertices

-- The number of simple directed two-paths.
def simpleTwoPathCount : Nat := G.simpleTwoPaths.length

-- The two-path count obtained by summing the number of choices at each middle vertex.
def twoPathCount : Nat :=
  ((List.finRange N).map (fun v => G.indegree v * G.outdegree v)).sum

-- The two-path enumeration has exact membership.
/-- The ordered triple occurs exactly when it traverses the two given directed edges. -/
theorem mem_twoPaths {x v y : Fin N} : (x, v, y) ∈ G.twoPaths ↔ G.D x v ∧ G.D v y := by
  simp only [twoPaths, twoPathsThrough, parents, children, inNeighbors, outNeighbors, List.mem_flatMap, List.mem_map,
    List.mem_filter, List.mem_finRange, true_and, Prod.mk.injEq, D]
  constructor
  · rintro ⟨v', x', hx, y', hy, rfl, rfl, rfl⟩
    exact ⟨hx, hy⟩
  · rintro ⟨hx, hy⟩
    exact ⟨v, x, hx, y, hy, rfl, rfl, rfl⟩

-- The two-path enumeration has no duplicates.
/-- The middle vertex, predecessor, and successor determine one list entry. -/
theorem twoPaths_nodup : G.twoPaths.Nodup := by
  apply nodup_grouped _ (fun t : Triple N => t.2.1) (List.nodup_finRange N)
  · intro v
    apply nodup_grouped _ (fun t : Triple N => t.1)
      ((List.nodup_finRange N).filter fun x => G.E (x, v))
    · intro x
      exact nodup_map_of_left_inverse _ (fun t : Triple N => t.2.2) (fun _ => rfl)
        ((List.nodup_finRange N).filter fun y => G.E (v, y))
    · intro x t ht
      obtain ⟨y, _, rfl⟩ := List.mem_map.mp ht
      rfl
  · intro v t ht
    obtain ⟨x, _, hx⟩ := List.mem_flatMap.mp ht
    obtain ⟨y, _, rfl⟩ := List.mem_map.mp hx
    rfl

-- The two-path list cardinal agrees with the degree formula.
/-- At a fixed middle vertex, the predecessor and successor can be chosen independently. -/
theorem two_paths_length : G.twoPaths.length = G.twoPathCount := by
  have through (v : Fin N) : (G.twoPathsThrough v).length = G.indegree v * G.outdegree v := by
    simp only [twoPathsThrough, List.length_flatMap, List.length_map, indegree, outdegree]
    change ((G.parents v).map (Function.const _ (G.children v).length)).sum =
      (G.parents v).length * (G.children v).length
    rw [List.map_const, List.sum_replicate_nat]
  simp only [twoPaths, twoPathCount, List.length_flatMap, through]

-- Every two-edge walk in the vacuum is simple.
/-- A repeated consecutive vertex gives a self-loop, and equal endpoints give
a reciprocal pair. Thus the distinctness filter keeps every two-edge walk. -/
theorem simple_two_path_count_eq :
    G.simpleTwoPathCount = G.twoPathCount := by
  have keep : G.simpleTwoPaths = G.twoPaths := by
    apply List.filter_eq_self.mpr
    rintro ⟨x, v, y⟩ hm
    obtain ⟨hxv, hvy⟩ := G.mem_twoPaths.mp hm
    have hx : x ≠ v := fun he => G.no_self_loop v (he ▸ hxv)
    have hy : v ≠ y := fun he => G.no_self_loop y (he ▸ hvy)
    have hxy : x ≠ y := fun he => G.no_reciprocal x v hxv (he.symm ▸ hvy)
    simp [distinctVertices, hx, hy, hxy]
  rw [simpleTwoPathCount, keep, G.two_paths_length]

-- Site maximality for a trivalent fragment (§3.2.7).
/-- Only non-root internal vertices contribute two-paths. Each contributes two,
so the count is twice the number of these vertices and exactly N minus four. -/
theorem site_maximality (h : G.RegularBranching 3) :
    4 ≤ N ∧ G.twoPathCount = 2 * (G.internalCount - 1) ∧
    G.twoPathCount = N - 4 ∧ G.simpleTwoPathCount = G.twoPathCount := by
  have counts := G.bethe_handshaking h
  have internalScaled : 2 * G.internalCount = N - 2 := counts.internal_scaled
  have rootDegree := G.nonroot_indegree_one.1
  have weights : (fun v => G.indegree v * G.outdegree v + (if v == G.r then 2 else 0)) =
      (fun v => if G.isInternal v then 2 else 0) := by
    funext v
    by_cases hr : v = G.r
    · subst v
      simp [rootDegree, isInternal, h.root_degree]
    · by_cases hp : 0 < G.outdegree v
      · simp [hr, G.nonroot_indegree_one.2 v hr, isInternal, h.internal_degree v hr hp]
      · simp [hr, isInternal, show G.outdegree v = 0 by omega]
  have weightedSum := congrArg (fun f : Fin N → Nat => ((List.finRange N).map f).sum) weights
  rw [sum_weights_add, sum_selected, sum_selected, ← List.count_eq_countP,
    (List.nodup_finRange N).count_of_mem (List.mem_finRange G.r), Nat.mul_one] at weightedSum
  change G.twoPathCount + 2 = 2 * G.internalCount at weightedSum
  have positive := counts.internal_positive
  have hN : 4 ≤ N := by omega
  exact ⟨hN, by omega, by omega, G.simple_two_path_count_eq⟩

end QBD.Ch03.VacuumTopology

#print axioms QBD.Ch03.VacuumTopology.twoPaths_nodup
#print axioms QBD.Ch03.VacuumTopology.simple_two_path_count_eq
#print axioms QBD.Ch03.VacuumTopology.site_maximality
