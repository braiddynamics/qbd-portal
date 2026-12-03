module

public import QBDMathlib.Ch16.Defs
public import Mathlib.Analysis.SpecialFunctions.Pow.Continuity
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

@[expose] public section

namespace QBDMathlib.Ch16
open Filter Set
open scoped Topology

theorem brown_york_volume_subtracted {R z d g g' q : ℝ} (hR : R ≠ 0) (hz : z ≠ 0) :
    let γ := (R ^ 2 / z ^ 2) * g
    let Kij := (R / z ^ 2) * g - (R / (2 * z)) * g'
    let K := d / R - (z / (2 * R)) * q
    K * γ - Kij - ((d - 1) / R) * γ = (R / (2 * z)) * (g' - q * g) := by
  dsimp only
  field_simp
  ring

private theorem stress_rescaling_factor {R z : ℝ} (hR : 0 < R) (hz : 0 < z) (d G : ℝ) :
    (R / z) ^ (d - 2) * (1 / (8 * Real.pi * G)) * (R / (2 * z)) =
      (R ^ (d - 1) / (16 * Real.pi * G)) / z ^ (d - 1) := by
  rw [Real.div_rpow hR.le hz.le,
    show d - 1 = (d - 2) + 1 by ring, Real.rpow_add hR, Real.rpow_add hz, Real.rpow_one,
    Real.rpow_one]
  by_cases hG : G = 0
  · simp [hG]
  · field_simp [hG, Real.pi_ne_zero, hz.ne', (Real.rpow_pos_of_pos hz _).ne']
    ring

theorem normalizable_stress_limit {R G : ℝ} (hR : 0 < R) (d h trh η : ℝ)
    (g g' q r₁ r₂ : ℝ → ℝ)
    (hg : Tendsto g (𝓝[>] 0) (𝓝 η))
    (hg' : ∀ z > 0, g' z = d * z ^ (d - 1) * h + r₁ z)
    (hq : ∀ z > 0, q z = d * z ^ (d - 1) * trh + r₂ z)
    (hr₁ : Tendsto (fun z => r₁ z / z ^ (d - 1)) (𝓝[>] 0) (𝓝 0))
    (hr₂ : Tendsto (fun z => r₂ z / z ^ (d - 1)) (𝓝[>] 0) (𝓝 0)) :
    Tendsto (fun z : ℝ => (R / z) ^ (d - 2) * (1 / (8 * Real.pi * G)) *
      (R / (2 * z)) * (g' z - q z * g z)) (𝓝[>] 0)
      (𝓝 (d * R ^ (d - 1) / (16 * Real.pi * G) * (h - η * trh))) := by
  let C := R ^ (d - 1) / (16 * Real.pi * G)
  have hl : Tendsto (fun z => C * ((d * h + r₁ z / z ^ (d - 1)) -
      (d * trh + r₂ z / z ^ (d - 1)) * g z)) (𝓝[>] 0)
      (𝓝 (C * ((d * h + 0) - (d * trh + 0) * η))) :=
    (((hr₁.const_add (d * h)).sub ((hr₂.const_add (d * trh)).mul hg)).const_mul C)
  have eq : C * ((d * h + 0) - (d * trh + 0) * η) = d * C * (h - η * trh) := by ring
  rw [eq] at hl
  convert hl.congr' ?_ using 1
  · congr 1
    dsimp [C]
    ring
  · filter_upwards [self_mem_nhdsWithin (a := (0 : ℝ)) (s := Ioi 0)] with z hz
    have hz' : 0 < z := hz
    rw [stress_rescaling_factor hR hz' d G, hg' z hz', hq z hz']
    change C * _ = C / z ^ (d - 1) * _
    have hzn := (Real.rpow_pos_of_pos hz' (d - 1)).ne'
    field_simp [hzn]

theorem normalizable_traceless_stress_limit {R G : ℝ} (hR : 0 < R) (d h η : ℝ)
    (g g' q r₁ r₂ : ℝ → ℝ)
    (hg : Tendsto g (𝓝[>] 0) (𝓝 η))
    (hg' : ∀ z > 0, g' z = d * z ^ (d - 1) * h + r₁ z)
    (hq : ∀ z > 0, q z = r₂ z)
    (hr₁ : Tendsto (fun z => r₁ z / z ^ (d - 1)) (𝓝[>] 0) (𝓝 0))
    (hr₂ : Tendsto (fun z => r₂ z / z ^ (d - 1)) (𝓝[>] 0) (𝓝 0)) :
    Tendsto (fun z : ℝ => (R / z) ^ (d - 2) * (1 / (8 * Real.pi * G)) *
      (R / (2 * z)) * (g' z - q z * g z)) (𝓝[>] 0)
      (𝓝 (d * R ^ (d - 1) / (16 * Real.pi * G) * h)) := by
  simpa using normalizable_stress_limit hR d h 0 η g g' q r₁ r₂ hg hg'
    (fun z hz => by simpa using hq z hz) hr₁ hr₂

theorem scalar_source_extraction (s : AsymptoticScalarData) :
    Tendsto (fun z => z ^ (s.Δ - s.d) * s.field z) (𝓝[>] 0) (𝓝 s.φ₀) := by
  have hgap : 0 < 2 * s.Δ - s.d := by linarith [s.aboveBreitenlohner]
  have hpow : Tendsto (fun z : ℝ => z ^ (2 * s.Δ - s.d)) (𝓝[>] 0) (𝓝 0) := by
    have hc := Real.continuousAt_rpow_const 0 (2 * s.Δ - s.d) (Or.inr hgap.le)
    simpa only [Real.zero_rpow hgap.ne'] using hc.continuousWithinAt.tendsto
  have hsum : Tendsto (fun z : ℝ => s.φ₀ + z ^ (2 * s.Δ - s.d) * s.φNorm +
      z ^ (2 * s.Δ - s.d) * (s.remainder z / z ^ s.Δ)) (𝓝[>] 0) (𝓝 s.φ₀) := by
    simpa only [zero_mul, add_zero] using
      ((hpow.mul_const s.φNorm).const_add s.φ₀).add (hpow.mul s.remainder_little_o)
  apply hsum.congr'
  filter_upwards [self_mem_nhdsWithin (a := (0 : ℝ)) (s := Ioi 0)] with z hz
  have hz' : 0 < z := hz
  have hsource : z ^ (s.Δ - s.d) * z ^ (s.d - s.Δ) = 1 := by
    rw [← Real.rpow_add hz', show s.Δ - s.d + (s.d - s.Δ) = 0 by ring, Real.rpow_zero]
  have hnorm : z ^ (s.Δ - s.d) * z ^ s.Δ = z ^ (2 * s.Δ - s.d) := by
    rw [← Real.rpow_add hz', show s.Δ - s.d + s.Δ = 2 * s.Δ - s.d by ring]
  have hrem : z ^ (2 * s.Δ - s.d) * (s.remainder z / z ^ s.Δ) =
      z ^ (s.Δ - s.d) * s.remainder z := by
    rw [← hnorm]
    field_simp [(Real.rpow_pos_of_pos hz' s.Δ).ne']
  rw [s.expansion z hz', hrem, mul_add, mul_add, ← mul_assoc, hsource, one_mul, ← mul_assoc, hnorm]

theorem scalar_response_extraction (s : AsymptoticScalarData) (hsource : s.φ₀ = 0) :
    Tendsto (fun z => z ^ (-s.Δ) * s.field z) (𝓝[>] 0) (𝓝 s.φNorm) := by
  have hsum : Tendsto (fun z => s.φNorm + s.remainder z / z ^ s.Δ)
      (𝓝[>] 0) (𝓝 s.φNorm) := by
    simpa only [add_zero] using s.remainder_little_o.const_add s.φNorm
  apply hsum.congr'
  filter_upwards [self_mem_nhdsWithin (a := (0 : ℝ)) (s := Ioi 0)] with z hz
  have hz' : 0 < z := hz
  rw [s.expansion z hz', hsource, mul_zero, zero_add, Real.rpow_neg hz'.le]
  field_simp [(Real.rpow_pos_of_pos hz' s.Δ).ne']

theorem feffermanGraham_stress_limit (fg : FeffermanGrahamData) :
    Tendsto (fun z : ℝ => (fg.R / z) ^ (fg.d - 2) * (1 / (8 * Real.pi * fg.G)) *
      (fg.R / (2 * z)) * (fg.g' z - fg.q z * fg.g z)) (𝓝[>] 0)
      (𝓝 (fg.d * fg.R ^ (fg.d - 1) / (16 * Real.pi * fg.G) * (fg.h - fg.η * fg.trh))) :=
  normalizable_stress_limit fg.hR fg.d fg.h fg.trh fg.η fg.g fg.g' fg.q fg.r₁ fg.r₂
    fg.hg fg.hg' fg.hq fg.hr₁ fg.hr₂

end QBDMathlib.Ch16
