module

public import QBDMathlib.Ch17.BranchCompatibilityDefs

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix
open scoped InnerProductSpace ComplexOrder
noncomputable section

variable {D : Type*} [Fintype D] [DecidableEq D]

private theorem ray_extension (A B : Operator D)
    (h : ∀ x : EuclideanSpace ℂ D, ‖x‖ = 1 →
      ⟪A.toEuclideanLin x, x⟫_ℂ = ⟪B.toEuclideanLin x, x⟫_ℂ)
    (x : EuclideanSpace ℂ D) : ⟪A.toEuclideanLin x, x⟫_ℂ = ⟪B.toEuclideanLin x, x⟫_ℂ := by
  by_cases hx : x = 0
  · simp [hx]
  have hn := h _ (NormedSpace.norm_normalize hx)
  have hs : (‖x‖ : ℂ) • NormedSpace.normalize x = x := by
    rw [Complex.coe_smul, NormedSpace.norm_smul_normalize]
  conv_lhs => rw [← hs, map_smul, inner_smul_left, inner_smul_right, hn]
  conv_rhs => rw [← hs, map_smul, inner_smul_left, inner_smul_right]

theorem hermitian_determination {A B : Operator D} (ha : A.IsHermitian) (hb : B.IsHermitian)
    (h : ∀ x : EuclideanSpace ℂ D, ‖x‖ = 1 →
      (⟪A.toEuclideanLin x, x⟫_ℂ).re = (⟪B.toEuclideanLin x, x⟫_ℂ).re) :
    A = B := by
  have realPart (M : Operator D) (hm : M.IsHermitian) (x : EuclideanSpace ℂ D) :
      (⟪M.toEuclideanLin x, x⟫_ℂ).im = 0 := by
    have hs := Matrix.isSymmetric_toEuclideanLin_iff.mpr hm
    rw [hs x x]
    exact hs.im_inner_self_apply x
  have eq := ray_extension A B (fun x hx =>
    Complex.ext (h x hx) ((realPart A ha x).trans (realPart B hb x).symm))
  apply Matrix.toEuclideanLin.injective
  apply LinearMap.ext
  intro y
  apply ext_inner_right ℂ
  intro x
  rw [inner_map_polarization, inner_map_polarization B.toEuclideanLin]
  simp only [eq]

end
end QBDMathlib.Ch17
