module

public import QBDMathlib.Ch16.SourcedFirstLawDefs

@[expose] public section

namespace QBDMathlib.Ch16.Sourced
open Filter MeasureTheory Matrix
open scoped Topology Interval
noncomputable section

variable {d : ℕ} {X C : Type*} [MeasurableSpace X] {P : Data d X C}

theorem mixed_radial_components {D : Divergence d X} (m : MixedData P D)
    (hc : D (E P) = 0) (ht : Tangential P) : Mixed P :=
  fun i x => radial_constraint_vanishes _ (d + 1 : ℝ) (m.diff i x)
    (m.reduce hc ht i x) (m.limit i x)

end
end QBDMathlib.Ch16.Sourced
