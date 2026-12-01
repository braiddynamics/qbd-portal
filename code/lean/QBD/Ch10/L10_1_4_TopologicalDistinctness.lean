module

public import QBD.Ch10.Defs

@[expose] public section

namespace QBD.Ch10

theorem logical_labels :
    wZero = (-1, -1, -1) ∧ wOne = (-2, -1, 0) ∧
    totalWrithe wZero = -3 ∧ totalWrithe wOne = -3 ∧
    electricCharge wZero = -1 ∧ electricCharge wOne = -1 := by decide +kernel

theorem wZero_invariant (p : RibbonPerm) : p.act wZero = wZero := by
  have h (i : Fin 3) : writheAt wZero i = -1 := by
    simp [writheAt, wZero]
  unfold RibbonPerm.act
  rw [h, h, h]
  rfl

private def swapFirstTwo (i : Fin 3) : Fin 3 :=
  if i = 0 then 1 else if i = 1 then 0 else 2

private theorem swapFirstTwo_involutive (i : Fin 3) :
    swapFirstTwo (swapFirstTwo i) = i := by
  have h : i = 0 ∨ i = 1 ∨ i = 2 := by omega
  rcases h with rfl | rfl | rfl <;> decide

theorem wOne_not_invariant : ∃ p : RibbonPerm, p.act wOne ≠ wOne := by
  exact ⟨⟨swapFirstTwo, swapFirstTwo, swapFirstTwo_involutive, swapFirstTwo_involutive⟩,
    by decide⟩

theorem distinct_permutation_orbits (p q : RibbonPerm) : p.act wZero ≠ q.act wOne := by
  rw [wZero_invariant]
  intro h
  have hcoord (i : Fin 3) : writheAt wZero i = writheAt wOne (q.invFun i) := by
    have hi : i = 0 ∨ i = 1 ∨ i = 2 := by omega
    rcases hi with rfl | rfl | rfl
    · exact congrArg Prod.fst h
    · exact congrArg (fun w : WritheTriple => w.2.1) h
    · exact congrArg (fun w : WritheTriple => w.2.2) h
  have hbad := hcoord (q.toFun 0)
  rw [q.left_inv] at hbad
  simp [writheAt, wZero, wOne] at hbad

theorem no_ribbon_permutation_maps_logical_zero_to_one (p : RibbonPerm) :
    p.act wZero ≠ wOne :=
  distinct_permutation_orbits p ⟨id, id, fun _ => rfl, fun _ => rfl⟩

/-- Orbit-respecting inner products vanish on states from different orbit sectors. -/
theorem logical_sectors_orthogonal {State Scalar : Type} (inner : State → State → Scalar)
    (zero : Scalar) (label : State → WritheTriple)
    (respect : ∀ u v, (∀ p q : RibbonPerm, p.act (label u) ≠ q.act (label v)) →
      inner u v = zero)
    (u v : State) (hu : label u = wZero) (hv : label v = wOne) : inner u v = zero := by
  apply respect
  rw [hu, hv]
  exact distinct_permutation_orbits

end QBD.Ch10
