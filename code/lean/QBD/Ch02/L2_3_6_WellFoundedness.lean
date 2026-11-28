import QBD.Ch02.L2_3_5_LexicographicPotential

namespace QBD.Ch02

/--
THEOREM 1: Lexicographic Potential Relation is Well-Founded
Formally establishes that Prod.Lex on Nat × Nat is well-founded,
guaranteeing the existence of no infinite descending chains in the state space.
-/
theorem lexicographic_relation_wf :
    WellFounded (Prod.Lex (fun (a b : Nat) => a < b) (fun (a b : Nat) => a < b)) :=
  (inferInstance : WellFoundedRelation (Nat × Nat)).wf

/-- A reduction with strict lexicographic descent admits no infinite sequence. -/
theorem no_infinite_cycle_descent (state : Nat → Nat × Nat)
    (decreases : ∀ tick, CyclePotentialLess (state (tick + 1)) (state tick)) : False := by
  have impossible (p : Nat × Nat) (acc : Acc CyclePotentialLess p) :
      ∀ tick, state tick = p → False := by
    induction acc with
    | intro current below ih =>
      intro tick equal
      exact ih (state (tick + 1)) (equal ▸ decreases tick) (tick + 1) rfl
  exact impossible (state 0) (lexicographic_relation_wf.apply _) 0 rfl

end QBD.Ch02

#print axioms QBD.Ch02.lexicographic_relation_wf
#print axioms QBD.Ch02.no_infinite_cycle_descent
