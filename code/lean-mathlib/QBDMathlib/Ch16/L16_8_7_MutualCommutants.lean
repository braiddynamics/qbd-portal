module

public import QBDMathlib.Ch16.SectorRecoveryDefs

@[expose] public section

namespace QBDMathlib.Ch16.Cut
open Matrix
open scoped Kronecker ComplexOrder
noncomputable section

variable {S A B : Type*} [Fintype S] [Fintype A] [Fintype B] (c : Code S A B)

variable [DecidableEq S]

theorem obs_row (X : ∀ s, Op (L c s)) (Y : Op (Logical c)) (s : S)
    (i : L c s) (j : R c s) (y : Logical c) :
    (observable c X * Y) ⟨s,i,j⟩ y = ∑ k, X s i k * Y ⟨s,k,j⟩ y := by
  rw [Matrix.mul_apply, Fintype.sum_sigma, Finset.sum_eq_single s]
  · simp [observable, Fintype.sum_prod_type, blockDiagonal'_apply_eq, kroneckerMap_apply,
      Matrix.one_apply, mul_ite, ite_mul]
  · intro t _ ht
    exact Finset.sum_eq_zero fun z _ => by
      rw [observable, blockDiagonal'_apply_ne _ _ _ (Ne.symm ht), zero_mul]
  · simp

theorem obs_col (X : ∀ s, Op (L c s)) (Y : Op (Logical c)) (s : S)
    (i : L c s) (j : R c s) (y : Logical c) :
    (Y * observable c X) y ⟨s,i,j⟩ = ∑ k, Y y ⟨s,k,j⟩ * X s k i := by
  rw [Matrix.mul_apply, Fintype.sum_sigma, Finset.sum_eq_single s]
  · simp [observable, Fintype.sum_prod_type, blockDiagonal'_apply_eq, kroneckerMap_apply,
      Matrix.one_apply, mul_ite]
  · intro t _ ht
    exact Finset.sum_eq_zero fun z _ => by
      rw [observable, blockDiagonal'_apply_ne _ _ _ ht, mul_zero]
  · simp

omit [Fintype S] in
theorem central_mem (s : S) : sectorProjection c s ∈ leftAlg c := by
  refine ⟨fun t => if t = s then 1 else 0, ?_⟩
  ext ⟨t,i,j⟩ ⟨u,k,l⟩
  by_cases h : t = u
  · subst u
    by_cases ht : t = s <;> simp [observable, blockDiagonal'_apply_eq, sectorProjection,
      diagonal_apply, kroneckerMap_apply, Matrix.one_apply, ht, mul_ite, ite_and]
    split_ifs <;> rfl
  · rw [observable, blockDiagonal'_apply_ne _ _ _ h]
    simp [sectorProjection, h]

theorem cross_zero {Y : Op (Logical c)} (h : Y ∈ commutant (leftAlg c))
    (x y : Logical c) (hne : x.1 ≠ y.1) : Y x y = 0 := by
  have e := congrArg (fun M : Op (Logical c) => M x y) (h _ (central_mem c x.1))
  simpa [sectorProjection, diagonal_mul, mul_diagonal, Ne.symm hne] using e

theorem commutes {Y : Op (Logical c)} (h : Y ∈ rightAlg c) :
    Y ∈ commutant (leftAlg c) := by
  obtain ⟨Z,hZ⟩ := h
  rintro _ ⟨X,rfl⟩
  have val (s t : S) (i : L c s) (j : R c s) (k : L c t) (l : R c t) :
      Y ⟨s,i,j⟩ ⟨t,k,l⟩ = observable (exchange c) Z ⟨s,j,i⟩ ⟨t,l,k⟩ :=
    congrArg (fun M : Op (Logical (exchange c)) => M ⟨s,j,i⟩ ⟨t,l,k⟩) hZ.symm
  ext ⟨s,i,j⟩ ⟨t,k,l⟩
  rw [obs_row, obs_col]
  simp_rw [val, observable]
  by_cases e : s = t
  · subst t
    simp [blockDiagonal'_apply_eq, kroneckerMap_apply, Matrix.one_apply, mul_ite, mul_comm]
  · simp [blockDiagonal'_apply_ne _ _ _ e]

theorem left_commutant : commutant (leftAlg c) = rightAlg c := by
  classical
  apply Set.Subset.antisymm _ (fun _ => commutes c)
  intro Y h
  let Z : ∀ s, Op (R c s) := fun s =>
    if hL : Nonempty (L c s) then
      Y.submatrix (fun j => ⟨s,Classical.choice hL,j⟩) (fun j => ⟨s,Classical.choice hL,j⟩)
    else 0
  refine ⟨Z, ?_⟩
  ext ⟨s,j,i⟩ ⟨t,l,k⟩
  change observable (exchange c) Z _ _ = Y ⟨s,i,j⟩ ⟨t,k,l⟩
  by_cases e : s = t
  · subst t
    have hL : Nonempty (L c s) := ⟨i⟩
    let a := Classical.choice hL
    let X : ∀ u, Op (L c u) := fun u => if hu : s = u then
      single (hu ▸ a) (hu ▸ i) 1 else 0
    have hx : X s = single a i 1 := by simp [X]
    have eq := congrArg (fun M : Op (Logical c) => M ⟨s,a,j⟩ ⟨s,k,l⟩)
      (h _ ⟨X,rfl⟩)
    change (observable c X * Y) ⟨s,a,j⟩ ⟨s,k,l⟩ = (Y * observable c X) ⟨s,a,j⟩ ⟨s,k,l⟩ at eq
    rw [obs_row, obs_col, hx] at eq
    simp [Matrix.single_apply, ite_mul, mul_ite, ite_and] at eq
    simpa [observable, blockDiagonal'_apply_eq, kroneckerMap_apply, Matrix.one_apply,
      Z, hL, mul_ite, a] using eq.symm
  · rw [observable, blockDiagonal'_apply_ne _ _ _ e, cross_zero c h _ _ e]

omit [DecidableEq S] in
theorem flip_mul (X Y : Op (Logical c)) :
    flipOp c (X * Y) = flipOp c X * flipOp c Y :=
  (submatrix_mul_equiv X Y (flipLogical c) (flipLogical c) (flipLogical c)).symm

theorem right_commutant : commutant (rightAlg c) = leftAlg c := by
  ext Y
  constructor
  · intro h
    change flipOp c Y ∈ rightAlg (exchange c)
    rw [← left_commutant]
    intro Z hz
    have e := congrArg (flipOp c) (h (flipOp (exchange c) Z) hz)
    rw [flip_mul, flip_mul] at e
    exact e
  · intro h X hx
    exact (commutes c hx Y h).symm

end
end QBDMathlib.Ch16.Cut
