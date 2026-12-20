module

public import QBDMathlib.Ch06.Defs
public import Mathlib.Analysis.SpecificLimits.Basic

@[expose] public section

open Filter Asymptotics
open scoped Topology

namespace QBDMathlib.Ch06

theorem entropy_negligibility (boltzmann energy temperature : ℝ) :
    configurationalEntropy boltzmann 1 = 0 ∧
      helmholtz energy (configurationalEntropy boltzmann 1) temperature = energy := by
  simp [configurationalEntropy, helmholtz]

theorem logarithmic_entropy_sublinear : Real.log =o[atTop] (fun x : ℝ => x) :=
  Real.isLittleO_log_id_atTop

theorem logarithmic_entropy_subquadratic : Real.log =o[atTop] (fun x : ℝ => x ^ 2) := by
  apply Real.isLittleO_log_id_atTop.trans_isBigO
  apply Asymptotics.IsBigO.of_bound 1
  filter_upwards [eventually_ge_atTop (1 : ℝ)] with x hx
  have nonneg : 0 ≤ x := by linarith
  rw [id_eq, Real.norm_eq_abs, Real.norm_eq_abs, abs_of_nonneg nonneg, abs_of_nonneg (sq_nonneg x), one_mul]
  nlinarith [mul_nonneg nonneg (sub_nonneg.mpr hx)]

/-- A polynomial bound on multiplicity gives a subquadratic thermal correction.
The offset can be negative because the denominator is eventually positive. -/
theorem polynomial_multiplicity_entropy_negligible
    (k : Nat) {C a b kB T : ℝ} (Cpos : 0 < C) (bpos : 0 < b)
    (kBnonneg : 0 ≤ kB) (Tnonneg : 0 ≤ T) (Ω : Nat → ℝ)
    (lower : ∀ w, 1 ≤ Ω w) (upper : ∀ w, Ω w ≤ C * ((w : ℝ) + 1) ^ k) :
    Tendsto (fun w : Nat => (T * (kB * Real.log (Ω w))) / (a + b * (w : ℝ) ^ 2))
      atTop (𝓝 0) := by
  let D : ℝ := |Real.log C| + k
  let factor : ℝ := T * kB
  have Dnonneg : 0 ≤ D := by dsimp [D]; positivity
  have factorNonneg : 0 ≤ factor := mul_nonneg Tnonneg kBnonneg
  have eventual : ∀ᶠ w : Nat in atTop,
      1 ≤ (w : ℝ) ∧ 2 * |a| / b ≤ (w : ℝ) :=
    tendsto_natCast_atTop_atTop.eventually
      ((eventually_ge_atTop (1 : ℝ)).and (eventually_ge_atTop (2 * |a| / b)))
  have denominator (x : ℝ) (hx : 1 ≤ x) (large : 2 * |a| / b ≤ x) :
      b / 2 * x ^ 2 ≤ a + b * x ^ 2 := by
    have hx0 : 0 ≤ x := by linarith
    have hxSquare : x ≤ x ^ 2 := by nlinarith [mul_nonneg hx0 (sub_nonneg.mpr hx)]
    have h₁ := (div_le_iff₀ bpos).mp large
    have h₂ := mul_le_mul_of_nonneg_left hxSquare bpos.le
    linarith [neg_abs_le a]
  have logBound (w : Nat) (hx : 1 ≤ (w : ℝ)) : Real.log (Ω w) ≤ D * w := by
    have argPos : 0 < (w : ℝ) + 1 := by linarith
    have mon := Real.log_le_log (zero_lt_one.trans_le (lower w)) (upper w)
    rw [Real.log_mul Cpos.ne' (pow_ne_zero _ argPos.ne'), Real.log_pow] at mon
    have step := Real.log_le_sub_one_of_pos argPos
    have powTerm := mul_le_mul_of_nonneg_left step (Nat.cast_nonneg k : (0 : ℝ) ≤ k)
    have constTerm := mul_le_mul_of_nonneg_left hx (abs_nonneg (Real.log C))
    dsimp [D]
    rw [add_mul]
    linarith [le_abs_self (Real.log C)]
  apply squeeze_zero' (g := fun w : Nat => (2 * (factor * D) / b) / (w : ℝ))
  · filter_upwards [eventual] with w ⟨hx, large⟩
    have denPos : 0 < b / 2 * (w : ℝ) ^ 2 := by positivity
    exact div_nonneg (mul_nonneg Tnonneg (mul_nonneg kBnonneg (Real.log_nonneg (lower w))))
      (denPos.le.trans (denominator _ hx large))
  · filter_upwards [eventual] with w ⟨hx, large⟩
    have wpos : 0 < (w : ℝ) := zero_lt_one.trans_le hx
    have denPos : 0 < b / 2 * (w : ℝ) ^ 2 := by positivity
    have den := denominator _ hx large
    have scaled := mul_le_mul_of_nonneg_left (logBound w hx) factorNonneg
    rw [← mul_assoc]
    change (factor * Real.log (Ω w)) / _ ≤ _
    calc
      _ ≤ (factor * (D * (w : ℝ))) / (a + b * (w : ℝ) ^ 2) :=
        div_le_div_of_nonneg_right scaled (denPos.le.trans den)
      _ ≤ (factor * (D * (w : ℝ))) / (b / 2 * (w : ℝ) ^ 2) :=
        div_le_div_of_nonneg_left (by positivity) denPos den
      _ = _ := by
        field_simp [bpos.ne', wpos.ne']
  · exact tendsto_const_div_atTop_nhds_zero_nat _

end QBDMathlib.Ch06

#print axioms QBDMathlib.Ch06.entropy_negligibility
#print axioms QBDMathlib.Ch06.logarithmic_entropy_sublinear
#print axioms QBDMathlib.Ch06.logarithmic_entropy_subquadratic
#print axioms QBDMathlib.Ch06.polynomial_multiplicity_entropy_negligible
