module
public import Init
@[expose] public section

namespace QBD.Ch17

/-- In the two infinite families, the parameter counts ranks above 1 and 4. -/
inductive ADEComponent
  | A (extra : Nat)
  | D (extra : Nat)
  | E6 | E7 | E8
  deriving DecidableEq

namespace ADEComponent

def rank : ADEComponent → Nat
  | .A n => n + 1
  | .D n => n + 4
  | .E6 => 6
  | .E7 => 7
  | .E8 => 8

def roots (c : ADEComponent) : Nat :=
  match c with
  | .A _ => (c.rank + 1) * c.rank
  | .D _ => (2 * (c.rank - 1)) * c.rank
  | .E6 => 72
  | .E7 => 126
  | .E8 => 240

def D16 : ADEComponent := .D 12

theorem positive_rank (c : ADEComponent) : 0 < c.rank := by
  cases c <;> simp [rank] <;> omega

theorem root_count_A (n : Nat) :
    (.A n : ADEComponent).roots = (n+1)*(n+2) :=
  Nat.mul_comm _ _

theorem root_count_D (n : Nat) :
    (.D n : ADEComponent).roots = 2*(n+4)*(n+3) := by
  change (2*(n+3))*(n+4) = (2*(n+4))*(n+3)
  rw [Nat.mul_assoc, Nat.mul_assoc, Nat.mul_comm (n+3) (n+4)]

theorem rank16_bound (c : ADEComponent) (hr : c.rank ≤ 16) :
    c.roots ≤ 30*c.rank ∧ (c.roots = 30*c.rank ↔ c = D16 ∨ c = .E8) := by
  cases c with
  | A n =>
    have h : n + 1 ≤ 16 := hr
    have hlt : (n+2)*(n+1) < 30*(n+1) :=
      Nat.mul_lt_mul_of_pos_right (by omega) (by omega)
    exact ⟨Nat.le_of_lt hlt, by simp [roots, rank, D16, Nat.ne_of_lt hlt]⟩
  | D n =>
    have h : n + 4 ≤ 16 := hr
    have hle : 2*(n+3) ≤ 30 := by omega
    change (2*(n+3))*(n+4) ≤ 30*(n+4) ∧
      ((2*(n+3))*(n+4) = 30*(n+4) ↔ ADEComponent.D n = D16 ∨ ADEComponent.D n = .E8)
    refine ⟨Nat.mul_le_mul_right _ hle, ?_⟩
    rw [Nat.mul_right_cancel_iff (by omega : 0 < n+4)]
    simp only [D16, ADEComponent.D.injEq, reduceCtorEq, or_false]
    omega
  | E6 => decide
  | E7 => decide
  | E8 => decide

theorem rank8_bound (c : ADEComponent) (hr : c.rank ≤ 8) (hne : c ≠ .E8) :
    c.roots ≤ 18*c.rank := by
  cases c with
  | A n =>
    have h : n+1 ≤ 8 := hr
    exact Nat.mul_le_mul_right (n+1) (by omega : n+2 ≤ 18)
  | D n =>
    have h : n+4 ≤ 8 := hr
    exact Nat.mul_le_mul_right (n+4) (by omega : 2*(n+3) ≤ 18)
  | E6 => decide
  | E7 => decide
  | E8 => exact False.elim (hne rfl)

def totalRank (cs : List ADEComponent) : Nat := (cs.map rank).sum
def totalRoots (cs : List ADEComponent) : Nat := (cs.map roots).sum

theorem rank16_sum_bound (cs : List ADEComponent) (hr : totalRank cs ≤ 16) :
    totalRoots cs ≤ 30 * totalRank cs ∧
    (totalRoots cs = 30 * totalRank cs → ∀ c ∈ cs, c = D16 ∨ c = .E8) := by
  induction cs with
  | nil => simp [totalRank, totalRoots]
  | cons c cs ih =>
    change c.rank + totalRank cs ≤ 16 at hr
    have hc := rank16_bound c (by omega)
    have hs := ih (by omega)
    change c.roots + totalRoots cs ≤ 30 * (c.rank + totalRank cs) ∧
      (c.roots + totalRoots cs = 30 * (c.rank + totalRank cs) →
        ∀ x ∈ c :: cs, x = D16 ∨ x = .E8)
    refine ⟨by omega, fun he x hx => ?_⟩
    rcases List.mem_cons.mp hx with rfl | hx
    · exact hc.2.mp (by omega)
    · exact hs.2 (by omega) x hx

theorem eq_nil_of_totalRank_zero (cs : List ADEComponent) (h : totalRank cs = 0) :
    cs = [] := by
  cases cs with
  | nil => rfl
  | cons c cs =>
    change c.rank + totalRank cs = 0 at h
    have := positive_rank c
    omega

theorem rank16_classification (cs : List ADEComponent) (hr : totalRank cs ≤ 16)
    (ht : totalRoots cs = 480) : cs = [D16] ∨ cs = [.E8, .E8] := by
  obtain ⟨hb, he⟩ := rank16_sum_bound cs hr
  have hr' : totalRank cs = 16 := by omega
  have hmember := he (by omega)
  cases cs with
  | nil => contradiction
  | cons c rest =>
    rcases hmember c (by simp) with rfl | rfl
    · change 16 + totalRank rest = 16 at hr'
      rw [eq_nil_of_totalRank_zero rest (by omega)]
      exact Or.inl rfl
    · change 8 + totalRank rest = 16 at hr'
      cases rest with
      | nil => contradiction
      | cons d tail =>
        rcases hmember d (by simp) with rfl | rfl
        · change 8 + (16 + totalRank tail) = 16 at hr'
          omega
        · change 8 + (8 + totalRank tail) = 16 at hr'
          rw [eq_nil_of_totalRank_zero tail (by omega)]
          exact Or.inr rfl

theorem rank8_sum_bound (cs : List ADEComponent) (hr : totalRank cs ≤ 8)
    (hne : .E8 ∉ cs) : totalRoots cs ≤ 18 * totalRank cs := by
  induction cs with
  | nil => decide
  | cons c cs ih =>
    change c.rank + totalRank cs ≤ 8 at hr
    have hc := rank8_bound c (by omega) (fun h => hne (h ▸ List.mem_cons_self))
    have hs := ih (by omega) (fun h => hne (List.mem_cons_of_mem _ h))
    change c.roots + totalRoots cs ≤ 18 * (c.rank + totalRank cs)
    omega

theorem rank_le_totalRank (cs : List ADEComponent) (x : ADEComponent) (hx : x ∈ cs) :
    x.rank ≤ totalRank cs := by
  induction cs with
  | nil => contradiction
  | cons c cs ih =>
    change x.rank ≤ c.rank + totalRank cs
    rcases List.mem_cons.mp hx with rfl | hm
    · omega
    · have := ih hm
      omega

theorem rank8_classification (cs : List ADEComponent) (hr : totalRank cs ≤ 8)
    (ht : totalRoots cs = 240) : cs = [.E8] := by
  induction cs with
  | nil => contradiction
  | cons c cs ih =>
    change c.rank + totalRank cs ≤ 8 at hr
    change c.roots + totalRoots cs = 240 at ht
    by_cases h : c = .E8
    · subst c
      change 8 + totalRank cs ≤ 8 at hr
      rw [eq_nil_of_totalRank_zero cs (by omega)]
    · by_cases hm : .E8 ∈ cs
      · have hd : 8 ≤ totalRank cs := rank_le_totalRank cs .E8 hm
        have := positive_rank c
        omega
      · have hb := rank8_sum_bound (c :: cs) hr (by
          intro hE
          rcases List.mem_cons.mp hE with hE | hE
          · exact h hE.symm
          · exact hm hE)
        change c.roots + totalRoots cs ≤ 18 * (c.rank + totalRank cs) at hb
        omega

end ADEComponent

end QBD.Ch17
