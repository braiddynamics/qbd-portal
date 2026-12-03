module

public import QBDMathlib.Ch10.L10_5_2_SingletTransparency
public import QBDMathlib.Ch10.L10_5_3_ColorPhase

@[expose] public section

namespace QBDMathlib.Ch10

open scoped Kronecker

theorem logical_z_gate [Fintype G] [Fintype K] [DecidableEq K]
    (ρ : G → LogicalMatrix) (B : G → Matrix K K ℂ) (P : LogicalMatrix)
    (singlet : ∀ a, ρ a * P = 0) (t : ℝ) (k : ℤ) :
    NormedSpace.exp ((-Complex.I * t) • probeHamiltonian ρ B) *
      (P ⊗ₖ (1 : Matrix K K ℂ)) = P ⊗ₖ (1 : Matrix K K ℂ) ∧
    colorHolonomy (Real.pi + 2 * Real.pi * k) = σZ ∧
    (colorHolonomy (Real.pi + 2 * Real.pi * k)).conjTranspose *
      colorHolonomy (Real.pi + 2 * Real.pi * k) = 1 :=
  ⟨singlet_probe_evolution ρ B P singlet t, color_holonomy_logical_z k,
    (color_holonomy_unitary _).1⟩

end QBDMathlib.Ch10
