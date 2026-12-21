module

public import QBDMathlib.Ch11.L11_3_3_MeasureDilution
public import QBDMathlib.Ch11.L11_3_4_TransportFeasibility
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Tactic.FinCases

@[expose] public section

open scoped BigOperators

namespace QBDMathlib.Ch11

variable {V : Type}

/-- Site codes are the left center, right center, fresh center, left leaves,
and right leaves, in that order. The pre-state leaves the fresh center unused. -/
def siteCenter (i : Fin 5) : Fin 3 := ![0, 1, 2, 0, 1] i

def leafDepth (i : Fin 5) : ℕ := ![0, 0, 0, 1, 1] i

open Classical in
noncomputable def doubleStarCost (site : V → Fin 5) (x y : V) : ℝ :=
  if x = y then 0 else
    (leafDepth (site x) + leafDepth (site y) +
      (if siteCenter (site x) = siteCenter (site y) then 0 else 1) : ℕ)

theorem doubleStarCost_self (site : V → Fin 5) (x : V) : doubleStarCost site x x = 0 := by
  classical
  simp [doubleStarCost]

theorem doubleStarCost_symm (site : V → Fin 5) (x y : V) :
    doubleStarCost site x y = doubleStarCost site y x := by
  classical
  by_cases h : x = y
  · subst y
    rfl
  · by_cases hc : siteCenter (site x) = siteCenter (site y) <;>
      simp [doubleStarCost, h, Ne.symm h, hc, eq_comm (a := siteCenter (site y)),
        Nat.add_comm (leafDepth (site y)) (leafDepth (site x))]

theorem doubleStarCost_nonneg (site : V → Fin 5) (x y : V) :
    0 ≤ doubleStarCost site x y := by
  classical
  unfold doubleStarCost
  split <;> positivity

theorem doubleStarCost_triangle (site : V → Fin 5) (x y z : V) :
    doubleStarCost site x z ≤ doubleStarCost site x y + doubleStarCost site y z := by
  classical
  by_cases hxy : x = y
  · subst y
    simp [doubleStarCost_self]
  by_cases hyz : y = z
  · subst z
    simp [doubleStarCost_self]
  by_cases hxz : x = z
  · subst z
    rw [doubleStarCost_self]
    exact add_nonneg (doubleStarCost_nonneg site x y) (doubleStarCost_nonneg site y x)
  simp only [doubleStarCost, ite_eq_right hxy, ite_eq_right hyz, ite_eq_right hxz]
  rw [← Nat.cast_add, Nat.cast_le]
  by_cases ha : siteCenter (site x) = siteCenter (site y) <;>
    by_cases hb : siteCenter (site y) = siteCenter (site z) <;>
    by_cases hc : siteCenter (site x) = siteCenter (site z) <;>
    simp_all <;> omega

def doubleStarPotential (hi : Bool) (i : Fin 5) : ℝ :=
  ![1, 0, (if hi then 1 else 0), 2, -1] i

private theorem potential_bound (hi : Bool) (i j : Fin 5) :
    doubleStarPotential hi i - doubleStarPotential hi j ≤
      ((leafDepth i + leafDepth j + (if siteCenter i = siteCenter j then 0 else 1) : ℕ) : ℝ) := by
  cases hi <;> fin_cases i <;> fin_cases j <;>
    norm_num [doubleStarPotential, leafDepth, siteCenter, Matrix.cons_val_zero, Matrix.cons_val_succ]

private theorem potential_tight (hi : Bool) (i j : Fin 5)
    (hx : i = 0 ∨ i = 3 ∨ i = 2 ∧ hi = true)
    (hy : j = 1 ∨ j = 4 ∨ j = 2 ∧ hi = false) :
    ((leafDepth i + leafDepth j + (if siteCenter i = siteCenter j then 0 else 1) : ℕ) : ℝ) =
      doubleStarPotential hi i - doubleStarPotential hi j := by
  rcases hx with rfl | rfl | ⟨rfl, rfl⟩ <;> rcases hy with rfl | rfl | ⟨rfl, h⟩ <;>
    simp_all [doubleStarPotential, leafDepth, siteCenter, Matrix.cons_val_zero] <;>
    (try cases hi) <;>
    norm_num [doubleStarPotential, leafDepth, siteCenter, Matrix.cons_val_zero, Matrix.cons_val_succ]

variable [Fintype V]

noncomputable def siteBalance (site : V → Fin 5) (μ ν : Distribution V) (i : Fin 5) : ℝ :=
  ∑ x, if site x = i then μ.mass x - ν.mass x else 0

theorem doubleStar_optimal_cost (site : V → Fin 5) (μ ν : Distribution V) (hi : Bool)
    (hs : ∀ x, ν.mass x < μ.mass x → site x = 0 ∨ site x = 3 ∨ site x = 2 ∧ hi = true)
    (ht : ∀ y, μ.mass y < ν.mass y → site y = 1 ∨ site y = 4 ∨ site y = 2 ∧ hi = false) :
    W1 (doubleStarCost site) μ ν =
      ∑ i, doubleStarPotential hi i * siteBalance site μ ν i := by
  classical
  rw [W1_eq_of_residual_potential μ ν (doubleStarCost site) (doubleStarPotential hi ∘ site)]
  · unfold siteBalance
    simp only [Finset.mul_sum]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro x _
    simp only [Function.comp_apply, mul_ite, mul_zero]
    simp
  · intro x
    simp [doubleStarCost]
  · intro x y
    by_cases he : x = y
    · subst y
      simp [doubleStarCost]
    · simpa [doubleStarCost, he] using potential_bound hi (site x) (site y)
  · intro x y hx hy
    have he : x ≠ y := fun h => by subst y; linarith
    simpa [doubleStarCost, he] using potential_tight hi (site x) (site y) (hs x hx) (ht y hy)

theorem doubleStar_cost_formula (site : V → Fin 5) (μ ν : Distribution V)
    (a b s L R : ℝ)
    (hs : ∀ x, ν.mass x < μ.mass x →
      site x = 0 ∨ site x = 3 ∨ site x = 2 ∧ b ≤ a)
    (ht : ∀ y, μ.mass y < ν.mass y →
      site y = 1 ∨ site y = 4 ∨ site y = 2 ∧ a < b)
    (hu : siteBalance site μ ν 0 = s - a - L)
    (hw : siteBalance site μ ν 2 = a - b)
    (hL : siteBalance site μ ν 3 = L)
    (hR : siteBalance site μ ν 4 = -R) :
    W1 (doubleStarCost site) μ ν = L + R + s - min a b := by
  let hi : Bool := decide (b ≤ a)
  have h := doubleStar_optimal_cost site μ ν hi
    (fun x hx => by simpa [hi] using hs x hx)
    (fun y hy => by simpa [hi, not_le] using ht y hy)
  rw [Fin.sum_univ_succ, Fin.sum_univ_succ, Fin.sum_univ_succ, Fin.sum_univ_succ,
    Fin.sum_univ_succ] at h
  simp only [Finset.univ_eq_empty, Finset.sum_empty, add_zero] at h
  norm_num [doubleStarPotential, Matrix.cons_val_zero, Matrix.cons_val_succ] at h
  rw [hu, hw, hL, hR] at h
  by_cases hab : b ≤ a
  · simp [hi, hab] at h ⊢
    linarith
  · simp [hi, hab, min_eq_left (le_of_lt (lt_of_not_ge hab))] at h ⊢
    linarith

/-- Subtract the certified costs, charging one unit per unit of lost leaf mass. -/
theorem contraction_identity {W₀ W₁ L R s a b Iu Iv : ℝ}
    (ha : 0 < a) (hb : 0 < b) (hu : 0 ≤ Iu) (hv : 0 ≤ Iv)
    (h₀ : W₀ = L + R + s) (h₁ : W₁ = (L-a*Iu) + (R-b*Iv) + s - min a b) :
    W₀-W₁ = min a b + a*Iu + b*Iv ∧ 0 < W₀-W₁ := by
  rw [h₀, h₁]
  constructor
  · ring
  · have hm := lt_min ha hb
    have hu' := mul_nonneg ha.le hu
    have hv' := mul_nonneg hb.le hv
    linarith

end QBDMathlib.Ch11
