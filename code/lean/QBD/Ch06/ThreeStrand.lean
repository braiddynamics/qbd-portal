module

public import QBD.Ch06.L6_1_3_ReducibilityOfTrivialTopologies

@[expose] public section

namespace QBD.Ch06

def swap (i x : Nat) : Nat :=
  if x = i then i + 1 else if x = i + 1 then i else x

private theorem swap_twice (i x : Nat) : swap i (swap i x) = x := by
  by_cases hx : x = i
  · subst x
    simp [swap]
  by_cases hy : x = i + 1
  · subst x
    simp [swap]
  · simp [swap, hx, hy]

private def position (word : BraidWord 3) (x : Nat) : Nat :=
  word.foldl (fun p g => swap g.index.val p) x

private theorem position_equiv (h : BraidEquiv (n := 3) a b) :
    ∀ x, position a x = position b x := by
  induction h with
  | refl => intro x; rfl
  | symm _ ih => exact fun x => (ih x).symm
  | trans _ _ ih₁ ih₂ => exact fun x => (ih₁ x).trans (ih₂ x)
  | cons g _ ih => exact fun x => ih (swap g.index.val x)
  | cancel g tail =>
    intro x
    change position tail (swap g.index.val (swap g.index.val x)) = position tail x
    rw [swap_twice]
  | braid i j adjacent tail =>
    intro x
    have hi : i.val = 0 := by have h := j.isLt; omega
    have hj : j.val = 1 := by omega
    change position tail (swap i.val (swap j.val (swap i.val x))) =
      position tail (swap j.val (swap i.val (swap j.val x)))
    rw [hi, hj]
    congr 1
    by_cases x0 : x = 0
    · subst x; decide
    by_cases x1 : x = 1
    · subst x; decide
    by_cases x2 : x = 2
    · subst x; decide
    simp [swap, x0, x1, show x ≠ 1 + 1 from x2]
  | commute i j apart tail => have h := j.isLt; omega

theorem three_ribbon_nonabelian : ¬ ArtinBraid.IsAbelian 3 := by
  intro abelian
  have h := abelian (ArtinBraid.ofWord [s1]) (ArtinBraid.ofWord [s2])
  change Quot.mk BraidEquiv [s1, s2] = Quot.mk BraidEquiv [s2, s1] at h
  let action : ArtinBraid 3 → Nat := Quot.lift (fun w => position w 0)
    (fun _ _ e => position_equiv e 0)
  have incompatible := congrArg action h
  change (2 : Nat) = 1 at incompatible
  omega


def swapFin (g : Crossing 3) (x : Fin 3) : Fin 3 :=
  ⟨swap g.index.val x.val, by
    have hg := g.index.isLt
    have hx := x.isLt
    unfold swap
    split <;> (try split) <;> omega⟩

private theorem swapFin_inverse (g : Crossing 3) (x : Fin 3) :
    swapFin g.inverse (swapFin g x) = x := Fin.ext (swap_twice _ _)

/-- The output position of an input ribbon. -/
def endpoint (word : BraidWord 3) (x : Fin 3) : Fin 3 :=
  word.foldl (fun p g => swapFin g p) x

theorem endpoint_invariant (h : BraidEquiv (n := 3) a b) (x : Fin 3) :
    endpoint a x = endpoint b x := by
  have val_eq (word : BraidWord 3) (p : Fin 3) : (endpoint word p).val = position word p.val := by
    induction word generalizing p with
    | nil => rfl
    | cons g tail ih => exact ih (swapFin g p)
  exact Fin.ext ((val_eq a x).trans ((position_equiv h x.val).trans (val_eq b x).symm))

/-- Stack framed diagrams, carrying the second twist through the first endpoint permutation. -/
def TripartiteBraid.stack (a b : TripartiteBraid) : TripartiteBraid :=
  ⟨a.word ++ b.word, fun x => a.twist x + b.twist (endpoint a.word x)⟩

theorem TripartiteBraid.stack_assoc (a b c : TripartiteBraid) :
    (a.stack b).stack c = a.stack (b.stack c) := by
  simp [TripartiteBraid.stack, endpoint, List.foldl_append, List.append_assoc, Int.add_assoc]

def pairHit (g : Crossing 3) (x y : Fin 3) : Bool :=
  (x.val == g.index.val && y.val == g.index.val + 1) ||
    (y.val == g.index.val && x.val == g.index.val + 1)

/-- Signed crossings between two input labels. For pure braid closures this
is the diagrammatic count used before dividing by two to compute linking. -/
def pairCrossings : BraidWord 3 → Fin 3 → Fin 3 → Int
  | [], _, _ => 0
  | g :: tail, x, y =>
    (if pairHit g x y then g.sign else 0) + pairCrossings tail (swapFin g x) (swapFin g y)

private theorem pair_crossings_append (a b : BraidWord 3) (x y : Fin 3) :
    pairCrossings (a ++ b) x y =
      pairCrossings a x y + pairCrossings b (endpoint a x) (endpoint a y) := by
  induction a generalizing x y with
  | nil => simp [pairCrossings, endpoint]
  | cons g tail ih =>
    change _ + pairCrossings (tail ++ b) (swapFin g x) (swapFin g y) = _
    rw [ih]
    exact (Int.add_assoc _ _ _).symm

private theorem fin3_cases (x : Fin 3) : x = 0 ∨ x = 1 ∨ x = 2 := by
  have bound := x.isLt
  have h : x.val = 0 ∨ x.val = 1 ∨ x.val = 2 := by omega
  rcases h with a | b | c
  · exact .inl (Fin.ext a)
  · exact .inr (.inl (Fin.ext b))
  · exact .inr (.inr (Fin.ext c))

private theorem pair_hit_after_swap (g : Crossing 3) (x y : Fin 3) :
    pairHit g.inverse (swapFin g x) (swapFin g y) = pairHit g x y := by
  obtain ⟨i, p⟩ := g
  have bound := i.isLt
  have indices : i = 0 ∨ i = 1 := by
    have h : i.val = 0 ∨ i.val = 1 := by omega
    exact h.elim (fun h => .inl (Fin.ext h)) (fun h => .inr (Fin.ext h))
  rcases indices with rfl | rfl <;>
    rcases fin3_cases x with rfl | rfl | rfl <;>
    rcases fin3_cases y with rfl | rfl | rfl <;> rfl

private theorem pair_crossings_artin (x y : Fin 3) :
    pairCrossings [s1, s2, s1] x y = pairCrossings [s2, s1, s2] x y := by
  rcases fin3_cases x with rfl | rfl | rfl <;>
    rcases fin3_cases y with rfl | rfl | rfl <;> decide

theorem pair_crossings_invariant (h : BraidEquiv (n := 3) a b) (x y : Fin 3) :
    pairCrossings a x y = pairCrossings b x y := by
  induction h generalizing x y with
  | refl => rfl
  | symm _ ih => exact (ih x y).symm
  | trans _ _ ih₁ ih₂ => exact (ih₁ x y).trans (ih₂ x y)
  | cons g _ ih => simp only [pairCrossings, ih]
  | cancel g tail =>
    simp only [pairCrossings, pair_hit_after_swap, swapFin_inverse, Crossing.inverse_sign]
    cases pairHit g x y <;> simp <;> omega
  | braid i j adjacent tail =>
    have bound := j.isLt
    have hi : i.val = 0 := by omega
    have hj : j.val = 1 := by omega
    have hi' : i = 0 := Fin.ext hi
    have hj' : j = 1 := Fin.ext hj
    subst i
    subst j
    change pairCrossings ([s1, s2, s1] ++ tail) x y =
      pairCrossings ([s2, s1, s2] ++ tail) x y
    simp only [pair_crossings_append, pair_crossings_artin,
      endpoint_invariant artin_braid_relation]
  | commute i j apart _ => have bound := j.isLt; omega

/-- Writhe vanishes on this commutator even though its strand permutation is nontrivial. -/
theorem zero_writhe_nontrivial :
    ∃ word : BraidWord 3, writhe word = 0 ∧ ¬ BraidEquiv word [] := by
  refine ⟨[s1, s2, s1.inverse, s2.inverse], rfl, ?_⟩
  intro h
  have impossible := position_equiv h 0
  change (1 : Nat) = 0 at impossible
  omega

end QBD.Ch06

#print axioms QBD.Ch06.three_ribbon_nonabelian
#print axioms QBD.Ch06.endpoint_invariant
#print axioms QBD.Ch06.TripartiteBraid.stack_assoc
#print axioms QBD.Ch06.pair_crossings_invariant
#print axioms QBD.Ch06.zero_writhe_nontrivial
