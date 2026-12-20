module

public import QBD.Ch03.L3_5_3_ConfigurationSpaceValidity

@[expose] public section

namespace QBD.Ch03

variable {N : Nat}

abbrev Diagonal (N : Nat) := LoopFreeAdjacency N → Rat

def actDiagonal (scale : Diagonal N) (ψ : Diagonal N) : Diagonal N := fun x => scale x * ψ x

def cycleProjector (e : OffDiagonal N) : Diagonal N :=
  fun x => if GeneralizedStabilizerFormulation.cycleKeeps x e then 1 else 0

def localityProjector (F : GeneralizedStabilizerFormulation N) (e : OffDiagonal N) : Diagonal N :=
  fun x => if F.localityKeeps x e then 1 else 0

theorem hard_constraint_validity (F : GeneralizedStabilizerFormulation N) (x : LoopFreeAdjacency N) :
    F.Valid x ↔ ∀ e, GeneralizedStabilizerFormulation.cycleKeeps x e = true ∧ F.localityKeeps x e = true := by
  unfold GeneralizedStabilizerFormulation.Valid AsymmetricAdjacency
  constructor
  · intro valid e
    constructor
    · cases present : x e <;> simp [GeneralizedStabilizerFormulation.cycleKeeps, present, valid.1]
    · cases masked : F.forbidden e <;> simp [GeneralizedStabilizerFormulation.localityKeeps, masked, valid.2]
  · intro keep
    constructor
    · intro e present
      simpa [GeneralizedStabilizerFormulation.cycleKeeps, present] using (keep e).1
    · intro e masked
      simpa [GeneralizedStabilizerFormulation.localityKeeps, masked] using (keep e).2

theorem cycle_projector_annihilates (x : LoopFreeAdjacency N) (e : OffDiagonal N)
    (active : x e = true) (reverse : x e.reverse = true) :
    actDiagonal (cycleProjector e) (occupancyBasis x) = fun _ => 0 := by
  classical
  funext y
  by_cases same : y = x
  · subst y
    simp [actDiagonal, cycleProjector, GeneralizedStabilizerFormulation.cycleKeeps, active, reverse]
  · simp [actDiagonal, occupancyBasis, same]

theorem locality_projector_annihilates (F : GeneralizedStabilizerFormulation N) (x : LoopFreeAdjacency N)
    (e : OffDiagonal N) (masked : F.forbidden e = true) (active : x e = true) :
    actDiagonal (localityProjector F e) (occupancyBasis x) = fun _ => 0 := by
  classical
  funext y
  by_cases same : y = x
  · subst y
    simp [actDiagonal, localityProjector, GeneralizedStabilizerFormulation.localityKeeps, masked, active]
  · simp [actDiagonal, occupancyBasis, same]

end QBD.Ch03

#print axioms QBD.Ch03.hard_constraint_validity
#print axioms QBD.Ch03.cycle_projector_annihilates
#print axioms QBD.Ch03.locality_projector_annihilates
