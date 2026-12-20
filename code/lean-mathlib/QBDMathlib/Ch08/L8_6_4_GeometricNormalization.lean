module

public import QBDMathlib.Ch08.Defs
public import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
public import Mathlib.MeasureTheory.Group.Integral

@[expose] public section

open scoped Interval

namespace QBDMathlib.Ch08

theorem spherical_normalization :
    (2 * Real.pi) * (∫ θ in (0 : ℝ)..Real.pi, Real.sin θ) = 4 * Real.pi := by
  rw [integral_sin, Real.cos_zero, Real.cos_pi]
  ring

theorem round_three_sphere_normalization :
    (4 * Real.pi) * (∫ θ in (0 : ℝ)..Real.pi, Real.sin θ ^ 2) = 2 * Real.pi ^ 2 := by
  rw [integral_sin_sq, Real.sin_zero, Real.sin_pi]
  ring

open MeasureTheory in
theorem normalized_haar_translation {G : Type} [Group G] [MeasurableSpace G] [MeasurableMul G]
    (μ : Measure G) [Measure.IsMulLeftInvariant μ] (weight : G → ℝ) (g : G) :
    (∫ x, weight (g * x) / (2 * Real.pi ^ 2) ∂μ) =
      ∫ x, weight x / (2 * Real.pi ^ 2) ∂μ :=
  integral_mul_left_eq_self (μ := μ) (fun x => weight x / (2 * Real.pi ^ 2)) g

/-- The separate topological volume factor from the equilibrium specification. -/
noncomputable def topologicalVolume : ℝ := (2 + 4 * Real.sqrt 2) / 9

theorem topological_volume_bracket : (0.85076 : ℝ) < topologicalVolume ∧
    topologicalVolume < 0.85077 := by
  have low : (1.414213 : ℝ) < Real.sqrt 2 := (Real.lt_sqrt (by norm_num)).2 (by norm_num)
  have high : Real.sqrt 2 < (1.414214 : ℝ) :=
    (Real.sqrt_lt (by norm_num) (by norm_num)).2 (by norm_num)
  unfold topologicalVolume
  constructor <;> linarith

end QBDMathlib.Ch08

#print axioms QBDMathlib.Ch08.spherical_normalization
#print axioms QBDMathlib.Ch08.round_three_sphere_normalization
#print axioms QBDMathlib.Ch08.normalized_haar_translation
#print axioms QBDMathlib.Ch08.topological_volume_bracket
