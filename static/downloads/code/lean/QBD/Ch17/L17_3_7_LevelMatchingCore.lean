module
public import QBD.Ch17.Defs
@[expose] public section

namespace QBD.Ch17

theorem clearedLevelMatching (massLevel NL P2 twiceNR twiceAR : Int)
    (hL : massLevel = 2 * NL + P2 - 2) (hR : massLevel = twiceNR - twiceAR) :
    2 * NL + P2 - 2 = twiceNR - twiceAR := hL.symm.trans hR

theorem nsParityProjector_idempotent (F : Nat) (x : Int) :
    nsParityProjector F (nsParityProjector F x) = nsParityProjector F x := by
  by_cases h : F % 2 = 1 <;> simp [nsParityProjector, h]

theorem nsParityProjector_vacuum (x : Int) : nsParityProjector 0 x = 0 := rfl

theorem nsParityProjector_first (x : Int) : nsParityProjector 1 x = x := rfl

theorem masslessLeft (NL P2 : Nat) :
    2 * NL + P2 = 2 ↔ (NL = 1 ∧ P2 = 0) ∨ (NL = 0 ∧ P2 = 2) := by omega

/-- Each fermionic oscillator contributes its positive doubled NS frequency. -/
def doubledNSLevel (bosons : Nat) (fermions : List Nat) : Nat :=
  2 * bosons + (fermions.map (fun k => 2*k+1)).sum

theorem projected_ns_level (bosons : Nat) (fermions : List Nat)
    (hodd : fermions.length % 2 = 1) : 1 ≤ doubledNSLevel bosons fermions := by
  cases fermions with
  | nil => simp at hodd
  | cons k ks => simp only [doubledNSLevel, List.map_cons, List.sum_cons]; omega

end QBD.Ch17
