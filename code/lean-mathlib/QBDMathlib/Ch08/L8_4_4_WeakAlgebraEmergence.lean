module

public import QBDMathlib.Ch08.T8_2_2_AdjacentGeneratorClosure
public import QBDMathlib.Ch07.L7_1_3_UnitaryTwistAnticommutation

@[expose] public section

namespace QBDMathlib.Ch08

theorem weak_pauli_seed :
    adjacentExchange (n := 2) 0 = Complex.I • QBDMathlib.Core.QuantumGates.pauliX ∧
    adjacentDiagonal (n := 2) 0 = Complex.I • QBDMathlib.Core.QuantumGates.pauliZ := by
  constructor <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [adjacentExchange, adjacentDiagonal, adjacentLeft, adjacentRight, S, H, X, Z, E_apply,
      QBDMathlib.Core.QuantumGates.pauliX, QBDMathlib.Core.QuantumGates.pauliZ]

theorem weak_pauli_brackets :
    bracket (X (0 : Fin 2) 1) (Y 0 1) = (2 * Complex.I) • Z 0 1 ∧
    bracket (Y (0 : Fin 2) 1) (Z 0 1) = (2 * Complex.I) • X 0 1 ∧
    bracket (Z (0 : Fin 2) 1) (X 0 1) = (2 * Complex.I) • Y 0 1 := by
  constructor
  · ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [bracket, X, Y, Z, F, E_apply, Matrix.mul_apply, Fin.sum_univ_two, pow_two, Complex.I_mul_I] <;> ring
  · constructor <;> ext i j <;> fin_cases i <;> fin_cases j <;>
      norm_num [bracket, X, Y, Z, F, E_apply, Matrix.mul_apply, Fin.sum_univ_two, pow_two, Complex.I_mul_I] <;>
      ring
    all_goals norm_num [Complex.I_sq]

theorem weak_algebra_emergence : generated 2 = su 2 ∧ Module.finrank ℝ (generated 2) = 3 :=
  adjacent_generator_closure 2 (by decide)

end QBDMathlib.Ch08

#print axioms QBDMathlib.Ch08.weak_pauli_seed
#print axioms QBDMathlib.Ch08.weak_pauli_brackets
#print axioms QBDMathlib.Ch08.weak_algebra_emergence
