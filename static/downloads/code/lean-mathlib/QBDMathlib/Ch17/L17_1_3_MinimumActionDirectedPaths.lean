module
public import QBDMathlib.Ch17.Defs
@[expose] public section

open Filter QBD.Ch17
open scoped Topology

namespace QBDMathlib.Ch17

theorem real_pathAction_minimizer (μ : ℝ) (hμ : 0 < μ) (p : DirectedPath edge s t) :
    (∀ q : DirectedPath edge s t, μ * p.length ≤ μ * q.length) ↔
      ∀ q : DirectedPath edge s t, p.length ≤ q.length := by
  simp only [mul_le_mul_iff_right₀ hμ, Nat.cast_le]

theorem exact_diamond :
    diamondMul diamond diamond .s .t = 2 ∧
    diamondMul (diamondMul diamond diamond) diamond = fun _ _ => 0 :=
  ⟨diamond_square, diamond_cube⟩

theorem excess_majorant (C gap : ℝ) (hg : 0 < gap) :
    HasSum (fun k : ℕ => C * Real.exp (-gap * (k+1))) (C / (Real.exp gap - 1)) := by
  let r := Real.exp (-gap)
  have hr₀ : 0 < r := Real.exp_pos _
  have hr₁ : r < 1 := Real.exp_lt_one_iff.mpr (by linarith)
  have hs := (hasSum_geometric_of_lt_one hr₀.le hr₁).mul_left (C * r)
  have hE : Real.exp gap ≠ 0 := (Real.exp_pos _).ne'
  have hE₁ : Real.exp gap - 1 ≠ 0 := sub_ne_zero.mpr (Real.one_lt_exp_iff.mpr hg).ne'
  convert hs using 1
  · ext k
    rw [mul_add, mul_one, Real.exp_add, mul_comm (-gap) (k : ℝ), Real.exp_nat_mul]
    dsimp [r]
    ring
  · dsimp [r]
    rw [Real.exp_neg]
    field_simp

theorem excess_weight_bound (C gap : ℝ) (hg : 0 < gap) (weights : ℕ → ℝ)
    (h₀ : ∀ k, 0 ≤ weights k) (hC : ∀ k, weights k ≤ C * Real.exp (-gap * (k+1))) :
    Summable weights ∧ (∑' k, weights k) ≤ C / (Real.exp gap - 1) := by
  have hs := excess_majorant C gap hg
  have hw := Summable.of_nonneg_of_le h₀ hC hs.summable
  exact ⟨hw, hs.tsum_eq ▸ hw.tsum_le_tsum hC hs.summable⟩

theorem weighted_path_tail (C μ s : ℝ) (hgap : s < μ) (counts : ℕ → ℝ)
    (hn : ∀ k, 0 ≤ counts k) (hc : ∀ k, counts k ≤ C * Real.exp (s * (k+1))) :
    Summable (fun k : ℕ => counts k * Real.exp (-μ * (k+1))) ∧
      (∑' k : ℕ, counts k * Real.exp (-μ * (k+1))) ≤ C / (Real.exp (μ-s) - 1) := by
  apply excess_weight_bound C (μ-s) (sub_pos.mpr hgap)
  · intro k
    exact mul_nonneg (hn k) (Real.exp_nonneg _)
  · intro k
    calc
      _ ≤ (C * Real.exp (s * (k+1))) * Real.exp (-μ * (k+1)) :=
        mul_le_mul_of_nonneg_right (hc k) (Real.exp_nonneg _)
      _ = _ := by
        rw [mul_assoc, ← Real.exp_add]
        congr 2
        ring

theorem excess_fraction_limit (C : ℝ) (R : ℝ → ℝ)
    (hR : ∀ g > 0, 0 ≤ R g ∧ R g ≤ C / (Real.exp g - 1)) :
    Tendsto (fun g => R g / (1 + R g)) atTop (𝓝 0) := by
  have hden : Tendsto (fun g => Real.exp g - 1) atTop atTop :=
    tendsto_atTop.2 fun b => by
      filter_upwards [(tendsto_atTop.1 Real.tendsto_exp_atTop) (b + 1)] with g hg'
      change b ≤ Real.exp g - 1
      linarith
  have hbound : Tendsto (fun g => C / (Real.exp g - 1)) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop hden
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hbound ?_ ?_
  · filter_upwards [eventually_gt_atTop (0 : ℝ)] with g hg
    have := (hR g hg).1
    positivity
  · filter_upwards [eventually_gt_atTop (0 : ℝ)] with g hg
    obtain ⟨h₀, h₁⟩ := hR g hg
    exact (div_le_self h₀ (by linarith)).trans h₁

end QBDMathlib.Ch17
