namespace AxiomIndependence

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

-- Nonempty reachability closes a relation under composition.
inductive Closure (R : V → V → Prop) : V → V → Prop where
  | one {a b} : R a b → Closure R a b
  | cons {a b c} : R a b → Closure R b c → Closure R a c

-- Axiom 3 excludes diagonals in the nonempty mediated closure.
def SatisfiesAxiom3 (G : TimestampedGraph n) : Prop := ∀ x, ¬ Closure (Mediated G) x x

-- A raw proposal records a fresh chord at its constructor height and a valid search horizon.
structure RawProposal (n : Nat) where
  old : TimestampedGraph n
  v : Fin n
  w : Fin n
  u : Fin n
  h : Nat
  L : Nat
  fresh : ¬ old.edges (u, v)
  heightCorrect : h = creationHeight old u
  horizon : 2 ≤ L

-- The raw output inserts the chord without evaluating any admission predicate.
def RawProposal.output (p : RawProposal n) : TimestampedGraph n :=
  insertChord p.old (p.u, p.v) p.h

-- The output directed-link test.
def outputAxiom1 (p : RawProposal n) : Prop := SatisfiesAxiom1 p.output

-- The geometric test uses the specified middle vertex and an absent return edge.
def geometricAdmission (p : RawProposal n) : Prop :=
  ThreeDistinct p.v p.w p.u ∧ IsCompliant2Path p.old p.v p.w p.u ∧ ¬ p.old.edges (p.u, p.v)

-- The bounded guard excludes a simple increasing reverse witness below the chord height.
def boundedReverseOk (p : RawProposal n) : Prop :=
  ¬ ∃ path, IsMediatedPath p.old p.v p.u path ∧ path.length ≤ p.L ∧
    ∃ last, path.getLast? = some last ∧ p.old.height last < p.h

-- The output closure test examines the entire merged graph.
def outputClosureOk (p : RawProposal n) : Prop := SatisfiesAxiom3 p.output

-- Enumerate vertex lists up to a finite length bound.
private def vertexLists (n : Nat) : Nat → List (List (Fin n))
  | 0 => [[]]
  | bound + 1 => [] :: (List.finRange n).flatMap (fun v => (vertexLists n bound).map (v :: ·))

-- Closed data for the uniform-height directed square.
def G_A : TimestampedGraph 4 := graphFrom [((0, 1), 0), ((1, 2), 0), ((2, 3), 0), ((3, 0), 0)]

-- The two-edge base and the disjoint loop in Case B.
def G_B_base : TimestampedGraph 4 := graphFrom [((0, 1), 0), ((1, 2), 0), ((3, 3), 0)]

-- The Case B triangle is closed at height one.
def G_B : TimestampedGraph 4 := insertChord G_B_base (2, 0) 1

-- The initial tree also supplies the pre-state of the first raw proposal.
def initialTree : TimestampedGraph 4 := graphFrom [((0, 1), 0), ((1, 2), 0), ((2, 3), 0)]

-- Butterfly vertex labels in order A, Z, D, C, B.
def butterflyOld : TimestampedGraph 5 :=
  graphFrom [((0, 1), 1), ((1, 2), 2), ((2, 3), 3), ((3, 1), 4), ((1, 4), 5)]

-- Raw proposal with a missing second support edge.
def proposal1 (L : Nat) (minimum : 2 ≤ L) : RawProposal 4 where
  old := initialTree
  v := 0
  w := 1
  u := 3
  h := 1
  L := L
  fresh := by decide
  heightCorrect := by decide
  horizon := minimum

-- Raw proposal whose output retains the isolated loop.
def proposal2 (L : Nat) (minimum : 2 ≤ L) : RawProposal 4 where
  old := G_B_base
  v := 0
  w := 1
  u := 2
  h := 1
  L := L
  fresh := by decide
  heightCorrect := by decide
  horizon := minimum

-- Raw butterfly proposal closing the support A, Z, B at height six.
def proposal3 (L : Nat) (minimum : 2 ≤ L) : RawProposal 5 where
  old := butterflyOld
  v := 0
  w := 1
  u := 4
  h := 6
  L := L
  fresh := by decide
  heightCorrect := by decide
  horizon := minimum

-- Completeness of bounded vertex lists.
/-- Each finite vertex list occurs in the enumeration at every bound at least its length. -/
private theorem mem_vertexLists {bound : Nat} {path : List (Fin n)} (len : path.length ≤ bound) :
    path ∈ vertexLists n bound := by
  induction bound generalizing path with
  | zero =>
    have empty := List.length_eq_zero_iff.mp (Nat.eq_zero_of_le_zero len)
    simp [empty, vertexLists]
  | succ bound ih =>
    cases path with
    | nil => simp [vertexLists]
    | cons v rest =>
      exact List.mem_cons_of_mem _ (List.mem_flatMap.mpr ⟨v, List.mem_finRange v,
        List.mem_map.mpr ⟨rest, ih (by simpa using len), rfl⟩⟩)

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
    (List.all_eq_true.mp check c (mem_vertexLists (nodup_length_le simple.2.1))) simple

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

-- The finite path witness test.
local instance (G : TimestampedGraph n) (a b : Fin n) (p : List (Edge (Fin n))) :
    Decidable (IsMediatedPath G a b p) := by
  unfold IsMediatedPath IsSimple IsEdgePathMonotone
  infer_instance

-- Exhaustive finite decision for the mediated relation.
local instance (G : TimestampedGraph n) (a b : Fin n) : Decidable (Mediated G a b) :=
  decidable_of_iff
    (∃ destinations ∈ vertexLists n (n - 1), IsMediatedPath G a b (edgesFrom a destinations))
    ⟨fun ⟨ds, _, witness⟩ => ⟨edgesFrom a ds, witness⟩, fun ⟨path, witness⟩ => by
      have bound := nodup_length_le (vertices := a :: path.map Prod.snd) witness.2.2.2
      have short : (path.map Prod.snd).length ≤ n - 1 := by
        simp only [List.length_cons] at bound
        omega
      exact ⟨path.map Prod.snd, mem_vertexLists short,
        (edgesFrom_rebuild witness.2.1).symm ▸ witness⟩⟩

-- The constructive long-cycle invariant.
/-- The base excludes all multivertex cycles. At a step, a long cycle would
either use the newly inserted chord or already be a long cycle in the previous graph. -/
theorem accretion_no_long_cycle {G : TimestampedGraph n} (built : SatisfiesConstructiveAxiom2 G) :
    ∀ c, IsSimpleCycle G c → 4 ≤ c.length → False := by
  induction built with
  | base noCycle _ =>
    exact fun c active length => noCycle c active (Nat.le_trans (by decide) length)
  | @accrete G old v w u distinct puc fresh noNewLong ih =>
    intro c active length
    by_cases throughChord : (u, v) ∈ cycleEdges c
    · exact noNewLong c active throughChord length
    · apply ih c ⟨active.1, active.2.1, ?_⟩ length
      intro e member
      have different : e ≠ (u, v) := fun eq => throughChord (eq ▸ member)
      have present := active.2.2 e member
      simpa [TimestampedGraph.edges, insertChord, different] using present

-- Uniform-height snapshots have no mediated arrows.
/-- A path with two or more edges cannot start with a strict comparison of equal heights. -/
private theorem uniform_no_mediated {G : TimestampedGraph n} {height : Nat}
    (uniform : ∀ a b, G.edges (a, b) → G.height (a, b) = height) :
    ∀ a b, ¬ Mediated G a b := by
  rintro a b ⟨path, length, directed, monotone, _⟩
  rcases path with _ | ⟨first, _ | ⟨second, rest⟩⟩
  · simp at length
  · simp at length
  · have compare := (List.pairwise_cons.mp monotone).1 second (by simp)
    rw [uniform first.1 first.2 directed.1, uniform second.1 second.2 directed.2.2.1] at compare
    exact Nat.lt_irrefl _ compare

-- A nonempty closure always starts with a relation step.
/-- Extract its first edge regardless of the length of the remaining chain. -/
private theorem closure_first {R : V → V → Prop} {a b : V} (path : Closure R a b) :
    ∃ z, R a z := by
  cases path with
  | one step => exact ⟨_, step⟩
  | cons step _ => exact ⟨_, step⟩

-- An empty mediated relation has no closure diagonals.
/-- A diagonal would in particular supply a first mediated arrow. -/
private theorem axiom3_of_empty {G : TimestampedGraph n} (empty : ∀ a b, ¬ Mediated G a b) :
    SatisfiesAxiom3 G := by
  intro a loop
  obtain ⟨z, arrow⟩ := closure_first loop
  exact empty a z arrow

-- A single nonreflexive arrow is acyclic.
/-- The one-edge case cannot be diagonal and a second edge cannot follow the first. -/
private theorem axiom3_of_single_arrow {G : TimestampedGraph n} {source target : Fin n}
    (distinct : source ≠ target)
    (only : ∀ a b, Mediated G a b → a = source ∧ b = target) : SatisfiesAxiom3 G := by
  intro a loop
  cases loop with
  | one step =>
    obtain ⟨start, finish⟩ := only _ _ step
    exact distinct (start.symm.trans finish)
  | cons first tail =>
    obtain ⟨_, finish⟩ := only _ _ first
    obtain ⟨z, next⟩ := closure_first tail
    exact distinct ((only _ z next).1.symm.trans finish)

-- The Case A cycle witness.
/-- The four distinct perimeter vertices close to the starting vertex. -/
private theorem square_cycle : IsSimpleCycle G_A [0, 1, 2, 3] := by decide

-- Case A has no mediated pairs.
/-- The square's uniform height prevents every increasing two-edge prefix. -/
theorem case_a_mediated_empty : ∀ a b, ¬ Mediated G_A a b :=
  uniform_no_mediated (height := 0) (by decide)

-- Independence Case A.
/-- The uniform-height square satisfies Axioms 1 and 3 but its four-cycle
violates both the static and constructive geometry predicates. -/
theorem independence_case_a :
    SatisfiesAxiom1 G_A ∧ SatisfiesAxiom3 G_A ∧
      ¬ SatisfiesStaticAxiom2 G_A ∧ ¬ SatisfiesConstructiveAxiom2 G_A := by
  refine ⟨?_, axiom3_of_empty case_a_mediated_empty, ?_, ?_⟩
  · unfold SatisfiesAxiom1
    decide
  · intro static
    exact (by decide : ([0, 1, 2, 3] : List (Fin 4)).length ≠ 3)
      (static.1 _ square_cycle (by decide))
  · intro built
    exact accretion_no_long_cycle built _ square_cycle (by decide)

-- Case B has exactly one mediated arrow.
/-- The only simple increasing edge list of length at least two runs from vertex 1 to vertex 0. -/
theorem case_b_mediated_relation : ∀ a b, Mediated G_B a b ↔ a = 1 ∧ b = 0 := by decide

section FiniteCycleCertificates

-- Allow kernel reduction through the full list of bounded vertex sequences.
set_option maxRecDepth 4096

-- The Case B constructive sequence.
/-- The base passes the two-path rule and has no cycles of length at least two.
The fresh return chord has source-maximum height one and adds no long simple cycle. -/
theorem case_b_accretion : SatisfiesConstructiveAxiom2 G_B := by
  have base : SatisfiesConstructiveAxiom2 G_B_base := by
    apply SatisfiesConstructiveAxiom2.base
    · exact certify_cycles (by decide)
    · unfold AllSimple2PathsCompliant
      decide
  change SatisfiesConstructiveAxiom2 (insertChord G_B_base (2, 0) (creationHeight G_B_base 2))
  exact .accrete base 0 1 2 (by decide) (by decide) (by decide) (certify_cycles (by decide))

-- Independence Case B.
/-- The triangle with an isolated loop satisfies both geometry predicates and
has acyclic mediated closure. The loop violates Axiom 1. -/
theorem independence_case_b :
    ¬ SatisfiesAxiom1 G_B ∧ SatisfiesStaticAxiom2 G_B ∧
      SatisfiesConstructiveAxiom2 G_B ∧ SatisfiesAxiom3 G_B := by
  refine ⟨?_, ⟨certify_cycles (by decide), ?_⟩, case_b_accretion,
    axiom3_of_single_arrow (by decide) (fun a b => (case_b_mediated_relation a b).mp)⟩
  · intro directed
    exact (directed 3 3 (by decide)).1 rfl
  · unfold AllSimple2PathsCompliant
    decide

-- Consistency row of the independence matrix.
/-- The zero-height directed initial tree satisfies the directed-link, static,
constructive, and mediated-closure predicates simultaneously. -/
theorem initial_tree_all_axioms :
    SatisfiesAxiom1 initialTree ∧ SatisfiesStaticAxiom2 initialTree ∧
      SatisfiesConstructiveAxiom2 initialTree ∧ SatisfiesAxiom3 initialTree := by
  have noCycle : ∀ c, IsSimpleCycle initialTree c → 2 ≤ c.length → False :=
    certify_cycles (by decide)
  have puc : AllSimple2PathsCompliant initialTree := by
    unfold AllSimple2PathsCompliant
    decide
  refine ⟨?_, ⟨fun c simple long => (noCycle c simple long).elim, puc⟩,
    .base noCycle puc, axiom3_of_empty (uniform_no_mediated (height := 0) (by decide))⟩
  unfold SatisfiesAxiom1
  decide

end FiniteCycleCertificates

-- Assembly of the graph-level independence witnesses.
/-- Both directions of non-entailment hold on the same four-vertex universe with Axiom 3 imposed. -/
theorem axioms_one_two_independent :
    (∃ G : TimestampedGraph 4, SatisfiesAxiom1 G ∧ SatisfiesAxiom3 G ∧
      ¬ SatisfiesStaticAxiom2 G ∧ ¬ SatisfiesConstructiveAxiom2 G) ∧
    (∃ G : TimestampedGraph 4, ¬ SatisfiesAxiom1 G ∧ SatisfiesStaticAxiom2 G ∧
      SatisfiesConstructiveAxiom2 G ∧ SatisfiesAxiom3 G) :=
  ⟨⟨G_A, independence_case_a⟩, ⟨G_B, independence_case_b⟩⟩

-- The first raw proposal's output relation.
/-- Adding the height-one return edge to the four-vertex path mediates only vertex 2 to vertex 0. -/
private theorem proposal1_mediated_relation :
    ∀ a b, Mediated (insertChord initialTree (3, 0) 1) a b ↔ a = 2 ∧ b = 0 := by decide

-- Raw proposal truth-table row one.
/-- The malformed support fails geometry. The directed-link test and both causal tests pass. -/
theorem raw_proposal_1 (L : Nat) (minimum : 2 ≤ L) :
    outputAxiom1 (proposal1 L minimum) ∧ ¬ geometricAdmission (proposal1 L minimum) ∧
      boundedReverseOk (proposal1 L minimum) ∧ outputClosureOk (proposal1 L minimum) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · change ∀ a b, (insertChord initialTree (3, 0) 1).edges (a, b) →
      a ≠ b ∧ ¬ (insertChord initialTree (3, 0) 1).edges (b, a)
    decide
  · intro admission
    exact (by decide : ¬ initialTree.edges (1, 3)) admission.2.1.2.1
  · rintro ⟨path, witness, _, _⟩
    exact uniform_no_mediated (G := initialTree) (height := 0) (by decide) 0 3 ⟨path, witness⟩
  · exact axiom3_of_single_arrow (by decide) (fun a b => (proposal1_mediated_relation a b).mp)

-- Raw proposal truth-table row two.
/-- The isolated loop fails the directed-link test. The supported chord passes geometry and both causal tests. -/
theorem raw_proposal_2 (L : Nat) (minimum : 2 ≤ L) :
    ¬ outputAxiom1 (proposal2 L minimum) ∧ geometricAdmission (proposal2 L minimum) ∧
      boundedReverseOk (proposal2 L minimum) ∧ outputClosureOk (proposal2 L minimum) := by
  refine ⟨independence_case_b.1, ?_, ?_, independence_case_b.2.2.2⟩
  · change ThreeDistinct (0 : Fin 4) 1 2 ∧ IsCompliant2Path G_B_base 0 1 2 ∧
      ¬ G_B_base.edges (2, 0)
    decide
  · rintro ⟨path, witness, _, _⟩
    exact uniform_no_mediated (G := G_B_base) (height := 0) (by decide) 0 2 ⟨path, witness⟩

-- Raw proposal truth-table row three.
/-- The butterfly passes the directed-link and geometry tests. Its old two-edge
reverse witness fails the guard at every permitted horizon, and its output has a mediated diagonal. -/
theorem raw_proposal_3 (L : Nat) (minimum : 2 ≤ L) :
    outputAxiom1 (proposal3 L minimum) ∧ geometricAdmission (proposal3 L minimum) ∧
      ¬ boundedReverseOk (proposal3 L minimum) ∧ ¬ outputClosureOk (proposal3 L minimum) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · change ∀ a b, (insertChord butterflyOld (4, 0) 6).edges (a, b) →
      a ≠ b ∧ ¬ (insertChord butterflyOld (4, 0) 6).edges (b, a)
    decide
  · change ThreeDistinct (0 : Fin 5) 1 4 ∧ IsCompliant2Path butterflyOld 0 1 4 ∧
      ¬ butterflyOld.edges (4, 0)
    decide
  · intro guard
    apply guard
    have witness : IsMediatedPath butterflyOld 0 4 [(0, 1), (1, 4)] := by decide
    have below : butterflyOld.height (1, 4) < 6 := by decide
    exact ⟨[(0, 1), (1, 4)], witness, minimum, (1, 4), rfl, below⟩
  · intro acyclic
    let output := insertChord butterflyOld (4, 0) 6
    have forward : IsMediatedPath output 0 2 [(0, 1), (1, 2)] := by decide
    have backward : IsMediatedPath output 2 0 [(2, 3), (3, 1), (1, 4), (4, 0)] := by decide
    exact acyclic 0 (.cons ⟨_, forward⟩ (.one ⟨_, backward⟩))

#print axioms axioms_one_two_independent
#print axioms initial_tree_all_axioms
#print axioms raw_proposal_1
#print axioms raw_proposal_2
#print axioms raw_proposal_3

end AxiomIndependence
