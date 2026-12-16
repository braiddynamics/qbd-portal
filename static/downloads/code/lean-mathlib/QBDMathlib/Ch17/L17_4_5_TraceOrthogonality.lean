module

public import QBDMathlib.Ch17.AccessibleRateDefs

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix NormedSpace
open scoped Matrix.Norms.L2Operator ComplexOrder InnerProductSpace
noncomputable section

variable {D : Type*} [Fintype D] [DecidableEq D]

omit [DecidableEq D] in
theorem trace_orthogonality {K B : Operator D} (H : Operator D) (h : Commute K Bᴴ) :
    (Bᴴ * rate H K).trace = 0 := by
  rw [rate, Matrix.mul_smul, trace_smul, Matrix.mul_sub, trace_sub,
    ← Matrix.mul_assoc, trace_mul_cycle, h.eq, Matrix.mul_assoc, sub_self, smul_zero]

omit [DecidableEq D] in
theorem rate_vanishes {H K : Operator D} (h : Commute K (rate H K)ᴴ) : rate H K = 0 :=
  trace_conjTranspose_mul_self_eq_zero_iff.mp (trace_orthogonality H h)

end
end QBDMathlib.Ch17
