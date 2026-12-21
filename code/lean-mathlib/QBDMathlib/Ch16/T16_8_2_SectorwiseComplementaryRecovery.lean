module

public import QBDMathlib.Ch16.L16_8_6_Replacement
public import QBDMathlib.Ch16.L16_8_7_MutualCommutants

@[expose] public section

namespace QBDMathlib.Ch16.Cut
open QBDMathlib.Core.Matrix
open Matrix
open scoped Kronecker ComplexOrder
noncomputable section

variable {S A B : Type*} [Fintype S] [Fintype A] [Fintype B] (c : Code S A B)

omit [Fintype S] in
theorem encoder_exchange :
    encoder (exchange c) = (encoder c).submatrix Prod.swap (flipLogical c) := by
  ext ⟨b,a⟩ ⟨s,j,i⟩
  simp [encoder, flipLogical, exchange, amp, mul_right_comm]

theorem exchange_joint (X : Op (Logical c)) :
    encoder (exchange c) * flipOp c X * (encoder (exchange c))ᴴ =
      (encoder c * X * (encoder c)ᴴ).submatrix Prod.swap Prod.swap := by
  rw [encoder_exchange, flipOp, submatrix_mul_equiv, Matrix.conjTranspose_submatrix,
    submatrix_mul_equiv]

theorem density_inhabited (X : Op (Logical c)) (h : X.trace = 1) :
    Nonempty (Logical c) := by
  by_contra! hn
  simp [trace] at h

variable {F : Type*} [Fintype F] [DecidableEq F]
def joint (ρ : Op (F × Logical c)) :=
  ((1 : Op F) ⊗ₘ encoder c) * ρ * ((1 : Op F) ⊗ₘ encoder c)ᴴ

def sideA (ρ : Op (F × Logical c)) : Op (F × A) :=
  fun x y => ∑ b, joint c ρ (x.1,x.2,b) (y.1,y.2,b)
def sideB (ρ : Op (F × Logical c)) : Op (F × B) :=
  fun x y => ∑ a, joint c ρ (x.1,a,x.2) (y.1,a,y.2)

theorem left_slice (ρ : Op (F × Logical c)) (f g : F) :
    (sideA c ρ).submatrix (Prod.mk f) (Prod.mk g) =
      retained c (ρ.submatrix (Prod.mk f) (Prod.mk g)) := by
  rw [block_reduction]
  ext a b
  exact reference_reduction c ρ f g a b

theorem right_slice (ρ : Op (F × Logical c)) (f g : F) :
    (sideB c ρ).submatrix (Prod.mk f) (Prod.mk g) =
      retained (exchange c) (flipOp c (ρ.submatrix (Prod.mk f) (Prod.mk g))) := by
  rw [retained, exchange_joint]
  ext b d
  exact Finset.sum_congr rfl fun a _ => (sandwich_entry (encoder c) ρ f g (a,b) (a,d)).symm

variable [DecidableEq S] [DecidableEq A] [DecidableEq B]

/-- Both maps are fixed before the reference and input are supplied.
Their channel laws are decode_cp and decode_tp. -/
theorem sectorwiseComplementaryRecovery (p : Data c) (q : Data (exchange c))
    (ρ : Op (F × Logical c)) (s : S) (f g : F) :
    ((liftRef (decode c p s) (sideA c ρ)).submatrix (Prod.mk f) (Prod.mk g),
     (liftRef (decode (exchange c) q s) (sideB c ρ)).submatrix (Prod.mk f) (Prod.mk g)) =
    (marginal c (ρ.submatrix (Prod.mk f) (Prod.mk g)) s,
     marginal (exchange c) (flipOp c (ρ.submatrix (Prod.mk f) (Prod.mk g))) s) := by
  change (decode c p s ((sideA c ρ).submatrix (Prod.mk f) (Prod.mk g)),
    decode (exchange c) q s ((sideB c ρ).submatrix (Prod.mk f) (Prod.mk g))) = _
  rw [left_slice, right_slice, decode_image, decode_image]

omit [Fintype S] [DecidableEq S] [DecidableEq A] [DecidableEq B] in
theorem replacement_points (x : Logical c) : Nonempty (Data c × Data (exchange c)) :=
  ⟨⟨⟨x.1,x.2.1⟩,⟨x.1,x.2.2⟩⟩⟩

omit [DecidableEq A] [DecidableEq B] in
theorem restriction_pairing (ρ : Op (Logical c)) (X : ∀ s, Op (L c s)) :
    (observable c X * ρ).trace = ∑ s, (X s * marginal c ρ s).trace := by
  rw [trace, Fintype.sum_sigma]
  apply Finset.sum_congr rfl
  intro s _
  rw [Fintype.sum_prod_type, trace]
  apply Finset.sum_congr rfl
  intro i _
  simp only [diag_apply, obs_row, marginal, Matrix.mul_sum, Matrix.sum_apply]
  rfl

end
end QBDMathlib.Ch16.Cut
