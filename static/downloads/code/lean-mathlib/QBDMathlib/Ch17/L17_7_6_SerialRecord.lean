module

public import QBDMathlib.Ch17.RelayDefs

@[expose] public section
namespace QBDMathlib.Ch17.Relay
open Matrix Marked QBDMathlib.Ch16.Cut
open scoped Kronecker
noncomputable section

def hops (r : Region) (withY : Bool) : ℕ :=
  let u := if withY then onY r else !onY r
  (decide (onY r ≠ u)).toNat + (decide (u ≠ !onY r)).toNat

theorem one_crossing (r : Region) (t : Bool) : hops r t = 1 := by
  cases r <;> cases t <;> decide

theorem serial_cost (r : Region) (t : Bool) (loc : Holder) :
    Real.log ((Fintype.card Label : ℝ) ^ hops r t * Fintype.card (Fin 3) *
      Fintype.card Input) = installedRecords r t loc := by
  rw [one_crossing,record_cost]
  norm_num [Label,Input,Slot,Fintype.card_option]

def transmissions (loc : Holder) : ℝ :=
  2 * Real.log (Fintype.card Label) + match loc with
    | .retained => Real.log 3 + Real.log 4
    | .environment => 0

theorem distributed_cost :
    transmissions .retained = Real.log 7 + Real.log 84 := by
  norm_num [transmissions,Label,Input,Slot,Fintype.card_option]
  rw [show (84 : ℝ) = 7 * (3 * 4) by norm_num, Real.log_mul (by norm_num) (by norm_num),
    Real.log_mul (by norm_num) (by norm_num)]
  ring
end
end QBDMathlib.Ch17.Relay
