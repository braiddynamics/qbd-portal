module
public import QBDMathlib.Ch17.DecodedErrorDefs

@[expose] public section
noncomputable section
namespace QBDMathlib.Ch17.Decoded
open Matrix
open scoped ComplexOrder MatrixOrder

variable {H K L : Type} [Fintype H] [Fintype K] [Fintype L]
  [DecidableEq H] [DecidableEq K] [DecidableEq L]

lemma intertwine (V : Matrix H L ℂ) (iso : Vᴴ * V = 1) (X : Op H)
    (bound : (1-Xᴴ*X).PosSemidef) (U : Op L) (u : Uᴴ * U = 1)
    (eq : Vᴴ * X * V = U) : X * V = V * U := by
  have adj := congrArg Matrix.conjTranspose eq
  simp only [conjTranspose_mul, conjTranspose_conjTranspose, ← Matrix.mul_assoc] at adj
  have z : (X*V - V*U)ᴴ * (X*V - V*U) = -(Vᴴ * (1-Xᴴ*X) * V) := by
    rw [conjTranspose_sub, conjTranspose_mul, conjTranspose_mul, Matrix.sub_mul,
      Matrix.mul_sub, Matrix.mul_sub,
      ← Matrix.mul_assoc (Vᴴ * Xᴴ) V U, adj, u,
      Matrix.mul_assoc Uᴴ Vᴴ, ← Matrix.mul_assoc Vᴴ X V, eq, u,
      Matrix.mul_assoc Uᴴ Vᴴ, ← Matrix.mul_assoc Vᴴ V U, iso, one_mul, u]
    simp only [Matrix.mul_sub, Matrix.sub_mul, Matrix.one_mul, iso, Matrix.mul_assoc]
    abel
  apply sub_eq_zero.mp
  apply trace_conjTranspose_mul_self_eq_zero_iff.mp
  apply le_antisymm
  · rw [z, trace_neg]
    exact neg_nonpos.mpr (bound.conjTranspose_mul_mul_same V).trace_nonneg
  · exact (posSemidef_conjTranspose_mul_self _).trace_nonneg

theorem rigidity (V : Matrix H L ℂ) (iso : Vᴴ * V = 1) (X : Op H)
    (b : (1-Xᴴ*X).PosSemidef) (c : (1-X*Xᴴ).PosSemidef)
    (U : Op L) (u : U ∈ unitary (Op L)) (eq : Vᴴ * X * V = U) :
    X * (V * Vᴴ) = (V * Vᴴ) * X := by
  have a := intertwine V iso X b U u.1 eq
  have adj := congrArg Matrix.conjTranspose eq
  simp only [conjTranspose_mul, conjTranspose_conjTranspose, ← Matrix.mul_assoc] at adj
  have d := congrArg Matrix.conjTranspose (intertwine V iso Xᴴ
    (by simpa using c) Uᴴ (by rw [conjTranspose_conjTranspose]; exact u.2) adj)
  simp only [conjTranspose_mul, conjTranspose_conjTranspose] at d
  rw [← Matrix.mul_assoc, a, Matrix.mul_assoc, Matrix.mul_assoc, d]

/-- One side of the Schwarz bound from the decoder's isometric dilation. -/
lemma dilation_bound (W : Matrix L H ℂ) (iso : Wᴴ * W = 1)
    (U : Op L) (u : Uᴴ * U = 1) :
    (1 - (Wᴴ * U * W)ᴴ * (Wᴴ * U * W)).PosSemidef := by
  let Q := 1 - W * Wᴴ
  have q : Projection Q := by
    apply complement
    exact ⟨by simp, by rw [Matrix.mul_assoc, ← Matrix.mul_assoc Wᴴ, iso, Matrix.one_mul]⟩
  have pos : Q.PosSemidef := by
    simpa only [q.herm, q.idem] using posSemidef_conjTranspose_mul_self Q
  have a := pos.conjTranspose_mul_mul_same (U * W)
  have b : (U * W)ᴴ * (U * W) = 1 := by
    rw [conjTranspose_mul, Matrix.mul_assoc, ← Matrix.mul_assoc Uᴴ, u, Matrix.one_mul, iso]
  unfold Q at a
  rw [Matrix.mul_sub, Matrix.mul_one, Matrix.sub_mul, b] at a
  simp only [conjTranspose_mul, conjTranspose_conjTranspose, Matrix.mul_assoc] at a ⊢
  exact a

lemma dilation_bounds (W : Matrix L H ℂ) (iso : Wᴴ * W = 1)
    (U : Op L) (u : U ∈ unitary (Op L)) :
    (1 - (Wᴴ * U * W)ᴴ * (Wᴴ * U * W)).PosSemidef ∧
    (1 - (Wᴴ * U * W) * (Wᴴ * U * W)ᴴ).PosSemidef := by
  refine ⟨dilation_bound W iso U u.1, ?_⟩
  have a := dilation_bound W iso Uᴴ (by rw [conjTranspose_conjTranspose]; exact u.2)
  simpa only [conjTranspose_mul, conjTranspose_conjTranspose, Matrix.mul_assoc] using a

end QBDMathlib.Ch17.Decoded

