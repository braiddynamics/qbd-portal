module
public import QBDMathlib.Ch17.DecoderContraction

@[expose] public section
namespace QBDMathlib.Ch17.Decoded
open Matrix
open scoped ComplexOrder MatrixOrder

variable {H K L : Type} [Fintype H] [Fintype K] [Fintype L]
  [DecidableEq H] [DecidableEq K] [DecidableEq L]
  {D : Op H →ₗ[ℂ] Op K} {A : Type} [CStarAlgebra A] {V : Matrix H L ℂ}
  {out : A →⋆ₐ[ℂ] Op K} {rep : A →⋆ₐ[ℂ] Op L}

omit [DecidableEq H] in
theorem isometry_of_exact
    (tp : ∀ X, (D X).trace = X.trace)
    (exactOn : ∀ a Z, (out a * D (V * Z * Vᴴ)).trace = (rep a * Z).trace) :
    Vᴴ * V = 1 := by
  apply ext_iff_trace_mul_right.mpr
  intro Z
  have h := exactOn 1 Z
  rw [map_one, map_one, one_mul, tp, trace_mul_comm _ Vᴴ, ← Matrix.mul_assoc] at h
  exact h

theorem decodedErrorBoundExact {X Y : Op H} (d : PTP D)
    (exactOn : ∀ a Z, (out a * D (V * Z * Vᴴ)).trace = (rep a * Z).trace)
    (blocks : ∀ Z, ∃ a, D Z = out a) (x : State X) (y : State Y) :
    tn (D X - D Y) ≤ min 2 (leak (V*Vᴴ) X + delta D (V*Vᴴ) X Y) :=
  decodedErrorBoundForward d (isometry_of_exact d.tp exactOn) exactOn blocks x y

end QBDMathlib.Ch17.Decoded
