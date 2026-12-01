module

public import QBDMathlib.Ch14.L14_3_3_PoincareCovariance
public import Mathlib.LinearAlgebra.Matrix.SchurComplement
public import Mathlib.Tactic.Module

@[expose] public section

open Matrix Set
open scoped Matrix Topology BigOperators Pointwise

namespace QBDMathlib.Ch14

noncomputable def spatialLength (p : MinkowskiVector) : ℝ :=
  √(∑ i : SpatialIndex, (p i.succ)^2)

def forwardCone : Set MinkowskiVector :=
  {p | 0 ≤ p 0 ∧ quadraticForm minkowski p ≤ 0}

theorem mem_forwardCone (p : MinkowskiVector) : p ∈ forwardCone ↔ spatialLength p ≤ p 0 := by
  rw [spatialLength, Real.sqrt_le_iff]
  change (0 ≤ p 0 ∧ quadraticForm minkowski p ≤ 0) ↔ _
  rw [minkowski_quadratic]
  constructor <;> rintro ⟨h, hq⟩ <;> exact ⟨h, by linarith⟩

theorem forwardCone_closed : IsClosed forwardCone := by
  exact (isClosed_le continuous_const (continuous_apply 0)).inter
    (isClosed_le (continuous_quadraticForm.comp (continuous_const.prodMk continuous_id)) continuous_const)

theorem forwardCone_pointed : forwardCone ∩ (-forwardCone) = ({0} : Set MinkowskiVector) := by
  ext p
  constructor
  · rintro ⟨hp, hn⟩
    have hn' : -p ∈ forwardCone := hn
    have h0 : p 0 = 0 := by
      have h₁ := hp.1
      have h₂ := hn'.1
      change 0 ≤ -(p 0) at h₂
      linarith
    have hp' := hp.2
    rw [minkowski_quadratic, h0] at hp'
    apply mem_singleton_iff.mpr
    funext i
    refine Fin.cases h0 (fun j => ?_) i
    have hsum : (p j.succ)^2 ≤ ∑ k : SpatialIndex, (p k.succ)^2 :=
      Finset.single_le_sum (f := fun k : SpatialIndex => (p k.succ)^2)
        (fun k _ => sq_nonneg (p k.succ)) (Finset.mem_univ j)
    simp at hp'
    change p j.succ = 0
    nlinarith
  · rintro (rfl : p = 0)
    have h : (0 : MinkowskiVector) ∈ forwardCone := by simp [forwardCone, quadraticForm]
    exact ⟨h, by simpa using h⟩

private theorem spatialLength_add (p q : MinkowskiVector) :
    spatialLength (p + q) ≤ spatialLength p + spatialLength q := by
  have hs (v : MinkowskiVector) : spatialLength v ^ 2 =
      ∑ i : SpatialIndex, (v i.succ)^2 :=
    Real.sq_sqrt (Finset.sum_nonneg fun _ _ => sq_nonneg _)
  apply (sq_le_sq₀ (Real.sqrt_nonneg _) (add_nonneg (Real.sqrt_nonneg _) (Real.sqrt_nonneg _))).mp
  change spatialLength (p+q)^2 ≤ (spatialLength p + spatialLength q)^2
  rw [hs (p+q), add_sq, hs p, hs q]
  have hcs := Real.sum_mul_le_sqrt_mul_sqrt Finset.univ
    (fun i : SpatialIndex => p i.succ) (fun i : SpatialIndex => q i.succ)
  change (∑ i : SpatialIndex, p i.succ * q i.succ) ≤ spatialLength p * spatialLength q at hcs
  simp only [Pi.add_apply, add_sq, Finset.sum_add_distrib]
  simp only [mul_assoc, ← Finset.mul_sum]
  linarith

private theorem spatialLength_smul (a : ℝ) (ha : 0 ≤ a) (p : MinkowskiVector) :
    spatialLength (a • p) = a * spatialLength p := by
  unfold spatialLength
  simp only [Pi.smul_apply, smul_eq_mul, mul_pow, ← Finset.mul_sum]
  rw [Real.sqrt_mul (sq_nonneg _), Real.sqrt_sq ha]

theorem forwardCone_convex : Convex ℝ forwardCone := by
  intro p hp q hq a b ha hb _
  rw [mem_forwardCone] at hp hq ⊢
  exact (spatialLength_add _ _).trans (by
    rw [spatialLength_smul a ha, spatialLength_smul b hb]
    exact add_le_add (mul_le_mul_of_nonneg_left hp ha) (mul_le_mul_of_nonneg_left hq hb))

theorem forwardCone_lorentz (A : ProperLorentz) (p : MinkowskiVector) (hp : p ∈ forwardCone) :
    A.matrix *ᵥ p ∈ forwardCone :=
  ⟨A.time_nonneg_of_forward p hp.1 hp.2, A.preserves_quadratic p ▸ hp.2⟩

noncomputable def boostBlocks (γ w : ℝ) (n : SpatialIndex → ℝ) :
    Matrix SplitIndex SplitIndex ℝ :=
  let C := shiftColumn n
  Matrix.fromBlocks (γ • 1) (w • Cᵀ) (w • C) (1 + (γ-1) • (C*Cᵀ))

private theorem spatialUnit_times (n : SpatialIndex → ℝ) (hn : ∑ i, (n i)^2 = 1) :
    (shiftColumn n)ᵀ * shiftColumn n = 1 := by
  ext i j
  have hi : i = 0 := Subsingleton.elim _ _
  have hj : j = 0 := Subsingleton.elim _ _
  subst i j
  rw [Matrix.mul_apply]
  simpa [shiftColumn, pow_two] using hn

theorem boost_metric (γ w : ℝ) (n : SpatialIndex → ℝ)
    (hn : ∑ i, (n i)^2 = 1) (hg : γ^2 - w^2 = 1) :
    (boostBlocks γ w n)ᵀ *
      Matrix.fromBlocks (-(1 : Matrix (Fin 1) (Fin 1) ℝ)) 0 0
        (1 : Matrix SpatialIndex SpatialIndex ℝ) * boostBlocks γ w n =
      Matrix.fromBlocks (-(1 : Matrix (Fin 1) (Fin 1) ℝ)) 0 0
        (1 : Matrix SpatialIndex SpatialIndex ℝ) := by
  let C := shiftColumn n
  have hc : Cᵀ * C = 1 := spatialUnit_times n hn
  have h1 : (C * Cᵀ) * C = C := by rw [Matrix.mul_assoc, hc, Matrix.mul_one]
  have h2 : Cᵀ * (C * Cᵀ) = Cᵀ := by rw [← Matrix.mul_assoc, hc, Matrix.one_mul]
  have h3 : (C * Cᵀ) * (C * Cᵀ) = C * Cᵀ := by rw [← Matrix.mul_assoc, h1]
  let B := Matrix.fromBlocks (γ • (1 : Matrix (Fin 1) (Fin 1) ℝ)) (w • Cᵀ)
    (w • C) (1+(γ-1) • (C*Cᵀ))
  change Bᵀ * _ * B = _
  have hbt : Bᵀ = B := by
    simp [B, Matrix.fromBlocks_transpose, Matrix.transpose_smul, Matrix.transpose_mul]
  have hf : B * Matrix.fromBlocks (-(1 : Matrix (Fin 1) (Fin 1) ℝ)) 0 0
      (1 : Matrix SpatialIndex SpatialIndex ℝ) =
      Matrix.fromBlocks (-(γ • (1 : Matrix (Fin 1) (Fin 1) ℝ))) (w • Cᵀ)
        (-(w • C)) (1 + (γ-1) • (C*Cᵀ)) := by
    simp [B, Matrix.fromBlocks_multiply, Matrix.mul_neg]
  rw [hbt, hf]
  dsimp only [B]
  simp only [Matrix.fromBlocks_multiply, Matrix.fromBlocks_inj,
    Matrix.neg_mul, Matrix.add_mul, Matrix.mul_add, Matrix.smul_mul, Matrix.mul_smul,
    Matrix.mul_one, Matrix.one_mul, hc, h1, h2, h3, smul_smul]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> match_scalars <;> nlinarith

theorem boost_det (γ w : ℝ) (n : SpatialIndex → ℝ)
    (hn : ∑ i, (n i)^2 = 1) (hg : γ^2 - w^2 = 1) (hγ : 0 < γ) :
    (boostBlocks γ w n).det = 1 := by
  let C := shiftColumn n
  let D := Matrix.fromBlocks (1 : Matrix (Fin 1) (Fin 1) ℝ) 0
    ((-w/γ) • C) (1 : Matrix SpatialIndex SpatialIndex ℝ)
  have hD : D.det = 1 := by simp [D]
  have hz : γ*(-w/γ)+w = 0 := by field_simp; ring
  have hcoeff : w*(-w/γ)+(γ-1) = γ⁻¹-1 := by
    field_simp
    nlinarith
  have hprod : D * boostBlocks γ w n =
      Matrix.fromBlocks (γ • (1 : Matrix (Fin 1) (Fin 1) ℝ)) (w • Cᵀ) 0
        (1+(γ⁻¹-1) • (C*Cᵀ)) := by
    change D * Matrix.fromBlocks (γ • (1 : Matrix (Fin 1) (Fin 1) ℝ)) (w • Cᵀ)
      (w • C) (1+(γ-1) • (C*Cᵀ)) = _
    simp only [D, Matrix.fromBlocks_multiply, Matrix.one_mul, Matrix.zero_mul,
      smul_zero, add_zero, Matrix.smul_mul, Matrix.mul_smul, Matrix.mul_one, smul_smul]
    congr 1
    · rw [← add_smul, hz, zero_smul]
    · rw [← add_assoc, add_comm (_ • _) 1, add_assoc, ← add_smul, hcoeff]
  have hs (b : ℝ) : (1 + b • (C*Cᵀ)).det = 1 + b := by
    have he : b • (C*Cᵀ) =
        Matrix.replicateCol (Fin 1) n * Matrix.replicateRow (Fin 1) (fun i => b*n i) := by
      ext i j
      simp [C, shiftColumn, Matrix.mul_apply, mul_left_comm]
    rw [he]
    have hdet := Matrix.det_one_add_replicateCol_mul_replicateRow (ι := Fin 1) n (fun i => b*n i)
    refine hdet.trans (congrArg (fun t : ℝ => 1+t) ?_)
    simp [dotProduct, mul_assoc, ← Finset.mul_sum, ← pow_two, hn]
  have h := congrArg Matrix.det hprod
  rw [det_mul, hD, one_mul, det_fromBlocks_zero₂₁, hs, det_fin_one] at h
  simpa [hγ.ne'] using h

theorem minkowski_split :
    minkowski = Matrix.reindex spacetimeIndex spacetimeIndex
      (Matrix.fromBlocks (-(1 : Matrix (Fin 1) (Fin 1) ℝ)) 0 0
        (1 : Matrix SpatialIndex SpatialIndex ℝ)) := by
  apply (Matrix.reindex spacetimeIndex spacetimeIndex).symm.injective
  ext i j
  fin_cases i <;> fin_cases j <;> norm_num [minkowski, spacetimeIndex, Matrix.reindex_apply,
    Matrix.submatrix_apply, Matrix.fromBlocks, Matrix.one_apply] <;> decide

noncomputable def lorentzBoost (β : ℝ) (n : SpatialIndex → ℝ)
    (hβ : |β| < 1) (hn : ∑ i, (n i)^2 = 1) : ProperLorentz := by
  let γ := (√(1-β^2))⁻¹
  have hb : 0 < 1-β^2 := by
    have h₁ := (abs_lt.mp hβ).1
    have h₂ := (abs_lt.mp hβ).2
    have hh : 0 < (1-β)*(1+β) := mul_pos (by linarith) (by linarith)
    nlinarith
  have hs : 0 < √(1-β^2) := Real.sqrt_pos.mpr hb
  have hg : 0 < γ := inv_pos.mpr hs
  have hq : γ^2 - (-γ*β)^2 = 1 := by
    dsimp [γ]
    field_simp
    nlinarith [Real.sq_sqrt hb.le]
  let B := boostBlocks γ (-γ*β) n
  refine ⟨Matrix.reindex spacetimeIndex spacetimeIndex B, ?_, ?_, ?_⟩
  · rw [minkowski_split, transpose_reindex]
    let η := Matrix.fromBlocks (-(1 : Matrix (Fin 1) (Fin 1) ℝ)) 0 0
      (1 : Matrix SpatialIndex SpatialIndex ℝ)
    let R := reindexAlgEquiv ℝ ℝ spacetimeIndex
    change R Bᵀ * R η * R B = R η
    rw [← map_mul, ← map_mul]
    exact congrArg R (boost_metric γ _ n hn hq)
  · rw [det_reindex_self]
    exact boost_det γ _ n hn hq hg
  · change 0 < γ * (1 : Matrix (Fin 1) (Fin 1) ℝ) 0 0
    simpa using hg

theorem lorentzBoost_time (β : ℝ) (n : SpatialIndex → ℝ)
    (hβ : |β| < 1) (hn : ∑ i, (n i)^2 = 1) (p : MinkowskiVector) :
    ((lorentzBoost β n hβ hn).matrix *ᵥ p) 0 =
      (p 0 - β * ∑ i : SpatialIndex, n i * p i.succ) / √(1-β^2) := by
  simp only [lorentzBoost, mulVec, dotProduct]
  rw [Fin.sum_univ_succ]
  change (√(1 - β^2))⁻¹ * (1 : Matrix (Fin 1) (Fin 1) ℝ) 0 0 * p 0 +
    (∑ i : SpatialIndex, ((-(√(1 - β^2))⁻¹ * β) * n i) * p i.succ) = _
  simp only [Matrix.one_apply_eq, mul_one, mul_assoc, ← Finset.mul_sum]
  ring

theorem spacelike_negative_boost (p : MinkowskiVector) (hp : 0 ≤ p 0)
    (hs : p 0 < spatialLength p) :
    ∃ A : ProperLorentz, (A.matrix *ᵥ p) 0 < 0 := by
  let r := spatialLength p
  have hr : 0 < r := hp.trans_lt hs
  let n := fun i : SpatialIndex => p i.succ / r
  have hsq : r^2 = ∑ i : SpatialIndex, (p i.succ)^2 :=
    Real.sq_sqrt (Finset.sum_nonneg fun _ _ => sq_nonneg _)
  have hn : ∑ i, (n i)^2 = 1 := by
    simp only [n, div_pow, ← Finset.sum_div, ← hsq]
    exact div_self (pow_ne_zero _ hr.ne')
  let β := (p 0 / r + 1)/2
  have hratio : p 0 / r < 1 := (div_lt_iff₀ hr).mpr (by simpa using hs)
  have hβ₀ : 0 ≤ β := by dsimp [β]; positivity
  have hβ : |β| < 1 := by rw [abs_of_nonneg hβ₀]; dsimp [β]; linarith
  have hdot : ∑ i : SpatialIndex, n i * p i.succ = r := by
    simp only [n, div_mul_eq_mul_div, ← pow_two, ← Finset.sum_div, ← hsq]
    field_simp
  refine ⟨lorentzBoost β n hβ hn, ?_⟩
  rw [lorentzBoost_time, hdot]
  have hspeed : p 0 < β * r := (div_lt_iff₀ hr).mp (by dsimp [β]; linarith)
  have hb' : β < 1 := by simpa [abs_of_nonneg hβ₀] using hβ
  apply div_neg_of_neg_of_pos (sub_neg.mpr hspeed)
  exact Real.sqrt_pos.mpr (by nlinarith [mul_pos (sub_pos.mpr hb') (show 0 < 1+β by linarith)])

theorem invariant_energy_spectral_confinement (S : Set MinkowskiVector)
    (hpos : ∀ p ∈ S, 0 ≤ p 0)
    (hcov : ∀ A : ProperLorentz, ∀ p ∈ S, A.matrix *ᵥ p ∈ S) : S ⊆ forwardCone := by
  intro p hp
  by_contra h
  obtain ⟨A, hA⟩ := spacelike_negative_boost p (hpos p hp)
    (lt_of_not_ge (fun h' => h ((mem_forwardCone p).mpr h')))
  exact (not_lt_of_ge (hpos _ (hcov A p hp))) hA

def SpectralSupport {E : Type*} [Zero E] (P : Set MinkowskiVector → E) : Set MinkowskiVector :=
  {p | ∀ U : Set MinkowskiVector, IsOpen U → p ∈ U → P U ≠ 0}

theorem spectral_measure_confinement {E : Type*} [Zero E] (P : Set MinkowskiVector → E)
    (henergy : ∀ U ⊆ {q : MinkowskiVector | q 0 < 0}, P U = 0)
    (hboost : ∀ (A : ProperLorentz) (U : Set MinkowskiVector),
      P ((fun q => A.matrix *ᵥ q) '' U) = 0 → P U = 0) :
    SpectralSupport P ⊆ forwardCone := by
  intro p hp
  have hpositive : 0 ≤ p 0 := by
    by_contra! h
    exact hp _ (isOpen_lt (continuous_apply 0) continuous_const) h (henergy _ Subset.rfl)
  by_contra h
  obtain ⟨A, hA⟩ := spacelike_negative_boost p hpositive
    (lt_of_not_ge (fun h' => h ((mem_forwardCone p).mpr h')))
  let U := {q : MinkowskiVector | (A.matrix *ᵥ q) 0 < 0}
  have hcont : Continuous (fun q : MinkowskiVector => (A.matrix *ᵥ q) 0) :=
    (continuous_apply 0).comp A.matrix.toLin'.continuous_of_finiteDimensional
  exact hp U (isOpen_lt hcont continuous_const) hA (hboost A U (henergy _ (by
    rintro _ ⟨q, hq, rfl⟩
    exact hq)))

end QBDMathlib.Ch14
