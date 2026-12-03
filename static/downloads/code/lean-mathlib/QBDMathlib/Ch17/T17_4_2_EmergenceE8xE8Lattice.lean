module
public import QBDMathlib.Ch17.L17_4_7_LeftOscillatorTCancellation
@[expose] public section

open Complex
open scoped ComplexConjugate

namespace QBDMathlib.Ch17

noncomputable section

def rightSpin (θ₂ θ₃ θ₄ η : ℂ) : ℂ := (θ₃^4 - θ₄^4 - θ₂^4) / (2*η^12)

def heteroticTrace (y : ℝ) (E η θ₂ θ₃ θ₄ : ℂ) : ℂ :=
  ((y : ℂ)^4)⁻¹ * (E^2 / η^24) * conj (rightSpin θ₂ θ₃ θ₄ η)

theorem genus_one_T (y : ℝ) (E η θ₂ θ₃ θ₄ : ℂ) :
    heteroticTrace y E (etaPhase*η) (exp (Real.pi*I/4)*θ₂) θ₄ θ₃ =
      heteroticTrace y E η θ₂ θ₃ θ₄ := by
  have hphase : exp (Real.pi*I/4)^4 = -1 := by
    rw [← exp_nat_mul]
    push_cast
    rw [show (4 : ℂ) * (Real.pi*I/4) = Real.pi*I by ring, exp_pi_mul_I]
  unfold heteroticTrace rightSpin
  rw [mul_pow etaPhase η, etaPhase_pow24, one_mul, mul_pow etaPhase η,
    etaPhase_pow12, mul_pow (exp _) θ₂, hphase]
  congr 2
  rw [show θ₄^4 - θ₃^4 - -1*θ₂^4 = -(θ₃^4 - θ₄^4 - θ₂^4) by ring,
    show (2 : ℂ) * (-1*η^12) = -(2*η^12) by ring, neg_div_neg_eq]

theorem inversion_imaginary_part (τ : ℂ) :
    (-1 / τ).im = τ.im / normSq τ := by
  simp [neg_div, inv_im]

theorem inversion_measure (y J : ℝ) (hy : y ≠ 0) (hJ : J ≠ 0) :
    J⁻¹ ^ 2 / (y / J)^2 = 1 / y^2 := by field_simp

/-- The real derivative matrix of complex multiplication. For inversion the
multiplier is τ⁻². -/
def complexDerivativeMatrix (c : ℂ) : Matrix (Fin 2) (Fin 2) ℝ :=
  !![c.re, -c.im; c.im, c.re]

theorem complexDerivativeMatrix_det (c : ℂ) :
    (complexDerivativeMatrix c).det = normSq c := by
  simp [complexDerivativeMatrix, Matrix.det_fin_two, normSq_apply]

theorem modular_inversion_jacobian (τ : ℂ) :
    (complexDerivativeMatrix (τ⁻¹^2)).det = (normSq τ)⁻¹^2 := by
  rw [complexDerivativeMatrix_det, map_pow, map_inv₀]

theorem modular_inversion_measure (τ : ℂ) (hτ : τ ≠ 0) (hy : τ.im ≠ 0) :
    (complexDerivativeMatrix (τ⁻¹^2)).det / ((-1/τ).im)^2 = 1 / τ.im^2 := by
  rw [modular_inversion_jacobian, inversion_imaginary_part]
  exact inversion_measure _ _ hy (mt normSq_eq_zero.mp hτ)

/-- The inversion multiplier is checked for the left and right chiral factors,
before using the noncompact measure weight. -/
theorem genus_one_S (τ : ℂ) (hτ : τ ≠ 0) (hy : τ.im ≠ 0) (E η θ₂ θ₃ θ₄ u : ℂ)
    (hu : u^2 = -I*τ) :
    heteroticTrace (-1/τ).im (τ^4*E) (u*η) (u*θ₄) (u*θ₃) (u*θ₂) =
      heteroticTrace τ.im E η θ₂ θ₃ θ₄ := by
  have hJ : normSq τ ≠ 0 := mt normSq_eq_zero.mp hτ
  have hpair : (normSq τ : ℂ) = τ * conj τ := (mul_conj τ).symm
  have hi : I^2 = (-1 : ℂ) := I_sq
  have hu0 : u ≠ 0 := by
    intro hz
    subst u
    simp [I_ne_zero, hτ] at hu
  have hl : (τ^4*E)^2 / (u*η)^24 = τ⁻¹^4 * (E^2/η^24) := by
    rw [mul_pow, mul_pow, show u^24 = (u^2)^12 by ring, hu]
    have h₀ : (-I)^12 = (1 : ℂ) := by
      rw [show (-I : ℂ)^12 = (I^2)^6 by ring, hi]
      norm_num
    rw [mul_pow, h₀, one_mul]
    by_cases hη : η = 0
    · simp [hη]
    · field_simp [hτ, hη]
  have hr : rightSpin (u*θ₄) (u*θ₃) (u*θ₂) (u*η) =
      τ⁻¹^4 * rightSpin θ₂ θ₃ θ₄ η := by
    unfold rightSpin
    have h4 : u^4 = -τ^2 := by
      rw [show u^4 = (u^2)^2 by ring, hu, mul_pow, neg_sq, hi]
      ring
    have h12 : u^12 = -τ^6 := by rw [show u^12 = (u^4)^3 by ring, h4]; ring
    simp only [mul_pow, h4, h12]
    by_cases hη : η = 0
    · simp [hη]
    · field_simp [hτ, hη]
      ring
  unfold heteroticTrace
  rw [inversion_imaginary_part, hl, hr, map_mul, map_pow, map_inv₀]
  push_cast
  rw [hpair]
  have hy' : (τ.im : ℂ) ≠ 0 := by exact_mod_cast hy
  have hc : conj τ ≠ 0 := (map_ne_zero (starRingEnd ℂ)).mpr hτ
  field_simp [hy', hτ, hc]

theorem split_lattice_root_types (left right : List QBD.Ch17.ADEComponent)
    (hl : QBD.Ch17.ADEComponent.totalRank left ≤ 8)
    (hr : QBD.Ch17.ADEComponent.totalRank right ≤ 8)
    (hL : QBD.Ch17.ADEComponent.totalRoots left = 240)
    (hR : QBD.Ch17.ADEComponent.totalRoots right = 240) :
    left ++ right = [.E8, .E8] := by
  rw [rank8_root_system left hl hL, rank8_root_system right hr hR]
  rfl

open UpperHalfPlane EisensteinSeries ModularForm
open scoped MatrixGroups

theorem split_lattice_theta_recognition (left right : List QBD.Ch17.ADEComponent)
    (f g : ModularForm 𝒮ℒ 4)
    (hl : QBD.Ch17.ADEComponent.totalRank left ≤ 8)
    (hr : QBD.Ch17.ADEComponent.totalRank right ≤ 8)
    (hf₀ : (qExpansion 1 f).coeff 0 = 1) (hg₀ : (qExpansion 1 g).coeff 0 = 1)
    (hf₁ : (qExpansion 1 f).coeff 1 = (QBD.Ch17.ADEComponent.totalRoots left : ℂ))
    (hg₁ : (qExpansion 1 g).coeff 1 = (QBD.Ch17.ADEComponent.totalRoots right : ℂ)) :
    left ++ right = [.E8, .E8] ∧ ∀ τ : ℍ, f τ * g τ = E₄ τ ^ 2 := by
  refine ⟨split_lattice_root_types left right hl hr ?_ ?_, split_theta_product f g hf₀ hg₀⟩
  · rw [normalized_weight_four f hf₀, eisenstein_four_leading.2.1] at hf₁
    exact_mod_cast hf₁.symm
  · rw [normalized_weight_four g hg₀, eisenstein_four_leading.2.1] at hg₁
    exact_mod_cast hg₁.symm

end

end QBDMathlib.Ch17
