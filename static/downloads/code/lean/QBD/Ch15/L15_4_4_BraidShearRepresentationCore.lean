module

public import QBD.Ch15.Defs

@[expose] public section

namespace QBD.Ch15

structure IntMat2 where
  a : Int
  b : Int
  c : Int
  d : Int
  deriving DecidableEq, Repr

namespace IntMat2

instance : Mul IntMat2 :=
  ⟨fun A B => ⟨A.a * B.a + A.b * B.c, A.a * B.b + A.b * B.d,
    A.c * B.a + A.d * B.c, A.c * B.b + A.d * B.d⟩⟩

instance : OfNat IntMat2 1 := ⟨⟨1, 0, 0, 1⟩⟩

def det (A : IntMat2) : Int := A.a * A.d - A.b * A.c
def trace (A : IntMat2) : Int := A.a + A.d

theorem det_mul (A B : IntMat2) : (A * B).det = A.det * B.det := by
  change (A.a * B.a + A.b * B.c) * (A.c * B.b + A.d * B.d) -
    (A.a * B.b + A.b * B.d) * (A.c * B.a + A.d * B.c) =
      (A.a * A.d - A.b * A.c) * (B.a * B.d - B.b * B.c)
  grind

end IntMat2

def s1 : IntMat2 := ⟨1, 1, 0, 1⟩
def s1Inv : IntMat2 := ⟨1, -1, 0, 1⟩
def s2 : IntMat2 := ⟨1, 0, -1, 1⟩
def s2Inv : IntMat2 := ⟨1, 0, 1, 1⟩
def s3 : IntMat2 := s1
def s3Inv : IntMat2 := s1Inv

def invLetter (x : Fin 6) : Fin 6 := if x.val % 2 = 0 then x + 1 else x - 1

def shear (x : Fin 6) : IntMat2 :=
  if x = 0 then s1 else if x = 1 then s1Inv else if x = 2 then s2
  else if x = 3 then s2Inv else if x = 4 then s3 else s3Inv

theorem shear_det : ∀ x, (shear x).det = 1 := by decide
theorem shear_inverse : ∀ x, shear x * shear (invLetter x) = 1 ∧
    shear (invLetter x) * shear x = 1 := by decide

theorem shear_artin :
    s1 * s2 * s1 = ⟨0, 1, -1, 0⟩ ∧ s2 * s1 * s2 = ⟨0, 1, -1, 0⟩ ∧
    s1 * s3 = s3 * s1 ∧ s2 * s3 * s2 = s3 * s2 * s3 := by decide

theorem shear_word_det (xs : List (Fin 6)) : (listProd (xs.map shear)).det = 1 := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    simp only [List.map_cons, listProd, IntMat2.det_mul, shear_det, ih, Int.mul_one]

def Allowed (x y : Fin 6) : Prop := y ≠ invLetter x

theorem allowed_count : ∀ x : Fin 6,
    ((List.finRange 6).filter (fun y => y != invLetter x)).length = 5 := by decide

theorem allowed_loop : ∀ x, Allowed x x := by unfold Allowed; decide

theorem allowed_two_steps : ∀ x y, ∃ z, Allowed x z ∧ Allowed z y := by unfold Allowed; decide

end QBD.Ch15
