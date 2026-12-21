module

public import QBDMathlib.Ch08.Defs
public import QBDMathlib.Ch07.T7_4_2_TopologicalMassFunctional

@[expose] public section

namespace QBDMathlib.Ch08

noncomputable def yukawa (mass reservoir : ℝ) : ℝ := Real.sqrt 2 * mass / reservoir

theorem topological_yukawa_identity (mass : ℝ) {v : ℝ} (reservoir : v ≠ 0) :
    yukawa mass v * v / Real.sqrt 2 = mass := by
  unfold yukawa
  field_simp [reservoir, Real.sqrt_ne_zero'.mpr (by norm_num : (0 : ℝ) < 2)]

theorem yukawa_ratio_independent (a b : ℝ) {v : ℝ} (reservoir : v ≠ 0) :
    yukawa a v / yukawa b v = a / b := by
  have scale : Real.sqrt 2 / v ≠ 0 :=
    div_ne_zero (Real.sqrt_ne_zero'.mpr (by norm_num : (0 : ℝ) < 2)) reservoir
  simp only [yukawa, mul_div_right_comm _ _ v]
  exact mul_div_mul_left _ _ scale

theorem calibrated_yukawa_ratio {conversion v : ℝ} (calibrated : conversion ≠ 0)
    (reservoir : v ≠ 0) (a b : Nat) :
    yukawa (QBDMathlib.Ch07.massFromQuanta conversion a) v /
      yukawa (QBDMathlib.Ch07.massFromQuanta conversion b) v = (a : ℝ) / b := by
  rw [yukawa_ratio_independent _ _ reservoir, QBDMathlib.Ch07.mass_ratio_calibration_independent calibrated]

theorem yukawa_strictMono_quanta {conversion v : ℝ} {a b : Nat}
    (hc : 0 < conversion) (hv : 0 < v) (hab : a < b) :
    yukawa (QBDMathlib.Ch07.massFromQuanta conversion a) v <
      yukawa (QBDMathlib.Ch07.massFromQuanta conversion b) v := by
  unfold yukawa QBDMathlib.Ch07.massFromQuanta
  exact (div_lt_div_iff_of_pos_right hv).2
    (mul_lt_mul_of_pos_left (mul_lt_mul_of_pos_left (by exact_mod_cast hab) hc) (by positivity))

theorem yukawa_ratio_double_scale_invariant {conversion v massScale reservoirScale : ℝ}
    (hc : conversion ≠ 0) (hv : v ≠ 0) (hm : massScale ≠ 0) (hr : reservoirScale ≠ 0)
    (a b : Nat) :
    yukawa (QBDMathlib.Ch07.massFromQuanta (massScale * conversion) a) (reservoirScale * v) /
      yukawa (QBDMathlib.Ch07.massFromQuanta (massScale * conversion) b) (reservoirScale * v) =
      yukawa (QBDMathlib.Ch07.massFromQuanta conversion a) v /
        yukawa (QBDMathlib.Ch07.massFromQuanta conversion b) v := by
  rw [calibrated_yukawa_ratio (mul_ne_zero hm hc) (mul_ne_zero hr hv),
    calibrated_yukawa_ratio hc hv]

end QBDMathlib.Ch08

#print axioms QBDMathlib.Ch08.topological_yukawa_identity
#print axioms QBDMathlib.Ch08.calibrated_yukawa_ratio
#print axioms QBDMathlib.Ch08.yukawa_strictMono_quanta
#print axioms QBDMathlib.Ch08.yukawa_ratio_double_scale_invariant
