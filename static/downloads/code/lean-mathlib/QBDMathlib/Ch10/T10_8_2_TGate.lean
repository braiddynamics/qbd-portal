module

public import QBD.Ch10.L10_8_7_TwistStructure
public import QBDMathlib.Ch10.L10_8_8_GateSetUniversality

@[expose] public section

namespace QBDMathlib.Ch10

open QBD.Ch10.Ribbon Matrix
noncomputable section

/-- Exact calibration of the admitted twist, alongside its diagram operations.
The calibration is a logical phase assignment to the physical rewrite. -/
theorem t_gate :
    (∀ a b c d : Word,
      comp (associator (a ++ b) c d) (associator a b (c ++ d)) =
        comp (comp (tensor (associator a b c) (QBD.Ch10.Ribbon.id d)) (associator a (b ++ c) d))
          (tensor (QBD.Ch10.Ribbon.id a) (associator b c d))) ∧
    (∀ a b : Word, comp (braid a b) (inverseBraid a b) = QBD.Ch10.Ribbon.id (a ++ b)) ∧
    (∀ a : Word, twist (dualWord a) = dualEndomorphism (twist a)) ∧
    (∀ a b : Word,
      twist (a ++ b) = comp (comp (tensor (twist a) (twist b)) (braid a b)) (braid b a)) ∧
    gateT = colorHolonomy (Real.pi / 4) ∧
    gateT.conjTranspose * gateT = 1 ∧
    gateT *ᵥ ket0 = ket0 ∧
    gateT *ᵥ ket1 = Complex.exp (((Real.pi / 4 : ℝ) : ℂ) * Complex.I) • ket1 ∧
    (∀ z : ℂ, gateT * σX * gateT.conjTranspose ≠ z • σX ∧
      gateT * σX * gateT.conjTranspose ≠ z • σY ∧
      gateT * σX * gateT.conjTranspose ≠ z • σZ ∧
      gateT * σX * gateT.conjTranspose ≠ z • (1 : LogicalMatrix)) ∧
    (∀ n : ℕ, 0 < n → htRotation ^ n ≠ 1) := by
  have basis := color_holonomy_basis (Real.pi / 4)
  rw [← gate_t_holonomy] at basis
  exact ⟨monoidal_pentagon, fun a b => (braid_inverse a b).1,
    twist_dual, twist_balancing, gate_t_holonomy, gate_t_unitary.1, basis.1, basis.2,
    gate_t_not_clifford, ht_rotation_infinite_order⟩

end
end QBDMathlib.Ch10
