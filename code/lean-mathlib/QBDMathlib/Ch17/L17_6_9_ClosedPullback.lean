module

public import QBDMathlib.Ch17.MarkedNetworkDefs

@[expose] public section

namespace QBDMathlib.Ch17.Marked
open Matrix
noncomputable section

variable {q : ℝ} (h₀ : 0 ≤ q) (h₁ : q ≤ 1)

def kernel {q : ℝ} (h₀ : 0 ≤ q) (h₁ : q ≤ 1) : Table Input Label where
  p := weight q
  nonneg g y := by
    cases g <;> cases y <;> simp [weight, a, b] <;> split <;> positivity
  row g := by
    cases g <;> simp [Fintype.sum_sum_type, Fintype.sum_option, weight, a, b, Slot]; ring

variable (D : Type*) [Fintype D] [DecidableEq D]

def lift (loc : Holder) :=
  tableEvents (D := D) (kernel h₀ h₁) (fun g => height (.inl g)) loc

theorem protected_lift (loc : Holder) :
    Compatible (kernel h₀ h₁) (lift h₀ h₁ D loc).branches :=
  table_lift _ _ _

def sector (c : Bool) : Operator (Input × D) :=
  diagonal fun x => if closed (.inl x.1) = c then 1 else 0

def pull (loc : Holder) (f : Label → ℂ) : Operator (Input × D) :=
  ∑ y, f y • effect (lift h₀ h₁ D loc).branches y

theorem pull_entry (loc : Holder) (f : Label → ℂ) (x z : Input × D) :
    pull h₀ h₁ D loc f x z =
      if x = z then ∑ y, f y * (weight q x.1 y : ℂ) else 0 := by
  rcases x with ⟨g,i⟩
  rcases z with ⟨t,j⟩
  rw [pull, Matrix.sum_apply]
  have entry (y : Label) :
      effect (lift h₀ h₁ D loc).branches y (g,i) (t,j) =
      (if g = t then (weight q t y : ℂ) • (1 : Operator D) else 0 : Operator D) i j := by
    change inputBlock (effect _ _) g t i j = _
    rw [effect_block]
    unfold lift tableEvents
    rw [spectator_gram]
    have hn : 0 ≤ weight q t y := (kernel h₀ h₁).nonneg t y
    simp [eventMass, Complex.normSq_ofReal, kernel, Real.mul_self_sqrt hn]
  simp only [Matrix.smul_apply, entry, smul_eq_mul]
  by_cases hg : g = t
  · subst t
    by_cases hi : i = j <;> simp [hi]
  · simp [hg]

def indicator (y : Label) : ℂ := if closed y then 1 else 0

theorem closed_pullback (loc : Holder) :
    pull h₀ h₁ D loc indicator = (1 - (q : ℂ)) • sector D true + sector D false := by
  ext x z
  rw [pull_entry]
  by_cases hx : x = z
  · subst z
    rcases x with ⟨g,i⟩
    cases g <;> simp [sector, indicator, Fintype.sum_sum_type, Fintype.sum_option,
      weight, closed, a, apply_ite Complex.ofReal]
  · simp [hx, sector]

end
end QBDMathlib.Ch17.Marked
