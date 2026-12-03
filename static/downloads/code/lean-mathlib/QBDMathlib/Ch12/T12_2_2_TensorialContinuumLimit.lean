module

public import QBDMathlib.Ch12.L12_2_5_EFEConvergence

@[expose] public section

open MeasureTheory Filter
open scoped Topology

namespace QBDMathlib.Ch12

/-- Weak limits of the same normalized local averaging map satisfy the microscopic coupling. -/
theorem tensorial_continuum_limit {X : Type*}
    [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X] [BorelSpace X]
    (ν : Measure X) [IsFiniteMeasure ν] [ν.IsOpenPosMeasure] (νt : ℕ → Measure X)
    {E : ℕ → Type*} [∀ t, Fintype (E t)] {d : ℕ}
    (W : ∀ t, X → EdgeWeights (E t)) (n : ∀ t, X → E t → Fin d → ℝ)
    (Gt Tt : ∀ t, X → E t → ℝ) (G T : X → Matrix (Fin d) (Fin d) ℝ) (κ : ℝ)
    (hfinite : ∀ t x e, Gt t x e = κ * Tt t x e)
    (hG : ∀ i j, Continuous (fun x => G x i j)) (hT : ∀ i j, Continuous (fun x => T x i j))
    (hweakG : ∀ i j (φ : X → ℝ), Continuous φ →
      Tendsto (fun t => ∫ x, φ x * tensorAverage (W t x) (n t x) (Gt t x) i j ∂νt t)
        atTop (𝓝 (∫ x, φ x * G x i j ∂ν)))
    (hweakT : ∀ i j (φ : X → ℝ), Continuous φ →
      Tendsto (fun t => ∫ x, φ x * tensorAverage (W t x) (n t x) (Tt t x) i j ∂νt t)
        atTop (𝓝 (∫ x, φ x * T x i j ∂ν))) :
    ∀ x, G x = κ • T x := by
  intro x
  ext i j
  apply pointwise_field_equation_of_weak_limits ν νt (fun x => G x i j)
    (fun x => T x i j) (fun t x => tensorAverage (W t x) (n t x) (Gt t x) i j)
    (fun t x => tensorAverage (W t x) (n t x) (Tt t x) i j) κ (hG i j) (hT i j)
    ?_ (hweakG i j) (hweakT i j) x
  intro t y
  rw [tensorAverage_field_equation (W t y) (n t y) (Gt t y) (Tt t y) κ (hfinite t y)]
  rfl

end QBDMathlib.Ch12
