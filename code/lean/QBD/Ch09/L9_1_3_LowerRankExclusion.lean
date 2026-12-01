import QBD.Ch09.L9_1_2_RankConditions

namespace QBD.Ch09

def lowerRankTypes : List SimpleLieType :=
  [.A 1 (by decide), .A 2 (by decide), .A 3 (by decide),
   .B 2 (by decide), .B 3 (by decide), .C 2 (by decide), .C 3 (by decide), .G₂]

theorem lowerRankTypes_complete (t : SimpleLieType) :
    t.rank < 4 ↔ t ∈ lowerRankTypes := by
  cases t <;> simp [SimpleLieType.rank, lowerRankTypes] <;> omega

theorem lower_rank_exclusion (t : SimpleLieType) (h : t ∈ lowerRankTypes) :
    ¬ Nonempty (CartanEmbedding t.rank) :=
  fun ⟨e⟩ => (Nat.not_lt_of_ge (cartan_rank_bound e)) ((lowerRankTypes_complete t).2 h)

end QBD.Ch09
