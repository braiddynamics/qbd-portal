module

public import QBD.Ch02.L2_6_2_EffectiveInfluence

@[expose] public section

namespace QBD.Ch02

variable {V : Type}

/-- Every nonempty dependency chain remains inside the transitive strict order. -/
theorem event_dependency_acyclic (prec D : V → V → Prop)
    (transitive : ∀ {a b c}, prec a b → prec b c → prec a c)
    (irreflexive : ∀ a, ¬ prec a a) (included : ∀ {a b}, D a b → prec a b) :
    ∀ a, ¬ Reachable D a a := by
  have order {a b} (chain : Reachable D a b) : prec a b := by
    induction chain with
    | single step => exact included step
    | tail _ step ih => exact transitive ih (included step)
  exact fun a chain => irreflexive a (order chain)

-- The three spatial edges and their associated creation occurrences.
def triangleSupport (occurrence : Fin 3) : Edge (Fin 3) :=
  (occurrence, ⟨(occurrence.val + 1) % 3, by omega⟩)

-- The creation height belongs to the occurrence, indexed separately from the spatial walk.
def triangleEventHeight (occurrence : Fin 3) : Nat := occurrence.val + 1

-- Event precedence is strict order by creation height.
def triangleEventOrder (first second : Fin 3) : Prop :=
  triangleEventHeight first < triangleEventHeight second

-- The event dependencies use the first two successive creation pairs.
def triangleEventDependency (first second : Fin 3) : Prop :=
  (first = 0 ∧ second = 1) ∨ (first = 1 ∧ second = 2)

-- The spatial snapshot for the creation-event example.
def spatialTriangle : FinTimestampedGraph 3 := graphFrom [((0, 1), 1), ((1, 2), 2), ((2, 0), 3)]

/-- The spatial triangle coexists with an acyclic order on its creation occurrences. -/
theorem spatial_triangle_event_acyclic :
    FinSimpleCycle spatialTriangle [0, 1, 2] ∧
    (∀ e, spatialTriangle.height (triangleSupport e) = triangleEventHeight e) ∧
    triangleEventOrder 0 1 ∧ triangleEventOrder 1 2 ∧ ¬ triangleEventOrder 2 0 ∧
    (∀ a, ¬ Reachable triangleEventDependency a a) := by
  refine ⟨by decide, by decide, ?_, ?_, ?_, ?_⟩
  · change 1 < 2
    decide
  · change 2 < 3
    decide
  · change ¬ 3 < 1
    decide
  · apply event_dependency_acyclic triangleEventOrder triangleEventDependency
    · exact fun h h' => Nat.lt_trans h h'
    · exact fun a => Nat.lt_irrefl (triangleEventHeight a)
    · rintro a b (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
      · change 1 < 2
        decide
      · change 2 < 3
        decide

end QBD.Ch02

#print axioms QBD.Ch02.event_dependency_acyclic
#print axioms QBD.Ch02.spatial_triangle_event_acyclic
