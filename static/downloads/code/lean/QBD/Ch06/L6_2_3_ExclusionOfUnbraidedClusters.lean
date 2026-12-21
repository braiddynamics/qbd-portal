module

public import QBD.Ch06.L6_1_3_ReducibilityOfTrivialTopologies

@[expose] public section

namespace QBD.Ch06

theorem no_crossings {n : Nat} (small : n ≤ 1) (word : BraidWord n) : word = [] := by
  cases word with
  | nil => rfl
  | cons g _ =>
    have bound := g.index.isLt
    omega

theorem unbraided_cluster_reduces {V : Type} [DecidableEq V]
    (word : BraidWord 0) (G : TaskGraph V) (e : Edge V) (present : e ∈ G.edges) :
    writhe word = 0 ∧ ∃ reduction : TaskWord G (G.delete e), reduction.deletions = 1 ∧
      (G.delete e).edges.length < G.edges.length := by
  rw [no_crossings (by decide) word]
  refine ⟨rfl, .cons (.del e present) (.nil _), rfl, ?_⟩
  exact del_decreases_complexity _ e present

/-- An unbraided cluster reduces to the empty graph by endpoint-local deletions. -/
theorem unbraided_cluster_locally_reducible {V : Type} [DecidableEq V]
    (word : BraidWord 0) (G : TaskGraph V) (nonempty : G.edges ≠ [])
    (dist : V → V → Nat) (self : ∀ v, dist v v = 0) :
    word = [] ∧ writhe word = 0 ∧
    LocalReducibility
      (fun t => t.HorizonSupported dist 0 (fun v => v = t.edge.1 ∨ v = t.edge.2))
      (fun _ => ()) (· = emptyTaskGraph V) (fun _ => 0) G := by
  have empty := no_crossings (by decide) word
  exact ⟨empty, by rw [empty]; rfl, edge_only_locally_reducible G nonempty dist self⟩

end QBD.Ch06

#print axioms QBD.Ch06.unbraided_cluster_reduces
#print axioms QBD.Ch06.unbraided_cluster_locally_reducible
