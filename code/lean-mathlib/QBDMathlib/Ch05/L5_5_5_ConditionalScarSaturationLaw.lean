module

public import QBDMathlib.Ch05.Defs
public import Mathlib.Analysis.SpecialFunctions.ExpDeriv
public import Mathlib.Analysis.Calculus.Deriv.MeanValue

@[expose] public section

namespace QBDMathlib.Ch05

theorem conditional_scar_saturation_law (scars : ℝ → ℝ) (rate capacity initial : ℝ)
    (ode : ∀ t, HasDerivAt scars (rate * (capacity - scars t)) t)
    (atZero : scars 0 = initial) (t : ℝ) :
    scars t = capacity + (initial - capacity) * Real.exp (-rate * t) := by
  let g (x : ℝ) := (scars x - capacity) * Real.exp (rate * x)
  have h (x : ℝ) : HasDerivAt g 0 x := by
    have d := ((ode x).sub_const capacity).mul (((hasDerivAt_id x).const_mul rate).exp)
    convert d using 1
    · rfl
    · simp only [id_eq]
      ring
  have constant : g t = g 0 := by
    apply (is_const_of_deriv_eq_zero (f := g) (fun x => (h x).differentiableAt)
      (fun x => (h x).deriv))
  have ci : g t = initial - capacity := by simpa [g, atZero] using constant
  have hc := congrArg (fun x => x * Real.exp (-(rate * t))) ci
  change (scars t - capacity) * Real.exp (rate * t) * Real.exp (-(rate * t)) =
    (initial - capacity) * Real.exp (-(rate * t)) at hc
  rw [mul_assoc, ← Real.exp_add, add_neg_cancel, Real.exp_zero, mul_one] at hc
  rw [neg_mul]
  linarith

end QBDMathlib.Ch05

#print axioms QBDMathlib.Ch05.conditional_scar_saturation_law
