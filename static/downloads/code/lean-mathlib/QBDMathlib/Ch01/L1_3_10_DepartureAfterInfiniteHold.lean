module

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

end QBDMathlib.Ch01

#print axioms QBDMathlib.Ch01.holdPrefix_measure
#print axioms QBDMathlib.Ch01.finite_hold_departure_measure_le
#print axioms QBDMathlib.Ch01.infinite_hold_departure_at_null
#print axioms QBDMathlib.Ch01.departure_after_infinite_hold
