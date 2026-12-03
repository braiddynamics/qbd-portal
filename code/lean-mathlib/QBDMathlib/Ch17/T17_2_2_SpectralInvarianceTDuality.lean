module
public import QBDMathlib.Ch17.L17_2_3_TranslationWindingDecomposition
public import QBDMathlib.Ch17.L17_2_4_CompactBosonVirasoroDecoupling
public import QBDMathlib.Ch17.L17_2_5_HeteroticThermalWindingInstability
@[expose] public section

open scoped BigOperators
open QBD.Ch17

namespace QBDMathlib.Ch17

theorem reciprocal_momenta (R α n w : ℝ) (hR : R ≠ 0) (hα : α ≠ 0) :
    pLeft (α/R) α w n = pLeft R α n w ∧
    pRight (α/R) α w n = -pRight R α n w := by
  unfold pLeft pRight
  constructor <;> field_simp <;> ring

theorem reciprocal_mass (R α n w left right : ℝ) (hR : R ≠ 0) (hα : α ≠ 0) :
    massSquared (α/R) α w n left right = massSquared R α n w left right := by
  have h := reciprocal_momenta R α n w hR hα
  simp only [massSquared, ← compact_halfSum, h, neg_sq]

theorem right_reflection_preserves_level {ι : Type*} (I : Finset ι)
    (a b weight : ι → ℝ) (reflected : ι → Bool) :
    (∑ i ∈ I, weight i *
      ((if reflected i then -a i else a i) * (if reflected i then -b i else b i))) =
      ∑ i ∈ I, weight i * (a i * b i) := by
  apply Finset.sum_congr rfl
  intro i _
  split <;> simp_all

/-- Equivariance carries fixed points of the physical projectors in both directions. -/
def projectedDuality {X Y : Type*} (D : X ≃ Y) (P : X → X) (P' : Y → Y)
    (h : ∀ x, P' (D x) = D (P x)) : {x // P x = x} ≃ {y // P' y = y} where
  toFun x := ⟨D x, (h x).trans (congrArg D x.property)⟩
  invFun y := ⟨D.symm y, D.injective (by rw [← h, D.apply_symm_apply, y.property])⟩
  left_inv x := Subtype.ext (D.symm_apply_apply x)
  right_inv y := Subtype.ext (D.apply_symm_apply y)

theorem duality_on_mass_eigenspaces {X Y : Type*} (D : X ≃ Y) (P : X → X) (P' : Y → Y)
    (m : X → ℝ) (m' : Y → ℝ) (value : ℝ)
    (hp : ∀ x, P' (D x) = D (P x)) (hm : ∀ x, m' (D x) = m x) :
    Nonempty ({x // P x = x ∧ m x = value} ≃ {y // P' y = y ∧ m' y = value}) := by
  refine ⟨D.subtypeEquiv (fun x => ?_)⟩
  rw [hp, hm, D.injective.eq_iff]

/-- The oscillator reflection is an involution on the represented oscillator states,
and the two shifted levels are preserved by it. -/
theorem compact_projected_mass_duality {Ω : Type*} (reflect : Ω ≃ Ω)
    (left right : Ω → ℝ) (hL : ∀ o, left (reflect o) = left o)
    (hRlevel : ∀ o, right (reflect o) = right o) (R α mass : ℝ)
    (hR : R ≠ 0) (hα : α ≠ 0)
    (P P' : ((ℤ × ℤ) × Ω) → ((ℤ × ℤ) × Ω))
    (hp : ∀ x, P' (chargeSwap x.1, reflect x.2) =
      (chargeSwap (P x).1, reflect (P x).2)) :
    Nonempty
      ({x : (ℤ × ℤ) × Ω // P x = x ∧
        massSquared R α x.1.1 x.1.2 (left x.2) (right x.2) = mass} ≃
       {x : (ℤ × ℤ) × Ω // P' x = x ∧
        massSquared (α/R) α x.1.1 x.1.2 (left x.2) (right x.2) = mass}) := by
  let D : ((ℤ × ℤ) × Ω) ≃ ((ℤ × ℤ) × Ω) := (Equiv.prodComm ℤ ℤ).prodCongr reflect
  apply duality_on_mass_eigenspaces D P P' _ _ mass hp
  intro x
  change massSquared (α/R) α (x.1.2 : ℝ) (x.1.1 : ℝ)
    (left (reflect x.2)) (right (reflect x.2)) = _
  rw [hL, hRlevel, reciprocal_mass R α _ _ _ _ hR hα]

noncomputable def compactPartition (K : ℕ) (R α β : ℝ) : ℝ :=
  ∑ n ∈ Finset.Icc (-(K : ℤ)) K, ∑ w ∈ Finset.Icc (-(K : ℤ)) K,
    Real.exp (-β * compactMass R α n w)

theorem compact_partition_duality (K : ℕ) (R α β : ℝ) (hR : R ≠ 0) (hα : α ≠ 0) :
    compactPartition K (α/R) α β = compactPartition K R α β := by
  unfold compactPartition
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro n _
  apply Finset.sum_congr rfl
  intro w _
  rw [← compact_halfSum, ← compact_halfSum R]
  obtain ⟨hl, hr⟩ := reciprocal_momenta R α (n : ℝ) (w : ℝ) hR hα
  rw [hl, hr, neg_sq]

end QBDMathlib.Ch17
