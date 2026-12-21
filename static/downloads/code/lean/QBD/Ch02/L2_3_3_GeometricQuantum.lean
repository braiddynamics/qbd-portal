module

public import QBD.Ch02.Defs

@[expose] public section

namespace QBD.Ch02

universe u

variable {V : Type u}

def triangleEdges (v w : Fin 3) : Prop :=
  (v = 0 ∧ w = 1) ∨ (v = 1 ∧ w = 2) ∨ (v = 2 ∧ w = 0)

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
theorem no_simple_cycle_length_one {E : V → V → Prop} (axiom1 : DirectedCausalLink E)
    {vertices : List V} (cycle : IsSimpleCycle (fun e => E e.1 e.2) vertices) : vertices.length ≠ 1 := by
  intro length
  rcases vertices with _ | ⟨v, _ | ⟨w, rest⟩⟩
  · simp at length
  · exact (axiom1 v v (cycle.2.2 (v, v) (by simp [cycleEdges, edgesFrom]))).1 rfl
  · simp at length

-- Exclusion of a two-edge simple cycle.
/-- Traversing the two edges would give an edge and its reverse, forbidden by asymmetry. -/
theorem no_simple_cycle_length_two {E : V → V → Prop} (axiom1 : DirectedCausalLink E)
    {vertices : List V} (cycle : IsSimpleCycle (fun e => E e.1 e.2) vertices) : vertices.length ≠ 2 := by
  intro length
  rcases vertices with _ | ⟨v, _ | ⟨w, _ | ⟨x, rest⟩⟩⟩
  · simp at length
  · simp at length
  · exact (axiom1 v w (cycle.2.2 (v, w) (by simp [cycleEdges, edgesFrom]))).2
      (cycle.2.2 (w, v) (by simp [cycleEdges, edgesFrom]))
  · simp at length

-- Universal lower bound on compatible simple-cycle length.
/-- Positive cycle length and the two local exclusions force at least three edges. -/
theorem simple_cycle_length_ge_three {E : V → V → Prop} (axiom1 : DirectedCausalLink E)
    {vertices : List V} (cycle : IsSimpleCycle (fun e => E e.1 e.2) vertices) : 3 ≤ vertices.length := by
  have positive := List.length_pos_iff.mpr cycle.1
  have notOne := no_simple_cycle_length_one axiom1 cycle
  have notTwo := no_simple_cycle_length_two axiom1 cycle
  omega

-- The lower bound is attained by the geometric quantum.
/-- The three cyclic orientations obey Axiom 1 and close the simple cycle 0, 1, 2. -/
theorem geometric_quantum_attains_minimum :
    DirectedCausalLink triangleEdges ∧ IsSimpleCycle (fun e => triangleEdges e.1 e.2) [0, 1, 2] ∧
      (cycleEdges ([0, 1, 2] : List (Fin 3))).length = 3 := by
  have directed (v w : Fin 3) : triangleEdges v w → v ≠ w ∧ ¬ triangleEdges w v := by
    rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> (unfold triangleEdges; decide)
  refine ⟨directed,
    ⟨by decide, by decide, ?_⟩, rfl⟩
  intro e member
  have listed : e = (0, 1) ∨ e = (1, 2) ∨ e = (2, 0) := by
    simpa [cycleEdges, edgesFrom] using member
  rcases listed with rfl | rfl | rfl <;> (unfold triangleEdges; decide)

end QBD.Ch02

#print axioms QBD.Ch02.simple_cycle_length_ge_three
#print axioms QBD.Ch02.geometric_quantum_attains_minimum
