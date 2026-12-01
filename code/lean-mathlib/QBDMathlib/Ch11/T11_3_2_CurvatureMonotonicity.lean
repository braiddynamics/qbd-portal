module

public import QBDMathlib.Ch11.OrientedDoubleStarAction

@[expose] public section

open scoped BigOperators

namespace QBDMathlib.Ch11

variable {V : Type} [Fintype V]

/-- Curvature and action comparison at unit central distance, given the
pre- and post-update balances of the full double-star endpoint supports. -/
theorem curvature_monotonicity
    (site : V → Fin 5) (d₀ d₁ : V → V → ℝ)
    (μ₀ ν₀ μ₁ ν₁ : Distribution V) (p q : Nat) (s L R : ℝ)
    (metric₀ : ∀ x y, μ₀.mass x ≠ 0 → ν₀.mass y ≠ 0 → d₀ x y = doubleStarCost site x y)
    (metric₁ : ∀ x y, μ₁.mass x ≠ 0 → ν₁.mass y ≠ 0 → d₁ x y = doubleStarCost site x y)
    (hs₀ : ∀ x, ν₀.mass x < μ₀.mass x → site x = 0 ∨ site x = 3)
    (ht₀ : ∀ x, μ₀.mass x < ν₀.mass x → site x = 1 ∨ site x = 4)
    (hu₀ : siteBalance site μ₀ ν₀ 0 = s-L)
    (hw₀ : siteBalance site μ₀ ν₀ 2 = 0)
    (hL₀ : siteBalance site μ₀ ν₀ 3 = L)
    (hR₀ : siteBalance site μ₀ ν₀ 4 = -R)
    (hs₁ : ∀ x, ν₁.mass x < μ₁.mass x →
      site x = 0 ∨ site x = 3 ∨ site x = 2 ∧ addedMass q ≤ addedMass p)
    (ht₁ : ∀ x, μ₁.mass x < ν₁.mass x →
      site x = 1 ∨ site x = 4 ∨ site x = 2 ∧ addedMass p < addedMass q)
    (hu₁ : siteBalance site μ₁ ν₁ 0 = s - addedMass p - (L - addedMass p * nonemptyIndicator p))
    (hw₁ : siteBalance site μ₁ ν₁ 2 = addedMass p - addedMass q)
    (hL₁ : siteBalance site μ₁ ν₁ 3 = L - addedMass p * nonemptyIndicator p)
    (hR₁ : siteBalance site μ₁ ν₁ 4 = -(R - addedMass q * nonemptyIndicator q)) :
    1 - W1 d₀ μ₀ ν₀ < 1 - W1 d₁ μ₁ ν₁ ∧
      W1 d₀ μ₀ ν₀ - W1 d₁ μ₁ ν₁ =
        min (addedMass p) (addedMass q) +
          addedMass p * nonemptyIndicator p + addedMass q * nonemptyIndicator q ∧
      2/3 < orientedActionIncrement p q := by
  rw [W1_congr_on_support μ₀ ν₀ metric₀, W1_congr_on_support μ₁ ν₁ metric₁]
  have h₀ := doubleStar_cost_formula site μ₀ ν₀ 0 0 s L R
    (fun x hx => (hs₀ x hx).imp_right Or.inl)
    (fun x hx => (ht₀ x hx).imp_right Or.inl) (by simpa using hu₀)
    (by simpa using hw₀) hL₀ hR₀
  have h₁ := doubleStar_cost_formula site μ₁ ν₁ _ _ s _ _
    hs₁ ht₁ hu₁ hw₁ hL₁ hR₁
  obtain ⟨he, hp⟩ := contraction_identity (addedMass_pos p) (addedMass_pos q)
    (nonemptyIndicator_nonneg p) (nonemptyIndicator_nonneg q) (by simpa using h₀) h₁
  exact ⟨by linarith, he, oriented_action_gt p q⟩

open DoubleStarVertex

private theorem oldLeafMass_nonneg (n : ℕ) : 0 ≤ oldLeafMass n := by
  unfold oldLeafMass
  positivity

private theorem emptyBonus_nonneg (n : ℕ) : 0 ≤ emptyBonus n := by
  unfold emptyBonus
  split <;> norm_num

private theorem old_leaf_total (n : ℕ) : (n : ℝ)*oldLeafMass n = nonemptyIndicator n/3 := by
  by_cases h : n = 0
  · simp [h, nonemptyIndicator]
  · have h' : (n : ℝ) ≠ 0 := by exact_mod_cast h
    simp [oldLeafMass, nonemptyIndicator, h, mul_div_assoc']

private theorem emptyBonus_eq (n : ℕ) : emptyBonus n = 1/3 - nonemptyIndicator n/3 := by
  by_cases h : n = 0 <;> norm_num [emptyBonus, nonemptyIndicator, h]

private theorem new_leaf_total (n : ℕ) :
    (n : ℝ)*addedMass n = nonemptyIndicator n/3 - addedMass n * nonemptyIndicator n := by
  by_cases h : n = 0
  · simp [h, nonemptyIndicator]
  · simpa [nonemptyIndicator, h] using leaves_mass n

theorem orientedDoubleStar_old_W1 (p q : ℕ) :
    let G := orientedDoubleStar p q
    W1 (graphCost G) (causalDistribution G .leftCenter) (causalDistribution G .rightCenter) =
      nonemptyIndicator p/3 + nonemptyIndicator q/3 + 1/3 := by
  classical
  dsimp only
  rw [orientedDoubleStar_cost]
  let μ := causalDistribution (orientedDoubleStar p q) .leftCenter
  let ν := causalDistribution (orientedDoubleStar p q) .rightCenter
  have hp := oldLeafMass_nonneg p
  have hq := oldLeafMass_nonneg q
  have hpc := emptyBonus_nonneg p
  have hqc := emptyBonus_nonneg q
  have h := doubleStar_cost_formula oldSite μ ν 0 0 (1/3)
    (nonemptyIndicator p/3) (nonemptyIndicator q/3) ?_ ?_ ?_ ?_ ?_ ?_
  · simpa using h
  · intro x hx
    cases x <;> norm_num [μ, ν, old_star_mass, oldStarMass, oldSite] at hx ⊢ <;> linarith
  · intro x hx
    cases x <;> norm_num [μ, ν, old_star_mass, oldStarMass, oldSite] at hx ⊢ <;> linarith
  · simp [siteBalance, sum_vertices, oldSite, μ, ν, old_star_mass, oldStarMass, emptyBonus_eq]
  · simp [siteBalance, sum_vertices, oldSite]
  · simp [siteBalance, sum_vertices, oldSite, μ, ν, old_star_mass, oldStarMass,
      nsmul_eq_mul, old_leaf_total]
  · simp [siteBalance, sum_vertices, oldSite, μ, ν, old_star_mass, oldStarMass,
      nsmul_eq_mul, old_leaf_total]

theorem orientedDoubleStar_new_W1 (p q : ℕ) :
    let G := nucleatedDoubleStar p q
    W1 (graphCost G) (causalDistribution G (some .leftCenter))
        (causalDistribution G (some .rightCenter)) =
      (nonemptyIndicator p/3 - addedMass p * nonemptyIndicator p) +
      (nonemptyIndicator q/3 - addedMass q * nonemptyIndicator q) + 1/3 -
      min (addedMass p) (addedMass q) := by
  classical
  dsimp only
  rw [nucleatedDoubleStar_cost]
  let μ := causalDistribution (nucleatedDoubleStar p q) (some .leftCenter)
  let ν := causalDistribution (nucleatedDoubleStar p q) (some .rightCenter)
  have hp := (addedMass_pos p).le
  have hq := (addedMass_pos q).le
  rw [← new_leaf_total p, ← new_leaf_total q]
  refine doubleStar_cost_formula newSite μ ν (addedMass p) (addedMass q) (1/3)
    ((p : ℝ)*addedMass p) ((q : ℝ)*addedMass q) ?_ ?_ ?_ ?_ ?_ ?_
  · intro x hx
    rcases x with (_ | _ | _ | _) <;>
      simp [μ, ν, new_star_mass, newStarMass, oldStarMass, newSite, oldSite] at hx ⊢ <;> linarith
  · intro x hx
    rcases x with (_ | _ | _ | _) <;>
      simp [μ, ν, new_star_mass, newStarMass, oldStarMass, newSite, oldSite] at hx ⊢ <;> linarith
  · simp [siteBalance, Fintype.sum_option, sum_vertices, newSite, oldSite, μ, ν, new_star_mass,
      newStarMass, oldStarMass]
    linarith [leaves_mass p]
  · simp [siteBalance, Fintype.sum_option, sum_vertices, newSite, oldSite, μ, ν, new_star_mass, newStarMass]
  · simp [siteBalance, Fintype.sum_option, sum_vertices, newSite, oldSite, μ, ν, new_star_mass,
      newStarMass, oldStarMass, nsmul_eq_mul]
  · simp [siteBalance, Fintype.sum_option, sum_vertices, newSite, oldSite, μ, ν, new_star_mass,
      newStarMass, oldStarMass, nsmul_eq_mul]

theorem orientedDoubleStar_curvature_monotonicity (p q : ℕ) :
    let G₀ := orientedDoubleStar p q
    let G₁ := nucleate G₀ (centerEdge p q)
    let W₀ := W1 (graphCost G₀) (causalDistribution G₀ .leftCenter) (causalDistribution G₀ .rightCenter)
    let W₁ := W1 (graphCost G₁) (causalDistribution G₁ (some .leftCenter))
      (causalDistribution G₁ (some .rightCenter))
    curvature (graphCost G₀) (causalDistribution G₀) .leftCenter .rightCenter <
        curvature (graphCost G₁) (causalDistribution G₁) (some .leftCenter) (some .rightCenter) ∧
      W₀ - W₁ = min (addedMass p) (addedMass q) + addedMass p * nonemptyIndicator p +
        addedMass q * nonemptyIndicator q ∧ 0 < W₀ - W₁ := by
  dsimp only
  have h₀ := orientedDoubleStar_old_W1 p q
  have h₁ := orientedDoubleStar_new_W1 p q
  obtain ⟨he, hg⟩ := contraction_identity (addedMass_pos p) (addedMass_pos q)
    (nonemptyIndicator_nonneg p) (nonemptyIndicator_nonneg q) h₀ h₁
  refine ⟨?_, he, hg⟩
  have oldUnit : graphCost (orientedDoubleStar p q) .leftCenter .rightCenter = 1 := by
    simp [graphCost, (orientedDoubleStar p q).distance_edge (centerEdge p q)]
  have newUnit : graphCost (nucleatedDoubleStar p q) (some .leftCenter) (some .rightCenter) = 1 := by
    unfold graphCost
    rw [nucleation_preserves_old_distance _ (centerEdge p q),
      (orientedDoubleStar p q).distance_edge (centerEdge p q)]
    norm_num
  unfold curvature
  change 1 - _ / graphCost (orientedDoubleStar p q) .leftCenter .rightCenter <
    1 - _ / graphCost (nucleatedDoubleStar p q) (some .leftCenter) (some .rightCenter)
  rw [oldUnit, newUnit, div_one, div_one]
  exact sub_lt_sub_left (sub_pos.mp hg) _

theorem orientedDoubleStar_action_increment (p q : ℕ) :
    let G₀ := orientedDoubleStar p q
    let G₁ := nucleate G₀ (centerEdge p q)
    let ΔS := action G₁ (graphCost G₁) (causalDistribution G₁) -
      action G₀ (graphCost G₀) (causalDistribution G₀)
    ΔS = orientedActionIncrement p q ∧ 2/3 < ΔS := by
  dsimp only
  let k₀ := curvature (graphCost (orientedDoubleStar p q)) (causalDistribution (orientedDoubleStar p q))
  let k₁ := curvature (graphCost (nucleatedDoubleStar p q)) (causalDistribution (nucleatedDoubleStar p q))
  have hg : k₁ (some .leftCenter) (some .rightCenter) - k₀ .leftCenter .rightCenter =
      min (addedMass p) (addedMass q) +
        nonemptyIndicator p * addedMass p + nonemptyIndicator q * addedMass q := by
    have h₀ : graphCost (orientedDoubleStar p q) .leftCenter .rightCenter = 1 := by
      simp [graphCost, (orientedDoubleStar p q).distance_edge (centerEdge p q)]
    have h₁ : graphCost (nucleatedDoubleStar p q) (some .leftCenter) (some .rightCenter) = 1 := by
      unfold graphCost
      rw [nucleation_preserves_old_distance _ (centerEdge p q),
        (orientedDoubleStar p q).distance_edge (centerEdge p q)]
      norm_num
    dsimp only [k₀, k₁, curvature]
    rw [h₀, h₁, div_one, div_one]
    have hc := (orientedDoubleStar_curvature_monotonicity p q).2.1
    linarith
  have hi := orientedDoubleStar_incoming_increment p q
  have ho := orientedDoubleStar_outgoing_increment p q
  obtain ⟨hv, hw⟩ := orientedDoubleStar_fresh_curvatures p q
  have h := action_from_edge_contributions p q _ _ _ _ _ hg hi ho hv hw
  have he : action (nucleatedDoubleStar p q) (graphCost (nucleatedDoubleStar p q))
        (causalDistribution (nucleatedDoubleStar p q)) -
      action (orientedDoubleStar p q) (graphCost (orientedDoubleStar p q))
        (causalDistribution (orientedDoubleStar p q)) = orientedActionIncrement p q := by
    have heq := h.1
    simp only [Finset.sum_sub_distrib] at heq
    unfold action
    rw [orientedDoubleStar_new_action, orientedDoubleStar_old_action]
    change (k₁ _ _ + _ + _ + k₁ _ _ + k₁ _ _) - (k₀ _ _ + _ + _) = _
    linear_combination heq
  exact ⟨he, he ▸ oriented_action_gt p q⟩

end QBDMathlib.Ch11
