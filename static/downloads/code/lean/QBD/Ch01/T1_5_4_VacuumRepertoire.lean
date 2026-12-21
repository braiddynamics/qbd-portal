module

public import QBD.Ch01.L1_5_5_RelationalVertexEmergence
public import QBD.Ch01.L1_5_6_ReversibilityOfPrimitives

@[expose] public section

namespace QBD.Ch01

/-- A finite composition of elementary tasks, each checked on its own input. -/
inductive VacuumRun {N : Nat} : CausalGraphSubstrate N → CausalGraphSubstrate N → Type where
  | nil (G : CausalGraphSubstrate N) : VacuumRun G G
  | step {G H : CausalGraphSubstrate N} (task : ElementaryTaskSpace G) :
      VacuumRun task.apply H → VacuumRun G H

def VacuumRun.tasks {N : Nat} : {G H : CausalGraphSubstrate N} → VacuumRun G H → List (VacuumTask N)
  | _, _, .nil _ => []
  | _, _, .step task rest => task.val :: rest.tasks

def VacuumRun.rollbackLog {N : Nat} :
    {G H : CausalGraphSubstrate N} → VacuumRun G H → List (RecordedUndo N)
  | _, _, .nil _ => []
  | _, _, .step task rest => task.recordUndo :: rest.rollbackLog

private theorem task_adjacency {N : Nat} {G : CausalGraphSubstrate N} (task : ElementaryTaskSpace G) :
    task.apply.snapshot.E = task.val.result G.snapshot.E := by
  rcases task with ⟨task, legal⟩
  cases task <;> rfl

theorem ElementaryTaskSpace.apply_valid {N : Nat} {G : CausalGraphSubstrate N}
    (task : ElementaryTaskSpace G) (valid : G.Valid) : task.apply.Valid := by
  obtain ⟨causal, normalized, active, unique, past, initial⟩ := valid
  have causal' : CausalAdjacency task.apply.snapshot.E :=
    task_adjacency task ▸ vacuum_task_preserves_causality G.snapshot.E task.val causal task.property
  refine ⟨causal', ?_, ?_, ?_, ?_, ?_⟩
  · rcases task with ⟨⟨u, v⟩ | ⟨u, v⟩, legal⟩ <;> intro e absent
    · simp only [ElementaryTaskSpace.apply, edgeAdditionTask, addRecordedEdge, updateAt] at absent ⊢
      split at absent
      · contradiction
      · rw [ite_eq_right ‹e ≠ (u, v)›]
        exact normalized e absent
    · simp only [ElementaryTaskSpace.apply, edgeDeletionTask, deleteRecordedEdge, updateAt] at absent ⊢
      split at absent <;> simp_all
  · rcases task with ⟨⟨u, v⟩ | ⟨u, v⟩, legal⟩ <;> intro ⟨e, present⟩
    · by_cases edited : e = (u, v)
      · simp [CausalGraphSubstrate.activeOccurrence, creationTimestamp, ElementaryTaskSpace.apply,
          edgeAdditionTask, addRecordedEdge, updateAt, edited]
      · have before : G.snapshot.E e = true := by
          simpa [ElementaryTaskSpace.apply, edgeAdditionTask, addRecordedEdge, updateAt, edited] using present
        simpa [CausalGraphSubstrate.activeOccurrence, creationTimestamp, ElementaryTaskSpace.apply,
          edgeAdditionTask, addRecordedEdge, updateAt, edited] using
          List.mem_append_left [⟨(u, v), G.tick + 1, newCreationHeight G.snapshot u⟩] (active ⟨e, before⟩)
    · have edited : e ≠ (u, v) := by
        intro equal
        simp [ElementaryTaskSpace.apply, edgeDeletionTask, deleteRecordedEdge, updateAt, equal] at present
      have before : G.snapshot.E e = true := by
        simpa [ElementaryTaskSpace.apply, edgeDeletionTask, deleteRecordedEdge, updateAt, edited] using present
      simpa [CausalGraphSubstrate.activeOccurrence, creationTimestamp, ElementaryTaskSpace.apply,
        edgeDeletionTask, deleteRecordedEdge, updateAt, edited] using active ⟨e, before⟩
  · rcases task with ⟨⟨u, v⟩ | ⟨u, v⟩, legal⟩
    · simp only [ElementaryTaskSpace.apply, edgeAdditionTask, List.map_append, List.map_cons, List.map_nil]
      refine List.nodup_append.2 ⟨unique, by simp, ?_⟩
      intro p member q new equal
      obtain ⟨ω, inLedger, rfl⟩ := List.mem_map.1 member
      obtain rfl := List.mem_singleton.1 new
      have sameBirth := congrArg Prod.snd equal
      have earlier := past ω inLedger
      change ω.birth = G.tick + 1 at sameBirth
      rw [sameBirth] at earlier
      exact Nat.not_succ_le_self _ earlier
    · exact unique
  · rcases task with ⟨⟨u, v⟩ | ⟨u, v⟩, legal⟩ <;> intro ω member
    · change ω ∈ G.ledger ++ [_] at member
      rcases List.mem_append.1 member with old | new
      · exact Nat.le_trans (past ω old) (Nat.le_succ _)
      · obtain rfl := List.mem_singleton.1 new
        exact Nat.le_refl _
    · exact Nat.le_trans (past ω member) (Nat.le_succ _)
  · rcases task with ⟨⟨u, v⟩ | ⟨u, v⟩, legal⟩ <;> intro ω member zero
    · change ω ∈ G.ledger ++ [_] at member
      rcases List.mem_append.1 member with old | new
      · exact initial ω old zero
      · obtain rfl := List.mem_singleton.1 new
        exact False.elim (Nat.succ_ne_zero _ zero)
    · exact initial ω member zero

theorem VacuumRun.legal_adjacency_trace {N : Nat} {G H : CausalGraphSubstrate N} (run : VacuumRun G H) :
    LegalVacuumSequence G.snapshot.E run.tasks := by
  induction run with
  | nil => trivial
  | step task rest ih =>
    exact ⟨task.property, task_adjacency task ▸ ih⟩

theorem VacuumRun.final_valid_and_ledger_extension {N : Nat} {G H : CausalGraphSubstrate N}
    (run : VacuumRun G H) (valid : G.Valid) : H.Valid ∧ ∃ added, H.ledger = G.ledger ++ added := by
  induction run with
  | nil => exact ⟨valid, [], (List.append_nil _).symm⟩
  | step task rest ih =>
    obtain ⟨finalValid, added, extension⟩ := ih (task.apply_valid valid)
    refine ⟨finalValid, ?_⟩
    rcases task with ⟨⟨u, v⟩ | ⟨u, v⟩, legal⟩
    · exact ⟨_ :: added, extension.trans (List.append_assoc _ _ _)⟩
    · exact ⟨added, extension⟩

/-- §1.5.4 Every legal finite composition preserves incidence and causal adjacency,
    retains its input ledger, and admits rollback of the active adjacency and heights. -/
theorem vacuum_repertoire {N : Nat} {G H : CausalGraphSubstrate N} (run : VacuumRun G H)
    (valid : G.Valid) :
    (∀ S ∈ vacuumTrace G.snapshot.E run.tasks,
      ambientVertices S = ambientVertices G.snapshot.E ∧ (ambientVertices S).length = N ∧
      (∀ x, V_act S x ↔ ∃ y, S (y, x) = true ∨ S (x, y) = true) ∧ CausalAdjacency S) ∧
    (H.Valid ∧ ∃ added, H.ledger = G.ledger ++ added) ∧
    run.rollbackLog.foldr RecordedUndo.apply H.snapshot = G.snapshot := by
  refine ⟨?_, run.final_valid_and_ledger_extension valid, ?_⟩
  · intro S member
    obtain ⟨same, count, incidence⟩ := ambient_vertex_set_invariant G.snapshot.E run.tasks S member
    exact ⟨same, count, incidence,
      vacuum_trace_preserves_causality G.snapshot.E run.tasks valid.1 run.legal_adjacency_trace S member⟩
  · induction run with
    | nil => rfl
    | step task rest ih =>
      change task.recordUndo.apply (rest.rollbackLog.foldr RecordedUndo.apply _) = _
      rw [ih (task.apply_valid valid)]
      exact undo_elementary_task valid.2.1 task

end QBD.Ch01

#print axioms QBD.Ch01.ElementaryTaskSpace.apply_valid
#print axioms QBD.Ch01.VacuumRun.final_valid_and_ledger_extension
#print axioms QBD.Ch01.vacuum_repertoire
