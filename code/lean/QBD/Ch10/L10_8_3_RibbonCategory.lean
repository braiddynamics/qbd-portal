module

public import Std

@[expose] public section

namespace QBD.Ch10.Ribbon

abbrev Word := List Bool

def dualWord (a : Word) : Word := a.reverse.map (! ·)

theorem dual_append (a b : Word) : dualWord (a ++ b) = dualWord b ++ dualWord a := by
  simp [dualWord, List.reverse_append]

def netCharge : Word → Int
  | [] => 0
  | b :: a => (if b then 1 else -1) + netCharge a

theorem netCharge_append (a b : Word) : netCharge (a ++ b) = netCharge a + netCharge b := by
  induction a with
  | nil => simp [netCharge]
  | cons x a ih => simp [netCharge, ih, Int.add_assoc]

theorem netCharge_dual (a : Word) : netCharge (dualWord a) = -netCharge a := by
  induction a with
  | nil => rfl
  | cons b a ih =>
    change netCharge (dualWord ([b] ++ a)) = _
    rw [dual_append, netCharge_append, ih]
    cases b <;> simp [dualWord, netCharge] <;> omega

/-- Collared diagram syntax. The two Boolean directions on a crossing or rotation
choose the positive motion and its retracing. -/
inductive Diagram
  | straight
  | stack (lower upper : Diagram)
  | beside (left right : Diagram)
  | cross (over : Bool) (a b : Word)
  | cup (direction : Bool)
  | cap (direction : Bool)
  | rotate (positive : Bool) (a : Word)

inductive Boundary : Diagram → Word → Word → Prop
  | straight (a : Word) : Boundary .straight a a
  | stack : Boundary f a b → Boundary g b c → Boundary (.stack f g) a c
  | beside : Boundary f a b → Boundary g c d → Boundary (.beside f g) (a ++ c) (b ++ d)
  | cross (over : Bool) (a b : Word) : Boundary (.cross over a b) (a ++ b) (b ++ a)
  | cup (a : Bool) : Boundary (.cup a) [] [a, !a]
  | cap (a : Bool) : Boundary (.cap a) [!a, a] []
  | rotate (positive : Bool) (a : Word) : Boundary (.rotate positive a) a a

theorem Boundary.netCharge_eq (h : Boundary f a b) : netCharge a = netCharge b := by
  induction h with
  | straight | rotate => rfl
  | stack _ _ hf hg => exact hf.trans hg
  | beside _ _ hf hg => simp [netCharge_append, hf, hg]
  | cross => simp [netCharge_append, Int.add_comm]
  | cup b | cap b => cases b <;> decide

def framingCharge : Diagram → Int
  | .straight | .cup _ | .cap _ => 0
  | .stack f g | .beside f g => framingCharge f + framingCharge g
  | .cross over a b =>
    if over then netCharge a * netCharge b else -(netCharge a * netCharge b)
  | .rotate positive a =>
    if positive then netCharge a * netCharge a else -(netCharge a * netCharge a)

def cups : Word → Diagram
  | [] => .straight
  | a :: as => .stack (.cup a) (.beside .straight (.beside (cups as) .straight))

def caps : Word → Diagram
  | [] => .straight
  | a :: as => .stack (.beside .straight (.beside (caps as) .straight)) (.cap a)

theorem cups_boundary (a : Word) : Boundary (cups a) [] (a ++ dualWord a) := by
  induction a with
  | nil => exact Boundary.straight []
  | cons x a ih =>
    have h := Boundary.beside (Boundary.straight [x])
      (Boundary.beside ih (Boundary.straight [!x]))
    apply Boundary.stack (Boundary.cup x)
    simpa [dualWord, List.reverse_cons, List.append_assoc] using h

theorem caps_boundary (a : Word) : Boundary (caps a) (a.map (! ·) ++ a.reverse) [] := by
  induction a with
  | nil => exact Boundary.straight []
  | cons x a ih =>
    have h := Boundary.beside (Boundary.straight [!x])
      (Boundary.beside ih (Boundary.straight [x]))
    have h' : Boundary (.beside .straight (.beside (caps a) .straight))
        ((x :: a).map (! ·) ++ (x :: a).reverse) [!x, x] := by
      simpa [List.reverse_cons, List.append_assoc] using h
    exact Boundary.stack h' (Boundary.cap x)

/-- The cap nests in the reverse order of the original word. -/
def nestedCap (a : Word) : Diagram := caps a.reverse

theorem nested_cap_boundary (a : Word) : Boundary (nestedCap a) (dualWord a ++ a) [] := by
  simpa [nestedCap, dualWord] using caps_boundary a.reverse
/-- For the nested untwisted arcs the middle end paired with ribbon j
is the j-th end from the opposite side of the middle block. -/
def nestedPartner (n j : Nat) : Nat := 2 * n - 1 - j

structure SnakeRouting (n : Nat) : Prop where
  middle : ∀ j, j < n → n ≤ nestedPartner n j ∧ nestedPartner n j < 2 * n
  returnToSameEnd : ∀ j, j < n → nestedPartner n (nestedPartner n j) = j
  usesEveryBend : ∀ k, n ≤ k → k < 2 * n → ∃ j, j < n ∧ nestedPartner n j = k

theorem nested_snake_routing (n : Nat) : SnakeRouting n := by
  refine ⟨?_, ?_, ?_⟩ <;> unfold nestedPartner
  · intro j hj
    omega
  · intro j hj
    omega
  · intro k hk₁ hk₂
    exact ⟨2 * n - 1 - k, by omega, by omega⟩

/-- The crossing schedule records exactly the pairs of strands that exchange,
using global positions within their two blocks. -/
def SweepPairs (m n : Nat) (i j : Nat) : Prop := i < m ∧ j < n

theorem sweep_right_pairs (m n k i j : Nat) :
    SweepPairs m (n + k) i j ↔
      SweepPairs m n i j ∨ (n ≤ j ∧ SweepPairs m k i (j - n)) := by
  unfold SweepPairs
  omega

theorem sweep_left_pairs (m n k i j : Nat) :
    SweepPairs (m + n) k i j ↔
      SweepPairs m k i j ∨ (m ≤ i ∧ SweepPairs n k (i - m) j) := by
  unfold SweepPairs
  omega
/-- Generating diagram moves for the presented collared framed tangle category.
Straight boxes stand for empty schedules on their prescribed ordered boundary.
The sweep moves reslice exchanges of disjoint blocks and preserve crossing signs. -/
inductive Move : Diagram → Diagram → Prop
  | emptyBelow (f) : Move (.stack .straight f) f
  | emptyAbove (f) : Move (.stack f .straight) f
  | shiftStack (f g h) : Move (.stack (.stack f g) h) (.stack f (.stack g h))
  | straightStrips : Move (.beside .straight .straight) .straight
  | alignSeams (f f' g g') :
      Move (.beside (.stack f f') (.stack g g')) (.stack (.beside f g) (.beside f' g'))
  | regroupStrips (f g h) : Move (.beside (.beside f g) h) (.beside f (.beside g h))
  | exchangeRetrace (over a b) :
      Move (.stack (.cross over a b) (.cross (!over) b a)) .straight
  | slideExchange {f g a a' b b'} (hf : Boundary f a a') (hg : Boundary g b b') :
      Move (.stack (.beside f g) (.cross true a' b'))
        (.stack (.cross true a b) (.beside g f))
  | sweepRight (a b c : Word)
      (schedule : ∀ i j, SweepPairs a.length (b.length + c.length) i j ↔
        SweepPairs a.length b.length i j ∨ (b.length ≤ j ∧ SweepPairs a.length c.length i (j - b.length))) :
      Move (.cross true a (b ++ c))
        (.stack (.beside (.cross true a b) .straight) (.beside .straight (.cross true a c)))
  | sweepLeft (a b c : Word)
      (schedule : ∀ i j, SweepPairs (a.length + b.length) c.length i j ↔
        SweepPairs a.length c.length i j ∨ (a.length ≤ i ∧ SweepPairs b.length c.length (i - a.length) j)) :
      Move (.cross true (a ++ b) c)
        (.stack (.beside .straight (.cross true b c)) (.beside (.cross true a c) .straight))
  | planarSlide (a : Word) (routing : SnakeRouting a.length) :
      Move (.stack (.beside (cups a) .straight) (.beside .straight (nestedCap a))) .straight
  | planarSlideDual (a : Word) (routing : SnakeRouting a.length) :
      Move (.stack (.beside .straight (cups a)) (.beside (nestedCap a) .straight)) .straight
  | rotationRetrace (positive a) :
      Move (.stack (.rotate positive a) (.rotate (!positive) a)) .straight
  | emptyRotation : Move (.rotate true []) .straight
  | slideRotation {f a b} (hf : Boundary f a b) :
      Move (.stack (.rotate true a) f) (.stack f (.rotate true b))
  | splitRotation (a b) :
      Move (.rotate true (a ++ b))
        (.stack (.beside (.rotate true a) (.rotate true b))
          (.stack (.cross true a b) (.cross true b a)))
  | turnRotation (a) :
      Move (.stack (.stack (.beside .straight (cups a)) (.beside .straight (.beside (.rotate true a) .straight)))
        (.beside (nestedCap a) .straight)) (.rotate true (dualWord a))

private theorem framingCharge_cups (a : Word) : framingCharge (cups a) = 0 := by
  induction a with
  | nil => rfl
  | cons b a ih => simp [cups, framingCharge, ih]

private theorem framingCharge_caps (a : Word) : framingCharge (caps a) = 0 := by
  induction a with
  | nil => rfl
  | cons b a ih => simp [caps, framingCharge, ih]

theorem framingCharge_move (h : Move f g) : framingCharge f = framingCharge g := by
  cases h with
  | emptyBelow | emptyAbove | straightStrips | emptyRotation =>
    simp [framingCharge, netCharge]
  | shiftStack | alignSeams | regroupStrips =>
    simp [framingCharge, Int.add_assoc, Int.add_left_comm]
  | exchangeRetrace over a b =>
    cases over <;> simp [framingCharge, Int.mul_comm] <;> omega
  | slideExchange hf hg =>
    simp [framingCharge, hf.netCharge_eq, hg.netCharge_eq, Int.add_assoc, Int.add_comm]
  | sweepRight => simp [framingCharge, netCharge_append, Int.mul_add]
  | sweepLeft => simp [framingCharge, netCharge_append, Int.add_mul, Int.add_comm]
  | planarSlide | planarSlideDual =>
    simp [framingCharge, framingCharge_cups, nestedCap, framingCharge_caps]
  | rotationRetrace positive a => cases positive <;> simp [framingCharge] <;> omega
  | slideRotation hf => simp [framingCharge, hf.netCharge_eq, Int.add_comm]
  | splitRotation => simp [framingCharge, netCharge_append]; grind
  | turnRotation =>
    simp [framingCharge, framingCharge_cups, nestedCap, framingCharge_caps, netCharge_dual]
    grind

/-- Close elementary moves under placement in a larger diagram and under reversal
and concatenation of deformation sequences. -/
inductive Deforms : Diagram → Diagram → Prop
  | move : Move f g → Deforms f g
  | refl (f) : Deforms f f
  | symm : Deforms f g → Deforms g f
  | trans : Deforms f g → Deforms g h → Deforms f h
  | stack : Deforms f f' → Deforms g g' → Deforms (.stack f g) (.stack f' g')
  | beside : Deforms f f' → Deforms g g' → Deforms (.beside f g) (.beside f' g')

theorem framingCharge_deforms (h : Deforms f g) : framingCharge f = framingCharge g := by
  induction h with
  | move h => exact framingCharge_move h
  | refl => rfl
  | symm _ ih => exact ih.symm
  | trans _ _ hf hg => exact hf.trans hg
  | stack _ _ hf hg | beside _ _ hf hg => simp [framingCharge, hf, hg]

def diagramSetoid : Setoid Diagram :=
  ⟨Deforms, Deforms.refl, Deforms.symm, Deforms.trans⟩

abbrev DiagramClass := Quotient diagramSetoid

def classFramingCharge : DiagramClass → Int :=
  Quotient.lift framingCharge (fun _ _ h => framingCharge_deforms h)

theorem deform_eq {f g : Diagram} (h : Deforms f g) :
    (Quotient.mk diagramSetoid f : DiagramClass) = Quotient.mk diagramSetoid g :=
  @Quotient.sound Diagram diagramSetoid f g h

/-- An arrow is a class admitting a representative with the prescribed collars. -/
def Hom (a b : Word) := {q : DiagramClass // ∃ f, Boundary f a b ∧ Quotient.mk _ f = q}

def ofDiagram (hf : Boundary f a b) : Hom a b :=
  ⟨Quotient.mk _ f, f, hf, rfl⟩

def id (a : Word) : Hom a a := ofDiagram (Boundary.straight a)

def stackClass : DiagramClass → DiagramClass → DiagramClass :=
  Quotient.lift₂ (fun a b => Quotient.mk diagramSetoid (.stack a b))
    (fun _ _ _ _ ha hb => deform_eq (Deforms.stack ha hb))

def besideClass : DiagramClass → DiagramClass → DiagramClass :=
  Quotient.lift₂ (fun a b => Quotient.mk diagramSetoid (.beside a b))
    (fun _ _ _ _ ha hb => deform_eq (Deforms.beside ha hb))

theorem classFramingCharge_stack (f g : DiagramClass) :
    classFramingCharge (stackClass f g) = classFramingCharge f + classFramingCharge g :=
  Quotient.inductionOn₂ f g (fun _ _ => rfl)

theorem classFramingCharge_beside (f g : DiagramClass) :
    classFramingCharge (besideClass f g) = classFramingCharge f + classFramingCharge g :=
  Quotient.inductionOn₂ f g (fun _ _ => rfl)

/-- Vertical composition is written in order of traversal, lower then upper. -/
def comp (f : Hom a b) (g : Hom b c) : Hom a c :=
  ⟨stackClass f.val g.val, by
    obtain ⟨u, hu, eu⟩ := f.property
    obtain ⟨v, hv, ev⟩ := g.property
    exact ⟨.stack u v, Boundary.stack hu hv, by rw [← eu, ← ev]; rfl⟩⟩

theorem id_comp (f : Hom a b) : comp (id a) f = f := by
  obtain ⟨x, _, ex⟩ := f.property
  apply Subtype.ext
  change stackClass (Quotient.mk _ .straight) f.val = f.val
  rw [← ex]
  exact deform_eq (Deforms.move (Move.emptyBelow x))

theorem comp_id (f : Hom a b) : comp f (id b) = f := by
  obtain ⟨x, _, ex⟩ := f.property
  apply Subtype.ext
  change stackClass f.val (Quotient.mk _ .straight) = f.val
  rw [← ex]
  exact deform_eq (Deforms.move (Move.emptyAbove x))

theorem comp_assoc (f : Hom a b) (g : Hom b c) (h : Hom c d) :
    comp (comp f g) h = comp f (comp g h) := by
  obtain ⟨x, _, ex⟩ := f.property
  obtain ⟨y, _, ey⟩ := g.property
  obtain ⟨z, _, ez⟩ := h.property
  apply Subtype.ext
  change stackClass (stackClass f.val g.val) h.val = stackClass f.val (stackClass g.val h.val)
  rw [← ex, ← ey, ← ez]
  exact deform_eq (Deforms.move (Move.shiftStack x y z))

end QBD.Ch10.Ribbon
