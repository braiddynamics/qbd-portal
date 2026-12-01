module

public import QBDMathlib.Ch14.L14_2_3_EmergentTetrad
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.LinearAlgebra.Dimension.Constructions

@[expose] public section

open Filter Matrix
open scoped Topology BigOperators Matrix

namespace QBDMathlib.Ch14

theorem continuous_quadraticForm {ι : Type*} [Fintype ι] :
    Continuous (fun p : Matrix ι ι ℝ × (ι → ℝ) => quadraticForm p.1 p.2) := by
  unfold quadraticForm dotProduct Matrix.mulVec
  fun_prop

theorem limiting_lightlike {ι : Type*} [Fintype ι]
    {g : Matrix ι ι ℝ} {k : ι → ℝ} {gn : ℕ → Matrix ι ι ℝ} {kn : ℕ → ι → ℝ}
    (hg : Tendsto gn atTop (𝓝 g)) (hk : Tendsto kn atTop (𝓝 k))
    (hnull : Tendsto (fun n => quadraticForm (gn n) (kn n)) atTop (𝓝 0)) :
    quadraticForm g k = 0 :=
  tendsto_nhds_unique ((continuous_quadraticForm.tendsto (g, k)).comp (hg.prodMk_nhds hk)) hnull

theorem quadraticForm_reindex {ι κ : Type*} [Fintype ι] [Fintype κ] (e : ι ≃ κ)
    (g : Matrix ι ι ℝ) (v : κ → ℝ) :
    quadraticForm (Matrix.reindex e e g) v = quadraticForm g (v ∘ e) := by
  simp only [quadraticForm, dotProduct, Matrix.mulVec, Matrix.reindex_apply, Matrix.submatrix_apply]
  rw [← e.sum_comp]
  simp only [Equiv.symm_apply_apply, Function.comp_apply]
  congr 1
  funext i
  rw [← e.sum_comp]
  simp

def spatialPart (k : SpacetimeIndex → ℝ) : SpatialIndex → ℝ :=
  fun i => k (spacetimeIndex (Sum.inr i))

private theorem adm_blocks_shear (N : ℝ) (β : SpatialIndex → ℝ)
    (g : Matrix SpatialIndex SpatialIndex ℝ) :
    let S := Matrix.fromBlocks (1 : Matrix (Fin 1) (Fin 1) ℝ) 0 (shiftColumn β) (1 : Matrix SpatialIndex SpatialIndex ℝ)
    admBlocks N β g = Sᵀ * (Matrix.fromBlocks (timeBlock (-(N ^ 2))) 0 0 g) * S := by
  simp [admBlocks, Matrix.fromBlocks_transpose, Matrix.fromBlocks_multiply, Matrix.mul_assoc]

theorem adm_line_element (N : ℝ) (β : SpatialIndex → ℝ)
    (g : Matrix SpatialIndex SpatialIndex ℝ) (k : SpacetimeIndex → ℝ) :
    quadraticForm (admMetric N β g) k =
      -(N ^ 2) * (k 0) ^ 2 + quadraticForm g (spatialPart k + k 0 • β) := by
  rw [admMetric, quadraticForm_reindex, adm_blocks_shear]
  let S := Matrix.fromBlocks (1 : Matrix (Fin 1) (Fin 1) ℝ) 0 (shiftColumn β) (1 : Matrix SpatialIndex SpatialIndex ℝ)
  let w := S *ᵥ (k ∘ spacetimeIndex)
  have hw₀ (i : Fin 1) : w (Sum.inl i) = k 0 := by
    have hi : i = 0 := Subsingleton.elim _ _
    subst i
    simp [w, S, Matrix.fromBlocks_mulVec, show spacetimeIndex (Sum.inl 0) = 0 from rfl]
  have hw₁ (i : SpatialIndex) : w (Sum.inr i) = (spatialPart k + k 0 • β) i := by
    simp [w, S, Matrix.fromBlocks_mulVec, shiftColumn, Matrix.mulVec, dotProduct, spatialPart,
      Pi.smul_apply, smul_eq_mul, show spacetimeIndex (Sum.inl 0) = 0 from rfl,
      add_comm, mul_comm]
  change quadraticForm (Sᵀ * Matrix.fromBlocks (timeBlock (-(N ^ 2))) 0 0 g * S)
    (k ∘ spacetimeIndex) = _
  simp only [quadraticForm, ← Matrix.mulVec_mulVec, Matrix.dotProduct_transpose_mulVec]
  rw [dotProduct_comm]
  change w ⬝ᵥ (Matrix.fromBlocks (timeBlock (-(N ^ 2))) 0 0 g *ᵥ w) = _
  simp [dotProduct, Fintype.sum_sum_type, hw₀, hw₁,
    Matrix.mulVec, timeBlock]
  ring

/-- The spatial subspace is the kernel of the time-coordinate projection. -/
def admSpatialSlice : Submodule ℝ (SpacetimeIndex → ℝ) :=
  LinearMap.ker (LinearMap.proj (0 : SpacetimeIndex))

noncomputable def admSpatialSliceEquiv : admSpatialSlice ≃ₗ[ℝ] (SpatialIndex → ℝ) := by
  let projection : admSpatialSlice →ₗ[ℝ] (SpatialIndex → ℝ) :=
    { toFun := fun v => spatialPart v
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  apply LinearEquiv.ofBijective projection
  constructor
  · intro v w h
    apply Subtype.ext
    funext i
    obtain ⟨j, rfl⟩ := spacetimeIndex.surjective i
    cases j with
    | inl t =>
      have ht : t = 0 := Subsingleton.elim _ _
      subst t
      exact (LinearMap.mem_ker.mp v.property).trans (LinearMap.mem_ker.mp w.property).symm
    | inr j => exact congrFun h j
  · intro v
    let w : SpacetimeIndex → ℝ := Sum.elim (fun _ : Fin 1 => 0) v ∘ spacetimeIndex.symm
    have hw : w ∈ admSpatialSlice := LinearMap.mem_ker.mpr rfl
    refine ⟨⟨w, hw⟩, ?_⟩
    funext j
    change w (spacetimeIndex (Sum.inr j)) = v j
    simp [w]

theorem adm_spatial_finrank : Module.finrank ℝ admSpatialSlice = 3 := by
  rw [admSpatialSliceEquiv.finrank_eq, Module.finrank_pi, Fintype.card_fin]

theorem adm_spatial_positive (N : ℝ) (β : SpatialIndex → ℝ)
    (g : Matrix SpatialIndex SpatialIndex ℝ) (hg : g.PosDef) (k : SpacetimeIndex → ℝ)
    (ht : k 0 = 0) (hk : spatialPart k ≠ 0) :
    0 < quadraticForm (admMetric N β g) k := by
  rw [adm_line_element, ht]
  simpa [quadraticForm] using hg.dotProduct_mulVec_pos hk

theorem adm_spatial_slice_pos (N : ℝ) (β : SpatialIndex → ℝ)
    (g : Matrix SpatialIndex SpatialIndex ℝ) (hg : g.PosDef)
    (k : admSpatialSlice) (hk : k ≠ 0) : 0 < quadraticForm (admMetric N β g) k := by
  apply adm_spatial_positive N β g hg k (LinearMap.mem_ker.mp k.property)
  intro hz
  apply hk
  apply admSpatialSliceEquiv.injective
  exact hz

theorem adm_timelike_direction {N : ℝ} (hN : 0 < N) (β : SpatialIndex → ℝ)
    (g : Matrix SpatialIndex SpatialIndex ℝ) :
    ∃ k : SpacetimeIndex → ℝ, k 0 = 1 ∧ quadraticForm (admMetric N β g) k < 0 := by
  let k : SpacetimeIndex → ℝ := Sum.elim (fun _ : Fin 1 => 1) (-β) ∘ spacetimeIndex.symm
  have h0 : k 0 = 1 := rfl
  have hspace : spatialPart k = -β := by
    funext i
    simp [k, spatialPart]
  refine ⟨k, h0, ?_⟩
  rw [adm_line_element, h0, hspace]
  simpa [quadraticForm] using neg_neg_of_pos (pow_pos hN 2)

theorem zero_shift_quadraticForm (N : ℝ) (g : Matrix SpatialIndex SpatialIndex ℝ)
    (k : SpacetimeIndex → ℝ) :
    quadraticForm (admMetric N 0 g) k =
      -(N ^ 2) * (k 0) ^ 2 + quadraticForm g (spatialPart k) := by
  simpa only [smul_zero, add_zero] using adm_line_element N 0 g k

noncomputable def spatialNorm (g : Matrix SpatialIndex SpatialIndex ℝ)
    (v : SpatialIndex → ℝ) : ℝ := Real.sqrt (quadraticForm g v)

theorem zero_shift_null_iff {N : ℝ} (hN : 0 < N)
    (g : Matrix SpatialIndex SpatialIndex ℝ) (hg : g.PosDef) (k : SpacetimeIndex → ℝ) :
    quadraticForm (admMetric N 0 g) k = 0 ↔ spatialNorm g (spatialPart k) = N * |k 0| := by
  have hq : 0 ≤ quadraticForm g (spatialPart k) := by
    simpa [quadraticForm] using hg.posSemidef.dotProduct_mulVec_nonneg (spatialPart k)
  have hs := Real.sq_sqrt hq
  have ha := sq_abs (k 0)
  rw [zero_shift_quadraticForm]
  constructor
  · intro h
    apply (sq_eq_sq₀ (Real.sqrt_nonneg _) (mul_nonneg hN.le (abs_nonneg _))).mp
    rw [hs, mul_pow, ha]
    linarith
  · intro h
    unfold spatialNorm at h
    rw [h, mul_pow, ha] at hs
    linarith

end QBDMathlib.Ch14
