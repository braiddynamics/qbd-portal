module
public import QBDMathlib.Ch17.DecodedErrorDefs

@[expose] public section
noncomputable section
namespace QBDMathlib.Ch17.Decoded
open Matrix
open scoped ComplexOrder MatrixOrder

variable {H K L : Type} [Fintype H] [Fintype K] [Fintype L]
  [DecidableEq H] [DecidableEq K] [DecidableEq L]

open Unitary

lemma tr_aut (U : unitary (Op H)) (X : Op H) :
    tr (conjStarAlgAut ℂ _ U X) = tr X := by
  rw [tr, conjStarAlgAut_apply, trace_mul_cycle, coe_star_mul_self, one_mul]; rfl

lemma spectral_norm {X : Op H} (h : X.IsHermitian) (e : ℝ)
    (he : 0 ≤ e) (le : e ≤ 1) (ht : tr X = e) (hs : tr (X*X) = 2*e-e^2)
    (hc : X*X*X = (e:ℂ) • (X*X) + ((e*(1-e):ℝ):ℂ) • X) :
    tn X = gentle e := by
  let U := star h.eigenvectorUnitary
  let φ := conjStarAlgAut ℂ _ U
  have diagX : φ X = diagonal (fun i => (h.eigenvalues i : ℂ)) :=
    h.conjStarAlgAut_star_eigenvectorUnitary
  have ht' : ∑ i, h.eigenvalues i = e := by
    rw [← tr_aut U] at ht
    change tr (φ X) = e at ht
    simpa [tr, diagX, trace_diagonal, Complex.re_sum] using ht
  have hs' : ∑ i, (h.eigenvalues i)^2 = 2*e-e^2 := by
    rw [← tr_aut U] at hs
    change tr (φ (X*X)) = _ at hs
    rw [map_mul, diagX, diagonal_mul_diagonal, tr, trace_diagonal, Complex.re_sum] at hs
    simpa [pow_two] using hs
  have eq (i : H) : h.eigenvalues i = 0 ∨
      (h.eigenvalues i)^2 - e*h.eigenvalues i - e*(1-e) = 0 := by
    have t := congrArg φ hc
    rw [map_add, map_smul, map_smul, map_mul, map_mul, diagX,
      diagonal_mul_diagonal, diagonal_mul_diagonal] at t
    have k := congrArg (fun M : Op H => (M i i).re) t
    simp at k
    apply mul_eq_zero.mp
    nlinarith
  rw [tn, dite_eq_left h]
  by_cases hz : e = 0
  · clear ht
    subst e
    have z (i : H) : h.eigenvalues i = 0 := by
      rcases eq i with a|a
      · exact a
      · nlinarith
    simp [z, gentle]
  have pos : 0 < 4*e-3*e^2 := by nlinarith [lt_of_le_of_ne he (Ne.symm hz), mul_le_mul_of_nonneg_left le he]
  have sq : gentle e ^ 2 = 4*e-3*e^2 := Real.sq_sqrt pos.le
  have gp : 0 < gentle e := Real.sqrt_pos.2 pos
  have term (i : H) : gentle e * |h.eigenvalues i| =
      2*(h.eigenvalues i)^2 - e*h.eigenvalues i := by
    rcases eq i with z|z
    · simp [z]
    have b : 2*(h.eigenvalues i)^2 - e*h.eigenvalues i =
        (h.eigenvalues i)^2 + e*(1-e) := by linarith
    have c : (gentle e * |h.eigenvalues i|)^2 =
        (2*(h.eigenvalues i)^2 - e*h.eigenvalues i)^2 := by
      rw [mul_pow, sq, sq_abs]
      linear_combination -4*(h.eigenvalues i)^2 * z
    nlinarith [mul_nonneg he (sub_nonneg.mpr le),
      mul_nonneg gp.le (abs_nonneg (h.eigenvalues i))]
  apply mul_left_cancel₀ gp.ne'
  rw [Finset.mul_sum]
  simp_rw [term]
  rw [Finset.sum_sub_distrib, ← Finset.mul_sum, ← Finset.mul_sum, ht', hs']
  nlinarith

omit [DecidableEq H] in
lemma pure_algebra {X : Op H}
    (pure : ∃ v, X = vecMulVec v (star v)) :
    ∀ B : Op H, X * B * X = (B * X).trace • X := by
  obtain ⟨v,rfl⟩ := pure
  intro B
  rw [Matrix.mul_assoc, mul_vecMulVec, vecMulVec_mul_vecMulVec,
      vecMulVec_smul, trace_vecMulVec, dotProduct_comm]

set_option maxHeartbeats 1000000 in
theorem pureProjection {X P : Op H} (p : Projection P) (x : State X)
    (pure : ∃ v, X = vecMulVec v (star v)) :
    tn (X - cut P X) = gentle (leak P X) := by
  let T := cut P X
  let r := T.trace
  let e := leak P X
  have realr : r = (tr T : ℂ) := by
    have hi := (Complex.nonneg_iff.mp (cut_pos p x.1).trace_nonneg).2
    exact Complex.ext rfl (by exact hi.symm)
  have er : (e:ℂ) = 1-r := by
    rw [realr]; simp [e, leak, T]
  have s := pure_algebra pure
  have xx : X*X = X := by simpa [x.2] using s 1
  have xp : X*P*X = r • X := by rw [s, ← cut_trace p]
  have xt : X*T = r • (X*P) := by
    change X*(P*X*P) = _
    rw [← Matrix.mul_assoc, ← Matrix.mul_assoc, xp, smul_mul]
  have tx : T*X = r • (P*X) := by
    change P*X*P*X = _
    rw [Matrix.mul_assoc P X, Matrix.mul_assoc P, xp, Matrix.mul_smul]
  have tt : T*T = r • T := by
    change T*(P*X*P) = _
    have tp : T*P = T := by unfold T cut; rw [Matrix.mul_assoc _ P, p.idem]
    rw [← Matrix.mul_assoc, ← Matrix.mul_assoc, tp, tx, smul_mul]; rfl
  have xtx : X*T*X = r^2 • X := by rw [xt, smul_mul, xp, smul_smul, sq]
  have txt : T*X*T = r^2 • T := by
    rw [tx, smul_mul, Matrix.mul_assoc, xt, Matrix.mul_smul, ← Matrix.mul_assoc, smul_smul, sq]; rfl
  have trxt : (X*T).trace = r^2 := by
    rw [xt, trace_smul, trace_mul_comm, ← cut_trace p, smul_eq_mul, sq]
  apply spectral_norm (x.1.isHermitian.sub (cut_pos p x.1).isHermitian)
    _ (leakage p x).1 (leakage p x).2
  · simp [tr, leak, x.2]
  · change tr ((X-T)*(X-T)) = 2*e-e^2
    rw [tr, Matrix.sub_mul, Matrix.mul_sub, Matrix.mul_sub, xx, tt,
      trace_sub, trace_sub, trace_sub, trace_smul, trxt, trace_mul_comm T, trxt,
      x.2, smul_eq_mul]
    change ((1 - r^2 - (r^2 - r*r) : ℂ)).re = _
    rw [realr]
    simp [e, leak, T, tr, pow_two]
    ring
  · change (X-T)*(X-T)*(X-T) = (e:ℂ) • ((X-T)*(X-T)) + ((e*(1-e):ℝ):ℂ) • (X-T)
    simp only [Matrix.sub_mul, Matrix.mul_sub, xx, tt, xtx, txt, smul_mul,
      Matrix.mul_assoc X T T, Matrix.mul_assoc T X X, Matrix.mul_smul,
      Complex.ofReal_mul, Complex.ofReal_sub, Complex.ofReal_one, er]
    ext i j
    simp only [Matrix.add_apply, Matrix.sub_apply, Matrix.smul_apply, smul_eq_mul]
    ring

end QBDMathlib.Ch17.Decoded

