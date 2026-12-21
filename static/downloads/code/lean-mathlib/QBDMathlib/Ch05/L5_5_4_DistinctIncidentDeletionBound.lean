module

public import QBD.Ch05.L5_5_4_DistinctIncidentDeletionBound
public import QBDMathlib.Ch05.Defs

@[expose] public section

open QBD QBDMathlib.Ch04
open scoped BigOperators

namespace QBDMathlib.Ch05

/-- The expected bound uses only marginal triangle selection rates. No
independence among deletion trials is needed. -/
theorem expected_distinct_incident_deletion_bound {Ω E : Type*} [Fintype Ω]
    (law : FiniteLaw Ω) (deleted : Ω → List E) (trials : Ω → E → ℕ)
    (degree triangles : ℕ) (degreeBound : 2 ≤ degree) (qMin : ℝ)
    (multiplicity : ∀ ω e, e ∈ deleted ω → trials ω e ≤ degree - 1)
    (incidentRate : 2 * qMin * (triangles : ℝ) / 3 ≤
      ∑ ω, law.weight ω * ((deleted ω).map (trials ω)).sum) :
    2 * qMin * (triangles : ℝ) / (3 * ((degree : ℝ) - 1)) ≤
      ∑ ω, law.weight ω * (deleted ω).length := by
  have deg : (2 : ℝ) ≤ degree := by exact_mod_cast degreeBound
  have pos : 0 < (degree : ℝ) - 1 := by linarith
  have bound := Finset.sum_le_sum (s := (Finset.univ : Finset Ω))
    (fun ω _ => mul_le_mul_of_nonneg_left
      (show (((deleted ω).map (trials ω)).sum : ℝ) ≤
        ((degree : ℝ) - 1) * (deleted ω).length by
        have h := QBD.Ch05.distinct_incident_deletion_bound (deleted ω) (trials ω)
          (degree - 1) (multiplicity ω)
        have hc := Nat.cast_le (α := ℝ) |>.mpr h
        rwa [Nat.cast_mul, Nat.cast_sub (by omega : 1 ≤ degree), Nat.cast_one] at hc) (law.nonneg ω))
  have shift (ω : Ω) : law.weight ω * (((degree : ℝ) - 1) * (deleted ω).length) =
      ((degree : ℝ) - 1) * (law.weight ω * (deleted ω).length) := by ring
  simp_rw [shift, ← Finset.mul_sum] at bound
  have result := incidentRate.trans bound
  rw [div_le_iff₀ (by norm_num : (0 : ℝ) < 3)] at result
  rw [div_le_iff₀ (mul_pos (by norm_num : (0 : ℝ) < 3) pos)]
  convert result using 1
  ring

/-- Rooting a directed triangle at v gives one pair of the remaining vertices. -/
noncomputable def incidentTriangles {N : ℕ} (G : FinDiGraph N) (v : Fin N) :
    Finset (Fin N × Fin N) := by
  classical
  exact Finset.univ.filter fun t => G.toDiGraph.ThreeCycle v t.1 t.2

/-- A trial chooses the outgoing, opposite, or incoming edge, in that order.
Only the first and last choices contribute an edge incident to the root. -/
def selectedIncident {N : ℕ} (t : Fin N × Fin N) (trial : Option (Fin 3)) :
    Option (Fin N ⊕ Fin N) :=
  if trial = some 0 then some (.inl t.1)
  else if trial = some 2 then some (.inr t.2)
  else none

noncomputable def incidentSelectionCount {N : ℕ} (G : FinDiGraph N) (v : Fin N)
    (trial : Fin N × Fin N → Option (Fin 3)) (edge : Fin N ⊕ Fin N) : ℕ :=
  ((incidentTriangles G v).filter fun t => selectedIncident t (trial t) = some edge).card

theorem graph_incident_selection_multiplicity {N Δ : ℕ} (G : FinDiGraph N) (v : Fin N)
    (degree : d_tot G v ≤ Δ) (trial : Fin N × Fin N → Option (Fin 3))
    (edge : Fin N ⊕ Fin N) : incidentSelectionCount G v trial edge ≤ Δ - 1 := by
  classical
  obtain ⟨outBound, inBound⟩ := QBD.Ch05.incident_triangle_neighbor_bounds G v degree
  let fiber := (incidentTriangles G v).filter fun t => selectedIncident t (trial t) = some edge
  change fiber.card ≤ _
  have props (t : Fin N × Fin N) (mem : t ∈ fiber) :
      G (v, t.1) = true ∧ G (t.2, v) = true ∧ selectedIncident t (trial t) = some edge := by
    have h := Finset.mem_filter.mp mem
    have tri := (Finset.mem_filter.mp h.1).2
    exact ⟨tri.1.2.2.2.1, tri.2, h.2⟩
  cases edge with
  | inl a =>
    have eq (t : Fin N × Fin N) (mem : t ∈ fiber) : t.1 = a := by
      have h := (props t mem).2.2
      unfold selectedIncident at h
      split at h
      · simpa using h
      · split at h <;> cases h
    by_cases empty : fiber.Nonempty
    · obtain ⟨t, mem⟩ := empty
      have old : G (v, a) = true := eq t mem ▸ (props t mem).1
      have card : fiber.card ≤ (inNeighbors G v).toFinset.card :=
        Finset.card_le_card_of_injOn Prod.snd
          (fun u um => by simp [inNeighbors, (props u um).2.1])
          (fun x xm y ym h => Prod.ext ((eq x xm).trans (eq y ym).symm) h)
      exact card.trans ((List.toFinset_card_le _).trans (outBound a old))
    · simp [Finset.not_nonempty_iff_eq_empty.mp empty]
  | inr b =>
    have eq (t : Fin N × Fin N) (mem : t ∈ fiber) : t.2 = b := by
      have h := (props t mem).2.2
      unfold selectedIncident at h
      split at h
      · cases h
      · split at h
        · simpa using h
        · cases h
    by_cases empty : fiber.Nonempty
    · obtain ⟨t, mem⟩ := empty
      have old : G (b, v) = true := eq t mem ▸ (props t mem).2.1
      have card : fiber.card ≤ (outNeighbors G v).toFinset.card :=
        Finset.card_le_card_of_injOn Prod.fst
          (fun u um => by simp [outNeighbors, (props u um).1])
          (fun x xm y ym h => Prod.ext h ((eq x xm).trans (eq y ym).symm))
      exact card.trans ((List.toFinset_card_le _).trans (inBound b old))
    · simp [Finset.not_nonempty_iff_eq_empty.mp empty]

/-- Expected distinct incident deletions with the multiplicity derived from the
old graph. The marginal hypotheses give the lower probability of each of the
two incident-edge outcomes of every triangle trial. -/
theorem graph_expected_distinct_incident_deletion_bound {N Δ : ℕ} {Ω : Type*} [Fintype Ω]
    (G : FinDiGraph N) (v : Fin N) (degree : d_tot G v ≤ Δ) (degreeBound : 2 ≤ Δ)
    (law : FiniteLaw Ω) (trial : Ω → Fin N × Fin N → Option (Fin 3)) (qMin : ℝ)
    (marginal : ∀ t ∈ incidentTriangles G v, ∀ i : Fin 3, i = 0 ∨ i = 2 →
      qMin / 3 ≤ ∑ ω, if trial ω t = some i then law.weight ω else 0) :
    2 * qMin * ((incidentTriangles G v).card : ℝ) / (3 * ((Δ : ℝ) - 1)) ≤
      ∑ ω, law.weight ω *
        (Finset.univ.filter fun edge => 0 < incidentSelectionCount G v (trial ω) edge).card := by
  classical
  let count (ω : Ω) := incidentSelectionCount G v (trial ω)
  let deleted (ω : Ω) := Finset.univ.filter fun edge => 0 < count ω edge
  have sumCounts (ω : Ω) :
      (((deleted ω).toList.map (count ω)).sum : ℝ) =
        ∑ t ∈ incidentTriangles G v,
          ((if trial ω t = some 0 then 1 else 0) + (if trial ω t = some 2 then 1 else 0) : ℝ) := by
    have getAll : ∑ e ∈ deleted ω, (count ω e : ℝ) = ∑ e, (count ω e : ℝ) := by
      rw [Finset.sum_filter]
      apply Finset.sum_congr rfl
      intro e _
      split
      · rfl
      · have h : count ω e = 0 := by omega
        simp [h]
    rw [Nat.cast_list_sum, List.map_map]
    change ((deleted ω).toList.map fun e => (count ω e : ℝ)).sum = _
    rw [Finset.sum_map_toList, getAll]
    simp only [count, incidentSelectionCount, Finset.card_filter, Nat.cast_sum,
      Nat.cast_ite, Nat.cast_one, Nat.cast_zero]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro t _
    by_cases h0 : trial ω t = some 0
    · have h2 : trial ω t ≠ some 2 := by rw [h0]; decide
      simp [selectedIncident, h0]
    · by_cases h2 : trial ω t = some 2
      · simp [selectedIncident, h2]
      · simp [selectedIncident, h0, h2]
  have rate :
      2 * qMin * ((incidentTriangles G v).card : ℝ) / 3 ≤
        ∑ ω, law.weight ω * (((deleted ω).toList.map (count ω)).sum : ℝ) := by
    simp_rw [sumCounts, Finset.mul_sum]
    rw [Finset.sum_comm]
    calc
      _ = ∑ _t ∈ incidentTriangles G v, (qMin / 3 + qMin / 3) := by simp [nsmul_eq_mul]; ring
      _ ≤ _ := by
        apply Finset.sum_le_sum
        intro t ht
        simp_rw [mul_add, Finset.sum_add_distrib, mul_ite, mul_one, mul_zero]
        exact add_le_add (marginal t ht 0 (Or.inl rfl)) (marginal t ht 2 (Or.inr rfl))
  simpa only [Finset.length_toList] using expected_distinct_incident_deletion_bound law
    (fun ω => (deleted ω).toList) count Δ (incidentTriangles G v).card degreeBound qMin
    (fun ω e _ => graph_incident_selection_multiplicity G v degree (trial ω) e) rate

end QBDMathlib.Ch05

#print axioms QBDMathlib.Ch05.expected_distinct_incident_deletion_bound
#print axioms QBDMathlib.Ch05.graph_incident_selection_multiplicity
#print axioms QBDMathlib.Ch05.graph_expected_distinct_incident_deletion_bound
