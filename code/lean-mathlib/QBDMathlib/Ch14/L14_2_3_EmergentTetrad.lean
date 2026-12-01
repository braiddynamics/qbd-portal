module

public import QBDMathlib.Ch14.Defs
public import Mathlib.Analysis.Matrix.Order
public import Mathlib.Algebra.Order.Star.Real

@[expose] public section

open Matrix
open scoped Matrix MatrixOrder

namespace QBDMathlib.Ch14

private theorem det_timeBlock (t : ℝ) : (timeBlock t).det = t := by
  rw [Matrix.det_fin_one]
  rfl

private theorem timeBlock_mul (a b : ℝ) : timeBlock a * timeBlock b = timeBlock (a * b) := by
  ext i j
  simp [Matrix.mul_apply, timeBlock]

private theorem transpose_timeBlock (a : ℝ) : (timeBlock a)ᵀ = timeBlock a := rfl

private theorem minkowski_blocks :
    minkowski = Matrix.reindex spacetimeIndex spacetimeIndex
      (Matrix.fromBlocks (timeBlock (-1)) 0 0 (1 : Matrix SpatialIndex SpatialIndex ℝ)) := by
  apply (Matrix.reindex spacetimeIndex spacetimeIndex).symm.injective
  ext i j
  fin_cases i <;> fin_cases j <;> norm_num [minkowski, spacetimeIndex, Matrix.reindex_apply,
    Matrix.submatrix_apply, Matrix.fromBlocks, timeBlock, Matrix.one_apply] <;> decide

noncomputable def tetradBlocks (N : ℝ) (β : SpatialIndex → ℝ)
    (E : Matrix SpatialIndex SpatialIndex ℝ) : Matrix SplitIndex SplitIndex ℝ :=
  Matrix.fromBlocks (timeBlock N) 0 (E * shiftColumn β) E

noncomputable def admTetrad (N : ℝ) (β : SpatialIndex → ℝ)
    (E : Matrix SpatialIndex SpatialIndex ℝ) : Matrix SpacetimeIndex SpacetimeIndex ℝ :=
  Matrix.reindex spacetimeIndex spacetimeIndex (tetradBlocks N β E)

theorem adm_tetrad_decomposition (N : ℝ) (β : SpatialIndex → ℝ)
    (g E : Matrix SpatialIndex SpatialIndex ℝ) (hE : Eᵀ * E = g) :
    (admTetrad N β E)ᵀ * minkowski * admTetrad N β E = admMetric N β g := by
  subst g
  rw [minkowski_blocks]
  simp only [admTetrad, admMetric, transpose_reindex]
  change (reindexAlgEquiv ℝ ℝ spacetimeIndex) ((tetradBlocks N β E)ᵀ) *
      (reindexAlgEquiv ℝ ℝ spacetimeIndex) (fromBlocks (timeBlock (-1)) 0 0 1) *
      (reindexAlgEquiv ℝ ℝ spacetimeIndex) (tetradBlocks N β E) =
    (reindexAlgEquiv ℝ ℝ spacetimeIndex) (admBlocks N β (Eᵀ * E))
  rw [← map_mul, ← map_mul]
  congr 1
  simp only [tetradBlocks, admBlocks, fromBlocks_transpose, fromBlocks_multiply,
    transpose_timeBlock, transpose_zero, Matrix.mul_zero, Matrix.zero_mul, Matrix.mul_one,
    add_zero, zero_add, transpose_mul, timeBlock_mul]
  rw [show N * -1 * N = -(N ^ 2) by ring]
  simp only [Matrix.mul_assoc]

theorem adm_tetrad_det (N : ℝ) (β : SpatialIndex → ℝ)
    (E : Matrix SpatialIndex SpatialIndex ℝ) :
    (admTetrad N β E).det = N * E.det := by
  rw [admTetrad, det_reindex_self, tetradBlocks, det_fromBlocks_zero₁₂, det_timeBlock]

theorem adm_tetrad_det_ne_zero {N : ℝ} (hN : 0 < N) (β : SpatialIndex → ℝ)
    (E : Matrix SpatialIndex SpatialIndex ℝ) (hE : E.det ≠ 0) :
    (admTetrad N β E).det ≠ 0 := by
  rw [adm_tetrad_det]
  exact mul_ne_zero hN.ne' hE

theorem spatial_triad_exists (g : Matrix SpatialIndex SpatialIndex ℝ) (hg : g.PosDef) :
    ∃ E : Matrix SpatialIndex SpatialIndex ℝ, Eᵀ * E = g ∧ E.det ≠ 0 := by
  let E := CFC.sqrt g
  have hsymm : Eᵀ = E := by
    simpa only [conjTranspose_eq_transpose_of_trivial] using
      (CFC.sqrt_nonneg g).posSemidef.isHermitian.eq
  have hgram : Eᵀ * E = g := by
    rw [hsymm, ← sq]
    exact CFC.sq_sqrt g
  refine ⟨E, hgram, fun he => hg.det_pos.ne' ?_⟩
  rw [← hgram, det_mul, he, mul_zero]

theorem minkowski_det : minkowski.det = -1 := by
  rw [minkowski_blocks, det_reindex_self, det_fromBlocks_zero₁₂, det_timeBlock, det_one, mul_one]

theorem adm_metric_det (N : ℝ) (β : SpatialIndex → ℝ)
    (g : Matrix SpatialIndex SpatialIndex ℝ) (hg : g.PosDef) :
    (admMetric N β g).det = -(N ^ 2) * g.det := by
  obtain ⟨E, hE, _⟩ := spatial_triad_exists g hg
  have hdg : g.det = E.det * E.det := by rw [← hE, det_mul, det_transpose]
  rw [← adm_tetrad_decomposition N β g E hE, det_mul, det_mul, det_transpose,
    minkowski_det, adm_tetrad_det, hdg]
  ring

/-- Congruence by an invertible coframe gives exactly one negative and three positive signs. -/
theorem adm_lorentzian_signature {N : ℝ} (hN : 0 < N) (β : SpatialIndex → ℝ)
    (g : Matrix SpatialIndex SpatialIndex ℝ) (hg : g.PosDef) :
    ∃ e : Matrix SpacetimeIndex SpacetimeIndex ℝ, IsUnit e ∧
      eᵀ * minkowski * e = admMetric N β g := by
  obtain ⟨E, hgram, hdet⟩ := spatial_triad_exists g hg
  exact ⟨admTetrad N β E, (Matrix.isUnit_iff_isUnit_det _).mpr
    (isUnit_iff_ne_zero.mpr (adm_tetrad_det_ne_zero hN β E hdet)),
    adm_tetrad_decomposition N β g E hgram⟩

theorem adm_metric_det_neg {N : ℝ} (hN : 0 < N) (β : SpatialIndex → ℝ)
    (g : Matrix SpatialIndex SpatialIndex ℝ) (hg : g.PosDef) :
    (admMetric N β g).det < 0 := by
  rw [adm_metric_det N β g hg]
  exact mul_neg_of_neg_of_pos (neg_neg_of_pos (pow_pos hN 2)) hg.det_pos

end QBDMathlib.Ch14
