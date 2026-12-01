module

public import QBD.Ch10.L10_8_3_RibbonCategory

@[expose] public section

namespace QBD.Ch10.Ribbon

def tensor (f : Hom a b) (g : Hom c d) : Hom (a ++ c) (b ++ d) :=
  ⟨besideClass f.val g.val, by
    obtain ⟨u, hu, eu⟩ := f.property
    obtain ⟨v, hv, ev⟩ := g.property
    exact ⟨.beside u v, Boundary.beside hu hv, by rw [← eu, ← ev]; rfl⟩⟩

def straightIso (h : a = b) : Hom a b :=
  ofDiagram (f := .straight) (show Boundary .straight a b from by rw [← h]; exact .straight a)

def associator (a b c : Word) : Hom ((a ++ b) ++ c) (a ++ (b ++ c)) :=
  straightIso (List.append_assoc a b c)

def leftUnitor (a : Word) : Hom ([] ++ a) a := straightIso (List.nil_append a)
def rightUnitor (a : Word) : Hom (a ++ []) a := straightIso (List.append_nil a)

theorem tensor_id (a b : Word) : tensor (id a) (id b) = id (a ++ b) :=
  Subtype.ext (deform_eq (Deforms.move Move.straightStrips))

theorem tensor_interchange (f : Hom a b) (f' : Hom b c) (g : Hom d e) (g' : Hom e j) :
    tensor (comp f f') (comp g g') = comp (tensor f g) (tensor f' g') := by
  obtain ⟨x, _, ex⟩ := f.property
  obtain ⟨x', _, ex'⟩ := f'.property
  obtain ⟨y, _, ey⟩ := g.property
  obtain ⟨y', _, ey'⟩ := g'.property
  apply Subtype.ext
  change besideClass (stackClass f.val f'.val) (stackClass g.val g'.val) =
    stackClass (besideClass f.val g.val) (besideClass f'.val g'.val)
  rw [← ex, ← ex', ← ey, ← ey']
  exact deform_eq (Deforms.move (Move.alignSeams x x' y y'))

theorem associator_natural (f : Hom a a') (g : Hom b b') (h : Hom c c') :
    comp (tensor (tensor f g) h) (associator a' b' c') =
      comp (associator a b c) (tensor f (tensor g h)) := by
  obtain ⟨x, _, ex⟩ := f.property
  obtain ⟨y, _, ey⟩ := g.property
  obtain ⟨z, _, ez⟩ := h.property
  apply Subtype.ext
  change stackClass (besideClass (besideClass f.val g.val) h.val) (Quotient.mk _ .straight) =
    stackClass (Quotient.mk _ .straight) (besideClass f.val (besideClass g.val h.val))
  rw [← ex, ← ey, ← ez]
  apply deform_eq
  exact .trans (.move (.emptyAbove _)) <|
    .trans (.move (.regroupStrips x y z)) (.symm (.move (.emptyBelow _)))

theorem monoidal_pentagon (a b c d : Word) :
    comp (associator (a ++ b) c d) (associator a b (c ++ d)) =
    comp (comp (tensor (associator a b c) (id d)) (associator a (b ++ c) d))
      (tensor (id a) (associator b c d)) := by
  apply Subtype.ext
  apply deform_eq
  refine Deforms.trans (.move (.emptyAbove _)) (.symm ?_)
  exact .trans (.stack (.stack (.move .straightStrips) (.refl _))
    (.move .straightStrips)) (.trans (.move (.emptyAbove _)) (.move (.emptyAbove _)))

theorem monoidal_triangle (a b : Word) :
    comp (associator a [] b) (tensor (id a) (leftUnitor b)) =
      tensor (rightUnitor a) (id b) := by
  apply Subtype.ext
  exact deform_eq (Deforms.move (Move.emptyBelow _))

end QBD.Ch10.Ribbon
