namespace ConstructorConfluence

variable {V : Type}

-- Edges are ordered pairs, and an edge set is their membership predicate.
def EdgeSet (V : Type) := V × V → Prop

-- Accumulate two sets of directed edges.
def edgeUnion (A B : EdgeSet V) : EdgeSet V := fun e => A e ∨ B e

-- Reverse an ordered edge.
def reverseEdge (e : V × V) : V × V := (e.2, e.1)

-- Retain exactly the nonloop proposals whose reversals are absent from the entire batch.
def reciprocalFilter (B : EdgeSet V) : EdgeSet V :=
  fun e => B e ∧ e.1 ≠ e.2 ∧ ¬ B (reverseEdge e)

-- The active snapshot assigns a natural-number height to each active edge.
structure TimestampedGraph (V : Type) where
  edges : EdgeSet V
  height : (e : V × V) → edges e → Nat

-- Creation height is one plus the maximum incoming height at the source, including zero.
def IsCreationHeight (G : TimestampedGraph V) (source : V) (height : Nat) : Prop :=
  ∃ maximum : Nat, height = 1 + maximum ∧
    (∀ (x : V) (hx : G.edges (x, source)), G.height (x, source) hx ≤ maximum) ∧
    (maximum = 0 ∨ ∃ (x : V) (hx : G.edges (x, source)), G.height (x, source) hx = maximum)

-- Both proposal sets consist of absent edges and share heights computed in the active snapshot.
structure FrozenBatch (G : TimestampedGraph V) (B₁ B₂ : EdgeSet V) where
  absent : ∀ e, edgeUnion B₁ B₂ e → ¬ G.edges e
  height : (e : V × V) → edgeUnion B₁ B₂ e → Nat
  creationHeight : ∀ e he, IsCreationHeight G e.1 (height e he)

-- The merge keeps an active edge's height and uses the frozen height for a retained proposal.
noncomputable def mergedHeight (G : TimestampedGraph V) (B : EdgeSet V)
    (h : (e : V × V) → B e → Nat) (e : V × V)
    (he : edgeUnion G.edges (reciprocalFilter B) e) : Nat := by
  classical
  exact if old : G.edges e then G.height e old else
    h e (he.elim (fun active => False.elim (old active)) And.left)

-- Candidate-relative PUC as in the geometric decomposition baseline.
def IsCompliant2Path (R : V → V → Prop) (u w v : V) : Prop :=
  R u w ∧ R w v ∧ ¬ R u v ∧ (∀ z : V, R u z ∧ R z v → z = w)

-- The five-vertex snapshot from §2.4.2.1 Part IV.
def sharingEdges : EdgeSet (Fin 5) :=
  fun e => e ∈ ([(0, 1), (1, 2), (2, 3), (3, 4), (0, 4)] : List (Fin 5 × Fin 5))

-- The two return-edge proposals obtained in the five-vertex snapshot.
def sharingBatch : EdgeSet (Fin 5) :=
  edgeUnion (fun e => e = (2, 0)) (fun e => e = (4, 2))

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

-- Uniqueness of a snapshot creation height.
/-- Independent computations at the same source agree, including on overlapping proposals. -/
theorem creationHeight_unique {G : TimestampedGraph V} {u : V} {h₁ h₂ : Nat}
    (first : IsCreationHeight G u h₁) (second : IsCreationHeight G u h₂) : h₁ = h₂ := by
  obtain ⟨m₁, rfl, upper₁, attained₁⟩ := first
  obtain ⟨m₂, rfl, upper₂, attained₂⟩ := second
  have le₁₂ : m₁ ≤ m₂ := attained₁.elim (fun eq => eq.symm ▸ Nat.zero_le m₂)
    (fun ⟨x, hx, eq⟩ => eq ▸ upper₂ x hx)
  have le₂₁ : m₂ ≤ m₁ := attained₂.elim (fun eq => eq.symm ▸ Nat.zero_le m₁)
    (fun ⟨x, hx, eq⟩ => eq ▸ upper₁ x hx)
  rw [Nat.le_antisymm le₁₂ le₂₁]

-- Frozen constructor confluence.
/-- Swapping the two proposals preserves the filtered set, merged edges, and each merged height. -/
theorem frozen_constructor_confluence (G : TimestampedGraph V) (B₁ B₂ : EdgeSet V)
    (batch : FrozenBatch G B₁ B₂) :
    reciprocalFilter (edgeUnion B₁ B₂) = reciprocalFilter (edgeUnion B₂ B₁) ∧
    edgeUnion G.edges (reciprocalFilter (edgeUnion B₁ B₂)) =
      edgeUnion G.edges (reciprocalFilter (edgeUnion B₂ B₁)) ∧
    (∀ e
      (h₁₂ : edgeUnion G.edges (reciprocalFilter (edgeUnion B₁ B₂)) e)
      (h₂₁ : edgeUnion G.edges (reciprocalFilter (edgeUnion B₂ B₁)) e),
      mergedHeight G (edgeUnion B₁ B₂) batch.height e h₁₂ =
        mergedHeight G (edgeUnion B₂ B₁) (fun x hx => batch.height x hx.symm) e h₂₁) := by
  have filtered : reciprocalFilter (edgeUnion B₁ B₂) =
      reciprocalFilter (edgeUnion B₂ B₁) := by
    funext e
    apply propext
    exact ⟨fun ⟨inBatch, nonloop, noReverse⟩ =>
      ⟨inBatch.symm, nonloop, fun reverse => noReverse reverse.symm⟩,
      fun ⟨inBatch, nonloop, noReverse⟩ =>
        ⟨inBatch.symm, nonloop, fun reverse => noReverse reverse.symm⟩⟩
  refine ⟨filtered, congrArg (edgeUnion G.edges) filtered, ?_⟩
  intro e h₁₂ h₂₁
  classical
  by_cases old : G.edges e <;> simp [mergedHeight, old]

-- A reciprocal pair cancels on its complete proposal set.
/-- Neither of two distinct reverse proposals survives the symmetric filter. -/
theorem reciprocal_pair_cancellation (u v : V) (_distinct : u ≠ v) :
    reciprocalFilter (edgeUnion (fun e => e = (u, v)) (fun e => e = (v, u))) =
      (fun _ => False) := by
  funext e
  apply propext
  constructor
  · rintro ⟨incoming, _, noReverse⟩
    rcases incoming with eq | eq
    · subst e
      exact noReverse (Or.inr rfl)
    · subst e
      exact noReverse (Or.inl rfl)
  · exact False.elim

-- Vertex sharing in frozen and sequential evaluation.
/-- The old paths pass PUC, inserting (2,0) creates exactly two competing two-paths
from 2 to 4, and the complete frozen batch retains both new edges. -/
theorem vertex_sharing_example :
    let old := fun u v => sharingEdges (u, v)
    let inserted := fun u v => edgeUnion sharingEdges (fun e => e = (2, 0)) (u, v)
    IsCompliant2Path old 0 1 2 ∧ IsCompliant2Path old 2 3 4 ∧
    (∀ e, sharingBatch e → ¬ sharingEdges e) ∧
    ¬ inserted 2 4 ∧
    (∀ z, inserted 2 z ∧ inserted z 4 ↔ z = 0 ∨ z = 3) ∧
    ¬ IsCompliant2Path inserted 2 3 4 ∧ reciprocalFilter sharingBatch = sharingBatch := by
  dsimp only
  have first : IsCompliant2Path (fun u v => sharingEdges (u, v)) 0 1 2 := by
    refine ⟨?_, ?_, ?_, ?_⟩
    · unfold sharingEdges
      decide
    · unfold sharingEdges
      decide
    · unfold sharingEdges
      decide
    · intro z hz
      simp (config := { decide := true }) [sharingEdges] at hz
      exact hz.2
  have second : IsCompliant2Path (fun u v => sharingEdges (u, v)) 2 3 4 := by
    refine ⟨?_, ?_, ?_, ?_⟩
    · unfold sharingEdges
      decide
    · unfold sharingEdges
      decide
    · unfold sharingEdges
      decide
    · intro z hz
      simp (config := { decide := true }) [sharingEdges] at hz
      exact hz.1
  have paths (z : Fin 5) :
      edgeUnion sharingEdges (fun e => e = (2, 0)) (2, z) ∧
      edgeUnion sharingEdges (fun e => e = (2, 0)) (z, 4) ↔ z = 0 ∨ z = 3 := by
    constructor
    · intro hz
      simp (config := { decide := true }) [edgeUnion, sharingEdges] at hz
      exact hz.symm
    · rintro (rfl | rfl) <;> (unfold edgeUnion sharingEdges; decide)
  refine ⟨first, second, ?_, ?_, paths, ?_, ?_⟩
  · intro e he
    rcases he with rfl | rfl <;> (unfold sharingEdges; decide)
  · unfold edgeUnion sharingEdges
    decide
  · intro compliant
    have impossible := compliant.2.2.2 0 ((paths 0).mpr (Or.inl rfl))
    exact (by decide : (0 : Fin 5) ≠ 3) impossible
  · funext e
    apply propext
    refine ⟨And.left, ?_⟩
    intro he
    rcases he with rfl | rfl
    · exact ⟨Or.inl rfl, by decide, by unfold sharingBatch edgeUnion reverseEdge; decide⟩
    · exact ⟨Or.inr rfl, by decide, by unfold sharingBatch edgeUnion reverseEdge; decide⟩

-- Arithmetic of perimeter displacements.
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

#print axioms frozen_constructor_confluence
#print axioms isolated_cycle_two_path
#print axioms reciprocal_chord_threshold
#print axioms chorded_cycle_asymmetric_irreflexive

end ConstructorConfluence
