module

public import QBD.Ch06.L6_2_3_ExclusionOfUnbraidedClusters

@[expose] public section

namespace QBD.Ch06

theorem single_ribbon_trivial (b : ArtinBraid 1) : b = 1 := by
  induction b using Quot.inductionOn with | _ word =>
    rw [no_crossings (by decide) word]
    rfl

/-- On a reachable framing sector, legal relaxations of positive twist suffice for unwinding. -/
theorem single_ribbon_unwinds {S : Type} (relax : S → S → Prop) (twists : S → Nat)
    (step : ∀ x, 0 < twists x → ∃ y, relax x y ∧ twists y < twists x) (x : S) :
    ∃ y, (x = y ∨ QBD.Reachable relax x y) ∧ twists y = 0 := by
  induction x using WellFounded.induction (measure twists).wf with
  | h x ih =>
    by_cases h : twists x = 0
    · exact ⟨x, .inl rfl, h⟩
    · obtain ⟨y, xy, decreases⟩ := step x (Nat.pos_of_ne_zero h)
      obtain ⟨z, yz, zero⟩ := ih y decreases
      rcases yz with rfl | path
      · exact ⟨y, .inr (.single xy), zero⟩
      · exact ⟨z, .inr (path.prepend xy), zero⟩

end QBD.Ch06

#print axioms QBD.Ch06.single_ribbon_trivial
#print axioms QBD.Ch06.single_ribbon_unwinds
