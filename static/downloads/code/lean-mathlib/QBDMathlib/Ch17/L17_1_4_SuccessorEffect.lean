module

public import QBDMathlib.Ch17.BranchCompatibilityDefs

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix
open scoped InnerProductSpace ComplexOrder
noncomputable section

variable {G Y D H : Type*} [Fintype Y] [Fintype D] [Fintype H]
  [DecidableEq Y] [DecidableEq D] [DecidableEq H]

theorem effect_block (B : Branches G Y D H) (y : Y) (g' g : G) :
    inputBlock (effect B y) g' g = (B y g')ᴴ * B y g := by
  ext i j
  rw [inputBlock, submatrix_apply, effect, Matrix.mul_apply, Fintype.sum_prod_type]
  simp only [successorProjection, Matrix.mul_diagonal]
  rw [Finset.sum_eq_single y]
  · simp [assembled, Matrix.mul_apply]
  · intro t _ ht
    simp [ht]
  · simp

theorem successor_effect (B : Branches G Y D H) (y : Y) (g : G) :
    inputBlock (effect B y) g g = (B y g)ᴴ * B y g :=
  effect_block B y g g

omit [DecidableEq Y] [Fintype Y] in
theorem branch_born (B : Branches G Y D H) (g : G) (y : Y) (ψ : EuclideanSpace ℂ D) :
    ⟪((B y g)ᴴ * B y g).toEuclideanLin ψ, ψ⟫_ℂ = (probability B g y ψ : ℂ) := by
  have he : ((B y g)ᴴ * B y g).toEuclideanLin =
      (B y g)ᴴ.toEuclideanLin ∘ₗ (B y g).toEuclideanLin :=
    Matrix.toLpLin_mul 2 2 2 _ _
  rw [he, LinearMap.comp_apply, Matrix.toEuclideanLin_conjTranspose_eq_adjoint,
    LinearMap.adjoint_inner_left, inner_self_eq_norm_sq_to_K, probability, Complex.ofReal_pow]
  rfl

theorem effect_probability (B : Branches G Y D H) (g : G) (y : Y)
    (ψ : EuclideanSpace ℂ D) :
    ⟪(inputBlock (effect B y) g g).toEuclideanLin ψ, ψ⟫_ℂ =
      (probability B g y ψ : ℂ) := by
  rw [successor_effect, branch_born]

end
end QBDMathlib.Ch17
