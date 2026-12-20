module

public import QBD.Ch02.L2_3_5_LexicographicPotential

@[expose] public section

namespace QBD.Ch02

variable {n : Nat} {V : Type}

-- Delete an ordered edge from the finite edge set.
def deleteEdge (edges : List (Edge (Fin n))) (e : Edge (Fin n)) : List (Edge (Fin n)) :=
  edges.filter (fun a => decide (a ≠ e))

-- One pruning step removes any edge of any active cycle longer than three.
inductive PruneStep {n : Nat} : List (Edge (Fin n)) → List (Edge (Fin n)) → Prop where
  | remove {edges : List (Edge (Fin n))} {cycle : List (Fin n)} {e : Edge (Fin n)}
      (active : cycle ∈ activeCycles edges) (long : 3 < cycle.length)
      (onCycle : e ∈ indexedCycleEdges cycle) : PruneStep edges (deleteEdge edges e)

-- A counted run can follow any sequence of legal pruning choices.
inductive PruneRun {n : Nat} : Nat → List (Edge (Fin n)) → List (Edge (Fin n)) → Prop where
  | zero (edges : List (Edge (Fin n))) : PruneRun 0 edges edges
  | next {j : Nat} {start middle finish : List (Edge (Fin n))}
      (step : PruneStep start middle) (rest : PruneRun j middle finish) :
      PruneRun (j + 1) start finish

/-- Every list of allowed vertices appears at each bound at least as large as its length. -/
private theorem mem_vertexLists {vertices : List V} {bound : Nat} {cycle : List V}
    (length : cycle.length ≤ bound) (allowed : cycle ⊆ vertices) :
    cycle ∈ boundedLists vertices bound := by
  induction bound generalizing cycle with
  | zero =>
    have empty : cycle = [] := List.length_eq_zero_iff.mp (Nat.eq_zero_of_le_zero length)
    simp [empty, boundedLists]
  | succ bound ih =>
    cases cycle with
    | nil => simp [boundedLists]
    | cons v rest =>
      apply List.mem_cons_of_mem
      exact List.mem_flatMap.mpr ⟨v, allowed (by simp), List.mem_map.mpr
        ⟨rest, ih (by simpa using length) (fun _ h => allowed (List.mem_cons_of_mem _ h)), rfl⟩⟩

-- Uniqueness in the bounded enumeration.
/-- Different first vertices give disjoint blocks, with no duplicates in any block. -/
private theorem vertexLists_nodup {vertices : List V} (unique : vertices.Nodup) (bound : Nat) :
    (boundedLists vertices bound).Nodup := by
  induction bound with
  | zero => simp [boundedLists]
  | succ bound ih =>
    simp only [boundedLists, List.nodup_cons, List.mem_flatMap, List.mem_map, List.cons_ne_nil,
      and_false, exists_false, not_false_eq_true, true_and]
    apply List.pairwise_flatMap.mpr
    constructor
    · intro v _
      apply List.pairwise_map.mpr
      exact ih.imp (fun ne eq => ne (List.cons.inj eq).2)
    · exact unique.imp fun ne _ hx _ hy eq => by
        obtain ⟨xs, _, rfl⟩ := List.mem_map.mp hx
        obtain ⟨ys, _, rfl⟩ := List.mem_map.mp hy
        exact ne (List.cons.inj eq).1

-- The size of a simple cycle on Fin n is at most n.
/-- Distinct vertices inject into the full finite vertex enumeration. -/
theorem simpleCycle_length_le {cycle : List (Fin n)} (simple : IsCanonicalCycle cycle) :
    cycle.length ≤ n := by
  simpa using simple.1.length_le_of_subset (fun a _ => List.mem_finRange a)

-- Exactness of the cycle catalog.
/-- The catalog lists precisely the canonical simple cycles and lists each once. -/
theorem cycle_catalog_exact (n : Nat) :
    (cycleCatalog n).Nodup ∧
    (∀ cycle, cycle ∈ cycleCatalog n ↔ IsCanonicalCycle cycle) := by
  constructor
  · exact (vertexLists_nodup (List.nodup_finRange n) n).filter _
  · intro cycle
    have check : simpleCycleCheck cycle = true ↔ IsCanonicalCycle cycle := by
      cases cycle with
      | nil => simp [simpleCycleCheck, IsCanonicalCycle]
      | cons start rest =>
        simp only [simpleCycleCheck, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq,
          IsCanonicalCycle]
        exact ⟨fun ⟨distinct, minimum⟩ => ⟨distinct, start, rest, rfl, minimum⟩,
          fun ⟨distinct, a, tail, eq, minimum⟩ => by cases eq; exact ⟨distinct, minimum⟩⟩
    simp only [cycleCatalog, List.mem_filter, check]
    exact ⟨And.right, fun simple =>
      ⟨mem_vertexLists (simpleCycle_length_le simple) (fun a _ => List.mem_finRange a), simple⟩⟩

-- Active cycle membership.
/-- An active cycle is simple, canonical, and uses only active edges. -/
theorem mem_activeCycles {edges : List (Edge (Fin n))} {cycle : List (Fin n)} :
    cycle ∈ activeCycles edges ↔ IsCanonicalCycle cycle ∧ ∀ e ∈ indexedCycleEdges cycle, e ∈ edges := by
  simp [activeCycles, (cycle_catalog_exact n).2, List.all_eq_true]

-- Edge membership after deletion.
/-- Deletion keeps precisely the old edges other than the selected pair. -/
theorem mem_deleteEdge {edges : List (Edge (Fin n))} {e a : Edge (Fin n)} :
    a ∈ deleteEdge edges e ↔ a ∈ edges ∧ a ≠ e := by
  simp [deleteEdge]

-- Exact cycle survival under edge deletion.
/-- A cycle remains active precisely when it was active and did not traverse the deleted edge. -/
theorem deletion_cycle_filter (edges : List (Edge (Fin n))) (e : Edge (Fin n))
    (cycle : List (Fin n)) :
    cycle ∈ activeCycles (deleteEdge edges e) ↔ cycle ∈ activeCycles edges ∧
      e ∉ indexedCycleEdges cycle := by
  simp only [mem_activeCycles, mem_deleteEdge]
  constructor
  · rintro ⟨simple, keep⟩
    exact ⟨⟨simple, fun a ha => (keep a ha).1⟩, fun he => (keep e he).2 rfl⟩
  · rintro ⟨⟨simple, old⟩, avoids⟩
    exact ⟨simple, fun a ha => ⟨old a ha, fun eq => avoids (eq ▸ ha)⟩⟩

-- Preservation of the order of surviving length classes.
/-- Filtering a length class by the deleted edge yields the new length class as a list. -/
private theorem cyclesAt_deleteEdge (edges : List (Edge (Fin n))) (e : Edge (Fin n)) (k : Nat) :
    cyclesAt (deleteEdge edges e) k = (cyclesAt edges k).filter (fun c => !usesEdge e c) := by
  simp only [cyclesAt, activeCycles, List.filter_filter]
  apply List.filter_congr
  intro cycle _
  apply Bool.eq_iff_iff.mpr
  simp only [Bool.and_eq_true, Bool.not_eq_true', usesEdge, decide_eq_true_eq, decide_eq_false_iff_not,
    List.all_eq_true, mem_deleteEdge]
  constructor
  · rintro ⟨length, keep⟩
    exact ⟨fun he => (keep e he).2 rfl, length, fun a ha => (keep a ha).1⟩
  · rintro ⟨avoid, length, old⟩
    exact ⟨length, fun a ha => ⟨old a ha, fun eq => avoid (eq ▸ ha)⟩⟩

-- Every length-class count loses exactly the cycles through the deleted edge.
/-- The new count is the old count minus the count of active cycles of that length through the edge. -/
theorem deletion_cycle_count (edges : List (Edge (Fin n))) (e : Edge (Fin n)) (k : Nat) :
    (cyclesAt (deleteEdge edges e) k).length =
      (cyclesAt edges k).length - ((cyclesAt edges k).filter (usesEdge e)).length := by
  rw [cyclesAt_deleteEdge]
  have partition := List.countP_eq_countP_filter_add (cyclesAt edges k) (fun _ => true) (usesEdge e)
  simp only [List.countP_true] at partition
  omega

-- The longest length is bounded by any common bound on active lengths.
/-- This includes the empty graph, whose longest-cycle length is zero. -/
theorem longestCycle_le {edges : List (Edge (Fin n))} {bound : Nat}
    (upper : ∀ c ∈ activeCycles edges, c.length ≤ bound) : longestCycle edges ≤ bound := by
  unfold longestCycle
  cases h : ((activeCycles edges).map List.length).max? with
  | none => exact Nat.zero_le _
  | some m => exact (List.max?_le_iff h).mpr (by simpa using upper)

-- Every active cycle is bounded by the maximum.
/-- Membership supplies a lower bound on the longest active length. -/
theorem length_le_longestCycle {edges : List (Edge (Fin n))} {c : List (Fin n)}
    (active : c ∈ activeCycles edges) : c.length ≤ longestCycle edges :=
  List.le_max?_getD_of_mem (List.mem_map_of_mem active)

-- Removing an edge cannot increase the longest cycle.
/-- Every surviving cycle belonged to the old graph, so no greater length appears. -/
theorem longest_cycle_nonincrease (edges : List (Edge (Fin n))) (e : Edge (Fin n)) :
    longestCycle (deleteEdge edges e) ≤ longestCycle edges :=
  longestCycle_le fun c hc => length_le_longestCycle ((deletion_cycle_filter edges e c).mp hc).1

-- Strict lexicographic descent at a maximal-cycle deletion.
/-- If a maximal cycle is hit, the maximal length drops or its multiplicity strictly decreases. -/
theorem maximal_cycle_deletion_descends {edges : List (Edge (Fin n))}
    {e : Edge (Fin n)} {c : List (Fin n)} (active : c ∈ activeCycles edges)
    (maximal : c.length = longestCycle edges) (hit : e ∈ indexedCycleEdges c) :
    Prod.Lex (· < ·) (· < ·) (potential (deleteEdge edges e)) (potential edges) := by
  let L := longestCycle edges
  let new := deleteEdge edges e
  have positive : 0 < L := by
    obtain ⟨_, start, rest, eq, _⟩ := (mem_activeCycles.mp active).1
    change 0 < longestCycle edges
    rw [← maximal, eq]
    simp
  have destroyed : 0 < ((cyclesAt edges L).filter (usesEdge e)).length := by
    apply List.length_pos_iff.mpr
    exact List.ne_nil_of_mem (a := c) (by simp [cyclesAt, active, maximal, L, usesEdge, hit])
  by_cases survivors : 0 < (cyclesAt new L).length
  · obtain ⟨d, hd⟩ := List.exists_mem_of_ne_nil _ (List.length_pos_iff.mp survivors)
    have data : d ∈ activeCycles new ∧ d.length = L := by simpa [cyclesAt] using hd
    have same : longestCycle new = L := by
      have lower := length_le_longestCycle data.1
      exact Nat.le_antisymm (longest_cycle_nonincrease edges e) (data.2 ▸ lower)
    have count := deletion_cycle_count edges e L
    change (cyclesAt new L).length =
      (cyclesAt edges L).length - ((cyclesAt edges L).filter (usesEdge e)).length at count
    change Prod.Lex (· < ·) (· < ·)
      (longestCycle new, (cyclesAt new (longestCycle new)).length) (L, (cyclesAt edges L).length)
    rw [same]
    exact Prod.Lex.right L (by change (cyclesAt new L).length < _; omega)
  · have lower : longestCycle new ≤ L - 1 := longestCycle_le fun d hd => by
      have upper := length_le_longestCycle ((deletion_cycle_filter edges e d).mp hd).1
      have ne : d.length ≠ L := by
        intro eq
        have member : d ∈ cyclesAt new L := by simp [cyclesAt, hd, eq]
        exact survivors (List.length_pos_iff.mpr (List.ne_nil_of_mem member))
      omega
    exact Prod.Lex.left _ _ (show longestCycle new < L by omega)

-- The pruning edge budget for arbitrary legal prefixes.
/-- Each legal step removes one existing edge and keeps the edge list free of duplicates. -/
theorem pruning_edge_count {start finish : List (Edge (Fin n))} {j : Nat}
    (run : PruneRun j start finish) (unique : start.Nodup) :
    finish.length = start.length - j ∧ j ≤ start.length ∧ finish.Nodup := by
  induction run with
  | zero => exact ⟨by simp, Nat.zero_le _, unique⟩
  | @next j edges middle finish step rest ih =>
    cases step with
    | @remove cycle e active _ onCycle =>
      have present := (mem_activeCycles.mp active).2 e onCycle
      have nonempty := List.length_pos_iff.mpr (List.ne_nil_of_mem present)
      have filtered : (deleteEdge edges e).Nodup := unique.filter _
      have one : (deleteEdge edges e).length = edges.length - 1 := by
        have erase : edges.erase e = deleteEdge edges e := by
          rw [unique.erase_eq_filter]
          rfl
        rw [← erase, List.length_erase_of_mem present]
      obtain ⟨count, bounded, finishUnique⟩ := ih filtered
      exact ⟨by omega, by omega, finishUnique⟩

-- A nonterminal graph always supplies a pruning edge.
/-- Any active cycle longer than three has an edge that can legally be removed. -/
theorem pruning_progress {edges : List (Edge (Fin n))} (long : 3 < longestCycle edges) :
    ∃ finish, PruneStep edges finish := by
  by_cases existsLong : ∃ c ∈ activeCycles edges, 3 < c.length
  · obtain ⟨cycle, active, size⟩ := existsLong
    have nonempty : indexedCycleEdges cycle ≠ [] := by
      apply List.length_pos_iff.mp
      simpa [indexedCycleEdges] using (show 0 < cycle.length by omega)
    obtain ⟨e, he⟩ := List.exists_mem_of_ne_nil _ nonempty
    exact ⟨_, .remove active size he⟩
  · have bound := longestCycle_le (edges := edges) (bound := 3) fun c hc => by
      exact Nat.le_of_not_gt (fun size => existsLong ⟨c, hc, size⟩)
    exact False.elim (Nat.not_lt_of_ge bound long)

-- Termination of deletion-only pruning.
/-- Every finite state can reach a graph with longest cycle at most three within its edge budget.
The same theorem applies after any legal prefix, using the remaining edge count. -/
theorem pruning_terminates (edges : List (Edge (Fin n))) (unique : edges.Nodup) :
    ∃ j finish, PruneRun j edges finish ∧ j ≤ edges.length ∧ longestCycle finish ≤ 3 := by
  by_cases done : longestCycle edges ≤ 3
  · exact ⟨0, edges, .zero edges, Nat.zero_le _, done⟩
  · obtain ⟨next, step⟩ := pruning_progress (Nat.lt_of_not_ge done)
    obtain ⟨count, positive, nextUnique⟩ := pruning_edge_count (.next step (.zero next)) unique
    have decreases : next.length < edges.length := by omega
    obtain ⟨j, finish, rest, bounded, terminal⟩ := pruning_terminates next nextUnique
    exact ⟨j + 1, finish, .next step rest, by omega, terminal⟩
termination_by edges.length

-- Completion after arbitrary legal pruning choices.
/-- Every legal prefix can be extended to a terminal state within the original edge budget. -/
theorem pruning_prefix_completes {start current : List (Edge (Fin n))} {j : Nat}
    (run : PruneRun j start current) (unique : start.Nodup) :
    ∃ extra finish, PruneRun extra current finish ∧ j + extra ≤ start.length ∧
      longestCycle finish ≤ 3 := by
  obtain ⟨remaining, used, currentUnique⟩ := pruning_edge_count run unique
  obtain ⟨extra, finish, suffix, bounded, terminal⟩ := pruning_terminates current currentUnique
  exact ⟨extra, finish, suffix, by omega, terminal⟩

end QBD.Ch02

#print axioms QBD.Ch02.cycle_catalog_exact
#print axioms QBD.Ch02.deletion_cycle_filter
#print axioms QBD.Ch02.maximal_cycle_deletion_descends
#print axioms QBD.Ch02.pruning_terminates
#print axioms QBD.Ch02.pruning_prefix_completes
