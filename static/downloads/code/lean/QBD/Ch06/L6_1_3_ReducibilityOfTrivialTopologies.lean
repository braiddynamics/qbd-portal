module

public import QBD.Ch06.BraidAlgebra

@[expose] public section

namespace QBD.Ch06

inductive ReidLetter where
  | typeI_restorative | typeII_reducing | typeIII_slide

inductive TaskKind where
  | del | add_then_del

def phi : ReidLetter → TaskKind
  | .typeI_restorative | .typeII_reducing => .del
  | .typeIII_slide => .add_then_del

def reid_to_braid : ReidLetter → BraidWord 3
  | .typeI_restorative => [s1, s1.inverse]
  | .typeII_reducing => [s2, s2.inverse]
  | .typeIII_slide => [s1, s2, s1]

theorem artin_braid_relation : BraidEquiv [s1, s2, s1] [s2, s1, s2] :=
  .braid 0 1 (by decide) []

theorem typeI_is_trivial_braid : BraidEquiv (reid_to_braid .typeI_restorative) [] :=
  .cancel s1 []

theorem typeIII_realizes_braid_relation :
    BraidEquiv (reid_to_braid .typeIII_slide) [s2, s1, s2] :=
  artin_braid_relation

/-- Both the legacy edge-list deletion and legal graph-set deletion remove one entry. -/
theorem erase_length_add_one {V : Type} [DecidableEq V] (edges : List (Edge V))
    (e : Edge V) (present : e ∈ edges) : (edges.erase e).length + 1 = edges.length := by
  have h := List.length_erase_of_mem present
  have hp := List.length_pos_of_mem present
  omega

/-- A present edge can be deleted with strict decrease, also on legacy edge lists. -/
theorem del_decreases_complexity {V : Type} [DecidableEq V] (edges : List (Edge V))
    (e : Edge V) (present : e ∈ edges) : (edges.erase e).length < edges.length := by
  have h := erase_length_add_one edges e present
  omega

private theorem task_balance {V : Type} [DecidableEq V] {G H : TaskGraph V}
    (task : Task G H) :
    (H.edges.length : Int) - (G.edges.length : Int) =
      (task.isAddition.toNat : Int) - ((!task.isAddition).toNat : Int) := by
  cases task with
  | add => simp [Task.isAddition, TaskGraph.add]; omega
  | del e present =>
    have h := erase_length_add_one _ e present
    simp [Task.isAddition, TaskGraph.delete]
    omega

/-- §6.1.3. Exact edge-count balance for any word of certified elementary tasks. -/
theorem certified_edge_balance {V : Type} [DecidableEq V] {G H : TaskGraph V}
    (word : TaskWord G H) :
    (H.edges.length : Int) - (G.edges.length : Int) =
      (word.additions : Int) - (word.deletions : Int) := by
  induction word with
  | nil => simp [TaskWord.additions, TaskWord.deletions]
  | cons task tail ih =>
    have h := task_balance task
    simp only [TaskWord.additions, TaskWord.deletions, Int.natCast_add]
    omega

theorem certified_slide_neutral {V : Type} [DecidableEq V] (G : TaskGraph V)
    (e f : Edge V) (legal : LegalAdd G e) (present : f ∈ (G.add e legal.fresh).edges) :
    ((G.add e legal.fresh).delete f).edges.length = G.edges.length := by
  have h := erase_length_add_one _ f present
  simp [TaskGraph.add, TaskGraph.delete] at *
  omega

def emptyTaskGraph (V : Type) : TaskGraph V := ⟨[], List.nodup_nil⟩

/-- Delete the head edge at each step. Its membership certifies the deletion. -/
def deleteAllEdges {V : Type} [DecidableEq V] (G : TaskGraph V) :
    TaskWord G (emptyTaskGraph V) :=
  match G with
  | ⟨[], _⟩ => .nil _
  | ⟨e :: tail, distinct⟩ => by
    have present : e ∈ (e :: tail) := List.mem_cons_self
    have step := Task.del (G := ⟨e :: tail, distinct⟩) e present
    have deleted : (TaskGraph.mk (e :: tail) distinct).delete e =
        ⟨tail, (List.nodup_cons.mp distinct).2⟩ := by
      simp [TaskGraph.delete]
    exact .cons (deleted ▸ step) (deleteAllEdges ⟨tail, (List.nodup_cons.mp distinct).2⟩)
termination_by G.edges.length

private theorem deleteAllEdges_respects {V : Type} [DecidableEq V] (G : TaskGraph V)
    (allowed : ∀ {A B : TaskGraph V}, Task A B → Prop)
    (allowsDeletion : ∀ {A : TaskGraph V} e (present : e ∈ A.edges), allowed (.del e present)) :
    (deleteAllEdges G).Respects allowed := by
  cases G with
  | mk edges distinct =>
    induction edges with
    | nil => simp [deleteAllEdges, TaskWord.Respects]
    | cons e tail ih =>
      rw [deleteAllEdges]
      simp only [TaskWord.Respects]
      constructor
      · have transport {A B C : TaskGraph V} (eq : B = C) (t : Task A B)
            (ht : allowed t) : allowed (eq ▸ t) := by
          cases eq
          exact ht
        exact transport _ _ (allowsDeletion _ _)
      · exact ih _

/-- In a trivial sector, deletion alone witnesses reducibility to the empty graph. -/
theorem locally_reducible_by_deletion {V I : Type} [DecidableEq V] (G : TaskGraph V)
    (nonempty : G.edges ≠ []) (horizon : ∀ {A B : TaskGraph V}, Task A B → Prop)
    (allowsDeletion : ∀ {A : TaskGraph V} e (present : e ∈ A.edges), horizon (.del e present))
    (invariant : TaskGraph V → I) (trivial : invariant (emptyTaskGraph V) = invariant G)
    (cycles : TaskGraph V → Nat) :
    LocalReducibility horizon invariant (· = emptyTaskGraph V) cycles G :=
  ⟨emptyTaskGraph V, deleteAllEdges G, deleteAllEdges_respects G horizon allowsDeletion,
    .inl (List.length_pos_iff.mpr nonempty), trivial, rfl⟩

/-- For trivial edge-only configurations, each deletion has an endpoint-only
footprint at radius zero and the registered invariant is constant. -/
theorem edge_only_locally_reducible {V : Type} [DecidableEq V] (G : TaskGraph V)
    (nonempty : G.edges ≠ []) (dist : V → V → Nat) (self : ∀ v, dist v v = 0) :
    LocalReducibility
      (fun t => t.HorizonSupported dist 0 (fun v => v = t.edge.1 ∨ v = t.edge.2))
      (fun _ => ()) (· = emptyTaskGraph V) (fun _ => 0) G := by
  apply locally_reducible_by_deletion G nonempty _ _ _ rfl
  intro A e present
  change (e.1 = e.1 ∨ e.1 = e.2) ∧ (e.2 = e.1 ∨ e.2 = e.2) ∧
    ∀ v, (v = e.1 ∨ v = e.2) → dist e.1 v ≤ 0 ∨ dist e.2 v ≤ 0
  refine ⟨.inl rfl, .inr rfl, ?_⟩
  intro v h
  rcases h with rfl | rfl
  · exact .inl (Nat.le_of_eq (self _))
  · exact .inr (Nat.le_of_eq (self _))

theorem cancelling_pair_reduces {n : Nat} (g : Crossing n) :
    BraidEquiv [g, g.inverse] [] := .cancel g []

-- §6.1.3.2 fixture: Type II digon (direct edge plus length-2 path).
def fixtureDigon : TaskGraph (Fin 4) :=
  ⟨[(0, 1), (0, 2), (2, 1)], by decide⟩

/-- Deleting the redundant direct edge strictly reduces the Type II digon. -/
theorem fixtureDigon_del_reduces :
    (0, 1) ∈ fixtureDigon.edges ∧
      (fixtureDigon.delete (0, 1)).edges.length < fixtureDigon.edges.length :=
  ⟨by decide, del_decreases_complexity fixtureDigon.edges (0, 1) (by decide)⟩

-- §6.1.3.2 fixture: Type II double path (two length-2 paths 0→1→3 and 0→2→3).
def fixtureDoublePath : TaskGraph (Fin 4) :=
  ⟨[(0, 1), (1, 3), (0, 2), (2, 3)], by decide⟩

/-- Deleting the first edge of one parallel path strictly reduces the double path. -/
theorem fixtureDoublePath_del_reduces :
    (0, 1) ∈ fixtureDoublePath.edges ∧
      (fixtureDoublePath.delete (0, 1)).edges.length < fixtureDoublePath.edges.length :=
  ⟨by decide, del_decreases_complexity fixtureDoublePath.edges (0, 1) (by decide)⟩

-- §6.1.3.2 fixture: Type III slide base path (0→1→2).
def fixtureSlidePath : TaskGraph (Fin 4) :=
  ⟨[(0, 1), (1, 2)], by decide⟩

/-- Closing the 2-path 0→1→2 with (2, 0) satisfies PUC legality. -/
theorem fixtureSlidePath_legal_add : LegalAdd fixtureSlidePath (2, 0) where
  notLoop := by decide
  fresh := by decide
  noTwoPath := by
    rintro ⟨w, _, _, _, h2w, _⟩
    simp [TaskGraph.toDiGraph, fixtureSlidePath] at h2w

/-- The Type III slide add (2, 0) then delete (0, 1) preserves edge complexity. -/
theorem fixtureSlidePath_slide_neutral :
    ((fixtureSlidePath.add (2, 0) fixtureSlidePath_legal_add.fresh).delete (0, 1)).edges.length =
      fixtureSlidePath.edges.length :=
  certified_slide_neutral fixtureSlidePath (2, 0) (0, 1) fixtureSlidePath_legal_add (by decide)

-- §6.1.3.2 fixture: single edge used to test self-loop rejection.
def fixtureSingleEdge : TaskGraph (Fin 4) :=
  ⟨[(0, 1)], by decide⟩

/-- A self-loop (0, 0) is rejected by `LegalAdd`. -/
theorem fixtureSelfLoop_rejected : ¬ LegalAdd fixtureSingleEdge (0, 0) :=
  fun h => h.notLoop rfl

-- §6.1.3.2 fixture: isolated directed 3-cycle (0→1→2→0).
def fixtureThreeCycle : TaskGraph (Fin 4) :=
  ⟨[(0, 1), (1, 2), (2, 0)], by decide⟩

/-- Deleting any edge of the isolated 3-cycle is legal and strictly reduces complexity. -/
theorem fixtureThreeCycle_del_reduces (e : Edge (Fin 4)) (he : e ∈ fixtureThreeCycle.edges) :
    (fixtureThreeCycle.delete e).edges.length < fixtureThreeCycle.edges.length :=
  del_decreases_complexity fixtureThreeCycle.edges e he

/-- Analytic Bernoulli survival bound: after 40 steps at Q_del = 1/2, survival is below 10^(-12). -/
theorem three_cycle_survival_bound_40 : 10 ^ 12 < 2 ^ 40 := by
  have h1 : 10 ^ 3 < 2 ^ 10 := by decide
  have h2 : (10 ^ 3) ^ 2 < (2 ^ 10) ^ 2 := by
    change 10 ^ 3 * 10 ^ 3 < 2 ^ 10 * 2 ^ 10
    exact Nat.mul_lt_mul_of_lt_of_lt h1 h1
  have h4 : ((10 ^ 3) ^ 2) ^ 2 < ((2 ^ 10) ^ 2) ^ 2 := by
    change (10 ^ 3) ^ 2 * (10 ^ 3) ^ 2 < (2 ^ 10) ^ 2 * (2 ^ 10) ^ 2
    exact Nat.mul_lt_mul_of_lt_of_lt h2 h2
  calc
    10 ^ 12 = ((10 ^ 3) ^ 2) ^ 2 := by simp
    _ < ((2 ^ 10) ^ 2) ^ 2 := h4
    _ = 2 ^ 40 := by simp

end QBD.Ch06

#print axioms QBD.Ch06.edge_only_locally_reducible
#print axioms QBD.Ch06.del_decreases_complexity
#print axioms QBD.Ch06.certified_edge_balance
#print axioms QBD.Ch06.locally_reducible_by_deletion
#print axioms QBD.Ch06.cancelling_pair_reduces
#print axioms QBD.Ch06.three_cycle_survival_bound_40
