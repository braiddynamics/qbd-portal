module

public import QBD.Ch02.L2_6_2_EffectiveInfluence

@[expose] public section

namespace QBD.Ch02

variable {n : Nat} {V : Type}

-- The three directed edges of one triangle.
def TriangleEdge (a b c : V) (e : Edge V) : Prop :=
  e = (a, b) ∨ e = (b, c) ∨ e = (c, a)

-- A directed triangle has all three cyclic edges active.
def Triangle (G : FinTimestampedGraph n) (a b c : Fin n) : Prop :=
  G.edges (a, b) ∧ G.edges (b, c) ∧ G.edges (c, a)

-- Mediation restricted to a specified set of edges keeps the original heights.
def MediatedOn (G : FinTimestampedGraph n) (allowed : Edge (Fin n) → Prop) (a b : Fin n) : Prop :=
  ∃ p, FinMediatedPath G a b p ∧ ∀ e ∈ p, allowed e

-- A simple suffix beginning at a visited vertex.
/-- Dropping a prefix to a visited vertex leaves a simple path to the original endpoint. -/
private theorem simple_suffix {E : Edge V → Prop} {a b v : V} {p : List (Edge V)}
    (directed : DirectedEdgePath E a b p) (simple : IsSimple a p)
    (visited : v ∈ a :: p.map Prod.snd) :
    ∃ suffix, DirectedEdgePath E v b suffix ∧ IsSimple v suffix := by
  induction p generalizing a with
  | nil =>
    have eq : v = a := by simpa using visited
    exact ⟨[], eq.trans directed, by simp [IsSimple]⟩
  | cons e rest ih =>
    rcases List.mem_cons.mp visited with rfl | later
    · exact ⟨e :: rest, directed, simple⟩
    · exact ih directed.2.2 (List.nodup_cons.mp simple).2 later

-- Loop erasure for the spatial return walk.
/-- Erase the tail first, then either retain the initial edge or erase through
the next visit to the initial vertex. Endpoints stay fixed. -/
private theorem simple_walk {E : Edge V → Prop} {a b : V} {p : List (Edge V)}
    (directed : DirectedEdgePath E a b p) :
    ∃ simple, DirectedEdgePath E a b simple ∧ IsSimple a simple := by
  classical
  induction p generalizing a with
  | nil => exact ⟨[], directed, by simp [IsSimple]⟩
  | cons e rest ih =>
    obtain ⟨tail, connects, noRepeat⟩ := ih directed.2.2
    by_cases repeated : a ∈ e.2 :: tail.map Prod.snd
    · exact simple_suffix connects noRepeat repeated
    · exact ⟨e :: tail, ⟨directed.1, directed.2.1, connects⟩,
        List.nodup_cons.mpr ⟨repeated, noRepeat⟩⟩

-- A closed spatial walk supplies a simple cycle through each of its edges.
/-- Rotate the closed walk around a chosen edge, erase loops in its return walk,
and then prepend that edge to the simple return path. -/
private theorem cycle_through_edge {G : FinTimestampedGraph n} (ax : SatisfiesAxiom1 G)
    {a : Fin n} {p : List (Edge (Fin n))} (walk : DirectedEdgePath G.edges a a p)
    {e : Edge (Fin n)} (member : e ∈ p) :
    ∃ c, FinSimpleCycle G c ∧ 2 ≤ c.length ∧ e ∈ cycleEdges c := by
  obtain ⟨pre, tail, rfl⟩ := List.append_of_mem member
  obtain ⟨mid, before, present, source, after⟩ := directed_split walk
  have returnWalk : DirectedEdgePath G.edges e.2 e.1 (tail ++ pre) :=
    DirectedEdgePath.append after (source.symm ▸ before)
  obtain ⟨path, returns, simple⟩ := simple_walk returnWalk
  have nonempty : path ≠ [] := by
    intro empty
    subst path
    exact (ax _ _ present).1 returns.symm
  obtain ⟨endEdge, endpoint⟩ : ∃ endEdge, path.getLast? = some endEdge :=
    ⟨path.getLast nonempty, List.getLast?_eq_some_getLast nonempty⟩
  obtain ⟨rest, rfl⟩ := List.getLast?_eq_some_iff.mp endpoint
  obtain ⟨_, _, ending⟩ := directed_split returns
  have lastTarget : endEdge.2 = e.1 := ending.2.2
  let c := e.1 :: e.2 :: rest.map Prod.snd
  have cSimple : c.Nodup := by
    have rotated : ((e.2 :: rest.map Prod.snd) ++ [e.1]).Nodup := by
      simpa [IsSimple, lastTarget] using simple
    obtain ⟨front, _, disjoint⟩ := List.nodup_append.mp rotated
    exact List.nodup_cons.mpr ⟨fun he => disjoint e.1 he e.1 (by simp) rfl, front⟩
  have rebuild := DirectedEdgePath.edgesFrom_rebuild returns
  have edgeList : cycleEdges c = e :: (rest ++ [endEdge]) := by
    simp only [List.map_append, List.map_cons, List.map_nil, lastTarget] at rebuild
    change (e.1, e.2) :: edgesFrom e.2 (rest.map Prod.snd ++ [e.1]) = _
    rw [rebuild]
  have edgesPresent {start finish : Fin n} {q : List (Edge (Fin n))}
      (directed : DirectedEdgePath G.edges start finish q) : ∀ f ∈ q, G.edges f := by
    induction q generalizing start with
    | nil => simp
    | cons f rest ih => exact List.forall_mem_cons.mpr ⟨directed.1, ih directed.2.2⟩
  refine ⟨c, ⟨by simp [c], cSimple, ?_⟩, by simp [c], ?_⟩
  · rw [edgeList]
    exact List.forall_mem_cons.mpr ⟨present, edgesPresent returns⟩
  · rw [edgeList]
    simp

-- Axiom 1 excludes a two-vertex spatial cycle.
/-- Any simple cycle with at least two vertices therefore has at least three vertices. -/
private theorem cycle_length_ge_three {G : FinTimestampedGraph n} (ax : SatisfiesAxiom1 G)
    {c : List (Fin n)} (simple : FinSimpleCycle G c) (length : 2 ≤ c.length) :
    3 ≤ c.length := by
  rcases c with _ | ⟨a, _ | ⟨b, _ | ⟨d, rest⟩⟩⟩
  · simp at length
  · simp at length
  · have ab : G.edges (a, b) := simple.2.2 _ (by simp [cycleEdges, edgesFrom])
    have ba : G.edges (b, a) := simple.2.2 _ (by simp [cycleEdges, edgesFrom])
    exact False.elim ((ax _ _ ab).2 ba)
  · simp

-- A simple three-cycle presents a directed triangle.
/-- Every edge of a three-vertex simple cycle is one of its three cyclic edges. -/
private theorem triangle_of_cycle {G : FinTimestampedGraph n} {c : List (Fin n)}
    (simple : FinSimpleCycle G c) (length : c.length = 3) :
    ∃ a b d, Triangle G a b d ∧ ∀ e ∈ cycleEdges c, TriangleEdge a b d e := by
  rcases c with _ | ⟨a, _ | ⟨b, _ | ⟨d, _ | ⟨z, rest⟩⟩⟩⟩
  · simp at length
  · simp at length
  · simp at length
  · refine ⟨a, b, d, ⟨simple.2.2 _ (by simp [cycleEdges, edgesFrom]),
      simple.2.2 _ (by simp [cycleEdges, edgesFrom]),
      simple.2.2 _ (by simp [cycleEdges, edgesFrom])⟩, ?_⟩
    simp [TriangleEdge, cycleEdges, edgesFrom]
  · simp at length

-- Expanding a mediated chain retains all the individual witnesses.
/-- A nonempty closure chain expands to a nonempty spatial walk. Any restriction
containing all walk edges retains the same chain of mediated witnesses. -/
private theorem expand_chain {G : FinTimestampedGraph n} {a b : Fin n}
    (chain : Reachable (FinMediated G) a b) :
    ∃ p, p ≠ [] ∧ DirectedEdgePath G.edges a b p ∧
      ∀ allowed, (∀ e ∈ p, allowed e) → Reachable (MediatedOn G allowed) a b := by
  induction chain with
  | single step =>
    obtain ⟨p, witness⟩ := step
    have length := witness.1
    exact ⟨p, List.length_pos_iff.mp (by omega), witness.2.1,
      fun allowed includeAll => .single ⟨p, witness, includeAll⟩⟩
  | tail _ last ih =>
    obtain ⟨p, nonempty, directed, remaining⟩ := ih
    obtain ⟨q, witness⟩ := last
    exact ⟨p ++ q, by simp [nonempty], directed.append witness.2.1,
      fun allowed includeAll => .tail
        (remaining allowed (fun e he => includeAll e (List.mem_append_left q he)))
        ⟨q, witness, fun e he => includeAll e (List.mem_append_right p he)⟩⟩

-- Triangle vertices are distinct under Axiom 1.
/-- Distinctness follows from the presence of all three cyclic directed edges. -/
private theorem triangle_distinct {G : FinTimestampedGraph n} {a b c : Fin n}
    (ax : SatisfiesAxiom1 G) (triangle : Triangle G a b c) : ThreeDistinct a b c :=
  ⟨(ax _ _ triangle.1).1, (ax _ _ triangle.2.2).1.symm, (ax _ _ triangle.2.1).1⟩

-- The orientation on any pair of triangle vertices is forced.
/-- Axiom 1 rules out the reverse of every triangle edge as well as each loop. -/
private theorem edge_inside_triangle {G : FinTimestampedGraph n} {a b c x y : Fin n}
    (ax : SatisfiesAxiom1 G) (triangle : Triangle G a b c)
    (hx : x ∈ [a, b, c]) (hy : y ∈ [a, b, c]) (edge : G.edges (x, y)) :
    TriangleEdge a b c (x, y) := by
  have noBA := (ax _ _ triangle.1).2
  have noCB := (ax _ _ triangle.2.1).2
  have noAC := (ax _ _ triangle.2.2).2
  have ne := (ax _ _ edge).1
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hx hy
  rcases hx with rfl | rfl | rfl <;> rcases hy with rfl | rfl | rfl <;>
    simp_all [TriangleEdge]

-- Re-index a triangle from any chosen cyclic edge.
/-- A cyclic rotation preserves all three edge memberships and fixes the chosen edge as first. -/
private theorem rotate_triangle {G : FinTimestampedGraph n} {a b c x y : Fin n}
    (triangle : Triangle G a b c) (chosen : TriangleEdge a b c (x, y)) :
    ∃ z, Triangle G x y z ∧ ∀ e, TriangleEdge a b c e ↔ TriangleEdge x y z e := by
  rcases chosen with eq | eq | eq <;> obtain ⟨rfl, rfl⟩ := Prod.mk.inj eq
  · exact ⟨c, triangle, fun _ => Iff.rfl⟩
  · exact ⟨a, ⟨triangle.2.1, triangle.2.2, triangle.1⟩, fun e => by
      simp only [TriangleEdge]; exact or_comm.trans or_assoc⟩
  · exact ⟨b, ⟨triangle.2.2, triangle.1, triangle.2.1⟩, fun e => by
      simp only [TriangleEdge]; exact or_assoc.symm.trans or_comm⟩

-- Two triangles with a common oriented edge have identical third vertices under PUC.
/-- The return two-path across the shared edge must have the same middle vertex. -/
private theorem shared_triangle_identical {G : FinTimestampedGraph n}
    {a b c x y z : Fin n} (ax : SatisfiesAxiom1 G) (puc : AllSimple2PathsCompliant G)
    (first : Triangle G a b c) (second : Triangle G x y z)
    {edge : Edge (Fin n)} (inFirst : TriangleEdge a b c edge) (inSecond : TriangleEdge x y z edge) :
    ∀ e, TriangleEdge x y z e → TriangleEdge a b c e := by
  obtain ⟨u, v⟩ := edge
  obtain ⟨m, rotatedFirst, eqFirst⟩ := rotate_triangle first inFirst
  obtain ⟨k, rotatedSecond, eqSecond⟩ := rotate_triangle second inSecond
  obtain ⟨uv, um, vm⟩ := triangle_distinct ax rotatedFirst
  have compliant := puc v m u ⟨vm, uv.symm, um.symm⟩ rotatedFirst.2.1 rotatedFirst.2.2
  have same := compliant.2.2.2 k ⟨rotatedSecond.2.1, rotatedSecond.2.2⟩
  subst k
  exact fun e he => (eqFirst e).mpr ((eqSecond e).mp he)

-- On at most four vertices, two triangle vertex sets share an unordered pair.
/-- There is room for at most one vertex outside a fixed triangle, so another
triangle shares two vertices. Axiom 1 then fixes the same orientation in both. -/
private theorem triangles_share_edge {G : FinTimestampedGraph n} (size : n ≤ 4)
    (ax : SatisfiesAxiom1 G) {a b c x y z : Fin n} (first : Triangle G a b c)
    (second : Triangle G x y z) :
    ∃ e, TriangleEdge a b c e ∧ TriangleEdge x y z e := by
  obtain ⟨ab, ac, bc⟩ := triangle_distinct ax first
  obtain ⟨xy, xz, yz⟩ := triangle_distinct ax second
  have oneOutside (s t : Fin n) (hs : s ∉ [a, b, c]) (ht : t ∉ [a, b, c])
      (ne : s ≠ t) : False := by
    have distinct : ([s, t, a, b, c] : List (Fin n)).Nodup := by
      simp [hs, ht, ne, ab, ac, bc]
    have bound := nodup_fin_length distinct
    simp at bound
    omega
  by_cases hx : x ∈ [a, b, c]
  · by_cases hy : y ∈ [a, b, c]
    · exact ⟨(x, y), edge_inside_triangle ax first hx hy second.1, Or.inl rfl⟩
    · have hz : z ∈ [a, b, c] := Decidable.byContradiction (fun hz => oneOutside y z hy hz yz)
      exact ⟨(z, x), edge_inside_triangle ax first hz hx second.2.2, Or.inr (Or.inr rfl)⟩
  · have hy : y ∈ [a, b, c] := Decidable.byContradiction (fun hy => oneOutside x y hx hy xy)
    have hz : z ∈ [a, b, c] := Decidable.byContradiction (fun hz => oneOutside x z hx hz xz)
    exact ⟨(y, z), edge_inside_triangle ax first hy hz second.2.1, Or.inr (Or.inl rfl)⟩

-- Complete classification of mediated arrows restricted to a triangle.
/-- A simple mediated path inside a triangle has exactly two edges, so each
candidate arrow is determined by its start and the corresponding height comparison. -/
private theorem triangle_mediated_cases {G : FinTimestampedGraph n} {a b c x y : Fin n}
    (distinct : ThreeDistinct a b c) (arrow : MediatedOn G (TriangleEdge a b c) x y) :
    (x = a ∧ y = c ∧ G.height (a, b) < G.height (b, c)) ∨
    (x = b ∧ y = a ∧ G.height (b, c) < G.height (c, a)) ∨
    (x = c ∧ y = b ∧ G.height (c, a) < G.height (a, b)) := by
  obtain ⟨p, ⟨length, directed, mono, simple⟩, restricted⟩ := arrow
  have supported (e : Edge (Fin n)) (member : e ∈ p) :
      e.1 ∈ [a, b, c] ∧ e.2 ∈ [a, b, c] := by
    rcases restricted e member with rfl | rfl | rfl <;> simp
  rcases p with _ | ⟨e, _ | ⟨f, rest⟩⟩
  · simp at length
  · simp at length
  have contained : (x :: (e :: f :: rest).map Prod.snd) ⊆ [a, b, c] := by
    intro v member
    rcases List.mem_cons.mp member with rfl | target
    · exact directed.2.1 ▸ (supported e (by simp)).1
    · obtain ⟨edge, he, rfl⟩ := List.mem_map.mp target
      exact (supported edge he).2
  have bound := simple.length_le_of_subset contained
  have empty : rest = [] := List.length_eq_zero_iff.mp (by
    change (x :: (e :: f :: rest).map Prod.snd).length ≤ [a, b, c].length at bound
    simp only [List.length_cons, List.length_map, List.length_nil] at bound
    omega)
  subst rest
  obtain ⟨_, source, _, join, finish⟩ := directed
  change f.2 = y at finish
  have compare := (List.pairwise_cons.mp mono).1 f (by simp)
  have first := restricted e (by simp)
  have second := restricted f (by simp)
  obtain ⟨ab, ac, bc⟩ := distinct
  rcases first with rfl | rfl | rfl <;> rcases second with rfl | rfl | rfl <;> simp_all

-- Two consecutive arrows on distinct vertices have acyclic closure.
/-- Assign ranks zero, one, and two along the two allowed directed steps. -/
private theorem two_arrows_acyclic {R : Fin n → Fin n → Prop} {s m t : Fin n}
    (distinct : ThreeDistinct s m t)
    (included : ∀ {a b}, R a b → (a = s ∧ b = m) ∨ (a = m ∧ b = t)) :
    ∀ x, ¬ Reachable R x x := by
  let rank (v : Fin n) : Nat := if v = s then 0 else if v = m then 1 else 2
  have up {a b} (edge : R a b) : rank a < rank b := by
    obtain ⟨sm, st, mt⟩ := distinct
    rcases included edge with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · simp [rank, sm.symm]
    · simp [rank, sm.symm, st.symm, mt.symm]
  exact fun x loop => Nat.lt_irrefl _ (StrictCausalMonotonicity.onReachable (h := rank) (fun _ _ step => up step) loop)

-- A triangle's mediated closure is acyclic for all heights.
/-- The three possible comparisons cannot all hold around a triangle. The two
remaining arrows form at most a directed chain, which has acyclic closure. -/
theorem triangle_mediated_acyclic (G : FinTimestampedGraph n) (a b c : Fin n)
    (distinct : ThreeDistinct a b c) : ∀ x, ¬ Reachable (MediatedOn G (TriangleEdge a b c)) x x := by
  obtain ⟨ab, ac, bc⟩ := distinct
  by_cases first : G.height (a, b) < G.height (b, c)
  · by_cases second : G.height (b, c) < G.height (c, a)
    · apply two_arrows_acyclic (s := b) (m := a) (t := c) ⟨ab.symm, bc, ac⟩
      intro x y arrow
      rcases triangle_mediated_cases ⟨ab, ac, bc⟩ arrow with p | q | r
      · exact Or.inr ⟨p.1, p.2.1⟩
      · exact Or.inl ⟨q.1, q.2.1⟩
      · exact False.elim (Nat.lt_irrefl _ (Nat.lt_trans first (Nat.lt_trans second r.2.2)))
    · apply two_arrows_acyclic (s := a) (m := c) (t := b) ⟨ac, ab, bc.symm⟩
      intro x y arrow
      rcases triangle_mediated_cases ⟨ab, ac, bc⟩ arrow with p | q | r
      · exact Or.inl ⟨p.1, p.2.1⟩
      · exact False.elim (second q.2.2)
      · exact Or.inr ⟨r.1, r.2.1⟩
  · apply two_arrows_acyclic (s := c) (m := b) (t := a) ⟨bc.symm, ac.symm, ab.symm⟩
    intro x y arrow
    rcases triangle_mediated_cases ⟨ab, ac, bc⟩ arrow with p | q | r
    · exact False.elim (first p.2.2)
    · exact Or.inr ⟨q.1, q.2.1⟩
    · exact Or.inl ⟨r.1, r.2.1⟩

-- Localization of a closed mediated chain to the unique directed triangle.
/-- Every edge of the expanded walk is on a simple cycle. If each such cycle is
a triangle and all triangles have the same edges, the whole chain lives there. -/
private theorem acyclic_of_unique_triangle {G : FinTimestampedGraph n} (ax : SatisfiesAxiom1 G)
    (onlyTriangles : ∀ c, FinSimpleCycle G c → 2 ≤ c.length → c.length = 3)
    (unique : ∀ {a b c x y z}, Triangle G a b c → Triangle G x y z →
      ∀ e, TriangleEdge x y z e → TriangleEdge a b c e) :
    ∀ u, ¬ Reachable (FinMediated G) u u := by
  intro u loop
  obtain ⟨p, nonempty, directed, keep⟩ := expand_chain loop
  have onTriangle (e : Edge (Fin n)) (member : e ∈ p) :
      ∃ a b c, Triangle G a b c ∧ TriangleEdge a b c e := by
    obtain ⟨cycle, simple, length, through⟩ := cycle_through_edge ax directed member
    obtain ⟨a, b, c, triangle, edges⟩ := triangle_of_cycle simple (onlyTriangles _ simple length)
    exact ⟨a, b, c, triangle, edges e through⟩
  obtain ⟨e, member⟩ := List.exists_mem_of_ne_nil _ nonempty
  obtain ⟨a, b, c, triangle, _⟩ := onTriangle e member
  apply triangle_mediated_acyclic G a b c (triangle_distinct ax triangle) u
  apply keep
  intro f hf
  obtain ⟨x, y, z, another, inside⟩ := onTriangle f hf
  exact unique triangle another f inside

-- Lower bound for the constructive countermodel.
/-- On at most three vertices every possible spatial cycle is a triangle.
Its vertices exhaust the graph, and Axiom 1 fixes the orientation of all its edges. -/
theorem three_vertex_axiom1_acyclic {G : FinTimestampedGraph n} (size : n ≤ 3)
    (ax : SatisfiesAxiom1 G) : SatisfiesAxiom3 G := by
  apply acyclic_of_unique_triangle ax
  · intro c active length
    have lower := cycle_length_ge_three ax active length
    have upper := nodup_fin_length active.2.1
    omega
  · intro a b c x y z triangle other edge inside
    obtain ⟨ab, ac, bc⟩ := triangle_distinct ax triangle
    have covers (v : Fin n) : v ∈ [a, b, c] := by
      by_cases present : v ∈ [a, b, c]
      · exact present
      · have tooMany : ([v, a, b, c] : List (Fin n)).Nodup := by simp [present, ab, ac, bc]
        have bound := nodup_fin_length tooMany
        simp at bound
        omega
    rcases inside with rfl | rfl | rfl
    · exact edge_inside_triangle ax triangle (covers x) (covers y) other.1
    · exact edge_inside_triangle ax triangle (covers y) (covers z) other.2.1
    · exact edge_inside_triangle ax triangle (covers z) (covers x) other.2.2

-- Lower bound for the static countermodel.
/-- On at most four vertices static PUC forces any two directed triangles
sharing an edge to coincide, leaving every closed mediated walk inside one triangle. -/
theorem four_vertex_static_acyclic {G : FinTimestampedGraph n} (size : n ≤ 4)
    (ax : SatisfiesAxiom1 G) (static : SatisfiesStaticAxiom2 G) : SatisfiesAxiom3 G := by
  apply acyclic_of_unique_triangle ax static.1
  intro a b c x y z first second
  obtain ⟨e, inFirst, inSecond⟩ := triangles_share_edge size ax first second
  exact shared_triangle_identical ax static.2 first second inFirst inSecond

-- The four-vertex base uses labels A, B, C, D in that order.
def constructiveBase : FinTimestampedGraph 4 := graphFrom [((2, 0), 1), ((0, 1), 2), ((1, 3), 4)]

-- Add B to C at the constructor height three.
def constructiveFirst : FinTimestampedGraph 4 := insertFiniteChord constructiveBase (1, 2) 3

-- Add D to A at the constructor height five.
def constructiveCountermodel : FinTimestampedGraph 4 := insertFiniteChord constructiveFirst (3, 0) 5

-- Allow reduction through the finite lists in the cycle certificates.
set_option maxRecDepth 4096

-- Exact two-step constructive history on four vertices.
/-- Both specified support paths pass PUC in their own snapshot, and the two
constructor heights are three and five. No step adds a long simple cycle. -/
theorem constructive_four_accretion : SatisfiesConstructiveAxiom2 constructiveCountermodel := by
  have base : SatisfiesConstructiveAxiom2 constructiveBase := by
    refine .base (certify_cycles (by decide)) ?_
    unfold AllSimple2PathsCompliant
    decide
  have afterFirst : SatisfiesConstructiveAxiom2 constructiveFirst := by
    change SatisfiesConstructiveAxiom2 (insertFiniteChord constructiveBase (1, 2)
      (creationHeight constructiveBase 1))
    exact .accrete base 2 0 1 (by decide) (by decide) (by decide) (certify_cycles (by decide))
  change SatisfiesConstructiveAxiom2 (insertFiniteChord constructiveFirst (3, 0)
    (creationHeight constructiveFirst 3))
  exact .accrete afterFirst 0 1 3 (by decide) (by decide) (by decide) (certify_cycles (by decide))

-- Four-vertex constructive attainment.
/-- Three increasing two-edge witnesses give A to C, C to B, and B to A. -/
theorem constructive_four_countermodel :
    SatisfiesAxiom1 constructiveCountermodel ∧ SatisfiesConstructiveAxiom2 constructiveCountermodel ∧
    FinMediated constructiveCountermodel 0 2 ∧ FinMediated constructiveCountermodel 2 1 ∧
    FinMediated constructiveCountermodel 1 0 ∧ Reachable (FinMediated constructiveCountermodel) 0 0 := by
  have ac : FinMediated constructiveCountermodel 0 2 := ⟨[(0, 1), (1, 2)], by decide⟩
  have cb : FinMediated constructiveCountermodel 2 1 := ⟨[(2, 0), (0, 1)], by decide⟩
  have ba : FinMediated constructiveCountermodel 1 0 := ⟨[(1, 3), (3, 0)], by decide⟩
  refine ⟨?_, constructive_four_accretion, ac, cb, ba, .prepend ac (.prepend cb (.single ba))⟩
  unfold SatisfiesAxiom1 DirectedCausalLink TimestampedGraph.toDiGraph
  decide

/-- Axiom 1 alone rules out smaller examples, and the four-vertex accretion attains the bound. -/
theorem least_constructive_countermodel :
    (∀ {n} (G : FinTimestampedGraph n), n < 4 → SatisfiesAxiom1 G → SatisfiesAxiom3 G) ∧
    (∃ G : FinTimestampedGraph 4, SatisfiesAxiom1 G ∧ SatisfiesConstructiveAxiom2 G ∧
      ¬ SatisfiesAxiom3 G) := by
  refine ⟨fun G size ax => three_vertex_axiom1_acyclic (G := G) (by omega) ax, ?_⟩
  obtain ⟨ax, constructed, _, _, _, diagonal⟩ := constructive_four_countermodel
  exact ⟨constructiveCountermodel, ax, constructed, fun acyclic => acyclic 0 diagonal⟩

end QBD.Ch02

#print axioms QBD.Ch02.triangle_mediated_acyclic
#print axioms QBD.Ch02.three_vertex_axiom1_acyclic
#print axioms QBD.Ch02.four_vertex_static_acyclic
#print axioms QBD.Ch02.constructive_four_countermodel
#print axioms QBD.Ch02.least_constructive_countermodel
