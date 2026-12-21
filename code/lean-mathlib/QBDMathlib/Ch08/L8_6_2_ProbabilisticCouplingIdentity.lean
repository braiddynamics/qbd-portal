module

public import QBDMathlib.Ch08.Defs
public import QBDMathlib.Ch07.Defs
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
public import Mathlib.Analysis.Normed.Algebra.MatrixExponential
public import Mathlib.Analysis.SpecialFunctions.Exponential
public import Mathlib.Tactic.FinCases

@[expose] public section

namespace QBDMathlib.Ch08

/-- Closed-form coherent exchange on a doublet, with angle g t / 2. -/
noncomputable def weakStep (g t : ℝ) : CMat 2 :=
  ((Real.cos (g * t / 2) : ℝ) : ℂ) • (1 : CMat 2) +
    (Complex.I * (Real.sin (g * t / 2) : ℂ)) • QBDMathlib.Core.QuantumGates.pauliX

private noncomputable def weakEigenbasis : (CMat 2)ˣ where
  val := !![1, 1; 1, -1]
  inv := (1 / 2 : ℂ) • !![1, 1; 1, -1]
  val_inv := by
    ext i j
    fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_apply, Fin.sum_univ_two]
  inv_val := by
    ext i j
    fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_apply, Fin.sum_univ_two]

theorem weak_step_exponential (g t : ℝ) :
    weakStep g t = NormedSpace.exp
      ((((g * t / 2 : ℝ) : ℂ) * Complex.I) • QBDMathlib.Core.QuantumGates.pauliX) := by
  let α : ℝ := g * t / 2
  let z : ℂ := (α : ℂ) * Complex.I
  let U := weakEigenbasis
  let d : Fin 2 → ℂ := ![z, -z]
  change weakStep g t = NormedSpace.exp (z • QBDMathlib.Core.QuantumGates.pauliX)
  have diagonalizes : z • QBDMathlib.Core.QuantumGates.pauliX =
      (U : CMat 2) * Matrix.diagonal d * (↑(U⁻¹) : CMat 2) := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [U, weakEigenbasis, d, QBDMathlib.Core.QuantumGates.pauliX, Matrix.diagonal, Matrix.mul_apply,
        Fin.sum_univ_two, Matrix.vecHead, Matrix.vecTail, Function.comp_def] <;> ring
  rw [diagonalizes, Matrix.exp_units_conj, Matrix.exp_diagonal, Pi.exp_def, ← Complex.exp_eq_exp_ℂ]
  have phases : (fun i => Complex.exp (d i)) =
      ![(Real.cos α : ℂ) + (Real.sin α : ℂ) * Complex.I,
        (Real.cos α : ℂ) - (Real.sin α : ℂ) * Complex.I] := by
    funext i
    fin_cases i
    · exact Complex.exp_ofReal_mul_I α
    · change Complex.exp (-z) = _
      have negative : -z = ((-α : ℝ) : ℂ) * Complex.I := by simp [z]
      rw [negative, Complex.exp_ofReal_mul_I]
      simp [sub_eq_add_neg]
  rw [phases]
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [U, weakEigenbasis, α, weakStep, QBDMathlib.Core.QuantumGates.pauliX,
      Matrix.diagonal, Matrix.mul_apply, Fin.sum_univ_two, Matrix.vecHead, Matrix.vecTail,
      Function.comp_def] <;> ring

theorem probabilistic_coupling_identity (g t : ℝ) :
    ‖weakStep g t 1 0‖ ^ 2 = Real.sin (g * t / 2) ^ 2 := by
  have amp : weakStep g t 1 0 = Complex.I * (Real.sin (g * t / 2) : ℂ) := by
    simp [weakStep, QBDMathlib.Core.QuantumGates.pauliX]
  rw [amp, norm_mul, Complex.norm_I, one_mul, Complex.norm_real, Real.norm_eq_abs, sq_abs]

theorem weak_step_fourth_order (x : ℝ) :
    |Real.sin x ^ 2 - x ^ 2| ≤ |x| ^ 4 / 3 := by
  have right : |Real.sin x + x| ≤ 2 * |x| := by
    linarith [abs_add_le (Real.sin x) x, Real.abs_sin_le_abs (x := x)]
  have left : |Real.sin x - x| ≤ |x| ^ 3 / 6 := by
    rw [abs_sub_comm]
    exact Real.abs_sub_sin_le x
  rw [show Real.sin x ^ 2 - x ^ 2 = (Real.sin x - x) * (Real.sin x + x) by ring, abs_mul]
  calc
    _ ≤ (|x| ^ 3 / 6) * (2 * |x|) := mul_le_mul left right (abs_nonneg _) (by positivity)
    _ = _ := by ring

end QBDMathlib.Ch08

#print axioms QBDMathlib.Ch08.weak_step_exponential
#print axioms QBDMathlib.Ch08.probabilistic_coupling_identity
#print axioms QBDMathlib.Ch08.weak_step_fourth_order
