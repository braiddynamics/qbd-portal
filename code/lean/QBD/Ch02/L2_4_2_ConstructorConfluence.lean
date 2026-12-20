module

public import QBD.Ch02.Defs

@[expose] public section

namespace QBD.Ch02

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

-- Both proposal sets consist of absent edges and share heights computed in the active snapshot.
structure FrozenBatch (G : RelTimestampedGraph V) (B₁ B₂ : EdgeSet V) where
  absent : ∀ e, edgeUnion B₁ B₂ e → ¬ G.edges e
  height : (e : V × V) → edgeUnion B₁ B₂ e → Nat
  creationHeight : ∀ e he, IsCreationHeight G e.1 (height e he)

-- The merge keeps an active edge's height and uses the frozen height for a retained proposal.
noncomputable def mergedHeight (G : RelTimestampedGraph V) (B : EdgeSet V)
    (h : (e : V × V) → B e → Nat) (e : V × V)
    (he : edgeUnion G.edges (reciprocalFilter B) e) : Nat := by
  classical
  exact if old : G.edges e then G.height e else
    h e (he.elim (fun active => False.elim (old active)) And.left)

-- The five-vertex snapshot from §2.4.2.1 Part IV.
def sharingEdges : EdgeSet (Fin 5) :=
  fun e => e ∈ ([(0, 1), (1, 2), (2, 3), (3, 4), (0, 4)] : List (Fin 5 × Fin 5))

-- The two return-edge proposals obtained in the five-vertex snapshot.
def sharingBatch : EdgeSet (Fin 5) :=
  edgeUnion (fun e => e = (2, 0)) (fun e => e = (4, 2))

-- Uniqueness of a snapshot creation height.
/-- Independent computations at the same source agree, including on overlapping proposals. -/
theorem creationHeight_unique {G : RelTimestampedGraph V} {u : V} {h₁ h₂ : Nat}
    (first : IsCreationHeight G u h₁) (second : IsCreationHeight G u h₂) : h₁ = h₂ := by
  obtain ⟨m₁, rfl, upper₁, attained₁⟩ := first
  obtain ⟨m₂, rfl, upper₂, attained₂⟩ := second
  have le₁₂ : m₁ ≤ m₂ := attained₁.elim (fun eq => eq.symm ▸ Nat.zero_le m₂)
    (fun ⟨x, hx, eq⟩ => eq.symm ▸ upper₂ x hx)
  have le₂₁ : m₂ ≤ m₁ := attained₂.elim (fun eq => eq.symm ▸ Nat.zero_le m₁)
    (fun ⟨x, hx, eq⟩ => eq.symm ▸ upper₁ x hx)
  rw [Nat.le_antisymm le₁₂ le₂₁]

-- Frozen constructor confluence.
/-- Swapping the two proposals preserves the filtered set, merged edges, and each merged height. -/
theorem frozen_constructor_confluence (G : RelTimestampedGraph V) (B₁ B₂ : EdgeSet V)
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

/-- The merge gives equal heights even when each batch order computes its own creation heights. -/
theorem frozen_constructor_confluence_independent_heights
    (G : RelTimestampedGraph V) (B₁ B₂ : EdgeSet V)
    (h₁₂ : (e : V × V) → edgeUnion B₁ B₂ e → Nat)
    (h₂₁ : (e : V × V) → edgeUnion B₂ B₁ e → Nat)
    (creation₁₂ : ∀ e he, IsCreationHeight G e.1 (h₁₂ e he))
    (creation₂₁ : ∀ e he, IsCreationHeight G e.1 (h₂₁ e he))
    (e : V × V)
    (he₁₂ : edgeUnion G.edges (reciprocalFilter (edgeUnion B₁ B₂)) e)
    (he₂₁ : edgeUnion G.edges (reciprocalFilter (edgeUnion B₂ B₁)) e) :
    mergedHeight G (edgeUnion B₁ B₂) h₁₂ e he₁₂ =
      mergedHeight G (edgeUnion B₂ B₁) h₂₁ e he₂₁ := by
  classical
  by_cases old : G.edges e
  · simp [mergedHeight, old]
  · simp only [mergedHeight, dite_eq_right old]
    exact creationHeight_unique (creation₁₂ e _) (creation₂₁ e _)

end QBD.Ch02

#print axioms QBD.Ch02.creationHeight_unique
#print axioms QBD.Ch02.frozen_constructor_confluence
#print axioms QBD.Ch02.reciprocal_pair_cancellation
#print axioms QBD.Ch02.vertex_sharing_example
#print axioms QBD.Ch02.frozen_constructor_confluence_independent_heights
