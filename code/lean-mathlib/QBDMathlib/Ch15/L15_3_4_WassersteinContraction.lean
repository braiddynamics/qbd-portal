module

public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Tactic

@[expose] public section

namespace QBDMathlib.Ch15

open scoped BigOperators

structure IsCoupling {V : Type*} [Fintype V] (μ ν : V → ℝ) (π : V → V → ℝ) : Prop where
  nonneg : ∀ x y, 0 ≤ π x y
  row : ∀ x, ∑ y, π x y = μ x
  col : ∀ y, ∑ x, π x y = ν y

theorem product_coupling {V : Type*} [Fintype V] (μ ν : V → ℝ)
    (hμ : ∀ x, 0 ≤ μ x) (hν : ∀ y, 0 ≤ ν y)
    (hm : ∑ x, μ x = 1) (hn : ∑ y, ν y = 1) :
    IsCoupling μ ν (fun x y => μ x * ν y) := by
  refine ⟨fun x y => mul_nonneg (hμ x) (hν y), ?_, ?_⟩
  · intro x; rw [← Finset.mul_sum, hn, mul_one]
  · intro y; rw [← Finset.sum_mul, hm, one_mul]

theorem coupling_mass {V : Type*} [Fintype V] {μ ν : V → ℝ} {π : V → V → ℝ}
    (hp : IsCoupling μ ν π) (hμ : ∑ x, μ x = 1) :
    ∑ p : V × V, π p.1 p.2 = 1 := by
  simp_rw [Fintype.sum_prod_type, hp.row, hμ]

private theorem positive_marginals {V : Type*} [Fintype V] {μ ν : V → ℝ} {π : V → V → ℝ}
    (hp : IsCoupling μ ν π) {x y : V} (h : 0 < π x y) : 0 < μ x ∧ 0 < ν y := by
  classical
  refine ⟨h.trans_le ?_, h.trans_le ?_⟩
  · rw [← hp.row x]
    exact Finset.single_le_sum (fun y _ => hp.nonneg x y) (Finset.mem_univ y)
  · rw [← hp.col y]
    exact Finset.single_le_sum (fun x _ => hp.nonneg x y) (Finset.mem_univ x)

def transportCost {V : Type*} [Fintype V] (d π : V → V → ℝ) : ℝ :=
  ∑ p : V × V, π p.1 p.2 * d p.1 p.2

theorem support_cost_bound {V : Type*} [Fintype V] {μ ν π d} {d₀ : ℝ}
    (hp : @IsCoupling V _ μ ν π) (hμ : ∑ x, μ x = 1)
    (hd : ∀ x y, 0 < μ x → 0 < ν y → d₀ ≤ d x y) :
    d₀ ≤ transportCost d π ∧
      (transportCost d π = d₀ ↔ ∀ x y, 0 < π x y → d x y = d₀) := by
  classical
  let defect (p : V × V) := π p.1 p.2 * (d p.1 p.2 - d₀)
  have hdef (p : V × V) : 0 ≤ defect p := by
    rcases (hp.nonneg p.1 p.2).eq_or_lt with e | h
    · simp [defect, ← e]
    · obtain ⟨hl, hr⟩ := positive_marginals hp h
      exact mul_nonneg h.le (sub_nonneg.mpr (hd _ _ hl hr))
  have he : ∑ p, defect p = transportCost d π - d₀ := by
    simp_rw [defect, mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul, coupling_mass hp hμ, one_mul, transportCost]
  have hsum := Finset.sum_nonneg fun p (_ : p ∈ Finset.univ) => hdef p
  rw [he] at hsum
  refine ⟨sub_nonneg.mp hsum, ?_⟩
  rw [← sub_eq_zero, ← he, Finset.sum_eq_zero_iff_of_nonneg (fun p _ => hdef p)]
  constructor
  · intro h x y he
    exact sub_eq_zero.mp ((mul_eq_zero.mp (h (x, y) (Finset.mem_univ _))).resolve_left he.ne')
  · intro h p _
    rcases (hp.nonneg p.1 p.2).eq_or_lt with e | hp
    · simp [defect, ← e]
    · simp [defect, h _ _ hp]

noncomputable def shortenedMass {V : Type*} [Fintype V] (d d' π : V → V → ℝ) : ℝ :=
  ∑ p ∈ Finset.univ.filter (fun p : V × V => d' p.1 p.2 < d p.1 p.2), π p.1 p.2

theorem strict_cost_contraction {V : Type*} [Fintype V] {μ ν π d d'} {δ : ℝ}
    (hp : @IsCoupling V _ μ ν π) (hle : ∀ x y, d' x y ≤ d x y)
    (hδ : 0 < δ) (hgap : ∀ x y, d' x y < d x y → δ ≤ d x y - d' x y)
    (hm : 0 < shortenedMass d d' π) :
    transportCost d' π ≤ transportCost d π - δ * shortenedMass d d' π ∧
      transportCost d π - δ * shortenedMass d d' π < transportCost d π := by
  have point (p : V × V) :
      δ * (if d' p.1 p.2 < d p.1 p.2 then π p.1 p.2 else 0) ≤
        π p.1 p.2 * (d p.1 p.2 - d' p.1 p.2) := by
    split
    · rw [mul_comm δ]
      exact mul_le_mul_of_nonneg_left (hgap _ _ (by assumption)) (hp.nonneg _ _)
    · simp [mul_nonneg (hp.nonneg _ _) (sub_nonneg.mpr (hle _ _))]
  have hsum := Finset.sum_le_sum (s := (Finset.univ : Finset (V × V))) (fun p _ => point p)
  simp_rw [← Finset.mul_sum, ← Finset.sum_filter, mul_sub, Finset.sum_sub_distrib] at hsum
  exact ⟨by unfold transportCost shortenedMass; linarith,
    sub_lt_self _ (mul_pos hδ hm)⟩

def couplingCosts {V : Type*} [Fintype V] (μ ν : V → ℝ) (d : V → V → ℝ) : Set ℝ :=
  {c | ∃ π, IsCoupling μ ν π ∧ transportCost d π = c}

noncomputable def wasserstein {V : Type*} [Fintype V] (μ ν : V → ℝ) (d : V → V → ℝ) : ℝ :=
  sInf (couplingCosts μ ν d)

theorem wasserstein_contraction {V : Type*} [Fintype V] {μ ν π d d'} {δ : ℝ}
    (hp : @IsCoupling V _ μ ν π) (hopt : IsLeast (couplingCosts μ ν d) (transportCost d π))
    (h₀ : ∀ x y, 0 ≤ d' x y) (hle : ∀ x y, d' x y ≤ d x y)
    (hδ : 0 < δ) (hgap : ∀ x y, d' x y < d x y → δ ≤ d x y - d' x y)
    (hm : 0 < shortenedMass d d' π) :
    wasserstein μ ν d' < wasserstein μ ν d := by
  have hb : BddBelow (couplingCosts μ ν d') := by
    refine ⟨0, ?_⟩
    rintro _ ⟨coupling, h, rfl⟩
    exact Finset.sum_nonneg fun p _ => mul_nonneg (h.nonneg _ _) (h₀ _ _)
  have h := strict_cost_contraction hp hle hδ hgap hm
  rw [wasserstein, wasserstein, hopt.csInf_eq]
  exact (csInf_le hb ⟨π, hp, rfl⟩).trans_lt (h.1.trans_lt h.2)

noncomputable def lineCost (x y : Fin 4) : ℝ := ((x.val - y.val + (y.val - x.val) : ℕ) : ℝ)
noncomputable def cycleCost (x y : Fin 4) : ℝ := min (lineCost x y) (4 - lineCost x y)

/-- The line with a single shortcut between its second and fourth vertices. -/
noncomputable def innerShortcutCost (x y : Fin 4) : ℝ :=
  min (lineCost x y)
    (min (lineCost x 1 + 1 + lineCost 3 y) (lineCost x 3 + 1 + lineCost 1 y))

noncomputable def pointMass (x y : Fin 4) : ℝ := if x = y then 1 else 0
noncomputable def pointCoupling (x y : Fin 4) (i j : Fin 4) : ℝ := pointMass x i * pointMass y j

theorem point_example :
    wasserstein (pointMass 0) (pointMass 2) lineCost = 2 ∧
    wasserstein (pointMass 0) (pointMass 2) innerShortcutCost = 2 := by
  have mass (x : Fin 4) : ∑ y, pointMass x y = 1 := by simp [pointMass]
  have hp := product_coupling (pointMass 0) (pointMass 2)
    (fun x => by unfold pointMass; split <;> norm_num)
    (fun x => by unfold pointMass; split <;> norm_num) (mass 0) (mass 2)
  have least (d : Fin 4 → Fin 4 → ℝ) (hd : d 0 2 = 2) :
      IsLeast (couplingCosts (pointMass 0) (pointMass 2) d) 2 := by
    have on_support x y (hx : 0 < pointMass 0 x) (hy : 0 < pointMass 2 y) : d x y = 2 := by
      by_cases ex : (0 : Fin 4) = x
      · by_cases ey : (2 : Fin 4) = y
        · simpa [← ex, ← ey] using hd
        · simp [pointMass, ey] at hy
      · simp [pointMass, ex] at hx
    refine ⟨⟨pointCoupling 0 2, hp, ?_⟩, ?_⟩
    · exact (support_cost_bound hp (mass 0) (fun x y hx hy => (on_support x y hx hy).ge)).2.mpr
        (fun x y h => let e := positive_marginals hp h; on_support x y e.1 e.2)
    · rintro _ ⟨π, hπ, rfl⟩
      exact (support_cost_bound hπ (mass 0) (fun x y hx hy => (on_support x y hx hy).ge)).1
  exact ⟨(least lineCost (by norm_num [lineCost])).csInf_eq,
    (least innerShortcutCost (by norm_num [innerShortcutCost, lineCost])).csInf_eq⟩

noncomputable def pathStart (x : Fin 4) : ℝ := if x.val < 2 then 1 / 2 else 0
noncomputable def pathFinish (y : Fin 4) : ℝ := if 2 ≤ y.val then 1 / 2 else 0
noncomputable def cycleCoupling (t : ℝ) (x y : Fin 4) : ℝ :=
  if x.val < 2 ∧ 2 ≤ y.val then (if x.val + 2 = y.val then t else 1 / 2 - t) else 0

theorem cycle_example (t : ℝ) (h₀ : 0 ≤ t) (h₁ : t ≤ 1 / 2) :
    IsCoupling pathStart pathFinish (cycleCoupling t) ∧
      transportCost lineCost (cycleCoupling t) = 2 ∧
      transportCost cycleCost (cycleCoupling t) = 1 + 2 * t ∧
      shortenedMass lineCost cycleCost (cycleCoupling t) = 1 / 2 - t := by
  refine ⟨⟨?_, ?_, ?_⟩, ?_, ?_, ?_⟩
  · intro x y
    unfold cycleCoupling
    split <;> first | (split <;> linarith) | norm_num
  · intro x
    fin_cases x <;> norm_num [Fin.sum_univ_succ, cycleCoupling, pathStart]
  · intro y
    fin_cases y <;> norm_num [Fin.sum_univ_succ, cycleCoupling, pathFinish]
  · norm_num [transportCost, Fintype.sum_prod_type, Fin.sum_univ_succ, lineCost, cycleCoupling]; ring
  · norm_num [transportCost, Fintype.sum_prod_type, Fin.sum_univ_succ, cycleCost, lineCost, cycleCoupling]; ring
  · rw [shortenedMass, Finset.sum_filter, Fintype.sum_prod_type]
    norm_num [Fin.sum_univ_succ, cycleCost, lineCost, cycleCoupling]

theorem cycle_couplings_exhaustive {π : Fin 4 → Fin 4 → ℝ}
    (hp : IsCoupling pathStart pathFinish π) :
    π = cycleCoupling (π 0 2) ∧ 0 ≤ π 0 2 ∧ π 0 2 ≤ 1 / 2 := by
  have outside (x y : Fin 4) (h : ¬ (x.val < 2 ∧ 2 ≤ y.val)) : π x y = 0 := by
    apply le_antisymm _ (hp.nonneg x y)
    by_contra! hn
    obtain ⟨hl, hr⟩ := positive_marginals hp hn
    apply h
    unfold pathStart at hl
    unfold pathFinish at hr
    split at hl <;> split at hr <;> simp_all
  have row₀ := hp.row 0
  have row₁ := hp.row 1
  have col₂ := hp.col 2
  norm_num [Fin.sum_univ_succ, pathStart, pathFinish] at row₀ row₁ col₂
  have z₀₀ : π 0 0 = 0 := outside 0 0 (by decide)
  have z₀₁ : π 0 1 = 0 := outside 0 1 (by decide)
  have z₁₀ : π 1 0 = 0 := outside 1 0 (by decide)
  have z₁₁ : π 1 1 = 0 := outside 1 1 (by decide)
  have z₂₂ : π 2 2 = 0 := outside 2 2 (by decide)
  have z₃₂ : π 3 2 = 0 := outside 3 2 (by decide)
  have e₀₃ : π 0 3 = 1 / 2 - π 0 2 := by linarith
  have e₁₂ : π 1 2 = 1 / 2 - π 0 2 := by linarith
  have e₁₃ : π 1 3 = π 0 2 := by linarith
  refine ⟨?_, hp.nonneg 0 2, by linarith [hp.nonneg 0 3]⟩
  funext x y
  by_cases h : x.val < 2 ∧ 2 ≤ y.val
  · fin_cases x <;> fin_cases y <;> norm_num at h
    all_goals norm_num [cycleCoupling, e₀₃, e₁₂, e₁₃]
  · rw [cycleCoupling, ite_eq_right h, outside x y h]

theorem cycle_wasserstein_values :
    wasserstein pathStart pathFinish lineCost = 2 ∧
      wasserstein pathStart pathFinish cycleCost = 1 := by
  have hz := cycle_example 0 (by norm_num) (by norm_num)
  have left : IsLeast (couplingCosts pathStart pathFinish lineCost) 2 := by
    refine ⟨⟨_, hz.1, hz.2.1⟩, ?_⟩
    rintro _ ⟨π, hp, rfl⟩
    obtain ⟨e, h₀, h₁⟩ := cycle_couplings_exhaustive hp
    rw [e, (cycle_example _ h₀ h₁).2.1]
  have right : IsLeast (couplingCosts pathStart pathFinish cycleCost) 1 := by
    refine ⟨⟨_, hz.1, by simpa using hz.2.2.1⟩, ?_⟩
    rintro _ ⟨π, hp, rfl⟩
    obtain ⟨e, h₀, h₁⟩ := cycle_couplings_exhaustive hp
    rw [e, (cycle_example _ h₀ h₁).2.2.1]
    linarith
  exact ⟨left.csInf_eq, right.csInf_eq⟩

end QBDMathlib.Ch15
