import Mathlib.Topology.Order.OrderClosed
import QBDMathlib.Ch05.Defs
import Mathlib.Probability.Distributions.SetBernoulli
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.SpecificLimits.Basic

open MeasureTheory ProbabilityTheory QBDMathlib.Ch04
open scoped BigOperators Topology
open scoped unitInterval

namespace QBDMathlib.Ch05

/-- The hit set of the independent eligible indices has the set Bernoulli law.
Use all indices for a fixed diamond and erase the two endpoint indices for a
conditional diamond with those endpoints held fixed. -/
theorem iid_diamond_count {ι : Type*} [Countable ι] {eligible : Set ι} (finite : eligible.Finite)
    (probability : I) (k : ℕ) :
    ((setBernoulli eligible probability).map Set.ncard).real {k} =
      (eligible.ncard.choose k) * probability ^ k *
        (1 - (probability : ℝ)) ^ (eligible.ncard - k) :=
  map_ncard_setBernoulli_real_singleton finite probability k

/-- Optimize the two exponential tail bounds given the centered moment bounds
for the two signs. The parameter v is the variance proxy n p. -/
theorem bernstein_from_centered_moments {Ω : Type*} [Fintype Ω]
    (law : FiniteLaw Ω) (centered : Ω → ℝ) (v threshold : ℝ)
    (variance : 0 < v) (positive : 0 < threshold)
    (moment : ∀ s : ℝ, 0 < s → s < 3 →
      (∑ ω, law.weight ω * Real.exp (s * centered ω)) ≤
        Real.exp (v * s ^ 2 / (2 * (1 - s / 3))) ∧
      (∑ ω, law.weight ω * Real.exp (-(s * centered ω))) ≤
        Real.exp (v * s ^ 2 / (2 * (1 - s / 3)))) :
    (∑ ω, if threshold ≤ |centered ω| then law.weight ω else 0) ≤
      2 * Real.exp (-(threshold ^ 2) / (2 * (v + threshold / 3))) := by
  let d := v + threshold / 3
  have dp : 0 < d := by dsimp [d]; positivity
  let s := threshold / d
  have sp : 0 < s := div_pos positive dp
  have sl : s < 3 := (div_lt_iff₀ dp).2 (by dsimp [d]; linarith)
  have expPos : 0 < Real.exp (s * threshold) := Real.exp_pos _
  have perOutcome (ω : Ω) :
      (if threshold ≤ |centered ω| then law.weight ω else 0) ≤
        (law.weight ω * Real.exp (s * centered ω) +
          law.weight ω * Real.exp (-(s * centered ω))) / Real.exp (s * threshold) := by
    by_cases hit : threshold ≤ |centered ω|
    · rw [if_pos hit, le_div_iff₀ expPos]
      rcases abs_cases (centered ω) with ⟨eq, _⟩ | ⟨eq, _⟩
      · rw [eq] at hit
        have h := Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left hit sp.le)
        linarith [mul_le_mul_of_nonneg_left h (law.nonneg ω),
          mul_nonneg (law.nonneg ω) (Real.exp_nonneg (-(s * centered ω)))]
      · rw [eq] at hit
        have h := Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left hit sp.le)
        rw [mul_neg] at h
        linarith [mul_le_mul_of_nonneg_left h (law.nonneg ω),
          mul_nonneg (law.nonneg ω) (Real.exp_nonneg (s * centered ω))]
    · rw [if_neg hit]
      exact div_nonneg (add_nonneg (mul_nonneg (law.nonneg ω) (Real.exp_nonneg _))
        (mul_nonneg (law.nonneg ω) (Real.exp_nonneg _))) expPos.le
  have bound := Finset.sum_le_sum (s := (Finset.univ : Finset Ω)) fun ω _ => perOutcome ω
  rw [← Finset.sum_div, Finset.sum_add_distrib] at bound
  have ⟨upper, lower⟩ := moment s sp sl
  refine bound.trans ((div_le_div_of_nonneg_right (add_le_add upper lower) expPos.le).trans_eq ?_)
  rw [← two_mul, mul_div_assoc, ← Real.exp_sub]
  congr 2
  have denominator : 1 - s / 3 = v / d := by
    dsimp [s]
    field_simp
    dsimp [d]
    ring
  rw [denominator]
  dsimp [s]
  field_simp
  ring

private theorem exp_centered_remainder (x : ℝ) (small : |x| < 3) :
    Real.exp x - 1 - x ≤ |x| ^ 2 / (2 * (1 - |x| / 3)) := by
  let term (n : ℕ) := x ^ n / (n.factorial : ℝ)
  have series : HasSum term (Real.exp x) := by
    rw [Real.exp_eq_exp_ℝ]
    exact NormedSpace.expSeries_div_hasSum_exp x
  let q := |x| / 3
  have q0 : 0 ≤ q := by dsimp [q]; positivity
  have q1 : q < 1 := by dsimp [q]; linarith
  have geo := summable_geometric_of_lt_one q0 q1
  have fact (n : ℕ) : (2 : ℝ) * 3 ^ n ≤ ((n + 2).factorial : ℝ) := by
    induction n with
    | zero => norm_num
    | succ n ih =>
      rw [show n + 1 + 2 = (n + 2) + 1 by omega, Nat.factorial_succ, Nat.cast_mul, pow_succ]
      calc
        _ = (2 * (3 : ℝ) ^ n) * 3 := by ring
        _ ≤ ((n + 2).factorial : ℝ) * 3 := mul_le_mul_of_nonneg_right ih (by norm_num)
        _ ≤ _ := by
          rw [mul_comm (↑((n + 2) + 1) : ℝ)]
          apply mul_le_mul_of_nonneg_left _ (by positivity)
          exact_mod_cast (show 3 ≤ (n + 2) + 1 by omega)
  have per (n : ℕ) : term (n + 2) ≤ (|x| ^ 2 / 2) * q ^ n := by
    calc
      term (n + 2) ≤ |x| ^ (n + 2) / ((n + 2).factorial : ℝ) := by
        rw [← abs_pow]
        exact div_le_div_of_nonneg_right (le_abs_self _) (by positivity)
      _ ≤ |x| ^ (n + 2) / (2 * 3 ^ n) :=
        div_le_div_of_nonneg_left (by positivity) (by positivity) (fact n)
      _ = _ := by dsimp [q]; rw [div_pow, pow_add]; ring
  have bound := ((summable_nat_add_iff 2).mpr series.summable).tsum_le_tsum per
    (geo.mul_left (|x| ^ 2 / 2))
  rw [tsum_mul_left, tsum_geometric_of_lt_one q0 q1] at bound
  have shifted := series.summable.sum_add_tsum_nat_add 2
  rw [series.tsum_eq] at shifted
  norm_num [Finset.sum_range_succ, term] at shifted
  dsimp [q] at bound
  rw [← div_eq_mul_inv, div_div] at bound
  change 1 + x + (∑' i : ℕ, term (i + 2)) = Real.exp x at shifted
  linarith

private def bernoulliWeight (p : ℝ) (hit : Bool) : ℝ := if hit then p else 1 - p

private def hitIndicator (hit : Bool) : ℝ := if hit then 1 else 0

/-- Finite product law for the hits of iid samples in a region of normalized mass p. -/
noncomputable def iidHitLaw (n : ℕ) (p : ℝ) (p0 : 0 ≤ p) (p1 : p ≤ 1) :
    FiniteLaw (Fin n → Bool) where
  weight hits := ∏ i, bernoulliWeight p (hits i)
  nonneg hits := Finset.prod_nonneg fun i _ => by cases hits i <;> simp [bernoulliWeight, p0, p1]
  total := by
    rw [← Fintype.prod_sum (f := fun _ : Fin n => bernoulliWeight p)]
    simp [Fintype.sum_bool, bernoulliWeight]

private theorem iid_centered_moment (n : ℕ) (p : ℝ) (p0 : 0 ≤ p) (p1 : p ≤ 1)
    (x : ℝ) (small : |x| < 3) :
    (∑ hits, (iidHitLaw n p p0 p1).weight hits *
      Real.exp (x * ((∑ i, hitIndicator (hits i)) - n * p))) ≤
      Real.exp ((n : ℝ) * p * |x| ^ 2 / (2 * (1 - |x| / 3))) := by
  let factor (b : Bool) := bernoulliWeight p b * Real.exp (x * (hitIndicator b - p))
  have single : ∑ b, factor b ≤ Real.exp (p * (Real.exp x - 1 - x)) := by
    have split : (∑ b, factor b) = Real.exp (-(p * x)) * (1 + p * (Real.exp x - 1)) := by
      simp [Fintype.sum_bool, factor, bernoulliWeight, hitIndicator]
      rw [show x * (1 - p) = -(p * x) + x by ring, Real.exp_add,
        show -(x * p) = -(p * x) by ring]
      ring
    rw [split, show p * (Real.exp x - 1 - x) = -(p * x) + p * (Real.exp x - 1) by ring,
      Real.exp_add]
    exact mul_le_mul_of_nonneg_left (by linarith [Real.add_one_le_exp (p * (Real.exp x - 1))])
      (Real.exp_nonneg _)
  have nonnegative : 0 ≤ ∑ b, factor b :=
    Finset.sum_nonneg fun b _ => mul_nonneg (by cases b <;> simp [bernoulliWeight, p0, p1])
      (Real.exp_nonneg _)
  have expand (hits : Fin n → Bool) :
      (iidHitLaw n p p0 p1).weight hits *
        Real.exp (x * ((∑ i, hitIndicator (hits i)) - n * p)) = ∏ i, factor (hits i) := by
    have exponents : x * ((∑ i : Fin n, hitIndicator (hits i)) - n * p) =
        ∑ i : Fin n, x * (hitIndicator (hits i) - p) := by
      simp [mul_sub, Finset.sum_sub_distrib, ← Finset.mul_sum, nsmul_eq_mul, mul_assoc]
      ring
    rw [exponents, Real.exp_sum]
    unfold factor iidHitLaw
    rw [Finset.prod_mul_distrib]
  simp_rw [expand]
  rw [← Fintype.prod_sum (f := fun _ : Fin n => factor)]
  calc
    _ ≤ ∏ _ : Fin n, Real.exp (p * (Real.exp x - 1 - x)) :=
      Finset.prod_le_prod₀ (fun _ _ => nonnegative) (fun _ _ => single)
    _ ≤ _ := by
      rw [← Real.exp_sum]
      simp only [Finset.prod_const, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
      apply Real.exp_le_exp.mpr
      have scaled := mul_le_mul_of_nonneg_left (exp_centered_remainder x small)
        (show 0 ≤ (n : ℝ) * p by positivity)
      simpa only [mul_assoc, mul_div_assoc] using scaled

/-- Bernstein's two-sided bound for the iid hit count. The trial count can
be either N or N-2 after conditioning on two fixed-index endpoints. -/
theorem iid_diamond_count_bernstein (n : ℕ) (p threshold : ℝ)
    (p0 : 0 ≤ p) (p1 : p ≤ 1) (variance : 0 < (n : ℝ) * p) (positive : 0 < threshold) :
    (∑ hits, if threshold ≤ |(∑ i, hitIndicator (hits i)) - n * p| then
      (iidHitLaw n p p0 p1).weight hits else 0) ≤
      2 * Real.exp (-(threshold ^ 2) / (2 * ((n : ℝ) * p + threshold / 3))) := by
  apply bernstein_from_centered_moments (iidHitLaw n p p0 p1) _ _ threshold variance positive
  intro s sp sl
  constructor
  · simpa [abs_of_nonneg sp.le] using iid_centered_moment n p p0 p1 s (by rwa [abs_of_nonneg sp.le])
  · simpa [neg_mul, abs_of_nonneg sp.le] using
      iid_centered_moment n p p0 p1 (-s) (by rwa [abs_neg, abs_of_nonneg sp.le])

private theorem iid_centered_moment_variance (n : ℕ) (p : ℝ) (p0 : 0 ≤ p) (p1 : p ≤ 1)
    (s : ℝ) (s0 : 0 ≤ s) (s3 : s < 3) :
    (∑ hits, (iidHitLaw n p p0 p1).weight hits *
      Real.exp (s * ((∑ i, hitIndicator (hits i)) - n * p))) ≤
      Real.exp ((n : ℝ) * p * (1 - p) * s ^ 2 / (2 * (1 - s / 3))) := by
  let factor (b : Bool) := bernoulliWeight p b * Real.exp (s * (hitIndicator b - p))
  let k := s ^ 2 / (2 * (1 - s / 3))
  have rem (z : ℝ) (bound : |z| ≤ 1) :
      Real.exp (s * z) ≤ 1 + s * z + z ^ 2 * k := by
    have scaled : |s * z| ≤ s := by
      rw [abs_mul, abs_of_nonneg s0]
      simpa using mul_le_mul_of_nonneg_left bound s0
    have den : 0 < 2 * (1 - s / 3) := by linarith
    have h := exp_centered_remainder (s * z) (scaled.trans_lt s3)
    have enlarge : |s * z| ^ 2 / (2 * (1 - |s * z| / 3)) ≤ z ^ 2 * k := by
      calc
        _ ≤ |s * z| ^ 2 / (2 * (1 - s / 3)) :=
          div_le_div_of_nonneg_left (sq_nonneg _) den (by linarith)
        _ = _ := by dsimp [k]; rw [sq_abs, mul_pow]; ring
    linarith
  have single : ∑ b, factor b ≤ Real.exp (p * (1 - p) * k) := by
    have yes := mul_le_mul_of_nonneg_left (rem (1 - p) (abs_le.mpr ⟨by linarith, by linarith⟩)) p0
    have no := mul_le_mul_of_nonneg_left (rem (-p) (abs_le.mpr ⟨by linarith, by linarith⟩))
      (sub_nonneg.mpr p1)
    calc
      _ ≤ p * (1 + s * (1 - p) + (1 - p) ^ 2 * k) +
          (1 - p) * (1 + s * (-p) + (-p) ^ 2 * k) := by
        simpa [Fintype.sum_bool, factor, bernoulliWeight, hitIndicator] using add_le_add yes no
      _ = 1 + p * (1 - p) * k := by ring
      _ ≤ _ := by linarith [Real.add_one_le_exp (p * (1 - p) * k)]
  have expand (hits : Fin n → Bool) :
      (iidHitLaw n p p0 p1).weight hits *
        Real.exp (s * ((∑ i, hitIndicator (hits i)) - n * p)) = ∏ i, factor (hits i) := by
    have exponents : s * ((∑ i : Fin n, hitIndicator (hits i)) - n * p) =
        ∑ i : Fin n, s * (hitIndicator (hits i) - p) := by
      simp [mul_sub, Finset.sum_sub_distrib, ← Finset.mul_sum, nsmul_eq_mul, mul_assoc]
      ring
    rw [exponents, Real.exp_sum]
    unfold factor iidHitLaw
    rw [Finset.prod_mul_distrib]
  simp_rw [expand]
  rw [← Fintype.prod_sum (f := fun _ : Fin n => factor)]
  calc
    _ ≤ ∏ _ : Fin n, Real.exp (p * (1 - p) * k) := by
      apply Finset.prod_le_prod₀ _ (fun _ _ => single)
      intro _ _
      exact Finset.sum_nonneg fun b _ => mul_nonneg
        (by cases b <;> simp [bernoulliWeight, p0, p1]) (Real.exp_nonneg _)
    _ = _ := by
      rw [← Real.exp_sum]
      simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
      congr 1
      dsimp [k]
      ring

/-- One-sided Bernstein bound for the iid hit count with its exact variance. -/
theorem iid_diamond_count_bernstein_upper (n : ℕ) (p t : ℝ)
    (p0 : 0 ≤ p) (p1 : p ≤ 1) (positive : 0 < t) :
    (∑ hits : Fin n → Bool, if (n : ℝ) * p + t ≤ (∑ i, if hits i then 1 else 0 : ℝ)
      then (iidHitLaw n p p0 p1).weight hits else 0) ≤
      Real.exp (-(t ^ 2) / (2 * ((n : ℝ) * p * (1 - p) + t / 3))) := by
  let v := (n : ℝ) * p * (1 - p)
  have v0 : 0 ≤ v := mul_nonneg (mul_nonneg (Nat.cast_nonneg _) p0) (sub_nonneg.mpr p1)
  let tail : ℝ := ∑ hits : Fin n → Bool,
    if (n : ℝ) * p + t ≤ (∑ i, if hits i then 1 else 0 : ℝ)
    then (iidHitLaw n p p0 p1).weight hits else 0
  change tail ≤ Real.exp (-(t ^ 2) / (2 * (v + t / 3)))
  have bound (w : ℝ) (hw : v ≤ w) (wp : 0 < w) :
      tail ≤ Real.exp (-(t ^ 2) / (2 * (w + t / 3))) := by
    let d := w + t / 3
    have dp : 0 < d := by dsimp [d]; linarith
    let s := t / d
    have sp : 0 < s := div_pos positive dp
    have s3 : s < 3 := (div_lt_iff₀ dp).2 (by dsimp [d]; linarith)
    have expPos := Real.exp_pos (s * t)
    have point (hits : Fin n → Bool) :
        (if (n : ℝ) * p + t ≤ (∑ i, hitIndicator (hits i))
          then (iidHitLaw n p p0 p1).weight hits else 0) ≤
          ((iidHitLaw n p p0 p1).weight hits *
            Real.exp (s * ((∑ i, hitIndicator (hits i)) - n * p))) / Real.exp (s * t) := by
      split
      · rename_i hit
        apply (le_div_iff₀ expPos).2
        exact mul_le_mul_of_nonneg_left
          (Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left (by linarith) sp.le))
          ((iidHitLaw n p p0 p1).nonneg hits)
      · exact div_nonneg (mul_nonneg ((iidHitLaw n p p0 p1).nonneg hits) (Real.exp_nonneg _)) expPos.le
    have moment := iid_centered_moment_variance n p p0 p1 s sp.le s3
    have varianceBound : v * s ^ 2 / (2 * (1 - s / 3)) ≤
        w * s ^ 2 / (2 * (1 - s / 3)) :=
      div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right hw (sq_nonneg _)) (by linarith)
    calc
      tail ≤ (∑ hits, (iidHitLaw n p p0 p1).weight hits *
          Real.exp (s * ((∑ i, hitIndicator (hits i)) - n * p))) / Real.exp (s * t) := by
        rw [Finset.sum_div]
        exact Finset.sum_le_sum fun hits _ => point hits
      _ ≤ Real.exp (w * s ^ 2 / (2 * (1 - s / 3))) / Real.exp (s * t) :=
        div_le_div_of_nonneg_right (moment.trans (Real.exp_le_exp.mpr varianceBound)) expPos.le
      _ = _ := by
        rw [← Real.exp_sub]
        congr 1
        have denominator : 1 - s / 3 = w / d := by
          dsimp [s]
          field_simp
          dsimp [d]
          ring
        rw [denominator]
        dsimp [s]
        change w * (t / d) ^ 2 / (2 * (w / d)) - t / d * t = -(t ^ 2) / (2 * d)
        field_simp
        <;> ring
  have denominatorPos : 0 < 2 * (v + t / 3) := by linarith
  have denominatorContinuous : ContinuousAt (fun w : ℝ => 2 * (w + t / 3)) v := by
    fun_prop
  have continuousBound : ContinuousAt (fun w : ℝ =>
      Real.exp (-(t ^ 2) / (2 * (w + t / 3)))) v :=
    Real.continuous_exp.continuousAt.comp
      (continuousAt_const.div denominatorContinuous denominatorPos.ne')
  have limit := continuousBound.continuousWithinAt (s := Set.Ioi v)
  apply le_of_tendsto_of_tendsto tendsto_const_nhds limit
  filter_upwards [self_mem_nhdsWithin] with w (hw : v < w)
  exact bound w hw.le (v0.trans_lt hw)

end QBDMathlib.Ch05

#print axioms QBDMathlib.Ch05.iid_diamond_count
#print axioms QBDMathlib.Ch05.bernstein_from_centered_moments
#print axioms QBDMathlib.Ch05.iid_diamond_count_bernstein
#print axioms QBDMathlib.Ch05.iid_diamond_count_bernstein_upper
