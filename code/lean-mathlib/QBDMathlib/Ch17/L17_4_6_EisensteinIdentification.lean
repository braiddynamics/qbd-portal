module
public import QBDMathlib.Ch17.L17_4_5_OrthogonalRankEightSplitting
public import Mathlib.Analysis.Normed.Ring.InfiniteSum
public import Mathlib.NumberTheory.ArithmeticFunction.Misc
public import Mathlib.NumberTheory.ModularForms.LevelOne.DimensionFormula
@[expose] public section

open scoped BigOperators

namespace QBDMathlib.Ch17

noncomputable section

def paritySign (m : ℤ) : ℂ := (-1 : ℂ)^m

theorem parity_sign_add (m n : ℤ) : paritySign (m+n) = paritySign m * paritySign n :=
  zpow_add₀ (by norm_num) m n

theorem parity_sign_even (m : ℤ) : paritySign m = if m % 2 = 0 then 1 else -1 := by
  have he : m = m%2 + 2*(m/2) := by omega
  have htwo : paritySign (2*(m/2)) = 1 := by
    unfold paritySign
    rw [zpow_mul]
    norm_num
  have hsplit : paritySign m = paritySign (m%2) := by
    conv_lhs => rw [he]
    rw [parity_sign_add, htwo, mul_one]
  rw [hsplit]
  have h : m%2 = 0 ∨ m%2 = 1 := by omega
  rcases h with h | h <;> simp [h, paritySign]

theorem signed_half_theta_zero (f : ℤ → ℂ) (hf : ∀ j, f (-j-1) = f j) :
    (∑' j : ℤ, paritySign j * f j) = 0 := by
  let e : ℤ ≃ ℤ :=
    ⟨fun j => -j-1, fun j => -j-1, fun j => by dsimp; omega, fun j => by dsimp; omega⟩
  have he (j : ℤ) : paritySign (e j) = -paritySign j := by
    rw [parity_sign_even, parity_sign_even j]
    change (if (-j-1)%2 = 0 then _ else _) = _
    split_ifs <;> norm_num <;> omega
  have h := e.tsum_eq (fun j => paritySign j * f j)
  have hs : (∑' j : ℤ, paritySign j * f j) = -(∑' j : ℤ, paritySign j * f j) := by
    calc
      _ = ∑' j, paritySign (e j) * f (e j) := h.symm
      _ = _ := by simp only [he, show ∀ j, f (e j) = f j from hf, neg_mul, tsum_neg]
  linear_combination hs / 2

theorem half_gaussian_reflection (u : ℂ) (j : ℤ) :
    Complex.exp (u * (((-j-1 : ℤ) : ℂ) + 1/2)^2) =
      Complex.exp (u * ((j : ℂ) + 1/2)^2) := by
  push_cast
  congr 1
  ring

/-- Product factorization on the finite number of independent coordinate axes. -/
theorem theta_cartesian_factor (f : ℤ → ℂ) (hf : Summable fun j => ‖f j‖) (n : ℕ) :
    (∑' v : Fin n → ℤ, ∏ i, f (v i)) = (∑' j, f j)^n ∧
    Summable (fun v : Fin n → ℤ => ‖∏ i, f (v i)‖) := by
  induction n with
  | zero =>
    constructor
    · simp
    · let : Fintype (Fin 0 → ℤ) := Fintype.ofFinite _
      exact (hasSum_fintype _).summable
  | succ n ih =>
    let e := Fin.consEquiv (fun _ : Fin (n+1) => ℤ)
    have hterm (v : ℤ × (Fin n → ℤ)) :
        (∏ i, f (e v i)) = f v.1 * ∏ i, f (v.2 i) := by
      simp [e, Fin.prod_univ_succ, Fin.consEquiv_apply]
    constructor
    · rw [← e.tsum_eq, pow_succ', ← ih.1, tsum_mul_tsum_of_summable_norm hf ih.2]
      exact tsum_congr hterm
    · rw [← e.summable_iff]
      change Summable (fun v : ℤ × (Fin n → ℤ) => ‖∏ i, f (e v i)‖)
      simpa only [hterm, norm_mul] using hf.mul_norm ih.2

def evenCosetTheta (n : ℕ) (f : ℤ → ℂ) : ℂ :=
  ∑' v : Fin n → ℤ, if (∑ i, v i) % 2 = 0 then ∏ i, f (v i) else 0

theorem parity_sign_sum (n : ℕ) (v : Fin n → ℤ) :
    paritySign (∑ i, v i) = ∏ i, paritySign (v i) := by
  classical
  induction (Finset.univ : Finset (Fin n)) using Finset.induction_on with
  | empty => simp [paritySign]
  | insert i I hi ih =>
    rw [Finset.sum_insert hi, Finset.prod_insert hi, parity_sign_add, ih]

theorem parity_filtered_theta (f : ℤ → ℂ) (hf : Summable fun j => ‖f j‖)
    (hs : Summable fun j => ‖paritySign j * f j‖) (n : ℕ) :
    evenCosetTheta n f = ((∑' j, f j)^n + (∑' j, paritySign j * f j)^n) / 2 := by
  have hf' := theta_cartesian_factor f hf n
  have hs' := theta_cartesian_factor (fun j => paritySign j * f j) hs n
  have he (v : Fin n → ℤ) :
      (if (∑ i, v i) % 2 = 0 then ∏ i, f (v i) else 0) =
        ((∏ i, f (v i)) + ∏ i, paritySign (v i) * f (v i)) / 2 := by
    rw [Finset.prod_mul_distrib, ← parity_sign_sum, parity_sign_even]
    split_ifs <;> ring
  unfold evenCosetTheta
  simp_rw [he]
  rw [tsum_div_const, hf'.2.of_norm.tsum_add hs'.2.of_norm, hf'.1, hs'.1]

theorem e8_theta_parity_formula (f h : ℤ → ℂ)
    (hf : Summable fun j => ‖f j‖) (hfs : Summable fun j => ‖paritySign j * f j‖)
    (hh : Summable fun j => ‖h j‖) (hhs : Summable fun j => ‖paritySign j * h j‖)
    (hreflect : ∀ j, h (-j-1) = h j) :
    evenCosetTheta 8 f + evenCosetTheta 8 h =
      ((∑' j, h j)^8 + (∑' j, f j)^8 + (∑' j, paritySign j * f j)^8) / 2 := by
  rw [parity_filtered_theta f hf hfs, parity_filtered_theta h hh hhs,
    signed_half_theta_zero h hreflect]
  ring

/-- Coefficients of the standard divisor-sum normalization of E₄. -/
def e4Coefficient (n : ℕ) : ℕ :=
  if n = 0 then 1 else 240 * ∑ d ∈ n.divisors, d^3

theorem e4_first_coefficients :
    e4Coefficient 0 = 1 ∧ e4Coefficient 1 = 240 ∧ e4Coefficient 2 = 2160 := by
  decide +kernel

def thetaIntegerWeight (τ : ℂ) (j : ℤ) : ℂ :=
  Complex.exp (Real.pi * Complex.I * τ * (j : ℂ)^2)

def thetaHalfWeight (τ : ℂ) (j : ℤ) : ℂ :=
  Complex.exp (Real.pi * Complex.I * τ * ((j : ℂ)+1/2)^2)

theorem exceptional_theta_value (τ : ℂ)
    (h₃ : Summable (fun j => ‖thetaIntegerWeight τ j‖))
    (h₄ : Summable (fun j => ‖paritySign j * thetaIntegerWeight τ j‖))
    (h₂ : Summable (fun j => ‖thetaHalfWeight τ j‖))
    (hh : Summable (fun j => ‖paritySign j * thetaHalfWeight τ j‖)) :
    evenCosetTheta 8 (thetaIntegerWeight τ) + evenCosetTheta 8 (thetaHalfWeight τ) =
      ((∑' j, thetaHalfWeight τ j)^8 + (∑' j, thetaIntegerWeight τ j)^8 +
        (∑' j, paritySign j * thetaIntegerWeight τ j)^8) / 2 :=
  e8_theta_parity_formula _ _ h₃ h₄ h₂ hh (half_gaussian_reflection _)

open scoped MatrixGroups
open ModularForm EisensteinSeries UpperHalfPlane Module

theorem normalized_weight_four (f : ModularForm 𝒮ℒ 4)
    (hf : (qExpansion 1 f).coeff 0 = 1) : f = E₄ := by
  have h0 : (qExpansion 1 (f-E₄)).coeff 0 = 0 := by
    rw [ModularForm.qExpansion_sub one_pos one_mem_strictPeriods_SL]
    rw [map_sub, hf, E_qExpansion_coeff_zero (by decide : 3 ≤ 4) (by decide : Even 4), sub_self]
  have hZ : Module.rank ℂ (CuspForm 𝒮ℒ 4) = 0 :=
    CuspForm.rank_eq_zero_of_weight_lt_twelve (by decide)
  have h := (rank_zero_iff_forall_zero.mp hZ) (ModularForm.toCuspForm (f-E₄) h0)
  apply sub_eq_zero.mp
  ext z
  exact congrArg (fun g : CuspForm 𝒮ℒ 4 => g z) h

theorem split_theta_product (left right : ModularForm 𝒮ℒ 4)
    (hl : (qExpansion 1 left).coeff 0 = 1) (hr : (qExpansion 1 right).coeff 0 = 1)
    (τ : ℍ) : left τ * right τ = E₄ τ ^ 2 := by
  rw [normalized_weight_four left hl, normalized_weight_four right hr, pow_two]

theorem eisenstein_four_leading :
    (qExpansion 1 E₄).coeff 0 = 1 ∧ (qExpansion 1 E₄).coeff 1 = 240 ∧
    (qExpansion 1 E₄).coeff 2 = 2160 := by
  refine ⟨E_qExpansion_coeff_zero (by decide) ⟨2, rfl⟩, E₄_qExpansion_coeff_one, ?_⟩
  norm_num [E_qExpansion_coeff _ ⟨2, rfl⟩, show bernoulli 4 = -1/30 by decide +kernel,
    ArithmeticFunction.sigma_apply, show (2 : ℕ).divisors = {1, 2} by decide]

end

end QBDMathlib.Ch17
