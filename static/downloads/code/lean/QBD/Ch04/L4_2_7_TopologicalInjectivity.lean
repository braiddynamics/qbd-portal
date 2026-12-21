module

public import QBD.Ch04.L4_2_4_TimestampMonotonicity

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem historical_inclusion_injective {α : Type} {A B : α → Prop}
    (h : HistoricalInclusion A B) {x y : Subtype A} (eq : historyInclude h x = historyInclude h y) :
    x = y := Subtype.ext (congrArg (fun z : Subtype B => z.val) eq)

theorem adjacent_images_distinct {V W : Type} {E : V → V → Prop} {F : W → W → Prop}
    (f : V → W) (preserves : ∀ a b, E a b → F (f a) (f b))
    (loopFree : ∀ a, ¬ F a a) {a b : V} (e : E a b) : f a ≠ f b := by
  intro eq
  exact loopFree (f b) (eq ▸ preserves a b e)

theorem chronological_cycle_excluded {V : Type} (H : Edge V → Nat)
    (first last : Edge V) (rest : List (Edge V))
    (increasing : IsAdjacentHeightIncreasing H (first :: rest ++ [last]))
    (closing : H last < H first) : False :=
  Nat.lt_asymm (edge_path_monotonicity_transitive H first last rest increasing) closing

end QBD.Ch04

#print axioms QBD.Ch04.historical_inclusion_injective
#print axioms QBD.Ch04.adjacent_images_distinct
#print axioms QBD.Ch04.chronological_cycle_excluded
