module

public import QBDMathlib.Ch15.L15_2_2_PathIntegralDominance
public import QBDMathlib.Ch15.L15_2_5_TsirelsonBound
public import Mathlib.MeasureTheory.Integral.Bochner.Basic

@[expose] public section

namespace QBDMathlib.Ch15

open QBDMathlib.Core.Matrix
open QBDMathlib.Core.QuantumGates
open MeasureTheory

private theorem abs_sum_sub (x y : ℝ) :
    |x + y| + |x - y| = 2 * max |x| |y| := by
  rcases le_total 0 (x + y) with h | h <;> rcases le_total 0 (x - y) with k | k <;>
    rcases le_total 0 x with hx | hx <;> rcases le_total 0 y with hy | hy <;>
    simp only [abs_of_nonneg, abs_of_nonpos, h, k, hx, hy] <;>
    first | (rw [max_eq_left (by linarith)]; linarith) |
      (rw [max_eq_right (by linarith)]; linarith)

theorem classical_pointwise (a₁ a₂ b₁ b₂ : ℝ)
    (ha₁ : |a₁| ≤ 1) (ha₂ : |a₂| ≤ 1) (hb₁ : |b₁| ≤ 1) (hb₂ : |b₂| ≤ 1) :
    |a₁ * (b₁ + b₂) + a₂ * (b₁ - b₂)| ≤ |b₁ + b₂| + |b₁ - b₂| ∧
      |b₁ + b₂| + |b₁ - b₂| = 2 * max |b₁| |b₂| ∧ 2 * max |b₁| |b₂| ≤ 2 := by
  refine ⟨(abs_add_le _ _).trans ?_, abs_sum_sub _ _, ?_⟩
  · simp only [abs_mul]
    exact add_le_add (mul_le_of_le_one_left (abs_nonneg _) ha₁)
      (mul_le_of_le_one_left (abs_nonneg _) ha₂)
  · linarith [max_le hb₁ hb₂]

theorem factorizable_chsh {Λ : Type*} [MeasurableSpace Λ] (μ : Measure Λ) [IsProbabilityMeasure μ]
    (a₁ a₂ b₁ b₂ : Λ → ℝ) (ma₁ : Measurable a₁) (ma₂ : Measurable a₂)
    (mb₁ : Measurable b₁) (mb₂ : Measurable b₂)
    (ha₁ : ∀ x, |a₁ x| ≤ 1) (ha₂ : ∀ x, |a₂ x| ≤ 1)
    (hb₁ : ∀ x, |b₁ x| ≤ 1) (hb₂ : ∀ x, |b₂ x| ≤ 1) :
    |∫ x, (a₁ x * b₁ x + a₁ x * b₂ x + a₂ x * b₁ x - a₂ x * b₂ x) ∂μ| ≤ 2 := by
  let F := fun x => a₁ x * b₁ x + a₁ x * b₂ x + a₂ x * b₁ x - a₂ x * b₂ x
  have hf x : ‖F x‖ ≤ 2 := by
    obtain ⟨a, b, c⟩ := classical_pointwise _ _ _ _ (ha₁ x) (ha₂ x) (hb₁ x) (hb₂ x)
    have e : F x = a₁ x * (b₁ x + b₂ x) + a₂ x * (b₁ x - b₂ x) := by dsimp [F]; ring
    rw [Real.norm_eq_abs, e]
    exact a.trans (b.le.trans c)
  have hm : Measurable F := ((ma₁.mul mb₁).add (ma₁.mul mb₂) |>.add (ma₂.mul mb₁)).sub (ma₂.mul mb₂)
  rw [← Real.norm_eq_abs]
  calc
    _ ≤ ∫ x, ‖F x‖ ∂μ := norm_integral_le_integral_norm _
    _ ≤ ∫ _ : Λ, (2 : ℝ) ∂μ := integral_mono_of_nonneg
      (ae_of_all _ fun _ => norm_nonneg _) (integrable_const _) (ae_of_all _ hf)
    _ = _ := by simp

theorem strict_tsirelson_violation : (2 : ℝ) < 2 * Real.sqrt 2 := by
  have h := Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)
  nlinarith [Real.sqrt_nonneg 2]

theorem no_shared_factorization {Λ : Type*} [MeasurableSpace Λ] (μ : Measure Λ)
    [IsProbabilityMeasure μ]
    (a₁ a₂ b₁ b₂ : Λ → ℝ) (ma₁ : Measurable a₁) (ma₂ : Measurable a₂)
    (mb₁ : Measurable b₁) (mb₂ : Measurable b₂)
    (ha₁ : ∀ x, |a₁ x| ≤ 1) (ha₂ : ∀ x, |a₂ x| ≤ 1)
    (hb₁ : ∀ x, |b₁ x| ≤ 1) (hb₂ : ∀ x, |b₂ x| ≤ 1)
    (e₁₁ : ((∫ x, a₁ x * b₁ x ∂μ : ℝ) : ℂ) = expectation phiPlus (tensor pauliZ bob₁))
    (e₁₂ : ((∫ x, a₁ x * b₂ x ∂μ : ℝ) : ℂ) = expectation phiPlus (tensor pauliZ bob₂))
    (e₂₁ : ((∫ x, a₂ x * b₁ x ∂μ : ℝ) : ℂ) = expectation phiPlus (tensor pauliX bob₁))
    (e₂₂ : ((∫ x, a₂ x * b₂ x ∂μ : ℝ) : ℂ) = expectation phiPlus (tensor pauliX bob₂)) : False := by
  have int (a b : Λ → ℝ) (ma : Measurable a) (mb : Measurable b)
      (ha : ∀ x, |a x| ≤ 1) (hb : ∀ x, |b x| ≤ 1) : Integrable (fun x => a x * b x) μ :=
    (integrable_const (1 : ℝ)).mono' (ma.mul mb).aestronglyMeasurable (ae_of_all _ fun x => by
      rw [Real.norm_eq_abs, abs_mul]
      simpa using mul_le_mul (ha x) (hb x) (abs_nonneg _) zero_le_one)
  have i₁₁ := int a₁ b₁ ma₁ mb₁ ha₁ hb₁
  have i₁₂ := int a₁ b₂ ma₁ mb₂ ha₁ hb₂
  have i₂₁ := int a₂ b₁ ma₂ mb₁ ha₂ hb₁
  have i₂₂ := int a₂ b₂ ma₂ mb₂ ha₂ hb₂
  have bound := factorizable_chsh μ a₁ a₂ b₁ b₂ ma₁ ma₂ mb₁ mb₂ ha₁ ha₂ hb₁ hb₂
  have expanded := integral_sub ((i₁₁.add i₁₂).add i₂₁) i₂₂
  rw [integral_add' (i₁₁.add i₁₂) i₂₁, integral_add' i₁₁ i₁₂] at expanded
  simp only [Pi.add_apply] at expanded
  rw [expanded] at bound
  have score := bell_chsh_score
  rw [← e₁₁, ← e₁₂, ← e₂₁, ← e₂₂, ← Complex.ofReal_add, ← Complex.ofReal_add,
    ← Complex.ofReal_sub, Complex.ofReal_inj] at score
  exact (not_lt_of_ge ((le_abs_self _).trans bound)) (score.symm ▸ strict_tsirelson_violation)

theorem euclidean_correlation_bound {c r : ℂ} {A C s μ N d n c₀ b : ℝ}
    (hn : 0 < n) (hα : 0 < μ - s) (hb : 0 ≤ b) (hc : c₀ ≤ ‖c‖)
    (hr : ‖r‖ ≤ b * A)
    (hA : A ≤ C * Real.exp (-(μ - s) * N) / (1 - Real.exp (-(μ - s)))) :
    minWeight n μ d * (c₀ - b * tailConstant C s d n (μ - s) *
      Real.exp (-(μ - s) * (N - d))) ≤ ‖c * (minWeight n μ d : ℂ) + r‖ := by
  let m := minWeight n μ d
  have hm : 0 < m := by dsimp [m, minWeight]; positivity
  have h := (div_le_iff₀ hm).mp (bulk_ratio hn hα hA)
  have hr' := hr.trans (mul_le_mul_of_nonneg_left h hb)
  have hnorm : ‖(m : ℂ)‖ = m := by simp [Complex.norm_real, Real.norm_eq_abs, hm.le]
  have p := correlation_persistence (A := (m : ℂ)) hc
    (show ‖r‖ ≤ (b * tailConstant C s d n (μ - s) * Real.exp (-(μ - s) * (N - d))) *
      ‖(m : ℂ)‖ from by rw [hnorm]; convert hr' using 1; ring)
  rw [hnorm] at p
  simpa [m, mul_comm] using p

/-- Four local conditional means evaluated against one setting-independent law. -/
structure SharedFactorization {Λ : Type*} [MeasurableSpace Λ] (ν : Measure Λ) where
  a : Fin 2 → Λ → ℝ
  b : Fin 2 → Λ → ℝ
  measurable_a : ∀ i, Measurable (a i)
  measurable_b : ∀ j, Measurable (b j)
  bounded_a : ∀ i x, |a i x| ≤ 1
  bounded_b : ∀ j x, |b j x| ≤ 1
  correlators : ∀ i j,
    ((∫ x, a i x * b j x ∂ν : ℝ) : ℂ) = expectation phiPlus
      (tensor (if i = 0 then pauliZ else pauliX) (if j = 0 then bob₁ else bob₂))

theorem bell_violation {Λ : Type*} [MeasurableSpace Λ] (ν : Measure Λ)
    [IsProbabilityMeasure ν] {c r : ℂ} {A C s μ N d n c₀ b : ℝ}
    (hn : 0 < n) (hα : 0 < μ - s) (hb : 0 ≤ b) (hc : c₀ ≤ ‖c‖)
    (hr : ‖r‖ ≤ b * A)
    (hA : A ≤ C * Real.exp (-(μ - s) * N) / (1 - Real.exp (-(μ - s)))) :
    2 < 2 * Real.sqrt 2 ∧ IsEmpty (SharedFactorization ν) ∧
      minWeight n μ d * (c₀ - b * tailConstant C s d n (μ - s) *
        Real.exp (-(μ - s) * (N - d))) ≤ ‖c * (minWeight n μ d : ℂ) + r‖ := by
  refine ⟨strict_tsirelson_violation, ⟨fun h => ?_⟩, euclidean_correlation_bound hn hα hb hc hr hA⟩
  exact no_shared_factorization ν (h.a 0) (h.a 1) (h.b 0) (h.b 1)
    (h.measurable_a 0) (h.measurable_a 1) (h.measurable_b 0) (h.measurable_b 1)
    (h.bounded_a 0) (h.bounded_a 1) (h.bounded_b 0) (h.bounded_b 1)
    (by simpa using h.correlators 0 0) (by simpa using h.correlators 0 1)
    (by simpa using h.correlators 1 0) (by simpa using h.correlators 1 1)

end QBDMathlib.Ch15
