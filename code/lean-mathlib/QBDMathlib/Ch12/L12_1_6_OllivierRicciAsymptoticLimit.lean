module

public import QBDMathlib.Ch12.L12_2_3_DirectionalMeasures
public import QBDMathlib.Ch11.Defs
public import Mathlib.Analysis.Asymptotics.Defs

@[expose] public section

open MeasureTheory
open scoped Topology

namespace QBDMathlib.Ch12

theorem transport_cost_le_add {V : Type} [Fintype V]
    {μ ν : Ch11.Distribution V} (p : Ch11.Coupling μ ν) (d d' : V → V → ℝ)
    (ε : ℝ) (h : ∀ i j, d i j ≤ d' i j + ε) :
    Ch11.transportCost d p ≤ Ch11.transportCost d' p + ε := by
  calc
    _ ≤ ∑ i, ∑ j, (d' i j + ε) * p.mass i j :=
      Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ =>
        mul_le_mul_of_nonneg_right (h i j) (p.nonneg i j)
    _ = _ := by
      simp only [Ch11.transportCost, add_mul, Finset.sum_add_distrib, ← Finset.mul_sum,
        p.left, μ.total, mul_one]

private theorem W1_cost_le_add {V : Type} [Fintype V]
    (μ ν : Ch11.Distribution V) (d d' : V → V → ℝ) (ε : ℝ)
    (hd : ∀ i j, 0 ≤ d i j) (h : ∀ i j, d i j ≤ d' i j + ε) :
    Ch11.W1 d μ ν ≤ Ch11.W1 d' μ ν + ε := by
  have : Nonempty (Ch11.Coupling μ ν) := ⟨Ch11.Coupling.independent μ ν⟩
  apply sub_le_iff_le_add.mp
  apply le_ciInf
  intro p
  exact sub_le_iff_le_add.mpr ((Ch11.W1_le_cost hd p).trans (transport_cost_le_add p d d' ε h))

theorem W1_ground_error {V : Type} [Fintype V] (μ ν : Ch11.Distribution V)
    (d d' : V → V → ℝ) (ε : ℝ) (hd : ∀ i j, 0 ≤ d i j) (hd' : ∀ i j, 0 ≤ d' i j)
    (h : ∀ i j, |d i j - d' i j| ≤ ε) :
    |Ch11.W1 d μ ν - Ch11.W1 d' μ ν| ≤ ε := by
  rw [abs_le]
  constructor
  · have hh := W1_cost_le_add μ ν d' d ε hd' fun i j => by
      have := (abs_le.mp (h i j)).1
      linarith
    linarith
  · have hh := W1_cost_le_add μ ν d d' ε hd fun i j => by
      have := (abs_le.mp (h i j)).2
      linarith
    linarith


/-- Glue two finite transport plans across their shared marginal. -/
theorem W1_triangle {V : Type} [Fintype V] (μ ν ρ : Ch11.Distribution V)
    (d : V → V → ℝ) (hd : ∀ x y, 0 ≤ d x y)
    (ht : ∀ x y z, d x z ≤ d x y + d y z) :
    Ch11.W1 d μ ρ ≤ Ch11.W1 d μ ν + Ch11.W1 d ν ρ := by
  have : Nonempty (Ch11.Coupling μ ν) := ⟨Ch11.Coupling.independent μ ν⟩
  have : Nonempty (Ch11.Coupling ν ρ) := ⟨Ch11.Coupling.independent ν ρ⟩
  have hc (p : Ch11.Coupling μ ν) (q : Ch11.Coupling ν ρ) :
      Ch11.W1 d μ ρ ≤ Ch11.transportCost d p + Ch11.transportCost d q := by
    let m := fun x y z => p.mass x y * q.mass y z / ν.mass y
    have hm (x y z : V) : 0 ≤ m x y z :=
      div_nonneg (mul_nonneg (p.nonneg x y) (q.nonneg y z)) (ν.nonneg y)
    have hl (x y : V) : ∑ z, m x y z = p.mass x y := by
      simp only [m, ← Finset.sum_div, ← Finset.mul_sum, q.left]
      by_cases h : ν.mass y = 0
      · have hp : p.mass x y ≤ ν.mass y := by
          rw [← p.right]
          exact Finset.single_le_sum (fun x _ => p.nonneg x y) (Finset.mem_univ x)
        simp [h, le_antisymm (h ▸ hp) (p.nonneg x y)]
      · exact mul_div_cancel_right₀ _ h
    have hr (y z : V) : ∑ x, m x y z = q.mass y z := by
      simp only [m, ← Finset.sum_div, ← Finset.sum_mul, p.right]
      by_cases h : ν.mass y = 0
      · have hq : q.mass y z ≤ ν.mass y := by
          rw [← q.left]
          exact Finset.single_le_sum (fun z _ => q.nonneg y z) (Finset.mem_univ z)
        simp [h, le_antisymm (h ▸ hq) (q.nonneg y z)]
      · rw [mul_comm, mul_div_cancel_right₀ _ h]
    let pq : Ch11.Coupling μ ρ :=
      { mass := fun x z => ∑ y, m x y z
        nonneg := fun x z => Finset.sum_nonneg fun y _ => hm x y z
        left := fun x => by
          rw [Finset.sum_comm]
          simp only [hl, p.left]
        right := fun z => by
          rw [Finset.sum_comm]
          simp only [hr, q.right] }
    apply (Ch11.W1_le_cost hd pq).trans
    calc
      _ = ∑ x, ∑ y, ∑ z, d x z * m x y z := by
        simp only [Ch11.transportCost, pq, Finset.mul_sum]
        exact Finset.sum_congr rfl fun x _ => Finset.sum_comm
      _ ≤ ∑ x, ∑ y, ∑ z, (d x y + d y z) * m x y z :=
        Finset.sum_le_sum fun x _ => Finset.sum_le_sum fun y _ =>
          Finset.sum_le_sum fun z _ => mul_le_mul_of_nonneg_right (ht x y z) (hm x y z)
      _ = _ := by
        simp only [add_mul, Finset.sum_add_distrib, ← Finset.mul_sum,
          hl, Ch11.transportCost]
        congr 1
        rw [Finset.sum_comm]
        apply Finset.sum_congr rfl
        intro y _
        rw [Finset.sum_comm]
        simp only [← Finset.mul_sum, hr]
  have hq (p : Ch11.Coupling μ ν) :
      Ch11.W1 d μ ρ ≤ Ch11.transportCost d p + Ch11.W1 d ν ρ := by
    rw [add_comm]
    apply sub_le_iff_le_add.mp
    exact le_ciInf fun q => sub_le_iff_le_add.mpr (by simpa [add_comm] using hc p q)
  apply sub_le_iff_le_add.mp
  exact le_ciInf fun p => sub_le_iff_le_add.mpr (hq p)

theorem W1_symmetric {V : Type} [Fintype V] (μ ν : Ch11.Distribution V)
    (d : V → V → ℝ) (hd : ∀ x y, 0 ≤ d x y) (hs : ∀ x y, d x y = d y x) :
    Ch11.W1 d μ ν = Ch11.W1 d ν μ := by
  have oneSide (a b : Ch11.Distribution V) : Ch11.W1 d a b ≤ Ch11.W1 d b a := by
    have : Nonempty (Ch11.Coupling b a) := ⟨Ch11.Coupling.independent b a⟩
    apply le_ciInf
    intro p
    let q : Ch11.Coupling a b :=
      ⟨fun x y => p.mass y x, fun x y => p.nonneg y x, p.right, p.left⟩
    refine (Ch11.W1_le_cost hd q).trans_eq ?_
    unfold Ch11.transportCost
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun y _ => by
      change d y x * p.mass x y = d x y * p.mass x y
      rw [hs y x]
  exact le_antisymm (oneSide μ ν) (oneSide ν μ)

theorem W1_marginal_error {V : Type} [Fintype V] (μ ν μ' ν' : Ch11.Distribution V)
    (d : V → V → ℝ) (hd : ∀ x y, 0 ≤ d x y) (hs : ∀ x y, d x y = d y x)
    (ht : ∀ x y z, d x z ≤ d x y + d y z) :
    |Ch11.W1 d μ ν - Ch11.W1 d μ' ν'| ≤ Ch11.W1 d μ μ' + Ch11.W1 d ν ν' := by
  have oneSide (a b a' b' : Ch11.Distribution V) :
      Ch11.W1 d a b ≤ Ch11.W1 d a a' + Ch11.W1 d a' b' + Ch11.W1 d b b' := by
    have h₁ := W1_triangle a a' b d hd ht
    have h₂ := W1_triangle a' b' b d hd ht
    rw [W1_symmetric b' b d hd hs] at h₂
    linarith
  have h₁ := oneSide μ ν μ' ν'
  have h₂ := oneSide μ' ν' μ ν
  rw [W1_symmetric μ' μ d hd hs, W1_symmetric ν' ν d hd hs] at h₂
  rw [abs_le]
  constructor <;> linarith


theorem W1_comparison_error {V : Type} [Fintype V] (μ ν μ' ν' : Ch11.Distribution V)
    (d d' : V → V → ℝ) (ε : ℝ) (hd : ∀ x y, 0 ≤ d x y) (hd' : ∀ x y, 0 ≤ d' x y)
    (hs : ∀ x y, d' x y = d' y x) (ht : ∀ x y z, d' x z ≤ d' x y + d' y z)
    (hcost : ∀ x y, |d x y - d' x y| ≤ ε) :
    |Ch11.W1 d μ ν - Ch11.W1 d' μ' ν'| ≤ ε + (Ch11.W1 d' μ μ' + Ch11.W1 d' ν ν') := by
  rw [show Ch11.W1 d μ ν - Ch11.W1 d' μ' ν' =
    (Ch11.W1 d μ ν - Ch11.W1 d' μ ν) + (Ch11.W1 d' μ ν - Ch11.W1 d' μ' ν') by ring]
  exact (abs_add_le _ _).trans (add_le_add (W1_ground_error μ ν d d' ε hd hd' hcost)
    (W1_marginal_error μ ν μ' ν' d' hd' hs ht))

/-- Transfer the ball-law curvature expansion across fourth-order transport and center errors. -/
theorem ollivierRicci_error (d : ℕ) (ric h a B C δ δh W Wh : ℝ)
    (hh : 0 < h) (ha : 0 < a) (hδ : a * h ≤ δ) (hδh : a * h ≤ δh)
    (hW : |W| ≤ B * h) (htransport : |Wh - W| ≤ C * h ^ 4)
    (hcenter : |δh - δ| ≤ C * h ^ 4)
    (hball : |(1 - W / δ) - h ^ 2 / (2 * (d + 2)) * ric| ≤ B * h ^ 3) :
    |(1 - Wh / δh) - h ^ 2 / (2 * (d + 2)) * ric| ≤
      (B + C / a + B * C / a ^ 2) * h ^ 3 := by
  have hp : 0 < δ := (mul_pos ha hh).trans_le hδ
  have hph : 0 < δh := (mul_pos ha hh).trans_le hδh
  have hB : 0 ≤ B := nonneg_of_mul_nonneg_left ((abs_nonneg W).trans hW) hh
  have hC : 0 ≤ C := nonneg_of_mul_nonneg_left ((abs_nonneg (Wh - W)).trans htransport)
    (pow_pos hh 4)
  have hsplit :
      (1 - Wh / δh) - h ^ 2 / (2 * (d + 2)) * ric =
        ((1 - W / δ) - h ^ 2 / (2 * (d + 2)) * ric) +
        ((W - Wh) / δh + W * (δh - δ) / (δ * δh)) := by
    field_simp [hp.ne', hph.ne']
    ring
  have hbound₁ : |(W - Wh) / δh| ≤ (C / a) * h ^ 3 := by
    rw [abs_div, abs_of_pos hph, abs_sub_comm, div_le_iff₀ hph]
    refine htransport.trans ?_
    calc
      _ = (C / a * h ^ 3) * (a * h) := by field_simp
      _ ≤ _ := mul_le_mul_of_nonneg_left hδh (by positivity)
  have hbound₂ : |W * (δh - δ) / (δ * δh)| ≤ (B * C / a ^ 2) * h ^ 3 := by
    rw [abs_div, abs_mul, abs_of_pos (mul_pos hp hph), div_le_iff₀ (mul_pos hp hph)]
    calc
      _ ≤ (B * h) * (C * h ^ 4) := mul_le_mul hW hcenter (abs_nonneg _) (by positivity)
      _ = (B * C / a ^ 2 * h ^ 3) * ((a * h) * (a * h)) := by field_simp
      _ ≤ _ := mul_le_mul_of_nonneg_left
        (mul_le_mul hδ hδh (by positivity) hp.le) (by positivity)
  rw [hsplit]
  calc
    _ ≤ _ := abs_add_le _ _
    _ ≤ B * h ^ 3 + (C / a * h ^ 3 + B * C / a ^ 2 * h ^ 3) :=
      add_le_add hball ((abs_add_le _ _).trans (add_le_add hbound₁ hbound₂))
    _ = _ := by ring


theorem ollivierRicci_asymptotic {ι : Type*} {l : Filter ι}
    (d : ℕ) (ric a B C : ℝ) (h δ δh W Wh : ι → ℝ) (ha : 0 < a)
    (hzero : Filter.Tendsto h l (𝓝 0))
    (hpositive : ∀ᶠ i in l, 0 < h i)
    (hδ : ∀ᶠ i in l, 2 * a * h i ≤ δ i)
    (hW : ∀ᶠ i in l, |W i| ≤ B * h i)
    (htransport : ∀ᶠ i in l, |Wh i - W i| ≤ C * h i ^ 4)
    (hcenter : ∀ᶠ i in l, |δh i - δ i| ≤ C * h i ^ 4)
    (hball : ∀ᶠ i in l, |(1 - W i / δ i) - h i ^ 2 / (2 * (d + 2)) * ric| ≤ B * h i ^ 3) :
    Asymptotics.IsBigO l (fun i => (1 - Wh i / δh i) - h i ^ 2 / (2 * (d + 2)) * ric)
      (fun i => h i ^ 3) := by
  have hsmall : ∀ᶠ i in l, C * h i ^ 3 < a := by
    have ht : Filter.Tendsto (fun i => C * h i ^ 3) l (𝓝 0) := by
      simpa using (hzero.pow 3).const_mul C
    exact ht.eventually_lt_const ha
  apply Asymptotics.IsBigO.of_bound (B + C / a + B * C / a ^ 2)
  filter_upwards [hpositive, hδ, hW, htransport, hcenter, hball, hsmall] with
    i hp hdi hwi hti hci hbi hsi
  have hδi : a * h i ≤ δ i := by nlinarith
  have hδhi : a * h i ≤ δh i := by
    have hh := mul_le_mul_of_nonneg_right hsi.le hp.le
    have hl := (abs_le.mp hci).1
    nlinarith only [hh, hl, hdi]
  simpa only [Real.norm_eq_abs, abs_of_pos (pow_pos hp 3)] using
    ollivierRicci_error d ric (h i) a B C (δ i) (δh i) (W i) (Wh i)
      hp ha hδi hδhi hwi hti hci hbi

theorem directional_ricci_average {d : ℕ} (Ric : Fin d → Fin d → ℝ)
    (σ : Measure (Fin d → ℝ))
    (hint : ∀ i j : Fin d, Integrable (fun n => n i * n j) σ)
    (hiso : ∀ i j : Fin d, ∫ n, n i * n j ∂σ = if i = j then (d : ℝ)⁻¹ else 0) :
    (∫ n, ∑ i, ∑ j, Ric i j * (n i * n j) ∂σ) =
      (∑ i, Ric i i) / d := by
  classical
  have hi (i : Fin d) : Integrable (fun n => ∑ j, Ric i j * (n i * n j)) σ :=
    integrable_finsetSum _ fun j _ => (hint i j).const_mul _
  rw [integral_finsetSum _ fun i _ => hi i]
  simp only [integral_finsetSum _ (fun j _ => (hint _ j).const_mul _),
    integral_const_mul, hiso, mul_ite, mul_zero, div_eq_mul_inv, Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro i _
  rw [Finset.sum_eq_single i]
  · simp
  · intro j _ hj
    simp [Ne.symm hj]
  · simp

theorem continuum_action_coefficient {X : Type*} [MeasurableSpace X] (ν : Measure X)
    (d : ℕ) (ρ R : X → ℝ) :
    (∫ x, ρ x * ((R x / d) / (2 * ((d : ℝ) + 2))) ∂ν) =
      (1 / (2 * (d : ℝ) * (d + 2))) * ∫ x, ρ x * R x ∂ν := by
  rw [← integral_const_mul]
  exact integral_congr_ae (Filter.Eventually.of_forall fun x => by
    simp only [div_eq_mul_inv, mul_inv_rev]
    ring)


theorem continuum_action_of_isotropic_moments {X : Type*} [MeasurableSpace X]
    (ν : Measure X) (d : ℕ) (ρ : X → ℝ) (Ric : X → Fin d → Fin d → ℝ)
    (σ : X → Measure (Fin d → ℝ))
    (hint : ∀ x i j, Integrable (fun n => n i * n j) (σ x))
    (hiso : ∀ x i j, ∫ n, n i * n j ∂σ x = if i = j then (d : ℝ)⁻¹ else 0) :
    (∫ x, ρ x * ((∫ n, ∑ i, ∑ j, Ric x i j * (n i * n j) ∂σ x) /
      (2 * ((d : ℝ) + 2))) ∂ν) =
      (1 / (2 * (d : ℝ) * (d + 2))) * ∫ x, ρ x * (∑ i, Ric x i i) ∂ν := by
  refine Eq.trans (integral_congr_ae (Filter.Eventually.of_forall fun x => ?_))
    (continuum_action_coefficient ν d ρ fun x => ∑ i, Ric x i i)
  change ρ x * ((∫ n, ∑ i, ∑ j, Ric x i j * (n i * n j) ∂σ x) /
    (2 * ((d : ℝ) + 2))) = ρ x * (((∑ i, Ric x i i) / d) / (2 * ((d : ℝ) + 2)))
  rw [directional_ricci_average (Ric x) (σ x) (hint x) (hiso x)]

end QBDMathlib.Ch12
