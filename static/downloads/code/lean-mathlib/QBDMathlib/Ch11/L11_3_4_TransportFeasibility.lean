module

public import QBDMathlib.Ch11.L11_3_3_MeasureDilution

@[expose] public section

open QBD.Ch11
open scoped BigOperators

namespace QBDMathlib.Ch11

variable {V : Type} [Fintype V]

/-- Couple a common diagonal subdistribution and the product of the residual laws. -/
noncomputable def residualCoupling (μ ν : Distribution V) (common : V → ℝ)
    (hc : ∀ x, 0 ≤ common x) (hμ : ∀ x, common x ≤ μ.mass x)
    (hν : ∀ x, common x ≤ ν.mass x) : Coupling μ ν := by
  classical
  let M := 1 - ∑ x, common x
  let r := fun x => μ.mass x - common x
  let s := fun x => ν.mass x - common x
  have hr x : 0 ≤ r x := sub_nonneg.mpr (hμ x)
  have hs x : 0 ≤ s x := sub_nonneg.mpr (hν x)
  have hrt : ∑ x, r x = M := by simp [r, M, Finset.sum_sub_distrib, μ.total]
  have hst : ∑ x, s x = M := by simp [s, M, Finset.sum_sub_distrib, ν.total]
  have hm : 0 ≤ M := hrt ▸ Finset.sum_nonneg fun x _ => hr x
  have hzero (t : V → ℝ) (ht : ∀ x, 0 ≤ t x) (hts : ∑ x, t x = M)
      (h : M = 0) (x : V) : t x = 0 := by
    apply le_antisymm _ (ht x)
    rw [← h, ← hts]
    exact Finset.single_le_sum (fun y _ => ht y) (Finset.mem_univ x)
  refine ⟨fun x y => (if x = y then common x else 0) + r x * s y / M, ?_, ?_, ?_⟩
  · intro x y
    exact add_nonneg (by split <;> simp [hc]) (div_nonneg (mul_nonneg (hr x) (hs y)) hm)
  · intro x
    simp only [Finset.sum_add_distrib, Fintype.sum_ite_eq, div_eq_mul_inv,
      ← Finset.sum_mul, ← Finset.mul_sum, hst]
    rw [← div_eq_mul_inv]
    by_cases h : M = 0
    · have hz := hzero r hr hrt h x
      have he : μ.mass x = common x := sub_eq_zero.mp hz
      simp [h, he]
    · rw [mul_div_cancel_right₀ _ h]
      dsimp [r]
      ring
  · intro y
    simp only [Finset.sum_add_distrib, Fintype.sum_ite_eq', div_eq_mul_inv,
      ← Finset.sum_mul, hrt]
    rw [← div_eq_mul_inv]
    by_cases h : M = 0
    · have hz := hzero s hs hst h y
      have he : ν.mass y = common y := sub_eq_zero.mp hz
      simp [h, he]
    · rw [mul_comm M, mul_div_cancel_right₀ _ h]
      dsimp [s]
      ring

open Classical in
noncomputable def stationaryAt (μ ν : Distribution V) (w : V) : Coupling μ ν :=
  residualCoupling μ ν (fun x => if x = w then min (μ.mass w) (ν.mass w) else 0)
    (fun x => by split <;> simp [μ.nonneg, ν.nonneg])
    (fun x => by split <;> simp_all [μ.nonneg])
    (fun x => by split <;> simp_all [ν.nonneg])

theorem stationaryAt_mass (μ ν : Distribution V) (w : V) :
    (stationaryAt μ ν w).mass w w = min (μ.mass w) (ν.mass w) := by
  classical
  simp only [stationaryAt, residualCoupling, ite_true]
  rcases le_total (μ.mass w) (ν.mass w) with h | h
  · simp [min_eq_left h]
  · simp [min_eq_right h]

theorem nucleation_stationary_mass (G : CausalGraph V) {u v : V} (he : G.edge u v) :
    let H := nucleate G he
    let π := stationaryAt (causalDistribution H (some u)) (causalDistribution H (some v)) none
    π.mass none none =
      min (addedMass (neighbors (enumeration V) (G.past u)).length)
          (addedMass (neighbors (enumeration V) (G.future v)).length) ∧
      graphCost H none none * π.mass none none = 0 := by
  dsimp only
  obtain ⟨hu, hv⟩ := nucleated_fresh_masses G he
  rw [stationaryAt_mass, hu, hv]
  have hz := ((nucleate G he).distance_zero_iff none none).2 rfl
  simp [graphCost, hz]

noncomputable def cancelCommon (μ ν : Distribution V) : Coupling μ ν :=
  residualCoupling μ ν (fun x => min (μ.mass x) (ν.mass x))
    (fun x => le_min (μ.nonneg x) (ν.nonneg x))
    (fun _ => min_le_left _ _) (fun _ => min_le_right _ _)

/-- An explicit primal plan is optimal if the dual potential is tight on
all surplus-to-deficit shipments. -/
theorem W1_eq_of_residual_potential (μ ν : Distribution V) (d : V → V → ℝ) (f : V → ℝ)
    (hzero : ∀ x, d x x = 0) (hf : ∀ x y, f x - f y ≤ d x y)
    (ht : ∀ x y, ν.mass x < μ.mass x → μ.mass y < ν.mass y → d x y = f x - f y) :
    W1 d μ ν = ∑ x, f x * (μ.mass x - ν.mass x) := by
  classical
  refine W1_eq_of_certificate hf (cancelCommon μ ν) ?_
  intro x y h
  by_cases he : x = y
  · subst y
    simp [hzero]
  · simp only [cancelCommon, residualCoupling, ite_eq_right he, zero_add] at h
    have hx : ν.mass x < μ.mass x := by
      by_contra! hle
      simp [min_eq_left hle] at h
    have hy : μ.mass y < ν.mass y := by
      by_contra! hle
      simp [min_eq_right hle] at h
    exact ht x y hx hy

end QBDMathlib.Ch11
