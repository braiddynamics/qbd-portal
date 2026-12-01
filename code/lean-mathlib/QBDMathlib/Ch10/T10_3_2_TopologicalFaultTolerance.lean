module

public import QBD.Ch10.T10_2_2_BraidCodeConsistency
public import QBD.Ch10.L10_3_4_MinimumWeight
public import QBDMathlib.Ch10.L10_3_5_ThermodynamicCorrection
public import QBDMathlib.Ch10.L10_3_6_VertexFockSpaceFormalization

@[expose] public section

namespace QBDMathlib.Ch10

open QBD.Ch10
open scoped ComplexOrder unitInterval

abbrev BraidCheckIndex (m k : ℕ) (V : Type*) := (Fin m ⊕ Fin (k + 1)) ⊕ V

def SingleEdgeError (e : Fin n) (E : PauliOp n) : Prop :=
  E = singleX e ∨ E = singleY e ∨ E = singleZ e

theorem braid_single_edge_syndrome [DecidableEq V] (G : QBD.Ch10.SimpleGraph V n)
    (H : CycleIncidence m n) (plaquette : Fin (k + 1) → RibbonPlaquette G)
    (nonzero : ∀ e, (fun j => H j e) ≠ fun _ => false)
    (e : Fin n) (E : PauliOp n) (single : SingleEdgeError e E) :
    ∃ j, relativeSyndrome (braidChecks G H plaquette) E j = true := by
  have z : ∃ j, H j e = true := by
    classical
    by_contra h
    apply nonzero e
    funext j
    cases hj : H j e
    · rfl
    · exact False.elim (h ⟨j, hj⟩)
  obtain ⟨j, hj⟩ := z
  have hx : G.star (G.src e) e = true := by simp [QBD.Ch10.SimpleGraph.star]
  obtain ⟨dx, dy, dz⟩ := single_edge_detected (braidChecks G H plaquette) e
    ⟨.inl (.inl j), H j, rfl, hj⟩ ⟨.inr (G.src e), _, rfl, hx⟩
  rcases single with rfl | rfl | rfl
  · exact dx
  · exact dy
  · exact dz

theorem braid_single_edge_orthogonal [DecidableEq V] (G : QBD.Ch10.SimpleGraph V n)
    (H : CycleIncidence m n) (plaquette : Fin (k + 1) → RibbonPlaquette G)
    (nonzero : ∀ e, (fun j => H j e) ≠ fun _ => false)
    (M : SyndromeModel (braidChecks G H plaquette) State)
    (e : Fin n) (E : PauliOp n) (single : SingleEdgeError e E) (u v : State)
    (hu : ∀ j, M.check j u = u) (hv : ∀ j, M.check j v = v) :
    M.inner u (M.error E v) = 0 := by
  obtain ⟨j, hj⟩ := braid_single_edge_syndrome G H plaquette nonzero e E single
  exact (flipped_syndrome_orthogonal M E j hj u v (hu j) (hv j)).2

/-- Synthesis for a specified braid check system, recovery round, and legal
vertex mode. The low-weight scalar test is a premise on the full code. -/
theorem topological_fault_tolerance [DecidableEq V] [Fintype N] [DecidableEq N] [Fintype S]
    (G : QBD.Ch10.SimpleGraph V n) (H : CycleIncidence m n) (plaquette : Fin (k + 1) → RibbonPlaquette G)
    (strip : RibbonStrip k n) (stripChecks : ∀ j, strip.incidence j = (plaquette j).edges)
    (even : ∀ i v, overlapSize (H i) (G.star v) % 2 = 0)
    (nonzero : ∀ e, (fun j => H j e) ≠ fun _ => false)
    (distinct : ∀ e f, e ≠ f → (fun j => H j e) ≠ (fun j => H j f))
    (A : LogicalAction n State Scalar)
    (M : SyndromeModel (braidChecks G H plaquette) State)
    (low : ∀ P, ZeroSyndrome (braidChecks G H plaquette) P → pauliWeight P ≤ 2 → ActsAsScalar A P)
    (R : Recovery N S)
    (sectors : ℕ → Type*) [∀ i, NormedAddCommGroup (sectors i)]
    [∀ i, InnerProductSpace ℂ (sectors i)] [∀ i, FiniteDimensional ℂ (sectors i)]
    {size : ℕ} {eligible : Submodule ℂ (sectors size)} (insert : Insertion sectors size eligible) :
    BraidCodeConsistent G H plaquette strip ∧
    (∀ e E, SingleEdgeError e E →
      ∃ j, relativeSyndrome (braidChecks G H plaquette) E j = true) ∧
    (∀ e E, SingleEdgeError e E → ∀ u v,
      (∀ j, M.check j u = u) → (∀ j, M.check j v = v) → M.inner u (M.error E v) = 0) ∧
    (∀ d, IsCodeDistance (braidChecks G H plaquette) A d → 3 ≤ d) ∧
    (IsLogicalWeight (braidChecks G H plaquette) A 3 →
      IsCodeDistance (braidChecks G H plaquette) A 3) ∧
    (∑ s, (R.kraus s).conjTranspose * R.kraus s) = 1 ∧
    (∀ code E ρ s, code.conjTranspose = code → code * ρ * code = ρ →
      (∀ t, t ≠ s → R.projector t * E * code = 0) →
      R.projector s * E * code = E * code → R.inverse s * E * code = code →
      R.channel (E * ρ * E.conjTranspose) = ρ) ∧
    (∀ p : I, ∀ ψ : N → ℂ, dotProduct (star ψ) ψ = 1 → ∀ output : ℕ → Operator N,
      (∀ j, (output j).PosSemidef) → (∀ j ≤ 1, output j = pureDensity ψ) →
      1 - (n.choose 2 : ℝ) * (p : ℝ)^2 ≤ pureOverlap ψ (iidRecoveredState n p output)) ∧
    (∀ p : ℝ, 0 ≤ p → p ≤ 1 → 1 - (n.choose 2 : ℝ) * p^2 ≤ successfulMass n p) ∧
    (removeMode sectors insert).comp insert.toLinearMap = LinearMap.id ∧
    (∀ w, (∀ x, inner ℂ (insert x) w = 0) → removeMode sectors insert w = 0) :=
  ⟨braid_code_consistency G H plaquette strip stripChecks even nonzero distinct,
    braid_single_edge_syndrome G H plaquette nonzero,
    braid_single_edge_orthogonal G H plaquette nonzero M,
    fun _ hd => distance_at_least_three hd low, distance_eq_three_of_witness low,
    recovery_trace_preservation R, recovery_exact R, iid_pure_state_fidelity_bound n,
    independent_error_bound n, remove_insert sectors insert,
    remove_orthogonal sectors insert⟩

end QBDMathlib.Ch10
