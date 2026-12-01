module

public import QBDMathlib.Ch11.Defs
public import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
public import Mathlib.Analysis.Normed.Module.Basic
public import Mathlib.Topology.Homeomorph.Lemmas

@[expose] public section

open QBD.Ch11

namespace QBDMathlib.Ch11

variable {V : Type} (G : CausalGraph V)

/-- Closed balls exclude vertices in other components. -/
def ball (v : V) (r : Nat) : Set V :=
  {x | ∃ n ≤ r, G.distance v x = some n}

def shell (v : V) (r : Nat) : Set V :=
  {x | x ∉ ball G v r ∧ ∃ y ∈ ball G v r, G.undirAdj y x}

theorem shell_eq_sphere (v : V) (r : Nat) :
    shell G v r = {x | G.distance v x = some (r + 1)} := by
  ext x
  change (_ ∧ _) ↔ G.distance v x = some (r + 1)
  constructor
  · rintro ⟨hout, y, ⟨n, hn, hy⟩, hxy⟩
    obtain ⟨m, hm, hd⟩ := G.distance_triangle hy (G.distance_adj hxy)
    have hgt : r < m := Nat.lt_of_not_ge fun hh => hout ⟨m, hh, hd⟩
    have : m = r + 1 := by omega
    simpa [this] using hd
  · intro hd
    refine ⟨?_, ?_⟩
    · rintro ⟨n, hn, he⟩
      rw [hd] at he
      have := Option.some.inj he
      omega
    · have hw := (CausalGraph.shortestDistance_eq_some.mp hd).1
      have last {a b : V} {k : Nat} (h : G.UndirPath a b (k + 1)) :
          ∃ y, G.UndirPath a y k ∧ G.undirAdj y b := by
        have hrev := h.reverse (fun e => e.elim Or.inr Or.inl)
        cases hrev with
        | cons e rest => exact ⟨_, rest.reverse (fun e => e.elim Or.inr Or.inl), e.elim Or.inr Or.inl⟩
      obtain ⟨y, hy, e⟩ := last hw
      exact ⟨y, G.distance_le_walk hy, e⟩

/-- The simplicial link retains the cliques on the shell's vertices. -/
def shellLink (v : V) (r : Nat) : PreAbstractSimplicialComplex V where
  faces := {s | s.Nonempty ∧ (∀ x ∈ s, x ∈ shell G v r) ∧
    ∀ x ∈ s, ∀ y ∈ s, x ≠ y → G.undirAdj x y}
  isRelLowerSet_faces := by
    intro s hs
    refine ⟨hs.1, ?_⟩
    intro t hts ht
    exact ⟨ht, fun x hx => hs.2.1 x (hts hx),
      fun x hx y hy hne => hs.2.2 x (hts hx) y (hts hy) hne⟩

noncomputable def ballCount [Fintype V] (v : V) (r : Nat) : Nat := by
  classical
  exact ((Finset.univ : Finset V).filter (· ∈ ball G v r)).card

/-- The finite-scale bound within the common fourth-power growth window. -/
theorem volume_ratio_bound {r C A e₁ e₂ B₁ B₂ : ℝ}
    (hr : 0 < r) (hC : 0 ≤ C) (hscale : 2*C ≤ r) (hA : 0 < A)
    (h₁ : B₁ = A*r^4*(1+e₁)) (h₂ : B₂ = A*(2*r)^4*(1+e₂))
    (he₁ : |e₁| ≤ C/r) (he₂ : |e₂| ≤ C/(2*r)) :
    |B₂/B₁ - 16| ≤ 48*C/r := by
  have hh : C/r ≤ 1/2 := (div_le_iff₀ hr).2 (by linarith)
  have he := (abs_le.mp he₁).1
  have hden : 0 < 1+e₁ := by linarith
  have hid : B₂/B₁ - 16 = 16*(e₂-e₁)/(1+e₁) := by
    rw [h₁, h₂]
    field_simp
    ring
  rw [hid, abs_div, abs_mul, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 16),
    abs_of_pos hden, div_le_iff₀ hden]
  have hdiff : |e₂-e₁| ≤ C/(2*r) + C/r :=
    (abs_sub _ _).trans (add_le_add he₂ he₁)
  have hhalf : C/(2*r) = (C/r)/2 := by ring
  rw [hhalf] at hdiff
  have hn : 0 ≤ 48*C/r := by positivity
  calc
    16 * |e₂-e₁| ≤ 16 * (C/r/2 + C/r) := mul_le_mul_of_nonneg_left hdiff (by norm_num)
    _ = (48*C/r) * (1/2) := by ring
    _ ≤ (48*C/r) * (1+e₁) := mul_le_mul_of_nonneg_left (by linarith) hn

theorem ball_volume_ratio_bound [Fintype V] (v : V) {r : Nat} (hr : 0 < r)
    {C A e₁ e₂ : ℝ} (hC : 0 ≤ C) (hscale : 2*C ≤ r) (hA : 0 < A)
    (h₁ : (ballCount G v r : ℝ) = A*(r : ℝ)^4*(1+e₁))
    (h₂ : (ballCount G v (2*r) : ℝ) = A*(2*(r : ℝ))^4*(1+e₂))
    (he₁ : |e₁| ≤ C/r) (he₂ : |e₂| ≤ C/(2*r)) :
    |(ballCount G v (2*r) : ℝ)/(ballCount G v r : ℝ) - 16| ≤ 48*C/r :=
  volume_ratio_bound (by exact_mod_cast hr) hC hscale hA h₁ h₂ he₁ he₂

/-- Euler characteristic cancellation under the two middle and outer
Betti-number equalities supplied by three-dimensional duality. -/
theorem shell_euler_zero {b₀ b₁ b₂ b₃ : ℤ} (h₀ : b₀ = b₃) (h₁ : b₁ = b₂) :
    b₀ - b₁ + b₂ - b₃ = 0 := by omega

section Fan

open scoped BigOperators

variable {E I : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The sum of the cone coordinates, which equals one on an embedded simplex. -/
def fanHeight (A : I → (Fin 4 → ℝ) ≃ₗ[ℝ] E) (i : I) (x : E) : ℝ :=
  ∑ j, (A i).symm x j

def fanCone (A : I → (Fin 4 → ℝ) ≃ₗ[ℝ] E) (i : I) (x : E) : Prop :=
  ∀ j, 0 ≤ (A i).symm x j

def fanSection (A : I → (Fin 4 → ℝ) ≃ₗ[ℝ] E) : Set E :=
  {x | ∃ i, fanCone A i x ∧ fanHeight A i x = 1}

theorem fanHeight_smul (A : I → (Fin 4 → ℝ) ≃ₗ[ℝ] E) (i : I) (r : ℝ) (x : E) :
    fanHeight A i (r • x) = r * fanHeight A i x := by
  simp only [fanHeight, map_smul, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]

theorem fanCone_smul (A : I → (Fin 4 → ℝ) ≃ₗ[ℝ] E) (i : I) (r : ℝ) (x : E)
    (hr : 0 ≤ r) (hx : fanCone A i x) : fanCone A i (r • x) := by
  intro j
  simpa only [map_smul, Pi.smul_apply, smul_eq_mul] using mul_nonneg hr (hx j)

theorem fanHeight_pos (A : I → (Fin 4 → ℝ) ≃ₗ[ℝ] E) (i : I) (x : E)
    (hx : x ≠ 0) (hc : fanCone A i x) : 0 < fanHeight A i x := by
  have hsome : ∃ j, 0 < (A i).symm x j := by
    by_contra! h
    apply hx
    apply (A i).symm.injective
    rw [map_zero]
    funext j
    exact le_antisymm (h j) (hc j)
  obtain ⟨j, hj⟩ := hsome
  exact hj.trans_le (Finset.single_le_sum (fun k _ => hc k) (Finset.mem_univ j))

/-- Radial projection for a compact simplicial fan section. On common faces
the two coordinate sums agree, since both use the same face's rays. -/
noncomputable def fanSectionHomeomorph (A : I → (Fin 4 → ℝ) ≃ₗ[ℝ] E)
    (hcompact : IsCompact (fanSection A))
    (hcover : ∀ x : E, ∃ i, fanCone A i x)
    (hcommon : ∀ i j x, fanCone A i x → fanCone A j x → fanHeight A i x = fanHeight A j x) :
    fanSection A ≃ₜ Metric.sphere (0 : E) 1 := by
  have nonzero (x : fanSection A) : (x : E) ≠ 0 := by
    intro hx
    obtain ⟨i, _, hi⟩ := x.property
    simp [fanHeight, hx] at hi
  have hnorm (x : fanSection A) : 0 < ‖(x : E)‖ := norm_pos_iff.mpr (nonzero x)
  let radial (x : fanSection A) : Metric.sphere (0 : E) 1 :=
    ⟨‖(x : E)‖⁻¹ • (x : E), by
      rw [Metric.mem_sphere, dist_zero_right, norm_smul,
        Real.norm_eq_abs, abs_of_pos (inv_pos.mpr (hnorm x)), inv_mul_cancel₀ (hnorm x).ne']⟩
  have scale (x : fanSection A) : ‖(x : E)‖ • (radial x : E) = (x : E) := by
    dsimp [radial]
    rw [smul_smul, mul_inv_cancel₀ (hnorm x).ne', one_smul]
  have hinj : Function.Injective radial := by
    intro x y he
    obtain ⟨i, hi, hi'⟩ := x.property
    obtain ⟨j, hj, hj'⟩ := y.property
    have hc : fanHeight A i (radial x) = fanHeight A j (radial y) := by
      rw [← he]
      exact hcommon i j (radial x) (fanCone_smul A i _ x (inv_pos.mpr (hnorm x)).le hi)
        (he ▸ fanCone_smul A j _ y (inv_pos.mpr (hnorm y)).le hj)
    change fanHeight A i (‖(x : E)‖⁻¹ • (x : E)) =
      fanHeight A j (‖(y : E)‖⁻¹ • (y : E)) at hc
    rw [fanHeight_smul, fanHeight_smul, hi', hj', mul_one, mul_one] at hc
    have hnormeq : ‖(x : E)‖ = ‖(y : E)‖ := inv_injective hc
    apply Subtype.ext
    rw [← scale x, ← scale y, hnormeq, he]
  have hsurj : Function.Surjective radial := by
    intro y
    have hy : ‖(y : E)‖ = 1 := by
      simpa only [Metric.mem_sphere, dist_zero_right] using y.property
    have hy₀ : (y : E) ≠ 0 := by intro hz; simp [hz] at hy
    obtain ⟨i, hi⟩ := hcover y
    have hh := fanHeight_pos A i y hy₀ hi
    let r := (fanHeight A i y)⁻¹
    have hr : 0 < r := inv_pos.mpr hh
    let x : fanSection A := ⟨r • (y : E), i, fanCone_smul A i r y hr.le hi, by
      rw [fanHeight_smul, inv_mul_cancel₀ hh.ne']⟩
    refine ⟨x, Subtype.ext ?_⟩
    change ‖r • (y : E)‖⁻¹ • (r • (y : E)) = (y : E)
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos hr, hy, mul_one, smul_smul,
      inv_mul_cancel₀ hr.ne', one_smul]
  let eq := Equiv.ofBijective radial ⟨hinj, hsurj⟩
  letI : CompactSpace (fanSection A) := isCompact_iff_compactSpace.mp hcompact
  have hcontinuous : Continuous radial := by
    apply Continuous.subtype_mk
    exact (continuous_subtype_val.norm.inv₀ (fun x => (hnorm x).ne')).smul continuous_subtype_val
  exact Continuous.homeoOfEquivCompactToT2 (f := eq) hcontinuous

end Fan

end QBDMathlib.Ch11
