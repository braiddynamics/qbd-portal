module

public import QBDMathlib.Ch17.L17_7_5_SpareLane
public import QBDMathlib.Ch17.L17_7_6_SerialRecord
public import QBDMathlib.Ch17.L17_7_8_OppositeErasure
public import QBDMathlib.Ch17.L17_7_9_ProtectedBlock

@[expose] public section
namespace QBDMathlib.Ch17.Relay
open Matrix Marked QBDMathlib.Ch16.Cut
open scoped Kronecker
noncomputable section

/-- Output of the protected logical step, prior to the fixed encoder. -/
def step {F : Type} {q : ℝ} (h₀ : 0 ≤ q) (h₁ : q ≤ 1) (loc : Holder)
    (second : Bool) (X : Op (F × Source)) : Op (F × Tag × Payload) :=
  fun i j => layer h₀ h₁ loc second (X.submatrix (Prod.mk i.1) (Prod.mk j.1)) i.2 j.2

theorem sectorwiseTransferOfLogicalAccess {F : Type} [Fintype F] [DecidableEq F]
    {q : ℝ} (h₀ : 0 ≤ q) (h₁ : q ≤ 1) (loc : Holder) (second : Bool)
    (r : Region) (p : Data (code (crossing r))) (t : Data (exchange (code (crossing r))))
    (X : Op (F × Source)) (f g : F) (x : Input) (y : Label) (event : 0 < weight q x y) :
    read (crossing r) p t (step h₀ h₁ loc second X) (tag loc second y) f g =
      (weight q x y : ℂ) • fq (X.submatrix (fun d => (f,x,d)) (fun d => (g,x,d))) := by
  rw [recovery]
  have h := protected_block h₀ h₁ loc second (X.submatrix (Prod.mk f) (Prod.mk g)) y
  rw [predecessor q x y event.ne'] at h
  exact h

theorem access_table (r : Region) (e : Slot) :
    (holds r (.inl none), holds r (.inl (some e)), holds r (.inr e)) =
      (onY r, !onY r, onY r) := by cases r <;> rfl

theorem realized (r : Region) (q : ℝ) (x : Input) (y : Label) (event : 0 < weight q x y) :
    holds r y = if y = .inl none then holds r (.inl x) else !holds r (.inl x) := by
  rw [← predecessor q x y event.ne']
  rcases y with (i|e)
  · cases i <;> cases r <;> rfl
  · cases r <;> rfl

def success (w : Label → ℝ) := ∑ y, if closed y then w y else 0

theorem success_masses (q : ℝ) :
    (success (fun y => if y = .inl none then 1 else 0), success (weight q none),
      success (fun y => Marked.joint q (predLabel y) y)) = (1,1-q,1-q+q^2) := by
  simp [success,Fintype.sum_sum_type,Fintype.sum_option,Marked.joint,predLabel,
    closed,weight,a,b]
  ring

theorem second_block (q : ℝ) (x : Input) (y : Label) (B : Op Bit) :
    (weight q x y : ℂ) • ((weight q none (.inl x) : ℂ) • B) =
      (Marked.joint q x y : ℂ) • B := by
  rw [smul_smul,Marked.joint,Complex.ofReal_mul,mul_comm]
/-- In Raw the history i registers are ordered X then Z even on invalid words. -/
def swapXZ : Raw ≃ Raw where
  toFun | ((g,i,j),(h,k,l),d) => ((g,k,j),(h,i,l),d)
  invFun | ((g,i,j),(h,k,l),d) => ((g,k,j),(h,i,l),d)
  left_inv _ := rfl
  right_inv _ := rfl

def terminals (b : Bool) : Raw ≃ Y b × W b :=
  (if b then swapXZ else Equiv.refl Raw).trans (regroup b)

theorem terminal_factor (b : Bool) (z : Raw) (s : Tag) (p : Payload) :
    encoder (code b) (terminals b z) (logical b (s,p)) = V z (s,p) := by
  cases b
  · exact factor false z s p
  · change encoder _ (regroup true (swapXZ z)) _ = _
    rw [factor]
    unfold V
    apply Finset.sum_congr rfl
    intro j _
    have e : swapXZ z = route s p (closed s.1) j ↔ z = route s p (closed s.1) j :=
      swapXZ.injective.eq_iff (a := z) (b := route s p (closed s.1) j)
    simp only [ket,e]

local instance logicalEq : DecidableEq (Tag × Payload) := inferInstance

theorem amplified (F : Type) [Fintype F] [DecidableEq F] :
    (((1 : Op F) ⊗ₖ V))ᴴ * ((1 : Op F) ⊗ₖ V) = 1 := by
  rw [conjTranspose_kronecker, ← mul_kronecker_mul, joint_isometry,
    conjTranspose_one, one_mul, one_kronecker_one]

/-- Removing padding from the §17.6 event register loses no amplitude. -/
theorem used_rows {q : ℝ} (h₀ : 0 ≤ q) (h₁ : q ≤ 1) (loc : Holder)
    (z : Target) (x : Source) (h : U h₀ h₁ loc z x ≠ 0) : z = path z.1 z.2.1 := by
  rcases z with ⟨y,p,t,w⟩
  rcases x with ⟨g,d⟩
  unfold U assembled Marked.lift tableEvents at h
  rw [spectator_entry] at h
  simp only [Finset.mem_univ,true_and,kernel] at h
  split at h
  · rename_i he
    obtain ⟨ht,hw,_⟩ := he
    subst g
    subst y
    have hn : weight q t w ≠ 0 := by
      intro hz
      simp [hz] at h
    simp [path,predecessor q t w hn]
  · contradiction

end
end QBDMathlib.Ch17.Relay
