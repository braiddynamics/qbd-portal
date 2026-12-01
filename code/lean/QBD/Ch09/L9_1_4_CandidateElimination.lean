import QBD.Ch09.Defs

namespace QBD.Ch09

def rankFourTypes : List SimpleLieType :=
  [A₄, .B 4 (by decide), .C 4 (by decide), .D 4 (by decide), .F₄]

theorem rankFourTypes_complete (t : SimpleLieType) :
    t.rank = 4 ↔ t ∈ rankFourTypes := by
  cases t <;> simp [SimpleLieType.rank, rankFourTypes, A₄]

theorem unique_complex_rank_four (t : SimpleLieType) :
    t.rank = 4 ∧ t.hasComplexIrrep = true ↔ t = A₄ := by
  cases t <;> simp [SimpleLieType.rank, SimpleLieType.hasComplexIrrep, A₄] <;> omega

end QBD.Ch09
