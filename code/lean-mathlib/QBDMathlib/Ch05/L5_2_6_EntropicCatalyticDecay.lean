module

public import QBDMathlib.Ch05.Defs

@[expose] public section

namespace QBDMathlib.Ch05

theorem entropic_catalytic_decay (catalysis density : ℝ) :
    baselineDeletionFlux catalysis density = (1 / 2) * density + 3 * catalysis * density ^ 2 := by
  unfold baselineDeletionFlux
  ring

/-- Multiplication of the quadratic exponential approximation by the baseline flux
gives the claimed cubic polynomial and an explicit quartic term. -/
theorem deletion_taylor_polynomial (friction catalysis density : ℝ) :
    baselineDeletionFlux catalysis density *
      (1 - 6 * friction * density + 18 * friction ^ 2 * density ^ 2) =
      (1 / 2) * density + 3 * (catalysis - friction) * density ^ 2 +
        (9 * friction ^ 2 - 18 * catalysis * friction) * density ^ 3 +
        54 * catalysis * friction ^ 2 * density ^ 4 := by
  unfold baselineDeletionFlux
  ring

/-- Fourth-order control of the damped flux using Mathlib's exponential remainder. -/
theorem damped_deletion_remainder (friction catalysis density : ℝ)
    (near : |density| ≤ 1) (exponentNear : |-6 * friction * density| ≤ 1) :
    |dampedDeletionFlux friction catalysis density -
      ((1 / 2) * density + 3 * (catalysis - friction) * density ^ 2 +
        (9 * friction ^ 2 - 18 * catalysis * friction) * density ^ 3)| ≤
      ((1 / 2 + 3 * |catalysis|) * (|-6 * friction| ^ 3 * (2 / 9)) +
        |54 * catalysis * friction ^ 2|) * |density| ^ 4 := by
  let x := -6 * friction * density
  let q := 1 - 6 * friction * density + 18 * friction ^ 2 * density ^ 2
  have expBound : |Real.exp x - q| ≤ |x| ^ 3 * (2 / 9) := by
    have h := Real.exp_bound (x := x) exponentNear (n := 3) (by decide)
    norm_num [Finset.sum_range_succ] at h
    convert h using 2
    dsimp [q, x]
    ring
  have baseBound : |baselineDeletionFlux catalysis density| ≤
      (1 / 2 + 3 * |catalysis|) * |density| := by
    rw [entropic_catalytic_decay, show (1 / 2 : ℝ) * density + 3 * catalysis * density ^ 2 =
      (1 / 2 + 3 * catalysis * density) * density by ring, abs_mul]
    apply mul_le_mul_of_nonneg_right _ (abs_nonneg _)
    calc
      _ ≤ |(1 / 2 : ℝ)| + |3 * catalysis * density| := abs_add_le _ _
      _ ≤ _ := by
        rw [abs_mul, abs_mul, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 1 / 2),
          abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 3)]
        linarith [mul_le_mul_of_nonneg_left near
          (show 0 ≤ 3 * |catalysis| by positivity)]
  have main := mul_le_mul baseBound expBound (abs_nonneg _) (by positivity)
  have polynomial := deletion_taylor_polynomial friction catalysis density
  change baselineDeletionFlux catalysis density * q = _ at polynomial
  have split : dampedDeletionFlux friction catalysis density -
      ((1 / 2) * density + 3 * (catalysis - friction) * density ^ 2 +
        (9 * friction ^ 2 - 18 * catalysis * friction) * density ^ 3) =
      baselineDeletionFlux catalysis density * (Real.exp x - q) +
        (54 * catalysis * friction ^ 2) * density ^ 4 := by
    rw [dampedDeletionFlux, show QBDMathlib.Ch04.additionTension friction (6 * density) =
      Real.exp x by unfold QBDMathlib.Ch04.additionTension; congr 1; dsimp [x]; ring]
    linear_combination polynomial
  rw [split]
  calc
    _ ≤ |baselineDeletionFlux catalysis density * (Real.exp x - q)| +
        |(54 * catalysis * friction ^ 2) * density ^ 4| := abs_add_le _ _
    _ ≤ _ := by
      rw [abs_mul, abs_mul, abs_pow]
      dsimp [x] at main
      rw [abs_mul, mul_pow] at main
      refine (add_le_add main (le_refl (|54 * catalysis * friction ^ 2| * |density| ^ 4))).trans_eq ?_
      ring

end QBDMathlib.Ch05

#print axioms QBDMathlib.Ch05.entropic_catalytic_decay
#print axioms QBDMathlib.Ch05.deletion_taylor_polynomial
#print axioms QBDMathlib.Ch05.damped_deletion_remainder
