module

public import QBD.Ch04.FrozenTick

@[expose] public section

open QBD

namespace QBD.Ch05

/-- The old directed triangles that can support a deletion. -/
def InAny3Cycle {V : Type} (E : Edge V → Prop) (e : Edge V) : Prop :=
  ∃ u v w, E (u, v) ∧ E (v, w) ∧ E (w, u) ∧
    (e = (u, v) ∨ e = (v, w) ∨ e = (w, u))

/-- An active edge without any old triangle support. -/
def IsScarEdge {V : Type} (E : Edge V → Prop) (e : Edge V) : Prop :=
  E e ∧ ¬ InAny3Cycle E e

/-- Legal deletion support on an old snapshot. -/
def LegalDeletionGrammar {V : Type} (E D : Edge V → Prop) : Prop :=
  ∀ e, D e → InAny3Cycle E e

end QBD.Ch05
