module

public import QBD.Ch03.Defs
public import Init.Data.Rat
public import Init.Grind.Ordered.Rat

@[expose] public section

namespace QBD.Ch03

/-- The six possible undirected edges of a four-vertex internal skeleton. -/
def skeletonPairs : List (Fin 4 × Fin 4) := [(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]

def skeletonEdges (code : Fin 64) : List (Fin 4 × Fin 4) :=
  (skeletonPairs.zipIdx.filter (fun row => code.val.testBit row.2)).map Prod.fst

def skeletonAdj (code : Fin 64) (a b : Fin 4) : Bool :=
  (skeletonEdges code).contains (a,b) || (skeletonEdges code).contains (b,a)

def skeletonCandidate (code : Fin 64) : Bool :=
  ((skeletonEdges code).length == 3) &&
    (List.finRange 4).all (fun v => (List.finRange 4).any fun u => skeletonAdj code v u)

def starSkeleton : Fin 64 := 7
def pathSkeleton : Fin 64 := 41

def skeletonPermutations : List (List (Fin 4)) :=
  (boundedLists (List.finRange 4) 4).filter fun p => decide (p.length = 4 ∧ p.Nodup)

def preservesSkeleton (a b : Fin 64) (p : List (Fin 4)) : Bool :=
  (List.finRange 4).all fun u => (List.finRange 4).all fun v =>
    skeletonAdj a u v == skeletonAdj b (p[u.val]?.getD 0) (p[v.val]?.getD 0)

def skeletonIsomorphic (a b : Fin 64) : Bool := skeletonPermutations.any (preservesSkeleton a b)

/-- A ten-vertex trivalent tree has four internal vertices and six leaves. -/
theorem ten_vertex_internal_leaf_counts (internal leaves : Nat)
    (vertices : internal + leaves = 10) (degreeSum : 3 * internal + leaves = 18) :
    internal = 4 ∧ leaves = 6 := by omega

set_option maxRecDepth 32768 in
set_option maxHeartbeats 4000000 in
/-- The complete six-bit census yields exactly the internal star and path types. -/
theorem four_vertex_skeleton_census :
    (∀ code, skeletonCandidate code = true →
      (skeletonIsomorphic code starSkeleton || skeletonIsomorphic code pathSkeleton) = true) ∧
    skeletonCandidate starSkeleton = true ∧ skeletonCandidate pathSkeleton = true ∧
    skeletonIsomorphic starSkeleton pathSkeleton = false := by decide

def skeletonAutomorphismCount (code : Fin 64) : Nat :=
  (skeletonPermutations.filter (preservesSkeleton code code)).length

def attachmentCounts (code : Fin 64) : List Nat :=
  (List.finRange 4).map fun v => 3 - (List.finRange 4).countP (skeletonAdj code v)

def factorial : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * factorial n

def attachmentPermutationCount (code : Fin 64) : Nat :=
  skeletonAutomorphismCount code * ((attachmentCounts code).map factorial).prod

/-- The internal permutations and independent leaf permutations give the two symmetry factors. -/
theorem ten_vertex_symmetry_factors :
    skeletonAutomorphismCount starSkeleton = 6 ∧ skeletonAutomorphismCount pathSkeleton = 2 ∧
    attachmentCounts starSkeleton = [0,2,2,2] ∧ attachmentCounts pathSkeleton = [2,1,1,2] ∧
    attachmentPermutationCount starSkeleton = 48 ∧ attachmentPermutationCount pathSkeleton = 8 := by decide

def internalOrbit (code : Fin 64) (v : Fin 4) : List (Fin 4) :=
  (List.finRange 4).filter fun w => skeletonPermutations.any fun p =>
    preservesSkeleton code code p && p[v.val]?.getD 0 == w

/-- Internal orbit sizes followed by attached leaf orbit sizes in representative order. -/
def expandedOrbitSizes (code : Fin 64) : List Nat :=
  let representatives := (List.finRange 4).filter fun v => (internalOrbit code v).all fun w => decide (v ≤ w)
  let orbits := representatives.map (internalOrbit code)
  let leafSizes := orbits.map fun orbit => (orbit.map fun v => (attachmentCounts code)[v.val]?.getD 0).sum
  let leaves := leafSizes.filter (fun size => size != 0)
  (orbits.map List.length) ++ leaves

set_option maxRecDepth 32768 in
set_option maxHeartbeats 4000000 in
/-- Leaves over one internal orbit form one orbit under the internal and leaf permutations. -/
theorem ten_vertex_orbit_sizes :
    expandedOrbitSizes starSkeleton = [1,3,6] ∧ (expandedOrbitSizes pathSkeleton).Perm [2,2,2,4] := by
  have path : expandedOrbitSizes pathSkeleton = [2,2,4,2] := by decide
  exact ⟨by decide, path.symm ▸ List.Perm.cons 2 (List.Perm.cons 2 (List.Perm.swap 2 4 []))⟩

/-- The affine balanced-minus-caterpillar gap with a supplied logarithmic parameter. -/
def structuralScoreGap (a weight : Rat) : Rat :=
  weight * (1 + a) + (1 - weight) * (4 / 5 - (9 / 10) * a)

theorem quantitative_supremacy (a weight : Rat) (nonnegative : 0 ≤ a) (upper : a < 2)
    (lowerWeight : 2 / 5 ≤ weight) : 3 / 5 < structuralScoreGap a weight := by
  have offset : 0 ≤ weight - 2 / 5 := by grind
  have slope : 0 ≤ 1 / 5 + (19 / 10) * a := by grind
  have increasing := Rat.mul_nonneg offset slope
  have algebra : structuralScoreGap a weight =
      22 / 25 - (7 / 50) * a + (weight - 2 / 5) * (1 / 5 + (19 / 10) * a) := by
    unfold structuralScoreGap
    grind
  rw [algebra]
  grind

end QBD.Ch03

#print axioms QBD.Ch03.ten_vertex_internal_leaf_counts
#print axioms QBD.Ch03.four_vertex_skeleton_census
#print axioms QBD.Ch03.ten_vertex_symmetry_factors
#print axioms QBD.Ch03.ten_vertex_orbit_sizes
#print axioms QBD.Ch03.quantitative_supremacy
