module

public import QBDMathlib.Ch16.T16_8_2_SectorwiseComplementaryRecovery
public import QBDMathlib.Ch17.L17_6_9_ClosedPullback
public import QBDMathlib.Ch17.L17_6_5_EnabledMinimum
public import QBDMathlib.Ch17.L17_6_6_RecordCost

@[expose] public section
namespace QBDMathlib.Ch17.Relay
open Matrix Marked QBDMathlib.Ch16.Cut
open scoped Kronecker
noncomputable section

abbrev Bit := Fin 2
abbrev Pair := Bit × Bit
abbrev Anchors := Pair × Pair
abbrev Payload := Anchors × Bit
abbrev Tag := Label × History
abbrev O (b : Bool) := Fin (if b then 2 else 1)
instance (b : Bool) : Nonempty (O b) := by cases b <;> exact ⟨0⟩
instance : Subsingleton (O false) := inferInstanceAs (Subsingleton (Fin 1))
instance : Subsingleton (O (!true)) := inferInstanceAs (Subsingleton (Fin 1))
def pad (b : Bool) (i : O b) : Bit := ⟨i.val, by cases b <;> exact Nat.lt_of_lt_of_le i.isLt (by decide)⟩
def splitBit : (b : Bool) → Bit ≃ O b × O (!b)
  | true => ⟨fun i => (i,0), Prod.fst, fun _ => rfl, fun ⟨_,j⟩ => by
      have : j = 0 := Subsingleton.elim _ _
      subst j; rfl⟩
  | false => ⟨fun i => (0,i), Prod.snd, fun _ => rfl, fun ⟨j,_⟩ => by
      have : j = 0 := Subsingleton.elim _ _
      subst j; rfl⟩

/-- XY|ZW or ZY|XW, oriented towards Y. -/
def order (b : Bool) : Anchors ≃ Anchors :=
  if b then ⟨fun d => ((d.2.1,d.1.2),d.1.1,d.2.2),
    fun d => ((d.2.1,d.1.2),d.1.1,d.2.2), fun _ => rfl, fun _ => rfl⟩ else Equiv.refl _

abbrev Y (b : Bool) := Tag × Pair × Bit × Bit × Bit × Bit × O (!b)
instance (b : Bool) : DecidableEq (Y b) := Classical.typeDecidableEq _
abbrev W (b : Bool) := Tag × Pair × Bit × Bit × O b
abbrev Boundary := Y false × W false
abbrev KL (b c : Bool) := Bit × O c × O b
abbrev DL (c : Bool) := Pair × O c
def num (c : Bool) := Fintype.card (DL c)
def rankBell (b c : Bool) := Fintype.card (KL b c)
def dl (c : Bool) : Fin (num c) ≃ DL c := (Fintype.equivFin _).symm
def kl (b c : Bool) : Fin (rankBell b c) ≃ KL b c := (Fintype.equivFin _).symm
def scale (n : ℕ) : ℂ := Real.sqrt ((n : ℝ)⁻¹)

def yPort (b c : Bool) (s : Tag) (d : DL c) (k : KL b c) (i : O (!b)) : Y b :=
  (s,d.1,k.1,pad c k.2.1,pad c d.2,(splitBit b).symm (k.2.2,i),i)
def wPort (b c : Bool) (s : Tag) (d : DL (!c)) (k : KL b c) : W b :=
  (s,d.1,k.1,if c then pad c k.2.1 else pad (!c) d.2,k.2.2)

def ket {A : Type} [DecidableEq A] (x y : A) : ℂ := if x = y then 1 else 0

def left (b : Bool) (s : Tag) (c : Bool) :
    Matrix (Y b) (Fin (num c) × Fin (rankBell b c)) ℂ :=
  fun y x => ∑ i : O (!b), scale (Fintype.card (O (!b))) *
    ket y (yPort b c s (dl c x.1) (kl b c x.2) i)

def right (b : Bool) (s : Tag) (c : Bool) :
    Matrix (W b) (Fin (num (!c)) × Fin (rankBell b c)) ℂ :=
  fun w x => ket w (wPort b c s (dl (!c) x.1) (kl b c x.2))

def crossing (r : Region) := decide (k r = 1)
def onY : Region → Bool
  | .XY | .YZ => true
  | _ => false
def holds (r : Region) (g : Label) := decide (onY r = closed g)
end
end QBDMathlib.Ch17.Relay
