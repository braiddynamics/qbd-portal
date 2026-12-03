module
public import QBD.Ch17.Defs
@[expose] public section

namespace QBD.Ch17

theorem chargeSwap_involutive (p : Int × Int) : chargeSwap (chargeSwap p) = p := by
  cases p
  rfl

theorem chargeSwap_bijective :
    (∀ ⦃p q⦄, chargeSwap p = chargeSwap q → p = q) ∧
      (∀ q, ∃ p, chargeSwap p = q) := by
  constructor
  · intro p q h
    simpa only [chargeSwap_involutive] using congrArg chargeSwap h
  · intro q
    exact ⟨chargeSwap q, chargeSwap_involutive q⟩

theorem chargeSwap_product (p : Int × Int) :
    (chargeSwap p).1 * (chargeSwap p).2 = p.1 * p.2 :=
  Int.mul_comm _ _

theorem chargeSwap_cutoff (K : Nat) (p : Int × Int) :
    cutoff K (chargeSwap p) ↔ cutoff K p := and_comm

theorem chargeSwap_cutoff_bijective (K : Nat) (q : Int × Int) (hq : cutoff K q) :
    ∃ p, cutoff K p ∧ chargeSwap p = q ∧ ∀ p', chargeSwap p' = q → p' = p := by
  refine ⟨chargeSwap q, (chargeSwap_cutoff K q).2 hq, chargeSwap_involutive q, ?_⟩
  intro p hp
  simpa only [chargeSwap_involutive] using congrArg chargeSwap hp

end QBD.Ch17
