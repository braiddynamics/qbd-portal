module
public import QBDMathlib.Ch17.Defs
public import Mathlib.LinearAlgebra.CliffordAlgebra.EvenEquiv
public import Mathlib.Logic.Equiv.Option
public import Mathlib.Data.Fintype.Perm
@[expose] public section

namespace QBDMathlib.Ch17

open CliffordAlgebra QBD.Ch17

noncomputable section

def evenCliffordEquiv {V : Type*} [AddCommGroup V] [Module ℝ V]
    (Q : QuadraticForm ℝ V) :
    CliffordAlgebra.even (CliffordAlgebra.EquivEven.Q' Q) ≃ₐ[ℝ] CliffordAlgebra Q :=
  (CliffordAlgebra.equivEven Q).symm

theorem even_generator_square {A : Type*} [Ring A] (ei eN : A)
    (hi : ei * ei = -1) (hN : eN * eN = -1) (h : eN * ei = -(ei * eN)) :
    (ei * eN) * (ei * eN) = -1 := by
  calc
    (ei * eN) * (ei * eN) = ei * (eN * ei) * eN := by noncomm_ring
    _ = -(ei * ei) * (eN * eN) := by rw [h]; noncomm_ring
    _ = -1 := by simp [hi, hN]

theorem even_generators_anticommute {A : Type*} [Ring A] (ei ej eN : A)
    (hN : eN * eN = -1) (hi : eN * ei = -(ei * eN)) (hj : eN * ej = -(ej * eN))
    (hij : ei * ej + ej * ei = 0) :
    (ei * eN) * (ej * eN) + (ej * eN) * (ei * eN) = 0 := by
  have pair (x y : A) (hy : eN * y = -(y * eN)) : (x * eN) * (y * eN) = x*y := by
    calc
      (x * eN) * (y * eN) = x * (eN*y) * eN := by noncomm_ring
      _ = -(x*y) * (eN*eN) := by rw [hy]; noncomm_ring
      _ = x*y := by simp [hN]
  rw [pair ei ej hj, pair ej ei hi, hij]

theorem spinor_vector_saturation (N : ℕ) (hN : 0 < N) :
    cliffordDim N = N ↔ N = 1 ∨ N = 2 ∨ N = 4 ∨ N = 8 :=
  cliffordDim_saturation N hN

def D4CenterStabilizer : Subgroup (Equiv.Perm (Option (Fin 3))) where
  carrier := {p | p none = none}
  one_mem' := rfl
  mul_mem' {p q} hp hq := by change p (q none) = none; rw [show q none = none from hq]; exact hp
  inv_mem' {p} hp := by
    change p.symm none = none
    apply p.injective
    simpa using (show p none = none from hp).symm

/-- The star edges of the D₄ diagram join the centre to each of the three legs. -/
def D4Adjacent (x y : Option (Fin 3)) : Prop :=
  (x = none ∧ y ≠ none) ∨ (y = none ∧ x ≠ none)

theorem triality_preserves_edges (p : D4CenterStabilizer) (x y : Option (Fin 3)) :
    D4Adjacent (p.1 x) (p.1 y) ↔ D4Adjacent x y := by
  have h : p.1 none = none := p.2
  have he (z : Option (Fin 3)) : p.1 z = none ↔ z = none := by
    nth_rw 1 [← h]
    exact p.1.injective.eq_iff
  simp only [D4Adjacent, ne_eq, he]

def trialityEquiv : Equiv.Perm (Fin 3) ≃* D4CenterStabilizer where
  toFun p := ⟨Equiv.optionCongr p, rfl⟩
  invFun p := Equiv.removeNone p.1
  left_inv p := Equiv.removeNone_optionCongr p
  right_inv p := by
    apply Subtype.ext
    apply Equiv.ext
    intro x
    cases x with
    | none => exact (show p.1 none = none from p.2).symm
    | some i =>
      change some (Equiv.removeNone p.1 i) = p.1 (some i)
      apply Equiv.removeNone_some
      cases he : p.1 (some i) with
      | none =>
        have hc := p.1.injective (he.trans (show p.1 none = none from p.2).symm)
        cases hc
      | some j => exact ⟨j, rfl⟩
  map_mul' p q := by
    apply Subtype.ext
    exact Equiv.ext fun x => by cases x <;> rfl

theorem triality_order : Nat.card D4CenterStabilizer = 6 := by
  rw [← Nat.card_congr trialityEquiv.toEquiv, Nat.card_eq_fintype_card, Fintype.card_perm]
  decide

end

end QBDMathlib.Ch17
