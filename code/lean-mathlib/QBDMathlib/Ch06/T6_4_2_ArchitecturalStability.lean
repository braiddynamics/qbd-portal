module

public import QBD.Ch06.L6_1_5_TopologicalBarrier
public import QBD.Ch06.L6_4_3_LocalHorizon
public import QBDMathlib.Ch06.L6_4_4_GlobalUnwindingBarrier
public import Mathlib.MeasureTheory.Measure.Real

@[expose] public section

open QBD.Ch06 MeasureTheory

namespace QBDMathlib.Ch06

/-- Exact obstruction for protected words, alongside the independent reach
bound on their chain of supports in a fixed reference metric. -/
theorem protected_local_horizon {V I : Type} [DecidableEq V] {G H : TaskGraph V}
    (invariant : TaskGraph V → I) (word : TaskWord G H) (different : invariant G ≠ invariant H)
    (dist : V → V → Nat) (radius : Nat)
    (self : ∀ x, dist x x = 0) (triangle : ∀ x y z, dist x z ≤ dist x y + dist y z)
    {count : Nat} {x z : V} (chain : SupportChain dist radius count x z) :
    (¬ word.Respects (fun {A B} _ => invariant A = invariant B)) ∧
      dist x z ≤ 2 * count * radius :=
  ⟨invariant_change_requires_unprotected_task invariant word different,
    local_horizon dist radius self triangle chain⟩

/-- A union bound over all prescribed escape events in one attempt. The
conditional weights give each event's probability by its own path product. -/
theorem architectural_stability {Ω : Type} [MeasurableSpace Ω] (P : Measure Ω)
    [IsProbabilityMeasure P] {K N : Nat} (event : Fin K → Set Ω)
    {advance scale ε : ℝ} (length : Fin K → ℝ)
    (path : ∀ i, EscapePath advance (length i)) (positive : 0 < advance) (penalty : 0 ≤ ε)
    (linear : ∀ i, scale * N ≤ length i)
    (conditional : ∀ i, ∀ p ∈ (path i).weights, 0 ≤ p ∧ p ≤ Real.exp (-ε))
    (pathProbability : ∀ i, P.real (event i) = (path i).weight)
    (escape : Set Ω) (exhausts : escape ⊆ ⋃ i, event i) :
    P.real escape ≤ min 1 ((K : ℝ) * Real.exp (-ε * (⌈scale * N / advance⌉₊ : ℝ))) := by
  apply le_min
  · calc
      P.real escape ≤ P.real Set.univ := measureReal_mono (Set.subset_univ _)
      _ = 1 := by simp [Measure.real]
  · calc
      P.real escape ≤ P.real (⋃ i, event i) := measureReal_mono exhausts
      _ ≤ ∑ i, P.real (event i) := measureReal_iUnion_fintype_le event
      _ ≤ ∑ _i : Fin K, Real.exp (-ε * (⌈scale * N / advance⌉₊ : ℝ)) := by
        apply Finset.sum_le_sum
        intro i _
        rw [pathProbability]
        apply (global_unwinding_barrier (path i) positive penalty (conditional i)).2.trans
        apply Real.exp_le_exp.mpr
        apply mul_le_mul_of_nonpos_left _ (neg_nonpos.mpr penalty)
        exact_mod_cast Nat.ceil_mono (div_le_div_of_nonneg_right (linear i) positive.le)
      _ = _ := by simp

theorem escape_channel_growth_bound {K K₀ s N scale advance ε : ℝ}
    (penalty : 0 ≤ ε) (prefactorNonneg : 0 ≤ K₀)
    (growth : K ≤ K₀ * Real.exp (s * N)) :
    K * Real.exp (-ε * (⌈scale * N / advance⌉₊ : ℝ)) ≤
      K₀ * Real.exp (-(ε * scale / advance - s) * N) := by
  have envelope : Real.exp (-ε * (⌈scale * N / advance⌉₊ : ℝ)) ≤
      Real.exp (-ε * (scale * N / advance)) :=
    Real.exp_le_exp.mpr (mul_le_mul_of_nonpos_left (Nat.le_ceil _) (neg_nonpos.mpr penalty))
  calc
    _ ≤ (K₀ * Real.exp (s * N)) * Real.exp (-ε * (⌈scale * N / advance⌉₊ : ℝ)) :=
      mul_le_mul_of_nonneg_right growth (Real.exp_nonneg _)
    _ ≤ _ := by
      refine (mul_le_mul_of_nonneg_left envelope
        (mul_nonneg prefactorNonneg (Real.exp_nonneg _))).trans_eq ?_
      rw [mul_assoc, ← Real.exp_add]
      congr 2
      ring

theorem summed_wkb_rate {K : Nat} {prefactor κ d N : ℝ} (initial width : Fin K → ℝ)
    (prefactorNonneg : 0 ≤ prefactor) (κNonneg : 0 ≤ κ)
    (initialBound : ∀ i, initial i ≤ prefactor) (widthBound : ∀ i, d * N ≤ width i) :
    (∑ i, initial i * Real.exp (-(2 * κ) * width i)) ≤
      (K : ℝ) * prefactor * Real.exp (-(2 * κ * d) * N) := by
  calc
    _ ≤ ∑ _i : Fin K, prefactor * Real.exp (-(2 * κ) * (d * N)) := by
      apply Finset.sum_le_sum
      intro i _
      exact mul_le_mul (initialBound i)
        (Real.exp_le_exp.mpr (mul_le_mul_of_nonpos_left (widthBound i) (by linarith)))
        (Real.exp_nonneg _) prefactorNonneg
    _ = _ := by simp; ring_nf

/-- Summing the probabilities of the first escape in each attempt does not
require independence between attempts. -/
theorem repeated_attempts_bound {Ω : Type} [MeasurableSpace Ω] (P : Measure Ω)
    [IsProbabilityMeasure P] {J : Nat} (firstEscape : Fin J → Set Ω) {bound : ℝ}
    (perAttempt : ∀ i, P.real (firstEscape i) ≤ bound) :
    P.real (⋃ i, firstEscape i) ≤ (J : ℝ) * bound := by
  refine (measureReal_iUnion_fintype_le firstEscape).trans ?_
  simpa using Finset.sum_le_sum (s := Finset.univ) (fun i _ => perAttempt i)

/-- Writhe supplies the step-count exponent for every prescribed escape event. -/
theorem unwinding_edit_escape_probability {Ω : Type} [MeasurableSpace Ω] (P : Measure Ω)
    [IsProbabilityMeasure P] {K n : Nat} (a : BraidWord n) (targets : Fin K → BraidWord n)
    (weights : Fin K → List ℝ) (chain : ∀ i, LocalEditChain (weights i).length a (targets i))
    (zero : ∀ i, writhe (targets i) = 0) {ε : ℝ} (penalty : 0 ≤ ε)
    (conditional : ∀ i p, p ∈ weights i → 0 ≤ p ∧ p ≤ Real.exp (-ε))
    (event : Fin K → Set Ω) (pathProbability : ∀ i, P.real (event i) = (weights i).prod)
    (escape : Set Ω) (exhausts : escape ⊆ ⋃ i, event i) :
    P.real escape ≤ min 1 ((K : ℝ) * Real.exp (-ε * ((writhe a).natAbs : ℝ))) := by
  apply le_min
  · exact (measureReal_mono (Set.subset_univ escape)).trans (by simp [Measure.real])
  · apply (measureReal_mono exhausts).trans
    apply repeated_attempts_bound P event
    intro i
    rw [pathProbability]
    exact unwinding_edit_path_bound (weights i) (chain i) (zero i) penalty (conditional i)

end QBDMathlib.Ch06

#print axioms QBDMathlib.Ch06.architectural_stability
#print axioms QBDMathlib.Ch06.escape_channel_growth_bound
#print axioms QBDMathlib.Ch06.summed_wkb_rate
#print axioms QBDMathlib.Ch06.repeated_attempts_bound
#print axioms QBDMathlib.Ch06.unwinding_edit_escape_probability
