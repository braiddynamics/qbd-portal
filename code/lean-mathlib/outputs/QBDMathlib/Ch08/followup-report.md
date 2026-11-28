# Chapter 8 Lean follow-up

The Mathlib package ran lake build with exit code 0. Build completed successfully (7529 jobs).
Neither Chapter 8 source directory contains sorry, admit, or custom axioms. Core sources were untouched.
The archived headline audit covers 110 declarations in 33 Mathlib modules and 17 declarations in 7 Core modules. A supplemental axiom audit verifies all 43 new or revised theorem signatures below. The results contain only propext, Classical.choice, and Quot.sound.

## Certified bounds and scope

- At the Chapter 5 continuum equilibrium, **0.7515 < emergentCoupling ρ < 0.7518**. The width is 0.0003. The coupling uses the existing spherical normalization 4π, binary entropy partition, and the multiplier derived from the dimension of su(2). The separate topological-volume factor is certified in (0.85076, 0.85077). Its connection to the coupling formula remains unspecified.
- For nonnegative friction and density, the mixing bound is sin² θ ≤ 1/(1+k), with strict inequality exactly when μρ > 0. Equality occurs at μρ = 0. Positivity and the strict one-half upper bound hold throughout.
- The converse flow theorem assumes a derivative at zero and uses the matrix operator norm in positive finite dimensions.
- The neutral mass is the square root of the matrix trace, which is the Z eigenvalue. The charged-to-neutral mass ratio follows from the spectrum.

## Modified source files and theorem signatures

The two existing mass-prediction theorem names appear below with their revised signatures. The other entries are new.

### T8_1_1_LieAlgebraGenerator.lean

```lean
theorem generator_skew_adjoint [Nonempty (Fin n)] {U : ℝ → CMat n} {A : CMat n}
    (identity : U 0 = 1) (isUnitary : ∀ t, (U t).conjTranspose * U t = 1)
    (h : HasDerivAt U A 0) : A.conjTranspose = -A

theorem one_param_deriv [Nonempty (Fin n)] {U : ℝ → CMat n} {A : CMat n}
    (groupLaw : ∀ s t, U (s + t) = U s * U t) (h : HasDerivAt U A 0) (t : ℝ) :
    HasDerivAt U (U t * A) t

theorem stone_finite_dimensional [Nonempty (Fin n)] {U : ℝ → CMat n} {A : CMat n}
    (identity : U 0 = 1) (groupLaw : ∀ s t, U (s + t) = U s * U t)
    (isUnitary : ∀ t, (U t).conjTranspose * U t = 1) (h : HasDerivAt U A 0) :
    A.conjTranspose = -A ∧ ∀ t, U t = NormedSpace.exp (t • A)
```

### L8_3_6_FluxTubeConfinement.lean

```lean
theorem walk_flux_potential_geodesic_bound {V : Type*} {G : QBD.DiGraph V} {u v : V}
    (p : QBD.Walk G u v) {d : Nat} (geodesic : d ≤ p.length) {L E : ℝ}
    (stepPos : 0 < L) (energyPos : 0 < E) :
    (E / L) * ((d : ℝ) * L) ≤ fluxPotential p.length E ∧
      (p.length = d → (E / L) * ((d : ℝ) * L) = fluxPotential p.length E)

theorem flux_potential_unbounded {V : Type*} (G : QBD.DiGraph V) {E : ℝ}
    (energyPos : 0 < E) (M : ℝ) :
    ∃ D : Nat, ∀ {u v : V} (p : QBD.Walk G u v), D ≤ p.length →
      M < fluxPotential p.length E
```

### T8_3_2_ColorSymmetryEmergence.lean

```lean
theorem color_symmetry_geodesic_confinement {V : Type*} {G : QBD.DiGraph V} {u v : V}
    (p : QBD.Walk G u v) {d : Nat} (geodesic : d ≤ p.length) {L E : ℝ}
    (stepPos : 0 < L) (energyPos : 0 < E) :
    generated 3 = su 3 ∧ (E / L) * ((d : ℝ) * L) ≤ fluxPotential p.length E
```

### L8_4_5_RightHandedRejection.lean

```lean
theorem chiral_block_projectors :
    chiralLeft4 * chiralLeft4 = chiralLeft4 ∧ chiralRight4 * chiralRight4 = chiralRight4 ∧
    chiralLeft4 * chiralRight4 = 0 ∧ chiralLeft4 + chiralRight4 = 1

theorem embedLeft_skew_trace {A : CMat 2} (h : A ∈ su 2) : embedLeft A ∈ su 4

theorem embedLeft_right_annihilation (A : CMat 2) :
    embedLeft A * chiralRight4 = 0 ∧ chiralRight4 * embedLeft A = 0

theorem embedLeft_exp_right_fixed (A : CMat 2) (t : ℝ) :
    NormedSpace.exp (t • embedLeft A) * chiralRight4 = chiralRight4

theorem right_survival_tendsto (p : ℝ) :
    Tendsto (rightSurvival p) atTop (𝓝 (1 - p))

theorem right_survival_full_decay : Tendsto (rightSurvival 1) atTop (𝓝 0)

theorem embeddedWeakGroup_right_singlet {U : CMat 4} (h : U ∈ embeddedWeakGroup) :
    U ∈ unitary (CMat 4) ∧ U * chiralRight4 = chiralRight4
```

### L8_5_4_TopologicalComplexityIdentification.lean

```lean
theorem u2_center_inf : su 2 ⊓ u1Center 2 = ⊥

theorem u2_direct_sum_decomposition {A : CMat 2} (h : A ∈ u 2) :
    (∃! p : CMat 2 × ℝ, p.1 ∈ su 2 ∧
      A = p.1 + p.2 • (Complex.I • (1 : CMat 2)) ∧
      bracket p.1 (p.2 • (Complex.I • (1 : CMat 2))) = 0) ∧
    su 2 ⊓ u1Center 2 = ⊥
```

### T8_5_1_TopologicalWeinbergAngle.lean

```lean
theorem electroweak_mixing_bounds {g g' k μ ρ V₃ V₄ : ℝ}
    (branches : 1 < k) (friction : 0 ≤ μ) (density : 0 ≤ ρ) (larger : V₃ < V₄)
    (matched : g' ^ 2 / g ^ 2 = closureProbability 4 k μ ρ V₄ / closureProbability 3 k μ ρ V₃) :
    let θ := Real.arctan (g' / g)
    0 < Real.sin θ ^ 2 ∧ Real.sin θ ^ 2 ≤ 1 / (1 + k) ∧
      Real.sin θ ^ 2 < 1 / 2 ∧ (Real.sin θ ^ 2 < 1 / (1 + k) ↔ 0 < μ * ρ)

theorem electroweak_mixing_from_matched_channels {g g' k μ ρ V₃ V₄ : ℝ} {amplitude : ℂ}
    (branches : 1 < k) (friction : 0 ≤ μ) (density : 0 ≤ ρ) (larger : V₃ < V₄)
    (amp : amplitude ≠ 0)
    (weak : ‖(g : ℂ) * amplitude‖ ^ 2 = closureProbability 3 k μ ρ V₃)
    (hyper : ‖(g' : ℂ) * amplitude‖ ^ 2 = closureProbability 4 k μ ρ V₄) :
    let θ := Real.arctan (g' / g)
    (0 < Real.sin θ ^ 2 ∧ Real.sin θ ^ 2 ≤ 1 / (1 + k) ∧ Real.sin θ ^ 2 < 1 / 2 ∧
      (Real.sin θ ^ 2 < 1 / (1 + k) ↔ 0 < μ * ρ)) ∧ su 2 ⊓ u1Center 2 = ⊥
```

### L8_6_4_GeometricNormalization.lean

```lean
theorem topological_volume_bracket : (0.85076 : ℝ) < topologicalVolume ∧
    topologicalVolume < 0.85077
```

### L8_6_5_EntropicDimensionality.lean

```lean
theorem uniform_binary_shannon_entropy :
    -(1 / 2 : ℝ) * Real.log (1 / 2) - (1 / 2) * Real.log (1 / 2) = Real.log 2

theorem entropic_scale_shannon_partition :
    entropicScale 2 4 =
      (-(1 / 2 : ℝ) * Real.log (1 / 2) - (1 / 2) * Real.log (1 / 2)) / 4

theorem entropic_scale_bracket :
    (0.173286 : ℝ) < entropicScale 2 4 ∧ entropicScale 2 4 < 0.173287
```

### L8_6_6_LocalStateSpaceMultiplier.lean

```lean
theorem local_state_space_multiplier_from_su2 :
    Module.finrank ℝ (su 2) * Fintype.card Bool + 1 = 7

theorem weak_channel_count_from_su2 :
    Fintype.card WeakChannel = Module.finrank ℝ (su 2) * Fintype.card Bool + 1
```

### T8_6_1_EmergentGaugeCoupling.lean

```lean
theorem emergent_coupling_at_equilibrium_bracket {ρ : ℝ} (nonneg : 0 ≤ ρ)
    (balance : QBDMathlib.Ch05.TranscendentalBalance QBDMathlib.Ch04.geometricSelfEnergy
      QBDMathlib.Ch04.frictionCoefficient QBDMathlib.Ch04.catalysisCoefficient ρ) :
    (0.7515 : ℝ) < emergentCoupling ρ ∧ emergentCoupling ρ < 0.7518
```

### L8_7_3_BosonMassPrediction.lean

```lean
theorem neutralMassSqMatrix_symm (g g' v : ℝ) : (neutralMassSqMatrix g g' v).IsSymm

theorem neutralMassSqMatrix_det_zero (g g' v : ℝ) : (neutralMassSqMatrix g g' v).det = 0

theorem neutralMassSqMatrix_trace (g g' v : ℝ) :
    (neutralMassSqMatrix g g' v).trace = (v ^ 2 / 4) * (g ^ 2 + g' ^ 2)

theorem photon_massless_eigenvector (g g' v : ℝ) :
    neutralMassSqMatrix g g' v *ᵥ ![g', g] = 0

theorem z_boson_eigenvector (g g' v : ℝ) :
    neutralMassSqMatrix g g' v *ᵥ ![g, -g'] =
      ((v ^ 2 / 4) * (g ^ 2 + g' ^ 2)) • ![g, -g']

theorem photon_z_orthogonal (g g' : ℝ) : dotProduct ![g', g] ![g, -g'] = 0

theorem boson_mass_prediction {g g' v : ℝ} (coupled : 0 < g) (reservoir : 0 < v) :
    wBosonMass g v / zBosonMass g g' v = g / Real.sqrt (g ^ 2 + g' ^ 2) ∧
      wBosonMass g v / zBosonMass g g' v = Real.cos (Real.arctan (g' / g))

theorem neutral_mass_diagonalization (g g' v : ℝ) :
    (neutralMassSqMatrix g g' v).IsSymm ∧ (neutralMassSqMatrix g g' v).det = 0 ∧
    (neutralMassSqMatrix g g' v).trace = (v ^ 2 / 4) * (g ^ 2 + g' ^ 2) ∧
    Matrix.mulVec (neutralMassSqMatrix g g' v) ![g', g] = 0 ∧
    Matrix.mulVec (neutralMassSqMatrix g g' v) ![g, -g'] =
      ((v ^ 2 / 4) * (g ^ 2 + g' ^ 2)) • ![g, -g'] ∧
    dotProduct ![g', g] ![g, -g'] = 0
```

### L8_7_4_DimensionfulVEVScaling.lean

```lean
theorem geometricReservoir_strictMono_density {m a ρ₁ ρ₂ : ℝ} {c : Nat}
    (hm : 0 < m) (ha : 0 < a) (hc : 0 < c) (h₁ : 0 ≤ ρ₁) (h₁₂ : ρ₁ < ρ₂) :
    geometricReservoir m a ρ₁ c < geometricReservoir m a ρ₂ c

theorem geometricReservoir_hasDerivAt_density {m a ρ : ℝ} {c : Nat}
    (hm : 0 < m) (ha : 0 < a) (hc : 0 < c) (hρ : 0 < ρ) :
    HasDerivAt (fun r => geometricReservoir m a r c) (geometricReservoir m a ρ c / (2 * ρ)) ρ

theorem geometricReservoir_density_elasticity {m a ρ : ℝ} {c : Nat}
    (hm : 0 < m) (ha : 0 < a) (hc : 0 < c) (hρ : 0 < ρ) :
    ρ / geometricReservoir m a ρ c *
      deriv (fun r => geometricReservoir m a r c) ρ = 1 / 2
```

### L8_7_5_TopologicalYukawaIdentity.lean

```lean
theorem yukawa_strictMono_quanta {conversion v : ℝ} {a b : Nat}
    (hc : 0 < conversion) (hv : 0 < v) (hab : a < b) :
    yukawa (QBDMathlib.Ch07.massFromQuanta conversion a) v <
      yukawa (QBDMathlib.Ch07.massFromQuanta conversion b) v

theorem yukawa_ratio_double_scale_invariant {conversion v massScale reservoirScale : ℝ}
    (hc : conversion ≠ 0) (hv : v ≠ 0) (hm : massScale ≠ 0) (hr : reservoirScale ≠ 0)
    (a b : Nat) :
    yukawa (QBDMathlib.Ch07.massFromQuanta (massScale * conversion) a) (reservoirScale * v) /
      yukawa (QBDMathlib.Ch07.massFromQuanta (massScale * conversion) b) (reservoirScale * v) =
      yukawa (QBDMathlib.Ch07.massFromQuanta conversion a) v /
        yukawa (QBDMathlib.Ch07.massFromQuanta conversion b) v
```

### L8_7_6_SensitivityAndErrorPropagation.lean

```lean
theorem equilibrium_jacobian_ne_zero {ρ : ℝ} (nonneg : 0 ≤ ρ) :
    deriv (netFlux geometricSelfEnergy frictionCoefficient catalysisCoefficient) ρ ≠ 0

theorem relative_quadrature_product {c x y : ℝ} (hc : c ≠ 0) (hx : x ≠ 0) (hy : y ≠ 0)
    (σx σy : ℝ) :
    ((c * y * σx) ^ 2 + (c * x * σy) ^ 2) / (c * x * y) ^ 2 =
      (σx / x) ^ 2 + (σy / y) ^ 2

theorem relative_quadrature_w_mass {g v : ℝ} (hg : g ≠ 0) (hv : v ≠ 0) (σg σv : ℝ) :
    (((v / 2) * σg) ^ 2 + ((g / 2) * σv) ^ 2) / wBosonMass g v ^ 2 =
      (σg / g) ^ 2 + (σv / v) ^ 2

theorem relative_quadrature_vev_density {m a ρ : ℝ} {c : Nat}
    (hm : 0 < m) (ha : 0 < a) (hc : 0 < c) (hρ : 0 < ρ) (σρ : ℝ) :
    let relative := deriv (fun r => geometricReservoir m a r c) ρ * σρ / geometricReservoir m a ρ c
    relative = (1 / 2) * (σρ / ρ) ∧ relative ^ 2 = (1 / 4) * (σρ / ρ) ^ 2
```

### T8_7_2_EmergentMassGeneration.lean

```lean
theorem emergent_mass_generation (capacity : Nat) {g g' massScale anchor density : ℝ}
    (gPos : 0 < g) (massPos : 0 < massScale) (anchorPos : 0 < anchor)
    (densityPos : 0 < density) (capacityPos : 0 < capacity) :
    let v := geometricReservoir massScale anchor density capacity
    v ^ 2 = 2 * massScale * anchor * density * capacity ∧
    0 < chargedMass g v ∧ wBosonMass g v / zBosonMass g g' v = Real.cos (Real.arctan (g' / g)) ∧
    ∀ mass, yukawa mass v * v / Real.sqrt 2 = mass

theorem emergent_electroweak_scale {g g' m a conversion : ℝ} {c : Nat}
    (hg : 0 < g) (hm : 0 < m) (ha : 0 < a) (hc : 0 < c) (hconv : conversion ≠ 0) :
    ∃! ρ : ℝ, TranscendentalBalance geometricSelfEnergy frictionCoefficient catalysisCoefficient ρ ∧
      (0.03706 : ℝ) < ρ ∧ ρ < 0.03707 ∧
      deriv (netFlux geometricSelfEnergy frictionCoefficient catalysisCoefficient) ρ ≠ 0 ∧
      let v := geometricReservoir m a ρ c
      v ^ 2 = 2 * m * a * ρ * c ∧
      ρ / v * deriv (fun r => geometricReservoir m a r c) ρ = 1 / 2 ∧
      (neutralMassSqMatrix g g' v).det = 0 ∧
      Matrix.mulVec (neutralMassSqMatrix g g' v) ![g', g] = 0 ∧
      wBosonMass g v / zBosonMass g g' v = Real.cos (Real.arctan (g' / g)) ∧
      (∀ i j : Nat, yukawa (QBDMathlib.Ch07.massFromQuanta conversion i) v /
        yukawa (QBDMathlib.Ch07.massFromQuanta conversion j) v = (i : ℝ) / j) ∧
      (∀ σg σv : ℝ, (((v / 2) * σg) ^ 2 + ((g / 2) * σv) ^ 2) / wBosonMass g v ^ 2 =
        (σg / g) ^ 2 + (σv / v) ^ 2) ∧
      ∀ σρ : ℝ, (deriv (fun r => geometricReservoir m a r c) ρ * σρ / v) ^ 2 =
        (1 / 4) * (σρ / ρ) ^ 2
```
