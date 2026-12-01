module

public import QBD.Ch14.L14_3_6_MicrocausalityCore
public import QBDMathlib.Ch14.Defs
public import Mathlib.Analysis.InnerProductSpace.Continuous
public import Mathlib.Topology.Algebra.ConstMulAction

@[expose] public section

open Filter Set
open scoped Topology InnerProductSpace

namespace QBDMathlib.Ch14

def Spacelike (x y : SpacetimeIndex → ℝ) : Prop := 0 < quadraticForm minkowski (x - y)

def SpacelikeSupports {F : Type*} [Zero F] (f g : (SpacetimeIndex → ℝ) → F) : Prop :=
  ∀ x ∈ Function.support f, ∀ y ∈ Function.support g, Spacelike x y

def gradedCommutator {A : Type*} [Mul A] [AddGroup A] [SMul ℂ A] (p q : ℕ) (a b : A) : A :=
  a * b - ((-1 : ℂ) ^ (p * q)) • (b * a)

theorem local_graded_product_zero {A B : Type} {R : Type*} [Ring R]
    [QBD.Ch14.UnitalOperatorMul A] [QBD.Ch14.UnitalOperatorMul B]
    (ρ : QBD.Ch14.SignedPureTensor A B → R)
    (hmul : ∀ x y, ρ (x * y) = ρ x * ρ y)
    (hscale : ∀ (s : ℤ) x, ρ (x.scale s) = (s : R) * ρ x) (a : A) (b : B) (p q : ℕ) :
    let X := QBD.Ch14.SignedPureTensor.pure a 1 p 0
    let Y := QBD.Ch14.SignedPureTensor.pure 1 b 0 q
    ρ X * ρ Y - (-1 : R)^(p*q) * (ρ Y * ρ X) = 0 := by
  dsimp only
  apply sub_eq_zero.mpr
  have h := congrArg ρ (QBD.Ch14.SignedPureTensor.disjoint_supercommute a b p q)
  rw [hscale, hmul, hmul] at h
  simpa [QBD.Ch14.koszulSign] using h

theorem graded_product_limit {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    (D : Set H) (hD : Dense D) (s : ℂ) (AB BA : H → H)
    (ab ba : ℕ → H → H → ℂ)
    (hlocal : ∀ n ψ χ, ψ ∈ D → χ ∈ D → ab n ψ χ = s * ba n ψ χ)
    (hab : ∀ ψ χ, ψ ∈ D → χ ∈ D →
      Tendsto (fun n => ab n ψ χ) atTop (𝓝 (⟪ψ, AB χ⟫_ℂ)))
    (hba : ∀ ψ χ, ψ ∈ D → χ ∈ D →
      Tendsto (fun n => ba n ψ χ) atTop (𝓝 (⟪ψ, BA χ⟫_ℂ))) :
    ∀ χ ∈ D, AB χ - s • BA χ = 0 := by
  intro χ hχ
  let z := AB χ - s • BA χ
  have hz (ψ : H) (hψ : ψ ∈ D) : ⟪ψ, z⟫_ℂ = 0 := by
    have ht := (hab ψ χ hψ hχ).sub ((hba ψ χ hψ hχ).const_mul s)
    have heq : (fun n => ab n ψ χ - s * ba n ψ χ) = fun _ => 0 := by
      funext n
      rw [hlocal n ψ χ hψ hχ, sub_self]
    rw [heq] at ht
    simpa [z, inner_sub_right, inner_smul_right] using tendsto_nhds_unique ht tendsto_const_nhds
  have hall : ∀ ψ : H, ⟪ψ, z⟫_ℂ = 0 :=
    hD.induction (P := fun ψ => ⟪ψ, z⟫_ℂ = 0) hz
      (isClosed_eq (continuous_id.inner continuous_const) continuous_const)
  exact inner_self_eq_zero.mp (hall z)

end QBDMathlib.Ch14
