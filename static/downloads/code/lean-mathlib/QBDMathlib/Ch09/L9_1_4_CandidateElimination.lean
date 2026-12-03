module

public import QBDMathlib.Ch09.Defs

@[expose] public section

namespace QBDMathlib.Ch09

open scoped BigOperators

noncomputable section

abbrev RootSpace (n : ℕ) := Fin n → ℝ

def rootDot {n : ℕ} (v α : RootSpace n) : ℝ := ∑ i, v i * α i

def rootReflection {n : ℕ} (α : RootSpace n) : RootSpace n →ₗ[ℝ] RootSpace n where
  toFun v k := v k - (2 * rootDot v α / rootDot α α) * α k
  map_add' v w := by
    funext k
    simp [rootDot, add_mul, Finset.sum_add_distrib]
    ring
  map_smul' r v := by
    funext k
    simp [rootDot, mul_assoc, ← Finset.mul_sum]
    ring

theorem rootReflection_apply {n : ℕ} (α v : RootSpace n) (k : Fin n) :
    rootReflection α v k = v k - (2 * rootDot v α / rootDot α α) * α k := rfl

theorem rootReflection_involutive {n : ℕ} (α : RootSpace n) :
    Function.Involutive (rootReflection α) := by
  intro v
  funext k
  by_cases h : rootDot α α = 0
  · simp only [rootReflection_apply, h, div_zero, zero_mul, sub_zero]
  · have hdot : rootDot (rootReflection α v) α = -rootDot v α := by
      change rootDot (v - (2 * rootDot v α / rootDot α α) • α) α = _
      simp only [rootDot, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, sub_mul, mul_assoc,
        Finset.sum_sub_distrib, ← Finset.mul_sum]
      change rootDot v α - (2 * rootDot v α / rootDot α α) * rootDot α α = -rootDot v α
      rw [div_mul_cancel₀ _ h]
      ring
    rw [rootReflection_apply, hdot, rootReflection_apply]
    ring

/-- Composition closure of the root reflections, which are involutions. -/
inductive WeylGroup {n : ℕ} (roots : Set (RootSpace n)) :
    (RootSpace n →ₗ[ℝ] RootSpace n) → Prop
  | identity : WeylGroup roots LinearMap.id
  | reflection {α} : α ∈ roots → WeylGroup roots (rootReflection α)
  | comp {s t} : WeylGroup roots s → WeylGroup roots t → WeylGroup roots (s.comp t)

def rootUnit {n : ℕ} (i : Fin n) : RootSpace n := fun k => if k = i then 1 else 0

private theorem rootDot_unit {n : ℕ} (v : RootSpace n) (i : Fin n) :
    rootDot v (rootUnit i) = v i := by
  simp [rootDot, rootUnit, mul_ite]

private theorem rootDot_smul {n : ℕ} (v α : RootSpace n) (r : ℝ) :
    rootDot v (r • α) = r * rootDot v α := by
  simp [rootDot, ← Finset.mul_sum, mul_left_comm]

private theorem rootDot_add {n : ℕ} (v α β : RootSpace n) :
    rootDot v (α + β) = rootDot v α + rootDot v β := by
  simp [rootDot, mul_add, Finset.sum_add_distrib]

private theorem rootDot_sub {n : ℕ} (v α β : RootSpace n) :
    rootDot v (α - β) = rootDot v α - rootDot v β := by
  simp [rootDot, mul_sub, Finset.sum_sub_distrib]

private theorem reflect_coordinate {n : ℕ} (r : ℝ) (hr : r ≠ 0)
    (i k : Fin n) (v : RootSpace n) :
    rootReflection (r • rootUnit i) v k = if k = i then -v k else v k := by
  rw [rootReflection_apply, rootDot_smul, rootDot_unit, rootDot_smul, rootDot_unit]
  by_cases h : k = i
  · subst k
    simp [rootUnit]
    field_simp
    ring
  · simp [rootUnit, h]

private theorem reflect_difference {n : ℕ} {i j : Fin n} (hij : i ≠ j)
    (v : RootSpace n) (k : Fin n) :
    rootReflection (rootUnit i - rootUnit j) v k = v (Equiv.swap i j k) := by
  simp only [rootReflection_apply, rootDot_sub, rootDot_unit]
  by_cases hi : k = i
  · subst k
    norm_num [rootUnit, hij, hij.symm]
  · by_cases hj : k = j
    · subst k
      norm_num [rootUnit, hij, hij.symm]
    · simp [rootUnit, hi, hj, Equiv.swap_apply_of_ne_of_ne hi hj]

private theorem reflect_sum {n : ℕ} {i j : Fin n} (hij : i ≠ j)
    (v : RootSpace n) (k : Fin n) :
    rootReflection (rootUnit i + rootUnit j) v k =
      if k = i then -v j else if k = j then -v i else v k := by
  simp only [rootReflection_apply, rootDot_add, rootDot_unit]
  by_cases hi : k = i
  · subst k
    norm_num [rootUnit, hij, hij.symm]
  · by_cases hj : k = j
    · subst k
      norm_num [rootUnit, hij, hij.symm]
    · simp [rootUnit, hi, hj]

def D4Roots : Set (RootSpace 4) :=
  {α | ∃ (i j : Fin 4) (s t : ℝ), i ≠ j ∧ (s = 1 ∨ s = -1) ∧
    (t = 1 ∨ t = -1) ∧ α = s • rootUnit i + t • rootUnit j}

def B4Roots : Set (RootSpace 4) := D4Roots ∪
  {α | ∃ i : Fin 4, α = rootUnit i ∨ α = -rootUnit i}

def C4Roots : Set (RootSpace 4) := D4Roots ∪
  {α | ∃ i : Fin 4, α = (2 : ℝ) • rootUnit i ∨ α = (-2 : ℝ) • rootUnit i}

def F4Roots : Set (RootSpace 4) := B4Roots ∪
  {α | ∀ i, α i = 1 / 2 ∨ α i = -1 / 2}

def A4Roots : Set (RootSpace 5) :=
  {α | ∃ i j : Fin 5, i ≠ j ∧ α = rootUnit i - rootUnit j}

private theorem four_coordinate_reflections {roots : Set (RootSpace 4)} (r : ℝ)
    (hr : r ≠ 0) (h : ∀ i : Fin 4, r • rootUnit i ∈ roots) :
    WeylGroup roots (-LinearMap.id) := by
  have hw := (WeylGroup.reflection (h 0)).comp ((WeylGroup.reflection (h 1)).comp
    ((WeylGroup.reflection (h 2)).comp (WeylGroup.reflection (h 3))))
  convert hw using 1
  apply LinearMap.ext
  intro v
  funext k
  simp only [LinearMap.comp_apply, LinearMap.neg_apply, LinearMap.id_apply, Pi.neg_apply]
  fin_cases k <;> norm_num [reflect_coordinate, hr]

theorem B4_weyl_neg : WeylGroup B4Roots (-LinearMap.id) :=
  four_coordinate_reflections 1 one_ne_zero fun i => Or.inr ⟨i, Or.inl (one_smul _ _)⟩

theorem C4_weyl_neg : WeylGroup C4Roots (-LinearMap.id) :=
  four_coordinate_reflections 2 (by norm_num) fun i => Or.inr ⟨i, Or.inl rfl⟩

private theorem four_long_reflections {roots : Set (RootSpace 4)} (h : D4Roots ⊆ roots) :
    WeylGroup roots (-LinearMap.id) := by
  have plus {i j : Fin 4} (hij : i ≠ j) : rootUnit i + rootUnit j ∈ roots :=
    h ⟨i, j, 1, 1, hij, Or.inl rfl, Or.inl rfl, by simp⟩
  have minus {i j : Fin 4} (hij : i ≠ j) : rootUnit i - rootUnit j ∈ roots :=
    h ⟨i, j, 1, -1, hij, Or.inl rfl, Or.inr rfl, by simp [sub_eq_add_neg]⟩
  have h01 : (0 : Fin 4) ≠ 1 := by decide
  have h23 : (2 : Fin 4) ≠ 3 := by decide
  have hw := (WeylGroup.reflection (plus h01)).comp ((WeylGroup.reflection (minus h01)).comp
    ((WeylGroup.reflection (plus h23)).comp (WeylGroup.reflection (minus h23))))
  convert hw using 1
  apply LinearMap.ext
  intro v
  funext k
  simp only [LinearMap.comp_apply, LinearMap.neg_apply, LinearMap.id_apply, Pi.neg_apply]
  fin_cases k <;>
    norm_num [reflect_sum h01, reflect_sum h23, reflect_difference h01,
      reflect_difference h23, Equiv.swap_apply_def]

theorem D4_weyl_neg : WeylGroup D4Roots (-LinearMap.id) :=
  four_long_reflections fun _ h => h

theorem F4_weyl_neg : WeylGroup F4Roots (-LinearMap.id) :=
  four_long_reflections fun _ h => Or.inl (Or.inl h)

theorem A4_weyl_permutation {w : RootSpace 5 →ₗ[ℝ] RootSpace 5} (hw : WeylGroup A4Roots w) :
    ∃ σ : Equiv.Perm (Fin 5), ∀ v k, w v k = v (σ k) := by
  induction hw with
  | identity => exact ⟨Equiv.refl _, fun _ _ => rfl⟩
  | reflection h =>
    obtain ⟨i, j, hij, rfl⟩ := h
    exact ⟨Equiv.swap i j, fun v k => reflect_difference hij v k⟩
  | comp _ _ hs ht =>
    obtain ⟨σ, hs⟩ := hs
    obtain ⟨τ, ht⟩ := ht
    exact ⟨σ.trans τ, fun v k => by rw [LinearMap.comp_apply, hs, ht]; rfl⟩

/-- The trace-zero hyperplane carrying the A₄ root representation. -/
def H4 : Submodule ℝ (RootSpace 5) where
  carrier := {v | ∑ i, v i = 0}
  zero_mem' := by simp
  add_mem' := by
    intro a b ha hb
    change ∑ i, a i = 0 at ha
    change ∑ i, b i = 0 at hb
    simp [Finset.sum_add_distrib, ha, hb]
  smul_mem' := by
    intro r a ha
    change ∑ i, a i = 0 at ha
    simp [← Finset.mul_sum, ha]

theorem A4_weyl_preserves_H4 {w : RootSpace 5 →ₗ[ℝ] RootSpace 5} (hw : WeylGroup A4Roots w)
    {v : RootSpace 5} (hv : v ∈ H4) : w v ∈ H4 := by
  obtain ⟨σ, hσ⟩ := A4_weyl_permutation hw
  change ∑ i, w v i = 0
  simp_rw [hσ]
  rwa [Equiv.sum_comp σ v]

/-- Membership of −I in the action on the hyperplane means some ambient
Weyl element restricts to −I there. -/
theorem A4_weyl_not_neg :
    ¬ ∃ w, WeylGroup A4Roots w ∧ ∀ v ∈ H4, w v = -v := by
  rintro ⟨w, hw, hneg⟩
  let v : RootSpace 5 := fun i => if i = 0 then 4 else -1
  have hv : v ∈ H4 := by
    change ∑ i, v i = 0
    norm_num [v, Fin.sum_univ_succ]
  obtain ⟨σ, hσ⟩ := A4_weyl_permutation hw
  have h := congrFun (hneg v hv) (σ.symm 0)
  rw [hσ, Equiv.apply_symm_apply] at h
  by_cases hk : σ.symm 0 = 0 <;> norm_num [v, hk] at h

/-- The five simple rank-four types from the Killing–Cartan classification. -/
inductive RankFourType
  | A₄ | B₄ | C₄ | D₄ | F₄

def RankFourType.weylContainsNeg : RankFourType → Prop
  | .A₄ => ∃ w, WeylGroup A4Roots w ∧ ∀ v ∈ H4, w v = -v
  | .B₄ => WeylGroup B4Roots (-LinearMap.id)
  | .C₄ => WeylGroup C4Roots (-LinearMap.id)
  | .D₄ => WeylGroup D4Roots (-LinearMap.id)
  | .F₄ => WeylGroup F4Roots (-LinearMap.id)

theorem unique_rank_four_weyl (t : RankFourType) :
    ¬ t.weylContainsNeg ↔ t = .A₄ := by
  cases t <;> simp [RankFourType.weylContainsNeg, A4_weyl_not_neg,
    B4_weyl_neg, C4_weyl_neg, D4_weyl_neg, F4_weyl_neg]

end

end QBDMathlib.Ch09
