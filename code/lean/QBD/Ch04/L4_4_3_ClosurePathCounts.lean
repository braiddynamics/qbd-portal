module

public import QBD.Ch04.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

def openTriad : FinDiGraph 3 := fun e => decide (e = (0, 1) ∨ e = (1, 2))

def closedTriad : FinDiGraph 3 := fun e => openTriad e || decide (e = (2, 0))

/-- A simple nontrivial path on three vertices has either one or two edges. -/
def triadPathCount (G : FinDiGraph 3) : Nat :=
  finSum (d_out G) + simpleTwoPathCount G

theorem closure_path_counts : triadPathCount openTriad = 3 ∧ triadPathCount closedTriad = 6 := by
  decide

end QBD.Ch04

#print axioms QBD.Ch04.closure_path_counts
