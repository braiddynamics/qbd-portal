module

public import QBD.Ch02.L2_7_8_BatchCausalPreservation

@[expose] public section

namespace QBD.Ch02

variable {V : Type}

-- The graded first-tick inputs.
structure GradedFirstTick (old merged : RelTimestampedGraph V) (B : Edge V → Prop)
    (grade : V → Nat) (h : Nat) : Prop where
  oldEdge : ∀ a b, old.edges (a, b) → old.height (a, b) = h ∧ grade b = grade a + 1
  chord : ∀ u v, B (u, v) →
    merged.height (u, v) = h + 1 ∧ ∃ w, old.edges (v, w) ∧ old.edges (w, u)

-- Exact grading drop for every mediated pair in the merged snapshot.
/-- The only possible increasing witness uses exactly one old edge followed by one
return chord, so the total grading change is one up and two down. -/
theorem first_tick_pair_drops_one {old merged : RelTimestampedGraph V} {B : Edge V → Prop}
    {grade : V → Nat} {h : Nat} (merge : BatchMerge old merged B)
    (graded : GradedFirstTick old merged B grade h) {a b : V}
    (arrow : Mediated merged a b) : grade b + 1 = grade a := by
  have edgeProfile (e : Edge V) (present : merged.edges e) :
      (merged.height e = h ∧ grade e.2 = grade e.1 + 1) ∨
      (merged.height e = h + 1 ∧ grade e.1 = grade e.2 + 2) := by
    rcases (merge.edges e).mp present with existing | newChord
    · obtain ⟨height, up⟩ := graded.oldEdge e.1 e.2 existing
      exact Or.inl ⟨(merge.oldHeight e existing).trans height, up⟩
    · obtain ⟨height, w, first, second⟩ := graded.chord e.1 e.2 newChord
      have up₁ := (graded.oldEdge e.2 w first).2
      have up₂ := (graded.oldEdge w e.1 second).2
      exact Or.inr ⟨height, by omega⟩
  obtain ⟨path, length, directed, mono, _⟩ := arrow
  rcases path with _ | ⟨first, _ | ⟨second, rest⟩⟩
  · simp at length
  · simp at length
  · obtain ⟨firstActive, start, secondActive, join, tailPath⟩ := directed
    obtain ⟨firstLt, tailMono⟩ := List.pairwise_cons.mp mono
    have increases := firstLt second (by simp)
    have steps : (merged.height first = h ∧ grade first.2 = grade first.1 + 1) ∧
        (merged.height second = h + 1 ∧ grade second.1 = grade second.2 + 2) := by
      rcases edgeProfile first firstActive with before | before <;>
        rcases edgeProfile second secondActive with after | after
      · omega
      · exact ⟨before, after⟩
      · omega
      · omega
    cases rest with
    | nil =>
      have endpoint : second.2 = b := tailPath
      have up := steps.1.2
      have down := steps.2.2
      rw [start] at up
      rw [join, endpoint] at down
      omega
    | cons third rest =>
      have tooHigh := (List.pairwise_cons.mp tailMono).1 third (by simp)
      have secondHeight := steps.2.1
      rcases edgeProfile third tailPath.1 with profile | profile <;> omega

-- Exact grading loss along counted chains.
/-- Each step drops the grading by one, so a chain of m steps drops it by exactly m. -/
theorem graded_chain_drop {R : V → V → Prop} {grade : V → Nat}
    (drops : ∀ a b, R a b → grade b + 1 = grade a) {m : Nat} {a b : V}
    (chain : RelationChain R m a b) : grade b + m = grade a := by
  induction chain with
  | one edge => exact drops _ _ edge
  | cons edge _ ih => have drop := drops _ _ edge; omega

-- Graded first-tick acyclicity before and after arbitrary deletion.
/-- Both relations drop the grading by one per witnessed step. A positive-length
chain has a positive grading loss, which excludes both closure diagonals. -/
theorem graded_first_tick_acyclic {old merged final : RelTimestampedGraph V} {B : Edge V → Prop}
    {grade : V → Nat} {h : Nat} (merge : BatchMerge old merged B)
    (graded : GradedFirstTick old merged B grade h)
    (retained : RetainedSubgraph merged final) :
    (∀ a b, Mediated final a b → grade b + 1 = grade a) ∧
    (∀ m a b, RelationChain (Mediated merged) m a b → grade b + m = grade a) ∧
    (∀ m a b, RelationChain (Mediated final) m a b → grade b + m = grade a) ∧
    (∀ a, ¬ Reachable (Mediated merged) a a) ∧ (∀ a, ¬ Reachable (Mediated final) a a) := by
  have mergedDrop (a b : V) := @first_tick_pair_drops_one V old merged B grade h merge graded a b
  have finalDrop (a b : V) (arrow : Mediated final a b) : grade b + 1 = grade a :=
    mergedDrop a b ((deletion_mediated_inclusion retained).1 a b arrow)
  have acyclic {R : V → V → Prop} (drops : ∀ a b, R a b → grade b + 1 = grade a)
      (a : V) (loop : Reachable R a a) : False := by
    obtain ⟨m, chain⟩ := loop.toChain
    have positive : 0 < m := by cases chain <;> omega
    have drop := graded_chain_drop drops chain
    omega
  exact ⟨finalDrop, fun _ _ _ => graded_chain_drop mergedDrop, fun _ _ _ => graded_chain_drop finalDrop,
    acyclic mergedDrop, acyclic finalDrop⟩

end QBD.Ch02

#print axioms QBD.Ch02.first_tick_pair_drops_one
#print axioms QBD.Ch02.graded_chain_drop
#print axioms QBD.Ch02.graded_first_tick_acyclic
