module

public import QBDMathlib.Ch13.L13_3_3_ActionInvariance
public import QBDMathlib.Ch13.L13_3_4_DiscreteSchlafliIdentity
public import QBDMathlib.Ch13.L13_3_5_BianchiErrorScaling
public import QBDMathlib.Ch13.L13_1_5_DiscreteStressEnergyContinuumLimit

@[expose] public section

open scoped BigOperators

namespace QBDMathlib.Ch13

open QBD.Ch11 QBD.Ch13 QBDMathlib.Ch11 Filter MeasureTheory
open scoped Topology

/-- Finite action symmetries and the separate divergence error estimate. -/
theorem discrete_divergence_free_geometry {V : Type} [Fintype V] (G : CausalGraph V)
    (φ : CausalAutomorphism G) {c : ℝ} (hc : 0 < c)
    (divergenceNorm ℓ₀ N : ℕ → ℝ) (C₁ C₂ : ℝ)
    (hℓ : Tendsto ℓ₀ atTop (𝓝 0)) (hN : Tendsto N atTop atTop)
    (hnonneg : ∀ t, 0 ≤ divergenceNorm t)
    (hbound : ∀ t, divergenceNorm t ≤
      C₁ * ℓ₀ t ^ 2 + C₂ * (Real.log (N t) ^ 2 / Real.sqrt (N t))) :
    ((∑ e ∈ edgeSet G, curvature (graphCost G) (causalDistribution G)
      (φ.toFun e.1) (φ.toFun e.2)) = action G (graphCost G) (causalDistribution G)) ∧
    action G (fun x y => c * graphCost G x y) (causalDistribution G) =
      action G (graphCost G) (causalDistribution G) ∧
    Tendsto divergenceNorm atTop (𝓝 0) :=
  ⟨action_invariant φ, action_scale G _ _ (fun _ _ => Nat.cast_nonneg _) hc,
    bianchi_error_scaling divergenceNorm ℓ₀ N C₁ C₂ hℓ hN hnonneg hbound⟩

/-- For a represented deformation, identify the limiting weighted action
variation with the continuum divergence pairing after integration by parts. -/
theorem continuum_geometry_divergence_zero {X : Type*}
    [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X] [BorelSpace X]
    (ν : Measure X) [IsFiniteMeasure ν] [ν.IsOpenPosMeasure]
    {E : ℕ → Type*} [∀ t, Fintype (E t)] (N : ∀ t, E t → ℝ)
    (ℓ₀ : ℕ → ℝ) (hℓ : Tendsto ℓ₀ atTop (𝓝 0))
    (divG : X → ℝ) (hdiv : Continuous divG)
    (hcomparison : ∀ ψ : X → ℝ, Continuous ψ →
      ∃ (δK : ∀ t, E t → ℝ) (variationNorm : ℕ → ℝ) (C M : ℝ),
        0 ≤ C ∧ (∀ t, |∑ e, N t e * δK t e| ≤ C * ℓ₀ t ^ 2 * variationNorm t) ∧
        (∀ t, variationNorm t ≤ M) ∧
        Tendsto (fun t => ∑ e, N t e * δK t e) atTop
          (𝓝 (-2 * ∫ x, ψ x * divG x ∂ν))) :
    ∀ x, divG x = 0 := by
  apply continuous_eq_zero_of_test_pairing ν hdiv
  intro ψ hψ
  obtain ⟨δK, variationNorm, C, M, hC, hbound, hvar, hpair⟩ := hcomparison ψ hψ
  have hz := weighted_curvature_variation_tendsto N δK ℓ₀ variationNorm hC hℓ hbound hvar
  have he := tendsto_nhds_unique hpair hz
  linarith

end QBDMathlib.Ch13
