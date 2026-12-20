module

public import QBDMathlib.Ch05.L5_4_3_GlobalStability
public import QBDMathlib.Ch05.L5_4_4_CatalysisBounds
public import QBD.Ch05.L5_5_3_BoundedDegree

@[expose] public section

open QBD QBD.Ch01 QBD.Ch04 QBDMathlib.Ch04 Set

namespace QBDMathlib.Ch05

theorem vacuum_stability :
    (∀ {N : ℕ} (G : TimestampedGraph (Fin N)) (outcome : FrozenTickOutcome G),
      (∀ _ : AdditionSite G, False) → (∀ _ : TriangleSite G, False) →
      (∀ e, G.E e = false → G.H e = 0) → realizeFrozenTick G outcome = G) ∧
    (∃! density : ℝ, 0 < density ∧
      TranscendentalBalance geometricSelfEnergy frictionCoefficient catalysisCoefficient density ∧
      deriv (netFlux geometricSelfEnergy frictionCoefficient catalysisCoefficient) density < 0) ∧
    catalysisCoefficient < 3 := by
  refine ⟨?_, global_stability (by unfold geometricSelfEnergy; positivity),
    (catalysis_bounds (entropy := 1) zero_le_one le_rfl).2.2⟩
  intro N G outcome noAdd noDelete zeroAbsent
  have addEmpty (e : Edge (Fin N)) : ¬ frozenAdditions G outcome e :=
    fun ⟨site, _, _⟩ => noAdd site
  have delEmpty (e : Edge (Fin N)) : ¬ frozenDeletions G outcome e :=
    fun ⟨site, _, _, _⟩ => noDelete site
  have retainedEmpty (e : Edge (Fin N)) :
      ¬ retainedAdditions (frozenAdditions G outcome) e := fun h => addEmpty e h.1
  rcases G with ⟨E, H⟩
  simp only [realizeFrozenTick, evolutionOperator, evolutionEdges, retainedEmpty, delEmpty,
    not_false_eq_true, and_true, ite_false]
  congr 1
  · funext e
    cases he : E e <;> simp [TimestampedGraph.edges, he]
  · funext e
    cases he : E e <;> simp [TimestampedGraph.edges, he]
    exact (zeroAbsent e he).symm

private theorem reference_parameter_brackets :
    (2.3936 : ℝ) ≤ 6 * frictionCoefficient ∧ 6 * frictionCoefficient ≤ 2.3937 ∧
    (10.3096 : ℝ) ≤ 6 * catalysisCoefficient ∧ 6 * catalysisCoefficient ≤ 10.3097 := by
  let s := Real.sqrt (2 * Real.pi)
  have sp : 0 < s := Real.sqrt_pos.2 (by positivity)
  have ss : s ^ 2 = 2 * Real.pi := Real.sq_sqrt (by positivity)
  unfold frictionCoefficient catalysisCoefficient
  rw [mul_one_div, le_div_iff₀ sp, div_le_iff₀ sp]
  refine ⟨?_, ?_, by linarith [Real.exp_one_gt_d9], by linarith [Real.exp_one_lt_d9]⟩
  · by_contra! h
    have hs : (6 / 2.3936 : ℝ) < s := by linarith
    have := pow_lt_pow_left₀ hs (by norm_num : 0 ≤ (6 / 2.3936 : ℝ)) (by decide : 2 ≠ 0)
    nlinarith [Real.pi_lt_d6]
  · by_contra! h
    have hs : s < (6 / 2.3937 : ℝ) := by linarith
    have := pow_lt_pow_left₀ hs sp.le (by decide : 2 ≠ 0)
    nlinarith [Real.pi_gt_d6]

theorem reference_equilibrium_bracket {root : ℝ} (rootNonneg : 0 ≤ root)
    (balance : TranscendentalBalance geometricSelfEnergy frictionCoefficient catalysisCoefficient root) :
    (0.03706 : ℝ) < root ∧ root < 0.03707 := by
  let F := netFlux geometricSelfEnergy frictionCoefficient catalysisCoefficient
  let a := 6 * frictionCoefficient
  let b := 6 * catalysisCoefficient
  obtain ⟨aLo, aHi, bLo, bHi⟩ := reference_parameter_brackets
  have formula (r : ℝ) :
      F r = (1 / 64 + 9 * r ^ 2) * Real.exp (-(a * r)) - (1 / 2) * r * (1 + b * r) := by
    change ((1 / 2 : ℝ) ^ 6 + 9 * r ^ 2) * Real.exp (-frictionCoefficient * (6 * r)) -
      (1 / 2) * r * (1 + b * r) = _
    rw [show -frictionCoefficient * (6 * r) = -(a * r) by dsimp [a]; ring]
    norm_num
  have lo : 0 < F 0.03706 := by
    let x : ℝ := -2.3937 * 0.03706
    have approx := Real.exp_bound (x := x) (by norm_num [x]) (n := 4) (by decide)
    have h := (abs_le.mp approx).1
    norm_num [x, Finset.sum_range_succ, abs_of_nonpos] at h
    have expOrder : Real.exp x ≤ Real.exp (-(a * 0.03706)) :=
      Real.exp_le_exp.mpr (by dsimp [x]; linarith)
    rw [formula]
    dsimp [x] at expOrder
    change b ≤ (10.3097 : ℝ) at bHi
    linarith
  have hi : F 0.03707 < 0 := by
    let x : ℝ := -2.3936 * 0.03707
    have approx := Real.exp_bound (x := x) (by norm_num [x]) (n := 4) (by decide)
    have h := (abs_le.mp approx).2
    norm_num [x, Finset.sum_range_succ, abs_of_nonpos] at h
    have expOrder : Real.exp (-(a * 0.03707)) ≤ Real.exp x :=
      Real.exp_le_exp.mpr (by dsimp [x]; linarith)
    rw [formula]
    dsimp [x] at expOrder
    change (10.3096 : ℝ) ≤ b at bLo
    linarith
  have zero : F root = 0 := sub_eq_zero.mpr balance
  have descending : AntitoneOn F (Ici 0) := by
    apply antitoneOn_of_deriv_nonpos (convex_Ici _)
    · unfold F netFlux creationFlux baselineDeletionFlux additionTension
      fun_prop
    · intro r _
      unfold F netFlux creationFlux baselineDeletionFlux additionTension
      fun_prop
    · intro r hr
      exact (reference_flux_deriv_neg (by unfold geometricSelfEnergy; positivity)
        (interior_subset hr)).le
  constructor
  · by_contra! h
    have := descending (mem_Ici.mpr rootNonneg) (mem_Ici.mpr (by norm_num)) h
    linarith
  · by_contra! h
    have := descending (mem_Ici.mpr (by norm_num)) (mem_Ici.mpr rootNonneg) h
    linarith

end QBDMathlib.Ch05

#print axioms QBDMathlib.Ch05.vacuum_stability
#print axioms QBDMathlib.Ch05.reference_solution_converges
#print axioms QBDMathlib.Ch05.reference_equilibrium_bracket

