module

public import QBD.Ch01.T1_3_4_TemporalFinitude
public import QBD.Ch01.T1_4_5_HistoryMonotonicity
public import QBD.Ch01.T1_5_4_VacuumRepertoire

@[expose] public section

namespace QBD.Ch01

/-- Read a Boolean adjacency at its off-diagonal coordinates. -/
def offDiagonalAdjacency {N : Nat} (G : FinDiGraph N) : LoopFreeAdjacency N :=
  fun e => G (e.source, e.target)

private theorem edgeCount_update {N : Nat} (G : FinDiGraph N) (u v : Fin N)
    (different : u ≠ v) (value : Bool) :
    edgeCount (offDiagonalAdjacency (updateAt G (u, v) value)) + (G (u, v)).toNat =
      edgeCount (offDiagonalAdjacency G) + value.toNat := by
  let coords := List.ofFn (fun i : Fin (N * (N - 1)) => offDiagonalAt i)
  let edited : OffDiagonal N := ⟨u, v, different.symm⟩
  have distinct : coords.Nodup := by
    apply List.nodup_iff_eq_of_getElem_eq.2
    intro i j hi hj eq
    simp only [coords, List.getElem_ofFn] at eq
    have indices := congrArg offDiagonalIndex eq
    rw [offDiagonal_index_at, offDiagonal_index_at] at indices
    exact congrArg Fin.val indices
  have member : edited ∈ coords :=
    List.mem_ofFn.2 ⟨offDiagonalIndex edited, offDiagonal_at_index edited⟩
  obtain ⟨before, after, split, _⟩ := List.eq_append_cons_of_mem member
  rw [split, List.nodup_append] at distinct
  have unchanged (x : OffDiagonal N) (other : x ≠ edited) :
      offDiagonalAdjacency (updateAt G (u, v) value) x = offDiagonalAdjacency G x := by
    have differentPair : (x.source, x.target) ≠ (u, v) := by
      intro same
      apply other
      cases x
      simp only [Prod.mk.injEq] at same
      obtain ⟨rfl, rfl⟩ := same
      rfl
    simp [offDiagonalAdjacency, updateAt, differentPair]
  have beforeCount : before.countP (offDiagonalAdjacency (updateAt G (u, v) value)) =
      before.countP (offDiagonalAdjacency G) :=
    List.countP_congr fun x hx => by
      rw [unchanged x (fun eq => distinct.2.2 x hx edited (by simp) eq)]
  have afterCount : after.countP (offDiagonalAdjacency (updateAt G (u, v) value)) =
      after.countP (offDiagonalAdjacency G) :=
    List.countP_congr fun x hx => by
      rw [unchanged x (fun eq => (List.nodup_cons.1 distinct.2.1).1 (eq ▸ hx))]
  have indicator (b : Bool) : (if b then (1 : Nat) else 0) = b.toNat := by
    cases b <;> rfl
  have countCons (p : OffDiagonal N → Bool) :
      (edited :: after).countP p = after.countP p + (p edited).toNat := by
    rw [List.countP_cons, indicator]
  have newValue : offDiagonalAdjacency (updateAt G (u, v) value) edited = value := by
    simp [offDiagonalAdjacency, edited, updateAt]
  change (coords.filter _).length + _ = (coords.filter _).length + _
  rw [← List.countP_eq_length_filter, ← List.countP_eq_length_filter, split,
    List.countP_append, List.countP_append, countCons, countCons, beforeCount, afterCount, newValue]
  change before.countP (offDiagonalAdjacency G) +
      (after.countP (offDiagonalAdjacency G) + value.toNat) + (G (u, v)).toNat =
    before.countP (offDiagonalAdjacency G) +
      (after.countP (offDiagonalAdjacency G) + (G (u, v)).toNat) + value.toNat
  omega

theorem edgeCount_addAdjacency {N : Nat} (G : FinDiGraph N) (u v : Fin N)
    (different : u ≠ v) (absent : G (u, v) = false) :
    edgeCount (offDiagonalAdjacency (addAdjacency u v G)) =
      edgeCount (offDiagonalAdjacency G) + 1 := by
  simpa [addAdjacency, absent] using edgeCount_update G u v different true

theorem edgeCount_delAdjacency {N : Nat} (G : FinDiGraph N) (u v : Fin N)
    (different : u ≠ v) (present : G (u, v) = true) :
    edgeCount (offDiagonalAdjacency (delAdjacency u v G)) + 1 =
      edgeCount (offDiagonalAdjacency G) := by
  simpa [delAdjacency, present] using edgeCount_update G u v different false

/-- An initial valid substrate and a policy choosing a legal edit or an idle observation. -/
structure SubstrateTrajectory (N : Nat) where
  initial : CausalGraphSubstrate N
  initial_valid : initial.Valid
  choose : (t : LogicalTime) → (G : CausalGraphSubstrate N) → Option (ElementaryTaskSpace G)

/-- An idle tick advances the global logical clock while leaving snapshot and ledger unchanged. -/
def idleStep {N : Nat} (G : CausalGraphSubstrate N) : CausalGraphSubstrate N :=
  { G with tick := G.tick + 1 }

theorem idleStep_valid {N : Nat} {G : CausalGraphSubstrate N} (valid : G.Valid) :
    (idleStep G).Valid := by
  obtain ⟨causal, normalized, active, unique, past, initial⟩ := valid
  exact ⟨causal, normalized, active, unique,
    fun ω member => Nat.le_trans (past ω member) (Nat.le_succ _), initial⟩

def applyOptionalEdit {N : Nat} {G : CausalGraphSubstrate N}
    (task : Option (ElementaryTaskSpace G)) : CausalGraphSubstrate N :=
  match task with
  | none => idleStep G
  | some edit => edit.apply

/-- The observation index advances on idle steps as well as edits. -/
def SubstrateTrajectory.state {N : Nat} (traj : SubstrateTrajectory N) :
    LogicalTime → CausalGraphSubstrate N
  | 0 => traj.initial
  | t + 1 => applyOptionalEdit (traj.choose t (traj.state t))

/-- Every trajectory step, whether an edit or an idle hold, advances `tick` by one. -/
theorem SubstrateTrajectory.state_tick {N : Nat} (traj : SubstrateTrajectory N) (t : Nat) :
    (traj.state t).tick = traj.initial.tick + t := by
  induction t with
  | zero => simp [SubstrateTrajectory.state]
  | succ t ih =>
    change (applyOptionalEdit (traj.choose t (traj.state t))).tick = _
    cases traj.choose t (traj.state t) with
    | none => simp [applyOptionalEdit, idleStep, ih, Nat.add_assoc]
    | some task =>
      rcases task with ⟨⟨u, v⟩ | ⟨u, v⟩, _⟩ <;>
        simp [applyOptionalEdit, ElementaryTaskSpace.apply, edgeAdditionTask, edgeDeletionTask,
          ih, Nat.add_assoc]

theorem SubstrateTrajectory.state_valid {N : Nat} (traj : SubstrateTrajectory N) (t : Nat) :
    (traj.state t).Valid := by
  induction t with
  | zero => exact traj.initial_valid
  | succ t ih =>
    change (applyOptionalEdit (traj.choose t (traj.state t))).Valid
    cases traj.choose t (traj.state t) with
    | none => exact idleStep_valid ih
    | some task => exact task.apply_valid ih

def editRecords {N : Nat} {G : CausalGraphSubstrate N} :
    Option (ElementaryTaskSpace G) → List (CreationOccurrence N)
  | some ⟨.add u v, _⟩ => [⟨(u, v), G.tick + 1, newCreationHeight G.snapshot u⟩]
  | _ => []

def editInsertions {N : Nat} {G : CausalGraphSubstrate N} :
    Option (ElementaryTaskSpace G) → Nat
  | some ⟨.add _ _, _⟩ => 1
  | _ => 0

def editDeletions {N : Nat} {G : CausalGraphSubstrate N} :
    Option (ElementaryTaskSpace G) → Nat
  | some ⟨.del _ _, _⟩ => 1
  | _ => 0

theorem nodup_of_key_nodup {α β : Type} (key : α → β) {xs : List α}
    (unique : (xs.map key).Nodup) : xs.Nodup := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    obtain ⟨fresh, rest⟩ := List.nodup_cons.1 unique
    exact List.nodup_cons.2 ⟨fun member => fresh (List.mem_map_of_mem member), ih rest⟩

/-- Extract the active adjacency, edit counts and retained records from the legal run. -/
def SubstrateTrajectory.toTemporalEditHistory {N : Nat} (traj : SubstrateTrajectory N) :
    TemporalEditHistory (CreationOccurrence N) N where
  ledger :=
    { occurrences := fun t => (traj.state t).ledger
      increments := fun t => editRecords (traj.choose t (traj.state t))
      nodup := fun t => nodup_of_key_nodup _ (traj.state_valid t).2.2.2.1
      append_tick := by
        intro t
        change (applyOptionalEdit (traj.choose t (traj.state t))).ledger = _
        cases traj.choose t (traj.state t) with
        | none => simp [applyOptionalEdit, idleStep, editRecords]
        | some task =>
          rcases task with ⟨⟨u, v⟩ | ⟨u, v⟩, legal⟩
          · rfl
          · simp [applyOptionalEdit, ElementaryTaskSpace.apply, edgeDeletionTask, editRecords] }
  adjacency := fun t => offDiagonalAdjacency (traj.state t).snapshot.E
  asymmetric := fun t e => (traj.state_valid t).1.2 e.source e.target
  insertions := fun t => editInsertions (traj.choose t (traj.state t))
  deletions := fun t => editDeletions (traj.choose t (traj.state t))
  records_per_insertion := by
    intro t
    change editInsertions (traj.choose t (traj.state t)) =
      (editRecords (traj.choose t (traj.state t))).length
    cases traj.choose t (traj.state t) with
    | none => rfl
    | some task =>
      rcases task with ⟨⟨u, v⟩ | ⟨u, v⟩, legal⟩ <;> rfl
  balance := by
    intro t
    change edgeCount (offDiagonalAdjacency
      (applyOptionalEdit (traj.choose t (traj.state t))).snapshot.E) + _ = _
    cases traj.choose t (traj.state t) with
    | none => rfl
    | some task =>
      rcases task with ⟨⟨u, v⟩ | ⟨u, v⟩, legal⟩
      · exact edgeCount_addAdjacency _ u v legal.1 legal.2.1
      · exact edgeCount_delAdjacency _ u v legal.1 legal.2

/-- Every increment is the record of an actual insertion at this observation. -/
theorem SubstrateTrajectory.increment_spec {N : Nat} (traj : SubstrateTrajectory N)
    {t : Nat} {ω : CreationOccurrence N}
    (member : ω ∈ traj.toTemporalEditHistory.ledger.increments t) :
    ω.birth = (traj.state t).tick + 1 ∧
      ω.height = newCreationHeight (traj.state t).snapshot ω.edge.1 := by
  change ω ∈ editRecords (traj.choose t (traj.state t)) at member
  cases chosen : traj.choose t (traj.state t) with
  | none => simp [chosen, editRecords] at member
  | some task =>
    rcases task with ⟨⟨u, v⟩ | ⟨u, v⟩, legal⟩
    · obtain rfl := List.mem_singleton.1 (by simpa [chosen, editRecords] using member)
      exact ⟨rfl, rfl⟩
    · simp [chosen, editRecords] at member

theorem substrate_observation_active_tick_bound {N : Nat} (traj : SubstrateTrajectory N)
    {a b B : Nat} (ordered : a ≤ b) (observationSize : (traj.state b).ledger.length = B) :
    activeTickCount traj.toTemporalEditHistory a b ≤ N * (N - 1) / 2 + 2 * B :=
  observation_active_tick_bound traj.toTemporalEditHistory ordered observationSize

/-- Capacity, recurrence and duration bounds for a concrete legal substrate trajectory. -/
structure TemporalFinitudeComplete {N : Nat} (traj : SubstrateTrajectory N) (M : Nat) : Prop where
  substrate_capacity : ∀ Δ a b T : Nat,
    (∀ t, t < T → ∀ w, d_in (traj.state t).snapshot.E w ≤ Δ ∧
      d_out (traj.state t).snapshot.E w ≤ Δ) →
    (∀ t, t < T → N ≤ a + b * t) →
    tickSum (fun t => candidateChordCount (traj.state t).snapshot.E +
      2 * directedTriangleCount (traj.state t).snapshot.E) T ≤
      3 * Δ ^ 2 * (a * T + b * T * (T - 1) / 2)
  active_ticks : ∀ {a b B : Nat}, a ≤ b → (traj.state b).ledger.length = B →
    activeTickCount traj.toTemporalEditHistory a b ≤ N * (N - 1) / 2 + 2 * B
  recurrence : ∀ observe : Fin (3 ^ (N * (N - 1) / 2) + 1) → Nat,
    ∃ i j, i < j ∧ traj.toTemporalEditHistory.adjacency (observe i) =
      traj.toTemporalEditHistory.adjacency (observe j)
  supertask : ∀ {A B τ : Nat}, A ≤ B → 0 < τ →
    OrderedStepIntervals A B τ ((B - A) / τ + 1) → False
  histories : TemporalFinitude M

theorem temporal_finitude_complete {N : Nat} (traj : SubstrateTrajectory N) (M : Nat) :
    TemporalFinitudeComplete traj M where
  substrate_capacity := graph_trial_exponent_horizon_bound (fun _ => N)
    (fun t => (traj.state t).snapshot.E)
  active_ticks := substrate_observation_active_tick_bound traj
  recurrence := fun observe => finite_state_recurrence N
    (fun k => traj.toTemporalEditHistory.adjacency (observe k))
    (fun k => traj.toTemporalEditHistory.asymmetric (observe k))
  supertask := supertask_impossibility
  histories := temporal_finitude M

/-- The dependent was inserted before the observation, and the predecessor was active
    and incoming to its source immediately before that insertion. -/
def SubstrateDep {N : Nat} (traj : SubstrateTrajectory N) (observation : Nat)
    (ω η : CreationOccurrence N) : Prop :=
  ∃ t, t < observation ∧ η ∈ traj.toTemporalEditHistory.ledger.increments t ∧
    ∃ e : CausalRelation (traj.state t),
      e.val.2 = η.edge.1 ∧ (traj.state t).activeOccurrence e = ω

/-- Occurrences retained at a given observation, including deleted occurrences. -/
abbrev SubstrateTrajectory.LedgerAt {N : Nat} (traj : SubstrateTrajectory N) (observation : Nat) :=
  {ω : CreationOccurrence N // ω ∈ (traj.state observation).ledger}

theorem substrate_causal_birth_rules {N : Nat} (traj : SubstrateTrajectory N) (observation : Nat) :
    CausalBirthRules (fun ω : traj.LedgerAt observation => ω.val.birth)
      (fun ω η => SubstrateDep traj observation ω.val η.val) := by
  have earlier (ω η : traj.LedgerAt observation)
      (dependency : SubstrateDep traj observation ω.val η.val) : ω.val.birth < η.val.birth := by
    obtain ⟨t, _, created, e, _, rflEq⟩ := dependency
    have listed := (traj.state_valid t).2.2.1 e
    have past := (traj.state_valid t).2.2.2.2.1 _ listed
    rw [rflEq] at past
    rw [(traj.increment_spec created).1]
    exact Nat.lt_succ_of_le past
  exact ⟨fun η zero ω dependency => Nat.not_lt_zero _ (zero ▸ earlier ω η dependency),
    fun {_ _} dependency => earlier _ _ dependency⟩

private theorem positive_birth_has_increment {N : Nat} (traj : SubstrateTrajectory N)
    (fromZero : traj.initial.tick = 0) {ω : CreationOccurrence N} (positive : 0 < ω.birth)
    {observation : Nat} (member : ω ∈ (traj.state observation).ledger) :
    ∃ t, t < observation ∧ ω ∈ traj.toTemporalEditHistory.ledger.increments t := by
  let ledger := traj.toTemporalEditHistory.ledger
  change ω ∈ ledger.occurrences observation at member
  induction observation with
  | zero =>
    have past : ω.birth ≤ traj.initial.tick := traj.initial_valid.2.2.2.2.1 _ member
    rw [fromZero] at past
    exact False.elim (Nat.not_lt_zero _ (Nat.lt_of_lt_of_le positive past))
  | succ observation ih =>
    rw [ledger.append_tick] at member
    rcases List.mem_append.1 member with old | new
    · obtain ⟨t, earlier, increment⟩ := ih old
      exact ⟨t, Nat.lt_trans earlier (Nat.lt_succ_self _), increment⟩
    · exact ⟨observation, Nat.lt_succ_self _, new⟩

/-- A run initialized at tick zero assigns the shifted incoming maximum to each later birth. -/
theorem substrate_source_maximum_height {N : Nat} (traj : SubstrateTrajectory N)
    (fromZero : traj.initial.tick = 0) (observation : Nat) :
    SourceMaximumHeight (fun ω : traj.LedgerAt observation => ω.val.birth)
      (fun ω η => SubstrateDep traj observation ω.val η.val) (fun ω => ω.val.height) := by
  constructor
  · intro η zero
    exact (traj.state_valid observation).2.2.2.2.2 _ η.property zero
  · intro η positive
    obtain ⟨t, beforeObservation, created⟩ :=
      positive_birth_has_increment traj fromZero positive η.property
    let ledger := traj.toTemporalEditHistory.ledger
    let snapshot := (traj.state t).snapshot
    have maximumSpec := snapshot.incomingMaximum_spec η.val.edge.1
    apply (source_max_shifted_iff _ _ _).1
    refine ⟨snapshot.incomingMaximum η.val.edge.1, ⟨?_, ?_⟩, (traj.increment_spec created).2⟩
    · intro ω dependency
      obtain ⟨s, _, alsoCreated, e, incoming, active⟩ := dependency
      have same : s = t := by
        rcases Nat.lt_trichotomy s t with earlier | equal | later
        · exact False.elim (ledger_increments_disjoint ledger earlier alsoCreated created)
        · exact equal
        · exact False.elim (ledger_increments_disjoint ledger later created alsoCreated)
      subst s
      change ω.val.height ≤ snapshot.incomingMaximum η.val.edge.1
      rw [← active]
      obtain ⟨⟨u, v⟩, present⟩ := e
      change v = η.val.edge.1 at incoming
      change snapshot.H (u, v) ≤ snapshot.incomingMaximum η.val.edge.1
      rw [incoming] at present ⊢
      exact maximumSpec.1 u present
    · rcases maximumSpec.2 with zero | ⟨u, present, attained⟩
      · exact Or.inl zero
      · let e : CausalRelation (traj.state t) := ⟨(u, η.val.edge.1), present⟩
        have listed := (traj.state_valid t).2.2.1 e
        let ω : traj.LedgerAt observation :=
          ⟨(traj.state t).activeOccurrence e,
            ledger_monotone ledger (Nat.le_of_lt beforeObservation) listed⟩
        exact Or.inr ⟨ω, ⟨t, beforeObservation, created, e, rfl, rfl⟩, attained⟩

theorem substrate_history_monotonicity {N : Nat} (traj : SubstrateTrajectory N)
    (fromZero : traj.initial.tick = 0) (observation : Nat) :
    HistoryMonotonicity (fun ω : traj.LedgerAt observation => ω.val.birth)
      (fun ω η => SubstrateDep traj observation ω.val η.val) (fun ω => ω.val.height) :=
  monotonicity_of_history (substrate_causal_birth_rules traj observation)
    (substrate_source_maximum_height traj fromZero observation)

end QBD.Ch01

#print axioms QBD.Ch01.SubstrateTrajectory.state_tick
#print axioms QBD.Ch01.SubstrateTrajectory.state_valid
#print axioms QBD.Ch01.substrate_observation_active_tick_bound
#print axioms QBD.Ch01.temporal_finitude_complete
#print axioms QBD.Ch01.substrate_history_monotonicity
