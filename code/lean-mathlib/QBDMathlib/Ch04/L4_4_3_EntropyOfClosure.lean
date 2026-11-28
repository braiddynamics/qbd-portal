import QBDMathlib.Ch04.Defs
import QBD.Ch04.L4_4_3_ClosurePathCounts

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

theorem entropy_of_closure :
    Real.log (triadPathCount closedTriad : ℝ) - Real.log (triadPathCount openTriad : ℝ) =
      informationModulus := by
  rw [closure_path_counts.1, closure_path_counts.2, ← Real.log_div (by norm_num) (by norm_num)]
  norm_num [informationModulus]

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.entropy_of_closure
