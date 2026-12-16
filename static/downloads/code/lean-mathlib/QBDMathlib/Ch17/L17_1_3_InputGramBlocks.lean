module

public import QBDMathlib.Ch17.BranchCompatibilityDefs

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix
open scoped InnerProductSpace ComplexOrder
noncomputable section

variable {G Y D H : Type*} [Fintype Y] [Fintype D] [Fintype H]

theorem input_gram_blocks (B : Branches G Y D H) (g' g : G) :
    inputBlock ((assembled B)ᴴ * assembled B) g' g = ∑ y, (B y g')ᴴ * B y g := by
  ext i j
  simp only [inputBlock, submatrix_apply, Matrix.sum_apply, Matrix.mul_apply,
    Fintype.sum_prod_type, conjTranspose_apply, assembled]

theorem assembled_isometry_iff [DecidableEq G] [DecidableEq D] (B : Branches G Y D H) :
    (assembled B)ᴴ * assembled B = 1 ↔ GramLaw B := by
  have δ (g' g : G) : inputBlock (1 : Operator (G × D)) g' g =
      if g' = g then 1 else 0 := by
    ext i j
    by_cases h : g' = g <;> simp [inputBlock, Matrix.one_apply, h]
  constructor
  · intro hw g' g
    rw [← input_gram_blocks, hw, δ]
  · intro hb
    ext ⟨g',i⟩ ⟨g,j⟩
    exact congrArg (fun M : Operator D => M i j)
      ((input_gram_blocks B g' g).trans ((hb g' g).trans (δ g' g).symm))

end
end QBDMathlib.Ch17
