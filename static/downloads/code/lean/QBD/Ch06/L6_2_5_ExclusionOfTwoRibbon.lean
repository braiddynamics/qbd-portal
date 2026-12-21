module

public import QBD.Ch06.L6_1_3_ReducibilityOfTrivialTopologies

@[expose] public section

namespace QBD.Ch06

private def twoCrossing (positive : Bool) : Crossing 2 := ⟨0, positive⟩

private def twoNormal : Int → BraidWord 2
  | .ofNat k => List.replicate k (twoCrossing true)
  | .negSucc k => List.replicate (k + 1) (twoCrossing false)

private theorem two_normal_step (positive : Bool) (k : Int) :
    BraidEquiv (twoCrossing positive :: twoNormal k)
      (twoNormal ((twoCrossing positive).sign + k)) := by
  cases positive with
  | false =>
    cases k with
    | ofNat k =>
      cases k with
      | zero => exact .refl _
      | succ k =>
        rw [show (twoCrossing false).sign + Int.ofNat (k + 1) = Int.ofNat k by
          change -1 + (↑(k + 1) : Int) = ↑k
          omega]
        exact .cancel (twoCrossing false) (twoNormal (Int.ofNat k))
    | negSucc k =>
      rw [show (twoCrossing false).sign + Int.negSucc k = Int.negSucc (k + 1) by
        change -1 + Int.negSucc k = Int.negSucc (k + 1)
        omega]
      exact .refl _
  | true =>
    cases k with
    | ofNat k =>
      rw [show (twoCrossing true).sign + Int.ofNat k = Int.ofNat (k + 1) by
        change 1 + (k : Int) = ↑(k + 1)
        omega]
      exact .refl _
    | negSucc k =>
      cases k with
      | zero => exact .cancel (twoCrossing true) []
      | succ k =>
        rw [show (twoCrossing true).sign + Int.negSucc (k + 1) = Int.negSucc k by
          change 1 + Int.negSucc (k + 1) = Int.negSucc k
          omega]
        exact .cancel (twoCrossing true) (twoNormal (Int.negSucc k))

private theorem normalize_two (word : BraidWord 2) : BraidEquiv word (twoNormal (writhe word)) := by
  induction word with
  | nil => exact .refl _
  | cons g tail ih =>
    obtain ⟨i, positive⟩ := g
    have hi : i = 0 := Fin.ext (by have h := i.isLt; omega)
    subst i
    exact .trans (.cons _ ih) (two_normal_step positive (writhe tail))

private theorem writhe_replicate {n : Nat} (g : Crossing n) (k : Nat) :
    writhe (List.replicate k g) = (k : Int) * g.sign := by
  induction k with
  | zero => simp [writhe]
  | succ k ih =>
    simp only [List.replicate_succ, writhe, ih, Int.natCast_succ, Int.add_mul, Int.one_mul]
    omega

/-- The isomorphism sends the sole positive generator of B₂ to one. -/
theorem two_ribbon_integer_model :
    (∀ a b : ArtinBraid 2, a.exponentSum = b.exponentSum → a = b) ∧
      (∀ z : Int, ∃ b : ArtinBraid 2, b.exponentSum = z) ∧
      ∀ a b : ArtinBraid 2,
        (a * b).exponentSum = a.exponentSum + b.exponentSum := by
  refine ⟨?_, ?_, ?_⟩
  · intro a b
    induction a using Quot.inductionOn with | _ x =>
      induction b using Quot.inductionOn with | _ y =>
        intro h
        change writhe x = writhe y at h
        exact Quot.sound ((normalize_two x).trans (h ▸ (normalize_two y).symm))
  · intro z
    refine ⟨ArtinBraid.ofWord (twoNormal z), ?_⟩
    change writhe (twoNormal z) = z
    cases z <;> simp [twoNormal, writhe_replicate, twoCrossing, Crossing.sign] <;> omega
  · intro a b
    induction a using Quot.inductionOn with | _ x =>
      induction b using Quot.inductionOn with | _ y =>
        exact writhe_append x y

theorem two_ribbon_abelian : ArtinBraid.IsAbelian 2 := by
  intro a b
  apply two_ribbon_integer_model.1
  rw [two_ribbon_integer_model.2.2, two_ribbon_integer_model.2.2, Int.add_comm]

/-- Any multiplicative image of the two-strand group is abelian on its image. -/
theorem two_ribbon_image_commutes {M : Type} [Mul M] (f : ArtinBraid 2 → M)
    (mapMul : ∀ a b, f (a * b) = f a * f b) (a b : ArtinBraid 2) :
    f a * f b = f b * f a := by
  rw [← mapMul, ← mapMul, two_ribbon_abelian a b]

end QBD.Ch06

#print axioms QBD.Ch06.two_ribbon_integer_model
#print axioms QBD.Ch06.two_ribbon_abelian
#print axioms QBD.Ch06.two_ribbon_image_commutes
