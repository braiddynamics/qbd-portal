module

public import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
public import Mathlib.Analysis.SpecialFunctions.Log.Deriv
public import Mathlib.Analysis.Calculus.Deriv.Add
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.Analysis.Matrix.HermitianFunctionalCalculus
public import Mathlib.Analysis.Matrix.PosDef
public import Mathlib.Analysis.Matrix.Normed
public import Mathlib.MeasureTheory.SpecificCodomains.Pi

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

section MatrixFirstLaw

open Matrix Unitary
open scoped ComplexOrder Matrix.Norms.Elementwise

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The spectral logarithm of a positive-definite density matrix. -/
noncomputable def matrixLog (ρ : Matrix ι ι ℂ) (hρ : ρ.PosDef) : Matrix ι ι ℂ :=
  hρ.isHermitian.cfc Real.log

noncomputable def modularHamiltonian (ρ : Matrix ι ι ℂ) (hρ : ρ.PosDef) : Matrix ι ι ℂ :=
  -matrixLog ρ hρ

/-- The resolvent integral for the logarithm's first-order variation. -/
noncomputable def resolventLogDeriv (ρ₀ δρ : Matrix ι ι ℂ) : Matrix ι ι ℂ :=
  ∫ s in Ioi (0 : ℝ), (ρ₀ + (s : ℂ) • 1)⁻¹ * δρ * (ρ₀ + (s : ℂ) • 1)⁻¹

private theorem integrable_resolvent_square {p : ℝ} (hp : 0 < p) :
    IntegrableOn (fun s : ℝ => 1 / (p + s)^2) (Ioi (0 : ℝ)) := by
  refine integrableOn_Ioi_deriv_of_nonneg' (g := fun s : ℝ => -(p + s)⁻¹) (l := 0) ?_
    (fun s _ => by positivity) ?_
  · intro s hs
    have h := (((hasDerivAt_id s).const_add p).inv
      (ne_of_gt (add_pos_of_pos_of_nonneg hp hs))).neg
    convert h using 1
    · rfl
    · simp only [id_eq, neg_div, neg_neg]
  · simpa using
      (tendsto_inv_atTop_zero.comp (tendsto_atTop_add_const_left atTop p tendsto_id)).neg

private theorem integrable_resolvent_entry {p q : ℝ} (hp : 0 < p) (hq : 0 < q) (a : ℂ) :
    IntegrableOn (fun s : ℝ => ((p : ℂ) + s)⁻¹ * a * ((q : ℂ) + s)⁻¹)
      (Ioi (0 : ℝ)) := by
  have hm : 0 < min p q := lt_min hp hq
  apply ((integrable_resolvent_square hm).const_mul ‖a‖).mono'
  · fun_prop
  · filter_upwards [ae_restrict_mem (μ := volume) measurableSet_Ioi] with s hs
    have hs' : 0 < s := hs
    have hmp : 0 < min p q + s := add_pos hm hs'
    have hinvp : (p + s)⁻¹ ≤ (min p q + s)⁻¹ :=
      inv_anti₀ hmp (add_le_add_left (min_le_left _ _) _)
    have hinvq : (q + s)⁻¹ ≤ (min p q + s)⁻¹ :=
      inv_anti₀ hmp (add_le_add_left (min_le_right _ _) _)
    rw [norm_mul, norm_mul, norm_inv, norm_inv, ← Complex.ofReal_add, ← Complex.ofReal_add,
      Complex.norm_real, Complex.norm_real, Real.norm_of_nonneg (by positivity),
      Real.norm_of_nonneg (by positivity)]
    calc
      (p + s)⁻¹ * ‖a‖ * (q + s)⁻¹ ≤ (min p q + s)⁻¹ * ‖a‖ * (min p q + s)⁻¹ := by
        gcongr
      _ = _ := by rw [one_div, ← inv_pow]; ring

private theorem integral_resolvent_entry_diag {p : ℝ} (hp : 0 < p) (a : ℂ) :
    (∫ s in Ioi (0 : ℝ), ((p : ℂ) + s)⁻¹ * a * ((p : ℂ) + s)⁻¹) = a * (p : ℂ)⁻¹ := by
  calc
    _ = ∫ s in Ioi (0 : ℝ), a * ((1 / (p + s)^2 : ℝ) : ℂ) := by
      congr 1
      ext s
      push_cast
      rw [one_div, ← inv_pow]
      ring
    _ = _ := by
      rw [integral_const_mul, integral_complex_ofReal, resolvent_square_integral hp]
      push_cast
      rw [one_div]

/-- The resolvent contribution to the entropy variation is exactly the trace variation. -/
theorem trace_mul_resolventLogDeriv (ρ₀ δρ : Matrix ι ι ℂ) (hρ₀ : ρ₀.PosDef) :
    (ρ₀ * resolventLogDeriv ρ₀ δρ).trace = δρ.trace := by
  let eigenvalues := hρ₀.isHermitian.eigenvalues
  let C := conjStarAlgAut ℂ (Matrix ι ι ℂ) hρ₀.isHermitian.eigenvectorUnitary
  let D : Matrix ι ι ℂ := diagonal fun i => (eigenvalues i : ℂ)
  let E := C.symm δρ
  let R (s : ℝ) : Matrix ι ι ℂ := diagonal fun i => ((eigenvalues i : ℂ) + s)⁻¹
  let f (s : ℝ) := R s * E * R s
  have hD : ρ₀ = C D := hρ₀.isHermitian.spectral_theorem
  have hE : C E = δρ := C.apply_symm_apply δρ
  have hR (s : ℝ) (hs : s ∈ Ioi (0 : ℝ)) : (ρ₀ + (s : ℂ) • 1)⁻¹ = C (R s) := by
    apply Matrix.inv_eq_right_inv
    rw [hD, ← map_one C, ← map_smul C, ← map_add C, ← map_mul C]
    congr 1
    rw [smul_one_eq_diagonal, show D = diagonal (fun i => (eigenvalues i : ℂ)) from rfl,
      diagonal_add, show R s = diagonal (fun i => ((eigenvalues i : ℂ) + s)⁻¹) from rfl,
      diagonal_mul_diagonal]
    ext i j
    by_cases hij : i = j
    · subst j
      have hp : 0 < eigenvalues i + s := add_pos (hρ₀.eigenvalues_pos i) hs
      have hn : (eigenvalues i : ℂ) + s ≠ 0 := by exact_mod_cast hp.ne'
      simp [hn]
    · simp [hij]
  have hf : IntegrableOn (fun s i j => f s i j) (Ioi (0 : ℝ)) := by
    refine Integrable.of_eval fun i => Integrable.of_eval fun j => ?_
    simpa only [IntegrableOn, f, R, eigenvalues, mul_diagonal, diagonal_mul] using
      integrable_resolvent_entry (hρ₀.eigenvalues_pos i) (hρ₀.eigenvalues_pos j) (E i j)
  let L := C.toAlgEquiv.toLinearEquiv.toLinearMap.toContinuousLinearMap
  have hIntegral : resolventLogDeriv ρ₀ δρ = C (∫ s in Ioi (0 : ℝ), f s) := by
    unfold resolventLogDeriv
    calc
      _ = ∫ s in Ioi (0 : ℝ), C (f s) := by
        apply setIntegral_congr_fun measurableSet_Ioi
        intro s hs
        change (ρ₀ + (s : ℂ) • 1)⁻¹ * δρ * (ρ₀ + (s : ℂ) • 1)⁻¹ = C (f s)
        rw [hR s hs, ← hE, ← map_mul C, ← map_mul C]
      _ = _ := L.integral_comp_comm hf
  have hTrace (A : Matrix ι ι ℂ) : (C A).trace = A.trace := by
    simp [C, conjStarAlgAut_apply, trace_mul_cycle]
  rw [hIntegral, hD, ← map_mul C, hTrace, ← hE, hTrace]
  unfold Matrix.trace
  apply Finset.sum_congr rfl
  intro i _
  change (D * (∫ s in Ioi (0 : ℝ), f s)) i i = E i i
  let entry := (Matrix.entryLinearMap ℂ ℂ i i).toContinuousLinearMap
  have hEntry : (∫ s in Ioi (0 : ℝ), f s) i i = ∫ s in Ioi (0 : ℝ), f s i i :=
    (entry.integral_comp_comm hf).symm
  rw [show D = diagonal (fun i => (eigenvalues i : ℂ)) from rfl, diagonal_mul, hEntry]
  simp only [f, R, mul_diagonal, diagonal_mul]
  rw [integral_resolvent_entry_diag (hρ₀.eigenvalues_pos i), mul_comm (E i i), ← mul_assoc,
    mul_inv_cancel₀ (by exact_mod_cast (hρ₀.eigenvalues_pos i).ne'), one_mul]

/-- The first-order entropy expression for an arbitrary traceless perturbation. -/
theorem matrix_entanglement_first_order (ρ₀ δρ : Matrix ι ι ℂ) (hρ₀ : ρ₀.PosDef)
    (htrace : δρ.trace = 0) :
    -(δρ * matrixLog ρ₀ hρ₀ + ρ₀ * resolventLogDeriv ρ₀ δρ).trace =
      (modularHamiltonian ρ₀ hρ₀ * δρ).trace := by
  rw [trace_add, trace_mul_resolventLogDeriv ρ₀ δρ hρ₀, htrace, add_zero,
    modularHamiltonian, neg_mul, trace_neg, trace_mul_comm]

end MatrixFirstLaw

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
