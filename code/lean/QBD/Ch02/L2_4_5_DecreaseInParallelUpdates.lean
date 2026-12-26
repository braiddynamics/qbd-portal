module

public import QBD.Ch02.L2_4_4_ReductionViaDeletion
public import QBD.Ch02.L2_4_3_ChordlessnessOfIsolatedCycles

@[expose] public section

namespace QBD.Ch02

variable {n : Nat}

-- The perimeter of the isolated cycle is the increasing enumeration with a closing edge.
def perimeter (n : Nat) : List (Edge (Fin n)) := indexedCycleEdges (List.finRange n)

-- Return chords are indexed by the target vertex.
def indexedReturnChord (i : Fin n) : Edge (Fin n) :=
  (⟨(i.val + 2) % n, Nat.mod_lt _ (Nat.zero_lt_of_lt i.isLt)⟩, i)

-- Phase one inserts the selected subset of the frozen return-chord candidates.
def chordedPerimeter (selected : List (Fin n)) : List (Edge (Fin n)) :=
  perimeter n ++ selected.map indexedReturnChord

/-- Its edge list has length n and the source coordinate recovers the perimeter index. -/
private theorem perimeter_size (n : Nat) : (perimeter n).length = n ∧ (perimeter n).Nodup := by
  constructor
  · simp [perimeter, indexedCycleEdges]
  · apply List.nodup_iff_eq_of_getElem_eq.mpr
    intro i j hi hj eq
    simpa [perimeter, indexedCycleEdges] using congrArg (fun e : Edge (Fin n) => e.1.val) eq

-- The isolated perimeter itself witnesses the initial maximum.
/-- The full canonical cycle has length n, and simplicity bounds every other length by n. -/
theorem isolated_perimeter_longest (size : 4 ≤ n) : longestCycle (perimeter n) = n := by
  have simple : IsCanonicalCycle (List.finRange n) := by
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
    indexedReturnChord i ∉ perimeter n := by
  intro member
  obtain ⟨j, eq⟩ := List.mem_ofFn.mp member
  have source := congrArg (fun e : Edge (Fin n) => e.1.val) eq
  have target := congrArg (fun e : Edge (Fin n) => e.2.val) eq
  simp [indexedReturnChord] at source target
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
  have chordsUnique : (selected.map indexedReturnChord).Nodup :=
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

end QBD.Ch02

#print axioms QBD.Ch02.parallel_addition_budget
#print axioms QBD.Ch02.parallel_benchmark_bounds
#print axioms QBD.Ch02.parallel_benchmark_terminates
