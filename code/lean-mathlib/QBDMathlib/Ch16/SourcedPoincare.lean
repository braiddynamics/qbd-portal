module

public import QBDMathlib.Ch16.SourcedGeometry
public import QBDMathlib.Ch16.SourcedTransform

@[expose] public section

namespace QBDMathlib.Ch16.Sourced.Geometry

variable {d : ℕ} {q : Chart d} {P : Data d (Point d) (Balls.Centers d)}

/-- The same chart data supply the tested residual and the covariant tensor.
No shell representation or radial equation is an input to this implication. -/
theorem integrable_poincare_forward (s : Sources q P) (m : Dictionaries P)
    (hc : Matched P) (slices : Balls.Slices P) (f : Directions q P)
    (hf : Falloff P) (law : FirstLaw P) : CovariantZero s := by
  obtain ⟨cover⟩ := chart_coverage s f
  have hr := residual_regular s
  exact covariant_forward s ((Balls.integrable_first_law (m.matching hc) slices cover
    (chart_conservation s) (mixed_data q hr hf) (normal_data q hr hf)).mp law)

/-- With matched corrections, integrable weighted contractions on the
translated slices determine the sourced equation throughout the chart. -/
theorem integrable_poincare_first_law (s : Sources q P) (m : Dictionaries P)
    (hc : Matched P) (slices : Balls.Slices P) (f : Directions q P)
    (hf : Falloff P) : FirstLaw P ↔ CovariantZero s :=
  ⟨integrable_poincare_forward s m hc slices f hf, covariant_reverse s m hc⟩

end QBDMathlib.Ch16.Sourced.Geometry
