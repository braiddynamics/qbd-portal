module

public import Mathlib.Tactic
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Algebra.Order.Floor.Semiring

@[expose] public section

namespace QBDMathlib.Ch10

noncomputable section

def skExponent : ℝ := Real.log 5 / Real.log (3 / 2)
def skRatio (ε₀ ε : ℝ) : ℝ := Real.log (1 / ε) / Real.log (1 / ε₀)
def skDepth (ε₀ ε : ℝ) : ℕ := ⌈Real.log (skRatio ε₀ ε) / Real.log (3 / 2)⌉₊

theorem sk_refinement (errors : ℕ → ℝ) (lengths : ℕ → ℕ)
    (nonneg : ∀ j, 0 ≤ errors j)
    (errorStep : ∀ j, errors (j + 1) ≤ errors j ^ (3 / 2 : ℝ))
    (lengthStep : ∀ j, lengths (j + 1) ≤ 5 * lengths j)
    (k : ℕ) :
    errors k ≤ errors 0 ^ ((3 / 2 : ℝ)^k) ∧ lengths k ≤ 5^k * lengths 0 := by
  induction k with
  | zero => simp
  | succ k ih =>
    refine ⟨(errorStep k).trans ?_, (lengthStep k).trans ?_⟩
    · rw [pow_succ, Real.rpow_mul (nonneg 0)]
      exact Real.rpow_le_rpow (nonneg k) ih.1 (by norm_num)
    · rw [pow_succ', Nat.mul_assoc]
      exact Nat.mul_le_mul_left _ ih.2

theorem sk_approximation (ε₀ ε : ℝ) (hε : 0 < ε) (hbelow : ε < ε₀) (hbase : ε₀ < 1)
    (L₀ : ℕ) :
    ε₀ ^ ((3 / 2 : ℝ)^(skDepth ε₀ ε)) ≤ ε ∧
    ((5 ^ skDepth ε₀ ε * L₀ : ℕ) : ℝ) ≤
      5 * L₀ * (skRatio ε₀ ε) ^ skExponent := by
  have hb : 0 < ε₀ := hε.trans hbelow
  have ha : 0 < -Real.log ε₀ := neg_pos.mpr (Real.log_neg hb hbase)
  have hlog : Real.log ε < Real.log ε₀ := Real.log_lt_log hε hbelow
  have hratio : skRatio ε₀ ε = (-Real.log ε) / (-Real.log ε₀) := by
    simp [skRatio, one_div, Real.log_inv]
  have hB : 1 < skRatio ε₀ ε := by
    rw [hratio, lt_div_iff₀ ha, one_mul]
    linarith
  have hBp : 0 < skRatio ε₀ ε := zero_lt_one.trans hB
  have hα : 0 < Real.log (3 / 2) := Real.log_pos (by norm_num)
  let j := Real.log (skRatio ε₀ ε) / Real.log (3 / 2)
  have hj : 0 ≤ j := div_nonneg (Real.log_pos hB).le hα.le
  have hceil : j ≤ (skDepth ε₀ ε : ℝ) := Nat.le_ceil j
  have hceil' : (skDepth ε₀ ε : ℝ) < j + 1 := Nat.ceil_lt_add_one hj
  have hjB : j * Real.log (3 / 2) = Real.log (skRatio ε₀ ε) :=
    div_mul_cancel₀ _ hα.ne'
  have hpow : skRatio ε₀ ε ≤ (3 / 2 : ℝ)^skDepth ε₀ ε := by
    rw [← Real.rpow_natCast, Real.rpow_def_of_pos (by norm_num), ← Real.exp_log hBp,
      Real.exp_le_exp]
    calc
      _ = j * Real.log (3 / 2) := hjB.symm
      _ ≤ Real.log (3 / 2) * (skDepth ε₀ ε : ℝ) := by
        rw [mul_comm j]
        exact mul_le_mul_of_nonneg_left hceil hα.le
  constructor
  · rw [Real.rpow_def_of_pos hb, ← Real.le_log_iff_exp_le hε]
    have h := (div_le_iff₀ ha).mp (hratio ▸ hpow)
    linarith
  · have he : Real.log 5 * j = Real.log (skRatio ε₀ ε) * skExponent := by
      unfold skExponent j
      ring
    have hfive : (5 : ℝ)^skDepth ε₀ ε ≤ 5 * skRatio ε₀ ε ^ skExponent := by
      rw [← Real.rpow_natCast, Real.rpow_def_of_pos (by norm_num),
        Real.rpow_def_of_pos hBp]
      conv_rhs => rw [← Real.exp_log (show (0 : ℝ) < 5 by norm_num)]
      rw [← Real.exp_add, Real.exp_le_exp, ← he]
      nlinarith [mul_le_mul_of_nonneg_left hceil'.le (Real.log_pos (show (1 : ℝ) < 5 by norm_num)).le]
    push_cast
    rw [mul_right_comm (5 : ℝ)]
    exact mul_le_mul_of_nonneg_right hfive (Nat.cast_nonneg _)

theorem sk_exponent_enclosure : (3.96 : ℝ) < skExponent ∧ skExponent < 3.98 := by
  have loNat : (3 : ℕ)^198 < 5^50 * 2^198 := by decide +kernel
  have hiNat : (5 : ℕ)^50 * 2^199 < 3^199 := by decide +kernel
  have lo : (3 / 2 : ℝ)^198 < 5^50 := by
    rw [div_pow, div_lt_iff₀ (by positivity)]
    exact_mod_cast loNat
  have hi : (5 : ℝ)^50 < (3 / 2 : ℝ)^199 := by
    rw [div_pow, lt_div_iff₀ (by positivity)]
    exact_mod_cast hiNat
  have loglo := Real.log_lt_log (by positivity) lo
  have loghi := Real.log_lt_log (by positivity) hi
  rw [Real.log_pow, Real.log_pow] at loglo loghi
  have h : 0 < Real.log (3 / 2) := Real.log_pos (by norm_num)
  unfold skExponent
  constructor
  · apply (lt_div_iff₀ h).2
    norm_num at loglo
    linarith
  · apply (div_lt_iff₀ h).2
    norm_num at loghi
    linarith

theorem solovay_kitaev_bound (errors : ℕ → ℝ) (lengths : ℕ → ℕ)
    (nonneg : ∀ j, 0 ≤ errors j)
    (errorStep : ∀ j, errors (j + 1) ≤ errors j ^ (3 / 2 : ℝ))
    (lengthStep : ∀ j, lengths (j + 1) ≤ 5 * lengths j)
    (ε : ℝ) (hε : 0 < ε) (hbelow : ε < errors 0) (hbase : errors 0 < 1) :
    errors (skDepth (errors 0) ε) ≤ ε ∧
    (lengths (skDepth (errors 0) ε) : ℝ) ≤
      5 * lengths 0 * (skRatio (errors 0) ε) ^ skExponent := by
  obtain ⟨he, hl⟩ := sk_refinement errors lengths nonneg errorStep lengthStep (skDepth (errors 0) ε)
  obtain ⟨he', hl'⟩ := sk_approximation (errors 0) ε hε hbelow hbase (lengths 0)
  exact ⟨he.trans he', (Nat.cast_le.mpr hl).trans hl'⟩

end
end QBDMathlib.Ch10
