module

public import QBD.Ch16.L16_2_6_TriangulationIncidenceCore
public import QBDMathlib.Ch16.Defs
public import Mathlib.LinearAlgebra.CrossProduct
public import Mathlib.Analysis.InnerProductSpace.PiL2

@[expose] public section

namespace QBDMathlib.Ch16
open scoped Matrix

theorem cross_dilation (s : ℝ) (u v : Fin 3 → ℝ) :
    ‖(EuclideanSpace.equiv (𝕜 := ℝ) (ι := Fin 3)).symm ((s • u) ⨯₃ (s • v))‖ =
      s ^ 2 * ‖(EuclideanSpace.equiv (𝕜 := ℝ) (ι := Fin 3)).symm (u ⨯₃ v)‖ := by
  rw [show (s • u) ⨯₃ (s • v) = (s ^ 2) • (u ⨯₃ v) by
    simp [map_smul, smul_smul, pow_two]]
  rw [map_smul, norm_smul, Real.norm_eq_abs, abs_of_nonneg (sq_nonneg s)]

theorem calibrated_face_ratio {F ℓ : ℝ} (hF : 0 < F) (hℓ : 0 < ℓ) :
    (F * Real.log 2) / (F * (4 * Real.log 2 * ℓ ^ 2) / ℓ ^ 2) = 1 / 4 := by
  have hlog : Real.log 2 ≠ 0 := (Real.log_pos (by norm_num)).ne'
  field_simp [hF.ne', hℓ.ne', hlog]

end QBDMathlib.Ch16
