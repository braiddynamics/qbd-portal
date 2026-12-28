module

public import QBD.Ch02.L2_4_2_ConstructorConfluence
public import QBD.Ch02.L2_4_3_ChordlessnessOfIsolatedCycles
public import QBD.Ch02.L2_4_4_ReductionViaDeletion
public import QBD.Ch02.L2_4_5_DecreaseInParallelUpdates
public import QBD.Ch02.L2_4_6_SequentialConstructorDiamond

@[expose] public section

namespace QBD.Ch02

private theorem prune_subset {n j : Nat} {start finish : List (Edge (Fin n))}
    (run : PruneRun j start finish) : finish ⊆ start := by
  induction run with
  | zero => exact fun _ present => present
  | next step _ ih =>
    cases step
    exact fun _ present => (mem_deleteEdge.mp (ih present)).1

private theorem chorded_perimeter_membership {n : Nat} (selected : List (Fin n)) (u v : Fin n)
    (member : (u, v) ∈ chordedPerimeter selected) : ChordedCycleEdge u v := by
  rcases List.mem_append.mp member with old | added
  · obtain ⟨i, edge⟩ := List.mem_ofFn.mp old
    left
    have source := congrArg (fun e : Edge (Fin n) => e.1.val) edge
    have target := congrArg (fun e : Edge (Fin n) => e.2.val) edge
    simp at source target
    exact target.symm.trans (congrArg (fun x => (x + 1) % n) source)
  · obtain ⟨i, _, edge⟩ := List.mem_map.mp added
    exact Or.inr ⟨i, edge⟩

/-- Every pruned output of the chord-addition benchmark on at least five vertices satisfies Axiom 1. -/
theorem pruning_preserves_chorded_perimeter_axiom1 {n j : Nat} (size : 5 ≤ n)
    {selected : List (Fin n)} {finish : List (Edge (Fin n))}
    (run : PruneRun j (chordedPerimeter selected) finish) :
    DirectedCausalLink (fun a b => (a, b) ∈ finish) := by
  obtain ⟨asymmetric, irreflexive⟩ := chorded_cycle_asymmetric_irreflexive size
  intro u v forward
  have chorded := chorded_perimeter_membership selected u v (prune_subset run forward)
  refine ⟨fun same => irreflexive u (same ▸ chorded), ?_⟩
  exact fun backward => asymmetric u v chorded
    (chorded_perimeter_membership selected v u (prune_subset run backward))

/-- The four-cycle's unguarded phase can produce opposite return chords. -/
theorem unguarded_four_cycle_reciprocity :
    ((0, 2) : Edge (Fin 4)) ∈ chordedPerimeter [0, 2] ∧
    ((2, 0) : Edge (Fin 4)) ∈ chordedPerimeter [0, 2] := by decide

/-- A completed four-cycle run can keep both opposite chords. -/
theorem unguarded_four_cycle_terminal_reciprocity :
    ∃ finish, PruneRun 1 (chordedPerimeter ([0, 2] : List (Fin 4))) finish ∧
      longestCycle finish ≤ 3 ∧ ((0, 2) : Edge (Fin 4)) ∈ finish ∧ ((2, 0) : Edge (Fin 4)) ∈ finish := by
  let start := chordedPerimeter ([0, 2] : List (Fin 4))
  let finish := deleteEdge start (0, 1)
  have prune : PruneStep start finish :=
    .remove (cycle := [0, 1, 2, 3]) (by decide) (by decide) (by decide)
  refine ⟨finish, .next prune (.zero finish), ?_, ?_, ?_⟩ <;> dsimp only [finish, start] <;> decide

/-- §2.4.1. The isolated-cycle benchmark reaches length at most three within `3n` mutations. -/
theorem general_cycle_decomposition {n : Nat} (size : 4 ≤ n)
    (selected : List (Fin n)) (distinct : selected.Nodup) :
    ∃ j finish, PruneRun j (chordedPerimeter selected) finish ∧ longestCycle finish ≤ 3 ∧
      selected.length + j ≤ 3 * n ∧ CyclePotentialLess (potential finish) (potential (perimeter n)) ∧
      (5 ≤ n → DirectedCausalLink (fun a b => (a, b) ∈ finish)) := by
  obtain ⟨j, finish, run, _, terminal⟩ := parallel_benchmark_terminates size selected distinct
  obtain ⟨_, _, _, total, descent⟩ := parallel_benchmark_bounds size distinct run terminal
  exact ⟨j, finish, run, terminal, total, descent, fun large =>
    pruning_preserves_chorded_perimeter_axiom1 large run⟩

/-- Deletion prunes any finite graph to cycles of length at most three and preserves causal links. -/
theorem general_finite_graph_cycle_pruning {n : Nat} (edges : List (Edge (Fin n)))
    (distinct : edges.Nodup) :
    ∃ (j : Nat) (finish : List (Edge (Fin n))), j ≤ edges.length ∧
      PruneRun j edges finish ∧ longestCycle finish ≤ 3 ∧ finish ⊆ edges ∧
      (j > 0 → CyclePotentialLess (potential finish) (potential edges)) ∧
      (DirectedCausalLink (fun a b => (a, b) ∈ edges) →
        DirectedCausalLink (fun a b => (a, b) ∈ finish)) := by
  obtain ⟨j, finish, run, budget, terminal⟩ := pruning_terminates edges distinct
  have subset := prune_subset run
  refine ⟨j, finish, budget, run, terminal, subset, ?_, ?_⟩
  · intro positive
    cases run with
    | zero => omega
    | next step _ =>
      cases step with
      | remove active long _ =>
        have lower := length_le_longestCycle active
        exact Prod.Lex.left _ _ (show longestCycle finish < longestCycle edges by omega)
  · intro causal a b forward
    obtain ⟨distinct, noReverse⟩ := causal a b (subset forward)
    exact ⟨distinct, fun backward => noReverse (subset backward)⟩

end QBD.Ch02

#print axioms QBD.Ch02.general_cycle_decomposition
#print axioms QBD.Ch02.pruning_preserves_chorded_perimeter_axiom1
#print axioms QBD.Ch02.unguarded_four_cycle_reciprocity
#print axioms QBD.Ch02.unguarded_four_cycle_terminal_reciprocity
#print axioms QBD.Ch02.general_finite_graph_cycle_pruning
