module

public import QBDMathlib.Ch09.L9_3_2_ComplexityOrdering
public import QBDMathlib.Ch09.L9_3_4_DecayTunneling
public import QBD.Ch09.L9_3_3_TopologicalProtection

@[expose] public section

namespace QBDMathlib.Ch09

noncomputable section

open QBD.Ch09

/-- Generation indices start at zero. The cutoff is imposed on the assigned
complexities, and the WKB bound applies to separately admitted escaping paths. -/
theorem generational_metastability {Diagram : Type} (isotopy : Setoid Diagram)
    (crossings : Diagram → Nat) (rewrite : Diagram → Diagram → Prop)
    (preserves : ∀ a b, rewrite a b → isotopy.r a b)
    (x l : Nat → ℝ) {wCross wLink massScale β A cutoff : ℝ}
    (hCross : 0 < wCross) (hLink : 0 < wLink) (hmass : 0 < massScale)
    (hβ : 0 < β) (hA : 0 < A)
    (hx : Monotone x) (hl : Monotone l)
    (hs : ∀ i < 2, x i < x (i + 1) ∨ l i < l (i + 1))
    {p ell hbar barrier Γ₀ : ℝ} (hp : 0 < p) (hell : 0 < ell) (hh : 0 < hbar)
    (hbarrier : 0 < barrier) (hΓ : 0 < Γ₀)
    (accepted₃ : generationCost wCross wLink (x 2) (l 2) ≤ cutoff)
    (rejected₄ : cutoff < generationCost wCross wLink (x 3) (l 3)) :
    let C i := generationCost wCross wLink (x i) (l i)
    let P c := A * Real.exp (-β * c)
    let κ := p * ell / hbar
    C 0 < C 1 ∧ C 1 < C 2 ∧ massScale * C 0 < massScale * C 1 ∧
    massScale * C 1 < massScale * C 2 ∧ P (C 1) < P (C 0) ∧ P (C 2) < P (C 1) ∧
    (∀ i, C i ≤ cutoff ↔ i < 3) ∧
    (∀ a b {m n}, MinimumCrossings isotopy crossings a m → MinimumCrossings isotopy crossings b n →
      n < m → ¬ RewritePath rewrite a b) ∧
    (∀ gap, barrier ≤ gap → Γ₀ * Real.exp (-barrierAction p (ell * gap) hbar) ^ 2 ≤
      Γ₀ * Real.exp (-2 * κ * barrier)) ∧ Γ₀ * Real.exp (-2 * κ * barrier) < Γ₀ := by
  dsimp
  have hc : Monotone (fun i => generationCost wCross wLink (x i) (l i)) := by
    intro i j hij
    exact add_le_add (mul_le_mul_of_nonneg_left (hx hij) hCross.le)
      (mul_le_mul_of_nonneg_left (hl hij) hLink.le)
  obtain ⟨h₀, h₁, hm₀, hm₁, hf₀, hf₁⟩ :=
    complexity_ordering hCross hLink hmass hβ hA
      (fun i => x i.val) (fun i => l i.val)
      ⟨hx (by decide), hx (by decide)⟩ ⟨hl (by decide), hl (by decide)⟩
      (hs 0 (by decide)) (hs 1 (by decide))
  obtain ⟨hκ, hFactor, hAnti⟩ := decay_tunneling hp hell hh
  refine ⟨h₀, h₁, hm₀, hm₁, hf₀, hf₁, ?_,
    fun _ _ {_ _} ha hb ht => no_smaller_crossings isotopy crossings preserves ha hb ht, ?_, ?_⟩
  · intro i
    constructor
    · intro hi
      by_contra! h
      exact (not_lt_of_ge ((hc h).trans hi)) rejected₄
    · intro hi
      exact (hc (Nat.le_of_lt_succ hi)).trans accepted₃
  · intro gap hg
    have hf := hFactor gap 0
    rw [sub_zero] at hf
    rw [hf]
    exact mul_le_mul_of_nonneg_left (hAnti.antitone hg) hΓ.le
  · have he : Real.exp (-2 * (p * ell / hbar) * barrier) < 1 := by
      apply Real.exp_lt_one_iff.mpr
      exact mul_neg_of_neg_of_pos (by linarith) hbarrier
    simpa using mul_lt_mul_of_pos_left he hΓ

end

end QBDMathlib.Ch09
