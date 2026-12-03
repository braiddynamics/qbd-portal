module

public import QBD.Ch10.L10_8_4_MonoidalStructure

@[expose] public section

namespace QBD.Ch10.Ribbon

def braid (a b : Word) : Hom (a ++ b) (b ++ a) := ofDiagram (Boundary.cross true a b)

def inverseBraid (a b : Word) : Hom (b ++ a) (a ++ b) :=
  ofDiagram (Boundary.cross false b a)

theorem braid_inverse (a b : Word) :
    comp (braid a b) (inverseBraid a b) = id (a ++ b) ∧
    comp (inverseBraid a b) (braid a b) = id (b ++ a) :=
  ⟨Subtype.ext (deform_eq (Deforms.move (Move.exchangeRetrace true a b))),
    Subtype.ext (deform_eq (Deforms.move (Move.exchangeRetrace false b a)))⟩

theorem braid_natural (f : Hom a a') (g : Hom b b') :
    comp (tensor f g) (braid a' b') = comp (braid a b) (tensor g f) := by
  obtain ⟨x, hx, ex⟩ := f.property
  obtain ⟨y, hy, ey⟩ := g.property
  apply Subtype.ext
  change stackClass (besideClass f.val g.val) (Quotient.mk _ (.cross true a' b')) =
    stackClass (Quotient.mk _ (.cross true a b)) (besideClass g.val f.val)
  rw [← ex, ← ey]
  exact deform_eq (Deforms.move (Move.slideExchange hx hy))

theorem braid_hexagon_right (a b c : Word) :
    braid a (b ++ c) =
      comp (comp (comp (comp
        (straightIso (List.append_assoc a b c).symm)
        (tensor (braid a b) (id c))) (associator b a c))
        (tensor (id b) (braid a c))) (straightIso (List.append_assoc b c a).symm) := by
  apply Subtype.ext
  apply deform_eq
  refine .trans (.move (.sweepRight a b c (sweep_right_pairs a.length b.length c.length))) ?_
  apply Deforms.symm
  refine .trans (.move (.emptyAbove _)) (Deforms.stack ?_ (.refl _))
  exact .trans (.move (.emptyAbove _)) (.move (.emptyBelow _))

theorem braid_hexagon_left (a b c : Word) :
    braid (a ++ b) c =
      comp (comp (comp (comp (associator a b c)
        (tensor (id a) (braid b c))) (straightIso (List.append_assoc a c b).symm))
        (tensor (braid a c) (id b))) (associator c a b) := by
  apply Subtype.ext
  apply deform_eq
  refine .trans (.move (.sweepLeft a b c (sweep_left_pairs a.length b.length c.length))) ?_
  apply Deforms.symm
  refine .trans (.move (.emptyAbove _)) (Deforms.stack ?_ (.refl _))
  exact .trans (.move (.emptyAbove _)) (.move (.emptyBelow _))

/-- The three-block relation follows by sliding one exchange through another
and expanding each two-block sweep. -/
theorem braid_three_block (a b c : Word) :
    Quotient.mk diagramSetoid
      (.stack (.stack (.beside (.cross true a b) .straight)
        (.beside .straight (.cross true a c))) (.beside (.cross true b c) .straight)) =
    Quotient.mk diagramSetoid
      (.stack (.stack (.beside .straight (.cross true b c))
        (.beside (.cross true a c) .straight)) (.beside .straight (.cross true a b))) := by
  apply deform_eq
  exact .trans (.move (.shiftStack _ _ _)) <| .trans
    (.stack (.refl _) (.symm (.move (.sweepLeft b a c (sweep_left_pairs b.length a.length c.length))))) <|
    .trans (.move (.slideExchange (.cross true a b) (.straight c)))
      (.stack (.move (.sweepLeft a b c (sweep_left_pairs a.length b.length c.length))) (.refl _))

end QBD.Ch10.Ribbon
