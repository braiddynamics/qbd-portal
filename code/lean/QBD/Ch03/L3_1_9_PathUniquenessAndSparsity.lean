module

public import QBD.Ch03.L3_1_6_ExclusionOfCyclicPaths

@[expose] public section

namespace QBD.Ch03.VacuumTopology

universe u

variable {N : Nat} (G : VacuumTopology N)

theorem all_directed_walks_simple_and_bounded {x y : Fin N} (p : Walk G.directed x y) :
    p.vertices.Nodup ∧ p.length ≤ N - 1 := by
  have simple : p.vertices.Nodup := by
    induction p with
    | nil => simp [Walk.vertices]
    | @cons a b c step rest ih =>
      refine List.nodup_cons.mpr ⟨?_, ih⟩
      intro repeated
      obtain ⟨initial, _, _⟩ := rest.simple_prefix ih repeated
      exact G.no_directed_cycle a (.cons step initial) (Nat.zero_lt_succ _)
  have bound := nodup_fin_length simple
  rw [p.vertices_length] at bound
  exact ⟨simple, by omega⟩

private theorem root_walk_eq {v : Fin N} (p q : Walk G.directed G.r v) : p = q := by
  have unique (length : Nat) : ∀ {v : Fin N} (p q : Walk G.directed G.r v), p.length = length → p = q := by
    induction length using Nat.strongRecOn with
    | ind length ih =>
      intro v p q len
      rcases p.exists_snoc with ⟨equal, rfl⟩ | ⟨parent, before, step, rfl⟩
      · subst v
        rcases q.exists_snoc with ⟨_, rfl⟩ | ⟨other, early, last, rfl⟩
        · rfl
        · exact False.elim (G.no_directed_cycle G.r (early.snoc last) (by simp))
      · rcases q.exists_snoc with ⟨equal, rfl⟩ | ⟨other, early, last, rfl⟩
        · subst v
          exact False.elim (G.no_directed_cycle G.r (before.snoc step) (by simp))
        · have same := G.non_reconvergence parent other v step last
          subst other
          have shorter : before.length < length := by simp at len; omega
          rw [ih before.length shorter before early rfl]
  exact unique p.length p q rfl

theorem unique_root_path (v : Fin N) :
    ∃ p : Walk G.directed G.r v, p.vertices.Nodup ∧ ∀ q : Walk G.directed G.r v, q = p :=
  ⟨G.rootPath v, (G.all_directed_walks_simple_and_bounded (G.rootPath v)).1, fun q => G.root_walk_eq q _⟩

theorem root_path_length_eq_depth {v : Fin N} (p : Walk G.directed G.r v) : p.length = G.depth v :=
  congrArg Walk.length (G.root_walk_eq p (G.rootPath v))

-- Enumerate all directed edges grouped by their target.
def edges : List (Fin N × Fin N) :=
  (List.finRange N).flatMap (fun v => (G.parents v).map (fun x => (x, v)))

-- Count the entries of the directed edge list.
def edgeCount : Nat := G.edges.length

-- The edge enumeration reflects Boolean adjacency.
/-- An ordered pair is enumerated precisely when the corresponding edge exists. -/
theorem mem_edges {x y : Fin N} : (x, y) ∈ G.edges ↔ G.D x y := by
  simp only [edges, parents, inNeighbors, List.mem_flatMap, List.mem_finRange, true_and,
    List.mem_map, List.mem_filter, Prod.mk.injEq, D]
  constructor
  · rintro ⟨v, a, ha, rfl, rfl⟩
    exact ha
  · intro h
    exact ⟨y, x, h, rfl, rfl⟩

-- No directed edge is enumerated twice.
/-- Each target has distinct parents, and distinct targets give disjoint groups. -/
theorem edges_nodup : G.edges.Nodup := by
  unfold edges List.Nodup
  rw [List.pairwise_flatMap]
  constructor
  · intro v _
    rw [List.pairwise_map]
    exact ((List.nodup_finRange N).filter (fun a => G.E (a, v))).imp
      (fun h eq => h (congrArg Prod.fst eq))
  · apply (List.nodup_finRange N).imp
    intro v w h e he f hf eq
    obtain ⟨a, _, rfl⟩ := List.mem_map.mp he
    obtain ⟨b, _, rfl⟩ := List.mem_map.mp hf
    exact h (congrArg Prod.snd eq)

-- Indegree classification (§3.1.9).
/-- The root has no incoming edges. Each other vertex has exactly one, given
by the last edge of its root path and the non-reconvergence premise. -/
theorem nonroot_indegree_one :
    G.indegree G.r = 0 ∧ ∀ v, v ≠ G.r → G.indegree v = 1 := by
  refine ⟨?_, ?_⟩
  · simp [indegree, d_in, inNeighbors, G.root_no_incoming]
  · intro v hvr
    rcases (G.rootPath v).exists_snoc with ⟨equal, _⟩ | ⟨parent, _, h, _⟩
    · exact (hvr equal.symm).elim
    ·
      have same : (fun x => G.E (x, v)) = (fun x => x == parent) := by
        funext x
        apply Bool.eq_iff_iff.mpr
        simp only [beq_iff_eq]
        exact ⟨fun hx => G.non_reconvergence x parent v hx h, fun hx => hx.symm ▸ h⟩
      change ((List.finRange N).filter (fun x => G.E (x, v))).length = 1
      rw [same, ← List.count_eq_length_filter]
      exact (List.nodup_finRange N).count_of_mem (List.mem_finRange parent)

-- Summing zero-one weights is counting the entries with weight one.
/-- The sum of an indicator over a list equals the number of entries satisfying it. -/
theorem sum_indicator {V : Type u} (p : V → Bool) (xs : List V) :
    (xs.map (fun x => if p x then 1 else 0)).sum = xs.countP p := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons, ih, List.countP_cons]
    exact Nat.add_comm _ _

-- Exact tree sparsity (§3.1.9).
/-- Grouping edges by target counts each edge once. Every vertex contributes one
incoming edge except the root, so the indegree sum is the vertex count minus one. -/
theorem tree_edge_count :
    G.edgeCount = ((List.finRange N).map G.indegree).sum ∧
    ((List.finRange N).map G.indegree).sum = N - 1 := by
  constructor
  · simp [edgeCount, edges, List.length_flatMap]
    rfl
  · let nonroot : Fin N → Bool := fun v => ¬(v == G.r)
    have weights : G.indegree = (fun v => if nonroot v then 1 else 0) := by
      funext v
      by_cases h : v = G.r
      · simp [nonroot, h, G.nonroot_indegree_one.1]
      · simp [nonroot, h, G.nonroot_indegree_one.2 v h]
    rw [weights, sum_indicator]
    have total := List.length_eq_countP_add_countP (fun v => v == G.r)
      (l := List.finRange N)
    have rootOnce := (List.nodup_finRange N).count_of_mem (List.mem_finRange G.r)
    rw [List.count_eq_countP] at rootOnce
    rw [List.length_finRange, rootOnce] at total
    change N = 1 + (List.finRange N).countP nonroot at total
    omega

end QBD.Ch03.VacuumTopology

#print axioms QBD.Ch03.VacuumTopology.all_directed_walks_simple_and_bounded
#print axioms QBD.Ch03.VacuumTopology.unique_root_path
#print axioms QBD.Ch03.VacuumTopology.nonroot_indegree_one
#print axioms QBD.Ch03.VacuumTopology.tree_edge_count
