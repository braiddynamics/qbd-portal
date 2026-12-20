module

public import QBD.Ch06.ThreeStrand

@[expose] public section

namespace QBD.Ch06

/-- A protected word preserves the registered invariant by telescoping its steps. -/
theorem protected_word_preserves {V I : Type} [DecidableEq V] {G H : TaskGraph V}
    (invariant : TaskGraph V → I) (word : TaskWord G H)
    (protectedWord : word.Respects (fun {A B} _ => invariant A = invariant B)) :
    invariant G = invariant H := by
  induction word with
  | nil => rfl
  | cons _ _ ih => exact protectedWord.1.trans (ih protectedWord.2)

theorem invariant_change_requires_unprotected_task {V I : Type} [DecidableEq V]
    {G H : TaskGraph V} (invariant : TaskGraph V → I) (word : TaskWord G H)
    (different : invariant G ≠ invariant H) :
    ¬ word.Respects (fun {A B} _ => invariant A = invariant B) :=
  fun h => different (protected_word_preserves invariant word h)

/-- Each of the three registered invariants independently distinguishes this
diagram from the vacuum. The diagram map supplies the graph realization. -/
theorem tripartite_vacuum_obstruction {V : Type} [DecidableEq V] {G H : TaskGraph V}
    (diagram : TaskGraph V → BraidWord 3) (source : diagram G = [s1, s2])
    (vacuum : diagram H = []) (word : TaskWord G H) :
    (¬ word.Respects (fun {A B} _ => writhe (diagram A) = writhe (diagram B))) ∧
    (¬ word.Respects (fun {A B} _ => endpoint (diagram A) 0 = endpoint (diagram B) 0)) ∧
    (¬ word.Respects (fun {A B} _ =>
      pairCrossings (diagram A) 0 1 = pairCrossings (diagram B) 0 1)) := by
  refine ⟨invariant_change_requires_unprotected_task (fun A => writhe (diagram A)) word ?_,
    invariant_change_requires_unprotected_task (fun A => endpoint (diagram A) 0) word ?_,
    invariant_change_requires_unprotected_task (fun A => pairCrossings (diagram A) 0 1) word ?_⟩
  all_goals simp only [source, vacuum]; decide

/-- The endpoint obstruction also works on a braid with zero writhe. -/
theorem zero_writhe_commutator_vacuum_obstruction {V : Type} [DecidableEq V]
    {G H : TaskGraph V} (diagram : TaskGraph V → BraidWord 3)
    (source : diagram G = [s1, s2, s1.inverse, s2.inverse]) (vacuum : diagram H = [])
    (word : TaskWord G H) :
    writhe (diagram G) = 0 ∧
    ¬ word.Respects (fun {A B} _ => endpoint (diagram A) 0 = endpoint (diagram B) 0) := by
  refine ⟨?_, invariant_change_requires_unprotected_task (fun A => endpoint (diagram A) 0)
    word ?_⟩
  all_goals simp only [source, vacuum]; decide

end QBD.Ch06

#print axioms QBD.Ch06.protected_word_preserves
#print axioms QBD.Ch06.invariant_change_requires_unprotected_task
#print axioms QBD.Ch06.tripartite_vacuum_obstruction
#print axioms QBD.Ch06.zero_writhe_commutator_vacuum_obstruction
