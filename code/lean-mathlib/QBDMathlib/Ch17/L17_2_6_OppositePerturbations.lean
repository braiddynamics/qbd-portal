module

public import QBDMathlib.Ch17.PopulationDefs

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix
open scoped ComplexOrder
noncomputable section

variable {G Y : Type*} [Fintype G] [Fintype Y] [DecidableEq G]

def exchange (i j : G) : Operator G :=
  Matrix.single i j 1 + Matrix.single j i 1

def perturbed (P : Table G Y) (i j : G) [DecidableEq Y] (y w : Y) (t : ℝ)
    (z : Y) : Operator G :=
  populationDiagonal P z +
    (if z = y then (t : ℂ) • exchange i j else 0) -
    (if z = w then (t : ℂ) • exchange i j else 0)

omit [Fintype G] in
private theorem modified_positive (P : Table G Y) {i j : G} (hij : i ≠ j)
    (z : Y) {t : ℝ} (ht : 0 ≤ t) (hi : t ≤ P.p i z) (hj : t ≤ P.p j z)
    (s : ℂ) (hs : s = 1 ∨ s = -1) :
    (populationDiagonal P z + (t : ℂ) • (s • exchange i j)).PosSemidef := by
  -- Reserve t from both diagonal entries for the rank-one term t |i ± j⟩⟨i ± j|.
  let d : G → ℝ := fun k => P.p k z - if k = i ∨ k = j then t else 0
  have hd : ∀ k, 0 ≤ d k := by
    intro k
    apply sub_nonneg.mpr
    split
    · next h => rcases h with rfl | rfl <;> assumption
    · exact P.nonneg k z
  let v : G → ℂ := fun k => if k = i then 1 else if k = j then s else 0
  have hp : (diagonal (fun k => (d k : ℂ))).PosSemidef :=
    PosSemidef.diagonal fun k => Complex.zero_le_real.mpr (hd k)
  have hr := (posSemidef_vecMulVec_self_star v).smul (Complex.zero_le_real.mpr ht)
  convert hp.add hr using 1
  ext a b
  have casesIJ (k : G) : k = i ∨ k = j ∨ (k ≠ i ∧ k ≠ j) := by tauto
  rcases casesIJ a with rfl | rfl | ⟨ai, aj⟩ <;>
    rcases casesIJ b with rfl | rfl | ⟨bi, bj⟩ <;>
    rcases hs with rfl | rfl <;>
    simp_all [populationDiagonal, diagonal_apply, exchange, Matrix.single_apply,
      vecMulVec, v, d, Ne.symm hij] <;> grind

variable [DecidableEq Y]

omit [Fintype G] in
theorem opposite_perturbations {P : Table G Y} {i j : G} {y w : Y}
    (hij : i ≠ j) (hyw : y ≠ w) (hy : Shared P i j y) (hw : Shared P i j w) :
    ∃ t : ℝ, 0 < t ∧ IsMeasurement P (perturbed P i j y w t) := by
  let m := min (min (P.p i y) (P.p j y)) (min (P.p i w) (P.p j w))
  have hm : 0 < m := lt_min (lt_min hy.1 hy.2) (lt_min hw.1 hw.2)
  let t := m / 2
  have ht : 0 < t := half_pos hm
  have bounds := le_min_iff.mp (show t ≤ m from half_le_self hm.le)
  obtain ⟨hiy, hjy⟩ := le_min_iff.mp bounds.1
  obtain ⟨hiw, hjw⟩ := le_min_iff.mp bounds.2
  refine ⟨t, ht, ?_, ?_, ?_⟩
  · intro z
    by_cases hz : z = y
    · subst z
      simpa [perturbed, hyw] using modified_positive P hij y ht.le hiy hjy 1 (.inl rfl)
    by_cases h : z = w
    · subst z
      simpa [perturbed, hz, sub_eq_add_neg] using
        modified_positive P hij w ht.le hiw hjw (-1) (.inr rfl)
    simpa [perturbed, hz, h] using (diagonal_measurement P).positive z
  · simp [perturbed, Finset.sum_sub_distrib, Finset.sum_add_distrib,
      (diagonal_measurement P).complete]
  · intro k z
    have he : exchange i j k k = 0 := by
      simp [exchange, Matrix.single_apply]
      grind
    simp [perturbed, apply_ite (fun A : Operator G => A k k), he, populationDiagonal]

end
end QBDMathlib.Ch17
