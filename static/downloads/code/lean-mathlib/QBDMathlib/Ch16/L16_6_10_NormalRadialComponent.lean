module

public import QBDMathlib.Ch16.SourcedFirstLawDefs

@[expose] public section

namespace QBDMathlib.Ch16.Sourced
open Filter MeasureTheory Matrix
open scoped Topology Interval
noncomputable section

variable {d : ℕ} {X C : Type*} [MeasurableSpace X] {P : Data d X C}

theorem normal_radial_component {D : Divergence d X} (n : NormalData P D)
    (hc : D (E P) = 0) (ht : Tangential P) (hm : Mixed P) : Normal P :=
  fun x => radial_constraint_vanishes _ (d : ℝ) (n.diff x)
    (n.reduce hc ht hm x) (n.limit x)

end
end QBDMathlib.Ch16.Sourced
