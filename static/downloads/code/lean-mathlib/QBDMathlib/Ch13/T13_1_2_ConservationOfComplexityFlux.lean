module

public import QBDMathlib.Ch13.L13_1_3_GlobalStationarity
public import QBDMathlib.Ch13.L13_1_4_FluxSeparation
public import QBDMathlib.Ch13.L13_1_5_DiscreteStressEnergyContinuumLimit

@[expose] public section

open scoped BigOperators

namespace QBDMathlib.Ch13

open QBDMathlib.Ch12 Filter MeasureTheory
open scoped Topology

/-- Slot stationarity gives both directed balances and zero projected stress. -/
theorem conservation_of_complexity_flux {V Ω E : Type} [Fintype V] [Fintype Ω] [Fintype E]
    {d : ℕ} (tick : SlotTick V Ω) (h : HasStationarySlots tick)
    (slot : E → V × V) (W : EdgeWeights E) (n : E → Fin d → ℝ) :
    (∀ a b, stressEnergy tick a b = 0) ∧
    (∀ a, (∑ b, (stressEnergy tick a b + stressEnergy tick b a)) = 0) ∧
    (∀ a, (∑ b, stressEnergy tick a b) = 0 ∧ (∑ b, stressEnergy tick b a) = 0) ∧
    averagedStress tick slot W n = 0 := by
  refine ⟨stationary_slot_flux tick h, ?_, flux_separation tick h,
    stationary_averagedStress_zero tick h slot W n⟩
  intro a
  obtain ⟨hout, hin⟩ := flux_separation tick h a
  rw [Finset.sum_add_distrib, hout, hin, add_zero]

/-- An invariant slot law gives the zero weak limit of the projected signed means. -/
theorem stationary_weak_stress_zero {X : Type*} {V Ω : Type} [Fintype Ω]
    [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X] [BorelSpace X]
    (ν : Measure X) [IsFiniteMeasure ν] [ν.IsOpenPosMeasure] (νt : ℕ → Measure X)
    {E : ℕ → Type*} [∀ t, Fintype (E t)] {d : ℕ}
    (ticks : ℕ → X → SlotTick V Ω) (h : ∀ t x, HasStationarySlots (ticks t x))
    (slot : ∀ t, E t → V × V) (W : ∀ t, X → EdgeWeights (E t))
    (n : ∀ t, X → E t → Fin d → ℝ) (T : X → Matrix (Fin d) (Fin d) ℝ)
    (hT : ∀ i j, Continuous (fun x => T x i j))
    (hweak : ∀ i j (φ : X → ℝ), Continuous φ →
      Tendsto (fun t => ∫ x, φ x * averagedStress (ticks t x) (slot t) (W t x) (n t x)
        i j ∂νt t) atTop (𝓝 (∫ x, φ x * T x i j ∂ν))) :
    ∀ x, T x = 0 := by
  intro x
  ext i j
  apply continuous_eq_zero_of_test_pairing ν (hT i j) _ x
  intro φ hφ
  have hw := hweak i j φ hφ
  simp only [stationary_averagedStress_zero (ticks _ _) (h _ _), Matrix.zero_apply,
    mul_zero, integral_zero] at hw
  exact tendsto_nhds_unique hw tendsto_const_nhds

end QBDMathlib.Ch13
