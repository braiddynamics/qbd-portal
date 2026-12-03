module

public import Mathlib.Analysis.Calculus.Taylor
public import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.IntegrationByParts

@[expose] public section

open Filter Set MeasureTheory intervalIntegral
open scoped Topology Interval

namespace QBDMathlib.Ch14

theorem triangular_focusing_integral (R : ℝ → ℝ) (hR : Continuous R) (L : ℝ) :
    (∫ t in (0 : ℝ)..L, ∫ s in (0 : ℝ)..t, R s) =
      ∫ s in (0 : ℝ)..L, (L - s) * R s := by
  let F := fun t : ℝ => ∫ s in (0 : ℝ)..t, R s
  have hF t : HasDerivAt F (R t) t :=
    integral_hasDerivAt_right (hR.intervalIntegrable _ _) hR.aestronglyMeasurable.stronglyMeasurableAtFilter
      hR.continuousAt
  have hd t : HasDerivAt (fun s => (L - s) * F s) (-(F t) + (L - t) * R t) t := by
    have hW : HasDerivAt (fun s : ℝ => L-s) (-1) t := (hasDerivAt_id t).const_sub L
    convert hW.mul (hF t) using 1
    ring
  have hint : IntervalIntegrable (fun t => -F t + (L - t) * R t) volume 0 L :=
    ((continuous_iff_continuousAt.mpr fun t => (hF t).continuousAt).neg.add
      ((continuous_const.sub continuous_id).mul hR)).intervalIntegrable _ _
  have h := integral_eq_sub_of_hasDerivAt (fun t _ => hd t) hint
  have hFc : Continuous F := continuous_iff_continuousAt.mpr fun t => (hF t).continuousAt
  rw [integral_add (f := fun t => -F t) (g := fun t => (L - t) * R t)
    (hFc.neg.intervalIntegrable _ _) (((continuous_const.sub continuous_id).mul hR).intervalIntegrable _ _),
    intervalIntegral.integral_neg] at h
  simp [F] at h
  linarith

theorem centered_weight_integral (L : ℝ) : (∫ s in (0 : ℝ)..L, L - 2*s) = 0 := by
  rw [integral_sub (f := fun _ : ℝ => L) (g := fun s : ℝ => 2*s)
    (continuous_const.intervalIntegrable _ _) ((continuous_const.mul continuous_id).intervalIntegrable _ _),
    intervalIntegral.integral_const_mul, intervalIntegral.integral_const, integral_id]
  simp
  ring

theorem abs_interval_integral_le_of_le {f g : ℝ → ℝ} {L : ℝ} (hL : 0 ≤ L)
    (hf : IntervalIntegrable f volume 0 L) (hg : IntervalIntegrable g volume 0 L)
    (h : ∀ s ∈ Icc 0 L, |f s| ≤ g s) :
    |∫ s in (0 : ℝ)..L, f s| ≤ ∫ s in (0 : ℝ)..L, g s := by
  apply (abs_integral_le_integral_abs hL).trans
  exact integral_mono_on hL hf.abs hg h

theorem focusing_weight_replacement (R : ℝ → ℝ) (hR : Continuous R)
    {L C : ℝ} (hL : 0 ≤ L) (_hC : 0 ≤ C)
    (hLip : ∀ s ∈ Icc 0 L, |R s - R 0| ≤ C * s) :
    |∫ s in (0 : ℝ)..L, (L - 2*s) * R s| ≤ C * L^3 / 2 := by
  have hw : Continuous (fun s : ℝ => L - 2*s) := by fun_prop
  have heq : (∫ s in (0 : ℝ)..L, (L - 2*s) * R s) =
      ∫ s in (0 : ℝ)..L, (L - 2*s) * (R s - R 0) := by
    simp_rw [mul_sub]
    rw [integral_sub (f := fun s => (L - 2*s) * R s) (g := fun s => (L - 2*s) * R 0)
      ((hw.mul hR).intervalIntegrable _ _) ((hw.mul continuous_const).intervalIntegrable _ _),
      intervalIntegral.integral_mul_const, centered_weight_integral, zero_mul, sub_zero]
  rw [heq]
  calc
    _ ≤ ∫ s in (0 : ℝ)..L, (L*C)*s := by
      apply abs_interval_integral_le_of_le hL
        ((hw.mul (hR.sub continuous_const)).intervalIntegrable _ _)
        ((continuous_const.mul continuous_id).intervalIntegrable _ _)
      intro s hs
      change |(L - 2*s) * (R s - R 0)| ≤ (L*C)*s
      rw [abs_mul]
      have hweight : |L - 2*s| ≤ L := abs_le.mpr ⟨by linarith [hs.2], by linarith [hs.1]⟩
      exact (mul_le_mul hweight (hLip s hs) (abs_nonneg _) hL).trans_eq (by ring)
    _ = _ := by rw [intervalIntegral.integral_const_mul, integral_id]; ring

theorem exp_remainder_quadratic (x : ℝ) :
    |Real.exp x - 1 - x| ≤ x^2 * Real.exp |x| / 2 := by
  by_cases hx : x = 0
  · simp [hx]
  obtain ⟨y, hy, he⟩ := taylor_mean_remainder_lagrange_iteratedDeriv (n := 1)
    (Ne.symm hx) (Real.contDiff_exp.contDiffOn)
  have hu := uniqueDiffOn_uIcc (Ne.symm hx)
  have hpoly : taylorWithinEval Real.exp 1 (uIcc 0 x) 0 x = 1 + x := by
    rw [taylorWithinEval_succ]
    have hd := Real.hasDerivAt_exp (0 : ℝ)
    simp [iteratedDerivWithin_succ, hd.hasDerivWithinAt.derivWithin (hu _ left_mem_uIcc), add_comm]
  rw [hpoly] at he
  have hymax : y ≤ |x| := by
    exact hy.2.le.trans (max_le (abs_nonneg x) (le_abs_self x))
  have hrewrite : Real.exp x - 1 - x = Real.exp y * x^2 / 2 := by
    have he' := he
    norm_num [iteratedDeriv_succ, Real.deriv_exp] at he'
    linarith
  rw [hrewrite, abs_of_nonneg (by positivity)]
  rw [mul_comm (Real.exp y) (x^2)]
  exact div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr hymax)
    (sq_nonneg x)) (by norm_num)

/-- Optical remainder on a pencil of length at most one. The constants are uniform
when the curvature and optical error bounds are uniform on that pencil. -/
theorem local_area_focusing (R r θ a : ℝ → ℝ) (hR : Continuous R) (hr : Continuous r)
    (hθ0 : θ 0 = 0) {L C₂ CR : ℝ} (hL : 0 ≤ L) (hL₁ : L ≤ 1)
    (hC₂ : 0 ≤ C₂) (hCR : 0 ≤ CR)
    (ha : ∀ s ∈ Icc 0 L, 0 < a s)
    (hθ : ∀ s ∈ Icc 0 L, HasDerivAt θ (-R s + r s) s)
    (hlog : ∀ s ∈ Icc 0 L, HasDerivAt (fun t => Real.log (a t)) (θ s) s)
    (herr : ∀ s ∈ Icc 0 L, |r s| ≤ C₂*s^2)
    (hLip : ∀ s ∈ Icc 0 L, |R s - R 0| ≤ CR*s) :
    let M := |R 0| + CR + C₂
    |(a L - a 0) / a 0 + ∫ s in (0 : ℝ)..L, s * R s| ≤
      (M^2 * Real.exp M / 2 + C₂ + CR/2) * L^3 := by
  dsimp only
  let M := |R 0| + CR + C₂
  let x := Real.log (a L) - Real.log (a 0)
  let W := fun s : ℝ => L - s
  have hM : 0 ≤ M := by dsimp [M]; positivity
  have hW : Continuous W := continuous_const.sub continuous_id
  have hθc : ContinuousOn θ (Icc 0 L) :=
    fun s hs => (hθ s hs).continuousAt.continuousWithinAt
  have hx : x = ∫ s in (0 : ℝ)..L, W s * (-R s + r s) := by
    have hFTC := integral_eq_sub_of_hasDerivAt_of_le hL
      (fun s hs => (hlog s hs).continuousAt.continuousWithinAt)
      (fun s hs => hlog s (Ioo_subset_Icc_self hs))
      (hθc.intervalIntegrable_of_Icc hL)
    dsimp [x]
    rw [← hFTC]
    calc
      _ = ∫ t in (0 : ℝ)..L, ∫ s in (0 : ℝ)..t, (-R s + r s) := by
        apply integral_congr
        intro t ht
        rw [uIcc_of_le hL] at ht
        change θ t = ∫ s in (0 : ℝ)..t, -R s + r s
        rw [integral_eq_sub_of_hasDerivAt_of_le ht.1
          (hθc.mono (Icc_subset_Icc_right ht.2))
          (fun s hs => hθ s (Icc_subset_Icc_right ht.2 (Ioo_subset_Icc_self hs)))
          ((hR.neg.add hr).intervalIntegrable _ _), hθ0, sub_zero]
      _ = _ := triangular_focusing_integral _ (hR.neg.add hr) L
  have hpoint s (hs : s ∈ Icc 0 L) : |-R s + r s| ≤ M := by
    have hRbound : |R s| ≤ CR*s + |R 0| := by
      calc
        |R s| = |(R s - R 0) + R 0| := by rw [sub_add_cancel]
        _ ≤ _ := (abs_add_le ..).trans (add_le_add_left (hLip s hs) _)
    have ht : s ≤ 1 := hs.2.trans hL₁
    have ht2 : s^2 ≤ 1 := by nlinarith [mul_nonneg hs.1 (sub_nonneg.mpr ht)]
    calc
      _ ≤ |R s| + |r s| := by simpa only [abs_neg] using abs_add_le (-R s) (r s)
      _ ≤ M := by
        dsimp [M]
        linarith [mul_le_mul_of_nonneg_left ht hCR, mul_le_mul_of_nonneg_left ht2 hC₂, herr s hs]
  have hxB : |x| ≤ M * L^2 := by
    rw [hx]
    calc
      _ ≤ ∫ _s in (0 : ℝ)..L, L*M := by
        apply abs_interval_integral_le_of_le hL ((hW.mul (hR.neg.add hr)).intervalIntegrable _ _)
          (continuous_const.intervalIntegrable _ _)
        intro s hs
        change |W s * (-R s + r s)| ≤ L*M
        rw [abs_mul, abs_of_nonneg (show 0 ≤ W s from sub_nonneg.mpr hs.2)]
        exact mul_le_mul (by dsimp [W]; linarith [hs.1]) (hpoint s hs) (abs_nonneg _) hL
      _ = _ := by rw [intervalIntegral.integral_const]; ring
  have hsplit : x + (∫ s in (0 : ℝ)..L, s * R s) =
      (∫ s in (0 : ℝ)..L, W s * r s) - ∫ s in (0 : ℝ)..L, (L - 2*s) * R s := by
    have h1 := intervalIntegral.integral_add (μ := volume) (f := fun s => W s * (-R s + r s))
      (g := fun s => s * R s) ((hW.mul (hR.neg.add hr)).intervalIntegrable 0 L)
      ((continuous_id.mul hR).intervalIntegrable 0 L)
    have h2 := intervalIntegral.integral_sub (μ := volume) (f := fun s => W s * r s)
      (g := fun s => (L - 2*s) * R s) ((hW.mul hr).intervalIntegrable 0 L)
      (((continuous_const.sub (continuous_const.mul continuous_id)).mul hR).intervalIntegrable 0 L)
    rw [hx, ← h1, ← h2]
    apply integral_congr
    intro s _
    dsimp [W]
    ring
  have hrB : |∫ s in (0 : ℝ)..L, W s * r s| ≤ C₂*L^3 := by
    calc
      _ ≤ ∫ _s in (0 : ℝ)..L, C₂*L^2 := by
        apply abs_interval_integral_le_of_le hL ((hW.mul hr).intervalIntegrable _ _)
          (continuous_const.intervalIntegrable _ _)
        intro s hs
        have ht2 : s^2 ≤ L^2 := by nlinarith [mul_nonneg hs.1 (sub_nonneg.mpr hs.2)]
        have hw : 0 ≤ W s := sub_nonneg.mpr hs.2
        change |W s * r s| ≤ C₂*L^2
        rw [abs_mul, abs_of_nonneg hw]
        calc
          _ ≤ L * (C₂ * L^2) :=
            mul_le_mul (by dsimp [W]; linarith [hs.1])
              ((herr s hs).trans (mul_le_mul_of_nonneg_left ht2 hC₂)) (abs_nonneg _) hL
          _ ≤ _ := by
            have h := mul_le_mul_of_nonneg_right hL₁ (show 0 ≤ C₂ * L^2 by positivity)
            simpa using h
      _ = _ := by rw [intervalIntegral.integral_const]; ring
  have hratio : Real.exp x = a L / a 0 := by
    unfold x
    rw [Real.exp_sub, Real.exp_log (ha L ⟨hL, le_rfl⟩), Real.exp_log (ha 0 ⟨le_rfl, hL⟩)]
  have hL₂ : L^2 ≤ 1 := by nlinarith [mul_nonneg hL (sub_nonneg.mpr hL₁)]
  have hxM : |x| ≤ M := hxB.trans (by simpa using mul_le_mul_of_nonneg_left hL₂ hM)
  have hL₄ : L^4 ≤ L^3 := by nlinarith [mul_le_mul_of_nonneg_right hL₁ (pow_nonneg hL 3)]
  have heB : |Real.exp x - 1 - x| ≤ (M^2 * Real.exp M / 2) * L^3 := by
    refine (exp_remainder_quadratic x).trans ?_
    calc
      _ ≤ (M*L^2)^2 * Real.exp M / 2 := by
        rw [← sq_abs x]
        gcongr
      _ = (M^2 * Real.exp M / 2) * L^4 := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_left hL₄ (by positivity)
  have hrewrite : (a L - a 0) / a 0 + (∫ s in (0 : ℝ)..L, s * R s) =
      (Real.exp x - 1 - x) + (x + ∫ s in (0 : ℝ)..L, s * R s) := by
    rw [hratio, sub_div, div_self (ha 0 ⟨le_rfl, hL⟩).ne']
    ring
  rw [hrewrite, hsplit]
  have hwr := focusing_weight_replacement R hR hL hCR hLip
  let I := ∫ s in (0 : ℝ)..L, W s * r s
  let J := ∫ s in (0 : ℝ)..L, (L - 2*s) * R s
  have habs : |I - J| ≤ |I| + |J| := by
    simpa [sub_eq_add_neg] using abs_add_le I (-J)
  calc
    _ ≤ |Real.exp x - 1 - x| + |I-J| := abs_add_le _ _
    _ ≤ _ := (add_le_add heB (habs.trans (add_le_add hrB hwr))).trans_eq (by ring)

theorem focusing_normalized_limit (error : ℝ → ℝ) (C : ℝ)
    (h : ∀ᶠ L in 𝓝[>] (0 : ℝ), |error L| ≤ C*L^3) :
    Tendsto (fun L => (2/L^2)*error L) (𝓝[>] 0) (𝓝 0) := by
  apply squeeze_zero_norm' _ (show Tendsto (fun L : ℝ => (2*C)*L) (𝓝[>] 0) (𝓝 0) by
    simpa using (tendsto_id.mono_left nhdsWithin_le_nhds : Tendsto (fun L : ℝ => L) (𝓝[>] 0) (𝓝 0)).const_mul (2*C))
  filter_upwards [h, self_mem_nhdsWithin] with L hL hp
  have hpos : 0 < L := hp
  rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (by positivity)]
  exact (mul_le_mul_of_nonneg_left hL (by positivity)).trans_eq (by field_simp [hpos.ne'])

end QBDMathlib.Ch14
