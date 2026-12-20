module

public import QBD.Ch06.L6_2_3_ExclusionOfUnbraidedClusters
public import QBD.Ch06.L6_2_4_ExclusionOfSingleRibbon
public import QBDMathlib.Ch06.L6_2_5_ExclusionOfTwoRibbon
public import QBD.Ch06.ThreeStrand
public import QBD.Ch06.L6_3_4_LinearScalingOfCrossings
public import QBDMathlib.Ch06.L6_2_6_ExclusionOfHigherOrder

@[expose] public section

open QBD.Ch06

namespace QBDMathlib.Ch06

/-- Three is the first nonabelian strand count and the unique Boltzmann-weight
maximizer among nonabelian counts under the supplied formation-cost gaps. -/
theorem tripartite_braid (energy : Nat → ℝ) {mult temperature : ℝ}
    (positive : 0 < mult) (warm : 0 < temperature)
    (gap : ∀ n, 3 < n → energy 3 < energy n) :
    (¬ ArtinBraid.IsAbelian 3) ∧
    ∀ n, ¬ ArtinBraid.IsAbelian n →
      3 ≤ n ∧ (n ≠ 3 →
        boltzmannWeight mult (energy n) temperature < boltzmannWeight mult (energy 3) temperature) := by
  refine ⟨three_ribbon_nonabelian, ?_⟩
  intro n nonabelian
  have minimal : 3 ≤ n := by
    by_contra h
    have casesN : n = 0 ∨ n = 1 ∨ n = 2 := by omega
    rcases casesN with rfl | rfl | rfl
    · apply nonabelian
      intro a b
      induction a using Quot.inductionOn with | _ x =>
        induction b using Quot.inductionOn with | _ y =>
          rw [no_crossings (by decide) x, no_crossings (by decide) y]
    · exact nonabelian (fun a b => by rw [single_ribbon_trivial a, single_ribbon_trivial b])
    · exact nonabelian two_ribbon_abelian
  exact ⟨minimal, fun different =>
    (higher_order_suppressed positive warm (gap n (by omega))).2⟩

/-- The connected, positive reference diagram attains the crossing lower bound
and has greater weight than every connected diagram of higher strand count. -/
theorem tripartite_crossing_weight_optimal {unitCost : Nat} {mult temperature : ℝ}
    (costPos : 0 < unitCost) (positive : 0 < mult) (warm : 0 < temperature) :
    StrandConnected [s1, s2] ∧ IsMinimalCrossingDiagram [s1, s2] ∧
    (¬ ArtinBraid.IsAbelian 3) ∧
    ∀ n (word : BraidWord n), 4 ≤ n → StrandConnected word →
      boltzmannWeight mult (QBD.Ch06.CrossingComplexity unitCost word.length : ℝ) temperature <
        boltzmannWeight mult (QBD.Ch06.CrossingComplexity unitCost 2 : ℝ) temperature := by
  refine ⟨tripartite_reference_connected.1, positive_word_minimal ?_, three_ribbon_nonabelian, ?_⟩
  · intro g member
    simp only [List.mem_cons, List.not_mem_nil, or_false] at member
    rcases member with rfl | rfl <;> rfl
  · intro n word higher connected
    exact connected_higher_order_suppressed higher connected costPos positive warm

end QBDMathlib.Ch06

#print axioms QBDMathlib.Ch06.tripartite_braid
#print axioms QBDMathlib.Ch06.tripartite_crossing_weight_optimal
