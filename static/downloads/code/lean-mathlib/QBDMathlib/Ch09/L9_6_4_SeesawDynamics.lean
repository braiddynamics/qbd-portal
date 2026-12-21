module

public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
public import Mathlib.LinearAlgebra.Matrix.Notation
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public import Mathlib.Topology.Algebra.Order.Field
public import Mathlib.Tactic

@[expose] public section

namespace QBDMathlib.Ch09

noncomputable section

open Filter
open scoped Matrix Topology

def seesawMatrix (d M : ℝ) : Matrix (Fin 2) (Fin 2) ℝ := !![0, d; d, M]
def seesawDiscriminant (d M : ℝ) : ℝ := Real.sqrt (M ^ 2 + 4 * d ^ 2)
def seesawPlus (d M : ℝ) : ℝ := (M + seesawDiscriminant d M) / 2
def seesawMinus (d M : ℝ) : ℝ := (M - seesawDiscriminant d M) / 2
def seesawLight (d M : ℝ) : ℝ := |seesawMinus d M|

def seesawAngle (d M : ℝ) : ℝ := Real.arctan (2 * d / M) / 2

def seesawRotation (d M : ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  let θ := seesawAngle d M
  !![Real.cos θ, Real.sin θ; -Real.sin θ, Real.cos θ]

theorem seesaw_orthogonal_diagonalization {d M : ℝ} (hM : 0 < M) :
    (seesawRotation d M)ᵀ * seesawRotation d M = 1 ∧
    (seesawRotation d M)ᵀ * seesawMatrix d M * seesawRotation d M =
      Matrix.diagonal ![seesawMinus d M, seesawPlus d M] := by
  let θ := seesawAngle d M
  let D := seesawDiscriminant d M
  have hD : 0 < D := Real.sqrt_pos.2 (by positivity)
  have hDsq : D ^ 2 = M ^ 2 + 4 * d ^ 2 := Real.sq_sqrt (by positivity)
  have hn : Real.sqrt (1 + (2 * d / M) ^ 2) = D / M := by
    rw [show 1 + (2 * d / M) ^ 2 = (M ^ 2 + 4 * d ^ 2) / M ^ 2 by field_simp; ring,
      Real.sqrt_div (by positivity), Real.sqrt_sq hM.le]
    rfl
  have hangle : 2 * θ = Real.arctan (2 * d / M) := by dsimp [θ, seesawAngle]; ring
  have hsin : 2 * Real.sin θ * Real.cos θ = 2 * d / D := by
    rw [← Real.sin_two_mul, hangle, Real.sin_arctan, hn]
    field_simp
  have hcos : Real.cos θ ^ 2 - Real.sin θ ^ 2 = M / D := by
    rw [← Real.cos_two_mul', hangle, Real.cos_arctan, hn]
    field_simp
  have hunit := Real.sin_sq_add_cos_sq θ
  have hoff : d * (Real.cos θ ^ 2 - Real.sin θ ^ 2) -
      M * Real.sin θ * Real.cos θ = 0 := by
    rw [hcos]
    linear_combination -(M / 2) * hsin
  have hgap : M * (Real.cos θ ^ 2 - Real.sin θ ^ 2) +
      4 * d * Real.sin θ * Real.cos θ = D := by
    calc
      _ = (M ^ 2 + 4 * d ^ 2) / D := by
        rw [hcos]
        linear_combination (2 * d) * hsin
      _ = D := by rw [← hDsq]; field_simp
  change (!![Real.cos θ, Real.sin θ; -Real.sin θ, Real.cos θ])ᵀ *
      !![Real.cos θ, Real.sin θ; -Real.sin θ, Real.cos θ] = 1 ∧ _
  constructor
  · ext i j
    fin_cases i <;> fin_cases j <;>
      simp [Matrix.mul_apply, Fin.sum_univ_two] <;> linarith [hunit]
  · change (!![Real.cos θ, Real.sin θ; -Real.sin θ, Real.cos θ])ᵀ *
      seesawMatrix d M * !![Real.cos θ, Real.sin θ; -Real.sin θ, Real.cos θ] =
      Matrix.diagonal ![(M - D) / 2, (M + D) / 2]
    ext i j
    fin_cases i <;> fin_cases j <;> simp [seesawMatrix, Matrix.mul_apply, Fin.sum_univ_two] <;>
      nlinarith only [hoff, hgap, congrArg (fun x => M * x) hunit]

theorem seesaw_vieta (d M : ℝ) :
    seesawPlus d M + seesawMinus d M = M ∧ seesawPlus d M * seesawMinus d M = -d ^ 2 := by
  have h : seesawDiscriminant d M ^ 2 = M ^ 2 + 4 * d ^ 2 := Real.sq_sqrt (by positivity)
  unfold seesawPlus seesawMinus
  constructor
  · ring
  · nlinarith

theorem seesaw_signs {d M : ℝ} (hd : 0 < d) (hM : 0 < M) :
    seesawMinus d M < 0 ∧ 0 < seesawPlus d M := by
  have hplus : 0 < seesawPlus d M :=
    div_pos (add_pos_of_pos_of_nonneg hM (Real.sqrt_nonneg _)) (by norm_num)
  refine ⟨?_, hplus⟩
  by_contra! h
  nlinarith [(seesaw_vieta d M).2, mul_nonneg hplus.le h, sq_pos_of_pos hd]

theorem seesaw_eigenpair (d M eigenvalue : ℝ)
    (heigenvalue : eigenvalue = seesawMinus d M ∨ eigenvalue = seesawPlus d M) :
    (seesawMatrix d M - eigenvalue • (1 : Matrix (Fin 2) (Fin 2) ℝ)).det = 0 ∧
    (seesawMatrix d M) *ᵥ ![d, eigenvalue] = eigenvalue • (![d, eigenvalue] : Fin 2 → ℝ) ∧
    (d ≠ 0 → (![d, eigenvalue] : Fin 2 → ℝ) ≠ 0) := by
  obtain ⟨hs, hp⟩ := seesaw_vieta d M
  have hpoly : eigenvalue ^ 2 - M * eigenvalue - d ^ 2 = 0 := by
    rcases heigenvalue with rfl | rfl
    · nlinarith [congrArg (fun t => t * seesawMinus d M) hs]
    · nlinarith [congrArg (fun t => t * seesawPlus d M) hs]
  refine ⟨?_, ?_, ?_⟩
  · simp [Matrix.det_fin_two, seesawMatrix]
    nlinarith
  · funext i
    fin_cases i <;> simp [seesawMatrix, Matrix.mulVec, dotProduct, Fin.sum_univ_two] <;> nlinarith
  · intro hn h
    exact hn (congrFun h 0)

theorem seesaw_light_identity {d M : ℝ} (hd : 0 < d) (hM : 0 < M) :
    0 < seesawLight d M ∧
    seesawLight d M * (M + seesawLight d M) = d ^ 2 := by
  have h := seesaw_signs hd hM
  obtain ⟨hs, hp⟩ := seesaw_vieta d M
  unfold seesawLight
  rw [abs_of_neg h.1]
  refine ⟨by linarith, ?_⟩
  nlinarith [congrArg (fun t => t * seesawMinus d M) hs]

theorem seesaw_sandwich {d M : ℝ} (hd : 0 < d) (hM : 0 < M) :
    d ^ 2 / (M + d ^ 2 / M) ≤ seesawLight d M ∧ seesawLight d M < d ^ 2 / M := by
  obtain ⟨hp, hi⟩ := seesaw_light_identity hd hM
  have hupper : seesawLight d M < d ^ 2 / M := by
    apply (lt_div_iff₀ hM).2
    nlinarith [sq_pos_of_pos hp]
  refine ⟨?_, hupper⟩
  apply (div_le_iff₀ (by positivity : 0 < M + d ^ 2 / M)).2
  calc
    d ^ 2 = seesawLight d M * (M + seesawLight d M) := hi.symm
    _ ≤ seesawLight d M * (M + d ^ 2 / M) :=
      mul_le_mul_of_nonneg_left (add_le_add_right hupper.le M) hp.le

theorem seesaw_light_error {d M : ℝ} (hd : 0 < d) (hM : 0 < M) :
    0 ≤ d ^ 2 / M - seesawLight d M ∧
      d ^ 2 / M - seesawLight d M ≤ d ^ 4 / M ^ 3 := by
  obtain ⟨hp, hi⟩ := seesaw_light_identity hd hM
  have hl := (seesaw_sandwich hd hM).2.le
  refine ⟨sub_nonneg.mpr hl, ?_⟩
  have herr : d ^ 2 / M - seesawLight d M = seesawLight d M ^ 2 / M := by
    field_simp
    linear_combination -hi
  rw [herr]
  calc
    _ ≤ (d ^ 2 / M) ^ 2 / M :=
      div_le_div_of_nonneg_right (pow_le_pow_left₀ hp.le hl _) hM.le
    _ = d ^ 4 / M ^ 3 := by ring

theorem seesaw_asymptotic {d : ℝ} (hd : 0 < d) :
    Tendsto (fun M : ℝ => M * seesawLight d M / d ^ 2) atTop (𝓝 1) := by
  have invLim : Tendsto (fun M : ℝ => M⁻¹) atTop (𝓝 0) := tendsto_inv_atTop_zero
  have lo : Tendsto (fun M : ℝ => 1 / (1 + d ^ 2 * M⁻¹ * M⁻¹)) atTop (𝓝 1) := by
    have h : Tendsto (fun M : ℝ => 1 + d ^ 2 * M⁻¹ * M⁻¹) atTop (𝓝 1) := by
      simpa using tendsto_const_nhds.add ((invLim.const_mul (d ^ 2)).mul invLim)
    simpa only [one_div, inv_one] using h.inv₀ one_ne_zero
  refine lo.squeeze' tendsto_const_nhds ?_ ?_
  · filter_upwards [eventually_gt_atTop (0 : ℝ)] with M hM
    have hl := (seesaw_sandwich hd hM).1
    have hds : 0 < d ^ 2 := by positivity
    calc
      1 / (1 + d ^ 2 * M⁻¹ * M⁻¹) = M * (d ^ 2 / (M + d ^ 2 / M)) / d ^ 2 := by
        have h₁ : 0 < M + d ^ 2 / M := by positivity
        have h₂ : 0 < 1 + d ^ 2 * M⁻¹ * M⁻¹ := by positivity
        field_simp [hM.ne', hds.ne', h₁.ne', h₂.ne']
      _ ≤ M * seesawLight d M / d ^ 2 :=
        div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hl hM.le) hds.le
  · filter_upwards [eventually_gt_atTop (0 : ℝ)] with M hM
    have hu := (lt_div_iff₀ hM).mp (seesaw_sandwich hd hM).2
    apply (div_le_iff₀ (by positivity : 0 < d ^ 2)).2
    linarith

end

end QBDMathlib.Ch09
