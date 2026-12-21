module

public import QBDMathlib.Ch17.L17_6_3_MarkedCycle
public import QBDMathlib.Ch04.FrozenTickKernel
public import QBD.Ch02.L2_6_7_LeastConstructiveCountermodel

@[expose] public section

namespace QBDMathlib.Ch17.Marked
open Matrix
noncomputable section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch04 QBDMathlib.Ch04

def graph (g : Input) : TimestampedGraph Slot :=
  ⟨fun e => active (.inl g) e.1 e.2, fun _ => 0⟩

def edge (e : Slot) : Edge Slot := (e, e+1)

def triangle : TriangleSite (graph none) :=
  ⟨(0,1,2), by unfold DeletionMode DiGraph.ThreeCycle DiGraph.TwoPath; decide⟩

set_option maxHeartbeats 2000000 in
theorem only_triangle (c : TriangleSite (graph none)) : c = triangle := by
  have h : ∀ x y z : Slot, DeletionMode (graph none) x y z → x < y → x < z →
      (x,y,z) = ((0,1,2) : Slot × Slot × Slot) := by
    unfold DeletionMode DiGraph.ThreeCycle DiGraph.TwoPath
    decide
  exact Subtype.ext (h _ _ _ c.property.1 c.property.2.1 c.property.2.2)

theorem no_addition (a' : AdditionSite (graph none)) : False := by
  have h : ∀ x y z : Slot, (graph none).toDiGraph.TwoPath x y z → (graph none).edges (z,x) := by
    unfold DiGraph.TwoPath
    decide
  exact a'.property.2.2.1 (h _ _ _ a'.property.1.1)

def acceptedQ (μ l : ℝ) := deletionProbability μ l 2

theorem stress_two : deletionStress (graph none) 0 1 2 = 2 := by decide

def selection (j : Input) : FrozenTickOutcome (graph none) := (fun _ => false, fun _ => j)

theorem exhaustive (ξ : FrozenTickOutcome (graph none)) : ξ = selection (ξ.2 triangle) := by
  apply Prod.ext
  · funext x; exact (no_addition x).elim
  · funext x; rw [only_triangle x]; rfl

theorem triangle_row {μ l : ℝ} (hm : 0 ≤ μ) (hl : 0 ≤ l) (j : Input) :
    (frozenTickLaw (graph none) μ l hm hl).weight (selection j) =
      weight (acceptedQ μ l) none (.inl j) := by
  let : IsEmpty (AdditionSite (graph none)) := ⟨no_addition⟩
  let : Unique (TriangleSite (graph none)) := ⟨⟨triangle⟩, only_triangle⟩
  change (∏ x, (frozenAdditionTrial (graph none) μ hm x).weight false) *
    (∏ c, (frozenDeletionTrial (graph none) μ l hl c).weight j) = _
  rw [Fintype.prod_empty, one_mul, Fintype.prod_unique, frozen_deletion_trial_weight]
  change triangleDeletionWeight (weightedDeletion (graph none) μ l 0 1 2) j = _
  rw [weightedDeletion, stress_two]
  cases j <;> simp [weight, triangleDeletionWeight, acceptedQ, a, b]

theorem purge (j : Input) (e : Edge Slot) :
    frozenDeletions (graph none) (selection j) e ↔ ∃ i, j = some i ∧ edge i = e := by
  have coord (i : Slot) : triangleCoordinate triangle.val i = edge i := by fin_cases i <;> rfl
  constructor
  · rintro ⟨c,i,h,p⟩
    rw [only_triangle c, coord] at p
    exact ⟨i,h,p⟩
  · rintro ⟨i,h,p⟩
    exact ⟨triangle,i,h,(coord i).trans p⟩

theorem realized_input (j : Input) :
    realizeFrozenTick (graph none) (selection j) = graph j := by
  have empty (e : Edge Slot) : ¬ retainedAdditions (frozenAdditions (graph none) (selection j)) e :=
    fun h => no_addition h.1.choose
  unfold realizeFrozenTick evolutionOperator
  change TimestampedGraph.mk _ _ = TimestampedGraph.mk _ _
  rw [TimestampedGraph.mk.injEq]
  constructor
  · funext e
    simp only [evolutionEdges, empty, or_false, purge]
    apply Bool.eq_iff_iff.mpr
    rw [decide_eq_true_iff]
    rcases e with ⟨x,y⟩
    simp [graph, active, height, TimestampedGraph.edges, edge]
    grind
  · funext e
    simp only [empty, ↓reduceIte]; split <;> rfl

end
end QBDMathlib.Ch17.Marked
