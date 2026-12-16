module

public import QBDMathlib.Ch17.L17_3_3_GroupCancellation

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix
open scoped ComplexOrder
noncomputable section

variable {G B : Type*} [Fintype G] [Fintype B] [DecidableEq G] [DecidableEq B]

omit [DecidableEq G] in
theorem group_row_normalized (P : Table G G) (g : G → B) (i : G) :
    ∑ b, groupRow P g i b = 1 := by
  simp only [groupRow, Finset.sum_filter]
  rw [Finset.sum_comm]
  simp [P.row]

omit [DecidableEq G] in
theorem group_intertwining (P : Table G G) (g : G → B) (Q : Table B B) :
    Matrix.of P.p * aggregation g = aggregation g * Matrix.of Q.p ↔
      ∀ i b, groupRow P g i b = Q.p (g i) b := by
  rw [← Matrix.ext_iff]
  simp [Matrix.mul_apply, aggregation, groupRow, Finset.sum_filter]

omit [DecidableEq G] in
theorem group_factor {P : Table G G} {g : G → B} (hg : Function.Surjective g)
    (hr : EqualGroupRows P g) :
    ∃ Q : Table B B, Matrix.of P.p * aggregation g = aggregation g * Matrix.of Q.p := by
  choose r h using hg
  let Q : Table B B := {
    p := fun a => groupRow P g (r a)
    nonneg := fun _ _ => Finset.sum_nonneg fun y _ => P.nonneg _ y
    row := fun _ => group_row_normalized P g _ }
  exact ⟨Q, (group_intertwining P g Q).2 fun i b =>
    congrFun (hr i (r (g i)) (h _).symm) b⟩

theorem grouped_pullback {P : Table G G} {g : G → B} {Q : Table B B}
    (hs : GroupOverlap P g)
    (he : Matrix.of P.p * aggregation g = aggregation g * Matrix.of Q.p)
    {Φ : Channel G G} (h : Calibrated P Φ) (ρ : Operator G) :
    groupMass g (Φ.map ρ) = groupMass g ρ ᵥ* groupKernel Q := by
  funext b
  rw [forced_group_mass h hs]
  simp only [(group_intertwining P g Q).1 he, vecMul, dotProduct, groupKernel,
    Matrix.of_apply, groupMass, Finset.sum_filter, Finset.sum_mul]
  conv_rhs => rw [Finset.sum_comm]
  simp

end
end QBDMathlib.Ch17

