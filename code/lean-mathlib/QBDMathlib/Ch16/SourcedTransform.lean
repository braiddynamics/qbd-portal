module

public import QBDMathlib.Ch16.SourcedTransformSlice

@[expose] public section

namespace QBDMathlib.Ch16.Sourced.Balls
open Filter MeasureTheory Matrix Set BoundedContinuousFunction
open scoped Topology NNReal ENNReal
noncomputable section

open scoped Interval

variable {d : ℕ} {X : Type*} [MeasurableSpace X] {P : Data d X (Centers d)}

/-- Optional adapter for the original shell interface. The direct integrable
route below does not assume coarea or continuity of a shell density. -/
structure Shells (s : Slices P) where
  shell : Frame d → ℝ → Centers d → ℝ → ℝ
  regular : ∀ u τ, P.admitted u τ → ∀ c, Continuous (shell u τ c)
  coarea : ∀ u τ, P.admitted u τ → ∀ c R, 0 < R →
    weighted (dxz (d-1)) (tested P u (s.chart u τ)) c (R ^ 2) =
      ∫ r in (0 : ℝ)..R, (R ^ 2 - r ^ 2) * shell u τ c r

theorem shell_injective {s : Slices P} (a : Shells s) (u : Frame d) (τ : ℝ)
    (hu : P.admitted u τ) (hz : ∀ c R, 0 < R → a.shell u τ c R = 0)
    (e : Event X) (he : P.time u e.1 = τ) : boostQuadratic ((E P).1 e) u = 0 := by
  refine contractions_of_balls s hu ?_ e he
  intro c t ht
  have h := a.coarea u τ hu c (Real.sqrt t) (Real.sqrt_pos.mpr ht)
  rw [Real.sq_sqrt ht.le, intervalIntegral.integral_of_le (Real.sqrt_nonneg _)] at h
  rw [h]
  apply setIntegral_eq_zero_of_forall_eq_zero
  intro r hr
  rw [hz c r hr.1, mul_zero]

def toTransform (q : Comparison P) (s : Slices P) (a : Shells s) : Transform P where
  shell := a.shell
  factor := s.scale
  regular := a.regular
  nonzero := s.nonzero
  coarea b hb := by
    rw [flux_formula s q hb, a.coarea _ _ hb _ _ b.2.2.2.property]
  injective := shell_injective a

theorem integrable_first_law (q : Comparison P) (s : Slices P) (f : Coverage P)
    {D : Divergence d X} (c : Conservation P D) (m : MixedData P D) (n : NormalData P D) :
    FirstLaw P ↔ Vanishes P := by
  refine ⟨fun law => ?_, sourced_reverse q⟩
  have ht := tangential_residual f (tested_zero s q law)
  have hc := residual_conservation c
  have hm := mixed_radial_components m hc ht
  exact ⟨ht, hm, normal_radial_component n hc ht hm⟩

end
end QBDMathlib.Ch16.Sourced.Balls
