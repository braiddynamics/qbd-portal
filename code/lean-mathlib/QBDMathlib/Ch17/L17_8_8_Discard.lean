module
public import QBDMathlib.Ch17.L17_8_7_PureProjection
public import Mathlib.Analysis.InnerProductSpace.Positive

@[expose] public section
noncomputable section
namespace QBDMathlib.Ch17.Decoded
open Matrix
open scoped ComplexOrder MatrixOrder

variable {H K L : Type} [Fintype H] [Fintype K] [Fintype L]
  [DecidableEq H] [DecidableEq K] [DecidableEq L]

open Unitary

lemma aut_pos (U : unitary (Op H)) {X : Op H} (x : X.PosSemidef) :
    (conjStarAlgAut ℂ _ U X).PosSemidef := by
  rw [conjStarAlgAut_apply]
  exact x.mul_mul_conjTranspose_same _

lemma tn_upper {X Y : Op H} (x : X.PosSemidef) (y : Y.PosSemidef) :
    tn (X-Y) ≤ tr X + tr Y := by
  have h := x.isHermitian.sub y.isHermitian
  let U := star h.eigenvectorUnitary
  let φ := conjStarAlgAut ℂ _ U
  have d : φ (X-Y) = diagonal (fun i => (h.eigenvalues i : ℂ)) :=
    h.conjStarAlgAut_star_eigenvectorUnitary
  rw [map_sub] at d
  rw [tn, dite_eq_left h, ← tr_aut U X, ← tr_aut U Y]
  change _ ≤ tr (φ X) + tr (φ Y)
  simp only [tr, Matrix.trace, diag_apply, Complex.re_sum, ← Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  intro i _
  have a : 0 ≤ (φ X i i).re := (Complex.nonneg_iff.mp (aut_pos U x).diag_nonneg).1
  have b : 0 ≤ (φ Y i i).re := (Complex.nonneg_iff.mp (aut_pos U y).diag_nonneg).1
  have z := congrArg (fun M : Op H => (M i i).re) d
  simp only [Matrix.sub_apply, Complex.sub_re, diagonal_apply_eq, Complex.ofReal_re] at z
  exact abs_le.mpr ⟨by linarith, by linarith⟩

lemma split_norm {X : Op H} (h : X.IsHermitian) :
    ∃ B C : Op H, B.PosSemidef ∧ C.PosSemidef ∧ X = B-C ∧ tn X = tr B + tr C := by
  let U := h.eigenvectorUnitary
  let φ := conjStarAlgAut ℂ _ U
  let B : Op H := diagonal fun i => (↑(max (h.eigenvalues i) 0) : ℂ)
  let C : Op H := diagonal fun i => (↑(max (-h.eigenvalues i) 0) : ℂ)
  refine ⟨φ B, φ C, aut_pos U (PosSemidef.diagonal fun i => Complex.zero_le_real.mpr
    (le_max_right _ _)), aut_pos U (PosSemidef.diagonal fun i => Complex.zero_le_real.mpr
    (le_max_right _ _)), ?_, ?_⟩
  · rw [← map_sub]
    apply h.spectral_theorem.trans
    apply congrArg φ
    ext i j
    by_cases hij : i = j
    · subst j
      simp [B, C, ← Complex.ofReal_sub, max_zero_sub_max_neg_zero_eq_self]
    · simp [B, C, hij]
  · rw [tn, dite_eq_left h, show φ = conjStarAlgAut ℂ _ U from rfl, tr_aut, tr_aut]
    simp only [tr, B, C, trace_diagonal, Complex.re_sum, Complex.ofReal_re,
      ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i _
    rcases le_total 0 (h.eigenvalues i) with a|a
    · rw [abs_of_nonneg a, max_eq_left a, max_eq_right (neg_nonpos.mpr a), add_zero]
    · rw [abs_of_nonpos a, max_eq_right a, max_eq_left (neg_nonneg.mpr a), zero_add]

lemma triangle {X Y : Op H} (x : X.IsHermitian) (y : Y.IsHermitian) :
    tn (X+Y) ≤ tn X + tn Y := by
  obtain ⟨B,C,b,c,h,k⟩ := split_norm x
  obtain ⟨E,F,e,f,i,j⟩ := split_norm y
  rw [k,j,h,i, show B-C+(E-F) = B+E-(C+F) by abel]
  apply (tn_upper (b.add e) (c.add f)).trans
  simp only [tr, trace_add, Complex.add_re]
  linarith

lemma contract {D : Op H →ₗ[ℂ] Op K} (d : PTP D) {X : Op H} (x : X.IsHermitian) :
    tn (D X) ≤ tn X := by
  obtain ⟨B,C,b,c,h,k⟩ := split_norm x
  rw [k,h,map_sub]
  simpa only [tr, d.tp] using tn_upper (d.pos _ b) (d.pos _ c)

open scoped Kronecker

def discard (F H : Type) [Fintype F] : Op (F × H) →ₗ[ℂ] Op H where
  toFun X := ∑ f : F, X.submatrix (Prod.mk f) (Prod.mk f)
  map_add' X Y := by ext; simp [Matrix.sum_apply, Finset.sum_add_distrib]
  map_smul' a X := by ext; simp [Matrix.sum_apply, Finset.mul_sum]

omit [DecidableEq H] in
lemma discard_ptp (F : Type) [Fintype F] : PTP (discard F H) where
  pos X h := by
    rw [← Matrix.nonneg_iff_posSemidef]
    exact Finset.sum_nonneg fun f _ =>
      Matrix.nonneg_iff_posSemidef.mpr (h.submatrix (Prod.mk f))
  tp X := by
    change (∑ f : F, X.submatrix (Prod.mk f) (Prod.mk f)).trace = X.trace
    rw [trace_sum]
    simp [Matrix.trace, Fintype.sum_prod_type]

omit [DecidableEq H] in
lemma extend_projection (F : Type) [Fintype F] [DecidableEq F] {P : Op H}
    (p : Projection P) : Projection ((1 : Op F) ⊗ₖ P) := by
  constructor
  · rw [conjTranspose_kronecker, conjTranspose_one, p.herm]
  · rw [← mul_kronecker_mul, one_mul, p.idem]

omit [DecidableEq H] in
lemma discard_cut {F : Type} [Fintype F] [DecidableEq F] (P : Op H) (X : Op (F × H)) :
    discard F H (cut ((1 : Op F) ⊗ₖ P) X) = cut P (discard F H X) := by
  change (∑ f : F, (cut _ X).submatrix (Prod.mk f) (Prod.mk f)) =
    P * (∑ f : F, X.submatrix (Prod.mk f) (Prod.mk f)) * P
  rw [Finset.mul_sum, Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro f _
  ext i j
  simp [cut, Matrix.mul_apply, Fintype.sum_prod_type, Matrix.one_apply, ite_mul,
    mul_ite, Finset.sum_ite_eq, Finset.sum_ite_eq']

theorem discardDecode {F : Type} [Fintype F] [DecidableEq F]
    {D : Op H →ₗ[ℂ] Op K} (d : PTP D) {P : Op H} (p : Projection P)
    {Z : Op (F × H)} (z : Z.PosSemidef) :
    tn (D (discard F H Z) - D (cut P (discard F H Z))) ≤
    tn (Z - cut ((1 : Op F) ⊗ₖ P) Z) := by
  have w := cut_pos (extend_projection F p) z
  have a := contract (discard_ptp F) (z.isHermitian.sub w.isHermitian)
  rw [map_sub, discard_cut] at a
  rw [← map_sub]
  exact (contract d (((discard_ptp F).pos _ z).isHermitian.sub
    (cut_pos p ((discard_ptp F).pos _ z)).isHermitian)).trans a

theorem generalProjection {D : Op H →ₗ[ℂ] Op K} (d : PTP D) {X P : Op H}
    (p : Projection P) (x : State X) :
    tn (D X - D (cut P X)) ≤ gentle (leak P X) := by
  obtain ⟨m,v,h⟩ := Matrix.posSemidef_iff_eq_sum_vecMulVec.mp x.1
  let w : Fin m × H → ℂ := fun i => v i.1 i.2
  let Z := vecMulVec w (star w)
  have z : Z.PosSemidef := posSemidef_vecMulVec_self_star w
  have a : discard (Fin m) H Z = X := by
    rw [h]
    rfl
  have b : State Z := ⟨z, by rw [← (discard_ptp (Fin m)).tp Z, a, x.2]⟩
  have c := discardDecode d p z
  rw [pureProjection (extend_projection _ p) b ⟨w,rfl⟩, a] at c
  unfold leak tr at c
  rw [← (discard_ptp (Fin m)).tp (cut _ Z), discard_cut, a] at c
  exact c

end QBDMathlib.Ch17.Decoded

