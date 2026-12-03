module

public import Mathlib.Analysis.SpecialFunctions.Exp
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
public import Mathlib.Tactic

@[expose] public section

namespace QBDMathlib.Ch09

noncomputable section

def barrierAction (p length hbar : ℝ) : ℝ := p * length / hbar

theorem two_short_paths_obstruction {Path : Type*} [DecidableEq Path]
    {p q : Path} (hpq : p ≠ q) :
    ({p, q} : Finset Path).card = 2 ∧ 1 < ({p, q} : Finset Path).card := by
  have h : ({p, q} : Finset Path).card = 2 := by simp [Finset.card_insert_of_notMem, hpq]
  exact ⟨h, by omega⟩

theorem constant_barrier_wkb (m Vb E ell hbar xi ΔC : ℝ) :
    (1 / hbar) * (∫ _ in xi..(xi + ell * ΔC), Real.sqrt (2 * m * (Vb - E))) =
      (Real.sqrt (2 * m * (Vb - E)) * ell / hbar) * ΔC ∧
    (Real.sqrt (2 * m * (Vb - E)) * ell / hbar) * ΔC =
      barrierAction (Real.sqrt (2 * m * (Vb - E))) (ell * ΔC) hbar := by
  rw [intervalIntegral.integral_const]
  constructor <;> simp only [barrierAction, smul_eq_mul, div_eq_mul_inv] <;> ring

theorem decay_tunneling {p ell hbar : ℝ} (hp : 0 < p) (hell : 0 < ell) (hh : 0 < hbar) :
    let κ := p * ell / hbar
    0 < κ ∧
    (∀ peak initial : ℝ,
      Real.exp (-barrierAction p (ell * (peak - initial)) hbar) ^ 2 =
        Real.exp (-2 * κ * (peak - initial))) ∧
    StrictAnti (fun gap : ℝ => Real.exp (-2 * κ * gap)) := by
  dsimp
  have hκ : 0 < p * ell / hbar := by positivity
  refine ⟨hκ, ?_, ?_⟩
  · intro peak initial
    rw [pow_two, ← Real.exp_add]
    congr 1
    unfold barrierAction
    ring
  · intro a b hab
    apply Real.exp_lt_exp.mpr
    exact mul_lt_mul_of_neg_left hab (by linarith)

end

end QBDMathlib.Ch09
