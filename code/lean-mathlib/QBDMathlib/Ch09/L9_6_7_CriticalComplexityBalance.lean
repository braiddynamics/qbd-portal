module

public import QBDMathlib.Ch09.L9_5_2_TensionVerification
public import Mathlib.Analysis.SpecialFunctions.ExpDeriv
public import Mathlib.Analysis.Complex.ExponentialBounds
public import Mathlib.Analysis.Calculus.Deriv.MeanValue
public import Mathlib.Topology.Order.IntermediateValue

@[expose] public section

namespace QBDMathlib.Ch09

noncomputable section

open Filter Set
open scoped Topology

def complexityBalance (μ x : ℝ) : ℝ := x * Real.exp (-μ * x)

theorem complexity_balance_derivative (μ x : ℝ) :
    HasDerivAt (complexityBalance μ) (Real.exp (-μ * x) * (1 - μ * x)) x := by
  have hlin : HasDerivAt (fun y : ℝ => -μ * y) (-μ) x := by
    simpa using (hasDerivAt_id x).const_mul (-μ)
  have hex := (Real.hasDerivAt_exp (-μ * x)).comp x hlin
  convert (hasDerivAt_id x).mul hex using 1
  · rfl
  · simp [id_eq]
    ring

theorem complexity_balance_mono {μ : ℝ} (hμ : 0 < μ) :
    StrictMonoOn (complexityBalance μ) (Iic (1 / μ)) ∧
      StrictAntiOn (complexityBalance μ) (Ici (1 / μ)) := by
  constructor
  · apply strictMonoOn_of_deriv_pos (convex_Iic _) (by unfold complexityBalance; fun_prop)
    intro x hx
    rw [(complexity_balance_derivative μ x).deriv]
    have ht : x < 1 / μ := by simpa using hx
    have h := (lt_div_iff₀ hμ).mp ht
    exact mul_pos (Real.exp_pos _) (by nlinarith)
  · apply strictAntiOn_of_deriv_neg (convex_Ici _) (by unfold complexityBalance; fun_prop)
    intro x hx
    rw [(complexity_balance_derivative μ x).deriv]
    have ht : 1 / μ < x := by simpa using hx
    have h := (div_lt_iff₀ hμ).mp ht
    exact mul_neg_of_pos_of_neg (Real.exp_pos _) (by nlinarith)

theorem complexity_balance_maximum {μ : ℝ} (hμ : 0 < μ) (hμ₂ : μ < 2 / Real.exp 1) :
    complexityBalance μ (1 / μ) = 1 / (μ * Real.exp 1) ∧
    1 / 2 < complexityBalance μ (1 / μ) ∧
    ∀ x, x ≠ 1 / μ → complexityBalance μ x < complexityBalance μ (1 / μ) := by
  have he : 0 < Real.exp 1 := Real.exp_pos _
  have hv : complexityBalance μ (1 / μ) = 1 / (μ * Real.exp 1) := by
    unfold complexityBalance
    rw [show -μ * (1 / μ) = -1 by field_simp, Real.exp_neg]
    ring
  refine ⟨hv, ?_, ?_⟩
  · rw [hv]
    apply (lt_div_iff₀ (mul_pos hμ he)).mpr
    linarith [(lt_div_iff₀ he).mp hμ₂]
  · intro x hx
    rcases lt_or_gt_of_ne hx with h | h
    · exact (complexity_balance_mono hμ).1 h.le le_rfl h
    · exact (complexity_balance_mono hμ).2 le_rfl h.le h

theorem complexity_balance_tendsto_zero {μ : ℝ} (hμ : 0 < μ) :
    Tendsto (complexityBalance μ) atTop (𝓝 0) := by
  have h := (Real.tendsto_pow_mul_exp_neg_atTop_nhds_zero 1).comp
    (tendsto_id.const_mul_atTop hμ)
  have hh := h.const_mul μ⁻¹
  change Tendsto (fun x => x * Real.exp (-μ * x)) atTop (𝓝 0)
  simpa [Function.comp_def, neg_mul, ← mul_assoc, hμ.ne'] using hh

theorem complexity_upper_root {μ : ℝ} (hμ : 0 < μ) (hμ₂ : μ < 2 / Real.exp 1) :
    ∃! x, 1 / μ < x ∧ complexityBalance μ x = 1 / 2 := by
  have hpeak := (complexity_balance_maximum hμ hμ₂).2.1
  have hsmall : ∀ᶠ x in atTop, complexityBalance μ x < 1 / 2 :=
    (complexity_balance_tendsto_zero hμ).eventually (gt_mem_nhds (by norm_num))
  obtain ⟨b, hb⟩ := eventually_atTop.1 hsmall
  let t := max b (1 / μ)
  have ht : complexityBalance μ t < 1 / 2 := hb t (le_max_left _ _)
  have hcont : Continuous (complexityBalance μ) := by unfold complexityBalance; fun_prop
  obtain ⟨x, hx, he⟩ := intermediate_value_Icc' (le_max_right b (1 / μ)) hcont.continuousOn
    (show (1 / 2 : ℝ) ∈ Icc (complexityBalance μ t) (complexityBalance μ (1 / μ))
      from ⟨ht.le, hpeak.le⟩)
  have hxt : 1 / μ < x := by
    refine lt_of_le_of_ne hx.1 ?_
    intro hh
    rw [← hh] at he
    linarith
  exact ⟨x, ⟨hxt, he⟩, fun y hy =>
    (complexity_balance_mono hμ).2.injOn hy.1.le hxt.le (hy.2.trans he.symm)⟩

theorem exp_254_bounds : (12.67 : ℝ) < Real.exp (2.54) ∧ Real.exp (2.54) < 12.70 := by
  have h := exp_taylor8_error (x := (2.54 : ℝ) / 4) (by norm_num)
  obtain ⟨hu, hl⟩ := abs_sub_le_iff.mp h
  norm_num [Finset.sum_range_succ, Nat.factorial] at hu hl
  have ha : (1.88701 : ℝ) < Real.exp ((2.54 : ℝ) / 4) := by linarith
  have hb : Real.exp ((2.54 : ℝ) / 4) < 1.88704 := by linarith
  have he : Real.exp (2.54 : ℝ) = Real.exp ((2.54 : ℝ) / 4) ^ (4 : ℕ) := by
    rw [← Real.exp_nat_mul]
    congr 1
    norm_num
  rw [he]
  constructor
  · exact lt_trans (by norm_num : (12.67 : ℝ) < (1.88701 : ℝ) ^ (4 : ℕ))
      (pow_lt_pow_left₀ ha (by norm_num) (by decide))
  · exact lt_trans (pow_lt_pow_left₀ hb (Real.exp_pos _).le (by decide))
      (by norm_num : (1.88704 : ℝ) ^ (4 : ℕ) < 12.70)

theorem exp_2548_bounds : (12.74 : ℝ) < Real.exp (2.548) ∧ Real.exp (2.548) < 12.80 := by
  have h := exp_taylor8_error (x := (2.548 : ℝ) / 4) (by norm_num)
  obtain ⟨hu, hl⟩ := abs_sub_le_iff.mp h
  norm_num [Finset.sum_range_succ, Nat.factorial] at hu hl
  have ha : (1.89078 : ℝ) < Real.exp ((2.548 : ℝ) / 4) := by linarith
  have hb : Real.exp ((2.548 : ℝ) / 4) < 1.89082 := by linarith
  have he : Real.exp (2.548 : ℝ) = Real.exp ((2.548 : ℝ) / 4) ^ (4 : ℕ) := by
    rw [← Real.exp_nat_mul]
    congr 1
    norm_num
  rw [he]
  constructor
  · exact lt_trans (by norm_num : (12.74 : ℝ) < (1.89078 : ℝ) ^ (4 : ℕ))
      (pow_lt_pow_left₀ ha (by norm_num) (by decide))
  · exact lt_trans (pow_lt_pow_left₀ hb (Real.exp_pos _).le (by decide))
      (by norm_num : (1.89082 : ℝ) ^ (4 : ℕ) < 12.80)

theorem complexity_root_enclosure {x : ℝ} (hx : 1 / (2 / 5 : ℝ) < x)
    (he : complexityBalance (2 / 5) x = 1 / 2) : 6.35 < x ∧ x < 6.37 := by
  have h₁ : 1 / 2 < complexityBalance (2 / 5) 6.35 := by
    unfold complexityBalance
    rw [show -(2 / 5 : ℝ) * 6.35 = -2.54 by norm_num, Real.exp_neg, ← div_eq_mul_inv]
    apply (lt_div_iff₀ (Real.exp_pos _)).2
    linarith [exp_254_bounds.2]
  have h₂ : complexityBalance (2 / 5) 6.37 < 1 / 2 := by
    unfold complexityBalance
    rw [show -(2 / 5 : ℝ) * 6.37 = -2.548 by norm_num, Real.exp_neg, ← div_eq_mul_inv]
    apply (div_lt_iff₀ (Real.exp_pos _)).2
    linarith [exp_2548_bounds.1]
  rw [← he] at h₁ h₂
  have hanti : StrictAntiOn (complexityBalance (2 / 5)) (Ici (1 / (2 / 5 : ℝ))) :=
    (complexity_balance_mono (by norm_num : (0 : ℝ) < 2 / 5)).2
  have hm : x ∈ Ici (1 / (2 / 5 : ℝ)) := hx.le
  exact ⟨(StrictAntiOn.lt_iff_gt hanti hm (by norm_num)).mp h₁,
    (StrictAntiOn.lt_iff_gt hanti (by norm_num) hm).mp h₂⟩

end

end QBDMathlib.Ch09
