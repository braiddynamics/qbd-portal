module

public import QBDMathlib.Ch13.L13_1_4_FluxSeparation
public import QBDMathlib.Ch12.L12_2_5_EFEConvergence

@[expose] public section

open scoped BigOperators

namespace QBDMathlib.Ch13

open QBDMathlib.Ch12 Filter MeasureTheory
open scoped Topology

variable {V Ω : Type} {E : Type*} [Fintype Ω] [Fintype E] {d : ℕ}

/-- Average the flux of each chosen directed representative with the Chapter 12 map. -/
noncomputable def averagedStress (tick : SlotTick V Ω) (slot : E → V × V)
    (W : EdgeWeights E) (n : E → Fin d → ℝ) : Matrix (Fin d) (Fin d) ℝ :=
  tensorAverage W n fun e => stressEnergy tick (slot e).1 (slot e).2

theorem averagedStress_symm (tick : SlotTick V Ω) (slot : E → V × V)
    (W : EdgeWeights E) (n : E → Fin d → ℝ) (i j : Fin d) :
    averagedStress tick slot W n i j = averagedStress tick slot W n j i :=
  tensorAverage_symm W n _ i j

theorem stationary_averagedStress_zero (tick : SlotTick V Ω) (h : HasStationarySlots tick)
    (slot : E → V × V) (W : EdgeWeights E) (n : E → Fin d → ℝ) :
    averagedStress tick slot W n = 0 := by
  ext i j
  simp [averagedStress, tensorAverage, stationary_slot_flux tick h]

section Comparison

variable {X : Type*} [TopologicalSpace X] [CompactSpace X]
    [MeasurableSpace X] [BorelSpace X]

theorem continuous_eq_zero_of_test_pairing (ν : Measure X) [IsFiniteMeasure ν]
    [ν.IsOpenPosMeasure] {f : X → ℝ} (hf : Continuous f)
    (hpair : ∀ φ : X → ℝ, Continuous φ → (∫ x, φ x * f x ∂ν) = 0) :
    ∀ x, f x = 0 := by
  have hs := hpair f hf
  have hi : Integrable (fun x => f x * f x) ν := by
    have hff : Continuous (fun x => f x * f x) := hf.mul hf
    simpa using hff.continuousOn.integrableOn_compact'
      (μ := ν) isCompact_univ MeasurableSet.univ
  intro x
  by_contra hx
  have ho : IsOpen (Function.support (fun x => f x * f x)) :=
    isOpen_ne_fun (hf.mul hf) continuous_const
  have hp := ho.measure_pos ν ⟨x, mul_ne_zero hx hx⟩
  exact (ne_of_gt ((integral_pos_iff_support_of_nonneg
    (fun y => mul_self_nonneg (f y)) hi).mpr hp)) hs

/-- The comparison supplies the weak tensor limit and both integration-by-parts pairings.
The finite identity may have a residual tending to zero, as in the midpoint comparison. -/
theorem continuum_divergence_zero (ν : Measure X) [IsFiniteMeasure ν]
    [ν.IsOpenPosMeasure] (νt : ℕ → Measure X)
    (Tt : ℕ → X → Matrix (Fin d) (Fin d) ℝ) (T : X → Matrix (Fin d) (Fin d) ℝ)
    (divT : X → Fin d → ℝ) (gradient : (X → Fin d → ℝ) → X → Matrix (Fin d) (Fin d) ℝ)
    (discretePair residual : ℕ → (X → Fin d → ℝ) → ℝ)
    (hdiv : ∀ j, Continuous (fun x => divT x j))
    (hweak : ∀ i j (ψ : X → ℝ), Continuous ψ →
      Tendsto (fun t => ∫ x, ψ x * Tt t x i j ∂νt t) atTop (𝓝 (∫ x, ψ x * T x i j ∂ν)))
    (hgrad : ∀ φ : X → Fin d → ℝ, (∀ j, Continuous (fun x => φ x j)) →
      ∀ i j, Continuous (fun x => gradient φ x i j))
    (hzero : ∀ t φ, discretePair t φ = 0)
    (hdiscrete : ∀ t φ, (∀ j, Continuous (fun x => φ x j)) →
      (∑ i, ∑ j, ∫ x, gradient φ x i j * Tt t x i j ∂νt t) =
        -discretePair t φ + residual t φ)
    (hresidual : ∀ φ : X → Fin d → ℝ, (∀ j, Continuous (fun x => φ x j)) →
      Tendsto (fun t => residual t φ) atTop (𝓝 0))
    (hcontinuum : ∀ φ : X → Fin d → ℝ, (∀ j, Continuous (fun x => φ x j)) →
      (∑ i, ∑ j, ∫ x, gradient φ x i j * T x i j ∂ν) =
        -(∑ j, ∫ x, φ x j * divT x j ∂ν)) :
    ∀ x j, divT x j = 0 := by
  classical
  have hpair (φ : X → Fin d → ℝ) (hφ : ∀ j, Continuous (fun x => φ x j)) :
      (∑ j, ∫ x, φ x j * divT x j ∂ν) = 0 := by
    have hw := tendsto_finsetSum Finset.univ (fun i _ =>
      tendsto_finsetSum Finset.univ (fun j _ => hweak i j _ (hgrad φ hφ i j)))
    have hz : Tendsto (fun t => ∑ i, ∑ j, ∫ x, gradient φ x i j * Tt t x i j ∂νt t)
        atTop (𝓝 0) := by
      simpa only [hdiscrete _ _ hφ, hzero, neg_zero, zero_add] using hresidual φ hφ
    have hh := tendsto_nhds_unique hw hz
    rw [hcontinuum φ hφ, neg_eq_zero] at hh
    exact hh
  intro x j
  apply continuous_eq_zero_of_test_pairing ν (hdiv j) _ x
  intro ψ hψ
  let φ : X → Fin d → ℝ := fun y k => if k = j then ψ y else 0
  have hφ (k : Fin d) : Continuous (fun y => φ y k) := by
    by_cases hk : k = j
    · simpa [φ, hk] using hψ
    · simpa only [φ, ite_eq_right hk] using (continuous_const : Continuous (fun _ : X => (0 : ℝ)))
  have he (k : Fin d) : (∫ y, φ y k * divT y k ∂ν) =
      if k = j then (∫ y, ψ y * divT y j ∂ν) else 0 := by
    by_cases hk : k = j
    · subst k
      simp [φ]
    · simp [φ, hk]
  simpa only [he, Fintype.sum_ite_eq'] using hpair φ hφ

end Comparison

end QBDMathlib.Ch13
