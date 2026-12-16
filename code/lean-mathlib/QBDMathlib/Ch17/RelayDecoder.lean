module
public import QBDMathlib.Ch17.RelayDecoderBlocks

@[expose] public section
noncomputable section
namespace QBDMathlib.Ch17.Relay.Noise
open Matrix QBDMathlib.Ch16.Cut
open scoped Kronecker ComplexOrder MatrixOrder Matrix.Norms.L2Operator

variable {S A B : Type} [Fintype S] [DecidableEq S] [Fintype A] [Fintype B]
    (c : Code S A B) (F : Type) [Fintype F] [DecidableEq F]

variable {J : Type} [Fintype J] (e : J ≃ A × B)

def coords : (F × J) ≃ F × A × B := Equiv.prodCongr (Equiv.refl F) e

def erase (X : Op (F × J)) : Op (F × A) :=
  ∑ b : B, X.submatrix (fun x => (x.1,e.symm (x.2,b))) (fun x => (x.1,e.symm (x.2,b)))

omit [DecidableEq F] in
lemma erase_tp (X : Op (F × J)) : (erase F e X).trace = X.trace := by
  rw [erase, trace_sum]
  simp only [trace, diag_apply, Fintype.sum_prod_type, submatrix_apply]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro f _
  rw [Finset.sum_comm, ← Equiv.sum_comp e.symm (fun j => X (f,j) (f,j)), Fintype.sum_prod_type]

variable [DecidableEq A] (p : Data c)

def pieces (X : Op (F × J)) : Tests c F :=
  fun s => liftRef (decode c p s) (erase F e X)

def channel : Op (F × J) →ₗ[ℂ] Op (Output c F) where
  toFun X := includeBlocks c F (pieces c F e p X)
  map_add' X Y := by
    rw [← map_add]
    apply congrArg (includeBlocks c F)
    funext s
    ext i j
    simp [pieces, liftRef, erase, submatrix_add, Finset.sum_add_distrib]
  map_smul' z X := by
    change _ = z • includeBlocks c F (pieces c F e p X)
    rw [← map_smul]
    apply congrArg (includeBlocks c F)
    funext s
    ext i j
    simp [pieces, liftRef, erase, submatrix_smul, ← Finset.smul_sum]

lemma channel_ptp : Decoded.PTP (channel c F e p) where
  pos X h := by
    have a : (erase F e X).PosSemidef := by
      rw [← Matrix.nonneg_iff_posSemidef]
      exact Finset.sum_nonneg fun b _ => (h.submatrix (fun x : F × A => (x.1,e.symm (x.2,b)))).nonneg
    exact blocks_pos c F _ (decode_cp c p _ a)
  tp X := by
    change (blockDiagonal' (pieces c F e p X)).trace = _
    rw [trace_blockDiagonal', ← erase_tp F e X]
    simp only [trace, diag_apply, Fintype.sum_prod_type]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro f _
    exact decode_tp c p ((erase F e X).submatrix (Prod.mk f) (Prod.mk f))

def embed : Matrix (F × J) (Domain c F) ℂ :=
  ((1 : Op F) ⊗ₖ encoder c).submatrix (coords F e) (pack c F)

def unpack (Z : Op (Domain c F)) :=
  Z.submatrix (pack c F).symm (pack c F).symm

omit [DecidableEq S] [Fintype J] [DecidableEq A] in
lemma encode_coords (Z : Op (Domain c F)) :
    embed c F e * Z * (embed c F e)ᴴ =
      (joint c (unpack c F Z)).submatrix (coords F e) (coords F e) := by
  let q := pack c F
  have a : (unpack c F Z).submatrix q q = Z := by ext; simp [unpack,q]
  conv_lhs => arg 1; arg 2; rw [← a]
  unfold embed joint
  rw [conjTranspose_submatrix, submatrix_mul_equiv, submatrix_mul_equiv]

omit [DecidableEq S] [Fintype J] [DecidableEq A] in
lemma erasure_encoded (Z : Op (Domain c F)) :
    erase F e (embed c F e * Z * (embed c F e)ᴴ) = sideA c (unpack c F Z) := by
  rw [encode_coords]
  ext i j
  simp [erase, sideA, Matrix.sum_apply, coords]

omit [Fintype J] in
lemma exact_pair (a : Tests c F) (Z : Op (Domain c F)) :
    (includeBlocks c F a * channel c F e p (embed c F e * Z * (embed c F e)ᴴ)).trace =
      (represent c F a * Z).trace := by
  apply test_pair c F a Z (pieces c F e p _)
  intro s i k
  unfold pieces liftRef
  rw [erasure_encoded, left_slice, decode_image]
  simp [marginal, Matrix.sum_apply, unpack, pack]

omit [Fintype S] [DecidableEq A] in
lemma embed_iso : (embed c F e)ᴴ * embed c F e = 1 := by
  unfold embed
  rw [conjTranspose_submatrix, submatrix_mul_equiv, conjTranspose_kronecker,
    conjTranspose_one, ← mul_kronecker_mul, one_mul, encoder_isometry,
    one_kronecker_one, submatrix_one_equiv]

variable [DecidableEq J] {N : Type} [Fintype N] [DecidableEq N]

omit [DecidableEq J] in
lemma ideal_state {U : Matrix J N ℂ} (i : Uᴴ * U = 1) {Z : Op N}
    (z : Decoded.State Z) : Decoded.State (U * Z * Uᴴ) := by
  refine ⟨z.1.mul_mul_conjTranspose_same _, ?_⟩
  rw [trace_mul_cycle, i, one_mul, z.2]

omit [DecidableEq J] in
lemma ideal_support {U : Matrix J N ℂ} (i : Uᴴ * U = 1) (Z : Op N) :
    Decoded.cut (U * Uᴴ) (U * Z * Uᴴ) = U * Z * Uᴴ := by
  unfold Decoded.cut
  have h : U * Uᴴ * U = U := by rw [Matrix.mul_assoc, i, Matrix.mul_one]
  rw [← Matrix.mul_assoc (U*Uᴴ) (U*Z) Uᴴ, ← Matrix.mul_assoc (U*Uᴴ) U Z, h, Matrix.mul_assoc (U*Z) Uᴴ,
    ← Matrix.mul_assoc Uᴴ U, i, Matrix.one_mul]

lemma reindexed_error (q : N ≃ Domain c F) {U : Matrix (F × J) N ℂ}
    (eq : (embed c F e).submatrix id q = U)
    {X : Op (F × J)} {Z : Op N} (x : Decoded.State X) (z : Decoded.State Z) :
    Decoded.tn (channel c F e p X - channel c F e p (U * Z * Uᴴ)) ≤
    min 2 (Decoded.leak (U*Uᴴ) X + Decoded.delta (channel c F e p) (U*Uᴴ) X (U * Z * Uᴴ)) := by
  have iso : Uᴴ * U = 1 := by
    rw [← eq, conjTranspose_submatrix]
    change ((embed c F e)ᴴ).submatrix q (Equiv.refl _) *
      (embed c F e).submatrix (Equiv.refl _) q = _
    rw [submatrix_mul_equiv, embed_iso, submatrix_one_equiv]
  have proj : U * Uᴴ = embed c F e * (embed c F e)ᴴ := by
    rw [← eq, conjTranspose_submatrix, submatrix_mul_equiv, submatrix_id_id]
  rw [proj]
  exact Decoded.decodedErrorBoundExact (channel_ptp c F e p) (exact_pair c F e p)
    (fun M => ⟨pieces c F e p M, rfl⟩) x (ideal_state iso z)

end QBDMathlib.Ch17.Relay.Noise

