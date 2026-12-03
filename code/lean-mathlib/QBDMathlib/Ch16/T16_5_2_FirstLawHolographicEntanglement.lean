module

public import QBDMathlib.Ch16.L16_5_3_HolographicRenormalization
public import QBDMathlib.Ch16.L16_5_4_HolographicStressTensor
public import QBDMathlib.Ch16.L16_5_5_WaldStokesIdentity
public import QBDMathlib.Ch16.L16_5_6_RadonBoostPolarization
public import QBDMathlib.Ch16.L16_5_7_RadialConstraintElimination

@[expose] public section

namespace QBDMathlib.Ch16
open Filter MeasureTheory Matrix
open scoped Topology Interval

theorem codazzi_boundary_constant (d R divh dtrh : ℝ) (hdiv : divh = 0) (htrace : dtrh = 0) :
    (d / (2 * R ^ 2)) * (divh - dtrh) = 0 := by simp [hdiv, htrace]

theorem gauss_boundary_constant (d R trh : ℝ) (htrace : trh = 0) :
    -(d * (d - 1) / (2 * R ^ 2)) * trh = 0 := by simp [htrace]

theorem transverse_traceless_boundary_constants {d R trh : ℝ} (divh : Fin n → ℝ)
    (traceField : Fin n → ℝ → ℝ) (x : ℝ)
    (hdiv : ∀ i, divh i = 0) (ht : trh = 0)
    (htraceField : ∀ i, traceField i = 0) :
    (∀ i, (d / (2 * R ^ 2)) * (divh i - deriv (traceField i) x) = 0) ∧
      -(d * (d - 1) / (2 * R ^ 2)) * trh = 0 := by
  refine ⟨?_, gauss_boundary_constant d R trh ht⟩
  intro i
  exact codazzi_boundary_constant d R _ _ (hdiv i) (by rw [htraceField i]; simp)

/-- The continuum hypotheses are the off-shell charge relation, the coarea
representation and injectivity of the admitted hemisphere transform, and the
radial Bianchi equations with the Codazzi and Gauss boundary values. -/
theorem first_law_iff_linearized_einstein
    {X C : Type*} [MeasurableSpace X] {n : ℕ} (t : Fin n)
    (d R trh : ℝ) (divh dtrh : Fin n → ℝ)
    (hdiv : ∀ i, divh i = 0) (hdtr : ∀ i, dtrh i = 0) (htr : trh = 0)
    (T : X → Matrix (Fin n) (Fin n) ℝ) (hsym : ∀ x, (T x)ᵀ = T x)
    (mixed : Fin n → X → ℝ → ℝ) (normal : X → ℝ → ℝ)
    (frames : Set (Fin n → ℝ))
    (hFrame0 : boostBasis t 1 ∈ frames)
    (hFramePlus : ∀ i, i ≠ t → boostBasis t 1 + boostBasis i (1 / 2) ∈ frames)
    (hFrameMinus : ∀ i, i ≠ t → boostBasis t 1 + boostBasis i (-(1 / 2)) ∈ frames)
    (hFrameMix : ∀ i j, i ≠ t → j ≠ t → i ≠ j →
      boostBasis t 1 + (boostBasis i (1 / 2) + boostBasis j (1 / 2)) ∈ frames)
    (δS δH : (Fin n → ℝ) → C → ℝ → ℝ)
    (μ : C → ℝ → Measure X)
    (weight : C → ℝ → X → ℝ) (dχ : (Fin n → ℝ) → C → ℝ → X → ℝ)
    (shell : (Fin n → ℝ) → C → ℝ → ℝ)
    (hShell : ∀ u c, Continuous (shell u c))
    (hStokes : ∀ u c a, 0 < a → δH u c a - δS u c a = ∫ x, dχ u c a x ∂μ c a)
    (hOff : ∀ u c a x, dχ u c a x = -2 * (weight c a x * boostQuadratic (T x) u))
    (hCoarea : ∀ u c a, 0 < a →
      (∫ x, weight c a x * boostQuadratic (T x) u ∂μ c a) =
        ∫ r in (0 : ℝ)..a, (a ^ 2 - r ^ 2) * shell u c r)
    (hRadon : ∀ u ∈ frames, (∀ c a, 0 < a → shell u c a = 0) →
      ∀ x, boostQuadratic (T x) u = 0)
    (hMixedDiff : ∀ i x z, 0 < z → DifferentiableAt ℝ (mixed i x) z)
    (hNormalDiff : ∀ x z, 0 < z → DifferentiableAt ℝ (normal x) z)
    (hMixedODE : (∀ x, T x = 0) → ∀ i x z, 0 < z →
      deriv (mixed i x) z - ((d + 1) / z) * mixed i x z = 0)
    (hNormalODE : (∀ x, T x = 0) → (∀ i x z, 0 < z → mixed i x z = 0) →
      ∀ x z, 0 < z → deriv (normal x) z - (d / z) * normal x z = 0)
    (hCodazzi : ∀ i x, Tendsto (fun z : ℝ => z ^ (-(d + 1)) * mixed i x z)
      (𝓝[>] 0) (𝓝 ((d / (2 * R ^ 2)) * (divh i - dtrh i))))
    (hGauss : ∀ x, Tendsto (fun z : ℝ => z ^ (-d) * normal x z)
      (𝓝[>] 0) (𝓝 (-(d * (d - 1) / (2 * R ^ 2)) * trh))) :
    (∀ u ∈ frames, ∀ c a, 0 < a → δS u c a = δH u c a) ↔
      (∀ x, T x = 0) ∧ (∀ i x z, 0 < z → mixed i x z = 0) ∧
        (∀ x z, 0 < z → normal x z = 0) := by
  have charge u c a (ha : 0 < a) := wald_stokes_first_law_iff (μ c a) (δS u c a) (δH u c a)
    (dχ u c a) (fun x => weight c a x * boostQuadratic (T x) u) (hStokes u c a ha) (hOff u c a)
  constructor
  · intro hFirst
    have contractions (u : Fin n → ℝ) (hu : u ∈ frames) : ∀ x, boostQuadratic (T x) u = 0 := by
      apply hRadon u hu
      intro c a ha
      refine (vanishing_ball_integrals (hShell u c) (fun s hs => ?_) a ha).2
      rw [← hCoarea u c s hs]
      exact (charge u c s hs).mp (hFirst u hu c s hs)
    have ht (x : X) : T x = 0 :=
      boost_polarization t (T x) (hsym x) (v := 1 / 2) (w := 1 / 2) (by norm_num) (by norm_num)
        (contractions _ hFrame0 x)
        (fun i hi => contractions _ (hFramePlus i hi) x)
        (fun i hi => contractions _ (hFrameMinus i hi) x)
        (fun i j hi hj hij => contractions _ (hFrameMix i j hi hj hij) x)
    have hm i x : ∀ z > 0, mixed i x z = 0 := by
      apply radial_constraint_vanishes (mixed i x) (d + 1) (hMixedDiff i x) (hMixedODE ht i x)
      simpa [codazzi_boundary_constant d R _ _ (hdiv i) (hdtr i)] using hCodazzi i x
    refine ⟨ht, hm, fun x => ?_⟩
    apply radial_constraint_vanishes (normal x) d (hNormalDiff x) (hNormalODE ht hm x)
    simpa [gauss_boundary_constant d R trh htr] using hGauss x
  · rintro ⟨ht, _, _⟩ u _ c a ha
    apply (charge u c a ha).mpr
    simp [ht, boostQuadratic]

end QBDMathlib.Ch16
