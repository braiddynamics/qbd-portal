import QBDMathlib.Ch04.Defs

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

noncomputable section

variable {X Y : Type*} [Fintype X] [Fintype Y]

private theorem neg_mul_log_mul (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    -(a * b * Real.log (a * b)) =
      b * (-(a * Real.log a)) + a * (-(b * Real.log b)) := by
  rcases ha.eq_or_lt with zero | pos
  · simp [← zero]
  rcases hb.eq_or_lt with zero | positive
  · simp [← zero]
  rw [Real.log_mul pos.ne' positive.ne']
  ring

theorem trajectory_entropy_chain_rule (p : FiniteLaw X) (K : X → FiniteLaw Y) :
    shannonEntropy (fun xy : X × Y => p.weight xy.1 * (K xy.1).weight xy.2) =
      shannonEntropy p.weight + ∑ x, p.weight x * shannonEntropy (K x).weight := by
  unfold shannonEntropy
  rw [Fintype.sum_prod_type]
  calc
    _ = ∑ x, (-(p.weight x * Real.log (p.weight x)) +
        p.weight x * ∑ y, -((K x).weight y * Real.log ((K x).weight y))) := by
      apply Finset.sum_congr rfl
      intro x _
      simp_rw [neg_mul_log_mul _ _ (p.nonneg x) ((K x).nonneg _), Finset.sum_add_distrib,
        ← Finset.mul_sum, ← Finset.sum_mul, (K x).total, one_mul]
    _ = _ := Finset.sum_add_distrib

theorem trajectory_entropy_monotone (p : FiniteLaw X) (K : X → FiniteLaw Y) :
    shannonEntropy p.weight ≤
      shannonEntropy (fun xy : X × Y => p.weight xy.1 * (K xy.1).weight xy.2) := by
  rw [trajectory_entropy_chain_rule]
  apply le_add_of_nonneg_right
  apply Finset.sum_nonneg
  intro x _
  apply mul_nonneg (p.nonneg x)
  apply Finset.sum_nonneg
  intro y _
  have leOne : (K x).weight y ≤ 1 := by
    rw [← (K x).total]
    exact Finset.single_le_sum (fun z _ => (K x).nonneg z) (Finset.mem_univ y)
  exact neg_nonneg.mpr (mul_nonpos_of_nonneg_of_nonpos ((K x).nonneg y)
    (Real.log_nonpos ((K x).nonneg y) leOne))

private theorem relative_term_lower {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b)
    (support : 0 < a → 0 < b) : a - b ≤ a * Real.log (a / b) := by
  rcases ha.eq_or_lt with zero | pos
  · simpa [← zero] using (neg_nonpos.mpr hb)
  have bp := support pos
  have logBound := mul_le_mul_of_nonneg_left
    (Real.log_le_sub_one_of_pos (div_pos bp pos)) ha
  rw [Real.log_div bp.ne' pos.ne'] at logBound
  rw [Real.log_div pos.ne' bp.ne']
  have clear : a * (b / a - 1) = b - a := by field_simp
  rw [clear] at logBound
  linarith

/-- Log-sum inequality with the support condition for finite real KL. -/
theorem finite_log_sum (a b : X → ℝ) (ha : ∀ x, 0 ≤ a x) (hb : ∀ x, 0 ≤ b x)
    (support : ∀ x, 0 < a x → 0 < b x) :
    mass a * Real.log (mass a / mass b) ≤ finiteKL a b := by
  classical
  by_cases zero : mass a = 0
  · have zeroAt (x : X) : a x = 0 := by
      have bound : a x ≤ mass a := Finset.single_le_sum (fun y _ => ha y) (Finset.mem_univ x)
      linarith [ha x]
    simp [zero, finiteKL, zeroAt]
  have ap : 0 < mass a := lt_of_le_of_ne (Finset.sum_nonneg (fun x _ => ha x)) (Ne.symm zero)
  have bp : 0 < mass b := by
    by_contra! notPos
    have allZero : ∀ x, a x = 0 := by
      intro x
      have bound : b x ≤ mass b := Finset.single_le_sum (fun y _ => hb y) (Finset.mem_univ x)
      by_contra ne
      have := support x (lt_of_le_of_ne (ha x) (Ne.symm ne))
      linarith
    exact zero (by simp [mass, allZero])
  let ratio := mass a / mass b
  have ratioPos : 0 < ratio := div_pos ap bp
  have expand (x : X) :
      a x * Real.log (a x / (b x * ratio)) =
        a x * Real.log (a x / b x) - a x * Real.log ratio := by
    rcases (ha x).eq_or_lt with h | h
    · simp [← h]
    rw [show a x / (b x * ratio) = (a x / b x) / ratio by ring,
      Real.log_div (div_pos h (support x h)).ne' ratioPos.ne']
    ring
  have sumBound := Finset.sum_le_sum (s := (Finset.univ : Finset X)) (fun x _ =>
    relative_term_lower (ha x) (mul_nonneg (hb x) ratioPos.le)
      (fun positive => mul_pos (support x positive) ratioPos))
  simp_rw [expand, Finset.sum_sub_distrib, ← Finset.sum_mul] at sumBound
  change mass a - mass b * ratio ≤ finiteKL a b - mass a * Real.log ratio at sumBound
  have cancel : mass b * ratio = mass a := by dsimp [ratio]; field_simp
  rw [cancel, sub_self] at sumBound
  exact sub_nonneg.mp sumBound

theorem finite_kl_data_processing (p q : FiniteLaw X) (K : X → FiniteLaw Y)
    (support : ∀ x, 0 < p.weight x → 0 < q.weight x) :
    finiteKL (rowStep p.weight (fun x => (K x).weight))
      (rowStep q.weight (fun x => (K x).weight)) ≤ finiteKL p.weight q.weight := by
  unfold finiteKL
  calc
    _ ≤ ∑ y, ∑ x, (p.weight x * (K x).weight y) *
        Real.log ((p.weight x * (K x).weight y) / (q.weight x * (K x).weight y)) := by
      apply Finset.sum_le_sum
      intro y _
      apply finite_log_sum (fun x => p.weight x * (K x).weight y)
        (fun x => q.weight x * (K x).weight y)
      · intro x
        exact mul_nonneg (p.nonneg x) ((K x).nonneg y)
      · intro x
        exact mul_nonneg (q.nonneg x) ((K x).nonneg y)
      · intro x positive
        have pk : 0 < p.weight x := pos_of_mul_pos_left positive ((K x).nonneg y)
        have ky : 0 < (K x).weight y := pos_of_mul_pos_right positive (p.nonneg x)
        exact mul_pos (support x pk) ky
    _ = _ := by
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro x _
      calc
        _ = ∑ y, (p.weight x * Real.log (p.weight x / q.weight x)) * (K x).weight y := by
          apply Finset.sum_congr rfl
          intro y _
          by_cases zero : (K x).weight y = 0
          · simp [zero]
          · rw [mul_div_mul_right _ _ zero]
            ring
        _ = _ := by rw [← Finset.mul_sum, (K x).total, mul_one]

end

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.trajectory_entropy_chain_rule
#print axioms QBDMathlib.Ch04.trajectory_entropy_monotone
#print axioms QBDMathlib.Ch04.finite_log_sum
#print axioms QBDMathlib.Ch04.finite_kl_data_processing
