module

public import QBDMathlib.Ch15.L15_4_3_NoSignalingMarginal
public import QBDMathlib.Ch15.L15_4_4_BraidTranslationLength

@[expose] public section

namespace QBDMathlib.Ch15

open QBDMathlib.Core.Matrix
open MeasureTheory Filter
open scoped BigOperators Topology

theorem teleportation_and_braid_length {F Ω : Type*} [Fintype F] [DecidableEq F]
    [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ]
    (ρ : Matrix (F × Qubit) (F × Qubit) ℂ) (Z : ℕ → Ω → ℝ) {K lambda₁ : ℝ}
    (hlambda₁ : 0 < lambda₁) (hZ : ∀ C, Measurable (Z C)) (hb : ∀ C x, 0 ≤ Z C x ∧ Z C x ≤ K)
    (hp : ∀ ε > 0, Tendsto (fun C => μ.real {x | ε < |Z C x - lambda₁|}) atTop (𝓝 0)) :
    (∑ m : Fin 4, correctedBranch (tensor (1 : Matrix F F ℂ) (teleportCorrection m)) ρ) = ρ ∧
      referenceTwirl ρ = tensor (partialTraceB_gen ρ) ((1 / 2 : ℂ) • 1) ∧
      Tendsto (fun C => ∫ x, 2 * Z C x ∂μ) atTop (𝓝 (2 * lambda₁)) ∧ 0 < 2 * lambda₁ :=
  ⟨teleport_reference_recovery ρ, reference_decoupling ρ, bounded_peeling_mean μ Z hlambda₁ hZ hb hp⟩

end QBDMathlib.Ch15
