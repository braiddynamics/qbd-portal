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

def writheNormSq (w : WritheTriple) : Int :=
  w.1 * w.1 + w.2.1 * w.2.1 + w.2.2 * w.2.2

theorem writhe_norm_sq_identity (w : WritheTriple) :
    3 * writheNormSq w = totalWrithe w * totalWrithe w +
      (w.1 - w.2.1) ^ 2 + (w.2.1 - w.2.2) ^ 2 + (w.2.2 - w.1) ^ 2 := by
  unfold writheNormSq totalWrithe
  grind

private def positions (a b c i : Fin 3) : Fin 3 :=
  if i = 0 then a else if i = 1 then b else c

private def permOf (a b c x y z : Fin 3)
    (left : ∀ i, positions a b c (positions x y z i) = i)
    (right : ∀ i, positions x y z (positions a b c i) = i) : RibbonPerm :=
  ⟨positions x y z, positions a b c, left, right⟩

private theorem int_square_nonneg (x : Int) : 0 ≤ x * x := by
  by_cases hx : 0 ≤ x
  · exact Int.mul_nonneg hx hx
  · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)

theorem wZero_unique_minimal_charge_minus_one (w : WritheTriple) (h : totalWrithe w = -3) :
    3 ≤ writheNormSq w ∧ (writheNormSq w = 3 ↔ w = wZero) ∧
      ((∀ p : RibbonPerm, p.act w = w) ↔ w = wZero) := by
  have identity := writhe_norm_sq_identity w
  rw [h] at identity
  have square (x : Int) : 0 ≤ x ^ 2 := by
    simpa [Int.pow_succ] using int_square_nonneg x
  have h₁ := square (w.1 - w.2.1)
  have h₂ := square (w.2.1 - w.2.2)
  have h₃ := square (w.2.2 - w.1)
  have equalCoords (hab : w.1 = w.2.1) (hbc : w.2.1 = w.2.2) : w = wZero := by
    rcases w with ⟨a, b, c⟩
    simp only [totalWrithe] at h
    change a = b at hab
    change b = c at hbc
    have ha : a = -1 := by omega
    have hb : b = -1 := by omega
    have hc : c = -1 := by omega
    simp [wZero, ha, hb, hc]
  refine ⟨by omega, ?_, ?_⟩
  · constructor
    · intro hn
      apply equalCoords
      · have hz : (w.1 - w.2.1) ^ 2 = 0 := by omega
        have hm : (w.1 - w.2.1) * (w.1 - w.2.1) = 0 := by
          simpa [Int.pow_succ] using hz
        rcases Int.mul_eq_zero.mp hm with hz | hz <;> omega
      · have hz : (w.2.1 - w.2.2) ^ 2 = 0 := by omega
        have hm : (w.2.1 - w.2.2) * (w.2.1 - w.2.2) = 0 := by
          simpa [Int.pow_succ] using hz
        rcases Int.mul_eq_zero.mp hm with hz | hz <;> omega
    · rintro rfl
      decide
  · constructor
    · intro fixed
      have hab := congrArg Prod.fst (fixed (permOf 1 0 2 1 0 2 (by decide) (by decide)))
      have hbc := congrArg (fun v : WritheTriple => v.2.1)
        (fixed (permOf 0 2 1 0 2 1 (by decide) (by decide)))
      exact equalCoords hab.symm hbc.symm
    · rintro rfl p
      exact wZero_invariant p

private theorem shifted_sq (w : WritheTriple) (h : totalWrithe w = -3) :
    (w.1 + 1) * (w.1 + 1) + (w.2.1 + 1) * (w.2.1 + 1) +
      (w.2.2 + 1) * (w.2.2 + 1) = writheNormSq w - 3 := by
  unfold totalWrithe at h
  unfold writheNormSq
  grind

private theorem small_shifted_coord (x : Int) (h : (x + 1) * (x + 1) ≤ 2) :
    x = -2 ∨ x = -1 ∨ x = 0 := by
  have lower : -2 ≤ x := by
    by_cases hx : -2 ≤ x
    · exact hx
    · have hm := Int.mul_nonneg (show 0 ≤ -x - 3 by omega) (show 0 ≤ 1 - x by omega)
      have he : (-x - 3) * (1 - x) = (x + 1) * (x + 1) - 4 := by grind
      omega
  have upper : x ≤ 0 := by
    by_cases hx : x ≤ 0
    · exact hx
    · have hm := Int.mul_nonneg (show 0 ≤ x - 1 by omega) (show 0 ≤ x + 3 by omega)
      have he : (x - 1) * (x + 3) = (x + 1) * (x + 1) - 4 := by grind
      omega
  omega

private theorem small_asymmetric_orbit (w : WritheTriple) (h : totalWrithe w = -3)
    (hne : w ≠ wZero) (hle : writheNormSq w ≤ 5) : ∃ p : RibbonPerm, p.act wOne = w := by
  have hs := shifted_sq w h
  rcases w with ⟨a, b, c⟩
  simp only [totalWrithe] at h
  change (a + 1) * (a + 1) + (b + 1) * (b + 1) + (c + 1) * (c + 1) =
    writheNormSq (a, b, c) - 3 at hs
  have ha := int_square_nonneg (a + 1)
  have hb := int_square_nonneg (b + 1)
  have hc := int_square_nonneg (c + 1)
  have ca := small_shifted_coord a (by omega)
  have cb := small_shifted_coord b (by omega)
  have cc := small_shifted_coord c (by omega)
  rcases ca with rfl | rfl | rfl <;> rcases cb with rfl | rfl | rfl <;>
    rcases cc with rfl | rfl | rfl <;> try omega
  · exact ⟨permOf 0 1 2 0 1 2 (by decide) (by decide), rfl⟩
  · exact ⟨permOf 0 2 1 0 2 1 (by decide) (by decide), rfl⟩
  · exact ⟨permOf 1 0 2 1 0 2 (by decide) (by decide), rfl⟩
  · change wZero ≠ wZero at hne
    exact (hne rfl).elim
  · exact ⟨permOf 1 2 0 2 0 1 (by decide) (by decide), rfl⟩
  · exact ⟨permOf 2 0 1 1 2 0 (by decide) (by decide), rfl⟩
  · exact ⟨permOf 2 1 0 2 1 0 (by decide) (by decide), rfl⟩

private theorem wOne_orbit_norm (p : RibbonPerm) : writheNormSq (p.act wOne) = 5 := by
  have inj {i j} (h : p.invFun i = p.invFun j) : i = j := by
    simpa only [p.right_inv] using congrArg p.toFun h
  have h01 : p.invFun 0 ≠ p.invFun 1 := fun h => by cases inj h
  have h02 : p.invFun 0 ≠ p.invFun 2 := fun h => by cases inj h
  have h12 : p.invFun 1 ≠ p.invFun 2 := fun h => by cases inj h
  have fin (i : Fin 3) : i = 0 ∨ i = 1 ∨ i = 2 := by omega
  rcases fin (p.invFun 0) with h₀ | h₀ | h₀ <;>
    rcases fin (p.invFun 1) with h₁ | h₁ | h₁ <;>
    rcases fin (p.invFun 2) with h₂ | h₂ | h₂ <;>
    simp_all [writheNormSq, RibbonPerm.act, writheAt, wOne] <;> decide

theorem wOne_orbit_unique_minimal_asymmetric (w : WritheTriple) (h : totalWrithe w = -3)
    (hne : w ≠ wZero) :
    5 ≤ writheNormSq w ∧ (writheNormSq w = 5 ↔ ∃ p : RibbonPerm, p.act wOne = w) := by
  have orbitNorm : (∃ p : RibbonPerm, p.act wOne = w) → writheNormSq w = 5 := by
    rintro ⟨p, rfl⟩
    exact wOne_orbit_norm p
  refine ⟨?_, fun hn => small_asymmetric_orbit w h hne (by omega), orbitNorm⟩
  by_cases hle : writheNormSq w ≤ 5
  · rw [orbitNorm (small_asymmetric_orbit w h hne hle)]
    exact Int.le_refl _
  · omega

end QBD.Ch10
