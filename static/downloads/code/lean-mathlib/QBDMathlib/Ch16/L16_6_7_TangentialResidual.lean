module

public import QBDMathlib.Ch16.L16_6_6_TangentialContractions

@[expose] public section

namespace QBDMathlib.Ch16.Sourced
open Filter MeasureTheory Matrix
open scoped Topology Interval
noncomputable section

variable {d : ℕ} {X C : Type*} [MeasurableSpace X] {P : Data d X C}

theorem tangential_residual (f : Coverage P)
    (tested : ∀ u τ, P.admitted u τ → ∀ p : Event X, P.time u p.1 = τ →
      boostQuadratic ((E P).1 p) u = 0) : Tangential P := by
  intro p
  have atPoint (u : Frame d) (hu : Through P p.1 u) := tested u _ hu p rfl
  exact boost_polarization f.t _ (f.symm p) (v := 1/2) (w := 1/2) (by norm_num) (by norm_num)
    (atPoint _ (f.rest p.1))
    (fun i hi => atPoint _ (f.plus p.1 i hi))
    (fun i hi => atPoint _ (f.minus p.1 i hi))
    (fun i j hi hj hij => atPoint _ (f.pair p.1 i j hi hj hij))

end
end QBDMathlib.Ch16.Sourced
