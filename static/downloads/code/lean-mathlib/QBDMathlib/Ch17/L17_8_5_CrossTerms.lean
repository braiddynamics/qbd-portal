module
public import QBDMathlib.Ch17.L17_8_3_Compression
public import QBDMathlib.Ch17.L17_8_4_Rigidity

@[expose] public section
noncomputable section
namespace QBDMathlib.Ch17.Decoded
open Matrix
open scoped ComplexOrder MatrixOrder

variable {H K L : Type} [Fintype H] [Fintype K] [Fintype L]
  [DecidableEq H] [DecidableEq K] [DecidableEq L]

/-- The two inequalities are the unital Schwarz bounds on block unitaries.
The range condition includes the decoder's fallback branch. -/
structure Block {A : Type} [CStarAlgebra A]
    (D : Op H →ₗ[ℂ] Op K) (V : Matrix H L ℂ)
    (out : A →⋆ₐ[ℂ] Op K) (rep : A →⋆ₐ[ℂ] Op L)
    (pull : A →ₗ[ℂ] Op H) : Prop extends Restriction D V out rep pull where
  iso : Vᴴ * V = 1
  bound : ∀ u ∈ unitary A, (1-(pull u)ᴴ*pull u).PosSemidef ∧
    (1-pull u*(pull u)ᴴ).PosSemidef
  blocks : ∀ X, ∃ a, D X = out a

variable {A : Type} [CStarAlgebra A]
    {D : Op H →ₗ[ℂ] Op K} {V : Matrix H L ℂ}
    {out : A →⋆ₐ[ℂ] Op K} {rep : A →⋆ₐ[ℂ] Op L}
    {pull : A →ₗ[ℂ] Op H}

lemma reduces (r : Block D V out rep pull) (a : A) :
    pull a * (V * Vᴴ) = (V * Vᴴ) * pull a := by
  have ha : a ∈ Submodule.span ℂ (unitary A : Set A) := by
    rw [CStarAlgebra.span_unitary]; trivial
  induction ha using Submodule.span_induction with
  | mem u h =>
    apply rigidity V r.iso _ (r.bound u h).1 (r.bound u h).2 (rep u) _
      (compression r.toRestriction u)
    obtain ⟨hu,hv⟩ := (show u ∈ unitary A from h)
    exact ⟨by rw [← map_star, ← map_mul, hu, map_one],
      by rw [← map_star, ← map_mul, hv, map_one]⟩
  | zero => simp
  | add x y _ _ hx hy => rw [map_add, Matrix.add_mul, Matrix.mul_add, hx, hy]
  | smul c x _ hx => rw [map_smul, Matrix.smul_mul, Matrix.mul_smul, hx]

theorem crossTerms (r : Block D V out rep pull) (X : Op H) :
    D (V * Vᴴ * X) = D (X * (V * Vᴴ)) := by
  apply sub_eq_zero.mp
  rw [← map_sub]
  generalize hz : V * Vᴴ * X - X * (V * Vᴴ) = Z
  obtain ⟨a,ha⟩ := r.blocks Z
  apply trace_conjTranspose_mul_self_eq_zero_iff.mp
  calc
    _ = (out (star a) * D Z).trace := by rw [map_star, ha]; rfl
    _ = 0 := by
      rw [← r.adj, ← hz, Matrix.mul_sub, trace_sub, ← Matrix.mul_assoc,
        reduces r, Matrix.mul_assoc, trace_mul_comm (V * Vᴴ), Matrix.mul_assoc, sub_self]

omit [Fintype K] [DecidableEq K] in
lemma offDiagonal {P : Op H} (p : Projection P)
    (slide : ∀ Z, D (P * Z) = D (Z * P)) (X : Op H) :
    D (P * X * (1-P)) = 0 ∧ D ((1-P) * X * P) = 0 := by
  constructor
  · rw [Matrix.mul_sub, Matrix.mul_one, map_sub, ← slide (P*X),
      ← Matrix.mul_assoc, p.idem, sub_self]
  · rw [← slide, ← Matrix.mul_assoc, Matrix.mul_sub, mul_one, p.idem,
      sub_self, Matrix.zero_mul, map_zero]

end QBDMathlib.Ch17.Decoded

