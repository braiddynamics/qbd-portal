module

public import QBDMathlib.Ch16.L16_6_7_TangentialResidual
public import QBDMathlib.Ch16.L16_6_8_ResidualConservation
public import QBDMathlib.Ch16.L16_6_9_MixedRadialComponents
public import QBDMathlib.Ch16.L16_6_10_NormalRadialComponent

@[expose] public section

namespace QBDMathlib.Ch16.Sourced
open Filter MeasureTheory Matrix
open scoped Topology Interval
noncomputable section

variable {d : ℕ} {X C : Type*} [MeasurableSpace X] {P : Data d X C}

theorem sourced_forward (q : Comparison P) (r : Transform P) (f : Coverage P)
    {D : Divergence d X} (c : Conservation P D) (m : MixedData P D) (n : NormalData P D)
    (law : FirstLaw P) : Vanishes P := by
  have ht := tangential_residual f (tangential_contractions q r law)
  have hc := residual_conservation c
  have hm := mixed_radial_components m hc ht
  exact ⟨ht, hm, normal_radial_component n hc ht hm⟩

theorem sourced_reverse (q : Comparison P) (h : Vanishes P) : FirstLaw P := by
  intro b hb
  apply sub_eq_zero.mp
  rw [corrected_entropy_defect q hb]
  have ht : ∀ p, (E P).1 p = 0 := h.1
  simp [B, density, ht, boostQuadratic]

theorem sourced_first_law_equivalence (q : Comparison P) (r : Transform P) (f : Coverage P)
    {D : Divergence d X} (c : Conservation P D) (m : MixedData P D) (n : NormalData P D) :
    FirstLaw P ↔ Vanishes P :=
  ⟨sourced_forward q r f c m n, sourced_reverse q⟩

end
end QBDMathlib.Ch16.Sourced
