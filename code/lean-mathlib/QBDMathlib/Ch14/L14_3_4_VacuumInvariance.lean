module

public import Mathlib.Analysis.InnerProductSpace.LinearMap
public import Mathlib.Analysis.Normed.Module.Span

@[expose] public section

open scoped InnerProductSpace

namespace QBDMathlib.Ch14

theorem stationary_law_invariant {Law : Type*} (P act : Law → Law) (π : Law)
    (hπ : P π = π) (hunique : ∀ μ, P μ = μ → μ = π)
    (hequiv : Function.Commute P act) : act π = π :=
  hunique _ ((hequiv π).trans (congrArg act hπ))

section

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]

theorem vacuum_matrix_element (U : H ≃ₗᵢ[ℂ] H) {vac : H} (hU : U vac = vac) (A : H → H) :
    ⟪vac, U.symm (A (U vac))⟫_ℂ = ⟪vac, A vac⟫_ℂ := by
  calc
    _ = ⟪U vac, U (U.symm (A (U vac)))⟫_ℂ := (U.inner_map_map _ _).symm
    _ = _ := by rw [U.apply_symm_apply, hU]

def orderedFields (F : X → H → H) (fs : List X) : H → H :=
  fs.foldr (fun f rest => F f ∘ rest) id

theorem orderedFields_intertwine (F : X → H → H) (U : H ≃ₗᵢ[ℂ] H) (act : X → X)
    (h : ∀ f x, F (act f) (U x) = U (F f x)) (fs : List X) (x : H) :
    orderedFields F (fs.map act) (U x) = U (orderedFields F fs x) := by
  induction fs with
  | nil => rfl
  | cons f fs ih =>
    simp only [orderedFields, List.map_cons, List.foldr_cons, Function.comp_apply] at ih ⊢
    rw [ih, h]

theorem wightman_npoint_invariant (F : X → H → H) (U : H ≃ₗᵢ[ℂ] H) (act : X → X)
    {vac : H} (hU : U vac = vac) (h : ∀ f x, F (act f) (U x) = U (F f x)) (fs : List X) :
    ⟪vac, orderedFields F (fs.map act) vac⟫_ℂ = ⟪vac, orderedFields F fs vac⟫_ℂ := by
  have hw := orderedFields_intertwine F U act h fs vac
  rw [hU] at hw
  rw [hw]
  exact (congrArg (fun x => ⟪x, U (orderedFields F fs vac)⟫_ℂ) hU).symm.trans
    (U.inner_map_map _ _)

def IsCyclicVacuum (F : X → H → H) (vac : H) : Prop :=
  Dense (Submodule.span ℂ (Set.range fun fs : List X => orderedFields F fs vac) : Set H)

theorem vacuum_unique_up_to_phase {vac ψ : H} (hv : ‖vac‖ = 1) (hψ : ‖ψ‖ = 1)
    (hline : ψ ∈ ℂ ∙ vac) : ∃ z : ℂ, ‖z‖ = 1 ∧ ψ = z • vac := by
  obtain ⟨z, rfl⟩ := Submodule.mem_span_singleton.mp hline
  refine ⟨z, ?_, rfl⟩
  simpa [norm_smul, hv] using hψ

end
end QBDMathlib.Ch14
