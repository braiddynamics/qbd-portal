module

public import QBDMathlib.Ch11.OrientedDoubleStar

@[expose] public section

open QBD.Ch11
open scoped BigOperators

namespace QBDMathlib.Ch11

open DoubleStarVertex

open Classical in
noncomputable def neighborCount {V : Type} [Fintype V] (p : V → Prop) : ℕ :=
  ∑ x, if p x then 1 else 0

theorem neighbors_length_eq_count {V : Type} [Fintype V] (p : V → Prop) :
    (neighbors (enumeration V) p).length = neighborCount p := by
  classical
  let l := neighbors (enumeration V) p
  have hn : l.Nodup := (enumeration V).nodup.filter _
  have he : l.toFinset = Finset.univ.filter p := by
    ext x
    simp [l, neighbors, (enumeration V).complete]
  rw [← List.toFinset_card_of_nodup hn, he, neighborCount, Finset.sum_boole]
  rfl

open Classical in
private noncomputable def sectorMass {V : Type} (c x : V) (p : V → Prop) (n : ℕ) : ℝ :=
  if n = 0 then (if x = c then 1/3 else 0) else (if p x then (1/3)/n else 0)

private theorem real_sector {V : Type} [Fintype V] (c x : V) (p : V → Prop) :
    (sector (enumeration V) c p (1/3) x : ℝ) = sectorMass c x p (neighborCount p) := by
  classical
  have he : (neighbors (enumeration V) p).isEmpty ↔ neighborCount p = 0 := by
    rw [List.isEmpty_iff_length_eq_zero, neighbors_length_eq_count]
  unfold sector sectorMass
  simp only [neighbors_length_eq_count, he]
  by_cases h : neighborCount p = 0
  · simp [h, pointMass, apply_ite]
  · by_cases hx : p x <;> simp [h, hx]

open Classical in
private theorem real_lazy_mass {V : Type} [Fintype V] (G : CausalGraph V) (c x : V) :
    (causalDistribution G c).mass x = (if x = c then 1/3 else 0) +
      sectorMass c x (G.past c) (neighborCount (G.past c)) +
      sectorMass c x (G.future c) (neighborCount (G.future c)) := by
  change (↑(lazyMeasure G (enumeration V) (1/3) (1/3) c x) : ℝ) = _
  rw [lazyMeasure, Rat.cast_add, Rat.cast_add, real_sector, real_sector]
  simp [pointMass, apply_ite]

theorem old_past_count {p q : ℕ} (c : DoubleStarVertex p q) :
    neighborCount ((orientedDoubleStar p q).past c) =
      match c with | .leftCenter => p | .rightCenter => 1 | .inLeaf _ => 0 | .outLeaf _ => 1 := by
  classical
  cases c <;> simp [neighborCount, sum_vertices, CausalGraph.past, orientedDoubleStar]

theorem old_future_count {p q : ℕ} (c : DoubleStarVertex p q) :
    neighborCount ((orientedDoubleStar p q).future c) =
      match c with | .leftCenter => 1 | .rightCenter => q | .inLeaf _ => 1 | .outLeaf _ => 0 := by
  classical
  cases c <;> simp [neighborCount, sum_vertices, CausalGraph.future, orientedDoubleStar]

theorem new_past_count {p q : ℕ} (c : Option (DoubleStarVertex p q)) :
    neighborCount ((nucleatedDoubleStar p q).past c) =
      match c with
      | none => 1 | some .leftCenter => p+1 | some .rightCenter => 1
      | some (.inLeaf _) => 0 | some (.outLeaf _) => 1 := by
  classical
  rcases c with (_ | _ | _ | _) <;>
    simp [neighborCount, Fintype.sum_option, sum_vertices, CausalGraph.past,
      nucleatedDoubleStar, nucleate, orientedDoubleStar, add_comm]

theorem new_future_count {p q : ℕ} (c : Option (DoubleStarVertex p q)) :
    neighborCount ((nucleatedDoubleStar p q).future c) =
      match c with
      | none => 1 | some .leftCenter => 1 | some .rightCenter => q+1
      | some (.inLeaf _) => 1 | some (.outLeaf _) => 0 := by
  classical
  rcases c with (_ | _ | _ | _) <;>
    simp [neighborCount, Fintype.sum_option, sum_vertices, CausalGraph.future,
      nucleatedDoubleStar, nucleate, orientedDoubleStar, add_comm]

noncomputable def emptyBonus (n : ℕ) : ℝ := if n = 0 then 1/3 else 0

noncomputable def oldLeafMass (n : ℕ) : ℝ := (1/3)/n

open Classical in
noncomputable def oldStarMass {p q : ℕ} : DoubleStarVertex p q → DoubleStarVertex p q → ℝ
  | .leftCenter, .leftCenter => 1/3 + emptyBonus p
  | .rightCenter, .rightCenter => 1/3 + emptyBonus q
  | .leftCenter, .rightCenter | .rightCenter, .leftCenter => 1/3
  | .leftCenter, .inLeaf _ => oldLeafMass p
  | .rightCenter, .outLeaf _ => oldLeafMass q
  | .inLeaf _, .leftCenter | .outLeaf _, .rightCenter => 1/3
  | .inLeaf i, .inLeaf j => if j = i then 2/3 else 0
  | .outLeaf i, .outLeaf j => if j = i then 2/3 else 0
  | _, _ => 0

open Classical in
noncomputable def newStarMass {p q : ℕ} :
    Option (DoubleStarVertex p q) → Option (DoubleStarVertex p q) → ℝ
  | none, none | none, some .leftCenter | none, some .rightCenter => 1/3
  | some .leftCenter, none | some .leftCenter, some (.inLeaf _) => addedMass p
  | some .rightCenter, none | some .rightCenter, some (.outLeaf _) => addedMass q
  | some .leftCenter, some .leftCenter | some .rightCenter, some .rightCenter => 1/3
  | some c, some x => oldStarMass c x
  | _, _ => 0

theorem old_star_mass {p q : ℕ} (c x : DoubleStarVertex p q) :
    (causalDistribution (orientedDoubleStar p q) c).mass x = oldStarMass c x := by
  rw [real_lazy_mass, old_past_count, old_future_count]
  cases c <;> cases x <;>
    norm_num [sectorMass, CausalGraph.past, CausalGraph.future, orientedDoubleStar,
      oldStarMass, emptyBonus, oldLeafMass] <;> (try split_ifs) <;> norm_num <;> simp_all

theorem new_star_mass {p q : ℕ} (c x : Option (DoubleStarVertex p q)) :
    (causalDistribution (nucleatedDoubleStar p q) c).mass x = newStarMass c x := by
  rw [real_lazy_mass, new_past_count, new_future_count]
  rcases c with (_ | _ | _ | _) <;> rcases x with (_ | _ | _ | _) <;>
    norm_num [sectorMass, CausalGraph.past, CausalGraph.future, nucleatedDoubleStar,
      nucleate, orientedDoubleStar, newStarMass, oldStarMass, addedMass] <;>
    split_ifs <;> norm_num

end QBDMathlib.Ch11
