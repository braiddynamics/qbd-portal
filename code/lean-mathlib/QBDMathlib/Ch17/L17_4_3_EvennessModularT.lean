module
public import QBDMathlib.Ch17.Defs
public import Mathlib.Analysis.Normed.Group.Tannery
public import Mathlib.Analysis.InnerProductSpace.Basic
public import Mathlib.Analysis.Normed.Ring.InfiniteSum
public import Mathlib.Analysis.SpecialFunctions.Complex.Log
@[expose] public section

open Filter
open scoped Topology

namespace QBDMathlib.Ch17

theorem gaussian_decay (a : ℝ) (ha : 0 < a) :
    Tendsto (fun y : ℝ => Real.exp (-y*a)) atTop (𝓝 0) := by
  apply Real.tendsto_exp_atBot.comp
  apply tendsto_atBot.mpr
  intro b
  filter_upwards [eventually_ge_atTop (-b/a)] with y hy
  have hm := (div_le_iff₀ ha).1 hy
  linarith

/-- Scale by the first nonzero shell, using a summable majorant for the scaled tail. -/
theorem gaussian_shell_uniqueness (a : ℕ → ℝ) (c : ℕ → ℂ)
    (ha : StrictMono a) (habs : Summable (fun j => ‖c j‖ * Real.exp (-a j)))
    (hzero : ∀ y : ℝ, 0 < y →
      (∑' j, c j * (Real.exp (-y * a j) : ℂ)) = 0) :
    ∀ j, c j = 0 := by
  classical
  by_contra h
  push Not at h
  let k := Nat.find h
  have hk : c k ≠ 0 := Nat.find_spec h
  have hprev (j : ℕ) (hj : j < k) : c j = 0 := by
    by_contra hn
    exact (not_le_of_gt hj) (Nat.find_min' h hn)
  let f (y : ℝ) (j : ℕ) := c j * (Real.exp (-y * (a j - a k)) : ℂ)
  let g (j : ℕ) : ℂ := if j = k then c k else 0
  have hlim (j : ℕ) : Tendsto (f · j) atTop (𝓝 (g j)) := by
    rcases lt_trichotomy j k with hj | rfl | hj
    · simp [f, g, hprev j hj, hj.ne]
    · simp [f, g]
    · have hd : 0 < a j - a k := sub_pos.mpr (ha hj)
      have hz := Complex.continuous_ofReal.continuousAt.tendsto.comp (gaussian_decay _ hd)
      have ht := (tendsto_const_nhds (x := c j)).mul hz
      simpa [f, g, hj.ne', Function.comp_def] using ht
  have hb : ∀ᶠ y : ℝ in atTop, ∀ j, ‖f y j‖ ≤
      Real.exp (a k) * (‖c j‖ * Real.exp (-a j)) := by
    filter_upwards [eventually_ge_atTop (1 : ℝ)] with y hy j
    by_cases hj : j < k
    · simp [f, hprev j hj]
    · have hd : 0 ≤ a j - a k := sub_nonneg.mpr (ha.monotone (Nat.le_of_not_gt hj))
      dsimp only [f]
      rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (Real.exp_pos _)]
      rw [mul_left_comm, ← Real.exp_add]
      apply mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr _) (norm_nonneg _)
      nlinarith [mul_nonneg (sub_nonneg.mpr hy) hd]
  have hs := tendsto_tsum_of_dominated_convergence (habs.mul_left (Real.exp (a k))) hlim hb
  have hg : (∑' j, g j) = c k := by simp [g]
  rw [hg] at hs
  have hz : ∀ᶠ y : ℝ in atTop, (∑' j, f y j) = 0 := by
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with y hy
    have he (j : ℕ) : f y j =
        (Real.exp (y * a k) : ℂ) * (c j * (Real.exp (-y * a j) : ℂ)) := by
      unfold f
      rw [mul_left_comm, ← Complex.ofReal_mul, ← Real.exp_add]
      congr 3
      ring
    rw [tsum_congr he, tsum_mul_left, hzero y hy, mul_zero]
  have he : (fun _ : ℝ => (0 : ℂ)) =ᶠ[atTop] fun y => ∑' j, f y j :=
    Filter.EventuallyEq.symm hz
  exact hk (tendsto_nhds_unique hs (tendsto_const_nhds.congr' he))

theorem phase_one_iff_even (a : ℝ) :
    Complex.exp ((Real.pi : ℂ) * Complex.I * a) = 1 ↔ ∃ n : ℤ, a = 2 * n := by
  rw [Complex.exp_eq_one_iff]
  have hπ : (Real.pi : ℂ) * Complex.I ≠ 0 :=
    mul_ne_zero (by exact_mod_cast Real.pi_ne_zero) Complex.I_ne_zero
  constructor
  · rintro ⟨n, hn⟩
    refine ⟨n, ?_⟩
    have he : (a : ℂ) = 2 * n := mul_left_cancel₀ hπ (by
      calc
        _ = (n : ℂ) * (2 * Real.pi * Complex.I) := hn
        _ = _ := by ring)
    exact_mod_cast he
  · rintro ⟨n, rfl⟩
    exact ⟨n, by push_cast; ring⟩

theorem modularT_shell_even (a : ℕ → ℝ) (m : ℕ → ℕ)
    (ha : StrictMono a) (hm : ∀ j, 0 < m j)
    (habs : Summable (fun j => ‖(m j : ℂ) *
      (Complex.exp ((Real.pi : ℂ) * Complex.I * a j) - 1)‖ * Real.exp (-(Real.pi * a j))))
    (hT : ∀ y : ℝ, 0 < y →
      (∑' j, (m j : ℂ) * (Complex.exp ((Real.pi : ℂ) * Complex.I * a j) - 1) *
        (Real.exp (-y * (Real.pi * a j)) : ℂ)) = 0) :
    ∀ j, ∃ n : ℤ, a j = 2 * n := by
  intro j
  have hz := gaussian_shell_uniqueness (fun j => Real.pi * a j)
    (fun j => (m j : ℂ) * (Complex.exp ((Real.pi : ℂ) * Complex.I * a j) - 1))
    (fun i j h => mul_lt_mul_of_pos_left (ha h) Real.pi_pos) habs hT j
  have hm' : (m j : ℂ) ≠ 0 := by exact_mod_cast (hm j).ne'
  exact (phase_one_iff_even _).mp (sub_eq_zero.mp ((mul_eq_zero.mp hz).resolve_left hm'))

def integralPairing (x : ℝ) : Prop := ∃ n : ℤ, x = n

theorem polarization_integral {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    (L : AddSubgroup V) (he : ∀ x ∈ L, ∃ n : ℤ, ‖x‖^2 = 2*n)
    (v w : V) (hv : v ∈ L) (hw : w ∈ L) : integralPairing (inner ℝ v w) := by
  obtain ⟨p, hp⟩ := he v hv
  obtain ⟨q, hq⟩ := he w hw
  obtain ⟨r, hr⟩ := he (v+w) (L.add_mem hv hw)
  refine ⟨r-p-q, ?_⟩
  push_cast
  linarith only [norm_add_sq_real v w, hp, hq, hr]

end QBDMathlib.Ch17
