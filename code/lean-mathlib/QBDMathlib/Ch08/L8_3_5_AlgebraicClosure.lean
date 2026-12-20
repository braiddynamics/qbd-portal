module

public import QBDMathlib.Ch08.T8_2_2_AdjacentGeneratorClosure

@[expose] public section

namespace QBDMathlib.Ch08

theorem tripartite_algebraic_closure : generated 3 = su 3 ∧ Module.finrank ℝ (generated 3) = 8 :=
  adjacent_generator_closure 3 (by decide)

end QBDMathlib.Ch08

#print axioms QBDMathlib.Ch08.tripartite_algebraic_closure
