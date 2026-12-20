module

public import QBD.Ch07.L7_2_3_ForbiddenOccupancy
public import QBDMathlib.Ch07.Defs

@[expose] public section

namespace QBDMathlib.Ch07

/-- Coefficients of the two-fermion exterior product in a common one-particle basis. -/
noncomputable def antisymmetrize (ψ χ : Label → ℂ) : Label → Label → ℂ :=
  fun i j => ψ i * χ j - χ i * ψ j

theorem fermion_exchange_sign (ψ χ : Label → ℂ) (i j : Label) :
    antisymmetrize ψ χ j i = -antisymmetrize ψ χ i j := by
  unfold antisymmetrize
  ring

theorem identical_fermion_state_vanishes (ψ : Label → ℂ) : antisymmetrize ψ ψ = 0 := by
  funext i j
  simp [antisymmetrize]

theorem identical_mode_probability_zero (ψ χ : Label → ℂ) (i : Label) :
    ‖antisymmetrize ψ χ i i‖ ^ 2 = 0 := by
  simp [antisymmetrize, mul_comm]

end QBDMathlib.Ch07

#print axioms QBDMathlib.Ch07.fermion_exchange_sign
#print axioms QBDMathlib.Ch07.identical_fermion_state_vanishes
#print axioms QBDMathlib.Ch07.identical_mode_probability_zero
