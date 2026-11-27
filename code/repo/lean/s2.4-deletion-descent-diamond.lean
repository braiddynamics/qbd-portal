namespace DeletionDescentDiamond

variable {V : Type} {n : Nat}

-- Directed edges are ordered vertex pairs.
abbrev Edge (V : Type) := V × V

section FiniteCycles

-- List all vertex sequences of length at most the given bound.
private def vertexLists (vertices : List V) : Nat → List (List V)
  | 0 => [[]]
  | bound + 1 => [] :: vertices.flatMap (fun v => (vertexLists vertices bound).map (v :: ·))

-- A simple cycle starts at its least vertex, so cyclic rotations are counted once.
def IsSimpleCycle (cycle : List (Fin n)) : Prop :=
  cycle.Nodup ∧ ∃ start rest, cycle = start :: rest ∧ ∀ v ∈ rest, start.val ≤ v.val

-- Check simplicity and the canonical starting vertex on the finite list.
private def simpleCycleCheck (cycle : List (Fin n)) : Bool :=
  decide cycle.Nodup && match cycle with
    | [] => false
    | start :: rest => rest.all (fun v => decide (start.val ≤ v.val))

-- Include the closing edge by taking successor indices modulo the cycle length.
def cycleEdges (cycle : List V) : List (Edge V) :=
  List.ofFn fun i : Fin cycle.length =>
    (cycle[i.val], cycle[(i.val + 1) % cycle.length]'(Nat.mod_lt _ (Nat.zero_lt_of_lt i.isLt)))

-- The finite catalog enumerates all canonical simple cycles on the fixed vertex set.
def cycleCatalog (n : Nat) : List (List (Fin n)) :=
  (vertexLists (List.finRange n) n).filter simpleCycleCheck

-- Detect whether a cycle uses a particular edge.
def usesEdge (e : Edge (Fin n)) (cycle : List (Fin n)) : Bool :=
  decide (e ∈ cycleEdges cycle)

-- A cycle is active exactly when all of its edges are present.
def activeCycles (edges : List (Edge (Fin n))) : List (List (Fin n)) :=
  (cycleCatalog n).filter (fun cycle => (cycleEdges cycle).all (fun e => decide (e ∈ edges)))

-- Restrict the active cycles to one length.
def cyclesAt (edges : List (Edge (Fin n))) (length : Nat) : List (List (Fin n)) :=
  (activeCycles edges).filter (fun cycle => decide (cycle.length = length))

-- The longest active simple-cycle length is zero on an empty cycle list.
def longestCycle (edges : List (Edge (Fin n))) : Nat :=
  ((activeCycles edges).map List.length).max?.getD 0

-- The potential records the longest length and the number of active cycles of that length.
def potential (edges : List (Edge (Fin n))) : Nat × Nat :=
  (longestCycle edges, (cyclesAt edges (longestCycle edges)).length)

-- Delete an ordered edge from the finite edge set.
def deleteEdge (edges : List (Edge (Fin n))) (e : Edge (Fin n)) : List (Edge (Fin n)) :=
  edges.filter (fun a => decide (a ≠ e))

-- One pruning step removes any edge of any active cycle longer than three.
inductive PruneStep {n : Nat} : List (Edge (Fin n)) → List (Edge (Fin n)) → Prop where
  | remove {edges : List (Edge (Fin n))} {cycle : List (Fin n)} {e : Edge (Fin n)}
      (active : cycle ∈ activeCycles edges) (long : 3 < cycle.length)
      (onCycle : e ∈ cycleEdges cycle) : PruneStep edges (deleteEdge edges e)

-- A counted run can follow any sequence of legal pruning choices.
inductive PruneRun {n : Nat} : Nat → List (Edge (Fin n)) → List (Edge (Fin n)) → Prop where
  | zero (edges : List (Edge (Fin n))) : PruneRun 0 edges edges
  | next {j : Nat} {start middle finish : List (Edge (Fin n))}
      (step : PruneStep start middle) (rest : PruneRun j middle finish) :
      PruneRun (j + 1) start finish

-- The perimeter of the isolated cycle is the increasing enumeration with a closing edge.
def perimeter (n : Nat) : List (Edge (Fin n)) := cycleEdges (List.finRange n)

-- Return chords are indexed by the target vertex.
def returnChord (i : Fin n) : Edge (Fin n) :=
  (⟨(i.val + 2) % n, Nat.mod_lt _ (Nat.zero_lt_of_lt i.isLt)⟩, i)

-- Phase one inserts the selected subset of the frozen return-chord candidates.
def chordedPerimeter (selected : List (Fin n)) : List (Edge (Fin n)) :=
  perimeter n ++ selected.map returnChord

-- Membership in the bounded enumeration.
/-- Every list of allowed vertices appears at each bound at least as large as its length. -/
private theorem mem_vertexLists {vertices : List V} {bound : Nat} {cycle : List V}
    (length : cycle.length ≤ bound) (allowed : cycle ⊆ vertices) :
    cycle ∈ vertexLists vertices bound := by
  induction bound generalizing cycle with
  | zero =>
    have empty : cycle = [] := List.length_eq_zero_iff.mp (Nat.eq_zero_of_le_zero length)
    simp [empty, vertexLists]
  | succ bound ih =>
    cases cycle with
    | nil => simp [vertexLists]
    | cons v rest =>
      apply List.mem_cons_of_mem
      exact List.mem_flatMap.mpr ⟨v, allowed (by simp), List.mem_map.mpr
        ⟨rest, ih (by simpa using length) (fun _ h => allowed (List.mem_cons_of_mem _ h)), rfl⟩⟩

-- Uniqueness in the bounded enumeration.
/-- Different first vertices give disjoint blocks, with no duplicates in any block. -/
private theorem vertexLists_nodup {vertices : List V} (unique : vertices.Nodup) (bound : Nat) :
    (vertexLists vertices bound).Nodup := by
  induction bound with
  | zero => simp [vertexLists]
  | succ bound ih =>
    simp only [vertexLists, List.nodup_cons, List.mem_flatMap, List.mem_map, List.cons_ne_nil,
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
private theorem simpleCycle_length_le {cycle : List (Fin n)} (simple : IsSimpleCycle cycle) :
    cycle.length ≤ n := by
  simpa using simple.1.length_le_of_subset (fun a _ => List.mem_finRange a)

-- Exactness of the cycle catalog.
/-- The catalog lists precisely the canonical simple cycles and lists each once. -/
theorem cycle_catalog_exact (n : Nat) :
    (cycleCatalog n).Nodup ∧
    (∀ cycle, cycle ∈ cycleCatalog n ↔ IsSimpleCycle cycle) := by
  constructor
  · exact (vertexLists_nodup (List.nodup_finRange n) n).filter _
  · intro cycle
    have check : simpleCycleCheck cycle = true ↔ IsSimpleCycle cycle := by
      cases cycle with
      | nil => simp [simpleCycleCheck, IsSimpleCycle]
      | cons start rest =>
        simp only [simpleCycleCheck, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq,
          IsSimpleCycle]
        exact ⟨fun ⟨distinct, minimum⟩ => ⟨distinct, start, rest, rfl, minimum⟩,
          fun ⟨distinct, a, tail, eq, minimum⟩ => by cases eq; exact ⟨distinct, minimum⟩⟩
    simp only [cycleCatalog, List.mem_filter, check]
    exact ⟨And.right, fun simple =>
      ⟨mem_vertexLists (simpleCycle_length_le simple) (fun a _ => List.mem_finRange a), simple⟩⟩

-- Active cycle membership.
/-- An active cycle is simple, canonical, and uses only active edges. -/
private theorem mem_activeCycles {edges : List (Edge (Fin n))} {cycle : List (Fin n)} :
    cycle ∈ activeCycles edges ↔ IsSimpleCycle cycle ∧ ∀ e ∈ cycleEdges cycle, e ∈ edges := by
  simp [activeCycles, (cycle_catalog_exact n).2, List.all_eq_true]

-- Edge membership after deletion.
/-- Deletion keeps precisely the old edges other than the selected pair. -/
private theorem mem_deleteEdge {edges : List (Edge (Fin n))} {e a : Edge (Fin n)} :
    a ∈ deleteEdge edges e ↔ a ∈ edges ∧ a ≠ e := by
  simp [deleteEdge]

-- Exact cycle survival under edge deletion.
/-- A cycle remains active precisely when it was active and did not traverse the deleted edge. -/
theorem deletion_cycle_filter (edges : List (Edge (Fin n))) (e : Edge (Fin n))
    (cycle : List (Fin n)) :
    cycle ∈ activeCycles (deleteEdge edges e) ↔ cycle ∈ activeCycles edges ∧
      e ∉ cycleEdges cycle := by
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
private theorem longestCycle_le {edges : List (Edge (Fin n))} {bound : Nat}
    (upper : ∀ c ∈ activeCycles edges, c.length ≤ bound) : longestCycle edges ≤ bound := by
  unfold longestCycle
  cases h : ((activeCycles edges).map List.length).max? with
  | none => exact Nat.zero_le _
  | some m => exact (List.max?_le_iff h).mpr (by simpa using upper)

-- Every active cycle is bounded by the maximum.
/-- Membership supplies a lower bound on the longest active length. -/
private theorem length_le_longestCycle {edges : List (Edge (Fin n))} {c : List (Fin n)}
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
    (maximal : c.length = longestCycle edges) (hit : e ∈ cycleEdges c) :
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
    have nonempty : cycleEdges cycle ≠ [] := by
      apply List.length_pos_iff.mp
      simpa [cycleEdges] using (show 0 < cycle.length by omega)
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

-- The isolated perimeter has one distinct directed edge per vertex.
/-- Its edge list has length n and the source coordinate recovers the perimeter index. -/
private theorem perimeter_size (n : Nat) : (perimeter n).length = n ∧ (perimeter n).Nodup := by
  constructor
  · simp [perimeter, cycleEdges]
  · apply List.nodup_iff_eq_of_getElem_eq.mpr
    intro i j hi hj eq
    simpa [perimeter, cycleEdges] using congrArg (fun e : Edge (Fin n) => e.1.val) eq

-- The isolated perimeter itself witnesses the initial maximum.
/-- The full canonical cycle has length n, and simplicity bounds every other length by n. -/
theorem isolated_perimeter_longest (size : 4 ≤ n) : longestCycle (perimeter n) = n := by
  have simple : IsSimpleCycle (List.finRange n) := by
    obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n ≠ 0)
    exact ⟨List.nodup_finRange _, 0, _, List.finRange_succ, fun v _ => Nat.zero_le v.val⟩
  have active : List.finRange n ∈ activeCycles (perimeter n) :=
    mem_activeCycles.mpr ⟨simple, fun _ he => he⟩
  exact Nat.le_antisymm
    (longestCycle_le fun _ hc => simpleCycle_length_le (mem_activeCycles.mp hc).1)
    (by simpa using length_le_longestCycle active)

-- Return chords are fresh relative to the perimeter.
/-- A perimeter edge and a return chord cannot coincide when the perimeter has length at least four. -/
private theorem returnChord_not_perimeter (size : 4 ≤ n) (i : Fin n) :
    returnChord i ∉ perimeter n := by
  intro member
  obtain ⟨j, eq⟩ := List.mem_ofFn.mp member
  have source := congrArg (fun e : Edge (Fin n) => e.1.val) eq
  have target := congrArg (fun e : Edge (Fin n) => e.2.val) eq
  simp [returnChord] at source target
  rw [source, Nat.mod_add_mod] at target
  have within := i.isLt
  by_cases wraps : n ≤ i.val + 2 + 1
  · rw [Nat.mod_eq_sub_mod wraps,
      Nat.mod_eq_of_lt (by omega : i.val + 2 + 1 - n < n)] at target
    omega
  · rw [Nat.mod_eq_of_lt (by omega : i.val + 2 + 1 < n)] at target
    omega

-- Phase-one addition and edge budgets.
/-- A subset of the n indexed return chords supplies at most n distinct new edges,
and the resulting graph has at most twice the perimeter's edge count. -/
theorem parallel_addition_budget (size : 4 ≤ n) (selected : List (Fin n))
    (distinct : selected.Nodup) :
    selected.length ≤ n ∧ (chordedPerimeter selected).Nodup ∧
    (chordedPerimeter selected).length = n + selected.length ∧
    (chordedPerimeter selected).length ≤ 2 * n := by
  have bounded : selected.length ≤ n := by
    simpa using distinct.length_le_of_subset (fun a _ => List.mem_finRange a)
  have chordsUnique : (selected.map returnChord).Nodup :=
    List.pairwise_map.mpr (distinct.imp (fun ne eq => ne (congrArg Prod.snd eq)))
  have unique : (chordedPerimeter selected).Nodup := by
    apply List.nodup_append.mpr
    refine ⟨(perimeter_size n).2, chordsUnique, ?_⟩
    intro e old a added eq
    obtain ⟨i, _, rfl⟩ := List.mem_map.mp added
    exact returnChord_not_perimeter size i (eq ▸ old)
  have count : (chordedPerimeter selected).length = n + selected.length := by
    simp [chordedPerimeter, (perimeter_size n).1]
  exact ⟨bounded, unique, count, by omega⟩

-- Guarantees for every terminal result of the two-phase benchmark.
/-- Every completed deletion run meets the deletion and total mutation budgets
and ends at a strictly smaller potential than the original isolated perimeter. -/
theorem parallel_benchmark_bounds (size : 4 ≤ n) {selected : List (Fin n)}
    (distinct : selected.Nodup) {j : Nat} {finish : List (Edge (Fin n))}
    (run : PruneRun j (chordedPerimeter selected) finish) (terminal : longestCycle finish ≤ 3) :
    finish.length = (chordedPerimeter selected).length - j ∧
    j ≤ (chordedPerimeter selected).length ∧ (chordedPerimeter selected).length ≤ 2 * n ∧
    selected.length + j ≤ 3 * n ∧
    Prod.Lex (· < ·) (· < ·) (potential finish) (potential (perimeter n)) := by
  obtain ⟨adds, unique, _, budget⟩ := parallel_addition_budget size selected distinct
  obtain ⟨count, deletes, _⟩ := pruning_edge_count run unique
  refine ⟨count, deletes, budget, by omega, Prod.Lex.left _ _ ?_⟩
  rw [isolated_perimeter_longest size]
  omega

-- Termination of the two-phase benchmark within the perimeter budget.
/-- Every permissible chord selection has a completed pruning run in at most 2n deletions.
Every legal prefix obeys the same bound by the pruning edge count. -/
theorem parallel_benchmark_terminates (size : 4 ≤ n) (selected : List (Fin n))
    (distinct : selected.Nodup) :
    ∃ j finish, PruneRun j (chordedPerimeter selected) finish ∧ j ≤ 2 * n ∧
      longestCycle finish ≤ 3 := by
  obtain ⟨_, unique, _, budget⟩ := parallel_addition_budget size selected distinct
  obtain ⟨j, finish, run, deletes, terminal⟩ := pruning_terminates _ unique
  exact ⟨j, finish, run, Nat.le_trans deletes budget, terminal⟩

end FiniteCycles

section SequentialConstructor

-- Active membership and a height map, read only on active edges.
structure TimestampedGraph (V : Type) where
  edges : Edge V → Prop
  height : Edge V → Nat

-- Insert one fresh chord at its computed height.
def insertChord [DecidableEq V] (G : TimestampedGraph V) (chord : Edge V)
    (h : Nat) : TimestampedGraph V where
  edges := fun e => G.edges e ∨ e = chord
  height := fun e => if e = chord then h else G.height e

-- The proposed height is one plus the greatest old incoming height, including zero.
def IsCreationHeight (G : TimestampedGraph V) (source : V) (height : Nat) : Prop :=
  ∃ maximum : Nat, height = 1 + maximum ∧
    (∀ x, G.edges (x, source) → G.height (x, source) ≤ maximum) ∧
    (maximum = 0 ∨ ∃ x, G.edges (x, source) ∧ G.height (x, source) = maximum)

-- The PUC condition from the geometric decomposition baseline.
def IsCompliant2Path (R : V → V → Prop) (start middle finish : V) : Prop :=
  R start middle ∧ R middle finish ∧ ¬ R start finish ∧
    (∀ z, R start z ∧ R z finish → z = middle)

-- An edge-list path, with endpoints and consecutive adjacency built into the recursion.
def DirectedEdgePath (E : Edge V → Prop) (start finish : V) : List (Edge V) → Prop
  | [] => start = finish
  | e :: rest => E e ∧ e.1 = start ∧ DirectedEdgePath E e.2 finish rest

-- Strictly increasing timestamps along successive edges, as in the asymmetry baseline.
def IsEdgePathMonotone (height : Edge V → Nat) : List (Edge V) → Prop
  | [] => True
  | [_] => True
  | e :: next :: rest => height e < height next ∧ IsEdgePathMonotone height (next :: rest)

-- The bounded constructor guard uses simple reverse paths ending below the proposed height.
def HasReverseWitness (G : TimestampedGraph V) (cutoff : Nat) (start finish : V)
    (height : Nat) : Prop :=
  ∃ (path : List (Edge V)) (last : Edge V),
    2 ≤ path.length ∧ path.length ≤ cutoff ∧
    DirectedEdgePath G.edges start finish path ∧ IsEdgePathMonotone G.height path ∧
    (start :: path.map Prod.snd).Nodup ∧ path.getLast? = some last ∧ G.height last < height

-- Admission includes an absent return chord, PUC, the snapshot height, and the reverse guard.
structure AdmissibleChord (G : TimestampedGraph V) (cutoff : Nat)
    (start middle finish : V) (height : Nat) : Prop where
  fresh : ¬ G.edges (finish, start)
  puc : IsCompliant2Path (fun a b => G.edges (a, b)) start middle finish
  creation : IsCreationHeight G finish height
  guard : ¬ HasReverseWitness G cutoff start finish height

-- The six inequalities for the four vertices of the overlapping support paths.
structure FourDistinct (v w u x : V) : Prop where
  vw : v ≠ w
  vu : v ≠ u
  vx : v ≠ x
  wu : w ≠ u
  wx : w ≠ x
  ux : u ≠ x

-- Membership and height of an ordered pair unaffected by an insertion.
/-- Every pair distinct from the inserted chord keeps its old membership and height. -/
private theorem insertChord_other [DecidableEq V] (G : TimestampedGraph V)
    {chord pair : Edge V} (h : Nat) (different : pair ≠ chord) :
    ((insertChord G chord h).edges pair ↔ G.edges pair) ∧
    (insertChord G chord h).height pair = G.height pair := by
  simp [insertChord, different]

-- Uniqueness of an incoming-maximum height.
/-- Any two heights certified against the same snapshot and source agree. -/
private theorem creationHeight_unique {G : TimestampedGraph V} {source : V} {h₁ h₂ : Nat}
    (first : IsCreationHeight G source h₁) (second : IsCreationHeight G source h₂) : h₁ = h₂ := by
  obtain ⟨m₁, rfl, upper₁, attained₁⟩ := first
  obtain ⟨m₂, rfl, upper₂, attained₂⟩ := second
  have le₁₂ : m₁ ≤ m₂ := attained₁.elim (fun eq => eq.symm ▸ Nat.zero_le m₂)
    (fun ⟨x, hx, eq⟩ => eq ▸ upper₂ x hx)
  have le₂₁ : m₂ ≤ m₁ := attained₂.elim (fun eq => eq.symm ▸ Nat.zero_le m₁)
    (fun ⟨x, hx, eq⟩ => eq ▸ upper₁ x hx)
  rw [Nat.le_antisymm le₁₂ le₂₁]

-- Dominance prevents a new increasing path to a different endpoint.
/-- Every strictly increasing path ending away from the new chord's target avoids that chord
and remains the same strictly increasing path in the old snapshot, at any path length. -/
theorem increasing_path_after_insert [DecidableEq V] (G : TimestampedGraph V)
    (chord : Edge V) (h : Nat) (finish : V) (different : chord.2 ≠ finish)
    (dominates : ∀ z, G.edges (chord.2, z) → G.height (chord.2, z) ≤ h)
    (path : List (Edge V)) (start : V)
    (directed : DirectedEdgePath (insertChord G chord h).edges start finish path)
    (monotone : IsEdgePathMonotone (insertChord G chord h).height path) :
    (∀ e ∈ path, e ≠ chord) ∧
    DirectedEdgePath G.edges start finish path ∧ IsEdgePathMonotone G.height path := by
  induction path generalizing start with
  | nil => exact ⟨by simp, directed, trivial⟩
  | cons e rest ih =>
    obtain ⟨active, linked, tailPath⟩ := directed
    have tailMonotone : IsEdgePathMonotone (insertChord G chord h).height rest := by
      cases rest with
      | nil => trivial
      | cons => exact monotone.2
    obtain ⟨avoids, oldTail, oldMonotone⟩ := ih e.2 tailPath tailMonotone
    have firstOther : e ≠ chord := by
      intro eq
      subst e
      cases rest with
      | nil => exact different tailPath
      | cons next more =>
        obtain ⟨nextOld, nextSource, _⟩ := oldTail
        have nextOther := avoids next (by simp)
        have comparison := monotone.1
        have upper : G.height next ≤ h := by
          cases next
          cases nextSource
          exact dominates _ nextOld
        change (insertChord G chord h).height chord < (insertChord G chord h).height next
          at comparison
        rw [(insertChord_other G h nextOther).2] at comparison
        have chordHeight : (insertChord G chord h).height chord = h := by simp [insertChord]
        rw [chordHeight] at comparison
        exact Nat.not_lt_of_ge upper comparison
    have firstOld := insertChord_other G h firstOther
    refine ⟨?_, ⟨firstOld.1.mp active, linked, oldTail⟩, ?_⟩
    · intro a ha
      rcases List.mem_cons.mp ha with eq | tail
      · exact eq.symm ▸ firstOther
      · exact avoids a tail
    · cases rest with
      | nil => trivial
      | cons next more =>
        have comparison := monotone.1
        change (insertChord G chord h).height e < (insertChord G chord h).height next
          at comparison
        rw [firstOld.2, (insertChord_other G h (avoids next (by simp))).2] at comparison
        exact ⟨comparison, oldMonotone⟩

-- Preserve the other candidate's local data after a single insertion.
/-- A chord away from the relevant incoming and outgoing sets preserves the candidate,
including its original height and its bounded reverse-witness guard. -/
private theorem admission_after_insert [DecidableEq V] (G : TimestampedGraph V)
    {a b start middle finish : V} {cutoff h hOther : Nat}
    (differentStart : a ≠ start) (differentSource : a ≠ finish)
    (differentTarget : b ≠ finish)
    (dominates : ∀ z, G.edges (b, z) → G.height (b, z) ≤ h)
    (candidate : AdmissibleChord G cutoff start middle finish hOther) :
    AdmissibleChord (insertChord G (a, b) h) cutoff start middle finish hOther ∧
    (∀ z, ((insertChord G (a, b) h).edges (z, finish) ↔ G.edges (z, finish)) ∧
      (insertChord G (a, b) h).height (z, finish) = G.height (z, finish)) := by
  let updated := insertChord G (a, b) h
  have outgoing (z : V) : updated.edges (start, z) ↔ G.edges (start, z) :=
    (insertChord_other G h (fun eq => differentStart (congrArg Prod.fst eq).symm)).1
  have incoming (z : V) : (updated.edges (z, finish) ↔ G.edges (z, finish)) ∧
      updated.height (z, finish) = G.height (z, finish) :=
    insertChord_other G h (fun eq => differentTarget (congrArg Prod.snd eq).symm)
  have unchangedReturn : updated.edges (finish, start) ↔ G.edges (finish, start) :=
    (insertChord_other G h (fun eq => differentSource (congrArg Prod.fst eq).symm)).1
  refine ⟨⟨fun present => candidate.fresh (unchangedReturn.mp present), ?_, ?_, ?_⟩, incoming⟩
  · obtain ⟨first, second, noBypass, unique⟩ := candidate.puc
    exact ⟨(outgoing middle).mpr first, (incoming middle).1.mpr second,
      fun bypass => noBypass ((outgoing finish).mp bypass), fun z path =>
        unique z ⟨(outgoing z).mp path.1, (incoming z).1.mp path.2⟩⟩
  · have creation := candidate.creation
    change IsCreationHeight updated finish hOther
    simpa only [IsCreationHeight, fun z => (incoming z).1, fun z => (incoming z).2] using creation
  · rintro ⟨path, last, minimum, bound, directed, mono, simple, endpoint, below⟩
    obtain ⟨avoids, oldPath, oldMono⟩ :=
      increasing_path_after_insert G (a, b) h finish differentTarget dominates path start
        directed mono
    have lastOther := avoids last (List.mem_of_getLast? endpoint)
    rw [(insertChord_other G h lastOther).2] at below
    exact candidate.guard ⟨path, last, minimum, bound, oldPath, oldMono, simple, endpoint, below⟩

-- Sequential constructor diamond for the two overlapping support paths.
/-- Inserting either candidate preserves the other's PUC, both endpoint exclusions,
incoming heights, and bounded guard. The two completed orders have the same union and heights. -/
theorem sequential_constructor_diamond [DecidableEq V] (G : TimestampedGraph V)
    (v w u x : V) (distinct : FourDistinct v w u x) (_noCross : ¬ G.edges (v, x))
    (cutoff h₁ h₂ : Nat)
    (first : AdmissibleChord G cutoff v w u h₁)
    (second : AdmissibleChord G cutoff w u x h₂)
    (dominates₁ : ∀ z, G.edges (v, z) → G.height (v, z) ≤ h₁)
    (dominates₂ : ∀ z, G.edges (w, z) → G.height (w, z) ≤ h₂) :
    let G₁ := insertChord G (u, v) h₁
    let G₂ := insertChord G (x, w) h₂
    let G₁₂ := insertChord G₁ (x, w) h₂
    let G₂₁ := insertChord G₂ (u, v) h₁
    AdmissibleChord G₁ cutoff w u x h₂ ∧ AdmissibleChord G₂ cutoff v w u h₁ ∧
    (∀ z, (G₁.edges (z, x) ↔ G.edges (z, x)) ∧ G₁.height (z, x) = G.height (z, x)) ∧
    (∀ z, (G₂.edges (z, u) ↔ G.edges (z, u)) ∧ G₂.height (z, u) = G.height (z, u)) ∧
    (∀ h, IsCreationHeight G₁ x h → h = h₂) ∧
    (∀ h, IsCreationHeight G₂ u h → h = h₁) ∧
    G₁₂.edges = (fun e => G.edges e ∨ e = (u, v) ∨ e = (x, w)) ∧
    G₁₂.edges = G₂₁.edges ∧ (∀ e, G₁₂.height e = G₂₁.height e) := by
  obtain ⟨secondAfter, incomingX⟩ :=
    admission_after_insert G distinct.wu.symm distinct.ux distinct.vx dominates₁ second
  obtain ⟨firstAfter, incomingU⟩ :=
    admission_after_insert G distinct.vx.symm distinct.ux.symm distinct.wu dominates₂ first
  refine ⟨secondAfter, firstAfter, incomingX, incomingU,
    fun _ height => creationHeight_unique height secondAfter.creation,
    fun _ height => creationHeight_unique height firstAfter.creation, ?_, ?_, ?_⟩
  · funext e
    exact propext or_assoc
  · funext e
    apply propext
    change (G.edges e ∨ e = (u, v)) ∨ e = (x, w) ↔
      (G.edges e ∨ e = (x, w)) ∨ e = (u, v)
    rw [or_assoc, or_assoc]
    exact or_congr Iff.rfl or_comm
  · intro e
    have different : (u, v) ≠ (x, w) := fun eq => distinct.ux (congrArg Prod.fst eq)
    by_cases eq₁ : e = (u, v)
    · subst e
      simp [insertChord, different]
    · by_cases eq₂ : e = (x, w)
      · simp only [insertChord, ite_eq_right eq₁, ite_eq_left eq₂]
      · simp only [insertChord, ite_eq_right eq₁, ite_eq_right eq₂]

end SequentialConstructor

#print axioms maximal_cycle_deletion_descends
#print axioms parallel_benchmark_bounds
#print axioms parallel_benchmark_terminates
#print axioms sequential_constructor_diamond

end DeletionDescentDiamond
