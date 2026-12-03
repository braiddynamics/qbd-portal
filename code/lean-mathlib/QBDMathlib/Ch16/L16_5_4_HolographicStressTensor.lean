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

end QBDMathlib.Ch16
