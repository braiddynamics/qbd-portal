module

public import QBDMathlib.Ch16.SourcedTransformDensity
public import QBDMathlib.Ch16.T16_6_2_SourcedFirstLawEquivalence

@[expose] public section

namespace QBDMathlib.Ch16.Sourced.Balls
open Filter MeasureTheory Matrix Set BoundedContinuousFunction
open scoped Topology NNReal ENNReal
noncomputable section

variable {d : ℕ} {X : Type*} [MeasurableSpace X]

abbrev Centers (d : ℕ) := Space (d-1)
abbrev Domain (d : ℕ) := Half (d-1)

def radialWeight (p : Half n) := (p.2.val ^ n)⁻¹

def tested (P : Data d X (Centers d)) (u : Frame d) (φ : Domain d → Event X)
    (p : Domain d) := radialWeight p * boostQuadratic ((E P).1 (φ p)) u

/-- The chart is common to all centers and radii in the translated frame.
The measure uses dx dz and puts the volume/normal factor in the weight. -/
structure Slices (P : Data d X (Centers d)) where
  chart : Frame d → ℝ → Domain d → Event X
  measurable : ∀ u τ, P.admitted u τ → Measurable (chart u τ)
  height : ∀ u τ, P.admitted u τ → ∀ p, (chart u τ p).2 = p.2
  time : ∀ u τ, P.admitted u τ → ∀ p, P.time u (chart u τ p).1 = τ
  onto : ∀ u τ, P.admitted u τ → ∀ e : Event X, P.time u e.1 = τ → ∃ p, chart u τ p = e
  scale : Ball d (Centers d) → ℝ
  nonzero : ∀ b, Test P b → scale b ≠ 0
  measure : ∀ b, Test P b → P.μ b =
    ((dxz (d-1)).restrict (disk b.2.2.1 (b.2.2.2.val ^ 2))).map (chart b.1 b.2.1)
  weight : ∀ b, Test P b → ∀ p ∈ disk b.2.2.1 (b.2.2.2.val ^ 2),
    P.weight b (chart b.1 b.2.1 p) =
      scale b * (b.2.2.2.val ^ 2 - square b.2.2.1 p) * radialWeight p
  regular : ∀ u τ, P.admitted u τ → Continuous (tested P u (chart u τ))
  finite : ∀ u τ, P.admitted u τ → Integrable (tested P u (chart u τ)) (dxz (d-1))

variable {P : Data d X (Centers d)} (s : Slices P)

theorem residual_integrable (q : Comparison P) {b : Ball d (Centers d)} (hb : Test P b) :
    Integrable (density P (E P) b) (P.μ b) := by
  apply ((q.finiteF b hb).sub ((q.finiteT b hb).const_mul (k P))).congr
  filter_upwards with p
  change density P P.F b p - k P * density P P.T b p =
    P.weight b p * boostQuadratic (P.F.1 p - k P • P.T.1 p) b.1
  simp only [density, boostQuadratic, sub_mulVec, smul_mulVec, dotProduct_sub,
    dotProduct_smul, smul_eq_mul]
  ring

theorem flux_formula (s : Slices P) (q : Comparison P) {b : Ball d (Centers d)}
    (hb : Test P b) :
    B P (E P) b = s.scale b * weighted (dxz (d-1)) (tested P b.1 (s.chart b.1 b.2.1))
      b.2.2.1 (b.2.2.2.val ^ 2) := by
  have hi := (residual_integrable q hb).1
  rw [s.measure b hb] at hi
  have hs : MeasurableSet (disk b.2.2.1 (b.2.2.2.val ^ 2)) :=
    measurableSet_le (square_continuous _).measurable measurable_const
  rw [B, s.measure b hb, integral_map (s.measurable _ _ hb).aemeasurable hi,
    ← integral_indicator hs, weighted, ← integral_const_mul]
  apply integral_congr_ae
  filter_upwards with p
  by_cases hp : p ∈ disk b.2.2.1 (b.2.2.2.val ^ 2)
  · rw [Set.indicator_of_mem hp]
    simp only [density, tested, s.weight b hb p hp, ramp, max_eq_left (sub_nonneg.mpr
      (show square b.2.2.1 p ≤ b.2.2.2.val ^ 2 from hp))]
    ring
  · rw [Set.indicator_of_notMem hp]
    have hh : b.2.2.2.val ^ 2 ≤ square b.2.2.1 p := (lt_of_not_ge hp).le
    simp [ramp, max_eq_right (sub_nonpos.mpr hh)]

theorem contractions_of_balls (s : Slices P) {u : Frame d} {τ : ℝ} (hu : P.admitted u τ)
    (hw : ∀ c t, 0 < t → weighted (dxz (d-1)) (tested P u (s.chart u τ)) c t = 0)
    (e : Event X) (he : P.time u e.1 = τ) : boostQuadratic ((E P).1 e) u = 0 := by
  obtain ⟨p,rfl⟩ := s.onto u τ hu e he
  have hz := congrFun (recover (s.regular u τ hu) (s.finite u τ hu) hw) p
  have hp : radialWeight p ≠ 0 := inv_ne_zero (pow_ne_zero _ p.2.property.ne')
  exact (mul_eq_zero.mp hz).resolve_left hp

theorem tested_zero (s : Slices P) (q : Comparison P) (law : FirstLaw P)
    (u : Frame d) (τ : ℝ) (hu : P.admitted u τ) (e : Event X) (he : P.time u e.1 = τ) :
    boostQuadratic ((E P).1 e) u = 0 := by
  refine contractions_of_balls s hu ?_ e he
  intro c t ht
  let b : Ball d (Centers d) := (u, τ, c, ⟨Real.sqrt t, Real.sqrt_pos.mpr ht⟩)
  have hb : Test P b := hu
  have h := corrected_entropy_defect q hb
  rw [law b hb, sub_self, flux_formula s q hb] at h
  have hk : 0 < k P := by unfold k; have := P.positive; positivity
  have hz := (mul_eq_zero.mp (((div_eq_iff hk.ne').mp h.symm).trans
    (zero_mul _))).resolve_left (s.nonzero b hb)
  simpa only [b, Real.sq_sqrt ht.le] using hz

end
end QBDMathlib.Ch16.Sourced.Balls
