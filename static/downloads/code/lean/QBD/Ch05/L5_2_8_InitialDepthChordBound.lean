module

public import QBD.Ch03.L3_1_7_GlobalAcyclicity
public import QBD.Ch05.Defs

@[expose] public section

namespace QBD.Ch05

/-- A chord closing an original two-path in a depth-graded outward tree drops two levels. -/
theorem initial_depth_chord_bound {V : Type} (G : DiGraph V) (depth : V → Nat)
    (graded : ∀ {x y}, G.Adj x y → depth y = depth x + 1)
    {v w u : V} (path : G.TwoPath v w u) :
    depth u = depth v + 2 ∧ depth v = depth u - 2 := by
  have first := graded path.2.2.2.1
  have second := graded path.2.2.2.2
  omega

theorem vacuum_tree_initial_depth_chord_bound {N : Nat} (G : QBD.Ch03.VacuumTopology N)
    {v w u : Fin N} (path : G.directed.TwoPath v w u) :
    G.depth u = G.depth v + 2 ∧ G.depth v = G.depth u - 2 :=
  initial_depth_chord_bound G.directed G.depth (fun h => G.depth_step h) path

end QBD.Ch05

#print axioms QBD.Ch05.initial_depth_chord_bound
#print axioms QBD.Ch05.vacuum_tree_initial_depth_chord_bound
