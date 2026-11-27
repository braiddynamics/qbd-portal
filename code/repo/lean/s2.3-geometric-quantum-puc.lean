namespace GeometricQuantumPUC

universe u
variable {V : Type u} {n : Nat}

-- Axiom 1 combines strict irreflexivity and asymmetry.
structure AdmissibleCausalGraph (E : V → V → Prop) : Prop where
  irreflexive : ∀ v, ¬ E v v
  asymmetric : ∀ v u, E v u → ¬ E u v

-- Form the successive ordered edges of a vertex sequence.
def edgesFrom (start : V) : List V → List (V × V)
  | [] => []
  | next :: rest => (start, next) :: edgesFrom next rest

-- Close a nonempty sequence with an edge back to its starting vertex.
def cycleEdges : List V → List (V × V)
  | [] => []
  | start :: rest => edgesFrom start (rest ++ [start])

-- A simple cycle records its distinct vertices before the closing edge.
def IsSimpleCycle (E : V → V → Prop) (vertices : List V) : Prop :=
  vertices ≠ [] ∧ vertices.Nodup ∧ ∀ e ∈ cycleEdges vertices, E e.1 e.2

-- The geometric quantum on three vertices has exactly the cyclic orientations.
def triangleEdges (v w : Fin 3) : Prop :=
  (v = 0 ∧ w = 1) ∨ (v = 1 ∧ w = 2) ∨ (v = 2 ∧ w = 0)

-- The three vertices of a candidate simple two-path are distinct.
def ThreeDistinct (v w u : V) : Prop := v ≠ w ∧ v ≠ u ∧ w ≠ u

-- PUC requires the specified support, no direct bypass, and a unique intermediate vertex.
def IsCompliant2Path (E : V → V → Prop) (v w u : V) : Prop :=
  E v w ∧ E w u ∧ ¬ E v u ∧ (∀ x, E v x ∧ E x u → x = w)

-- Filter the finite vertex set to the intermediate vertices of simple two-edge paths.
def middleVertices (E : Fin n → Fin n → Prop) [DecidableRel E] (v u : Fin n) : List (Fin n) :=
  (List.finRange n).filter (fun x => decide (x ≠ v ∧ x ≠ u ∧ E v x ∧ E x u))

-- List the direct path first when present, followed by one path per intermediate vertex.
def shortPaths (E : Fin n → Fin n → Prop) [DecidableRel E] (v u : Fin n) : List (List (Fin n)) :=
  if v = u then [] else
    (if E v u then [[v, u]] else []) ++ (middleVertices E v u).map (fun x => [v, x, u])

-- Counting edges of a vertex sequence.
/-- A walk built from a starting vertex contributes one edge per later vertex. -/
private theorem edgesFrom_length (start : V) (rest : List V) :
    (edgesFrom start rest).length = rest.length := by
  induction rest generalizing start with
  | nil => rfl
  | cons next rest ih => simp [edgesFrom, ih]

-- Cycle length in the closing-edge representation.
/-- The number of recorded vertices equals the edge count, including the closing edge. -/
theorem cycle_edges_length (vertices : List V) : (cycleEdges vertices).length = vertices.length := by
  cases vertices <;> simp [cycleEdges, edgesFrom_length]

-- Exclusion of a one-edge simple cycle.
/-- The only edge of a one-vertex cycle is the self-loop forbidden by irreflexivity. -/
theorem no_simple_cycle_length_one {E : V → V → Prop} (axiom1 : AdmissibleCausalGraph E)
    {vertices : List V} (cycle : IsSimpleCycle E vertices) : vertices.length ≠ 1 := by
  intro length
  rcases vertices with _ | ⟨v, _ | ⟨w, rest⟩⟩
  · simp at length
  · exact axiom1.irreflexive v (cycle.2.2 (v, v) (by simp [cycleEdges, edgesFrom]))
  · simp at length

-- Exclusion of a two-edge simple cycle.
/-- Traversing the two edges would give an edge and its reverse, forbidden by asymmetry. -/
theorem no_simple_cycle_length_two {E : V → V → Prop} (axiom1 : AdmissibleCausalGraph E)
    {vertices : List V} (cycle : IsSimpleCycle E vertices) : vertices.length ≠ 2 := by
  intro length
  rcases vertices with _ | ⟨v, _ | ⟨w, _ | ⟨x, rest⟩⟩⟩
  · simp at length
  · simp at length
  · exact axiom1.asymmetric v w
      (cycle.2.2 (v, w) (by simp [cycleEdges, edgesFrom]))
      (cycle.2.2 (w, v) (by simp [cycleEdges, edgesFrom]))
  · simp at length

-- Universal lower bound on compatible simple-cycle length.
/-- Positive cycle length and the two local exclusions force at least three edges. -/
theorem simple_cycle_length_ge_three {E : V → V → Prop} (axiom1 : AdmissibleCausalGraph E)
    {vertices : List V} (cycle : IsSimpleCycle E vertices) : 3 ≤ vertices.length := by
  have positive := List.length_pos_iff.mpr cycle.1
  have notOne := no_simple_cycle_length_one axiom1 cycle
  have notTwo := no_simple_cycle_length_two axiom1 cycle
  omega

-- The lower bound is attained by the geometric quantum.
/-- The three cyclic orientations obey Axiom 1 and close the simple cycle 0, 1, 2. -/
theorem geometric_quantum_attains_minimum :
    AdmissibleCausalGraph triangleEdges ∧ IsSimpleCycle triangleEdges [0, 1, 2] ∧
      (cycleEdges ([0, 1, 2] : List (Fin 3))).length = 3 := by
  have directed (v w : Fin 3) : triangleEdges v w → v ≠ w ∧ ¬ triangleEdges w v := by
    rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> (unfold triangleEdges; decide)
  refine ⟨⟨fun v edge => (directed v v edge).1 rfl, fun v w edge => (directed v w edge).2⟩,
    ⟨by decide, by decide, ?_⟩, rfl⟩
  intro e member
  have listed : e = (0, 1) ∨ e = (1, 2) ∨ e = (2, 0) := by
    simpa [cycleEdges, edgesFrom] using member
  rcases listed with rfl | rfl | rfl <;> (unfold triangleEdges; decide)

-- Exact membership in the list of possible middle vertices.
/-- Enumeration retains exactly the nonendpoint vertices with both directed support edges. -/
theorem mem_middleVertices {E : Fin n → Fin n → Prop} [DecidableRel E] {v u x : Fin n} :
    x ∈ middleVertices E v u ↔ x ≠ v ∧ x ≠ u ∧ E v x ∧ E x u := by
  simp only [middleVertices, List.mem_filter, decide_eq_true_eq]
  exact ⟨And.right, fun support => ⟨List.mem_finRange x, support⟩⟩

-- Complete classification of the short-path list.
/-- For distinct endpoints the only paths are the direct edge and the two-edge paths
through a different vertex with both support edges. -/
theorem mem_shortPaths {E : Fin n → Fin n → Prop} [DecidableRel E]
    {v u : Fin n} (distinct : v ≠ u) {p : List (Fin n)} :
    p ∈ shortPaths E v u ↔ (E v u ∧ p = [v, u]) ∨
      ∃ x, x ≠ v ∧ x ≠ u ∧ E v x ∧ E x u ∧ p = [v, x, u] := by
  simp only [shortPaths, ite_eq_right distinct, List.mem_append, List.mem_map, mem_middleVertices]
  constructor
  · rintro (direct | ⟨x, support, eq⟩)
    · by_cases edge : E v u
      · exact Or.inl ⟨edge, by simpa [edge] using direct⟩
      · simp [edge] at direct
    · exact Or.inr ⟨x, support.1, support.2.1, support.2.2.1, support.2.2.2, eq.symm⟩
  · rintro (⟨edge, rfl⟩ | ⟨x, fromStart, fromEnd, first, second, rfl⟩)
    · exact Or.inl (by simp [edge])
    · exact Or.inr ⟨x, ⟨fromStart, fromEnd, first, second⟩, rfl⟩

-- Cardinality of the short-path list.
/-- The direct edge contributes zero or one path, and each admissible middle contributes one. -/
theorem short_paths_cardinality {E : Fin n → Fin n → Prop} [DecidableRel E]
    {v u : Fin n} (distinct : v ≠ u) :
    (shortPaths E v u).length = (if E v u then 1 else 0) + (middleVertices E v u).length := by
  simp only [shortPaths, ite_eq_right distinct, List.length_append, List.length_map]
  split <;> rfl

-- Uniqueness of enumerated middle vertices.
/-- Filtering the duplicate-free vertex enumeration preserves the absence of duplicates. -/
private theorem middle_vertices_nodup (E : Fin n → Fin n → Prop) [DecidableRel E] (v u : Fin n) :
    (middleVertices E v u).Nodup :=
  (List.nodup_finRange n).filter _

-- The short-path representation is duplicate-free.
/-- Distinct intermediate vertices give distinct lists, and the direct path
has a different length from every two-edge path. -/
theorem short_paths_nodup (E : Fin n → Fin n → Prop) [DecidableRel E] (v u : Fin n) :
    (shortPaths E v u).Nodup := by
  by_cases distinct : v = u
  · simp [shortPaths, distinct]
  · have twoEdge : ((middleVertices E v u).map (fun x => [v, x, u])).Nodup :=
      List.pairwise_map.mpr ((middle_vertices_nodup E v u).imp (fun ne eq =>
        ne (List.cons.inj (List.cons.inj eq).2).1))
    by_cases direct : E v u
    · simp only [shortPaths, ite_eq_right distinct, ite_eq_left direct, List.singleton_append,
        List.nodup_cons]
      refine ⟨?_, twoEdge⟩
      intro member
      obtain ⟨x, _, eq⟩ := List.mem_map.mp member
      have len := congrArg List.length eq
      simp at len
    · simpa [shortPaths, distinct, direct] using twoEdge

-- A list of length one equals the singleton of any member.
/-- Membership fixes the unique element once the length fixes the list shape. -/
private theorem singleton_of_length_one {l : List V} {p : V} (length : l.length = 1)
    (member : p ∈ l) : l = [p] := by
  rcases l with _ | ⟨first, _ | ⟨second, rest⟩⟩
  · simp at length
  · have eq : p = first := List.mem_singleton.mp member
    subst first
    rfl
  · simp at length

-- PUC is exactly the short-path count of one.
/-- The candidate supplies one two-edge path. PUC excludes both a direct edge
and any other middle vertex, and the count of one enforces both exclusions. -/
theorem puc_iff_short_paths_cardinality {E : Fin n → Fin n → Prop} [DecidableRel E]
    {v w u : Fin n} (distinct : ThreeDistinct v w u) (first : E v w) (second : E w u) :
    IsCompliant2Path E v w u ↔ (shortPaths E v u).length = 1 := by
  obtain ⟨vw, vu, wu⟩ := distinct
  have inMiddle : w ∈ middleVertices E v u :=
    mem_middleVertices.mpr ⟨vw.symm, wu, first, second⟩
  have candidate : [v, w, u] ∈ shortPaths E v u :=
    (mem_shortPaths vu).mpr (Or.inr ⟨w, vw.symm, wu, first, second, rfl⟩)
  constructor
  · intro compliant
    have contained : middleVertices E v u ⊆ [w] := by
      intro x hx
      obtain ⟨_, _, into, out⟩ := mem_middleVertices.mp hx
      exact List.mem_singleton.mpr (compliant.2.2.2 x ⟨into, out⟩)
    have upper := (middle_vertices_nodup E v u).length_le_of_subset contained
    have lower := List.length_pos_iff.mpr (List.ne_nil_of_mem inMiddle)
    rw [short_paths_cardinality vu, ite_eq_right compliant.2.2.1]
    simp only [List.length_singleton] at upper
    omega
  · intro count
    have only := singleton_of_length_one count candidate
    have noDirect : ¬ E v u := by
      intro edge
      have direct : [v, u] ∈ shortPaths E v u := (mem_shortPaths vu).mpr (Or.inl ⟨edge, rfl⟩)
      rw [only] at direct
      have len := congrArg List.length (List.mem_singleton.mp direct)
      simp at len
    refine ⟨first, second, noDirect, fun x support => ?_⟩
    have xv : x ≠ v := fun eq => noDirect (eq ▸ support.2)
    have xu : x ≠ u := fun eq => noDirect (eq ▸ support.1)
    have member : [v, x, u] ∈ shortPaths E v u :=
      (mem_shortPaths vu).mpr (Or.inr ⟨x, xv, xu, support.1, support.2, rfl⟩)
    rw [only] at member
    exact (List.cons.inj (List.cons.inj (List.mem_singleton.mp member)).2).1

-- PUC identifies the sole short path.
/-- Whenever the count is one, the candidate is its unique member, so PUC
is also equivalent to having exactly the singleton list of the specified support. -/
theorem puc_iff_short_paths_singleton {E : Fin n → Fin n → Prop} [DecidableRel E]
    {v w u : Fin n} (distinct : ThreeDistinct v w u) (first : E v w) (second : E w u) :
    IsCompliant2Path E v w u ↔ shortPaths E v u = [[v, w, u]] := by
  rw [puc_iff_short_paths_cardinality distinct first second]
  constructor
  · intro count
    apply singleton_of_length_one count
    exact (mem_shortPaths distinct.2.1).mpr
      (Or.inr ⟨w, distinct.1.symm, distinct.2.2, first, second, rfl⟩)
  · intro only
    rw [only]
    rfl

#print axioms simple_cycle_length_ge_three
#print axioms geometric_quantum_attains_minimum
#print axioms puc_iff_short_paths_singleton

end GeometricQuantumPUC
