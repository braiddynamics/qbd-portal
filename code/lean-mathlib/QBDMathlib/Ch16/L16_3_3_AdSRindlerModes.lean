module

public import QBDMathlib.Ch16.Defs
public import Mathlib.Analysis.SpecialFunctions.Pow.Deriv

@[expose] public section

namespace QBDMathlib.Ch16
open Filter
open scoped Topology

theorem radial_kleinGordon_power {r : ℝ} (hr : 0 < r) (d Δ : ℝ) :
    r ^ (1 - d) * deriv (fun x : ℝ => x ^ (d - 1) * (x ^ 2 - 1) *
      deriv (fun y : ℝ => y ^ (-Δ)) x) r =
      Δ * (Δ - d) * r ^ (-Δ) + Δ * (d - Δ - 2) * r ^ (-Δ - 2) := by
  have heq : (fun x : ℝ => x ^ (d - 1) * (x ^ 2 - 1) *
      deriv (fun y : ℝ => y ^ (-Δ)) x) =ᶠ[𝓝 r]
        (fun x : ℝ => -Δ * x ^ (d - Δ) + Δ * x ^ (d - Δ - 2)) := by
    filter_upwards [lt_mem_nhds hr] with x hx
    rw [(Real.hasDerivAt_rpow_const (Or.inl hx.ne') : HasDerivAt
      (fun y : ℝ => y ^ (-Δ)) ((-Δ) * x ^ (-Δ - 1)) x).deriv]
    have hp : (x : ℝ) ^ (2 : ℕ) = x ^ (2 : ℝ) := by norm_cast
    rw [hp]
    have h₁ : x ^ (d - 1) * x ^ (2 : ℝ) * x ^ (-Δ - 1) = x ^ (d - Δ) := by
      rw [← Real.rpow_add hx, ← Real.rpow_add hx]
      congr 1
      ring
    have h₂ : x ^ (d - 1) * x ^ (-Δ - 1) = x ^ (d - Δ - 2) := by
      rw [← Real.rpow_add hx]
      congr 1
      ring
    linear_combination -Δ * h₁ + Δ * h₂
  rw [heq.deriv_eq]
  have h₁ := (Real.hasDerivAt_rpow_const (p := d - Δ) (Or.inl hr.ne')).const_mul (-Δ)
  have h₂ := (Real.hasDerivAt_rpow_const (p := d - Δ - 2) (Or.inl hr.ne')).const_mul Δ
  have hd : HasDerivAt (fun x : ℝ => -Δ * x ^ (d - Δ) + Δ * x ^ (d - Δ - 2)) _ r :=
    h₁.add h₂
  rw [hd.deriv]
  have hpow₁ : r ^ (1 - d) * r ^ (d - Δ - 1) = r ^ (-Δ) := by
    rw [← Real.rpow_add hr]
    congr 1
    ring
  have hpow₂ : r ^ (1 - d) * r ^ (d - Δ - 2 - 1) = r ^ (-Δ - 2) := by
    rw [← Real.rpow_add hr]
    congr 1
    ring
  linear_combination (-Δ * (d - Δ)) * hpow₁ + (Δ * (d - Δ - 2)) * hpow₂

theorem normalizable_indicial_root (d m R : ℝ) (h : 0 ≤ d ^ 2 / 4 + m ^ 2 * R ^ 2) :
    let Δ := d / 2 + Real.sqrt (d ^ 2 / 4 + m ^ 2 * R ^ 2)
    Δ * (Δ - d) = m ^ 2 * R ^ 2 := by
  dsimp
  nlinarith [Real.sq_sqrt h]

theorem boundary_mode_sum {n : ℕ} (Δ : ℝ) (f : Fin n → ℝ → ℂ)
    (B c : Fin n → ℂ)
    (hf : ∀ j, Tendsto (fun r : ℝ => ((r ^ Δ : ℝ) : ℂ) * f j r) atTop (𝓝 (B j))) :
    Tendsto (fun r : ℝ => ((r ^ Δ : ℝ) : ℂ) * ∑ j, c j * f j r) atTop
      (𝓝 (∑ j, B j * c j)) := by
  have h : Tendsto (fun r : ℝ => ∑ j, (((r ^ Δ : ℝ) : ℂ) * f j r) * c j)
      atTop (𝓝 (∑ j, B j * c j)) := tendsto_finsetSum Finset.univ
        (fun j _ => (hf j).mul_const (c j))
  convert h using 1
  funext r
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun j _ => by ring

end QBDMathlib.Ch16
