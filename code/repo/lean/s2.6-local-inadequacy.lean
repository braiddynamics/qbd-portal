namespace LocalInadequacy

variable {n : Nat} {V : Type}

-- Ordered pairs are permitted regardless of reciprocity or repeated endpoints.
abbrev Edge (V : Type) := V × V

-- Each pair of finite vertices is either absent or has a natural-number height.
structure TimestampedGraph (n : Nat) where
  heightAt : Edge (Fin n) → Option Nat

-- A present height marks an active directed edge.
def TimestampedGraph.edges (G : TimestampedGraph n) (e : Edge (Fin n)) : Prop :=
  (G.heightAt e).isSome = true

-- The total height map is read only on active edges.
def TimestampedGraph.height (G : TimestampedGraph n) (e : Edge (Fin n)) : Nat :=
  (G.heightAt e).getD 0

-- Edge membership in a raw snapshot is decidable.
instance (G : TimestampedGraph n) (e : Edge (Fin n)) : Decidable (G.edges e) :=
  inferInstanceAs (Decidable ((G.heightAt e).isSome = true))

-- The finite vertex listing decides universal vertex predicates.
local instance finForallDecidable (P : Fin n → Prop) [DecidablePred P] :
    Decidable (∀ v, P v) :=
  decidable_of_iff (∀ v ∈ List.finRange n, P v)
    ⟨fun all v => all v (List.mem_finRange v), fun all v _ => all v⟩

-- Evaluate explicit finite tables of directed edges with heights.
def graphFrom (edges : List (Edge (Fin n) × Nat)) : TimestampedGraph n where
  heightAt := fun e => (edges.find? (fun row => decide (row.1 = e))).map Prod.snd

-- Insert a proposed edge, keeping all other height entries unchanged.
def insertChord (G : TimestampedGraph n) (chord : Edge (Fin n)) (h : Nat) : TimestampedGraph n where
  heightAt := fun e => if e = chord then some h else G.heightAt e

-- Compute one plus the old incoming maximum at the chord source, including zero.
def creationHeight (G : TimestampedGraph n) (source : Fin n) : Nat :=
  1 + ((List.finRange n).filterMap (fun x => G.heightAt (x, source))).max?.getD 0

-- A directed edge list connects the specified start and finish.
def DirectedEdgePath (E : Edge V → Prop) (start finish : V) : List (Edge V) → Prop
  | [] => start = finish
  | e :: rest => E e ∧ e.1 = start ∧ DirectedEdgePath E e.2 finish rest

-- Directedness is decided by successive edge and endpoint tests.
private def directedPathDecidable [DecidableEq V] (E : Edge V → Prop) [DecidablePred E]
    (start finish : V) (path : List (Edge V)) : Decidable (DirectedEdgePath E start finish path) :=
  match path with
  | [] => inferInstanceAs (Decidable (start = finish))
  | e :: rest =>
    letI := directedPathDecidable E e.2 finish rest
    inferInstanceAs (Decidable (E e ∧ e.1 = start ∧ DirectedEdgePath E e.2 finish rest))

-- Use the recursive directedness decision when deciding finite path predicates.
local instance [DecidableEq V] (E : Edge V → Prop) [DecidablePred E]
    (a b : V) (path : List (Edge V)) : Decidable (DirectedEdgePath E a b path) :=
  directedPathDecidable E a b path

-- Strictly increasing heights are expressed pairwise on the edge list.
def IsEdgePathMonotone (H : Edge V → Nat) (path : List (Edge V)) : Prop :=
  path.Pairwise (fun e next => H e < H next)

-- The visited vertices of a simple edge path are distinct.
def IsSimple (start : V) (path : List (Edge V)) : Prop :=
  (start :: path.map Prod.snd).Nodup

-- Build an edge path from a start vertex and its successive destinations.
def edgesFrom (start : V) : List V → List (Edge V)
  | [] => []
  | next :: rest => (start, next) :: edgesFrom next rest

-- Close the vertex list back to its initial vertex.
def cycleEdges : List V → List (Edge V)
  | [] => []
  | start :: rest => edgesFrom start (rest ++ [start])

-- A cycle lists distinct vertices before the closing edge returns to its start.
def IsSimpleCycle (G : TimestampedGraph n) (vertices : List (Fin n)) : Prop :=
  vertices ≠ [] ∧ vertices.Nodup ∧ ∀ e ∈ cycleEdges vertices, G.edges e

-- Simplicity and edge presence are finite tests on an explicit cycle.
local instance (G : TimestampedGraph n) (vertices : List (Fin n)) :
    Decidable (IsSimpleCycle G vertices) := by
  unfold IsSimpleCycle
  infer_instance

-- The three vertices of a simple two-path are pairwise distinct.
def ThreeDistinct (v w u : V) : Prop := v ≠ w ∧ v ≠ u ∧ w ≠ u

-- Distinctness on a finite support is decidable.
local instance [DecidableEq V] (v w u : V) : Decidable (ThreeDistinct v w u) := by
  unfold ThreeDistinct
  infer_instance

-- PUC tests the specified path, rules out a direct bypass, and enforces a unique middle vertex.
def IsCompliant2Path (G : TimestampedGraph n) (v w u : Fin n) : Prop :=
  G.edges (v, w) ∧ G.edges (w, u) ∧ ¬ G.edges (v, u) ∧
    (∀ z, G.edges (v, z) ∧ G.edges (z, u) → z = w)

-- PUC on a finite snapshot checks all possible middle vertices.
local instance (G : TimestampedGraph n) (v w u : Fin n) :
    Decidable (IsCompliant2Path G v w u) := by
  unfold IsCompliant2Path
  infer_instance

-- Every simple two-path passes the same PUC test.
def AllSimple2PathsCompliant (G : TimestampedGraph n) : Prop :=
  ∀ v w u, ThreeDistinct v w u → G.edges (v, w) → G.edges (w, u) → IsCompliant2Path G v w u

-- Axiom 1 combines irreflexivity and asymmetry on active edges.
def SatisfiesAxiom1 (G : TimestampedGraph n) : Prop :=
  ∀ u v, G.edges (u, v) → u ≠ v ∧ ¬ G.edges (v, u)

-- The static diagnostic allows only triangles among cycles of length at least two.
def SatisfiesStaticAxiom2 (G : TimestampedGraph n) : Prop :=
  (∀ cycle, IsSimpleCycle G cycle → 2 ≤ cycle.length → cycle.length = 3) ∧
    AllSimple2PathsCompliant G

-- Constructive accretion starts without multivertex cycles and forbids newly created long cycles.
inductive SatisfiesConstructiveAxiom2 : TimestampedGraph n → Prop where
  | base {G} (noCycle : ∀ c, IsSimpleCycle G c → 2 ≤ c.length → False)
      (puc : AllSimple2PathsCompliant G) : SatisfiesConstructiveAxiom2 G
  | accrete {G} (old : SatisfiesConstructiveAxiom2 G) (v w u : Fin n)
      (distinct : ThreeDistinct v w u) (puc : IsCompliant2Path G v w u)
      (fresh : ¬ G.edges (u, v))
      (noNewLong : ∀ c, IsSimpleCycle (insertChord G (u, v) (creationHeight G u)) c →
        (u, v) ∈ cycleEdges c → 4 ≤ c.length → False) :
      SatisfiesConstructiveAxiom2 (insertChord G (u, v) (creationHeight G u))

-- A mediated witness is an increasing simple path of at least two edges.
def IsMediatedPath (G : TimestampedGraph n) (a b : Fin n) (path : List (Edge (Fin n))) : Prop :=
  2 ≤ path.length ∧ DirectedEdgePath G.edges a b path ∧
    IsEdgePathMonotone G.height path ∧ IsSimple a path

-- Mediation is existence of a qualifying path, independently of the finite enumeration.
def Mediated (G : TimestampedGraph n) (a b : Fin n) : Prop :=
  ∃ path, IsMediatedPath G a b path

-- A weak witness keeps the same endpoint, length, and simplicity conditions.
def IsWeakMediatedPath (G : TimestampedGraph n) (a b : Fin n) (path : List (Edge (Fin n))) : Prop :=
  2 ≤ path.length ∧ DirectedEdgePath G.edges a b path ∧
    path.Pairwise (fun e f => G.height e ≤ G.height f) ∧ IsSimple a path

-- Weak mediation uses nondecreasing heights.
def MediatedWeak (G : TimestampedGraph n) (a b : Fin n) : Prop :=
  ∃ path, IsWeakMediatedPath G a b path

-- Nonempty reachability closes a relation under composition.
inductive Closure (R : V → V → Prop) : V → V → Prop where
  | one {a b} : R a b → Closure R a b
  | cons {a b c} : R a b → Closure R b c → Closure R a c

-- Axiom 3 excludes diagonals in the nonempty mediated closure.
def SatisfiesAxiom3 (G : TimestampedGraph n) : Prop := ∀ x, ¬ Closure (Mediated G) x x

-- Enumerate distinct vertex lists up to a finite length bound.
private def vertexLists (n : Nat) : Nat → List (List (Fin n))
  | 0 => [[]]
  | bound + 1 => [] :: (List.finRange n).flatMap (fun v =>
      ((vertexLists n bound).filter (fun rest => decide (v ∉ rest))).map (v :: ·))

-- Completeness of bounded vertex lists.
/-- Each distinct vertex list occurs in the enumeration at every bound at least its length. -/
private theorem mem_vertexLists {bound : Nat} {path : List (Fin n)} (len : path.length ≤ bound)
    (distinct : path.Nodup) :
    path ∈ vertexLists n bound := by
  induction bound generalizing path with
  | zero =>
    have empty := List.length_eq_zero_iff.mp (Nat.eq_zero_of_le_zero len)
    simp [empty, vertexLists]
  | succ bound ih =>
    cases path with
    | nil => simp [vertexLists]
    | cons v rest =>
      obtain ⟨fresh, tailDistinct⟩ := List.nodup_cons.mp distinct
      exact List.mem_cons_of_mem _ (List.mem_flatMap.mpr ⟨v, List.mem_finRange v,
        List.mem_map.mpr ⟨rest, List.mem_filter.mpr
          ⟨ih (by simpa using len) tailDistinct, decide_eq_true fresh⟩, rfl⟩⟩)

-- A distinct vertex list cannot exceed the vertex count.
/-- Every listed vertex belongs to the full enumeration of the finite support. -/
private theorem nodup_length_le {vertices : List (Fin n)} (simple : vertices.Nodup) :
    vertices.length ≤ n := by
  simpa using simple.length_le_of_subset (fun v _ => List.mem_finRange v)

-- Lift a finite check to all simple cycles.
/-- Every simple cycle is among the vertex lists of length at most the support size. -/
private theorem certify_cycles {G : TimestampedGraph n} {P : List (Fin n) → Prop}
    [DecidablePred P]
    (check : (vertexLists n n).all (fun c => decide (IsSimpleCycle G c → P c)) = true) :
    ∀ c, IsSimpleCycle G c → P c :=
  fun c simple => of_decide_eq_true
    (List.all_eq_true.mp check c (mem_vertexLists (nodup_length_le simple.2.1) simple.2.1)) simple

-- A directed edge list can be recovered from its visited destinations.
/-- Every directed edge path is enumerated by its start and its list of targets. -/
private theorem edgesFrom_rebuild {E : Edge V → Prop} {a b : V} {path : List (Edge V)}
    (directed : DirectedEdgePath E a b path) : edgesFrom a (path.map Prod.snd) = path := by
  induction path generalizing a with
  | nil => rfl
  | cons e rest ih =>
    obtain ⟨_, source, tail⟩ := directed
    rw [← source]
    change (e.1, e.2) :: edgesFrom e.2 (rest.map Prod.snd) = e :: rest
    rw [ih tail]

-- Directed concatenation preserves the shared endpoint.
/-- Concatenating two directed walks with matching endpoints gives a directed walk. -/
private theorem directed_append {E : Edge V → Prop} {a b c : V} {p q : List (Edge V)}
    (left : DirectedEdgePath E a b p) (right : DirectedEdgePath E b c q) :
    DirectedEdgePath E a c (p ++ q) := by
  induction p generalizing a with
  | nil => exact left.symm ▸ right
  | cons e rest ih => exact ⟨left.1, left.2.1, ih left.2.2⟩

-- Directed splitting recovers a shared endpoint.
/-- At each list boundary the prefix's endpoint is the suffix's starting vertex. -/
private theorem directed_split {E : Edge V → Prop} {a b : V} {p q : List (Edge V)}
    (path : DirectedEdgePath E a b (p ++ q)) :
    ∃ mid, DirectedEdgePath E a mid p ∧ DirectedEdgePath E mid b q := by
  induction p generalizing a with
  | nil => exact ⟨a, rfl, path⟩
  | cons e rest ih =>
    obtain ⟨mid, left, right⟩ := ih path.2.2
    exact ⟨mid, ⟨path.1, path.2.1, left⟩, right⟩

-- Membership and the endpoint of a directed walk.
/-- The final vertex occurs in the vertex list, including in the targets if there is an edge. -/
private theorem finish_mem {E : Edge V → Prop} {a b : V} {p : List (Edge V)}
    (path : DirectedEdgePath E a b p) : b ∈ a :: p.map Prod.snd := by
  induction p generalizing a with
  | nil => exact List.mem_cons.mpr (Or.inl path.symm)
  | cons e rest ih => exact List.mem_cons_of_mem _ (ih path.2.2)

-- The endpoint is an edge target in a nonempty directed walk.
/-- The last vertex of a nonempty walk belongs to the list of edge targets. -/
private theorem finish_mem_targets {E : Edge V → Prop} {a b : V} {p : List (Edge V)}
    (path : DirectedEdgePath E a b p) (nonempty : p ≠ []) : b ∈ p.map Prod.snd := by
  cases p with
  | nil => exact False.elim (nonempty rfl)
  | cons e rest => exact finish_mem path.2.2

-- Irreflexivity of effective influence.
/-- The targets of a nonempty simple path cannot contain its starting vertex. -/
theorem mediated_irreflexive (G : TimestampedGraph n) : ∀ u, ¬ Mediated G u u := by
  rintro u ⟨path, length, directed, _, simple⟩
  exact (List.nodup_cons.mp simple).1
    (finish_mem_targets directed (List.length_pos_iff.mp (by omega)))

-- Interior splits of mediated witnesses.
/-- Any decomposition into positive-length pieces yields simple increasing subpaths,
with a strictly increasing comparison between the terminal and initial edges at the join. -/
theorem mediated_interior_split {G : TimestampedGraph n} {a b : Fin n}
    {left right : List (Edge (Fin n))} (leftNonempty : left ≠ []) (rightNonempty : right ≠ [])
    (witness : IsMediatedPath G a b (left ++ right)) :
    ∃ mid last first, DirectedEdgePath G.edges a mid left ∧ DirectedEdgePath G.edges mid b right ∧
      IsSimple a left ∧ IsSimple mid right ∧
      IsEdgePathMonotone G.height left ∧ IsEdgePathMonotone G.height right ∧
      left.getLast? = some last ∧ right.head? = some first ∧ G.height last < G.height first := by
  obtain ⟨_, directed, monotone, simple⟩ := witness
  obtain ⟨mid, leftPath, rightPath⟩ := directed_split directed
  have allDistinct : ((a :: left.map Prod.snd) ++ right.map Prod.snd).Nodup := by
    simpa [IsSimple] using simple
  obtain ⟨leftSimple, rightTargets, disjoint⟩ := List.nodup_append.mp allDistinct
  have rightSimple : IsSimple mid right := List.nodup_cons.mpr
    ⟨fun overlap => disjoint mid (List.mem_cons_of_mem _ (finish_mem_targets leftPath leftNonempty))
      mid overlap rfl, rightTargets⟩
  obtain ⟨leftMono, rightMono, across⟩ := List.pairwise_append.mp monotone
  let last := left.getLast leftNonempty
  let first := right.head rightNonempty
  exact ⟨mid, last, first, leftPath, rightPath, leftSimple, rightSimple, leftMono, rightMono,
    List.getLast?_eq_some_getLast leftNonempty, List.head?_eq_some_head rightNonempty,
    across last (List.getLast_mem _) first (List.head_mem _)⟩

-- Splitting at an arbitrary interior edge count.
/-- Taking and dropping any positive number of edges less than the witness length
gives the two nonempty simple increasing subpaths and the strict join comparison. -/
theorem mediated_split_at {G : TimestampedGraph n} {a b : Fin n} {p : List (Edge (Fin n))}
    (witness : IsMediatedPath G a b p) {j : Nat} (positive : 0 < j) (inside : j < p.length) :
    let left := p.take j
    let right := p.drop j
    ∃ mid last first, left ≠ [] ∧ right ≠ [] ∧
      DirectedEdgePath G.edges a mid left ∧ DirectedEdgePath G.edges mid b right ∧
      IsSimple a left ∧ IsSimple mid right ∧
      IsEdgePathMonotone G.height left ∧ IsEdgePathMonotone G.height right ∧
      left.getLast? = some last ∧ right.head? = some first ∧ G.height last < G.height first := by
  have left : p.take j ≠ [] := List.length_pos_iff.mp (by
    rw [List.length_take]
    omega)
  have right : p.drop j ≠ [] := List.length_pos_iff.mp (by
    rw [List.length_drop]
    omega)
  have splitWitness : IsMediatedPath G a b (p.take j ++ p.drop j) := by
    rw [List.take_append_drop]
    exact witness
  obtain ⟨mid, last, first, properties⟩ := mediated_interior_split left right splitWitness
  exact ⟨mid, last, first, left, right, properties⟩

-- Monotonicity bounds the height of every edge by its terminal height.
/-- Every earlier edge has smaller height and the final edge has equal height. -/
private theorem height_le_last {H : Edge V → Nat} {path : List (Edge V)} {last : Edge V}
    (mono : IsEdgePathMonotone H path) (ending : path.getLast? = some last) :
    ∀ e ∈ path, H e ≤ H last := by
  obtain ⟨pre, rfl⟩ := List.getLast?_eq_some_iff.mp ending
  intro e member
  rcases List.mem_append.mp member with inside | lastOnly
  · exact Nat.le_of_lt ((List.pairwise_append.mp mono).2.2 e inside last (by simp))
  · simpa using (show H e ≤ H last from (List.mem_singleton.mp lastOnly).symm ▸ Nat.le_refl _)

-- Monotonicity bounds every edge below by the initial height.
/-- The initial height is a lower bound for every later edge's height. -/
private theorem first_height_le {H : Edge V → Nat} {path : List (Edge V)} {first : Edge V}
    (mono : IsEdgePathMonotone H path) (starting : path.head? = some first) :
    ∀ e ∈ path, H first ≤ H e := by
  cases path with
  | nil => simp at starting
  | cons e rest =>
    have eq : e = first := by simpa using starting
    subst e
    exact List.forall_mem_cons.mpr ⟨Nat.le_refl _, fun next member =>
      Nat.le_of_lt ((List.pairwise_cons.mp mono).1 next member)⟩

-- Strict concatenation at a simple join.
/-- Positive-length simple increasing paths join to a mediated witness when their
only common vertex is the join and the heights strictly increase across it. -/
theorem mediated_strict_join {G : TimestampedGraph n} {a mid b : Fin n}
    {left right : List (Edge (Fin n))} {last first : Edge (Fin n)}
    (leftPath : DirectedEdgePath G.edges a mid left) (rightPath : DirectedEdgePath G.edges mid b right)
    (leftSimple : IsSimple a left) (rightSimple : IsSimple mid right)
    (leftMono : IsEdgePathMonotone G.height left) (rightMono : IsEdgePathMonotone G.height right)
    (common : ∀ z, z ∈ a :: left.map Prod.snd → z ∈ mid :: right.map Prod.snd → z = mid)
    (ending : left.getLast? = some last) (starting : right.head? = some first)
    (increases : G.height last < G.height first) :
    IsMediatedPath G a b (left ++ right) := by
  have leftLength := List.length_pos_iff.mpr (List.ne_nil_of_mem (List.mem_of_getLast? ending))
  have rightLength := List.length_pos_iff.mpr (List.ne_nil_of_mem (List.mem_of_head? starting))
  refine ⟨by simp only [List.length_append]; omega, directed_append leftPath rightPath, ?_, ?_⟩
  · exact List.pairwise_append.mpr ⟨leftMono, rightMono, fun e he f hf =>
      Nat.lt_of_le_of_lt (height_le_last leftMono ending e he)
        (Nat.lt_of_lt_of_le increases (first_height_le rightMono starting f hf))⟩
  · have combined : ((a :: left.map Prod.snd) ++ right.map Prod.snd).Nodup :=
      List.nodup_append.mpr ⟨leftSimple, (List.nodup_cons.mp rightSimple).2, fun z hz y hy eq => by
        subst y
        have join := common z hz (List.mem_cons_of_mem _ hy)
        exact (List.nodup_cons.mp rightSimple).1 (join ▸ hy)⟩
    simpa [IsSimple] using combined

-- Strict comparisons imply weak comparisons on the same witnesses.
/-- Every strictly increasing simple witness also witnesses nondecreasing mediation. -/
theorem mediated_implies_weak {G : TimestampedGraph n} {a b : Fin n}
    (arrow : Mediated G a b) : MediatedWeak G a b := by
  obtain ⟨p, length, directed, mono, simple⟩ := arrow
  exact ⟨p, length, directed, List.Pairwise.imp (fun lt => Nat.le_of_lt lt) mono, simple⟩

-- Closure preserves strictly increasing rankings.
/-- A nonempty chain strictly increases any ranking that increases at each step. -/
private theorem closure_rank {R : V → V → Prop} (rank : V → Nat)
    (ordered : ∀ {a b}, R a b → rank a < rank b) {a b : V}
    (chain : Closure R a b) : rank a < rank b := by
  induction chain with
  | one step => exact ordered step
  | cons step _ ih => exact Nat.lt_trans (ordered step) ih

-- The event graph of a strict history order is acyclic.
/-- Every nonempty dependency chain remains inside the transitive strict order. -/
theorem event_dependency_acyclic (prec D : V → V → Prop)
    (transitive : ∀ {a b c}, prec a b → prec b c → prec a c)
    (irreflexive : ∀ a, ¬ prec a a) (included : ∀ {a b}, D a b → prec a b) :
    ∀ a, ¬ Closure D a a := by
  have order {a b} (chain : Closure D a b) : prec a b := by
    induction chain with
    | one step => exact included step
    | cons step _ ih => exact transitive (included step) ih
  exact fun a chain => irreflexive a (order chain)

-- The three directed edges of one triangle.
def TriangleEdge (a b c : V) (e : Edge V) : Prop :=
  e = (a, b) ∨ e = (b, c) ∨ e = (c, a)

-- A directed triangle has all three cyclic edges active.
def Triangle (G : TimestampedGraph n) (a b c : Fin n) : Prop :=
  G.edges (a, b) ∧ G.edges (b, c) ∧ G.edges (c, a)

-- Mediation restricted to a specified set of edges keeps the original heights.
def MediatedOn (G : TimestampedGraph n) (allowed : Edge (Fin n) → Prop) (a b : Fin n) : Prop :=
  ∃ p, IsMediatedPath G a b p ∧ ∀ e ∈ p, allowed e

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
private theorem cycle_through_edge {G : TimestampedGraph n} (ax : SatisfiesAxiom1 G)
    {a : Fin n} {p : List (Edge (Fin n))} (walk : DirectedEdgePath G.edges a a p)
    {e : Edge (Fin n)} (member : e ∈ p) :
    ∃ c, IsSimpleCycle G c ∧ 2 ≤ c.length ∧ e ∈ cycleEdges c := by
  obtain ⟨pre, tail, rfl⟩ := List.append_of_mem member
  obtain ⟨mid, before, present, source, after⟩ := directed_split walk
  have returnWalk : DirectedEdgePath G.edges e.2 e.1 (tail ++ pre) :=
    directed_append after (source.symm ▸ before)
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
  have rebuild := edgesFrom_rebuild returns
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
private theorem cycle_length_ge_three {G : TimestampedGraph n} (ax : SatisfiesAxiom1 G)
    {c : List (Fin n)} (simple : IsSimpleCycle G c) (length : 2 ≤ c.length) :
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
private theorem triangle_of_cycle {G : TimestampedGraph n} {c : List (Fin n)}
    (simple : IsSimpleCycle G c) (length : c.length = 3) :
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
private theorem expand_chain {G : TimestampedGraph n} {a b : Fin n}
    (chain : Closure (Mediated G) a b) :
    ∃ p, p ≠ [] ∧ DirectedEdgePath G.edges a b p ∧
      ∀ allowed, (∀ e ∈ p, allowed e) → Closure (MediatedOn G allowed) a b := by
  induction chain with
  | one step =>
    obtain ⟨p, witness⟩ := step
    have length := witness.1
    exact ⟨p, List.length_pos_iff.mp (by omega), witness.2.1,
      fun allowed includeAll => .one ⟨p, witness, includeAll⟩⟩
  | cons first _ ih =>
    obtain ⟨p, witness⟩ := first
    obtain ⟨q, ne, directed, remaining⟩ := ih
    exact ⟨p ++ q, by simp [ne], directed_append witness.2.1 directed,
      fun allowed includeAll => .cons ⟨p, witness, fun e he => includeAll e (List.mem_append_left q he)⟩
        (remaining allowed (fun e he => includeAll e (List.mem_append_right p he)))⟩

-- Triangle vertices are distinct under Axiom 1.
/-- Distinctness follows from the presence of all three cyclic directed edges. -/
private theorem triangle_distinct {G : TimestampedGraph n} {a b c : Fin n}
    (ax : SatisfiesAxiom1 G) (triangle : Triangle G a b c) : ThreeDistinct a b c :=
  ⟨(ax _ _ triangle.1).1, (ax _ _ triangle.2.2).1.symm, (ax _ _ triangle.2.1).1⟩

-- The orientation on any pair of triangle vertices is forced.
/-- Axiom 1 rules out the reverse of every triangle edge as well as each loop. -/
private theorem edge_inside_triangle {G : TimestampedGraph n} {a b c x y : Fin n}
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
private theorem rotate_triangle {G : TimestampedGraph n} {a b c x y : Fin n}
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
private theorem shared_triangle_identical {G : TimestampedGraph n}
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
private theorem triangles_share_edge {G : TimestampedGraph n} (size : n ≤ 4)
    (ax : SatisfiesAxiom1 G) {a b c x y z : Fin n} (first : Triangle G a b c)
    (second : Triangle G x y z) :
    ∃ e, TriangleEdge a b c e ∧ TriangleEdge x y z e := by
  obtain ⟨ab, ac, bc⟩ := triangle_distinct ax first
  obtain ⟨xy, xz, yz⟩ := triangle_distinct ax second
  have oneOutside (s t : Fin n) (hs : s ∉ [a, b, c]) (ht : t ∉ [a, b, c])
      (ne : s ≠ t) : False := by
    have distinct : ([s, t, a, b, c] : List (Fin n)).Nodup := by
      simp [hs, ht, ne, ab, ac, bc]
    have bound := nodup_length_le distinct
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
private theorem triangle_mediated_cases {G : TimestampedGraph n} {a b c x y : Fin n}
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
    ∀ x, ¬ Closure R x x := by
  let rank (v : Fin n) : Nat := if v = s then 0 else if v = m then 1 else 2
  have up {a b} (edge : R a b) : rank a < rank b := by
    obtain ⟨sm, st, mt⟩ := distinct
    rcases included edge with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · simp [rank, sm.symm]
    · simp [rank, sm.symm, st.symm, mt.symm]
  exact fun x loop => Nat.lt_irrefl _ (closure_rank rank up loop)

-- A triangle's mediated closure is acyclic for all heights.
/-- The three possible comparisons cannot all hold around a triangle. The two
remaining arrows form at most a directed chain, which has acyclic closure. -/
theorem triangle_mediated_acyclic (G : TimestampedGraph n) (a b c : Fin n)
    (distinct : ThreeDistinct a b c) : ∀ x, ¬ Closure (MediatedOn G (TriangleEdge a b c)) x x := by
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
private theorem acyclic_of_unique_triangle {G : TimestampedGraph n} (ax : SatisfiesAxiom1 G)
    (onlyTriangles : ∀ c, IsSimpleCycle G c → 2 ≤ c.length → c.length = 3)
    (unique : ∀ {a b c x y z}, Triangle G a b c → Triangle G x y z →
      ∀ e, TriangleEdge x y z e → TriangleEdge a b c e) :
    ∀ u, ¬ Closure (Mediated G) u u := by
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
theorem three_vertex_axiom1_acyclic {G : TimestampedGraph n} (size : n ≤ 3)
    (ax : SatisfiesAxiom1 G) : SatisfiesAxiom3 G := by
  apply acyclic_of_unique_triangle ax
  · intro c active length
    have lower := cycle_length_ge_three ax active length
    have upper := nodup_length_le active.2.1
    omega
  · intro a b c x y z triangle other edge inside
    obtain ⟨ab, ac, bc⟩ := triangle_distinct ax triangle
    have covers (v : Fin n) : v ∈ [a, b, c] := by
      by_cases present : v ∈ [a, b, c]
      · exact present
      · have tooMany : ([v, a, b, c] : List (Fin n)).Nodup := by simp [present, ab, ac, bc]
        have bound := nodup_length_le tooMany
        simp at bound
        omega
    rcases inside with rfl | rfl | rfl
    · exact edge_inside_triangle ax triangle (covers x) (covers y) other.1
    · exact edge_inside_triangle ax triangle (covers y) (covers z) other.2.1
    · exact edge_inside_triangle ax triangle (covers z) (covers x) other.2.2

-- Lower bound for the static countermodel.
/-- On at most four vertices static PUC forces any two directed triangles
sharing an edge to coincide, leaving every closed mediated walk inside one triangle. -/
theorem four_vertex_static_acyclic {G : TimestampedGraph n} (size : n ≤ 4)
    (ax : SatisfiesAxiom1 G) (static : SatisfiesStaticAxiom2 G) : SatisfiesAxiom3 G := by
  apply acyclic_of_unique_triangle ax static.1
  intro a b c x y z first second
  obtain ⟨e, inFirst, inSecond⟩ := triangles_share_edge size ax first second
  exact shared_triangle_identical ax static.2 first second inFirst inSecond

-- The finite tests for explicit strict and weak path witnesses.
local instance (G : TimestampedGraph n) (a b : Fin n) (p : List (Edge (Fin n))) :
    Decidable (IsMediatedPath G a b p) := by
  unfold IsMediatedPath IsSimple IsEdgePathMonotone
  infer_instance

-- Nondecreasing heights are decided on an explicit path.
local instance (G : TimestampedGraph n) (a b : Fin n) (p : List (Edge (Fin n))) :
    Decidable (IsWeakMediatedPath G a b p) := by
  unfold IsWeakMediatedPath IsSimple
  infer_instance

-- Decide weak mediation using the complete enumeration of distinct destination lists.
local instance (G : TimestampedGraph n) (a b : Fin n) : Decidable (MediatedWeak G a b) :=
  decidable_of_iff
    (∃ ds ∈ vertexLists n (n - 1), IsWeakMediatedPath G a b (edgesFrom a ds))
    ⟨fun ⟨ds, _, witness⟩ => ⟨edgesFrom a ds, witness⟩, fun ⟨p, witness⟩ => by
      have bound := nodup_length_le (vertices := a :: p.map Prod.snd) witness.2.2.2
      have short : (p.map Prod.snd).length ≤ n - 1 := by simp only [List.length_cons] at bound; omega
      exact ⟨p.map Prod.snd, mem_vertexLists short (List.nodup_cons.mp witness.2.2.2).2,
        (edgesFrom_rebuild witness.2.1).symm ▸ witness⟩⟩

-- The outward equal-height two-path.
def equalHeightPath : TimestampedGraph 3 := graphFrom [((0, 1), 0), ((1, 2), 0)]

-- The increasing-height square from §2.6.4.
def reflexivitySquare : TimestampedGraph 4 :=
  graphFrom [((0, 1), 1), ((1, 2), 2), ((2, 3), 3), ((3, 0), 4)]

-- The three spatial edges and their associated creation occurrences.
def triangleSupport (occurrence : Fin 3) : Edge (Fin 3) :=
  (occurrence, ⟨(occurrence.val + 1) % 3, by omega⟩)

-- The creation height belongs to the occurrence, indexed separately from the spatial walk.
def triangleEventHeight (occurrence : Fin 3) : Nat := occurrence.val + 1

-- Event precedence is strict order by creation height.
def triangleEventOrder (first second : Fin 3) : Prop :=
  triangleEventHeight first < triangleEventHeight second

-- The event dependencies use the first two successive creation pairs.
def triangleEventDependency (first second : Fin 3) : Prop :=
  (first = 0 ∧ second = 1) ∨ (first = 1 ∧ second = 2)

-- The spatial snapshot for the creation-event example.
def spatialTriangle : TimestampedGraph 3 := graphFrom [((0, 1), 1), ((1, 2), 2), ((2, 0), 3)]

-- The four-vertex base uses labels A, B, C, D in that order.
def constructiveBase : TimestampedGraph 4 := graphFrom [((2, 0), 1), ((0, 1), 2), ((1, 3), 4)]

-- Add B to C at the constructor height three.
def constructiveFirst : TimestampedGraph 4 := insertChord constructiveBase (1, 2) 3

-- Add D to A at the constructor height five.
def constructiveCountermodel : TimestampedGraph 4 := insertChord constructiveFirst (3, 0) 5

-- The butterfly uses vertex order A, Z, D, C, B.
def butterflyBase : TimestampedGraph 5 :=
  graphFrom [((0, 1), 1), ((1, 2), 2), ((2, 3), 3), ((1, 4), 5)]

-- Add C to Z at the constructor height four.
def butterflyFirst : TimestampedGraph 5 := insertChord butterflyBase (3, 1) 4

-- Add B to A at the constructor height six to complete the butterfly.
def butterfly : TimestampedGraph 5 := insertChord butterflyFirst (4, 0) 6

-- Weak filtering is strictly weaker even when both closures are acyclic.
/-- The only weak arrow is 0 to 2, while equal heights exclude every strict arrow. -/
theorem strict_weak_timestamp_example :
    (∀ a b, ¬ Mediated equalHeightPath a b) ∧
    (∀ a b, MediatedWeak equalHeightPath a b ↔ a = 0 ∧ b = 2) ∧
    SatisfiesAxiom3 equalHeightPath ∧ (∀ a, ¬ Closure (MediatedWeak equalHeightPath) a a) ∧
    Mediated equalHeightPath ≠ MediatedWeak equalHeightPath := by
  have weak : ∀ a b, MediatedWeak equalHeightPath a b ↔ a = 0 ∧ b = 2 := by decide
  have uniform (a b : Fin 3) : equalHeightPath.height (a, b) = 0 := by
    have all : ∀ a b : Fin 3, equalHeightPath.height (a, b) = 0 := by decide
    exact all a b
  have empty (a b : Fin 3) : ¬ Mediated equalHeightPath a b := by
    rintro ⟨p, length, _, mono, _⟩
    rcases p with _ | ⟨first, _ | ⟨second, rest⟩⟩
    · simp at length
    · simp at length
    have comparison := (List.pairwise_cons.mp mono).1 second (by simp)
    rw [uniform first.1 first.2, uniform second.1 second.2] at comparison
    exact Nat.lt_irrefl _ comparison
  refine ⟨empty, weak, ?_, ?_, ?_⟩
  · intro a loop
    cases loop with
    | one step => exact empty _ _ step
    | cons first _ => exact empty _ _ first
  · have increases {a b} (arrow : MediatedWeak equalHeightPath a b) : a.val < b.val := by
      obtain ⟨rfl, rfl⟩ := (weak a b).mp arrow
      decide
    exact fun a loop => Nat.lt_irrefl _ (closure_rank Fin.val increases loop)
  · intro eq
    have arrow := (weak 0 2).mpr ⟨rfl, rfl⟩
    exact empty 0 2 (eq.symm ▸ arrow)

-- The timestamped square has a closure diagonal.
/-- The two perimeter halves witness mutual influence although direct mediated self-pairs are impossible. -/
theorem square_closure_reflexive :
    (∀ x, ¬ Mediated reflexivitySquare x x) ∧ Mediated reflexivitySquare 0 2 ∧
      Mediated reflexivitySquare 2 0 ∧ Closure (Mediated reflexivitySquare) 0 0 := by
  have forward : Mediated reflexivitySquare 0 2 := ⟨[(0, 1), (1, 2)], by decide⟩
  have back : Mediated reflexivitySquare 2 0 := ⟨[(2, 3), (3, 0)], by decide⟩
  exact ⟨mediated_irreflexive _, forward, back, .cons forward (.one back)⟩

-- The spatial triangle and a strict order on its creation events coexist.
/-- The three spatial edges form a simple cycle. Their distinct creation occurrences
have heights 1, 2, 3, with the two forward dependencies and no reverse precedence. -/
theorem spatial_triangle_event_acyclic :
    IsSimpleCycle spatialTriangle [0, 1, 2] ∧
    (∀ e, spatialTriangle.height (triangleSupport e) = triangleEventHeight e) ∧
    triangleEventOrder 0 1 ∧ triangleEventOrder 1 2 ∧ ¬ triangleEventOrder 2 0 ∧
    (∀ a, ¬ Closure triangleEventDependency a a) := by
  refine ⟨by decide, by decide, ?_, ?_, ?_, ?_⟩
  · change 1 < 2
    decide
  · change 2 < 3
    decide
  · change ¬ 3 < 1
    decide
  · apply event_dependency_acyclic triangleEventOrder triangleEventDependency
    · exact fun h h' => Nat.lt_trans h h'
    · exact fun a => Nat.lt_irrefl (triangleEventHeight a)
    · rintro a b (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
      · change 1 < 2
        decide
      · change 2 < 3
        decide

section AccretionCertificates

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
    change SatisfiesConstructiveAxiom2 (insertChord constructiveBase (1, 2)
      (creationHeight constructiveBase 1))
    exact .accrete base 2 0 1 (by decide) (by decide) (by decide) (certify_cycles (by decide))
  change SatisfiesConstructiveAxiom2 (insertChord constructiveFirst (3, 0)
    (creationHeight constructiveFirst 3))
  exact .accrete afterFirst 0 1 3 (by decide) (by decide) (by decide) (certify_cycles (by decide))

-- Four-vertex constructive attainment.
/-- Three increasing two-edge witnesses give A to C, C to B, and B to A. -/
theorem constructive_four_countermodel :
    SatisfiesAxiom1 constructiveCountermodel ∧ SatisfiesConstructiveAxiom2 constructiveCountermodel ∧
    Mediated constructiveCountermodel 0 2 ∧ Mediated constructiveCountermodel 2 1 ∧
    Mediated constructiveCountermodel 1 0 ∧ Closure (Mediated constructiveCountermodel) 0 0 := by
  have ac : Mediated constructiveCountermodel 0 2 := ⟨[(0, 1), (1, 2)], by decide⟩
  have cb : Mediated constructiveCountermodel 2 1 := ⟨[(2, 0), (0, 1)], by decide⟩
  have ba : Mediated constructiveCountermodel 1 0 := ⟨[(1, 3), (3, 0)], by decide⟩
  refine ⟨?_, constructive_four_accretion, ac, cb, ba, .cons ac (.cons cb (.one ba))⟩
  unfold SatisfiesAxiom1
  decide

-- Exact two-step butterfly history on five vertices.
/-- Accrete C to Z across Z, D, C and then B to A across A, Z, B at their
respective constructor heights, with no new simple cycle of length at least four. -/
theorem butterfly_accretion : SatisfiesConstructiveAxiom2 butterfly := by
  have base : SatisfiesConstructiveAxiom2 butterflyBase := by
    refine .base (certify_cycles (by decide)) ?_
    unfold AllSimple2PathsCompliant
    decide
  have afterFirst : SatisfiesConstructiveAxiom2 butterflyFirst := by
    change SatisfiesConstructiveAxiom2 (insertChord butterflyBase (3, 1)
      (creationHeight butterflyBase 3))
    exact .accrete base 1 2 3 (by decide) (by decide) (by decide) (certify_cycles (by decide))
  change SatisfiesConstructiveAxiom2 (insertChord butterflyFirst (4, 0)
    (creationHeight butterflyFirst 4))
  exact .accrete afterFirst 0 1 4 (by decide) (by decide) (by decide) (certify_cycles (by decide))

-- Five-vertex static attainment and independence of Axiom 3.
/-- Both geometric predicates and Axiom 1 hold. The paths from A to D and D to A
are individually simple and strictly increasing, giving a closure diagonal at A. -/
theorem butterfly_countermodel :
    SatisfiesAxiom1 butterfly ∧ SatisfiesStaticAxiom2 butterfly ∧
    SatisfiesConstructiveAxiom2 butterfly ∧ Mediated butterfly 0 2 ∧ Mediated butterfly 2 0 ∧
    Closure (Mediated butterfly) 0 0 ∧ ¬ SatisfiesAxiom3 butterfly := by
  have ad : Mediated butterfly 0 2 := ⟨[(0, 1), (1, 2)], by decide⟩
  have da : Mediated butterfly 2 0 := ⟨[(2, 3), (3, 1), (1, 4), (4, 0)], by decide⟩
  have diagonal : Closure (Mediated butterfly) 0 0 := .cons ad (.one da)
  refine ⟨?_, ⟨certify_cycles (by decide), ?_⟩, butterfly_accretion, ad, da,
    diagonal, fun acyclic => acyclic 0 diagonal⟩
  · unfold SatisfiesAxiom1
    decide
  · unfold AllSimple2PathsCompliant
    decide

end AccretionCertificates

-- Wrap an integer index onto the finite perimeter.
def wrapVertex (L : Nat) (positive : 0 < L) (i : Nat) : Fin L :=
  ⟨i % L, Nat.mod_lt _ positive⟩

-- The perimeter carries heights 1,2 on its first arc and 1 through L-2 on its second.
def timestampedPerimeter (L : Nat) (positive : 0 < L) : TimestampedGraph L where
  heightAt := fun e =>
    if e.2 = wrapVertex L positive (e.1.val + 1) then
      some (if e.1.val < 2 then e.1.val + 1 else e.1.val - 1)
    else none

-- A contiguous segment of successor edges on the perimeter.
def perimeterArc (L : Nat) (positive : 0 < L) (start length : Nat) : List (Edge (Fin L)) :=
  (List.range' start length).map (fun i => (wrapVertex L positive i, wrapVertex L positive (i + 1)))

-- The perimeter edge set is exactly the successor edges.
/-- The height map is present exactly when the target is the source's cyclic successor. -/
private theorem perimeter_edge {L : Nat} (positive : 0 < L) (u v : Fin L) :
    (timestampedPerimeter L positive).edges (u, v) ↔ v = wrapVertex L positive (u.val + 1) := by
  simp [TimestampedGraph.edges, timestampedPerimeter]

-- Successor commutes with reduction modulo the perimeter length.
/-- A step after wrapping is identical to wrapping after the step. -/
private theorem wrap_successor {L : Nat} (positive : 0 < L) (i : Nat) :
    wrapVertex L positive (i + 1) = wrapVertex L positive ((wrapVertex L positive i).val + 1) :=
  Fin.ext (Nat.mod_add_mod i L 1).symm

-- A contiguous list of perimeter indices forms a directed path.
/-- It starts at the wrapped first index and finishes at the wrapped index after the last edge. -/
private theorem perimeter_arc_directed {L : Nat} (positive : 0 < L) (start length : Nat) :
    DirectedEdgePath (timestampedPerimeter L positive).edges (wrapVertex L positive start)
      (wrapVertex L positive (start + length)) (perimeterArc L positive start length) := by
  induction length generalizing start with
  | zero => simp [perimeterArc, DirectedEdgePath]
  | succ length ih =>
    simp only [perimeterArc, List.range'_succ, List.map_cons]
    refine ⟨(perimeter_edge positive _ _).mpr (wrap_successor positive start), rfl, ?_⟩
    have endpoint : start + (length + 1) = start + 1 + length := by omega
    rw [endpoint]
    exact ih (start + 1)

-- Perimeter vertices in a contiguous segment.
/-- The initial vertex and all targets are the consecutive indices including both endpoints. -/
private theorem perimeter_arc_vertices {L : Nat} (positive : 0 < L) (start length : Nat) :
    wrapVertex L positive start :: (perimeterArc L positive start length).map Prod.snd =
      (List.range' start (length + 1)).map (wrapVertex L positive) := by
  simp only [perimeterArc, List.map_map, List.range'_succ, List.map_cons]
  congr 1
  rw [List.range'_succ_left, List.map_map]
  rfl

-- Simplicity of a segment through at most one wrap.
/-- Two increasing indices in the segment remain distinct after wrapping when
the segment either stops short of the wrap or starts strictly after zero. -/
private theorem perimeter_arc_simple {L : Nat} (positive : 0 < L) {start length : Nat}
    (bound : start + length ≤ L) (noRepeat : 0 < start ∨ start + length < L) :
    IsSimple (wrapVertex L positive start) (perimeterArc L positive start length) := by
  unfold IsSimple
  rw [perimeter_arc_vertices]
  apply List.pairwise_map.mpr
  apply (List.pairwise_lt_range' (s := start) (n := length + 1)).imp_of_mem
  intro i j hi hj lt eq
  have lo := (List.mem_range'_1.mp hi).1
  have high := (List.mem_range'_1.mp hj).2
  have iLt : i < L := by omega
  have vals : i % L = j % L := congrArg Fin.val eq
  rw [Nat.mod_eq_of_lt iLt] at vals
  by_cases jLt : j < L
  · rw [Nat.mod_eq_of_lt jLt] at vals
    omega
  · have atWrap : j = L := by omega
    subst j
    simp at vals
    omega

-- Perimeter heights in the unwrapped source index range.
/-- Each edge in either arc reads the height assigned to its natural-number source index. -/
private theorem perimeter_arc_edge_height {L : Nat} (positive : 0 < L) {i : Nat} (inside : i < L) :
    (timestampedPerimeter L positive).height (wrapVertex L positive i, wrapVertex L positive (i + 1)) =
      (if i < 2 then i + 1 else i - 1) := by
  change (if wrapVertex L positive (i + 1) = wrapVertex L positive ((wrapVertex L positive i).val + 1)
    then some (if (wrapVertex L positive i).val < 2 then (wrapVertex L positive i).val + 1
      else (wrapVertex L positive i).val - 1) else none).getD 0 = _
  rw [ite_eq_left (wrap_successor positive i)]
  simp [wrapVertex, Nat.mod_eq_of_lt inside]

-- Strict increase along either side of the split.
/-- An arc within one height range inherits strict increase from its unwrapped indices. -/
private theorem perimeter_arc_mono {L : Nat} (positive : 0 < L) {start length : Nat}
    (bound : start + length ≤ L) (side : start + length ≤ 2 ∨ 2 ≤ start) :
    IsEdgePathMonotone (timestampedPerimeter L positive).height
      (perimeterArc L positive start length) := by
  unfold IsEdgePathMonotone perimeterArc
  apply List.pairwise_map.mpr
  apply (List.pairwise_lt_range' (s := start) (n := length)).imp_of_mem
  intro i j hi hj lt
  obtain ⟨iLo, iHi⟩ := List.mem_range'_1.mp hi
  obtain ⟨jLo, jHi⟩ := List.mem_range'_1.mp hj
  rw [perimeter_arc_edge_height positive (by omega : i < L),
    perimeter_arc_edge_height positive (by omega : j < L)]
  rcases side with before | after
  · simp only [ite_eq_left (by omega : i < 2), ite_eq_left (by omega : j < 2)]
    omega
  · simp only [ite_eq_right (by omega : ¬ i < 2), ite_eq_right (by omega : ¬ j < 2)]
    omega

-- The two simple increasing arcs of every directed perimeter of length at least four.
/-- The arcs have lengths two and L minus two. Vertex 1 is the sole interior
vertex of the first arc and cannot occur in the interior of the return arc. -/
theorem perimeter_increasing_arcs (L : Nat) (size : 4 ≤ L) :
    let positive : 0 < L := by omega
    let G := timestampedPerimeter L positive
    let a := wrapVertex L positive 0
    let b := wrapVertex L positive 2
    let left := perimeterArc L positive 0 2
    let right := perimeterArc L positive 2 (L - 2)
    left.length = 2 ∧ right.length = L - 2 ∧
    (∀ v, v ∈ (left.map Prod.snd).dropLast → v ∉ (right.map Prod.snd).dropLast) ∧
    IsMediatedPath G a b left ∧ IsMediatedPath G b a right := by
  dsimp only
  have positive : 0 < L := by omega
  have wrapEnd : wrapVertex L positive (2 + (L - 2)) = wrapVertex L positive 0 := by
    have sum : 2 + (L - 2) = L := by omega
    apply Fin.ext
    simp [wrapVertex, sum]
  refine ⟨by simp [perimeterArc], by simp [perimeterArc], ?_, ?_, ?_⟩
  · intro v inside inRight
    have eq : v = wrapVertex L positive 1 := by
      simpa [perimeterArc, List.range'_succ] using inside
    have inTargets := List.dropLast_subset _ inRight
    simp only [perimeterArc, List.map_map, List.mem_map, Function.comp_apply] at inTargets
    obtain ⟨i, hi, target⟩ := inTargets
    obtain ⟨lower, upper⟩ := List.mem_range'_1.mp hi
    have vals : (i + 1) % L = 1 % L := congrArg Fin.val (target.trans eq)
    rw [Nat.mod_eq_of_lt (by omega : 1 < L)] at vals
    by_cases beforeWrap : i + 1 < L
    · rw [Nat.mod_eq_of_lt beforeWrap] at vals
      omega
    · have atWrap : i + 1 = L := by omega
      rw [atWrap, Nat.mod_self] at vals
      omega
  · exact ⟨by simp [perimeterArc], perimeter_arc_directed positive 0 2,
      perimeter_arc_mono positive (by omega) (Or.inl (by decide)),
      perimeter_arc_simple positive (by omega) (Or.inr (by omega))⟩
  · refine ⟨by simp [perimeterArc]; omega, ?_,
      perimeter_arc_mono positive (by omega) (Or.inr (by decide)),
      perimeter_arc_simple positive (by omega) (Or.inl (by decide))⟩
    rw [← wrapEnd]
    exact perimeter_arc_directed positive 2 (L - 2)

-- Failure of asymmetry for an arbitrary perimeter.
/-- The two increasing arcs witness both directions of mediated influence and a diagonal in its closure. -/
theorem perimeter_mutual_mediation (L : Nat) (size : 4 ≤ L) :
    let positive : 0 < L := by omega
    let G := timestampedPerimeter L positive
    let a := wrapVertex L positive 0
    let b := wrapVertex L positive 2
    a.val = 0 ∧ b.val = 2 ∧ Mediated G a b ∧ Mediated G b a ∧ Closure (Mediated G) a a := by
  obtain ⟨_, _, _, left, right⟩ := perimeter_increasing_arcs L size
  exact ⟨by simp [wrapVertex], Nat.mod_eq_of_lt (by omega),
    ⟨_, left⟩, ⟨_, right⟩, .cons ⟨_, left⟩ (.one ⟨_, right⟩)⟩

-- The constructive threshold is attained at four vertices.
/-- Axiom 1 alone rules out smaller examples, and the four-vertex accretion attains the bound. -/
theorem least_constructive_countermodel :
    (∀ {n} (G : TimestampedGraph n), n < 4 → SatisfiesAxiom1 G → SatisfiesAxiom3 G) ∧
    (∃ G : TimestampedGraph 4, SatisfiesAxiom1 G ∧ SatisfiesConstructiveAxiom2 G ∧
      ¬ SatisfiesAxiom3 G) := by
  refine ⟨fun G size ax => three_vertex_axiom1_acyclic (G := G) (by omega) ax, ?_⟩
  obtain ⟨ax, constructed, _, _, _, diagonal⟩ := constructive_four_countermodel
  exact ⟨constructiveCountermodel, ax, constructed, fun acyclic => acyclic 0 diagonal⟩

-- The static threshold is attained at five vertices.
/-- Smaller graphs satisfying both local static predicates are acyclic, while the butterfly is cyclic. -/
theorem least_static_countermodel :
    (∀ {n} (G : TimestampedGraph n), n < 5 → SatisfiesAxiom1 G →
      SatisfiesStaticAxiom2 G → SatisfiesAxiom3 G) ∧
    (∃ G : TimestampedGraph 5, SatisfiesAxiom1 G ∧ SatisfiesStaticAxiom2 G ∧
      SatisfiesConstructiveAxiom2 G ∧ ¬ SatisfiesAxiom3 G) := by
  refine ⟨fun G size ax static => four_vertex_static_acyclic (G := G) (by omega) ax static, ?_⟩
  obtain ⟨ax, static, constructed, _, _, _, cyclic⟩ := butterfly_countermodel
  exact ⟨butterfly, ax, static, constructed, cyclic⟩

#print axioms least_constructive_countermodel
#print axioms least_static_countermodel
#print axioms perimeter_mutual_mediation
#print axioms spatial_triangle_event_acyclic

end LocalInadequacy
