module

public import QBDMathlib.Ch11.L11_3_5_CostContraction
public import Mathlib.MeasureTheory.Integral.Bochner.Basic

@[expose] public section

open QBD.Ch11
open scoped BigOperators

namespace QBDMathlib.Ch11

noncomputable def nonemptyIndicator (n : Nat) : ℝ := if n = 0 then 0 else 1

theorem nonemptyIndicator_nonneg (n : Nat) : 0 ≤ nonemptyIndicator n := by
  unfold nonemptyIndicator
  split <;> norm_num

theorem nonemptyIndicator_le_one (n : Nat) : nonemptyIndicator n ≤ 1 := by
  unfold nonemptyIndicator
  split <;> norm_num

theorem leaves_mass (n : Nat) : (n : ℝ) * addedMass n = 1/3 - addedMass n := by
  have h : (n : ℝ) + 1 ≠ 0 := by positivity
  unfold addedMass
  field_simp
  ring

/-- Inputs are the contributions grouped by edge class in §11.3.6. -/
noncomputable def orientedActionIncrement (p q : Nat) : ℝ :=
  let a := addedMass p
  let b := addedMass q
  let i := nonemptyIndicator p
  let j := nonemptyIndicator q
  (min a b + i*a + j*b) - 2*i*a - 2*j*b + (1-2*q*b) + (1-2*p*a)

theorem oriented_action_formula (p q : Nat) :
    orientedActionIncrement p q = 2/3 + min (addedMass p) (addedMass q) +
      (2 - nonemptyIndicator p)*addedMass p + (2 - nonemptyIndicator q)*addedMass q := by
  unfold orientedActionIncrement
  dsimp only
  calc
    _ = min (addedMass p) (addedMass q) - nonemptyIndicator p * addedMass p -
        nonemptyIndicator q * addedMass q + 2 -
        2*((q : ℝ)*addedMass q) - 2*((p : ℝ)*addedMass p) := by ring
    _ = _ := by rw [leaves_mass q, leaves_mass p]; ring

theorem oriented_action_gt (p q : Nat) : 2/3 < orientedActionIncrement p q := by
  rw [oriented_action_formula]
  have ha := addedMass_pos p
  have hb := addedMass_pos q
  have hm := lt_min ha hb
  have hp := mul_nonneg (show 0 ≤ 2 - nonemptyIndicator p by linarith [nonemptyIndicator_le_one p]) ha.le
  have hq := mul_nonneg (show 0 ≤ 2 - nonemptyIndicator q by linarith [nonemptyIndicator_le_one q]) hb.le
  linarith

variable {V : Type} [Fintype V]

/-- A point excess sent to deficits two hops away. This covers the oriented
leaf-edge comparisons and the comparison from the fresh site to a center. -/
theorem two_hop_cost (μ ν : Distribution V) (d : V → V → ℝ) (w : V)
    (hzero : ∀ x, d x x = 0) (htri : ∀ x y z, d x z ≤ d x y + d y z)
    (hs : ∀ x, ν.mass x < μ.mass x → x = w)
    (ht : ∀ y, μ.mass y < ν.mass y → d w y = 2) :
    W1 d μ ν = 2 * (μ.mass w - ν.mass w) := by
  classical
  rw [W1_eq_of_residual_potential μ ν d (fun x => -d w x) hzero
    (fun x y => by linarith [htri w x y]) (fun x y hx hy => by
      rw [hs x hx]
      simp [hzero])]
  have hpoint (x : V) :
      -d w x * (μ.mass x - ν.mass x) =
        -2 * (μ.mass x - ν.mass x) +
          (if x = w then 2 * (μ.mass w - ν.mass w) else 0) := by
    by_cases he : x = w
    · subst x
      simp [hzero]
    · have hh : μ.mass x ≤ ν.mass x := le_of_not_gt fun h => he (hs x h)
      rcases lt_or_eq_of_le hh with h | h
      · simp [he, ht x h]
      · simp [he, h]
  simp only [hpoint, Finset.sum_add_distrib, ← Finset.mul_sum, Finset.sum_sub_distrib,
    μ.total, ν.total, sub_self, mul_zero, Fintype.sum_ite_eq', zero_add]

theorem W1_symm (μ ν : Distribution V) (d : V → V → ℝ)
    (hn : ∀ x y, 0 ≤ d x y) (hd : ∀ x y, d x y = d y x) :
    W1 d μ ν = W1 d ν μ := by
  have h (α β : Distribution V) : W1 d α β ≤ W1 d β α := by
    let : Nonempty (Coupling β α) := ⟨Coupling.independent β α⟩
    apply le_ciInf
    intro π
    let τ : Coupling α β := ⟨fun x y => π.mass y x, fun x y => π.nonneg y x,
      π.right, π.left⟩
    have he : transportCost d τ = transportCost d π := by
      unfold transportCost
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro x _
      apply Finset.sum_congr rfl
      intro y _
      exact congrArg (fun t => t * π.mass x y) (hd y x)
    exact he ▸ W1_le_cost hn τ
  exact le_antisymm (h μ ν) (h ν μ)

/-- Computing both new-edge costs from the fresh law's single-site surplus. -/
theorem new_edge_curvatures {p q : Nat} (μ : V → Distribution V) (d : V → V → ℝ) (u v w : V)
    (hzero : ∀ x, d x x = 0) (htri : ∀ x y z, d x z ≤ d x y + d y z)
    (hn : ∀ x y, 0 ≤ d x y) (hd : ∀ x y, d x y = d y x)
    (hvw : d v w = 1) (hwu : d w u = 1)
    (hs : ∀ c ∈ ({u,v} : Set V), ∀ x, (μ c).mass x < (μ w).mass x → x = w)
    (ht : ∀ c ∈ ({u,v} : Set V), ∀ y, (μ w).mass y < (μ c).mass y → d w y = 2)
    (hu : (μ w).mass w - (μ u).mass w = (p : ℝ) * addedMass p)
    (hv : (μ w).mass w - (μ v).mass w = (q : ℝ) * addedMass q) :
    curvature d μ v w = 1 - 2*q*addedMass q ∧
    curvature d μ w u = 1 - 2*p*addedMass p := by
  have hm : u ∈ ({u,v} : Set V) := by simp
  have hk : v ∈ ({u,v} : Set V) := by simp
  unfold curvature
  rw [hvw, hwu, div_one, div_one, W1_symm (μ v) (μ w) d hn hd,
    two_hop_cost _ _ _ w hzero htri (hs v hk) (ht v hk),
    two_hop_cost _ _ _ w hzero htri (hs u hm) (ht u hm), hu, hv]
  constructor <;> ring

/-- The total change on an oriented leaf sector, obtained from the primal and
dual transport certificates on each leaf edge. -/
theorem leaf_curvature_sum {n : Nat} (leaf : Fin n → V) (center : V)
    (μ₀ μ₁ : V → Distribution V) (d₀ d₁ : V → V → ℝ)
    (hzero₀ : ∀ x, d₀ x x = 0) (hzero₁ : ∀ x, d₁ x x = 0)
    (htri₀ : ∀ x y z, d₀ x z ≤ d₀ x y + d₀ y z)
    (htri₁ : ∀ x y z, d₁ x z ≤ d₁ x y + d₁ y z)
    (hd₀ : ∀ i, d₀ (leaf i) center = 1) (hd₁ : ∀ i, d₁ (leaf i) center = 1)
    (hs₀ : ∀ i x, (μ₀ center).mass x < (μ₀ (leaf i)).mass x → x = leaf i)
    (hs₁ : ∀ i x, (μ₁ center).mass x < (μ₁ (leaf i)).mass x → x = leaf i)
    (ht₀ : ∀ i y, (μ₀ (leaf i)).mass y < (μ₀ center).mass y → d₀ (leaf i) y = 2)
    (ht₁ : ∀ i y, (μ₁ (leaf i)).mass y < (μ₁ center).mass y → d₁ (leaf i) y = 2)
    (hm₀ : ∀ i, (μ₀ (leaf i)).mass (leaf i) - (μ₀ center).mass (leaf i) = 2/3 - (1/3)/n)
    (hm₁ : ∀ i, (μ₁ (leaf i)).mass (leaf i) - (μ₁ center).mass (leaf i) = 2/3 - addedMass n) :
    ∑ i, (curvature d₁ μ₁ (leaf i) center - curvature d₀ μ₀ (leaf i) center) =
      -2 * nonemptyIndicator n * addedMass n := by
  have hv (i : Fin n) : curvature d₁ μ₁ (leaf i) center - curvature d₀ μ₀ (leaf i) center =
      2 * (addedMass n - (1/3)/n) := by
    unfold curvature
    rw [hd₀, hd₁, div_one, div_one,
      two_hop_cost _ _ _ _ hzero₀ htri₀ (hs₀ i) (ht₀ i),
      two_hop_cost _ _ _ _ hzero₁ htri₁ (hs₁ i) (ht₁ i), hm₀, hm₁]
    ring
  by_cases hn : n = 0
  · subst n
    simp [nonemptyIndicator]
  · simp only [hv, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul,
      nonemptyIndicator, ite_eq_right hn]
    have hnc : (n : ℝ) ≠ 0 := by exact_mod_cast hn
    calc
      _ = 2 * ((n : ℝ) * addedMass n) - 2/3 := by field_simp
      _ = _ := by rw [leaves_mass]; ring

theorem action_from_edge_contributions (p q : Nat) (gain incoming outgoing vw wu : ℝ)
    (hg : gain = min (addedMass p) (addedMass q) +
      nonemptyIndicator p * addedMass p + nonemptyIndicator q * addedMass q)
    (hi : incoming = -2 * nonemptyIndicator p * addedMass p)
    (ho : outgoing = -2 * nonemptyIndicator q * addedMass q)
    (hv : vw = 1 - 2*q*addedMass q) (hw : wu = 1 - 2*p*addedMass p) :
    gain + incoming + outgoing + vw + wu = orientedActionIncrement p q ∧
      2/3 < gain + incoming + outgoing + vw + wu := by
  have he : gain + incoming + outgoing + vw + wu = orientedActionIncrement p q := by
    rw [hg, hi, ho, hv, hw]
    unfold orientedActionIncrement
    ring
  exact ⟨he, he ▸ oriented_action_gt p q⟩

theorem action_increment_on_partition (G₀ G₁ : CausalGraph V) (d₀ d₁ : V → V → ℝ)
    (μ₀ μ₁ : V → Distribution V) (added : Finset (V × V))
    (hdisj : Disjoint (edgeSet G₀) added)
    (hnew : edgeSet G₁ = (edgeSet G₀).disjUnion added hdisj) :
    action G₁ d₁ μ₁ - action G₀ d₀ μ₀ =
      (∑ e ∈ edgeSet G₀, (curvature d₁ μ₁ e.1 e.2 - curvature d₀ μ₀ e.1 e.2)) +
        ∑ e ∈ added, curvature d₁ μ₁ e.1 e.2 := by
  unfold action
  rw [hnew, Finset.sum_disjUnion, Finset.sum_sub_distrib]
  ring

variable {E : Type} [Fintype E]

noncomputable def expectation (π : Distribution E) (f : E → ℝ) : ℝ :=
  ∑ e, π.mass e * f e

theorem action_complexity_proportionality (π : Distribution E) (ΔS ΔN₃ : E → ℝ)
    (h : ∀ e, ΔN₃ e = 1) :
    expectation π ΔS = expectation π ΔS * expectation π ΔN₃ := by
  simp [expectation, h, π.total]

theorem oriented_ensemble_coefficient_gt (π : Distribution E) (p q : E → Nat) :
    2/3 < expectation π (fun e => orientedActionIncrement (p e) (q e)) := by
  classical
  have hn : ∃ e, 0 < π.mass e := by
    by_contra! h
    have hz : ∀ e, π.mass e = 0 := fun e => le_antisymm (h e) (π.nonneg e)
    simpa [hz] using π.total
  obtain ⟨e, he⟩ := hn
  let f := fun j => π.mass j * (orientedActionIncrement (p j) (q j) - 2/3)
  have hp : 0 < ∑ j, f j := by
    have hfe : 0 < f e := mul_pos he (sub_pos.mpr (oriented_action_gt (p e) (q e)))
    exact hfe.trans_le (Finset.single_le_sum
      (fun j _ => mul_nonneg (π.nonneg j) (sub_nonneg.mpr (oriented_action_gt (p j) (q j)).le))
      (Finset.mem_univ e))
  simp only [f, mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul, π.total, one_mul] at hp
  exact sub_pos.mp hp

open MeasureTheory

theorem oriented_action_le (p q : Nat) : orientedActionIncrement p q ≤ 7/3 := by
  rw [oriented_action_formula]
  have hp := mul_le_mul_of_nonneg_right
    (show 2 - nonemptyIndicator p ≤ 2 by linarith [nonemptyIndicator_nonneg p])
    (addedMass_pos p).le
  have hq := mul_le_mul_of_nonneg_right
    (show 2 - nonemptyIndicator q ≤ 2 by linarith [nonemptyIndicator_nonneg q])
    (addedMass_pos q).le
  linarith [min_le_left (addedMass p) (addedMass q), addedMass_le p, addedMass_le q]

theorem action_complexity_integral {Ω : Type} [MeasurableSpace Ω] (π : Measure Ω)
    [IsProbabilityMeasure π] (ΔS ΔN₃ : Ω → ℝ) (h : ΔN₃ =ᵐ[π] fun _ => 1) :
    (∫ ω, ΔS ω ∂π) = (∫ ω, ΔS ω ∂π) * (∫ ω, ΔN₃ ω ∂π) := by
  rw [integral_congr_ae h, integral_const]
  simp

theorem oriented_ensemble_integral_gt {Ω : Type} [MeasurableSpace Ω] (π : Measure Ω)
    [IsProbabilityMeasure π] (p q : Ω → Nat)
    (h : AEStronglyMeasurable (fun ω => orientedActionIncrement (p ω) (q ω)) π) :
    (2/3 : ℝ) < ∫ ω, orientedActionIncrement (p ω) (q ω) ∂π := by
  let f := fun ω => orientedActionIncrement (p ω) (q ω)
  have hf : Integrable f π := (integrable_const (2 + 1/3 : ℝ)).mono' h
    (Filter.Eventually.of_forall fun ω => by
      rw [Real.norm_of_nonneg (by linarith [oriented_action_gt (p ω) (q ω)] : 0 ≤ f ω)]
      have hb := oriented_action_le (p ω) (q ω)
      change f ω ≤ _ at hb
      linarith)
  have hpos (ω : Ω) : 0 < f ω - 2/3 := sub_pos.mpr (oriented_action_gt (p ω) (q ω))
  have hs : Function.support (fun ω => f ω - 2/3) = Set.univ := by
    ext ω
    simp [Function.mem_support, (hpos ω).ne']
  have hp := (integral_pos_iff_support_of_nonneg (fun ω => (hpos ω).le)
    (hf.sub (integrable_const (2/3 : ℝ)))).2 (by rw [hs]; simp)
  rw [integral_sub hf (integrable_const (2/3 : ℝ)), integral_const] at hp
  simpa using hp

end QBDMathlib.Ch11
