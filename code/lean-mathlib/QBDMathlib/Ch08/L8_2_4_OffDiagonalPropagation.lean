import QBDMathlib.Ch08.L8_2_3_QuadratureGeneration

namespace QBDMathlib.Ch08

theorem bracket_FF {i j k : Fin n} (ij : i ≠ j) (ik : i ≠ k) (jk : j ≠ k) :
    bracket (F i j) (F j k) = F i k := by
  simp [bracket, F, Matrix.mul_sub, Matrix.sub_mul, ij, ik, jk, Ne.symm ij, Ne.symm ik, Ne.symm jk]

theorem bracket_FS {i j k : Fin n} (ij : i ≠ j) (ik : i ≠ k) (jk : j ≠ k) :
    bracket (F i j) (S j k) = S i k := by
  simp [bracket, F, S, X, Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_add, Matrix.mul_sub,
    Matrix.sub_mul, Matrix.add_mul, ij, ik, jk, Ne.symm ij, Ne.symm ik, Ne.symm jk, smul_add]

theorem bracket_SS {i j k : Fin n} (ij : i ≠ j) (ik : i ≠ k) (jk : j ≠ k) :
    bracket (S i j) (S j k) = -F i k := by
  simp [bracket, S, X, F, Matrix.mul_smul, Matrix.smul_mul, smul_smul,
    Matrix.mul_add, Matrix.add_mul, ij, ik, jk, Ne.symm ij, Ne.symm ik, Ne.symm jk, Complex.I_mul_I, sub_eq_add_neg, add_comm]

theorem bracket_SF {i j k : Fin n} (ij : i ≠ j) (ik : i ≠ k) (jk : j ≠ k) :
    bracket (S i j) (F j k) = S i k := by
  simp [bracket, F, S, X, Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_add, Matrix.mul_sub,
    Matrix.sub_mul, Matrix.add_mul, ij, ik, jk, Ne.symm ij, Ne.symm ik, Ne.symm jk, smul_add]

/-- Induction over the adjacent intervals in the finite line of coordinates. -/
theorem adjacent_interval_induction {P : Fin n → Fin n → Prop}
    (seed : ∀ k, P (adjacentLeft k) (adjacentRight k))
    (step : ∀ {i j k}, i < j → j < k → P i j → P j k → P i k)
    {i j : Fin n} (order : i < j) : P i j := by
  suffices ∀ d (j : Fin n), j.val - i.val = d → i < j → P i j from this _ j rfl order
  intro d
  induction d using Nat.strongRecOn with
  | ind d ih =>
    intro j distance ordered
    have hi : i.val < j.val := ordered
    have hj := j.isLt
    let k : Fin (n - 1) := ⟨j.val - 1, by omega⟩
    let mid := adjacentLeft k
    have midVal : mid.val = j.val - 1 := rfl
    have right : adjacentRight k = j := Fin.ext (by change j.val - 1 + 1 = j.val; omega)
    have neighbor : P mid j := right ▸ seed k
    by_cases h : i = mid
    · simpa only [h] using neighbor
    · have him : i < mid := by
        have hn : i.val ≠ mid.val := fun e => h (Fin.ext e)
        change i.val < mid.val
        omega
      have hmj : mid < j := by change mid.val < j.val; omega
      exact step him hmj (ih (mid.val - i.val) (by omega) mid rfl him) neighbor

theorem off_diagonal_propagation (L : LieSubalgebra ℝ (CMat n))
    (seeds : ∀ k, F (adjacentLeft k) (adjacentRight k) ∈ L ∧ adjacentExchange k ∈ L)
    {i j : Fin n} (order : i < j) : F i j ∈ L ∧ S i j ∈ L := by
  apply adjacent_interval_induction seeds _ order
  intro i j k ij jk left right
  rw [← bracket_FF ij.ne (ij.trans jk).ne jk.ne, ← bracket_FS ij.ne (ij.trans jk).ne jk.ne,
    bracket_eq_lie, bracket_eq_lie]
  exact ⟨L.lie_mem left.1 right.1, L.lie_mem left.1 right.2⟩
end QBDMathlib.Ch08

#print axioms QBDMathlib.Ch08.bracket_FF
#print axioms QBDMathlib.Ch08.bracket_FS
#print axioms QBDMathlib.Ch08.bracket_SS
#print axioms QBDMathlib.Ch08.bracket_SF
#print axioms QBDMathlib.Ch08.off_diagonal_propagation
