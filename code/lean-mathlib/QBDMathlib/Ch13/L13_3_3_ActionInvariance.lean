module

public import QBDMathlib.Ch13.Defs
public import QBD.Ch13.L13_3_3_ActionInvarianceCore

@[expose] public section

open scoped BigOperators

namespace QBDMathlib.Ch13

open QBD.Ch11 QBD.Ch13 QBDMathlib.Ch11

variable {V : Type} {G : CausalGraph V}

private def vertexEquiv (φ : CausalAutomorphism G) : V ≃ V :=
  ⟨φ.toFun, φ.invFun, φ.left_inv, φ.right_inv⟩

theorem graphCost_invariant (φ : CausalAutomorphism G) (x y : V) :
    graphCost G (φ.toFun x) (φ.toFun y) = graphCost G x y := by
  simp only [graphCost, φ.distance_eq]

variable [Fintype V]

theorem causalDistribution_mass_invariant (φ : CausalAutomorphism G) (u x : V) :
    (causalDistribution G (φ.toFun u)).mass (φ.toFun x) =
      (causalDistribution G u).mass x := by
  simp only [causalDistribution, φ.lazyMeasure_eq]

/-- Pull a plan on relabeled vertices back to the original endpoints. -/
def pullCoupling (φ : CausalAutomorphism G) (u v : V)
    (π : Coupling (causalDistribution G (φ.toFun u)) (causalDistribution G (φ.toFun v))) :
    Coupling (causalDistribution G u) (causalDistribution G v) where
  mass x y := π.mass (φ.toFun x) (φ.toFun y)
  nonneg x y := π.nonneg _ _
  left x := by
    calc
      _ = ∑ y, π.mass (φ.toFun x) y := (vertexEquiv φ).sum_comp _
      _ = _ := (π.left _).trans (causalDistribution_mass_invariant φ u x)
  right y := by
    calc
      _ = ∑ x, π.mass x (φ.toFun y) := (vertexEquiv φ).sum_comp _
      _ = _ := (π.right _).trans (causalDistribution_mass_invariant φ v y)

theorem pullCoupling_cost (φ : CausalAutomorphism G) (u v : V)
    (π : Coupling (causalDistribution G (φ.toFun u)) (causalDistribution G (φ.toFun v))) :
    transportCost (graphCost G) (pullCoupling φ u v π) = transportCost (graphCost G) π := by
  unfold transportCost
  simp only [pullCoupling]
  calc
    _ = ∑ x, ∑ y, graphCost G (φ.toFun x) (φ.toFun y) * π.mass (φ.toFun x) (φ.toFun y) := by
      simp only [graphCost_invariant]
    _ = ∑ x, ∑ y, graphCost G (φ.toFun x) y * π.mass (φ.toFun x) y :=
      Finset.sum_congr rfl fun x _ => (vertexEquiv φ).sum_comp
        (fun y => graphCost G (φ.toFun x) y * π.mass (φ.toFun x) y)
    _ = _ := (vertexEquiv φ).sum_comp (fun x => ∑ y, graphCost G x y * π.mass x y)

private theorem W1_le_relabel (φ : CausalAutomorphism G) (u v : V) :
    W1 (graphCost G) (causalDistribution G u) (causalDistribution G v) ≤
      W1 (graphCost G) (causalDistribution G (φ.toFun u)) (causalDistribution G (φ.toFun v)) := by
  let : Nonempty (Coupling (causalDistribution G (φ.toFun u))
      (causalDistribution G (φ.toFun v))) := ⟨Coupling.independent _ _⟩
  apply le_ciInf
  intro π
  rw [← pullCoupling_cost φ u v π]
  exact W1_le_cost (fun _ _ => Nat.cast_nonneg _) _

/-- The upper bound uses the same pullback along the inverse, i.e. the pushforward. -/
theorem W1_invariant (φ : CausalAutomorphism G) (u v : V) :
    W1 (graphCost G) (causalDistribution G (φ.toFun u)) (causalDistribution G (φ.toFun v)) =
      W1 (graphCost G) (causalDistribution G u) (causalDistribution G v) := by
  refine le_antisymm ?_ (W1_le_relabel φ u v)
  simpa only [CausalAutomorphism.symm, φ.left_inv] using W1_le_relabel φ.symm (φ.toFun u) (φ.toFun v)

theorem curvature_invariant (φ : CausalAutomorphism G) (u v : V) :
    curvature (graphCost G) (causalDistribution G) (φ.toFun u) (φ.toFun v) =
      curvature (graphCost G) (causalDistribution G) u v := by
  simp only [curvature, W1_invariant, graphCost_invariant]

/-- Relabeling permutes the directed edge set and preserves every summand. -/
theorem action_invariant (φ : CausalAutomorphism G) :
    (∑ e ∈ edgeSet G, curvature (graphCost G) (causalDistribution G)
        (φ.toFun e.1) (φ.toFun e.2)) = action G (graphCost G) (causalDistribution G) := by
  classical
  unfold action
  refine Finset.sum_nbij' (Prod.map φ.toFun φ.toFun) (Prod.map φ.invFun φ.invFun) ?_ ?_ ?_ ?_ ?_
  · intro e
    simpa [edgeSet] using (φ.edge_iff e.1 e.2).2
  · intro e
    simpa [edgeSet, CausalAutomorphism.symm] using (φ.symm.edge_iff e.1 e.2).2
  · intro e _
    exact Prod.ext (φ.left_inv _) (φ.left_inv _)
  · intro e _
    exact Prod.ext (φ.right_inv _) (φ.right_inv _)
  · intro e _
    rfl

end QBDMathlib.Ch13
