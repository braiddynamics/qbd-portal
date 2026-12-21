module

public import QBD.Ch03.L3_4_5_IgnitionProbability

@[expose] public section

namespace QBD.Ch03

def localSeedFixture : FinDiGraph 5 :=
  fun e => ([(0,1), (1,2), (0,3), (0,4), (2,0)] : List (Edge (Fin 5))).contains e

def localSeedUpdate (r : SeedOutcome) : FinDiGraph 5 :=
  let first := if r.1 then Ch01.addAdjacency 3 2 localSeedFixture else localSeedFixture
  let merged := if r.2.1 then Ch01.addAdjacency 4 2 first else first
  match r.2.2 with
  | .none => merged
  | .returnEdge => Ch01.delAdjacency 2 0 merged
  | .rootLeg => Ch01.delAdjacency 0 1 merged
  | .secondLeg => Ch01.delAdjacency 1 2 merged

def trianglePresent (A : FinDiGraph 5) (a b c : Fin 5) : Bool := A (a,b) && A (b,c) && A (c,a)

def someNamedTriangleSurvives (r : SeedOutcome) : Bool :=
  let A := localSeedUpdate r
  trianglePresent A 0 1 2 || trianglePresent A 2 0 3 || trianglePresent A 2 0 4

theorem realized_descendant_survival (r : SeedOutcome) :
    (trianglePresent (localSeedUpdate r) 2 0 3 || trianglePresent (localSeedUpdate r) 2 0 4) =
      descendantSurvives r := by
  obtain ⟨a,b,d⟩ := r
  cases a <;> cases b <;> cases d <;> decide

theorem named_survival_by_deletion (r : SeedOutcome) :
    someNamedTriangleSurvives r = (decide (r.2.2 = SeedDeletion.none) || descendantSurvives r) := by
  obtain ⟨a,b,d⟩ := r
  cases a <;> cases b <;> cases d <;> decide

/-- Exact finite survival enumeration for the old triangle and both named descendants. -/
theorem one_tick_seed_sector_survival (p q : Rat) :
    seedEventMass p q someNamedTriangleSurvives = (1 - q) + (2 * q / 3) * (2 * p - p ^ (2 : Nat)) := by
  have events : someNamedTriangleSurvives =
      fun r => decide (r.2.2 = SeedDeletion.none) || descendantSurvives r := funext named_survival_by_deletion
  rw [events]
  simp [seedEventMass, seedOutcomes, seedOutcomeWeight, descendantSurvives, List.sum_cons, Rat.pow_succ]
  grind

end QBD.Ch03

#print axioms QBD.Ch03.realized_descendant_survival
#print axioms QBD.Ch03.named_survival_by_deletion
#print axioms QBD.Ch03.one_tick_seed_sector_survival
