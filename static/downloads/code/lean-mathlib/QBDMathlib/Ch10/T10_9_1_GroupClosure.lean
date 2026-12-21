module

public import QBDMathlib.Ch10.L10_9_2_CliffordGeneration
public import QBDMathlib.Ch10.L10_9_3_SolovayKitaevDensity
public import QBDMathlib.Ch10.T10_8_2_TGate
public import Mathlib.Topology.Algebra.Group.ClosedSubgroup

@[expose] public section

namespace QBDMathlib.Ch10

open Matrix
open scoped Kronecker

/-- If full single-site groups and the available entanglers generate the target
register, dense local generators suffice. The continuous addressed embeddings
send local approximants to approximants in the register. -/
theorem dense_addressed_gate_closure {Local Register Site : Type*} [Group Local]
    [TopologicalSpace Local] [Group Register] [TopologicalSpace Register]
    [IsTopologicalGroup Register] (admitted : Set Local) (entanglers : Set Register)
    (address : Site → Local →* Register) (continuousAddress : ∀ i, Continuous (address i))
    (localDense : Dense (Subgroup.closure admitted : Set Local))
    (registerGenerates : Subgroup.closure
      ({u | ∃ i g, u = address i g} ∪ entanglers) = ⊤) :
    (Subgroup.closure ({u | ∃ i g, g ∈ admitted ∧ u = address i g} ∪ entanglers)).topologicalClosure =
      ⊤ := by
  let K : Subgroup Register :=
    Subgroup.closure ({u | ∃ i g, g ∈ admitted ∧ u = address i g} ∪ entanglers)
  change K.topologicalClosure = ⊤
  apply top_unique
  rw [← registerGenerates, Subgroup.closure_le]
  intro u hu
  rcases hu with ⟨i, g, rfl⟩ | hu
  · have incl : Subgroup.closure admitted ≤ K.topologicalClosure.comap (address i) := by
      rw [Subgroup.closure_le]
      intro x hx
      exact Subgroup.le_topologicalClosure _ (Subgroup.subset_closure (Or.inl ⟨i, x, hx, rfl⟩))
    exact closure_minimal (show (Subgroup.closure admitted : Set Local) ⊆
        (address i) ⁻¹' (K.topologicalClosure : Set Register) from incl)
      (K.isClosed_topologicalClosure.preimage (continuousAddress i)) (localDense g)
  · exact Subgroup.le_topologicalClosure _ (Subgroup.subset_closure (Or.inr hu))

theorem su2_ht_register_closure {Register Site : Type*} [Group Register]
    [TopologicalSpace Register] [IsTopologicalGroup Register] (entanglers : Set Register)
    (address : Site → SU2 →* Register) (continuousAddress : ∀ i, Continuous (address i))
    (registerGenerates : Subgroup.closure
      ({u | ∃ i g, u = address i g} ∪ entanglers) = ⊤) :
    (Subgroup.closure
      ({u | ∃ i g, g ∈ ({su2H, su2T} : Set SU2) ∧ u = address i g} ∪
        entanglers)).topologicalClosure = ⊤ :=
  dense_addressed_gate_closure {su2H, su2T} entanglers address continuousAddress
    su2_ht_dense registerGenerates

/-- The exact primitive identities, infinite order, and fixed-register
Solovay–Kitaev refinement bounds for a supplied recursion. -/
theorem group_closure_and_compilation (errors : ℕ → ℝ) (lengths : ℕ → ℕ)
    (nonneg : ∀ j, 0 ≤ errors j)
    (errorStep : ∀ j, errors (j + 1) ≤ errors j ^ (3 / 2 : ℝ))
    (lengthStep : ∀ j, lengths (j + 1) ≤ 5 * lengths j)
    (ε : ℝ) (hε : 0 < ε) (hbelow : ε < errors 0) (hbase : errors 0 < 1) :
    QBDMathlib.Core.QuantumGates.hadamard * QBDMathlib.Core.QuantumGates.hadamard = 1 ∧
    CZ * CZ = 1 ∧ gateT ^ 8 = 1 ∧
    gateT ^ 2 = gateS ∧
    ((1 : LogicalMatrix) ⊗ₖ QBDMathlib.Core.QuantumGates.hadamard) * CZ *
      ((1 : LogicalMatrix) ⊗ₖ QBDMathlib.Core.QuantumGates.hadamard) = CNOT ∧
    (∀ n : ℕ, 0 < n → htRotation ^ n ≠ 1) ∧
    errors (skDepth (errors 0) ε) ≤ ε ∧
    (lengths (skDepth (errors 0) ε) : ℝ) ≤
      5 * lengths 0 * (skRatio (errors 0) ε) ^ skExponent ∧
    (3.96 : ℝ) < skExponent ∧ skExponent < 3.98 := by
  obtain ⟨he, hl⟩ := solovay_kitaev_bound errors lengths nonneg errorStep lengthStep ε hε hbelow hbase
  exact ⟨hadamard_square, cz_square, gate_t_eighth, gate_t_square, controlled_z_to_cnot,
    ht_rotation_infinite_order, he, hl, sk_exponent_enclosure⟩

end QBDMathlib.Ch10
