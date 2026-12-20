module

public import QBDMathlib.Ch10.T10_6_1_HadamardGate
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Eigs
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.FieldTheory.IsAlgClosed.Spectrum
public import Mathlib.NumberTheory.Niven
public import Mathlib.LinearAlgebra.UnitaryGroup
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Topology.Instances.AddCircle.DenseSubgroup
public import Mathlib.Topology.Algebra.Group.ClosedSubgroup
public import Mathlib.Topology.Algebra.OpenSubgroup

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

def htRotation : LogicalMatrix :=
  normalizedT * QBDMathlib.Core.QuantumGates.hadamard * normalizedT *
    QBDMathlib.Core.QuantumGates.hadamard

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
    simp only [htRotation, hadamard_unfold]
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

open scoped ComplexConjugate

abbrev SU2 := Matrix.specialUnitaryGroup (Fin 2) ℂ

instance : IsTopologicalGroup SU2 where
  continuous_mul := Continuous.subtype_mk
    (continuous_subtype_val.comp continuous_fst |>.mul
      (continuous_subtype_val.comp continuous_snd)) _
  continuous_inv := Continuous.subtype_mk
    continuous_subtype_val.matrix_conjTranspose _

private def su2Matrix (a b : ℂ) : LogicalMatrix := !![a, -conj b; b, conj a]

private theorem su2Matrix_mem {a b : ℂ} (h : normSq a + normSq b = 1) :
    su2Matrix a b ∈ Matrix.specialUnitaryGroup (Fin 2) ℂ := by
  have hab : (normSq a : ℂ) + normSq b = 1 := by exact_mod_cast h
  simp only [← Complex.mul_conj] at hab
  rw [Matrix.mem_specialUnitaryGroup_iff, Matrix.mem_unitaryGroup_iff]
  refine ⟨?_, ?_⟩
  · ext i j
    fin_cases i <;> fin_cases j <;>
      simp [su2Matrix, Matrix.star_eq_conjTranspose, Matrix.mul_apply, Fin.sum_univ_two]
    · rw [mul_comm (conj b) b]
      exact hab
    · ring
    · ring
    · rw [mul_comm (conj a) a, add_comm]
      exact hab
  · rw [Matrix.det_fin_two]
    simp [su2Matrix]
    linear_combination hab

private def su2OfPair (a b : ℂ) (h : normSq a + normSq b = 1) : SU2 :=
  ⟨su2Matrix a b, su2Matrix_mem h⟩

private theorem su2_form (U : SU2) :
    (U : LogicalMatrix) = su2Matrix (U.1 0 0) (U.1 1 0) := by
  let A : LogicalMatrix := U.1
  obtain ⟨hu, hd⟩ := Matrix.mem_specialUnitaryGroup_iff.mp U.2
  have inv := Matrix.mem_unitaryGroup_iff.mp hu
  have adj : A * A.adjugate = 1 := by rw [Matrix.mul_adjugate, hd, one_smul]
  have e : star A = A.adjugate := by
    rw [← one_mul (star A), ← mul_eq_one_comm.mp adj, mul_assoc, inv, mul_one]
  rw [Matrix.adjugate_fin_two] at e
  have diag := congrArg (fun M : LogicalMatrix => M 0 0) e
  have off := congrArg (fun M : LogicalMatrix => M 0 1) e
  change conj (A 0 0) = A 1 1 at diag
  change conj (A 1 0) = -A 0 1 at off
  change A = su2Matrix (A 0 0) (A 1 0)
  ext i j
  fin_cases i <;> fin_cases j <;> simp [su2Matrix, ← diag, off]

private theorem su2_normSq (U : SU2) : normSq (U.1 0 0) + normSq (U.1 1 0) = 1 := by
  have hd := (Matrix.mem_specialUnitaryGroup_iff.mp U.2).2
  change (U : LogicalMatrix).det = 1 at hd
  rw [su2_form U, Matrix.det_fin_two] at hd
  simp [su2Matrix] at hd
  exact_mod_cast (show ((normSq (U.1 0 0) : ℝ) : ℂ) + normSq (U.1 1 0) = 1 by
    simp only [← Complex.mul_conj]
    linear_combination hd)

private theorem su2_ext {U V : SU2} (ha : U.1 0 0 = V.1 0 0) (hb : U.1 1 0 = V.1 1 0) :
    U = V := by
  apply Subtype.ext
  exact (su2_form U).trans ((congrArg₂ su2Matrix ha hb).trans (su2_form V).symm)

private def su2Diagonal : Circle →* SU2 where
  toFun z := su2OfPair z 0 (by simp)
  map_one' := su2_ext (by simp [su2OfPair, su2Matrix]) (by simp [su2OfPair, su2Matrix])
  map_mul' z w := by
    apply su2_ext
    · simp [su2OfPair, su2Matrix]
    · simp [su2OfPair, su2Matrix]

private theorem su2Diagonal_val (z : Circle) :
    (su2Diagonal z).1 = su2Matrix (z : ℂ) 0 := rfl

private theorem continuous_su2Diagonal : Continuous su2Diagonal := by
  apply Continuous.subtype_mk
  apply continuous_matrix
  intro i j
  fin_cases i <;> fin_cases j <;> simp [su2Matrix] <;> fun_prop

private theorem continuous_su2_entry (i j : Fin 2) : Continuous (fun U : SU2 => U.1 i j) :=
  continuous_subtype_val.matrix_elem i j

private theorem diagonal_of_lowerLeft_zero (U : SU2) (h : U.1 1 0 = 0) :
    ∃ z : Circle, U = su2Diagonal z := by
  have hn := su2_normSq U
  rw [h, map_zero, add_zero] at hn
  let z : Circle := ⟨U.1 0 0, mem_sphere_zero_iff_norm.mpr
    (by rw [Complex.norm_def, hn, Real.sqrt_one])⟩
  exact ⟨z, su2_ext rfl h⟩

def normalizedH : LogicalMatrix := (-I) • QBDMathlib.Core.QuantumGates.hadamard

def su2H : SU2 := ⟨normalizedH, by
  have hs : conj invSqrtTwo = invSqrtTwo := by simp [invSqrtTwo]
  rw [Matrix.mem_specialUnitaryGroup_iff]
  have hm : normalizedH = su2Matrix (-I * invSqrtTwo) (-I * invSqrtTwo) := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [normalizedH, hadamard_unfold, su2Matrix, hs]
  rw [← Matrix.mem_specialUnitaryGroup_iff, hm]
  apply su2Matrix_mem
  have hn : normSq invSqrtTwo = 1 / 2 := by
    apply Complex.ofReal_injective
    push_cast
    rw [← Complex.mul_conj, hs, ← pow_two, invSqrtTwo_square]
  norm_num [Complex.normSq_mul, hn]⟩

private def tPhase : Circle := Circle.exp (-(Real.pi / 8))

private theorem tPhase_val : (tPhase : ℂ) = Complex.exp (-(((Real.pi / 8 : ℝ) : ℂ) * I)) := by
  simp only [tPhase, Circle.coe_exp, Complex.ofReal_neg, neg_mul]

private theorem normalizedT_matrix : normalizedT = su2Matrix (tPhase : ℂ) 0 := by
  have h : conj (tPhase : ℂ) = (tPhase : ℂ) * Complex.exp (((Real.pi / 4 : ℝ) : ℂ) * I) := by
    rw [← Circle.coe_inv_eq_conj, tPhase, ← Circle.exp_neg]
    simp only [Circle.coe_exp, neg_neg, ← Complex.exp_add, Complex.ofReal_neg]
    congr 1
    push_cast
    ring
  rw [normalizedT, ← tPhase_val, gateT]
  ext i j
  fin_cases i <;> fin_cases j
  · simp [su2Matrix, phaseGate]
  · simp [su2Matrix, phaseGate]
  · simp [su2Matrix, phaseGate]
  · exact h.symm

def su2T : SU2 := ⟨normalizedT, by
  rw [normalizedT_matrix]
  exact su2Matrix_mem (by simp)⟩

theorem su2T_val : (su2T : LogicalMatrix) = normalizedT := rfl

private theorem su2T_eq_diagonal : su2T = su2Diagonal tPhase :=
  Subtype.ext normalizedT_matrix

private theorem su2_diagonalize (U : SU2) :
    ∃ V : SU2, ∃ z : Circle, U = V * su2Diagonal z * V⁻¹ := by
  by_cases hb : U.1 1 0 = 0
  · obtain ⟨z, hz⟩ := diagonal_of_lowerLeft_zero U hb
    exact ⟨1, z, by simpa⟩
  let a := U.1 0 0
  let b := U.1 1 0
  let r := Real.sqrt (a.im ^ 2 + normSq b)
  let eigenvalue : ℂ := (a.re : ℂ) + (r : ℂ) * I
  have hr : r ^ 2 = a.im ^ 2 + normSq b :=
    Real.sq_sqrt (add_nonneg (sq_nonneg _) (Complex.normSq_nonneg _))
  have hn := su2_normSq U
  change normSq a + normSq b = 1 at hn
  have heigenvalue : normSq eigenvalue = 1 := by
    rw [show normSq eigenvalue = a.re ^ 2 + r ^ 2 by simp [eigenvalue, Complex.normSq_apply, pow_two]]
    rw [hr]
    rw [Complex.normSq_apply a] at hn
    simpa only [pow_two, add_assoc] using hn
  let z : Circle := ⟨eigenvalue, mem_sphere_zero_iff_norm.mpr
    (by rw [Complex.norm_def, heigenvalue, Real.sqrt_one])⟩
  let c := eigenvalue - conj a
  let s := Real.sqrt (normSq c + normSq b)
  have hcs : 0 < normSq c + normSq b :=
    add_pos_of_nonneg_of_pos (Complex.normSq_nonneg _) (Complex.normSq_pos.2 hb)
  have hcol : normSq (c / (s : ℂ)) + normSq (b / (s : ℂ)) = 1 := by
    rw [map_div₀, map_div₀, ← add_div, Complex.normSq_ofReal,
      ← pow_two, Real.sq_sqrt hcs.le, div_self hcs.ne']
  let V := su2OfPair (c / (s : ℂ)) (b / (s : ℂ)) hcol
  refine ⟨V, z, ?_⟩
  apply eq_mul_inv_of_mul_eq
  apply su2_ext
  · have he : (a - eigenvalue) * c = conj b * b := by
      have ea : a = (a.re : ℂ) + (a.im : ℂ) * I := (Complex.re_add_im a).symm
      have ec : conj a = (a.re : ℂ) - (a.im : ℂ) * I := by
        apply Complex.ext <;> simp [Complex.mul_re, Complex.mul_im]
      have hd : a - eigenvalue = ((a.im : ℂ) - (r : ℂ)) * I := by
        calc
          _ = ((a.re : ℂ) + (a.im : ℂ) * I) - eigenvalue := congrArg (· - eigenvalue) ea
          _ = _ := by dsimp [eigenvalue]; ring
      have hc : c = ((r : ℂ) + (a.im : ℂ)) * I := by
        change eigenvalue - conj a = _
        rw [ec]
        dsimp [eigenvalue]
        ring
      have ht : ((r : ℂ) ^ 2) = (a.im : ℂ) ^ 2 + normSq b := by exact_mod_cast hr
      rw [Complex.normSq_eq_conj_mul_self] at ht
      have hi : I ^ 2 = -1 := by simp [pow_two, Complex.I_mul_I]
      rw [hd, hc]
      linear_combination -(I ^ 2) * ht - (conj b * b) * hi
    change ((U : LogicalMatrix) * su2Matrix (c / (s : ℂ)) (b / (s : ℂ))) 0 0 =
      (su2Matrix (c / (s : ℂ)) (b / (s : ℂ)) * su2Matrix eigenvalue 0) 0 0
    have hU : U.1 = su2Matrix a b := su2_form U
    rw [hU]
    simp [su2Matrix, Matrix.mul_apply, Fin.sum_univ_two]
    have he' : a * c - conj b * b = c * eigenvalue := by linear_combination he
    calc
      _ = (a * c - conj b * b) / (s : ℂ) := by ring
      _ = _ := by rw [he']; ring
  · change ((U : LogicalMatrix) * su2Matrix (c / (s : ℂ)) (b / (s : ℂ))) 1 0 =
      (su2Matrix (c / (s : ℂ)) (b / (s : ℂ)) * su2Matrix eigenvalue 0) 1 0
    have hU : U.1 = su2Matrix a b := su2_form U
    rw [hU]
    simp [su2Matrix, Matrix.mul_apply, Fin.sum_univ_two, c]
    ring

private theorem denseRange_circle_zpow (z : Circle)
    (hinf : ∀ n : ℕ, 0 < n → z ^ n ≠ 1) : DenseRange (fun k : ℤ => z ^ k) := by
  let : Fact (0 < 2 * Real.pi) := ⟨by positivity⟩
  let e := AddCircle.homeomorphCircle (T := 2 * Real.pi) (by positivity)
  let u := e.symm z
  have hmap (v : AddCircle (2 * Real.pi)) : e v = AddCircle.toCircle v :=
    AddCircle.homeomorphCircle_apply _ v
  have hz : AddCircle.toCircle u = z := (hmap u).symm.trans (e.apply_symm_apply z)
  have hu : addOrderOf u = 0 := addOrderOf_eq_zero_iff'.2 fun n hn h => hinf n hn (by
    rw [← hz, ← AddCircle.toCircle_nsmul, h, AddCircle.toCircle_zero])
  have hd := (AddCircle.denseRange_zsmul_iff (a := u)).2 hu
  have hd' := e.surjective.denseRange.comp hd e.continuous
  convert hd' using 1
  funext k
  change z ^ k = e (k • u)
  rw [hmap, AddCircle.toCircle_zsmul, hz]

private theorem diagonal_mem_of_infinite_order (K : Subgroup SU2)
    (hK : IsClosed (K : Set SU2)) (z : Circle) (hz : su2Diagonal z ∈ K)
    (hinf : ∀ n : ℕ, 0 < n → z ^ n ≠ 1) (w : Circle) : su2Diagonal w ∈ K := by
  exact closure_minimal
    (show Set.range (fun k : ℤ => z ^ k) ⊆ su2Diagonal ⁻¹' (K : Set SU2) from by
      rintro _ ⟨k, rfl⟩
      change su2Diagonal (z ^ k) ∈ K
      rw [map_zpow]
      exact K.zpow_mem hz k)
    (hK.preimage continuous_su2Diagonal) (denseRange_circle_zpow z hinf w)

private theorem diagonal_sandwich (l r : Circle) (U : SU2) :
    (su2Diagonal l * U * su2Diagonal r).1 0 0 = (l : ℂ) * (r : ℂ) * U.1 0 0 ∧
    (su2Diagonal l * U * su2Diagonal r).1 1 0 =
      conj (l : ℂ) * (r : ℂ) * U.1 1 0 := by
  change ((su2Diagonal l).1 * U.1 * (su2Diagonal r).1) 0 0 = _ ∧
    ((su2Diagonal l).1 * U.1 * (su2Diagonal r).1) 1 0 = _
  constructor <;>
    simp [su2Diagonal_val, su2Matrix, Matrix.mul_apply, Matrix.vecMul, dotProduct,
      Fin.sum_univ_two] <;> ring

private def su2RealRotation (t : ℝ) : SU2 :=
  su2OfPair (↑(Real.cos t)) (↑(Real.sin t)) (by
    simpa only [Complex.normSq_ofReal, pow_two] using Real.cos_sq_add_sin_sq t)

private theorem su2RealRotation_zero : su2RealRotation 0 = 1 := by
  apply su2_ext <;> simp [su2RealRotation, su2OfPair, su2Matrix]

private theorem su2RealRotation_add (s t : ℝ) :
    su2RealRotation (s + t) = su2RealRotation s * su2RealRotation t := by
  apply su2_ext
  · change (↑(Real.cos (s + t)) : ℂ) =
      (su2Matrix (↑(Real.cos s)) (↑(Real.sin s)) *
        su2Matrix (↑(Real.cos t)) (↑(Real.sin t))) 0 0
    simp [su2Matrix, Matrix.mul_apply, Fin.sum_univ_two, Real.cos_add, sub_eq_add_neg,
      -Complex.ofReal_cos, -Complex.ofReal_sin]
  · change (↑(Real.sin (s + t)) : ℂ) =
      (su2Matrix (↑(Real.cos s)) (↑(Real.sin s)) *
        su2Matrix (↑(Real.cos t)) (↑(Real.sin t))) 1 0
    simp [su2Matrix, Matrix.mul_apply, Fin.sum_univ_two, Real.sin_add, mul_comm,
      -Complex.ofReal_cos, -Complex.ofReal_sin]

private theorem continuous_su2RealRotation : Continuous su2RealRotation := by
  apply Continuous.subtype_mk
  apply continuous_matrix
  intro i j
  change Continuous (fun t : ℝ => su2Matrix (↑(Real.cos t)) (↑(Real.sin t)) i j)
  fin_cases i <;> fin_cases j <;> simp [su2Matrix] <;> fun_prop

/-- With the diagonal circle available, the modulus of the lower-left entry
determines membership in the subgroup. The other modulus follows from unitarity. -/
private theorem su2_mem_of_norm_eq (K : Subgroup SU2) (hD : ∀ z, su2Diagonal z ∈ K)
    {U V : SU2} (hV : V ∈ K) (h : ‖U.1 1 0‖ = ‖V.1 1 0‖) : U ∈ K := by
  have h0 : ‖U.1 0 0‖ = ‖V.1 0 0‖ := by
    have hu := su2_normSq U
    have hv := su2_normSq V
    simp only [Complex.normSq_eq_norm_sq, h] at hu hv
    exact (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp (by linarith)
  let α := Complex.arg (U.1 0 0) - Complex.arg (V.1 0 0)
  let β := Complex.arg (U.1 1 0) - Complex.arg (V.1 1 0)
  let l := Circle.exp ((α - β) / 2)
  let r := Circle.exp ((α + β) / 2)
  have phase (x y : ℂ) (hn : ‖x‖ = ‖y‖) :
      (Circle.exp (arg x - arg y) : ℂ) * y = x := by
    calc
      _ = (Circle.exp (arg x - arg y) : ℂ) * (↑‖y‖ * Complex.exp (arg y * I)) :=
        congrArg (_ * ·) (Complex.norm_mul_exp_arg_mul_I y).symm
      _ = x := by
        rw [← mul_assoc, mul_comm (↑(Circle.exp _) : ℂ), mul_assoc, Circle.coe_exp]
        rw [← Complex.exp_add, show (↑(arg x - arg y) : ℂ) * I + (arg y : ℂ) * I =
          (arg x : ℂ) * I by push_cast; ring, ← hn, Complex.norm_mul_exp_arg_mul_I]
  have he := diagonal_sandwich l r V
  have hlr : l * r = Circle.exp α := by
    rw [← Circle.exp_add]
    congr 1
    ring
  have hlr' : l⁻¹ * r = Circle.exp β := by
    rw [← Circle.exp_neg, ← Circle.exp_add]
    congr 1
    ring
  have hv : su2Diagonal l * V * su2Diagonal r = U := by
    apply su2_ext
    · rw [he.1, ← Circle.coe_mul, hlr]
      exact phase _ _ h0
    · rw [he.2, ← Circle.coe_inv_eq_conj, ← Circle.coe_mul, hlr']
      exact phase _ _ h
  rw [← hv]
  exact K.mul_mem (K.mul_mem (hD l) hV) (hD r)

private theorem su2_eq_top_of_path (K : Subgroup SU2) (hK : IsClosed (K : Set SU2))
    (hD : ∀ z, su2Diagonal z ∈ K) (p : ℝ → SU2) (hp : Continuous p)
    (hpK : ∀ t, p t ∈ K) (hp0 : p 0 = 1) (t₀ : ℝ) (ht₀ : (p t₀).1 1 0 ≠ 0) :
    K = ⊤ := by
  let f := fun t => ‖(p t).1 1 0‖
  have hf : Continuous f := ((continuous_su2_entry 1 0).comp hp).norm
  have hf0 : f 0 = 0 := by simp [f, hp0]
  have hδ : 0 < f t₀ := norm_pos_iff.mpr ht₀
  let A : AddSubgroup ℝ :=
    { carrier := su2RealRotation ⁻¹' (K : Set SU2)
      zero_mem' := by change su2RealRotation 0 ∈ K; rw [su2RealRotation_zero]; exact K.one_mem
      add_mem' := fun {s t} hs ht => by
        change su2RealRotation (s + t) ∈ K
        rw [su2RealRotation_add]
        exact K.mul_mem hs ht
      neg_mem' := fun {t} ht => by
        change su2RealRotation (-t) ∈ K
        have h : su2RealRotation (-t) * su2RealRotation t = 1 := by
          rw [← su2RealRotation_add, neg_add_cancel, su2RealRotation_zero]
        rw [eq_inv_of_mul_eq_one_left h]
        exact K.inv_mem ht }
  have hAclosed : IsClosed (A : Set ℝ) := hK.preimage continuous_su2RealRotation
  have hAopen : IsOpen (A : Set ℝ) := by
    apply A.isOpen_of_mem_nhds (g := 0)
    let g := fun t => ‖(su2RealRotation t).1 1 0‖
    have hg : Continuous g := ((continuous_su2_entry 1 0).comp continuous_su2RealRotation).norm
    have hg0 : g 0 = 0 := by simp [g, su2RealRotation_zero]
    have hn := hg.continuousAt.preimage_mem_nhds (Iio_mem_nhds (hg0 ▸ hδ))
    apply Filter.mem_of_superset hn
    intro t ht
    have ht' : g t ∈ Set.Icc (f 0) (f t₀) := ⟨by rw [hf0]; exact norm_nonneg _, le_of_lt ht⟩
    obtain ⟨s, hs⟩ := intermediate_value_univ 0 t₀ hf ht'
    exact su2_mem_of_norm_eq K hD (hpK s) hs.symm
  have hA := IsClopen.eq_univ ⟨hAclosed, hAopen⟩ ⟨0, A.zero_mem⟩
  apply eq_top_iff.mpr
  intro U _
  have hn : ‖U.1 1 0‖ ≤ 1 := by
    have hu := su2_normSq U
    rw [Complex.normSq_eq_norm_sq (U.1 1 0)] at hu
    have hp := Complex.normSq_nonneg (U.1 0 0)
    nlinarith [norm_nonneg (U.1 1 0)]
  let t := Real.arcsin ‖U.1 1 0‖
  have hsin : Real.sin t = ‖U.1 1 0‖ :=
    Real.sin_arcsin (by linarith [norm_nonneg (U.1 1 0)]) hn
  have ht : su2RealRotation t ∈ K := show t ∈ (A : Set ℝ) from hA.symm ▸ Set.mem_univ t
  apply su2_mem_of_norm_eq K hD ht
  change ‖U.1 1 0‖ = ‖(Real.sin t : ℂ)‖
  rw [hsin, Complex.norm_real, Real.norm_of_nonneg (norm_nonneg _)]

private def htSU2 : SU2 := su2T * su2H * su2T * su2H

private theorem htSU2_val : htSU2.1 = -htRotation := by
  change normalizedT * normalizedH * normalizedT * normalizedH = _
  simp only [normalizedH, Matrix.mul_smul, Matrix.smul_mul, smul_smul]
  rw [show (-I : ℂ) * (-I) = -1 by simp [Complex.I_mul_I], neg_one_smul]
  rfl

private theorem htSU2_infinite_order (n : ℕ) (hn : 0 < n) : htSU2 ^ n ≠ 1 := by
  intro h
  have hm : htSU2.1 ^ n = 1 := congrArg Subtype.val h
  have hi := finite_order_trace_integral _ hn hm
  rw [htSU2_val, Matrix.trace_neg] at hi
  exact ht_trace_not_integral (by simpa using hi.neg)

private theorem htSU2_column :
    htSU2.1 0 0 = -(1 + conj (invSqrtTwo * (1 + I))) / 2 ∧
    htSU2.1 1 0 = (invSqrtTwo * (1 + I) - 1) / 2 := by
  let z : ℂ := (tPhase : ℂ)
  have hz : z * conj z = 1 := by rw [Complex.mul_conj]; simp [z]
  have hz₂ : z ^ 2 = conj (invSqrtTwo * (1 + I)) := by
    rw [← exp_pi_quarter]
    rw [show z = _ from tPhase_val]
    rw [← Complex.exp_nat_mul, ← Complex.exp_conj, map_mul, Complex.conj_ofReal, Complex.conj_I]
    congr 1
    push_cast
    ring
  have hcz₂ : conj z ^ 2 = invSqrtTwo * (1 + I) := by
    simpa only [map_pow, Complex.conj_conj] using congrArg (starRingEnd ℂ) hz₂
  have hmul : htRotation = su2Matrix z 0 * QBDMathlib.Core.QuantumGates.hadamard *
      su2Matrix z 0 * QBDMathlib.Core.QuantumGates.hadamard := by
    simp only [htRotation, normalizedT_matrix, z]
  have h00 : (-htRotation) 0 0 = -(invSqrtTwo ^ 2 * (z ^ 2 + z * conj z)) := by
    rw [hmul]
    simp [su2Matrix, hadamard_unfold]
    ring
  have h10 : (-htRotation) 1 0 = invSqrtTwo ^ 2 * (conj z ^ 2 - z * conj z) := by
    rw [hmul]
    simp [su2Matrix, hadamard_unfold]
    ring
  rw [htSU2_val, h00, h10, invSqrtTwo_square, hz, hz₂, hcz₂]
  constructor <;> ring

private def quarterZ : SU2 := su2Diagonal (Circle.exp (-(Real.pi / 2)))

private theorem su2T_fourth : su2T ^ 4 = quarterZ := by
  rw [su2T_eq_diagonal, ← map_pow, quarterZ, tPhase, ← Circle.exp_nsmul]
  rw [show (4 : ℕ) • (-(Real.pi / 8)) = -(Real.pi / 2) by rw [nsmul_eq_mul]; push_cast; ring]

private theorem htSU2_conjugate_not_commute :
    htSU2 * (quarterZ * htSU2 * quarterZ⁻¹) ≠ (quarterZ * htSU2 * quarterZ⁻¹) * htSU2 := by
  let U := htSU2
  let a := U.1 0 0
  let b := U.1 1 0
  have hs : (0 : ℝ) < (Real.sqrt 2)⁻¹ := by positivity
  have hre : invSqrtTwo.re = (Real.sqrt 2)⁻¹ := Complex.ofReal_re _
  have him : invSqrtTwo.im = 0 := Complex.ofReal_im _
  have hhalf : (2 : ℂ)⁻¹ = (↑(1 / 2 : ℝ) : ℂ) := by norm_num
  have ha : a.im = (Real.sqrt 2)⁻¹ / 2 := by
    change (htSU2.1 0 0).im = _
    rw [htSU2_column.1]
    simp only [div_eq_mul_inv, hhalf, Complex.mul_im, Complex.ofReal_im, Complex.ofReal_re,
      Complex.I_re, Complex.I_im, Complex.one_re, Complex.one_im, Complex.add_im,
      Complex.add_re, Complex.conj_im, Complex.neg_im, hre, him]
    ring
  have hb : b.im = (Real.sqrt 2)⁻¹ / 2 := by
    change (htSU2.1 1 0).im = _
    rw [htSU2_column.2]
    simp only [div_eq_mul_inv, hhalf, Complex.mul_im, Complex.ofReal_im, Complex.ofReal_re,
      Complex.I_re, Complex.I_im, Complex.one_re, Complex.one_im, Complex.add_im,
      Complex.add_re, Complex.sub_im, hre, him]
    ring
  have ha' : a ≠ conj a := by
    intro h
    have hi := congrArg Complex.im h
    simp only [Complex.conj_im, ha] at hi
    linarith
  have hb' : b ≠ 0 := by
    intro h
    have hi := congrArg Complex.im h
    simp only [Complex.zero_im, hb] at hi
    linarith
  have hz : (Circle.exp (-(Real.pi / 2)) : ℂ) = -I := by
    rw [Circle.coe_exp, Complex.ofReal_neg, neg_mul, Complex.exp_neg]
    simp [Complex.exp_pi_div_two_mul_I, Complex.inv_I]
  have hZ : quarterZ.1 = su2Matrix (-I) 0 := by
    change su2Matrix (Circle.exp (-(Real.pi / 2)) : ℂ) 0 = _
    rw [hz]
  have hZi : (quarterZ⁻¹).1 = su2Matrix I 0 := by
    change (quarterZ.1).conjTranspose = _
    rw [hZ]
    ext i j
    fin_cases i <;> fin_cases j <;> simp [su2Matrix]
  have hU : U.1 = su2Matrix a b := su2_form U
  have hC : (quarterZ * U * quarterZ⁻¹).1 = su2Matrix a (-b) := by
    change quarterZ.1 * U.1 * (quarterZ⁻¹).1 = _
    rw [hZ, hZi, hU]
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [su2Matrix, Matrix.mul_apply, Fin.sum_univ_two] <;>
      ring_nf <;> simp [Complex.I_sq]
  intro h
  change U * (quarterZ * U * quarterZ⁻¹) = (quarterZ * U * quarterZ⁻¹) * U at h
  have he := congrArg (fun W : SU2 => W.1 1 0) h
  change (U.1 * (quarterZ * U * quarterZ⁻¹).1) 1 0 =
    ((quarterZ * U * quarterZ⁻¹).1 * U.1) 1 0 at he
  rw [hU, hC] at he
  simp [su2Matrix, Matrix.mul_apply, Fin.sum_univ_two] at he
  apply (mul_ne_zero (mul_ne_zero (by norm_num : (2 : ℂ) ≠ 0) hb') (sub_ne_zero.mpr ha'))
  linear_combination he

theorem su2_ht_dense : Dense (Subgroup.closure {su2H, su2T} : Set SU2) := by
  let G := Subgroup.closure ({su2H, su2T} : Set SU2)
  let K := G.topologicalClosure
  have hH : su2H ∈ K := G.le_topologicalClosure (Subgroup.subset_closure (by simp))
  have hT : su2T ∈ K := G.le_topologicalClosure (Subgroup.subset_closure (by simp))
  have hg : htSU2 ∈ K := K.mul_mem (K.mul_mem (K.mul_mem hT hH) hT) hH
  obtain ⟨V, z, hV⟩ := su2_diagonalize htSU2
  let e := MulAut.conj V
  have he (U : SU2) : e U = V * U * V⁻¹ := rfl
  have hec : Continuous e := by
    change Continuous (fun U : SU2 => V * U * V⁻¹)
    fun_prop
  let L := K.comap e.toMonoidHom
  have hLc : IsClosed (L : Set SU2) := G.isClosed_topologicalClosure.preimage hec
  have hd : su2Diagonal z ∈ L := by
    change e (su2Diagonal z) ∈ K
    rwa [he, ← hV]
  have hz (n : ℕ) (hn : 0 < n) : z ^ n ≠ 1 := by
    intro hf
    apply htSU2_infinite_order n hn
    rw [show htSU2 = e (su2Diagonal z) from hV, ← map_pow, ← map_pow, hf, map_one, map_one]
  have hD := diagonal_mem_of_infinite_order L hLc z hd hz
  let Q := e.symm quarterZ
  have hQ : Q ∈ L := by
    change e (e.symm quarterZ) ∈ K
    rw [e.apply_symm_apply, ← su2T_fourth]
    exact K.pow_mem hT _
  let p := fun t : ℝ => Q * su2Diagonal (Circle.exp t) * Q⁻¹
  have hp : Continuous p :=
    (continuous_const.mul (continuous_su2Diagonal.comp Circle.exp.continuous)).mul continuous_const
  have hpL (t : ℝ) : p t ∈ L := L.mul_mem (L.mul_mem hQ (hD _)) (L.inv_mem hQ)
  have hp0 : p 0 = 1 := by simp [p]
  obtain ⟨t, ht⟩ := Circle.exp_surjective z
  have hpt : (p t).1 1 0 ≠ 0 := by
    intro h
    obtain ⟨w, hw⟩ := diagonal_of_lowerLeft_zero (p t) h
    have hc : su2Diagonal z * p t = p t * su2Diagonal z := by
      rw [hw, ← map_mul, ← map_mul, mul_comm]
    have hm := congrArg e hc
    have hg' : e (su2Diagonal z) = htSU2 := hV.symm
    have hq' : e Q = quarterZ := e.apply_symm_apply _
    simp only [p, map_mul, map_inv, ht, hg', hq'] at hm
    exact htSU2_conjugate_not_commute hm
  have hL := su2_eq_top_of_path L hLc hD p hp hpL hp0 t hpt
  intro U
  have hmem : e.symm U ∈ L := hL.symm ▸ Subgroup.mem_top _
  change e (e.symm U) ∈ K at hmem
  rwa [e.apply_symm_apply] at hmem

end
end QBDMathlib.Ch10
