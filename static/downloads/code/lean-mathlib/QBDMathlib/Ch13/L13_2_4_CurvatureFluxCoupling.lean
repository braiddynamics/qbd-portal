module

public import QBDMathlib.Ch13.L13_1_3_GlobalStationarity

@[expose] public section

open scoped BigOperators

namespace QBDMathlib.Ch13

open QBD.Ch11 QBDMathlib.Ch11

variable {V Ω : Type} [Fintype Ω]

/-- The action difference between the occupied and empty configurations of one
slot, with all other occupations held fixed. -/
def slotAction (S₀ S₁ : ℝ) (occupied : Bool) : ℝ :=
  if occupied then S₁ else S₀

theorem slot_action_increment (S₀ S₁ : ℝ) (before after : Bool) :
    slotAction S₀ S₁ after - slotAction S₀ S₁ before =
      (S₁ - S₀) * (indicator after - indicator before) := by
  cases before <;> cases after <;> simp [slotAction, indicator]

theorem mean_slot_action_variation (tick : SlotTick V Ω) (a b : V) (S₀ S₁ : ℝ) :
    expectation tick.law (fun ω =>
      slotAction S₀ S₁ (tick.after ω a b) - slotAction S₀ S₁ (tick.before ω a b)) =
      (S₁ - S₀) * stressEnergy tick a b := by
  rw [stressEnergy_eq_expected_increment]
  simp only [slot_action_increment, expectation, Finset.mul_sum]
  exact Finset.sum_congr rfl fun _ _ => by ring

theorem mean_slot_action_variation_varying_environment (tick : SlotTick V Ω)
    (a b : V) (S₀ S₁ : Ω → ℝ) :
    expectation tick.law (fun ω =>
      slotAction (S₀ ω) (S₁ ω) (tick.after ω a b) -
        slotAction (S₀ ω) (S₁ ω) (tick.before ω a b)) =
      expectation tick.law (fun ω => (S₁ ω - S₀ ω) *
        (indicator (!tick.before ω a b && tick.after ω a b) -
          indicator (tick.before ω a b && !tick.after ω a b))) := by
  congr 1
  funext ω
  exact (slot_action_increment _ _ _ _).trans
    (congrArg ((S₁ ω - S₀ ω) * ·) (occupation_increment _ _))

theorem skewCurrent_swap (tick : SlotTick V Ω) (a b : V) :
    skewCurrent tick b a = -skewCurrent tick a b := by
  unfold skewCurrent
  ring

variable [Fintype V]

theorem einsteinTensor_eq_half_transport_deficit (G : CausalGraph V) (a b : V) (hne : a ≠ b) :
    einsteinTensor G a b =
      (1 / 2) * (1 - W1 (graphCost G) (causalDistribution G a) (causalDistribution G b)) := by
  classical
  simp only [einsteinTensor, ite_eq_right hne]
  split
  · rename_i hab
    have hd : graphCost G a b = 1 := by
      simp [graphCost, G.distance_adj (Or.inl hab)]
    simp [curvature, hd]
  · rfl

theorem einsteinTensor_symm (G : CausalGraph V) (a b : V) :
    einsteinTensor G b a = einsteinTensor G a b := by
  by_cases hab : a = b
  · subst b
    rfl
  have hd (u v : V) : graphCost G u v = graphCost G v u := by
    simp only [graphCost, G.distance_symm u v]
  rw [einsteinTensor_eq_half_transport_deficit G b a (fun h => hab h.symm),
    einsteinTensor_eq_half_transport_deficit G a b hab,
    W1_symm (causalDistribution G b) (causalDistribution G a) (graphCost G)
    (fun _ _ => Nat.cast_nonneg _) hd]

/-- The constitutive comparison identifies the geometric and source responses
to each independent slot perturbation. Unit probes extract its coefficients. -/
theorem curvature_flux_coupling (G : CausalGraph V) (tick : SlotTick V Ω) (κ : ℝ)
    (hresponse : ∀ v : V → V → ℝ,
      (∀ a b, ¬ tick.potential a b → v a b = 0) →
      ∑ a, ∑ b, v a b * einsteinTensor G a b =
        κ * (∑ a, ∑ b, v a b * stressEnergy tick a b)) :
    ∀ a b, tick.potential a b → einsteinTensor G a b = κ * stressEnergy tick a b := by
  classical
  intro a b hab
  let probe : V → V → ℝ := fun x y => if x = a then (if y = b then 1 else 0) else 0
  have hs (x y : V) (h : ¬ tick.potential x y) : probe x y = 0 := by
    by_cases hx : x = a
    · subst x
      have hy : y ≠ b := fun he => h (by simpa only [he] using hab)
      simp [probe, hy]
    · simp [probe, hx]
  simpa [probe, Finset.sum_ite_eq', apply_ite] using hresponse probe hs

end QBDMathlib.Ch13
