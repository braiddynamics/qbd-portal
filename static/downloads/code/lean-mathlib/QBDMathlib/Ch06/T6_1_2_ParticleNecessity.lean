import QBD.Ch06.L6_1_3_ReducibilityOfTrivialTopologies
import QBDMathlib.Ch06.L6_1_4_CatalyzedInstability
import QBDMathlib.Ch06.L6_1_5_TopologicalBarrier

open QBD QBD.Ch06 QBDMathlib.Ch04 QBDMathlib.Ch05

namespace QBDMathlib.Ch06

/-- On a sector with certified reductions for zero-invariant states, local
irreducibility requires a nonzero registered invariant. The reference current
gives the independent density-instability statement. -/
theorem particle_necessity {V I : Type} [DecidableEq V] [Zero I] (G : TaskGraph V)
    (horizon : ∀ {A B : TaskGraph V}, Task A B → Prop)
    (invariant : TaskGraph V → I) (vacuum : TaskGraph V → Prop) (cycles : TaskGraph V → Nat)
    (zeroReduction : invariant G = 0 → ∃ (H : TaskGraph V) (word : TaskWord G H),
      word.Respects horizon ∧
      word.Respects (fun {A B} _ => invariant A = invariant B) ∧
      word.additions < word.deletions ∧ vacuum H)
    (irreducible : ¬ LocalReducibility horizon invariant vacuum cycles G)
    {drive root density : ℝ} (source : 0 ≤ drive) (rootNonneg : 0 ≤ root)
    (above : root < density)
    (balance : TranscendentalBalance drive frictionCoefficient catalysisCoefficient root) :
    invariant G ≠ 0 ∧ netFlux drive frictionCoefficient catalysisCoefficient density < 0 := by
  refine ⟨?_, catalyzed_instability source rootNonneg above balance⟩
  intro zero
  obtain ⟨H, word, localWord, protectedWord, reduces, target⟩ := zeroReduction zero
  have count := certified_edge_balance word
  exact irreducible ⟨H, word, localWord, Or.inl (by omega),
    (protected_word_preserves invariant word protectedWord).symm, target⟩

/-- In the reference scalar model, the current is negative above balance
while a word of protected graph tasks cannot erase the reference braid. -/
theorem tripartite_particle_necessity {V : Type} [DecidableEq V] {G H : TaskGraph V}
    (diagram : TaskGraph V → BraidWord 3) (sourceDiagram : diagram G = [s1, s2])
    (vacuum : diagram H = []) (word : TaskWord G H)
    {drive root density : ℝ} (source : 0 ≤ drive) (rootNonneg : 0 ≤ root)
    (above : root < density)
    (balance : TranscendentalBalance drive frictionCoefficient catalysisCoefficient root) :
    (¬ word.Respects (fun {A B} _ => writhe (diagram A) = writhe (diagram B))) ∧
    (¬ word.Respects (fun {A B} _ => endpoint (diagram A) 0 = endpoint (diagram B) 0)) ∧
    (¬ word.Respects (fun {A B} _ =>
      pairCrossings (diagram A) 0 1 = pairCrossings (diagram B) 0 1)) ∧
    netFlux drive frictionCoefficient catalysisCoefficient density < 0 := by
  obtain ⟨hw, he, hp⟩ := tripartite_vacuum_obstruction diagram sourceDiagram vacuum word
  exact ⟨hw, he, hp, catalyzed_instability source rootNonneg above balance⟩

end QBDMathlib.Ch06

#print axioms QBDMathlib.Ch06.particle_necessity
#print axioms QBDMathlib.Ch06.tripartite_particle_necessity
