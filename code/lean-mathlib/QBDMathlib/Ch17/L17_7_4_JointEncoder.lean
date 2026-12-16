module

public import QBDMathlib.Ch17.L17_7_3_BranchGram

@[expose] public section
namespace QBDMathlib.Ch17.Relay
open Matrix Marked QBDMathlib.Ch16.Cut
open scoped Kronecker
noncomputable section

theorem different (b c d : Bool) (s t : Tag) (h : s ≠ t) :
    (left b s c)ᴴ * left b t d = 0 ∧ (right b s c)ᴴ * right b t d = 0 := by
  constructor
  · ext x y
    rw [Matrix.mul_apply]
    apply Finset.sum_eq_zero
    intro z _
    by_cases hz : z.1 = s
    · have hn : ∀ a i j, z ≠ yPort b d t a i j :=
        fun _ _ _ e => h (hz.symm.trans (congrArg Prod.fst e))
      simp [left,ket,hn]
    · have hn : ∀ a i j, z ≠ yPort b c s a i j :=
        fun _ _ _ e => hz (congrArg Prod.fst e)
      simp [left,ket,hn]
  · ext x y
    rw [Matrix.mul_apply]
    apply Finset.sum_eq_zero
    intro z _
    by_cases hz : z.1 = s
    · have hn : ∀ a i, z ≠ wPort b d t a i :=
        fun _ _ e => h (hz.symm.trans (congrArg Prod.fst e))
      simp [right,ket,hn]
    · have hn : ∀ a i, z ≠ wPort b c s a i :=
        fun _ _ e => hz (congrArg Prod.fst e)
      simp [right,ket,hn]

def code (b : Bool) : Code Tag (Y b) (W b) where
  l s := num (closed s.1)
  r s := num (!closed s.1)
  d s := rankBell b (closed s.1)
  μ s _ := (rankBell b (closed s.1) : ℝ)⁻¹
  nonneg _ _ := by positivity
  norm s := by
    have hn : rankBell b (closed s.1) ≠ 0 := Fintype.card_ne_zero
    simp [hn]
  W s := left b s (closed s.1)
  V s := right b s (closed s.1)
  left s := by ext; simp [left_gram, Matrix.one_apply]
  right s := by ext; simp [right_gram, Matrix.one_apply]
  leftOrth s t h := (different b _ _ s t h).1
  rightOrth s t h := (different b _ _ s t h).2

def parts (b c : Bool) : Payload ≃ DL c × DL (!c) where
  toFun x := (((order b x.1).1,(splitBit c x.2).1),(order b x.1).2,(splitBit c x.2).2)
  invFun x := ((order b).symm (x.1.1,x.2.1),(splitBit c).symm (x.1.2,x.2.2))
  left_inv x := by simp
  right_inv x := by simp

def logical (b : Bool) : (Tag × Payload) ≃ Logical (code b) :=
  (Equiv.sigmaEquivProd Tag Payload).symm.trans (Equiv.sigmaCongrRight fun s =>
    (parts b (closed s.1)).trans (Equiv.prodCongr (dl _).symm (dl _).symm))

abbrev Raw := Tag × Tag × Anchors × Bit × Bit × Bit × Bit × Bit × Bit × Bit

instance rawDec : DecidableEq Raw := Classical.typeDecidableEq _

def regroup (b : Bool) : Raw ≃ Y b × W b where
  toFun
    | (s,t,d,x,y,u,v,q,w,z) =>
      ((s,(order b d).1,u,v,q,y,(splitBit b x).2),t,(order b d).2,w,z,(splitBit b x).1)
  invFun
    | ((s,l,u,v,q,y,i),t,r,w,z,j) => (s,t,(order b).symm (l,r),(splitBit b).symm (j,i),y,u,v,q,w,z)
  left_inv := by rintro ⟨s,t,d,x,y,u,v,q,w,z⟩; simp
  right_inv := by rintro ⟨⟨s,l,u,v,q,y,i⟩,t,r,w,z,j⟩; simp

abbrev Bell (c : Bool) := Bit × O c × Bit
def indices (b c : Bool) : (Fin (rankBell b c) × O (!b)) ≃ Bell c where
  toFun x := ((kl b c x.1).1,(kl b c x.1).2.1,(splitBit b).symm ((kl b c x.1).2.2,x.2))
  invFun x := ((kl b c).symm (x.1,x.2.1,(splitBit b x.2.2).1),(splitBit b x.2.2).2)
  left_inv := by intro x; simp
  right_inv := by intro x; simp

def route (s : Tag) (p : Payload) (c : Bool) (j : Bell c) : Raw :=
  (s,s,p.1,j.2.2,j.2.2,j.1,pad c j.2.1,pad c (splitBit c p.2).1,j.1,
    if c then pad c j.2.1 else pad (!c) (splitBit c p.2).2)

def V : Matrix Raw (Tag × Payload) ℂ :=
  fun z x => ∑ j : Bell (closed x.1.1), scale (Fintype.card (Bell (closed x.1.1))) *
    ket z (route x.1 x.2 (closed x.1.1) j)

theorem scale_mul (n m : ℕ) : scale n * scale m = scale (n*m) := by
  unfold scale
  rw [Nat.cast_mul, mul_inv, Real.sqrt_mul (by positivity), Complex.ofReal_mul]

theorem port_eq (b c : Bool) (s : Tag) (p : Payload) (j : Fin (rankBell b c)) (i : O (!b)) :
    regroup b (route s p c (indices b c (j,i))) =
    (yPort b c s (parts b c p).1 (kl b c j) i,
     wPort b c s (parts b c p).2 (kl b c j)) := by
  simp [regroup,route,indices,yPort,wPort,parts]

theorem pair_ket (b : Bool) (z v : Raw) :
    ket (regroup b z).1 (regroup b v).1 * ket (regroup b z).2 (regroup b v).2 =
      ket z v := by
  unfold ket
  by_cases h : z = v
  · subst v; simp
  have hn : regroup b z ≠ regroup b v := fun e => h ((regroup b).injective e)
  rw [Ne, Prod.ext_iff] at hn
  by_cases e : (regroup b z).1 = (regroup b v).1
  · simp [e,h,show (regroup b z).2 ≠ (regroup b v).2 from fun w => hn ⟨e,w⟩]
  · simp [e,h]

theorem factor (b : Bool) (z : Raw) (s : Tag) (p : Payload) :
    encoder (code b) (regroup b z) (logical b (s,p)) = V z (s,p) := by
  let c := closed s.1
  change (∑ j : Fin (rankBell b c), scale (rankBell b c) *
    left b s c (regroup b z).1 ((dl c).symm (parts b c p).1,j) *
    right b s c (regroup b z).2 ((dl (!c)).symm (parts b c p).2,j)) =
    ∑ j : Bell c, scale (Fintype.card (Bell c)) * ket z (route s p c j)
  rw [← Equiv.sum_comp (indices b c) (fun j => scale (Fintype.card (Bell c)) * ket z (route s p c j)),
    Fintype.sum_prod_type]
  simp only [left,right,Finset.mul_sum,Finset.sum_mul,Equiv.apply_symm_apply]
  apply Finset.sum_congr rfl
  intro j _
  apply Finset.sum_congr rfl
  intro i _
  have hc : Fintype.card (Bell c) = rankBell b c * Fintype.card (O (!b)) := by
    rw [← Fintype.card_congr (indices b c), Fintype.card_prod, Fintype.card_fin]
  rw [hc, ← scale_mul, ← pair_ket b z, port_eq]
  ring

theorem joint_isometry : Vᴴ * V = 1 := by
  ext x y
  have h := congrFun (congrFun (encoder_isometry (code false)) (logical false x)) (logical false y)
  rw [Matrix.mul_apply, ← Equiv.sum_comp (regroup false)] at h
  rcases x with ⟨s,p⟩
  rcases y with ⟨t,q⟩
  simpa only [Matrix.mul_apply,conjTranspose_apply,factor,Matrix.one_apply,
    Equiv.apply_eq_iff_eq] using h

theorem branch_gram (s : Tag) :
    (V.submatrix id (Prod.mk s))ᴴ * V.submatrix id (Prod.mk s) = 1 := by
  ext p q
  simpa [Matrix.mul_apply,Matrix.one_apply] using
    congrFun (congrFun joint_isometry (s,p)) (s,q)

end
end QBDMathlib.Ch17.Relay
