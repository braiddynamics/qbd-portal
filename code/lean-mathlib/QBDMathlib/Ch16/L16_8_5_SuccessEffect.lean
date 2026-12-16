module

public import QBDMathlib.Ch16.L16_8_4_AncillaTrace

@[expose] public section

namespace QBDMathlib.Ch16.Cut
open Matrix
open scoped Kronecker ComplexOrder
noncomputable section

variable {S A B : Type*} [Fintype S] [Fintype A] [Fintype B] (c : Code S A B)

theorem success_effect :
    (∑ s, ∑ k, (success c s k)ᴴ * success c s k) = imageP c := by
  apply Finset.sum_congr rfl
  intro s _
  ext a b
  simp [success, leftRange, Matrix.sum_apply, Matrix.mul_apply, Fintype.sum_prod_type]
  rw [Finset.sum_comm]

theorem image_action (s : S) : imageP c * c.W s = c.W s := by
  classical
  rw [imageP, Matrix.sum_mul, Finset.sum_eq_single s]
  · simp [leftRange, Matrix.mul_assoc, c.left]
  · intro t _ ht
    simp [leftRange, Matrix.mul_assoc, c.leftOrth t s ht]
  · simp

theorem image_idem : imageP c * imageP c = imageP c := by
  conv_lhs => rhs; unfold imageP
  rw [Matrix.mul_sum]
  simp only [leftRange, ← Matrix.mul_assoc, image_action]
  rfl

variable [DecidableEq A]
theorem reject_hermitian : (reject c)ᴴ = reject c := by
  simp [reject, imageP, leftRange, Matrix.conjTranspose_sum]

theorem reject_idem : reject c * reject c = reject c := by
  simp [reject, Matrix.sub_mul, Matrix.mul_sub, image_idem]

theorem reject_retained (ρ : Op (Logical c)) : reject c * retained c ρ = 0 := by
  rw [block_reduction, Matrix.mul_sum]
  apply Finset.sum_eq_zero
  intro s _
  have h : reject c * c.W s = 0 := by simp [reject, Matrix.sub_mul, image_action]
  simp [← Matrix.mul_assoc, h]

end
end QBDMathlib.Ch16.Cut
