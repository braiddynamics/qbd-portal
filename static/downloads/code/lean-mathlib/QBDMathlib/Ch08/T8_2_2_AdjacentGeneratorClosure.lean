module

public import QBDMathlib.Ch08.L8_2_3_QuadratureGeneration
public import QBDMathlib.Ch08.L8_2_4_OffDiagonalPropagation
public import QBDMathlib.Ch08.L8_2_5_BasisIndependence
public import QBDMathlib.Ch08.L8_2_6_BasisCompleteness
public import QBDMathlib.Ch08.L8_2_7_BoundedCommutatorDepth
public import QBDMathlib.Ch08.L8_2_8_SwapOnlyClosure

@[expose] public section

namespace QBDMathlib.Ch08

theorem adjacent_generator_closure (n : Nat) (dimension : 2 ≤ n) :
    generated n = su n ∧ Module.finrank ℝ (generated n) = n ^ 2 - 1 := by
  let anchor : Fin n := ⟨0, by omega⟩
  have same : generated n = su n := by
    apply le_antisymm
    · apply LieSubalgebra.lieSpan_le.mpr
      rintro _ (⟨k,rfl⟩ | ⟨k,rfl⟩)
      · exact S_mem_su _ _ (adjacent_order k).ne
      · exact H_mem_su _ _
    · intro m member
      rw [← basis_completeness anchor member]
      exact (generated n).sum_mem fun k _ => (generated n).smul_mem _
        (bounded_commutator_depth anchor k).mem_generated
  refine ⟨same, ?_⟩
  rw [same]
  exact su_dimension anchor

theorem adjacent_closure_dimensions :
    Module.finrank ℝ (generated 2) = 3 ∧ Module.finrank ℝ (generated 3) = 8 ∧
      Module.finrank ℝ (generated 5) = 24 := by
  exact ⟨(adjacent_generator_closure 2 (by decide)).2,
    (adjacent_generator_closure 3 (by decide)).2, (adjacent_generator_closure 5 (by decide)).2⟩

theorem adjacent_closure_with_basis (n : Nat) (anchor : Fin n) (dimension : 2 ≤ n) :
    generated n = su n ∧ LinearIndependent ℝ (basisVector anchor) ∧
    (∀ m ∈ su n, (∑ k, coordinate anchor k m • basisVector anchor k) = m) ∧
    (∀ k, AtDepth n n (basisVector anchor k)) ∧ swapOnly n < generated n := by
  have same := (adjacent_generator_closure n dimension).1
  refine ⟨same, basis_independence anchor, fun _ h => basis_completeness anchor h,
    bounded_commutator_depth anchor, ?_⟩
  rw [same]
  exact swap_only_strict dimension

end QBDMathlib.Ch08

#print axioms QBDMathlib.Ch08.adjacent_generator_closure
#print axioms QBDMathlib.Ch08.adjacent_closure_dimensions
#print axioms QBDMathlib.Ch08.adjacent_closure_with_basis
