module

public import QBD.Ch05.L5_5_2_StrictLocality
public import QBD.Ch05.L5_5_3_BoundedDegree
public import QBD.Ch05.L5_5_4_DistinctIncidentDeletionBound
public import QBDMathlib.Ch05.L5_5_3_BoundedDegree
public import QBDMathlib.Ch05.L5_5_4_DistinctIncidentDeletionBound
public import QBDMathlib.Ch05.L5_5_5_ConditionalScarSaturationLaw
public import QBDMathlib.Ch05.L5_5_6_UniformCurvatureBound
public import QBDMathlib.Ch05.L5_5_7_CorrelationDecay
public import QBDMathlib.Ch05.L5_5_8_LongCycleTail
public import QBDMathlib.Ch05.L5_5_9_ConditionalBallGrowth
public import QBDMathlib.Ch05.L5_5_10_IidDiamondCountConcentration
public import Mathlib.Topology.MetricSpace.GromovHausdorff
public import Mathlib.Topology.MetricSpace.CoveringNumbers
public import Mathlib.MeasureTheory.Measure.Prokhorov
public import QBDMathlib.Ch05.HausdorffDimension
public import QBDMathlib.Ch05.CommonCompactRealization
public import QBDMathlib.Ch05.MeasuredLimit

@[expose] public section

open Filter Metric Set GromovHausdorff MeasureTheory TopologicalSpace
open scoped Topology Cardinal BigOperators ENNReal NNReal

namespace QBDMathlib.Ch05

/-- The packing estimate for a family of disjoint balls, represented by their masses. -/
theorem packing_bound {X : Type*} (centers : Finset X) (mass : X → ℝ)
    (lower total : ℝ) (positive : 0 < lower)
    (ballLower : ∀ x ∈ centers, lower ≤ mass x)
    (massBound : ∑ x ∈ centers, mass x ≤ total) :
    (centers.card : ℝ) ≤ total / lower := by
  apply (le_div_iff₀ positive).2
  calc
    _ = ∑ _ ∈ centers, lower := by simp
    _ ≤ _ := Finset.sum_le_sum ballLower
    _ ≤ _ := massBound

/-- On a finite weighted metric space, lower small-ball mass bounds the size
of a covering net. The smaller balls around a maximal separated set are disjoint. -/
theorem finite_ball_cover_bound {X : Type*} [Fintype X] [MetricSpace X]
    (weight : X → ℝ) (nonneg : ∀ x, 0 ≤ weight x) (radius : ℝ≥0)
    (lower total : ℝ) (lowerPos : 0 < lower)
    (ballLower : ∀ x, lower ≤ ∑ y, if dist y x ≤ (radius : ℝ) / 3 then weight y else 0)
    (massBound : ∑ x, weight x ≤ total) :
    ∃ centers : Finset X, (centers.card : ℝ) ≤ total / lower ∧
      (univ : Set X) ⊆ ⋃ x ∈ centers, closedBall x radius := by
  classical
  let net : Set X := maximalSeparatedSet radius univ
  let centers := net.toFinset
  have separated : IsSeparated (radius : ℝ≥0∞) net := isSeparated_maximalSeparatedSet
  have packed : packingNumber radius (univ : Set X) ≠ ⊤ :=
    ne_of_lt ((packingNumber_le_encard_self _).trans_lt (Set.toFinite _).encard_lt_top)
  have cover : IsCover radius (univ : Set X) net := isCover_maximalSeparatedSet packed
  let small (x : X) := Finset.univ.filter (fun y => dist y x ≤ (radius : ℝ) / 3)
  have disjoint : (↑centers : Set X).PairwiseDisjoint small := by
    intro x hx y hy different
    apply Finset.disjoint_left.mpr
    intro z zx zy
    have dx := (Finset.mem_filter.mp zx).2
    have dy := (Finset.mem_filter.mp zy).2
    have sep := separated (by simpa [centers] using hx) (by simpa [centers] using hy) different
    change (radius : ℝ≥0∞) < edist x y at sep
    rw [edist_nndist, ENNReal.coe_lt_coe] at sep
    have far : (radius : ℝ) < dist x y := by exact_mod_cast sep
    linarith [dist_triangle x z y, dist_comm x z, radius.coe_nonneg]
  refine ⟨centers, packing_bound centers (fun x => ∑ y ∈ small x, weight y)
    lower total lowerPos (fun x _ => ?_) ?_, ?_⟩
  · simpa [small, Finset.sum_filter] using ballLower x
  · rw [← Finset.sum_biUnion disjoint]
    exact (Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) fun x _ _ => nonneg x).trans massBound
  · simpa [centers] using isCover_iff_subset_iUnion_closedBall.mp cover

/-- The unmeasured precompactness step once uniform cover numbers are available. -/
theorem geometric_precompactness {spaces : Set GHSpace} {diameter : ℝ}
    {radius : ℕ → ℝ} {number : ℕ → ℕ}
    (shrinks : Tendsto radius atTop (𝓝 0))
    (bounded : ∀ p ∈ spaces, diam (univ : Set p.Rep) ≤ diameter)
    (covers : ∀ p ∈ spaces, ∀ n : ℕ, ∃ s : Set p.Rep,
      Cardinal.mk s ≤ number n ∧ univ ⊆ ⋃ x ∈ s, ball x (radius n)) :
    IsCompact (closure spaces) :=
  (GromovHausdorff.totallyBounded shrinks bounded covers).closure.isCompact_of_isClosed
    isClosed_closure

/-- The lower growth estimate and uniform mass bound give ordinary
Gromov–Hausdorff precompactness as the mesh tends to zero. -/
theorem geometric_precompactness_of_growth (spaces : ℕ → GHSpace)
    [∀ j, Fintype (spaces j).Rep] (weight : ∀ j, (spaces j).Rep → ℝ)
    (nonneg : ∀ j x, 0 ≤ weight j x) (diameter total c d r₀ : ℝ)
    (massBound : ∀ j, ∑ x, weight j x ≤ total) (cPos : 0 < c)
    (mesh : ℕ → ℝ) (meshLimit : Tendsto mesh atTop (𝓝 0))
    (bounded : ∀ j, diam (univ : Set (spaces j).Rep) ≤ diameter)
    (radius : ℕ → ℝ≥0) (radiusLimit : Tendsto (fun n => (radius n : ℝ)) atTop (𝓝 0))
    (radiusPos : ∀ n, 0 < (radius n : ℝ)) (radiusSmall : ∀ n, (radius n : ℝ) / 3 ≤ r₀)
    (growth : ∀ j x r, mesh j ≤ r → r ≤ r₀ →
      c * r ^ d ≤ ∑ y, if dist y x ≤ r then weight j y else 0) :
    IsCompact (closure (range spaces)) := by
  classical
  let lower (n : ℕ) := c * ((radius n : ℝ) / 3) ^ d
  have cutoffExists (n : ℕ) : ∃ k, ∀ j ≥ k, mesh j ≤ (radius n : ℝ) / 3 :=
    eventually_atTop.mp (meshLimit.eventually_le_const (div_pos (radiusPos n) (by norm_num)))
  choose cutoff eventuallySmall using cutoffExists
  let count (n : ℕ) := ⌈total / lower n⌉₊ +
    ∑ j ∈ Finset.range (cutoff n), Fintype.card (spaces j).Rep
  have lim : Tendsto (fun n => 2 * (radius n : ℝ)) atTop (𝓝 0) := by
    simpa using radiusLimit.const_mul (2 : ℝ)
  apply geometric_precompactness (number := count) lim
  · rintro _ ⟨j, rfl⟩
    exact bounded j
  · rintro _ ⟨j, rfl⟩ n
    by_cases early : j < cutoff n
    · refine ⟨univ, ?_, ?_⟩
      · have cardBound : Fintype.card (spaces j).Rep ≤
            ∑ k ∈ Finset.range (cutoff n), Fintype.card (spaces k).Rep :=
          Finset.single_le_sum (f := fun k => Fintype.card (spaces k).Rep)
            (fun _ _ => Nat.zero_le _) (Finset.mem_range.mpr early)
        rw [Cardinal.mk_univ, Cardinal.mk_fintype]
        simpa using (show Fintype.card (spaces j).Rep ≤ count n from by dsimp [count]; omega)
      · intro x _
        exact mem_iUnion₂.mpr ⟨x, mem_univ x, by simpa [mem_ball] using radiusPos n⟩
    · obtain ⟨centers, cardBound, cover⟩ := finite_ball_cover_bound (weight j) (nonneg j)
        (radius n) (lower n) total (mul_pos cPos (Real.rpow_pos_of_pos (div_pos (radiusPos n) (by norm_num)) d))
        (fun x => growth j x _ (eventuallySmall n j (Nat.le_of_not_gt early)) (radiusSmall n))
        (massBound j)
      refine ⟨centers, ?_, ?_⟩
      · have h : (centers.card : ℝ) ≤ (⌈total / lower n⌉₊ : ℕ) :=
          cardBound.trans (Nat.le_ceil _)
        have natBound : centers.card ≤ ⌈total / lower n⌉₊ := by exact_mod_cast h
        rw [Finset.coe_sort_coe, Cardinal.mk_coe_finset]
        simpa using (show centers.card ≤ count n from by dsimp [count]; omega)
      · intro x hx
        obtain ⟨y, mem, close⟩ := mem_iUnion₂.mp (cover hx)
        exact mem_iUnion₂.mpr ⟨y, mem, by
          have h := mem_closedBall.mp close
          exact mem_ball.mpr (by linarith [radiusPos n])⟩

/-- In a supplied compact ambient space, a Hausdorff compact family and a
uniformly bounded family of finite measures lie in a compact product. -/
theorem measured_ambient_compactness {X : Type*} [MetricSpace X] [CompactSpace X]
    [MeasurableSpace X] [BorelSpace X] (families : Set (NonemptyCompacts X))
    (compact : IsCompact families) (massBound : ℝ≥0) :
    IsCompact (families ×ˢ {μ : FiniteMeasure X | μ.mass ≤ massBound}) :=
  compact.prod (isCompact_setOfPred_finiteMeasure_le_of_compactSpace X massBound)

/-- Measured precompactness in an ambient realization. A subsequence has
isometric copies in a compact space, with its copies and pushed-forward
finite measures contained in a compact set for the product topology. -/
theorem measured_geometric_precompactness (spaces : ℕ → GHSpace)
    [∀ n, MeasurableSpace (spaces n).Rep] [∀ n, BorelSpace (spaces n).Rep]
    (μ : ∀ n, FiniteMeasure (spaces n).Rep) (massBound : ℝ≥0)
    (bounded : ∀ n, (μ n).mass ≤ massBound)
    (precompact : IsCompact (closure (range spaces))) :
    ∃ subseq : ℕ → ℕ, StrictMono subseq ∧
      ∃ (Z : Type) (metric : MetricSpace Z),
        letI := metric
        ∃ _ : CompactSpace Z,
          letI : MeasurableSpace Z := borel Z
          letI : BorelSpace Z := ⟨rfl⟩
          ∃ (embed : ∀ n, (spaces (subseq n)).Rep → Z) (isometry : ∀ n, Isometry (embed n))
            (family : Set (NonemptyCompacts Z × FiniteMeasure Z)),
            IsCompact family ∧ ∀ n,
              (⟨⟨range (embed n), isCompact_range (isometry n).continuous⟩, range_nonempty _⟩,
                (μ (subseq n)).map (embed n)) ∈ family := by
  obtain ⟨subseq, strict, Z, metric, compact, maps⟩ :=
    common_compact_realization spaces precompact
  let : MetricSpace Z := metric
  let : CompactSpace Z := compact
  let : MeasurableSpace Z := borel Z
  let : BorelSpace Z := ⟨rfl⟩
  choose embed isometry using maps
  refine ⟨subseq, strict, Z, metric, compact, embed, isometry,
    univ ×ˢ {ν : FiniteMeasure Z | ν.mass ≤ massBound},
    measured_ambient_compactness univ isCompact_univ massBound, ?_⟩
  intro n
  refine ⟨mem_univ _, ?_⟩
  change ((μ (subseq n)).map (embed n)).mass ≤ massBound
  simpa only [FiniteMeasure.mass, FiniteMeasure.map_apply _
    (isometry n).continuous.measurable MeasurableSet.univ, preimage_univ] using bounded (subseq n)

/-- Finite spaces with two-sided power-law ball bounds admit a measured
Gromov–Hausdorff subsequence whose limit support has the same ball bounds and
Hausdorff dimension. The convergence is realized in one compact metric space. -/
theorem geometric_well_posedness {spaces : ℕ → GHSpace}
    [∀ j, Fintype (spaces j).Rep] [∀ j, MeasurableSpace (spaces j).Rep]
    [∀ j, BorelSpace (spaces j).Rep]
    (μ : ∀ j, FiniteMeasure (spaces j).Rep) (massBound : ℝ≥0)
    (mass : ∀ j, (μ j).mass ≤ massBound)
    (diameter : ℝ) (bounded : ∀ j, diam (univ : Set (spaces j).Rep) ≤ diameter)
    (mesh : ℕ → ℝ) (shrinking : Tendsto mesh atTop (𝓝 0))
    (c C r₀ : ℝ) (d : ℝ≥0) (cPos : 0 < c) (CPos : 0 < C) (rPos : 0 < r₀)
    (growth : ∀ j x r, mesh j ≤ r → r ≤ r₀ →
      c * r ^ (d : ℝ) ≤ (μ j : Measure (spaces j).Rep).real (closedBall x r) ∧
        (μ j : Measure (spaces j).Rep).real (closedBall x r) ≤ C * r ^ (d : ℝ)) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧
      ∃ (Z : Type) (metric : MetricSpace Z),
        letI := metric
        ∃ _ : CompactSpace Z,
          letI : MeasurableSpace Z := borel Z
          letI : BorelSpace Z := ⟨rfl⟩
          ∃ (K : NonemptyCompacts Z) (ν : FiniteMeasure Z)
            (embed : ∀ j, (spaces (φ j)).Rep → Z) (iso : ∀ j, Isometry (embed j)),
            Tendsto (fun j => (⟨⟨range (embed j), isCompact_range (iso j).continuous⟩,
              range_nonempty _⟩ : NonemptyCompacts Z)) atTop (𝓝 K) ∧
            Tendsto (fun j => (μ (φ j)).map (embed j)) atTop (𝓝 ν) ∧
            (ν : Measure Z).support = (K : Set Z) ∧
            (∀ x ∈ (ν : Measure Z).support, ∀ r, 0 < r → r < r₀ →
              c * r ^ (d : ℝ) ≤ (ν : Measure Z).real (closedBall x r) ∧
                (ν : Measure Z).real (closedBall x r) ≤ C * r ^ (d : ℝ)) ∧
            dimH ((ν : Measure Z).support) = (d : ℝ≥0∞) := by
  classical
  let w (j : ℕ) (x : (spaces j).Rep) := (μ j : Measure (spaces j).Rep).real {x}
  have atomSum (j : ℕ) (s : Finset (spaces j).Rep) :
      ∑ x ∈ s, w j x = (μ j : Measure (spaces j).Rep).real s :=
    sum_measureReal_singleton s
  obtain ⟨radius, rad, radLim⟩ := shrinking_radii r₀ rPos
  have ordinary : IsCompact (closure (range spaces)) := by
    refine geometric_precompactness_of_growth spaces w (fun j x => measureReal_nonneg)
      diameter massBound c d r₀ ?_ cPos mesh shrinking bounded radius radLim
      (fun n => (rad n).1) (fun n => by linarith [(rad n).2]) ?_
    · intro j
      rw [atomSum, Finset.coe_univ]
      exact_mod_cast mass j
    · intro j x r hmesh hcut
      rw [← Finset.sum_filter, atomSum]
      simpa [closedBall] using (growth j x r hmesh hcut).1
  obtain ⟨first, firstMono, Z, metric, compact, maps⟩ :=
    common_compact_realization spaces ordinary
  let : MetricSpace Z := metric
  let : CompactSpace Z := compact
  let : MeasurableSpace Z := borel Z
  let : BorelSpace Z := ⟨rfl⟩
  choose embed iso using maps
  let K (j : ℕ) : NonemptyCompacts Z :=
    ⟨⟨range (embed j), isCompact_range (iso j).continuous⟩, range_nonempty _⟩
  let μZ (j : ℕ) := (μ (first j)).map (embed j)
  have massZ (j : ℕ) : (μZ j).mass ≤ massBound := by
    simpa only [μZ, FiniteMeasure.mass, FiniteMeasure.map_apply _
      (iso j).continuous.measurable MeasurableSet.univ, preimage_univ] using mass (first j)
  let : Nonempty Z := (K 0).nonempty.to_subtype.map Subtype.val
  obtain ⟨K₀, ν, second, secondMono, hausdorff, weak⟩ :=
    compact_measured_subsequence K μZ massBound massZ
  have carried (j : ℕ) : (μZ (second j) : Measure Z) (K (second j) : Set Z)ᶜ = 0 := by
    rw [FiniteMeasure.map_apply' _ (iso (second j)).continuous.measurable.aemeasurable
      (K (second j)).isCompact.isClosed.isOpen_compl.measurableSet]
    simp [K]
  have embeddedGrowth (j : ℕ) (x : Z) (hx : x ∈ (K (second j) : Set Z))
      (r : ℝ) (meshSmall : mesh (first (second j)) ≤ r) (rSmall : r ≤ r₀) :
      c * r ^ (d : ℝ) ≤ (μZ (second j) : Measure Z).real (closedBall x r) ∧
        (μZ (second j) : Measure Z).real (closedBall x r) ≤ C * r ^ (d : ℝ) := by
    obtain ⟨orig, hOrig⟩ := hx
    have pre : (embed (second j)) ⁻¹' closedBall x r = closedBall orig r := by
      ext y
      simp only [mem_preimage, mem_closedBall, ← hOrig, (iso (second j)).dist_eq]
    have eq : (μZ (second j) : Measure Z).real (closedBall x r) =
        (μ (first (second j)) : Measure (spaces (first (second j))).Rep).real (closedBall orig r) := by
      unfold μZ
      rw [measureReal_def, FiniteMeasure.map_apply' _
        (iso (second j)).continuous.measurable.aemeasurable measurableSet_closedBall, pre]
      rfl
    rw [eq]
    exact growth _ orig r meshSmall rSmall
  have regular := measured_hausdorff_limit_regularity (K ∘ second) K₀ hausdorff
    (μZ ∘ second) ν weak carried (mesh ∘ first ∘ second)
    (shrinking.comp (firstMono.comp secondMono).tendsto_atTop)
    c C r₀ d cPos CPos rPos embeddedGrowth
  exact ⟨first ∘ second, firstMono.comp secondMono, Z, metric, compact, K₀, ν,
    fun j => embed (second j), fun j => iso (second j), hausdorff, weak, regular⟩

end QBDMathlib.Ch05

#print axioms QBDMathlib.Ch05.finite_ball_cover_bound
#print axioms QBDMathlib.Ch05.geometric_precompactness
#print axioms QBDMathlib.Ch05.geometric_precompactness_of_growth
#print axioms QBDMathlib.Ch05.measured_geometric_precompactness
#print axioms QBDMathlib.Ch05.geometric_well_posedness
