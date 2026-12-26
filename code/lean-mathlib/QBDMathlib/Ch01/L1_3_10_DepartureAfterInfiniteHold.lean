module

public import QBD.Ch01.L1_3_6_BackwardAccumulation
public import Mathlib.MeasureTheory.Measure.Typeclasses.Probability
public import Mathlib.MeasureTheory.Measure.Real
public import Mathlib.Analysis.SpecificLimits.Basic

@[expose] public section

open MeasureTheory Filter Set
open scoped ENNReal Topology

namespace QBDMathlib.Ch01

variable {Ω S : Type*}

/-- The first `j + 1` observations in the window starting at `s - m`. -/
def holdPrefix (X : ℤ → Ω → S) (x : S) (s : ℤ) (m j : ℕ) : Set Ω :=
  ⋂ i : Fin (j + 1), {ω | X (s - (m : ℤ) + (i.val : ℤ)) ω = x}

def finiteHoldDeparture (X : ℤ → Ω → S) (x : S) (s : ℤ) (m : ℕ) : Set Ω :=
  holdPrefix X x s m m \ holdPrefix X x s m (m + 1)

def infiniteHoldDeparture (X : ℤ → Ω → S) (x : S) (s : ℤ) : Set Ω :=
  {ω | (∀ t ≤ s, X t ω = x) ∧ X (s + 1) ω ≠ x}

def someInfiniteHoldDeparture (X : ℤ → Ω → S) : Set Ω :=
  {ω | ∃ x s, ω ∈ infiniteHoldDeparture X x s}

variable [MeasurableSpace Ω]

/-- The time-homogeneous Markov holding law on the finite prefixes, including null prefixes. -/
def HoldingRecurrence (μ : Measure Ω) (X : ℤ → Ω → S) (p : S → ℝ) : Prop :=
  ∀ x s m j, j ≤ m →
    μ (holdPrefix X x s m (j + 1)) = ENNReal.ofReal (p x) * μ (holdPrefix X x s m j)

theorem holdPrefix_measure (μ : Measure Ω) {X : ℤ → Ω → S} {p : S → ℝ}
    (law : HoldingRecurrence μ X p) (x : S) (s : ℤ) (m j : ℕ) (bound : j ≤ m + 1) :
    μ (holdPrefix X x s m j) = ENNReal.ofReal (p x) ^ j * μ (holdPrefix X x s m 0) := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [law x s m j (Nat.le_of_succ_le_succ bound), ih (Nat.le_of_succ_le bound), pow_succ']
    rw [mul_assoc]

omit [MeasurableSpace Ω] in
private theorem holdPrefix_succ_subset (X : ℤ → Ω → S) (x : S) (s : ℤ) (m j : ℕ) :
    holdPrefix X x s m (j + 1) ⊆ holdPrefix X x s m j := by
  intro ω member
  refine Set.mem_iInter.mpr fun i => ?_
  exact Set.mem_iInter.mp member i.castSucc

omit [MeasurableSpace Ω] in
private theorem infinite_subset_finite (X : ℤ → Ω → S) (x : S) (s : ℤ) (m : ℕ) :
    infiniteHoldDeparture X x s ⊆ finiteHoldDeparture X x s m := by
  rintro ω ⟨held, departed⟩
  constructor
  · refine Set.mem_iInter.mpr fun i => ?_
    change X (s - (m : ℤ) + (i.val : ℤ)) ω = x
    have hi := i.isLt
    exact held _ (by omega)
  · intro member
    have last := Set.mem_iInter.mp member (Fin.last (m + 1))
    change X (s - (m : ℤ) + ((m + 1 : ℕ) : ℤ)) ω = x at last
    have tick : s - (m : ℤ) + ((m + 1 : ℕ) : ℤ) = s + 1 := by omega
    exact departed (by simpa only [tick] using last)

variable [MeasurableSpace S] [MeasurableSingletonClass S]

theorem finite_hold_departure_measure_le (μ : Measure Ω) [IsProbabilityMeasure μ]
    {X : ℤ → Ω → S} (measurableX : ∀ t, Measurable (X t)) {p : S → ℝ}
    (law : HoldingRecurrence μ X p) (x : S) (s : ℤ) (m : ℕ) (p₀ : 0 ≤ p x) (p₁ : p x ≤ 1) :
    μ (finiteHoldDeparture X x s m) ≤ ENNReal.ofReal (p x ^ m * (1 - p x)) := by
  have prefixMeasurable (j : ℕ) : MeasurableSet (holdPrefix X x s m j) :=
    MeasurableSet.iInter fun i => (measurableSet_singleton x).preimage (measurableX _)
  have prefixReal (j : ℕ) (hj : j ≤ m + 1) :
      μ.real (holdPrefix X x s m j) = (p x) ^ j * μ.real (holdPrefix X x s m 0) := by
    simpa [measureReal_def, ENNReal.toReal_mul, ENNReal.toReal_pow, ENNReal.toReal_ofReal p₀] using
      congrArg ENNReal.toReal (holdPrefix_measure μ law x s m j hj)
  have nonneg : 0 ≤ p x ^ m * (1 - p x) := mul_nonneg (pow_nonneg p₀ _) (sub_nonneg.mpr p₁)
  apply (ENNReal.le_ofReal_iff_toReal_le (measure_ne_top μ _) nonneg).2
  change μ.real (finiteHoldDeparture X x s m) ≤ _
  rw [finiteHoldDeparture, measureReal_sdiff (holdPrefix_succ_subset X x s m m) (prefixMeasurable _),
    prefixReal m (Nat.le_succ _), prefixReal (m + 1) le_rfl]
  calc
    _ = (p x ^ m * (1 - p x)) * μ.real (holdPrefix X x s m 0) := by rw [pow_succ]; ring
    _ ≤ _ := mul_le_of_le_one_right nonneg measureReal_le_one

theorem infinite_hold_departure_at_null (μ : Measure Ω) [IsProbabilityMeasure μ]
    {X : ℤ → Ω → S} (measurableX : ∀ t, Measurable (X t)) {p : S → ℝ}
    (law : HoldingRecurrence μ X p) (x : S) (s : ℤ) (p₀ : 0 ≤ p x) (p₁ : p x ≤ 1) :
    μ (infiniteHoldDeparture X x s) = 0 := by
  have bounded (m : ℕ) :
      μ (infiniteHoldDeparture X x s) ≤ ENNReal.ofReal (p x ^ m * (1 - p x)) :=
    (measure_mono (infinite_subset_finite X x s m)).trans
      (finite_hold_departure_measure_le μ measurableX law x s m p₀ p₁)
  rcases eq_or_lt_of_le p₀ with zero | positive
  · exact nonpos_iff_eq_zero.mp (by simpa [← zero] using bounded 1)
  rcases eq_or_lt_of_le p₁ with one | subunit
  · exact nonpos_iff_eq_zero.mp (by simpa [one] using bounded 0)
  have decay : Tendsto (fun m : ℕ => p x ^ m * (1 - p x)) atTop (𝓝 0) := by
    simpa only [zero_mul] using (tendsto_pow_atTop_nhds_zero_of_lt_one positive.le subunit).mul_const (1 - p x)
  have decayMeasure : Tendsto (fun m : ℕ => ENNReal.ofReal (p x ^ m * (1 - p x))) atTop (𝓝 0) := by
    simpa only [Function.comp_def, ENNReal.ofReal_zero] using
      (ENNReal.continuous_ofReal.tendsto 0).comp decay
  exact nonpos_iff_eq_zero.mp (ge_of_tendsto decayMeasure (Eventually.of_forall bounded))

/-- A countable union over states and departure ticks exhausts the event. -/
theorem departure_after_infinite_hold [Countable S] (μ : Measure Ω) [IsProbabilityMeasure μ]
    {X : ℤ → Ω → S} (measurableX : ∀ t, Measurable (X t)) {p : S → ℝ}
    (law : HoldingRecurrence μ X p) (pBounds : ∀ x, 0 ≤ p x ∧ p x ≤ 1) :
    μ (someInfiniteHoldDeparture X) = 0 := by
  have exhaust : someInfiniteHoldDeparture X = ⋃ xs : S × ℤ, infiniteHoldDeparture X xs.1 xs.2 := by
    ext ω
    simp only [someInfiniteHoldDeparture, Set.mem_ofPred_eq, Set.mem_iUnion, Prod.exists]
  rw [exhaust]
  exact measure_iUnion_null fun ⟨x, s⟩ =>
    infinite_hold_departure_at_null μ measurableX law x s (pBounds x).1 (pBounds x).2

/-- The past σ-algebra generated by all observations `X u` with `u ≤ t`. -/
@[instance_reducible] def pastSigmaAlgebra (X : ℤ → Ω → S) (t : ℤ) : MeasurableSpace Ω :=
  ⨆ u : {u : ℤ // u ≤ t}, MeasurableSpace.comap (X u.1) ‹MeasurableSpace S›

/-- Two-sided time-homogeneous Markov transition law on the past σ-algebra filtration. -/
def IsTimeHomogeneousMarkov (μ : Measure Ω) (X : ℤ → Ω → S) (P : S → S → ℝ) : Prop :=
  (∀ x y, 0 ≤ P x y) ∧
  (∀ x y, P x y ≤ 1) ∧
  ∀ t x y A, MeasurableSet[pastSigmaAlgebra X t] A →
    μ ({ω | X (t + 1) ω = y} ∩ ({ω | X t ω = x} ∩ A)) =
      ENNReal.ofReal (P x y) * μ ({ω | X t ω = x} ∩ A)

/-- The geometric holding recurrence follows directly from the time-homogeneous Markov law. -/
theorem IsTimeHomogeneousMarkov.holdingRecurrence {μ : Measure Ω} {X : ℤ → Ω → S} {P : S → S → ℝ}
    (markov : IsTimeHomogeneousMarkov μ X P) :
    HoldingRecurrence μ X (fun x => P x x) := by
  intro x s m j _
  let t : ℤ := s - (m : ℤ) + (j : ℤ)
  have pastMeas : MeasurableSet[pastSigmaAlgebra X t] (holdPrefix X x s m j) := by
    refine MeasurableSet.iInter fun i => ?_
    have leT : s - (m : ℤ) + (i.val : ℤ) ≤ t := by
      have hi := i.isLt
      omega
    have comp : MeasurableSet[MeasurableSpace.comap (X (s - (m : ℤ) + (i.val : ℤ)))
        ‹MeasurableSpace S›] {ω | X (s - (m : ℤ) + (i.val : ℤ)) ω = x} :=
      ⟨{x}, measurableSet_singleton x, rfl⟩
    exact le_iSup (fun u : {u : ℤ // u ≤ t} =>
      MeasurableSpace.comap (X u.1) ‹MeasurableSpace S›) ⟨_, leT⟩ _ comp
  have prefixInter : {ω | X t ω = x} ∩ holdPrefix X x s m j = holdPrefix X x s m j := by
    ext ω
    constructor
    · exact fun h => h.2
    · intro h
      refine ⟨?_, h⟩
      simpa [t] using Set.mem_iInter.mp h (Fin.last j)
  have nextInter :
      {ω | X (t + 1) ω = x} ∩ ({ω | X t ω = x} ∩ holdPrefix X x s m j) =
        holdPrefix X x s m (j + 1) := by
    rw [prefixInter]
    ext ω
    constructor
    · rintro ⟨next, prev⟩
      refine Set.mem_iInter.mpr fun i => ?_
      refine Fin.lastCases ?_ ?_ i
      · have tick : s - (m : ℤ) + ((j : ℤ) + 1) = t + 1 := by omega
        simpa [tick] using next
      · intro k
        simpa using Set.mem_iInter.mp prev k
    · intro h
      refine ⟨?_, holdPrefix_succ_subset X x s m j h⟩
      have last := Set.mem_iInter.mp h (Fin.last (j + 1))
      have tick : s - (m : ℤ) + ((j : ℤ) + 1) = t + 1 := by omega
      simpa [tick] using last
  have step := markov.2.2 t x x (holdPrefix X x s m j) pastMeas
  rwa [nextInter, prefixInter] at step

/-- Departure after an infinite past hold has probability zero for any countable-state
    two-sided time-homogeneous Markov chain. -/
theorem markov_departure_after_infinite_hold [Countable S] (μ : Measure Ω)
    [IsProbabilityMeasure μ] {X : ℤ → Ω → S} (measurableX : ∀ t, Measurable (X t))
    {P : S → S → ℝ} (markov : IsTimeHomogeneousMarkov μ X P) :
    μ (someInfiniteHoldDeparture X) = 0 :=
  departure_after_infinite_hold μ measurableX markov.holdingRecurrence
    (fun x => ⟨markov.1 x x, markov.2.1 x x⟩)

/-- Fixed-vertex asymmetric snapshots paired with natural-number edge heights. -/
abbrev SnapshotState (N : ℕ) :=
  { adj : QBD.LoopFreeAdjacency N // QBD.AsymmetricAdjacency adj } ×
    (Fin N × Fin N → ℕ)

private instance finite_offDiagonal (N : ℕ) : Finite (QBD.OffDiagonal N) :=
  Finite.of_injective (fun e : QBD.OffDiagonal N => (e.source, e.target)) fun a b h => by
    cases a; cases b
    simp only [Prod.mk.injEq] at h
    obtain ⟨rfl, rfl⟩ := h
    rfl

/-- Sample paths with a nonempty past activity set bounded by at most `M` active ticks
    in every finite window ending at `sObs`. -/
def boundedNonemptyActivePast (X : ℤ → Ω → S) (sObs : ℤ) (M : ℕ) : Set Ω :=
  {ω | (∃ t < sObs, X (t + 1) ω ≠ X t ω) ∧
    ∀ a : ℤ, a ≤ sObs →
      ∃ T : Finset ℤ, T.card ≤ M ∧
        ∀ t : ℤ, a ≤ t → t < sObs → X (t + 1) ω ≠ X t ω → t ∈ T}

omit [MeasurableSpace Ω] [MeasurableSpace S] [MeasurableSingletonClass S] in
private theorem bounded_active_past_subset_departure (X : ℤ → Ω → S) (sObs : ℤ) (M : ℕ) :
    boundedNonemptyActivePast X sObs M ⊆ someInfiniteHoldDeparture X := by
  classical
  rintro ω ⟨⟨t0, ht0, hact0⟩, hbound⟩
  have hlower : ∃ a : ℤ, ∀ t < a, X (t + 1) ω = X t ω := by
    by_contra! hno
    have build : ∀ k : ℕ, ∃ f : Fin k → ℤ,
        StrictAnti f ∧ ∀ i, f i < sObs ∧ X (f i + 1) ω ≠ X (f i) ω := by
      intro k
      induction k with
      | zero => exact ⟨Fin.elim0, fun i => i.elim0, fun i => i.elim0⟩
      | succ k ih =>
        obtain ⟨f, hanti, hmem⟩ := ih
        let bnd : ℤ := match k with
          | 0 => sObs
          | k' + 1 => f (Fin.last k')
        obtain ⟨t, ht, hne⟩ := hno bnd
        have ht_obs : t < sObs := by
          cases k with
          | zero => exact ht
          | succ k' => exact lt_trans ht (hmem (Fin.last k')).1
        refine ⟨Fin.snoc f t, ?_, ?_⟩
        · intro i j hij
          revert hij
          refine Fin.lastCases ?_ ?_ j
          · refine Fin.lastCases (fun h => (lt_irrefl _ h).elim) ?_ i
            intro i' _
            simp only [Fin.snoc_castSucc, Fin.snoc_last]
            cases k with
            | zero => exact i'.elim0
            | succ k' =>
              have hle : f (Fin.last k') ≤ f i' := by
                rcases eq_or_lt_of_le (Fin.le_last i') with rfl | hlt
                · exact le_rfl
                · exact (hanti hlt).le
              exact lt_of_lt_of_le ht hle
          · intro j'
            refine Fin.lastCases (fun h => (not_lt_of_ge (Fin.le_last _) h).elim) ?_ i
            intro i' hij''
            simp only [Fin.snoc_castSucc]
            exact hanti (Fin.castSucc_lt_castSucc_iff.mp hij'')
        · intro i
          refine Fin.lastCases ?_ ?_ i
          · simpa only [Fin.snoc_last] using ⟨ht_obs, hne⟩
          · intro i'
            simpa only [Fin.snoc_castSucc] using hmem i'
    obtain ⟨f, hanti, hmem⟩ := build (M + 1)
    let a := f (Fin.last M)
    have ha : a ≤ sObs := (hmem (Fin.last M)).1.le
    obtain ⟨T, hTcard, hTmem⟩ := hbound a ha
    have hinj : Function.Injective f := hanti.injective
    have hsub : Finset.univ.image f ⊆ T := by
      intro x hx
      obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hx
      have hge : a ≤ f i := by
        rcases eq_or_lt_of_le (Fin.le_last i) with rfl | hlt
        · exact le_rfl
        · exact (hanti hlt).le
      exact hTmem (f i) hge (hmem i).1 (hmem i).2
    have hcard : M + 1 ≤ T.card := by
      calc
        M + 1 = (Finset.univ.image f).card := by
          rw [Finset.card_image_of_injective _ hinj, Finset.card_univ, Fintype.card_fin]
        _ ≤ T.card := Finset.card_le_card hsub
    omega
  obtain ⟨a, hbelow⟩ := hlower
  let S_act := (Finset.Ico a sObs).filter (fun t => X (t + 1) ω ≠ X t ω)
  have hne : S_act.Nonempty := by
    refine ⟨t0, Finset.mem_filter.mpr ⟨Finset.mem_Ico.mpr ⟨?_, ht0⟩, hact0⟩⟩
    by_contra! hlt
    exact hact0 (hbelow t0 hlt)
  let s := S_act.min' hne
  have hs_mem := Finset.mem_filter.mp (Finset.min'_mem S_act hne)
  have hs_act : X (s + 1) ω ≠ X s ω := hs_mem.2
  have hs_min : ∀ t < s, X (t + 1) ω = X t ω := by
    intro t ht
    by_contra hdiff
    have ht_ge : a ≤ t := by
      by_contra! hlt
      exact hdiff (hbelow t hlt)
    have ht_lt : t < sObs := lt_trans ht (Finset.mem_Ico.mp hs_mem.1).2
    have ht_in : t ∈ S_act := Finset.mem_filter.mpr ⟨Finset.mem_Ico.mpr ⟨ht_ge, ht_lt⟩, hdiff⟩
    exact not_le_of_gt ht (Finset.min'_le S_act t ht_in)
  have hhold : ∀ t ≤ s, X t ω = X s ω := by
    intro t ht
    have hsteps : ∀ n : ℕ, X (s - (n : ℤ)) ω = X s ω := by
      intro n
      induction n with
      | zero => simp
      | succ n ih =>
        have hlt : s - ((n + 1 : ℕ) : ℤ) < s := by omega
        have hstep := hs_min (s - ((n + 1 : ℕ) : ℤ)) hlt
        have hidx : s - ((n + 1 : ℕ) : ℤ) + 1 = s - (n : ℤ) := by omega
        rw [hidx] at hstep
        exact hstep.symm.trans ih
    have hsub : s - ((s - t).toNat : ℤ) = t := by omega
    have h := hsteps (s - t).toNat
    rwa [hsub] at h
  exact ⟨X s ω, s, hhold, hs_act⟩

/-- Unified §1.3.11 Part II bridge: for any two-sided time-homogeneous Markov chain of fixed-vertex
    asymmetric snapshots, a nonempty past activity set capped by the finite-ledger active-tick
    bound `N * (N - 1) / 2 + 2 * B` has probability zero. -/
theorem finite_ledger_nonempty_active_past_null (N : ℕ) (μ : Measure Ω) [IsProbabilityMeasure μ]
    [MeasurableSpace (SnapshotState N)] [MeasurableSingletonClass (SnapshotState N)]
    {X : ℤ → Ω → SnapshotState N} (measurableX : ∀ t, Measurable (X t))
    {P : SnapshotState N → SnapshotState N → ℝ} (markov : IsTimeHomogeneousMarkov μ X P)
    (sObs : ℤ) (B : ℕ) :
    μ (boundedNonemptyActivePast X sObs (N * (N - 1) / 2 + 2 * B)) = 0 :=
  measure_mono_null (bounded_active_past_subset_departure X sObs _)
    (markov_departure_after_infinite_hold μ measurableX markov)

end QBDMathlib.Ch01

#print axioms QBDMathlib.Ch01.holdPrefix_measure
#print axioms QBDMathlib.Ch01.finite_hold_departure_measure_le
#print axioms QBDMathlib.Ch01.infinite_hold_departure_at_null
#print axioms QBDMathlib.Ch01.departure_after_infinite_hold
#print axioms QBDMathlib.Ch01.IsTimeHomogeneousMarkov.holdingRecurrence
#print axioms QBDMathlib.Ch01.markov_departure_after_infinite_hold
#print axioms QBDMathlib.Ch01.finite_ledger_nonempty_active_past_null
