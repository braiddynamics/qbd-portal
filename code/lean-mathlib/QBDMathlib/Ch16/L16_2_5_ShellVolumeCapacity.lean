module

public import QBDMathlib.Ch16.L16_2_4_ShellEntropyBalance
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.Analysis.Calculus.Deriv.Pow
public import Mathlib.Analysis.Calculus.Deriv.Mul

@[expose] public section

namespace QBDMathlib.Ch16
open MeasureTheory

noncomputable def collarPatchVolume (h κ₁ κ₂ : ℝ) : ℝ :=
  h + h ^ 2 / 2 * (κ₁ + κ₂) + h ^ 3 / 3 * (κ₁ * κ₂)

theorem collar_jacobian_integral (h κ₁ κ₂ : ℝ) :
    (∫ u in (0 : ℝ)..h, (1 + u * κ₁) * (1 + u * κ₂)) = collarPatchVolume h κ₁ κ₂ := by
  have hderiv (u : ℝ) :
      HasDerivAt (fun t => collarPatchVolume t κ₁ κ₂) ((1 + u * κ₁) * (1 + u * κ₂)) u := by
    unfold collarPatchVolume
    convert ((hasDerivAt_id u).add
      (((hasDerivAt_id u).pow 2).div_const 2 |>.mul_const (κ₁ + κ₂))).add
      (((hasDerivAt_id u).pow 3).div_const 3 |>.mul_const (κ₁ * κ₂)) using 1
    · rfl
    · norm_num [id]
      ring
  have hc : Continuous (fun u : ℝ => (1 + u * κ₁) * (1 + u * κ₂)) := by fun_prop
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun u _ => hderiv u)
    (hc.intervalIntegrable _ _)]
  simp [collarPatchVolume]

theorem sphere_shell_volume (R h : ℝ) (hR : R ≠ 0) :
    (4 * Real.pi * R ^ 2) * (h + h ^ 2 / R + h ^ 3 / (3 * R ^ 2)) =
      (4 * Real.pi / 3) * ((R + h) ^ 3 - R ^ 3) := by
  field_simp
  ring

theorem sphere_collar_jacobian (R h : ℝ) (hR : R ≠ 0) :
    (4 * Real.pi * R ^ 2) * (∫ u in (0 : ℝ)..h, (1 + u * (1 / R)) * (1 + u * (1 / R))) =
      (4 * Real.pi / 3) * ((R + h) ^ 3 - R ^ 3) := by
  rw [collar_jacobian_integral, ← sphere_shell_volume R h hR]
  unfold collarPatchVolume
  field_simp
  ring

theorem collar_patch_error (h K κ₁ κ₂ : ℝ) (hh : 0 ≤ h)
    (h₁ : |κ₁| ≤ K) (h₂ : |κ₂| ≤ K) :
    |collarPatchVolume h κ₁ κ₂ - h| ≤ K * h ^ 2 + K ^ 2 * h ^ 3 / 3 := by
  have hK := (abs_nonneg κ₁).trans h₁
  have hs : |κ₁ + κ₂| ≤ 2 * K := (abs_add_le ..).trans (by linarith)
  have hp : |κ₁ * κ₂| ≤ K ^ 2 := by
    rw [abs_mul, pow_two]
    exact mul_le_mul h₁ h₂ (abs_nonneg _) hK
  have e : collarPatchVolume h κ₁ κ₂ - h =
      h ^ 2 / 2 * (κ₁ + κ₂) + h ^ 3 / 3 * (κ₁ * κ₂) := by
    unfold collarPatchVolume
    ring
  rw [e]
  refine (abs_add_le ..).trans ?_
  rw [abs_mul, abs_mul, abs_of_nonneg (show 0 ≤ h ^ 2 / 2 by positivity),
    abs_of_nonneg (show 0 ≤ h ^ 3 / 3 by positivity)]
  calc
    _ ≤ h ^ 2 / 2 * (2 * K) + h ^ 3 / 3 * K ^ 2 :=
      add_le_add (mul_le_mul_of_nonneg_left hs (by positivity))
        (mul_le_mul_of_nonneg_left hp (by positivity))
    _ = _ := by ring

theorem shell_volume_error {α : Type*} [MeasurableSpace α] (μ : Measure α)
    [IsFiniteMeasure μ] (κ₁ κ₂ : α → ℝ) (h K : ℝ) (hh : 0 ≤ h)
    (h₁ : ∀ p, |κ₁ p| ≤ K) (h₂ : ∀ p, |κ₂ p| ≤ K)
    (hi : Integrable (fun p => collarPatchVolume h (κ₁ p) (κ₂ p)) μ) :
    let A := μ.real Set.univ
    let ΔV := ∫ p, collarPatchVolume h (κ₁ p) (κ₂ p) ∂μ
    |ΔV - h * A| ≤ A * K * h ^ 2 + A * K ^ 2 * h ^ 3 / 3 := by
  dsimp
  have hc : (∫ _ : α, h ∂μ) = h * μ.real Set.univ := by
    rw [integral_const, smul_eq_mul, mul_comm]
  rw [← hc, ← integral_sub hi (integrable_const h), ← Real.norm_eq_abs]
  refine (norm_integral_le_of_norm_le_const (μ := μ) (C := K * h ^ 2 + K ^ 2 * h ^ 3 / 3)
    (Filter.Eventually.of_forall (fun p => ?_))).trans_eq ?_
  · simpa [Real.norm_eq_abs] using collar_patch_error h K (κ₁ p) (κ₂ p) hh (h₁ p) (h₂ p)
  · ring

theorem shell_density_capacity {α : Type*} [MeasurableSpace α] (μ : Measure α)
    [IsFiniteMeasure μ] (s : α → ℝ) (smax : ℝ)
    (hs : ∀ x, 0 ≤ s x ∧ s x ≤ smax) :
    (∫ x, s x ∂μ) ≤ smax * μ.real Set.univ := by
  simpa [integral_const, smul_eq_mul, mul_comm] using
    (integral_mono_of_nonneg (Filter.Eventually.of_forall fun x => (hs x).1)
      (integrable_const (μ := μ) smax) (Filter.Eventually.of_forall fun x => (hs x).2))

theorem shell_density_saturation {α : Type*} [MeasurableSpace α] (μ : Measure α)
    [IsFiniteMeasure μ] (smax : ℝ) :
    (∫ _ : α, smax ∂μ) = smax * μ.real Set.univ := by
  rw [integral_const, smul_eq_mul, mul_comm]

end QBDMathlib.Ch16
