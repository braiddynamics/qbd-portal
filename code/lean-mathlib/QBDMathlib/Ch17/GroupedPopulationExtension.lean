module

public import QBDMathlib.Ch17.T17_3_2_GroupedPopulationClosure

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix
noncomputable section

variable {G B : Type*} [Fintype G] [Fintype B] [DecidableEq G] [DecidableEq B]

/- Complete the grouped kernel by self-loops on unused labels. -/
omit [DecidableEq G] in
theorem group_factor_total {P : Table G G} {g : G → B}
    (hr : EqualGroupRows P g) :
    ∃ Q : Table B B, Matrix.of P.p * aggregation g = aggregation g * Matrix.of Q.p := by
  classical
  let row : B → B → ℝ := fun b =>
    if h : ∃ i, g i = b then groupRow P g (Classical.choose h)
    else fun a => if b = a then 1 else 0
  let Q : Table B B := {
    p := row
    nonneg := by
      intro b a
      unfold row
      split
      · exact Finset.sum_nonneg fun y _ => P.nonneg _ y
      · by_cases e : b = a <;> simp [e]
    row := by
      intro b
      by_cases h : ∃ i, g i = b
      · simp only [row, dite_eq_left h, group_row_normalized]
      · simp [row, h] }
  refine ⟨Q, (group_intertwining P g Q).2 fun i b => ?_⟩
  have h : ∃ j, g j = g i := ⟨i,rfl⟩
  change groupRow P g i b = row (g i) b
  simp only [row, dite_eq_left h]
  exact congrFun (hr i _ (Classical.choose_spec h).symm) b

theorem grouped_population_total (P : Table G G) (g : G → B) :
    GroupPrediction P g ↔ GroupOverlap P g ∧ EqualGroupRows P g := by
  constructor
  · intro hp
    have ha := prediction_agreement hp
    exact ⟨agreement_overlap ha, agreement_rows ha⟩
  · rintro ⟨hs,hr⟩
    obtain ⟨_,he⟩ := group_factor_total hr
    exact prediction_of_factor hs he

theorem grouped_matrix_total (P : Table G G) (g : G → B) :
    GroupPrediction P g ↔ GroupOverlap P g ∧
      ∃ Q : Table B B, Matrix.of P.p * aggregation g = aggregation g * Matrix.of Q.p := by
  constructor
  · intro hp
    obtain ⟨hs, hr⟩ := (grouped_population_total P g).mp hp
    exact ⟨hs, group_factor_total hr⟩
  · exact fun ⟨hs, _, he⟩ => prediction_of_factor hs he

end
end QBDMathlib.Ch17
