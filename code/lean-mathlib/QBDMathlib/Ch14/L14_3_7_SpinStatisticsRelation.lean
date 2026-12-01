module

public import QBD.Ch14.L14_3_7_SpinStatisticsCore
public import QBDMathlib.Ch14.L14_3_6_Microcausality
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

@[expose] public section

open Filter
open scoped Topology InnerProductSpace

namespace QBDMathlib.Ch14

theorem rotation_exchange_phase (twoSpin : ℕ) (k : ℤ) :
    Complex.exp (-2 * (Real.pi : ℂ) * Complex.I * (-(twoSpin : ℂ)/2 + (k : ℂ))) =
      (-1 : ℂ)^twoSpin := by
  rw [show -2 * (Real.pi : ℂ) * Complex.I * (-(twoSpin : ℂ)/2 + (k : ℂ)) =
      (twoSpin : ℂ) * ((Real.pi : ℂ) * Complex.I) +
        ((-k : ℤ) : ℂ) * (2 * (Real.pi : ℂ) * Complex.I) by push_cast; ring,
    Complex.exp_add, Complex.exp_nat_mul, Complex.exp_pi_mul_I,
    Complex.exp_int_mul_two_pi_mul_I, mul_one]

theorem represented_spin_locality {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    (D : Set H) (hD : Dense D) (n : ℕ) (AB BA : H → H) (ab ba : ℕ → H → H → ℂ)
    (hloc : ∀ t ψ χ, ψ ∈ D → χ ∈ D →
      ab t ψ χ = ((QBD.Ch14.koszulSign (QBD.Ch14.spinParity n) (QBD.Ch14.spinParity n) : ℤ) : ℂ) *
        ba t ψ χ)
    (hab : ∀ ψ χ, ψ ∈ D → χ ∈ D →
      Tendsto (fun t => ab t ψ χ) atTop (𝓝 (⟪ψ, AB χ⟫_ℂ)))
    (hba : ∀ ψ χ, ψ ∈ D → χ ∈ D →
      Tendsto (fun t => ba t ψ χ) atTop (𝓝 (⟪ψ, BA χ⟫_ℂ))) :
    ∀ χ ∈ D, AB χ - (-1 : ℂ)^n • BA χ = 0 := by
  apply graded_product_limit D hD _ AB BA ab ba _ hab hba
  intro t ψ χ hp hx
  simpa [QBD.Ch14.spinParity_self_sign, QBD.Ch14.spinParity_sign] using hloc t ψ χ hp hx

theorem integer_spin_commutator {H : Type*} [AddCommGroup H] [Module ℂ H]
    (n : ℕ) (x y : H) (h : x - ((-1 : ℂ)^(2*n)) • y = 0) : x - y = 0 := by
  simpa [pow_mul] using h

theorem half_integer_spin_anticommutator {H : Type*} [AddCommGroup H] [Module ℂ H]
    (n : ℕ) (x y : H) (h : x - ((-1 : ℂ)^(2*n+1)) • y = 0) : x + y = 0 := by
  simpa [pow_add, pow_mul, sub_neg_eq_add] using h

end QBDMathlib.Ch14
