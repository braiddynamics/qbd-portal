import QBD.Ch02.L2_4_2_ConstructorConfluence

namespace QBD.Ch02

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

end QBD.Ch02

#print axioms QBD.Ch02.isolated_cycle_chordless
#print axioms QBD.Ch02.isolated_cycle_two_path
#print axioms QBD.Ch02.reciprocal_chord_threshold
#print axioms QBD.Ch02.chorded_cycle_asymmetric_irreflexive
