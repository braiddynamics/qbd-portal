module

public import QBDMathlib.Ch13.L13_2_3_VariationalActionPrinciple
public import QBDMathlib.Ch13.L13_2_4_CurvatureFluxCoupling
public import QBDMathlib.Ch13.L13_2_5_GravitationalCouplingScale
public import QBD.Ch13.T13_2_2_FieldEquationsCore
public import QBDMathlib.Ch12.T12_2_2_TensorialContinuumLimit

@[expose] public section

open scoped BigOperators

namespace QBDMathlib.Ch13

open QBD.Ch11 QBDMathlib.Ch11 QBDMathlib.Ch12 Filter MeasureTheory
open scoped Topology

/-- Transport the constitutive law through the common normalized averaging map.
The microscopic law is obtained by testing the response against individual slots. -/
theorem emergent_field_equations {X : Type*} {V Ω : Type} [Fintype V] [Fintype Ω]
    [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X] [BorelSpace X]
    (ν : Measure X) [IsFiniteMeasure ν] [ν.IsOpenPosMeasure] (νt : ℕ → Measure X)
    {E : ℕ → Type*} [∀ t, Fintype (E t)] {d : ℕ}
    (W : ∀ t, X → EdgeWeights (E t)) (n : ∀ t, X → E t → Fin d → ℝ)
    (slot : ∀ t, E t → V × V) (graphs : ℕ → X → CausalGraph V)
    (ticks : ℕ → X → SlotTick V Ω) (G T : X → Matrix (Fin d) (Fin d) ℝ) (κ : ℝ)
    (hslot : ∀ t x e, (ticks t x).potential (slot t e).1 (slot t e).2)
    (hresponse : ∀ t x (v : V → V → ℝ),
      (∀ a b, ¬ (ticks t x).potential a b → v a b = 0) →
      ∑ a, ∑ b, v a b * einsteinTensor (graphs t x) a b =
        κ * (∑ a, ∑ b, v a b * stressEnergy (ticks t x) a b))
    (hG : ∀ i j, Continuous (fun x => G x i j)) (hT : ∀ i j, Continuous (fun x => T x i j))
    (hweakG : ∀ i j (φ : X → ℝ), Continuous φ →
      Tendsto (fun t => ∫ x, φ x * tensorAverage (W t x) (n t x)
        (fun e => einsteinTensor (graphs t x) (slot t e).1 (slot t e).2) i j ∂νt t)
        atTop (𝓝 (∫ x, φ x * G x i j ∂ν)))
    (hweakT : ∀ i j (φ : X → ℝ), Continuous φ →
      Tendsto (fun t => ∫ x, φ x * tensorAverage (W t x) (n t x)
        (fun e => stressEnergy (ticks t x) (slot t e).1 (slot t e).2) i j ∂νt t)
        atTop (𝓝 (∫ x, φ x * T x i j ∂ν))) :
    ∀ x, G x = κ • T x := by
  exact tensorial_continuum_limit ν νt W n _ _ G T κ
    (fun t x e => curvature_flux_coupling (graphs t x) (ticks t x) κ (hresponse t x)
      (slot t e).1 (slot t e).2 (hslot t x e))
    hG hT hweakG hweakT

end QBDMathlib.Ch13
