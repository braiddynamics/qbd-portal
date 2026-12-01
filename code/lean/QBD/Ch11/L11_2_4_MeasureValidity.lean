module

public import QBD.Ch11.Defs

@[expose] public section

namespace QBD.Ch11

open Classical in
private theorem sum_indicator (l : List V) (p : V → Prop) (a : Rat) :
    (l.map (fun x => if p x then a else 0)).sum =
      ((l.filter (fun x => decide (p x))).length : Rat) * a := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    by_cases hx : p x <;> simp [hx, ih] <;> grind

open Classical in
private theorem sum_pointMass (l : List V) (hn : l.Nodup) (u : V) (a : Rat) :
    (l.map (pointMass u a)).sum = pointMass u a u * (if u ∈ l then 1 else 0) := by
  induction l with
  | nil => simp [pointMass]
  | cons x xs ih =>
    obtain ⟨hx, hxs⟩ := List.nodup_cons.mp hn
    rw [List.map_cons, List.sum_cons, ih hxs]
    by_cases he : x = u
    · subst x
      simp [pointMass, hx, Rat.add_zero]
    · simp [pointMass, he, Ne.symm he, Rat.zero_add]

open Classical in
theorem sector_sum (e : Enumeration V) (u : V) (p : V → Prop) (a : Rat) :
    (e.vertices.map (sector e u p a)).sum = a := by
  unfold sector
  split
  · rw [sum_pointMass _ e.nodup]
    simp [pointMass, e.complete]
  · rename_i h
    unfold neighbors at *
    rw [sum_indicator]
    have hn : (e.vertices.filter (fun x => decide (p x))).length ≠ 0 := by
      intro hz
      exact h (by rw [List.eq_nil_of_length_eq_zero hz]; rfl)
    have hc : ((List.filter (fun x => decide (p x)) e.vertices).length : Rat) ≠ 0 := by
      intro hz
      apply hn
      have hh := congrArg Rat.num hz
      simpa using hh
    calc
      _ = a * ((List.filter (fun x => decide (p x)) e.vertices).length : Rat) /
            ((List.filter (fun x => decide (p x)) e.vertices).length : Rat) := by grind
      _ = a := Rat.mul_div_cancel hc

private theorem sum_add (l : List V) (f g : V → Rat) :
    (l.map (fun x => f x + g x)).sum = (l.map f).sum + (l.map g).sum := by
  induction l with
  | nil => simp [Rat.zero_add]
  | cons x xs ih => simp [ih]; grind

theorem lazyMeasure_valid (G : CausalGraph V) (e : Enumeration V)
    {alpha beta : Rat} (ha : 0 < alpha) (hb : 0 < beta) (h : alpha + 2 * beta = 1) (u : V) :
    (∀ x, 0 ≤ lazyMeasure G e alpha beta u x) ∧
      (e.vertices.map (lazyMeasure G e alpha beta u)).sum = 1 := by
  classical
  constructor
  · intro x
    have hp (m : Rat) (hm : 0 ≤ m) : 0 ≤ pointMass u m x := by
      unfold pointMass
      split <;> grind
    have hs (p : V → Prop) : 0 ≤ sector e u p beta x := by
      unfold sector
      split
      · exact hp beta (by grind)
      · split
        · have hn : 0 < ((neighbors e p).length : Rat) := by
            rw [Rat.lt_iff]
            simp
            rename_i h _
            cases hh : neighbors e p with
            | nil => simp [hh] at h
            | cons => simp
          exact Rat.le_of_lt ((Rat.lt_div_iff hn).2 (by simpa [Rat.zero_mul] using hb))
        · exact Rat.le_refl
    unfold lazyMeasure
    have := hp alpha (by grind)
    have := hs (G.past u)
    have := hs (G.future u)
    grind
  · unfold lazyMeasure
    rw [sum_add, sum_add, sum_pointMass _ e.nodup, sector_sum, sector_sum]
    simp [pointMass, e.complete]
    grind

theorem triality_measure_valid (G : CausalGraph V) (e : Enumeration V) (u : V) :
    (∀ x, 0 ≤ lazyMeasure G e (1/3) (1/3) u x) ∧
      (e.vertices.map (lazyMeasure G e (1/3) (1/3) u)).sum = 1 :=
  lazyMeasure_valid G e (by grind) (by grind) (by grind) u

end QBD.Ch11
