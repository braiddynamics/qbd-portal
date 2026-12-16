module

public import QBDMathlib.Ch17.MarkedNetworkDefs

@[expose] public section

namespace QBDMathlib.Ch17.Marked
open Matrix
noncomputable section

/-- XZ and YW each cross all four partitions, independently of U. -/
def installedRecords (r : Region) (_relay : Bool) (_loc : Holder) : ℝ :=
  let x := decide (k r = 0)
  let z := decide (k r = 1)
  Real.log ((Fintype.card Label : ℝ) * (if x ≠ z then Fintype.card (Fin 3) else 1) *
    Fintype.card Input)

theorem record_cost (r : Region) (t : Bool) (loc : Holder) :
    installedRecords r t loc = Real.log 84 := by
  cases r <;> norm_num [installedRecords, k, Label, Input, Slot, Fintype.card_option]

end
end QBDMathlib.Ch17.Marked

