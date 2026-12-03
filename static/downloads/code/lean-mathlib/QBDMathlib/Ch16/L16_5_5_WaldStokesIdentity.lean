module

public import QBDMathlib.Ch16.Defs
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.Analysis.Calculus.Deriv.Add
public import Mathlib.Analysis.Calculus.Deriv.Mul
public import Mathlib.Analysis.Calculus.Deriv.Pow
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

@[expose] public section

namespace QBDMathlib.Ch16
open MeasureTheory

noncomputable def ballKillingTime (RA t z r : ℝ) : ℝ :=
  (Real.pi / RA) * (RA ^ 2 - t ^ 2 - z ^ 2 - r ^ 2)

theorem ballKilling_boundary (RA r : ℝ) :
    ballKillingTime RA 0 0 r = (Real.pi / RA) * (RA ^ 2 - r ^ 2) := by
  simp [ballKillingTime]

theorem ballKilling_hemisphere {RA z r : ℝ} (h : z ^ 2 + r ^ 2 = RA ^ 2) :
    ballKillingTime RA 0 z r = 0 := by
  unfold ballKillingTime
  rw [← h]
  ring

/-- Differentiate along the outward radial unit direction, scaled by z/R. -/
theorem ballKilling_normal {RA R z r : ℝ} (hRA : 0 < RA) (hR : 0 < R)
    (h : z ^ 2 + r ^ 2 = RA ^ 2) :
    HasDerivAt (fun s : ℝ =>
      ballKillingTime RA 0 (z + s * (z / R) * (z / RA))
        (r + s * (z / R) * (r / RA))) (-2 * Real.pi * z / R) 0 := by
  have hz : HasDerivAt (fun s : ℝ => z + s * (z / R) * (z / RA))
      (z / R * (z / RA)) 0 := by
    have h' : HasDerivAt (fun s : ℝ => s * (z / R) * (z / RA)) _ 0 :=
      ((hasDerivAt_id (0 : ℝ)).mul_const (z / R)).mul_const (z / RA)
    simpa only [zero_add, one_mul] using h'.const_add z
  have hr : HasDerivAt (fun s : ℝ => r + s * (z / R) * (r / RA))
      (z / R * (r / RA)) 0 := by
    have h' : HasDerivAt (fun s : ℝ => s * (z / R) * (r / RA)) _ 0 :=
      ((hasDerivAt_id (0 : ℝ)).mul_const (z / R)).mul_const (r / RA)
    simpa only [zero_add, one_mul] using h'.const_add r
  unfold ballKillingTime
  have hd := HasDerivAt.sub (HasDerivAt.sub
    (hasDerivAt_const (0 : ℝ) (RA ^ 2 - (0 : ℝ) ^ 2)) (hz.pow 2)) (hr.pow 2)
  convert HasDerivAt.const_mul (Real.pi / RA) hd using 1
  norm_num
  field_simp [hRA.ne', hR.ne']
  linear_combination z * h

theorem wald_normal_block_cancellation (κ trh : ℝ) :
    κ * (-2 * (trh / 2) + trh) = 0 := by ring

theorem wald_area_charge (G δA : ℝ) :
    ((2 * Real.pi) / (8 * Real.pi * G)) * δA = δA / (4 * G) := by
  by_cases hG : G = 0
  · simp [hG]
  · field_simp [Real.pi_ne_zero, hG]
    ring

theorem wald_stokes {X : Type*} [MeasurableSpace X] (μ : Measure X)
    (δS δH : ℝ) (dχ density : X → ℝ)
    (hstokes : δH - δS = ∫ x, dχ x ∂μ)
    (hoff : ∀ x, dχ x = -2 * density x) :
    δS - δH = 2 * ∫ x, density x ∂μ := by
  have h : (∫ x, dχ x ∂μ) = -2 * ∫ x, density x ∂μ := by
    simp_rw [hoff, integral_const_mul]
  linarith

theorem wald_stokes_first_law_iff {X : Type*} [MeasurableSpace X] (μ : Measure X)
    (δS δH : ℝ) (dχ density : X → ℝ)
    (hstokes : δH - δS = ∫ x, dχ x ∂μ) (hoff : ∀ x, dχ x = -2 * density x) :
    δS = δH ↔ (∫ x, density x ∂μ) = 0 := by
  have h := wald_stokes μ δS δH dχ density hstokes hoff
  constructor <;> intro he <;> linarith

end QBDMathlib.Ch16
