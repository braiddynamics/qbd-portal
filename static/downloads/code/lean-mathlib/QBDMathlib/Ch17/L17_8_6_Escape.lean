module
public import QBDMathlib.Ch17.L17_8_5_CrossTerms

@[expose] public section
noncomputable section
namespace QBDMathlib.Ch17.Decoded
open Matrix
open scoped ComplexOrder MatrixOrder

variable {H K L : Type} [Fintype H] [Fintype K] [Fintype L]
  [DecidableEq H] [DecidableEq K] [DecidableEq L]

omit [DecidableEq H] in
lemma imageProjection (V : Matrix H L ℂ) (iso : Vᴴ * V = 1) :
    Projection (V * Vᴴ) :=
  ⟨by simp, by rw [Matrix.mul_assoc, ← Matrix.mul_assoc Vᴴ, iso, Matrix.one_mul]⟩

omit [DecidableEq K] in
theorem escape {D : Op H →ₗ[ℂ] Op K} (d : PTP D) {P X : Op H}
    (p : Projection P) (x : State X) (slide : ∀ Z, D (P * Z) = D (Z * P)) :
    (D X - D (cut P X)).PosSemidef ∧ tr (D X - D (cut P X)) = leak P X := by
  have a : D (cut P X) = D (P * X) := by
    rw [cut, ← slide, ← Matrix.mul_assoc, p.idem]
  have b : D X - D (cut P X) = D (cut (1-P) X) := by
    unfold cut at *
    rw [Matrix.mul_sub, mul_one, Matrix.sub_mul, Matrix.one_mul, Matrix.sub_mul,
      map_sub, map_sub, map_sub, a, ← slide X]
    abel
  rw [b]
  exact ⟨d.pos _ (cut_pos (complement p) x.1), by
    rw [tr, d.tp]; exact escaped_trace p x⟩

end QBDMathlib.Ch17.Decoded

