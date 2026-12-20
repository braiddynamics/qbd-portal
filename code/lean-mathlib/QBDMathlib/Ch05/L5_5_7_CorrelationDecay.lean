module

public import QBDMathlib.Ch05.L5_1_3_CorrelationDecay
public import Mathlib.Algebra.BigOperators.Field

@[expose] public section

open QBDMathlib.Ch04 Filter
open scoped BigOperators Topology

namespace QBDMathlib.Ch05

theorem covariance_decay (terms : ℕ → ℝ) (covariance A D p : ℝ) (start : ℕ)
    (Dlarge : 2 ≤ D) (pnonneg : 0 ≤ p) (subcritical : (D - 1) * p < 1)
    (summable : Summable terms) (domination : |covariance| ≤ ∑' n, terms n)
    (perLength : ∀ n, terms n ≤ D * (D - 1) ^ (start + n) * (A * p ^ (start + n + 1))) :
    |covariance| ≤ A * D * p * ((D - 1) * p) ^ start / (1 - (D - 1) * p) :=
  correlation_decay terms _ A D p start Dlarge pnonneg subcritical summable domination perLength

theorem controlled_fluctuations {N : ℕ} (nonempty : 0 < N)
    (covariance : Fin N → Fin N → ℝ) (C : ℝ)
    (rowBound : ∀ x, ∑ y, |covariance x y| ≤ C) :
    (∑ x, ∑ y, covariance x y) / (N : ℝ) ^ 2 ≤ C / N := by
  have hN : (0 : ℝ) < N := by exact_mod_cast nonempty
  have hb (x : Fin N) : ∑ y, covariance x y ≤ C :=
    (Finset.sum_le_sum (fun y _ => le_abs_self (covariance x y))).trans (rowBound x)
  have total := Finset.sum_le_sum (s := (Finset.univ : Finset (Fin N))) (fun x _ => hb x)
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at total
  calc
    _ ≤ ((N : ℝ) * C) / (N : ℝ) ^ 2 := div_le_div_of_nonneg_right total (sq_nonneg _)
    _ = _ := by field_simp

/-- Finite Chebyshev bound for a centered empirical average. -/
theorem controlled_fluctuations_tail {Ω : Type*} [Fintype Ω] {N : ℕ} (nonempty : 0 < N)
    (law : FiniteLaw Ω) (centeredAverage : Ω → ℝ) (covariance : Fin N → Fin N → ℝ)
    (C threshold : ℝ) (positive : 0 < threshold)
    (rowBound : ∀ x, ∑ y, |covariance x y| ≤ C)
    (variance : ∑ ω, law.weight ω * (centeredAverage ω) ^ 2 =
      (∑ x, ∑ y, covariance x y) / (N : ℝ) ^ 2) :
    (∑ ω, if threshold ≤ |centeredAverage ω| then law.weight ω else 0) ≤
      C / (N : ℝ) / threshold ^ 2 := by
  apply (le_div_iff₀ (sq_pos_of_pos positive)).2
  calc
    _ ≤ ∑ ω, law.weight ω * (centeredAverage ω) ^ 2 := by
      rw [Finset.sum_mul]
      apply Finset.sum_le_sum
      intro ω _
      by_cases hit : threshold ≤ |centeredAverage ω|
      · rw [ite_eq_left hit, ← sq_abs (centeredAverage ω)]
        exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ positive.le hit 2) (law.nonneg ω)
      · simp [hit, mul_nonneg (law.nonneg ω) (sq_nonneg (centeredAverage ω))]
    _ ≤ _ := by rw [variance]; exact controlled_fluctuations nonempty covariance C rowBound

/-- The two-sided deviation probabilities tend to zero at every fixed positive threshold. -/
theorem controlled_fluctuations_in_probability (Ω : ℕ → Type*) [∀ n, Fintype (Ω n)]
    (law : ∀ n, FiniteLaw (Ω n)) (average : ∀ n, Ω n → ℝ)
    (covariance : ∀ n, Fin n → Fin n → ℝ) (C threshold : ℝ) (positive : 0 < threshold)
    (rowBound : ∀ n x, ∑ y, |covariance n x y| ≤ C)
    (variance : ∀ n, ∑ ω, (law n).weight ω * (average n ω) ^ 2 =
      (∑ x, ∑ y, covariance n x y) / (n : ℝ) ^ 2) :
    Tendsto (fun n => ∑ ω, if threshold ≤ |average n ω| then (law n).weight ω else 0)
      atTop (𝓝 0) := by
  apply squeeze_zero' (g := fun n : ℕ => C / (n : ℝ) / threshold ^ 2)
  · exact Eventually.of_forall fun n =>
      Finset.sum_nonneg fun ω _ => by split <;> first | exact (law n).nonneg ω | exact le_rfl
  · filter_upwards [eventually_ge_atTop (1 : ℕ)] with n hn
    exact controlled_fluctuations_tail hn (law n) (average n) (covariance n)
      C threshold positive (rowBound n) (variance n)
  · simpa only [zero_div] using
      (tendsto_const_div_atTop_nhds_zero_nat C).div_const (threshold ^ 2)

noncomputable def finiteExpectation {Ω : Type*} [Fintype Ω] (law : FiniteLaw Ω)
    (g : Ω → ℝ) : ℝ :=
  ∑ ω, law.weight ω * g ω

noncomputable def empiricalMean {Ω : Type*} {N : ℕ} (f : Fin N → Ω → ℝ) (ω : Ω) : ℝ :=
  (∑ x, f x ω) / (N : ℝ)

noncomputable def empiricalCov {Ω : Type*} [Fintype Ω] {N : ℕ} (law : FiniteLaw Ω)
    (f : Fin N → Ω → ℝ) (x y : Fin N) : ℝ :=
  finiteExpectation law (fun ω =>
    (f x ω - finiteExpectation law (f x)) * (f y ω - finiteExpectation law (f y)))

theorem empirical_mean_variance_eq_cov_sum {Ω : Type*} [Fintype Ω] {N : ℕ}
    (law : FiniteLaw Ω) (f : Fin N → Ω → ℝ) :
    finiteExpectation law (fun ω => (empiricalMean f ω - finiteExpectation law (empiricalMean f)) ^ 2) =
      (∑ x, ∑ y, empiricalCov law f x y) / (N : ℝ) ^ 2 := by
  have mean : finiteExpectation law (empiricalMean f) =
      (∑ x, finiteExpectation law (f x)) / (N : ℝ) := by
    simp_rw [finiteExpectation, empiricalMean, ← mul_div_assoc, ← Finset.sum_div, Finset.mul_sum]
    rw [Finset.sum_comm]
  have square (ω : Ω) :
      (empiricalMean f ω - finiteExpectation law (empiricalMean f)) ^ 2 =
        (∑ x, ∑ y, (f x ω - finiteExpectation law (f x)) *
          (f y ω - finiteExpectation law (f y))) / (N : ℝ) ^ 2 := by
    rw [mean, empiricalMean, ← sub_div, div_pow, ← Finset.sum_sub_distrib, pow_two,
      Finset.sum_mul]
    simp only [Finset.mul_sum]
  change (∑ ω, law.weight ω *
    (empiricalMean f ω - finiteExpectation law (empiricalMean f)) ^ 2) = _
  simp_rw [square, ← mul_div_assoc, ← Finset.sum_div, Finset.mul_sum,
    empiricalCov, finiteExpectation]
  congr 1
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun x _ => Finset.sum_comm

theorem empirical_mean_fluctuations_tail {Ω : Type*} [Fintype Ω] {N : ℕ} (nonempty : 0 < N)
    (law : FiniteLaw Ω) (f : Fin N → Ω → ℝ) (C threshold : ℝ) (positive : 0 < threshold)
    (rowBound : ∀ x, ∑ y, |empiricalCov law f x y| ≤ C) :
    (∑ ω, if threshold ≤ |empiricalMean f ω - finiteExpectation law (empiricalMean f)|
      then law.weight ω else 0) ≤ C / (N : ℝ) / threshold ^ 2 :=
  controlled_fluctuations_tail nonempty law _ (empiricalCov law f) C threshold positive
    rowBound (empirical_mean_variance_eq_cov_sum law f)

theorem empirical_mean_lln_in_probability (Ω : ℕ → Type*) [∀ n, Fintype (Ω n)]
    (law : ∀ n, FiniteLaw (Ω n)) (f : ∀ n, Fin n → Ω n → ℝ)
    (C threshold : ℝ) (positive : 0 < threshold)
    (rowBound : ∀ n x, ∑ y, |empiricalCov (law n) (f n) x y| ≤ C) :
    Tendsto (fun n => ∑ ω, if threshold ≤
        |empiricalMean (f n) ω - finiteExpectation (law n) (empiricalMean (f n))|
      then (law n).weight ω else 0) atTop (𝓝 0) :=
  controlled_fluctuations_in_probability Ω law _ (fun n => empiricalCov (law n) (f n))
    C threshold positive rowBound (fun n => empirical_mean_variance_eq_cov_sum (law n) (f n))

end QBDMathlib.Ch05

#print axioms QBDMathlib.Ch05.covariance_decay
#print axioms QBDMathlib.Ch05.controlled_fluctuations
#print axioms QBDMathlib.Ch05.empirical_mean_variance_eq_cov_sum
#print axioms QBDMathlib.Ch05.empirical_mean_fluctuations_tail
#print axioms QBDMathlib.Ch05.empirical_mean_lln_in_probability
