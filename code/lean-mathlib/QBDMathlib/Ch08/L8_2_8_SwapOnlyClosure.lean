import QBDMathlib.Ch08.L8_2_4_OffDiagonalPropagation
import QBDMathlib.Ch08.L8_2_6_BasisCompleteness

open scoped Matrix

namespace QBDMathlib.Ch08

noncomputable section

/-- The ordinary real skew-symmetric matrices inside the complex matrix space. -/
def realSkew (n : Nat) : LieSubalgebra ℝ (CMat n) where
  carrier := {a | a.transpose = -a ∧ ∀ i j, (a i j).im = 0}
  zero_mem' := by simp
  add_mem' := by
    intro a b ha hb
    exact ⟨by simp [Matrix.transpose_add, ha.1, hb.1, add_comm],
      fun i j => by simp [Matrix.add_apply, ha.2, hb.2]⟩
  smul_mem' := by
    intro r a ha
    exact ⟨by simp [Matrix.transpose_smul, ha.1],
      fun i j => by simp [Matrix.smul_apply, ha.2]⟩
  lie_mem' := by
    intro a b ha hb
    constructor
    · change (a * b - b * a).transpose = -(a * b - b * a)
      simp [Matrix.transpose_sub, Matrix.transpose_mul, ha.1, hb.1]
    · intro i j
      change ((a * b - b * a) i j).im = 0
      simp [Matrix.mul_apply, Complex.mul_im, ha.2, hb.2]

theorem F_mem_realSkew (i j : Fin n) : F i j ∈ realSkew n := by
  constructor
  · ext a b
    simp [F, E_apply, Matrix.transpose_apply, and_comm]
  · intro a b
    simp only [F, Matrix.sub_apply, Complex.sub_im, E_apply]
    split <;> split <;> simp

theorem realSkew_diag_zero {A : CMat n} (h : A ∈ realSkew n) (i : Fin n) : A i i = 0 := by
  have eq := congrArg (fun M : CMat n => M i i) h.1
  change A i i = -A i i at eq
  have two : (2 : ℂ) * A i i = 0 := by linear_combination eq
  exact (mul_eq_zero.mp two).resolve_left (by norm_num)

theorem realSkew_le_su (n : Nat) : realSkew n ≤ su n := by
  intro A h
  rw [mem_su_iff]
  constructor
  · ext i j
    have symm := congrArg (fun M : CMat n => M i j) h.1
    change A j i = -A i j at symm
    change star (A j i) = -A i j
    rw [← symm]
    apply Complex.ext <;> simp [Complex.star_def, h.2]
  · simp [Matrix.trace, Matrix.diag, realSkew_diag_zero h]

theorem realSkew_expansion (anchor : Fin n) {A : CMat n} (h : A ∈ realSkew n) :
    (∑ p : Upper n, coordinate anchor (.inl p) A • F p.val.1 p.val.2) = A := by
  have e := basis_completeness anchor (realSkew_le_su n h)
  rw [Fintype.sum_sum_type, Fintype.sum_sum_type] at e
  simpa [coordinate, readCoordinate, basisVector, h.2] using e

theorem realSkew_dimension (anchor : Fin n) :
    Module.finrank ℝ (realSkew n) = n * (n - 1) / 2 := by
  let co : realSkew n →ₗ[ℝ] (Upper n → ℝ) :=
    LinearMap.pi fun p => (coordinate anchor (.inl p)).comp (realSkew n).toSubmodule.subtype
  have bij : Function.Bijective co := by
    constructor
    · intro a b eq
      apply Subtype.ext
      rw [← realSkew_expansion anchor a.property, ← realSkew_expansion anchor b.property]
      exact Finset.sum_congr rfl fun p _ => congrArg (· • F p.val.1 p.val.2) (congrFun eq p)
    · intro c
      refine ⟨⟨∑ p, c p • F p.val.1 p.val.2, (realSkew n).sum_mem fun p _ =>
        (realSkew n).smul_mem _ (F_mem_realSkew _ _)⟩, ?_⟩
      funext p
      change coordinate anchor (.inl p) (∑ q, c q • F q.val.1 q.val.2) = c p
      let all : BasisIndex anchor → ℝ := Sum.elim c (fun _ => 0)
      have h := coordinate_sum anchor all (.inl p)
      rw [Fintype.sum_sum_type] at h
      simpa [all, basisVector] using h
  rw [(LinearEquiv.ofBijective co bij).finrank_eq, Module.finrank_fintype_fun_eq_card]
  have card := upper_card_twice n
  rw [Nat.mul_sub_left_distrib, Nat.mul_one]
  omega

def swapOnly (n : Nat) : LieSubalgebra ℝ (CMat n) :=
  LieSubalgebra.lieSpan ℝ (CMat n) (Set.range (adjacentExchange (n := n)))

def railPhase (i : Fin n) : ℂ := if i.val % 2 = 0 then 1 else Complex.I

def railPhaseMatrix (n : Nat) : CMat n := Matrix.diagonal railPhase

theorem rail_phase_unitary (n : Nat) :
    railPhaseMatrix n * (railPhaseMatrix n).conjTranspose = 1 ∧
    (railPhaseMatrix n).conjTranspose * railPhaseMatrix n = 1 := by
  unfold railPhaseMatrix
  simp only [Matrix.diagonal_conjTranspose, Matrix.diagonal_mul_diagonal]
  constructor <;> ext i j <;> by_cases h : i = j
  all_goals
    first
    | subst j
      by_cases even : i.val % 2 = 0 <;>
        simp [railPhase, even, Complex.I_mul_I]
    | simp [Matrix.diagonal, h]

def phaseConjugation (a : CMat n) : CMat n :=
  (railPhaseMatrix n).conjTranspose * a * railPhaseMatrix n

def phaseConjugationHom (n : Nat) : CMat n →ₗ⁅ℝ⁆ CMat n where
  toFun := phaseConjugation
  map_add' := by intros; simp [phaseConjugation, Matrix.mul_add, Matrix.add_mul]
  map_smul' := by intros; simp [phaseConjugation, Matrix.mul_smul, Matrix.smul_mul]
  map_lie' := by
    intro a b
    change phaseConjugation (bracket a b) = bracket (phaseConjugation a) (phaseConjugation b)
    unfold phaseConjugation bracket
    simp only [Matrix.mul_sub, Matrix.sub_mul]
    simp only [Matrix.mul_assoc, ← Matrix.mul_assoc (railPhaseMatrix n) (railPhaseMatrix n).conjTranspose,
      (rail_phase_unitary n).1, Matrix.one_mul]

theorem phase_conjugation_entry (A : CMat n) (i j : Fin n) :
    phaseConjugation A i j = star (railPhase i) * A i j * railPhase j := by
  simp [phaseConjugation, railPhaseMatrix, Matrix.diagonal_conjTranspose, Matrix.diagonal_mul,
    Matrix.mul_diagonal]

theorem phase_conjugation_injective (n : Nat) : Function.Injective (phaseConjugationHom n) := by
  intro A B h
  change phaseConjugation A = phaseConjugation B at h
  let D := railPhaseMatrix n
  have unit : D * D.conjTranspose = 1 := (rail_phase_unitary n).1
  have cancel (a : CMat n) : D * phaseConjugation a * D.conjTranspose = a := by
    change D * (D.conjTranspose * a * D) * D.conjTranspose = a
    calc
      _ = (D * D.conjTranspose) * a * (D * D.conjTranspose) := by noncomm_ring
      _ = _ := by simp [unit]
  exact (cancel A).symm.trans ((congrArg (fun a : CMat n => D * a * D.conjTranspose) h).trans (cancel B))

private theorem conjugated_exchange (k : Fin (n - 1)) :
    phaseConjugation (adjacentExchange k) = F (adjacentLeft k) (adjacentRight k) ∨
    phaseConjugation (adjacentExchange k) = -F (adjacentLeft k) (adjacentRight k) := by
  let a := adjacentLeft k
  let b := adjacentRight k
  have unequal : a ≠ b := (adjacent_order k).ne
  have bval : b.val = a.val + 1 := rfl
  by_cases even : a.val % 2 = 0
  · right
    have odd : ¬ b.val % 2 = 0 := by omega
    ext i j
    by_cases h₁ : a = i ∧ b = j
    · obtain ⟨rfl,rfl⟩ := h₁
      simp [phase_conjugation_entry, railPhase, even, odd, adjacentExchange, a, b,
        S, X, F, E_apply, unequal, unequal.symm, Complex.star_def, Complex.I_mul_I]
    by_cases h₂ : b = i ∧ a = j
    · obtain ⟨rfl,rfl⟩ := h₂
      simp [phase_conjugation_entry, railPhase, even, odd, adjacentExchange, a, b,
        S, X, F, E_apply, unequal, unequal.symm, Complex.star_def, Complex.I_mul_I]
    · simp [phase_conjugation_entry, adjacentExchange, a, b, S, X, F, E_apply, h₁, h₂]
  · left
    have odd : b.val % 2 = 0 := by omega
    ext i j
    by_cases h₁ : a = i ∧ b = j
    · obtain ⟨rfl,rfl⟩ := h₁
      simp [phase_conjugation_entry, railPhase, even, odd, adjacentExchange, a, b,
        S, X, F, E_apply, unequal, unequal.symm, Complex.star_def, Complex.I_mul_I]
    by_cases h₂ : b = i ∧ a = j
    · obtain ⟨rfl,rfl⟩ := h₂
      simp [phase_conjugation_entry, railPhase, even, odd, adjacentExchange, a, b,
        S, X, F, E_apply, unequal, unequal.symm, Complex.star_def, Complex.I_mul_I]
    · simp [phase_conjugation_entry, adjacentExchange, a, b, S, X, F, E_apply, h₁, h₂]

theorem swap_only_closure (anchor : Fin n) :
    (swapOnly n).map (phaseConjugationHom n) = realSkew n := by
  let L := (swapOnly n).map (phaseConjugationHom n)
  change L = realSkew n
  apply le_antisymm
  · change (LieSubalgebra.lieSpan ℝ _ _).map _ ≤ _
    rw [LieSubalgebra.map_lieSpan]
    apply LieSubalgebra.lieSpan_le.mpr
    rintro _ ⟨_, ⟨k,rfl⟩, rfl⟩
    change phaseConjugation (adjacentExchange k) ∈ realSkew n
    rcases conjugated_exchange k with h | h
    · rw [h]; exact F_mem_realSkew _ _
    · rw [h]; exact (realSkew n).neg_mem (F_mem_realSkew _ _)
  · have near : ∀ k, F (adjacentLeft k) (adjacentRight k) ∈ L := by
      intro k
      have h : phaseConjugation (adjacentExchange k) ∈ L :=
        ⟨_, LieSubalgebra.subset_lieSpan ⟨k,rfl⟩, rfl⟩
      rcases conjugated_exchange k with eq | eq
      · rwa [eq] at h
      · rw [eq] at h
        simpa using L.neg_mem h
    have all {a b : Fin n} (h : a < b) : F a b ∈ L := by
      apply adjacent_interval_induction near _ h
      intro i j k ij jk left right
      rw [← bracket_FF ij.ne (ij.trans jk).ne jk.ne, bracket_eq_lie]
      exact L.lie_mem left right
    intro A h
    rw [← realSkew_expansion anchor h]
    exact L.sum_mem fun p _ => L.smul_mem _ (all p.property)

theorem swap_only_dimension (anchor : Fin n) :
    Module.finrank ℝ (swapOnly n) = n * (n - 1) / 2 := by
  have eq := ((swapOnly n).equivMapOfInjective (f := phaseConjugationHom n)
    (phase_conjugation_injective n)).toLinearEquiv.finrank_eq
  rwa [swap_only_closure anchor, realSkew_dimension anchor] at eq

theorem swap_only_zero_diagonal (anchor : Fin n) {A : CMat n} (h : A ∈ swapOnly n) (i : Fin n) :
    A i i = 0 := by
  have mapped : phaseConjugation A ∈ (swapOnly n).map (phaseConjugationHom n) := ⟨A,h,rfl⟩
  rw [swap_only_closure anchor] at mapped
  have zero := realSkew_diag_zero mapped i
  rw [phase_conjugation_entry] at zero
  by_cases even : i.val % 2 = 0
  · simpa [railPhase, even] using zero
  · have left : star (railPhase i) ≠ 0 := by simp [railPhase, even]
    have right : railPhase i ≠ 0 := by simp [railPhase, even]
    exact (mul_eq_zero.mp ((mul_eq_zero.mp zero).resolve_right right)).resolve_left left

theorem swap_only_strict (dimension : 2 ≤ n) : swapOnly n < su n := by
  have included : swapOnly n ≤ su n := by
    apply LieSubalgebra.lieSpan_le.mpr
    rintro _ ⟨k,rfl⟩
    exact S_mem_su _ _ (adjacent_order k).ne
  apply lt_of_le_of_ne included
  intro eq
  let k : Fin (n - 1) := ⟨0, by omega⟩
  let i := adjacentLeft k
  let j := adjacentRight k
  have member : H i j ∈ swapOnly n := by rw [eq]; exact H_mem_su i j
  have zero := swap_only_zero_diagonal i member i
  have value : H i j i i = Complex.I := by
    simp [H, Z, E_apply, (adjacent_order k).ne.symm, i, j]
  exact Complex.I_ne_zero (value ▸ zero)

end
end QBDMathlib.Ch08

#print axioms QBDMathlib.Ch08.realSkew_dimension
#print axioms QBDMathlib.Ch08.swap_only_closure
#print axioms QBDMathlib.Ch08.swap_only_dimension
#print axioms QBDMathlib.Ch08.swap_only_zero_diagonal
#print axioms QBDMathlib.Ch08.swap_only_strict
