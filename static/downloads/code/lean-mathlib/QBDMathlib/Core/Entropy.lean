module

public import Mathlib.Analysis.SpecialFunctions.Log.Base

@[expose] public section

namespace QBDMathlib

noncomputable section

variable {X Y : Type*} [Fintype X] [Fintype Y]

/-- A finite outcome law with real probabilities. -/
structure FiniteLaw (Ω : Type*) [Fintype Ω] where
  weight : Ω → ℝ
  nonneg : ∀ x, 0 ≤ weight x
  total : ∑ x, weight x = 1

/-- Total real mass of a finite weight function. -/
def mass (p : X → ℝ) : ℝ := ∑ x, p x

/-- Natural-logarithm Shannon entropy on a finite type. -/
def shannonEntropy (p : X → ℝ) : ℝ :=
  ∑ x, -(p x * Real.log (p x))

/-- Shannon entropy as the negation of the positive-log product sum. -/
theorem shannonEntropy_eq_neg_sum (p : X → ℝ) :
    shannonEntropy p = -∑ x, p x * Real.log (p x) := by
  simp [shannonEntropy]

/-- Finite Kullback-Leibler divergence (natural logarithm). -/
def finiteKL (p q : X → ℝ) : ℝ :=
  ∑ x, p x * Real.log (p x / q x)

private theorem neg_mul_log_mul (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    -(a * b * Real.log (a * b)) =
      b * (-(a * Real.log a)) + a * (-(b * Real.log b)) := by
  rcases ha.eq_or_lt with zero | pos
  · simp [← zero]
  rcases hb.eq_or_lt with zero | positive
  · simp [← zero]
  rw [Real.log_mul pos.ne' positive.ne']
  ring

/-- Chain rule for the Shannon entropy of a joint finite law factored by a kernel. -/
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

/-- Monotonicity of finite joint Shannon entropy under kernel extension. -/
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

end

end QBDMathlib
