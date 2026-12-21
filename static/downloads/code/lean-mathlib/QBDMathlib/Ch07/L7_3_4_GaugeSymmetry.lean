module

public import QBDMathlib.Ch07.Defs

@[expose] public section

open QBD QBD.Ch07

namespace QBDMathlib.Ch07

noncomputable def writhePhase (angle : ℝ) (w : WritheVector) : Circle :=
  Circle.exp (angle * (totalWrithe w : ℝ))

/-- A diagonal phase action preserves the probability of every basis amplitude. -/
theorem global_writhe_phase_probability (angle : ℝ) (w : WritheVector) (a : ℂ) :
    ‖(writhePhase angle w : ℂ) * a‖ ^ 2 = ‖a‖ ^ 2 := by
  rw [norm_mul, Circle.norm_coe, one_mul]

theorem global_writhe_phase_periodic (angle : ℝ) (w : WritheVector) :
    writhePhase (angle + 2 * Real.pi) w = writhePhase angle w := by
  apply Subtype.ext
  simp only [writhePhase, Circle.coe_exp, add_mul, Complex.ofReal_add, Complex.ofReal_mul,
    Complex.ofReal_ofNat, Complex.ofReal_intCast]
  rw [Complex.exp_add]
  have h : (2 * (Real.pi : ℂ) * (totalWrithe w : ℂ)) * Complex.I =
      (totalWrithe w : ℂ) * (2 * (Real.pi : ℂ) * Complex.I) := by ring
  rw [h, Complex.exp_int_mul_two_pi_mul_I, mul_one]

/-- Charge-sector preservation makes the global phase commute with the evolution kernel. -/
theorem gauge_symmetry (angle : ℝ) (kernel : WritheVector → WritheVector → ℂ)
    (preserves : ∀ out input, totalWrithe out ≠ totalWrithe input → kernel out input = 0)
    (out input : WritheVector) :
    (writhePhase angle out : ℂ) * kernel out input * ((writhePhase angle input)⁻¹ : Circle) =
      kernel out input := by
  by_cases same : totalWrithe out = totalWrithe input
  · have phase : writhePhase angle out = writhePhase angle input :=
      congrArg (fun k : Int => Circle.exp (angle * (k : ℝ))) same
    rw [phase, mul_comm (writhePhase angle input : ℂ), mul_assoc, ← Circle.coe_mul,
      mul_inv_cancel, Circle.coe_one, mul_one]
  · rw [preserves out input same, mul_zero, zero_mul]

noncomputable def linkTransport {V : Type} {G : DiGraph V} (link : V → V → Circle) :
    {u v : V} → Walk G u v → Circle
  | _, _, .nil _ => 1
  | u, _, @Walk.cons _ _ _ v _ _ tail => link u v * linkTransport link tail

noncomputable def gaugeLink (g : V → Circle) (link : V → V → Circle) : V → V → Circle :=
  fun u v => g u * link u v * (g v)⁻¹

theorem open_transport_covariant {V : Type} {G : DiGraph V} (g : V → Circle)
    (link : V → V → Circle) {u v : V} (path : Walk G u v) :
    linkTransport (gaugeLink g link) path = g u * linkTransport link path * (g v)⁻¹ := by
  induction path with
  | nil => simp [linkTransport]
  | @cons a b c _ tail ih =>
    simp only [linkTransport, gaugeLink] at ih ⊢
    rw [ih]
    group

theorem closed_transport_invariant {V : Type} {G : DiGraph V} (g : V → Circle)
    (link : V → V → Circle) {u : V} (path : Walk G u u) :
    linkTransport (gaugeLink g link) path = linkTransport link path := by
  rw [open_transport_covariant, mul_comm (g u), mul_assoc, mul_inv_cancel, mul_one]

end QBDMathlib.Ch07

#print axioms QBDMathlib.Ch07.global_writhe_phase_probability
#print axioms QBDMathlib.Ch07.global_writhe_phase_periodic
#print axioms QBDMathlib.Ch07.gauge_symmetry
#print axioms QBDMathlib.Ch07.open_transport_covariant
#print axioms QBDMathlib.Ch07.closed_transport_invariant
