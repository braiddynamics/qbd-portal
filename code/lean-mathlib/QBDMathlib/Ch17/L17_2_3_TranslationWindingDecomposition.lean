module
public import QBDMathlib.Ch17.Defs
public import Mathlib.Analysis.Fourier.ZMod
public import Mathlib.Analysis.Fourier.AddCircle
public import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
@[expose] public section

open scoped BigOperators ComplexConjugate
open Complex AddChar ZMod

namespace QBDMathlib.Ch17

theorem translation_winding_commute {V : ℤ → Type*} [∀ w, AddCommGroup (V w)]
    [∀ w, Module ℂ (V w)] (T : ∀ w, V w →ₗ[ℂ] V w) (ψ : ∀ w, V w) :
    (fun w : ℤ => T w ((w : ℂ) • ψ w)) = fun w : ℤ => (w : ℂ) • T w (ψ w) := by
  funext w
  exact map_smul (T w) _ _

noncomputable section

def finiteMode (N : ℕ) [NeZero N] (k j : ZMod N) : ℂ :=
  (Real.sqrt N : ℂ)⁻¹ * ZMod.stdAddChar (j*k)

theorem finite_mode_translation (N : ℕ) [NeZero N] (k j : ZMod N) :
    finiteMode N k (j + 1) = ZMod.stdAddChar k * finiteMode N k j := by
  unfold finiteMode
  rw [add_mul, one_mul, map_add_eq_mul]
  ring

theorem finite_fourier_reconstruction (N : ℕ) [NeZero N] (a : ZMod N → ℂ) (j : ZMod N) :
    a j = (N : ℂ)⁻¹ * ∑ k : ZMod N, ZMod.stdAddChar (k*j) *
      ∑ h : ZMod N, ZMod.stdAddChar (-(h*k)) * a h := by
  have h := congrFun ((ZMod.dft (N := N) (E := ℂ)).symm_apply_apply a) j
  simpa only [ZMod.invDFT_apply, ZMod.dft_apply, smul_eq_mul] using h.symm

theorem finite_character_orthogonality (N : ℕ) [NeZero N] (k l : ZMod N) :
    (N : ℂ)⁻¹ * ∑ j : ZMod N, ZMod.stdAddChar (j*(l-k)) =
      if l = k then 1 else 0 := by
  have hN : (N : ℂ) ≠ 0 := by exact_mod_cast NeZero.ne N
  split_ifs with h
  · subst l
    simp [hN]
  · have hz : ∑ j : ZMod N, ZMod.stdAddChar ((l-k)*j) = 0 :=
      sum_eq_zero_of_ne_one (ZMod.isPrimitive_stdAddChar N (sub_ne_zero.mpr h))
    rw [show (∑ j : ZMod N, ZMod.stdAddChar (j*(l-k))) = 0 by
      simpa only [mul_comm] using hz, mul_zero]

theorem finite_modes_orthonormal (N : ℕ) [NeZero N] (k l : ZMod N) :
    (∑ j : ZMod N, conj (finiteMode N k j) * finiteMode N l j) =
      if l = k then 1 else 0 := by
  have hN : (0 : ℝ) ≤ N := Nat.cast_nonneg N
  have hs : (Real.sqrt N : ℂ)^2 = (N : ℂ) := by
    rw [← ofReal_pow, Real.sq_sqrt hN, ofReal_natCast]
  have hconj (x : ZMod N) : conj (ZMod.stdAddChar x) = ZMod.stdAddChar (-x) := by
    rw [AddChar.map_neg_eq_inv, ZMod.stdAddChar_apply, ← Circle.coe_inv_eq_conj, Circle.coe_inv]
  rw [← finite_character_orthogonality N k l, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  unfold finiteMode
  rw [map_mul, map_inv₀, conj_ofReal, hconj]
  calc
    _ = ((Real.sqrt N : ℂ)⁻¹)^2 *
      (ZMod.stdAddChar (-(j*k)) * ZMod.stdAddChar (j*l)) := by ring
    _ = (N : ℂ)⁻¹ * ZMod.stdAddChar (j*(l-k)) := by
      rw [inv_pow, hs, ← map_add_eq_mul, show -(j*k) + j*l = j*(l-k) by ring]

def circleMode (R : ℝ) (n : ℤ) (x : ℝ) : ℂ :=
  (Real.sqrt (2 * Real.pi * R) : ℂ)⁻¹ *
    Complex.exp ((n : ℂ) * I / (R : ℂ) * (x : ℂ))

theorem circle_mode_translation (R x shift : ℝ) (n : ℤ) :
    circleMode R n (x + shift) =
      exp ((n : ℂ) * I / (R : ℂ) * (shift : ℂ)) * circleMode R n x := by
  unfold circleMode
  rw [ofReal_add, mul_add, exp_add]
  ring

theorem circle_character_integral (R : ℝ) (hR : 0 < R) (n : ℤ) :
    (∫ x in (0 : ℝ)..(2*Real.pi*R),
        Complex.exp ((n : ℂ)*I/(R : ℂ)*(x : ℂ))) =
      if n = 0 then (2*Real.pi*R : ℝ) else 0 := by
  have hRc : (R : ℂ) ≠ 0 := by exact_mod_cast hR.ne'
  split_ifs with hn
  · subst n
    simp
  · have hnc : (n : ℂ) ≠ 0 := by exact_mod_cast hn
    rw [integral_exp_mul_complex (div_ne_zero (mul_ne_zero hnc I_ne_zero) hRc)]
    push_cast
    rw [show (n : ℂ)*I/(R : ℂ)*(2*(Real.pi : ℂ)*(R : ℂ)) =
      (n : ℂ)*(2*Real.pi*I) by field_simp, exp_int_mul_two_pi_mul_I]
    simp

theorem circle_modes_orthonormal (R : ℝ) (hR : 0 < R) (m n : ℤ) :
    (∫ x in (0 : ℝ)..(2 * Real.pi * R), conj (circleMode R m x) * circleMode R n x) =
      if n = m then 1 else 0 := by
  have hp : 0 < 2 * Real.pi * R := by positivity
  have hs : (Real.sqrt (2 * Real.pi * R) : ℂ)^2 = ((2 * Real.pi * R : ℝ) : ℂ) := by
    rw [← ofReal_pow, Real.sq_sqrt hp.le]
  have hRc : (R : ℂ) ≠ 0 := by exact_mod_cast hR.ne'
  have heq (x : ℝ) : conj (circleMode R m x) * circleMode R n x =
      ((2 * Real.pi * R : ℝ) : ℂ)⁻¹ * exp (((n - m : ℤ) : ℂ) * I / (R : ℂ) * (x : ℂ)) := by
    unfold circleMode
    rw [map_mul, map_inv₀, conj_ofReal, ← exp_conj]
    simp only [map_mul, map_div₀, conj_ofReal, Complex.conj_I, map_intCast]
    rw [mul_mul_mul_comm, ← pow_two, inv_pow, hs, ← exp_add]
    congr 2
    push_cast
    field_simp
    ring
  simp_rw [heq]
  rw [intervalIntegral.integral_const_mul, circle_character_integral R hR (n-m)]
  by_cases h : n = m
  · rw [h, sub_self, ite_eq_left rfl, ite_eq_left rfl]
    exact inv_mul_cancel₀ (by exact_mod_cast hp.ne')
  · simp [h, sub_ne_zero.mpr h]

theorem circle_fourier_complete (R : ℝ) (hR : 0 < R) :
    letI : Fact (0 < 2 * Real.pi * R) := ⟨by positivity⟩
    Orthonormal ℂ (fourierLp (T := 2 * Real.pi * R) (p := 2)) ∧
    Submodule.topologicalClosure (Submodule.span ℂ
      (Set.range (fourierLp (T := 2 * Real.pi * R) (p := 2)))) = ⊤ := by
  let : Fact (0 < 2 * Real.pi * R) := ⟨by positivity⟩
  exact ⟨orthonormal_fourier, span_fourierLp_closure_eq_top (by simp)⟩

end

end QBDMathlib.Ch17
