module

public import QBDMathlib.Ch08.L8_2_5_BasisIndependence
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.Data.Fintype.Card

@[expose] public section

namespace QBDMathlib.Ch08

noncomputable section

theorem basis_mem_su (anchor : Fin n) (k : BasisIndex anchor) : basisVector anchor k ∈ su n := by
  rcases k with p | (p | i)
  · exact F_mem_su _ _ p.property.ne
  · exact S_mem_su _ _ p.property.ne
  · exact H_mem_su _ _

theorem coordinates_detect_zero (anchor : Fin n) {m : CMat n} (member : m ∈ su n)
    (zero : ∀ k, coordinate anchor k m = 0) : m = 0 := by
  have h := (mem_su_iff.mp member).1
  have symmetry (i j : Fin n) : star (m j i) = -m i j := by
    simpa [Matrix.conjTranspose_apply] using congrArg (fun a : CMat n => a i j) h
  have upper (i j : Fin n) (lt : i < j) : m i j = 0 :=
    Complex.ext (zero (.inl ⟨(i,j), lt⟩)) (zero (.inr (.inl ⟨(i,j), lt⟩)))
  have diagRe (i : Fin n) : (m i i).re = 0 := by
    have hr := congrArg Complex.re (symmetry i i)
    simp at hr
    linarith
  have diagIm (i : Fin n) (hi : i ≠ anchor) : (m i i).im = 0 :=
    zero (.inr (.inr ⟨i,hi⟩))
  have traceIm : ∑ i, (m i i).im = 0 := by
    have trace := congrArg Complex.im (mem_su_iff.mp member).2
    simpa [Matrix.trace, Matrix.diag, Complex.im_sum] using trace
  have anchorZero : (m anchor anchor).im = 0 := by
    rw [Finset.sum_eq_single anchor (fun i _ hi => diagIm i hi) (by simp)] at traceIm
    exact traceIm
  ext i j
  rcases lt_trichotomy i j with lt | rfl | gt
  · exact upper i j lt
  · apply Complex.ext (diagRe i)
    by_cases eq : i = anchor
    · simpa [eq] using anchorZero
    · exact diagIm i eq
  · have lower := symmetry i j
    rw [upper j i gt, star_zero] at lower
    simpa using lower.symm

/-- Explicit expansion with one real coefficient per basis coordinate. -/
theorem basis_completeness (anchor : Fin n) {m : CMat n} (member : m ∈ su n) :
    (∑ k, coordinate anchor k m • basisVector anchor k) = m := by
  let combo := ∑ k, coordinate anchor k m • basisVector anchor k
  have comboMem : combo ∈ su n :=
    (su n).sum_mem fun k _ => (su n).smul_mem _ (basis_mem_su anchor k)
  apply sub_eq_zero.mp
  apply coordinates_detect_zero anchor ((su n).sub_mem comboMem member)
  intro k
  rw [map_sub, coordinate_sum, sub_self]

private def offDiagonalIndex (n : Nat) :
    (Upper n ⊕ Upper n) ≃ {p : Fin n × Fin n // p.1 ≠ p.2} where
  toFun
    | .inl p => ⟨p.val, p.property.ne⟩
    | .inr p => ⟨p.val.swap, p.property.ne.symm⟩
  invFun p := if h : p.val.1 < p.val.2 then .inl ⟨p.val,h⟩
    else .inr ⟨p.val.swap, lt_of_le_of_ne (le_of_not_gt h) p.property.symm⟩
  left_inv := by
    rintro (p | p)
    · simp [p.property]
    · simp [p.property.not_gt]
  right_inv := by
    intro p
    by_cases h : p.val.1 < p.val.2
    · simp only [dite_eq_left h]
    · simp only [dite_eq_right h]
      rfl

private def diagonalIndex (n : Nat) : {p : Fin n × Fin n // p.1 = p.2} ≃ Fin n where
  toFun p := p.val.1
  invFun i := ⟨(i,i), rfl⟩
  left_inv p := Subtype.ext (Prod.ext rfl p.property)
  right_inv _ := rfl

theorem upper_card_twice (n : Nat) :
    Fintype.card (Upper n) + Fintype.card (Upper n) = n * n - n := by
  have h := Fintype.card_congr (offDiagonalIndex n)
  have diag := Fintype.card_congr (diagonalIndex n)
  rw [Fintype.card_sum, Fintype.card_subtype_compl (fun p : Fin n × Fin n => p.1 = p.2),
    diag, Fintype.card_prod, Fintype.card_fin] at h
  exact h

theorem basis_index_card (anchor : Fin n) : Fintype.card (BasisIndex anchor) = n ^ 2 - 1 := by
  have away : Fintype.card (Away anchor) = n - 1 := by
    rw [Fintype.card_subtype_compl (· = anchor)]
    simp
  rw [Fintype.card_sum, Fintype.card_sum, away, ← Nat.add_assoc, upper_card_twice, pow_two]
  have npos : 0 < n := Nat.zero_lt_of_lt anchor.isLt
  have hmul : n ≤ n * n := by simpa only [Nat.mul_one] using Nat.mul_le_mul_left n npos
  omega

theorem su_dimension (anchor : Fin n) : Module.finrank ℝ (su n) = n ^ 2 - 1 := by
  let co : su n →ₗ[ℝ] (BasisIndex anchor → ℝ) :=
    LinearMap.pi (fun k => (coordinate anchor k).comp (su n).toSubmodule.subtype)
  have bij : Function.Bijective co := by
    constructor
    · intro a b eq
      apply Subtype.ext
      apply sub_eq_zero.mp
      apply coordinates_detect_zero anchor ((su n).sub_mem a.property b.property)
      intro k
      rw [map_sub, sub_eq_zero]
      exact congrFun eq k
    · intro c
      refine ⟨⟨∑ k, c k • basisVector anchor k, (su n).sum_mem fun k _ =>
        (su n).smul_mem _ (basis_mem_su anchor k)⟩, ?_⟩
      funext k
      exact coordinate_sum anchor c k
  rw [(LinearEquiv.ofBijective co bij).finrank_eq, Module.finrank_fintype_fun_eq_card,
    basis_index_card]

end
end QBDMathlib.Ch08

#print axioms QBDMathlib.Ch08.basis_mem_su
#print axioms QBDMathlib.Ch08.basis_completeness
#print axioms QBDMathlib.Ch08.upper_card_twice
#print axioms QBDMathlib.Ch08.basis_index_card
#print axioms QBDMathlib.Ch08.su_dimension
