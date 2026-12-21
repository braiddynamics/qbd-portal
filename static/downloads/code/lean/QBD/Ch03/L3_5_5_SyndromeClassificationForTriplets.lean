module

public import QBD.Ch03.Defs

@[expose] public section

namespace QBD.Ch03

abbrev OccupancyTriplet := Bool × Bool × Bool

def pairSyndrome (x : OccupancyTriplet) : OccupancyTriplet :=
  (xor x.1 x.2.1, xor x.2.1 x.2.2, xor x.2.2 x.1)

def complementTriplet (x : OccupancyTriplet) : OccupancyTriplet := (!x.1, !x.2.1, !x.2.2)

def volumeParity (x : OccupancyTriplet) : Bool := xor x.1 (xor x.2.1 x.2.2)

theorem pair_syndrome_even (x : OccupancyTriplet) : volumeParity (pairSyndrome x) = false := by
  obtain ⟨a, b, c⟩ := x
  cases a <;> cases b <;> cases c <;> rfl

theorem equal_pair_syndrome_iff (x y : OccupancyTriplet) :
    pairSyndrome x = pairSyndrome y ↔ y = x ∨ y = complementTriplet x := by
  obtain ⟨a, b, c⟩ := x
  obtain ⟨d, e, f⟩ := y
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> decide

theorem syndrome_classification_for_triplets :
    Function.Injective (fun x : OccupancyTriplet => (pairSyndrome x, volumeParity x)) := by
  intro x y combined
  obtain ⟨a, b, c⟩ := x
  obtain ⟨d, e, f⟩ := y
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;>
    simp [pairSyndrome, volumeParity] at combined ⊢

end QBD.Ch03

#print axioms QBD.Ch03.pair_syndrome_even
#print axioms QBD.Ch03.equal_pair_syndrome_iff
#print axioms QBD.Ch03.syndrome_classification_for_triplets
