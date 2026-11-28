import QBDMathlib.Ch04.L4_5_6_AdditionProbability
import QBDMathlib.Ch04.L4_5_7_DeletionProbability
import QBDMathlib.Ch04.L4_6_3_EuclideanTransitionMeasure
import QBD.Ch04.FrozenTick
import QBD.Ch04.L4_6_6_ExactUnpumpedQuiescence
import QBD.Ch04.L4_6_8_CommonHeightShiftEquivariance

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

private def additionTrial (p : ℝ) (p₀ : 0 ≤ p) (p₁ : p ≤ 1) : FiniteLaw Bool :=
  ⟨fun b => if b then p else 1 - p, fun b => by cases b <;> simp [p₀, p₁],
    by rw [Fintype.sum_bool]; simp⟩

private def deletionTrial (q : ℝ) (q₀ : 0 ≤ q) (q₁ : q ≤ 1) : FiniteLaw (Option (Fin 3)) :=
  ⟨triangleDeletionWeight q, (triangle_deletion_law q q₀ q₁).1, (triangle_deletion_law q q₀ q₁).2⟩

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

#print axioms QBDMathlib.Ch04.frozenTickLaw
#print axioms QBDMathlib.Ch04.frozenTickKernel
#print axioms QBDMathlib.Ch04.frozen_tick_kernel_normalized
#print axioms QBDMathlib.Ch04.finite_kernel_quiescent
#print axioms QBDMathlib.Ch04.shift_class_kernel_eq
