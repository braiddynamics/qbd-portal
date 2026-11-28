import QBD.Ch05.Defs

namespace QBD.Ch05

/-- A chord closing an original two-path in a depth-graded outward tree drops two levels. -/
theorem initial_depth_chord_bound {V : Type} (G : DiGraph V) (depth : V → Nat)
    (graded : ∀ {x y}, G.Adj x y → depth y = depth x + 1)
    {v w u : V} (path : G.TwoPath v w u) :
    depth u = depth v + 2 ∧ depth v = depth u - 2 := by
  have first := graded path.2.2.2.1
  have second := graded path.2.2.2.2
  omega

end QBD.Ch05

#print axioms QBD.Ch05.initial_depth_chord_bound
