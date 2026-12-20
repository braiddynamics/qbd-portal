module

public import QBDMathlib.Ch05.L5_1_3_CorrelationDecay
public import QBD.Ch05.L5_5_4_DistinctIncidentDeletionBound

@[expose] public section

open QBD
open scoped BigOperators

namespace QBDMathlib.Ch05

/-- Given the fixed-support cycle count and per-cycle probability estimates,
sum the expected contributions over lengths at least the cutoff. -/
theorem long_cycle_tail (expectedAtLength : ℕ → ℝ) (vertices D p : ℝ) (cutoff : ℕ)
    (positive : 0 < D * p) (subcritical : D * p < 1)
    (summable : Summable expectedAtLength)
    (perLength : ∀ n, expectedAtLength n ≤ vertices * D ^ (cutoff + n) * p ^ (cutoff + n)) :
    (∑' n, expectedAtLength n) ≤ vertices * (D * p) ^ cutoff / (1 - D * p) := by
  apply geometric_envelope expectedAtLength _ vertices (D * p) cutoff positive.le subcritical
    summable le_rfl
  intro n
  simpa only [mul_pow, ← mul_assoc] using perLength n

/-- Lists of successive vertices of a directed walk, with the root omitted. -/
def rootedDirectedWalks {N : ℕ} (G : FinDiGraph N) : ℕ → Fin N → List (List (Fin N))
  | 0, _ => [[]]
  | k + 1, root =>
      (outNeighbors G root).flatMap fun next => (rootedDirectedWalks G k next).map (next :: ·)

theorem rooted_directed_walk_count {N D : ℕ} (G : FinDiGraph N)
    (degree : ∀ v, d_out G v ≤ D) (k : ℕ) (root : Fin N) :
    (rootedDirectedWalks G k root).length ≤ D ^ k := by
  induction k generalizing root with
  | zero => simp [rootedDirectedWalks]
  | succ k ih =>
    simp only [rootedDirectedWalks, List.length_flatMap, List.length_map]
    have h := QBD.Ch05.distinct_incident_deletion_bound (outNeighbors G root)
      (fun v => (rootedDirectedWalks G k v).length) (D ^ k) (fun v _ => ih v)
    exact h.trans (by
      rw [pow_succ]
      exact Nat.mul_le_mul_left _ (degree root))

/-- A rooted simple cycle closes at its root and has no repetitions before
the closing edge. Cyclic rotations may be counted separately. -/
def rootedSimpleCycles {N : ℕ} (G : FinDiGraph N) (length : ℕ) (root : Fin N) :
    List (List (Fin N)) :=
  (rootedDirectedWalks G length root).filter fun walk =>
    decide (walk.getLast? = some root ∧ (root :: walk.dropLast).Nodup ∧ 0 < length)

theorem rooted_simple_cycle_count {N D : ℕ} (G : FinDiGraph N)
    (degree : ∀ v, d_out G v ≤ D) (k : ℕ) :
    ((List.finRange N).flatMap (rootedSimpleCycles G k)).length ≤ N * D ^ k := by
  rw [List.length_flatMap]
  have h := QBD.Ch05.distinct_incident_deletion_bound (List.finRange N)
    (fun v => (rootedSimpleCycles G k v).length) (D ^ k)
    (fun v _ => (List.length_filter_le _ _).trans (rooted_directed_walk_count G degree k v))
  simpa [Nat.mul_comm] using h

/-- Bound the expected number of surviving rooted simple cycles in the fixed
support directly from its outdegree and the individual cycle probabilities. -/
theorem graph_long_cycle_tail {N D : ℕ} (G : FinDiGraph N)
    (degree : ∀ v, d_out G v ≤ D) (p : ℝ) (pNonneg : 0 ≤ p)
    (subcritical : (D : ℝ) * p < 1) (cutoff : ℕ)
    (present : ℕ → Fin N → List (Fin N) → ℝ)
    (probability : ∀ k v w, w ∈ rootedSimpleCycles G k v → 0 ≤ present k v w ∧ present k v w ≤ p ^ k) :
    (∑' n : ℕ, ∑ v : Fin N, ((rootedSimpleCycles G (cutoff + n) v).map
      (present (cutoff + n) v)).sum) ≤
      (N : ℝ) * ((D : ℝ) * p) ^ cutoff / (1 - (D : ℝ) * p) := by
  let term (n : ℕ) := ∑ v : Fin N, ((rootedSimpleCycles G (cutoff + n) v).map
    (present (cutoff + n) v)).sum
  have listBound (k : ℕ) (v : Fin N) (l : List (List (Fin N)))
      (mem : ∀ w ∈ l, w ∈ rootedSimpleCycles G k v) :
      0 ≤ (l.map (present k v)).sum ∧
        (l.map (present k v)).sum ≤ (l.length : ℝ) * p ^ k := by
    induction l with
    | nil => simp
    | cons w l ih =>
      have head := probability k v w (mem w (by simp))
      have tail := ih (fun z hz => mem z (by simp [hz]))
      simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.cast_add, Nat.cast_one, add_mul, one_mul]
      exact ⟨add_nonneg head.1 tail.1, by linarith [head.2, tail.2]⟩
  have termNonneg (n : ℕ) : 0 ≤ term n :=
    Finset.sum_nonneg fun v _ => (listBound _ v _ (fun _ h => h)).1
  have bound (n : ℕ) : term n ≤ (N : ℝ) * ((D : ℝ) * p) ^ (cutoff + n) := by
    calc
      term n ≤ ∑ _v : Fin N, (D : ℝ) ^ (cutoff + n) * p ^ (cutoff + n) := by
        apply Finset.sum_le_sum
        intro v _
        exact (listBound _ v _ (fun _ h => h)).2.trans
          (mul_le_mul_of_nonneg_right (by
            have h : (rootedSimpleCycles G (cutoff + n) v).length ≤ D ^ (cutoff + n) :=
              (List.length_filter_le _ _).trans (rooted_directed_walk_count G degree (cutoff + n) v)
            exact_mod_cast h) (pow_nonneg pNonneg _))
      _ = _ := by simp [mul_pow, nsmul_eq_mul]
  apply geometric_envelope term _ (N : ℝ) ((D : ℝ) * p) cutoff
    (mul_nonneg (by positivity) pNonneg) subcritical _ le_rfl bound
  apply Summable.of_nonneg_of_le termNonneg bound
  simp_rw [pow_add, ← mul_assoc]
  exact (summable_geometric_of_lt_one (mul_nonneg (by positivity) pNonneg) subcritical).mul_left _

end QBDMathlib.Ch05

#print axioms QBDMathlib.Ch05.long_cycle_tail
#print axioms QBDMathlib.Ch05.rooted_directed_walk_count
#print axioms QBDMathlib.Ch05.rooted_simple_cycle_count
#print axioms QBDMathlib.Ch05.graph_long_cycle_tail
