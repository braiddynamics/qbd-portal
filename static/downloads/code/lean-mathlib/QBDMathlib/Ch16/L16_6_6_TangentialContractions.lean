module

public import QBDMathlib.Ch16.L16_6_5_CorrectedEntropyDefect

@[expose] public section

namespace QBDMathlib.Ch16.Sourced
open Filter MeasureTheory Matrix
open scoped Topology Interval
noncomputable section

variable {d : ℕ} {X C : Type*} [MeasurableSpace X] {P : Data d X C}

theorem tangential_contractions (q : Comparison P) (r : Transform P) (law : FirstLaw P)
    (u : Frame d) (τ : ℝ) (hu : P.admitted u τ) (p : Event X) (hp : P.time u p.1 = τ) :
    boostQuadratic ((E P).1 p) u = 0 := by
  apply r.injective u τ hu _ p hp
  intro c R hR
  refine (vanishing_ball_integrals (r.regular u τ hu c) (fun s hs => ?_) R hR).2
  let b : Ball d C := (u, τ, c, ⟨s, hs⟩)
  have hb : Test P b := hu
  have h := corrected_entropy_defect q hb
  rw [law b hb, sub_self, r.coarea b hb] at h
  have hk : 0 < k P := by unfold k; have := P.positive; positivity
  exact (mul_eq_zero.mp ((div_eq_iff hk.ne').mp h.symm |>.trans (zero_mul _))).resolve_left
    (r.nonzero b hb)

end
end QBDMathlib.Ch16.Sourced
