module

public import QBDMathlib.Ch11.OrientedDoubleStarMeasures

@[expose] public section

open QBD.Ch11
open scoped BigOperators

namespace QBDMathlib.Ch11

open DoubleStarVertex

private theorem oldLeafMass_le {n : ℕ} (i : Fin n) : oldLeafMass n ≤ 1/3 := by
  unfold oldLeafMass
  exact div_le_self (by norm_num) (by exact_mod_cast (show 1 ≤ n by have := i.isLt; omega))

private theorem occupied_bonus_zero {n : ℕ} (i : Fin n) : emptyBonus n = 0 := by
  have h : n ≠ 0 := by have := i.isLt; omega
  simp [emptyBonus, h]

private theorem oldLeafMass_nonneg' (n : ℕ) : 0 ≤ oldLeafMass n := by
  unfold oldLeafMass
  positivity

theorem orientedDoubleStar_fresh_curvatures (p q : ℕ) :
    let G := nucleatedDoubleStar p q
    curvature (graphCost G) (causalDistribution G) (some .rightCenter) none = 1 - 2*q*addedMass q ∧
    curvature (graphCost G) (causalDistribution G) none (some .leftCenter) = 1 - 2*p*addedMass p := by
  dsimp only
  rw [nucleatedDoubleStar_cost]
  have hp := addedMass_le p
  have hq := addedMass_le q
  have hp₀ := (addedMass_pos p).le
  have hq₀ := (addedMass_pos q).le
  refine new_edge_curvatures _ _ (some .leftCenter) (some .rightCenter) none
    (doubleStarCost_self newSite) (doubleStarCost_triangle newSite)
    (doubleStarCost_nonneg newSite) (doubleStarCost_symm newSite) ?_ ?_ ?_ ?_ ?_ ?_
  · norm_num [doubleStarCost, newSite, oldSite, leafDepth, siteCenter, Matrix.cons_val_zero, Matrix.cons_val_succ]
  · norm_num [doubleStarCost, newSite, oldSite, leafDepth, siteCenter, Matrix.cons_val_zero, Matrix.cons_val_succ]
  · intro c hc x hx
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hc
    rcases hc with rfl | rfl <;> rcases x with (_ | _ | _ | _) <;>
      simp [new_star_mass, newStarMass, oldStarMass] at hx ⊢ <;> linarith
  · intro c hc x hx
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hc
    rcases hc with rfl | rfl <;> rcases x with (_ | _ | _ | _) <;>
      simp [new_star_mass, newStarMass, oldStarMass, doubleStarCost, newSite, oldSite, leafDepth,
        siteCenter] at hx ⊢ <;> linarith
  · simpa [new_star_mass, newStarMass] using (leaves_mass p).symm
  · simpa [new_star_mass, newStarMass] using (leaves_mass q).symm

private theorem old_inLeaf_cost (p q : ℕ) (i : Fin p) :
    let G := orientedDoubleStar p q
    W1 (graphCost G) (causalDistribution G (.inLeaf i)) (causalDistribution G .leftCenter) =
      2 * (2/3 - oldLeafMass p) := by
  classical
  dsimp only
  rw [orientedDoubleStar_cost]
  have hbound : oldLeafMass p ≤ 1/3 := oldLeafMass_le i
  have hbonus := occupied_bonus_zero i
  have hnonneg := oldLeafMass_nonneg' p
  rw [two_hop_cost _ _ _ (.inLeaf i) (doubleStarCost_self oldSite) (doubleStarCost_triangle oldSite)]
  · norm_num [old_star_mass, oldStarMass]
  · intro x hx
    cases x <;> simp [old_star_mass, oldStarMass] at hx ⊢ <;>
      (try split_ifs at hx ⊢) <;> first | linarith | solve_by_elim [Ne.symm]
  · intro x hx
    cases x <;> simp [old_star_mass, oldStarMass, doubleStarCost, oldSite,
      leafDepth, siteCenter, Matrix.cons_val_zero] at hx ⊢ <;>
      (try split_ifs at hx ⊢) <;> first | linarith | solve_by_elim [Ne.symm]

private theorem new_inLeaf_cost (p q : ℕ) (i : Fin p) :
    let G := nucleatedDoubleStar p q
    W1 (graphCost G) (causalDistribution G (some (.inLeaf i))) (causalDistribution G (some .leftCenter)) =
      2 * (2/3 - addedMass p) := by
  classical
  dsimp only
  rw [nucleatedDoubleStar_cost]
  have hbound : addedMass p ≤ 1/3 := addedMass_le p
  have hnonneg := (addedMass_pos p).le
  
  rw [two_hop_cost _ _ _ (some (.inLeaf i)) (doubleStarCost_self newSite) (doubleStarCost_triangle newSite)]
  · norm_num [new_star_mass, newStarMass, oldStarMass]
  · intro x hx
    rcases x with (_ | _ | _ | _) <;> simp [new_star_mass, newStarMass, oldStarMass] at hx ⊢ <;>
      (try split_ifs at hx ⊢) <;> first | linarith | solve_by_elim [Ne.symm]
  · intro x hx
    rcases x with (_ | _ | _ | _) <;> simp [new_star_mass, newStarMass, oldStarMass, doubleStarCost, newSite, oldSite,
      leafDepth, siteCenter, Matrix.cons_val_zero] at hx ⊢
    split_ifs at hx ⊢ <;> first | linarith | solve_by_elim [Ne.symm]

private theorem old_outLeaf_cost (p q : ℕ) (i : Fin q) :
    let G := orientedDoubleStar p q
    W1 (graphCost G) (causalDistribution G (.outLeaf i)) (causalDistribution G .rightCenter) =
      2 * (2/3 - oldLeafMass q) := by
  classical
  dsimp only
  rw [orientedDoubleStar_cost]
  have hbound : oldLeafMass q ≤ 1/3 := oldLeafMass_le i
  have hbonus := occupied_bonus_zero i
  have hnonneg := oldLeafMass_nonneg' q
  rw [two_hop_cost _ _ _ (.outLeaf i) (doubleStarCost_self oldSite) (doubleStarCost_triangle oldSite)]
  · norm_num [old_star_mass, oldStarMass]
  · intro x hx
    cases x <;> simp [old_star_mass, oldStarMass] at hx ⊢ <;>
      (try split_ifs at hx ⊢) <;> first | linarith | solve_by_elim [Ne.symm]
  · intro x hx
    cases x <;> simp [old_star_mass, oldStarMass, doubleStarCost, oldSite,
      leafDepth, siteCenter, Matrix.cons_val_zero] at hx ⊢ <;>
      (try split_ifs at hx ⊢) <;> first | linarith | solve_by_elim [Ne.symm]

private theorem new_outLeaf_cost (p q : ℕ) (i : Fin q) :
    let G := nucleatedDoubleStar p q
    W1 (graphCost G) (causalDistribution G (some (.outLeaf i))) (causalDistribution G (some .rightCenter)) =
      2 * (2/3 - addedMass q) := by
  classical
  dsimp only
  rw [nucleatedDoubleStar_cost]
  have hbound : addedMass q ≤ 1/3 := addedMass_le q
  have hnonneg := (addedMass_pos q).le
  
  rw [two_hop_cost _ _ _ (some (.outLeaf i)) (doubleStarCost_self newSite) (doubleStarCost_triangle newSite)]
  · norm_num [new_star_mass, newStarMass, oldStarMass]
  · intro x hx
    rcases x with (_ | _ | _ | _) <;> simp [new_star_mass, newStarMass, oldStarMass] at hx ⊢ <;>
      (try split_ifs at hx ⊢) <;> first | linarith | solve_by_elim [Ne.symm]
  · intro x hx
    rcases x with (_ | _ | _ | _) <;> simp [new_star_mass, newStarMass, oldStarMass, doubleStarCost, newSite, oldSite,
      leafDepth, siteCenter, Matrix.cons_val_zero] at hx ⊢
    split_ifs at hx ⊢ <;> first | linarith | solve_by_elim [Ne.symm]

private theorem graphCost_edge_unit {V : Type} (G : CausalGraph V) {u v : V}
    (he : G.edge u v) : graphCost G u v = 1 := by
  simp [graphCost, G.distance_edge he]

private theorem graphCost_nonneg' {V : Type} (G : CausalGraph V) (u v : V) :
    0 ≤ graphCost G u v := Nat.cast_nonneg _

private theorem graphCost_symm' {V : Type} (G : CausalGraph V) (u v : V) :
    graphCost G u v = graphCost G v u := by
  unfold graphCost
  rw [G.distance_symm u v]

private theorem sum_leaf_delta (n : ℕ) :
    (∑ _ : Fin n, 2 * (addedMass n - oldLeafMass n)) =
      -2 * nonemptyIndicator n * addedMass n := by
  by_cases h : n = 0
  · subst n
    simp [nonemptyIndicator]
  · have hn : (n : ℝ) ≠ 0 := by exact_mod_cast h
    simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul,
      nonemptyIndicator, ite_eq_right h]
    calc
      _ = 2 * ((n : ℝ)*addedMass n) - 2/3 := by unfold oldLeafMass; field_simp
      _ = _ := by rw [leaves_mass]; ring

theorem orientedDoubleStar_incoming_increment (p q : ℕ) :
    let G₀ := orientedDoubleStar p q
    let G₁ := nucleatedDoubleStar p q
    (∑ i : Fin p, (curvature (graphCost G₁) (causalDistribution G₁) (some (.inLeaf i)) (some .leftCenter) -
      curvature (graphCost G₀) (causalDistribution G₀) (.inLeaf i) .leftCenter)) =
    -2 * nonemptyIndicator p * addedMass p := by
  dsimp only
  rw [← sum_leaf_delta p]
  apply Finset.sum_congr rfl
  intro i _
  unfold curvature
  rw [graphCost_edge_unit _ (show (orientedDoubleStar p q).edge (.inLeaf i) .leftCenter from trivial),
    graphCost_edge_unit _ (show (nucleatedDoubleStar p q).edge (some (.inLeaf i)) (some .leftCenter) from trivial),
    div_one, div_one, old_inLeaf_cost, new_inLeaf_cost]
  ring

theorem orientedDoubleStar_outgoing_increment (p q : ℕ) :
    let G₀ := orientedDoubleStar p q
    let G₁ := nucleatedDoubleStar p q
    (∑ j : Fin q, (curvature (graphCost G₁) (causalDistribution G₁) (some .rightCenter) (some (.outLeaf j)) -
      curvature (graphCost G₀) (causalDistribution G₀) .rightCenter (.outLeaf j))) =
    -2 * nonemptyIndicator q * addedMass q := by
  dsimp only
  rw [← sum_leaf_delta q]
  apply Finset.sum_congr rfl
  intro j _
  unfold curvature
  rw [graphCost_edge_unit _ (show (orientedDoubleStar p q).edge .rightCenter (.outLeaf j) from trivial),
    graphCost_edge_unit _ (show (nucleatedDoubleStar p q).edge (some .rightCenter) (some (.outLeaf j)) from trivial),
    div_one, div_one,
    W1_symm _ _ _ (graphCost_nonneg' (nucleatedDoubleStar p q)) (graphCost_symm' (nucleatedDoubleStar p q)),
    W1_symm _ _ _ (graphCost_nonneg' (orientedDoubleStar p q)) (graphCost_symm' (orientedDoubleStar p q)),
    old_outLeaf_cost, new_outLeaf_cost]
  ring

theorem orientedDoubleStar_old_action (p q : ℕ) (k : DoubleStarVertex p q → DoubleStarVertex p q → ℝ) :
    (∑ e ∈ edgeSet (orientedDoubleStar p q), k e.1 e.2) =
      k .leftCenter .rightCenter + (∑ i : Fin p, k (.inLeaf i) .leftCenter) +
      ∑ j : Fin q, k .rightCenter (.outLeaf j) := by
  classical
  rw [edgeSet, Finset.sum_filter, Fintype.sum_prod_type]
  simp [sum_vertices, orientedDoubleStar]
  ac_rfl

theorem orientedDoubleStar_new_action (p q : ℕ)
    (k : Option (DoubleStarVertex p q) → Option (DoubleStarVertex p q) → ℝ) :
    (∑ e ∈ edgeSet (nucleatedDoubleStar p q), k e.1 e.2) =
      k (some .leftCenter) (some .rightCenter) + (∑ i : Fin p, k (some (.inLeaf i)) (some .leftCenter)) +
      (∑ j : Fin q, k (some .rightCenter) (some (.outLeaf j))) +
      k (some .rightCenter) none + k none (some .leftCenter) := by
  classical
  rw [edgeSet, Finset.sum_filter, Fintype.sum_prod_type]
  simp [Fintype.sum_option, sum_vertices, nucleatedDoubleStar, nucleate, orientedDoubleStar]
  ac_rfl

end QBDMathlib.Ch11
