module

public import QBD.Ch06.Defs
public import QBD.Ch05.L5_5_2_StrictLocality

@[expose] public section

namespace QBD.Ch06

/-- An overlap point is an endpoint shared by two consecutive support balls. -/
inductive SupportChain (dist : V → V → Nat) (radius : Nat) : Nat → V → V → Prop where
  | nil : SupportChain dist radius 0 x x
  | cons (center : V) : dist x center ≤ radius → dist center y ≤ radius →
      SupportChain dist radius count y z → SupportChain dist radius (count + 1) x z

theorem local_horizon (dist : V → V → Nat) (radius : Nat)
    (self : ∀ x, dist x x = 0) (triangle : ∀ x y z, dist x z ≤ dist x y + dist y z)
    (chain : SupportChain dist radius count x z) : dist x z ≤ 2 * count * radius := by
  induction chain with
  | nil => simp [self]
  | @cons x y count z center hx hy _ ih =>
    have h₁ := triangle x center y
    have h₂ := triangle x y z
    rw [Nat.mul_add, Nat.add_mul]
    simp only [Nat.mul_one]
    omega

theorem frozen_proposal_within_two_steps {N : Nat} (G : QBD.TimestampedGraph (Fin N))
    (outcome : QBD.Ch04.FrozenTickOutcome G) {u v : Fin N}
    (proposal : QBD.Ch04.frozenAdditions G outcome (u, v)) :
    ∃ w, G.toDiGraph.TwoPath v w u :=
  QBD.Ch05.frozen_addition_two_path G outcome proposal

end QBD.Ch06

#print axioms QBD.Ch06.local_horizon
#print axioms QBD.Ch06.frozen_proposal_within_two_steps
