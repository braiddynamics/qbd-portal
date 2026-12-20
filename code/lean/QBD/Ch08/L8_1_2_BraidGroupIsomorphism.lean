module

public import QBD.Ch08.Defs

@[expose] public section

open QBD.Ch06

namespace QBD.Ch08

/-- Group-valued data stated with the operations available in Lean Core. -/
structure ArtinAssignment (n : Nat) (M : Type) [Mul M] [One M] where
  pos : Fin (n - 1) → M
  neg : Fin (n - 1) → M
  assoc : ∀ a b c : M, (a * b) * c = a * (b * c)
  oneMul : ∀ a : M, 1 * a = a
  mulOne : ∀ a : M, a * 1 = a
  posNeg : ∀ i, pos i * neg i = 1
  negPos : ∀ i, neg i * pos i = 1
  yangBaxter : ∀ i j, i.val + 1 = j.val → pos i * pos j * pos i = pos j * pos i * pos j
  distant : ∀ i j, i.val + 1 < j.val → pos i * pos j = pos j * pos i

variable {n : Nat} {M : Type} [Mul M] [One M]

def ArtinAssignment.letter (A : ArtinAssignment n M) (g : Crossing n) : M :=
  if g.positive then A.pos g.index else A.neg g.index

def ArtinAssignment.eval (A : ArtinAssignment n M) : BraidWord n → M
  | [] => 1
  | g :: rest => A.letter g * A.eval rest

theorem ArtinAssignment.eval_equiv (A : ArtinAssignment n M) {a b : BraidWord n}
    (h : BraidEquiv a b) : A.eval a = A.eval b := by
  induction h with
  | refl => rfl
  | symm _ ih => exact ih.symm
  | trans _ _ ih ih' => exact ih.trans ih'
  | cons g _ ih => exact congrArg (A.letter g * ·) ih
  | cancel g tail =>
    change A.letter g * (A.letter g.inverse * A.eval tail) = A.eval tail
    rw [← A.assoc]
    obtain ⟨i, sg⟩ := g
    cases sg <;> simp [ArtinAssignment.letter, Crossing.inverse, A.negPos, A.posNeg, A.oneMul]
  | braid i j h tail =>
    simp only [ArtinAssignment.eval, ArtinAssignment.letter, generator, ite_true,
      ← A.assoc, A.yangBaxter i j h]
  | commute i j h tail =>
    simp only [ArtinAssignment.eval, ArtinAssignment.letter, generator, ite_true,
      ← A.assoc, A.distant i j h]

def ArtinAssignment.represent (A : ArtinAssignment n M) (b : ArtinBraid n) : M :=
  Quot.liftOn b A.eval (fun _ _ h => A.eval_equiv h)

theorem ArtinAssignment.represent_mul (A : ArtinAssignment n M) (x y : ArtinBraid n) :
    A.represent (x * y) = A.represent x * A.represent y := by
  induction x using Quot.inductionOn with | _ a =>
    induction y using Quot.inductionOn with | _ b =>
      change A.eval (a ++ b) = A.eval a * A.eval b
      induction a with
      | nil => exact (A.oneMul _).symm
      | cons g rest ih => simp [ArtinAssignment.eval, ih, A.assoc]

theorem ArtinAssignment.represent_generator (A : ArtinAssignment n M) (i : Fin (n - 1)) :
    A.represent (ArtinBraid.ofWord [generator i]) = A.pos i := by
  change A.pos i * 1 = _
  exact A.mulOne _

/-- A separating representation is bijective onto its represented image. -/
theorem braid_group_isomorphism_onto_image (A : ArtinAssignment n M)
    (separates : ∀ x y, A.represent x = A.represent y → x = y) :
    ∀ z : {m : M // ∃ x, A.represent x = m}, ∃ x, A.represent x = z.val ∧ ∀ y, A.represent y = z.val → y = x := by
  rintro ⟨_, x, rfl⟩
  exact ⟨x, rfl, fun y hy => separates y x hy⟩

end QBD.Ch08

#print axioms QBD.Ch08.ArtinAssignment.eval_equiv
#print axioms QBD.Ch08.ArtinAssignment.represent_mul
#print axioms QBD.Ch08.ArtinAssignment.represent_generator
#print axioms QBD.Ch08.braid_group_isomorphism_onto_image
