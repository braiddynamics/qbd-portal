module

public import QBD.Ch10.L10_8_4_MonoidalStructure

@[expose] public section

namespace QBD.Ch10.Ribbon

def coev (a : Word) : Hom [] (a ++ dualWord a) := ofDiagram (cups_boundary a)
def ev (a : Word) : Hom (dualWord a ++ a) [] := ofDiagram (nested_cap_boundary a)

theorem snake_right (a : Word) :
    comp (comp (comp (comp (straightIso (List.nil_append a).symm)
      (tensor (coev a) (id a))) (associator a (dualWord a) a))
      (tensor (id a) (ev a))) (rightUnitor a) = id a := by
  apply Subtype.ext
  apply deform_eq
  exact .trans (.move (.emptyAbove _)) (.trans
    (Deforms.stack (.trans (.move (.emptyAbove _)) (.move (.emptyBelow _))) (.refl _))
    (.move (.planarSlide a (nested_snake_routing a.length))))

theorem snake_left (a : Word) :
    comp (comp (comp (comp (straightIso (List.append_nil (dualWord a)).symm)
      (tensor (id (dualWord a)) (coev a)))
      (straightIso (List.append_assoc (dualWord a) a (dualWord a)).symm))
      (tensor (ev a) (id (dualWord a)))) (leftUnitor (dualWord a)) =
      id (dualWord a) := by
  apply Subtype.ext
  apply deform_eq
  exact .trans (.move (.emptyAbove _)) (.trans
    (Deforms.stack (.trans (.move (.emptyAbove _)) (.move (.emptyBelow _))) (.refl _))
    (.move (.planarSlideDual a (nested_snake_routing a.length))))

end QBD.Ch10.Ribbon
