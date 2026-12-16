module

public import QBDMathlib.Ch17.GroupedPopulationDefs

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix
open scoped ComplexOrder
noncomputable section

variable {G B : Type*} [Fintype G] [Fintype B] [DecidableEq G] [DecidableEq B]

omit [Fintype B] in
theorem basis_group_mass (g : G → B) (i : G) (b : B) :
    groupMass g (Matrix.single i i 1) b = if g i = b then 1 else 0 := by
  simp [groupMass, Matrix.single_apply, eq_comm (a := i)]

theorem basis_is_density (i : G) : IsDensity (Matrix.single i i 1) := by
  constructor
  · have he : (Matrix.single i i 1 : Operator G) =
        diagonal (fun j => if i = j then (1 : ℂ) else 0) := by
      ext j k
      by_cases e : j = k
      · subst k
        simp [Matrix.single_apply]
      · simp [diagonal_apply_ne _ e, Matrix.single_apply]
        grind
    rw [he]
    apply PosSemidef.diagonal
    intro j
    by_cases e : i = j <;> simp [e]
  · simp [trace]

omit [Fintype B] in
theorem agreement_rows {P : Table G G} {g : G → B} (h : GroupAgreement P g) :
    EqualGroupRows P g := by
  obtain ⟨Φ, hΦ, _⟩ := realize_measurement (diagonal_measurement P)
  intro i j he
  have hm := h Φ Φ hΦ hΦ _ _ (basis_is_density i) (basis_is_density j)
    (by funext b; rw [basis_group_mass, basis_group_mass, he])
  funext b
  apply Complex.ofReal_injective
  unfold Calibrated at hΦ
  simpa [groupMass, groupRow, hΦ] using congrFun hm b

end
end QBDMathlib.Ch17

