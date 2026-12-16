module

public import QBDMathlib.Ch17.L17_4_4_InitialDerivative

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix NormedSpace
open scoped Matrix.Norms.L2Operator ComplexOrder InnerProductSpace
noncomputable section

variable {D : Type*} [Fintype D] [DecidableEq D]

theorem commutes_evolution {H B : Operator D} (h : Commute H B) (t : ℝ) :
    Commute (evolution H t) B :=
  ((h.smul_left (-Complex.I)).smul_left t).exp_left

theorem exponential_conservation {H K : Operator D} (h : H.IsHermitian)
    (c : Commute H K) (t : ℝ) : evolved H K t = K := by
  have u : (evolution H t)ᴴ * evolution H t = 1 := (evolution_unitary h t).1
  rw [evolved, Matrix.mul_assoc, ← (commutes_evolution c t).eq, ← Matrix.mul_assoc, u, one_mul]

end
end QBDMathlib.Ch17
