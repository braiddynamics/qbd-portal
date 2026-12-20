module

public import QBD.Ch03.L3_1_10_DepthParityBipartition

@[expose] public section

namespace QBD.Ch03.VacuumTopology

universe u

variable {N : Nat} (G : VacuumTopology N)

-- Walk parity in an arbitrary two-colored graph.
/-- The endpoint colors agree exactly when the walk has even length because
every traversed edge flips the Boolean color. -/
theorem walk_color_parity {V : Type u} {H : DiGraph V} (c : V → Bool)
    (flip : ∀ x y, H.Adj x y → c x ≠ c y) {x y : V} (p : Walk H x y) :
    c x = c y ↔ p.length % 2 = 0 := by
  induction p with
  | nil => simp [Walk.length]
  | @cons a b d h _ ih =>
    have step : c a = c d ↔ c b ≠ c d := by
      have hab := flip a b h
      cases ha : c a <;> cases hb : c b <;> cases hd : c d <;> simp_all
    rw [step, ne_eq, ih, Walk.length]
    omega

-- Exclusion of odd closed walks in arbitrary bipartite graphs (§3.1.11).
/-- A closed walk returns to its starting color, so its length is even. This
applies to every positive length and also to the trivial closed walk. -/
theorem bipartite_no_odd_closed_walk {V : Type u} {H : DiGraph V}
    (c : V → Bool) (flip : ∀ x y, H.Adj x y → c x ≠ c y) {v : V} (p : Walk H v v) :
    p.length % 2 = 0 :=
  (walk_color_parity c flip p).mp rfl

-- The Boolean color records membership in the even class.
noncomputable def color (v : Fin N) : Bool := G.depth v % 2 == 0

-- The depth-parity coloring flips across opposite classes.
/-- Vertices in opposite parity classes have different Boolean colors. -/
theorem color_flip {x y : Fin N} (h : G.OppositeParity x y) :
    G.color x ≠ G.color y := by
  rcases h with ⟨hx, hy⟩ | ⟨hx, hy⟩ <;>
    simp_all [color, V_even, V_odd]

-- Exclusion of odd cycles in both vacuum adjacencies.
/-- Every closed walk in the vacuum, directed or undirected, has even length,
which excludes every odd cycle. -/
theorem vacuum_no_odd_cycle (v : Fin N) :
    (∀ p : Walk G.directed v v, p.length % 2 = 0) ∧
    (∀ p : Walk G.undirected v v, p.length % 2 = 0) :=
  ⟨bipartite_no_odd_closed_walk G.color
      (fun x y h => G.color_flip (G.depth_parity_bipartition.directed x y h)),
    bipartite_no_odd_closed_walk G.color
      (fun x y h => G.color_flip (G.depth_parity_bipartition.undirected x y h))⟩

-- The triangle case of the closed-walk obstruction.
/-- The three edges of an undirected triangle would form a closed walk of length
three. Every directed triangle would also be an undirected triangle. -/
theorem vacuum_no_triangle (x y z : Fin N) :
    ¬(G.U x y ∧ G.U y z ∧ G.U z x) := by
  rintro ⟨hxy, hyz, hzx⟩
  have h := (G.vacuum_no_odd_cycle x).2 (.cons hxy (.cons hyz (.cons hzx (.nil x))))
  exact (by decide : ¬(3 % 2 = 0)) h

end QBD.Ch03.VacuumTopology

#print axioms QBD.Ch03.VacuumTopology.bipartite_no_odd_closed_walk
#print axioms QBD.Ch03.VacuumTopology.vacuum_no_odd_cycle
#print axioms QBD.Ch03.VacuumTopology.vacuum_no_triangle
