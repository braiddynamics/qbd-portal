module

public import QBD.Ch06.L6_2_5_ExclusionOfTwoRibbon
public import Mathlib.Topology.Algebra.Monoid

@[expose] public section

open QBD.Ch06 Set

namespace QBDMathlib.Ch06

/-- A continuous-multiplication Hausdorff target preserves commutativity
upon taking the topological closure of the two-strand image. -/
theorem two_ribbon_image_closure_commutes {M : Type} [Mul M] [TopologicalSpace M]
    [ContinuousMul M] [T2Space M] (f : ArtinBraid 2 → M)
    (mapMul : ∀ a b, f (a * b) = f a * f b)
    {x y : M} (hx : x ∈ closure (range f)) (hy : y ∈ closure (range f)) :
    x * y = y * x := by
  have closed (u : M) : IsClosed ({v | u * v = v * u} : Set M) :=
    isClosed_eq (continuous_const.mul continuous_id) (continuous_id.mul continuous_const)
  have original (a : ArtinBraid 2) : range f ⊆ {v | f a * v = v * f a} := by
    rintro _ ⟨b, rfl⟩
    exact two_ribbon_image_commutes f mapMul a b
  have allOriginal : range f ⊆ {v | y * v = v * y} := by
    rintro _ ⟨a, rfl⟩
    exact (show f a * y = y * f a from closure_minimal (original a) (closed (f a)) hy).symm
  exact (show y * x = x * y from closure_minimal allOriginal (closed y) hx).symm

end QBDMathlib.Ch06

#print axioms QBDMathlib.Ch06.two_ribbon_image_closure_commutes
