module

public import QBD.Ch03.L3_1_6_ExclusionOfCyclicPaths

@[expose] public section

namespace QBD.Ch03.VacuumTopology

universe u

variable {N : Nat} (G : VacuumTopology N)

theorem no_self_loop (v : Fin N) : ¬ G.D v v := by
  intro loop
  exact G.no_directed_cycle v (.cons loop (.nil v)) (Nat.zero_lt_succ 0)

theorem no_reciprocal (x y : Fin N) (forward : G.D x y) : ¬ G.D y x := by
  intro backward
  exact G.no_directed_cycle x (.cons forward (.cons backward (.nil x))) (Nat.zero_lt_succ 1)

theorem vacuum_directed_causal_link : Ch02.DirectedCausalLink G.D :=
  fun x y edge => ⟨fun equal => G.no_self_loop x (equal ▸ edge), G.no_reciprocal x y edge⟩

end QBD.Ch03.VacuumTopology

#print axioms QBD.Ch03.VacuumTopology.no_self_loop
#print axioms QBD.Ch03.VacuumTopology.no_reciprocal
#print axioms QBD.Ch03.VacuumTopology.vacuum_directed_causal_link
