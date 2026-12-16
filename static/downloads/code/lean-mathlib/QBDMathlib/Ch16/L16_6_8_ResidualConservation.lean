module

public import QBDMathlib.Ch16.SourcedFirstLawDefs

@[expose] public section

namespace QBDMathlib.Ch16.Sourced
open Filter MeasureTheory Matrix
open scoped Topology Interval
noncomputable section

variable {d : ℕ} {X C : Type*} [MeasurableSpace X] {P : Data d X C}

theorem residual_conservation {D : Divergence d X} (c : Conservation P D) :
    D (E P) = 0 := by
  rw [E, c.linear, c.bianchi, c.matter, smul_zero, sub_zero]

end
end QBDMathlib.Ch16.Sourced
