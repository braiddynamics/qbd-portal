module

public import QBD.Ch11.Defs

@[expose] public section

namespace QBD.Ch11
namespace CausalGraph

variable {V : Type} {adj : V → V → Prop}

theorem Walk.append {u v w : V} {m n : Nat}
    (h : Walk adj u v m) (k : Walk adj v w n) : Walk adj u w (m + n) := by
  induction h with
  | nil => simpa using k
  | cons e _ ih => simpa [Nat.succ_add] using Walk.cons e (ih k)

theorem Walk.reverse {u v : V} {n : Nat} (symm : ∀ {x y}, adj x y → adj y x)
    (h : Walk adj u v n) : Walk adj v u n := by
  induction h with
  | nil => exact .nil _
  | cons e _ ih => exact ih.append (.cons (symm e) (.nil _))

variable (G : CausalGraph V)

theorem distance_symm (u v : V) : G.distance u v = G.distance v u := by
  have rev {x y : V} {n : Nat} (h : G.UndirPath x y n) : G.UndirPath y x n :=
    h.reverse Or.symm
  cases h : G.distance u v with
  | none =>
    symm
    apply shortestDistance_eq_none.mpr
    intro ⟨n, hn⟩
    exact shortestDistance_eq_none.mp h ⟨n, rev hn⟩
  | some n =>
    symm
    obtain ⟨hw, hm⟩ := shortestDistance_eq_some.mp h
    exact shortestDistance_eq_some.mpr ⟨rev hw, fun m hh => hm m (rev hh)⟩

theorem distance_le_walk {u v : V} {n : Nat} (h : G.UndirPath u v n) :
    ∃ m ≤ n, G.distance u v = some m := by
  obtain ⟨m, hm, hmin⟩ := exists_shortest ⟨n, h⟩
  exact ⟨m, hmin n h, shortestDistance_eq_some.mpr ⟨hm, hmin⟩⟩

theorem distance_triangle {u v w : V} {m n : Nat}
    (h : G.distance u v = some m) (k : G.distance v w = some n) :
    ∃ l ≤ m + n, G.distance u w = some l :=
  G.distance_le_walk ((shortestDistance_eq_some.mp h).1.append
    (shortestDistance_eq_some.mp k).1)

theorem distance_zero_iff (u v : V) : G.distance u v = some 0 ↔ u = v := by
  constructor
  · intro h
    have hp := (shortestDistance_eq_some.mp h).1
    cases hp
    rfl
  · rintro rfl
    exact shortestDistance_eq_some.mpr ⟨.nil _, fun _ _ => Nat.zero_le _⟩

theorem distance_adj {u v : V} (h : G.undirAdj u v) : G.distance u v = some 1 := by
  refine shortestDistance_eq_some.mpr ⟨.cons h (.nil _), ?_⟩
  intro m hw
  cases hw with
  | nil => exact False.elim (h.elim (G.irrefl _) (G.irrefl _))
  | cons => omega

theorem distance_edge {u v : V} (h : G.edge u v) : G.distance u v = some 1 :=
  G.distance_adj (Or.inl h)

open Classical in
theorem support_walk (e : Enumeration V) (a b : Rat) (u x : V)
    (h : lazyMeasure G e a b u x ≠ 0) : ∃ n ≤ 1, G.UndirPath u x n := by
  by_cases he : x = u
  · subst x
    exact ⟨0, by decide, .nil _⟩
  by_cases hp : G.past u x
  · exact ⟨1, by decide, .cons (Or.inr hp) (.nil _)⟩
  by_cases hf : G.future u x
  · exact ⟨1, by decide, .cons (Or.inl hf) (.nil _)⟩
  exfalso
  apply h
  have hz (p : V → Prop) (hn : ¬ p x) : sector e u p b x = 0 := by
    unfold sector
    split
    · simp [pointMass, he]
    · simp_all
  simp [lazyMeasure, pointMass, he, hz _ hp, hz _ hf, Rat.zero_add]

theorem support_distance_le_three (e : Enumeration V) (a b : Rat) {u v x y : V}
    (huv : G.edge u v) (hx : lazyMeasure G e a b u x ≠ 0)
    (hy : lazyMeasure G e a b v y ≠ 0) :
    ∃ n ≤ 3, G.distance x y = some n := by
  obtain ⟨i, hi, hxi⟩ := G.support_walk e a b u x hx
  obtain ⟨j, hj, hyj⟩ := G.support_walk e a b v y hy
  have mid : G.UndirPath u v 1 := .cons (Or.inl huv) (.nil v)
  obtain ⟨n, hn, hd⟩ := G.distance_le_walk
    ((hxi.reverse Or.symm).append (mid.append hyj))
  exact ⟨n, by omega, hd⟩

end CausalGraph

def singleEdge : CausalGraph Bool where
  edge u v := u = false ∧ v = true
  irrefl := by intro u; cases u <;> simp
  asymm := by intro u v h; rcases h with ⟨rfl, rfl⟩; simp

theorem singleEdge_no_backward_path :
    CausalGraph.shortestDistance singleEdge.edge true false = none := by
  apply CausalGraph.shortestDistance_eq_none.mpr
  rintro ⟨n, h⟩
  cases h with
  | cons h _ => exact Bool.noConfusion h.1

end QBD.Ch11
