namespace BatchCausalAdmission

variable {V Ω : Type}

-- Positive-length chains with a recorded number of relation steps.
inductive Chain (R : V → V → Prop) : Nat → V → V → Prop where
  | one {a b} : R a b → Chain R 1 a b
  | cons {a b c m} : R a b → Chain R m b c → Chain R (m + 1) a c

-- The nonempty transitive closure forgets only the chain's length.
inductive Closure (R : V → V → Prop) : V → V → Prop where
  | ofChain {a b} (m : Nat) : Chain R m a b → Closure R a b

-- An occurrence's creation snapshot bounds all recorded predecessor heights.
def UsesSourceMaximum (D : Ω → Ω → Prop) (height : Ω → Nat) : Prop :=
  ∀ η, ∃ maximum : Nat, height η = maximum + 1 ∧
    (∀ ω, D ω η → height ω ≤ maximum) ∧
    (maximum = 0 ∨ ∃ ω, D ω η ∧ height ω = maximum)

-- Directed edges are ordered pairs.
abbrev Edge (V : Type) := V × V

-- Heights label active edges in a snapshot.
structure TimestampedGraph (V : Type) where
  edges : Edge V → Prop
  height : Edge V → Nat

-- Endpoint-indexed directed edge paths also represent walks with repeated vertices.
def DirectedEdgePath (E : Edge V → Prop) (start finish : V) : List (Edge V) → Prop
  | [] => start = finish
  | e :: rest => E e ∧ e.1 = start ∧ DirectedEdgePath E e.2 finish rest

-- Strict increase is stated pairwise, so all edge subsequences inherit it.
def IsEdgePathMonotone (height : Edge V → Nat) (path : List (Edge V)) : Prop :=
  path.Pairwise (fun e next => height e < height next)

-- The adjacent-edge monotonicity test from the asymmetry baseline.
def IsAdjacentHeightIncreasing (height : Edge V → Nat) : List (Edge V) → Prop
  | [] => True
  | [_] => True
  | e :: next :: rest => height e < height next ∧ IsAdjacentHeightIncreasing height (next :: rest)

-- The vertex sequence consists of the starting vertex and each successive target.
def IsSimple (start : V) (path : List (Edge V)) : Prop :=
  (start :: path.map Prod.snd).Nodup

-- A reverse walk has the same endpoint, length, and terminal-height tests as the guard.
def IsReverseWalk (G : TimestampedGraph V) (L h : Nat) (v u : V) (path : List (Edge V)) : Prop :=
  2 ≤ path.length ∧ path.length ≤ L ∧ DirectedEdgePath G.edges v u path ∧
    IsEdgePathMonotone G.height path ∧ ∃ last, path.getLast? = some last ∧ G.height last < h

-- A simple witness passes the walk tests and visits each vertex only once.
def IsReversePath (G : TimestampedGraph V) (L h : Nat) (v u : V) (path : List (Edge V)) : Prop :=
  IsReverseWalk G L h v u path ∧ IsSimple v path

-- Effective influence is witnessed by a simple increasing path with at least two edges.
def Mediated (G : TimestampedGraph V) (a b : V) : Prop :=
  ∃ path, 2 ≤ path.length ∧ DirectedEdgePath G.edges a b path ∧
    IsEdgePathMonotone G.height path ∧ IsSimple a path

-- Targets are the endpoints entered by retained chords.
def Target (B : Edge V → Prop) (v : V) : Prop := ∃ u, B (u, v)

-- A frozen merge adds only fresh chords and preserves all active old heights.
structure BatchMerge (old merged : TimestampedGraph V) (B : Edge V → Prop) : Prop where
  edges : ∀ e, merged.edges e ↔ old.edges e ∨ B e
  fresh : ∀ e, B e → ¬ old.edges e
  oldHeight : ∀ e, old.edges e → merged.height e = old.height e

-- Deletion leaves a subset of the edges with their heights unchanged.
structure RetainedSubgraph (merged final : TimestampedGraph V) : Prop where
  edges : ∀ e, final.edges e → merged.edges e
  height : ∀ e, final.edges e → final.height e = merged.height e

-- Dominance compares each chord's height with every old edge leaving its target.
def Dominates (old merged : TimestampedGraph V) (B : Edge V → Prop) : Prop :=
  ∀ u v, B (u, v) → ∀ z, old.edges (v, z) → old.height (v, z) ≤ merged.height (u, v)

-- The four endpoints of the overlapping sequential supports are pairwise distinct.
structure FourDistinct (v w u x : V) : Prop where
  vw : v ≠ w
  vu : v ≠ u
  vx : v ≠ x
  wu : w ≠ u
  wx : w ≠ x
  ux : u ≠ x

-- The two retained return chords of the sequential diamond.
def TwoChords (v w u x : V) (e : Edge V) : Prop := e = (u, v) ∨ e = (x, w)

-- Chain lengths are always positive.
/-- Every recorded chain contains at least one relation step. -/
private theorem chain_positive {R : V → V → Prop} {m : Nat} {a b : V}
    (chain : Chain R m a b) : 0 < m := by
  cases chain <;> omega

-- Transitivity of nonempty closure.
/-- Two nonempty chains concatenate at their shared endpoint. -/
theorem closure_trans {R : V → V → Prop} {a b c : V}
    (left : Closure R a b) (right : Closure R b c) : Closure R a c := by
  obtain ⟨m, chain⟩ := left
  induction chain with
  | one edge =>
    obtain ⟨n, tail⟩ := right
    exact ⟨n + 1, .cons edge tail⟩
  | cons edge _ ih =>
    obtain ⟨n, tail⟩ := ih right
    exact ⟨n + 1, .cons edge tail⟩

-- Monotonicity of nonempty closure.
/-- Inclusion of relations preserves every original chain in the larger relation. -/
private theorem closure_mono {R S : V → V → Prop} (includeStep : ∀ a b, R a b → S a b)
    {a b : V} (walk : Closure R a b) : Closure S a b := by
  obtain ⟨m, chain⟩ := walk
  exact ⟨m, by induction chain with
    | one edge => exact .one (includeStep _ _ edge)
    | cons edge _ ih => exact .cons (includeStep _ _ edge) ih⟩

-- Height increase for one recorded dependency.
/-- A dependency belongs to the creation maximum's incoming set, so its height is smaller. -/
theorem source_maximum_dependency_strict {D : Ω → Ω → Prop} {height : Ω → Nat}
    (maximum : UsesSourceMaximum D height) {ω η : Ω} (edge : D ω η) :
    height ω < height η := by
  obtain ⟨bound, eq, upper, _⟩ := maximum η
  have le := upper ω edge
  omega

-- Quantitative increase along recorded dependency chains.
/-- A chain of m dependencies increases causal height by at least m. -/
theorem dependency_chain_height {D : Ω → Ω → Prop} {height : Ω → Nat}
    (strict : ∀ ω η, D ω η → height ω < height η) {m : Nat} {ω η : Ω}
    (chain : Chain D m ω η) : height ω + m ≤ height η := by
  induction chain with
  | one edge => have lt := strict _ _ edge; omega
  | cons edge _ ih => have lt := strict _ _ edge; omega

-- Exact poset invariance.
/-- Immutable heights make nonempty dependency closure strictly height-increasing,
transitive, irreflexive, and asymmetric, with no spatial horizon in the statement. -/
theorem exact_poset_invariance {D : Ω → Ω → Prop} {height : Ω → Nat}
    (strict : ∀ ω η, D ω η → height ω < height η) :
    (∀ ω η, Closure D ω η → height ω < height η) ∧
    (∀ ω η θ, Closure D ω η → Closure D η θ → Closure D ω θ) ∧
    (∀ ω, ¬ Closure D ω ω) ∧ (∀ ω η, Closure D ω η → ¬ Closure D η ω) := by
  have increases (ω η : Ω) (walk : Closure D ω η) : height ω < height η := by
    obtain ⟨m, chain⟩ := walk
    have positive := chain_positive chain
    have lower := dependency_chain_height strict chain
    omega
  exact ⟨increases, fun _ _ _ => closure_trans, fun ω loop => Nat.lt_irrefl _ (increases ω ω loop),
    fun ω η forward backward => Nat.not_lt_of_ge (Nat.le_of_lt (increases ω η forward))
      (increases η ω backward)⟩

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
private theorem path_length_at_least_two {E : Edge V → Prop} {v u : V} {path : List (Edge V)}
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
theorem loop_erasure_reverse_witness [DecidableEq V] (G : TimestampedGraph V)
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

-- Active membership along a directed path.
/-- Every edge in a directed path belongs to its graph. -/
private theorem path_edges {E : Edge V → Prop} {a b : V} {path : List (Edge V)}
    (directed : DirectedEdgePath E a b path) : ∀ e ∈ path, E e := by
  induction path generalizing a with
  | nil => simp
  | cons e rest ih =>
    exact List.forall_mem_cons.mpr ⟨directed.1, ih directed.2.2⟩

-- Splitting a directed path at a list boundary.
/-- A split shares the same vertex at the end of the prefix and the start of the suffix. -/
private theorem path_split {E : Edge V → Prop} {a b : V} {pre tail : List (Edge V)}
    (directed : DirectedEdgePath E a b (pre ++ tail)) :
    ∃ mid, DirectedEdgePath E a mid pre ∧ DirectedEdgePath E mid b tail := by
  induction pre generalizing a with
  | nil => exact ⟨a, rfl, directed⟩
  | cons e rest ih =>
    obtain ⟨present, source, next⟩ := directed
    obtain ⟨mid, before, after⟩ := ih next
    exact ⟨mid, ⟨present, source, before⟩, after⟩

-- Changing graphs along the same path.
/-- Preserving each path edge and its height preserves directedness and strict increase. -/
private theorem path_transport {G G' : TimestampedGraph V} {a b : V} {path : List (Edge V)}
    (directed : DirectedEdgePath G.edges a b path) (mono : IsEdgePathMonotone G.height path)
    (same : ∀ e ∈ path, G'.edges e ∧ G'.height e = G.height e) :
    DirectedEdgePath G'.edges a b path ∧ IsEdgePathMonotone G'.height path := by
  constructor
  · clear mono
    induction path generalizing a with
    | nil => exact directed
    | cons e rest ih =>
      exact ⟨(same e (by simp)).1, directed.2.1, ih directed.2.2
        (fun edge member => same edge (List.mem_cons_of_mem e member))⟩
  · exact List.Pairwise.imp_of_mem (fun he hf lt => by rw [(same _ he).2, (same _ hf).2]; exact lt) mono

-- Every simple mediated path is nonreflexive.
/-- Its final vertex occurs in the edge-target list and cannot equal its starting vertex. -/
private theorem mediated_ne {G : TimestampedGraph V} {a b : V} (arrow : Mediated G a b) :
    a ≠ b := by
  obtain ⟨path, length, directed, _, simple⟩ := arrow
  have endpoint_mem {start : V} {edges : List (Edge V)}
      (connects : DirectedEdgePath G.edges start b edges) :
      b ∈ start :: edges.map Prod.snd := by
    induction edges generalizing start with
    | nil =>
      change start = b at connects
      simp [connects]
    | cons e rest ih => exact List.mem_cons_of_mem _ (ih connects.2.2)
  cases path with
  | nil => simp at length
  | cons e rest =>
    intro eq
    exact (List.nodup_cons.mp simple).1 (eq ▸ endpoint_mem directed.2.2)

-- Before the first chord all edges are old, and after it all edges are chords.
/-- An increasing path is entirely old or splits into an old prefix and a nonempty
chord suffix. Dominance rules out the first chord-to-old transition. -/
private theorem batch_path_split {old merged : TimestampedGraph V} {B : Edge V → Prop}
    (merge : BatchMerge old merged B) (dominance : Dominates old merged B)
    {a b : V} {path : List (Edge V)} (directed : DirectedEdgePath merged.edges a b path)
    (mono : IsEdgePathMonotone merged.height path) :
    (∀ e ∈ path, old.edges e) ∨ ∃ pre first tail, path = pre ++ first :: tail ∧
      (∀ e ∈ pre, old.edges e) ∧ (∀ e ∈ first :: tail, B e) := by
  have staysNew {start : V} {e : Edge V} {rest : List (Edge V)}
      (connects : DirectedEdgePath merged.edges start b (e :: rest))
      (rises : IsEdgePathMonotone merged.height (e :: rest)) (newEdge : B e) :
      ∀ f ∈ e :: rest, B f := by
    induction rest generalizing start e with
    | nil => exact List.forall_mem_cons.mpr ⟨newEdge, by simp⟩
    | cons next rest ih =>
      have tail := connects.2.2
      have rising := List.pairwise_cons.mp rises
      have nextNew : B next := by
        apply ((merge.edges next).mp tail.1).resolve_left
        intro nextOld
        have upper : old.height next ≤ merged.height e := by
          obtain ⟨source, target⟩ := next
          have joins : source = e.2 := tail.2.1
          subst source
          exact dominance e.1 e.2 newEdge target nextOld
        have comparison := rising.1 next (by simp)
        rw [merge.oldHeight next nextOld] at comparison
        exact Nat.not_lt_of_ge upper comparison
      exact List.forall_mem_cons.mpr ⟨newEdge, ih tail rising.2 nextNew⟩
  induction path generalizing a with
  | nil => exact Or.inl (by simp)
  | cons e rest ih =>
    rcases (merge.edges e).mp directed.1 with oldEdge | newEdge
    · rcases ih directed.2.2 (List.pairwise_cons.mp mono).2 with onlyOld | usesChord
      · exact Or.inl (List.forall_mem_cons.mpr ⟨oldEdge, onlyOld⟩)
      · obtain ⟨pre, first, tail, rfl, preOld, chordTail⟩ := usesChord
        exact Or.inr ⟨e :: pre, first, tail, rfl, List.forall_mem_cons.mpr ⟨oldEdge, preOld⟩,
          chordTail⟩
    · exact Or.inr ⟨[], e, rest, rfl, by simp, staysNew directed mono newEdge⟩

-- Read the target of the terminal edge.
/-- In a directed path the terminal edge enters the stated endpoint. -/
private theorem path_last_target {E : Edge V → Prop} {a b : V} {path : List (Edge V)}
    {last : Edge V} (directed : DirectedEdgePath E a b path)
    (endpoint : path.getLast? = some last) : last.2 = b := by
  obtain ⟨pre, rfl⟩ := List.getLast?_eq_some_iff.mp endpoint
  obtain ⟨_, _, tail⟩ := path_split directed
  exact tail.2.2

-- Localization of every new surviving witness.
/-- Every witness of a newly mediated pair ends with a retained chord, so its endpoint is a target. -/
theorem new_mediated_witness_ends_at_target {old merged final : TimestampedGraph V}
    {B : Edge V → Prop} (merge : BatchMerge old merged B)
    (retained : RetainedSubgraph merged final) (dominance : Dominates old merged B)
    {a b : V} {path : List (Edge V)} (newPair : ¬ Mediated old a b)
    (length : 2 ≤ path.length) (directed : DirectedEdgePath final.edges a b path)
    (mono : IsEdgePathMonotone final.height path) (simple : IsSimple a path) :
    ∃ last, path.getLast? = some last ∧ B last ∧ last.2 = b := by
  obtain ⟨mergedPath, mergedMono⟩ := path_transport directed mono (fun e he =>
    ⟨retained.edges e (path_edges directed e he), (retained.height e (path_edges directed e he)).symm⟩)
  rcases batch_path_split merge dominance mergedPath mergedMono with onlyOld | chordSuffix
  · obtain ⟨oldPath, oldMono⟩ := path_transport mergedPath mergedMono (fun e he =>
      ⟨onlyOld e he, (merge.oldHeight e (onlyOld e he)).symm⟩)
    exact False.elim (newPair ⟨path, length, oldPath, oldMono, simple⟩)
  · obtain ⟨pre, first, tail, rfl, _, chords⟩ := chordSuffix
    let suffix := first :: tail
    have someLast : suffix ≠ [] := by simp [suffix]
    have lastEq := List.getLast?_eq_some_getLast someLast
    have endpoint : (pre ++ suffix).getLast? = some (suffix.getLast someLast) := by
      simp [lastEq]
    exact ⟨_, endpoint, chords _ (List.getLast_mem someLast), path_last_target directed endpoint⟩

-- Localization of new mediated pairs.
/-- A final influence absent from the old relation necessarily enters the batch target set. -/
theorem new_mediated_pair_target {old merged final : TimestampedGraph V} {B : Edge V → Prop}
    (merge : BatchMerge old merged B) (retained : RetainedSubgraph merged final)
    (dominance : Dominates old merged B) {a b : V}
    (arrow : Mediated final a b) (newPair : ¬ Mediated old a b) : Target B b := by
  obtain ⟨path, length, directed, mono, simple⟩ := arrow
  obtain ⟨last, _, chord, target⟩ :=
    new_mediated_witness_ends_at_target merge retained dominance newPair length directed mono simple
  exact ⟨last.1, target ▸ chord⟩

-- Locate a marked endpoint along a closure walk.
/-- A walk is entirely old or contains a marked step with a nonempty prefix to its target
and a possibly empty suffix from that target to the original endpoint. -/
private theorem closure_old_or_marked {R S : V → V → Prop} {marked : V → Prop}
    (classify : ∀ a b, R a b → S a b ∨ marked b) {a b : V}
    (walk : Closure R a b) :
    Closure S a b ∨ ∃ t, marked t ∧ Closure R a t ∧ (t = b ∨ Closure R t b) := by
  obtain ⟨m, chain⟩ := walk
  induction chain with
  | @one a b edge =>
    rcases classify a b edge with old | mark
    · exact Or.inl ⟨1, .one old⟩
    · exact Or.inr ⟨b, mark, ⟨1, .one edge⟩, Or.inl rfl⟩
  | @cons a b c m edge tail ih =>
    rcases classify a b edge with old | mark
    · rcases ih with oldTail | ⟨t, ht, initial, final⟩
      · exact Or.inl (closure_trans ⟨1, .one old⟩ oldTail)
      · exact Or.inr ⟨t, ht, closure_trans ⟨1, .one edge⟩ initial, final⟩
    · exact Or.inr ⟨b, mark, ⟨1, .one edge⟩, Or.inr ⟨m, tail⟩⟩

-- Exact target-diagonal test.
/-- Rotate a final closed influence walk at the endpoint of a step absent from the old
relation. Acyclicity is therefore equivalent to excluding diagonals at batch targets. -/
theorem target_diagonal_equivalence {old merged final : TimestampedGraph V} {B : Edge V → Prop}
    (merge : BatchMerge old merged B) (retained : RetainedSubgraph merged final)
    (dominance : Dominates old merged B) (oldAcyclic : ∀ x, ¬ Closure (Mediated old) x x) :
    (∀ x, ¬ Closure (Mediated final) x x) ↔
      (∀ t, Target B t → ¬ Closure (Mediated final) t t) := by
  constructor
  · exact fun acyclic t _ => acyclic t
  · intro targets x loop
    have classify (a b : V) (arrow : Mediated final a b) :
        Mediated old a b ∨ Target B b := by
      by_cases oldPair : Mediated old a b
      · exact Or.inl oldPair
      · exact Or.inr (new_mediated_pair_target merge retained dominance arrow oldPair)
    rcases closure_old_or_marked classify loop with oldLoop | ⟨t, target, initial, finalLeg⟩
    · exact oldAcyclic x oldLoop
    · rcases finalLeg with rfl | rest
      · exact targets t target initial
      · exact targets t target (closure_trans rest initial)

-- Deletion preserves inclusion in the merged mediated relation and its closure.
/-- Every surviving witness is the same witness in the merged graph, with identical edge heights. -/
theorem deletion_mediated_inclusion {merged final : TimestampedGraph V}
    (retained : RetainedSubgraph merged final) :
    (∀ a b, Mediated final a b → Mediated merged a b) ∧
    (∀ a b, Closure (Mediated final) a b → Closure (Mediated merged) a b) := by
  have inclusion (a b : V) (arrow : Mediated final a b) : Mediated merged a b := by
    obtain ⟨path, length, directed, mono, simple⟩ := arrow
    obtain ⟨connects, rises⟩ := path_transport directed mono (fun e he =>
      ⟨retained.edges e (path_edges directed e he), (retained.height e (path_edges directed e he)).symm⟩)
    exact ⟨path, length, connects, rises, simple⟩
  exact ⟨inclusion, fun _ _ => closure_mono inclusion⟩

-- The pre-deletion target test is sufficient.
/-- If the merged closure has no target diagonal, deletion cannot leave a closure cycle. -/
theorem pre_deletion_target_test {old merged final : TimestampedGraph V} {B : Edge V → Prop}
    (merge : BatchMerge old merged B) (retained : RetainedSubgraph merged final)
    (dominance : Dominates old merged B) (oldAcyclic : ∀ x, ¬ Closure (Mediated old) x x)
    (test : ∀ t, Target B t → ¬ Closure (Mediated merged) t t) :
    ∀ x, ¬ Closure (Mediated final) x x :=
  (target_diagonal_equivalence merge retained dominance oldAcyclic).mpr
    (fun t target loop => test t target ((deletion_mediated_inclusion retained).2 t t loop))

-- The two return chords cannot be consecutive.
/-- A target of either chord is distinct from the sources of both chords. -/
private theorem two_chords_do_not_join {v w u x : V} (distinct : FourDistinct v w u x)
    {e f : Edge V} (first : TwoChords v w u x e) (second : TwoChords v w u x f) :
    e.2 ≠ f.1 := by
  rcases first with rfl | rfl <;> rcases second with rfl | rfl
  · exact distinct.vu
  · exact distinct.vx
  · exact distinct.wu
  · exact distinct.wx

-- The first old sink cannot acquire an arrow to the other target.
/-- A witness from v to w would need an old mediated prefix from v to x, contradicting
the old sink hypothesis because v and x are distinct and have no direct bypass. -/
private theorem two_chord_no_forward {old merged : TimestampedGraph V} {v w u x : V}
    (distinct : FourDistinct v w u x) (noBypass : ¬ old.edges (v, x))
    (merge : BatchMerge old merged (TwoChords v w u x))
    (dominance : Dominates old merged (TwoChords v w u x)) (sink : ∀ z, ¬ Mediated old v z) :
    ¬ Mediated merged v w := by
  rintro ⟨path, length, directed, mono, simple⟩
  rcases batch_path_split merge dominance directed mono with onlyOld | chordSuffix
  · obtain ⟨connects, rises⟩ := path_transport directed mono (fun e he =>
      ⟨onlyOld e he, (merge.oldHeight e (onlyOld e he)).symm⟩)
    exact sink w ⟨path, length, connects, rises, simple⟩
  · obtain ⟨pre, first, tail, rfl, preOld, chords⟩ := chordSuffix
    have firstChord := chords first (by simp)
    obtain ⟨mid, prePath, suffixPath⟩ := path_split directed
    cases tail with
    | cons next rest =>
      exact two_chords_do_not_join distinct firstChord (chords next (by simp)) suffixPath.2.2.2.1.symm
    | nil =>
      have lastTarget : first.2 = w := suffixPath.2.2
      have lastChord : first = (x, w) := firstChord.resolve_left fun eq =>
        distinct.vw ((congrArg Prod.snd eq).symm.trans lastTarget)
      subst first
      have sameMid : x = mid := suffixPath.2.1
      subst mid
      obtain ⟨oldPath, oldMono⟩ := path_transport prePath (List.pairwise_append.mp mono).1
        (fun e he => ⟨preOld e he, (merge.oldHeight e (preOld e he)).symm⟩)
      have preSimple : IsSimple v pre := by
        have extended : ((v :: pre.map Prod.snd) ++ [w]).Nodup := by
          simpa [IsSimple] using simple
        exact (List.nodup_append.mp extended).1
      exact sink x ⟨pre, path_length_at_least_two distinct.vx noBypass oldPath,
        oldPath, oldMono, preSimple⟩

-- The two-old-sinks special case.
/-- The first target stays a sink and arrows from the second can only enter the first.
Neither target can lie on a closure diagonal, even before deletion. -/
theorem two_old_sinks_acyclic {old merged final : TimestampedGraph V} {v w u x : V}
    (distinct : FourDistinct v w u x) (noBypass : ¬ old.edges (v, x))
    (merge : BatchMerge old merged (TwoChords v w u x))
    (retained : RetainedSubgraph merged final)
    (dominance : Dominates old merged (TwoChords v w u x))
    (oldAcyclic : ∀ a, ¬ Closure (Mediated old) a a)
    (sinks : ∀ z, ¬ Mediated old v z ∧ ¬ Mediated old w z) :
    ∀ a, ¬ Closure (Mediated final) a a := by
  have same : RetainedSubgraph merged merged := ⟨fun _ h => h, fun _ _ => rfl⟩
  have targets {t : V} (target : Target (TwoChords v w u x) t) : t = v ∨ t = w := by
    obtain ⟨_, chord⟩ := target
    exact chord.elim (fun eq => Or.inl (congrArg Prod.snd eq))
      (fun eq => Or.inr (congrArg Prod.snd eq))
  have sinkV (z : V) (arrow : Mediated merged v z) : False := by
    rcases targets (new_mediated_pair_target merge same dominance arrow (sinks z).1) with rfl | rfl
    · exact mediated_ne arrow rfl
    · exact two_chord_no_forward distinct noBypass merge dominance (fun y => (sinks y).1) arrow
  have intoV (z : V) (arrow : Mediated merged w z) : z = v := by
    rcases targets (new_mediated_pair_target merge same dominance arrow (sinks z).2) with eq | rfl
    · exact eq
    · exact False.elim (mediated_ne arrow rfl)
  have noFromV (z : V) (walk : Closure (Mediated merged) v z) : False := by
    obtain ⟨_, chain⟩ := walk
    cases chain with
    | one edge => exact sinkV _ edge
    | cons edge _ => exact sinkV _ edge
  apply pre_deletion_target_test merge retained dominance oldAcyclic
  intro t target walk
  rcases targets target with rfl | rfl
  · exact noFromV _ walk
  · obtain ⟨_, chain⟩ := walk
    cases chain with
    | one edge => exact distinct.vw (intoV _ edge).symm
    | cons edge tail =>
      have eq := intoV _ edge
      have suffix : Closure (Mediated merged) v _ := ⟨_, eq ▸ tail⟩
      exact noFromV _ suffix

-- The graded first-tick inputs.
structure GradedFirstTick (old merged : TimestampedGraph V) (B : Edge V → Prop)
    (grade : V → Nat) (h : Nat) : Prop where
  oldEdge : ∀ a b, old.edges (a, b) → old.height (a, b) = h ∧ grade b = grade a + 1
  chord : ∀ u v, B (u, v) →
    merged.height (u, v) = h + 1 ∧ ∃ w, old.edges (v, w) ∧ old.edges (w, u)

-- Exact grading drop for every mediated pair in the merged snapshot.
/-- The only possible increasing witness uses exactly one old edge followed by one
return chord, so the total grading change is one up and two down. -/
theorem first_tick_pair_drops_one {old merged : TimestampedGraph V} {B : Edge V → Prop}
    {grade : V → Nat} {h : Nat} (merge : BatchMerge old merged B)
    (graded : GradedFirstTick old merged B grade h) {a b : V}
    (arrow : Mediated merged a b) : grade b + 1 = grade a := by
  have edgeProfile (e : Edge V) (present : merged.edges e) :
      (merged.height e = h ∧ grade e.2 = grade e.1 + 1) ∨
      (merged.height e = h + 1 ∧ grade e.1 = grade e.2 + 2) := by
    rcases (merge.edges e).mp present with existing | newChord
    · obtain ⟨height, up⟩ := graded.oldEdge e.1 e.2 existing
      exact Or.inl ⟨(merge.oldHeight e existing).trans height, up⟩
    · obtain ⟨height, w, first, second⟩ := graded.chord e.1 e.2 newChord
      have up₁ := (graded.oldEdge e.2 w first).2
      have up₂ := (graded.oldEdge w e.1 second).2
      exact Or.inr ⟨height, by omega⟩
  obtain ⟨path, length, directed, mono, _⟩ := arrow
  rcases path with _ | ⟨first, _ | ⟨second, rest⟩⟩
  · simp at length
  · simp at length
  · obtain ⟨firstActive, start, secondActive, join, tailPath⟩ := directed
    obtain ⟨firstLt, tailMono⟩ := List.pairwise_cons.mp mono
    have increases := firstLt second (by simp)
    have steps : (merged.height first = h ∧ grade first.2 = grade first.1 + 1) ∧
        (merged.height second = h + 1 ∧ grade second.1 = grade second.2 + 2) := by
      rcases edgeProfile first firstActive with before | before <;>
        rcases edgeProfile second secondActive with after | after
      · omega
      · exact ⟨before, after⟩
      · omega
      · omega
    cases rest with
    | nil =>
      have endpoint : second.2 = b := tailPath
      have up := steps.1.2
      have down := steps.2.2
      rw [start] at up
      rw [join, endpoint] at down
      omega
    | cons third rest =>
      have tooHigh := (List.pairwise_cons.mp tailMono).1 third (by simp)
      have secondHeight := steps.2.1
      rcases edgeProfile third tailPath.1 with profile | profile <;> omega

-- Exact grading loss along counted chains.
/-- Each step drops the grading by one, so a chain of m steps drops it by exactly m. -/
theorem graded_chain_drop {R : V → V → Prop} {grade : V → Nat}
    (drops : ∀ a b, R a b → grade b + 1 = grade a) {m : Nat} {a b : V}
    (chain : Chain R m a b) : grade b + m = grade a := by
  induction chain with
  | one edge => exact drops _ _ edge
  | cons edge _ ih => have drop := drops _ _ edge; omega

-- Graded first-tick acyclicity before and after arbitrary deletion.
/-- Both relations drop the grading by one per witnessed step. A positive-length
chain has a positive grading loss, which excludes both closure diagonals. -/
theorem graded_first_tick_acyclic {old merged final : TimestampedGraph V} {B : Edge V → Prop}
    {grade : V → Nat} {h : Nat} (merge : BatchMerge old merged B)
    (graded : GradedFirstTick old merged B grade h)
    (retained : RetainedSubgraph merged final) :
    (∀ a b, Mediated final a b → grade b + 1 = grade a) ∧
    (∀ m a b, Chain (Mediated merged) m a b → grade b + m = grade a) ∧
    (∀ m a b, Chain (Mediated final) m a b → grade b + m = grade a) ∧
    (∀ a, ¬ Closure (Mediated merged) a a) ∧ (∀ a, ¬ Closure (Mediated final) a a) := by
  have mergedDrop (a b : V) := @first_tick_pair_drops_one V old merged B grade h merge graded a b
  have finalDrop (a b : V) (arrow : Mediated final a b) : grade b + 1 = grade a :=
    mergedDrop a b ((deletion_mediated_inclusion retained).1 a b arrow)
  have acyclic {R : V → V → Prop} (drops : ∀ a b, R a b → grade b + 1 = grade a)
      (a : V) (loop : Closure R a a) : False := by
    obtain ⟨m, chain⟩ := loop
    have positive := chain_positive chain
    have drop := graded_chain_drop drops chain
    omega
  exact ⟨finalDrop, fun _ _ _ => graded_chain_drop mergedDrop, fun _ _ _ => graded_chain_drop finalDrop,
    acyclic mergedDrop, acyclic finalDrop⟩

-- The comparison of bounded misses used in the assembly proof.
/-- An unbounded qualifying walk missed at cutoff L exists exactly when an unbounded
qualifying simple path is missed at the same cutoff. Each unbounded witness has finite length. -/
theorem reverse_witness_miss_equivalence [DecidableEq V] (G : TimestampedGraph V)
    (v u : V) (distinct : v ≠ u) (noBypass : ¬ G.edges (v, u)) (L h : Nat) :
    ((∃ bound path, IsReverseWalk G bound h v u path) ∧ ¬ (∃ path, IsReverseWalk G L h v u path)) ↔
    ((∃ bound path, IsReversePath G bound h v u path) ∧ ¬ (∃ path, IsReversePath G L h v u path)) := by
  have comparison (bound : Nat) := loop_erasure_reverse_witness G v u distinct noBypass bound h
  exact and_congr
    ⟨fun ⟨bound, witness⟩ => ⟨bound, (comparison bound).mp witness⟩,
      fun ⟨bound, witness⟩ => ⟨bound, (comparison bound).mpr witness⟩⟩
    (not_congr (comparison L))

#print axioms exact_poset_invariance
#print axioms loop_erasure_reverse_witness
#print axioms target_diagonal_equivalence
#print axioms two_old_sinks_acyclic
#print axioms graded_first_tick_acyclic

end BatchCausalAdmission
