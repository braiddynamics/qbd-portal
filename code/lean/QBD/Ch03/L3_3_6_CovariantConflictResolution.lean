module

public import QBD.Ch03.Defs
public import Init.Data.Rat
public import Init.Grind.Ordered.Rat

@[expose] public section

namespace QBD.Ch03

universe u

/-- Push forward the finite outcome weights through a deterministic merge. -/
def transitionMass {State Outcome : Type u} [DecidableEq State]
    (law : State → List (Outcome × Rat)) (merge : State → Outcome → State) (G F : State) : Rat :=
  ((law G).map fun row => if merge G row.1 = F then row.2 else 0).sum

private theorem perm_sum_rat {xs ys : List Rat} (same : xs.Perm ys) : xs.sum = ys.sum := by
  induction same with
  | nil => rfl
  | cons _ _ ih => simp [ih]
  | swap a b zs => simp only [List.sum_cons]; grind
  | trans _ _ first second => exact first.trans second

theorem covariant_conflict_resolution {State Outcome : Type u} [DecidableEq State]
    (law : State → List (Outcome × Rat)) (merge : State → Outcome → State)
    (stateMap : State → State) (outcomeMap : Outcome → Outcome) (injective : Function.Injective stateMap)
    (covariantLaw : ∀ G, (law (stateMap G)).Perm ((law G).map fun row => (outcomeMap row.1, row.2)))
    (covariantMerge : ∀ G o, merge (stateMap G) (outcomeMap o) = stateMap (merge G o)) (G F : State) :
    transitionMass law merge (stateMap G) (stateMap F) = transitionMass law merge G F := by
  unfold transitionMass
  rw [perm_sum_rat ((covariantLaw G).map _), List.map_map]
  congr 1
  apply List.map_congr_left
  intro row _
  simp only [Function.comp_apply, covariantMerge, show ∀ x y, stateMap x = stateMap y ↔ x = y from
    fun _ _ => ⟨fun h => injective h, congrArg stateMap⟩]

end QBD.Ch03

#print axioms QBD.Ch03.covariant_conflict_resolution
