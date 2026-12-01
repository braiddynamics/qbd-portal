module

public import QBD.Ch10.L10_3_3_SyndromeFlipping

@[expose] public section

namespace QBD.Ch10

/-- A representation of Pauli actions and the scalar action on a codespace. -/
structure LogicalAction (n : Nat) (State Scalar : Type) where
  code : State → Prop
  action : PauliOp n → State → State
  smul : Scalar → State → State

def ActsAsScalar (A : LogicalAction n State Scalar) (P : PauliOp n) : Prop :=
  ∃ c : Scalar, ∀ v, A.code v → A.action P v = A.smul c v

def ZeroSyndrome (checks : J → PauliOp n) (P : PauliOp n) : Prop :=
  ∀ j, relativeSyndrome checks P j = false

def IsLogicalWeight (checks : J → PauliOp n) (A : LogicalAction n State Scalar)
    (d : Nat) : Prop :=
  ∃ P, pauliWeight P = d ∧ ZeroSyndrome checks P ∧ ¬ ActsAsScalar A P

/-- A finite distance is a least realized logical weight. Codes with no such
operator have no finite distance. -/
def IsCodeDistance (checks : J → PauliOp n) (A : LogicalAction n State Scalar)
    (d : Nat) : Prop :=
  IsLogicalWeight checks A d ∧ ∀ k, IsLogicalWeight checks A k → d ≤ k

theorem code_distance_unique {checks : J → PauliOp n} {A : LogicalAction n State Scalar}
    {d e : Nat} (hd : IsCodeDistance checks A d) (he : IsCodeDistance checks A e) : d = e :=
  Nat.le_antisymm (hd.2 _ he.1) (he.2 _ hd.1)

theorem distance_at_least_three {checks : J → PauliOp n}
    {A : LogicalAction n State Scalar} {d : Nat}
    (distance : IsCodeDistance checks A d)
    (low : ∀ P, ZeroSyndrome checks P → pauliWeight P ≤ 2 → ActsAsScalar A P) :
    3 ≤ d := by
  obtain ⟨P, hw, hz, hn⟩ := distance.1
  apply Decidable.byContradiction; intro h
  exact hn (low P hz (by omega))

theorem distance_eq_three_of_witness {checks : J → PauliOp n}
    {A : LogicalAction n State Scalar}
    (low : ∀ P, ZeroSyndrome checks P → pauliWeight P ≤ 2 → ActsAsScalar A P)
    (witness : IsLogicalWeight checks A 3) : IsCodeDistance checks A 3 := by
  refine ⟨witness, ?_⟩
  rintro k ⟨P, hw, hz, hn⟩
  apply Decidable.byContradiction; intro h
  exact hn (low P hz (by omega))

end QBD.Ch10
