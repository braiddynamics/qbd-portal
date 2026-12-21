module

public import QBDMathlib.Ch16.L16_1_4_SchmidtRankCapacity
public import QBDMathlib.Ch16.L16_1_5_CodeModelEntropy
public import QBDMathlib.Ch16.L16_1_6_AdSGeodesicScaling
public import QBDMathlib.Ch16.L16_1_7_PlanarDualCut

@[expose] public section

namespace QBDMathlib.Ch16
open QBDMathlib.Core.Matrix
open Filter Set Matrix
open scoped Topology BigOperators

theorem ryu_takayanagi_factored_cut {χ q m : ℕ} (hχ : 0 < χ)
    [Fintype R] [DecidableEq R] [Fintype A] [DecidableEq A] [Fintype Ac]
    (ρ : Matrix (Fin m × R) (Fin m × R) ℂ)
    (W : Matrix A (Fin m × Fin (χ ^ q)) ℂ) (V : Matrix Ac (R × Fin (χ ^ q)) ℂ)
    (hW : Wᴴ * W = 1) (hV : Vᴴ * V = 1) (hL : (partialTrace ρ).IsHermitian)
    (hdim : Fintype.card (Fin m × Fin (χ ^ q)) ≤ Fintype.card A)
    (hp : ∀ i, 0 ≤ hL.eigenvalues i) (hn : ∑ i, hL.eigenvalues i = 1)
    (hpure : vonNeumannEntropy (partialTrace ρ) = 0) :
    vonNeumannEntropy (partialTrace ((W ⊗ₘ V) * logicalBell ρ (χ ^ q) * (Wᴴ ⊗ₘ Vᴴ))) =
      (q : ℝ) * Real.log χ := by
  rw [factored_encoding_vonNeumannEntropy (by positivity) ρ W V hW hV hL hdim hp hn,
    hpure, zero_add, Nat.cast_pow, Real.log_pow]

/-- The entropy of a factored cut with a pure logical marginal and calibrated bond length. -/
theorem ryu_takayanagi {χ : ℕ} (hχ : 0 < χ) {G : ℝ} (hG : 0 < G) (d : ℕ → ℝ)
    (q m : ℕ → ℕ) (p : (j : ℕ) → Fin (m j) → ℝ)
    (hp : ∀ j i, 0 ≤ p j i) (hprob : ∀ j, ∑ i, p j i = 1)
    (hpure : ∀ j, shannonEntropy (p j) = 0)
    (cuts paths : ℕ → Set ℝ) (ε : ℕ → ℝ)
    (hcut : ∀ j, (q j : ℝ) * (4 * G * Real.log χ) ∈ cuts j)
    (hminimum : ∀ j c, c ∈ cuts j → (q j : ℝ) * (4 * G * Real.log χ) ≤ c)
    (cutToPath : ∀ j c, c ∈ cuts j → ∃ l ∈ paths j, l ≤ c)
    (pathToCut : ∀ j l, l ∈ paths j → ∃ c ∈ cuts j, c ≤ l)
    (hl : ∀ j l, l ∈ paths j → d j - ε j ≤ l)
    (hu : ∀ j, ∃ l ∈ paths j, l ≤ d j + ε j)
    (hε : Tendsto ε atTop (𝓝 0)) :
    let S := fun j => shannonEntropy (fun ij : Fin (m j) × Fin (χ ^ q j) =>
      p j ij.1 / ((χ ^ q j : ℕ) : ℝ))
    let L := fun j => sInf (paths j)
    (∀ j, S j = (q j : ℝ) * Real.log χ ∧ S j = L j / (4 * G) ∧
      |S j - d j / (4 * G)| ≤ ε j / (4 * G)) ∧
      Tendsto (fun j => ε j / (4 * G)) atTop (𝓝 0) ∧
      Tendsto (fun j => |S j - d j / (4 * G)|) atTop (𝓝 0) := by
  dsimp only
  let S := fun j => shannonEntropy (fun ij : Fin (m j) × Fin (χ ^ q j) =>
    p j ij.1 / ((χ ^ q j : ℕ) : ℝ))
  have h4G : 0 < 4 * G := by positivity
  have hS (j : ℕ) : S j = (q j : ℝ) * Real.log χ := by
    have hs := pure_logical_entropy (D := χ ^ q j) (by positivity) (p j) (hp j) (hprob j) (hpure j)
    simpa [S, Real.log_pow] using hs
  have hdual (j : ℕ) : sInf (paths j) = (q j : ℝ) * (4 * G * Real.log χ) := by
    obtain ⟨l, hl', _⟩ := hu j
    rw [← primal_dual_optimum ⟨_, hcut j⟩ ⟨l, hl'⟩
      ⟨_, hminimum j⟩ ⟨_, hl j⟩ (cutToPath j) (pathToCut j)]
    exact le_antisymm (csInf_le ⟨_, hminimum j⟩ (hcut j))
      (le_csInf ⟨_, hcut j⟩ (hminimum j))
  have hratio (j : ℕ) : S j = sInf (paths j) / (4 * G) := by
    rw [hS, hdual]
    field_simp [hG.ne']
  have herr (j : ℕ) := calibrated_length_error (hl j) (hu j)
  have hscaled (j : ℕ) : |S j - d j / (4 * G)| ≤ ε j / (4 * G) := by
    rw [hratio, ← sub_div, abs_div, abs_of_pos h4G]
    exact div_le_div_of_nonneg_right (herr j) h4G.le
  have hε' : Tendsto (fun j => ε j / (4 * G)) atTop (𝓝 0) := by
    simpa using hε.div_const (4 * G)
  exact ⟨fun j => ⟨hS j, hratio j, hscaled j⟩, hε',
    squeeze_zero (fun _ => abs_nonneg _) hscaled hε'⟩

end QBDMathlib.Ch16
