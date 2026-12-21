module

public import QBD.Ch02.L2_4_2_ConstructorConfluence

@[expose] public section

namespace QBD.Ch02

universe u

-- Advance a vertex by a given offset around an isolated cycle.
def cycleShift {k : Nat} (i : Fin k) (offset : Nat) : Fin k :=
  ⟨(i.val + offset) % k, Nat.mod_lt _ (Nat.zero_lt_of_lt i.isLt)⟩

-- The only outgoing perimeter edge advances by one modulo the cycle length.
def PerimeterEdge {k : Nat} (u v : Fin k) : Prop :=
  v.val = (u.val + 1) % k

-- The return chord closes the perimeter path with two edges.
def returnChord {k : Nat} (i : Fin k) : Fin k × Fin k := (cycleShift i 2, i)

-- The isolated cycle after adjoining every candidate return chord.
def ChordedCycleEdge {k : Nat} (u v : Fin k) : Prop :=
  PerimeterEdge u v ∨ ∃ i, returnChord i = (u, v)

/-- Successive displacements compose by adding their offsets before modular reduction. -/
private theorem cycleShift_add {k : Nat} (i : Fin k) (a b : Nat) :
    cycleShift (cycleShift i a) b = cycleShift i (a + b) := by
  apply Fin.ext
  simp [cycleShift, Nat.add_assoc]

-- Nontrivial displacements within one circuit.
/-- An offset strictly between zero and a full circuit changes the vertex. -/
private theorem cycleShift_ne_self {k : Nat} (i : Fin k) {offset : Nat}
    (positive : 0 < offset) (short : offset < k) : cycleShift i offset ≠ i := by
  intro eq
  have same : (i.val + offset) % k = i.val := congrArg Fin.val eq
  have bound := i.isLt
  by_cases wraps : k ≤ i.val + offset
  · rw [Nat.mod_eq_sub_mod wraps, Nat.mod_eq_of_lt (by omega : i.val + offset - k < k)] at same
    omega
  · rw [Nat.mod_eq_of_lt (by omega : i.val + offset < k)] at same
    omega

-- Outgoing adjacency on the perimeter.
/-- Perimeter membership is equivalent to being the unique one-step successor. -/
private theorem perimeter_iff {k : Nat} {u v : Fin k} :
    PerimeterEdge u v ↔ v = cycleShift u 1 :=
  ⟨fun edge => Fin.ext edge, fun eq => congrArg Fin.val eq⟩

-- Chordlessness of the isolated perimeter.
/-- Vertices nonconsecutive in either direction have no perimeter edge between them. -/
theorem isolated_cycle_chordless {k : Nat} (_size : 4 ≤ k) (u v : Fin k)
    (notNext : v ≠ cycleShift u 1) (notPrevious : u ≠ cycleShift v 1) :
    ¬ PerimeterEdge u v ∧ ¬ PerimeterEdge v u :=
  ⟨fun edge => notNext (perimeter_iff.mp edge),
    fun edge => notPrevious (perimeter_iff.mp edge)⟩

-- Distinctness and PUC for the isolated perimeter.
/-- Every perimeter two-path has distinct vertices, has neither endpoint shortcut,
and is the unique path of length at most two between its endpoints. -/
theorem isolated_cycle_two_path {k : Nat} (size : 4 ≤ k) (i : Fin k) :
    let next := cycleShift i 1
    let last := cycleShift i 2
    i ≠ next ∧ i ≠ last ∧ next ≠ last ∧ ¬ PerimeterEdge last i ∧
      IsCompliant2Path PerimeterEdge i next last := by
  dsimp only
  have distinct₁ : i ≠ cycleShift i 1 := Ne.symm (cycleShift_ne_self i (by decide) (by omega))
  have distinct₂ : i ≠ cycleShift i 2 := Ne.symm (cycleShift_ne_self i (by decide) (by omega))
  have steps : cycleShift (cycleShift i 1) 1 = cycleShift i 2 := cycleShift_add i 1 1
  have distinct₃ : cycleShift i 1 ≠ cycleShift i 2 := by
    rw [← steps]
    exact Ne.symm (cycleShift_ne_self _ (by decide) (by omega))
  refine ⟨distinct₁, distinct₂, distinct₃, ?_, ?_⟩
  · intro reverse
    have third : i = cycleShift i 3 := (perimeter_iff.mp reverse).trans (cycleShift_add i 2 1)
    exact cycleShift_ne_self i (by decide) (by omega) third.symm
  · exact ⟨perimeter_iff.mpr rfl, perimeter_iff.mpr steps.symm,
      fun direct => distinct₃ (perimeter_iff.mp direct).symm,
      fun _ path => perimeter_iff.mp path.1⟩

-- Enumeration of candidate return chords.
/-- The target coordinate recovers the index, giving exactly one distinct candidate per vertex. -/
theorem return_chord_injective {k : Nat} : Function.Injective (@returnChord k) :=
  fun _ _ eq => congrArg Prod.snd eq

-- Exact threshold for reciprocal return chords.
/-- Two candidates are reversals precisely at length four for indices two steps apart. -/
theorem reciprocal_chord_threshold {k : Nat} (size : 4 ≤ k) (i j : Fin k) :
    returnChord i = reverseEdge (returnChord j) ↔ k = 4 ∧ j.val = (i.val + 2) % 4 := by
  constructor
  · intro reverse
    have ahead : cycleShift i 2 = j := congrArg Prod.fst reverse
    have back : i = cycleShift j 2 := congrArg Prod.snd reverse
    have circuit : i = cycleShift i 4 := back.trans ((congrArg (fun x => cycleShift x 2)
      ahead.symm).trans (cycleShift_add i 2 2))
    have four : k = 4 := by
      by_cases equal : k = 4
      · exact equal
      · exact False.elim (cycleShift_ne_self i (by decide) (by omega) circuit.symm)
    exact ⟨four, by simpa [cycleShift, four] using congrArg Fin.val ahead.symm⟩
  · rintro ⟨rfl, ahead⟩
    have next : j = cycleShift i 2 := Fin.ext ahead
    have circuit : cycleShift i 4 = i := by
      apply Fin.ext
      exact (Nat.add_mod_right i.val 4).trans (Nat.mod_eq_of_lt i.isLt)
    subst j
    exact Prod.ext rfl ((cycleShift_add i 2 2).trans circuit).symm

-- Reciprocal candidates above the four-cycle threshold.
/-- At length five or above, the reversal of a return chord is never another candidate. -/
theorem no_reciprocal_return_chords {k : Nat} (size : 5 ≤ k) (i j : Fin k) :
    returnChord i ≠ reverseEdge (returnChord j) := by
  intro reverse
  have four := ((reciprocal_chord_threshold (by omega) i j).mp reverse).1
  omega

-- Reciprocal perimeter and return edges.
/-- The reverse of a return chord skips one perimeter step for every cycle of length at least four. -/
theorem return_chord_not_reciprocal_to_perimeter {k : Nat} (size : 4 ≤ k) (i : Fin k) :
    ¬ PerimeterEdge (returnChord i).2 (returnChord i).1 := by
  obtain ⟨_, _, _, _, _, _, noShortcut, _⟩ := isolated_cycle_two_path size i
  exact noShortcut

-- Asymmetry and irreflexivity of the fully chorded isolated cycle.
/-- At length five or above, the perimeter together with all return chords has
neither opposite directed edges nor loops. -/
theorem chorded_cycle_asymmetric_irreflexive {k : Nat} (size : 5 ≤ k) :
    (∀ u v : Fin k, ChordedCycleEdge u v → ¬ ChordedCycleEdge v u) ∧
    (∀ u : Fin k, ¬ ChordedCycleEdge u u) := by
  have atLeastFour : 4 ≤ k := by omega
  have asymmetric (u v : Fin k) (forward : ChordedCycleEdge u v)
      (backward : ChordedCycleEdge v u) : False := by
    rcases forward with perimeter | ⟨i, chord⟩
    · rcases backward with backPerimeter | ⟨j, backChord⟩
      · have first := perimeter_iff.mp perimeter
        have second := perimeter_iff.mp backPerimeter
        rw [first, cycleShift_add] at second
        exact cycleShift_ne_self u (offset := 2) (by decide) (by omega) second.symm
      · exact return_chord_not_reciprocal_to_perimeter atLeastFour j
          (by simpa only [backChord] using perimeter)
    · rcases backward with backPerimeter | ⟨j, backChord⟩
      · exact return_chord_not_reciprocal_to_perimeter atLeastFour i
          (by simpa only [chord] using backPerimeter)
      · exact no_reciprocal_return_chords size i j (by rw [chord, backChord]; rfl)
  exact ⟨asymmetric, fun u loop => asymmetric u u loop loop⟩

private theorem edgesFrom_eq_ofFn {V : Type u} (a : V) (xs : List V) :
    edgesFrom a xs = List.ofFn (fun k : Fin xs.length =>
      ((a :: xs)[k.val]'(by simp; omega), xs[k.val])) := by
  induction xs generalizing a with
  | nil => simp [edgesFrom]
  | cons b xs ih =>
    rw [List.ofFn_succ]
    simp only [edgesFrom, Fin.val_zero, Fin.val_succ, List.getElem_cons_zero, List.getElem_cons_succ]
    rw [ih]

/-- A directed cycle uses the successor edge at each vertex, including the last-to-first edge. -/
private theorem cycle_edge_iff_successors {V : Type u} (E : Edge V → Prop) (vertices : List V) :
    (∀ e ∈ cycleEdges vertices, E e) ↔
      ∀ k : Fin vertices.length, E (vertices[k.val], vertices[(k.val + 1) % vertices.length]'
        (Nat.mod_lt _ (Nat.zero_lt_of_lt k.isLt))) := by
  cases vertices with
  | nil => simp [cycleEdges]
  | cons a xs =>
    rw [cycleEdges, edgesFrom_eq_ofFn]
    have length_eq : (xs ++ [a]).length = (a :: xs).length := by simp
    have edge_eq (k : Nat) (hk : k < (xs ++ [a]).length) :
        ((a :: (xs ++ [a]))[k]'(by simpa using Nat.lt_succ_of_lt hk), (xs ++ [a])[k]) =
        ((a :: xs)[k]'(by omega),
          (a :: xs)[(k + 1) % (a :: xs).length]'(Nat.mod_lt _ (by simp))) := by
      congr 1
      · exact List.getElem_append_left (as := a :: xs) (bs := [a]) (by omega)
      · by_cases beforeLast : k < xs.length
        · have nowrap : (k + 1) % (a :: xs).length = k + 1 :=
            Nat.mod_eq_of_lt (by simp; omega)
          simp only [List.getElem_append_left beforeLast, nowrap, List.getElem_cons_succ]
        · have last : k = xs.length := by simp at hk; omega
          have wrap : (k + 1) % (a :: xs).length = 0 := by simp [last]
          simp only [List.getElem_append_right (show xs.length ≤ k by omega), wrap]
          simp [last]
    constructor
    · intro all k
      have hk : k.val < (xs ++ [a]).length := length_eq.symm ▸ k.isLt
      have onCycle := all _ (List.mem_ofFn.mpr ⟨⟨k.val, hk⟩, rfl⟩)
      simpa only [edge_eq] using onCycle
    · intro all e member
      obtain ⟨k, rfl⟩ := List.mem_ofFn.mp member
      rw [edge_eq]
      exact all ⟨k.val, by rw [← length_eq]; exact k.isLt⟩

private theorem split_at_chord {V : Type u} {E : Edge V → Prop} {cycle : List V}
    (simple : IsSimpleCycle E cycle) (i j : Fin cycle.length)
    (nonSuccessor : j.val ≠ (i.val + 1) % cycle.length)
    (chord : E (cycle[i.val], cycle[j.val])) :
    ∃ short : List V, IsSimpleCycle E short ∧ short.length < cycle.length := by
  let n := cycle.length
  -- Walk from the target of the chord to its source, then close with the chord.
  let distance := if j.val ≤ i.val then i.val - j.val else n - j.val + i.val
  have hi := i.isLt
  have hj := j.isLt
  have distance_lt : distance < n := by dsimp [distance, n]; split <;> omega
  have endpoint : cycleShift j distance = i := by
    apply Fin.ext
    change (j.val + distance) % n = i.val
    dsimp only [distance]
    split
    · rw [show j.val + (i.val - j.val) = i.val by omega, Nat.mod_eq_of_lt hi]
    · rw [show j.val + (n - j.val + i.val) = n + i.val by omega, Nat.add_mod_left,
        Nat.mod_eq_of_lt hi]
  have short_length : distance + 1 < n := by
    apply Nat.lt_of_not_ge
    intro bound
    have full : distance + 1 = n := by omega
    apply nonSuccessor
    have eq : cycleShift i 1 = j := by
      rw [← endpoint, cycleShift_add, full]
      apply Fin.ext
      exact (Nat.add_mod_right _ _).trans (Nat.mod_eq_of_lt hj)
    exact (congrArg Fin.val eq).symm
  let short := List.ofFn fun k : Fin (distance + 1) => cycle[(cycleShift j k.val).val]
  have len : short.length = distance + 1 := List.length_ofFn
  have index (k : Nat) (hk : k < short.length) :
      short[k] = cycle[(cycleShift j k).val] := List.getElem_ofFn _
  have start : cycleShift j 0 = j := Fin.ext (by simp [cycleShift, Nat.mod_eq_of_lt hj])
  refine ⟨short, ⟨List.length_pos_iff.mp (by omega), ?_, ?_⟩, by omega⟩
  · apply List.nodup_iff_eq_of_getElem_eq.mpr
    intro a b ha hb eq
    rw [index, index] at eq
    have shifted : cycleShift j a = cycleShift j b :=
      Fin.ext (simple.2.1.eq_of_getElem_eq _ _ eq)
    have offset_ne (a b : Nat) (ab : a < b) (hb : b < short.length)
        (same : cycleShift j a = cycleShift j b) : False := by
      apply cycleShift_ne_self (cycleShift j a) (offset := b - a) (by omega) (by omega)
      rw [cycleShift_add, show a + (b - a) = b by omega, same]
    rcases Nat.lt_trichotomy a b with ab | equal | ba
    · exact (offset_ne a b ab hb shifted).elim
    · exact equal
    · exact (offset_ne b a ba ha shifted.symm).elim
  · apply (cycle_edge_iff_successors E short).mpr
    intro k
    have hk := k.isLt
    rw [index, index]
    by_cases closing : k.val = distance
    · simpa only [closing, len, Nat.mod_self, endpoint, start] using chord
    · have next : k.val + 1 < short.length := by omega
      have step := (cycle_edge_iff_successors E cycle).mp simple.2.2 (cycleShift j k.val)
      change E (cycle[(cycleShift j k.val).val],
        cycle[(cycleShift (cycleShift j k.val) 1).val]) at step
      simpa only [Nat.mod_eq_of_lt next, cycleShift_add] using step

/-- An internal chord closes a strictly shorter simple cycle in the original graph. -/
theorem chord_splits_simple_cycle {V : Type u} {E : Edge V → Prop} {cycle : List V}
    (simple : IsSimpleCycle E cycle) (_size : 4 ≤ cycle.length) (i j : Fin cycle.length)
    (_distinct : i ≠ j) (nonSuccessor : j.val ≠ (i.val + 1) % cycle.length)
    (chord : E (cycle[i.val], cycle[j.val])) :
    ∃ short : List V, IsSimpleCycle E short ∧ short.length < cycle.length :=
  split_at_chord simple i j nonSuccessor chord

/-- A shortest simple directed cycle has no internal chord, even when it has fewer than four vertices. -/
theorem shortest_cycle_is_chordless {V : Type u} {E : Edge V → Prop} {cycle : List V}
    (simple : IsSimpleCycle E cycle)
    (shortest : ∀ other, IsSimpleCycle E other → cycle.length ≤ other.length)
    (i j : Fin cycle.length) (_distinct : i ≠ j)
    (nonSuccessor : j.val ≠ (i.val + 1) % cycle.length) :
    ¬ E (cycle[i.val], cycle[j.val]) := by
  intro chord
  obtain ⟨short, shortSimple, shorter⟩ := split_at_chord simple i j nonSuccessor chord
  exact (Nat.not_lt_of_ge (shortest short shortSimple)) shorter

end QBD.Ch02

#print axioms QBD.Ch02.isolated_cycle_chordless
#print axioms QBD.Ch02.reciprocal_chord_threshold
#print axioms QBD.Ch02.chorded_cycle_asymmetric_irreflexive
#print axioms QBD.Ch02.chord_splits_simple_cycle
#print axioms QBD.Ch02.shortest_cycle_is_chordless
