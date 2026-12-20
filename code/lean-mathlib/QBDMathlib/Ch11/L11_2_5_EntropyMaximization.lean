module

public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.LinearCombination

@[expose] public section

namespace QBDMathlib.Ch11

noncomputable def entropy (a b : ℝ) : ℝ :=
  -a * Real.log a - 2 * b * Real.log b

private theorem entropy_term {x : ℝ} (hx : 0 < x) :
    x * Real.log ((1/3) / x) ≤ 1/3 - x := by
  have h := mul_le_mul_of_nonneg_left
    (Real.log_le_sub_one_of_pos (div_pos (by norm_num : (0 : ℝ) < 1/3) hx)) hx.le
  calc
    _ ≤ x * ((1/3) / x - 1) := h
    _ = _ := by field_simp

private theorem entropy_term_strict {x : ℝ} (hx : 0 < x) (he : x ≠ 1/3) :
    x * Real.log ((1/3) / x) < 1/3 - x := by
  have hd : (1/3 : ℝ) / x ≠ 1 := by
    intro h
    apply he
    have := (div_eq_iff hx.ne').mp h
    linarith
  calc
    _ < x * ((1/3) / x - 1) := mul_lt_mul_of_pos_left (Real.log_lt_sub_one_of_pos
      (div_pos (by norm_num) hx) hd) hx
    _ = _ := by field_simp

theorem entropy_maximization {a b : ℝ} (ha : 0 < a) (hb : 0 < b)
    (hn : a + 2*b = 1) :
    entropy a b ≤ Real.log 3 ∧
      (entropy a b = Real.log 3 ↔ a = 1/3 ∧ b = 1/3) := by
  have hlog (x : ℝ) (hx : 0 < x) :
      Real.log ((1/3) / x) = -Real.log 3 - Real.log x := by
    rw [Real.log_div (by norm_num) hx.ne', one_div, Real.log_inv]
  have hid : entropy a b - Real.log 3 =
      a * Real.log ((1/3) / a) + 2*b * Real.log ((1/3) / b) := by
    rw [hlog a ha, hlog b hb]
    unfold entropy
    linear_combination Real.log 3 * hn
  have h₁ := entropy_term ha
  have h₂ := entropy_term hb
  constructor
  · linarith
  · constructor
    · intro he
      by_contra h
      have hne : a ≠ 1/3 := fun h' => h ⟨h', by linarith⟩
      linarith [entropy_term_strict ha hne]
    · rintro ⟨rfl, rfl⟩
      norm_num at hid
      linarith

end QBDMathlib.Ch11
