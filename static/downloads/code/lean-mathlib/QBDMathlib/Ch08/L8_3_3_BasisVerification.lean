module

public import QBDMathlib.Ch08.L8_2_6_BasisCompleteness

@[expose] public section

open scoped Matrix

namespace QBDMathlib.Ch08

theorem raw_tripartite_directions (k : Fin 8) :
    Complex.I • rawTripartiteBasis k ∈ su 3 := by
  fin_cases k
  · exact S_mem_su 0 1 (by decide)
  · have h : Complex.I • Y (0 : Fin 3) 1 = F 0 1 := by simp [Y, smul_smul, Complex.I_mul_I]
    change Complex.I • Y (0 : Fin 3) 1 ∈ su 3
    rw [h]; exact F_mem_su 0 1 (by decide)
  · exact H_mem_su 0 1
  · exact S_mem_su 0 2 (by decide)
  · have h : Complex.I • Y (0 : Fin 3) 2 = F 0 2 := by simp [Y, smul_smul, Complex.I_mul_I]
    change Complex.I • Y (0 : Fin 3) 2 ∈ su 3
    rw [h]; exact F_mem_su 0 2 (by decide)
  · exact S_mem_su 1 2 (by decide)
  · have h : Complex.I • Y (1 : Fin 3) 2 = F 1 2 := by simp [Y, smul_smul, Complex.I_mul_I]
    change Complex.I • Y (1 : Fin 3) 2 ∈ su 3
    rw [h]; exact F_mem_su 1 2 (by decide)
  · change Complex.I • (Z (0 : Fin 3) 2 + Z 1 2) ∈ su 3
    rw [smul_add]
    exact (su 3).add_mem (H_mem_su 0 2) (H_mem_su 1 2)

theorem tripartite_basis_verification (k : Fin 8) :
    Complex.I • tripartiteBasis k ∈ su 3 := by
  unfold tripartiteBasis
  rw [smul_comm]
  exact (su 3).smul_mem _ (raw_tripartite_directions k)

end QBDMathlib.Ch08

#print axioms QBDMathlib.Ch08.raw_tripartite_directions
#print axioms QBDMathlib.Ch08.tripartite_basis_verification
