module

public import QBDMathlib.Ch11.L11_3_6_ActionComplexityProportionality
public import Mathlib.Data.Fintype.Option

@[expose] public section

open QBD.Ch11
open scoped BigOperators

namespace QBDMathlib.Ch11

inductive DoubleStarVertex (p q : ℕ)
  | leftCenter
  | rightCenter
  | inLeaf (i : Fin p)
  | outLeaf (j : Fin q)
  deriving DecidableEq

namespace DoubleStarVertex

def vertexEquiv (p q : ℕ) : (Unit ⊕ (Unit ⊕ (Fin p ⊕ Fin q))) ≃ DoubleStarVertex p q where
  toFun
    | .inl _ => .leftCenter
    | .inr (.inl _) => .rightCenter
    | .inr (.inr (.inl i)) => .inLeaf i
    | .inr (.inr (.inr j)) => .outLeaf j
  invFun
    | .leftCenter => .inl ()
    | .rightCenter => .inr (.inl ())
    | .inLeaf i => .inr (.inr (.inl i))
    | .outLeaf j => .inr (.inr (.inr j))
  left_inv := by rintro (_ | _ | _ | _) <;> rfl
  right_inv := by intro x; cases x <;> rfl

instance (p q : ℕ) : Fintype (DoubleStarVertex p q) :=
  Fintype.ofEquiv _ (vertexEquiv p q)

theorem sum_vertices {p q : ℕ} {M : Type*} [AddCommMonoid M] (f : DoubleStarVertex p q → M) :
    ∑ x, f x = f .leftCenter + f .rightCenter + (∑ i, f (.inLeaf i)) + ∑ j, f (.outLeaf j) := by
  rw [← (vertexEquiv p q).sum_comp f]
  simp only [Fintype.sum_sum_type, vertexEquiv, Equiv.coe_fn_mk, Fintype.sum_unique]
  ac_rfl

def oldSite {p q : ℕ} : DoubleStarVertex p q → Fin 5
  | .leftCenter => 0
  | .rightCenter => 1
  | .inLeaf _ => 3
  | .outLeaf _ => 4

def newSite {p q : ℕ} : Option (DoubleStarVertex p q) → Fin 5
  | none => 2
  | some x => oldSite x

end DoubleStarVertex

open DoubleStarVertex

def orientedDoubleStar (p q : ℕ) : CausalGraph (DoubleStarVertex p q) where
  edge
    | .inLeaf _, .leftCenter => True
    | .leftCenter, .rightCenter => True
    | .rightCenter, .outLeaf _ => True
    | _, _ => False
  irrefl := by intro x; cases x <;> exact id
  asymm := by intro x y; cases x <;> cases y <;> simp

theorem centerEdge (p q : ℕ) : (orientedDoubleStar p q).edge .leftCenter .rightCenter :=
  trivial

abbrev nucleatedDoubleStar (p q : ℕ) := nucleate (orientedDoubleStar p q) (centerEdge p q)

open Classical in
noncomputable def starLength {V : Type} (site : V → Fin 5) (x y : V) : ℕ :=
  if x = y then 0 else
    leafDepth (site x) + leafDepth (site y) +
      (if siteCenter (site x) = siteCenter (site y) then 0 else 1)

theorem cast_starLength {V : Type} (site : V → Fin 5) (x y : V) :
    (starLength site x y : ℝ) = doubleStarCost site x y := by
  classical
  by_cases h : x = y <;> simp [starLength, doubleStarCost, h]

private theorem old_starWalk (p q : ℕ) (x y : DoubleStarVertex p q) :
    (orientedDoubleStar p q).UndirPath x y (starLength oldSite x y) := by
  classical
  cases x <;> cases y
  case leftCenter.leftCenter => simpa [starLength] using CausalGraph.Walk.nil (adj := (orientedDoubleStar p q).undirAdj) .leftCenter
  case leftCenter.rightCenter =>
    simpa [starLength, oldSite, leafDepth, siteCenter, Matrix.cons_val_zero, Matrix.cons_val_succ] using
      (CausalGraph.Walk.cons (show (orientedDoubleStar p q).undirAdj .leftCenter .rightCenter from Or.inl trivial)
        (CausalGraph.Walk.nil (adj := (orientedDoubleStar p q).undirAdj) .rightCenter))
  case leftCenter.inLeaf j =>
    simpa [starLength, oldSite, leafDepth, siteCenter, Matrix.cons_val_zero, Matrix.cons_val_succ] using
      (CausalGraph.Walk.cons (show (orientedDoubleStar p q).undirAdj .leftCenter (.inLeaf j) from Or.inr trivial)
        (CausalGraph.Walk.nil (adj := (orientedDoubleStar p q).undirAdj) (.inLeaf j)))
  case leftCenter.outLeaf j =>
    simpa [starLength, oldSite, leafDepth, siteCenter, Matrix.cons_val_zero, Matrix.cons_val_succ] using
      (CausalGraph.Walk.cons (show (orientedDoubleStar p q).undirAdj .leftCenter .rightCenter from Or.inl trivial)
        (CausalGraph.Walk.cons (show (orientedDoubleStar p q).undirAdj .rightCenter (.outLeaf j) from Or.inl trivial)
        (CausalGraph.Walk.nil (adj := (orientedDoubleStar p q).undirAdj) (.outLeaf j))))
  case rightCenter.leftCenter =>
    simpa [starLength, oldSite, leafDepth, siteCenter, Matrix.cons_val_zero, Matrix.cons_val_succ] using
      (CausalGraph.Walk.cons (show (orientedDoubleStar p q).undirAdj .rightCenter .leftCenter from Or.inr trivial)
        (CausalGraph.Walk.nil (adj := (orientedDoubleStar p q).undirAdj) .leftCenter))
  case rightCenter.rightCenter => simpa [starLength] using CausalGraph.Walk.nil (adj := (orientedDoubleStar p q).undirAdj) .rightCenter
  case rightCenter.inLeaf j =>
    simpa [starLength, oldSite, leafDepth, siteCenter, Matrix.cons_val_zero, Matrix.cons_val_succ] using
      (CausalGraph.Walk.cons (show (orientedDoubleStar p q).undirAdj .rightCenter .leftCenter from Or.inr trivial)
        (CausalGraph.Walk.cons (show (orientedDoubleStar p q).undirAdj .leftCenter (.inLeaf j) from Or.inr trivial)
        (CausalGraph.Walk.nil (adj := (orientedDoubleStar p q).undirAdj) (.inLeaf j))))
  case rightCenter.outLeaf j =>
    simpa [starLength, oldSite, leafDepth, siteCenter, Matrix.cons_val_zero, Matrix.cons_val_succ] using
      (CausalGraph.Walk.cons (show (orientedDoubleStar p q).undirAdj .rightCenter (.outLeaf j) from Or.inl trivial)
        (CausalGraph.Walk.nil (adj := (orientedDoubleStar p q).undirAdj) (.outLeaf j)))
  case inLeaf.leftCenter i =>
    simpa [starLength, oldSite, leafDepth, siteCenter, Matrix.cons_val_zero, Matrix.cons_val_succ] using
      (CausalGraph.Walk.cons (show (orientedDoubleStar p q).undirAdj (.inLeaf i) .leftCenter from Or.inl trivial)
        (CausalGraph.Walk.nil (adj := (orientedDoubleStar p q).undirAdj) .leftCenter))
  case inLeaf.rightCenter i =>
    simpa [starLength, oldSite, leafDepth, siteCenter, Matrix.cons_val_zero, Matrix.cons_val_succ] using
      (CausalGraph.Walk.cons (show (orientedDoubleStar p q).undirAdj (.inLeaf i) .leftCenter from Or.inl trivial)
        (CausalGraph.Walk.cons (show (orientedDoubleStar p q).undirAdj .leftCenter .rightCenter from Or.inl trivial)
        (CausalGraph.Walk.nil (adj := (orientedDoubleStar p q).undirAdj) .rightCenter)))
  case inLeaf.inLeaf i j =>
    by_cases he : i = j
    · subst j
      simpa [starLength] using CausalGraph.Walk.nil (adj := (orientedDoubleStar p q).undirAdj) (.inLeaf i)
    · simpa [starLength, oldSite, leafDepth, siteCenter, Matrix.cons_val_zero, Matrix.cons_val_succ, he] using
        (CausalGraph.Walk.cons (show (orientedDoubleStar p q).undirAdj (.inLeaf i) .leftCenter from Or.inl trivial)
        (CausalGraph.Walk.cons (show (orientedDoubleStar p q).undirAdj .leftCenter (.inLeaf j) from Or.inr trivial)
        (CausalGraph.Walk.nil (adj := (orientedDoubleStar p q).undirAdj) (.inLeaf j))))
  case inLeaf.outLeaf i j =>
    simpa [starLength, oldSite, leafDepth, siteCenter, Matrix.cons_val_zero, Matrix.cons_val_succ] using
      (CausalGraph.Walk.cons (show (orientedDoubleStar p q).undirAdj (.inLeaf i) .leftCenter from Or.inl trivial)
        (CausalGraph.Walk.cons (show (orientedDoubleStar p q).undirAdj .leftCenter .rightCenter from Or.inl trivial)
        (CausalGraph.Walk.cons (show (orientedDoubleStar p q).undirAdj .rightCenter (.outLeaf j) from Or.inl trivial)
        (CausalGraph.Walk.nil (adj := (orientedDoubleStar p q).undirAdj) (.outLeaf j)))))
  case outLeaf.leftCenter i =>
    simpa [starLength, oldSite, leafDepth, siteCenter, Matrix.cons_val_zero, Matrix.cons_val_succ] using
      (CausalGraph.Walk.cons (show (orientedDoubleStar p q).undirAdj (.outLeaf i) .rightCenter from Or.inr trivial)
        (CausalGraph.Walk.cons (show (orientedDoubleStar p q).undirAdj .rightCenter .leftCenter from Or.inr trivial)
        (CausalGraph.Walk.nil (adj := (orientedDoubleStar p q).undirAdj) .leftCenter)))
  case outLeaf.rightCenter i =>
    simpa [starLength, oldSite, leafDepth, siteCenter, Matrix.cons_val_zero, Matrix.cons_val_succ] using
      (CausalGraph.Walk.cons (show (orientedDoubleStar p q).undirAdj (.outLeaf i) .rightCenter from Or.inr trivial)
        (CausalGraph.Walk.nil (adj := (orientedDoubleStar p q).undirAdj) .rightCenter))
  case outLeaf.inLeaf i j =>
    simpa [starLength, oldSite, leafDepth, siteCenter, Matrix.cons_val_zero, Matrix.cons_val_succ] using
      (CausalGraph.Walk.cons (show (orientedDoubleStar p q).undirAdj (.outLeaf i) .rightCenter from Or.inr trivial)
        (CausalGraph.Walk.cons (show (orientedDoubleStar p q).undirAdj .rightCenter .leftCenter from Or.inr trivial)
        (CausalGraph.Walk.cons (show (orientedDoubleStar p q).undirAdj .leftCenter (.inLeaf j) from Or.inr trivial)
        (CausalGraph.Walk.nil (adj := (orientedDoubleStar p q).undirAdj) (.inLeaf j)))))
  case outLeaf.outLeaf i j =>
    by_cases he : i = j
    · subst j
      simpa [starLength] using CausalGraph.Walk.nil (adj := (orientedDoubleStar p q).undirAdj) (.outLeaf i)
    · simpa [starLength, oldSite, leafDepth, siteCenter, Matrix.cons_val_zero, Matrix.cons_val_succ, he] using
        (CausalGraph.Walk.cons (show (orientedDoubleStar p q).undirAdj (.outLeaf i) .rightCenter from Or.inr trivial)
        (CausalGraph.Walk.cons (show (orientedDoubleStar p q).undirAdj .rightCenter (.outLeaf j) from Or.inl trivial)
        (CausalGraph.Walk.nil (adj := (orientedDoubleStar p q).undirAdj) (.outLeaf j))))

private theorem old_starEdge_cost {p q : ℕ} {x y : DoubleStarVertex p q}
    (h : (orientedDoubleStar p q).undirAdj x y) : doubleStarCost oldSite x y = 1 := by
  classical
  cases x <;> cases y <;>
    simp_all [CausalGraph.undirAdj, orientedDoubleStar, doubleStarCost, oldSite, leafDepth,
      siteCenter, Matrix.cons_val_zero]

theorem orientedDoubleStar_distance (p q : ℕ) (x y : DoubleStarVertex p q) :
    (orientedDoubleStar p q).distance x y = some (starLength oldSite x y) := by
  apply CausalGraph.shortestDistance_eq_some.mpr
  refine ⟨old_starWalk p q x y, ?_⟩
  intro n h
  have hl : doubleStarCost oldSite x y ≤ (n : ℝ) := by
    induction h with
    | nil => simp [doubleStarCost_self]
    | cons e _ ih =>
      rw [Nat.cast_add, Nat.cast_one]
      exact (doubleStarCost_triangle oldSite _ _ _).trans
        (by rw [old_starEdge_cost e]; linarith)
  rw [← cast_starLength] at hl
  exact_mod_cast hl

theorem orientedDoubleStar_cost (p q : ℕ) :
    graphCost (orientedDoubleStar p q) = doubleStarCost oldSite := by
  funext x y
  unfold graphCost
  rw [orientedDoubleStar_distance]
  exact cast_starLength _ _ _

theorem nucleatedDoubleStar_cost (p q : ℕ) :
    graphCost (nucleatedDoubleStar p q) = doubleStarCost newSite := by
  have hf (x : DoubleStarVertex p q) :
      graphCost (nucleatedDoubleStar p q) none (some x) = doubleStarCost newSite none (some x) := by
    unfold graphCost
    rw [nucleation_fresh_distance _ (centerEdge p q) x
      (orientedDoubleStar_distance p q .leftCenter x) (orientedDoubleStar_distance p q .rightCenter x)]
    classical
    cases x <;> norm_num [starLength, newSite, oldSite, doubleStarCost, leafDepth, siteCenter,
      Matrix.cons_val_zero, Matrix.cons_val_succ]
  funext x y
  cases x with
  | none =>
    cases y with
    | none =>
      rw [doubleStarCost_self]
      unfold graphCost
      rw [((nucleatedDoubleStar p q).distance_zero_iff none none).2 rfl]
      simp
    | some y => exact hf y
  | some x =>
    cases y with
    | none =>
      unfold graphCost
      rw [(nucleatedDoubleStar p q).distance_symm (some x) none, doubleStarCost_symm]
      exact hf x
    | some y =>
      unfold graphCost
      rw [nucleation_preserves_old_distance _ (centerEdge p q), orientedDoubleStar_distance]
      classical
      by_cases h : x = y
      · simp [starLength, doubleStarCost, h]
      · by_cases hc : siteCenter (oldSite x) = siteCenter (oldSite y) <;>
          simp [starLength, doubleStarCost, newSite, h, hc]

end QBDMathlib.Ch11
