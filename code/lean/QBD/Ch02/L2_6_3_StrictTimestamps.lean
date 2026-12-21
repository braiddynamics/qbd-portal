module

public import QBD.Ch02.L2_6_2_EffectiveInfluence

@[expose] public section

namespace QBD.Ch02

variable {n : Nat} {V : Type}

-- A weak witness keeps the same endpoint, length, and simplicity conditions.
def IsWeakMediatedPath (G : FinTimestampedGraph n) (a b : Fin n) (path : List (Edge (Fin n))) : Prop :=
  2 ≤ path.length ∧ DirectedEdgePath G.edges a b path ∧
    path.Pairwise (fun e f => G.height e ≤ G.height f) ∧ IsSimple a path

-- Weak mediation uses nondecreasing heights.
def MediatedWeak (G : FinTimestampedGraph n) (a b : Fin n) : Prop :=
  ∃ path, IsWeakMediatedPath G a b path

instance (G : FinTimestampedGraph n) (a b : Fin n) (p : List (Edge (Fin n))) :
    Decidable (IsWeakMediatedPath G a b p) := by
  unfold IsWeakMediatedPath
  infer_instance

instance (G : FinTimestampedGraph n) (a b : Fin n) : Decidable (MediatedWeak G a b) :=
  decideSimplePaths a b (IsWeakMediatedPath G a b) (fun _ witness => witness.2.1)
    (fun _ witness => witness.2.2.2)

/-- Every strictly increasing simple witness also witnesses nondecreasing mediation. -/
theorem mediated_implies_weak {G : FinTimestampedGraph n} {a b : Fin n}
    (arrow : FinMediated G a b) : MediatedWeak G a b := by
  obtain ⟨p, length, directed, mono, simple⟩ := arrow
  exact ⟨p, length, directed, List.Pairwise.imp (fun lt => Nat.le_of_lt lt) mono, simple⟩

-- The outward equal-height two-path.
def equalHeightPath : FinTimestampedGraph 3 := graphFrom [((0, 1), 0), ((1, 2), 0)]

-- Weak filtering is strictly weaker even when both closures are acyclic.
/-- The only weak arrow is 0 to 2, while equal heights exclude every strict arrow. -/
theorem strict_weak_timestamp_example :
    (∀ a b, ¬ FinMediated equalHeightPath a b) ∧
    (∀ a b, MediatedWeak equalHeightPath a b ↔ a = 0 ∧ b = 2) ∧
    SatisfiesAxiom3 equalHeightPath ∧ (∀ a, ¬ Reachable (MediatedWeak equalHeightPath) a a) ∧
    FinMediated equalHeightPath ≠ MediatedWeak equalHeightPath := by
  have weak : ∀ a b, MediatedWeak equalHeightPath a b ↔ a = 0 ∧ b = 2 := by decide
  have uniform (a b : Fin 3) : equalHeightPath.height (a, b) = 0 := by
    have all : ∀ a b : Fin 3, equalHeightPath.height (a, b) = 0 := by decide
    exact all a b
  have empty (a b : Fin 3) : ¬ FinMediated equalHeightPath a b := by
    rintro ⟨p, length, _, mono, _⟩
    rcases p with _ | ⟨first, _ | ⟨second, rest⟩⟩
    · simp at length
    · simp at length
    have comparison := (List.pairwise_cons.mp mono).1 second (by simp)
    change equalHeightPath.height (first.1, first.2) <
      equalHeightPath.height (second.1, second.2) at comparison
    rw [uniform first.1 first.2, uniform second.1 second.2] at comparison
    exact Nat.lt_irrefl _ comparison
  refine ⟨empty, weak, ?_, ?_, ?_⟩
  · exact axiom3_of_empty empty
  · have increases {a b} (arrow : MediatedWeak equalHeightPath a b) : a.val < b.val := by
      obtain ⟨rfl, rfl⟩ := (weak a b).mp arrow
      decide
    exact fun a loop => Nat.lt_irrefl _ (StrictCausalMonotonicity.onReachable (h := Fin.val)
      (fun _ _ step => increases step) loop)
  · intro eq
    have arrow := (weak 0 2).mpr ⟨rfl, rfl⟩
    exact empty 0 2 (eq.symm ▸ arrow)

end QBD.Ch02

#print axioms QBD.Ch02.mediated_implies_weak
#print axioms QBD.Ch02.strict_weak_timestamp_example
