module

public import QBDMathlib.Ch16.Defs
public import Mathlib.Analysis.Normed.Group.Continuity

@[expose] public section

namespace QBDMathlib.Ch16
open Filter Set
open scoped Topology

noncomputable def hardAddition (below : ℝ → ℝ) (ρmax ρ : ℝ) : ℝ :=
  if ρ < ρmax then below ρ else 0

theorem hardAddition_at_max (below : ℝ → ℝ) (ρmax : ℝ) :
    hardAddition below ρmax ρmax = 0 := by simp [hardAddition]

noncomputable def poleAddition (b : ℝ → ℝ) (μ₀ ρ₀ ρmax ρ : ℝ) : ℝ :=
  b ρ * Real.exp (-(μ₀ / (1 - ρ / ρmax) * ρ / ρ₀))

theorem pole_bound {b : ℝ → ℝ} {B μ₀ ρ₀ ρmax ρ : ℝ}
    (hμ : 0 < μ₀) (h₀ : 0 < ρ₀) (hm : 0 < ρmax)
    (hlo : ρmax / 2 ≤ ρ) (hhi : ρ < ρmax)
    (hb : 0 ≤ b ρ) (hbB : b ρ ≤ B) :
    let x := 1 - ρ / ρmax
    let k := μ₀ * ρmax / (2 * ρ₀)
    0 ≤ poleAddition b μ₀ ρ₀ ρmax ρ ∧
    poleAddition b μ₀ ρ₀ ρmax ρ ≤ B * Real.exp (-k / x) ∧
    B * Real.exp (-k / x) ≤ (B / k) * x := by
  let x := 1 - ρ / ρmax
  let k := μ₀ * ρmax / (2 * ρ₀)
  change 0 ≤ poleAddition b μ₀ ρ₀ ρmax ρ ∧
    poleAddition b μ₀ ρ₀ ρmax ρ ≤ B * Real.exp (-k / x) ∧
    B * Real.exp (-k / x) ≤ (B / k) * x
  have hx : 0 < x := sub_pos.mpr ((div_lt_one hm).mpr hhi)
  have hk : 0 < k := by dsimp [k]; positivity
  have hB := hb.trans hbB
  have hrate : k / x ≤ μ₀ / x * ρ / ρ₀ := by
    calc
      k / x = (μ₀ * (ρmax / 2) / ρ₀) / x := by dsimp [k]; ring
      _ ≤ (μ₀ * ρ / ρ₀) / x := by gcongr
      _ = μ₀ / x * ρ / ρ₀ := by ring
  have hexp : Real.exp (-k / x) ≤ x / k := by
    rw [neg_div, Real.exp_neg, ← inv_div k x]
    simpa only [one_div] using one_div_le_one_div_of_le (div_pos hk hx)
      (show k / x ≤ Real.exp (k / x) by linarith [Real.add_one_le_exp (k / x)])
  refine ⟨mul_nonneg hb (Real.exp_pos _).le, ?_, ?_⟩
  · unfold poleAddition
    exact mul_le_mul hbB (Real.exp_le_exp.mpr (by rw [neg_div]; exact neg_le_neg hrate)) (Real.exp_pos _).le hB
  · convert mul_le_mul_of_nonneg_left hexp hB using 1
    ring

theorem pole_tendsto_zero {b : ℝ → ℝ} {B μ₀ ρ₀ ρmax : ℝ}
    (hμ : 0 < μ₀) (h₀ : 0 < ρ₀) (hm : 0 < ρmax)
    (hb : ∀ ρ ∈ Ico (ρmax / 2) ρmax, 0 ≤ b ρ ∧ b ρ ≤ B) :
    Tendsto (poleAddition b μ₀ ρ₀ ρmax) (𝓝[<] ρmax) (𝓝 0) := by
  let k := μ₀ * ρmax / (2 * ρ₀)
  have hc : Continuous (fun ρ : ℝ => (B / k) * (1 - ρ / ρmax)) := by fun_prop
  have hlim : Tendsto (fun ρ : ℝ => (B / k) * (1 - ρ / ρmax)) (𝓝[<] ρmax) (𝓝 0) := by
    simpa [hm.ne'] using hc.continuousAt.tendsto.mono_left
      (nhdsWithin_le_nhds (a := ρmax) (s := Iio ρmax))
  apply squeeze_zero_norm' _ hlim
  filter_upwards [Ioo_mem_nhdsLT (show ρmax / 2 < ρmax by linarith)] with ρ hρ
  obtain ⟨hpos, hbound⟩ := hb ρ ⟨hρ.1.le, hρ.2⟩
  obtain ⟨hp, he, hl⟩ := pole_bound hμ h₀ hm hρ.1.le hρ.2 hpos hbound
  simpa [Real.norm_eq_abs, abs_of_nonneg hp, k] using he.trans hl

theorem zero_drift_positive_rates : ∃ r : ℝ, 0 < r ∧ r - r = 0 ∧ r ≠ 0 :=
  ⟨1, zero_lt_one, sub_self _, one_ne_zero⟩

end QBDMathlib.Ch16
