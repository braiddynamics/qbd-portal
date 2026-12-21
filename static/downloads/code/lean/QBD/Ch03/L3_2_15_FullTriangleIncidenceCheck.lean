module

public import QBD.Ch03.L3_2_7_SiteMaximality

@[expose] public section

namespace QBD.Ch03

universe u

-- All ordered triples of vertices before imposing the triangle predicate.
def vertexTriples (N : Nat) : List (VacuumTopology.Triple N) :=
  (List.finRange N).flatMap (fun a =>
    (List.finRange N).flatMap (fun b =>
      (List.finRange N).map (fun c => (a, b, c))))

-- The triple enumeration covers every ordered triple.
/-- Every choice of three vertices occurs in the Cartesian enumeration. -/
private theorem mem_vertexTriples {N : Nat} (t : VacuumTopology.Triple N) : t ∈ vertexTriples N := by
  rcases t with ⟨a, b, c⟩
  exact List.mem_flatMap.mpr ⟨a, List.mem_finRange a,
    List.mem_flatMap.mpr ⟨b, List.mem_finRange b, List.mem_map.mpr ⟨c, List.mem_finRange c, rfl⟩⟩⟩

-- The triple enumeration lists each ordered triple once.
/-- Each coordinate determines its group or its position in the inner list. -/
private theorem vertexTriples_nodup (N : Nat) : (vertexTriples N).Nodup := by
  apply VacuumTopology.nodup_grouped _ (fun t : VacuumTopology.Triple N => t.1) (List.nodup_finRange N)
  · intro a
    apply VacuumTopology.nodup_grouped _ (fun t : VacuumTopology.Triple N => t.2.1) (List.nodup_finRange N)
    · intro b
      exact VacuumTopology.nodup_map_of_left_inverse _ (fun t : VacuumTopology.Triple N => t.2.2) (fun _ => rfl)
        (List.nodup_finRange N)
    · intro b t ht
      obtain ⟨c, _, rfl⟩ := List.mem_map.mp ht
      rfl
  · intro a t ht
    obtain ⟨b, _, hb⟩ := List.mem_flatMap.mp ht
    obtain ⟨c, _, rfl⟩ := List.mem_map.mp hb
    rfl

-- The three directed sides of an oriented triangle.
def triangleEdges {N : Nat} (t : VacuumTopology.Triple N) : List (Fin N × Fin N) :=
  [(t.1, t.2.1), (t.2.1, t.2.2), (t.2.2, t.1)]

-- Canonical rotation starts at the least vertex and preserves the traversal direction.
def isCanonicalTriangle {N : Nat} (E : FinDiGraph N) (t : VacuumTopology.Triple N) : Bool :=
  decide (t.1 < t.2.1 ∧ t.1 < t.2.2 ∧ t.2.1 ≠ t.2.2) &&
    (triangleEdges t).all E

-- The canonical directed triangle set C₃, represented by a list.
def triangles {N : Nat} (E : FinDiGraph N) : List (VacuumTopology.Triple N) :=
  (vertexTriples N).filter (isCanonicalTriangle E)

-- Canonical triangle membership.
/-- The triangle set consists of exactly the distinct-vertex directed cycles
whose first vertex is the least of the three. -/
theorem mem_triangles {N : Nat} {E : FinDiGraph N} {t : VacuumTopology.Triple N} :
    t ∈ triangles E ↔ isCanonicalTriangle E t = true := by
  exact ⟨fun h => (List.mem_filter.mp h).2, fun h => List.mem_filter.mpr ⟨mem_vertexTriples t, h⟩⟩

-- Every directed triangle has exactly one canonical rotation.
/-- Of the three ways to start traversing a directed triangle, exactly one
starts at its least vertex. -/
theorem unique_triangle_rotation {N : Nat} {E : FinDiGraph N} {a b c : Fin N}
    (ab : a ≠ b) (bc : b ≠ c) (ca : c ≠ a)
    (hab : E (a, b) = true) (hbc : E (b, c) = true) (hca : E (c, a) = true) :
    ((a, b, c) ∈ triangles E ∧ (b, c, a) ∉ triangles E ∧ (c, a, b) ∉ triangles E) ∨
    ((b, c, a) ∈ triangles E ∧ (c, a, b) ∉ triangles E ∧ (a, b, c) ∉ triangles E) ∨
    ((c, a, b) ∈ triangles E ∧ (a, b, c) ∉ triangles E ∧ (b, c, a) ∉ triangles E) := by
  simp only [ne_eq, Fin.ext_iff] at ab bc ca
  simp [mem_triangles, isCanonicalTriangle, triangleEdges, hab, hbc, hca, Fin.lt_def, Fin.ext_iff]
  omega

-- Canonical triangles are distinct.
/-- Filtering the ordered triple enumeration cannot introduce duplicates. -/
theorem triangles_nodup {N : Nat} (E : FinDiGraph N) : (triangles E).Nodup :=
  (vertexTriples_nodup N).filter (isCanonicalTriangle E)

-- All canonical faces incident to a directed edge.
def incidentTriangles {N : Nat} (E : FinDiGraph N) (e : Fin N × Fin N) :
    List (VacuumTopology.Triple N) :=
  (triangles E).filter (fun t => (triangleEdges t).contains e)

-- Count full triangle incidence at an edge.
def faceCount {N : Nat} (E : FinDiGraph N) (e : Fin N × Fin N) : Nat :=
  (incidentTriangles E e).length

-- The full two-face ceiling on present edges.
def FullEdgeCeiling {N : Nat} (E : FinDiGraph N) : Prop :=
  ∀ e, E e = true → faceCount E e ≤ 2

-- Deletion monotonicity for full triangle incidence (§3.2.15).
/-- Deleting edges can remove triangles, and incidence with an edge is unchanged
for a surviving triangle. Hence all edge counts and the ceiling are monotone. -/
theorem triangle_deletion_monotonicity {N : Nat} {F M : FinDiGraph N}
    (subgraph : ∀ e, F e = true → M e = true) :
    (triangles F ⊆ triangles M) ∧
    (∀ e, faceCount F e ≤ faceCount M e) ∧
    (FullEdgeCeiling M → FullEdgeCeiling F) := by
  have triangleSubset : triangles F ⊆ triangles M := by
    intro t ht
    have h := mem_triangles.mp ht
    simp only [isCanonicalTriangle, Bool.and_eq_true, List.all_eq_true] at h
    apply mem_triangles.mpr
    simp only [isCanonicalTriangle, Bool.and_eq_true, List.all_eq_true]
    exact ⟨h.1, fun e he => subgraph e (h.2 e he)⟩
  have incidenceLe (e : Fin N × Fin N) : faceCount F e ≤ faceCount M e := by
    have distinct : (incidentTriangles F e).Nodup :=
      (triangles_nodup F).filter (fun t => (triangleEdges t).contains e)
    apply distinct.length_le_of_subset
    intro t ht
    obtain ⟨hF, he⟩ := List.mem_filter.mp ht
    exact List.mem_filter.mpr ⟨triangleSubset hF, he⟩
  exact ⟨triangleSubset, incidenceLe, fun hM e he => Nat.le_trans (incidenceLe e) (hM e (subgraph e he))⟩

-- Supporting faces in a merged graph use at most one batch edge.
def supportingFaceCount {N : Nat} (merged batch : FinDiGraph N) (e : Fin N × Fin N) : Nat :=
  ((incidentTriangles merged e).filter (fun t => decide ((triangleEdges t).countP batch ≤ 1))).length

-- The eleven old edges in the six-vertex interacting-chord example.
def fixtureOld : FinDiGraph 6 := fun e =>
  ([(0, 1), (0, 3), (0, 4), (1, 3), (1, 4), (1, 5),
    (2, 0), (2, 1), (2, 3), (4, 3), (5, 4)] : List (Fin 6 × Fin 6)).contains e

-- The three added chords in the six-vertex interacting-chord example.
def fixtureBatch : FinDiGraph 6 := fun e =>
  ([(3, 5), (5, 0), (5, 2)] : List (Fin 6 × Fin 6)).contains e

-- Merge the old graph and the simultaneous batch.
def fixtureMerged : FinDiGraph 6 := fun e => fixtureOld e || fixtureBatch e

-- Exact interacting-chord incidence (§3.2.15.2).
/-- Every edge passes the supporting-face ceiling. At the stem (3, 5), the
supporting count is one while the full merged count is three. -/
theorem interacting_chord_fixture :
    (∀ e, supportingFaceCount fixtureMerged fixtureBatch e ≤ 2) ∧
    supportingFaceCount fixtureMerged fixtureBatch (3, 5) = 1 ∧
    faceCount fixtureMerged (3, 5) = 3 := by
  have checked :
      (List.finRange 6).all (fun a => (List.finRange 6).all (fun b =>
        decide (supportingFaceCount fixtureMerged fixtureBatch (a, b) ≤ 2))) = true := by
    decide
  refine ⟨?_, by decide, by decide⟩
  rintro ⟨a, b⟩
  exact of_decide_eq_true
    (List.all_eq_true.mp (List.all_eq_true.mp checked a (List.mem_finRange a)) b (List.mem_finRange b))

end QBD.Ch03

#print axioms QBD.Ch03.unique_triangle_rotation
#print axioms QBD.Ch03.triangles_nodup
#print axioms QBD.Ch03.triangle_deletion_monotonicity
#print axioms QBD.Ch03.interacting_chord_fixture
