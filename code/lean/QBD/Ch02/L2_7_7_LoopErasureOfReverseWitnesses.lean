module

public import QBD.Ch02.Defs

@[expose] public section

namespace QBD.Ch02

variable {V : Type}

-- A reverse walk has the same endpoint, length, and terminal-height tests as the guard.
def IsReverseWalk (G : RelTimestampedGraph V) (L h : Nat) (v u : V) (path : List (Edge V)) : Prop :=
  2 ≤ path.length ∧ path.length ≤ L ∧ DirectedEdgePath G.edges v u path ∧
    IsEdgePathMonotone G.height path ∧ ∃ last, path.getLast? = some last ∧ G.height last < h

-- A simple witness passes the walk tests and visits each vertex only once.
def IsReversePath (G : RelTimestampedGraph V) (L h : Nat) (v u : V) (path : List (Edge V)) : Prop :=
  IsReverseWalk G L h v u path ∧ IsSimple v path

-- Equivalence of the pairwise and adjacent height tests.
/-- Natural-number transitivity extends each adjacent comparison to all later edges. -/
theorem edge_monotone_iff_adjacent (height : Edge V → Nat) (path : List (Edge V)) :
    IsEdgePathMonotone height path ↔ IsAdjacentHeightIncreasing height path := by
  induction path with
  | nil => simp [IsEdgePathMonotone, IsAdjacentHeightIncreasing]
  | cons e tail ih =>
    cases tail with
    | nil => simp [IsEdgePathMonotone, IsAdjacentHeightIncreasing]
    | cons next rest =>
      constructor
      · intro increasing
        obtain ⟨lower, increasingTail⟩ := List.pairwise_cons.mp increasing
        exact ⟨lower next (by simp), ih.mp increasingTail⟩
      · rintro ⟨lt, adjacentTail⟩
        have increasingTail := ih.mpr adjacentTail
        refine List.pairwise_cons.mpr ⟨?_, increasingTail⟩
        intro later member
        rcases List.mem_cons.mp member with rfl | laterInRest
        · exact lt
        · exact Nat.lt_trans lt ((List.pairwise_cons.mp increasingTail).1 later laterInRest)

-- A suffix can start at any visited vertex.
/-- Dropping the prefix to a visited vertex preserves the endpoint and simplicity of the suffix. -/
private theorem simple_suffix {E : Edge V → Prop} {a b v : V} {path : List (Edge V)}
    (directed : DirectedEdgePath E a b path) (simple : IsSimple a path)
    (visited : v ∈ a :: path.map Prod.snd) :
    ∃ suffix, List.Sublist suffix path ∧ DirectedEdgePath E v b suffix ∧ IsSimple v suffix := by
  induction path generalizing a with
  | nil =>
    have eq : v = a := by simpa using visited
    exact ⟨[], .slnil, eq.trans directed, by simp [IsSimple]⟩
  | cons e rest ih =>
    rcases List.mem_cons.mp visited with eq | later
    · subst v
      exact ⟨e :: rest, List.Sublist.refl _, directed, simple⟩
    · obtain ⟨_, _, tail⟩ := directed
      have tailSimple := (List.nodup_cons.mp simple).2
      obtain ⟨suffix, sub, connects, suffixSimple⟩ := ih tail tailSimple later
      exact ⟨suffix, sub.cons e, connects, suffixSimple⟩

-- Loop erasure as a subsequence of original edges.
/-- Erase loops in the tail first. If the initial vertex occurs in that tail, erase through
its next occurrence. Otherwise prepend the initial edge to the simple tail. -/
theorem erase_loops [DecidableEq V] {E : Edge V → Prop} {a b : V} {path : List (Edge V)}
    (directed : DirectedEdgePath E a b path) :
    ∃ simple, List.Sublist simple path ∧ DirectedEdgePath E a b simple ∧ IsSimple a simple := by
  induction path generalizing a with
  | nil => exact ⟨[], .slnil, directed, by simp [IsSimple]⟩
  | cons e rest ih =>
    obtain ⟨present, source, tail⟩ := directed
    obtain ⟨simple, sub, connects, noRepeat⟩ := ih tail
    by_cases repeated : a ∈ e.2 :: simple.map Prod.snd
    · obtain ⟨suffix, suffixSub, suffixPath, suffixSimple⟩ :=
        simple_suffix connects noRepeat repeated
      exact ⟨suffix, (suffixSub.trans sub).cons e, suffixPath, suffixSimple⟩
    · exact ⟨e :: simple, sub.cons_cons e, ⟨present, source, connects⟩,
        List.nodup_cons.mpr ⟨repeated, noRepeat⟩⟩

-- The absence of a direct bypass forces mediation.
/-- Distinct endpoints with no direct edge require at least two edges in any directed walk. -/
theorem path_length_at_least_two {E : Edge V → Prop} {v u : V} {path : List (Edge V)}
    (distinct : v ≠ u) (noBypass : ¬ E (v, u)) (directed : DirectedEdgePath E v u path) :
    2 ≤ path.length := by
  cases path with
  | nil => exact False.elim (distinct directed)
  | cons e rest =>
    cases rest with
    | nil =>
      obtain ⟨present, source, target⟩ := directed
      have eq : e = (v, u) := Prod.ext source target
      exact False.elim (noBypass (eq ▸ present))
    | cons => simp

-- The terminal height bounds every edge of an increasing walk.
/-- All members of an increasing edge list lie below any strict bound on its final height. -/
private theorem increasing_below_last {H : Edge V → Nat} {path : List (Edge V)}
    {last : Edge V} {h : Nat} (monotone : IsEdgePathMonotone H path)
    (endpoint : path.getLast? = some last) (below : H last < h) :
    ∀ e ∈ path, H e < h := by
  obtain ⟨pre, rfl⟩ := List.getLast?_eq_some_iff.mp endpoint
  intro e member
  rcases List.mem_append.mp member with inPre | inLast
  · have lt := (List.pairwise_append.mp monotone).2.2 e inPre last (by simp)
    exact Nat.lt_trans lt below
  · simpa using (show H e < h from (List.mem_singleton.mp inLast).symm ▸ below)

-- Exact loop-erasure equivalence at a common horizon.
/-- The simple witness is an edge subsequence, preserves the terminal height bound, and
still has at least two edges because the endpoints are distinct and the bypass is absent. -/
theorem loop_erasure_reverse_witness [DecidableEq V] (G : RelTimestampedGraph V)
    (v u : V) (distinct : v ≠ u) (noBypass : ¬ G.edges (v, u)) (L h : Nat) :
    (∃ path, IsReverseWalk G L h v u path) ↔ (∃ path, IsReversePath G L h v u path) := by
  constructor
  · rintro ⟨path, _, upper, directed, monotone, last, endpoint, below⟩
    obtain ⟨simple, sub, connects, noRepeat⟩ := erase_loops directed
    have lower := path_length_at_least_two distinct noBypass connects
    have nonempty : simple ≠ [] := List.length_pos_iff.mp (by omega)
    have lastBound := increasing_below_last monotone endpoint below
    refine ⟨simple, ⟨lower, Nat.le_trans sub.length_le upper, connects,
      List.Pairwise.sublist sub monotone, simple.getLast nonempty,
      List.getLast?_eq_some_getLast nonempty, ?_⟩, noRepeat⟩
    exact lastBound _ (sub.subset (List.getLast_mem nonempty))
  · rintro ⟨path, walk, _⟩
    exact ⟨path, walk⟩

-- The comparison of bounded misses used in the assembly proof.
/-- An unbounded qualifying walk missed at cutoff L exists exactly when an unbounded
qualifying simple path is missed at the same cutoff. Each unbounded witness has finite length. -/
theorem reverse_witness_miss_equivalence [DecidableEq V] (G : RelTimestampedGraph V)
    (v u : V) (distinct : v ≠ u) (noBypass : ¬ G.edges (v, u)) (L h : Nat) :
    ((∃ bound path, IsReverseWalk G bound h v u path) ∧ ¬ (∃ path, IsReverseWalk G L h v u path)) ↔
    ((∃ bound path, IsReversePath G bound h v u path) ∧ ¬ (∃ path, IsReversePath G L h v u path)) := by
  have comparison (bound : Nat) := loop_erasure_reverse_witness G v u distinct noBypass bound h
  exact and_congr
    ⟨fun ⟨bound, witness⟩ => ⟨bound, (comparison bound).mp witness⟩,
      fun ⟨bound, witness⟩ => ⟨bound, (comparison bound).mpr witness⟩⟩
    (not_congr (comparison L))

/-- The strict adjacent comparisons along the list imply a strict first-to-last comparison. -/
theorem edge_path_monotonicity_transitive (H : Edge V → Nat)
    (first last : Edge V) (rest : List (Edge V))
    (monotone : IsAdjacentHeightIncreasing H (first :: rest ++ [last])) : H first < H last := by
  have pairwise := (edge_monotone_iff_adjacent H _).mpr monotone
  exact (List.pairwise_cons.mp pairwise).1 last (by simp)

/-- Strict increase over the list and across a closing comparison is impossible. -/
theorem edge_monotone_no_causal_cycle (H : Edge V → Nat) (first last : Edge V)
    (rest : List (Edge V)) (monotone : IsAdjacentHeightIncreasing H (first :: rest ++ [last]))
    (closes : H last < H first) : False :=
  Nat.lt_asymm (edge_path_monotonicity_transitive H first last rest monotone) closes

end QBD.Ch02

#print axioms QBD.Ch02.edge_monotone_iff_adjacent
#print axioms QBD.Ch02.erase_loops
#print axioms QBD.Ch02.loop_erasure_reverse_witness
#print axioms QBD.Ch02.reverse_witness_miss_equivalence
