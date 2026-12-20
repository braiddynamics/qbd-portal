module

public import QBD.Ch01.T1_5_4_VacuumRepertoire
public import QBD.Ch01.Defs

@[expose] public section

namespace QBD.Ch01

universe u

-- A cumulative ledger extends by appending the fresh records at each tick.
structure OccurrenceLedger (Ω : Type u) where
  occurrences : Nat → List Ω
  increments : Nat → List Ω
  nodup : ∀ t, (occurrences t).Nodup
  append_tick : ∀ t, occurrences (t + 1) = occurrences t ++ increments t

-- A fixed-vertex edit history with one retained record per insertion.
structure TemporalEditHistory (Ω : Type u) (N : Nat) where
  ledger : OccurrenceLedger Ω
  adjacency : Nat → LoopFreeAdjacency N
  asymmetric : ∀ t, AsymmetricAdjacency (adjacency t)
  insertions : Nat → Nat
  deletions : Nat → Nat
  records_per_insertion : ∀ t, insertions t = (ledger.increments t).length
  balance : ∀ t, edgeCount (adjacency (t + 1)) + deletions t = edgeCount (adjacency t) + insertions t

-- Sum a tick quantity over a finite window given its start and length.
def tickWindowSumFrom (f : Nat → Nat) (a : Nat) : Nat → Nat
  | 0 => 0
  | n + 1 => tickWindowSumFrom f a n + f (a + n)

-- Sum a tick quantity over the half-open interval `[a, b)`.
def tickWindowSum (f : Nat → Nat) (a b : Nat) : Nat := tickWindowSumFrom f a (b - a)

-- A natural indicator for a tick with at least one event of the specified kind.
def positiveTick (n : Nat) : Nat := if 0 < n then 1 else 0

-- Count ticks with an insertion or a deletion, counting a tick with both once.
def activeTickCount {Ω : Type u} {N : Nat} (history : TemporalEditHistory Ω N) (a b : Nat) : Nat :=
  tickWindowSum (fun t => positiveTick (history.insertions t + history.deletions t)) a b

-- Appending inserts precisely the disjoint increment at each step.
/-- The appended ledger is duplicate-free, so no occurrence in the new increment is already present. -/
theorem ledger_increment_fresh {Ω : Type u} (ledger : OccurrenceLedger Ω) (t : Nat) :
    (ledger.increments t).Nodup ∧
    ∀ ω, ω ∈ ledger.increments t → ω ∉ ledger.occurrences t := by
  have distinct := ledger.nodup (t + 1)
  rw [ledger.append_tick] at distinct
  obtain ⟨_, incrementDistinct, disjoint⟩ := List.nodup_append.1 distinct
  exact ⟨incrementDistinct, fun ω fresh old => disjoint ω old ω fresh rfl⟩

-- Every earlier ledger is included in every later ledger.
/-- Induction across ticks preserves each member of the earlier ledger through the append steps. -/
theorem ledger_monotone {Ω : Type u} (ledger : OccurrenceLedger Ω) {a b : Nat} (ordered : a ≤ b)
    {ω : Ω} (member : ω ∈ ledger.occurrences a) : ω ∈ ledger.occurrences b := by
  have retain : ∀ n, ω ∈ ledger.occurrences (a + n) := by
    intro n
    induction n with
    | zero => exact member
    | succ n ih =>
      change ω ∈ ledger.occurrences (a + n + 1)
      rw [ledger.append_tick]
      exact List.mem_append_left _ ih
  rw [← Nat.add_sub_of_le ordered]
  exact retain (b - a)

-- Increments at different ticks are disjoint.
/-- An occurrence added earlier is already present when the later fresh increment is appended. -/
theorem ledger_increments_disjoint {Ω : Type u} (ledger : OccurrenceLedger Ω) {s t : Nat}
    (ordered : s < t) {ω : Ω} (member : ω ∈ ledger.increments s) : ω ∉ ledger.increments t := by
  have recorded : ω ∈ ledger.occurrences (s + 1) := by
    rw [ledger.append_tick]
    exact List.mem_append_right _ member
  exact fun later => (ledger_increment_fresh ledger t).2 ω later (ledger_monotone ledger ordered recorded)

-- Pointwise comparison of tick quantities gives comparison of their interval totals.
/-- At each induction step, add the inequality for the newly included tick. -/
private theorem tickWindowSum_mono {f g : Nat → Nat} (pointwise : ∀ t, f t ≤ g t) (a b : Nat) :
    tickWindowSum f a b ≤ tickWindowSum g a b := by
  unfold tickWindowSum
  induction b - a with
  | zero => exact Nat.le_refl _
  | succ n ih => exact Nat.add_le_add ih (pointwise (a + n))

-- A tick sum distributes over addition of tick quantities.
/-- The sum of total insertions and total deletions counts the two edit kinds across the window. -/
private theorem tickWindowSum_add (f g : Nat → Nat) (a b : Nat) :
    tickWindowSum (fun t => f t + g t) a b = tickWindowSum f a b + tickWindowSum g a b := by
  unfold tickWindowSum
  induction b - a with
  | zero => rfl
  | succ n ih =>
    simp only [tickWindowSumFrom, ih]
    omega

-- The indicator for an active tick is bounded by its number of events.
/-- A positive natural is at least one, and the indicator is zero otherwise. -/
private theorem positiveTick_le (n : Nat) : positiveTick n ≤ n := by
  unfold positiveTick
  split <;> omega

-- The ledger size grows by the sum of the sizes of the increments.
/-- Induction sums the lengths of the disjoint appends over any ordered finite window. -/
theorem occurrence_growth {Ω : Type u} (ledger : OccurrenceLedger Ω) {a b : Nat} (ordered : a ≤ b) :
    (ledger.occurrences b).length = (ledger.occurrences a).length +
      tickWindowSum (fun t => (ledger.increments t).length) a b := by
  have growth : ∀ n, (ledger.occurrences (a + n)).length = (ledger.occurrences a).length +
      tickWindowSumFrom (fun t => (ledger.increments t).length) a n := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih =>
      change (ledger.occurrences (a + n + 1)).length = _
      rw [ledger.append_tick, List.length_append, ih, tickWindowSumFrom, Nat.add_assoc]
  calc
    (ledger.occurrences b).length = (ledger.occurrences (a + (b - a))).length := by
      rw [Nat.add_sub_of_le ordered]
    _ = _ := growth (b - a)

-- At least one new record at each counted tick gives at least that much growth.
/-- The sum of the positive-increment indicators is bounded by the total size of the increments. -/
theorem occurrence_growth_lower_bound {Ω : Type u} (ledger : OccurrenceLedger Ω) {a b K : Nat}
    (ordered : a ≤ b)
    (counted : K ≤ tickWindowSum (fun t => positiveTick (ledger.increments t).length) a b) :
    K ≤ (ledger.occurrences b).length - (ledger.occurrences a).length := by
  rw [occurrence_growth ledger ordered, Nat.add_sub_cancel_left]
  exact Nat.le_trans counted (tickWindowSum_mono (fun t => positiveTick_le (ledger.increments t).length) a b)

-- Total insertions equal the increase in the cumulative ledger size.
/-- One recorded occurrence per insertion identifies the insertion sum with occurrence growth. -/
theorem insertion_total_eq_growth {Ω : Type u} {N : Nat} (history : TemporalEditHistory Ω N)
    {a b : Nat} (ordered : a ≤ b) :
    tickWindowSum history.insertions a b =
      (history.ledger.occurrences b).length - (history.ledger.occurrences a).length := by
  rw [occurrence_growth history.ledger ordered, Nat.add_sub_cancel_left]
  have counts : history.insertions = fun t => (history.ledger.increments t).length :=
    funext history.records_per_insertion
  rw [counts]

-- The per-tick edge-count balance telescopes over the window.
/-- Add the next edit balance to the induction hypothesis and cancel the intermediate edge count. -/
theorem edge_count_telescopes {Ω : Type u} {N : Nat} (history : TemporalEditHistory Ω N)
    {a b : Nat} (ordered : a ≤ b) :
    edgeCount (history.adjacency b) + tickWindowSum history.deletions a b =
      edgeCount (history.adjacency a) + tickWindowSum history.insertions a b := by
  have telescope : ∀ n,
      edgeCount (history.adjacency (a + n)) + tickWindowSumFrom history.deletions a n =
      edgeCount (history.adjacency a) + tickWindowSumFrom history.insertions a n := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih =>
      have step := history.balance (a + n)
      change edgeCount (history.adjacency (a + n + 1)) + tickWindowSumFrom history.deletions a (n + 1) = _
      simp only [tickWindowSumFrom]
      omega
  have total := telescope (b - a)
  rwa [Nat.add_sub_of_le ordered] at total

-- Active ticks are bounded by the total number of edits.
/-- Counting at most one per tick is bounded by counting all insertions and deletions. -/
theorem active_ticks_le_edits {Ω : Type u} {N : Nat} (history : TemporalEditHistory Ω N) (a b : Nat) :
    activeTickCount history a b ≤ tickWindowSum history.insertions a b + tickWindowSum history.deletions a b := by
  rw [← tickWindowSum_add]
  exact tickWindowSum_mono (fun t => positiveTick_le (history.insertions t + history.deletions t)) a b

-- The active-tick bound retains the final edge count before weakening to ledger growth.
/-- Balance removes total deletions, leaving the start count and twice the number of insertions. -/
theorem active_tick_bound {Ω : Type u} {N : Nat} (history : TemporalEditHistory Ω N)
    {a b : Nat} (ordered : a ≤ b) :
    (activeTickCount history a b + edgeCount (history.adjacency b) ≤
      edgeCount (history.adjacency a) + 2 * tickWindowSum history.insertions a b) ∧
    (activeTickCount history a b ≤ edgeCount (history.adjacency a) +
      2 * ((history.ledger.occurrences b).length - (history.ledger.occurrences a).length)) := by
  have edits := active_ticks_le_edits history a b
  have balance := edge_count_telescopes history ordered
  have growth := insertion_total_eq_growth history ordered
  constructor <;> omega

-- The observation ledger gives a uniform bound on every finite preceding window.
/-- The initial adjacency occupies at most one direction per pair, and growth is at most
    the size `B` of the complete observation ledger. -/
theorem observation_active_tick_bound {Ω : Type u} {N : Nat} (history : TemporalEditHistory Ω N)
    {a b B : Nat} (ordered : a ≤ b) (observationSize : (history.ledger.occurrences b).length = B) :
    activeTickCount history a b ≤ N * (N - 1) / 2 + 2 * B := by
  have active := (active_tick_bound history ordered).2
  have edges := (asymmetric_adjacency_edge_bound _ (history.asymmetric a)).2
  omega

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

def applyOptionalEdit {N : Nat} {G : CausalGraphSubstrate N}
    (task : Option (ElementaryTaskSpace G)) : CausalGraphSubstrate N :=
  match task with
  | none => G
  | some edit => edit.apply

/-- The observation index advances on idle steps as well as edits. -/
def SubstrateTrajectory.state {N : Nat} (traj : SubstrateTrajectory N) : LogicalTime → CausalGraphSubstrate N
  | 0 => traj.initial
  | t + 1 => applyOptionalEdit (traj.choose t (traj.state t))

theorem SubstrateTrajectory.state_valid {N : Nat} (traj : SubstrateTrajectory N) (t : Nat) :
    (traj.state t).Valid := by
  induction t with
  | zero => exact traj.initial_valid
  | succ t ih =>
    change (applyOptionalEdit (traj.choose t (traj.state t))).Valid
    cases traj.choose t (traj.state t) with
    | none => exact ih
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
        | none => simp [applyOptionalEdit, editRecords]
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
    change editInsertions (traj.choose t (traj.state t)) = (editRecords (traj.choose t (traj.state t))).length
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

end QBD.Ch01

#print axioms QBD.Ch01.edgeCount_addAdjacency
#print axioms QBD.Ch01.edgeCount_delAdjacency
#print axioms QBD.Ch01.substrate_observation_active_tick_bound
#print axioms QBD.Ch01.SubstrateTrajectory.state_valid
#print axioms QBD.Ch01.SubstrateTrajectory.increment_spec
