module

public import QBDMathlib.Ch10.T10_6_1_HadamardGate
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Eigs
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.FieldTheory.IsAlgClosed.Spectrum
public import Mathlib.NumberTheory.Niven

@[expose] public section

namespace QBDMathlib.Ch10

open Matrix Complex
noncomputable section

def phaseGate (z : ℂ) : LogicalMatrix := !![1, 0; 0, z]
def gateT : LogicalMatrix := phaseGate (Complex.exp (((Real.pi / 4 : ℝ) : ℂ) * I))
def gateS : LogicalMatrix := phaseGate I

theorem phase_gate_mul (u v : ℂ) : phaseGate u * phaseGate v = phaseGate (u * v) := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [phaseGate, Matrix.mul_apply, Fin.sum_univ_two]

theorem gate_t_holonomy : gateT = colorHolonomy (Real.pi / 4) := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [gateT, phaseGate, colorHolonomy]

theorem gate_t_unitary : gateT.conjTranspose * gateT = 1 ∧ gateT * gateT.conjTranspose = 1 := by
  rw [gate_t_holonomy]
  exact color_holonomy_unitary _

theorem gate_t_square : gateT ^ 2 = gateS := by
  rw [pow_two, gateT, phase_gate_mul, ← pow_two, ← Complex.exp_nat_mul]
  push_cast
  rw [show (2 : ℂ) * ((Real.pi / 4) * I) = (Real.pi / 2) * I by ring,
    Complex.exp_pi_div_two_mul_I, gateS]

theorem gate_s_square : gateS ^ 2 = σZ := by
  rw [pow_two, gateS, phase_gate_mul, Complex.I_mul_I]
  rfl

theorem gate_t_fourth : gateT ^ 4 = σZ := by
  rw [show (4 : ℕ) = 2 * 2 by decide, pow_mul, gate_t_square, gate_s_square]

theorem gate_t_eighth : gateT ^ 8 = 1 := by
  rw [show (8 : ℕ) = 4 * 2 by decide, pow_mul, gate_t_fourth, pow_two, pauliZ_square]

theorem exp_pi_quarter : Complex.exp (((Real.pi / 4 : ℝ) : ℂ) * I) =
    invSqrtTwo * (1 + I) := by
  have hs : (Real.sqrt 2)^2 = (2 : ℝ) := Real.sq_sqrt (by norm_num)
  have hi : (Real.sqrt 2)⁻¹ = Real.sqrt 2 / 2 := by
    field_simp [ne_of_gt (Real.sqrt_pos.2 (by norm_num : (0 : ℝ) < 2))]
    nlinarith
  rw [Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin,
    Real.cos_pi_div_four, Real.sin_pi_div_four, invSqrtTwo, hi]
  ring

theorem gate_t_conjugates_x :
    gateT * σX * gateT.conjTranspose = invSqrtTwo • (σX + σY) := by
  have hT : gateT = phaseGate (invSqrtTwo * (1 + I)) := congrArg phaseGate exp_pi_quarter
  have hs : (starRingEnd ℂ) invSqrtTwo = invSqrtTwo := by simp [invSqrtTwo]
  rw [hT]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [phaseGate, σX, σY, Matrix.mul_apply, Fin.sum_univ_two, hs, mul_add]

theorem gate_t_not_clifford :
    ∀ z : ℂ, gateT * σX * gateT.conjTranspose ≠ z • σX ∧
      gateT * σX * gateT.conjTranspose ≠ z • σY ∧
      gateT * σX * gateT.conjTranspose ≠ z • σZ ∧
      gateT * σX * gateT.conjTranspose ≠ z • (1 : LogicalMatrix) := by
  rw [gate_t_conjugates_x]
  have hc : invSqrtTwo ≠ 0 := by
    intro h
    simpa [h] using invSqrtTwo_square
  have hi : I ≠ 0 := Complex.I_ne_zero
  have hvalue : invSqrtTwo * (1 + I) ≠ 0 := by
    apply mul_ne_zero hc
    intro h
    have hre := congrArg Complex.re h
    simp at hre
  intro z
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro h
    have h01 : invSqrtTwo * (1 - I) = z := by
      simpa [σX, σY, sub_eq_add_neg] using congrFun (congrFun h 0) 1
    have h10 : invSqrtTwo * (1 + I) = z := by
      simpa [σX, σY] using congrFun (congrFun h 1) 0
    have he : invSqrtTwo * (2 * I) = 0 := by linear_combination h10 - h01
    exact (mul_ne_zero hc (mul_ne_zero two_ne_zero hi)) he
  · intro h
    have h01 : invSqrtTwo * (1 - I) = -(z * I) := by
      simpa [σX, σY, sub_eq_add_neg] using congrFun (congrFun h 0) 1
    have h10 : invSqrtTwo * (1 + I) = z * I := by
      simpa [σX, σY] using congrFun (congrFun h 1) 0
    have hz : invSqrtTwo * 2 = 0 := by linear_combination h01 + h10
    exact (mul_ne_zero hc two_ne_zero) hz
  · intro h
    exact hvalue (by simpa [σX, σY, σZ] using congrFun (congrFun h 1) 0)
  · intro h
    exact hvalue (by simpa [σX, σY] using congrFun (congrFun h 1) 0)

def normalizedT : LogicalMatrix :=
  Complex.exp (-(((Real.pi / 8 : ℝ) : ℂ) * I)) • gateT

def htRotation : LogicalMatrix := normalizedT * hadamard * normalizedT * hadamard

private theorem normalized_phase_product :
    Complex.exp (-(((Real.pi / 8 : ℝ) : ℂ) * I))^2 *
      Complex.exp (((Real.pi / 4 : ℝ) : ℂ) * I) = 1 := by
  rw [← Complex.exp_nat_mul, ← Complex.exp_add]
  push_cast
  rw [show (2 : ℂ) * -(↑Real.pi / 8 * I) + ↑Real.pi / 4 * I = 0 by ring, Complex.exp_zero]

theorem normalized_t_det : normalizedT.det = 1 := by
  rw [Matrix.det_fin_two]
  simpa [normalizedT, gateT, phaseGate, pow_two, mul_assoc] using normalized_phase_product

theorem ht_rotation_trace : htRotation.trace = 1 + invSqrtTwo := by
  let z := Complex.exp (-(((Real.pi / 8 : ℝ) : ℂ) * I))
  let p := Complex.exp (((Real.pi / 4 : ℝ) : ℂ) * I)
  have hp : z^2 * p = 1 := normalized_phase_product
  have hz : z^2 = (starRingEnd ℂ) p := by
    rw [show (starRingEnd ℂ) p = Complex.exp (-(((Real.pi / 4 : ℝ) : ℂ) * I)) by
      change (starRingEnd ℂ) (Complex.exp (((Real.pi / 4 : ℝ) : ℂ) * I)) = _
      rw [← Complex.exp_conj, map_mul, Complex.conj_ofReal, Complex.conj_I, mul_neg]]
    dsimp [z]
    rw [← Complex.exp_nat_mul]
    congr 1
    push_cast
    ring
  have hp' : z^2 + p = 2 * invSqrtTwo := by
    rw [hz, show p = invSqrtTwo * (1 + I) from exp_pi_quarter]
    have hs : (starRingEnd ℂ) invSqrtTwo = invSqrtTwo := by simp [invSqrtTwo]
    simp only [map_mul, map_add, map_one, Complex.conj_I, hs]
    ring
  have hp₂ : z^2 * p^2 = p := by linear_combination p * hp
  have raw : htRotation.trace = invSqrtTwo^2 * (z^2 + 2 * (z^2 * p) + z^2 * p^2) := by
    change ((z • phaseGate p) * (invSqrtTwo • !![1, 1; 1, -1]) *
      (z • phaseGate p) * (invSqrtTwo • !![1, 1; 1, -1])).trace = _
    simp [Matrix.trace, Fin.sum_univ_two, phaseGate]
    ring
  rw [raw, invSqrtTwo_square, hp, hp₂]
  linear_combination hp' / 2

private theorem finite_order_trace_integral (A : LogicalMatrix) {n : ℕ} (hn : 0 < n)
    (h : A^n = 1) : IsIntegral ℤ A.trace := by
  rw [A.trace_eq_sum_roots_charpoly]
  have roots (x : ℂ) (hx : x ∈ A.charpoly.roots) : IsIntegral ℤ x := by
    have hspec : x ∈ spectrum ℂ A :=
      Matrix.mem_spectrum_iff_isRoot_charpoly.mpr (Polynomial.isRoot_of_mem_roots hx)
    have hxpow := spectrum.pow_mem_pow A n hspec
    rw [h] at hxpow
    have he : x^n = 1 := by
      by_contra hne
      rw [spectrum.mem_iff] at hxpow
      apply hxpow
      rw [← map_one (algebraMap ℂ LogicalMatrix), ← map_sub]
      exact (isUnit_iff_ne_zero.mpr (sub_ne_zero.mpr hne)).map _
    exact IsIntegral.of_pow hn (he ▸ isIntegral_one)
  generalize A.charpoly.roots = s at roots ⊢
  induction s using Multiset.induction_on with
  | empty => simpa using (isIntegral_zero : IsIntegral ℤ (0 : ℂ))
  | cons x s ih =>
    rw [Multiset.sum_cons]
    exact (roots x (by simp)).add (ih (fun y hy => roots y (by simp [hy])))

theorem ht_trace_not_integral : ¬ IsIntegral ℤ htRotation.trace := by
  intro hint
  rw [ht_rotation_trace] at hint
  have ha : IsIntegral ℤ invSqrtTwo := by simpa using hint.sub isIntegral_one
  have hhalf : IsIntegral ℤ ((1 : ℂ) / 2) := invSqrtTwo_square ▸ ha.pow 2
  have hr : IsIntegral ℤ ((1 : ℚ) / 2) :=
    (isIntegral_algebraMap_iff (B := ℂ)).mp (by
      rwa [map_div₀, map_one, map_ofNat])
  obtain ⟨z, hz⟩ := IsIntegrallyClosed.isIntegral_iff.mp hr
  have hz' : (2 : ℚ) * (z : ℚ) = 1 := by
    change (z : ℚ) = 1 / 2 at hz
    linarith
  have hh : (2 : ℤ) * z = 1 := by exact_mod_cast hz'
  omega

theorem ht_rotation_infinite_order (n : ℕ) (hn : 0 < n) : htRotation ^ n ≠ 1 :=
  fun h => ht_trace_not_integral (finite_order_trace_integral htRotation hn h)

theorem ht_trace_not_rational_angle (q : ℚ) :
    htRotation.trace ≠ 2 * Complex.cos (q * Real.pi) := by
  intro h
  exact ht_trace_not_integral (h.symm ▸ Complex.isIntegral_two_mul_cos_rat_mul_pi q)

end
end QBDMathlib.Ch10
