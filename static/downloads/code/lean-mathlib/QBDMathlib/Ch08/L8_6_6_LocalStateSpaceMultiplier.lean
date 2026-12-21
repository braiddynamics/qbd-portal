module

public import QBDMathlib.Ch08.L8_4_4_WeakAlgebraEmergence
public import QBDMathlib.Ch08.Defs
public import Mathlib.Data.Fintype.Sum

@[expose] public section

namespace QBDMathlib.Ch08

abbrev WeakChannel := (Fin 3 × Fin 2) ⊕ Unit

theorem local_state_space_multiplier : Fintype.card WeakChannel = 7 := by
  simp [WeakChannel]

theorem local_channel_weight (p : ℝ) : (∑ _ : WeakChannel, p) = 7 * p := by
  rw [Finset.sum_const, Finset.card_univ, local_state_space_multiplier, nsmul_eq_mul]
  norm_num

theorem local_state_space_multiplier_from_su2 :
    Module.finrank ℝ (su 2) * Fintype.card Bool + 1 = 7 := by
  rw [← weak_algebra_emergence.1, weak_algebra_emergence.2]
  decide

theorem weak_channel_count_from_su2 :
    Fintype.card WeakChannel = Module.finrank ℝ (su 2) * Fintype.card Bool + 1 := by
  rw [local_state_space_multiplier, local_state_space_multiplier_from_su2]

end QBDMathlib.Ch08

#print axioms QBDMathlib.Ch08.local_state_space_multiplier
#print axioms QBDMathlib.Ch08.local_channel_weight
#print axioms QBDMathlib.Ch08.local_state_space_multiplier_from_su2
#print axioms QBDMathlib.Ch08.weak_channel_count_from_su2
