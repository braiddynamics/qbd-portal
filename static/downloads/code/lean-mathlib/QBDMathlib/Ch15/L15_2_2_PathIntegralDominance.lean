module

public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Tactic

@[expose] public section

namespace QBDMathlib.Ch15

open scoped BigOperators

private theorem exponential_term (C s μ α : ℝ) (hα : α = μ - s) (N n : ℕ) :
    C * Real.exp (s * (N + n : ℕ)) * Real.exp (-μ * (N + n : ℕ)) =
      (C * Real.exp (-α * N)) * Real.exp (-α) ^ n := by
  rw [mul_assoc, ← Real.exp_add, ← Real.exp_nat_mul, mul_assoc, ← Real.exp_add]
  congr 2
  push_cast
  rw [hα]
  ring

theorem exponential_tail (C s μ : ℝ) (α : ℝ) (hα : α = μ - s) (hp : 0 < α) (N : ℕ) :
    (∑' n : ℕ, C * Real.exp (s * (N + n : ℕ)) * Real.exp (-μ * (N + n : ℕ))) =
      C * Real.exp (-α * N) / (1 - Real.exp (-α)) := by
  simp_rw [exponential_term C s μ α hα N]
  rw [tsum_mul_left, tsum_geometric_of_lt_one (Real.exp_nonneg _), div_eq_mul_inv]
  simpa only [Real.exp_lt_one_iff] using neg_lt_zero.mpr hp

theorem bulk_tail_of_counts (counts : ℕ → ℕ) (C s μ : ℝ) (N : ℕ) (hα : 0 < μ - s)
    (hg : ∀ L ≥ N, (counts L : ℝ) ≤ C * Real.exp (s * L)) :
    (∑' n : ℕ, (counts (N + n) : ℝ) * Real.exp (-μ * (N + n : ℕ))) ≤
      C * Real.exp (-(μ - s) * N) / (1 - Real.exp (-(μ - s))) := by
  let envelope := fun n : ℕ => C * Real.exp (s * (N + n : ℕ)) * Real.exp (-μ * (N + n : ℕ))
  have he : Summable envelope := by
    dsimp [envelope]
    simp_rw [exponential_term C s μ (μ - s) rfl N]
    exact (summable_geometric_of_lt_one (Real.exp_nonneg _)
      (Real.exp_lt_one_iff.mpr (neg_neg_of_pos hα))).mul_left _
  have hle (n : ℕ) : (counts (N + n) : ℝ) * Real.exp (-μ * (N + n : ℕ)) ≤ envelope n :=
    mul_le_mul_of_nonneg_right (hg (N + n) (Nat.le_add_right N n)) (Real.exp_nonneg _)
  exact ((Summable.of_nonneg_of_le (fun _ => by positivity) hle he).tsum_le_tsum hle he).trans_eq
    (exponential_tail C s μ (μ - s) rfl hα N)

noncomputable def minWeight (n μ d : ℝ) : ℝ := n * Real.exp (-μ * d)

noncomputable def tailConstant (C s d n α : ℝ) : ℝ :=
  C * Real.exp (s * d) / (n * (1 - Real.exp (-α)))

theorem bulk_ratio {A C s μ N d n : ℝ} (hn : 0 < n) (hα : 0 < μ - s)
    (h : A ≤ C * Real.exp (-(μ - s) * N) / (1 - Real.exp (-(μ - s)))) :
    A / minWeight n μ d ≤ tailConstant C s d n (μ - s) * Real.exp (-(μ - s) * (N - d)) := by
  refine (div_le_div_of_nonneg_right h (by unfold minWeight; positivity)).trans_eq ?_
  have hden : 0 < 1 - Real.exp (-(μ - s)) := sub_pos.mpr (Real.exp_lt_one_iff.mpr (by linarith))
  unfold minWeight tailConstant
  have he : Real.exp (s * d) * Real.exp (-(μ - s) * (N - d)) * Real.exp (-μ * d) =
      Real.exp (-(μ - s) * N) := by
    rw [← Real.exp_add, ← Real.exp_add]
    congr 1
    ring
  simp only [neg_mul] at he ⊢
  field_simp
  linear_combination -C * he

theorem uniform_tail_bound {C C' s s' d d' N n α α' : ℝ}
    (hC₀ : 0 ≤ C) (hC : C ≤ C') (hs₀ : 0 ≤ s) (hs : s ≤ s')
    (hd₀ : 0 ≤ d) (hd : d ≤ d') (hN : d' ≤ N) (hn : 1 ≤ n)
    (hα₀ : 0 < α') (hα : α' ≤ α) :
    tailConstant C s d n α * Real.exp (-α * (N - d)) ≤
      tailConstant C' s' d' 1 α' * Real.exp (-α' * (N - d')) := by
  have hC' := hC₀.trans hC
  have hden : 0 < 1 - Real.exp (-α') := sub_pos.mpr (Real.exp_lt_one_iff.mpr (by linarith))
  have hex : Real.exp (-α) ≤ Real.exp (-α') := Real.exp_le_exp.mpr (by linarith)
  have hnum : C * Real.exp (s * d) ≤ C' * Real.exp (s' * d') :=
    mul_le_mul hC (Real.exp_le_exp.mpr (mul_le_mul hs hd hd₀ (hs₀.trans hs))) (by positivity) hC'
  have hden' : 1 - Real.exp (-α') ≤ n * (1 - Real.exp (-α)) := by
    simpa using mul_le_mul hn (sub_le_sub_left hex 1) hden.le (by linarith)
  have hrate : α' * (N - d') ≤ α * (N - d) :=
    mul_le_mul hα (sub_le_sub_left hd N) (sub_nonneg.mpr hN) (hα₀.le.trans hα)
  unfold tailConstant
  rw [one_mul]
  exact mul_le_mul (div_le_div₀ (by positivity) hnum hden hden')
    (Real.exp_le_exp.mpr (by linarith only [hrate, neg_mul α (N - d), neg_mul α' (N - d')]))
    (by positivity) (by positivity)

theorem explicit_tail_threshold {N d K ε α : ℝ} (hK : 0 < K) (hε : 0 < ε)
    (hα : 0 < α) (h : d + max 0 (Real.log (K / ε) / α) ≤ N) :
    K * Real.exp (-α * (N - d)) ≤ ε := by
  have hlog : Real.log (K / ε) / α ≤ N - d :=
    (le_max_right _ _).trans (le_sub_iff_add_le.mpr (by simpa only [add_comm] using h))
  have hmul := (div_le_iff₀ hα).mp hlog
  rw [mul_comm (N - d) α] at hmul
  have he := Real.exp_le_exp.mpr hmul
  rw [Real.exp_log (by positivity)] at he
  have hneg := mul_le_mul_of_nonneg_right he (Real.exp_nonneg (-(α * (N - d))))
  rw [← Real.exp_add, add_neg_cancel, Real.exp_zero] at hneg
  rw [neg_mul, ← div_le_one hε]
  calc
    K * Real.exp (-(α * (N - d))) / ε =
        K / ε * Real.exp (-(α * (N - d))) := by ring
    _ ≤ 1 := hneg

theorem detour_ratio (counts : ℕ → ℝ) {n μ : ℝ} (hn : n ≠ 0) (d : ℕ) :
    (∑' j : ℕ, counts (d + (j + 1)) * Real.exp (-μ * (d + (j + 1) : ℕ))) /
      minWeight n μ d =
      ∑' j : ℕ, (counts (d + (j + 1)) / n) * Real.exp (-μ * (j + 1 : ℕ)) := by
  unfold minWeight
  rw [← tsum_div_const]
  apply tsum_congr
  intro j
  push_cast
  rw [mul_add, Real.exp_add]
  have hne := Real.exp_ne_zero (-μ * d)
  field_simp

end QBDMathlib.Ch15
