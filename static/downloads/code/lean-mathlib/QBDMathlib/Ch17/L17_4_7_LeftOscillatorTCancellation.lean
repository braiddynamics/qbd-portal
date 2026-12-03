module
public import QBDMathlib.Ch17.L17_4_6_EisensteinIdentification
public import Mathlib.NumberTheory.ModularForms.DedekindEta
@[expose] public section

open Complex

namespace QBDMathlib.Ch17

noncomputable section

def etaPhase : ℂ := exp (2 * Real.pi * I / 24)

theorem etaPhase_pow24 : etaPhase ^ 24 = 1 := by
  unfold etaPhase
  rw [← exp_nat_mul]
  push_cast
  rw [show (24 : ℂ) * (2 * Real.pi * I / 24) = 2 * Real.pi * I by ring,
    exp_two_pi_mul_I]

theorem etaPhase_pow12 : etaPhase ^ 12 = -1 := by
  unfold etaPhase
  rw [← exp_nat_mul]
  push_cast
  rw [show (12 : ℂ) * (2 * Real.pi * I / 24) = Real.pi * I by ring,
    exp_pi_mul_I]

theorem eta_translation (z : ℂ) : ModularForm.eta (z+1) = etaPhase * ModularForm.eta z := by
  have hp : (fun n : ℕ => 1 - ModularForm.eta_q n (z+1)) =
      fun n => 1 - ModularForm.eta_q n z := by
    funext n
    rw [ModularForm.eta_q_eq_pow, ModularForm.eta_q_eq_pow,
      mul_add, mul_one, exp_add, exp_two_pi_mul_I, mul_one]
  rw [ModularForm.eta, ModularForm.eta, hp]
  unfold Function.Periodic.qParam etaPhase
  push_cast
  rw [mul_add, mul_one, add_div, exp_add]
  ring

theorem left_oscillator_T (E4 : ℂ → ℂ) (hT : ∀ z, E4 (z+1) = E4 z) (z : ℂ) :
    E4 (z+1)^2 / ModularForm.eta (z+1)^24 = E4 z^2 / ModularForm.eta z^24 := by
  rw [hT, eta_translation, mul_pow, etaPhase_pow24, one_mul]

end

end QBDMathlib.Ch17
