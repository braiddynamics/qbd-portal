module

public import Mathlib.Analysis.Calculus.Deriv.Star
public import Mathlib.Analysis.Calculus.MeanValue
public import Mathlib.Analysis.Calculus.Deriv.Comp
public import QBD.Ch08.T8_1_1_LieAlgebraGenerator
public import QBDMathlib.Ch08.L8_1_4_YangBaxterRelations
public import QBDMathlib.Ch08.MatrixUnits
public import Mathlib.Analysis.CStarAlgebra.Matrix
public import Mathlib.Analysis.SpecialFunctions.Exponential

@[expose] public section

namespace QBDMathlib.Ch08

theorem skew_generator_has_unique_hermitian_factor {A : CMat n} (skew : A.conjTranspose = -A) :
    ∃! H : CMat n, H.conjTranspose = H ∧ Complex.I • H = A := by
  refine ⟨(-Complex.I) • A, ⟨?_, ?_⟩, ?_⟩
  · simp [Matrix.conjTranspose_smul, skew]
  · simp [smul_smul, Complex.I_mul_I]
  · rintro H ⟨_, h⟩
    rw [← h]
    simp [smul_smul, Complex.I_mul_I, neg_mul]

theorem lie_algebra_generator :
    firstSwap.conjTranspose * firstSwap = 1 ∧ secondSwap.conjTranspose * secondSwap = 1 ∧
    firstSwap * secondSwap * firstSwap = secondSwap * firstSwap * secondSwap :=
  ⟨exchange_matrices_unitary.1, exchange_matrices_unitary.2, yang_baxter_matrix⟩

open scoped Matrix.Norms.L2Operator in
/-- The exponential of a fixed skew-Hermitian direction gives a unitary
one-parameter flow. Its infinitesimal generator is recovered at zero. -/
theorem matrix_exponential_flow [Nonempty (Fin n)] (A : CMat n) (h : A.conjTranspose = -A) :
    Continuous (fun t : ℝ => NormedSpace.exp (t • A)) ∧
    (∀ t : ℝ, NormedSpace.exp (t • A) ∈ unitary (CMat n)) ∧
    (∀ s t : ℝ, NormedSpace.exp ((s+t) • A) = NormedSpace.exp (s • A) * NormedSpace.exp (t • A)) ∧
    HasDerivAt (fun t : ℝ => NormedSpace.exp (t • A)) A 0 := by
  let _ : NormedAlgebra ℚ (CMat n) := .restrictScalars ℚ ℂ (CMat n)
  refine ⟨continuous_iff_continuousAt.mpr (fun t => (hasDerivAt_exp_smul_const A t).continuousAt), ?_, ?_, ?_⟩
  · intro t
    apply NormedSpace.exp_mem_unitary_of_mem_skewAdjoint
    rw [skewAdjoint.mem_iff, Matrix.star_eq_conjTranspose]
    simp [Matrix.conjTranspose_smul, h]
  · intro s t
    rw [add_smul]
    apply NormedSpace.exp_add_of_commute
    change (s • A) * (t • A) = (t • A) * (s • A)
    simp [smul_smul, mul_comm s t]
  · simpa using hasDerivAt_exp_smul_const A (0 : ℝ)

open scoped Matrix.Norms.L2Operator in
theorem generator_skew_adjoint [Nonempty (Fin n)] {U : ℝ → CMat n} {A : CMat n}
    (identity : U 0 = 1) (isUnitary : ∀ t, (U t).conjTranspose * U t = 1)
    (h : HasDerivAt U A 0) : A.conjTranspose = -A := by
  have product := h.star.mul h
  have constant : HasDerivAt (fun t => star (U t) * U t) 0 0 := by
    rw [show (fun t => star (U t) * U t) = fun _ => (1 : CMat n) from
      funext fun t => isUnitary t]
    exact hasDerivAt_const 0 1
  have zero := product.unique constant
  simp [identity, Matrix.star_eq_conjTranspose] at zero
  exact eq_neg_of_add_eq_zero_left zero

open scoped Matrix.Norms.L2Operator in
theorem one_param_deriv [Nonempty (Fin n)] {U : ℝ → CMat n} {A : CMat n}
    (groupLaw : ∀ s t, U (s + t) = U s * U t) (h : HasDerivAt U A 0) (t : ℝ) :
    HasDerivAt U (U t * A) t := by
  have inner : HasDerivAt (fun x : ℝ => x - t) 1 t := (hasDerivAt_id t).sub_const t
  have shifted := h.scomp_of_eq t inner (sub_self t).symm
  rw [one_smul] at shifted
  have eq : (fun x => U t * (U ∘ fun x => x - t) x) = U :=
    funext fun x => by
      change U t * U (x - t) = U x
      rw [← groupLaw, show t + (x - t) = x by ring]
  have prod := shifted.const_mul (U t)
  rwa [eq] at prod

open scoped Matrix.Norms.L2Operator in
theorem stone_finite_dimensional [Nonempty (Fin n)] {U : ℝ → CMat n} {A : CMat n}
    (identity : U 0 = 1) (groupLaw : ∀ s t, U (s + t) = U s * U t)
    (isUnitary : ∀ t, (U t).conjTranspose * U t = 1) (h : HasDerivAt U A 0) :
    A.conjTranspose = -A ∧ ∀ t, U t = NormedSpace.exp (t • A) := by
  let _ : NormedAlgebra ℚ (CMat n) := .restrictScalars ℚ ℂ (CMat n)
  refine ⟨generator_skew_adjoint identity isUnitary h, fun t => ?_⟩
  let f (x : ℝ) := U x * NormedSpace.exp (x • (-A))
  have hf (x : ℝ) := ((one_param_deriv groupLaw h x).mul
    (hasDerivAt_exp_smul_const' (-A) x)).congr_deriv (show _ = 0 by simp [mul_assoc])
  have constant := is_const_of_deriv_eq_zero (fun x => (hf x).differentiableAt)
    (fun x => (hf x).deriv) t 0
  have inverse : NormedSpace.exp (t • (-A)) * NormedSpace.exp (t • A) = 1 := by
    rw [smul_neg, ← NormedSpace.exp_add_of_commute (Commute.refl (t • A)).neg_left,
      neg_add_cancel, NormedSpace.exp_zero]
  have product : f t = 1 := by simpa [f, identity, NormedSpace.exp_zero] using constant
  change U t * NormedSpace.exp (t • (-A)) = 1 at product
  simpa only [mul_assoc, inverse, mul_one, one_mul] using
    congrArg (fun B => B * NormedSpace.exp (t • A)) product

end QBDMathlib.Ch08

#print axioms QBDMathlib.Ch08.lie_algebra_generator
#print axioms QBDMathlib.Ch08.matrix_exponential_flow
#print axioms QBDMathlib.Ch08.generator_skew_adjoint
#print axioms QBDMathlib.Ch08.one_param_deriv
#print axioms QBDMathlib.Ch08.stone_finite_dimensional
