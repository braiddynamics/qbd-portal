module

public import QBD.Ch07.Defs
public import QBD.Ch06.L6_3_4_LinearScalingOfCrossings
public import QBD.Ch06.L6_3_5_QuadraticScalingOfTorsion

@[expose] public section

open QBD.Ch06

namespace QBD.Ch07

/-- Independent crossing constructions add their baseline-subtracted costs. -/
theorem crossing_resource_additivity (unitCost baseline : Nat) (a b : BraidWord n) :
    crossingQuanta unitCost baseline (a ++ b) =
      baseline + CrossingComplexity unitCost a.length + CrossingComplexity unitCost b.length := by
  rw [linear_scaling_of_crossings, List.length_append]
  simp [CrossingComplexity, Nat.mul_add, Nat.add_assoc]

theorem minimal_positive_crossing_resources (unitCost baseline : Nat) {a b : BraidWord n}
    (pa : IsPositiveWord a) (pb : IsPositiveWord b) :
    IsMinimalCrossingDiagram (a ++ b) ∧
      crossingQuanta unitCost baseline (a ++ b) - baseline =
        CrossingComplexity unitCost a.length + CrossingComplexity unitCost b.length := by
  refine ⟨(positive_append_minimal pa pb).1, ?_⟩
  rw [crossing_resource_additivity, Nat.add_assoc, Nat.add_sub_cancel_left]

theorem isolated_ribbon_quanta (crossingUnit torsionUnit baseline : Nat)
    (word : BraidWord n) (twist : Int) :
    crossingQuanta crossingUnit baseline word - baseline + torsionQuanta torsionUnit twist.natAbs =
      CrossingComplexity crossingUnit word.length + TorsionalComplexity torsionUnit twist := by
  rw [linear_scaling_of_crossings, Nat.add_sub_cancel_left, torsion_quanta_eq_complexity]

end QBD.Ch07

#print axioms QBD.Ch07.crossing_resource_additivity
#print axioms QBD.Ch07.minimal_positive_crossing_resources
#print axioms QBD.Ch07.isolated_ribbon_quanta
