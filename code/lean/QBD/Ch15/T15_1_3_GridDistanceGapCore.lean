module

public import QBD.Ch15.Defs

@[expose] public section

namespace QBD.Ch15

def origin (h : 2 ≤ L) : GridPoint L := (⟨0, by omega⟩, ⟨0, by omega⟩)

def corner (h : 2 ≤ L) : GridPoint L :=
  (⟨L - 1, by omega⟩, ⟨L - 1, by omega⟩)

def BridgeStep (h : 2 ≤ L) (p q : GridPoint L) : Prop :=
  GridStep p q ∨ (p = origin h ∧ q = corner h) ∨ (p = corner h ∧ q = origin h)

private def height (p : GridPoint L) : Nat := p.1.val + p.2.val

private theorem height_step {p q : GridPoint L} (h : GridStep p q) :
    height q ≤ height p + 1 := by
  unfold height
  rcases h with ⟨h | h, e⟩ | ⟨e, h | h⟩
  all_goals first | rw [e]; omega | omega

private theorem height_path (path : Path (@GridStep L) p q n) :
    height q ≤ height p + n := by
  induction path with
  | nil => simp
  | cons edge _ ih =>
    have := height_step edge
    omega

private theorem horizontal (i j y : Fin L) (n : Nat) (h : i.val + n = j.val) :
    Path GridStep (i, y) (j, y) n := by
  induction n generalizing i with
  | zero => simpa [show i = j from Fin.ext (by omega)] using Path.nil (adj := GridStep) (j, y)
  | succ n ih =>
    let next : Fin L := ⟨i.val + 1, by have := j.isLt; omega⟩
    exact Path.cons (q := (next, y)) (Or.inl ⟨Or.inl rfl, rfl⟩) (ih next (by change i.val + 1 + n = j.val; omega))

private theorem vertical (x i j : Fin L) (n : Nat) (h : i.val + n = j.val) :
    Path GridStep (x, i) (x, j) n := by
  induction n generalizing i with
  | zero => simpa [show i = j from Fin.ext (by omega)] using Path.nil (adj := GridStep) (x, j)
  | succ n ih =>
    let next : Fin L := ⟨i.val + 1, by have := j.isLt; omega⟩
    exact Path.cons (q := (x, next)) (Or.inr ⟨rfl, Or.inl rfl⟩) (ih next (by change i.val + 1 + n = j.val; omega))

theorem bulk_shortest (h : 2 ≤ L) : Shortest GridStep (origin h) (corner h) (2 * (L - 1)) := by
  constructor
  · have east := horizontal (origin h).1 (corner h).1 (origin h).2 (L - 1) (Nat.zero_add _)
    have north := vertical (corner h).1 (origin h).2 (corner h).2 (L - 1) (Nat.zero_add _)
    simpa [origin, corner, Nat.two_mul] using east.append north
  · intro n path
    have bound := height_path path
    simp [height, origin, corner, Nat.two_mul] at bound ⊢
    exact bound

theorem topo_shortest (h : 2 ≤ L) : Shortest (BridgeStep h) (origin h) (corner h) 1 := by
  refine ⟨.cons (Or.inr (Or.inl ⟨rfl, rfl⟩)) (.nil _), ?_⟩
  intro n path
  have distinct : origin h ≠ corner h := by
    intro eq
    have := congrArg (fun p : GridPoint L => p.1.val) eq
    change 0 = L - 1 at this
    omega
  have zeroPath {p q : GridPoint L} (p₀ : Path (BridgeStep h) p q 0) : p = q := by
    cases p₀; rfl
  cases n with
  | zero => exact False.elim (distinct (zeroPath path))
  | succ n => omega

theorem grid_distance_ratio (h : 2 ≤ L) {bulk topo : Nat}
    (hb : Shortest GridStep (origin h) (corner h) bulk)
    (ht : Shortest (BridgeStep h) (origin h) (corner h) topo) :
    bulk / topo = 2 * (L - 1) := by
  have b := Nat.le_antisymm (hb.2 _ (bulk_shortest h).1) ((bulk_shortest h).2 _ hb.1)
  have t := Nat.le_antisymm (ht.2 _ (topo_shortest h).1) ((topo_shortest h).2 _ ht.1)
  simp [b, t]

end QBD.Ch15
