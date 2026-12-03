module

public import QBDMathlib.Ch13.Defs
public import Mathlib.Algebra.Order.GroupWithZero.OrderIso
public import Mathlib.Topology.Algebra.Order.Field
public import Mathlib.Analysis.Calculus.Deriv.Inv
public import Mathlib.Analysis.Calculus.Deriv.Mul
public import Mathlib.Analysis.Calculus.Deriv.Slope
public import Mathlib.Topology.Order.Compact

@[expose] public section

open scoped BigOperators

namespace QBDMathlib.Ch13

open QBD.Ch11 QBDMathlib.Ch11 Filter
open scoped Topology

variable {V : Type} [Fintype V]

theorem W1_scale (d : V → V → ℝ) (μ ν : Distribution V)
    (hd : ∀ x y, 0 ≤ d x y) {c : ℝ} (hc : 0 < c) :
    W1 (fun x y => c * d x y) μ ν = c * W1 d μ ν := by
  let : Nonempty (Coupling μ ν) := ⟨Coupling.independent μ ν⟩
  have hb : BddBelow (Set.range fun π : Coupling μ ν => transportCost d π) := by
    refine ⟨0, ?_⟩
    rintro _ ⟨π, rfl⟩
    exact Finset.sum_nonneg fun x _ => Finset.sum_nonneg fun y _ =>
      mul_nonneg (hd x y) (π.nonneg x y)
  unfold W1
  calc
    _ = ⨅ π : Coupling μ ν, c * transportCost d π := by
      congr 1
      funext π
      simp only [transportCost, Finset.mul_sum, mul_assoc]
    _ = _ := ((OrderIso.mulLeft₀ c hc).map_ciInf hb).symm

theorem curvature_scale (d : V → V → ℝ) (μ : V → Distribution V)
    (hd : ∀ x y, 0 ≤ d x y) {c : ℝ} (hc : 0 < c) (u v : V) :
    curvature (fun x y => c * d x y) μ u v = curvature d μ u v := by
  simp only [curvature, W1_scale d _ _ hd hc, mul_div_mul_left _ _ hc.ne']

theorem action_scale (G : CausalGraph V) (d : V → V → ℝ) (μ : V → Distribution V)
    (hd : ∀ x y, 0 ≤ d x y) {c : ℝ} (hc : 0 < c) :
    action G (fun x y => c * d x y) μ = action G d μ := by
  simp only [action, curvature_scale d μ hd hc]

private theorem transportCost_hasDerivAt {μ ν : Distribution V}
    (d : ℝ → V → V → ℝ) (δd : V → V → ℝ) (π : Coupling μ ν)
    (hd : ∀ x y, HasDerivAt (fun t => d t x y) (δd x y) 0) :
    HasDerivAt (fun t => transportCost (d t) π)
      (∑ x, ∑ y, π.mass x y * δd x y) 0 := by
  simpa only [transportCost, mul_comm] using
    (HasDerivAt.fun_sum fun x (_ : x ∈ Finset.univ) =>
      HasDerivAt.fun_sum fun y (_ : y ∈ Finset.univ) => (hd x y).mul_const (π.mass x y))

theorem W1_hasDerivAt_of_common_optimal {μ ν : Distribution V}
    (d : ℝ → V → V → ℝ) (δd : V → V → ℝ) (πStar : Coupling μ ν)
    (hd : ∀ x y, HasDerivAt (fun t => d t x y) (δd x y) 0)
    (hopt : ∀ᶠ t in 𝓝 0, W1 (d t) μ ν = transportCost (d t) πStar) :
    HasDerivAt (fun t => W1 (d t) μ ν) (∑ x, ∑ y, πStar.mass x y * δd x y) 0 :=
  (transportCost_hasDerivAt d δd πStar hd).congr_of_eventuallyEq hopt

/-- An optimum at zero gives an upper bound on right difference quotients and a
lower bound on left difference quotients, up to any positive error near zero. -/
theorem W1_one_sided_envelope {μ ν : Distribution V}
    (d : ℝ → V → V → ℝ) (δd : V → V → ℝ) (πStar : Coupling μ ν)
    (hnonneg : ∀ t x y, 0 ≤ d t x y)
    (hd : ∀ x y, HasDerivAt (fun t => d t x y) (δd x y) 0)
    (hopt : transportCost (d 0) πStar = W1 (d 0) μ ν) :
    (∀ t, W1 (d t) μ ν ≤ transportCost (d t) πStar) ∧
    ∀ ε : ℝ, 0 < ε →
      (∀ᶠ t in 𝓝[>] (0 : ℝ),
        (W1 (d t) μ ν - W1 (d 0) μ ν) / t < (∑ x, ∑ y, πStar.mass x y * δd x y) + ε) ∧
      (∀ᶠ t in 𝓝[<] (0 : ℝ),
        (∑ x, ∑ y, πStar.mass x y * δd x y) - ε < (W1 (d t) μ ν - W1 (d 0) μ ν) / t) := by
  have hle t := W1_le_cost (hnonneg t) πStar
  refine ⟨hle, fun ε hε => ?_⟩
  have hdiff t : W1 (d t) μ ν - W1 (d 0) μ ν ≤
      transportCost (d t) πStar - transportCost (d 0) πStar := by
    rw [hopt]
    exact sub_le_sub_right (hle t) _
  have hderiv := transportCost_hasDerivAt d δd πStar hd
  constructor
  · have h := hderiv.tendsto_slope_zero_right.eventually (gt_mem_nhds (lt_add_of_pos_right _ hε))
    filter_upwards [h, self_mem_nhdsWithin] with t ht hpos
    exact ((div_le_div_iff_of_pos_right (show 0 < t from hpos)).2 (hdiff t)).trans_lt
      (by simpa only [Set.mem_Iio, zero_add, smul_eq_mul, div_eq_inv_mul] using ht)
  · have h := hderiv.tendsto_slope_zero_left.eventually (lt_mem_nhds (sub_lt_self _ hε))
    filter_upwards [h, self_mem_nhdsWithin] with t ht hneg
    exact (show _ < (transportCost (d t) πStar - transportCost (d 0) πStar) / t by
      simpa only [Set.mem_Ioi, zero_add, smul_eq_mul, div_eq_inv_mul] using ht).trans_le
      (div_le_div_of_nonpos_of_le (show t < 0 from hneg).le (hdiff t))

private def couplingMasses (μ ν : Distribution V) : Set (V → V → ℝ) :=
  {p | (∀ x y, 0 ≤ p x y) ∧ (∀ x, ∑ y, p x y = μ.mass x) ∧
    (∀ y, ∑ x, p x y = ν.mass y)}

private theorem couplingMasses_compact (μ ν : Distribution V) :
    IsCompact (couplingMasses μ ν) := by
  apply (isCompact_Icc (a := (0 : V → V → ℝ)) (b := 1)).of_isClosed_subset
  · change IsClosed ({p : V → V → ℝ | ∀ x y, 0 ≤ p x y} ∩
      ({p | ∀ x, ∑ y, p x y = μ.mass x} ∩ {p | ∀ y, ∑ x, p x y = ν.mass y}))
    simp only [Set.ofPred_forall]
    have heval (x y : V) : Continuous (fun p : V → V → ℝ => p x y) :=
      (continuous_apply y).comp (continuous_apply x)
    exact (isClosed_iInter fun x => isClosed_iInter fun y =>
      isClosed_le continuous_const (heval x y)).inter
        ((isClosed_iInter fun x =>
          isClosed_eq (continuous_finsetSum _ fun y _ => heval x y) continuous_const).inter
        (isClosed_iInter fun y =>
          isClosed_eq (continuous_finsetSum _ fun x _ => heval x y) continuous_const))
  · intro p hp
    obtain ⟨hnonneg, hleft, hright⟩ := hp
    let π : Coupling μ ν := ⟨p, hnonneg, hleft, hright⟩
    refine ⟨hnonneg, fun x y => ?_⟩
    calc
      p x y ≤ ∑ j, p x j := Finset.single_le_sum (fun j _ => hnonneg x j) (Finset.mem_univ y)
      _ ≤ ∑ i, ∑ j, p i j :=
        Finset.single_le_sum (fun i _ => Finset.sum_nonneg fun j _ => hnonneg i j)
          (Finset.mem_univ x)
      _ = 1 := π.total

private theorem exists_optimal_coupling {μ ν : Distribution V}
    (d : V → V → ℝ) (hd : ∀ x y, 0 ≤ d x y) :
    ∃ π : Coupling μ ν, transportCost d π = W1 d μ ν := by
  let π₀ := Coupling.independent μ ν
  have hne : (couplingMasses μ ν).Nonempty := ⟨π₀.mass, π₀.nonneg, π₀.left, π₀.right⟩
  have hc : Continuous (fun p : V → V → ℝ => ∑ x, ∑ y, d x y * p x y) :=
    continuous_finsetSum _ fun x _ => continuous_finsetSum _ fun y _ =>
      continuous_const.mul ((continuous_apply y).comp (continuous_apply x))
  obtain ⟨p, ⟨hnonneg, hleft, hright⟩, hmin⟩ :=
    (couplingMasses_compact μ ν).exists_isMinOn hne hc.continuousOn
  let π : Coupling μ ν := ⟨p, hnonneg, hleft, hright⟩
  refine ⟨π, le_antisymm ?_ (W1_le_cost hd π)⟩
  let : Nonempty (Coupling μ ν) := ⟨π⟩
  exact le_ciInf fun ρ => hmin ⟨ρ.nonneg, ρ.left, ρ.right⟩

private theorem tendsto_transport_sum {ι : Type*} {l : Filter ι}
    {d p : ι → V → V → ℝ} {d₀ p₀ : V → V → ℝ}
    (hd : ∀ x y, Tendsto (fun t => d t x y) l (𝓝 (d₀ x y)))
    (hp : Tendsto p l (𝓝 p₀)) :
    Tendsto (fun t => ∑ x, ∑ y, d t x y * p t x y) l (𝓝 (∑ x, ∑ y, d₀ x y * p₀ x y)) :=
  tendsto_finsetSum _ fun x _ => tendsto_finsetSum _ fun y _ =>
    (hd x y).mul (tendsto_pi_nhds.mp (tendsto_pi_nhds.mp hp x) y)

private theorem slope_at_zero_eq (f : ℝ → ℝ) :
    slope f 0 = fun t => (f t - f 0) / t := by
  funext t
  rw [slope_def_field, sub_zero]

/-- A unique optimum at zero suffices for the two-sided Wasserstein envelope derivative. -/
theorem W1_hasDerivAt_of_unique_optimal {μ ν : Distribution V}
    (d : ℝ → V → V → ℝ) (δd : V → V → ℝ) (πStar : Coupling μ ν)
    (hnonneg : ∀ t x y, 0 ≤ d t x y)
    (hd : ∀ x y, HasDerivAt (fun t => d t x y) (δd x y) 0)
    (hopt : transportCost (d 0) πStar = W1 (d 0) μ ν)
    (hunique : ∀ π : Coupling μ ν, transportCost (d 0) π = W1 (d 0) μ ν → π = πStar) :
    HasDerivAt (fun t => W1 (d t) μ ν) (∑ x, ∑ y, πStar.mass x y * δd x y) 0 := by
  choose π hπ using fun t => exists_optimal_coupling (d t) (hnonneg t)
  let masses t := (π t).mass
  have hmasses : Tendsto masses (𝓝 0) (𝓝 πStar.mass) := by
    refine (couplingMasses_compact μ ν).tendsto_nhds_of_unique_mapClusterPt
      (Eventually.of_forall fun t => ⟨(π t).nonneg, (π t).left, (π t).right⟩) ?_
    intro p hp hcluster
    let ρ : Coupling μ ν := ⟨p, hp.1, hp.2.1, hp.2.2⟩
    let l := 𝓝 0 ⊓ Filter.comap masses (𝓝 p)
    have : l.NeBot := by
      apply neBot_inf_comap_iff_map.mpr
      rw [inf_comm]
      exact hcluster
    have hlim (x y : V) : Tendsto (fun t => d t x y) l (𝓝 (d 0 x y)) :=
      (hd x y).continuousAt.mono_left inf_le_left
    have hl : Tendsto masses l (𝓝 p) := tendsto_iff_comap.mpr inf_le_right
    have hcost : Tendsto (fun t => transportCost (d t) (π t)) l (𝓝 (transportCost (d 0) ρ)) :=
      tendsto_transport_sum hlim hl
    have hstar : Tendsto (fun t => transportCost (d t) πStar) l (𝓝 (transportCost (d 0) πStar)) :=
      tendsto_transport_sum hlim tendsto_const_nhds
    have hle : transportCost (d 0) ρ ≤ transportCost (d 0) πStar :=
      le_of_tendsto_of_tendsto' hcost hstar (fun t => (hπ t).le.trans (W1_le_cost (hnonneg t) πStar))
    have hρ := le_antisymm (hle.trans hopt.le) (W1_le_cost (hnonneg 0) ρ)
    exact congrArg Coupling.mass (hunique ρ hρ)
  have hlower t : transportCost (d t) (π t) - transportCost (d 0) (π t) ≤
      W1 (d t) μ ν - W1 (d 0) μ ν := by
    rw [hπ t]
    exact sub_le_sub_left (W1_le_cost (hnonneg 0) (π t)) _
  have hupper t : W1 (d t) μ ν - W1 (d 0) μ ν ≤
      transportCost (d t) πStar - transportCost (d 0) πStar := by
    rw [hopt]
    exact sub_le_sub_right (W1_le_cost (hnonneg t) πStar) _
  have hmov : Tendsto (fun t => (transportCost (d t) (π t) - transportCost (d 0) (π t)) / t)
      (𝓝[≠] 0) (𝓝 (∑ x, ∑ y, πStar.mass x y * δd x y)) := by
    have h := tendsto_transport_sum
      (fun x y => (hd x y).tendsto_slope) (hmasses.mono_left nhdsWithin_le_nhds)
    simpa only [slope_def_field, sub_zero, div_mul_eq_mul_div, ← Finset.sum_div,
      ← sub_mul, ← Finset.sum_sub_distrib, transportCost, mul_comm (δd _ _)] using h
  have hfix : Tendsto (fun t => (transportCost (d t) πStar - transportCost (d 0) πStar) / t)
      (𝓝[≠] 0) (𝓝 (∑ x, ∑ y, πStar.mass x y * δd x y)) := by
    simpa only [slope_at_zero_eq] using (transportCost_hasDerivAt d δd πStar hd).tendsto_slope
  rw [hasDerivAt_iff_tendsto_slope_left_right]
  simp only [slope_at_zero_eq]
  refine ⟨(hfix.mono_left (nhdsLT_le_nhdsNE 0)).squeeze'
      (hmov.mono_left (nhdsLT_le_nhdsNE 0)) ?_ ?_,
    (hmov.mono_left (nhdsGT_le_nhdsNE 0)).squeeze'
      (hfix.mono_left (nhdsGT_le_nhdsNE 0)) ?_ ?_⟩
  · filter_upwards [self_mem_nhdsWithin] with t ht using
      div_le_div_of_nonpos_of_le (show t < 0 from ht).le (hupper t)
  · filter_upwards [self_mem_nhdsWithin] with t ht using
      div_le_div_of_nonpos_of_le (show t < 0 from ht).le (hlower t)
  · filter_upwards [self_mem_nhdsWithin] with t ht using
      div_le_div_of_nonneg_right (hlower t) (show 0 < t from ht).le
  · filter_upwards [self_mem_nhdsWithin] with t ht using
      div_le_div_of_nonneg_right (hupper t) (show 0 < t from ht).le

theorem curvature_hasDerivAt (d : ℝ → V → V → ℝ) (μ : V → Distribution V) (a b : V)
    {δW δdab : ℝ} (hne : d 0 a b ≠ 0)
    (hW : HasDerivAt (fun t => W1 (d t) (μ a) (μ b)) δW 0)
    (hdab : HasDerivAt (fun t => d t a b) δdab 0) :
    HasDerivAt (fun t => curvature (d t) μ a b)
      (-δW / d 0 a b + W1 (d 0) (μ a) (μ b) / (d 0 a b) ^ 2 * δdab) 0 := by
  convert (hasDerivAt_const (0 : ℝ) (1 : ℝ)).sub (hW.fun_div hdab hne) using 1
  · rfl
  · field_simp
    ring

theorem curvature_hasDerivAt_of_common_optimal (d : ℝ → V → V → ℝ)
    (δd : V → V → ℝ) (μ : V → Distribution V) (a b : V) (πStar : Coupling (μ a) (μ b))
    (hne : d 0 a b ≠ 0) (hd : ∀ x y, HasDerivAt (fun t => d t x y) (δd x y) 0)
    (hopt : ∀ᶠ t in 𝓝 0, W1 (d t) (μ a) (μ b) = transportCost (d t) πStar) :
    HasDerivAt (fun t => curvature (d t) μ a b)
      (-(∑ x, ∑ y, πStar.mass x y * δd x y) / d 0 a b +
        W1 (d 0) (μ a) (μ b) / (d 0 a b) ^ 2 * δd a b) 0 :=
  curvature_hasDerivAt d μ a b hne (W1_hasDerivAt_of_common_optimal d δd πStar hd hopt) (hd a b)

theorem curvature_hasDerivAt_of_unique_optimal (d : ℝ → V → V → ℝ)
    (δd : V → V → ℝ) (μ : V → Distribution V) (a b : V) (πStar : Coupling (μ a) (μ b))
    (hne : d 0 a b ≠ 0) (hnonneg : ∀ t x y, 0 ≤ d t x y)
    (hd : ∀ x y, HasDerivAt (fun t => d t x y) (δd x y) 0)
    (hopt : transportCost (d 0) πStar = W1 (d 0) (μ a) (μ b))
    (hunique : ∀ π : Coupling (μ a) (μ b), transportCost (d 0) π = W1 (d 0) (μ a) (μ b) →
      π = πStar) :
    HasDerivAt (fun t => curvature (d t) μ a b)
      (-(∑ x, ∑ y, πStar.mass x y * δd x y) / d 0 a b +
        W1 (d 0) (μ a) (μ b) / (d 0 a b) ^ 2 * δd a b) 0 :=
  curvature_hasDerivAt d μ a b hne
    (W1_hasDerivAt_of_unique_optimal d δd πStar hnonneg hd hopt hunique) (hd a b)

theorem weighted_curvature_variation_tendsto {E : ℕ → Type*} [∀ t, Fintype (E t)]
    (N δK : ∀ t, E t → ℝ) (ℓ₀ variationNorm : ℕ → ℝ) {C M : ℝ} (hC : 0 ≤ C)
    (hℓ : Tendsto ℓ₀ atTop (𝓝 0))
    (hbound : ∀ t, |∑ e, N t e * δK t e| ≤ C * ℓ₀ t ^ 2 * variationNorm t)
    (hvar : ∀ t, variationNorm t ≤ M) :
    Tendsto (fun t => ∑ e, N t e * δK t e) atTop (𝓝 0) := by
  apply (tendsto_zero_iff_abs_tendsto_zero _).mpr
  refine squeeze_zero (g := fun t => C * ℓ₀ t ^ 2 * M)
    (fun _ => abs_nonneg _) (fun t => (hbound t).trans ?_) ?_
  · exact mul_le_mul_of_nonneg_left (hvar t) (mul_nonneg hC (sq_nonneg _))
  · simpa using ((hℓ.pow 2).const_mul C).mul_const M

end QBDMathlib.Ch13
