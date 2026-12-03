module
public import QBD.Ch16.Defs
@[expose] public section

namespace QBD.Ch16
open AdjointPair

def encoding {H : Nat → Type u} (layer : (j : Nat) → AdjointPair (H j) (H (j + 1))) :
    (n : Nat) → AdjointPair (H 0) (H n)
  | 0 => identity _
  | n + 1 => (layer n).comp (encoding layer n)

theorem encoding_isometry {H : Nat → Type u}
    (layer : (j : Nat) → AdjointPair (H j) (H (j + 1)))
    (hl : ∀ j, (layer j).IsIsometry) (n : Nat) : (encoding layer n).IsIsometry := by
  induction n with
  | zero => intro x; rfl
  | succ n ih =>
    intro x
    change (encoding layer n).backward ((layer n).backward
      ((layer n).forward ((encoding layer n).forward x))) = x
    rw [hl n, ih x]

theorem range_projector (w : AdjointPair A B) (hw : w.IsIsometry) :
    let P := w.comp w.adjoint
    P.adjoint = P ∧ P.comp P = P ∧ ∀ x, P.forward (w.forward x) = w.forward x := by
  have fix (x : B) :
      w.forward (w.backward (w.forward (w.backward x))) = w.forward (w.backward x) := by
    rw [hw]
  refine ⟨rfl, ?_, fun x => congrArg w.forward (hw x)⟩
  change AdjointPair.mk _ _ = AdjointPair.mk _ _
  congr 1 <;> exact funext fix

end QBD.Ch16
