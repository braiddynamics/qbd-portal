module

public import QBD.Ch07.Defs
public import QBD.Ch06.BraidAlgebra
public import QBD.Ch06.L6_1_5_TopologicalBarrier

@[expose] public section

open QBD.Ch06

namespace QBD.Ch07

def transferTwist (w : WritheVector) (source target : Fin 3) (amount : Int) : WritheVector :=
  fun i => w i + (if i = target then amount else 0) - (if i = source then amount else 0)

private theorem fin_three_values (i : Fin 3) : i = 0 ∨ i = 1 ∨ i = 2 := by
  have bound := i.isLt
  have h : i.val = 0 ∨ i.val = 1 ∨ i.val = 2 := by omega
  rcases h with h | h | h
  · exact .inl (Fin.ext h)
  · exact .inr (.inl (Fin.ext h))
  · exact .inr (.inr (Fin.ext h))

theorem transfer_twist_conserves (w : WritheVector) (source target : Fin 3) (amount : Int) :
    totalWrithe (transferTwist w source target amount) = totalWrithe w := by
  rcases fin_three_values source with rfl | rfl | rfl <;>
    rcases fin_three_values target with rfl | rfl | rfl <;>
    simp [totalWrithe, transferTwist] <;> omega

/-- An encoded protected task word preserves the Artin exponent sum. -/
theorem protected_diagram_writhe_conserved {V : Type} [DecidableEq V] {G H : TaskGraph V}
    (diagram : TaskGraph V → BraidWord 3) (trace : TaskWord G H)
    (moves : trace.Respects (fun {A B} _ => BraidEquiv (diagram A) (diagram B))) :
    writhe (diagram G) = writhe (diagram H) := by
  induction trace with
  | nil => rfl
  | cons _ _ ih => exact moves.1.writhe_eq.trans (ih moves.2)

theorem ribbon_parity_add_two (w : WritheVector) (i : Fin 3) :
    ribbonParity (fun j => w j + 2) i = ribbonParity w i := by
  unfold ribbonParity
  rw [show (w i + 2) % 2 = w i % 2 by omega]

theorem writhe_sign_pair_conserves (w : BraidWord n) (g : Crossing n) :
    writhe (g :: g.inverse :: w) = writhe w :=
  (BraidEquiv.cancel g w).writhe_eq

end QBD.Ch07

#print axioms QBD.Ch07.transfer_twist_conserves
#print axioms QBD.Ch07.protected_diagram_writhe_conserved
#print axioms QBD.Ch07.ribbon_parity_add_two
#print axioms QBD.Ch07.writhe_sign_pair_conserves
