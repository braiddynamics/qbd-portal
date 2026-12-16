module

public import QBDMathlib.Ch16.T16_7_2_RecordedSectorEntropy
public import QBDMathlib.Ch16.T16_8_2_SectorwiseComplementaryRecovery

@[expose] public section

namespace QBDMathlib.Ch17.Offset
open Matrix QBDMathlib.Ch16 QBDMathlib.Ch16.Cut
open scoped ComplexOrder
noncomputable section

abbrev Bit := Bool
abbrev Leg := Bit × Bit
abbrev Raw := Bit × Bit
abbrev Half := Raw × Raw
abbrev Quad := Half × Half
abbrev Site := Bit × Raw
abbrev Side := Site × Site
abbrev World := Side × Side

def turn {α : Type} (x : (α × α) × (α × α)) :=
  ((x.2.1,x.1.2),(x.1.1,x.2.2))

def order {α : Type} (b : Bool) : ((α × α) × (α × α)) ≃ ((α × α) × (α × α)) :=
  if b then ⟨turn, turn, fun _ => rfl, fun _ => rfl⟩ else Equiv.refl _

def r : ℂ := Real.sqrt (1/2)
def sign (s : Bit) : ℂ := if s then -1 else 1
def basis (b : Bool) : Op Bit := if b then
  fun i j => if i then sign j * r else r else 1

def δ {α : Type} [DecidableEq α] (x y : α) : ℂ := if x = y then 1 else 0

/-- Ordered as XY | ZW. The leg equations are internal for zero and crossing for one. -/
def raw : Matrix Quad Bit ℂ := fun ⟨⟨⟨x,a⟩,⟨y,b⟩⟩,⟨⟨z,c⟩,⟨w,d⟩⟩⟩ s =>
  if y = (x ^^ s) ∧ z = y ∧ w = x ∧
    (if s then a = c ∧ b = d else a = b ∧ c = d) then r / 2 else 0

def Slots : Bool → Bit → Type
  | false, false => Bit
  | false, true => Bit × Leg
  | true, _ => Leg

instance slotsFin (b s : Bool) : Fintype (Slots b s) := by
  cases b <;> cases s <;> simp [Slots] <;> infer_instance

instance slotsEq (b s : Bool) : DecidableEq (Slots b s) := by
  cases b <;> cases s <;> simp [Slots] <;> infer_instance

def pt (t : Bit) (l : Leg) : Half := ((t,l.1),(t,l.2))
def flipLeg (d : Bool) (l : Leg) := if d then l.swap else l

/-- d=true denotes the second side. Across ZY | XW the leg order reverses. -/
def mode (d : Bool) : (b s : Bool) → Matrix Half (Slots b s) ℂ
  | false, false => fun x t => r * (δ x (pt t (false,false)) + δ x (pt t (true,true)))
  | false, true => fun x k => δ x ((k.1 ^^ d,k.2.1),(!(k.1 ^^ d),k.2.2))
  | true, s => fun x l => r * (δ x (pt false (flipLeg d l)) +
      sign s * δ x (pt true (flipLeg d l).swap))

theorem rr : r * r = 1 / 2 := by
  rw [r, ← Complex.ofReal_mul, Real.mul_self_sqrt (by norm_num)]
  norm_num

@[simp] theorem star_r : star r = r := by simp [r]

theorem unitBasis (b : Bool) : (basis b)ᴴ * basis b = 1 := by
  cases b
  · simp [basis]
  ext i j
  simp only [Matrix.mul_apply, conjTranspose_apply]
  cases i <;> cases j <;>
    simp [basis, sign, rr]
  simp only [starRingEnd_apply, star_r, rr]
  ring

theorem basisStar (b : Bool) : (basis b)ᴴ = basis b := by
  ext i j
  rw [conjTranspose_apply]
  cases b <;> cases i <;> cases j <;> simp [basis, sign]

theorem basisMul (b f : Bool) : basis f * basis b = basis (b ^^ f) := by
  cases f
  · simp [basis]
  cases b
  · change basis true * 1 = basis true
    simp
  have h := unitBasis true
  rw [basisStar] at h
  exact h

end
end QBDMathlib.Ch17.Offset

