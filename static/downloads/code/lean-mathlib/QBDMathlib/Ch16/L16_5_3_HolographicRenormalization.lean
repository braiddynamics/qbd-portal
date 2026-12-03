module

public import QBD.Ch16.L16_5_3_FeffermanGrahamParityCore
public import QBDMathlib.Ch16.Defs
public import Mathlib.Analysis.SpecialFunctions.Integrals.Basic

@[expose] public section

namespace QBDMathlib.Ch16
open scoped Interval

def leadingGravityDivergence (d : ℝ) : ℝ := -1 + d - (d - 1)

theorem leading_volume_cancellation (d : ℝ) : leadingGravityDivergence d = 0 := by
  unfold leadingGravityDivergence
  ring

theorem subleading_curvature_coefficient {d : ℝ} (hd : 2 < d) (a₂ : ℝ) :
    -d * a₂ / (d - 2) + (d - 2) * a₂ - (d - 1) * a₂ =
      -2 * (d - 1) * a₂ / (d - 2) := by
  field_simp [show d - 2 ≠ 0 by linarith]
  ring

theorem subleading_curvature_cancellation {d : ℝ} (hd : 2 < d) (R₀ : ℝ) :
    let a₂ := -R₀ / (4 * (d - 1));
    -d * a₂ / (d - 2) + (d - 2) * a₂ - (d - 1) * a₂ -
      R₀ / (2 * (d - 2)) = 0 := by
  dsimp only
  rw [subleading_curvature_coefficient hd]
  field_simp [show d - 1 ≠ 0 by linarith, show d - 2 ≠ 0 by linarith]
  ring

theorem radial_power_integral {ε z d : ℝ} {n : ℕ}
    (hε : 0 < ε) (hez : ε ≤ z) (hn : (n : ℝ) < d) :
    (∫ x in ε..z, x ^ ((n : ℝ) - d - 1)) =
      (ε ^ ((n : ℝ) - d) - z ^ ((n : ℝ) - d)) / (d - n) := by
  rw [integral_rpow (Or.inr ⟨by linarith, by rw [Set.uIcc_of_le hez]; simp [not_le.mpr hε]⟩)]
  rw [show (n : ℝ) - d - 1 + 1 = (n : ℝ) - d by ring]
  field_simp [show d - n ≠ 0 by linarith, show (n : ℝ) - d ≠ 0 by linarith]
  ring

theorem radial_log_integral {ε z : ℝ} (hε : 0 < ε) (hez : ε ≤ z) :
    (∫ x in ε..z, x⁻¹) = Real.log z - Real.log ε := by
  have hz := hε.trans_le hez
  rw [integral_inv_of_pos hε hz, Real.log_div hz.ne' hε.ne']

end QBDMathlib.Ch16
