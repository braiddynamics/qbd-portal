module

public import QBDMathlib.Ch13.Defs

@[expose] public section

open scoped BigOperators

namespace QBDMathlib.Ch13

noncomputable def physicalCoupling (κdisc C𝒢 CT : ℝ) : ℝ := κdisc * (C𝒢 / CT)

theorem physical_unit_conversion {G T κdisc C𝒢 CT : ℝ} (hT : CT ≠ 0)
    (h : G = κdisc * T) : C𝒢 * G = physicalCoupling κdisc C𝒢 CT * (CT * T) := by
  rw [h, physicalCoupling]
  field_simp

/-- The inverse-screening calibration uses correlation length in lattice units. -/
noncomputable def screeningCoupling (C ℓ₀ ξlat : ℝ) : ℝ := C * ℓ₀ ^ 2 / ξlat

theorem screening_coupling_pos {C ℓ₀ ξlat : ℝ} (hC : 0 < C)
    (hℓ : 0 < ℓ₀) (hξ : 0 < ξlat) : 0 < screeningCoupling C ℓ₀ ξlat := by
  unfold screeningCoupling
  positivity

theorem screening_coupling_physical_length (C ℓ₀ ξphys : ℝ) :
    screeningCoupling C ℓ₀ (ξphys / ℓ₀) = C * ℓ₀ ^ 3 / ξphys := by
  simp only [screeningCoupling, div_div_eq_mul_div]
  congr 1
  ring

theorem screening_coupling_scaling (C ℓ₀ ξlat a b : ℝ) :
    screeningCoupling C (a * ℓ₀) (b * ξlat) =
      (a ^ 2 / b) * screeningCoupling C ℓ₀ ξlat := by
  simp only [screeningCoupling, div_mul_eq_div_div, div_mul_div_comm]
  ring

theorem vacuum_calibrations_agree {A B ℓ₀ ξlat ρ : ℝ}
    (hB : B ≠ 0) (hℓ : ℓ₀ ≠ 0) (hξ : ξlat ≠ 0) (hρ : ρ ≠ 0) :
    screeningCoupling A ℓ₀ ξlat = screeningCoupling B ℓ₀ ρ ↔
      ξlat = (A / B) * ρ := by
  unfold screeningCoupling
  rw [div_eq_div_iff hξ hρ, div_mul_eq_mul_div, eq_div_iff hB]
  rw [show A * ℓ₀ ^ 2 * ρ = ℓ₀ ^ 2 * (A * ρ) by ring,
    show B * ℓ₀ ^ 2 * ξlat = ℓ₀ ^ 2 * (ξlat * B) by ring,
    mul_left_cancel_iff_of_pos (sq_pos_of_ne_zero hℓ), eq_comm]

end QBDMathlib.Ch13
