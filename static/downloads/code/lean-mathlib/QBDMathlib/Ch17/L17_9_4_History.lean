module

public import QBDMathlib.Ch17.L17_9_3_FineEntropy

@[expose] public section
namespace QBDMathlib.Ch17.Relay.Entropy
open Matrix Marked QBDMathlib.Ch16 QBDMathlib.Ch16.Cut
open scoped Kronecker ComplexOrder
noncomputable section
set_option maxHeartbeats 1200000

theorem history_zero (q : ℝ) (loc : Holder) :
    shannonEntropy (fine q (record loc)) - shannonEntropy (weight q none) = 0 := by
  rw [history_eq,sub_self]

theorem mask {I : Type} [Fintype I] [DecidableEq I] {X : Op I} (hx : X.PosSemidef)
    (P : I → Prop) [DecidablePred P] :
    (show Op I from fun i j => if P i ∧ P j then X i j else 0).PosSemidef := by
  let D : Op I := diagonal fun i => if P i then 1 else 0
  convert hx.mul_mul_conjTranspose_same D using 1
  ext i j
  by_cases hi : P i <;> by_cases hj : P j <;>
    simp [D,Matrix.diagonal_mul,Matrix.mul_diagonal,hi,hj]

theorem pin_psd {I : Type} [Fintype I] [DecidableEq I] (i : I) {X : Op Payload}
    (hx : X.PosSemidef) : (pin i X).PosSemidef :=
  mask (hx.submatrix (Prod.snd : I × Payload → Payload)) (fun z => z.1 = i)

variable {q : ℝ} (h₀ : 0 ≤ q) (h₁ : q ≤ 1) (loc : Holder)

theorem tick_psd {X : Op Payload} (hx : X.PosSemidef) :
    (tick h₀ h₁ loc X).PosSemidef := by
  let M := U h₀ h₁ loc * pin none X * (U h₀ h₁ loc)ᴴ
  let f (i : Tag × Payload) := path i.1.1 i.2
  let P (e : History) (i : Tag × Payload) :=
    i.1 = Relay.tag loc false i.1.1 ∧ env loc false i.1.1 = e
  have hm : M.PosSemidef := (pin_psd none hx).mul_mul_conjTranspose_same _
  have eq : tick h₀ h₁ loc X = ∑ e : History, (show State from fun i j =>
      if P e i ∧ P e j then M (f i) (f j) else 0) := by
    ext i j
    rw [Matrix.sum_apply,Finset.sum_eq_single (env loc false i.1.1)]
    · simp only [tick,layer,P,f,M,and_true,eq_comm]
    · intro e _ he
      simp [P,Ne.symm he]
    · simp
  rw [eq]
  exact posSemidef_sum _ fun e _ => mask (hm.submatrix f) (P e)

theorem tick_block (X : Op Payload) (s : Tag) :
    block (tick h₀ h₁ loc X) s = (fine q (record loc) s : ℂ) • X := by
  rcases s with ⟨y,h⟩
  by_cases he : h = record loc y
  · subst h
    change block (layer h₀ h₁ loc false (pin none X)) (Relay.tag loc false y) = _
    rw [weighted]
    ext i j
    cases y <;> simp [fine,predLabel,pin,weight]
  · ext i j
    have hn : (y,h) ≠ Relay.tag loc false y := fun e => he (congrArg Prod.snd e)
    rw [block,submatrix_apply]
    simp [tick,layer,hn,fine,he]

theorem initial_block (X : Op Payload) (s : Tag) :
    block (initial X) s = (fine 0 blank s : ℂ) • X := by
  ext i j
  rcases s with ⟨(g|e),h⟩
  · cases g <;> simp [block,initial,pin,fine,blank,weight,a,b,apply_ite Complex.ofReal,ite_mul]
  · simp [block,initial,pin,fine,weight]

theorem forget_density {F I : Type} [Fintype F] [Fintype I] {X : Op (F × I)}
    (hx : X.PosSemidef ∧ X.trace = 1) :
    (forget X).PosSemidef ∧ (forget X).trace = 1 := by
  refine ⟨posSemidef_sum _ fun f _ => hx.1.submatrix _, ?_⟩
  rw [forget,trace_sum,← hx.2]
  simp only [Matrix.trace,Fintype.sum_prod_type,diag_apply,submatrix_apply]

theorem state_trace {X : Op Payload} (ht : X.trace = 1) {Z : State}
    {p : ℝ} {h : Label → History}
    (hb : ∀ s, block Z s = (fine p h s : ℂ) • X) : Z.trace = 1 := by
  have eq : Z.trace = ∑ s, (block Z s).trace := by
    simp only [Matrix.trace,Fintype.sum_prod_type,diag_apply,block,submatrix_apply]
  simp only [eq,hb,trace_smul,ht,smul_eq_mul,mul_one,← Complex.ofReal_sum,total,Complex.ofReal_one]

end
end QBDMathlib.Ch17.Relay.Entropy

