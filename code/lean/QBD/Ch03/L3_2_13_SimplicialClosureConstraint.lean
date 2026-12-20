module

public import QBD.Ch03.L3_2_7_SiteMaximality

@[expose] public section

namespace QBD.Ch03.VacuumTopology

universe u

variable {N : Nat} (G : VacuumTopology N)

-- The fan at a stem edge contains one potential triangle for each child of its target.
def fanFaces (v w : Fin N) : List (Triple N) :=
  if G.E (v, w) then (G.children w).map (fun x => (v, w, x)) else []

-- Count the faces obtained by closing the fan of two-paths along a stem.
def fanFaceCount (v w : Fin N) : Nat := (G.fanFaces v w).length

-- Exact fan membership along a stem.
/-- Closing a fan two-path records its stem, middle vertex, and final child. -/
theorem mem_fanFaces {v w x : Fin N} (h : G.D v w) :
    (v, w, x) ∈ G.fanFaces v w ↔ G.D w x := by
  have h' : G.E (v, w) = true := h
  simp only [fanFaces, h', ite_true, children, outNeighbors, List.mem_map, List.mem_filter,
    List.mem_finRange, true_and, Prod.mk.injEq, D]
  exact ⟨fun ⟨y, hy, eq⟩ => eq ▸ hy, fun hx => ⟨x, hx, rfl⟩⟩

-- Distinctness of the fan faces.
/-- The closing face determines its child, so different children give distinct faces. -/
theorem fan_faces_nodup {v w : Fin N} (h : G.D v w) : (G.fanFaces v w).Nodup := by
  have h' : G.E (v, w) = true := h
  simp only [fanFaces, h', ite_true]
  exact nodup_map_of_left_inverse _ (fun t : Triple N => t.2.2) (fun _ => rfl)
    ((List.nodup_finRange N).filter fun x => G.E (w, x))

-- The fan count (§3.2.13).
/-- The one-to-one enumeration by children makes the face count equal the outdegree. -/
theorem fan_face_count_eq_outdegree {v w : Fin N} (h : G.D v w) :
    G.fanFaceCount v w = G.outdegree w := by
  have h' : G.E (v, w) = true := h
  simp only [fanFaceCount, fanFaces, h', ite_true, List.length_map]
  rfl

-- The degree-three constraint from the fan ceiling (§3.2.13).
/-- Branching and the two-face ceiling force two children. An incoming tree
edge identifies the unique parent, giving the bridge total degree three. -/
theorem simplicial_closure_degree_three {v w : Fin N} (stem : G.D v w)
    (branching : 2 ≤ G.outdegree w) (ceiling : G.fanFaceCount v w ≤ 2) :
    G.outdegree w = 2 ∧ G.indegree w + G.outdegree w = 3 := by
  have nonroot : w ≠ G.r := by
    intro eq
    subst w
    exact Bool.noConfusion ((G.root_no_incoming v).symm.trans stem)
  have incoming := G.nonroot_indegree_one.2 w nonroot
  have fan := G.fan_face_count_eq_outdegree stem
  omega

end QBD.Ch03.VacuumTopology

#print axioms QBD.Ch03.VacuumTopology.fan_face_count_eq_outdegree
#print axioms QBD.Ch03.VacuumTopology.simplicial_closure_degree_three
