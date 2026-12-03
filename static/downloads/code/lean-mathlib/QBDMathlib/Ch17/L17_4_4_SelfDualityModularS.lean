module
public import QBDMathlib.Ch17.L17_4_3_EvennessModularT
public import Mathlib.LinearAlgebra.FreeModule.Finite.CardQuotient
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
@[expose] public section

open Filter Matrix Module
open scoped Topology

namespace QBDMathlib.Ch17

theorem gaussian_theta_limit {ι : Type*} (a : ι → ℝ) (origin : ι)
    (h0 : a origin = 0) (hp : ∀ i ≠ origin, 0 < a i)
    (hs : Summable (fun i => Real.exp (-a i))) :
    Tendsto (fun y : ℝ => ∑' i, Real.exp (-y * a i)) atTop (𝓝 1) := by
  classical
  have hpos (i : ι) : 0 ≤ a i := by
    by_cases h : i = origin
    · simp [h, h0]
    · exact (hp i h).le
  have hpoint (i : ι) :
      Tendsto (fun y : ℝ => Real.exp (-y * a i)) atTop (𝓝 (if i = origin then 1 else 0)) := by
    by_cases h : i = origin
    · simp [h, h0]
    · simpa [h] using gaussian_decay (a i) (hp i h)
  have hb : ∀ᶠ y : ℝ in atTop, ∀ i, ‖Real.exp (-y * a i)‖ ≤ Real.exp (-a i) := by
    filter_upwards [eventually_ge_atTop (1 : ℝ)] with y hy i
    rw [Real.norm_eq_abs, abs_of_pos (Real.exp_pos _), Real.exp_le_exp]
    nlinarith [mul_nonneg (sub_nonneg.mpr hy) (hpos i)]
  have h := tendsto_tsum_of_dominated_convergence hs hpoint hb
  simpa using h

theorem poisson_covolume_one (covol : ℝ) (_hcov : 0 < covol) (theta dual : ℝ → ℝ)
    (ht : Tendsto theta atTop (𝓝 1)) (hd : Tendsto dual atTop (𝓝 1))
    (hPoisson : ∀ y : ℝ, 0 < y → y^8 / covol * dual y = y^8 * theta y) :
    covol = 1 := by
  have he : ∀ᶠ y in atTop, covol⁻¹ * dual y = theta y := by
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with y hy
    apply mul_left_cancel₀ (show y^8 ≠ 0 by positivity)
    calc
      _ = y^8 / covol * dual y := by ring
      _ = _ := hPoisson y hy
  have hz : covol⁻¹ = 1 := by
    have hh := (tendsto_const_nhds (x := covol⁻¹)).mul hd
    exact tendsto_nhds_unique (by simpa using hh) (ht.congr' (Filter.EventuallyEq.symm he))
  simpa using congrArg Inv.inv hz

theorem gram_determinant {ι : Type*} [Fintype ι] [DecidableEq ι] (B : Matrix ι ι ℝ) :
    (B.transpose * B).det = |B.det|^2 := by
  rw [Matrix.det_mul, Matrix.det_transpose, sq_abs, pow_two]

/-- In dual-basis coordinates the inclusion of the original lattice is the Gram matrix. -/
theorem lattice_index_from_gram {V ι : Type*} [AddCommGroup V]
    [Fintype ι] [DecidableEq ι] (L dual : AddSubgroup V) (hle : L ≤ dual)
    (b : Basis ι ℤ L.toIntSubmodule) (bDual : Basis ι ℤ dual.toIntSubmodule)
    (G : Matrix ι ι ℤ)
    (hG : ∀ i j, bDual.repr ⟨b j, hle (b j).property⟩ i = G i j) :
    L.relIndex dual = G.det.natAbs := by
  rw [AddSubgroup.relIndex_eq_natAbs_det L dual hle b bDual]
  congr 1
  rw [Basis.det_apply]
  congr 1
  ext i j
  exact hG i j

theorem lattice_eq_dual_of_unit_gram {V ι : Type*} [AddCommGroup V]
    [Fintype ι] [DecidableEq ι] (L dual : AddSubgroup V) (hle : L ≤ dual)
    (b : Basis ι ℤ L.toIntSubmodule) (bDual : Basis ι ℤ dual.toIntSubmodule)
    (G : Matrix ι ι ℤ)
    (hG : ∀ i j, bDual.repr ⟨b j, hle (b j).property⟩ i = G i j)
    (hdet : G.det.natAbs = 1) : L = dual := by
  have h := lattice_index_from_gram L dual hle b bDual G hG
  rw [hdet] at h
  exact le_antisymm hle (AddSubgroup.relIndex_eq_one.mp h)

theorem rank16_root_system (cs : List QBD.Ch17.ADEComponent)
    (hr : QBD.Ch17.ADEComponent.totalRank cs ≤ 16)
    (hc : QBD.Ch17.ADEComponent.totalRoots cs = 480) :
    cs = [QBD.Ch17.ADEComponent.D16] ∨ cs = [.E8, .E8] :=
  QBD.Ch17.ADEComponent.rank16_classification cs hr hc

end QBDMathlib.Ch17
