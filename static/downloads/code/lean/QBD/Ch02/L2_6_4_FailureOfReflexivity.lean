module

public import QBD.Ch02.L2_6_2_EffectiveInfluence

@[expose] public section

namespace QBD.Ch02

-- The increasing-height square from §2.6.4.
def reflexivitySquare : FinTimestampedGraph 4 :=
  graphFrom [((0, 1), 1), ((1, 2), 2), ((2, 3), 3), ((3, 0), 4)]

/-- The two perimeter halves witness mutual influence although direct mediated self-pairs are impossible. -/
theorem square_closure_reflexive :
    (∀ x, ¬ FinMediated reflexivitySquare x x) ∧ FinMediated reflexivitySquare 0 2 ∧
      FinMediated reflexivitySquare 2 0 ∧ Reachable (FinMediated reflexivitySquare) 0 0 := by
  have forward : FinMediated reflexivitySquare 0 2 := ⟨[(0, 1), (1, 2)], by decide⟩
  have back : FinMediated reflexivitySquare 2 0 := ⟨[(2, 3), (3, 0)], by decide⟩
  exact ⟨mediated_irreflexive _, forward, back, .prepend forward (.single back)⟩

end QBD.Ch02

#print axioms QBD.Ch02.square_closure_reflexive
