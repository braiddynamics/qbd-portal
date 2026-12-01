import Std

namespace QBD.Ch09

/-- A crossing number realizes the minimum over all diagrams of the same knot. -/
def MinimumCrossings (isotopy : Setoid Diagram) (crossings : Diagram → Nat)
    (d : Diagram) (n : Nat) : Prop :=
  (∃ e, isotopy.r d e ∧ crossings e = n) ∧
    ∀ e, isotopy.r d e → n ≤ crossings e

theorem minimum_crossings_exists (isotopy : Setoid Diagram) (crossings : Diagram → Nat)
    (d : Diagram) : ∃ n, MinimumCrossings isotopy crossings d n := by
  classical
  have search (n : Nat) : (∃ e, isotopy.r d e ∧ crossings e = n) →
      ∃ m, MinimumCrossings isotopy crossings d m := by
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro witness
      by_cases h : ∃ e, isotopy.r d e ∧ crossings e < n
      · obtain ⟨e, he, hn⟩ := h
        exact ih (crossings e) hn ⟨e, he, rfl⟩
      · exact ⟨n, witness, fun e he => Nat.le_of_not_gt (fun hn => h ⟨e, he, hn⟩)⟩
  exact search (crossings d) ⟨d, isotopy.refl d, rfl⟩

inductive RewritePath (rewrite : Diagram → Diagram → Prop) : Diagram → Diagram → Prop
  | nil (d) : RewritePath rewrite d d
  | cons : rewrite a b → RewritePath rewrite b c → RewritePath rewrite a c

theorem protected_path_isotopy (isotopy : Setoid Diagram) {rewrite : Diagram → Diagram → Prop}
    (preserves : ∀ a b, rewrite a b → isotopy.r a b) {a b}
    (path : RewritePath rewrite a b) : isotopy.r a b := by
  induction path with
  | nil d => exact isotopy.refl d
  | cons step _ ih => exact isotopy.trans (preserves _ _ step) ih

theorem minimum_crossings_preserved (isotopy : Setoid Diagram) (crossings : Diagram → Nat)
    {rewrite : Diagram → Diagram → Prop} (preserves : ∀ a b, rewrite a b → isotopy.r a b)
    {a b : Diagram} {m n : Nat} (path : RewritePath rewrite a b)
    (ha : MinimumCrossings isotopy crossings a m) (hb : MinimumCrossings isotopy crossings b n) :
    m = n := by
  have h := protected_path_isotopy isotopy preserves path
  obtain ⟨x, hx, rfl⟩ := ha.1
  obtain ⟨y, hy, rfl⟩ := hb.1
  exact Nat.le_antisymm (ha.2 y (isotopy.trans h hy))
    (hb.2 x (isotopy.trans (isotopy.symm h) hx))

theorem no_smaller_crossings (isotopy : Setoid Diagram) (crossings : Diagram → Nat)
    {rewrite : Diagram → Diagram → Prop} (preserves : ∀ a b, rewrite a b → isotopy.r a b)
    {a b : Diagram} {m n : Nat} (ha : MinimumCrossings isotopy crossings a m)
    (hb : MinimumCrossings isotopy crossings b n) (h : n < m) : ¬ RewritePath rewrite a b :=
  fun path => Nat.ne_of_lt h (minimum_crossings_preserved isotopy crossings preserves path ha hb).symm

def peakBarrier (energy : Diagram → Int) (initial : Diagram) (path : List Diagram) : Int :=
  path.foldr (fun d peak => max (energy d - energy initial) peak) 0

theorem peak_barrier_ge (energy : Diagram → Int) (initial : Diagram)
    (path : List Diagram) {crossingBarrier : Int}
    (escape : ∃ d ∈ path, crossingBarrier ≤ energy d - energy initial) :
    crossingBarrier ≤ peakBarrier energy initial path := by
  obtain ⟨d, hm, he⟩ := escape
  induction path with
  | nil => simp at hm
  | cons x xs ih =>
    change crossingBarrier ≤ max (energy x - energy initial) (peakBarrier energy initial xs)
    rcases List.mem_cons.mp hm with rfl | ht
    · exact Int.le_trans he (Int.le_max_left ..)
    · exact Int.le_trans (ih ht) (Int.le_max_right ..)

end QBD.Ch09
