module

public import QBDMathlib.Ch04.L4_6_3_EuclideanTransitionMeasure
public import QBDMathlib.Ch04.L4_6_4_ThermodynamicArrow
public import QBDMathlib.Ch04.L4_6_5_ConditionalTriangleDrift
public import QBDMathlib.Ch04.FrozenTickKernel
public import QBD.Ch04.L4_6_6_ExactUnpumpedQuiescence
public import QBD.Ch04.L4_6_7_FiniteHorizonHeightBound
public import QBD.Ch04.L4_6_8_CommonHeightShiftEquivariance

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

theorem emergent_dynamics {X Y Ω : Type*} [Fintype X] [Fintype Y] [Fintype Ω] [DecidableEq Y]
    (realize : Ω → Y) (law : FiniteLaw Ω) (p q : FiniteLaw X) (K : X → FiniteLaw Y)
    (support : ∀ x, 0 < p.weight x → 0 < q.weight x) :
    (∑ y, pushWeight realize law.weight y = 1) ∧
    shannonEntropy p.weight ≤ shannonEntropy (fun xy : X × Y => p.weight xy.1 * (K xy.1).weight xy.2) ∧
    finiteKL (rowStep p.weight (fun x => (K x).weight))
      (rowStep q.weight (fun x => (K x).weight)) ≤ finiteKL p.weight q.weight :=
  ⟨pushforward_normalized realize law, trajectory_entropy_monotone p K,
    finite_kl_data_processing p q K support⟩

theorem emergent_dynamics_scheduler {N : ℕ} (G G' : TimestampedGraph (Fin N))
    {c : Int} (shift : CommonHeightShift G G' c) (A D : Edge (Fin N) → Prop)
    (incoming : ∀ e, retainedAdditions A e → ∃ x, G.edges (x, e.1))
    (M : ℕ) (bound : ∀ e, G.edges e → G.H e ≤ M) :
    CommonHeightShift (evolutionOperator G A D) (evolutionOperator G' A D) c ∧
    (∀ e, (evolutionOperator G A D).H e ≤ M + 1) :=
  ⟨evolution_height_shift shift A D incoming, evolution_height_bound G A D M bound⟩

theorem emergent_dynamics_frozen_kernel {N : ℕ} (G : TimestampedGraph (Fin N))
    (causal : CausalAdjacency G.E) (μ catalyst : ℝ) (mu : 0 ≤ μ) (cat : 0 ≤ catalyst) :
    let kernel := frozenTickKernel G μ catalyst mu cat
    (∑ H : FrozenSuccessor G, kernel.weight H) = 1 ∧
    ((∑ H : FrozenSuccessor G, kernel.weight H *
        ((directedTriangleCount H.val.E : ℝ) - (directedTriangleCount G.E : ℝ))) =
      (∑ t ∈ canonicalCandidateTriads G \ canonicalActiveTriads G,
        frozenTriadBirth G μ t * frozenTriadRetention G μ catalyst t) -
      ∑ t ∈ canonicalActiveTriads G, (1 - frozenTriadRetention G μ catalyst t)) ∧
    ((∀ ξ : FrozenTickOutcome G, 0 < (frozenTickLaw G μ catalyst mu cat).weight ξ →
      (realizeFrozenTick G ξ).E = G.E) ↔
      (IsEmpty (TriangleSite G) ∧
        ∀ a : AdditionSite G, ∃ a' : AdditionSite G, additionSiteEdge a' = (additionSiteEdge a).swap)) :=
  ⟨frozen_tick_kernel_normalized G μ catalyst mu cat,
    frozen_kernel_conditional_triangle_drift G μ catalyst mu cat,
    frozen_tick_kernel_quiescent G causal μ catalyst mu cat⟩

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.emergent_dynamics
#print axioms QBDMathlib.Ch04.emergent_dynamics_scheduler
#print axioms QBDMathlib.Ch04.emergent_dynamics_frozen_kernel
