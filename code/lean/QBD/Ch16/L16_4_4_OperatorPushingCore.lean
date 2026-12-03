module

public import QBD.Ch16.Defs

@[expose] public section

namespace QBD.Ch16

def pushOperator (W : AdjointPair L A) (O : L → L) : A → A :=
  W.forward ∘ O ∘ W.backward

theorem pushOperator_intertwines (W : AdjointPair L A) (hW : W.IsIsometry)
    (O : L → L) : pushOperator W O ∘ W.forward = W.forward ∘ O := by
  funext x
  exact congrArg (W.forward ∘ O) (hW x)

theorem pushOperator_product (W : AdjointPair L A) (hW : W.IsIsometry)
    (O₁ O₂ : L → L) :
    (pushOperator W O₁ ∘ pushOperator W O₂) ∘ W.forward = W.forward ∘ (O₁ ∘ O₂) := by
  funext x
  change W.forward (O₁ (W.backward (W.forward (O₂ (W.backward (W.forward x)))))) = _
  rw [hW, hW]
  rfl

/-- The same cancellation in any typed associative composition with right identities. -/
theorem push_associative {Obj : Type u} {Hom : Obj → Obj → Type v}
    (comp : ∀ {a b c}, Hom b c → Hom a b → Hom a c)
    (one : ∀ a, Hom a a)
    (assoc : ∀ {a b c d} (f : Hom c d) (g : Hom b c) (h : Hom a b),
      comp (comp f g) h = comp f (comp g h))
    (rightId : ∀ {a b} (f : Hom a b), comp f (one a) = f)
    {l a : Obj} (W : Hom l a) (Wadj : Hom a l)
    (hW : comp Wadj W = one l) (O₁ O₂ : Hom l l) :
    let push := fun O : Hom l l => comp W (comp O Wadj)
    (∀ O, comp (push O) W = comp W O) ∧
    comp (comp (push O₁) (push O₂)) W = comp W (comp O₁ O₂) := by
  let push := fun O : Hom l l => comp W (comp O Wadj)
  have hi (O : Hom l l) : comp (push O) W = comp W O := by
    dsimp [push]
    rw [assoc W, assoc O, hW, rightId]
  refine ⟨hi, ?_⟩
  calc
    comp (comp (push O₁) (push O₂)) W = comp (push O₁) (comp W O₂) := by
      rw [assoc, hi]
    _ = comp (comp (push O₁) W) O₂ := (assoc _ _ _).symm
    _ = comp W (comp O₁ O₂) := by rw [hi, assoc]

end QBD.Ch16
