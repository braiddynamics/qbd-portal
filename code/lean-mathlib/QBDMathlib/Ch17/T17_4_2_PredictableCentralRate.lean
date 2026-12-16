module

public import QBDMathlib.Ch17.L17_4_3_PureRestriction
public import QBDMathlib.Ch17.L17_4_5_TraceOrthogonality

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix NormedSpace
open scoped Matrix.Norms.L2Operator ComplexOrder InnerProductSpace
noncomputable section

variable {D : Type*} [Fintype D] [DecidableEq D]

variable {H K : Operator D}

theorem rate_membership {M : StarSubalgebra ℂ (Operator D)}
    (h : H.IsHermitian) (k : K.IsHermitian)
    (p : Predicts RayState (M : Set (Operator D)) (initialMean H K)) :
    rate H K ∈ M := by
  apply pure_restriction (rate_hermitian h k)
  intro ρ σ hρ hσ a
  simp only [← initial_derivative h]
  exact p ρ σ hρ hσ a

theorem predictable_central_rate {M : StarSubalgebra ℂ (Operator D)}
    (h : H.IsHermitian) (k : K.IsHermitian)
    (c : ∀ B ∈ M, Commute K B)
    (p : Predicts IsDensity (M : Set (Operator D)) (initialMean H K)) :
    ∀ t, evolved H K t = K := by
  have hm := rate_membership (M := M) h k
    (fun ρ σ hr hs => p ρ σ (ray_density hr) (ray_density hs))
  exact exponential_conservation h
    (rate_zero_iff.mp (rate_vanishes (c _ (star_mem (s := M) hm))))

theorem predictable_pure_rate {S : Set (Operator D)}
    (h : H.IsHermitian) (k : K.IsHermitian)
    (c : ∀ B ∈ S, Commute K B)
    (p : Predicts RayState S (initialMean H K)) :
    ∀ t, evolved H K t = K := by
  have hc : Commute K (rate H K) := by
    apply predicts_commutes (rate_hermitian h k) _ k c
    intro ρ σ hρ hσ a
    simp only [← initial_derivative h]
    exact p ρ σ hρ hσ a
  apply exponential_conservation h
  apply rate_zero_iff.mp
  apply rate_vanishes
  rwa [(rate_hermitian h k).eq]

/-- Only pairs along K's own unitary orbits need be compared. -/
theorem orbit_rate_conservation (h : H.IsHermitian) (k : K.IsHermitian)
    (p : ∀ (t : ℝ) ρ, RayState ρ →
      initialMean H K (evolution K t * ρ * (evolution K t)ᴴ) = initialMean H K ρ) :
    ∀ t, evolved H K t = K := by
  have he : evolved K (rate H K) = fun _ => rate H K := by
    funext t
    apply orbit_invariance (rate_hermitian h k)
    intro ρ hr
    rw [← initial_derivative h, ← initial_derivative h]
    exact p t ρ hr
  have d := evolved_derivative k (rate H K)
  rw [he] at d
  apply exponential_conservation h
  apply rate_zero_iff.mp
  apply rate_vanishes
  rw [(rate_hermitian h k).eq]
  exact rate_zero_iff.mp (d.unique (hasDerivAt_const _ _))

end
end QBDMathlib.Ch17
