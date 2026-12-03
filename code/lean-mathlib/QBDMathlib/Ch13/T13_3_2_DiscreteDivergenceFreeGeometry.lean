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

/-- Causal automorphisms preserve all three branches of the discrete Einstein tensor. -/
theorem einsteinTensor_invariant {V : Type} [Fintype V] {G : CausalGraph V}
    (φ : CausalAutomorphism G) (a b : V) :
    einsteinTensor G (φ.toFun a) (φ.toFun b) = einsteinTensor G a b := by
  classical
  by_cases hab : a = b
  · subst b
    simp only [einsteinTensor]
    apply congrArg ((1 / 2 : ℝ) * ·)
    symm
    refine Finset.sum_nbij' φ.toFun φ.invFun ?_ ?_ ?_ ?_ ?_
    · intro c
      simpa only [Finset.mem_filter, Finset.mem_univ, true_and] using (φ.undirAdj_iff a c).mpr
    · intro c
      simpa only [Finset.mem_filter, Finset.mem_univ, true_and, CausalAutomorphism.symm, φ.left_inv]
        using (φ.symm.undirAdj_iff (φ.toFun a) c).mpr
    · intro c _
      exact φ.left_inv c
    · intro c _
      exact φ.right_inv c
    · intro c _
      exact (curvature_invariant φ a c).symm
  · have hφ : φ.toFun a ≠ φ.toFun b := fun h =>
      hab ((φ.left_inv a).symm.trans ((congrArg φ.invFun h).trans (φ.left_inv b)))
    by_cases edge : G.edge a b
    · simp only [einsteinTensor, ite_eq_right hab, ite_eq_right hφ,
        ite_eq_left edge, ite_eq_left ((φ.edge_iff a b).mpr edge), curvature_invariant φ]
    · simp only [einsteinTensor, ite_eq_right hab, ite_eq_right hφ,
        ite_eq_right edge, ite_eq_right (fun h => edge ((φ.edge_iff a b).mp h)), W1_invariant φ]

/-- Relabeling bijects the one-hop neighborhoods and preserves each tensor entry. -/
theorem einsteinDivergence_invariant {V : Type} [Fintype V] {G : CausalGraph V}
    (φ : CausalAutomorphism G) (a : V) :
    einsteinDivergence G (φ.toFun a) = einsteinDivergence G a := by
  classical
  unfold einsteinDivergence
  symm
  refine Finset.sum_nbij' φ.toFun φ.invFun ?_ ?_ ?_ ?_ ?_
  · intro b
    simpa only [Finset.mem_filter, Finset.mem_univ, true_and] using (φ.undirAdj_iff a b).mpr
  · intro b
    simpa only [Finset.mem_filter, Finset.mem_univ, true_and, CausalAutomorphism.symm, φ.left_inv]
      using (φ.symm.undirAdj_iff (φ.toFun a) b).mpr
  · intro b _
    exact φ.left_inv b
  · intro b _
    exact φ.right_inv b
  · intro b _
    exact (einsteinTensor_invariant φ a b).symm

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

/-- The uniform Bianchi bound forces the divergence to vanish along any vertex sequence. -/
theorem discrete_einsteinDivergence_tendsto_zero {V : ℕ → Type} [∀ t, Fintype (V t)]
    (G : ∀ t, CausalGraph (V t)) (ℓ₀ N : ℕ → ℝ) (C₁ C₂ : ℝ)
    (hℓ : Tendsto ℓ₀ atTop (𝓝 0)) (hN : Tendsto N atTop atTop)
    (hbound : ∀ t a, |einsteinDivergence (G t) a| ≤
      C₁ * ℓ₀ t ^ 2 + C₂ * (Real.log (N t) ^ 2 / Real.sqrt (N t)))
    (a : ∀ t, V t) :
    Tendsto (fun t => |einsteinDivergence (G t) (a t)|) atTop (𝓝 0) :=
  bianchi_error_scaling _ ℓ₀ N C₁ C₂ hℓ hN
    (fun t => abs_nonneg (einsteinDivergence (G t) (a t))) (fun t => hbound t (a t))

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
