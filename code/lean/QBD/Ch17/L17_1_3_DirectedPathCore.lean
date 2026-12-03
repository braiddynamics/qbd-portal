module
public import QBD.Ch17.Defs
@[expose] public section

namespace QBD.Ch17

theorem pathAction_minimizer_iff (μ : Nat) (hμ : 0 < μ) (p : DirectedPath edge s t) :
    (∀ q : DirectedPath edge s t, pathAction μ p ≤ pathAction μ q) ↔
      ∀ q : DirectedPath edge s t, p.length ≤ q.length := by
  simp only [pathAction, Nat.mul_le_mul_left_iff hμ]

theorem shortest_path_exists (p : DirectedPath edge s t) :
    ∃ shortest : DirectedPath edge s t, ∀ q : DirectedPath edge s t,
      shortest.length ≤ q.length := by
  suffices h : ∀ n, ∀ q : DirectedPath edge s t, q.length = n →
      ∃ shortest : DirectedPath edge s t, ∀ r : DirectedPath edge s t,
        shortest.length ≤ r.length from h p.length p rfl
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro q hq
    by_cases h : ∃ r : DirectedPath edge s t, r.length < n
    · obtain ⟨r, hr⟩ := h
      exact ih r.length hr r rfl
    · refine ⟨q, fun r => ?_⟩
      rw [hq]
      exact Nat.le_of_not_gt (fun hr => h ⟨r, hr⟩)

theorem pathAction_eq_iff (μ : Nat) (hμ : 0 < μ) (p q : DirectedPath edge s t) :
    pathAction μ p = pathAction μ q ↔ p.length = q.length := by
  simp only [pathAction, Nat.mul_left_cancel_iff hμ]

theorem diamond_square : diamondMul diamond diamond .s .t = 2 := rfl

theorem diamond_cube : diamondMul (diamondMul diamond diamond) diamond = fun _ _ => 0 := by
  funext i j
  cases i <;> cases j <;> rfl

end QBD.Ch17
