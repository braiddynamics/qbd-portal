module

public import QBDMathlib.Ch16.Defs
public import Mathlib.Analysis.SpecialFunctions.Arcosh
public import Mathlib.Analysis.SpecialFunctions.Log.Deriv
public import Mathlib.Analysis.Convex.Deriv

@[expose] public section

namespace QBDMathlib.Ch16
open Set Filter
open scoped Topology

noncomputable def Y₀ (x z : ℝ) : ℝ := (1 + x ^ 2 + z ^ 2) / (2 * z)
noncomputable def Y₁ (x z : ℝ) : ℝ := x / z
noncomputable def Y₂ (x z : ℝ) : ℝ := (1 - x ^ 2 - z ^ 2) / (2 * z)

theorem hyperboloid_pairing {x z x' z' : ℝ} (hz : 0 < z) (hz' : 0 < z') :
    Y₀ x z * Y₀ x' z' - Y₁ x z * Y₁ x' z' - Y₂ x z * Y₂ x' z' =
      1 + ((x - x') ^ 2 + (z - z') ^ 2) / (2 * z * z') := by
  unfold Y₀ Y₁ Y₂
  field_simp [hz.ne', hz'.ne']
  ring

theorem hyperboloid_norm {x z : ℝ} (hz : 0 < z) :
    Y₀ x z ^ 2 - Y₁ x z ^ 2 - Y₂ x z ^ 2 = 1 := by
  simpa [pow_two] using hyperboloid_pairing (x := x) (x' := x) hz hz

theorem vertical_cosh {z₁ z₂ : ℝ} (h₁ : 0 < z₁) (h₂ : 0 < z₂) :
    1 + (z₁ - z₂) ^ 2 / (2 * z₁ * z₂) = Real.cosh (Real.log (z₁ / z₂)) := by
  rw [Real.cosh_log (div_pos h₁ h₂), inv_div]
  field_simp [h₁.ne', h₂.ne']
  ring

theorem vertical_distance (R : ℝ) {z₁ z₂ : ℝ} (h₁ : 0 < z₁) (h₂ : 0 < z₂) :
    R * Real.arcosh (1 + (z₁ - z₂) ^ 2 / (2 * z₁ * z₂)) =
      R * |Real.log (z₁ / z₂)| := by
  rw [vertical_cosh h₁ h₂, ← Real.cosh_abs, Real.arcosh_cosh (abs_nonneg _)]

theorem arcosh_log_error {y : ℝ} (hy : 2 ≤ y) :
    0 ≤ Real.log (2 * y) - Real.arcosh y ∧
      Real.log (2 * y) - Real.arcosh y ≤ 1 / y ^ 2 := by
  let s := Real.sqrt (y ^ 2 - 1)
  have hp : 0 < y := by linarith
  have hs : 0 ≤ s := Real.sqrt_nonneg _
  have hsq : s ^ 2 = y ^ 2 - 1 := Real.sq_sqrt (by nlinarith)
  have hsy : s ≤ y := by nlinarith
  have hden : 0 < y + s := by linarith
  have hRat : 0 < 2 * y / (y + s) := by positivity
  have hid : y - s = 1 / (y + s) := by
    apply (eq_div_iff hden.ne').2
    nlinarith
  change 0 ≤ Real.log (2 * y) - Real.log (y + s) ∧
    Real.log (2 * y) - Real.log (y + s) ≤ 1 / y ^ 2
  rw [← Real.log_div (by positivity : (2 * y : ℝ) ≠ 0) hden.ne']
  constructor
  · apply Real.log_nonneg
    apply (le_div_iff₀ hden).2
    linarith
  · refine (Real.log_le_sub_one_of_pos hRat).trans ?_
    calc
      2 * y / (y + s) - 1 = (y - s) / (y + s) := by field_simp; ring
      _ = 1 / (y + s) ^ 2 := by rw [hid, div_div, pow_two]
      _ ≤ 1 / y ^ 2 := by
        apply one_div_le_one_div_of_le (sq_pos_of_pos hp)
        nlinarith

theorem large_separation_error {R X z₁ z₂ : ℝ} (hR : 0 ≤ R) (hX : 0 < X)
    (h₁ : 0 < z₁) (h₂ : 0 < z₂) (hlarge : 2 * z₁ * z₂ ≤ X ^ 2) :
    |R * Real.arcosh (1 + (X ^ 2 + (z₁ - z₂) ^ 2) / (2 * z₁ * z₂)) -
      2 * R * Real.log (X / Real.sqrt (z₁ * z₂))| ≤ R * (z₁ ^ 2 + z₂ ^ 2) / X ^ 2 := by
  let y := 1 + (X ^ 2 + (z₁ - z₂) ^ 2) / (2 * z₁ * z₂)
  let t := (z₁ ^ 2 + z₂ ^ 2) / X ^ 2
  have hprod : 0 < z₁ * z₂ := mul_pos h₁ h₂
  have hden : 0 < 2 * z₁ * z₂ := by positivity
  have hX₂ : 0 < X ^ 2 := by positivity
  have ht : 0 ≤ t := by dsimp [t]; positivity
  have hy : 2 ≤ y := by
    dsimp [y]
    have hdiv : 1 ≤ (X ^ 2 + (z₁ - z₂) ^ 2) / (2 * z₁ * z₂) :=
      (le_div_iff₀ hden).2 (by nlinarith [sq_nonneg (z₁ - z₂)])
    linarith
  have hys : 0 < y := by linarith
  have hyX : X ^ 2 / (2 * z₁ * z₂) ≤ y := by
    dsimp [y]
    rw [add_div]
    linarith [div_nonneg (sq_nonneg (z₁ - z₂)) hden.le]
  have hsmall : 1 / y ^ 2 ≤ t := by
    calc
      _ ≤ 1 / y := one_div_le_one_div_of_le hys (by nlinarith)
      _ ≤ 1 / (X ^ 2 / (2 * z₁ * z₂)) :=
        one_div_le_one_div_of_le (div_pos hX₂ hden) hyX
      _ = (2 * z₁ * z₂) / X ^ 2 := one_div_div _ _
      _ ≤ t := (div_le_div_iff_of_pos_right hX₂).2 (by nlinarith [sq_nonneg (z₁ - z₂)])
  have hfactor : 2 * y = (X / Real.sqrt (z₁ * z₂)) ^ 2 * (1 + t) := by
    rw [div_pow, Real.sq_sqrt hprod.le]
    dsimp [y, t]
    field_simp [h₁.ne', h₂.ne', hX.ne']
    ring
  have hlog : Real.log (2 * y) =
      2 * Real.log (X / Real.sqrt (z₁ * z₂)) + Real.log (1 + t) := by
    rw [hfactor, Real.log_mul (by positivity) (by positivity), Real.log_pow]
    norm_num
  have hloglo : 0 ≤ Real.log (1 + t) := Real.log_nonneg (by linarith)
  have hloghi : Real.log (1 + t) ≤ t := by
    linarith [Real.log_le_sub_one_of_pos (show 0 < 1 + t by linarith)]
  obtain ⟨hlo, hhi⟩ := arcosh_log_error hy
  have habs : |Real.arcosh y - 2 * Real.log (X / Real.sqrt (z₁ * z₂))| ≤ t := by
    rw [abs_le]
    constructor <;> linarith
  change |R * Real.arcosh y - 2 * R * Real.log (X / Real.sqrt (z₁ * z₂))| ≤ _
  rw [show R * Real.arcosh y - 2 * R * Real.log (X / Real.sqrt (z₁ * z₂)) =
      R * (Real.arcosh y - 2 * Real.log (X / Real.sqrt (z₁ * z₂))) by ring,
    abs_mul, abs_of_nonneg hR]
  simpa [t, mul_div_assoc] using mul_le_mul_of_nonneg_left habs hR

noncomputable def dyadicCost (m : ℝ) : ℝ := m - 2 * Real.log (m + 1) / Real.log 2

noncomputable def dyadicMin : ℝ := 2 / Real.log 2 - 1

private theorem log_two_pos : 0 < Real.log 2 := Real.log_pos (by norm_num)

private theorem dyadic_hasDerivAt {m : ℝ} (hm : -1 < m) :
    HasDerivAt dyadicCost (1 - (2 / Real.log 2) * (m + 1)⁻¹) m := by
  have hpos : 0 < m + 1 := by linarith
  have hlog := (Real.hasDerivAt_log hpos.ne').comp m ((hasDerivAt_id m).add_const 1)
  convert (hasDerivAt_id m).sub ((hlog.const_mul 2).div_const (Real.log 2)) using 1
  · rfl
  · ring

theorem dyadic_second_derivative {m : ℝ} (hm : -1 < m) :
    deriv (deriv dyadicCost) m = (2 / Real.log 2) * ((m + 1) ^ 2)⁻¹ := by
  have hpos : 0 < m + 1 := by linarith
  have eq : deriv dyadicCost =ᶠ[𝓝 m] (fun x => 1 - (2 / Real.log 2) * (x + 1)⁻¹) := by
    filter_upwards [lt_mem_nhds hm] with x hx
    exact (dyadic_hasDerivAt hx).deriv
  rw [eq.deriv_eq]
  have h := (hasDerivAt_inv hpos.ne').comp m ((hasDerivAt_id m).add_const 1)
  have hd := ((hasDerivAt_const m (1 : ℝ)).sub (h.const_mul (2 / Real.log 2))).deriv
  exact hd.trans (by ring)

theorem dyadic_strict_convex : StrictConvexOn ℝ (Ioi (-1)) dyadicCost := by
  apply strictConvexOn_of_deriv2_pos (convex_Ioi _)
  · intro m hm
    exact (dyadic_hasDerivAt hm).continuousAt.continuousWithinAt
  · intro m hm
    rw [interior_Ioi] at hm
    have hm' : -1 < m := hm
    rw [Function.iterate_succ_apply', Function.iterate_one, dyadic_second_derivative hm']
    have hl := log_two_pos
    have hp : 0 < m + 1 := by linarith
    positivity

theorem dyadicMin_pos : 0 < dyadicMin := by
  unfold dyadicMin
  have hlt := Real.log_lt_sub_one_of_pos (by norm_num : (0 : ℝ) < 2) (by norm_num : (2 : ℝ) ≠ 1)
  apply sub_pos.mpr
  rw [lt_div_iff₀ log_two_pos]
  linarith

theorem dyadic_unique_min {m : ℝ} (hm : -1 < m) :
    dyadicCost dyadicMin ≤ dyadicCost m ∧
      (dyadicCost m = dyadicCost dyadicMin ↔ m = dyadicMin) := by
  let a := 2 / Real.log 2
  have ha : 0 < a := div_pos (by norm_num) log_two_pos
  have hm' : 0 < m + 1 := by linarith
  have eq : dyadicCost m - dyadicCost dyadicMin =
      a * ((m + 1) / a - 1 - Real.log ((m + 1) / a)) := by
    unfold dyadicCost dyadicMin
    change m - 2 * Real.log (m + 1) / Real.log 2 -
      (a - 1 - 2 * Real.log (a - 1 + 1) / Real.log 2) = _
    rw [sub_add_cancel, Real.log_div hm'.ne' ha.ne']
    rw [mul_sub, mul_sub, mul_div_cancel₀ _ ha.ne']
    dsimp [a]
    ring
  have hq := div_pos hm' ha
  have hle : 0 ≤ dyadicCost m - dyadicCost dyadicMin := by
    rw [eq]
    exact mul_nonneg ha.le (sub_nonneg.mpr (Real.log_le_sub_one_of_pos hq))
  refine ⟨sub_nonneg.mp hle, ⟨?_, fun h => h ▸ rfl⟩⟩
  intro he
  by_contra hne
  have hqne : (m + 1) / a ≠ 1 := by
    intro h
    apply hne
    have hh := (div_eq_iff ha.ne').mp h
    change m = a - 1
    linarith
  have hlt := Real.log_lt_sub_one_of_pos hq hqne
  have hpos := mul_pos ha (sub_pos.mpr hlt)
  rw [he, sub_self] at eq
  linarith

noncomputable def log₂ (x : ℝ) : ℝ := Real.log x / Real.log 2

theorem dyadic_mera_lower {X C zₖ z₁ z₂ m : ℝ} (hX : 0 < X) (hC : 0 < C)
    (hk : 0 < zₖ) (h₁ : 0 < z₁) (h₂ : 0 < z₂) (hm : 0 ≤ m)
    (hspan : X ≤ C * (m + 1) * zₖ) :
    log₂ (X ^ 2 / (z₁ * z₂)) - 2 * log₂ C + dyadicCost dyadicMin ≤
      log₂ (zₖ ^ 2 / (z₁ * z₂)) + m := by
  have hmp : 0 < m + 1 := by linarith
  have hlog := Real.log_le_log hX hspan
  rw [Real.log_mul (by positivity : C * (m + 1) ≠ 0) hk.ne',
    Real.log_mul hC.ne' hmp.ne'] at hlog
  have hdiv := div_le_div_of_nonneg_right hlog log_two_pos.le
  have hmin := (dyadic_unique_min (m := m) (by linarith)).1
  unfold log₂
  rw [Real.log_div (pow_ne_zero _ hX.ne') (mul_ne_zero h₁.ne' h₂.ne'),
    Real.log_div (pow_ne_zero _ hk.ne') (mul_ne_zero h₁.ne' h₂.ne'),
    Real.log_pow, Real.log_pow]
  unfold dyadicCost at hmin ⊢
  simp only [Nat.cast_ofNat] at *
  simp only [add_div, sub_div, mul_div_assoc] at *
  linarith

end QBDMathlib.Ch16
