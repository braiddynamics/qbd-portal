module

public import QBD.Ch02.FiniteModels

@[expose] public section

namespace QBD.Ch02

variable {n : Nat} {V : Type}

theorem directed_split {E : Edge V → Prop} {a b : V} {p q : List (Edge V)}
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
theorem mediated_irreflexive (G : FinTimestampedGraph n) : ∀ u, ¬ FinMediated G u u := by
  rintro u ⟨path, length, directed, _, simple⟩
  exact (List.nodup_cons.mp simple).1
    (finish_mem_targets directed (List.length_pos_iff.mp (by omega)))

-- Interior splits of mediated witnesses.
/-- Any decomposition into positive-length pieces yields simple increasing subpaths,
with a strictly increasing comparison between the terminal and initial edges at the join. -/
theorem mediated_interior_split {G : FinTimestampedGraph n} {a b : Fin n}
    {left right : List (Edge (Fin n))} (leftNonempty : left ≠ []) (rightNonempty : right ≠ [])
    (witness : FinMediatedPath G a b (left ++ right)) :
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
theorem mediated_split_at {G : FinTimestampedGraph n} {a b : Fin n} {p : List (Edge (Fin n))}
    (witness : FinMediatedPath G a b p) {j : Nat} (positive : 0 < j) (inside : j < p.length) :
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
  have splitWitness : FinMediatedPath G a b (p.take j ++ p.drop j) := by
    rw [List.take_append_drop]
    exact witness
  obtain ⟨mid, last, first, properties⟩ := mediated_interior_split left right splitWitness
  exact ⟨mid, last, first, left, right, properties⟩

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
theorem mediated_strict_join {G : FinTimestampedGraph n} {a mid b : Fin n}
    {left right : List (Edge (Fin n))} {last first : Edge (Fin n)}
    (leftPath : DirectedEdgePath G.edges a mid left) (rightPath : DirectedEdgePath G.edges mid b right)
    (leftSimple : IsSimple a left) (rightSimple : IsSimple mid right)
    (leftMono : IsEdgePathMonotone G.height left) (rightMono : IsEdgePathMonotone G.height right)
    (common : ∀ z, z ∈ a :: left.map Prod.snd → z ∈ mid :: right.map Prod.snd → z = mid)
    (ending : left.getLast? = some last) (starting : right.head? = some first)
    (increases : G.height last < G.height first) :
    FinMediatedPath G a b (left ++ right) := by
  have leftLength := List.length_pos_iff.mpr (List.ne_nil_of_mem (List.mem_of_getLast? ending))
  have rightLength := List.length_pos_iff.mpr (List.ne_nil_of_mem (List.mem_of_head? starting))
  refine ⟨by simp only [List.length_append]; omega, DirectedEdgePath.append leftPath rightPath, ?_, ?_⟩
  · exact List.pairwise_append.mpr ⟨leftMono, rightMono, fun e he f hf =>
      Nat.lt_of_le_of_lt (height_le_last leftMono ending e he)
        (Nat.lt_of_lt_of_le increases (first_height_le rightMono starting f hf))⟩
  · have combined : ((a :: left.map Prod.snd) ++ right.map Prod.snd).Nodup :=
      List.nodup_append.mpr ⟨leftSimple, (List.nodup_cons.mp rightSimple).2, fun z hz y hy eq => by
        subst y
        have join := common z hz (List.mem_cons_of_mem _ hy)
        exact (List.nodup_cons.mp rightSimple).1 (join ▸ hy)⟩
    simpa [IsSimple] using combined

end QBD.Ch02

#print axioms QBD.Ch02.mediated_irreflexive
#print axioms QBD.Ch02.mediated_interior_split
#print axioms QBD.Ch02.mediated_split_at
#print axioms QBD.Ch02.mediated_strict_join
