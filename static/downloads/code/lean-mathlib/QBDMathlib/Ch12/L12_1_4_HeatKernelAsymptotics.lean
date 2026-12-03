module

public import QBDMathlib.Ch12.L12_1_3_SpectralConvergence
public import Mathlib.Analysis.Normed.Algebra.MatrixExponential
public import Mathlib.Analysis.Matrix.Normed
public import Mathlib.Analysis.Calculus.MeanValue
public import Mathlib.Analysis.Calculus.Deriv.Comp
public import Mathlib.Analysis.SpecialFunctions.Exponential
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.Analysis.Calculus.Deriv.MeanValue
public import Mathlib.Topology.Algebra.Module.FiniteDimension

@[expose] public section

open Matrix Filter
open scoped Matrix Matrix.Norms.Operator Topology

namespace QBDMathlib.Ch12
namespace WeightedGraph

variable {V : Type*} [Fintype V] [DecidableEq V] (G : WeightedGraph V)

noncomputable def laplacianMatrix (d : ℕ) (ell : ℝ) : Matrix V V ℝ :=
  diffusionScale d ell • (1 - of G.transition)

theorem laplacianMatrix_mulVec (d : ℕ) (ell : ℝ) (f : V → ℝ) :
    G.laplacianMatrix d ell *ᵥ f = G.weightedLaplacian d ell f := by
  rw [laplacianMatrix, smul_mulVec, sub_mulVec, one_mulVec]
  rfl

noncomputable def heatMatrix (d : ℕ) (ell t : ℝ) : Matrix V V ℝ :=
  NormedSpace.exp (t • (-G.laplacianMatrix d ell))

noncomputable def heat (d : ℕ) (ell t : ℝ) (f : V → ℝ) : V → ℝ :=
  G.heatMatrix d ell t *ᵥ f

theorem heat_zero (d : ℕ) (ell : ℝ) (f : V → ℝ) : G.heat d ell 0 f = f := by
  simp [heat, heatMatrix]

theorem heat_add (d : ℕ) (ell s t : ℝ) (f : V → ℝ) :
    G.heat d ell (s + t) f = G.heat d ell s (G.heat d ell t f) := by
  simp only [heat, heatMatrix, add_smul]
  rw [Matrix.exp_add_of_commute _ _ ((Commute.refl _).smul_left _ |>.smul_right _), mulVec_mulVec]

private noncomputable def evalMulVec (f : V → ℝ) (u : V) : Matrix V V ℝ →L[ℝ] ℝ :=
  LinearMap.toContinuousLinearMap
    { toFun := fun M => (M *ᵥ f) u
      map_add' := fun M N => by rw [add_mulVec]; rfl
      map_smul' := fun c M => by rw [smul_mulVec]; rfl }

theorem heat_hasDerivAt (d : ℕ) (ell t : ℝ) (f : V → ℝ) (u : V) :
    HasDerivAt (fun s => G.heat d ell s f u)
      (-G.weightedLaplacian d ell (G.heat d ell t f) u) t := by
  have h := hasDerivAt_exp_smul_const' (-G.laplacianMatrix d ell) t
  have hd := HasFDerivAt.comp_hasDerivAt (x := t) (evalMulVec f u).hasFDerivAt h
  change HasDerivAt (fun s => G.heat d ell s f u)
    (((-G.laplacianMatrix d ell * G.heatMatrix d ell t) *ᵥ f) u) t at hd
  rwa [← mulVec_mulVec, neg_mulVec, G.laplacianMatrix_mulVec] at hd

noncomputable def heatMass (d : ℕ) (ell t : ℝ) (f : V → ℝ) : ℝ :=
  ∑ u, G.stationary u * G.heat d ell t f u

theorem heat_mass (d : ℕ) (ell t : ℝ) (f : V → ℝ) :
    G.heatMass d ell t f = ∑ u, G.stationary u * f u := by
  have hder (s : ℝ) : HasDerivAt (fun t => G.heatMass d ell t f) 0 s := by
    have h := HasDerivAt.fun_sum (u := Finset.univ) fun u _ =>
      (G.heat_hasDerivAt d ell s f u).const_mul (G.stationary u)
    have hz : G.weightedInner (fun _ => 1) (G.weightedLaplacian d ell (G.heat d ell s f)) = 0 := by
      rw [G.weightedLaplacian_selfAdjoint, G.laplacian_const]
      simp [weightedInner]
    simpa [heatMass, mul_neg, Finset.sum_neg_distrib,
      show (∑ u, G.stationary u * G.weightedLaplacian d ell (G.heat d ell s f) u) = 0 by
        simpa [weightedInner] using hz] using h
  have hc := is_const_of_deriv_eq_zero (fun s => (hder s).differentiableAt)
    (fun s => (hder s).deriv) t 0
  simpa [heatMass, G.heat_zero] using hc

theorem heat_energy_deriv (d : ℕ) (ell t : ℝ) (f : V → ℝ) :
    HasDerivAt (fun s => G.weightedInner (G.heat d ell s f) (G.heat d ell s f))
      (-2 * G.dirichletForm d ell (G.heat d ell t f) (G.heat d ell t f)) t := by
  have hd := HasDerivAt.fun_sum (u := Finset.univ) (fun u _ =>
    ((G.heat_hasDerivAt d ell t f u).mul (G.heat_hasDerivAt d ell t f u)).const_mul
      (G.stationary u))
  unfold weightedInner
  convert hd using 1
  simp only [dirichletForm, weightedInner, Finset.mul_sum]
  exact Finset.sum_congr rfl fun _ _ => by ring

theorem heat_energy_antitone (d : ℕ) (ell : ℝ) (f : V → ℝ) :
    Antitone (fun t => G.weightedInner (G.heat d ell t f) (G.heat d ell t f)) := by
  apply antitone_of_deriv_nonpos (fun t => (G.heat_energy_deriv d ell t f).differentiableAt)
  intro t
  rw [(G.heat_energy_deriv d ell t f).deriv]
  exact mul_nonpos_of_nonpos_of_nonneg (by norm_num) (G.dirichlet_nonneg d ell _)

end WeightedGraph

noncomputable def gaussianKernel (d : ℕ) (t r : ℝ) : ℝ :=
  (4 * Real.pi * t) ^ (-(d : ℝ) / 2) * Real.exp (-r ^ 2 / (4 * t))

theorem gaussianKernel_pos (d : ℕ) {t : ℝ} (ht : 0 < t) (r : ℝ) :
    0 < gaussianKernel d t r := by
  exact mul_pos (Real.rpow_pos_of_pos (by positivity) _) (Real.exp_pos _)

theorem gaussianKernel_scaling (d : ℕ) {t a : ℝ} (ht : 0 < t) (ha : 0 < a) (r : ℝ) :
    gaussianKernel d (a * t) (Real.sqrt a * r) =
      a ^ (-(d : ℝ) / 2) * gaussianKernel d t r := by
  unfold gaussianKernel
  rw [show 4 * Real.pi * (a * t) = a * (4 * Real.pi * t) by ring,
    Real.mul_rpow ha.le (by positivity), mul_assoc]
  congr 2
  rw [mul_pow, Real.sq_sqrt ha.le]
  field_simp

theorem gaussianKernel_relative_tendsto {ι : Type*} {l : Filter ι}
    (d : ℕ) (t r K ε : ι → ℝ) (ht : ∀ i, 0 < t i)
    (he : Tendsto ε l (𝓝 0))
    (h : ∀ i, |K i - gaussianKernel d (t i) (r i)| ≤ ε i * gaussianKernel d (t i) (r i)) :
    Tendsto (fun i => K i / gaussianKernel d (t i) (r i)) l (𝓝 1) := by
  have hz : Tendsto (fun i => K i / gaussianKernel d (t i) (r i) - 1) l (𝓝 0) := by
    refine squeeze_zero_norm' (f := fun i => K i / gaussianKernel d (t i) (r i) - 1)
      (a := ε) (Eventually.of_forall fun i => ?_) he
    have hp := gaussianKernel_pos d (ht i) (r i)
    rw [Real.norm_eq_abs, ← div_self hp.ne', ← sub_div, abs_div, abs_of_pos hp]
    exact (div_le_iff₀ hp).mpr (h i)
  simpa using hz.add_const 1

end QBDMathlib.Ch12
