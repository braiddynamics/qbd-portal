module

public import QBD.Ch11.Defs

@[expose] public section

namespace QBD.Ch14

open QBD.Ch11

/-- Nonempty directed reachability. -/
def CausalOrder {V : Type} (G : CausalGraph V) (x y : V) : Prop :=
  ∃ n, 0 < n ∧ G.DirPath x y n

def IsAcyclic {V : Type} (G : CausalGraph V) : Prop :=
  ∀ x, ¬ CausalOrder G x x

/-- Reflexive causal future, including its base point. -/
def causalFuture {V : Type} (r : V → V → Prop) (p x : V) : Prop :=
  p = x ∨ r p x

/-- Reflexive causal past, including its base point. -/
def causalPast {V : Type} (r : V → V → Prop) (q x : V) : Prop :=
  causalFuture r x q

def causalDiamond {V : Type} (r : V → V → Prop) (p q x : V) : Prop :=
  causalFuture r p x ∧ causalPast r q x

structure OrderEmbedding {V M : Type} (r : V → V → Prop) (s : M → M → Prop) where
  toFun : V → M
  injective : Function.Injective toFun
  map_rel_iff : ∀ x y, r x y ↔ s (toFun x) (toFun y)

structure OrderIsomorphism {V M : Type} (r : V → V → Prop) (s : M → M → Prop)
    extends OrderEmbedding r s where
  surjective : Function.Surjective toFun

end QBD.Ch14
