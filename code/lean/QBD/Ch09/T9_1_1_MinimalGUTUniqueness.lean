import QBD.Ch09.L9_1_3_LowerRankExclusion
import QBD.Ch09.L9_1_4_CandidateElimination

namespace QBD.Ch09

def a5bar : Int := -1
def a10 : Int := 5 - 4

/-- Six times each hypercharge, in left-handed Weyl multiplet order. -/
def hyperchargeSixths : List Int :=
  [2, 2, 2, -3, -3, -4, -4, -4, 1, 1, 1, 1, 1, 1, 6]

/-- Twice the color Dynkin index, including weak multiplicity. -/
def colorIndices : List Int := [1, 0, 0, 0, 0, 1, 0, 0, 2, 0, 0, 0, 0, 0, 0]

/-- Twice the weak Dynkin index, including color multiplicity. -/
def weakIndices : List Int := [0, 0, 0, 1, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0]

theorem generation_anomalies :
    a5bar = -1 ∧ a10 = 1 ∧ a5bar + a10 = 0 ∧
    hyperchargeSixths.length = 15 ∧ hyperchargeSixths.sum = 0 ∧
    (hyperchargeSixths.map (· ^ 3)).sum = 0 ∧
    (List.zipWith (· * ·) hyperchargeSixths colorIndices).sum = 0 ∧
    (List.zipWith (· * ·) hyperchargeSixths weakIndices).sum = 0 := by decide

theorem minimal_gut_uniqueness :
    Nonempty (CartanEmbedding A₄.rank) ∧ A₄.hasComplexIrrep = true ∧
    a5bar + a10 = 0 ∧
    (∀ t : SimpleLieType, Nonempty (CartanEmbedding t.rank) → 4 ≤ t.rank) ∧
    (∀ t : SimpleLieType, t.rank ≤ 4 → Nonempty (CartanEmbedding t.rank) →
      t.hasComplexIrrep = true → t = A₄) := by
  refine ⟨⟨⟨id, fun _ _ h => h⟩⟩, rfl, generation_anomalies.2.2.1, ?_, ?_⟩
  · exact fun _ ⟨e⟩ => cartan_rank_bound e
  · intro t h ⟨e⟩ hc
    exact (unique_complex_rank_four t).1 ⟨Nat.le_antisymm h (cartan_rank_bound e), hc⟩

end QBD.Ch09
