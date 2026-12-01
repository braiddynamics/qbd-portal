module

public import Mathlib.Analysis.InnerProductSpace.Adjoint
public import Mathlib.Analysis.InnerProductSpace.l2Space

@[expose] public section

namespace QBDMathlib.Ch10

noncomputable section

variable (H : ℕ → Type*) [∀ N, NormedAddCommGroup (H N)] [∀ N, InnerProductSpace ℂ (H N)]

/-- The square-summable Hilbert direct sum of the graph-size sectors. -/
abbrev VertexFockSpace := lp H 2

def sizeSector (N : ℕ) (v : H N) : VertexFockSpace H := lp.single 2 N v

theorem size_sectors_orthogonal {N M : ℕ} (different : N ≠ M) (u : H N) (v : H M) :
    inner ℂ (sizeSector H N u) (sizeSector H M v) = 0 := by
  rw [sizeSector, lp.inner_single_left]
  simp [sizeSector, Pi.single_eq_of_ne different]

variable [∀ N, FiniteDimensional ℂ (H N)]

/-- A legal insertion maps the eligible subspace into the next size sector. -/
abbrev Insertion (N : ℕ) (E : Submodule ℂ (H N)) := E →ₗᵢ[ℂ] H (N + 1)

def removeMode {N : ℕ} {E : Submodule ℂ (H N)} (V : Insertion H N E) :
    H (N + 1) →ₗ[ℂ] E := V.toLinearMap.adjoint

theorem remove_insert {N : ℕ} {E : Submodule ℂ (H N)} (V : Insertion H N E) :
    (removeMode H V).comp V.toLinearMap = LinearMap.id := by
  apply LinearMap.ext
  intro x
  apply ext_inner_left ℂ
  intro y
  change inner ℂ y (V.toLinearMap.adjoint (V x)) = inner ℂ y x
  rw [LinearMap.adjoint_inner_right]
  exact V.inner_map_map y x

theorem remove_orthogonal {N : ℕ} {E : Submodule ℂ (H N)} (V : Insertion H N E)
    (w : H (N + 1)) (h : ∀ x : E, inner ℂ (V x) w = 0) :
    removeMode H V w = 0 := by
  apply ext_inner_left ℂ
  intro x
  rw [inner_zero_right, removeMode, LinearMap.adjoint_inner_right]
  exact h x

end

end QBDMathlib.Ch10
