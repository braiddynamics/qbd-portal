module

public import QBD.Ch16.L16_1_7_PlanarDualParityCore
public import QBDMathlib.Ch16.Defs

@[expose] public section

namespace QBDMathlib.Ch16
open Filter Set
open scoped Topology

theorem primal_dual_optimum {cuts paths : Set ℝ}
    (hc : cuts.Nonempty) (hp : paths.Nonempty)
    (hbc : BddBelow cuts) (hbp : BddBelow paths)
    (cutToPath : ∀ c ∈ cuts, ∃ p ∈ paths, p ≤ c)
    (pathToCut : ∀ p ∈ paths, ∃ c ∈ cuts, c ≤ p) :
    sInf cuts = sInf paths := by
  apply le_antisymm
  · refine le_csInf hp (fun p hp' => ?_)
    obtain ⟨c, hc', hle⟩ := pathToCut p hp'
    exact (csInf_le hbc hc').trans hle
  · refine le_csInf hc (fun c hc' => ?_)
    obtain ⟨p, hp', hle⟩ := cutToPath c hc'
    exact (csInf_le hbp hp').trans hle

theorem calibrated_length_error {paths : Set ℝ} {d ε : ℝ}
    (hl : ∀ p ∈ paths, d - ε ≤ p) (hu : ∃ p ∈ paths, p ≤ d + ε) :
    |sInf paths - d| ≤ ε := by
  obtain ⟨p, hp, hle⟩ := hu
  have low := le_csInf ⟨p, hp⟩ hl
  have high := (csInf_le ⟨d - ε, hl⟩ hp).trans hle
  rw [abs_le]
  constructor <;> linarith

theorem calibrated_length_convergence (paths : ℕ → Set ℝ) (d : ℝ) (ε : ℕ → ℝ)
    (hl : ∀ j p, p ∈ paths j → d - ε j ≤ p)
    (hu : ∀ j, ∃ p ∈ paths j, p ≤ d + ε j)
    (hε : Tendsto ε atTop (𝓝 0)) :
    (∀ j, |sInf (paths j) - d| ≤ ε j) ∧
      Tendsto (fun j => sInf (paths j)) atTop (𝓝 d) := by
  have h j := calibrated_length_error (hl j) (hu j)
  refine ⟨h, ?_⟩
  have hz : Tendsto (fun j => sInf (paths j) - d) atTop (𝓝 0) :=
    squeeze_zero_norm (fun j => by simpa [Real.norm_eq_abs] using h j) hε
  simpa using hz.add_const d

end QBDMathlib.Ch16
