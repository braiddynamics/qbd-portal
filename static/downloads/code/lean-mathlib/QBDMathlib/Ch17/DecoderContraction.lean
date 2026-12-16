module
public import QBDMathlib.Ch17.T17_8_2_DecodedErrorBound
public import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Unitary

@[expose] public section
noncomputable section
namespace QBDMathlib.Ch17.Decoded
open Matrix
open scoped ComplexOrder MatrixOrder InnerProductSpace

variable {H K L : Type} [Fintype H] [Fintype K] [Fintype L]
  [DecidableEq H] [DecidableEq K] [DecidableEq L]
  {D : Op H →ₗ[ℂ] Op K}

/-- Bilinear trace pairing. The matrix unit indices are deliberately reversed. -/
def traceAdjoint (D : Op H →ₗ[ℂ] Op K) : Op K →ₗ[ℂ] Op H where
  toFun B := of fun i j => (B * D (single j i 1)).trace
  map_add' B C := by ext; simp [Matrix.add_mul]
  map_smul' a B := by ext; simp

lemma trace_duality (D : Op H →ₗ[ℂ] Op K) (B : Op K) (X : Op H) :
    (traceAdjoint D B * X).trace = (B * D X).trace := by
  rw [matrix_eq_sum_single X]
  simp only [map_sum, Finset.mul_sum, trace_sum]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  have a : single i j (X i j) = X i j • (single i j 1 : Op H) := by
    ext k l
    simp [Matrix.single, mul_ite]
  rw [a, map_smul, Matrix.mul_smul, Matrix.mul_smul, trace_smul, trace_smul]
  simp [trace_mul_single, traceAdjoint]

lemma adjoint_one (d : PTP D) : traceAdjoint D 1 = 1 := by
  apply ext_iff_trace_mul_right.mpr
  intro X
  rw [trace_duality, one_mul, one_mul, d.tp]

omit [DecidableEq H] in
lemma positive_pairing {B C : Op H} (b : B.PosSemidef) (c : C.PosSemidef) :
    0 ≤ (B * C).trace := by
  obtain ⟨m, v, rfl⟩ := Matrix.posSemidef_iff_eq_sum_vecMulVec.mp c
  rw [Finset.mul_sum, trace_sum]
  apply Finset.sum_nonneg
  intro i _
  rw [mul_vecMulVec, trace_vecMulVec, dotProduct_comm]
  exact b.dotProduct_mulVec_nonneg _

lemma adjoint_positive (d : PTP D) {B : Op K} (b : B.PosSemidef) :
    (traceAdjoint D B).PosSemidef := by
  rw [← Matrix.isPositive_toEuclideanLin_iff, LinearMap.isPositive_iff_complex]
  intro v
  have h := positive_pairing b (d.pos _ (posSemidef_vecMulVec_self_star v.ofLp))
  rw [← trace_duality, mul_vecMulVec, trace_vecMulVec] at h
  have k : 0 ≤ ⟪v, (traceAdjoint D B).toEuclideanLin v⟫_ℂ := by
    simpa only [EuclideanSpace.inner_eq_star_dotProduct, Matrix.ofLp_toLpLin,
      Matrix.toLin'_apply] using h
  have j : 0 ≤ ⟪(traceAdjoint D B).toEuclideanLin v, v⟫_ℂ := by
    rw [← inner_conj_symm]
    exact star_nonneg_iff.mpr k
  obtain ⟨hr, hi⟩ := Complex.nonneg_iff.mp j
  exact ⟨Complex.ext rfl hi, hr⟩

open scoped Matrix.Norms.L2Operator in
/-- Functional calculus on the finite spectrum, with one effect per distinct phase. -/
lemma unitary_spectral_sum {U : Op K} (u : U ∈ unitary (Op K)) :
    ∃ (s : Finset ℂ) (E : ℂ → Op K), (∀ z ∈ s, z ∈ unitary ℂ) ∧
      (∀ z ∈ s, (E z).PosSemidef) ∧ (∑ z ∈ s, E z) = 1 ∧
      (∑ z ∈ s, z • E z) = U := by
  classical
  have hu := isStarNormal_of_mem_unitary u
  have fin := U.finite_spectrum
  let s := fin.toFinset
  let f : ℂ → ℂ → ℂ := fun z x => if z = x then 1 else 0
  refine ⟨s, fun z => cfc (f z) U, fun z hz =>
    spectrum_subset_unitary_of_mem_unitary u (fin.mem_toFinset.mp hz), ?_, ?_, ?_⟩
  · intro z _
    have a : star (cfc (f z) U) * cfc (f z) U = cfc (f z) U := by
      rw [← cfc_star, ← cfc_mul _ _ _ (fin.continuousOn _) (fin.continuousOn _)]
      apply cfc_congr
      intro x _
      by_cases h : z = x <;> simp [f,h]
    change (cfc (f z) U).PosSemidef
    rw [← a]
    exact posSemidef_conjTranspose_mul_self _
  · rw [← cfc_sum f U s (fun i _ => fin.continuousOn _), ← cfc_one (R := ℂ) U]
    apply cfc_congr
    intro x hx
    simp [Finset.sum_apply, f, s, hx]
  · simp_rw [← cfc_smul _ _ U (fin.continuousOn _)]
    rw [← cfc_sum (fun z x => z • f z x) U s (fun i _ => fin.continuousOn _)]
    apply Eq.trans _ (cfc_id ℂ U hu)
    apply cfc_congr
    intro x hx
    simp [Finset.sum_apply, f, s, hx, mul_ite]

omit [Fintype H] [DecidableEq H] in
lemma phase_adjoint {ι : Type} (s : Finset ι) (F : ι → Op H) (w : ι → ℂ)
    (pos : ∀ i ∈ s, (F i).PosSemidef) :
    (∑ i ∈ s, w i • F i)ᴴ = ∑ i ∈ s, star (w i) • F i := by
  rw [conjTranspose_sum]
  exact Finset.sum_congr rfl fun i hi => by
    rw [conjTranspose_smul, (pos i hi).isHermitian.eq]

/-- Variance as a sum of positive sandwiches. No commutation of the effects is used. -/
lemma phase_contraction {ι : Type} (s : Finset ι) (F : ι → Op H) (w : ι → ℂ)
    (pos : ∀ i ∈ s, (F i).PosSemidef) (total : ∑ i ∈ s, F i = 1)
    (phase : ∀ i ∈ s, w i ∈ unitary ℂ) (T : Op H) (ht : ∑ i ∈ s, w i • F i = T) :
    (1 - Tᴴ * T).PosSemidef := by
  have adj : ∑ i ∈ s, star (w i) • F i = Tᴴ :=
    (phase_adjoint s F w pos).symm.trans (congrArg Matrix.conjTranspose ht)
  let R := fun i => w i • (1 : Op H) - T
  have expand (i) (hi : i ∈ s) :
      (R i)ᴴ * F i * R i =
      F i - (star (w i) • F i) * T - (Tᴴ * (w i • F i) - Tᴴ * F i * T) := by
    have h : star (w i) * w i = 1 := (phase i hi).1
    unfold R
    rw [conjTranspose_sub, conjTranspose_smul, conjTranspose_one, Matrix.sub_mul,
      Matrix.smul_mul, one_mul, Matrix.sub_mul, Matrix.mul_sub, Matrix.mul_sub,
      Matrix.mul_smul, mul_one, smul_smul, mul_comm (w i), h, one_smul,
      Matrix.mul_smul, mul_one, Matrix.mul_smul]
  have eq : ∑ i ∈ s, (R i)ᴴ * F i * R i = 1 - Tᴴ * T := by
    rw [Finset.sum_congr rfl expand, Finset.sum_sub_distrib, Finset.sum_sub_distrib,
      Finset.sum_sub_distrib, ← Finset.sum_mul, ← Finset.mul_sum, ← Finset.sum_mul,
      ← Finset.mul_sum, adj, ht, total, mul_one, sub_self, sub_zero]
  rw [← eq, ← Matrix.nonneg_iff_posSemidef]
  exact Finset.sum_nonneg fun i hi => ((pos i hi).conjTranspose_mul_mul_same (R i)).nonneg

theorem adjoint_contraction (d : PTP D) {U : Op K} (u : U ∈ unitary (Op K)) :
    (1 - (traceAdjoint D U)ᴴ * traceAdjoint D U).PosSemidef ∧
    (1 - traceAdjoint D U * (traceAdjoint D U)ᴴ).PosSemidef := by
  obtain ⟨s,E,phase,pos,total,eq⟩ := unitary_spectral_sum u
  let F := fun z => traceAdjoint D (E z)
  have p : ∀ z ∈ s, (F z).PosSemidef := fun z h => adjoint_positive d (pos z h)
  have t : ∑ z ∈ s, F z = 1 := by
    unfold F
    rw [← map_sum, total, adjoint_one d]
  have a : ∑ z ∈ s, z • F z = traceAdjoint D U := by
    simpa only [map_sum, map_smul] using congrArg (traceAdjoint D) eq
  refine ⟨phase_contraction s F id p t phase _ a, ?_⟩
  have b : ∑ z ∈ s, star z • F z = (traceAdjoint D U)ᴴ :=
    (phase_adjoint s F id p).symm.trans (congrArg Matrix.conjTranspose a)
  have c : ∀ z ∈ s, star z ∈ unitary ℂ := by
    intro z hz
    exact ⟨by rw [star_star]; exact (phase z hz).2,
      by rw [star_star]; exact (phase z hz).1⟩
  simpa only [conjTranspose_conjTranspose] using phase_contraction s F star p t c _ b

variable {A : Type} [CStarAlgebra A] {V : Matrix H L ℂ}
    {out : A →⋆ₐ[ℂ] Op K} {rep : A →⋆ₐ[ℂ] Op L}

theorem block_of_forward (d : PTP D) (iso : Vᴴ * V = 1)
    (exactOn : ∀ a Z, (out a * D (V * Z * Vᴴ)).trace = (rep a * Z).trace)
    (blocks : ∀ X, ∃ a, D X = out a) :
    Block D V out rep ((traceAdjoint D).comp out.toLinearMap) where
  adj a X := trace_duality D (out a) X
  exactOn := exactOn
  iso := iso
  bound u hu := by
    apply adjoint_contraction d (U := out u)
    exact ⟨by rw [← map_star, ← map_mul, hu.1, map_one],
      by rw [← map_star, ← map_mul, hu.2, map_one]⟩
  blocks := blocks

/-- Linear decoded error using only the forward decoder laws on the joint space. -/
theorem decodedErrorBoundForward {X Y : Op H} (d : PTP D) (iso : Vᴴ * V = 1)
    (exactOn : ∀ a Z, (out a * D (V * Z * Vᴴ)).trace = (rep a * Z).trace)
    (blocks : ∀ Z, ∃ a, D Z = out a) (x : State X) (y : State Y) :
    tn (D X - D Y) ≤ min 2 (leak (V*Vᴴ) X + delta D (V*Vᴴ) X Y) :=
  decodedErrorBound d (block_of_forward d iso exactOn blocks) x y

end QBDMathlib.Ch17.Decoded

