module
public import QBD.Ch17.Defs
@[expose] public section

namespace QBD.Ch17

theorem cliffordDim_table :
    (List.range 8).map (fun n => cliffordDim (n + 1)) = [1, 2, 4, 4, 8, 8, 8, 8] := rfl

theorem cliffordDim_period (N : Nat) (hN : 0 < N) :
    cliffordDim (N + 8) = 16 * cliffordDim N := by
  have h₁ : (N + 8 - 1) / 8 = (N - 1) / 8 + 1 := by omega
  have h₂ : (N + 8 - 1) % 8 = (N - 1) % 8 := by omega
  simp only [cliffordDim, ite_eq_right (by omega : N + 8 ≠ 0), ite_eq_right (by omega : N ≠ 0),
    h₁, h₂, Nat.pow_succ]
  rw [Nat.mul_left_comm, ← Nat.mul_assoc]

theorem cliffordDim_growth (N : Nat) (hN : 0 < N) :
    N ≤ cliffordDim N ∧ (9 ≤ N → N < cliffordDim N) := by
  induction N using Nat.strongRecOn with
  | ind N ih =>
    by_cases h : N ≤ 8
    · obtain rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl :
        N = 1 ∨ N = 2 ∨ N = 3 ∨ N = 4 ∨ N = 5 ∨ N = 6 ∨ N = 7 ∨ N = 8 := by omega
      all_goals decide
    · have hp : 0 < N - 8 := by omega
      have he : N - 8 + 8 = N := by omega
      have hb := (ih (N - 8) (by omega) hp).1
      have hr := cliffordDim_period (N - 8) hp
      rw [he] at hr
      omega

theorem cliffordDim_saturation (N : Nat) (hN : 0 < N) :
    cliffordDim N = N ↔ N = 1 ∨ N = 2 ∨ N = 4 ∨ N = 8 := by
  by_cases h : N ≤ 8
  · obtain rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl :
        N = 1 ∨ N = 2 ∨ N = 3 ∨ N = 4 ∨ N = 5 ∨ N = 6 ∨ N = 7 ∨ N = 8 := by omega
    all_goals decide
  · have := (cliffordDim_growth N hN).2 (by omega)
    omega

/-- The central node is none, and each outer node is a leg of type Fin 3. -/
def extendLegPermutation (p q : Fin 3 → Fin 3) : (Option (Fin 3) → Option (Fin 3)) ×
    (Option (Fin 3) → Option (Fin 3)) := (Option.map p, Option.map q)

theorem extendLegPermutation_inverses (p q : Fin 3 → Fin 3)
    (hp : ∀ i, q (p i) = i) (hq : ∀ i, p (q i) = i) :
    (∀ i, (extendLegPermutation p q).2 ((extendLegPermutation p q).1 i) = i) ∧
    (∀ i, (extendLegPermutation p q).1 ((extendLegPermutation p q).2 i) = i) := by
  constructor <;> intro i <;> cases i <;> simp [extendLegPermutation, hp, hq]

/-- The six permutations, listed by their images of the three legs. -/
def legOrders : List (Nat × Nat × Nat) :=
  [(0, 1, 2), (0, 2, 1), (1, 0, 2), (1, 2, 0), (2, 0, 1), (2, 1, 0)]

theorem legOrders_exact (a b c : Nat) :
    (a, b, c) ∈ legOrders ↔ a < 3 ∧ b < 3 ∧ c < 3 ∧ a ≠ b ∧ a ≠ c ∧ b ≠ c := by
  simp only [legOrders, List.mem_cons, List.not_mem_nil, or_false, Prod.mk.injEq]
  omega

theorem legOrders_count : legOrders.Nodup ∧ legOrders.length = 6 := by decide

theorem centerFixing_restrict (f : Option (Fin 3) → Option (Fin 3))
    (hf : ∀ x y, f x = f y → x = y) (hc : f none = none) :
    ∃ p : Fin 3 → Fin 3, f = Option.map p := by
  have hs (i : Fin 3) : (f (some i)).isSome = true := by
    cases h : f (some i) with
    | none =>
      have := hf (some i) none (h.trans hc.symm)
      contradiction
    | some j => rfl
  refine ⟨fun i => (f (some i)).get (hs i), ?_⟩
  funext x
  cases x with
  | none => exact hc
  | some i =>
    cases h : f (some i) with
    | none =>
      have hi := hs i
      rw [h] at hi
      contradiction
    | some j => simp [h]

end QBD.Ch17
