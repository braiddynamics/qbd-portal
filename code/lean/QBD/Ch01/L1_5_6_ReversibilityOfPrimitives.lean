module

public import QBD.Ch01.Defs

@[expose] public section

namespace QBD.Ch01

universe u

theorem del_then_recorded_add_pointwise {V : Type u} [DecidableEq V]
    (G : TimestampedGraph V) (e x : V × V) (h_act : G.E e = true) :
    (addRecordedEdge e (deleteRecordedEdge e G).2 (deleteRecordedEdge e G).1).E x = G.E x ∧
    (addRecordedEdge e (deleteRecordedEdge e G).2 (deleteRecordedEdge e G).1).H x = G.H x := by
  dsimp [addRecordedEdge, deleteRecordedEdge, updateAt]
  by_cases hx : x = e
  · subst hx
    constructor
    · rw [ite_eq_left rfl]
      exact h_act.symm
    · rw [ite_eq_left rfl]
  · constructor
    · rw [ite_eq_right hx, ite_eq_right hx]
    · rw [ite_eq_right hx, ite_eq_right hx]

theorem add_then_del_pointwise {V : Type u} [DecidableEq V]
    (G : TimestampedGraph V) (e x : V × V) (h_rec : Nat)
    (h_abs : G.E e = false) (h_zero : G.H e = 0) :
    (deleteRecordedEdge e (addRecordedEdge e h_rec G)).1.E x = G.E x ∧
    (deleteRecordedEdge e (addRecordedEdge e h_rec G)).1.H x = G.H x := by
  dsimp [addRecordedEdge, deleteRecordedEdge, updateAt]
  by_cases hx : x = e
  · subst hx
    constructor
    · rw [ite_eq_left rfl]
      exact h_abs.symm
    · rw [ite_eq_left rfl]
      exact h_zero.symm
  · constructor
    · rw [ite_eq_right hx, ite_eq_right hx]
    · rw [ite_eq_right hx, ite_eq_right hx]

/-- A rollback record contains the edited pair and, for a deletion, its saved height. -/
inductive RecordedUndo (N : Nat) where
  | remove (edge : Edge (AbstractEvent N))
  | restore (edge : Edge (AbstractEvent N)) (height : Nat)

def RecordedUndo.apply {N : Nat} (undo : RecordedUndo N) (G : TimestampedGraph (AbstractEvent N)) :
    TimestampedGraph (AbstractEvent N) :=
  match undo with
  | .remove edge => (deleteRecordedEdge edge G).1
  | .restore edge height => addRecordedEdge edge height G

def ElementaryTaskSpace.recordUndo {N : Nat} {G : CausalGraphSubstrate N}
    (task : ElementaryTaskSpace G) : RecordedUndo N :=
  match task.val with
  | .add u v => .remove (u, v)
  | .del u v => .restore (u, v) (G.snapshot.H (u, v))

/-- The saved undo restores both active fields at every ordered pair. -/
theorem undo_elementary_task {N : Nat} {G : CausalGraphSubstrate N}
    (zeroAbsent : ∀ e, G.snapshot.E e = false → G.snapshot.H e = 0)
    (task : ElementaryTaskSpace G) : task.recordUndo.apply task.apply.snapshot = G.snapshot := by
  have pointwise (x : Edge (AbstractEvent N)) :
      (task.recordUndo.apply task.apply.snapshot).E x = G.snapshot.E x ∧
      (task.recordUndo.apply task.apply.snapshot).H x = G.snapshot.H x := by
    rcases task with ⟨task, legal⟩
    cases task with
    | add u v =>
      exact add_then_del_pointwise G.snapshot (u, v) x _ legal.2.1 (zeroAbsent _ legal.2.1)
    | del u v => exact del_then_recorded_add_pointwise G.snapshot (u, v) x legal.2
  exact TimestampedGraph.ext (funext fun x => (pointwise x).1) (funext fun x => (pointwise x).2)

/-- The state after inserting 0 → 1, inserting 1 → 2, and deleting 0 → 1. -/
private def deletionWitness : CausalGraphSubstrate 3 where
  tick := 3
  snapshot := addRecordedEdge (1, 2) 2 ⟨fun _ => false, fun _ => 0⟩
  activeBirth := updateAt (fun _ => 0) (1, 2) 2
  ledger := [⟨(0, 1), 1, 1⟩, ⟨(1, 2), 2, 2⟩]

private theorem deletionWitness_valid : deletionWitness.Valid := by
  refine ⟨⟨?_, ?_⟩, ?_, ?_, by decide, ?_, ?_⟩
  · intro x
    have distinct : (x, x) ≠ ((1, 2) : Edge (Fin 3)) := by
      intro equal
      have first := congrArg Prod.fst equal
      have second := congrArg Prod.snd equal
      exact (by decide : (1 : Fin 3) ≠ 2) (first.symm.trans second)
    simp [deletionWitness, addRecordedEdge, updateAt, distinct]
  · intro u v present
    have atEdge : (u, v) = ((1, 2) : Edge (Fin 3)) := by
      simpa [deletionWitness, addRecordedEdge, updateAt] using present
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj atEdge
    decide
  · intro e absent
    by_cases edited : e = ((1, 2) : Edge (Fin 3))
    · simp [deletionWitness, addRecordedEdge, updateAt, edited] at absent
    · simp [deletionWitness, addRecordedEdge, updateAt, edited]
  · intro ⟨e, present⟩
    have edited : e = ((1, 2) : Edge (Fin 3)) := by
      simpa [deletionWitness, addRecordedEdge, updateAt] using present
    simp [deletionWitness, CausalGraphSubstrate.activeOccurrence, creationTimestamp,
      addRecordedEdge, updateAt, edited]
  · intro ω member
    simp only [deletionWitness, List.mem_cons, List.not_mem_nil, or_false] at member
    rcases member with rfl | rfl <;> decide
  · intro ω member
    simp only [deletionWitness, List.mem_cons, List.not_mem_nil, or_false] at member
    rcases member with rfl | rfl <;> decide

/-- Removing an edge and re-creating it without its record can change its height. -/
theorem unrecorded_del_then_add_alters_height :
    ∃ (G : CausalGraphSubstrate 3) (u v : Fin 3), G.Valid ∧
      ∃ (remove : (VacuumTask.del u v).Legal G.snapshot.E)
        (restore : (VacuumTask.add u v).Legal (edgeDeletionTask G u v remove).snapshot.E),
        let G' := edgeAdditionTask (edgeDeletionTask G u v remove) u v restore
        G'.snapshot.H (u, v) ≠ G.snapshot.H (u, v) ∧ G'.snapshot ≠ G.snapshot := by
  have remove : (VacuumTask.del 1 2).Legal deletionWitness.snapshot.E := by unfold VacuumTask.Legal; decide
  have restore : (VacuumTask.add 1 2).Legal
      (edgeDeletionTask deletionWitness 1 2 remove).snapshot.E := by
    change (1 : Fin 3) ≠ 2 ∧ false = false ∧ false = false
    decide
  refine ⟨deletionWitness, 1, 2, deletionWitness_valid, remove, restore, ?_⟩
  have changed : (edgeAdditionTask (edgeDeletionTask deletionWitness 1 2 remove) 1 2 restore).snapshot.H
      (1, 2) ≠ deletionWitness.snapshot.H (1, 2) := by
    change (1 : Nat) ≠ 2
    decide
  exact ⟨changed, fun equal => changed (congrArg (fun S => S.H (1, 2)) equal)⟩

/-- An add/delete pair retains the creation record and advances the clock twice. -/
theorem substrate_add_del_irreversible {N : Nat} (G : CausalGraphSubstrate N) (u v : Fin N)
    (add : (VacuumTask.add u v).Legal G.snapshot.E)
    (remove : (VacuumTask.del u v).Legal (edgeAdditionTask G u v add).snapshot.E) :
    let G' := edgeDeletionTask (edgeAdditionTask G u v add) u v remove
    G'.tick = G.tick + 2 ∧ G'.ledger.length = G.ledger.length + 1 ∧ G' ≠ G ∧
      (G.snapshot.H (u, v) = 0 → G'.snapshot = G.snapshot) := by
  refine ⟨rfl, by simp [edgeDeletionTask, edgeAdditionTask], ?_, ?_⟩
  · intro equal
    exact Nat.ne_of_gt (Nat.lt_add_of_pos_right (by decide : 0 < 2))
      (congrArg CausalGraphSubstrate.tick equal)
  · intro zero
    have pointwise (x : Edge (Fin N)) := add_then_del_pointwise G.snapshot
      (u, v) x (newCreationHeight G.snapshot u) add.2.1 zero
    exact TimestampedGraph.ext (funext fun x => (pointwise x).1) (funext fun x => (pointwise x).2)

end QBD.Ch01

#print axioms QBD.Ch01.del_then_recorded_add_pointwise
#print axioms QBD.Ch01.add_then_del_pointwise
#print axioms QBD.Ch01.undo_elementary_task
#print axioms QBD.Ch01.unrecorded_del_then_add_alters_height
#print axioms QBD.Ch01.substrate_add_del_irreversible
