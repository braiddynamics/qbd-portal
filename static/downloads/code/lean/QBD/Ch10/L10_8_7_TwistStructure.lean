module

public import QBD.Ch10.L10_8_5_BraidingStructure
public import QBD.Ch10.L10_8_6_DualityStructure

@[expose] public section

namespace QBD.Ch10.Ribbon

def twist (a : Word) : Hom a a := ofDiagram (Boundary.rotate true a)
def inverseTwist (a : Word) : Hom a a := ofDiagram (Boundary.rotate false a)

def dualEndomorphism (f : Hom a a) : Hom (dualWord a) (dualWord a) :=
  comp (comp (comp (comp (comp (straightIso (List.append_nil (dualWord a)).symm)
    (tensor (id (dualWord a)) (coev a))) (tensor (id (dualWord a)) (tensor f (id (dualWord a)))))
    (straightIso (List.append_assoc (dualWord a) a (dualWord a)).symm))
    (tensor (ev a) (id (dualWord a)))) (leftUnitor (dualWord a))

theorem twist_inverse (a : Word) :
    comp (twist a) (inverseTwist a) = id a ∧ comp (inverseTwist a) (twist a) = id a :=
  ⟨Subtype.ext (deform_eq (Deforms.move (Move.rotationRetrace true a))),
    Subtype.ext (deform_eq (Deforms.move (Move.rotationRetrace false a)))⟩

theorem twist_natural (f : Hom a b) : comp (twist a) f = comp f (twist b) := by
  obtain ⟨x, hx, ex⟩ := f.property
  apply Subtype.ext
  change stackClass (Quotient.mk _ (.rotate true a)) f.val =
    stackClass f.val (Quotient.mk _ (.rotate true b))
  rw [← ex]
  exact deform_eq (Deforms.move (Move.slideRotation hx))

theorem twist_unit : twist [] = id [] :=
  Subtype.ext (deform_eq (Deforms.move Move.emptyRotation))

theorem twist_balancing (a b : Word) :
    twist (a ++ b) = comp (comp (tensor (twist a) (twist b)) (braid a b)) (braid b a) := by
  apply Subtype.ext
  exact deform_eq (.trans (.move (.splitRotation a b)) (.symm (.move (.shiftStack _ _ _))))

theorem twist_dual (a : Word) : twist (dualWord a) = dualEndomorphism (twist a) := by
  apply Subtype.ext
  apply deform_eq
  exact .symm <| .trans (.move (.emptyAbove _)) <| .trans
    (.stack (.trans (.move (.emptyAbove _)) (.stack (.move (.emptyBelow _)) (.refl _))) (.refl _))
    (.move (.turnRotation a))

theorem twist_nontrivial : twist [true] ≠ id [true] := by
  intro h
  have charge := congrArg (fun f : Hom [true] [true] => classFramingCharge f.val) h
  exact (by decide : (1 : Int) ≠ 0) charge

theorem braid_not_inverse : braid [true] [true] ≠ inverseBraid [true] [true] := by
  intro h
  have charge := congrArg (fun f : Hom [true, true] [true, true] => classFramingCharge f.val) h
  exact (by decide : (1 : Int) ≠ -1) charge

end QBD.Ch10.Ribbon
