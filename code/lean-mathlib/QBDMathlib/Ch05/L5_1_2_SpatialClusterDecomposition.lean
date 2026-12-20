module

public import QBDMathlib.Ch05.Defs
public import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
public import Mathlib.Analysis.Calculus.Deriv.MeanValue
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset

@[expose] public section

open QBDMathlib.Ch04 Set
open scoped BigOperators

namespace QBDMathlib.Ch05

private theorem scalar_bound {x : ℝ} (hx : 0 ≤ x) :
    (x - 1) ^ 2 / ((2 / 3 : ℝ) * (x + 2)) ≤ x * Real.log x - x + 1 := by
  let f (t : ℝ) := t * Real.log t - t + 1 - (3 / 2 : ℝ) * (t - 4 + 9 / (t + 2))
  let g (t : ℝ) := Real.log t - 3 / 2 + (27 / 2 : ℝ) / (t + 2) ^ 2
  have df {t : ℝ} (ht : 0 < t) : HasDerivAt f (g t) t := by
    have idRule := hasDerivAt_id t
    have invRule := (hasDerivAt_const t (9 : ℝ)).div (idRule.add_const 2) (by change t + 2 ≠ 0; positivity)
    have rule := (((Real.hasDerivAt_mul_log ht.ne').sub idRule).add_const 1).sub
      (((idRule.sub_const 4).add invRule).const_mul (3 / 2 : ℝ))
    convert rule using 1
    · rfl
    · simp only [g, id_eq]
      ring
  have dg {t : ℝ} (ht : 0 < t) :
      HasDerivAt g (1 / t - 27 / (t + 2) ^ 3) t := by
    have powRule := ((hasDerivAt_id t).add_const (2 : ℝ)).pow 2
    have rule := ((Real.hasDerivAt_log ht.ne').sub_const (3 / 2)).add
      ((hasDerivAt_const t (27 / 2 : ℝ)).div powRule (by change (t + 2) ^ 2 ≠ 0; positivity))
    convert rule using 1
    · rfl
    · simp only [id_eq, Pi.pow_apply]
      have hn : t + 2 ≠ 0 := by positivity
      field_simp
      ring
  have gm : MonotoneOn g (Ioi 0) := by
    apply monotoneOn_of_deriv_nonneg (convex_Ioi _)
    · exact fun t ht => (dg ht).continuousAt.continuousWithinAt
    · intro t ht
      exact (dg (interior_subset ht)).differentiableAt.differentiableWithinAt
    · intro t ht
      have tp : 0 < t := interior_subset ht
      rw [(dg tp).deriv, sub_nonneg, div_le_div_iff₀ (by positivity) tp]
      nlinarith [mul_nonneg (sq_nonneg (t - 1)) (show 0 ≤ t + 8 by positivity)]
  have cf : ContinuousOn f (Ici 0) := by
    apply ((Real.continuous_mul_log.sub continuous_id).add continuous_const).continuousOn.sub
    apply continuousOn_const.mul
    exact ((continuous_id.sub continuous_const).continuousOn).add
      (continuousOn_const.div (continuous_id.add continuous_const).continuousOn
        (fun t ht => by change t + 2 ≠ 0; have : 0 ≤ t := ht; positivity))
  have g1 : g 1 = 0 := by norm_num [g]
  have f1 : f 1 = 0 := by norm_num [f]
  have nonnegative : 0 ≤ f x := by
    by_cases h : x ≤ 1
    · have anti : AntitoneOn f (Icc 0 1) := by
        apply antitoneOn_of_deriv_nonpos (convex_Icc _ _) (cf.mono fun _ ht => ht.1)
        · intro t ht
          rw [interior_Icc] at ht
          exact (df ht.1).differentiableAt.differentiableWithinAt
        · intro t ht
          rw [interior_Icc] at ht
          rw [(df ht.1).deriv, ← g1]
          exact gm ht.1 (show (1 : ℝ) ∈ Ioi 0 from mem_Ioi.mpr zero_lt_one) ht.2.le
      rw [← f1]
      exact anti ⟨hx, h⟩ ⟨zero_le_one, le_rfl⟩ h
    · have h' : 1 ≤ x := le_of_not_ge h
      have mono : MonotoneOn f (Ici 1) := by
        apply monotoneOn_of_deriv_nonneg (convex_Ici _) (cf.mono fun t ht => show 0 ≤ t from zero_le_one.trans ht)
        · intro t ht
          exact (df (zero_lt_one.trans_le (interior_subset ht))).differentiableAt.differentiableWithinAt
        · intro t ht
          have t1 : 1 ≤ t := interior_subset ht
          rw [(df (zero_lt_one.trans_le t1)).deriv, ← g1]
          exact gm (show (1 : ℝ) ∈ Ioi 0 from mem_Ioi.mpr zero_lt_one) (mem_Ioi.mpr (zero_lt_one.trans_le t1)) t1
      rw [← f1]
      exact mono (show (1 : ℝ) ∈ Ici 1 from mem_Ici.mpr le_rfl) h' h'
  have rational : (x - 1) ^ 2 / ((2 / 3 : ℝ) * (x + 2)) =
      (3 / 2) * (x - 4 + 9 / (x + 2)) := by
    have hn : x + 2 ≠ 0 := by positivity
    field_simp
    ring
  rw [rational]
  exact sub_nonneg.mp nonnegative

private theorem relative_term {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (support : 0 < a → 0 < b) :
    |a - b| ^ 2 ≤ (a * Real.log (a / b) - a + b) * ((2 / 3 : ℝ) * (a + 2 * b)) ∧
      0 ≤ a * Real.log (a / b) - a + b := by
  rcases hb.eq_or_lt with zero | bp
  · have az : a = 0 := le_antisymm (le_of_not_gt fun pos => by linarith [support pos]) ha
    simp [az, ← zero]
  · have scalar := scalar_bound (div_nonneg ha hb)
    have denom : 0 < (2 / 3 : ℝ) * (a / b + 2) := by positivity
    have positive := (div_nonneg (sq_nonneg (a / b - 1)) denom.le).trans scalar
    have bound := mul_le_mul_of_nonneg_left ((div_le_iff₀ denom).mp scalar) (sq_nonneg b)
    have rewrite : b * (a / b) = a := by field_simp
    constructor
    · rw [sq_abs]
      calc
        (a - b) ^ 2 = b ^ 2 * (a / b - 1) ^ 2 := by field_simp
        _ ≤ _ := bound
        _ = _ := by field_simp
    · linarith [mul_nonneg bp.le positive,
        show b * (a / b * Real.log (a / b) - a / b + 1) =
          a * Real.log (a / b) - a + b by
            rw [mul_add, mul_sub, ← mul_assoc, rewrite, mul_one]]

/-- Finite Pinsker inequality in natural units. The product of block marginals
satisfies the support premise whenever the joint law is positive. -/
theorem spatial_cluster_decomposition {X : Type*} [Fintype X] (joint product : FiniteLaw X)
    (support : ∀ x, 0 < joint.weight x → 0 < product.weight x) :
    totalVariation joint.weight product.weight ≤
      Real.sqrt (finiteKL joint.weight product.weight / 2) := by
  let a := joint.weight
  let b := product.weight
  let f (x : X) := a x * Real.log (a x / b x) - a x + b x
  let g (x : X) := (2 / 3 : ℝ) * (a x + 2 * b x)
  have h (x : X) := relative_term (joint.nonneg x) (product.nonneg x) (support x)
  have cs := Finset.sum_sq_le_sum_mul_sum_of_sq_le_mul (Finset.univ : Finset X)
    (f := f) (g := g) (r := fun x => |a x - b x|) (fun x _ => (h x).2)
    (fun x _ => mul_nonneg (by norm_num) (add_nonneg (joint.nonneg x)
      (mul_nonneg (by norm_num) (product.nonneg x)))) (fun x _ => (h x).1)
  have fs : ∑ x, f x = finiteKL a b := by
    simp [f, finiteKL, Finset.sum_add_distrib, Finset.sum_sub_distrib,
      show ∑ x, a x = 1 from joint.total, show ∑ x, b x = 1 from product.total]
  have gs : ∑ x, g x = 2 := by
    simp [g, Finset.sum_add_distrib, ← Finset.mul_sum,
      show ∑ x, a x = 1 from joint.total, show ∑ x, b x = 1 from product.total]
    norm_num
  rw [fs, gs] at cs
  have kl : 0 ≤ finiteKL a b := fs ▸ Finset.sum_nonneg (fun x _ => (h x).2)
  have tv : 0 ≤ totalVariation a b := by
    unfold totalVariation
    positivity
  have sq : Real.sqrt (finiteKL a b / 2) ^ 2 = finiteKL a b / 2 :=
    Real.sq_sqrt (by positivity)
  change totalVariation a b ≤ _
  by_contra! greater
  have squared := pow_lt_pow_left₀ greater (Real.sqrt_nonneg (finiteKL a b / 2)) (by decide : 2 ≠ 0)
  unfold totalVariation at squared
  nlinarith

end QBDMathlib.Ch05

#print axioms QBDMathlib.Ch05.spatial_cluster_decomposition
