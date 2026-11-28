import QBD.Ch06.L6_1_3_ReducibilityOfTrivialTopologies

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

end QBD.Ch06

#print axioms QBD.Ch06.unbraided_cluster_reduces
