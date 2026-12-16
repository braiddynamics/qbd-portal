module

public import QBDMathlib.Ch17.L17_7_4_JointEncoder

@[expose] public section
namespace QBDMathlib.Ch17.Relay
open Matrix Marked QBDMathlib.Ch16.Cut
open scoped Kronecker
noncomputable section

abbrev State := Op (Tag × Payload)
def block (X : State) (s : Tag) := X.submatrix (Prod.mk s) (Prod.mk s)
def fq (X : Op Payload) : Op Bit := fun u v => ∑ d, X (d,u) (d,v)
def pack (b : Bool) (X : State) := X.submatrix (logical b).symm (logical b).symm

def yData (b c : Bool) (X : Op Payload) : Op (DL c) :=
  fun i j => ∑ k, X ((parts b c).symm (i,k)) ((parts b c).symm (j,k))
def wData (b c : Bool) (X : Op Payload) : Op (DL (!c)) :=
  fun i j => ∑ k, X ((parts b c).symm (k,i)) ((parts b c).symm (k,j))

theorem y_slice (b : Bool) (X : State) (s : Tag) (i j : L (code b) s) :
    marginal (code b) (pack b X) s i j =
      yData b (closed s.1) (block X s) (dl _ i) (dl _ j) := by
  rw [marginal, Matrix.sum_apply, yData, ← Equiv.sum_comp (dl (!closed s.1))]
  rfl

theorem w_slice (b : Bool) (X : State) (s : Tag) (i j : R (code b) s) :
    marginal (exchange (code b)) (flipOp (code b) (pack b X)) s i j =
      wData b (closed s.1) (block X s) (dl _ i) (dl _ j) := by
  rw [marginal, Matrix.sum_apply, wData, ← Equiv.sum_comp (dl (closed s.1))]
  rfl

def extract (c : Bool) (M : Op (DL c)) (N : Op (DL (!c))) : Op Bit :=
  fun u v => if c then ∑ a, M (a,(splitBit c u).1) (a,(splitBit c v).1)
    else ∑ a, N (a,(splitBit c u).2) (a,(splitBit c v).2)

theorem trace_anchors (b c : Bool) (X : Op Payload) :
    extract c (yData b c X) (wData b c X) = fq X := by
  ext u v
  rw [fq, ← Equiv.sum_comp (order b).symm, Fintype.sum_prod_type]
  cases c <;> simp [extract,yData,wData,parts,splitBit,Fintype.sum_prod_type,O]
  ac_rfl

def unpack (c : Bool) (X : Op (Fin (num c))) :=
  X.submatrix (dl c).symm (dl c).symm

variable {F : Type} [Fintype F] [DecidableEq F]

def packRef (b : Bool) (ρ : Op (F × Tag × Payload)) :=
  ρ.submatrix (Prod.map id (logical b).symm) (Prod.map id (logical b).symm)

def read (b : Bool) (p : Data (code b)) (q : Data (exchange (code b)))
    (ρ : Op (F × Tag × Payload)) (s : Tag) (f g : F) :=
  let X := packRef b ρ
  extract (closed s.1)
    (unpack (closed s.1) ((liftRef (decode (code b) p s) (sideA (code b) X)).submatrix
      (Prod.mk f) (Prod.mk g)))
    (unpack (!closed s.1) ((liftRef (decode (exchange (code b)) q s) (sideB (code b) X)).submatrix
      (Prod.mk f) (Prod.mk g)))

theorem recovery (b : Bool) (p : Data (code b)) (q : Data (exchange (code b)))
    (ρ : Op (F × Tag × Payload)) (s : Tag) (f g : F) :
    read b p q ρ s f g = fq (block (ρ.submatrix (Prod.mk f) (Prod.mk g)) s) := by
  have h := sectorwiseComplementaryRecovery (code b) p q (packRef b ρ) s f g
  let X := ρ.submatrix (Prod.mk f) (Prod.mk g)
  have he : (packRef b ρ).submatrix (Prod.mk f) (Prod.mk g) = pack b X := rfl
  rw [he] at h
  unfold read
  dsimp only
  erw [(Prod.mk.inj h).1,(Prod.mk.inj h).2,← trace_anchors b (closed s.1)]
  congr 1
  · ext i j
    erw [unpack,submatrix_apply,y_slice,Equiv.apply_symm_apply,Equiv.apply_symm_apply]
  · ext i j
    erw [unpack,submatrix_apply,w_slice,Equiv.apply_symm_apply,Equiv.apply_symm_apply]

theorem dimensions (b c : Bool) : num c = (if c then 8 else 4) ∧
    rankBell b c = 2 ^ (b.toNat + 1 + c.toNat) := by
  cases b <;> cases c <;> norm_num [num,rankBell,DL,KL,O,Pair,Bit]

theorem sector_count : Fintype.card Tag = 84 ∧ Fintype.card Payload = 32 := by
  norm_num [Tag,Label,History,Input,Slot,Payload,Anchors,Pair,Bit,Fintype.card_option]
end
end QBDMathlib.Ch17.Relay
