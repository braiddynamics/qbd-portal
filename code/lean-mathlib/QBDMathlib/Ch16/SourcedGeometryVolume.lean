module

public import QBDMathlib.Ch16.SourcedGeometryMetric

@[expose] public section

namespace QBDMathlib.Ch16.Sourced.Geometry
open Filter MeasureTheory Matrix
open scoped Topology
noncomputable section

abbrev Ambient (d : ℕ) := Fin (d+1) → ℝ

/-- Local adapted basis with the timelike unit vector first. The basis
enumeration is independent of the chart index order. -/
structure Plane (d : ℕ) where
  g : Ambient d →ₗ[ℝ] Ambient d →ₗ[ℝ] ℝ
  basis : Module.Basis (Fin (d+1)) ℝ (Ambient d)
  unit : g (basis 0) (basis 0) = -1
  tangent : ∀ i : Fin d, g (basis i.succ) (basis 0) = 0
  volume : Ambient d [⋀^Fin (d+1)]→ₗ[ℝ] ℝ

variable {d : ℕ} (p : Plane d)

def pull : Ambient d →ₗ[ℝ] ℝ where
  toFun v := p.volume (Matrix.vecCons v (fun i : Fin d => p.basis i.succ))
  map_add' := p.volume.map_vecCons_add _
  map_smul' := p.volume.map_vecCons_smul _

theorem tangent_column (i : Fin d) : pull p (p.basis i.succ) = 0 := by
  apply p.volume.map_eq_zero_of_eq _ (i := 0) (j := i.succ)
  · simp
  · exact (Fin.succ_ne_zero i).symm

/-- No orientation, normalization of the form, or time direction is used. -/
theorem contraction (v : Ambient d) :
    pull p v = -p.g v (p.basis 0) * pull p (p.basis 0) := by
  have he : pull p = (-pull p (p.basis 0)) • p.g.flip (p.basis 0) := by
    apply p.basis.ext
    intro i
    rw [LinearMap.smul_apply, LinearMap.flip_apply, smul_eq_mul]
    cases i using Fin.cases with
    | zero => rw [p.unit]; ring
    | succ i => rw [tangent_column, p.tangent, mul_zero]
  exact (LinearMap.congr_fun he v).trans (by simp [mul_comm])

theorem tangent_annihilation (v : Ambient d) (hv : p.g v (p.basis 0) = 0) :
    pull p v = 0 := by rw [contraction, hv, neg_zero, zero_mul]

theorem normalized_contraction (hn : pull p (p.basis 0) ≠ 0) (v : Ambient d) :
    pull p v / pull p (p.basis 0) = -p.g v (p.basis 0) := by
  rw [contraction p v, mul_div_cancel_right₀ _ hn]

structure Oriented (p : Plane d) : Prop where
  symmetric : ∀ v w, p.g v w = p.g w v
  future : 0 < p.basis 0 0
  spacelike : ∀ v, p.g v (p.basis 0) = 0 → v ≠ 0 → 0 < p.g v v
  positive : 0 < pull p (p.basis 0)

def asSlice (o : Oriented p) : Slice d where
  g := p.g
  symmetric := o.symmetric
  u := p.basis 0
  unit := p.unit
  future := o.future
  spacelike := o.spacelike
  pull := pull p
  tangent := tangent_annihilation p
  oriented := o.positive

end
end QBDMathlib.Ch16.Sourced.Geometry
