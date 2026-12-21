module

public import QBDMathlib.Ch08.L8_2_4_OffDiagonalPropagation
public import QBDMathlib.Ch08.L8_2_5_BasisIndependence

@[expose] public section

namespace QBDMathlib.Ch08

/-- A real scalar costs no bracket depth. A bracket costs one level above both inputs. -/
inductive AtDepth (n : Nat) : Nat → CMat n → Prop where
  | seed : a ∈ adjacentGeneratorFamily n → AtDepth n 0 a
  | raise : AtDepth n d a → AtDepth n (d + 1) a
  | smul (r : ℝ) : AtDepth n d a → AtDepth n d (r • a)
  | comm : AtDepth n d a → AtDepth n d b → AtDepth n (d + 1) (bracket a b)

theorem AtDepth.mono (existing : AtDepth n d a) (le : d ≤ e) : AtDepth n e a := by
  induction le with
  | refl => exact existing
  | step _ ih => exact .raise ih

theorem AtDepth.mem_generated (depth : AtDepth n d a) : a ∈ generated n := by
  induction depth with
  | seed h => exact LieSubalgebra.subset_lieSpan h
  | raise _ ih => exact ih
  | smul r _ ih => exact (generated n).smul_mem r ih
  | comm _ _ ia ib => rw [bracket_eq_lie]; exact (generated n).lie_mem ia ib

theorem off_diagonal_depth {i j : Fin n} (ij : i < j) :
    AtDepth n (j.val - i.val) (F i j) ∧ AtDepth n (j.val - i.val) (S i j) := by
  apply adjacent_interval_induction (P := fun a b =>
    AtDepth n (b.val - a.val) (F a b) ∧ AtDepth n (b.val - a.val) (S a b)) _ _ ij
  · intro k
    change AtDepth n (k.val + 1 - k.val) _ ∧ AtDepth n (k.val + 1 - k.val) _
    rw [show k.val + 1 - k.val = 1 by omega]
    have s : AtDepth n 0 (S (adjacentLeft k) (adjacentRight k)) := .seed (.inl ⟨k,rfl⟩)
    have h : AtDepth n 0 (H (adjacentLeft k) (adjacentRight k)) := .seed (.inr ⟨k,rfl⟩)
    have both := AtDepth.comm s h
    rw [quadrature_generation (adjacent_order k).ne] at both
    exact ⟨by simpa [smul_smul] using AtDepth.smul (1 / 2 : ℝ) both, .raise s⟩
  · intro a b c ab bc left right
    have hab : a.val < b.val := ab
    have hbc : b.val < c.val := bc
    let d := c.val - a.val - 1
    have upper₁ : b.val - a.val ≤ d := by dsimp [d]; omega
    have upper₂ : c.val - b.val ≤ d := by dsimp [d]; omega
    have hf := AtDepth.comm (left.1.mono upper₁) (right.1.mono upper₂)
    have hs := AtDepth.comm (left.1.mono upper₁) (right.2.mono upper₂)
    rw [bracket_FF ab.ne (ab.trans bc).ne bc.ne] at hf
    rw [bracket_FS ab.ne (ab.trans bc).ne bc.ne] at hs
    have dEq : d + 1 = c.val - a.val := by dsimp [d]; omega
    rw [dEq] at hf hs
    exact ⟨hf, hs⟩

theorem bounded_commutator_depth (anchor : Fin n) (k : BasisIndex anchor) :
    AtDepth n n (basisVector anchor k) := by
  rcases k with p | (p | i)
  · exact (off_diagonal_depth p.property).1.mono (by have h := p.val.2.isLt; omega)
  · exact (off_diagonal_depth p.property).2.mono (by have h := p.val.2.isLt; omega)
  · change AtDepth n n (H i.val anchor)
    have diagonal {a b : Fin n} (ab : a < b) : AtDepth n n (H a b) := by
      obtain ⟨f,s⟩ := off_diagonal_depth ab
      have h := AtDepth.comm f s
      rw [diagonal_generation ab.ne] at h
      have halved : AtDepth n (b.val - a.val + 1) (H a b) := by
        simpa [smul_smul] using AtDepth.smul (1 / 2 : ℝ) h
      exact halved.mono (by have bound := b.isLt; omega)
    rcases lt_or_gt_of_ne i.property with lt | gt
    · exact diagonal lt
    · have h : H i.val anchor = -H anchor i.val := by simp [H, Z, smul_sub]
      rw [h]
      simpa using AtDepth.smul (-1 : ℝ) (diagonal gt)

end QBDMathlib.Ch08

#print axioms QBDMathlib.Ch08.AtDepth.mem_generated
#print axioms QBDMathlib.Ch08.off_diagonal_depth
#print axioms QBDMathlib.Ch08.bounded_commutator_depth
