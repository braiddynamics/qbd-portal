module

public import QBDMathlib.Ch08.T8_2_2_AdjacentGeneratorClosure
public import QBDMathlib.Ch08.L8_3_3_BasisVerification

@[expose] public section

namespace QBDMathlib.Ch08

theorem tripartite_off_diagonal_directions {i j : Fin 3} (h : i < j) :
    F i j ∈ generated 3 ∧ S i j ∈ generated 3 :=
  off_diagonal_propagation _ (fun k => ⟨adjacent_quadrature_mem k, exchange_mem_generated k⟩) h

theorem tripartite_commutator_generation (k : Fin 8) : Complex.I • tripartiteBasis k ∈ generated 3 := by
  rw [(adjacent_generator_closure 3 (by decide)).1]
  exact tripartite_basis_verification k

end QBDMathlib.Ch08

#print axioms QBDMathlib.Ch08.tripartite_off_diagonal_directions
#print axioms QBDMathlib.Ch08.tripartite_commutator_generation
