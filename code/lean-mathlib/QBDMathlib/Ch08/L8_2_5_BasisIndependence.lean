module

public import QBDMathlib.Ch08.MatrixUnits
public import Mathlib.LinearAlgebra.LinearIndependent.Lemmas

@[expose] public section

namespace QBDMathlib.Ch08

noncomputable section

abbrev Upper (n : Nat) := {p : Fin n × Fin n // p.1 < p.2}
abbrev Away {n : Nat} (anchor : Fin n) := {i : Fin n // i ≠ anchor}
abbrev BasisIndex {n : Nat} (anchor : Fin n) := Upper n ⊕ (Upper n ⊕ Away anchor)

def basisVector (anchor : Fin n) : BasisIndex anchor → CMat n
  | .inl p => F p.val.1 p.val.2
  | .inr (.inl p) => S p.val.1 p.val.2
  | .inr (.inr i) => H i.val anchor

def readCoordinate (anchor : Fin n) (k : BasisIndex anchor) (m : CMat n) : ℝ :=
  match k with
  | .inl p => (m p.val.1 p.val.2).re
  | .inr (.inl p) => (m p.val.1 p.val.2).im
  | .inr (.inr i) => (m i.val i.val).im

def coordinate (anchor : Fin n) (k : BasisIndex anchor) : CMat n →ₗ[ℝ] ℝ where
  toFun := readCoordinate anchor k
  map_add' := by
    intro a b
    rcases k with p | (p | i) <;> simp [readCoordinate, Matrix.add_apply]
  map_smul' := by
    intro r a
    rcases k with p | (p | i) <;> simp [readCoordinate, Matrix.smul_apply]

private theorem diag_unit_at_upper (i : Fin n) (p : Upper n) :
    E i i p.val.1 p.val.2 = 0 := by
  have h : ¬ (i = p.val.1 ∧ i = p.val.2) := fun ⟨a,b⟩ => p.property.ne (a.symm.trans b)
  simp [E_apply, h]

private theorem reverse_unit_at_upper (p q : Upper n) :
    E q.val.2 q.val.1 p.val.1 p.val.2 = 0 := by
  have h : ¬ (q.val.2 = p.val.1 ∧ q.val.1 = p.val.2) := by
    rintro ⟨a,b⟩
    exact q.property.not_gt (a ▸ b ▸ p.property)
  simp [E_apply, h]

private theorem unit_at_upper (p q : Upper n) :
    E q.val.1 q.val.2 p.val.1 p.val.2 = if p = q then 1 else 0 := by
  rw [E_apply]
  congr 1
  apply propext
  constructor
  · rintro ⟨a,b⟩
    exact (Subtype.ext (Prod.ext a b)).symm
  · rintro rfl
    exact ⟨rfl,rfl⟩

private theorem off_unit_at_diag (i j u : Fin n) (h : i ≠ j) : E i j u u = 0 := by
  have hn : ¬ (i = u ∧ j = u) := fun ⟨a,b⟩ => h (a.trans b.symm)
  simp [E_apply, hn]

theorem coordinate_basis (anchor : Fin n) (k l : BasisIndex anchor) :
    coordinate anchor k (basisVector anchor l) = if k = l then 1 else 0 := by
  rcases k with p | (p | i) <;> rcases l with q | (q | j)
  · by_cases h : p = q <;>
      simp [coordinate, readCoordinate, basisVector, F, Matrix.sub_apply,
        reverse_unit_at_upper, unit_at_upper, h]
  · by_cases h : p = q <;>
      simp [coordinate, readCoordinate, basisVector, S, X, Matrix.smul_apply, Matrix.add_apply,
        reverse_unit_at_upper, unit_at_upper, h]
  · simp [coordinate, readCoordinate, basisVector, H, Z, Matrix.smul_apply, Matrix.sub_apply,
      diag_unit_at_upper]
  · by_cases h : p = q <;>
      simp [coordinate, readCoordinate, basisVector, F, Matrix.sub_apply,
        reverse_unit_at_upper, unit_at_upper, h]
  · by_cases h : p = q <;>
      simp [coordinate, readCoordinate, basisVector, S, X, Matrix.smul_apply, Matrix.add_apply,
        reverse_unit_at_upper, unit_at_upper, h]
  · simp [coordinate, readCoordinate, basisVector, H, Z, Matrix.smul_apply, Matrix.sub_apply,
      diag_unit_at_upper]
  · simp [coordinate, readCoordinate, basisVector, F, Matrix.sub_apply, off_unit_at_diag,
      q.property.ne, q.property.ne.symm]
  · simp [coordinate, readCoordinate, basisVector, S, X, Matrix.smul_apply, Matrix.add_apply,
      off_unit_at_diag, q.property.ne, q.property.ne.symm]
  · have he : j.val = i.val ↔ i = j :=
      ⟨fun h => (Subtype.ext h).symm, fun h => congrArg Subtype.val h.symm⟩
    by_cases h : i = j <;>
      simp [coordinate, readCoordinate, basisVector, H, Z, Matrix.smul_apply, Matrix.sub_apply,
        E_apply, i.property.symm, j.property.symm, he, h]

theorem coordinate_sum (anchor : Fin n) (c : BasisIndex anchor → ℝ) (k : BasisIndex anchor) :
    coordinate anchor k (∑ l, c l • basisVector anchor l) = c k := by
  classical
  rw [map_sum]
  simp only [map_smul, coordinate_basis, smul_eq_mul]
  rw [Finset.sum_eq_single k]
  · simp
  · intro i _ hi
    simp [hi.symm]
  · simp

theorem basis_independence (anchor : Fin n) : LinearIndependent ℝ (basisVector anchor) := by
  classical
  rw [Fintype.linearIndependent_iff]
  intro c h k
  rw [← coordinate_sum anchor c k, h, map_zero]

end
end QBDMathlib.Ch08

#print axioms QBDMathlib.Ch08.coordinate_basis
#print axioms QBDMathlib.Ch08.coordinate_sum
#print axioms QBDMathlib.Ch08.basis_independence
