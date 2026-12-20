module

public import QBD.Ch02.L2_6_2_EffectiveInfluence

@[expose] public section

namespace QBD.Ch02

-- Wrap an integer index onto the finite perimeter.
def wrapVertex (L : Nat) (positive : 0 < L) (i : Nat) : Fin L :=
  ⟨i % L, Nat.mod_lt _ positive⟩

-- The perimeter carries heights 1,2 on its first arc and 1 through L-2 on its second.
def timestampedPerimeter (L : Nat) (positive : 0 < L) : FinTimestampedGraph L :=
  TimestampedGraph.ofOptionalHeights fun e =>
    if e.2 = wrapVertex L positive (e.1.val + 1) then
      some (if e.1.val < 2 then e.1.val + 1 else e.1.val - 1)
    else none

-- A contiguous segment of successor edges on the perimeter.
def perimeterArc (L : Nat) (positive : 0 < L) (start length : Nat) : List (Edge (Fin L)) :=
  (List.range' start length).map (fun i => (wrapVertex L positive i, wrapVertex L positive (i + 1)))

-- The perimeter edge set is exactly the successor edges.
/-- The height map is present exactly when the target is the source's cyclic successor. -/
theorem perimeter_edge {L : Nat} (positive : 0 < L) (u v : Fin L) :
    (timestampedPerimeter L positive).edges (u, v) ↔ v = wrapVertex L positive (u.val + 1) := by
  simp [TimestampedGraph.edges, timestampedPerimeter, TimestampedGraph.ofOptionalHeights]

-- Successor commutes with reduction modulo the perimeter length.
/-- A step after wrapping is identical to wrapping after the step. -/
theorem wrap_successor {L : Nat} (positive : 0 < L) (i : Nat) :
    wrapVertex L positive (i + 1) = wrapVertex L positive ((wrapVertex L positive i).val + 1) :=
  Fin.ext (Nat.mod_add_mod i L 1).symm

-- A contiguous list of perimeter indices forms a directed path.
/-- It starts at the wrapped first index and finishes at the wrapped index after the last edge. -/
theorem perimeter_arc_directed {L : Nat} (positive : 0 < L) (start length : Nat) :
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
theorem perimeter_arc_vertices {L : Nat} (positive : 0 < L) (start length : Nat) :
    wrapVertex L positive start :: (perimeterArc L positive start length).map Prod.snd =
      (List.range' start (length + 1)).map (wrapVertex L positive) := by
  simp only [perimeterArc, List.map_map, List.range'_succ, List.map_cons]
  congr 1
  rw [List.range'_succ_left, List.map_map]
  rfl

-- Simplicity of a segment through at most one wrap.
/-- Two increasing indices in the segment remain distinct after wrapping when
the segment either stops short of the wrap or starts strictly after zero. -/
theorem perimeter_arc_simple {L : Nat} (positive : 0 < L) {start length : Nat}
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
    FinMediatedPath G a b left ∧ FinMediatedPath G b a right := by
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
    a.val = 0 ∧ b.val = 2 ∧ FinMediated G a b ∧ FinMediated G b a ∧ Reachable (FinMediated G) a a := by
  obtain ⟨_, _, _, left, right⟩ := perimeter_increasing_arcs L size
  exact ⟨by simp [wrapVertex], Nat.mod_eq_of_lt (by omega),
    ⟨_, left⟩, ⟨_, right⟩, .prepend ⟨_, left⟩ (.single ⟨_, right⟩)⟩

end QBD.Ch02

#print axioms QBD.Ch02.perimeter_increasing_arcs
#print axioms QBD.Ch02.perimeter_mutual_mediation
