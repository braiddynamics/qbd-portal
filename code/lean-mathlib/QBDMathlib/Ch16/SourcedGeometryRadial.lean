module

public import QBDMathlib.Ch16.SourcedGeometryDivergence

@[expose] public section

namespace QBDMathlib.Ch16.Sourced.Geometry
open Filter MeasureTheory Matrix
open scoped Topology
noncomputable section

variable {d : ℕ} (q : Chart d)

theorem tangent_derivative (f : Field d) (z : ℝ) (h : ∀ x, f x z = 0)
    (i : Fin d) (x : Point d) : diff (some i) f x z = 0 := by
  simp [diff, line, h]

theorem mixed_correction (U : Tensor d) (i : Fin d) (x : Point d) {z : ℝ} (hz : 0 < z) :
    (∑ a, ∑ e, gamma q x z e a (some i) * U a e x z) =
      -1 / z * U none (some i) x z + sgn q i / z * U (some i) none x z := by
  simp [Fintype.sum_option, christoffel q x hz, coefficients, ite_mul]

theorem mixed_cancel (M : Components d) (i : Fin d) (x : Point d) {z : ℝ} (hz : 0 < z) :
    (∑ a, ∑ e, gamma q x z e a (some i) * up q M a e x z) = 0 := by
  rw [mixed_correction q _ i x hz]
  simp only [up, sgn]
  split <;> ring

theorem normal_correction (U : Tensor d) (x : Point d) {z : ℝ} (hz : 0 < z) :
    (∑ a, ∑ e, gamma q x z e a none * U a e x z) =
      -1 / z * U none none x z + ∑ i, -1 / z * U (some i) (some i) x z := by
  simp [Fintype.sum_option, christoffel q x hz, coefficients, ite_mul]

theorem contracted_eq (U : Tensor d) (x : Point d) {z : ℝ} (hz : 0 < z) (b : Idx d) :
    contracted q U x z b =
    deriv (U none b x) z + (∑ i, diff (some i) (U (some i) b) x z) -
      ((d : ℝ) + 1) / z * U none b x z -
      ∑ a, ∑ e, gamma q x z e a b * U a e x z := by
  unfold contracted
  simp_rw [connection_trace q x hz]
  rw [Fintype.sum_option (fun a => diff a (U a b) x z)]
  simp only [ite_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ, ite_true, neg_div,
    neg_mul, sub_eq_add_neg]
  rfl

variable {C : Type*} {P : Data d (Point d) C}

theorem component_zero (hd : divergence q (E P) = 0)
    (x : Point d) {z : ℝ} (hz : 0 < z) (b : Idx d) :
    contracted q (up q (E P)) x z b = 0 := by
  have e := congrFun (congrFun hd (x,⟨z,hz⟩)) ((finSuccEquiv d).symm b)
  simpa only [divergence, Equiv.apply_symm_apply, Pi.zero_apply] using e

theorem mixed_reduce (hd : divergence q (E P) = 0) (ht : Tangential P)
    (i : Fin d) (x : Point d) (z : ℝ) (hz : 0 < z) :
    deriv ((E P).2.1 i x) z - ((d : ℝ) + 1) / z * (E P).2.1 i x z = 0 := by
  have e := component_zero q hd x hz (some i)
  have h (j : Fin d) : diff (some j) (up q (E P) (some j) (some i)) x z = 0 := by
    apply tangent_derivative
    intro y
    simp [up, hz, ht (y,⟨z,hz⟩)]
  rw [contracted_eq q _ x hz, mixed_cancel q _ i x hz] at e
  simp only [h, Finset.sum_const_zero, add_zero, sub_zero] at e
  exact e

theorem normal_reduce (hd : divergence q (E P) = 0) (ht : Tangential P) (hm : Mixed P)
    (x : Point d) (z : ℝ) (hz : 0 < z) :
    deriv ((E P).2.2 x) z - (d : ℝ) / z * (E P).2.2 x z = 0 := by
  have e := component_zero q hd x hz none
  have h (i : Fin d) : diff (some i) (up q (E P) (some i) none) x z = 0 := by
    apply tangent_derivative
    intro y
    simp [up, hm i y z hz]
  rw [contracted_eq q _ x hz, normal_correction q _ x hz] at e
  simp only [h, Finset.sum_const_zero, add_zero] at e
  simp only [up, Finset.sum_const_zero, add_zero, dite_eq_left hz, ht (x,⟨z,hz⟩),
    Matrix.zero_apply, mul_zero] at e
  rw [← e] -- replace the right hand side by the expanded divergence
  ring

structure Falloff (P : Data d (Point d) C) : Prop where
  mixed : ∀ i x, Tendsto (fun z : ℝ => z ^ (-(d + 1 : ℝ)) * (E P).2.1 i x z)
    (𝓝[>] 0) (𝓝 0)
  normal : ∀ x, Tendsto (fun z : ℝ => z ^ (-(d : ℝ)) * (E P).2.2 x z)
    (𝓝[>] 0) (𝓝 0)

theorem mixed_data (hr : Regular (up q (E P))) (hf : Falloff P) :
    MixedData P (divergence q) where
  reduce := mixed_reduce q
  diff i x z hz := hr none (some i) x z hz
  limit := hf.mixed

theorem normal_data (hr : Regular (up q (E P))) (hf : Falloff P) :
    NormalData P (divergence q) where
  reduce := normal_reduce q
  diff x z hz := hr none none x z hz
  limit := hf.normal

end
end QBDMathlib.Ch16.Sourced.Geometry
