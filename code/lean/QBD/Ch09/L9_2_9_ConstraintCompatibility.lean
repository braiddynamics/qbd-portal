module

public import QBD.Ch09.L9_2_8_DiagonalSectorPreservation

@[expose] public section

namespace QBD.Ch09

def validityWeight (valid : Word → Bool) : State Word :=
  fun w => if valid w then 1 else 0

theorem diagonal_commute (a b v : State Word) :
    diagonal a (diagonal b v) = diagonal b (diagonal a v) := by
  funext w
  change a w * (b w * v w) = b w * (a w * v w)
  rw [← Rat.mul_assoc, Rat.mul_comm (a w) (b w), Rat.mul_assoc]

theorem validity_commutes (e : Encoding Word) (valid : Word → Bool) (k : Fin 4)
    (v : State Word) :
    diagonal (validityWeight valid) (diagonal (imbalance e k) v) =
      diagonal (imbalance e k) (diagonal (validityWeight valid) v) :=
  diagonal_commute _ _ _

theorem signed_check_on_word (r j : Fin 5) (m : Fin 7) :
    signedCheck r m (rungWord j) = 1 := by
  by_cases h : r = j <;> simp only [signedCheck, rungWord, marked, h, decide_true, decide_false]
  all_goals revert m; decide +kernel

theorem signed_check_compatibility (r : Fin 5) (m : Fin 7) (k : Fin 4)
    (v : State RungWord) :
    diagonal (signedCheck r m) (diagonal (imbalance rungEncoding k) v) =
      diagonal (imbalance rungEncoding k) (diagonal (signedCheck r m) v) ∧
      ∀ j, signedCheck r m (rungWord j) = 1 :=
  ⟨diagonal_commute _ _ _, fun j => signed_check_on_word r j m⟩

end QBD.Ch09
