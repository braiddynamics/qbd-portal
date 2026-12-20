module

public import QBD.Ch02.Defs

@[expose] public section

namespace QBD.Ch02

universe u

variable {V : Type u}

variable {n : Nat}

-- Filter the finite vertex set to the intermediate vertices of simple two-edge paths.
def middleVertices (E : Fin n → Fin n → Prop) [DecidableRel E] (v u : Fin n) : List (Fin n) :=
  (List.finRange n).filter (fun x => decide (x ≠ v ∧ x ≠ u ∧ E v x ∧ E x u))

-- List the direct path first when present, followed by one path per intermediate vertex.
def shortPaths (E : Fin n → Fin n → Prop) [DecidableRel E] (v u : Fin n) : List (List (Fin n)) :=
  if v = u then [] else
    (if E v u then [[v, u]] else []) ++ (middleVertices E v u).map (fun x => [v, x, u])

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

/--
THEOREM 3: PUC Precludes Alternative Intermediate Nodes
Proves that under the Principle of Unique Causality, no alternative intermediate node z ≠ w
can form a 2-path from u to v, certifying that 2-path routing channels are unique.
-/
theorem puc_precludes_alternative_intermediate :
    ∀ (R : (V → V → Prop)) (u w v : V),
    IsCompliant2Path R u w v →
    ∀ z : V, R u z → R z v → z = w := by
  intro R u w v h_puc z h_uz h_zv
  exact h_puc.2.2.2 z ⟨h_uz, h_zv⟩

/-- An admissible geometric support becomes a directed triangle when its return chord is added. -/
theorem geometric_closure_triangle {V : Type u} {G : DiGraph V} {v w u : V}
    (admitted : GeometricConstructibility G v w u) :
    (DiGraph.mk (fun a b => G.Adj a b ∨ (a, b) = (u, v))).ThreeCycle v w u := by
  obtain ⟨⟨vw, wu, vu, first, second⟩, _⟩ := admitted
  exact ⟨⟨vw, wu, vu, Or.inl first, Or.inl second⟩, Or.inr rfl⟩

/-- The return edge closes the admitted triangle, whose two original edges have unique support. -/
theorem geometric_closure_unique_triangle {G : DiGraph V} {v w u : V}
    (admitted : GeometricConstructibility G v w u) :
    let G' := DiGraph.mk (fun a b => G.Adj a b ∨ (a, b) = (u, v))
    G'.ThreeCycle v w u ∧ ¬ G.Adj v u ∧
      (∀ z, G.TwoPath v z u → z = w) ∧
      (DirectedCausalLink G.Adj → ∀ z, G.Adj v z ∧ G.Adj z u → z = w) :=
  ⟨geometric_closure_triangle admitted, admitted.2.1,
    fun z path => admitted.2.2 z path.2.2.2, fun _ => admitted.2.2⟩

end QBD.Ch02

#print axioms QBD.Ch02.puc_iff_short_paths_cardinality
#print axioms QBD.Ch02.puc_iff_short_paths_singleton
#print axioms QBD.Ch02.puc_precludes_alternative_intermediate
#print axioms QBD.Ch02.geometric_closure_triangle
#print axioms QBD.Ch02.geometric_closure_unique_triangle
