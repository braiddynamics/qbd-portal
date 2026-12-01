module

public import QBD.Ch11
public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.Rat.BigOperators
public import Mathlib.Order.ConditionallyCompleteLattice.Indexed
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Positivity

@[expose] public section

open scoped BigOperators
open QBD.Ch11

namespace QBDMathlib.Ch11

variable {V : Type} [Fintype V]

structure Distribution (V : Type) [Fintype V] where
  mass : V → ℝ
  nonneg : ∀ x, 0 ≤ mass x
  total : ∑ x, mass x = 1

theorem Distribution.ext_mass {μ ν : Distribution V} (h : μ.mass = ν.mass) : μ = ν := by
  cases μ
  cases ν
  cases h
  rfl

structure Coupling (μ ν : Distribution V) where
  mass : V → V → ℝ
  nonneg : ∀ x y, 0 ≤ mass x y
  left : ∀ x, ∑ y, mass x y = μ.mass x
  right : ∀ y, ∑ x, mass x y = ν.mass y

def Coupling.independent (μ ν : Distribution V) : Coupling μ ν where
  mass x y := μ.mass x * ν.mass y
  nonneg x y := mul_nonneg (μ.nonneg x) (ν.nonneg y)
  left x := by simp [← Finset.mul_sum, ν.total]
  right y := by simp [← Finset.sum_mul, μ.total]

theorem Coupling.total {μ ν : Distribution V} (π : Coupling μ ν) :
    ∑ x, ∑ y, π.mass x y = 1 := by simp [π.left, μ.total]

def transportCost {μ ν : Distribution V} (d : V → V → ℝ) (π : Coupling μ ν) : ℝ :=
  ∑ x, ∑ y, d x y * π.mass x y

noncomputable def W1 (d : V → V → ℝ) (μ ν : Distribution V) : ℝ :=
  ⨅ π : Coupling μ ν, transportCost d π

theorem weak_duality {μ ν : Distribution V} {d : V → V → ℝ} {f : V → ℝ}
    (hf : ∀ x y, f x - f y ≤ d x y) (π : Coupling μ ν) :
    ∑ x, f x * (μ.mass x - ν.mass x) ≤ transportCost d π := by
  calc
    _ = (∑ x, f x * μ.mass x) - ∑ y, f y * ν.mass y := by
      simp only [mul_sub, Finset.sum_sub_distrib]
    _ = (∑ x, ∑ y, f x * π.mass x y) - ∑ y, ∑ x, f y * π.mass x y := by
      simp only [← Finset.mul_sum, π.left, π.right]
    _ = ∑ x, ∑ y, (f x - f y) * π.mass x y := by
      rw [Finset.sum_comm (f := fun y x => f y * π.mass x y)]
      simp only [sub_mul, Finset.sum_sub_distrib]
    _ ≤ _ := Finset.sum_le_sum fun x _ =>
      Finset.sum_le_sum fun y _ => mul_le_mul_of_nonneg_right (hf x y) (π.nonneg x y)

theorem W1_le_cost {μ ν : Distribution V} {d : V → V → ℝ}
    (hd : ∀ x y, 0 ≤ d x y) (π : Coupling μ ν) : W1 d μ ν ≤ transportCost d π :=
by
  apply ciInf_le _ π
  refine ⟨0, ?_⟩
  rintro _ ⟨ρ, rfl⟩
  exact Finset.sum_nonneg fun x _ =>
    Finset.sum_nonneg fun y _ => mul_nonneg (hd x y) (ρ.nonneg x y)

theorem dual_le_W1 {μ ν : Distribution V} {d : V → V → ℝ} {f : V → ℝ}
    (hf : ∀ x y, f x - f y ≤ d x y) :
    ∑ x, f x * (μ.mass x - ν.mass x) ≤ W1 d μ ν := by
  let : Nonempty (Coupling μ ν) := ⟨Coupling.independent μ ν⟩
  exact le_ciInf fun π => weak_duality hf π

theorem W1_eq_of_certificate {μ ν : Distribution V} {d : V → V → ℝ} {f : V → ℝ}
    (hf : ∀ x y, f x - f y ≤ d x y) (π : Coupling μ ν)
    (tight : ∀ x y, π.mass x y ≠ 0 → d x y = f x - f y) :
    W1 d μ ν = ∑ x, f x * (μ.mass x - ν.mass x) := by
  have hcost : transportCost d π = ∑ x, f x * (μ.mass x - ν.mass x) := by
    unfold transportCost
    calc
      _ = ∑ x, ∑ y, (f x - f y) * π.mass x y := by
        apply Finset.sum_congr rfl
        intro x _
        apply Finset.sum_congr rfl
        intro y _
        by_cases h : π.mass x y = 0
        · simp [h]
        · rw [tight x y h]
      _ = _ := by
        simp only [sub_mul, mul_sub, Finset.sum_sub_distrib]
        rw [Finset.sum_comm (f := fun x y => f y * π.mass x y)]
        simp only [← Finset.mul_sum, π.left, π.right]
  refine le_antisymm ?_ (dual_le_W1 hf)
  rw [← hcost]
  apply ciInf_le _ π
  refine ⟨∑ x, f x * (μ.mass x - ν.mass x), ?_⟩
  rintro _ ⟨ρ, rfl⟩
  exact weak_duality hf ρ

theorem W1_congr_on_support (μ ν : Distribution V) {d d' : V → V → ℝ}
    (h : ∀ x y, μ.mass x ≠ 0 → ν.mass y ≠ 0 → d x y = d' x y) :
    W1 d μ ν = W1 d' μ ν := by
  unfold W1
  congr 1
  funext π
  unfold transportCost
  apply Finset.sum_congr rfl
  intro x _
  apply Finset.sum_congr rfl
  intro y _
  by_cases hm : π.mass x y = 0
  · simp [hm]
  · have hp := lt_of_le_of_ne (π.nonneg x y) (Ne.symm hm)
    have hleft : π.mass x y ≤ μ.mass x := by
      rw [← π.left x]
      exact Finset.single_le_sum (fun z _ => π.nonneg x z) (Finset.mem_univ y)
    have hright : π.mass x y ≤ ν.mass y := by
      rw [← π.right y]
      exact Finset.single_le_sum (fun z _ => π.nonneg z y) (Finset.mem_univ x)
    rw [h x y (hp.trans_le hleft).ne' (hp.trans_le hright).ne']

noncomputable def curvature (d : V → V → ℝ) (μ : V → Distribution V) (u v : V) : ℝ :=
  1 - W1 d (μ u) (μ v) / d u v

open Classical in
noncomputable def edgeSet (G : CausalGraph V) : Finset (V × V) :=
  Finset.univ.filter (fun e => G.edge e.1 e.2)

noncomputable def action (G : CausalGraph V) (d : V → V → ℝ)
    (μ : V → Distribution V) : ℝ :=
  ∑ e ∈ edgeSet G, curvature d μ e.1 e.2

noncomputable def enumeration (V : Type) [Fintype V] : Enumeration V where
  vertices := (Finset.univ : Finset V).toList
  nodup := Finset.nodup_toList _
  complete x := Finset.mem_toList.mpr (Finset.mem_univ x)

noncomputable def causalDistribution (G : CausalGraph V) (u : V) : Distribution V where
  mass x := (lazyMeasure G (enumeration V) (1/3) (1/3) u x : Rat)
  nonneg x := by
    exact_mod_cast (triality_measure_valid G (enumeration V) u).1 x
  total := by
    have h := congrArg (fun r : Rat => (r : ℝ))
      (triality_measure_valid G (enumeration V) u).2
    change (↑(((Finset.univ : Finset V).toList.map
      (lazyMeasure G (enumeration V) (1/3) (1/3) u)).sum) : ℝ) = (↑(1 : Rat) : ℝ) at h
    rw [Rat.cast_list_sum, List.map_map, Finset.toList, Multiset.sum_map_toList,
      Rat.cast_one] at h
    exact h

/-- Real-valued cost on the finite-distance pairs. Across components the
fallback value is immaterial for an edge's endpoint laws, whose product
support is contained in one component. -/
noncomputable def graphCost (G : CausalGraph V) (u v : V) : ℝ :=
  ((G.distance u v).getD 0 : Nat)

end QBDMathlib.Ch11
