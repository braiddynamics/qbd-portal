module

public import QBD.Ch07.L7_3_5_ConservationOfTotalWrithe
public import QBDMathlib.Ch07.Defs

@[expose] public section

open QBD.Ch06 QBD.Ch07

namespace QBDMathlib.Ch07

theorem charge_basis_action (w : WritheVector) :
    ChargeOperator (Finsupp.single w 1) = Finsupp.single w (charge w) := by
  rw [ChargeOperator, Finsupp.lsum_single]
  simp

theorem local_transfer_charge_conserved (w : WritheVector) (source target : Fin 3) (amount : Int) :
    charge (transferTwist w source target amount) = charge w := by
  rw [charge, charge, transfer_twist_conserves]

theorem certified_rewrite_charge_conserved {V : Type} [DecidableEq V] {G H : TaskGraph V}
    (labels : TaskGraph V → WritheVector) (diagram : TaskGraph V → BraidWord 3)
    (trace : TaskWord G H)
    (moves : trace.Respects (fun {A B} _ => BraidEquiv (diagram A) (diagram B)))
    (initial : totalWrithe (labels G) = writhe (diagram G))
    (final : totalWrithe (labels H) = writhe (diagram H)) :
    charge (labels G) = charge (labels H) := by
  rw [charge, charge, initial, final, protected_diagram_writhe_conserved diagram trace moves]

end QBDMathlib.Ch07

#print axioms QBDMathlib.Ch07.charge_basis_action
#print axioms QBDMathlib.Ch07.local_transfer_charge_conserved
#print axioms QBDMathlib.Ch07.certified_rewrite_charge_conserved
