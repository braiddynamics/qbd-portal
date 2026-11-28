import QBD.Ch04.Defs

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem cumulative_history_step_monotonicity {V : Type}
    (H_seq A_seq : Nat → (Edge V → Prop))
    (t : Nat)
    (h_step : ∀ t e, H_seq (t + 1) e ↔ H_seq t e ∨ A_seq t e) :
    HistoricalInclusion (H_seq t) (H_seq (t + 1)) := by
  intro e he
  rw [h_step t e]
  exact Or.inl he

theorem cumulative_history_add_monotonicity {V : Type}
    (H_seq A_seq : Nat → (Edge V → Prop))
    (h_step : ∀ t e, H_seq (t + 1) e ↔ H_seq t e ∨ A_seq t e)
    (t1 : Nat) (k : Nat) :
    HistoricalInclusion (H_seq t1) (H_seq (t1 + k)) := by
  intro e he
  induction k with
  | zero => exact he
  | succ n ih =>
    have h_one_step := cumulative_history_step_monotonicity H_seq A_seq (t1 + n) h_step
    exact h_one_step e ih

theorem cumulative_history_transitive_monotonicity {V : Type}
    (H_seq A_seq : Nat → (Edge V → Prop))
    (h_step : ∀ t e, H_seq (t + 1) e ↔ H_seq t e ∨ A_seq t e)
    (t1 t2 : Nat) (h_le : t1 ≤ t2) :
    HistoricalInclusion (H_seq t1) (H_seq t2) := by
  rcases Nat.le.dest h_le with ⟨k, rfl⟩
  exact cumulative_history_add_monotonicity H_seq A_seq h_step t1 k

theorem append_includes {N : Nat} (A New : History N) :
    HistoricalInclusion A (fun x => A x ∨ New x) := fun _ => Or.inl

theorem support_inclusion {N : Nat} {A B : History N} (h : HistoricalInclusion A B) :
    HistoricalInclusion (historySupport A) (historySupport B) :=
  fun _ ⟨w, hw, endpoint⟩ => ⟨w, h w hw, endpoint⟩

end QBD.Ch04

#print axioms QBD.Ch04.cumulative_history_step_monotonicity
#print axioms QBD.Ch04.cumulative_history_add_monotonicity
#print axioms QBD.Ch04.cumulative_history_transitive_monotonicity
#print axioms QBD.Ch04.append_includes
#print axioms QBD.Ch04.support_inclusion
