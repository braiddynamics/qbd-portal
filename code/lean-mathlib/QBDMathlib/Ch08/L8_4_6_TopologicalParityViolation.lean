module

public import QBD.Ch08.L8_4_6_TopologicalParityViolation
public import QBDMathlib.Ch08.L8_4_5_RightHandedRejection
public import QBDMathlib.Ch07.L7_1_3_UnitaryTwistAnticommutation

@[expose] public section

namespace QBDMathlib.Ch08

theorem parity_swaps_projectors :
    QBDMathlib.Core.QuantumGates.pauliX * leftProjector * QBDMathlib.Core.QuantumGates.pauliX = rightProjector := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [QBDMathlib.Core.QuantumGates.pauliX, leftProjector, rightProjector, E,
      Matrix.single_apply, Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_two]

theorem left_only_violates_parity :
    QBDMathlib.Core.QuantumGates.pauliX * leftProjector * QBDMathlib.Core.QuantumGates.pauliX ≠ leftProjector := by
  rw [parity_swaps_projectors]
  intro h
  have entry := congrArg (fun m : CMat 2 => m 0 0) h
  norm_num [rightProjector, leftProjector, E, Matrix.single_apply] at entry

end QBDMathlib.Ch08

#print axioms QBDMathlib.Ch08.parity_swaps_projectors
#print axioms QBDMathlib.Ch08.left_only_violates_parity
