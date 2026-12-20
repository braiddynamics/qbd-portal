module

public import QBDMathlib.Ch05.L5_5_9_ConditionalBallGrowth
public import QBDMathlib.Ch05.HausdorffDimension
public import Mathlib.MeasureTheory.Measure.Prokhorov
public import Mathlib.MeasureTheory.Measure.Support
public import Mathlib.Topology.MetricSpace.Closeds
public import Mathlib.Topology.Sets.VietorisTopology

@[expose] public section

open Filter MeasureTheory Metric Set TopologicalSpace
open scoped Topology NNReal ENNReal

namespace QBDMathlib.Ch05

theorem compact_measured_subsequence {Z : Type*} [MetricSpace Z] [CompactSpace Z]
    [Nonempty Z] [MeasurableSpace Z] [BorelSpace Z]
    (K : ℕ → NonemptyCompacts Z) (μ : ℕ → FiniteMeasure Z) (M : ℝ≥0)
    (mass : ∀ j, (μ j).mass ≤ M) :
    ∃ K₀ : NonemptyCompacts Z, ∃ ν : FiniteMeasure Z, ∃ φ : ℕ → ℕ, StrictMono φ ∧
      Tendsto (K ∘ φ) atTop (𝓝 K₀) ∧ Tendsto (μ ∘ φ) atTop (𝓝 ν) := by
  let S := (univ : Set (NonemptyCompacts Z)) ×ˢ
    ((Icc 0 M : Set ℝ≥0) ×ˢ (univ : Set (ProbabilityMeasure Z)))
  let f (j : ℕ) := (K j, (μ j).mass, (μ j).normalize)
  have compact : IsCompact S := isCompact_univ.prod (isCompact_Icc.prod isCompact_univ)
  obtain ⟨⟨K₀, a, p⟩, _, φ, mono, hf⟩ := compact.tendsto_subseq (x := f)
    (fun j => ⟨mem_univ _, ⟨zero_le, mass j⟩, mem_univ _⟩)
  refine ⟨K₀, a • p.toFiniteMeasure, φ, mono, ?_, ?_⟩
  · exact (continuous_fst.tendsto (K₀, a, p)).comp hf
  · apply FiniteMeasure.tendsto_iff_forall_testAgainstNN_tendsto.mpr
    intro g
    have hm : Tendsto (fun j => (μ (φ j)).mass) atTop (𝓝 a) :=
      ((continuous_fst.comp continuous_snd).tendsto (K₀, a, p)).comp hf
    have hprob : Tendsto (fun j => (μ (φ j)).normalize) atTop (𝓝 p) :=
      ((continuous_snd.comp continuous_snd).tendsto (K₀, a, p)).comp hf
    have hp := ((ProbabilityMeasure.continuous_testAgainstNN_eval g).tendsto p).comp hprob
    simpa only [Function.comp_apply, f, FiniteMeasure.smul_testAgainstNN_apply, smul_eq_mul,
      ← FiniteMeasure.testAgainstNN_eq_mass_mul] using hm.mul hp

private theorem weak_closed_lower {Z : Type*} [MetricSpace Z] [MeasurableSpace Z] [BorelSpace Z]
    {μ : ℕ → FiniteMeasure Z} {ν : FiniteMeasure Z} (weak : Tendsto μ atTop (𝓝 ν))
    {S : Set Z} (closed : IsClosed S) {b : ℝ}
    (eventual : ∀ᶠ j in atTop, b ≤ (μ j : Measure Z).real S) :
    b ≤ (ν : Measure Z).real S := by
  apply (ENNReal.ofReal_le_iff_le_toReal (measure_ne_top _ _)).mp
  have en : ∀ᶠ j in atTop, ENNReal.ofReal b ≤ (μ j : Measure Z) S :=
    eventual.mono fun j hj => (ENNReal.ofReal_le_iff_le_toReal (measure_ne_top _ _)).mpr hj
  exact (le_limsup_of_frequently_le' en.frequently).trans
    (FiniteMeasure.limsup_measure_closed_le_of_tendsto weak closed)

private theorem weak_open_upper {Z : Type*} [MetricSpace Z] [MeasurableSpace Z] [BorelSpace Z]
    {μ : ℕ → FiniteMeasure Z} {ν : FiniteMeasure Z} (weak : Tendsto μ atTop (𝓝 ν))
    {S : Set Z} (opened : IsOpen S) {b : ℝ}
    (eventual : ∀ᶠ j in atTop, (μ j : Measure Z).real S ≤ b) :
    (ν : Measure Z).real S ≤ b := by
  have mass : Tendsto (fun j => (μ j : Measure Z).real univ) atTop
      (𝓝 ((ν : Measure Z).real univ)) := NNReal.continuous_coe.tendsto ν.mass |>.comp weak.mass
  by_contra! h
  change b < ((ν S : ℝ≥0) : ℝ) at h
  let ε := ((ν : Measure Z).real S - b) / 2
  have pos : 0 < ε := by dsimp [ε]; linarith
  have event := mass.eventually_const_le (show (ν : Measure Z).real univ - ε <
    (ν : Measure Z).real univ by linarith)
  have hcomp := weak_closed_lower weak opened.isClosed_compl
    ((event.and eventual).mono fun j ⟨mj, hj⟩ =>
      show (ν : Measure Z).real univ - ε - b ≤ (μ j : Measure Z).real Sᶜ from by
        rw [measureReal_compl opened.measurableSet]
        linarith)
  rw [measureReal_compl opened.measurableSet] at hcomp
  dsimp [ε] at hcomp
  linarith

/-- Ball bounds pass to a weak limit under convergence of the centers. -/
theorem weak_limit_ball_growth {Z : Type*} [MetricSpace Z] [MeasurableSpace Z] [BorelSpace Z]
    (center : ℕ → Z) (x : Z) (centers : Tendsto center atTop (𝓝 x))
    (μ : ℕ → FiniteMeasure Z) (ν : FiniteMeasure Z) (weak : Tendsto μ atTop (𝓝 ν))
    (mesh : ℕ → ℝ) (meshLimit : Tendsto mesh atTop (𝓝 0))
    (c C d r r₀ : ℝ) (rPos : 0 < r) (rSmall : r < r₀)
    (growth : ∀ j s, mesh j ≤ s → s ≤ r₀ →
      c * s ^ d ≤ (μ j : Measure Z).real (closedBall (center j) s) ∧
        (μ j : Measure Z).real (closedBall (center j) s) ≤ C * s ^ d) :
    c * r ^ d ≤ (ν : Measure Z).real (closedBall x r) ∧
      (ν : Measure Z).real (closedBall x r) ≤ C * r ^ d := by
  let mass := (ν : Measure Z).real (closedBall x r)
  have transfer (δ : ℝ) (pos : 0 < δ) (small : 0 < r - δ) (large : r + 2 * δ ≤ r₀) :
      c * (r - δ) ^ d ≤ mass ∧ mass ≤ C * (r + 2 * δ) ^ d := by
    have near := (Metric.tendsto_nhds.mp centers) δ pos
    have fine := meshLimit.eventually_le_const small
    constructor
    · apply weak_closed_lower weak isClosed_closedBall
      filter_upwards [near, fine] with j nearj finej
      refine (growth j _ finej (by linarith)).1.trans (measureReal_mono ?_)
      intro y hy
      have h := mem_closedBall.mp hy
      exact mem_closedBall.mpr (by linarith [dist_triangle y (center j) x])
    · have h : (ν : Measure Z).real (ball x (r + δ)) ≤ C * (r + 2 * δ) ^ d := by
        apply weak_open_upper weak isOpen_ball
        filter_upwards [near, fine] with j nearj finej
        refine (measureReal_mono ?_).trans (growth j _ (by linarith) large).2
        intro y hy
        have h := mem_ball.mp hy
        exact mem_closedBall.mpr (by linarith [dist_triangle y x (center j), dist_comm x (center j)])
      exact (measureReal_mono (closedBall_subset_ball (by linarith))).trans h
  have small : ∀ᶠ δ in 𝓝[>] (0 : ℝ), δ < min r ((r₀ - r) / 2) :=
    mem_nhdsWithin_of_mem_nhds (Iio_mem_nhds (lt_min rPos (by linarith)))
  have pos : ∀ᶠ δ in 𝓝[>] (0 : ℝ), 0 < δ := self_mem_nhdsWithin
  have estimates := (small.and pos).mono fun δ ⟨hδ, hd⟩ =>
    transfer δ hd (by linarith [hδ.trans_le (min_le_left _ _)])
      (by linarith [hδ.trans_le (min_le_right _ _)])
  have subCont : ContinuousAt (fun δ : ℝ => r - δ) 0 := by fun_prop
  have addCont : ContinuousAt (fun δ : ℝ => r + 2 * δ) 0 := by fun_prop
  have subPow := subCont.rpow_const (p := d) (Or.inl (by simpa using rPos.ne'))
  have addPow := addCont.rpow_const (p := d) (Or.inl (by simpa using rPos.ne'))
  have hlo : Tendsto (fun δ => c * (r - δ) ^ d) (𝓝[>] 0) (𝓝 (c * r ^ d)) := by
    simpa using (subPow.tendsto.mono_left nhdsWithin_le_nhds).const_mul c
  have hhi : Tendsto (fun δ => C * (r + 2 * δ) ^ d) (𝓝[>] 0) (𝓝 (C * r ^ d)) := by
    simpa using (addPow.tendsto.mono_left nhdsWithin_le_nhds).const_mul C
  exact ⟨le_of_tendsto_of_tendsto hlo tendsto_const_nhds (estimates.mono fun _ h => h.1),
    le_of_tendsto_of_tendsto tendsto_const_nhds hhi (estimates.mono fun _ h => h.2)⟩

private theorem approx_mem {Z : Type*} [MetricSpace Z] {A B : NonemptyCompacts Z}
    {x : Z} (hx : x ∈ (A : Set Z)) {ε : ℝ} (near : dist A B < ε) :
    ∃ y ∈ (B : Set Z), dist x y < ε := by
  apply (infDist_lt_iff B.nonempty).mp
  rw [TopologicalSpace.NonemptyCompacts.dist_eq] at near
  exact (infDist_le_hausdorffDist_of_mem hx
    (hausdorffEDist_ne_top_of_nonempty_of_bounded A.nonempty B.nonempty
      A.isCompact.isBounded B.isCompact.isBounded)).trans_lt near

theorem hausdorff_limit_centers {Z : Type*} [MetricSpace Z]
    (K : ℕ → NonemptyCompacts Z) (K₀ : NonemptyCompacts Z)
    (hausdorff : Tendsto K atTop (𝓝 K₀)) (x : Z) (hx : x ∈ (K₀ : Set Z)) :
    ∃ center : ℕ → Z, (∀ j, center j ∈ (K j : Set Z)) ∧ Tendsto center atTop (𝓝 x) := by
  have near (j : ℕ) : dist K₀ (K j) < dist K₀ (K j) + 1 / ((j : ℝ) + 1) := by
    have : 0 < (1 : ℝ) / ((j : ℝ) + 1) := by positivity
    linarith
  choose center mem close using fun j => approx_mem hx (near j)
  refine ⟨center, mem, tendsto_iff_dist_tendsto_zero.mpr ?_⟩
  have distance := tendsto_iff_dist_tendsto_zero.mp hausdorff
  have vanish : Tendsto (fun j : ℕ => 1 / ((j : ℝ) + 1)) atTop (𝓝 0) := by
    have h := (tendsto_const_div_atTop_nhds_zero_nat (1 : ℝ)).comp (tendsto_add_atTop_nat 1)
    simpa [Function.comp_def] using h
  apply squeeze_zero (fun _ => dist_nonneg) (fun j => by
    simpa only [dist_comm (center j) x, dist_comm K₀ (K j)] using (close j).le)
  simpa using distance.add vanish

/-- Measures carried by the approximating compact sets have a weak limit
carried by the Hausdorff limit. -/
theorem weak_limit_supported_on_hausdorff_limit {Z : Type*} [MetricSpace Z]
    [MeasurableSpace Z] [BorelSpace Z] (K : ℕ → NonemptyCompacts Z) (K₀ : NonemptyCompacts Z)
    (hausdorff : Tendsto K atTop (𝓝 K₀)) (μ : ℕ → FiniteMeasure Z) (ν : FiniteMeasure Z)
    (weak : Tendsto μ atTop (𝓝 ν)) (supported : ∀ j, (μ j : Measure Z) (K j : Set Z)ᶜ = 0) :
    (ν : Measure Z).support ⊆ (K₀ : Set Z) := by
  intro x hx
  by_contra missing
  obtain ⟨ε, pos, disjoint⟩ := Metric.isOpen_iff.mp K₀.isCompact.isClosed.isOpen_compl x missing
  have half : 0 < ε / 2 := by positivity
  have eventuallyClose := Metric.tendsto_nhds.mp hausdorff (ε / 2) half
  have null : (ν : Measure Z).real (ball x (ε / 2)) ≤ 0 := by
    apply weak_open_upper weak isOpen_ball
    filter_upwards [eventuallyClose] with j hj
    have sub : ball x (ε / 2) ⊆ (K j : Set Z)ᶜ := by
      intro y hy hyK
      obtain ⟨z, hz, close⟩ := approx_mem hyK hj
      have h := mem_ball.mp hy
      exact (disjoint (mem_ball.mpr (by linarith [dist_triangle z y x, dist_comm z y]))) hz
    exact (measureReal_mono sub).trans (by simp [measureReal_def, supported j])
  have positive := Measure.mem_support_iff_forall x |>.mp hx _ (ball_mem_nhds x half)
  exact (not_lt_of_ge null) (ENNReal.toReal_pos positive.ne' (measure_ne_top _ _))

theorem shrinking_radii (r₀ : ℝ) (positive : 0 < r₀) :
    ∃ radius : ℕ → ℝ≥0, (∀ n, 0 < (radius n : ℝ) ∧ (radius n : ℝ) < r₀) ∧
      Tendsto (fun n => (radius n : ℝ)) atTop (𝓝 0) := by
  have p (n : ℕ) : 0 < r₀ / 2 / ((n : ℝ) + 1) := by positivity
  let radius (n : ℕ) := Real.toNNReal (r₀ / 2 / ((n : ℝ) + 1))
  have eq (n : ℕ) : (radius n : ℝ) = r₀ / 2 / ((n : ℝ) + 1) :=
    Real.coe_toNNReal _ (p n).le
  refine ⟨radius, fun n => ⟨eq n ▸ p n, ?_⟩, ?_⟩
  · rw [eq]
    apply (div_lt_iff₀ (by positivity)).mpr
    nlinarith [mul_nonneg positive.le (Nat.cast_nonneg (α := ℝ) n)]
  · simp_rw [eq]
    have h := (tendsto_const_div_atTop_nhds_zero_nat (r₀ / 2)).comp (tendsto_add_atTop_nat 1)
    simpa [Function.comp_def] using h

/-- The ball bounds on a nonempty compact support give the dimension of that set. -/
theorem dimH_of_real_ball_growth_on_support {Z : Type*} [MetricSpace Z]
    [SecondCountableTopology Z] [MeasurableSpace Z] [BorelSpace Z]
    (K : NonemptyCompacts Z) (ν : FiniteMeasure Z) (support : (ν : Measure Z).support = (K : Set Z))
    (c C r₀ : ℝ) (d : ℝ≥0) (cPos : 0 < c) (CPos : 0 < C) (rPos : 0 < r₀)
    (growth : ∀ x ∈ (K : Set Z), ∀ r, 0 < r → r < r₀ →
      c * r ^ (d : ℝ) ≤ (ν : Measure Z).real (closedBall x r) ∧
        (ν : Measure Z).real (closedBall x r) ≤ C * r ^ (d : ℝ)) :
    dimH (K : Set Z) = (d : ℝ≥0∞) := by
  let μ : Measure K := (ν : Measure Z).comap Subtype.val
  have supportedAE : (K : Set Z) ∈ ae (ν : Measure Z) := support ▸ Measure.support_mem_ae
  have push : μ.map Subtype.val = (ν : Measure Z) := by
    exact (map_comap_subtype_coe (s := (K : Set Z)) K.isCompact.isClosed.measurableSet
      (ν : Measure Z)).trans (Measure.restrict_eq_self_of_ae_mem supportedAE)
  have univEq : μ univ = (ν : Measure Z) univ := by
    rw [← push, Measure.map_apply measurable_subtype_coe MeasurableSet.univ, preimage_univ]
  let : IsFiniteMeasure μ := ⟨univEq ▸ measure_lt_top (ν : Measure Z) univ⟩
  have balls (x : K) (r : ℝ) : μ (closedBall x r) = (ν : Measure Z) (closedBall (x : Z) r) := by
    rw [← push, Measure.map_apply measurable_subtype_coe measurableSet_closedBall]
    rfl
  have realBalls (x : K) (r : ℝ) :
      μ.real (closedBall x r) = (ν : Measure Z).real (closedBall (x : Z) r) :=
    congrArg ENNReal.toReal (balls x r)
  have nonzero : μ univ ≠ 0 := by
    rw [univEq]
    obtain ⟨x, hx⟩ := K.nonempty
    have h := Measure.mem_support_iff_forall x |>.mp (support.symm ▸ hx) univ univ_mem
    exact h.ne'
  obtain ⟨radius, radii, radLimit⟩ := shrinking_radii (r₀ / 2) (by positivity)
  have rlim : Tendsto (fun n => (radius n : ℝ≥0∞)) atTop (𝓝 0) := by
    have h := ENNReal.continuous_ofReal.continuousAt.tendsto.comp radLimit
    simpa [Function.comp_def] using h
  have upperZero (x : K) : μ.real (closedBall x 0) ≤ C * (0 : ℝ) ^ (d : ℝ) := by
    have h (n : ℕ) : μ.real (closedBall x 0) ≤ C * (radius n : ℝ) ^ (d : ℝ) := by
      apply (measureReal_mono (closedBall_subset_closedBall (radii n).1.le)).trans
      rw [realBalls]
      exact (growth x x.property _ (radii n).1 (by linarith [(radii n).2])).2
    have powLimit := ((Real.continuousAt_rpow_const 0 (d : ℝ) (Or.inr d.coe_nonneg)).tendsto.comp
      radLimit).const_mul C
    exact le_of_tendsto_of_tendsto' tendsto_const_nhds powLimit h
  let cutoff := ENNReal.ofReal (r₀ / 2)
  have cutoffFinite : cutoff ≠ ∞ := ENNReal.ofReal_ne_top
  have cutoffPos : 0 < cutoff := ENNReal.ofReal_pos.mpr (by positivity)
  have convert (x : K) (r : ℝ≥0∞) (hr : r ≤ cutoff) :
      μ (closedEBall x r) = ENNReal.ofReal (μ.real (closedBall x r.toReal)) := by
    have fin : r ≠ ∞ := ne_top_of_le_ne_top cutoffFinite hr
    rw [← ENNReal.ofReal_toReal fin, closedEBall_ofReal ENNReal.toReal_nonneg,
      measureReal_def, ENNReal.ofReal_toReal (measure_ne_top _ _),
      ENNReal.toReal_ofReal ENNReal.toReal_nonneg]
  have rSmall (r : ℝ≥0∞) (hr : r ≤ cutoff) : r.toReal < r₀ := by
    have hh := ENNReal.toReal_mono cutoffFinite hr
    dsimp [cutoff] at hh
    rw [ENNReal.toReal_ofReal (by positivity)] at hh
    linarith
  have lower (x : K) (r : ℝ≥0∞) (positive : 0 < r) (hr : r ≤ cutoff) :
      ENNReal.ofReal c * r ^ (d : ℝ) ≤ μ (closedEBall x r) := by
    have fin : r ≠ ∞ := ne_top_of_le_ne_top cutoffFinite hr
    have rp := ENNReal.toReal_pos positive.ne' fin
    have factor : ENNReal.ofReal (c * r.toReal ^ (d : ℝ)) =
        ENNReal.ofReal c * r ^ (d : ℝ) := by
      rw [ENNReal.ofReal_mul cPos.le, ← ENNReal.ofReal_rpow_of_nonneg ENNReal.toReal_nonneg
        d.coe_nonneg, ENNReal.ofReal_toReal fin]
    rw [convert x r hr, ← factor]
    apply ENNReal.ofReal_le_ofReal
    rw [realBalls]
    exact (growth x x.property _ rp (rSmall r hr)).1
  have upper (x : K) (r : ℝ≥0∞) (hr : r ≤ cutoff) :
      μ (closedEBall x r) ≤ ENNReal.ofReal C * r ^ (d : ℝ) := by
    have fin : r ≠ ∞ := ne_top_of_le_ne_top cutoffFinite hr
    have factor : ENNReal.ofReal (C * r.toReal ^ (d : ℝ)) =
        ENNReal.ofReal C * r ^ (d : ℝ) := by
      rw [ENNReal.ofReal_mul CPos.le, ← ENNReal.ofReal_rpow_of_nonneg ENNReal.toReal_nonneg
        d.coe_nonneg, ENNReal.ofReal_toReal fin]
    rw [convert x r hr, ← factor]
    apply ENNReal.ofReal_le_ofReal
    rcases eq_or_lt_of_le (zero_le : 0 ≤ r) with zero | pos
    · simpa [← zero] using upperZero x
    · rw [realBalls]
      exact (growth x x.property _ (ENNReal.toReal_pos pos.ne' fin) (rSmall r hr)).2
  have small n : (radius n : ℝ≥0∞) / 3 ≤ cutoff := by
    rw [show (radius n : ℝ≥0∞) = ENNReal.ofReal (radius n : ℝ) by simp]
    have h : ENNReal.ofReal (radius n : ℝ) ≤ cutoff :=
      ENNReal.ofReal_le_ofReal (radii n).2.le
    apply le_trans _ h
    rw [div_eq_mul_inv]
    exact mul_le_of_le_one_right' (ENNReal.inv_le_one.mpr (by norm_num))
  have dim := hausdorff_dimension_of_ball_growth μ (ENNReal.ofReal c) (ENNReal.ofReal C)
    cutoff d (ENNReal.ofReal_pos.mpr cPos).ne' ENNReal.ofReal_ne_top
    (ENNReal.ofReal_pos.mpr CPos).ne' ENNReal.ofReal_ne_top cutoffPos nonzero
    radius (fun n => by exact_mod_cast (radii n).1.ne') rlim small lower upper
  simpa only [Subtype.coe_image_univ] using
    ((isometry_subtype_coe (s := (K : Set Z))).dimH_image univ).trans dim

/-- Every joint Hausdorff and weak limit of the supported approximations has
the asserted support, ball bounds and dimension. -/
theorem measured_hausdorff_limit_regularity {Z : Type*} [MetricSpace Z]
    [SecondCountableTopology Z] [MeasurableSpace Z] [BorelSpace Z]
    (K : ℕ → NonemptyCompacts Z) (K₀ : NonemptyCompacts Z)
    (hausdorff : Tendsto K atTop (𝓝 K₀)) (μ : ℕ → FiniteMeasure Z) (ν : FiniteMeasure Z)
    (weak : Tendsto μ atTop (𝓝 ν)) (carried : ∀ j, (μ j : Measure Z) (K j : Set Z)ᶜ = 0)
    (mesh : ℕ → ℝ) (shrinking : Tendsto mesh atTop (𝓝 0))
    (c C r₀ : ℝ) (d : ℝ≥0) (cPos : 0 < c) (CPos : 0 < C) (rPos : 0 < r₀)
    (growth : ∀ j x, x ∈ (K j : Set Z) → ∀ r, mesh j ≤ r → r ≤ r₀ →
      c * r ^ (d : ℝ) ≤ (μ j : Measure Z).real (closedBall x r) ∧
        (μ j : Measure Z).real (closedBall x r) ≤ C * r ^ (d : ℝ)) :
    (ν : Measure Z).support = (K₀ : Set Z) ∧
      (∀ x ∈ (ν : Measure Z).support, ∀ r, 0 < r → r < r₀ →
        c * r ^ (d : ℝ) ≤ (ν : Measure Z).real (closedBall x r) ∧
          (ν : Measure Z).real (closedBall x r) ≤ C * r ^ (d : ℝ)) ∧
      dimH ((ν : Measure Z).support) = (d : ℝ≥0∞) := by
  have supportSub := weak_limit_supported_on_hausdorff_limit K K₀ hausdorff μ ν weak carried
  have inherited (x : Z) (hx : x ∈ (K₀ : Set Z)) (r : ℝ) (hr : 0 < r) (small : r < r₀) :
      c * r ^ (d : ℝ) ≤ (ν : Measure Z).real (closedBall x r) ∧
        (ν : Measure Z).real (closedBall x r) ≤ C * r ^ (d : ℝ) := by
    obtain ⟨center, mem, converge⟩ := hausdorff_limit_centers K K₀ hausdorff x hx
    exact weak_limit_ball_growth center x converge μ ν weak mesh shrinking
      c C d r r₀ hr small (fun j => growth j (center j) (mem j))
  have support : (ν : Measure Z).support = (K₀ : Set Z) := by
    refine Subset.antisymm supportSub fun x hx => ?_
    apply (Metric.nhds_basis_ball.mem_measureSupport).mpr
    intro r hr
    let s := min r r₀ / 2
    have sPos : 0 < s := div_pos (lt_min hr rPos) (by norm_num)
    have sr : s < r := by dsimp [s]; linarith [min_le_left r r₀]
    have s₀ : s < r₀ := by dsimp [s]; linarith [min_le_right r r₀]
    have p : 0 < (ν : Measure Z).real (closedBall x s) :=
      (mul_pos cPos (Real.rpow_pos_of_pos sPos _)).trans_le (inherited x hx s sPos s₀).1
    have p' : 0 < (ν : Measure Z) (closedBall x s) := (ENNReal.toReal_pos_iff.mp p).1
    exact p'.trans_le (measure_mono (closedBall_subset_ball sr))
  refine ⟨support, ?_, ?_⟩
  · simpa only [support] using inherited
  · rw [support]
    exact dimH_of_real_ball_growth_on_support K₀ ν support c C r₀ d cPos CPos rPos inherited

end QBDMathlib.Ch05

#print axioms QBDMathlib.Ch05.compact_measured_subsequence
#print axioms QBDMathlib.Ch05.weak_limit_ball_growth
#print axioms QBDMathlib.Ch05.weak_limit_supported_on_hausdorff_limit
#print axioms QBDMathlib.Ch05.dimH_of_real_ball_growth_on_support
#print axioms QBDMathlib.Ch05.measured_hausdorff_limit_regularity
