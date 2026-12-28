module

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

end QBD.Ch01

#print axioms QBD.Ch01.ledger_increment_fresh
#print axioms QBD.Ch01.ledger_monotone
#print axioms QBD.Ch01.active_tick_bound
#print axioms QBD.Ch01.observation_active_tick_bound
