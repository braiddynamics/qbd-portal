module

public import QBDMathlib.Ch14.L14_2_5_LightConeAlignment
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.MeasureTheory.Group.Integral
public import Mathlib.Analysis.Calculus.Deriv.Slope
public import Mathlib.Analysis.CStarAlgebra.Exponential

@[expose] public section

open Filter Set Matrix MeasureTheory
open scoped Topology BigOperators Matrix

namespace QBDMathlib.Ch14

abbrev MinkowskiVector := SpacetimeIndex → ℝ
abbrev LorentzMatrix := Matrix SpacetimeIndex SpacetimeIndex ℝ

theorem minkowski_squared : minkowski * minkowski = 1 := by
  rw [minkowski, diagonal_mul_diagonal]
  ext i j
  by_cases h : i = j
  · subst j
    by_cases hi : i = 0 <;> simp [hi]
  · simp [h]

theorem minkowski_symm : minkowskiᵀ = minkowski := diagonal_transpose _

theorem minkowski_quadratic (x : MinkowskiVector) :
    quadraticForm minkowski x = -(x 0)^2 + ∑ i : SpatialIndex, (x i.succ)^2 := by
  simp [quadraticForm, minkowski, mulVec_diagonal, dotProduct, Fin.sum_univ_succ, pow_two,
    mul_comm]

theorem quadratic_pullback {ι κ : Type*} [Fintype ι] [Fintype κ]
    (A : Matrix ι κ ℝ) (g : Matrix ι ι ℝ) (x : κ → ℝ) :
    quadraticForm (Aᵀ * g * A) x = quadraticForm g (A *ᵥ x) := by
  simp only [quadraticForm, ← mulVec_mulVec, dotProduct_transpose_mulVec]
  exact dotProduct_comm _ _

@[ext] structure ProperLorentz where
  matrix : LorentzMatrix
  metric : matrixᵀ * minkowski * matrix = minkowski
  det_one : matrix.det = 1
  time_pos : 0 < matrix 0 0

namespace ProperLorentz

theorem det_unit (A : ProperLorentz) : IsUnit A.matrix.det := A.det_one ▸ isUnit_one

theorem inverse_formula (A : ProperLorentz) :
    A.matrix⁻¹ = minkowski * A.matrixᵀ * minkowski := by
  symm
  apply left_inv_eq_right_inv (a := A.matrix)
  · calc
      (minkowski * A.matrixᵀ * minkowski) * A.matrix =
          minkowski * (A.matrixᵀ * minkowski * A.matrix) := by simp [Matrix.mul_assoc]
      _ = 1 := by rw [A.metric, minkowski_squared]
  · exact Matrix.mul_nonsing_inv _ A.det_unit

theorem row_metric (A : ProperLorentz) : A.matrix * minkowski * A.matrixᵀ = minkowski := by
  have hh : (minkowski * A.matrixᵀ * minkowski) * minkowski = minkowski * A.matrixᵀ := by
    rw [Matrix.mul_assoc, minkowski_squared, Matrix.mul_one]
  calc
    A.matrix * minkowski * A.matrixᵀ = A.matrix * (minkowski * A.matrixᵀ) :=
      Matrix.mul_assoc _ _ _
    _ = A.matrix * (A.matrix⁻¹ * minkowski) := by rw [A.inverse_formula, hh]
    _ = minkowski := by rw [← Matrix.mul_assoc, Matrix.mul_nonsing_inv _ A.det_unit, Matrix.one_mul]

theorem preserves_quadratic (A : ProperLorentz) (x : MinkowskiVector) :
    quadraticForm minkowski (A.matrix *ᵥ x) = quadraticForm minkowski x := by
  rw [← quadratic_pullback, A.metric]

theorem time_row_sq (A : ProperLorentz) :
    ∑ i : SpatialIndex, (A.matrix 0 i.succ)^2 = (A.matrix 0 0)^2 - 1 := by
  have h : quadraticForm minkowski (fun i => A.matrix 0 i) = -1 := by
    have hh := quadratic_pullback A.matrixᵀ minkowski (Pi.single 0 1)
    rw [transpose_transpose, A.row_metric, Matrix.mulVec_single_one] at hh
    have ht : quadraticForm minkowski (Pi.single 0 1 : MinkowskiVector) = -1 := by
      simp [quadraticForm, minkowski]
    exact hh.symm.trans ht
  rw [minkowski_quadratic] at h
  linarith

theorem time_nonneg_of_forward (A : ProperLorentz) (x : MinkowskiVector)
    (ht : 0 ≤ x 0) (hq : quadraticForm minkowski x ≤ 0) :
    0 ≤ (A.matrix *ᵥ x) 0 := by
  let r := fun i : SpatialIndex => A.matrix 0 i.succ
  let v := fun i : SpatialIndex => x i.succ
  have hr : √(∑ i, (r i)^2) ≤ A.matrix 0 0 := by
    apply (Real.sqrt_le_iff).2
    exact ⟨A.time_pos.le, by dsimp [r]; rw [A.time_row_sq]; linarith⟩
  have hv : √(∑ i, (v i)^2) ≤ x 0 := by
    apply (Real.sqrt_le_iff).2
    rw [minkowski_quadratic] at hq
    exact ⟨ht, by dsimp [v]; linarith⟩
  have hcs := Real.sum_mul_le_sqrt_mul_sqrt Finset.univ (fun i => -r i) v
  simp only [neg_pow_two, neg_mul, Finset.sum_neg_distrib] at hcs
  have hbound := hcs.trans (mul_le_mul hr hv (Real.sqrt_nonneg _) A.time_pos.le)
  simp only [mulVec, dotProduct, Fin.sum_univ_succ]
  change 0 ≤ A.matrix 0 0 * x 0 + ∑ i, r i * v i
  linarith

theorem time_col_sq (A : ProperLorentz) :
    ∑ i : SpatialIndex, (A.matrix i.succ 0)^2 = (A.matrix 0 0)^2 - 1 := by
  have h : quadraticForm minkowski (fun i => A.matrix i 0) = -1 := by
    have hh := quadratic_pullback A.matrix minkowski (Pi.single 0 1)
    rw [A.metric, Matrix.mulVec_single_one] at hh
    have ht : quadraticForm minkowski (Pi.single 0 1 : MinkowskiVector) = -1 := by
      simp [quadraticForm, minkowski]
    exact hh.symm.trans ht
  rw [minkowski_quadratic] at h
  linarith

theorem product_metric (A B : ProperLorentz) :
    (A.matrix * B.matrix)ᵀ * minkowski * (A.matrix * B.matrix) = minkowski := by
  rw [transpose_mul]
  calc
    B.matrixᵀ * A.matrixᵀ * minkowski * (A.matrix * B.matrix) =
        B.matrixᵀ * (A.matrixᵀ * minkowski * A.matrix) * B.matrix := by simp [Matrix.mul_assoc]
    _ = minkowski := by rw [A.metric, B.metric]

theorem product_time_pos (A B : ProperLorentz) : 0 < (A.matrix * B.matrix) 0 0 := by
  let x : MinkowskiVector := fun i => B.matrix i 0
  have hq : quadraticForm minkowski x = -1 := by
    rw [minkowski_quadratic]
    exact by dsimp [x]; rw [B.time_col_sq]; ring
  have h := A.time_nonneg_of_forward x B.time_pos.le (by linarith)
  have hp := A.preserves_quadratic x
  rw [hq, minkowski_quadratic] at hp
  have hsum : 0 ≤ ∑ i : SpatialIndex, ((A.matrix *ᵥ x) i.succ)^2 :=
    Finset.sum_nonneg fun i _ => sq_nonneg _
  change 0 < (A.matrix *ᵥ x) 0
  by_contra! h'
  rw [le_antisymm h' h] at hp
  linarith

noncomputable instance : Group ProperLorentz where
  one := ⟨1, by simp, Matrix.det_one, by simp⟩
  mul A B := ⟨A.matrix * B.matrix, product_metric A B,
    by rw [det_mul, A.det_one, B.det_one, mul_one], product_time_pos A B⟩
  inv A := ⟨A.matrix⁻¹, by
    have h := congrArg (fun M : LorentzMatrix => (A.matrix⁻¹)ᵀ * M * A.matrix⁻¹) A.metric
    have ht : (A.matrix⁻¹)ᵀ * A.matrixᵀ = 1 := by
      rw [← transpose_mul, Matrix.mul_nonsing_inv _ A.det_unit, transpose_one]
    calc
      (A.matrix⁻¹)ᵀ * minkowski * A.matrix⁻¹ =
          (A.matrix⁻¹)ᵀ * (A.matrixᵀ * minkowski * A.matrix) * A.matrix⁻¹ := h.symm
      _ = ((A.matrix⁻¹)ᵀ * A.matrixᵀ) * minkowski * (A.matrix * A.matrix⁻¹) := by
        simp [Matrix.mul_assoc]
      _ = minkowski := by rw [ht, Matrix.mul_nonsing_inv _ A.det_unit, Matrix.one_mul, Matrix.mul_one],
    by simp [Matrix.det_nonsing_inv, A.det_one],
    by
      rw [A.inverse_formula]
      simpa [minkowski, mul_diagonal, diagonal_mul] using A.time_pos⟩
  mul_assoc A B C := ProperLorentz.ext (Matrix.mul_assoc _ _ _)
  one_mul A := ProperLorentz.ext (Matrix.one_mul _)
  mul_one A := ProperLorentz.ext (Matrix.mul_one _)
  inv_mul_cancel A := ProperLorentz.ext (Matrix.nonsing_inv_mul _ A.det_unit)

@[simp] theorem one_matrix : (1 : ProperLorentz).matrix = 1 := rfl
@[simp] theorem mul_matrix (A B : ProperLorentz) : (A * B).matrix = A.matrix * B.matrix := rfl
@[simp] theorem inv_matrix (A : ProperLorentz) : (A⁻¹).matrix = A.matrix⁻¹ := rfl

theorem jacobian_one (A : ProperLorentz) : |A.matrix.det| = 1 := by simp [A.det_one]

end ProperLorentz

@[ext] structure Poincare where
  lorentz : ProperLorentz
  translation : MinkowskiVector

namespace Poincare

instance : TopologicalSpace Poincare :=
  TopologicalSpace.induced (fun g : Poincare => (g.lorentz.matrix, g.translation)) inferInstance

noncomputable instance : Group Poincare where
  one := ⟨1, 0⟩
  mul g h := ⟨g.lorentz * h.lorentz, g.lorentz.matrix *ᵥ h.translation + g.translation⟩
  inv g := ⟨g.lorentz⁻¹, -(g.lorentz.matrix⁻¹ *ᵥ g.translation)⟩
  mul_assoc g h j := by
    apply Poincare.ext
    · exact mul_assoc _ _ _
    · change (g.lorentz.matrix * h.lorentz.matrix) *ᵥ j.translation +
        (g.lorentz.matrix *ᵥ h.translation + g.translation) =
        g.lorentz.matrix *ᵥ (h.lorentz.matrix *ᵥ j.translation + h.translation) + g.translation
      rw [mulVec_add, mulVec_mulVec, add_assoc]
  one_mul g := by
    apply Poincare.ext
    · exact one_mul _
    · change (1 : LorentzMatrix) *ᵥ g.translation + 0 = _
      simp
  mul_one g := by
    apply Poincare.ext
    · exact mul_one _
    · change g.lorentz.matrix *ᵥ 0 + g.translation = _
      simp
  inv_mul_cancel g := by
    apply Poincare.ext
    · exact inv_mul_cancel _
    · change g.lorentz.matrix⁻¹ *ᵥ g.translation + -(g.lorentz.matrix⁻¹ *ᵥ g.translation) = 0
      exact add_neg_cancel _

noncomputable def act (g : Poincare) (x : MinkowskiVector) : MinkowskiVector :=
  g.lorentz.matrix *ᵥ x + g.translation

theorem inverse_act (g : Poincare) (x : MinkowskiVector) :
    g.lorentz.matrix⁻¹ *ᵥ (g.act x - g.translation) = x := by
  rw [act, add_sub_cancel_right, mulVec_mulVec, nonsing_inv_mul _ g.lorentz.det_unit, one_mulVec]

theorem measurePreserving_act (g : Poincare) : MeasurePreserving g.act volume volume := by
  have hl : MeasurePreserving (Matrix.toLin' g.lorentz.matrix) volume volume := by
    refine ⟨g.lorentz.matrix.toLin'.continuous_of_finiteDimensional.measurable, ?_⟩
    rw [Real.map_matrix_volume_pi_eq_smul_volume_pi (by rw [g.lorentz.det_one]; norm_num)]
    simp [g.lorentz.det_one]
  exact (measurePreserving_add_right volume g.translation).comp hl

noncomputable def homeomorph (g : Poincare) : MinkowskiVector ≃ₜ MinkowskiVector where
  toFun := g.act
  invFun := fun y => g.lorentz.matrix⁻¹ *ᵥ (y - g.translation)
  left_inv := g.inverse_act
  right_inv := by
    intro y
    rw [act, mulVec_mulVec, mul_nonsing_inv _ g.lorentz.det_unit, one_mulVec, sub_add_cancel]
  continuous_toFun := g.lorentz.matrix.toLin'.continuous_of_finiteDimensional.add continuous_const
  continuous_invFun := (g.lorentz.matrix⁻¹).toLin'.continuous_of_finiteDimensional.comp
    (continuous_id.sub continuous_const)

end Poincare

/-- Matrix-element smearing with the complex bilinear component test pairing. -/
noncomputable def smear {ι : Type*} [Fintype ι]
    (Φ f : MinkowskiVector → ι → ℂ) : ℂ := ∫ x, f x ⬝ᵥ Φ x

noncomputable def transformTest {ι : Type*} [Fintype ι] (g : Poincare)
    (S : Matrix ι ι ℂ) (f : MinkowskiVector → ι → ℂ) (y : MinkowskiVector) : ι → ℂ :=
  Sᵀ *ᵥ f (g.lorentz.matrix⁻¹ *ᵥ (y - g.translation))

theorem smeared_covariance {ι : Type*} [Fintype ι]
    (g : Poincare) (S : Matrix ι ι ℂ) (Φ Ψ f : MinkowskiVector → ι → ℂ)
    (hpoint : ∀ x, Ψ x = S *ᵥ Φ (g.act x)) :
    smear Ψ f = smear Φ (transformTest g S f) := by
  unfold smear
  have he : MeasurableEmbedding g.act := g.homeomorph.measurableEmbedding
  rw [← g.measurePreserving_act.integral_comp he
    (fun y => transformTest g S f y ⬝ᵥ Φ y)]
  apply integral_congr_ae
  filter_upwards with x
  rw [hpoint, transformTest, g.inverse_act, dotProduct_comm (Sᵀ *ᵥ f x),
    dotProduct_transpose_mulVec]

theorem hermitian_evolution_unitary {A : Type*} [CStarAlgebra A] (H : A)
    (hH : IsSelfAdjoint H) (t : ℝ) :
    star (NormedSpace.exp ((Complex.I * (t : ℂ)) • H)) *
      NormedSpace.exp ((Complex.I * (t : ℂ)) • H) = 1 := by
  have hs : star (Complex.I * (t : ℂ)) = -(Complex.I * (t : ℂ)) := by simp
  let +nondep : NormedAlgebra ℚ A := .restrictScalars ℚ ℂ A
  exact (Unitary.mem_iff.mp (NormedSpace.exp_mem_unitary_of_mem_skewAdjoint (hH.smul_mem_skewAdjoint hs))).1

theorem ordered_generator_limit {Mesh X : Type*} [TopologicalSpace X] (atFine : Filter Mesh)
    (f : X → ℝ) (x : X) (flow : ℝ → X) (base : Mesh → X) (move : ℝ → Mesh → X)
    (hflow : flow 0 = x) (hb : Tendsto base atFine (𝓝 x))
    (hm : ∀ ε ≠ 0, Tendsto (move ε) atFine (𝓝 (flow ε)))
    (hf : Continuous f) {d : ℝ} (hd : HasDerivAt (fun ε => f (flow ε)) d 0) :
    (∀ ε ≠ 0, Tendsto (fun h => (f (move ε h) - f (base h)) / ε) atFine
      (𝓝 ((f (flow ε) - f x) / ε))) ∧
    Tendsto (fun ε => (f (flow ε) - f x) / ε) (𝓝[≠] 0) (𝓝 d) := by
  refine ⟨fun ε hε => ((hf.continuousAt.tendsto.comp (hm ε hε)).sub
    (hf.continuousAt.tendsto.comp hb)).div_const _, ?_⟩
  simpa [slope_fun_def_field, hflow] using hd.tendsto_slope

end QBDMathlib.Ch14
