module
public import QBDMathlib.Ch17.ExactDecoder
public import QBDMathlib.Ch17.RelayReadout

@[expose] public section
noncomputable section
namespace QBDMathlib.Ch17.Relay.Noise
open Matrix QBDMathlib.Ch16.Cut
open scoped Kronecker ComplexOrder MatrixOrder Matrix.Norms.L2Operator

variable {S A B : Type} [Fintype S] [DecidableEq S] [Fintype A] [Fintype B]
    (c : Code S A B) (F : Type) [Fintype F] [DecidableEq F]

abbrev Slots (s : S) := F × L c s
abbrev Output := Σ s, Slots c F s
abbrev Tests := ∀ s, Op (Slots c F s)
abbrev Domain := Σ s, Slots c F s × R c s

def pack : Domain c F ≃ F × Logical c where
  toFun x := (x.2.1.1, ⟨x.1,x.2.1.2,x.2.2⟩)
  invFun x := ⟨x.2.1,(x.1,x.2.2.1),x.2.2.2⟩
  left_inv _ := rfl
  right_inv _ := rfl

def includeBlocks : Tests c F →⋆ₐ[ℂ] Op (Output c F) where
  toFun := blockDiagonal'
  map_zero' := by simp
  map_one' := blockDiagonal'_one
  map_add' := blockDiagonal'_add
  map_mul' := blockDiagonal'_mul
  commutes' z := by
    rw [Algebra.algebraMap_eq_smul_one, blockDiagonal'_smul, blockDiagonal'_one,
      Algebra.algebraMap_eq_smul_one]
  map_star' a := (blockDiagonal'_conjTranspose a).symm

def represent : Tests c F →⋆ₐ[ℂ] Op (Domain c F) where
  toFun a := blockDiagonal' fun s => a s ⊗ₖ (1 : Op (R c s))
  map_zero' := by simp; exact blockDiagonal'_zero
  map_one' := by simp only [Pi.one_apply, one_kronecker_one]; exact blockDiagonal'_one
  map_add' a b := by simp only [Pi.add_apply, add_kronecker]; exact blockDiagonal'_add _ _
  map_mul' a b := by
    rw [← blockDiagonal'_mul]
    simp only [Pi.mul_apply, ← mul_kronecker_mul, one_mul]
  commutes' z := by
    rw [Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one]
    simp only [Pi.smul_apply, Pi.one_apply, smul_kronecker, one_kronecker_one]
    exact (blockDiagonal'_smul z (1 : ∀ s, Op (Slots c F s × R c s))).trans
      (by rw [blockDiagonal'_one])
  map_star' a := by
    change _ = (blockDiagonal' fun s => a s ⊗ₖ (1 : Op (R c s)))ᴴ
    simp only [blockDiagonal'_conjTranspose, conjTranspose_kronecker, conjTranspose_one,
      Pi.star_apply, Matrix.star_eq_conjTranspose]

lemma blocks_pos (a : Tests c F) (h : ∀ s, (a s).PosSemidef) :
    (includeBlocks c F a).PosSemidef := by
  let b : Tests c F := fun s => CFC.sqrt (a s)
  have e : star b * b = a := by
    funext s
    change star (CFC.sqrt (a s)) * CFC.sqrt (a s) = a s
    rw [(CFC.sqrt_nonneg (a s)).isSelfAdjoint.star_eq, CFC.sqrt_mul_sqrt_self _ (h s).nonneg]
  rw [← e, map_mul, map_star]
  exact posSemidef_conjTranspose_mul_self _

lemma test_pair (a : Tests c F) (Z : Op (Domain c F)) (M : Tests c F)
    (h : ∀ s i k, M s i k = ∑ j : R c s, Z ⟨s,i,j⟩ ⟨s,k,j⟩) :
    (includeBlocks c F a * includeBlocks c F M).trace = (represent c F a * Z).trace := by
  rw [← map_mul]
  change (blockDiagonal' (a*M)).trace =
    (blockDiagonal' (fun s => a s ⊗ₖ (1 : Op (R c s))) * Z).trace
  rw [trace_blockDiagonal', trace, Fintype.sum_sigma]
  apply Finset.sum_congr rfl
  intro s _
  rw [Fintype.sum_prod_type, trace]
  apply Finset.sum_congr rfl
  intro i _
  have row (j : R c s) :
      (blockDiagonal' (fun t => a t ⊗ₖ (1 : Op (R c t))) * Z) ⟨s,i,j⟩ ⟨s,i,j⟩ =
        ∑ k, a s i k * Z ⟨s,k,j⟩ ⟨s,i,j⟩ := by
    rw [Matrix.mul_apply, Fintype.sum_sigma, Finset.sum_eq_single s]
    · simp [Fintype.sum_prod_type, blockDiagonal'_apply_eq, kroneckerMap_apply,
        Matrix.one_apply, mul_ite, ite_mul]
    · intro t _ ht
      exact Finset.sum_eq_zero fun z _ => by
        rw [blockDiagonal'_apply_ne _ _ _ (Ne.symm ht), zero_mul]
    · simp
  simp only [diag_apply, row, Pi.mul_apply]
  rw [Matrix.mul_apply, Finset.sum_comm (s := Finset.univ (α := R c s))]
  simp only [h, Finset.mul_sum]

end QBDMathlib.Ch17.Relay.Noise

