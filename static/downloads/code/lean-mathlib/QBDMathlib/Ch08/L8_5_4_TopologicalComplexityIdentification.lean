import QBDMathlib.Ch08.L8_4_4_WeakAlgebraEmergence
import QBDMathlib.Ch08.L8_5_2_ComputationalFrictionRatio

namespace QBDMathlib.Ch08

theorem scalar_hypercharge_commutes (y : ℂ) (A : CMat 2) :
    bracket (y • (1 : CMat 2)) A = 0 := by
  simp [bracket, Matrix.smul_mul, Matrix.mul_smul]

theorem electroweak_control_algebras (y : ℂ) :
    generated 2 = su 2 ∧ ∀ A : CMat 2, bracket (y • (1 : CMat 2)) A = 0 :=
  ⟨weak_algebra_emergence.1, scalar_hypercharge_commutes y⟩

open scoped Matrix

def u (n : Nat) : LieSubalgebra ℝ (CMat n) where
  carrier := {A | A.conjTranspose = -A}
  zero_mem' := by simp
  add_mem' := by
    intro A B hA hB
    change A.conjTranspose = -A at hA
    change B.conjTranspose = -B at hB
    simp [Matrix.conjTranspose_add, hA, hB, add_comm]
  smul_mem' := by
    intro c A hA
    change A.conjTranspose = -A at hA
    simp [Matrix.conjTranspose_smul, hA]
  lie_mem' := by
    intro A B hA hB
    change A.conjTranspose = -A at hA
    change B.conjTranspose = -B at hB
    change (A * B - B * A).conjTranspose = -(A * B - B * A)
    simp [Matrix.conjTranspose_sub, Matrix.conjTranspose_mul, hA, hB]

private def centerDirection (n : Nat) : CMat n := Complex.I • (1 : CMat n)

private theorem center_bracket (c : ℝ) (A : CMat n) :
    bracket A (c • centerDirection n) = 0 := by
  simp [centerDirection, bracket, Matrix.smul_mul, Matrix.mul_smul]

def u1Center (n : Nat) : LieSubalgebra ℝ (CMat n) where
  carrier := {A | ∃ c : ℝ, A = c • centerDirection n}
  zero_mem' := ⟨0, by simp⟩
  add_mem' := by
    rintro A B ⟨c, rfl⟩ ⟨d, rfl⟩
    exact ⟨c + d, add_smul c d _ |>.symm⟩
  smul_mem' := by
    rintro r A ⟨c, rfl⟩
    exact ⟨r * c, (mul_smul r c _).symm⟩
  lie_mem' := by
    rintro A B ⟨c, rfl⟩ ⟨d, rfl⟩
    exact ⟨0, by rw [← bracket_eq_lie, center_bracket, zero_smul]⟩

private theorem center_trace_im (c : ℝ) :
    ((c • centerDirection 2).trace).im = 2 * c := by
  simp [centerDirection, Matrix.trace_fin_two, Matrix.smul_apply, Matrix.one_apply,
    Complex.mul_im]
  <;> ring

theorem u2_center_inf : su 2 ⊓ u1Center 2 = ⊥ := by
  apply le_antisymm _ bot_le
  intro A h
  have hsu : A ∈ su 2 := h.1
  obtain ⟨c, rfl⟩ := h.2
  have ht := congrArg Complex.im (mem_su_iff.mp hsu).2
  rw [center_trace_im, Complex.zero_im] at ht
  have hc : c = 0 := by linarith
  simp [hc]

theorem u2_direct_sum_decomposition {A : CMat 2} (h : A ∈ u 2) :
    (∃! p : CMat 2 × ℝ, p.1 ∈ su 2 ∧
      A = p.1 + p.2 • (Complex.I • (1 : CMat 2)) ∧
      bracket p.1 (p.2 • (Complex.I • (1 : CMat 2))) = 0) ∧
    su 2 ⊓ u1Center 2 = ⊥ := by
  change A.conjTranspose = -A at h
  let c := A.trace.im / 2
  let B := A - c • centerDirection 2
  have traceRe : A.trace.re = 0 := by
    have q := congrArg (fun M : CMat 2 => M.trace.re) h
    simp [Matrix.trace_fin_two, Matrix.conjTranspose_apply] at q
    simp [Matrix.trace_fin_two, Complex.add_re]
    linarith
  have skewCenter : (c • centerDirection 2).conjTranspose = -(c • centerDirection 2) := by
    simp [centerDirection, Matrix.conjTranspose_smul, neg_smul]
  have Bmem : B ∈ su 2 := by
    rw [mem_su_iff]
    constructor
    · simp [B, Matrix.conjTranspose_sub, h, skewCenter, sub_eq_add_neg, add_comm]
    · rw [show B.trace = A.trace - (c • centerDirection 2).trace by exact Matrix.trace_sub _ _]
      apply Complex.ext
      · rw [Complex.sub_re, traceRe]
        simp [centerDirection, Matrix.trace_fin_two, Matrix.smul_apply,
          Matrix.one_apply, Complex.mul_re]
      · rw [Complex.sub_im, center_trace_im, Complex.zero_im]
        dsimp [c]
        ring
  refine ⟨⟨(B, c), ⟨Bmem, (sub_add_cancel _ _).symm, center_bracket _ _⟩, ?_⟩, u2_center_inf⟩
  rintro ⟨D, d⟩ ⟨hD, eq, _⟩
  change A = D + d • centerDirection 2 at eq
  have him := congrArg (fun M : CMat 2 => M.trace.im) eq
  change A.trace.im = (D + d • centerDirection 2).trace.im at him
  rw [Matrix.trace_add, Complex.add_im, (mem_su_iff.mp hD).2, Complex.zero_im,
    zero_add, center_trace_im] at him
  have dc : d = c := by dsimp [c]; linarith
  exact Prod.ext (by dsimp [B]; rw [eq, dc, add_sub_cancel_right]) dc

end QBDMathlib.Ch08

#print axioms QBDMathlib.Ch08.scalar_hypercharge_commutes
#print axioms QBDMathlib.Ch08.electroweak_control_algebras
#print axioms QBDMathlib.Ch08.u2_center_inf
#print axioms QBDMathlib.Ch08.u2_direct_sum_decomposition
