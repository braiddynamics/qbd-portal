module

public import QBDMathlib.Ch16.SourcedFirstLawDefs

@[expose] public section

namespace QBDMathlib.Ch16.Sourced
open Filter MeasureTheory Matrix
open scoped Topology Interval
noncomputable section

/-- Test the raised form against an arbitrary covector with metric dual v.
For dxᵇ this gives −uᵇ times the induced volume. -/
theorem normal_pullback {d : ℕ} (s : Slice d) (v : Fin (d+1) → ℝ) :
    s.pull v = -s.g v s.u * s.pull s.u := by
  have ht : s.g (v + s.g v s.u • s.u) s.u = 0 := by
    simp [s.unit]
  have h := s.tangent _ ht
  rw [map_add, map_smul, smul_eq_mul] at h
  linarith

end
end QBDMathlib.Ch16.Sourced
