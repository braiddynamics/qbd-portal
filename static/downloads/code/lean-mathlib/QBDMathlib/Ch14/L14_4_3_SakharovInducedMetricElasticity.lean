module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Linarith

@[expose] public section

namespace QBDMathlib.Ch14

noncomputable def sakharovNewton (c hbar s₃ a₃ : ℝ) : ℝ := c^3 * a₃ / (4 * hbar * s₃)
noncomputable def einsteinCoupling (c G : ℝ) : ℝ := 8 * Real.pi * G / c^4
noncomputable def benchmarkNewton (c hbar ell rho : ℝ) : ℝ := c^3 * ell^2 / (4 * hbar * rho)

theorem sakharov_matching {kB N₃ hbar G c s₃ a₃ : ℝ}
    (hk : 0 < kB) (hn : 0 < N₃) (hh : 0 < hbar) (hG : 0 < G) (hs : 0 < s₃) :
    kB * s₃ * N₃ = (kB * c^3 / (4 * hbar * G)) * a₃ * N₃ ↔
      G = sakharovNewton c hbar s₃ a₃ := by
  unfold sakharovNewton
  rw [show kB * c^3 / (4 * hbar * G) * a₃ * N₃ =
      kB * c^3 * a₃ * N₃ / (4 * hbar * G) by ring]
  constructor
  · intro h
    apply (eq_div_iff (by positivity : 4 * hbar * s₃ ≠ 0)).2
    have h' := (eq_div_iff (by positivity : 4 * hbar * G ≠ 0)).1 h
    have h'': (kB * N₃) * (G * (4 * hbar * s₃)) = (kB * N₃) * (c^3*a₃) := by
      linear_combination h'
    exact mul_left_cancel₀ (mul_ne_zero hk.ne' hn.ne') h''
  · intro h
    have h' := (eq_div_iff (by positivity : 4 * hbar * s₃ ≠ 0)).1 h
    apply (eq_div_iff (by positivity : 4 * hbar * G ≠ 0)).2
    linear_combination (kB * N₃) * h'

theorem sakharov_area_normalizations {c hbar ell rho : ℝ}
    (hh : 0 < hbar) (hr : 0 < rho) :
    sakharovNewton c hbar (1/4) (ell^2 / (4 * rho)) = benchmarkNewton c hbar ell rho ∧
    sakharovNewton c hbar (1/4) (ell^2 / rho) = 4 * benchmarkNewton c hbar ell rho := by
  constructor <;> unfold sakharovNewton benchmarkNewton <;> field_simp

theorem sakharov_benchmark {c hbar ell rho : ℝ} (hc : 0 < c) (hh : 0 < hbar)
    (he : 0 < ell) (hr : 0 < rho) :
    0 < benchmarkNewton c hbar ell rho ∧ 0 < einsteinCoupling c (benchmarkNewton c hbar ell rho) ∧
    einsteinCoupling c (benchmarkNewton c hbar ell rho) = 2 * Real.pi * ell^2 / (hbar * c * rho) ∧
    hbar * benchmarkNewton c hbar ell rho / c^3 = ell^2 / (4 * rho) := by
  have hpi := Real.pi_pos
  unfold benchmarkNewton einsteinCoupling
  refine ⟨by positivity, by positivity, ?_, ?_⟩
  · field_simp
    ring
  · field_simp

theorem benchmarkNewton_strictMono_ell {c hbar rho : ℝ} (hc : 0 < c)
    (hh : 0 < hbar) (hr : 0 < rho) :
    StrictMonoOn (fun ell => benchmarkNewton c hbar ell rho) (Set.Ioi 0) := by
  intro x hx y hy hxy
  unfold benchmarkNewton
  exact div_lt_div_of_pos_right
    (mul_lt_mul_of_pos_left (by nlinarith [mul_pos (show 0 < x + y from add_pos hx hy) (sub_pos.mpr hxy)])
      (pow_pos hc _)) (by positivity)

theorem benchmarkNewton_strictAnti_rho {c hbar ell : ℝ} (hc : 0 < c)
    (hh : 0 < hbar) (he : 0 < ell) :
    StrictAntiOn (benchmarkNewton c hbar ell) (Set.Ioi 0) := by
  intro x hx y _ hxy
  apply div_lt_div_of_pos_left (by positivity)
  · exact mul_pos (by positivity) hx
  · exact mul_lt_mul_of_pos_left hxy (by positivity)

end QBDMathlib.Ch14
