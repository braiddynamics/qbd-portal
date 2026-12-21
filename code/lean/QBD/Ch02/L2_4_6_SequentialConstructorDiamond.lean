module

public import QBD.Ch02.L2_4_2_ConstructorConfluence

@[expose] public section

namespace QBD.Ch02

variable {V : Type}

-- Insert one fresh chord at its computed height.
def insertChord [DecidableEq V] (G : RelTimestampedGraph V) (chord : Edge V)
    (h : Nat) : RelTimestampedGraph V where
  E := fun e => G.edges e ∨ e = chord
  H := fun e => if e = chord then h else G.height e

-- Strictly increasing timestamps along successive edges, as in the asymmetry baseline.


-- The bounded constructor guard uses simple reverse paths ending below the proposed height.
def HasReverseWitness (G : RelTimestampedGraph V) (cutoff : Nat) (start finish : V)
    (height : Nat) : Prop :=
  ∃ (path : List (Edge V)) (last : Edge V),
    2 ≤ path.length ∧ path.length ≤ cutoff ∧
    DirectedEdgePath G.edges start finish path ∧ IsAdjacentHeightIncreasing G.height path ∧
    (start :: path.map Prod.snd).Nodup ∧ path.getLast? = some last ∧ G.height last < height

-- Admission includes an absent return chord, PUC, the snapshot height, and the reverse guard.
structure AdmissibleChord (G : RelTimestampedGraph V) (cutoff : Nat)
    (start middle finish : V) (height : Nat) : Prop where
  fresh : ¬ G.edges (finish, start)
  puc : IsCompliant2Path (fun a b => G.edges (a, b)) start middle finish
  creation : IsCreationHeight G finish height
  guard : ¬ HasReverseWitness G cutoff start finish height

-- Membership and height of an ordered pair unaffected by an insertion.
/-- Every pair distinct from the inserted chord keeps its old membership and height. -/
private theorem insertChord_other [DecidableEq V] (G : RelTimestampedGraph V)
    {chord pair : Edge V} (h : Nat) (different : pair ≠ chord) :
    ((insertChord G chord h).edges pair ↔ G.edges pair) ∧
    (insertChord G chord h).height pair = G.height pair := by
  simp [insertChord, RelTimestampedGraph.edges, RelTimestampedGraph.height, different]

/-- Every strictly increasing path ending away from the new chord's target avoids that chord
and remains the same strictly increasing path in the old snapshot, at any path length. -/
theorem increasing_path_after_insert [DecidableEq V] (G : RelTimestampedGraph V)
    (chord : Edge V) (h : Nat) (finish : V) (different : chord.2 ≠ finish)
    (dominates : ∀ z, G.edges (chord.2, z) → G.height (chord.2, z) ≤ h)
    (path : List (Edge V)) (start : V)
    (directed : DirectedEdgePath (insertChord G chord h).edges start finish path)
    (monotone : IsAdjacentHeightIncreasing (insertChord G chord h).height path) :
    (∀ e ∈ path, e ≠ chord) ∧
    DirectedEdgePath G.edges start finish path ∧ IsAdjacentHeightIncreasing G.height path := by
  induction path generalizing start with
  | nil => exact ⟨by simp, directed, trivial⟩
  | cons e rest ih =>
    obtain ⟨active, linked, tailPath⟩ := directed
    have tailMonotone : IsAdjacentHeightIncreasing (insertChord G chord h).height rest := by
      cases rest with
      | nil => trivial
      | cons => exact monotone.2
    obtain ⟨avoids, oldTail, oldMonotone⟩ := ih e.2 tailPath tailMonotone
    have firstOther : e ≠ chord := by
      intro eq
      subst e
      cases rest with
      | nil => exact different tailPath
      | cons next more =>
        obtain ⟨nextOld, nextSource, _⟩ := oldTail
        have nextOther := avoids next (by simp)
        have comparison := monotone.1
        have upper : G.height next ≤ h := by
          cases next
          cases nextSource
          exact dominates _ nextOld
        change (insertChord G chord h).height chord < (insertChord G chord h).height next
          at comparison
        rw [(insertChord_other G h nextOther).2] at comparison
        have chordHeight : (insertChord G chord h).height chord = h := by simp [insertChord, RelTimestampedGraph.height]
        rw [chordHeight] at comparison
        exact Nat.not_lt_of_ge upper comparison
    have firstOld := insertChord_other G h firstOther
    refine ⟨?_, ⟨firstOld.1.mp active, linked, oldTail⟩, ?_⟩
    · intro a ha
      rcases List.mem_cons.mp ha with eq | tail
      · exact eq.symm ▸ firstOther
      · exact avoids a tail
    · cases rest with
      | nil => trivial
      | cons next more =>
        have comparison := monotone.1
        change (insertChord G chord h).height e < (insertChord G chord h).height next
          at comparison
        rw [firstOld.2, (insertChord_other G h (avoids next (by simp))).2] at comparison
        exact ⟨comparison, oldMonotone⟩

-- Preserve the other candidate's local data after a single insertion.
/-- A chord away from the relevant incoming and outgoing sets preserves the candidate,
including its original height and its bounded reverse-witness guard. -/
private theorem admission_after_insert [DecidableEq V] (G : RelTimestampedGraph V)
    {a b start middle finish : V} {cutoff h hOther : Nat}
    (differentStart : a ≠ start) (differentSource : a ≠ finish)
    (differentTarget : b ≠ finish)
    (dominates : ∀ z, G.edges (b, z) → G.height (b, z) ≤ h)
    (candidate : AdmissibleChord G cutoff start middle finish hOther) :
    AdmissibleChord (insertChord G (a, b) h) cutoff start middle finish hOther ∧
    (∀ z, ((insertChord G (a, b) h).edges (z, finish) ↔ G.edges (z, finish)) ∧
      (insertChord G (a, b) h).height (z, finish) = G.height (z, finish)) := by
  let updated := insertChord G (a, b) h
  have outgoing (z : V) : updated.edges (start, z) ↔ G.edges (start, z) :=
    (insertChord_other G h (fun eq => differentStart (congrArg Prod.fst eq).symm)).1
  have incoming (z : V) : (updated.edges (z, finish) ↔ G.edges (z, finish)) ∧
      updated.height (z, finish) = G.height (z, finish) :=
    insertChord_other G h (fun eq => differentTarget (congrArg Prod.snd eq).symm)
  have unchangedReturn : updated.edges (finish, start) ↔ G.edges (finish, start) :=
    (insertChord_other G h (fun eq => differentSource (congrArg Prod.fst eq).symm)).1
  refine ⟨⟨fun present => candidate.fresh (unchangedReturn.mp present), ?_, ?_, ?_⟩, incoming⟩
  · obtain ⟨first, second, noBypass, unique⟩ := candidate.puc
    exact ⟨(outgoing middle).mpr first, (incoming middle).1.mpr second,
      fun bypass => noBypass ((outgoing finish).mp bypass), fun z path =>
        unique z ⟨(outgoing z).mp path.1, (incoming z).1.mp path.2⟩⟩
  · have creation := candidate.creation
    change IsCreationHeight updated finish hOther
    simpa only [IsCreationHeight, fun z => (incoming z).1, fun z => (incoming z).2] using creation
  · rintro ⟨path, last, minimum, bound, directed, mono, simple, endpoint, below⟩
    obtain ⟨avoids, oldPath, oldMono⟩ :=
      increasing_path_after_insert G (a, b) h finish differentTarget dominates path start
        directed mono
    have lastOther := avoids last (List.mem_of_getLast? endpoint)
    rw [(insertChord_other G h lastOther).2] at below
    exact candidate.guard ⟨path, last, minimum, bound, oldPath, oldMono, simple, endpoint, below⟩

-- Sequential constructor diamond for the two overlapping support paths.
/-- Inserting either candidate preserves the other's PUC, both endpoint exclusions,
incoming heights, and bounded guard. The two completed orders have the same union and heights. -/
theorem sequential_constructor_diamond [DecidableEq V] (G : RelTimestampedGraph V)
    (v w u x : V) (distinct : FourDistinct v w u x)
    (cutoff h₁ h₂ : Nat)
    (first : AdmissibleChord G cutoff v w u h₁)
    (second : AdmissibleChord G cutoff w u x h₂)
    (dominates₁ : ∀ z, G.edges (v, z) → G.height (v, z) ≤ h₁)
    (dominates₂ : ∀ z, G.edges (w, z) → G.height (w, z) ≤ h₂) :
    let G₁ := insertChord G (u, v) h₁
    let G₂ := insertChord G (x, w) h₂
    let G₁₂ := insertChord G₁ (x, w) h₂
    let G₂₁ := insertChord G₂ (u, v) h₁
    AdmissibleChord G₁ cutoff w u x h₂ ∧ AdmissibleChord G₂ cutoff v w u h₁ ∧
    (∀ z, (G₁.edges (z, x) ↔ G.edges (z, x)) ∧ G₁.height (z, x) = G.height (z, x)) ∧
    (∀ z, (G₂.edges (z, u) ↔ G.edges (z, u)) ∧ G₂.height (z, u) = G.height (z, u)) ∧
    (∀ h, IsCreationHeight G₁ x h → h = h₂) ∧
    (∀ h, IsCreationHeight G₂ u h → h = h₁) ∧
    G₁₂.edges = (fun e => G.edges e ∨ e = (u, v) ∨ e = (x, w)) ∧
    G₁₂.edges = G₂₁.edges ∧ (∀ e, G₁₂.height e = G₂₁.height e) := by
  obtain ⟨secondAfter, incomingX⟩ :=
    admission_after_insert G distinct.wu.symm distinct.ux distinct.vx dominates₁ second
  obtain ⟨firstAfter, incomingU⟩ :=
    admission_after_insert G distinct.vx.symm distinct.ux.symm distinct.wu dominates₂ first
  refine ⟨secondAfter, firstAfter, incomingX, incomingU,
    fun _ height => creationHeight_unique height secondAfter.creation,
    fun _ height => creationHeight_unique height firstAfter.creation, ?_, ?_, ?_⟩
  · funext e
    exact propext or_assoc
  · funext e
    apply propext
    change (G.edges e ∨ e = (u, v)) ∨ e = (x, w) ↔
      (G.edges e ∨ e = (x, w)) ∨ e = (u, v)
    rw [or_assoc, or_assoc]
    exact or_congr Iff.rfl or_comm
  · intro e
    have different : (u, v) ≠ (x, w) := fun eq => distinct.ux (congrArg Prod.fst eq)
    by_cases eq₁ : e = (u, v)
    · subst e
      simp [insertChord, RelTimestampedGraph.edges, RelTimestampedGraph.height, different]
    · by_cases eq₂ : e = (x, w)
      · simp only [insertChord, RelTimestampedGraph.edges, RelTimestampedGraph.height,
          ite_eq_right eq₁, ite_eq_left eq₂]
      · simp only [insertChord, RelTimestampedGraph.edges, RelTimestampedGraph.height,
          ite_eq_right eq₁, ite_eq_right eq₂]

end QBD.Ch02

#print axioms QBD.Ch02.increasing_path_after_insert
#print axioms QBD.Ch02.sequential_constructor_diamond
