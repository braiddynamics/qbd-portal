import QBD.Ch01.Defs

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

-- The ambient vertex set in its canonical order, including isolated vertices.
def ambientVertices {N : Nat} (_G : FinDiGraph N) : List (Fin N) := List.finRange N

-- All snapshots of a run, including the input and final snapshots.
def vacuumTrace {N : Nat} (G : FinDiGraph N) : List (VacuumTask N) → List (FinDiGraph N)
  | [] => [G]
  | task :: rest => G :: vacuumTrace (task.result G) rest

-- Every task in a sequence is checked against its own input snapshot.
def LegalVacuumSequence {N : Nat} (G : FinDiGraph N) : List (VacuumTask N) → Prop
  | [] => True
  | task :: rest => task.Legal G ∧ LegalVacuumSequence (task.result G) rest

-- Positive total degree is exactly edge incidence.
/-- A vertex is active precisely when it is the source or target of some present directed edge. -/
theorem active_vertex_iff_incident {N : Nat} (G : FinDiGraph N) (x : Fin N) :
    V_act G x ↔ ∃ y, G (y, x) = true ∨ G (x, y) = true := by
  have incoming : 0 < d_in G x ↔ ∃ y, G (y, x) = true := by
    simp only [d_in, inNeighbors, ← List.countP_eq_length_filter,
      List.countP_pos_iff, List.mem_finRange, true_and]
  have outgoing : 0 < d_out G x ↔ ∃ y, G (x, y) = true := by
    simp only [d_out, outNeighbors, ← List.countP_eq_length_filter,
      List.countP_pos_iff, List.mem_finRange, true_and]
  constructor
  · intro active
    have positive : 0 < d_in G x ∨ 0 < d_out G x := by
      change 0 < d_in G x + d_out G x at active
      omega
    rcases positive with input | output
    · obtain ⟨y, edge⟩ := incoming.1 input
      exact ⟨y, Or.inl edge⟩
    · obtain ⟨y, edge⟩ := outgoing.1 output
      exact ⟨y, Or.inr edge⟩
  · rintro ⟨y, edge | edge⟩
    · have positive := incoming.2 ⟨y, edge⟩
      change 0 < d_in G x + d_out G x
      omega
    · have positive := outgoing.2 ⟨y, edge⟩
      change 0 < d_in G x + d_out G x
      omega

-- A one-coordinate update replaces exactly one contribution to a duplicate-free count.
/-- The updated count plus the old bit equals the old count plus the new bit when the key
    occurs. With the key absent, the old and new contributions are both zero. -/
private theorem countP_updateAt {α : Type} [DecidableEq α] (f : α → Bool) (key : α) (value : Bool)
    (xs : List α) (distinct : xs.Nodup) :
    xs.countP (updateAt f key value) + (if key ∈ xs then (f key).toNat else 0) =
      xs.countP f + (if key ∈ xs then value.toNat else 0) := by
  induction xs with
  | nil => simp
  | cons x tail ih =>
    obtain ⟨fresh, rest⟩ := List.nodup_cons.1 distinct
    by_cases here : x = key
    · subst x
      have unchanged : tail.countP (updateAt f key value) = tail.countP f := by
        apply List.countP_congr
        intro y member
        have different : y ≠ key := fun equal => fresh (equal ▸ member)
        simp [updateAt, different]
      rw [List.countP_cons, List.countP_cons, unchanged]
      simp only [List.mem_cons, true_or]
      cases f key <;> cases value <;> simp [updateAt, Bool.toNat, Nat.add_comm, Nat.add_left_comm]
    · have unchanged : updateAt f key value x = f x := by simp [updateAt, here]
      rw [List.countP_cons, List.countP_cons, unchanged]
      simp only [List.mem_cons, Ne.symm here, false_or]
      have counts := ih rest
      omega

-- Outgoing degree changes only in the row of the edited edge's source.
/-- Apply the one-coordinate count identity to the source row. All other rows are unchanged. -/
private theorem out_degree_update {N : Nat} (G : FinDiGraph N) (u v x : Fin N) (value : Bool) :
    d_out (updateAt G (u, v) value) x + (if x = u then (G (u, v)).toNat else 0) =
      d_out G x + (if x = u then value.toNat else 0) := by
  by_cases source : x = u
  · subst x
    have counts := countP_updateAt (fun y => G (u, y)) v value (List.finRange N) (List.nodup_finRange N)
    unfold updateAt at counts
    simpa [d_out, outNeighbors, ← List.countP_eq_length_filter, updateAt] using counts
  · simp [d_out, outNeighbors, updateAt, source]

-- Incoming degree changes only in the column of the edited edge's target.
/-- Apply the one-coordinate count identity to the target column. All other columns are unchanged. -/
private theorem in_degree_update {N : Nat} (G : FinDiGraph N) (u v x : Fin N) (value : Bool) :
    d_in (updateAt G (u, v) value) x + (if x = v then (G (u, v)).toNat else 0) =
      d_in G x + (if x = v then value.toNat else 0) := by
  by_cases target : x = v
  · subst x
    have counts := countP_updateAt (fun y => G (y, v)) u value (List.finRange N) (List.nodup_finRange N)
    unfold updateAt at counts
    simpa [d_in, inNeighbors, ← List.countP_eq_length_filter, updateAt] using counts
  · simp [d_in, inNeighbors, updateAt, target]

-- The outgoing degree change from inserting an absent pair.
/-- Only the source gains an outgoing edge. -/
theorem add_out_degree {N : Nat} (G : FinDiGraph N) (u v x : Fin N) (absent : G (u, v) = false) :
    d_out (addAdjacency u v G) x = d_out G x + (if x = u then 1 else 0) := by
  simpa [addAdjacency, absent, Bool.toNat] using out_degree_update G u v x true

-- The incoming degree change from inserting an absent pair.
/-- Only the target gains an incoming edge. -/
theorem add_in_degree {N : Nat} (G : FinDiGraph N) (u v x : Fin N) (absent : G (u, v) = false) :
    d_in (addAdjacency u v G) x = d_in G x + (if x = v then 1 else 0) := by
  simpa [addAdjacency, absent, Bool.toNat] using in_degree_update G u v x true

-- The total incidence change from inserting an absent pair.
/-- Sum the outgoing and incoming changes to add one contribution at each endpoint. -/
theorem add_total_degree {N : Nat} (G : FinDiGraph N) (u v x : Fin N) (absent : G (u, v) = false) :
    d_tot (addAdjacency u v G) x = d_tot G x + (if x = u then 1 else 0) + (if x = v then 1 else 0) := by
  unfold d_tot
  rw [add_out_degree G u v x absent, add_in_degree G u v x absent]
  ac_rfl

-- Addition activates both endpoints and retains all previously active vertices.
/-- The degree increments make each endpoint active and leave all other degrees unchanged. -/
theorem add_active_vertices {N : Nat} (G : FinDiGraph N) (u v x : Fin N) (absent : G (u, v) = false) :
    V_act (addAdjacency u v G) x ↔ V_act G x ∨ x = u ∨ x = v := by
  unfold V_act
  rw [add_total_degree G u v x absent]
  by_cases source : x = u <;> by_cases target : x = v <;> simp [source, target] <;> omega

-- The outgoing degree change from deleting a present pair.
/-- The source loses one outgoing incidence. The additive form avoids truncated subtraction. -/
theorem del_out_degree {N : Nat} (G : FinDiGraph N) (u v x : Fin N) (present : G (u, v) = true) :
    d_out (delAdjacency u v G) x + (if x = u then 1 else 0) = d_out G x := by
  simpa [delAdjacency, present, Bool.toNat] using out_degree_update G u v x false

-- The incoming degree change from deleting a present pair.
/-- The target loses one incoming incidence. The additive form records the exact loss. -/
theorem del_in_degree {N : Nat} (G : FinDiGraph N) (u v x : Fin N) (present : G (u, v) = true) :
    d_in (delAdjacency u v G) x + (if x = v then 1 else 0) = d_in G x := by
  simpa [delAdjacency, present, Bool.toNat] using in_degree_update G u v x false

-- The total incidence change from deleting a present pair.
/-- Add the incoming and outgoing losses to the new degree to recover the old degree. -/
theorem del_total_degree {N : Nat} (G : FinDiGraph N) (u v x : Fin N) (present : G (u, v) = true) :
    d_tot (delAdjacency u v G) x + (if x = u then 1 else 0) + (if x = v then 1 else 0) = d_tot G x := by
  have output := del_out_degree G u v x present
  have input := del_in_degree G u v x present
  unfold d_tot
  omega

-- Deletion removes an endpoint from the active set exactly at old degree one.
/-- Distinct endpoints lose one incidence each, and every other total degree is unchanged. -/
theorem del_active_vertices {N : Nat} (G : FinDiGraph N) (u v x : Fin N)
    (distinct : u ≠ v) (present : G (u, v) = true) :
    V_act (delAdjacency u v G) x ↔ V_act G x ∧ ¬ ((x = u ∨ x = v) ∧ d_tot G x = 1) := by
  have oneLoss {old new : Nat} (loss : new + 1 = old) : 0 < new ↔ 0 < old ∧ old ≠ 1 := by
    constructor
    · intro positive
      exact ⟨by omega, fun one => by omega⟩
    · intro ⟨_, notOne⟩
      exact Nat.pos_of_ne_zero (fun zero => notOne (by omega))
  have balance := del_total_degree G u v x present
  unfold V_act
  by_cases source : x = u
  · have target : x ≠ v := fun equal => distinct (source.symm.trans equal)
    rw [ite_eq_left source, ite_eq_right target, Nat.add_zero] at balance
    simp only [show x = u ∨ x = v from Or.inl source, true_and]
    exact oneLoss balance
  · by_cases target : x = v
    · rw [ite_eq_right source, ite_eq_left target, Nat.add_zero] at balance
      simp only [show x = u ∨ x = v from Or.inr target, true_and]
      exact oneLoss balance
    · simp only [ite_eq_right source, ite_eq_right target, Nat.add_zero] at balance
      simp [source, target, balance]

-- Legal primitive tasks preserve irreflexivity and asymmetry.
/-- The diagonal is untouched. Insertion checks the reverse edge, and deletion only removes an edge. -/
theorem vacuum_task_preserves_causality {N : Nat} (G : FinDiGraph N) (task : VacuumTask N)
    (causal : CausalAdjacency G) (legal : task.Legal G) : CausalAdjacency (task.result G) := by
  have diagonalUnchanged (u v x : Fin N) (different : u ≠ v) (value : Bool) :
      updateAt G (u, v) value (x, x) = false := by
    have other : (x, x) ≠ (u, v) := by
      intro equal
      obtain ⟨source, target⟩ := Prod.mk.injEq .. |>.mp equal
      exact different (source.symm.trans target)
    simp [updateAt, other, causal.1 x]
  cases task with
  | add u v =>
    obtain ⟨different, _, reverseAbsent⟩ := legal
    refine ⟨fun x => diagonalUnchanged u v x different true, ?_⟩
    intro x y present
    change updateAt G (u, v) true (x, y) = true at present
    change updateAt G (u, v) true (y, x) = false
    by_cases edited : (x, y) = (u, v)
    · obtain ⟨rfl, rfl⟩ := Prod.mk.injEq .. |>.mp edited
      simp [updateAt, Ne.symm different, reverseAbsent]
    · have wasPresent : G (x, y) = true := by simpa [updateAt, edited] using present
      have reverseUnedited : (y, x) ≠ (u, v) := by
        intro equal
        obtain ⟨rfl, rfl⟩ := Prod.mk.injEq .. |>.mp equal
        rw [reverseAbsent] at wasPresent
        contradiction
      simp [updateAt, reverseUnedited, causal.2 x y wasPresent]
  | del u v =>
    obtain ⟨different, _⟩ := legal
    refine ⟨fun x => diagonalUnchanged u v x different false, ?_⟩
    intro x y present
    change updateAt G (u, v) false (x, y) = true at present
    change updateAt G (u, v) false (y, x) = false
    have wasPresent : G (x, y) = true := by
      unfold updateAt at present
      split at present
      · contradiction
      · exact present
    unfold updateAt
    split
    · rfl
    · exact causal.2 x y wasPresent

-- Ambient vertices and incidence throughout any finite primitive sequence.
/-- Every snapshot stays on the same `Fin N`. Its ambient enumeration is unchanged,
    and its active vertices are precisely the endpoints of its present edges. -/
theorem ambient_vertex_set_invariant {N : Nat} (G : FinDiGraph N) (tasks : List (VacuumTask N)) :
    ∀ S ∈ vacuumTrace G tasks,
      ambientVertices S = ambientVertices G ∧ (ambientVertices S).length = N ∧
      (∀ x, V_act S x ↔ ∃ y, S (y, x) = true ∨ S (x, y) = true) := by
  intro S _
  exact ⟨rfl, List.length_finRange, active_vertex_iff_incident S⟩

-- Causal adjacency holds at every step of a finite legal sequence.
/-- Induction checks each legal edit against its input and propagates the causal adjacency conditions. -/
theorem vacuum_trace_preserves_causality {N : Nat} (G : FinDiGraph N) (tasks : List (VacuumTask N))
    (causal : CausalAdjacency G) (legal : LegalVacuumSequence G tasks) :
    ∀ S ∈ vacuumTrace G tasks, CausalAdjacency S := by
  induction tasks generalizing G with
  | nil =>
    intro S member
    have same : S = G := by simpa [vacuumTrace] using member
    exact same.symm ▸ causal
  | cons task rest ih =>
    intro S member
    rcases List.mem_cons.1 member with same | later
    · exact same.symm ▸ causal
    · exact ih (task.result G) (vacuum_task_preserves_causality G task causal legal.1) legal.2 S later

end QBD.Ch01

#print axioms QBD.Ch01.graph_trial_exponent_bound
#print axioms QBD.Ch01.candidate_chords_spec
#print axioms QBD.Ch01.canonical_triangles_spec
#print axioms QBD.Ch01.ambient_vertex_set_invariant
#print axioms QBD.Ch01.vacuum_trace_preserves_causality
