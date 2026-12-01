import QBD.Ch09.Defs

namespace QBD.Ch09

def standardModelRank : Nat := 2 + 1 + 1

theorem standardModel_rank : standardModelRank = 4 := rfl

/-- An injective assignment of Cartan basis pivots into target Cartan
coordinates. The finite model uses the pivots of an injective Cartan map. -/
def CartanEmbedding (rank : Nat) :=
  { f : Fin standardModelRank → Fin rank // ∀ a b, f a = f b → a = b }

theorem cartan_rank_bound {rank : Nat} (e : CartanEmbedding rank) : 4 ≤ rank := by
  by_cases h : 4 ≤ rank
  · exact h
  exfalso
  have hr : rank ≤ 3 := by omega
  let f (i : Fin 4) : Fin 3 := ⟨(e.val i).val, Nat.lt_of_lt_of_le (e.val i).isLt hr⟩
  have hn : ∀ a b, f a = f b → a = b := by
    intro a b hab
    exact e.property a b (Fin.ext (congrArg (fun z : Fin 3 => z.val) hab))
  have h01 := fun he : f 0 = f 1 => (by decide : (0 : Fin 4) ≠ 1) (hn 0 1 he)
  have h02 := fun he : f 0 = f 2 => (by decide : (0 : Fin 4) ≠ 2) (hn 0 2 he)
  have h03 := fun he : f 0 = f 3 => (by decide : (0 : Fin 4) ≠ 3) (hn 0 3 he)
  have h12 := fun he : f 1 = f 2 => (by decide : (1 : Fin 4) ≠ 2) (hn 1 2 he)
  have h13 := fun he : f 1 = f 3 => (by decide : (1 : Fin 4) ≠ 3) (hn 1 3 he)
  have h23 := fun he : f 2 = f 3 => (by decide : (2 : Fin 4) ≠ 3) (hn 2 3 he)
  have collide : ∀ a b c d : Fin 3, a = b ∨ a = c ∨ a = d ∨ b = c ∨ b = d ∨ c = d := by decide
  rcases collide (f 0) (f 1) (f 2) (f 3) with h | h | h | h | h | h
  · exact h01 h
  · exact h02 h
  · exact h03 h
  · exact h12 h
  · exact h13 h
  · exact h23 h

end QBD.Ch09
