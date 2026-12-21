module

public import QBDMathlib.Ch17.L17_6_7_TriangleRow

@[expose] public section

namespace QBDMathlib.Ch17.Marked
open Matrix
noncomputable section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch04 QBDMathlib.Ch04
set_option maxHeartbeats 2500000

def returnSite (e : Slot) : AdditionSite (graph (some e)) :=
  ⟨(e+1,e+2,e), by
    refine ⟨?_, ?_, ?_, three_vertex_axiom1_acyclic (by decide) ?_⟩
    · unfold GeometricConstructibility DiGraph.TwoPath UniqueTwoPathSupport
      fin_cases e <;> decide
    · fin_cases e <;> decide
    · fin_cases e <;> decide
    · unfold SatisfiesAxiom1 DirectedCausalLink
      fin_cases e <;> decide⟩

theorem only_return (e : Slot) (x : AdditionSite (graph (some e))) : x = returnSite e := by
  have h : ∀ i v w u : Slot, (graph (some i)).toDiGraph.TwoPath v w u →
      (v,w,u) = (i+1,i+2,i) := by
    unfold DiGraph.TwoPath
    decide
  exact Subtype.ext (h e _ _ _ x.property.1.1)

theorem no_triangle (e : Slot) (x : TriangleSite (graph (some e))) : False := by
  have h : ∀ i v w u : Slot, ¬ DeletionMode (graph (some i)) v w u := by
    unfold DeletionMode DiGraph.ThreeCycle DiGraph.TwoPath
    decide
  exact h e _ _ _ x.property.1

def restore (e : Slot) : FrozenTickOutcome (graph (some e)) := (fun _ => true, fun _ => none)

theorem restoration {μ l : ℝ} (hm : 0 ≤ μ) (hl : 0 ≤ l) (e : Slot) :
    (frozenTickLaw (graph (some e)) μ l hm hl).weight (restore e) = 1 := by
  let : IsEmpty (TriangleSite (graph (some e))) := ⟨no_triangle e⟩
  let : Unique (AdditionSite (graph (some e))) := ⟨⟨returnSite e⟩, only_return e⟩
  change (∏ x, (frozenAdditionTrial (graph (some e)) μ hm x).weight true) *
    (∏ c, (frozenDeletionTrial (graph (some e)) μ l hl c).weight none) = _
  rw [Fintype.prod_unique, Fintype.prod_empty, mul_one, frozen_addition_trial_weight]
  have hz : additionStress (graph (some e)) (e+1) (e+2) e = 0 := by fin_cases e <;> decide
  change weightedAddition (graph (some e)) μ (e+1) (e+2) e = 1
  simp [weightedAddition, hz, additionProbability, additionTension]

theorem retained (e : Slot) (p : Edge Slot) :
    retainedAdditions (frozenAdditions (graph (some e)) (restore e)) p ↔ edge e = p := by
  have h (s : Edge Slot) : frozenAdditions (graph (some e)) (restore e) s ↔ edge e = s := by
    constructor
    · rintro ⟨x,_,hx⟩
      rw [only_return e x] at hx
      exact hx
    · exact fun hs => ⟨returnSite e,rfl,hs⟩
  rw [retainedAdditions, h, h]
  refine ⟨And.left, ?_⟩
  rintro rfl
  exact ⟨rfl, by fin_cases e <;> decide⟩

theorem born (e i : Slot) :
    (realizeFrozenTick (graph (some e)) (restore e)).H (edge i) =
      if e = i then 1 else 0 := by
  have he : edge e = edge i ↔ e = i := ⟨fun h => congrArg Prod.fst h, by rintro rfl; rfl⟩
  have ht : newCreationHeight (graph (some e)) i = 1 := by fin_cases e <;> fin_cases i <;> decide
  simp only [realizeFrozenTick, evolutionOperator, retained, he]
  split
  · exact ht
  · split <;> rfl

theorem restored_edges (e : Slot) :
    (realizeFrozenTick (graph (some e)) (restore e)).E = (graph none).E := by
  funext p
  have hd : ¬ frozenDeletions (graph (some e)) (restore e) p := fun h => no_triangle e h.choose
  simp only [realizeFrozenTick, evolutionOperator, evolutionEdges, retained, hd, not_false_eq_true,
    and_true]
  apply Bool.eq_iff_iff.mpr
  rw [decide_eq_true_iff]
  rcases p with ⟨i,j⟩
  simp [graph, active, height, TimestampedGraph.edges, edge]
  grind

theorem accepted_bounds (μ : ℝ) {l : ℝ} (hl : 0 ≤ l) :
    0 < acceptedQ μ l ∧ acceptedQ μ l ≤ 1 :=
  deletion_probability_bounds hl (by norm_num)

theorem restoration_row {μ l : ℝ} (hm : 0 ≤ μ) (hl : 0 ≤ l) (e : Slot) :
    (frozenTickLaw (graph (some e)) μ l hm hl).weight (restore e) =
      weight (acceptedQ μ l) (some e) (.inr e) := by
  simp [restoration, weight]

theorem joint_birth (q : ℝ) (e : Slot) : joint q (some e) (.inr e) = b q := by
  simp [joint, weight]

theorem second_split (q : ℝ) (j : Input) :
    joint q none (.inl j) = a q * (if j = none then a q else b q) := by
  simp [joint, weight]

theorem birth_time (S : CausalGraphSubstrate 3) (e : Slot)
    (ht : S.tick = 1) :
    (evolveSubstrate S (frozenAdditions (graph (some e)) (restore e))
      (frozenDeletions (graph (some e)) (restore e))).activeBirth (edge e) = 2 := by
  simp [evolveSubstrate, retained, ht]

end
end QBDMathlib.Ch17.Marked
