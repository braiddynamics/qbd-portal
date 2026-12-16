module

public import QBDMathlib.Ch17.L17_4_6_ExponentialConservation

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix NormedSpace
open scoped Matrix.Norms.L2Operator ComplexOrder InnerProductSpace
noncomputable section

variable {D : Type*} [Fintype D] [DecidableEq D]

variable {M : StarSubalgebra ℂ (Operator D)} {A : Operator D}

private theorem dual_retract {V W : Type*} [AddCommGroup V] [Module ℂ V]
    [AddCommGroup W] [Module ℂ W] [FiniteDimensional ℂ W]
    (i : W →ₗ[ℂ] V) (f : V →ₗ[ℂ] Module.Dual ℂ W) (hi : Function.Injective (f.comp i)) :
    ∃ q : V →ₗ[ℂ] W, (∀ x, f (i (q x)) = f x) ∧ ∀ y, q (i y) = y := by
  let E := LinearEquiv.ofInjectiveOfFinrankEq (f.comp i) hi Subspace.dual_finrank_eq.symm
  exact ⟨E.symm.toLinearMap.comp f, fun x => E.apply_symm_apply (f x), E.symm_apply_apply⟩

set_option maxHeartbeats 600000 in
/-- Trace duality gives a projection intertwining all left multiplications from M. -/
private theorem trace_projection (M : StarSubalgebra ℂ (Operator D)) :
    ∃ P : Operator D →ₗ[ℂ] Operator D, (∀ X, P X ∈ M) ∧ P 1 = 1 ∧
      ∀ B ∈ M, ∀ X, P (B * X) = B * P X := by
  let F : Operator D →ₗ[ℂ] Module.Dual ℂ M.toSubalgebra.toSubmodule :=
    { toFun := fun X =>
        { toFun := fun B => ((B : Operator D) * X).trace
          map_add' := by intros; simp [add_mul]
          map_smul' := by intros; simp }
      map_add' := by intros; apply LinearMap.ext; intro; simp [mul_add]
      map_smul' := by intros; apply LinearMap.ext; intro; simp }
  let G := F.comp M.toSubalgebra.toSubmodule.subtype
  have hi : Function.Injective G := by
    apply (injective_iff_map_eq_zero G).2
    intro X h
    apply Subtype.ext
    apply trace_conjTranspose_mul_self_eq_zero_iff.mp
    exact DFunLike.congr_fun h ⟨(X : Operator D)ᴴ, star_mem (s := M) X.property⟩
  obtain ⟨q, hq, hqi⟩ := dual_retract M.toSubalgebra.toSubmodule.subtype F hi
  let P := M.toSubalgebra.toSubmodule.subtype.comp q
  have hp (X : Operator D) (B : M.toSubalgebra.toSubmodule) : ((B : Operator D) * P X).trace =
      ((B : Operator D) * X).trace := DFunLike.congr_fun (hq X) B
  refine ⟨P, fun X => (q X).property, ?_, ?_⟩
  · exact congrArg (fun x : M.toSubalgebra.toSubmodule => (x : Operator D)) (hqi ⟨1,M.one_mem⟩)
  intro B hB X
  suffices he : q (B * X) = ⟨B * P X, M.mul_mem hB (q X).property⟩ from
    congrArg Subtype.val he
  apply hi
  apply LinearMap.ext
  intro C
  change ((C : Operator D) * P (B * X)).trace = ((C : Operator D) * (B * P X)).trace
  rw [hp, ← Matrix.mul_assoc, ← Matrix.mul_assoc]
  exact (hp X ⟨(C : Operator D) * B, M.mul_mem C.property hB⟩).symm

/-- Column blocks of the projection lie in the commutant. -/
theorem finite_bicommutation
    (h : ∀ T : Operator D, (∀ B ∈ M, Commute B T) → Commute A T) : A ∈ M := by
  obtain ⟨P, hm, ho, hp⟩ := trace_projection M
  let e (j : D) : D → ℂ := Pi.single j (1 : ℂ)
  have col (j : D) (x : D → ℂ) : P (A * vecMulVec x (e j)) = A * P (vecMulVec x (e j)) := by
    ext i k
    let L : (D → ℂ) →ₗ[ℂ] (D → ℂ) :=
      { toFun := fun y r => P (vecMulVec y (e j)) r k
        map_add' := by intros; simp [add_vecMulVec]; rfl
        map_smul' := by intros; simp [smul_vecMulVec]; rfl }
    have hc := h L.toMatrix' (by
      intro B hB
      apply Matrix.toLin'.injective
      apply LinearMap.ext
      intro y
      rw [toLin'_apply, toLin'_apply, ← mulVec_mulVec, ← mulVec_mulVec,
        LinearMap.toMatrix'_mulVec, LinearMap.toMatrix'_mulVec]
      change B *ᵥ (fun r => P (vecMulVec y (e j)) r k) =
        fun r => P (vecMulVec (B *ᵥ y) (e j)) r k
      rw [← mul_vecMulVec, hp B hB]
      rfl)
    have hx := congrArg (fun T : Operator D => T *ᵥ x) hc.eq
    change (A * L.toMatrix') *ᵥ x = (L.toMatrix' * A) *ᵥ x at hx
    rw [← mulVec_mulVec, ← mulVec_mulVec, LinearMap.toMatrix'_mulVec,
      LinearMap.toMatrix'_mulVec] at hx
    rw [mul_vecMulVec]
    exact congrFun hx.symm i
  have he : ∑ j, vecMulVec (e j) (e j) = 1 := by
    ext i k
    simp [Matrix.sum_apply, vecMulVec_apply, e, Pi.single_apply, Matrix.one_apply]
  have ha := show P (A * 1) = A * P 1 by
    rw [← he, Finset.mul_sum, map_sum, map_sum, Finset.mul_sum]
    exact Finset.sum_congr rfl fun j _ => col j _
  rw [ho, mul_one] at ha
  exact ha ▸ hm A

omit [DecidableEq D] in
theorem ray_conjugate {ρ U : Operator D} (h : RayState ρ) (hu : Uᴴ * U * ρ = ρ) :
    RayState (U * ρ * Uᴴ) := by
  obtain ⟨x, rfl, ht⟩ := h
  refine ⟨U *ᵥ x, ?_, ?_⟩
  · rw [mul_vecMulVec, vecMulVec_mul, star_mulVec]
  · rw [trace_mul_cycle, hu, ht]

theorem orbit_invariance (ha : A.IsHermitian) {U : Operator D}
    (p : ∀ ρ, RayState ρ → (U * ρ * Uᴴ * A).trace = (ρ * A).trace) :
    Uᴴ * A * U = A := by
  have tr (ρ B : Operator D) :
      (U * ρ * Uᴴ * B).trace = (ρ * (Uᴴ * B * U)).trace := by
    simp only [Matrix.mul_assoc]
    rw [trace_mul_comm U]
    simp only [Matrix.mul_assoc]
  have hcon : (Uᴴ * A * U).IsHermitian := by
    rw [IsHermitian, conjTranspose_mul, conjTranspose_mul, conjTranspose_conjTranspose,
      ha.eq, Matrix.mul_assoc]
  apply hermitian_determination hcon ha
  intro x hx
  let ρ := vecMulVec x.ofLp (star x.ofLp)
  have hr : RayState ρ := by
    refine ⟨_, rfl, ?_⟩
    unfold ρ
    rw [trace_vecMulVec, ← EuclideanSpace.inner_eq_star_dotProduct,
      inner_self_eq_norm_sq_to_K, hx]
    simp
  have eq := p ρ hr
  rw [tr] at eq
  have val (B : Operator D) (hb : B.IsHermitian) :
      ⟪B.toEuclideanLin x, x⟫_ℂ = (ρ * B).trace := by
    rw [Matrix.isSymmetric_toEuclideanLin_iff.mpr hb x x,
      EuclideanSpace.inner_eq_star_dotProduct, trace_mul_comm ρ, mul_vecMulVec, trace_vecMulVec]
    rfl
  rw [val _ hcon, val _ ha, eq]

theorem ray_invariance {S : Set (Operator D)} (ha : A.IsHermitian)
    (p : Predicts RayState S (fun ρ => (ρ * A).trace))
    {U : Operator D} (hu : U ∈ unitary _) (hc : ∀ B ∈ S, Commute U B) :
    Uᴴ * A * U = A := by
  have u : Uᴴ * U = 1 := hu.1
  have tr (ρ B : Operator D) :
      (U * ρ * Uᴴ * B).trace = (ρ * (Uᴴ * B * U)).trace := by
    simp only [Matrix.mul_assoc]
    rw [trace_mul_comm U]
    simp only [Matrix.mul_assoc]
  apply orbit_invariance ha
  intro ρ hr
  exact p _ _ (ray_conjugate hr (U := U) (by rw [u, one_mul])) hr (by
    intro B hB
    rw [tr, Matrix.mul_assoc Uᴴ, ← (hc B hB).eq, ← Matrix.mul_assoc Uᴴ, u, one_mul])

theorem predicts_commutes {S : Set (Operator D)} (ha : A.IsHermitian)
    (p : Predicts RayState S (fun ρ => (ρ * A).trace))
    {T : Operator D} (ht : T.IsHermitian) (hc : ∀ B ∈ S, Commute T B) :
    Commute T A := by
  have he : evolved T A = fun _ => A := funext fun t =>
    ray_invariance ha p (evolution_unitary ht t) (fun B hb => commutes_evolution (hc B hb) t)
  have d := evolved_derivative ht A
  rw [he] at d
  exact rate_zero_iff.mp (d.unique (hasDerivAt_const _ _))

theorem pure_restriction (ha : A.IsHermitian)
    (p : Predicts RayState (M : Set (Operator D)) (fun ρ => (ρ * A).trace)) : A ∈ M := by
  apply finite_bicommutation
  intro T h
  have hs (B : Operator D) (hb : B ∈ M) : Commute B Tᴴ := by
    have e := congrArg Matrix.conjTranspose (h Bᴴ (star_mem (s := M) hb)).eq
    rw [conjTranspose_mul, conjTranspose_mul, conjTranspose_conjTranspose] at e
    exact e.symm
  have hr := predicts_commutes ha p (T := T + Tᴴ)
    (by simp [IsHermitian, add_comm]) (fun B hb => ((h B hb).add_right (hs B hb)).symm)
  have hi := predicts_commutes ha p (T := Complex.I • (T - Tᴴ))
    (by simp [IsHermitian, ← smul_neg])
    (fun B hb => (((h B hb).sub_right (hs B hb)).smul_right _).symm)
  have hd : Commute (T - Tᴴ) A := by
    have eq := hi.eq
    rw [Matrix.smul_mul, Matrix.mul_smul] at eq
    exact smul_right_injective _ Complex.I_ne_zero eq
  have eq := (hr.add_left hd).eq
  rw [show T + Tᴴ + (T - Tᴴ) = (2 : ℂ) • T by rw [two_smul]; abel,
    Matrix.smul_mul, Matrix.mul_smul] at eq
  exact (smul_right_injective _ (by norm_num : (2 : ℂ) ≠ 0) eq).symm

theorem discrete_pullback {Φ : Operator D → Operator D} {K : Operator D}
    (ha : A.IsHermitian) (adj : ∀ ρ, (Φ ρ * K).trace = (ρ * A).trace) :
    Predicts IsDensity (M : Set (Operator D)) (fun ρ => (Φ ρ * K).trace) ↔ A ∈ M := by
  constructor
  · intro p
    apply pure_restriction ha
    intro ρ σ hρ hσ h
    dsimp only
    rw [← adj, ← adj]
    exact p ρ σ (ray_density hρ) (ray_density hσ) h
  · intro hA ρ σ _ _ h
    dsimp only
    rw [adj, adj]
    exact h A hA

end
end QBDMathlib.Ch17
