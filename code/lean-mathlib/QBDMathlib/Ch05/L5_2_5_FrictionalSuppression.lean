module

public import QBDMathlib.Ch05.Defs

@[expose] public section

open QBDMathlib.Ch04

namespace QBDMathlib.Ch05

theorem frictional_suppression (friction density : ℝ) :
    additionProbability friction (6 * density) = Real.exp (-6 * friction * density) := by
  unfold additionProbability additionTension
  congr 1
  ring

end QBDMathlib.Ch05

#print axioms QBDMathlib.Ch05.frictional_suppression
