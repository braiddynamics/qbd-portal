module

public import QBDMathlib.Ch16.SourcedTransformSeparation

@[expose] public section

namespace QBDMathlib.Ch16.Sourced.Balls
open Filter MeasureTheory Matrix Set BoundedContinuousFunction
open scoped Topology NNReal ENNReal
noncomputable section

variable {n : ℕ} {μ : Measure (Half n)} {f : Half n → ℝ}

/-- Ordinary dx dz on the open upper half-space. -/
def dxz (n : ℕ) : Measure (Half n) :=
  (volume : Measure (Space n × ℝ)).comap (Prod.map id Subtype.val)

theorem open_chart (n : ℕ) :
    Topology.IsOpenEmbedding (Prod.map id Subtype.val : Half n → Space n × ℝ) :=
  Topology.IsOpenEmbedding.id.prodMap isOpen_Ioi.isOpenEmbedding_subtypeVal

instance dxz_positive (n : ℕ) : (dxz n).IsOpenPosMeasure :=
  Measure.IsOpenPosMeasure.comap volume (open_chart n)

instance dxz_compact (n : ℕ) : IsFiniteMeasureOnCompacts (dxz n) :=
  IsFiniteMeasureOnCompacts.comap' volume (open_chart n).continuous
    (open_chart n).measurableEmbedding

/-- No continuity required for measure-level uniqueness. -/
theorem ae_zero (hf : Integrable f μ)
    (hw : ∀ c t, 0 < t → weighted μ f c t = 0) : f =ᵐ[μ] 0 := by
  let := part_finite hf
  let := part_finite hf.neg
  have hp : part μ f = part μ (-f) :=
    measures_equal (fun c => distance_law hf c (hw c))
  have hi : (∫⁻ p, ENNReal.ofReal (f p) ∂μ) ≠ ∞ := by
    have he := measure_ne_top (part μ f) Set.univ
    rwa [part, withDensity_apply _ MeasurableSet.univ, Measure.restrict_univ] at he
  have he := (withDensity_eq_iff hf.1.aemeasurable.ennreal_ofReal
    hf.neg.1.aemeasurable.ennreal_ofReal hi).mp hp
  filter_upwards [he] with p h
  change ENNReal.ofReal (f p) = ENNReal.ofReal (-f p) at h
  change f p = 0
  rcases lt_trichotomy (f p) 0 with ht | ht | ht
  · rw [ENNReal.ofReal_of_nonpos ht.le] at h
    exact False.elim ((ENNReal.ofReal_pos.mpr (neg_pos.mpr ht)).ne h)
  · exact ht
  · rw [ENNReal.ofReal_of_nonpos (neg_nonpos.mpr ht.le)] at h
    exact False.elim ((ENNReal.ofReal_pos.mpr ht).ne' h)

theorem recover [μ.IsOpenPosMeasure] (hc : Continuous f) (hf : Integrable f μ)
    (hw : ∀ c t, 0 < t → weighted μ f c t = 0) : f = 0 :=
  (hc.ae_eq_iff_eq μ continuous_zero).mp (ae_zero hf hw)

theorem injective {g : Half n → ℝ} (hc : Continuous f) (hf : Integrable f (dxz n))
    (gc : Continuous g) (hg : Integrable g (dxz n))
    (he : ∀ c t, 0 < t → weighted (dxz n) f c t = weighted (dxz n) g c t) :
    f = g := by
  apply sub_eq_zero.mp
  apply recover (hc.sub gc) (hf.sub hg)
  intro c t ht
  unfold weighted
  simp only [Pi.sub_apply, mul_sub]
  rw [integral_sub (ramp_integrable hf c t) (ramp_integrable hg c t)]
  exact sub_eq_zero.mpr (he c t ht)

end
end QBDMathlib.Ch16.Sourced.Balls
