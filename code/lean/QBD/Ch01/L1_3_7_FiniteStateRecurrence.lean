module

public import QBD.Ch01.L1_3_6_BackwardAccumulation

@[expose] public section

namespace QBD.Ch01

universe u

/-- More observations than asymmetric loop-free adjacencies force a recurrent adjacency. -/
theorem finite_state_recurrence (N : Nat)
    (observations : Fin (3 ^ (N * (N - 1) / 2) + 1) → LoopFreeAdjacency N)
    (asymmetric : ∀ k, AsymmetricAdjacency (observations k)) :
    ∃ i j, i < j ∧ observations i = observations j := by
  let encode : {adj : LoopFreeAdjacency N // AsymmetricAdjacency adj} → Fin (3 ^ (N * (N - 1) / 2)) :=
    fun adj => asymmetricAdjacencyCode N adj.1
  have encode_inj : ∀ ⦃a b : {adj : LoopFreeAdjacency N // AsymmetricAdjacency adj}⦄,
      encode a = encode b → a = b := by
    intro a b h
    exact Subtype.ext (asymmetricAdjacencyCode_injective a.2 b.2 h)
  obtain ⟨i, j, hij, hEq⟩ := finite_trajectory_recurrence _ encode encode_inj
    (fun k => ⟨observations k, asymmetric k⟩)
  exact ⟨i, j, hij, congrArg Subtype.val hEq⟩

-- A newly recorded occurrence distinguishes even snapshots with equal adjacency.
/-- Equality of the snapshot-ledger pairs would preserve membership in their second components. -/
theorem ledger_separates_recurrent_adjacency {Ω : Type u} {N : Nat} (earlier later : LoopFreeAdjacency N)
    (oldLedger newLedger : List Ω) (ω : Ω) (recorded : ω ∈ newLedger) (fresh : ω ∉ oldLedger) :
    (earlier, oldLedger) ≠ (later, newLedger) := by
  intro equal
  have sameLedger : oldLedger = newLedger := congrArg Prod.snd equal
  exact fresh (sameLedger.symm ▸ recorded)

/-- An insertion anywhere between two observations distinguishes their full snapshot-ledger pairs. -/
theorem intervening_record_separates_observations {Ω : Type u} {N : Nat}
    (history : TemporalEditHistory Ω N) {a t b : Nat} (started : a ≤ t) (finished : t < b)
    {ω : Ω} (fresh : ω ∈ history.ledger.increments t) :
    (history.adjacency a, history.ledger.occurrences a) ≠
      (history.adjacency b, history.ledger.occurrences b) := by
  have added : ω ∈ history.ledger.occurrences (t + 1) := by
    rw [history.ledger.append_tick]
    exact List.mem_append_right _ fresh
  exact ledger_separates_recurrent_adjacency _ _ _ _ ω (ledger_monotone _ finished added)
    (fun old => (ledger_increment_fresh _ t).2 ω fresh (ledger_monotone _ started old))

-- An occurrence in the two-vertex deletion and reinsertion example.
structure ThreeTickOccurrence where
  edge : OffDiagonal 2
  birth : Nat
  height : Nat

-- The ordered edge used for both occurrences in the example.
def threeTickEdge : OffDiagonal 2 := ⟨0, 1, by decide⟩

-- The initial occurrence, with its initial height zero.
def threeTickInitial : ThreeTickOccurrence := ⟨threeTickEdge, 0, 0⟩

-- The fresh occurrence born when the edge is reinserted at tick two.
def threeTickRecreated : ThreeTickOccurrence := ⟨threeTickEdge, 2, 1⟩

-- The active edge is absent at the middle tick and present at both endpoints.
def threeTickAdjacency (tick : Fin 3) : LoopFreeAdjacency 2 := fun edge =>
  if tick.val = 1 then false else decide (edge.source = threeTickEdge.source ∧ edge.target = threeTickEdge.target)

-- The deletion leaves the ledger intact, and the reinsertion appends its occurrence.
def threeTickLedger (tick : Fin 3) : List ThreeTickOccurrence :=
  if tick.val = 2 then [threeTickInitial, threeTickRecreated] else [threeTickInitial]

-- The three-tick example has recurrent adjacency and distinct cumulative ledgers.
/-- Reinsertion restores the active pair at tick two, while the birth tick distinguishes the
    new occurrence and its append distinguishes the endpoint snapshots with their ledgers. -/
theorem three_tick_ledger_example :
    (∀ edge, threeTickAdjacency 0 edge =
      decide (edge.source = threeTickEdge.source ∧ edge.target = threeTickEdge.target)) ∧
    (∀ edge, threeTickAdjacency 1 edge = false) ∧
    threeTickLedger 0 = [threeTickInitial] ∧ threeTickLedger 1 = [threeTickInitial] ∧
    threeTickLedger 2 = [threeTickInitial, threeTickRecreated] ∧ threeTickInitial ≠ threeTickRecreated ∧
    threeTickAdjacency 0 = threeTickAdjacency 2 ∧ threeTickLedger 0 ≠ threeTickLedger 2 ∧
    (threeTickAdjacency 0, threeTickLedger 0) ≠ (threeTickAdjacency 2, threeTickLedger 2) := by
  have different : threeTickInitial ≠ threeTickRecreated := by
    intro equal
    have birth := congrArg ThreeTickOccurrence.birth equal
    cases birth
  have fresh : threeTickRecreated ∉ threeTickLedger 0 := by
    simp [threeTickLedger, Ne.symm different]
  have recorded : threeTickRecreated ∈ threeTickLedger 2 := by simp [threeTickLedger]
  have differentLedger : threeTickLedger 0 ≠ threeTickLedger 2 := by
    intro equal
    exact fresh (equal.symm ▸ recorded)
  exact ⟨fun _ => rfl, fun _ => rfl, rfl, rfl, rfl, different, rfl, differentLedger,
    ledger_separates_recurrent_adjacency _ _ _ _ _ recorded fresh⟩

end QBD.Ch01

#print axioms QBD.Ch01.finite_state_recurrence
#print axioms QBD.Ch01.intervening_record_separates_observations
#print axioms QBD.Ch01.three_tick_ledger_example
