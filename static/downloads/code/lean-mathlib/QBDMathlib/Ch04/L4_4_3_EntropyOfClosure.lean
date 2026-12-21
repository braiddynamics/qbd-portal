module

public import QBDMathlib.Ch04.L4_4_2_InformationModulus
public import QBDMathlib.Ch04.Defs
public import QBD.Ch04.L4_4_3_ClosurePathCounts

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

theorem entropy_of_closure :
    Real.log (triadPathCount closedTriad : ℝ) - Real.log (triadPathCount openTriad : ℝ) =
      informationModulus := by
  rw [closure_path_counts.1, closure_path_counts.2, ← Real.log_div (by norm_num) (by norm_num)]
  norm_num [informationModulus]

private theorem uniform_finite_law_entropy {X : Type*} [Fintype X] [Nonempty X] :
    shannonEntropy (uniformFiniteLaw X).weight = Real.log (Fintype.card X) := by
  have card : (Fintype.card X : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  simp only [uniformFiniteLaw, shannonEntropy, Finset.sum_const, Finset.card_univ,
    nsmul_eq_mul, Real.log_inv]
  field_simp

instance closedTriadPathsNonempty : Nonempty (Fin (triadPathCount closedTriad)) := by
  rw [closure_path_counts.2]
  infer_instance

instance openTriadPathsNonempty : Nonempty (Fin (triadPathCount openTriad)) := by
  rw [closure_path_counts.1]
  infer_instance

theorem entropy_of_closure_uniform_laws :
    shannonEntropy (uniformFiniteLaw (Fin (triadPathCount closedTriad))).weight -
    shannonEntropy (uniformFiniteLaw (Fin (triadPathCount openTriad))).weight =
      informationModulus := by
  simpa only [uniform_finite_law_entropy, Fintype.card_fin] using entropy_of_closure

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.entropy_of_closure
#print axioms QBDMathlib.Ch04.entropy_of_closure_uniform_laws
