module

public import QBD.Ch08.L8_1_2_BraidGroupIsomorphism

@[expose] public section

open QBD.Ch06

namespace QBD.Ch08

theorem distant_commutativity {n : Nat} (i j : Fin (n - 1)) (apart : i.val + 1 < j.val) :
    ArtinBraid.ofWord [generator i] * ArtinBraid.ofWord [generator j] =
      ArtinBraid.ofWord [generator j] * ArtinBraid.ofWord [generator i] :=
  Quot.sound (.commute i j apart [])

theorem disjoint_generators_iff (n : Nat) :
    (∃ i j : Fin (n - 1), i.val + 1 < j.val) ↔ 4 ≤ n := by
  constructor
  · rintro ⟨i, j, gap⟩
    have bound := j.isLt
    omega
  · intro h
    exact ⟨⟨0, by omega⟩, ⟨2, by omega⟩, by change 1 < 2; omega⟩

/-- Updates at different coordinates commute, giving an independent-support model. -/
theorem independent_updates_commute {I A : Type} [DecidableEq I] (state : I → A)
    {i j : I} (different : i ≠ j) (a b : A) :
    updateAt (updateAt state i a) j b = updateAt (updateAt state j b) i a := by
  funext k
  by_cases hi : k = i <;> by_cases hj : k = j
  · exact False.elim (different (hi.symm.trans hj))
  all_goals simp [updateAt, hi, hj, different, Ne.symm different]

end QBD.Ch08

#print axioms QBD.Ch08.distant_commutativity
#print axioms QBD.Ch08.disjoint_generators_iff
#print axioms QBD.Ch08.independent_updates_commute
