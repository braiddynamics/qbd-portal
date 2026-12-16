module
public import QBDMathlib.Ch17.DecodedErrorDefs

@[expose] public section
noncomputable section
namespace QBDMathlib.Ch17.Decoded
open Matrix
open scoped ComplexOrder MatrixOrder

variable {H K L : Type} [Fintype H] [Fintype K] [Fintype L]
  [DecidableEq H] [DecidableEq K] [DecidableEq L]

/-- A is the observable algebra, e.g. Π l, Op (F × data l).
out is its block inclusion, rep acts on logical space with discarded multiplicities.
Exactness is tested in the Schrödinger picture on arbitrary logical operators. -/
structure Restriction {A : Type} [CStarAlgebra A]
    (D : Op H →ₗ[ℂ] Op K) (V : Matrix H L ℂ)
    (out : A →⋆ₐ[ℂ] Op K) (rep : A →⋆ₐ[ℂ] Op L)
    (pull : A →ₗ[ℂ] Op H) : Prop where
  adj : ∀ a X, (pull a * X).trace = (out a * D X).trace
  exactOn : ∀ a Y, (out a * D (V * Y * Vᴴ)).trace = (rep a * Y).trace

omit [DecidableEq H] in
theorem compression {A : Type} [CStarAlgebra A]
    {D : Op H →ₗ[ℂ] Op K} {V : Matrix H L ℂ}
    {out : A →⋆ₐ[ℂ] Op K} {rep : A →⋆ₐ[ℂ] Op L}
    {pull : A →ₗ[ℂ] Op H} (r : Restriction D V out rep pull) (a : A) :
    Vᴴ * pull a * V = rep a := by
  apply ext_iff_trace_mul_right.mpr
  intro Y
  rw [← r.exactOn, ← r.adj, ← Matrix.mul_assoc (pull a) _ Vᴴ, trace_mul_comm _ Vᴴ]
  simp only [Matrix.mul_assoc]

end QBDMathlib.Ch17.Decoded

