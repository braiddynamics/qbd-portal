module

public import QBDMathlib.Ch16.L16_6_4_OrientedChargeIdentity

@[expose] public section

namespace QBDMathlib.Ch16.Sourced
open Filter MeasureTheory Matrix
open scoped Topology Interval
noncomputable section

variable {d : ℕ} {X C : Type*} [MeasurableSpace X] {P : Data d X C}

private theorem residual_integral (q : Comparison P) {b : Ball d C} (hb : Test P b) :
    B P (E P) b = B P P.F b - k P * B P P.T b := by
  unfold B
  rw [← integral_const_mul, ← integral_sub (q.finiteF b hb) ((q.finiteT b hb).const_mul _)]
  apply integral_congr_ae
  filter_upwards with p
  change P.weight b p * boostQuadratic (P.F.1 p - k P • P.T.1 p) b.1 = _
  simp only [density, boostQuadratic, sub_mulVec, smul_mulVec, dotProduct_sub,
    dotProduct_smul, smul_eq_mul]
  ring

theorem corrected_entropy_defect (q : Comparison P) {b : Ball d C} (hb : Test P b) :
    P.h b - P.entropy b = B P (E P) b / k P := by
  have hk : 0 < k P := by unfold k; have := P.positive; positivity
  rw [q.corrected b hb, q.modular b hb, q.cancellation b hb, residual_integral q hb,
    sub_div, mul_div_cancel_left₀ _ hk.ne', ← oriented_charge_identity (q.charge b hb)]
  ring

end
end QBDMathlib.Ch16.Sourced
