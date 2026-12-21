module

public import QBD.Ch06.BraidAlgebra

@[expose] public section

namespace QBD.Ch06

/-- Progress measured in discrete units along a prescribed traversal. -/
inductive BoundedProgress (advance : Nat) : Nat → Nat → Nat → Prop where
  | nil : BoundedProgress advance 0 x x
  | cons : y ≤ x + advance → BoundedProgress advance count y z →
      BoundedProgress advance (count + 1) x z

theorem bounded_advance {advance steps start finish : Nat}
    (path : BoundedProgress advance steps start finish) :
    finish ≤ start + steps * advance := by
  induction path with
  | nil => simp
  | cons step _ ih => rw [Nat.add_mul, Nat.one_mul]; omega

theorem unwinding_exceeds_horizon {Path : Type} {admitted : Path → Prop}
    {cost : Path → Nat} {scale complexity horizon : Nat}
    (barrier : LinearBarrier admitted cost scale complexity horizon)
    (p : Path) (hp : admitted p) : horizon < cost p :=
  Nat.lt_of_lt_of_le barrier.2.1 (barrier.2.2 p hp)

/-- An equivalence step can rearrange a diagram. An insertion or deletion edits one crossing. -/
inductive LocalBraidEdit : BraidWord n → BraidWord n → Prop where
  | equiv : BraidEquiv a b → LocalBraidEdit a b
  | insert (head tail : BraidWord n) (g : Crossing n) :
      LocalBraidEdit (head ++ tail) (head ++ g :: tail)
  | delete (head tail : BraidWord n) (g : Crossing n) :
      LocalBraidEdit (head ++ g :: tail) (head ++ tail)

theorem local_edit_writhe_step {a b : BraidWord n} (edit : LocalBraidEdit a b) :
    (writhe b - writhe a).natAbs ≤ 1 := by
  cases edit with
  | equiv h => simp [h.writhe_eq]
  | insert head tail g =>
    rw [writhe_append, writhe_append]
    simp only [writhe]
    rw [show writhe head + (g.sign + writhe tail) - (writhe head + writhe tail) = g.sign by omega]
    cases g with | mk _ p => cases p <;> exact Nat.le_refl _
  | delete head tail g =>
    rw [writhe_append, writhe_append]
    simp only [writhe]
    rw [show writhe head + writhe tail - (writhe head + (g.sign + writhe tail)) = -g.sign by omega]
    cases g with | mk _ p => cases p <;> exact Nat.le_refl _

inductive LocalEditChain : Nat → BraidWord n → BraidWord n → Prop where
  | nil : LocalEditChain 0 a a
  | cons : LocalBraidEdit a b → LocalEditChain m b c → LocalEditChain (m + 1) a c

theorem edit_chain_writhe_bound {a b : BraidWord n} (chain : LocalEditChain m a b) :
    (writhe b - writhe a).natAbs ≤ m := by
  induction chain with
  | nil => simp
  | @cons a b m c edit _ ih =>
    rw [show writhe c - writhe a = (writhe c - writhe b) + (writhe b - writhe a) by omega]
    exact Nat.le_trans (Int.natAbs_add_le _ _) (Nat.add_le_add ih (local_edit_writhe_step edit))

theorem unwinding_steps_ge_writhe {a b : BraidWord n} (chain : LocalEditChain m a b)
    (zero : writhe b = 0) : (writhe a).natAbs ≤ m := by
  simpa [zero] using edit_chain_writhe_bound chain

end QBD.Ch06

#print axioms QBD.Ch06.bounded_advance
#print axioms QBD.Ch06.unwinding_exceeds_horizon
#print axioms QBD.Ch06.local_edit_writhe_step
#print axioms QBD.Ch06.edit_chain_writhe_bound
#print axioms QBD.Ch06.unwinding_steps_ge_writhe
