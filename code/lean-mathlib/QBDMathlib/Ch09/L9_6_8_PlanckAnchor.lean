module

public import QBDMathlib.Ch09.L9_5_2_TensionVerification

@[expose] public section

namespace QBDMathlib.Ch09

noncomputable section

def planckMass : ℝ := 1.22 * 10 ^ 19

def anchoredMass (A c μ : ℝ) : ℝ := A * planckMass * Real.exp (-(c / μ))

theorem planck_anchor_monotonicity {A c μ : ℝ} (hA : 0 < A) (hc : 0 < c) (hμ : 0 < μ) :
    StrictMono (fun a => anchoredMass a c μ) ∧
    StrictMonoOn (fun t => anchoredMass A c t) (Set.Ioi 0) ∧
    StrictAnti (fun b => anchoredMass A b μ) := by
  have hp : 0 < planckMass := by unfold planckMass; positivity
  refine ⟨?_, ?_, ?_⟩
  · intro a b h
    unfold anchoredMass
    exact mul_lt_mul_of_pos_right (mul_lt_mul_of_pos_right h hp) (Real.exp_pos _)
  · intro a ha b hb h
    unfold anchoredMass
    apply mul_lt_mul_of_pos_left _ (mul_pos hA hp)
    apply Real.exp_lt_exp.mpr
    exact neg_lt_neg (div_lt_div_of_pos_left hc ha h)
  · intro a b h
    unfold anchoredMass
    apply mul_lt_mul_of_pos_left _ (mul_pos hA hp)
    exact Real.exp_lt_exp.mpr (neg_lt_neg (div_lt_div_of_pos_right h hμ))

theorem exp_69_bounds : (990 : ℝ) < Real.exp (6.9) ∧ Real.exp (6.9) < 995 := by
  have h := exp_taylor8_error (x := (6.9 : ℝ) / 8) (by norm_num)
  obtain ⟨hu, hl⟩ := abs_sub_le_iff.mp h
  norm_num [Finset.sum_range_succ, Nat.factorial] at hu hl
  have ha : (2.36905 : ℝ) < Real.exp ((6.9 : ℝ) / 8) := by linarith
  have hb : Real.exp ((6.9 : ℝ) / 8) < 2.36909 := by linarith
  have he : Real.exp (6.9 : ℝ) = Real.exp ((6.9 : ℝ) / 8) ^ (8 : ℕ) := by
    rw [← Real.exp_nat_mul]
    congr 1
    norm_num
  rw [he]
  constructor
  · exact lt_trans (by norm_num : (990 : ℝ) < (2.36905 : ℝ) ^ (8 : ℕ))
      (pow_lt_pow_left₀ ha (by norm_num) (by decide))
  · exact lt_trans (pow_lt_pow_left₀ hb (Real.exp_pos _).le (by decide))
      (by norm_num : (2.36909 : ℝ) ^ (8 : ℕ) < 995)

theorem planck_anchor_enclosure :
    1.22 * (10 : ℝ)^16 < anchoredMass 1 2.76 0.40 ∧
      anchoredMass 1 2.76 0.40 < 1.24 * (10 : ℝ)^16 := by
  have he : 0 < Real.exp (6.9 : ℝ) := Real.exp_pos _
  unfold anchoredMass
  rw [one_mul, show (2.76 : ℝ) / 0.40 = 6.9 by norm_num, Real.exp_neg, ← div_eq_mul_inv]
  constructor
  · apply (lt_div_iff₀ he).2
    unfold planckMass
    linarith [exp_69_bounds.2]
  · apply (div_lt_iff₀ he).2
    unfold planckMass
    linarith [exp_69_bounds.1]

end

end QBDMathlib.Ch09
