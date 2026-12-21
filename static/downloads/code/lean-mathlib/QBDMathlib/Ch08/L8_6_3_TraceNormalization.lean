module

public import QBDMathlib.Ch08.L8_3_3_BasisVerification
public import QBDMathlib.Ch07.Defs
public import Mathlib.Tactic.FinCases

@[expose] public section

namespace QBDMathlib.Ch08

noncomputable def weakBasis : Fin 3 → CMat 2 :=
  ![QBDMathlib.Core.QuantumGates.pauliX, Y 0 1, QBDMathlib.Core.QuantumGates.pauliZ]

noncomputable def weakGenerator (i : Fin 3) : CMat 2 := (1 / 2 : ℝ) • weakBasis i
noncomputable def colorGenerator (i : Fin 8) : CMat 3 := (1 / 2 : ℝ) • tripartiteBasis i

theorem weak_trace_normalization (a b : Fin 3) :
    (weakGenerator a * weakGenerator b).trace = if a = b then (1 / 2 : ℂ) else 0 := by
  fin_cases a <;> fin_cases b <;>
    norm_num [weakGenerator, weakBasis, QBDMathlib.Core.QuantumGates.pauliX, QBDMathlib.Core.QuantumGates.pauliZ,
      Y, F, E_apply, Matrix.diagonal, Matrix.trace, Matrix.diag, Matrix.mul_apply,
      Fin.sum_univ_two, Complex.I_mul_I, Complex.mul_re, Complex.mul_im]
  apply Complex.ext <;> norm_num [Complex.mul_re, Complex.mul_im]

set_option maxHeartbeats 2000000 in
theorem raw_color_trace (a b : Fin 8) :
    (rawTripartiteBasis a * rawTripartiteBasis b).trace =
      if a = b then (if a = 7 then 6 else 2 : ℂ) else 0 := by
  fin_cases a <;> fin_cases b <;>
    norm_num [rawTripartiteBasis, X, Y, Z, F, E_apply, Matrix.trace, Matrix.diag,
      Matrix.mul_apply, Fin.sum_univ_three, Complex.I_mul_I]

theorem color_trace_normalization (a b : Fin 8) :
    (colorGenerator a * colorGenerator b).trace = if a = b then (1 / 2 : ℂ) else 0 := by
  unfold colorGenerator tripartiteBasis
  rw [smul_smul, smul_smul, Matrix.smul_mul, Matrix.mul_smul, Matrix.trace_smul,
    Matrix.trace_smul, raw_color_trace]
  by_cases same : a = b
  · subst b
    by_cases last : a = 7
    · simp only [last, ite_true, eq_self]
      have sq : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
      have nz : Real.sqrt 3 ≠ 0 := Real.sqrt_ne_zero'.mpr (by norm_num)
      apply Complex.ext
      · simp
        field_simp [nz]
        nlinarith
      · simp
    · simp [last]
  · simp [same]

end QBDMathlib.Ch08

#print axioms QBDMathlib.Ch08.weak_trace_normalization
#print axioms QBDMathlib.Ch08.raw_color_trace
#print axioms QBDMathlib.Ch08.color_trace_normalization
