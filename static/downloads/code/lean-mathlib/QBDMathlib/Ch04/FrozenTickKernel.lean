module

public import QBDMathlib.Ch04.L4_5_6_AdditionProbability
public import QBDMathlib.Ch04.L4_5_7_DeletionProbability
public import QBDMathlib.Ch04.L4_6_3_EuclideanTransitionMeasure
public import QBD.Ch04.FrozenTick
public import QBD.Ch04.L4_6_6_ExactUnpumpedQuiescence
public import QBD.Ch04.L4_6_8_CommonHeightShiftEquivariance

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

noncomputable section

variable {N : ℕ}

instance additionSiteFintype (G : TimestampedGraph (Fin N)) : Fintype (AdditionSite G) :=
  Fintype.ofFinite _

instance triangleSiteFintype (G : TimestampedGraph (Fin N)) : Fintype (TriangleSite G) :=
  Fintype.ofFinite _

instance additionSiteDecidableEq (G : TimestampedGraph (Fin N)) : DecidableEq (AdditionSite G) :=
  Classical.decEq _

instance triangleSiteDecidableEq (G : TimestampedGraph (Fin N)) : DecidableEq (TriangleSite G) :=
  Classical.decEq _

def additionTrial (p : ℝ) (p₀ : 0 ≤ p) (p₁ : p ≤ 1) : FiniteLaw Bool :=
  ⟨fun b => if b then p else 1 - p, fun b => by cases b <;> simp [p₀, p₁],
    by rw [Fintype.sum_bool]; simp⟩

def deletionTrial (q : ℝ) (q₀ : 0 ≤ q) (q₁ : q ≤ 1) : FiniteLaw (Option (Fin 3)) :=
  ⟨triangleDeletionWeight q, (triangle_deletion_law q q₀ q₁).1, (triangle_deletion_law q q₀ q₁).2⟩

/-- The return chord proposed by a frozen addition site. -/
def additionSiteEdge {G : TimestampedGraph (Fin N)} (a : AdditionSite G) : Edge (Fin N) :=
  (a.val.2.2, a.val.1)

def frozenAdditionTrial (G : TimestampedGraph (Fin N)) (μ : ℝ) (mu : 0 ≤ μ)
    (a : AdditionSite G) : FiniteLaw Bool :=
    let p := weightedAddition G μ a.val.1 a.val.2.1 a.val.2.2
    have bound : 0 < p ∧ p ≤ 1 := addition_probability_bounds mu (by positivity)
    additionTrial p bound.1.le bound.2

def frozenDeletionTrial (G : TimestampedGraph (Fin N)) (μ catalyst : ℝ) (cat : 0 ≤ catalyst)
    (c : TriangleSite G) : FiniteLaw (Option (Fin 3)) :=
    let q := weightedDeletion G μ catalyst c.val.1 c.val.2.1 c.val.2.2
    have bound : 0 < q ∧ q ≤ 1 := deletion_probability_bounds cat (by positivity)
    deletionTrial q bound.1.le bound.2

def frozenAdditionLaw (G : TimestampedGraph (Fin N)) (μ : ℝ) (mu : 0 ≤ μ) :
    FiniteLaw (AdditionSite G → Bool) :=
  independentLaw (frozenAdditionTrial G μ mu)

def frozenDeletionLaw (G : TimestampedGraph (Fin N)) (μ catalyst : ℝ) (cat : 0 ≤ catalyst) :
    FiniteLaw (TriangleSite G → Option (Fin 3)) :=
  independentLaw (frozenDeletionTrial G μ catalyst cat)

theorem frozen_addition_trial_weight (G : TimestampedGraph (Fin N)) (μ : ℝ) (mu : 0 ≤ μ)
    (a : AdditionSite G) (b : Bool) :
    (frozenAdditionTrial G μ mu a).weight b =
      if b then weightedAddition G μ a.val.1 a.val.2.1 a.val.2.2
      else 1 - weightedAddition G μ a.val.1 a.val.2.1 a.val.2.2 := rfl

theorem frozen_deletion_trial_weight (G : TimestampedGraph (Fin N)) (μ catalyst : ℝ) (cat : 0 ≤ catalyst)
    (c : TriangleSite G) (j : Option (Fin 3)) :
    (frozenDeletionTrial G μ catalyst cat c).weight j =
      triangleDeletionWeight (weightedDeletion G μ catalyst c.val.1 c.val.2.1 c.val.2.2) j := rfl

/-- Pre-tick proposals are sampled independently, including the one-edge choice of each triangle. -/
def frozenTickLaw (G : TimestampedGraph (Fin N)) (μ catalyst : ℝ) (mu : 0 ≤ μ) (cat : 0 ≤ catalyst) :
    FiniteLaw (FrozenTickOutcome G) := by
  let a := frozenAdditionLaw G μ mu
  let d := frozenDeletionLaw G μ catalyst cat
  exact ⟨fun ξ => a.weight ξ.1 * d.weight ξ.2,
    fun ξ => mul_nonneg (a.nonneg ξ.1) (d.nonneg ξ.2), by
      rw [Fintype.sum_prod_type]
      simp_rw [← Finset.mul_sum, d.total, mul_one]
      exact a.total⟩

abbrev FrozenSuccessor (G : TimestampedGraph (Fin N)) := Set.range (realizeFrozenTick G)

instance frozenSuccessorFintype (G : TimestampedGraph (Fin N)) : Fintype (FrozenSuccessor G) :=
  (Set.finite_range (realizeFrozenTick G)).fintype

/-- The row kernel is the normalized pushforward on realized successors. -/
def frozenTickKernel (G : TimestampedGraph (Fin N)) (μ catalyst : ℝ) (mu : 0 ≤ μ) (cat : 0 ≤ catalyst) :
    FiniteLaw (FrozenSuccessor G) := by
  classical
  let f := fun ξ => (⟨realizeFrozenTick G ξ, ⟨ξ, rfl⟩⟩ : FrozenSuccessor G)
  let law := frozenTickLaw G μ catalyst mu cat
  exact ⟨pushWeight f law.weight, pushforward_nonnegative f law, pushforward_normalized f law⟩

theorem frozen_tick_kernel_normalized (G : TimestampedGraph (Fin N)) (μ catalyst : ℝ)
    (mu : 0 ≤ μ) (cat : 0 ≤ catalyst) : ∑ g, (frozenTickKernel G μ catalyst mu cat).weight g = 1 :=
  (frozenTickKernel G μ catalyst mu cat).total

theorem finite_kernel_quiescent {V Ω C : Type} [Fintype Ω]
    (law : FiniteLaw Ω) (E eligible : Edge V → Prop) (selected deleted : Ω → Edge V → Prop)
    (addLegal : ∀ ω, IsLegalAdditionSet E (selected ω))
    (delLegal : ∀ ω, IsLegalDeletionSet E (deleted ω))
    (trigger : C → ∃ ω e, 0 < law.weight ω ∧ deleted ω e)
    (triangleFree : (C → False) → ∀ ω, 0 < law.weight ω →
      (∀ e, selected ω e ↔ retainedAdditions eligible e) ∧ (∀ e, ¬ deleted ω e)) :
    @pushWeight _ _ _ (Classical.decEq _) (fun ω => evolutionEdges E (selected ω) (deleted ω))
      law.weight E = 1 ↔ ((C → False) ∧ ∀ e, eligible e → eligible (e.2, e.1)) := by
  classical
  have supported : ∃ ω, 0 < law.weight ω := by
    by_contra! none
    have allZero (ω : Ω) : law.weight ω = 0 := le_antisymm (none ω) (law.nonneg ω)
    have total := law.total
    simp [allZero] at total
  rw [pushforward_eq_one_iff]
  have equal (ω : Ω) :
      evolutionEdges E (selected ω) (deleted ω) = E ↔
        ∀ e, evolutionEdges E (selected ω) (deleted ω) e ↔ E e :=
    ⟨fun eq e => Iff.of_eq (congrFun eq e), fun iff => funext fun e => propext (iff e)⟩
  simp_rw [equal]
  exact exact_unpumped_quiescence (fun ω => 0 < law.weight ω) selected deleted
    addLegal delLegal supported trigger triangleFree

theorem frozen_site_trial_weights_positive (G : TimestampedGraph (Fin N)) (μ catalyst : ℝ)
    (mu : 0 ≤ μ) (cat : 0 ≤ catalyst) :
    (∀ a : AdditionSite G, 0 < (frozenAdditionTrial G μ mu a).weight true) ∧
    (∀ (c : TriangleSite G) (j : Fin 3), 0 < (frozenDeletionTrial G μ catalyst cat c).weight (some j)) := by
  constructor
  · intro a
    rw [frozen_addition_trial_weight]
    exact (addition_probability_bounds mu (by positivity)).1
  · intro c j
    rw [frozen_deletion_trial_weight]
    exact div_pos (deletion_probability_bounds cat (by positivity)).1 (by norm_num)

private theorem vertex_stress_eq_zero_of_no_triangle_sites (G : TimestampedGraph (Fin N))
    (none : TriangleSite G → False) (v : Fin N) : vertexStress G v = 0 := by
  have empty (w : Fin N) : canonicalTrianglesThrough G.E w = [] := by
    apply List.eq_nil_iff_forall_not_mem.mpr
    rintro ⟨a, b⟩ h
    obtain ⟨aw, wb, ba, leastW, leastB, wbNe⟩ :=
      ((canonical_triangles_spec G.E w).2 a b).mp h
    exact none ⟨(a, w, b), ⟨⟨leastW.ne, leastB.ne, wbNe⟩,
      ⟨⟨leastW.ne, wbNe, leastB.ne, aw, wb⟩, ba⟩⟩, leastW, leastB⟩
  simp [vertexStress, empty, finSum]

private theorem all_addition_sites_fire_of_no_triangle_sites (G : TimestampedGraph (Fin N))
    (μ catalyst : ℝ) (mu : 0 ≤ μ) (cat : 0 ≤ catalyst) (none : TriangleSite G → False)
    (ξ : FrozenTickOutcome G) (positive : 0 < (frozenTickLaw G μ catalyst mu cat).weight ξ)
    (a : AdditionSite G) : ξ.1 a = true := by
  cases bit : ξ.1 a
  · have p : weightedAddition G μ a.val.1 a.val.2.1 a.val.2.2 = 1 := by
      simp [weightedAddition, additionProbability, additionTension, additionStress,
        vertex_stress_eq_zero_of_no_triangle_sites G none]
    have zero : (frozenAdditionLaw G μ mu).weight ξ.1 = 0 := by
      change (∏ a', (frozenAdditionTrial G μ mu a').weight (ξ.1 a')) = 0
      exact Finset.prod_eq_zero (Finset.mem_univ a) (by simp [bit, frozen_addition_trial_weight, p])
    change 0 < (frozenAdditionLaw G μ mu).weight ξ.1 *
      (frozenDeletionLaw G μ catalyst cat).weight ξ.2 at positive
    simp [zero] at positive
  · rfl

theorem frozen_tick_kernel_quiescent (G : TimestampedGraph (Fin N)) (_causal : CausalAdjacency G.E)
    (μ catalyst : ℝ) (mu : 0 ≤ μ) (cat : 0 ≤ catalyst) :
    (∀ ξ : FrozenTickOutcome G, 0 < (frozenTickLaw G μ catalyst mu cat).weight ξ →
      (realizeFrozenTick G ξ).E = G.E) ↔
      (IsEmpty (TriangleSite G) ∧
        ∀ a : AdditionSite G, ∃ a' : AdditionSite G, additionSiteEdge a' = (additionSiteEdge a).swap) := by
  classical
  let eligible : Edge (Fin N) → Prop := fun e => ∃ a : AdditionSite G, additionSiteEdge a = e
  let selected := fun ξ => retainedAdditions (frozenAdditions G ξ)
  let deleted := frozenDeletions G
  let law := frozenTickLaw G μ catalyst mu cat
  have addLegal (ξ : FrozenTickOutcome G) : IsLegalAdditionSet G.edges (selected ξ) :=
    fun e h => frozen_additions_absent G ξ e h.1
  have trigger (c : TriangleSite G) : ∃ ξ e, 0 < law.weight ξ ∧ deleted ξ e := by
    let ξ : FrozenTickOutcome G := (fun _ => true, fun _ => some 0)
    refine ⟨ξ, triangleCoordinate c.val 0, ?_, ⟨c, 0, rfl, rfl⟩⟩
    obtain ⟨addPos, delPos⟩ := frozen_site_trial_weights_positive G μ catalyst mu cat
    change 0 < (∏ a, (frozenAdditionTrial G μ mu a).weight true) *
      (∏ c, (frozenDeletionTrial G μ catalyst cat c).weight (some 0))
    exact mul_pos (Finset.prod_pos (fun a _ => addPos a)) (Finset.prod_pos (fun c _ => delPos c 0))
  have triangleFree (none : TriangleSite G → False) (ξ : FrozenTickOutcome G)
      (positive : 0 < law.weight ξ) :
      (∀ e, selected ξ e ↔ retainedAdditions eligible e) ∧ (∀ e, ¬ deleted ξ e) := by
    have adds (e : Edge (Fin N)) : frozenAdditions G ξ e ↔ eligible e :=
      ⟨fun ⟨a, _, eq⟩ => ⟨a, eq⟩, fun ⟨a, eq⟩ =>
        ⟨a, all_addition_sites_fire_of_no_triangle_sites G μ catalyst mu cat none ξ positive a, eq⟩⟩
    exact ⟨fun e => and_congr (adds e) (not_congr (adds e.swap)), fun _ ⟨c, _⟩ => none c⟩
  let evolve := fun ξ => evolutionEdges G.edges (selected ξ) (deleted ξ)
  have support := @pushforward_eq_one_iff _ _ _ (Classical.decEq _) evolve law G.edges
  have fixed := support.symm.trans (finite_kernel_quiescent law G.edges eligible selected deleted addLegal
    (frozen_deletions_present G) trigger triangleFree)
  have same (ξ : FrozenTickOutcome G) :
      (realizeFrozenTick G ξ).E = G.E ↔ evolve ξ = G.edges := by
    have bit (e : Edge (Fin N)) : (realizeFrozenTick G ξ).edges e ↔ evolve ξ e := by
      let P := evolve ξ e
      change @decide P (Classical.propDecidable P) = true ↔ P
      exact ⟨@of_decide_eq_true P (Classical.propDecidable P),
        @decide_eq_true P (Classical.propDecidable P)⟩
    constructor
    · intro eq
      funext e
      apply propext
      exact (bit e).symm.trans (Iff.of_eq (congrArg (· = true) (congrFun eq e)))
    · intro eq
      funext e
      exact Bool.eq_iff_iff.mpr ((bit e).trans (Iff.of_eq (congrFun eq e)))
  simp_rw [same]
  refine fixed.trans ⟨?_, ?_⟩
  · rintro ⟨noSites, reciprocal⟩
    exact ⟨⟨noSites⟩, fun a => reciprocal (additionSiteEdge a) ⟨a, rfl⟩⟩
  · rintro ⟨noSites, reciprocal⟩
    refine ⟨noSites.false, ?_⟩
    intro e he
    obtain ⟨a, ha⟩ := he
    change ∃ a' : AdditionSite G, additionSiteEdge a' = e.swap
    rw [← ha]
    exact reciprocal a

theorem shift_class_kernel_eq {Ω X : Type*} [Fintype Ω] [DecidableEq X]
    (law : FiniteLaw Ω) {G G' : TimestampedGraph (Fin N)} {c : Int}
    (shift : CommonHeightShift G G' c) (selected deleted : Ω → Edge (Fin N) → Prop)
    (incoming : ∀ ω e, retainedAdditions (selected ω) e → ∃ x, G.edges (x, e.1))
    (classOf : TimestampedGraph (Fin N) → X)
    (respects : ∀ G₁ G₂, CommonHeightShift G₁ G₂ c → classOf G₁ = classOf G₂) :
    pushWeight (fun ω => classOf (evolutionOperator G (selected ω) (deleted ω))) law.weight =
      pushWeight (fun ω => classOf (evolutionOperator G' (selected ω) (deleted ω))) law.weight := by
  congr 1
  funext ω
  exact respects _ _ (evolution_height_shift shift _ _ (incoming ω))

end

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.frozen_site_trial_weights_positive
#print axioms QBDMathlib.Ch04.frozenTickKernel
#print axioms QBDMathlib.Ch04.frozen_tick_kernel_normalized
#print axioms QBDMathlib.Ch04.finite_kernel_quiescent
#print axioms QBDMathlib.Ch04.frozen_tick_kernel_quiescent
