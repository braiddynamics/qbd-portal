module

public import QBDMathlib.Ch16.L16_6_3_NormalPullback

@[expose] public section

namespace QBDMathlib.Ch16.Sourced
open Filter MeasureTheory Matrix
open scoped Topology Interval
noncomputable section

variable {d : ℕ} {X C : Type*} [MeasurableSpace X] {P : Data d X C}

theorem oriented_charge_identity {b : Ball d C} (q : Charge P b) :
    P.h b - a P b = B P P.F b / k P := by
  have j : Tendsto q.J (𝓝[>] 0) (𝓝 (-B P P.F b)) := by
    unfold B
    rw [← integral_neg]
    convert q.pullback using 2
    apply integral_congr_ae
    filter_upwards [q.pairing] with p hp
    rw [normal_pullback, hp, mul_div_cancel_right₀ _ (q.slice p).oriented.ne']
  have lhs := q.boundary.sub q.horizon
  rw [wald_area_charge] at lhs
  have rhs := ((j.const_mul (-2)).div_const (16 * Real.pi * P.G))
  have he : P.h b - a P b = -2 * -B P P.F b / (16 * Real.pi * P.G) := by
    apply tendsto_nhds_unique lhs
    apply rhs.congr'
    filter_upwards [self_mem_nhdsWithin (a := (0 : ℝ)) (s := Set.Ioi 0)] with ε hε
    exact ((q.stokes ε hε).trans (q.offShell ε hε)).symm
  rw [he, k]
  field_simp [P.positive.ne', Real.pi_ne_zero]
  ring

end
end QBDMathlib.Ch16.Sourced
