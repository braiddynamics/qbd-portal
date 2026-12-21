module

public import QBD.Ch01.Defs

@[expose] public section

namespace QBD.Ch01

-- Ordered endpoint pairs of simple two-paths through a given middle vertex.
def simpleTwoPathsThrough {N : Nat} (G : FinDiGraph N) (w : Fin N) : List (Fin N × Fin N) :=
  ((inNeighbors G w).flatMap (fun v => (outNeighbors G w).map (fun u => (v, u)))).filter
    (fun (v, u) => decide (v ≠ w ∧ w ≠ u ∧ v ≠ u))

-- Count simple directed two-paths by their unique middle vertex.
def simpleTwoPathCount {N : Nat} (G : FinDiGraph N) : Nat :=
  finSum (fun w => (simpleTwoPathsThrough G w).length)

-- Project every simple two-path to its ordered return chord and deduplicate the result.
def candidateChords {N : Nat} (G : FinDiGraph N) : List (Fin N × Fin N) :=
  ((List.finRange N).flatMap (fun w => (simpleTwoPathsThrough G w).map Prod.swap)).eraseDups

-- Count the distinct ordered return chords supported by the graph's simple two-paths.
def candidateChordCount {N : Nat} (G : FinDiGraph N) : Nat := (candidateChords G).length

-- Keep exactly the simple two-paths that start at the least vertex and close into a directed cycle.
def canonicalTrianglesThrough {N : Nat} (G : FinDiGraph N) (w : Fin N) : List (Fin N × Fin N) :=
  (simpleTwoPathsThrough G w).filter (fun (v, u) => decide (v < w ∧ v < u) && G (u, v))

-- Count each directed triangle by the middle vertex of its least-start rotation.
def directedTriangleCount {N : Nat} (G : FinDiGraph N) : Nat :=
  finSum (fun w => (canonicalTrianglesThrough G w).length)

-- Pointwise bounds survive summation over a finite list.
/-- Adding the pointwise inequality at each list element bounds the sum. -/
private theorem sum_map_le {α : Type} {f g : α → Nat} (bound : ∀ x, f x ≤ g x) (xs : List α) :
    (xs.map f).sum ≤ (xs.map g).sum := by
  induction xs with
  | nil => exact Nat.le_refl _
  | cons x xs ih => exact Nat.add_le_add (bound x) ih

-- Summing a constant once per list element multiplies it by the length.
/-- Induction adds one copy of the constant for each element. -/
private theorem sum_map_const {α : Type} (xs : List α) (c : Nat) :
    (xs.map (fun _ => c)).sum = xs.length * c := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.succ_mul, Nat.add_comm]

-- The endpoint list contains exactly the simple two-paths through its middle vertex.
/-- Membership requires the two directed edges and all three pairwise distinctness conditions. -/
theorem simple_two_path_membership {N : Nat} (G : FinDiGraph N) (v w u : Fin N) :
    (v, u) ∈ simpleTwoPathsThrough G w ↔
      G (v, w) = true ∧ G (w, u) = true ∧ v ≠ w ∧ w ≠ u ∧ v ≠ u := by
  simp only [simpleTwoPathsThrough, List.mem_filter, List.mem_flatMap, List.mem_map,
    inNeighbors, outNeighbors, List.mem_finRange, true_and, Prod.mk.injEq, decide_eq_true_eq]
  constructor
  · rintro ⟨⟨source, incoming, target, outgoing, rfl, rfl⟩, distinct⟩
    exact ⟨incoming, outgoing, distinct⟩
  · rintro ⟨incoming, outgoing, distinct⟩
    exact ⟨⟨v, incoming, u, outgoing, rfl, rfl⟩, distinct⟩

-- Pairing distinct entries from two lists enumerates each ordered pair once.
/-- Each row is duplicate-free by distinct right entries, and different rows have different left entries. -/
private theorem paired_neighbors_nodup {α : Type} {xs ys : List α}
    (left : xs.Nodup) (right : ys.Nodup) :
    (xs.flatMap (fun x => ys.map (fun y => (x, y)))).Nodup := by
  induction xs with
  | nil => exact List.nodup_nil
  | cons x xs ih =>
    obtain ⟨fresh, rest⟩ := List.nodup_cons.1 left
    rw [List.flatMap_cons, List.nodup_append]
    refine ⟨?_, ih rest, ?_⟩
    · exact List.Pairwise.map (fun y => (x, y)) (fun _ _ different eq => different (congrArg Prod.snd eq)) right
    · intro first inRow second inRest equal
      subst second
      obtain ⟨y, _, firstPair⟩ := List.mem_map.1 inRow
      obtain ⟨z, inOtherRow, inOtherMap⟩ := List.mem_flatMap.1 inRest
      obtain ⟨q, _, otherPair⟩ := List.mem_map.1 inOtherMap
      have same : x = z := congrArg Prod.fst (firstPair.trans otherPair.symm)
      exact fresh (same.symm ▸ inOtherRow)

-- Each simple two-path is counted once in its middle-vertex list.
/-- Filtering the duplicate-free list of incoming and outgoing neighbor pairs preserves distinctness. -/
theorem simple_two_path_nodup {N : Nat} (G : FinDiGraph N) (w : Fin N) :
    (simpleTwoPathsThrough G w).Nodup := by
  unfold simpleTwoPathsThrough
  exact (paired_neighbors_nodup ((List.nodup_finRange N).filter _) ((List.nodup_finRange N).filter _)).filter _

-- Deduplication preserves distinct entries and never increases length.
/-- Retain the head and remove all its copies from the tail before continuing. -/
private theorem eraseDups_distinct_and_shorter {α : Type} [BEq α] [LawfulBEq α] (xs : List α) :
    xs.eraseDups.Nodup ∧ xs.eraseDups.length ≤ xs.length := by
  induction size : xs.length using Nat.strongRecOn generalizing xs with
  | ind n ih =>
    rw [← size]
    cases xs with
    | nil => exact ⟨List.nodup_nil, Nat.le_refl _⟩
    | cons x tail =>
      let remaining := tail.filter (fun y => !y == x)
      have lengthBound : remaining.length ≤ tail.length := List.length_filter_le _ _
      have decreases : remaining.length < n := size ▸ Nat.lt_succ_of_le lengthBound
      obtain ⟨distinct, shorter⟩ := ih remaining.length decreases remaining rfl
      rw [List.eraseDups_cons, List.nodup_cons]
      refine ⟨⟨?_, distinct⟩, Nat.succ_le_succ (Nat.le_trans shorter lengthBound)⟩
      intro member
      have kept := (List.mem_filter.1 (List.mem_eraseDups.1 member)).2
      simp at kept

-- The candidate list contains every supported ordered return chord exactly once.
/-- Projection sends `(v, w, u)` to `(u, v)` and deduplication retains its membership. -/
theorem candidate_chords_spec {N : Nat} (G : FinDiGraph N) :
    (candidateChords G).Nodup ∧ ∀ u v, (u, v) ∈ candidateChords G ↔
      ∃ w, (v, u) ∈ simpleTwoPathsThrough G w := by
  refine ⟨(eraseDups_distinct_and_shorter _).1, ?_⟩
  intro u v
  simp only [candidateChords, List.mem_eraseDups, List.mem_flatMap, List.mem_finRange,
    true_and, List.mem_map]
  constructor
  · rintro ⟨w, ⟨v', u'⟩, path, equal⟩
    obtain ⟨rfl, rfl⟩ := Prod.mk.injEq .. |>.mp equal
    exact ⟨w, path⟩
  · rintro ⟨w, path⟩
    exact ⟨w, (v, u), path, rfl⟩

-- The number of distinct supported chords is bounded by the simple two-path count.
/-- The projection produces one list entry per path, and deduplication can only reduce its length. -/
theorem candidate_chord_count_le_two_paths {N : Nat} (G : FinDiGraph N) :
    candidateChordCount G ≤ simpleTwoPathCount G := by
  unfold candidateChordCount candidateChords simpleTwoPathCount finSum
  refine Nat.le_trans (eraseDups_distinct_and_shorter _).2 ?_
  rw [List.length_flatMap]
  simp only [List.length_map]
  exact Nat.le_refl _

-- The triangle list at a middle vertex contains exactly the canonical directed cycles through it.
/-- Closing the path supplies the third edge. The strictly least start selects one rotation
    per cycle, and each selected path occurs once in its middle-vertex list. -/
theorem canonical_triangles_spec {N : Nat} (G : FinDiGraph N) (w : Fin N) :
    (canonicalTrianglesThrough G w).Nodup ∧ ∀ v u, (v, u) ∈ canonicalTrianglesThrough G w ↔
      G (v, w) = true ∧ G (w, u) = true ∧ G (u, v) = true ∧ v < w ∧ v < u ∧ w ≠ u := by
  refine ⟨(simple_two_path_nodup G w).filter _, ?_⟩
  intro v u
  simp only [canonicalTrianglesThrough, List.mem_filter, simple_two_path_membership,
    Bool.and_eq_true, decide_eq_true_eq]
  constructor
  · rintro ⟨⟨first, second, _, middleNe, _⟩, ⟨least, closes⟩⟩
    exact ⟨first, second, closes, least.1, least.2, middleNe⟩
  · rintro ⟨first, second, closes, beforeMiddle, beforeLast, middleNe⟩
    exact ⟨⟨first, second, fun eq => (Nat.ne_of_lt beforeMiddle) (congrArg Fin.val eq),
      middleNe, fun eq => (Nat.ne_of_lt beforeLast) (congrArg Fin.val eq)⟩,
      ⟨⟨beforeMiddle, beforeLast⟩, closes⟩⟩

-- The number of canonical directed triangles is bounded by the simple two-path count.
/-- At each middle vertex, the triangle list is a filter of the simple two-path list. -/
theorem directed_triangle_count_le_two_paths {N : Nat} (G : FinDiGraph N) :
    directedTriangleCount G ≤ simpleTwoPathCount G :=
  sum_map_le (fun _ => List.length_filter_le _ _) _

-- Count the full neighbor-pair list for one middle vertex.
/-- Each incoming neighbor gives a row with exactly one pair per outgoing neighbor. -/
private theorem two_path_count_at_le_degree_product {N : Nat} (G : FinDiGraph N) (w : Fin N) :
    (simpleTwoPathsThrough G w).length ≤ d_in G w * d_out G w := by
  unfold simpleTwoPathsThrough
  refine Nat.le_trans (List.length_filter_le _ _) ?_
  rw [List.length_flatMap]
  simpa only [List.length_map, d_in, d_out, sum_map_const] using
    (Nat.le_refl ((inNeighbors G w).length * (outNeighbors G w).length))

-- Count simple two-paths by the degree product and the uniform degree bound.
/-- Each middle vertex contributes at most its incoming times outgoing degree, which is at most `Δ²`. -/
theorem two_path_count_bound {N : Nat} (G : FinDiGraph N) (Δ : Nat)
    (degreeBound : ∀ w, d_in G w ≤ Δ ∧ d_out G w ≤ Δ) :
    simpleTwoPathCount G ≤ finSum (fun w => d_in G w * d_out G w) ∧
      finSum (fun w => d_in G w * d_out G w) ≤ N * Δ ^ 2 := by
  refine ⟨sum_map_le (two_path_count_at_le_degree_product G) _, ?_⟩
  have pointwise (w : Fin N) : d_in G w * d_out G w ≤ Δ ^ 2 := by
    rw [Nat.pow_succ, Nat.pow_one]
    exact Nat.mul_le_mul (degreeBound w).1 (degreeBound w).2
  have total := sum_map_le pointwise (List.finRange N)
  simpa only [finSum, sum_map_const, List.length_finRange] using total

-- The snapshot exponent is bounded by three times the uniform path-count bound.
/-- At most one return chord and at most one triangle per supporting path yield `A + 2C ≤ 3NΔ²`. -/
theorem trial_exponent_bound {N : Nat} (G : FinDiGraph N) (Δ A C : Nat)
    (degreeBound : ∀ w, d_in G w ≤ Δ ∧ d_out G w ≤ Δ)
    (additions : A ≤ simpleTwoPathCount G) (deletions : C ≤ simpleTwoPathCount G) :
    A + 2 * C ≤ 3 * Δ ^ 2 * N := by
  obtain ⟨paths, products⟩ := two_path_count_bound G Δ degreeBound
  have count := Nat.le_trans paths products
  rw [Nat.mul_assoc, Nat.mul_comm (Δ ^ 2) N]
  omega

-- The concrete graph-derived trial exponent requires only the uniform degree bound.
/-- Distinct supported return chords and canonical directed triangles are both bounded by
    the same simple two-path count, so the snapshot exponent bound applies directly. -/
theorem graph_trial_exponent_bound {N : Nat} (G : FinDiGraph N) (Δ : Nat)
    (degreeBound : ∀ w, d_in G w ≤ Δ ∧ d_out G w ≤ Δ) :
    candidateChordCount G + 2 * directedTriangleCount G ≤ 3 * Δ ^ 2 * N :=
  trial_exponent_bound G Δ (candidateChordCount G) (directedTriangleCount G) degreeBound
    (candidate_chord_count_le_two_paths G) (directed_triangle_count_le_two_paths G)

-- Sum the quantities at ticks `0` through `T - 1`.
def tickSum (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | T + 1 => tickSum f T + f T

-- The product of all deletion-trial outcome counts.
def deletionOutcomeProduct {C : Nat} (d : Fin C → Nat) : Nat := (List.ofFn d).prod

-- Support of the list of realized trial outcomes in a frozen snapshot.
/-- Each deletion trial contributes at most `4 = 2 ^ 2` possible outcomes. The binary
    addition outcomes contribute a factor of `2 ^ A` to the Cartesian product size. -/
theorem support_product_bound (A : Nat) {C : Nat} (d : Fin C → Nat) (bound : ∀ j, d j ≤ 4) :
    2 ^ A * deletionOutcomeProduct d ≤ 2 ^ (A + 2 * C) := by
  have productBound : ∀ {n : Nat} (f : Fin n → Nat), (∀ j, f j ≤ 4) →
      deletionOutcomeProduct f ≤ 2 ^ (2 * n) := by
    intro n
    induction n with
    | zero => intro f _; simp [deletionOutcomeProduct]
    | succ n ih =>
      intro f bounded
      have rest := ih (fun j => f j.succ) (fun j => bounded j.succ)
      change (List.ofFn f).prod ≤ 2 ^ (2 * (n + 1))
      rw [List.ofFn_succ, List.prod_cons, Nat.mul_succ, Nat.pow_add, Nat.mul_comm (2 ^ (2 * n))]
      exact Nat.mul_le_mul (bounded 0) rest
  rw [Nat.pow_add]
  exact Nat.mul_le_mul_left _ (productBound d bound)

-- Linear vertex growth gives the time-dependent bound on the snapshot exponent.
/-- Substitute the bound `N ≤ a + b * t` into the snapshot counting inequality. -/
theorem trial_exponent_linear_growth {N : Nat} (G : FinDiGraph N) (Δ A C a b t : Nat)
    (degreeBound : ∀ w, d_in G w ≤ Δ ∧ d_out G w ≤ Δ)
    (additions : A ≤ simpleTwoPathCount G) (deletions : C ≤ simpleTwoPathCount G)
    (growth : N ≤ a + b * t) : A + 2 * C ≤ 3 * Δ ^ 2 * (a + b * t) :=
  Nat.le_trans (trial_exponent_bound G Δ A C degreeBound additions deletions)
    (Nat.mul_le_mul_left _ growth)

-- A pointwise comparison remains valid after summation over a horizon.
/-- The new tick at each induction step contributes its pointwise inequality. -/
private theorem tickSum_mono {f g : Nat → Nat} {T : Nat} (bound : ∀ t, t < T → f t ≤ g t) :
    tickSum f T ≤ tickSum g T := by
  induction T with
  | zero => exact Nat.le_refl _
  | succ T ih =>
    exact Nat.add_le_add (ih (fun t ht => bound t (Nat.lt_trans ht (Nat.lt_succ_self T))))
      (bound T (Nat.lt_succ_self T))

-- A constant factor can be taken out of a tick sum.
/-- Distributivity gives the factorization at every successor horizon. -/
private theorem tickSum_mul (c : Nat) (f : Nat → Nat) (T : Nat) :
    tickSum (fun t => c * f t) T = c * tickSum f T := by
  induction T with
  | zero => simp [tickSum]
  | succ T ih => simp only [tickSum, ih, Nat.mul_add]

-- Sum an affine bound by counting the constant term and summing the tick indices.
/-- Induction gives `a * T` for the constant term and `b` times the sum of tick indices. -/
private theorem tickSum_affine (a b T : Nat) :
    tickSum (fun t => a + b * t) T = a * T + b * tickSum id T := by
  induction T with
  | zero => simp [tickSum]
  | succ T ih =>
    simp only [tickSum, ih, id, Nat.mul_succ a T, Nat.mul_add]
    ac_rfl

-- Exact twice-triangular sum of the tick indices.
/-- Doubling the sum of tick indices below `T` gives the product `T * (T - 1)`. -/
theorem twice_tick_index_sum (T : Nat) : 2 * tickSum id T = T * (T - 1) := by
  induction T with
  | zero => rfl
  | succ T ih =>
    rw [tickSum, Nat.mul_add, ih]
    cases T with
    | zero => rfl
    | succ k =>
      simp only [id, Nat.succ_sub_one]
      rw [Nat.succ_mul (k + 1) (k + 1), Nat.mul_succ (k + 1) k]
      omega

-- Exact doubled horizon sum of the affine exponent bound.
/-- Factor out the degree coefficient and apply the twice-triangular identity to the linear term. -/
theorem twice_quadratic_horizon_sum (Δ a b T : Nat) :
    2 * tickSum (fun t => 3 * Δ ^ 2 * (a + b * t)) T =
      3 * Δ ^ 2 * (2 * a * T + b * T * (T - 1)) := by
  rw [tickSum_mul, tickSum_affine]
  calc
    _ = 3 * Δ ^ 2 * (2 * a * T + b * (2 * tickSum id T)) := by
      rw [Nat.mul_left_comm 2, Nat.mul_add]
      congr 1 <;> ac_rfl
    _ = _ := by rw [twice_tick_index_sum, Nat.mul_assoc b]

-- The sum of trial exponents is bounded by the quadratic horizon expression.
/-- Substitute the per-tick affine bounds and replace the index sum by its exact closed form.
    The numerator of the division by two is even by the doubled index-sum identity. -/
theorem trial_exponent_horizon_bound (A C : Nat → Nat) (Δ a b T : Nat)
    (pointwise : ∀ t, t < T → A t + 2 * C t ≤ 3 * Δ ^ 2 * (a + b * t)) :
    tickSum (fun t => A t + 2 * C t) T ≤
      3 * Δ ^ 2 * (a * T + b * T * (T - 1) / 2) := by
  refine Nat.le_trans (tickSum_mono pointwise) ?_
  rw [tickSum_mul, tickSum_affine, Nat.mul_assoc b, ← twice_tick_index_sum]
  have exactDivision : b * (2 * tickSum id T) / 2 = b * tickSum id T := by
    rw [Nat.mul_comm 2, ← Nat.mul_assoc, Nat.mul_div_cancel _ (by decide : 0 < 2)]
  rw [exactDivision]
  exact Nat.le_refl _

-- Apply the horizon bound to a family of snapshots with uniformly bounded degrees.
/-- The graph hypotheses at each tick give the pointwise trial bounds consumed by the horizon sum. -/
theorem substrate_horizon_bound (N A C : Nat → Nat) (G : (t : Nat) → FinDiGraph (N t)) (Δ a b T : Nat)
    (degreeBound : ∀ t, t < T → ∀ w, d_in (G t) w ≤ Δ ∧ d_out (G t) w ≤ Δ)
    (additions : ∀ t, t < T → A t ≤ simpleTwoPathCount (G t))
    (deletions : ∀ t, t < T → C t ≤ simpleTwoPathCount (G t))
    (growth : ∀ t, t < T → N t ≤ a + b * t) :
    tickSum (fun t => A t + 2 * C t) T ≤ 3 * Δ ^ 2 * (a * T + b * T * (T - 1) / 2) :=
  trial_exponent_horizon_bound A C Δ a b T (fun t ht =>
    trial_exponent_linear_growth (G t) Δ (A t) (C t) a b t
      (degreeBound t ht) (additions t ht) (deletions t ht) (growth t ht))

/-- The quadratic horizon bound with both trial counts derived from each input graph. -/
theorem graph_trial_exponent_horizon_bound (N : Nat → Nat) (G : (t : Nat) → FinDiGraph (N t))
    (Δ a b T : Nat) (degreeBound : ∀ t, t < T → ∀ w, d_in (G t) w ≤ Δ ∧ d_out (G t) w ≤ Δ)
    (growth : ∀ t, t < T → N t ≤ a + b * t) :
    tickSum (fun t => candidateChordCount (G t) + 2 * directedTriangleCount (G t)) T ≤
      3 * Δ ^ 2 * (a * T + b * T * (T - 1) / 2) :=
  trial_exponent_horizon_bound (fun t => candidateChordCount (G t))
    (fun t => directedTriangleCount (G t)) Δ a b T fun t within =>
      Nat.le_trans (graph_trial_exponent_bound (G t) Δ (degreeBound t within))
        (Nat.mul_le_mul_left _ (growth t within))

end QBD.Ch01

#print axioms QBD.Ch01.support_product_bound
#print axioms QBD.Ch01.substrate_horizon_bound
#print axioms QBD.Ch01.graph_trial_exponent_horizon_bound
