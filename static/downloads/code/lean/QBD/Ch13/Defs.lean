module

public import QBD.Ch11.Defs

@[expose] public section

namespace QBD.Ch13

inductive EquivClosure {α : Type} (R : α → α → Prop) : α → α → Prop where
  | refl (x : α) : EquivClosure R x x
  | fwd (x y : α) : R x y → EquivClosure R x y
  | bwd (x y : α) : R y x → EquivClosure R x y
  | trans (x y z : α) : EquivClosure R x y → EquivClosure R y z → EquivClosure R x z

def IsWeaklyConnected {α : Type} (R : α → α → Prop) : Prop :=
  ∀ (x y : α), EquivClosure R x y

def IsConservedObservable {α β : Type} (R : α → α → Prop) (f : α → β) : Prop :=
  ∀ (x y : α), R x y → f x = f y

structure AddCommGroup (α : Type) where
  zero : α
  one  : α
  add  : α → α → α
  neg  : α → α
  sub  : α → α → α
  add_zero : ∀ a, add a zero = a
  zero_add : ∀ a, add zero a = a
  add_comm : ∀ a b, add a b = add b a
  add_assoc : ∀ a b c, add (add a b) c = add a (add b c)
  add_left_neg : ∀ a, add (neg a) a = zero
  sub_self : ∀ a, sub a a = zero

variable {α : Type}

/--
A discrete 1-form (flux) on directed pairs of vertices V with skew-symmetry:
  T(u, v) = - T(v, u).
-/
structure DiscreteOneForm (V : Type) (α : Type) (G_alg : AddCommGroup α) where
  flux : V → V → α
  skew : ∀ u v, flux v u = G_alg.neg (flux u v)

/--
Discrete divergence of a 1-form at vertex u across a finite neighborhood list:
  div T(u) = ∑_{v ∈ neighbors} T(u, v).
-/
def discrete_divergence {V : Type} (G_alg : AddCommGroup α) (T : DiscreteOneForm V α G_alg) (u : V) (neighbors : List V) : α :=
  neighbors.foldl (fun acc v => G_alg.add acc (T.flux u v)) G_alg.zero

def cycle_flux (G_alg : AddCommGroup α) (u v w : Nat) : Nat → Nat → α :=
  fun x y =>
    if x = u ∧ y = v then G_alg.one
    else if x = v ∧ y = u then G_alg.neg G_alg.one
    else if x = v ∧ y = w then G_alg.one
    else if x = w ∧ y = v then G_alg.neg G_alg.one
    else if x = w ∧ y = u then G_alg.one
    else if x = u ∧ y = w then G_alg.neg G_alg.one
    else G_alg.zero

def SchedulerStep (S : Type) := S → S

def multi_step {S : Type} (U : SchedulerStep S) : Nat → S → S
  | 0, s => s
  | n + 1, s => U (multi_step U n s)

def IsStationaryState {S : Type} (U : SchedulerStep S) (s : S) : Prop :=
  U s = s

/-- A vertex bijection preserving and reflecting directed edges. -/
structure CausalAutomorphism {V : Type} (G : QBD.Ch11.CausalGraph V) where
  toFun : V → V
  invFun : V → V
  left_inv : ∀ x, invFun (toFun x) = x
  right_inv : ∀ x, toFun (invFun x) = x
  edge_iff : ∀ x y, G.edge (toFun x) (toFun y) ↔ G.edge x y

end QBD.Ch13
