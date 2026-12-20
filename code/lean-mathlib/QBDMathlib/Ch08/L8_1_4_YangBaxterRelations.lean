module

public import QBD.Ch08.L8_1_4_YangBaxterRelations
public import QBDMathlib.Ch08.Defs
public import Mathlib.Tactic.FinCases

@[expose] public section

namespace QBDMathlib.Ch08

noncomputable def firstSwap : CMat 3 := X 0 1 + E 2 2
noncomputable def secondSwap : CMat 3 := X 1 2 + E 0 0

theorem yang_baxter_matrix : firstSwap * secondSwap * firstSwap = secondSwap * firstSwap * secondSwap := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [firstSwap, secondSwap, X, E, Matrix.single_apply, Matrix.mul_apply, Fin.sum_univ_three]

theorem exchange_matrices_unitary :
    firstSwap.conjTranspose * firstSwap = 1 ∧ secondSwap.conjTranspose * secondSwap = 1 := by
  constructor <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    norm_num [firstSwap, secondSwap, X, E, Matrix.single_apply, Matrix.conjTranspose_apply,
      Matrix.mul_apply, Fin.sum_univ_three]

end QBDMathlib.Ch08

#print axioms QBDMathlib.Ch08.yang_baxter_matrix
#print axioms QBDMathlib.Ch08.exchange_matrices_unitary
