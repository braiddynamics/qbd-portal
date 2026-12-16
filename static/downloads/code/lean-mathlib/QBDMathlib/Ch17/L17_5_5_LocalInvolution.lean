module

public import QBDMathlib.Ch17.L17_5_4_ComputationalRanks

@[expose] public section

namespace QBDMathlib.Ch17.Offset
open Matrix QBDMathlib.Ch16 QBDMathlib.Ch16.Cut
open scoped ComplexOrder
noncomputable section

def invol (x : Half) : Half := ((!x.1.1,x.2.2),(!x.2.1,x.1.2))

theorem involSquare : Function.Involutive invol := by
  intro x
  simp [invol]

theorem localInvolution (d s : Bool) (x : Half) (l : Slots true s) :
    mode d true s (invol x) l = sign s * mode d true s x l := by
  have e (t : Bit) (k : Leg) : δ (invol x) (pt t k) = δ x (pt (!t) k.swap) := by
    have h : invol x = pt t k ↔ x = pt (!t) k.swap :=
      involSquare.eq_iff
    simp only [δ, h]
  cases s <;> simp [mode, e, sign, add_comm]
  ring

open scoped Classical in
theorem conjGram (d s t : Bool) (i : Slots true s) (j : Slots true t) :
    ((mode d true s)ᴴ * mode d true t) i j =
      if s = t ∧ (i : Leg) = (j : Leg) then 1 else 0 := by
  simp only [Matrix.mul_apply, conjTranspose_apply]
  simp only [mode]
  rw [dotPair]
  have h (a b : Leg) : flipLeg d a = flipLeg d b ↔ a = b := by
    cases d <;> simp [flipLeg]
  have e (u v : Bit) (a b : Leg) : pt u a = pt v b ↔ u = v ∧ a = b := by
    simp [pt, Prod.ext_iff, and_assoc, and_left_comm]
  cases s <;> cases t <;> by_cases he : (i : Leg) = (j : Leg) <;>
    simp [δ, e, sign, he, mul_add, rr] <;> first | ring1 | grind

end
end QBDMathlib.Ch17.Offset

