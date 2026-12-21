module

public import QBDMathlib.Ch16.SectorRecoveryDefs

@[expose] public section

namespace QBDMathlib.Ch16.Cut
open QBDMathlib.Core.Matrix
open Matrix
open scoped Kronecker ComplexOrder
noncomputable section

variable {S A B : Type*} [Fintype S] [Fintype A] [Fintype B] (c : Code S A B)

theorem compress_retained (ρ : Op (Logical c)) (s : S) :
    compress c (retained c ρ) s = marginal c ρ s ⊗ₘ ancilla c s := by
  classical
  rw [compress, block_reduction, Matrix.mul_sum, Matrix.sum_mul, Finset.sum_eq_single s]
  · simp only [← Matrix.mul_assoc, c.left, Matrix.one_mul]
    rw [Matrix.mul_assoc, c.left, Matrix.mul_one]
  · intro t _ h
    simp [← Matrix.mul_assoc, c.leftOrth s t (Ne.symm h)]
  · simp

variable {F : Type*} [Fintype F] [DecidableEq F]
/-- Keep f,g independent. This includes off-diagonal reference coherences. -/
theorem reference_reduction (ρ : Op (F × Logical c)) (f g : F) (a b : A) :
    (∑ z, (((1 : Op F) ⊗ₘ encoder c) * ρ * ((1 : Op F) ⊗ₘ encoder c)ᴴ)
      (f,a,z) (g,b,z)) =
    (∑ s, c.W s * (marginal c (ρ.submatrix (Prod.mk f) (Prod.mk g)) s ⊗ₘ ancilla c s)
      * (c.W s)ᴴ) a b := by
  rw [← block_reduction]
  simp [retained, partialTrace, Matrix.mul_apply, Fintype.sum_prod_type, Matrix.one_apply,
    kroneckerMap_apply, ite_mul]
  apply Finset.sum_congr rfl
  intro z _
  rw [Finset.sum_eq_single g]
  · simp
  · intro x _ hx
    simp [Ne.symm hx]
  · simp

end
end QBDMathlib.Ch16.Cut
