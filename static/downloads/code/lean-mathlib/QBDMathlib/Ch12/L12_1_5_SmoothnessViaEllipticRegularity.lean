module

public import QBDMathlib.Ch12.Defs
public import QBD.Ch12.L12_1_5_SobolevIndexLadder
public import Mathlib.Analysis.Calculus.ContDiff.Defs
public import Mathlib.LinearAlgebra.Matrix.PosDef
public import Mathlib.Algebra.Order.Star.Real
public import Mathlib.Analysis.InnerProductSpace.PiL2

@[expose] public section

open scoped Matrix ContDiff

namespace QBDMathlib.Ch12

theorem smooth_of_sobolev_gain {X Y : Type*}
    [NormedAddCommGroup X] [NormedSpace ℝ X]
    [NormedAddCommGroup Y] [NormedSpace ℝ Y] (f : X → Y)
    (H : ℕ → Prop) (s₀ : ℕ) (hbase : H s₀)
    (hgain : ∀ s, H s → H (s + 2))
    (hembed : ∀ s k : ℕ, k + 2 < s → H s → ContDiff ℝ k f) :
    ContDiff ℝ ∞ f := by
  have hlevels (m : ℕ) : H (QBD.Ch12.sobolevOrder s₀ m) := by
    induction m with
    | zero => simpa [QBD.Ch12.sobolevOrder] using hbase
    | succ m hm => rw [QBD.Ch12.sobolevOrder_succ]; exact hgain _ hm
  rw [contDiff_infty]
  intro k
  obtain ⟨m, hm⟩ := QBD.Ch12.exists_sobolevOrder_gt s₀ k
  exact hembed _ k hm (hlevels m)

noncomputable def inverseMetric (J cov : Matrix (Fin 4) (Fin 4) ℝ) :
    Matrix (Fin 4) (Fin 4) ℝ := J * cov * Jᵀ

theorem inverseMetric_posDef (J cov : Matrix (Fin 4) (Fin 4) ℝ)
    (hJ : Function.Injective J.vecMul) (hcov : cov.PosDef) :
    (inverseMetric J cov).PosDef := by
  simpa [inverseMetric, Matrix.conjTranspose_eq_transpose_of_trivial] using
    hcov.mul_mul_conjTranspose_same hJ

theorem inverseMetric_symmetric (J cov : Matrix (Fin 4) (Fin 4) ℝ)
    (hJ : Function.Injective J.vecMul) (hcov : cov.PosDef) :
    (inverseMetric J cov)ᵀ = inverseMetric J cov := by
  simpa [Matrix.conjTranspose_eq_transpose_of_trivial] using
    (inverseMetric_posDef J cov hJ hcov).isHermitian.eq

theorem metric_unique (J cov : Matrix (Fin 4) (Fin 4) ℝ)
    (hJ : Function.Injective J.vecMul) (hcov : cov.PosDef) :
    ∃! g, inverseMetric J cov * g = 1 := by
  have h := (inverseMetric_posDef J cov hJ hcov).isUnit
  let _ : Invertible (inverseMetric J cov) := h.invertible
  exact ⟨⅟(inverseMetric J cov), mul_invOf_self _, fun g hg => by
    calc
      g = ⅟(inverseMetric J cov) * (inverseMetric J cov * g) := by
        rw [← mul_assoc, invOf_mul_self, one_mul]
      _ = _ := by rw [hg, mul_one]⟩


/-- The Jacobian in the standard orthonormal coordinate frame. -/
noncomputable def coordinateJacobian
    (Φ : EuclideanSpace ℝ (Fin 4) → EuclideanSpace ℝ (Fin 4))
    (x : EuclideanSpace ℝ (Fin 4)) : Matrix (Fin 4) (Fin 4) ℝ :=
  Matrix.of fun i j => fderiv ℝ Φ x (EuclideanSpace.single j 1) i

theorem coordinate_inverse_metric
    (Φ : EuclideanSpace ℝ (Fin 4) → EuclideanSpace ℝ (Fin 4))
    (x : EuclideanSpace ℝ (Fin 4))
    (hJ : Function.Injective (coordinateJacobian Φ x).vecMul) :
    let J := coordinateJacobian Φ x
    (J * Jᵀ).PosDef ∧ (J * Jᵀ)ᵀ = J * Jᵀ ∧ (∃! g, (J * Jᵀ) * g = 1) := by
  dsimp only
  simpa [inverseMetric] using
    And.intro (inverseMetric_posDef _ 1 hJ Matrix.PosDef.one)
      (And.intro (inverseMetric_symmetric _ 1 hJ Matrix.PosDef.one)
        (metric_unique _ 1 hJ Matrix.PosDef.one))

end QBDMathlib.Ch12
