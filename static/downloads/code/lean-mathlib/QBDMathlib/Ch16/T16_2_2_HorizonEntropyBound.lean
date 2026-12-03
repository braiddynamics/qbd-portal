module

public import QBDMathlib.Ch16.L16_2_3_VacuumIncompressibility
public import QBDMathlib.Ch16.L16_2_5_ShellVolumeCapacity
public import QBDMathlib.Ch16.L16_2_7_CalibratedPlaquetteEntropy

@[expose] public section

namespace QBDMathlib.Ch16
open MeasureTheory Set
open scoped BigOperators Interval

/-- Entropy in units of Boltzmann's constant, indexed by the allowed states. -/
theorem horizon_entropy_bound {r Dhor N : ℕ} {A ℓ : ℝ}
    (hℓ : 0 < ℓ) (hA : A = 4 * ℓ ^ 2 * N * Real.log 2)
    (hcap : r ≤ Dhor) (hbinary : Dhor ≤ 2 ^ N)
    (p : Fin r → ℝ) (hp : ∀ i, 0 ≤ p i) (hn : ∑ i, p i = 1) :
    shannonEntropy p ≤ A / (4 * ℓ ^ 2) ∧
      (shannonEntropy p = A / (4 * ℓ ^ 2) ↔
        r = 2 ^ N ∧ ∀ i, p i = ((2 : ℝ) ^ N)⁻¹) := by
  have hr : 0 < r := by
    by_contra! h
    have : r = 0 := by omega
    subst r
    simp at hn
  have hr' : (0 : ℝ) < r := by exact_mod_cast hr
  have hArea : Real.log ((2 : ℝ) ^ N) = A / (4 * ℓ ^ 2) := by
    rw [Real.log_pow]
    exact (binary_plaquette_entropy N hℓ hA).2
  have hdim : r ≤ 2 ^ N := hcap.trans hbinary
  have hlog : Real.log r ≤ A / (4 * ℓ ^ 2) := by
    rw [← hArea]
    exact Real.log_le_log hr' (by exact_mod_cast hdim)
  obtain ⟨hbound, huniform⟩ := entropy_cap p hp hn
  refine ⟨hbound.trans hlog, ?_⟩
  constructor
  · intro he
    have hflat : shannonEntropy p = Real.log r := le_antisymm hbound (he.symm ▸ hlog)
    have hrEq : r = 2 ^ N := by
      by_contra hne
      have hlt : r < 2 ^ N := lt_of_le_of_ne hdim hne
      have hstrict := Real.log_lt_log hr' (show (r : ℝ) < (2 : ℝ) ^ N by exact_mod_cast hlt)
      rw [hArea, ← he, hflat] at hstrict
      exact (lt_irrefl _) hstrict
    refine ⟨hrEq, fun i => ?_⟩
    simpa [hrEq] using huniform.mp hflat i
  · rintro ⟨hrEq, hflat⟩
    rw [huniform.mpr (fun i => by simpa [hrEq] using hflat i)]
    simpa [hrEq] using hArea

theorem moving_shell_flux_bound {α : Type*} [MeasurableSpace α] (μ : Measure α)
    [IsFiniteMeasure μ] (s : α → ℝ) (smax : ℝ) (hs : ∀ x, 0 ≤ s x ∧ s x ≤ smax)
    (S production Φin Φout : ℝ → ℝ) {t₀ t₁ : ℝ}
    (hfinal : S t₁ = ∫ x, s x ∂μ)
    (hderiv : ∀ t ∈ uIcc t₀ t₁, HasDerivAt S (production t + Φin t - Φout t) t)
    (hint : IntervalIntegrable (fun t => Φin t - Φout t + production t) volume t₀ t₁) :
    (∫ t in t₀..t₁, (Φin t - Φout t + production t)) ≤ smax * μ.real univ - S t₀ := by
  rw [← shell_balance S production Φin Φout hderiv hint, hfinal]
  exact sub_le_sub_right (shell_density_capacity μ s smax hs) _

end QBDMathlib.Ch16
