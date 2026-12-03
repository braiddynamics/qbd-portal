module

public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Tactic

@[expose] public section

namespace QBDMathlib.Ch15

open Set MeasureTheory
open scoped BigOperators

theorem metric_comparison {g g' m k f q : ℝ} (hm : 0 < m) (hk : 0 ≤ k * f)
    (h : m * q ≤ g) (hp : |g' - g| ≤ k * f * q) :
    (1 - k * f / m) * g ≤ g' ∧ g' ≤ (1 + k * f / m) * g := by
  have e := mul_le_mul_of_nonneg_left h (div_nonneg hk hm.le)
  have hcancel : k * f / m * (m * q) = k * f * q := by field_simp
  rw [hcancel] at e
  obtain ⟨lo, hi⟩ := abs_le.mp hp
  constructor <;> linarith only [lo, hi, e, sub_mul (1 : ℝ) (k * f / m) g,
    add_mul (1 : ℝ) (k * f / m) g, one_mul g]

theorem integral_speed_comparison {T : Type*} [MeasurableSpace T] {μ : Measure T}
    {u v : T → ℝ} {a b : ℝ} (hu : Integrable u μ) (hv : Integrable v μ)
    (h : ∀ᵐ t ∂μ, a * u t ≤ v t ∧ v t ≤ b * u t) :
    a * (∫ t, u t ∂μ) ≤ ∫ t, v t ∂μ ∧
      (∫ t, v t ∂μ) ≤ b * ∫ t, u t ∂μ := by
  constructor
  · simpa only [integral_const_mul] using integral_mono_ae (hu.const_mul a) hv (h.mono fun _ h => h.1)
  · simpa only [integral_const_mul] using integral_mono_ae hv (hu.const_mul b) (h.mono fun _ h => h.2)

theorem sqrt_speed_comparison {x y ε : ℝ} (hx : 0 ≤ x) (hε : ε < 1)
    (lo : (1 - ε) * x ≤ y) (hi : y ≤ (1 + ε) * x) :
    Real.sqrt (1 - ε) * Real.sqrt x ≤ Real.sqrt y ∧
      Real.sqrt y ≤ Real.sqrt (1 + ε) * Real.sqrt x := by
  constructor
  · rw [← Real.sqrt_mul (by linarith : 0 ≤ 1 - ε)]
    exact Real.sqrt_le_sqrt lo
  · rw [← Real.sqrt_mul' (1 + ε) hx]
    exact Real.sqrt_le_sqrt hi

theorem integral_length_comparison {T : Type*} [MeasurableSpace T] {μ : Measure T}
    {g g' : T → ℝ} {ε : ℝ} (hε : ε < 1)
    (hg : Integrable (fun t => Real.sqrt (g t)) μ)
    (hg' : Integrable (fun t => Real.sqrt (g' t)) μ)
    (h : ∀ᵐ t ∂μ, 0 ≤ g t ∧ (1 - ε) * g t ≤ g' t ∧ g' t ≤ (1 + ε) * g t) :
    Real.sqrt (1 - ε) * (∫ t, Real.sqrt (g t) ∂μ) ≤ ∫ t, Real.sqrt (g' t) ∂μ ∧
      (∫ t, Real.sqrt (g' t) ∂μ) ≤ Real.sqrt (1 + ε) * ∫ t, Real.sqrt (g t) ∂μ :=
  integral_speed_comparison hg hg' (h.mono fun _ h => sqrt_speed_comparison h.1 hε h.2.1 h.2.2)

theorem length_infimum_comparison {Curve : Type*} [Nonempty Curve] (u v : Curve → ℝ)
    {a b : ℝ} (ha : 0 ≤ a) (hb : 0 < b) (hu : ∀ γ, 0 ≤ u γ)
    (h : ∀ γ, a * u γ ≤ v γ ∧ v γ ≤ b * u γ) :
    a * sInf (range u) ≤ sInf (range v) ∧ sInf (range v) ≤ b * sInf (range u) := by
  have ub : BddBelow (range u) := ⟨0, by rintro _ ⟨γ, rfl⟩; exact hu γ⟩
  have vb : BddBelow (range v) :=
    ⟨0, by rintro _ ⟨γ, rfl⟩; exact (mul_nonneg ha (hu γ)).trans (h γ).1⟩
  constructor
  · apply le_csInf (range_nonempty _)
    rintro _ ⟨γ, rfl⟩
    exact (mul_le_mul_of_nonneg_left (csInf_le ub (mem_range_self γ)) ha).trans (h γ).1
  · rw [← div_le_iff₀' hb]
    apply le_csInf (range_nonempty _)
    rintro _ ⟨γ, rfl⟩
    rw [div_le_iff₀' hb]
    exact (csInf_le vb (mem_range_self γ)).trans (h γ).2

end QBDMathlib.Ch15
