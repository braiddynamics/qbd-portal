module

public import QBDMathlib.Ch17.AccessibleRateDefs

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix NormedSpace
open scoped Matrix.Norms.L2Operator ComplexOrder InnerProductSpace
noncomputable section

variable {D : Type*} [Fintype D] [DecidableEq D]

variable {H K : Operator D}

theorem evolution_unitary (h : H.IsHermitian) (t : ℝ) : evolution H t ∈ unitary _ := by
  let : NormedAlgebra ℚ (Operator D) := .restrictScalars ℚ ℝ _
  apply exp_mem_unitary_of_mem_skewAdjoint
  rw [skewAdjoint.mem_iff, star_smul, star_smul, Matrix.star_eq_conjTranspose, h.eq]
  simp

theorem evolved_derivative (h : H.IsHermitian) (K : Operator D) :
    HasDerivAt (evolved H K) (rate H K) 0 := by
  have d : HasDerivAt (evolution H) ((-Complex.I) • H) 0 := by
    unfold evolution
    simpa only [zero_smul, exp_zero, one_mul] using! hasDerivAt_exp_smul_const ((-Complex.I) • H) (0 : ℝ)
  have e : evolution H 0 = 1 := by simp [evolution]
  have p := (d.star.mul_const K).mul d
  rw [e, star_one, one_mul, mul_one, star_smul, Matrix.star_eq_conjTranspose, h.eq] at p
  simpa [rate, smul_sub, Matrix.smul_mul, Matrix.mul_smul, sub_eq_add_neg] using! p

theorem initial_derivative (h : H.IsHermitian) (K ρ : Operator D) :
    initialMean H K ρ = (ρ * rate H K).trace := by
  let L := ((traceLinearMap D ℂ ℂ).restrictScalars ℝ).toContinuousLinearMap
  exact (L.hasFDerivAt.comp_hasDerivAt 0
    ((evolved_derivative h K).const_mul ρ)).deriv

omit [DecidableEq D] in
theorem rate_zero_iff : rate H K = 0 ↔ Commute H K := by
  simp [rate, smul_eq_zero, sub_eq_zero, Commute, SemiconjBy]

omit [DecidableEq D] in
theorem rate_hermitian (h : H.IsHermitian) (k : K.IsHermitian) : (rate H K).IsHermitian := by
  rw [IsHermitian, rate, conjTranspose_smul, conjTranspose_sub, conjTranspose_mul,
    conjTranspose_mul, h.eq, k.eq]
  simp [← smul_neg]

end
end QBDMathlib.Ch17
