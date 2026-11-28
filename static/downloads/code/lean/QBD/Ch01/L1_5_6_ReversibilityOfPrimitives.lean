import QBD.Ch01.Defs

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

end QBD.Ch01

#print axioms QBD.Ch01.del_then_recorded_add_pointwise
#print axioms QBD.Ch01.add_then_del_pointwise
#print axioms QBD.Ch01.undo_elementary_task
