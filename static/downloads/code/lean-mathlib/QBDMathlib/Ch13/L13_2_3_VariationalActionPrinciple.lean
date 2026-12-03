module

public import QBDMathlib.Ch13.Defs

@[expose] public section

open scoped BigOperators

namespace QBDMathlib.Ch13

open QBDMathlib.Ch11

/-- A positive common proportionality coefficient is a premise for the
complete tick ensemble. Chapter 11 supplies it on the oriented birth ensemble. -/
theorem variational_action_principle {Ω : Type} [Fintype Ω]
    (π : Distribution Ω) (ΔS ΔN₃ : Ω → ℝ) (cπ : ℝ) (hc : 0 < cπ)
    (h : expectation π ΔS = cπ * expectation π ΔN₃) :
    expectation π ΔN₃ = 0 ↔ expectation π ΔS = 0 := by
  rw [h, mul_eq_zero]
  simp [hc.ne']

theorem oriented_birth_action_proportionality {Ω : Type} [Fintype Ω]
    (π : Distribution Ω) (p q : Ω → Nat) (ΔN₃ : Ω → ℝ) (h : ∀ ω, ΔN₃ ω = 1) :
    let ΔS := fun ω => orientedActionIncrement (p ω) (q ω)
    ∃ cπ > 0, expectation π ΔS = cπ * expectation π ΔN₃ :=
  ⟨_, (by linarith [oriented_ensemble_coefficient_gt π p q]),
    action_complexity_proportionality π _ ΔN₃ h⟩

end QBDMathlib.Ch13
