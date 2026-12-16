module

public import QBDMathlib.Ch17.L17_7_7_HolderRecovery

@[expose] public section
namespace QBDMathlib.Ch17.Relay
open Matrix Marked QBDMathlib.Ch16.Cut
open scoped Kronecker
noncomputable section

def predLabel : Label → Input
  | .inl _ => none
  | .inr e => some e

def history (second : Bool) (y : Label) : History :=
  if second then secondHistory y else firstHistory (match y with
    | .inl g => g
    | .inr _ => none)

def tag (loc : Holder) (second : Bool) (y : Label) :=
  visible loc y (history second y)

def env (loc : Holder) (second : Bool) (y : Label) : History :=
  match loc with
  | .environment => history second y
  | .retained => (0,none)

theorem predecessor (q : ℝ) (g : Input) (y : Label) (h : weight q g y ≠ 0) :
    predLabel y = g := by
  cases g <;> cases y <;> simp_all [weight,predLabel]

variable {q : ℝ} (h₀ : 0 ≤ q) (h₁ : q ≤ 1) (loc : Holder)
abbrev Source := Input × Payload
abbrev Target := Label × Payload × Input × Label

def path (y : Label) (p : Payload) : Target := (y,p,predLabel y,y)
def U := assembled (Marked.lift h₀ h₁ Payload loc).branches

theorem row (y : Label) (p : Payload) (x : Source) :
    U h₀ h₁ loc (path y p) x =
      if (predLabel y,p) = x then (Real.sqrt (weight q (predLabel y) y) : ℂ) else 0 := by
  rcases x with ⟨g,i⟩
  unfold U assembled Marked.lift tableEvents
  rw [spectator_entry]
  by_cases h : predLabel y = g
  · subst g; simp [path,kernel]
  · simp [path,h]

def layer (second : Bool) (X : Op Source) : State :=
  let M := U h₀ h₁ loc * X * (U h₀ h₁ loc)ᴴ
  fun i j => if i.1 = tag loc second i.1.1 ∧ j.1 = tag loc second j.1.1 ∧
      env loc second i.1.1 = env loc second j.1.1 then
    M (path i.1.1 i.2) (path j.1.1 j.2) else 0

theorem weighted (second : Bool) (X : Op Source) (y : Label) :
    block (layer h₀ h₁ loc second X) (tag loc second y) =
      (weight q (predLabel y) y : ℂ) • X.submatrix (Prod.mk (predLabel y)) (Prod.mk (predLabel y)) := by
  ext i j
  have ht : (tag loc second y).1 = y := rfl
  rw [block,submatrix_apply]
  simp only [submatrix_apply,layer,ht, true_and, ite_true,
    Matrix.mul_apply,conjTranspose_apply,row,ite_mul,mul_ite,zero_mul,mul_zero,
    Finset.sum_ite_eq,Finset.mem_univ,apply_ite star,star_zero,Matrix.smul_apply,smul_eq_mul]
  have hn : 0 ≤ weight q (predLabel y) y := (kernel h₀ h₁).nonneg _ _
  rw [← starRingEnd_apply, Complex.conj_ofReal, mul_right_comm, ← Complex.ofReal_mul,
    Real.mul_self_sqrt hn]

theorem protected_block (second : Bool) (X : Op Source) (y : Label) :
    fq (block (layer h₀ h₁ loc second X) (tag loc second y)) =
      (weight q (predLabel y) y : ℂ) •
        fq (X.submatrix (Prod.mk (predLabel y)) (Prod.mk (predLabel y))) := by
  rw [weighted]
  ext i j
  simp [fq,Finset.mul_sum]
end
end QBDMathlib.Ch17.Relay
