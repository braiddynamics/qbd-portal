module

public import QBDMathlib.Ch15.Defs

@[expose] public section

namespace QBDMathlib.Ch15

open QBDMathlib.Core.Matrix
open QBDMathlib.Core.QuantumGates
open Matrix
open scoped BigOperators MatrixOrder ComplexOrder

def XX : TwoQubit := tensor pauliX pauliX
def ZZ : TwoQubit := tensor pauliZ pauliZ

noncomputable def projX : TwoQubit := (1 / 2 : ℂ) • (1 + XX)
noncomputable def projZ : TwoQubit := (1 / 2 : ℂ) • (1 + ZZ)

theorem XX_sq : XX * XX = 1 := by simp [XX, tensor_mul, pauliX_sq]
theorem ZZ_sq : ZZ * ZZ = 1 := by simp [ZZ, tensor_mul, pauliZ_sq]
theorem XX_star : star XX = XX := by simp [XX, tensor_star, pauliX_star]
theorem ZZ_star : star ZZ = ZZ := by simp [ZZ, tensor_star, pauliZ_star]

private theorem half_projector_mul (G : TwoQubit) (h : G * G = 1) :
    ((1 / 2 : ℂ) • (1 + G)) * ((1 / 2 : ℂ) • (1 + G)) = (1 / 2 : ℂ) • (1 + G) := by
  rw [Matrix.smul_mul, Matrix.mul_smul, smul_smul]
  have e : (1 + G) * (1 + G) = (2 : ℂ) • (1 + G) := by
    simp only [Matrix.add_mul, Matrix.mul_add, one_mul, mul_one, h]
    rw [show (2 : ℂ) = 1 + 1 by norm_num, add_smul, one_smul]
    abel
  rw [e, smul_smul]
  norm_num

theorem projX_mul : projX * projX = projX := half_projector_mul XX XX_sq
theorem projZ_mul : projZ * projZ = projZ := half_projector_mul ZZ ZZ_sq

theorem projX_star : star projX = projX := by
  simp [projX, star_smul, XX_star]
theorem projZ_star : star projZ = projZ := by
  simp [projZ, star_smul, ZZ_star]

theorem phiPlus_XX : XX *ᵥ phiPlus = phiPlus := by
  funext ⟨i, j⟩
  fin_cases i <;> fin_cases j <;>
    norm_num [XX, tensor, Matrix.kroneckerMap_apply, pauliX, phiPlus,
      Matrix.mulVec, dotProduct, Fintype.sum_prod_type, Fin.sum_univ_two]

theorem phiPlus_ZZ : ZZ *ᵥ phiPlus = phiPlus := by
  funext ⟨i, j⟩
  fin_cases i <;> fin_cases j <;>
    norm_num [ZZ, tensor, Matrix.kroneckerMap_apply, pauliZ, phiPlus,
      Matrix.mulVec, dotProduct, Fintype.sum_prod_type, Fin.sum_univ_two]

theorem joint_eigenspace (ψ : PairIndex → ℂ) :
    (XX *ᵥ ψ = ψ ∧ ZZ *ᵥ ψ = ψ) ↔ ∃ c : ℂ, ψ = c • phiPlus := by
  constructor
  · rintro ⟨hx, hz⟩
    have h00 := congrFun hx (0, 0)
    have h01 := congrFun hz (0, 1)
    have h10 := congrFun hz (1, 0)
    norm_num [XX, ZZ, tensor, Matrix.kroneckerMap_apply, pauliX, pauliZ,
      Matrix.mulVec, dotProduct, Fintype.sum_prod_type, Fin.sum_univ_two] at h00 h01 h10
    have h01' : ψ (0, 1) = 0 := by linear_combination -(1 / 2 : ℂ) * h01
    have h10' : ψ (1, 0) = 0 := by linear_combination -(1 / 2 : ℂ) * h10
    have hn := bellScale_ne_zero
    refine ⟨ψ (0, 0) / bellScale, ?_⟩
    funext ⟨i, j⟩
    fin_cases i <;> fin_cases j <;>
      norm_num [phiPlus, h00, h01', h10', Pi.smul_apply, smul_eq_mul, div_mul_cancel₀, hn]
  · rintro ⟨c, rfl⟩
    simp [Matrix.mulVec_smul, phiPlus_XX, phiPlus_ZZ]

theorem projector_product :
    projX * projZ = rhoPhiPlus ∧ projZ * projX = rhoPhiPlus ∧
      (1 / 4 : ℂ) • (1 + XX + ZZ - tensor pauliY pauliY) = rhoPhiPlus := by
  have h : XX * ZZ = -tensor pauliY pauliY := by
    rw [XX, ZZ, tensor_mul, pauliX_mul_Z]
    ext i j
    simp [tensor, Matrix.kroneckerMap_apply, smul_eq_mul]
    linear_combination (pauliY i.1 j.1 * pauliY i.2 j.2) * Complex.I_mul_I
  have h' : ZZ * XX = XX * ZZ := by
    rw [XX, ZZ, tensor_mul, tensor_mul, pauliZ_mul_X]
    ext i j
    simp [tensor, Matrix.kroneckerMap_apply]
  have expand : projX * projZ = (1 / 4 : ℂ) • (1 + XX + ZZ - tensor pauliY pauliY) := by
    unfold projX projZ
    rw [Matrix.smul_mul, Matrix.mul_smul, smul_smul]
    norm_num [Matrix.add_mul, Matrix.mul_add, h, sub_eq_add_neg, add_assoc, add_comm, add_left_comm]
  have comm : projZ * projX = projX * projZ := by
    unfold projX projZ
    rw [Matrix.smul_mul, Matrix.mul_smul, smul_smul,
      Matrix.smul_mul, Matrix.mul_smul, smul_smul]
    simp only [Matrix.add_mul, Matrix.mul_add, one_mul, mul_one, h']
    congr 1
    abel
  have entries : (1 / 4 : ℂ) • (1 + XX + ZZ - tensor pauliY pauliY) = rhoPhiPlus := by
    ext ⟨i, j⟩ ⟨k, l⟩
    fin_cases i <;> fin_cases j <;> fin_cases k <;> fin_cases l <;>
      norm_num [XX, ZZ, tensor, Matrix.kroneckerMap_apply, pauliX, pauliY, pauliZ,
        Matrix.one_apply, rhoPhiPlus, outer, phiPlus, bellScale_star, bellScale_conj, bellScale_mul_self,
        Complex.I_mul_I]
  exact ⟨expand.trans entries, comm.trans (expand.trans entries), entries⟩

private theorem psd_projector_support {n : Type*} [Fintype n] [DecidableEq n]
    (ρ P : Matrix n n ℂ) (hρ : ρ.PosSemidef) (hp : P * P = P) (hs : star P = P)
    (ht : (ρ * P).trace = ρ.trace) : ρ * P = ρ ∧ P * ρ = ρ := by
  let Q := 1 - P
  have hQ : Q * Q = Q := by
    dsimp [Q]
    simp only [sub_mul, mul_sub, hp, one_mul, mul_one, sub_self, sub_zero]
  have hQs : star Q = Q := by simp [Q, hs]
  obtain ⟨R, hR⟩ := CStarAlgebra.nonneg_iff_eq_star_mul_self.mp hρ.nonneg
  have zeroTrace : (star (R * Q) * (R * Q)).trace = 0 := by
    calc
      _ = (Q * (ρ * Q)).trace := by rw [star_mul, hQs, Matrix.mul_assoc, ← Matrix.mul_assoc (star R), ← hR]
      _ = (ρ * Q).trace := by rw [Matrix.trace_mul_comm Q, Matrix.mul_assoc, hQ]
      _ = 0 := by simp [Q, mul_sub, Matrix.trace_sub, ht]
  have zeroRQ : R * Q = 0 :=
    Matrix.trace_conjTranspose_mul_self_eq_zero_iff.mp zeroTrace
  have zr : ρ * Q = 0 := by rw [hR, Matrix.mul_assoc, zeroRQ, mul_zero]
  have zp : ρ * P = ρ := by
    exact (sub_eq_zero.mp (show ρ - ρ * P = 0 by simpa [Q, mul_sub] using zr)).symm
  refine ⟨zp, ?_⟩
  have hρs : star ρ = ρ := hρ.isHermitian.eq
  simpa only [star_mul, hs, hρs] using congrArg star zp

private theorem rank_one_sandwich {n : Type*} [Fintype n] (ψ : n → ℂ) (M : Matrix n n ℂ) :
    outer ψ * M * outer ψ = expectation ψ M • outer ψ := by
  ext i j
  simp only [outer, expectation, Matrix.mul_apply, Matrix.mulVec, dotProduct,
    Matrix.smul_apply, smul_eq_mul, Pi.star_apply]
  simp_rw [Finset.sum_mul, Finset.mul_sum, Finset.sum_mul]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => by ring

theorem rhoPhiPlus_trace : rhoPhiPlus.trace = 1 := by
  norm_num [rhoPhiPlus, Matrix.trace, outer, phiPlus, Fintype.sum_prod_type, Fin.sum_univ_two,
    bellScale_star, bellScale_conj, bellScale_mul_self]

theorem bell_stabilizer_certification (ρ : TwoQubit) (hρ : ρ.PosSemidef)
    (ht : ρ.trace = 1) (hx : (ρ * XX).trace = 1) (hz : (ρ * ZZ).trace = 1) :
    ρ = rhoPhiPlus := by
  have tx : (ρ * projX).trace = ρ.trace := by
    norm_num [projX, Matrix.mul_smul, Matrix.mul_add, Matrix.trace_smul, Matrix.trace_add, ht, hx]
  have tz : (ρ * projZ).trace = ρ.trace := by
    norm_num [projZ, Matrix.mul_smul, Matrix.mul_add, Matrix.trace_smul, Matrix.trace_add, ht, hz]
  have sx := psd_projector_support ρ projX hρ projX_mul projX_star tx
  have sz := psd_projector_support ρ projZ hρ projZ_mul projZ_star tz
  have sandwich : rhoPhiPlus * ρ * rhoPhiPlus = ρ := by
    rw [← projector_product.1, Matrix.mul_assoc projX projZ, sz.2, sx.2,
      ← Matrix.mul_assoc, sx.1, sz.1]
  have scale : expectation phiPlus ρ • rhoPhiPlus = ρ :=
    (rank_one_sandwich phiPlus ρ).symm.trans sandwich
  have tr := congrArg Matrix.trace scale
  simp [Matrix.trace_smul, rhoPhiPlus_trace, ht] at tr
  simpa [tr] using scale.symm

theorem bell_partial_traceB : partialTraceB rhoPhiPlus = (1 / 2 : ℂ) • 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [partialTraceB, rhoPhiPlus, outer, phiPlus, Fin.sum_univ_two,
      Matrix.one_apply, bellScale_star, bellScale_conj, bellScale_mul_self]

theorem bell_partial_traceA : partialTraceA rhoPhiPlus = (1 / 2 : ℂ) • 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [partialTraceA, rhoPhiPlus, outer, phiPlus, Fin.sum_univ_two,
      Matrix.one_apply, bellScale_star, bellScale_conj, bellScale_mul_self]

theorem bell_not_product_pure (u v : Qubit → ℂ) :
    rhoPhiPlus ≠ outer (fun i : PairIndex => u i.1 * v i.2) := by
  intro h
  have e := congrArg (fun M => (partialTraceB M).det) h
  rw [bell_partial_traceB] at e
  have zeroDet : (partialTraceB (outer (fun i : PairIndex => u i.1 * v i.2))).det = 0 := by
    simp only [Matrix.det_fin_two, partialTraceB, outer, Fin.sum_univ_two, star_mul]
    ring
  rw [zeroDet, Matrix.det_fin_two] at e
  norm_num [Matrix.one_apply] at e

end QBDMathlib.Ch15
