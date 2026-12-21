module

public import QBD.Ch06.L6_4_4_GlobalUnwindingBarrier
public import QBDMathlib.Ch06.Defs
public import Mathlib.Algebra.Order.Floor.Semiring

@[expose] public section

namespace QBDMathlib.Ch06

theorem traversal_distance {advance start finish : ℝ} {count : Nat}
    (path : Traversal advance count start finish) :
    finish - start ≤ (count : ℝ) * advance := by
  induction path with
  | nil => simp
  | @cons y x count _ bound _ ih =>
    rw [Nat.cast_add, Nat.cast_one, add_mul, one_mul]
    linarith [le_abs_self (y - x)]

theorem traversal_step_bound {advance length : ℝ} (path : EscapePath advance length)
    (positive : 0 < advance) : ⌈length / advance⌉₊ ≤ path.weights.length := by
  apply Nat.ceil_le.mpr
  apply (div_le_iff₀ positive).mpr
  simpa using traversal_distance path.traversal

private theorem product_step_bound (ε : ℝ) (weights : List ℝ)
    (conditional : ∀ p ∈ weights, 0 ≤ p ∧ p ≤ Real.exp (-ε)) :
    weights.prod ≤ Real.exp (-ε * (weights.length : ℝ)) := by
  induction weights with
  | nil => simp
  | cons p tail ih =>
    have ht : ∀ q ∈ tail, 0 ≤ q ∧ q ≤ Real.exp (-ε) :=
      fun q hq => conditional q (List.mem_cons_of_mem p hq)
    have h := (conditional p (List.mem_cons_self ..)).2
    simp only [List.prod_cons, List.length_cons, Nat.cast_add, Nat.cast_one, mul_add,
      mul_one, Real.exp_add]
    rw [mul_comm (Real.exp (-ε * (tail.length : ℝ))) (Real.exp (-ε))]
    exact mul_le_mul h (ih ht) (List.prod_nonneg (fun q hq => (ht q hq).1)) (Real.exp_nonneg _)

theorem global_unwinding_barrier {advance length ε : ℝ} (path : EscapePath advance length)
    (positive : 0 < advance) (penalty : 0 ≤ ε)
    (conditional : ∀ p ∈ path.weights, 0 ≤ p ∧ p ≤ Real.exp (-ε)) :
    ⌈length / advance⌉₊ ≤ path.weights.length ∧
      path.weight ≤ Real.exp (-ε * (⌈length / advance⌉₊ : ℝ)) := by
  have count := traversal_step_bound path positive
  refine ⟨count, (product_step_bound ε path.weights conditional).trans ?_⟩
  exact Real.exp_le_exp.mpr
    (mul_le_mul_of_nonpos_left (by exact_mod_cast count) (neg_nonpos.mpr penalty))

/-- Positive energy increments dominate the total signed gain up to any peak. -/
theorem thermal_peak_bound (before after : List ℝ) {temperature : ℝ} (warm : 0 < temperature) :
    before.sum / temperature ≤
      (((before ++ after).map (fun gain => max gain 0)).sum) / temperature := by
  apply div_le_div_of_nonneg_right _ warm.le
  rw [List.map_append, List.sum_append]
  have beforeBound : ∀ xs : List ℝ, xs.sum ≤ (xs.map (fun gain => max gain 0)).sum := by
    intro xs
    induction xs with
    | nil => exact le_rfl
    | cons x xs ih => simp only [List.sum_cons, List.map_cons]; exact add_le_add (le_max_left _ _) ih
  have afterBound : 0 ≤ (after.map (fun gain => max gain 0)).sum :=
    List.sum_nonneg (by
      intro x hx
      obtain ⟨_, _, rfl⟩ := List.mem_map.mp hx
      exact le_max_right _ _)
  linarith [beforeBound before]

open Filter Asymptotics in
theorem logarithmic_horizon_below_linear {radius scale : ℝ}
    (radiusPos : 0 < radius) (scalePos : 0 < scale) :
    ∀ᶠ n : ℝ in atTop, radius * Real.log n < scale * n := by
  have little := Real.isLittleO_log_id_atTop.bound
    (show 0 < scale / (2 * radius) by positivity)
  filter_upwards [little, eventually_ge_atTop (1 : ℝ)] with n h hn
  have np : 0 < n := zero_lt_one.trans_le hn
  rw [id_eq, Real.norm_eq_abs, Real.norm_eq_abs, abs_of_nonneg (Real.log_nonneg hn),
    abs_of_pos np] at h
  have cleared := (le_div_iff₀ (show 0 < 2 * radius by positivity)).mp (by
    calc
      Real.log n ≤ (scale / (2 * radius)) * n := h
      _ = (scale * n) / (2 * radius) := by ring)
  nlinarith [mul_pos scalePos np]

/-- Each conditional weight accounts for one edit in the supplied chain. -/
theorem unwinding_edit_path_bound {a b : QBD.Ch06.BraidWord n} (weights : List ℝ) {ε : ℝ}
    (chain : QBD.Ch06.LocalEditChain weights.length a b) (zero : QBD.Ch06.writhe b = 0)
    (penalty : 0 ≤ ε) (conditional : ∀ p ∈ weights, 0 ≤ p ∧ p ≤ Real.exp (-ε)) :
    weights.prod ≤ Real.exp (-ε * ((QBD.Ch06.writhe a).natAbs : ℝ)) := by
  have count := QBD.Ch06.unwinding_steps_ge_writhe chain zero
  refine (product_step_bound ε weights conditional).trans (Real.exp_le_exp.mpr ?_)
  exact mul_le_mul_of_nonpos_left (by exact_mod_cast count) (neg_nonpos.mpr penalty)

end QBDMathlib.Ch06

#print axioms QBDMathlib.Ch06.traversal_step_bound
#print axioms QBDMathlib.Ch06.global_unwinding_barrier
#print axioms QBDMathlib.Ch06.thermal_peak_bound
#print axioms QBDMathlib.Ch06.logarithmic_horizon_below_linear
#print axioms QBDMathlib.Ch06.unwinding_edit_path_bound
