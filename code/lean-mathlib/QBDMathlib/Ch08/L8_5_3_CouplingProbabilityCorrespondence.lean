module

public import QBDMathlib.Ch08.Defs

@[expose] public section

namespace QBDMathlib.Ch08

theorem coupling_probability_correspondence (g amplitude : ℂ) :
    ‖g * amplitude‖ ^ 2 = ‖g‖ ^ 2 * ‖amplitude‖ ^ 2 := by
  rw [norm_mul, mul_pow]

theorem matched_probability_ratio (gWeak gHyper amplitude : ℂ) (nonzero : amplitude ≠ 0)
    (strength : 0 < ‖gWeak‖ ^ 2 + ‖gHyper‖ ^ 2) :
    ‖gHyper * amplitude‖ ^ 2 / (‖gWeak * amplitude‖ ^ 2 + ‖gHyper * amplitude‖ ^ 2) =
      ‖gHyper‖ ^ 2 / (‖gWeak‖ ^ 2 + ‖gHyper‖ ^ 2) := by
  simp only [coupling_probability_correspondence, ← add_mul]
  have ha := norm_ne_zero_iff.mpr nonzero
  field_simp [ha, strength.ne']

end QBDMathlib.Ch08

#print axioms QBDMathlib.Ch08.coupling_probability_correspondence
#print axioms QBDMathlib.Ch08.matched_probability_ratio
