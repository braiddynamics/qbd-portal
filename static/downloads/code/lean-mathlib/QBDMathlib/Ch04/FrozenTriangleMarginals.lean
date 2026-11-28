import QBDMathlib.Ch04.FrozenTickKernel

open QBD QBD.Ch02 QBD.Ch04
open scoped Classical

namespace QBDMathlib.Ch04

noncomputable section

variable {N : ℕ}

def additionSiteEdge {G : TimestampedGraph (Fin N)} (a : AdditionSite G) : Edge (Fin N) :=
  (a.val.2.2, a.val.1)

theorem addition_site_edge_injective (G : TimestampedGraph (Fin N)) :
    Function.Injective (additionSiteEdge (G := G)) := by
  rintro ⟨⟨v, w, u⟩, ha⟩ ⟨⟨v', w', u'⟩, hb⟩ eq
  have ueq : u = u' := congrArg Prod.fst eq
  have veq : v = v' := congrArg Prod.snd eq
  subst u'
  subst v'
  have middle : w' = w := ha.1.2.2 w' ⟨hb.1.1.2.2.2.1, hb.1.1.2.2.2.2⟩
  subst w'
  rfl

def HasAdditionSite (G : TimestampedGraph (Fin N)) (e : Edge (Fin N)) : Prop :=
  ∃ a : AdditionSite G, additionSiteEdge a = e

/-- The effective Bernoulli parameter on a directed pair. Fresh pairs without a site have parameter zero. -/
def frozenAdditionChance (G : TimestampedGraph (Fin N)) (μ : ℝ) (e : Edge (Fin N)) : ℝ := by
  classical
  exact if h : HasAdditionSite G e then
    let a := h.choose
    weightedAddition G μ a.val.1 a.val.2.1 a.val.2.2
    else 0

theorem frozen_addition_chance_at_site (G : TimestampedGraph (Fin N)) (μ : ℝ) (a : AdditionSite G) :
    frozenAdditionChance G μ (additionSiteEdge a) =
      weightedAddition G μ a.val.1 a.val.2.1 a.val.2.2 := by
  classical
  let present : HasAdditionSite G (additionSiteEdge a) := ⟨a, rfl⟩
  have chosen : present.choose = a := addition_site_edge_injective G present.choose_spec
  unfold frozenAdditionChance
  rw [dif_pos present, chosen]

theorem frozen_addition_chance_of_no_site (G : TimestampedGraph (Fin N)) (μ : ℝ) {e : Edge (Fin N)}
    (absent : ¬ HasAdditionSite G e) : frozenAdditionChance G μ e = 0 := by
  classical
  simp [frozenAdditionChance, absent]

def frozenDeletionChance (G : TimestampedGraph (Fin N)) (μ catalyst : ℝ)
    (c : TriangleSite G) : ℝ :=
  weightedDeletion G μ catalyst c.val.1 c.val.2.1 c.val.2.2

def missingFrozenEdges (G : TimestampedGraph (Fin N)) (T : Finset (Edge (Fin N))) :
    Finset (Edge (Fin N)) := T.filter fun e => !G.E e

def frozenTriangleOverlap (G : TimestampedGraph (Fin N)) (T : Finset (Edge (Fin N)))
    (c : TriangleSite G) : ℕ :=
  (Finset.univ.filter fun j => triangleCoordinate c.val j ∈ T).card

def birthTrialAllowed {G : TimestampedGraph (Fin N)} (M : Finset (Edge (Fin N)))
    (a : AdditionSite G) (b : Bool) : Prop :=
  (additionSiteEdge a ∈ M → b = true) ∧ ((additionSiteEdge a).swap ∈ M → b = false)

def deletionTrialAllowed {G : TimestampedGraph (Fin N)} (T : Finset (Edge (Fin N)))
    (c : TriangleSite G) : Option (Fin 3) → Prop
  | none => True
  | some j => triangleCoordinate c.val j ∉ T

private instance deletionTrialAllowedDecidable {G : TimestampedGraph (Fin N)}
    (T : Finset (Edge (Fin N))) (c : TriangleSite G) : DecidablePred (deletionTrialAllowed T c)
  | none => isTrue True.intro
  | some j => inferInstanceAs (Decidable (triangleCoordinate c.val j ∉ T))

theorem frozen_edge_present (G : TimestampedGraph (Fin N)) (ξ : FrozenTickOutcome G)
    (e : Edge (Fin N)) :
    (realizeFrozenTick G ξ).edges e ↔
      (G.edges e ∨ (frozenAdditions G ξ e ∧ ¬ frozenAdditions G ξ e.swap)) ∧
        ¬ frozenDeletions G ξ e := by
  classical
  let P := evolutionEdges G.edges (retainedAdditions (frozenAdditions G ξ)) (frozenDeletions G ξ) e
  change @decide P (Classical.propDecidable P) = true ↔ P
  exact ⟨@of_decide_eq_true P (Classical.propDecidable P),
    @decide_eq_true P (Classical.propDecidable P)⟩

/-- The four-stage realization preserves all required edges precisely when every
required chord is retained and every old triangle's deletion decision avoids them. -/
theorem frozen_all_edges_present_iff (G : TimestampedGraph (Fin N)) (ξ : FrozenTickOutcome G)
    (T : Finset (Edge (Fin N)))
    (eligible : ∀ e ∈ missingFrozenEdges G T, HasAdditionSite G e) :
    (∀ e ∈ T, (realizeFrozenTick G ξ).edges e) ↔
      (∀ a, birthTrialAllowed (missingFrozenEdges G T) a (ξ.1 a)) ∧
      ∀ c, deletionTrialAllowed T c (ξ.2 c) := by
  classical
  have missing (e : Edge (Fin N)) : e ∈ missingFrozenEdges G T ↔ e ∈ T ∧ ¬ G.edges e := by
    cases state : G.E e <;> simp [missingFrozenEdges, TimestampedGraph.edges, state]
  constructor
  · intro remains
    have kept (e : Edge (Fin N)) (h : e ∈ missingFrozenEdges G T) :
        frozenAdditions G ξ e ∧ ¬ frozenAdditions G ξ e.swap := by
      have he := (missing e).mp h
      exact ((frozen_edge_present G ξ e).mp (remains e he.1)).1.resolve_left he.2
    refine ⟨fun a => ⟨?_, ?_⟩, ?_⟩
    · intro m
      obtain ⟨a', selected, same⟩ := (kept (additionSiteEdge a) m).1
      exact (addition_site_edge_injective G same) ▸ selected
    · intro m
      cases bit : ξ.1 a with
      | false => rfl
      | true =>
        exact False.elim ((kept (additionSiteEdge a).swap m).2
          ⟨a, bit, by simp [additionSiteEdge, Prod.swap]⟩)
    · intro site
      cases h : ξ.2 site with
      | none => trivial
      | some j =>
        intro present
        exact ((frozen_edge_present G ξ _).mp (remains _ present)).2 ⟨site, j, h, rfl⟩
  · rintro ⟨birth, deletion⟩ e he
    apply (frozen_edge_present G ξ e).mpr
    refine ⟨?_, ?_⟩
    · by_cases old : G.edges e
      · exact Or.inl old
      · have em := (missing e).mpr ⟨he, old⟩
        obtain ⟨a, rfl⟩ := eligible e em
        refine Or.inr ⟨⟨a, (birth a).1 em, rfl⟩, ?_⟩
        rintro ⟨a', selected, eq⟩
        change additionSiteEdge a' = (additionSiteEdge a).swap at eq
        have swapped : (additionSiteEdge a').swap = additionSiteEdge a := by rw [eq, Prod.swap_swap]
        have rejected := (birth a').2 (swapped.symm ▸ em)
        rw [selected] at rejected
        contradiction
    · rintro ⟨c, j, selected, rfl⟩
      have avoids := deletion c
      rw [selected] at avoids
      exact avoids he

private theorem prod_over_trial_image {A E : Type*} [Fintype A] [DecidableEq E]
    (edge : A → E) (injective : Function.Injective edge) (M : Finset E) (factor : E → ℝ)
    (unit : ∀ e ∈ M, (¬ ∃ a, edge a = e) → factor e = 1) :
    (∏ a, if edge a ∈ M then factor (edge a) else 1) = ∏ e ∈ M, factor e := by
  classical
  let s : Finset A := Finset.univ.filter fun a => edge a ∈ M
  have within : s.image edge ⊆ M := by
    rintro e he
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp he
    exact (Finset.mem_filter.mp ha).2
  calc
    _ = ∏ a ∈ s, factor (edge a) := (Finset.prod_filter _ _).symm
    _ = ∏ e ∈ s.image edge, factor e :=
      (Finset.prod_image (fun _ _ _ _ h => injective h)).symm
    _ = _ := Finset.prod_subset within fun e he outside => unit e he fun ⟨a, ha⟩ =>
      outside (Finset.mem_image.mpr ⟨a, Finset.mem_filter.mpr ⟨Finset.mem_univ _, ha.symm ▸ he⟩, ha⟩)

theorem frozen_birth_marginal (G : TimestampedGraph (Fin N)) (μ : ℝ) (mu : 0 ≤ μ)
    (M : Finset (Edge (Fin N))) (eligible : ∀ e ∈ M, HasAdditionSite G e)
    (noReverse : ∀ e ∈ M, e.swap ∉ M) :
    (∑ bits, if ∀ a, birthTrialAllowed M a (bits a) then (frozenAdditionLaw G μ mu).weight bits
      else 0) =
    ∏ e ∈ M, frozenAdditionChance G μ e * (1 - frozenAdditionChance G μ e.swap) := by
  classical
  unfold frozenAdditionLaw
  rw [independent_event_mass (O := fun _ => Bool) (frozenAdditionTrial G μ mu) (birthTrialAllowed M)]
  let p := frozenAdditionChance G μ
  have coordinate (a : AdditionSite G) :
      (∑ b : Bool, if birthTrialAllowed M a b then (frozenAdditionTrial G μ mu a).weight b else 0) =
      (if additionSiteEdge a ∈ M then p (additionSiteEdge a) else 1) *
      (if (additionSiteEdge a).swap ∈ M then 1 - p (additionSiteEdge a) else 1) := by
    rw [Fintype.sum_bool]
    simp only [frozen_addition_trial_weight, p, frozen_addition_chance_at_site]
    by_cases first : additionSiteEdge a ∈ M
    · simp [birthTrialAllowed, first, noReverse _ first]
    · by_cases second : (additionSiteEdge a).swap ∈ M
      · simp [birthTrialAllowed, first, second]
      · simp [birthTrialAllowed, first, second]
  simp_rw [coordinate]
  rw [Finset.prod_mul_distrib, Finset.prod_mul_distrib]
  congr 1
  · apply prod_over_trial_image additionSiteEdge (addition_site_edge_injective G)
    intro e he no
    exact False.elim (no (eligible e he))
  · have swapped : Function.Injective (fun a : AdditionSite G => (additionSiteEdge a).swap) := by
      intro a b h
      apply addition_site_edge_injective G
      simpa only [Prod.swap_swap] using congrArg Prod.swap h
    simpa only [Prod.swap_swap] using
      prod_over_trial_image (fun a : AdditionSite G => (additionSiteEdge a).swap) swapped M
        (fun e => 1 - p e.swap) (fun e _ absent => by
          have no : ¬ HasAdditionSite G e.swap := by
            rintro ⟨a, h⟩
            exact absent ⟨a, by simpa only [Prod.swap_swap] using congrArg Prod.swap h⟩
          simp [p, frozen_addition_chance_of_no_site G μ no])

theorem frozen_retention_marginal (G : TimestampedGraph (Fin N)) (μ catalyst : ℝ)
    (cat : 0 ≤ catalyst) (T : Finset (Edge (Fin N))) :
    (∑ choices, if ∀ c, deletionTrialAllowed T c (choices c)
      then (frozenDeletionLaw G μ catalyst cat).weight choices else 0) =
      ∏ c : TriangleSite G, (1 - frozenDeletionChance G μ catalyst c *
        (frozenTriangleOverlap G T c : ℝ) / 3) := by
  classical
  unfold frozenDeletionLaw
  rw [independent_event_mass (O := fun _ => Option (Fin 3)) (frozenDeletionTrial G μ catalyst cat)
    (deletionTrialAllowed T)]
  apply Finset.prod_congr rfl
  intro c _
  let q := frozenDeletionChance G μ catalyst c
  rw [Fintype.sum_option]
  simp only [frozen_deletion_trial_weight, triangleDeletionWeight]
  change (1 - q) + (∑ j : Fin 3, if triangleCoordinate c.val j ∉ T then q / 3 else 0) = _
  rw [← Finset.sum_filter]
  let hit : Finset (Fin 3) := Finset.univ.filter fun j => triangleCoordinate c.val j ∈ T
  let safe : Finset (Fin 3) := Finset.univ.filter fun j => triangleCoordinate c.val j ∉ T
  have counts : hit.card + safe.card = 3 := by
    dsimp only [hit, safe]
    rw [Finset.card_filter_add_card_filter_not, Finset.card_univ, Fintype.card_fin]
  have castCounts : (hit.card : ℝ) + safe.card = 3 := by exact_mod_cast counts
  change (1 - q) + (∑ _ ∈ safe, q / 3) = 1 - q * (hit.card : ℝ) / 3
  rw [Finset.sum_const, nsmul_eq_mul]
  rw [show (safe.card : ℝ) = 3 - hit.card by linarith]
  ring

/-- The product sampler and the deterministic realization give the birth times
retention marginal for any group of required edges with no missing reciprocal pair. -/
theorem frozen_required_edges_marginal (G : TimestampedGraph (Fin N)) (μ catalyst : ℝ)
    (mu : 0 ≤ μ) (cat : 0 ≤ catalyst) (T : Finset (Edge (Fin N)))
    (eligible : ∀ e ∈ missingFrozenEdges G T, HasAdditionSite G e)
    (noReverse : ∀ e ∈ missingFrozenEdges G T, e.swap ∉ missingFrozenEdges G T) :
    (∑ ξ : FrozenTickOutcome G, if ∀ e ∈ T, (realizeFrozenTick G ξ).edges e
      then (frozenTickLaw G μ catalyst mu cat).weight ξ else 0) =
    (∏ e ∈ missingFrozenEdges G T,
      frozenAdditionChance G μ e * (1 - frozenAdditionChance G μ e.swap)) *
    ∏ c : TriangleSite G, (1 - frozenDeletionChance G μ catalyst c *
      (frozenTriangleOverlap G T c : ℝ) / 3) := by
  classical
  let A := frozenAdditionLaw G μ mu
  let D := frozenDeletionLaw G μ catalyst cat
  let allowedA := fun bits : AdditionSite G → Bool => ∀ a, birthTrialAllowed (missingFrozenEdges G T) a (bits a)
  let allowedD := fun choices : TriangleSite G → Option (Fin 3) => ∀ c, deletionTrialAllowed T c (choices c)
  rw [← frozen_birth_marginal G μ mu _ eligible noReverse, ← frozen_retention_marginal G μ catalyst cat]
  rw [Fintype.sum_prod_type, Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro bits _
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro choices _
  have iff := frozen_all_edges_present_iff G (bits, choices) T eligible
  change (∀ e ∈ T, (realizeFrozenTick G (bits, choices)).edges e) ↔
    allowedA bits ∧ allowedD choices at iff
  change (if ∀ e ∈ T, (realizeFrozenTick G (bits, choices)).edges e
    then A.weight bits * D.weight choices else 0) =
      (if allowedA bits then A.weight bits else 0) * (if allowedD choices then D.weight choices else 0)
  by_cases first : allowedA bits
  · by_cases second : allowedD choices
    · rw [if_pos (iff.mpr ⟨first, second⟩), if_pos first, if_pos second]
    · rw [if_neg (fun h => second (iff.mp h).2), if_neg second, mul_zero]
  · rw [if_neg (fun h => first (iff.mp h).1), if_neg first, zero_mul]

end

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.addition_site_edge_injective
#print axioms QBDMathlib.Ch04.frozen_all_edges_present_iff
#print axioms QBDMathlib.Ch04.frozen_birth_marginal
#print axioms QBDMathlib.Ch04.frozen_retention_marginal
#print axioms QBDMathlib.Ch04.frozen_required_edges_marginal
