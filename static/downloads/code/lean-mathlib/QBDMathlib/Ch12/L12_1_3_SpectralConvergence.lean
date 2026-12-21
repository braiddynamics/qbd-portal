module

public import QBDMathlib.Ch12.Defs
public import Mathlib.Order.ConditionallyCompleteLattice.Indexed

@[expose] public section

open scoped BigOperators Topology
open Filter

namespace QBDMathlib.Ch12
namespace WeightedGraph

variable {V : Type*} [Fintype V] (G : WeightedGraph V)

variable [DecidableEq V]

theorem transition_sum (u : V) : ∑ v, G.transition u v = 1 := by
  by_cases h : G.degree u = 0
  · simp [transition, h]
  · simp only [transition, ite_eq_right h, ← Finset.sum_div]
    exact div_self h

theorem laplacian_const (d : ℕ) (ell c : ℝ) :
    G.weightedLaplacian d ell (fun _ => c) = 0 := by
  funext u
  simp [weightedLaplacian, ← Finset.sum_mul, G.transition_sum]

omit [DecidableEq V] in
theorem degree_nonneg (u : V) : 0 ≤ G.degree u :=
  Finset.sum_nonneg fun v _ => G.nonneg u v

omit [DecidableEq V] in
theorem totalDegree_nonneg : 0 ≤ G.totalDegree :=
  Finset.sum_nonneg fun u _ => G.degree_nonneg u

omit [DecidableEq V] in
theorem stationary_sum (hG : G.totalDegree ≠ 0) : ∑ u, G.stationary u = 1 := by
  simp only [stationary, ← Finset.sum_div]
  exact div_self hG

theorem detailed_balance (u v : V) :
    G.stationary u * G.transition u v = G.adjacency u v / G.totalDegree := by
  by_cases hu : G.degree u = 0
  · have ha : G.adjacency u v = 0 := by
      have hv : G.adjacency u v ≤ G.degree u :=
        Finset.single_le_sum (fun x _ => G.nonneg u x) (Finset.mem_univ v)
      exact le_antisymm (hu ▸ hv) (G.nonneg u v)
    simp [stationary, hu, ha]
  · simp only [stationary, transition, ite_eq_right hu]
    by_cases h : G.totalDegree = 0
    · simp [h]
    · field_simp

omit [DecidableEq V] in
private theorem sum_swap (f : V → V → ℝ) :
    ∑ u, ∑ v, G.adjacency u v * f v u = ∑ u, ∑ v, G.adjacency u v * f u v := by
  rw [Finset.sum_comm]
  simp only [G.symmetric]

theorem dirichlet_bilinear (d : ℕ) (ell : ℝ) (f g : V → ℝ) :
    G.dirichletForm d ell f g =
      ((d : ℝ) + 2) / (ell ^ 2 * G.totalDegree) *
        ∑ u, ∑ v, G.adjacency u v * ((f u - f v) * (g u - g v)) := by
  have hrow (u : V) :
      ∑ v, G.adjacency u v * (f u * g u) = G.degree u * (f u * g u) := by
    rw [← Finset.sum_mul, degree]
  have hcross (u : V) :
      G.stationary u * (f u * ∑ v, G.transition u v * g v) =
        (∑ v, G.adjacency u v * (f u * g v)) / G.totalDegree := by
    rw [Finset.mul_sum, Finset.mul_sum, Finset.sum_div]
    apply Finset.sum_congr rfl
    intro v _
    calc
      _ = (G.stationary u * G.transition u v) * (f u * g v) := by ring
      _ = _ := by rw [G.detailed_balance]; ring
  have hexpand :
      (∑ u, ∑ v, G.adjacency u v * ((f u - f v) * (g u - g v))) =
        2 * ((∑ u, G.degree u * (f u * g u)) -
          ∑ u, ∑ v, G.adjacency u v * (f u * g v)) := by
    simp only [sub_mul, mul_sub, Finset.sum_sub_distrib]
    rw [G.sum_swap (fun u v => f u * g v) |> Eq.symm,
      G.sum_swap (fun u _ => f u * g u)]
    simp only [hrow]
    ring
  rw [hexpand]
  unfold dirichletForm weightedInner weightedLaplacian
  simp only [show ∀ u : V, G.stationary u *
      (f u * (diffusionScale d ell * (g u - ∑ v, G.transition u v * g v))) =
      diffusionScale d ell * (G.stationary u * (f u * g u) -
        G.stationary u * (f u * ∑ v, G.transition u v * g v)) from fun u => by ring,
    ← Finset.mul_sum, Finset.sum_sub_distrib, hcross, ← Finset.sum_div]
  simp only [stationary, div_mul_eq_mul_div₀, ← Finset.sum_div, diffusionScale]
  rw [← sub_div]
  simp only [div_eq_mul_inv, mul_inv_rev]
  ring

theorem weightedLaplacian_selfAdjoint (d : ℕ) (ell : ℝ) (f g : V → ℝ) :
    G.weightedInner f (G.weightedLaplacian d ell g) =
      G.weightedInner (G.weightedLaplacian d ell f) g := by
  change G.dirichletForm d ell f g = _
  rw [show G.weightedInner (G.weightedLaplacian d ell f) g =
    G.dirichletForm d ell g f by simp only [weightedInner, dirichletForm, mul_comm]]
  simp only [G.dirichlet_bilinear, mul_comm (f _ - f _) (g _ - g _)]

theorem dirichlet_energy (d : ℕ) (ell : ℝ) (f : V → ℝ) :
    G.dirichletForm d ell f f =
      ((d : ℝ) + 2) / (ell ^ 2 * G.totalDegree) *
        ∑ u, ∑ v, G.adjacency u v * (f u - f v)^2 := by
  simp only [G.dirichlet_bilinear, pow_two]

theorem dirichlet_nonneg (d : ℕ) (ell : ℝ) (f : V → ℝ) :
    0 ≤ G.dirichletForm d ell f f := by
  rw [G.dirichlet_energy]
  exact mul_nonneg
    (div_nonneg (by positivity) (mul_nonneg (sq_nonneg ell) G.totalDegree_nonneg))
    (Finset.sum_nonneg fun u _ => Finset.sum_nonneg fun v _ =>
      mul_nonneg (G.nonneg u v) (sq_nonneg _))

end WeightedGraph

theorem rayleigh_tendsto_of_relative_error {ι : Type*} {l : Filter ι}
    (q : ι → ℝ) (q₀ : ℝ) (ε : ι → ℝ)
    (he : Tendsto ε l (𝓝 0)) (hq : ∀ i, |q i - q₀| ≤ ε i * |q₀|) :
    Tendsto q l (𝓝 q₀) := by
  have hz : Tendsto (fun i => q i - q₀) l (𝓝 0) := by
    refine squeeze_zero_norm' (f := fun i => q i - q₀) (a := fun i => ε i * |q₀|) (Eventually.of_forall fun i => ?_) ?_
    · simpa only [Real.norm_eq_abs] using hq i
    · simpa using he.mul_const |q₀|
  simpa using hz.add_const q₀

noncomputable def rayleighQuotient {X : Type*} (form normSq : X → ℝ) (x : X) : ℝ :=
  form x / normSq x

theorem rayleighQuotient_tendsto {X ι : Type*} {l : Filter ι}
    (form : ι → X → ℝ) (limitForm normSq : X → ℝ) (x : X) (hx : 0 < normSq x)
    (ε : ι → ℝ) (he : Tendsto ε l (𝓝 0))
    (hform : ∀ i y, |form i y - limitForm y| ≤ ε i * |limitForm y|) :
    Tendsto (fun i => rayleighQuotient (form i) normSq x) l
      (𝓝 (rayleighQuotient limitForm normSq x)) := by
  apply rayleigh_tendsto_of_relative_error _ _ ε he
  intro i
  simp only [rayleighQuotient, ← sub_div, abs_div, abs_of_pos hx]
  rw [← mul_div_assoc]
  exact div_le_div_of_nonneg_right (hform i x) hx.le

/-- Courant–Fischer comparison on a common family of test subspaces. -/
theorem minmax_error {S : Type*} [Nonempty S] {U : S → Type*} [∀ s, Nonempty (U s)]
    (q r : ∀ s, U s → ℝ) (ε : ℝ)
    (hq : ∀ s, BddBelow (Set.range (q s))) (hr : ∀ s, BddBelow (Set.range (r s)))
    (hQ : BddAbove (Set.range fun s => ⨅ u, q s u))
    (hR : BddAbove (Set.range fun s => ⨅ u, r s u))
    (h : ∀ s u, |q s u - r s u| ≤ ε) :
    |(⨆ s, ⨅ u, q s u) - (⨆ s, ⨅ u, r s u)| ≤ ε := by
  have oneSide (a b : ∀ s, U s → ℝ)
      (ha : ∀ s, BddBelow (Set.range (a s)))
      (hb : BddAbove (Set.range fun s => ⨅ u, b s u))
      (hab : ∀ s u, a s u ≤ b s u + ε) :
      (⨆ s, ⨅ u, a s u) ≤ (⨆ s, ⨅ u, b s u) + ε := by
    apply ciSup_le
    intro s
    have hi : (⨅ u, a s u) - ε ≤ ⨅ u, b s u :=
      le_ciInf fun u => sub_le_iff_le_add.mpr ((ciInf_le (ha s) u).trans (hab s u))
    exact (sub_le_iff_le_add.mp hi).trans (add_le_add_left (le_ciSup hb s) ε)
  have h₁ := oneSide q r hq hR fun s u => by
    have hh := (abs_le.mp (h s u)).2
    linarith
  have h₂ := oneSide r q hr hQ fun s u => by
    have hh := (abs_le.mp (h s u)).1
    linarith
  rw [abs_le]
  constructor <;> linarith

/-- Positive compact-resolvent eigenvalues pull back under `r ↦ 1/r - 1`.
The min–max estimates may be supplied by the common-space resolvent comparison. -/
theorem eigenvalues_tendsto_of_resolvent_error {ι : Type*} {l : Filter ι}
    (r : ι → ℝ) (r₀ : ℝ) (hr₀ : 0 < r₀) (ε : ι → ℝ)
    (he : Tendsto ε l (𝓝 0)) (h : ∀ i, |r i - r₀| ≤ ε i) :
    Tendsto (fun i => (r i)⁻¹ - 1) l (𝓝 (r₀⁻¹ - 1)) := by
  have hz : Tendsto (fun i => r i - r₀) l (𝓝 0) :=
    squeeze_zero_norm' (f := fun i => r i - r₀) (a := ε)
      (Eventually.of_forall fun i => by simpa only [Real.norm_eq_abs] using h i) he
  have hr : Tendsto r l (𝓝 r₀) := by simpa using hz.add_const r₀
  exact (hr.inv₀ hr₀.ne').sub_const 1


theorem minmax_eigenvalues_tendsto {S ι : Type*} [Nonempty S]
    {U : S → Type*} [∀ s, Nonempty (U s)] {l : Filter ι}
    (q : ι → ∀ s, U s → ℝ) (r : ∀ s, U s → ℝ) (ε : ι → ℝ)
    (he : Tendsto ε l (𝓝 0))
    (hq : ∀ i s, BddBelow (Set.range (q i s))) (hr : ∀ s, BddBelow (Set.range (r s)))
    (hQ : ∀ i, BddAbove (Set.range fun s => ⨅ u, q i s u))
    (hR : BddAbove (Set.range fun s => ⨅ u, r s u))
    (hpos : 0 < ⨆ s, ⨅ u, r s u) (h : ∀ i s u, |q i s u - r s u| ≤ ε i) :
    Tendsto (fun i => (⨆ s, ⨅ u, q i s u)⁻¹ - 1) l
      (𝓝 ((⨆ s, ⨅ u, r s u)⁻¹ - 1)) :=
  eigenvalues_tendsto_of_resolvent_error _ _ hpos ε he
    (fun i => minmax_error (q i) r (ε i) (hq i) hr (hQ i) hR (h i))

end QBDMathlib.Ch12
