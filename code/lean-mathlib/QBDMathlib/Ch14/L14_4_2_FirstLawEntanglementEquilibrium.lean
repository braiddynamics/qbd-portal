module

public import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
public import Mathlib.Analysis.SpecialFunctions.Log.Deriv
public import Mathlib.Analysis.Calculus.Deriv.Add
public import Mathlib.MeasureTheory.Integral.Bochner.Basic

@[expose] public section

open Filter MeasureTheory Set
open scoped BigOperators Topology

namespace QBDMathlib.Ch14

theorem resolvent_square_integral {p : ℝ} (hp : 0 < p) :
    (∫ s in Ioi (0 : ℝ), 1 / (p + s)^2) = 1 / p := by
  let F := fun s : ℝ => -(p + s)⁻¹
  have hd : ∀ s ∈ Ici (0 : ℝ), HasDerivAt F (1 / (p + s)^2) s := by
    intro s hs
    have h := (((hasDerivAt_id s).const_add p).inv (ne_of_gt (add_pos_of_pos_of_nonneg hp hs))).neg
    convert h using 1
    · rfl
    · simp only [id_eq, neg_div, neg_neg]
  have hlim : Tendsto F atTop (𝓝 0) := by
    simpa [F] using (tendsto_inv_atTop_zero.comp (tendsto_atTop_add_const_left atTop p tendsto_id)).neg
  simpa [F, one_div] using integral_Ioi_of_hasDerivAt_of_nonneg' hd
    (fun s _ => by positivity) hlim

noncomputable def diagonalEntropy {ι : Type*} [Fintype ι] (p : ι → ℝ → ℝ) (ε : ℝ) : ℝ :=
  -∑ i, p i ε * Real.log (p i ε)

noncomputable def modularExpectation {ι : Type*} [Fintype ι]
    (p : ι → ℝ → ℝ) (ε : ℝ) : ℝ :=
  ∑ i, (-Real.log (p i 0)) * p i ε

theorem diagonal_entanglement_first_law {ι : Type*} [Fintype ι]
    (p : ι → ℝ → ℝ) (dp : ι → ℝ)
    (hp : ∀ i, 0 < p i 0) (hd : ∀ i, HasDerivAt (p i) (dp i) 0)
    (htrace : ∀ᶠ ε in 𝓝 0, ∑ i, p i ε = 1) :
    let δK := ∑ i, (-Real.log (p i 0)) * dp i
    HasDerivAt (diagonalEntropy p) δK 0 ∧ HasDerivAt (modularExpectation p) δK 0 := by
  have hsum := HasDerivAt.fun_sum (u := Finset.univ) (fun i _ => hd i)
  have hzero : ∑ i, dp i = 0 :=
    hsum.unique ((hasDerivAt_const (0 : ℝ) (1 : ℝ)).congr_of_eventuallyEq htrace)
  have hent := (HasDerivAt.fun_sum (u := Finset.univ) fun i _ =>
    (hd i).mul ((hd i).log (hp i).ne')).neg
  have hsimp (i : ι) : dp i * Real.log (p i 0) + p i 0 * (dp i / p i 0) =
      dp i * Real.log (p i 0) + dp i := by field_simp [(hp i).ne']
  simp only [hsimp, Finset.sum_add_distrib, hzero, add_zero] at hent
  constructor
  · convert hent using 1
    · rfl
    · rw [← Finset.sum_neg_distrib]
      exact Finset.sum_congr rfl fun i _ => by ring
  · exact HasDerivAt.fun_sum fun i _ => (hd i).const_mul _

theorem cut_entropy_area_density {S kB A s₃ a₃ N₃ : ℝ}
    (ha : a₃ ≠ 0) (hn : N₃ ≠ 0)
    (hS : S / kB = s₃ * N₃) (hA : A = a₃ * N₃) :
    S / (kB * A) = s₃ / a₃ := by
  rw [← div_div, hS, hA]
  field_simp

/-- The prescribed modular comparison pairs the null stress profile with affine weight. -/
noncomputable def modularStressFlux {A : Type*} [MeasurableSpace A]
    (area : Measure A) (L hbar c : ℝ) (Tkk : A → ℝ → ℝ) : ℝ :=
  (2 * Real.pi / (hbar * c)) * ∫ y, (∫ t in (0 : ℝ)..L, Tkk y t * t) ∂area

end QBDMathlib.Ch14
