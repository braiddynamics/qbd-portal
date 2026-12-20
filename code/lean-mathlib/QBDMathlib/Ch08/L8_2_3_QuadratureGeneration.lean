module

public import QBDMathlib.Ch08.MatrixUnits

@[expose] public section

namespace QBDMathlib.Ch08

theorem quadrature_generation {i j : Fin n} (h : i ≠ j) :
    bracket (S i j) (H i j) = (2 : ℝ) • F i j := by
  simp only [bracket, S, X, H, Z, F, Matrix.mul_smul, Matrix.smul_mul, smul_smul,
    Matrix.add_mul, Matrix.mul_add, Matrix.sub_mul, Matrix.mul_sub, E_mul, h, Ne.symm h, eq_self, ite_true, ite_false,
    Complex.I_mul_I, neg_one_smul, smul_sub, smul_add, smul_zero, two_smul]
  abel

theorem diagonal_generation {i j : Fin n} (h : i ≠ j) :
    bracket (F i j) (S i j) = (2 : ℝ) • H i j := by
  simp only [bracket, F, S, X, H, Z, Matrix.mul_smul, Matrix.smul_mul,
    Matrix.mul_sub, Matrix.add_mul, Matrix.sub_mul, Matrix.mul_add,
    E_mul, h, Ne.symm h, eq_self, ite_true, ite_false, smul_sub, smul_add, smul_zero, two_smul]
  abel

theorem adjacent_quadrature_mem (k : Fin (n - 1)) :
    F (adjacentLeft k) (adjacentRight k) ∈ generated n := by
  apply (twice_mem_iff _ _).mp
  rw [← quadrature_generation (adjacent_order k).ne, bracket_eq_lie]
  exact (generated n).lie_mem (exchange_mem_generated k) (diagonal_mem_generated k)

end QBDMathlib.Ch08

#print axioms QBDMathlib.Ch08.quadrature_generation
#print axioms QBDMathlib.Ch08.diagonal_generation
#print axioms QBDMathlib.Ch08.adjacent_quadrature_mem
