module

public import QBDMathlib.Ch15.L15_5_5_SubEnsembleCorrelationSorting

@[expose] public section

namespace QBDMathlib.Ch15

open QBDMathlib.Core.Matrix
open QBDMathlib.Core.QuantumGates
open Matrix
open scoped BigOperators

theorem nonselective_partial_trace {α β η : Type*} [Fintype α] [Fintype β] [Fintype η]
    [DecidableEq α] [DecidableEq β] (ρ : Matrix (α × β) (α × β) ℂ) (P : η → Matrix β β ℂ)
    (hP : ∀ m, P m * P m = P m) (hc : ∑ m, P m = 1) :
    partialTraceB_gen (∑ m, tensor (1 : Matrix α α ℂ) (P m) *
      ρ * tensor (1 : Matrix α α ℂ) (P m)) = partialTraceB_gen ρ := by
  ext i j
  let lifted m := tensor (1 : Matrix α α ℂ) (P m)
  have scale (f : η → Matrix (α × β) (α × β) ℂ) :
      idlerBlock (∑ m, f m) i j = ∑ m, idlerBlock (f m) i j := by
    ext a b
    simp [idlerBlock, Matrix.sum_apply]
  change (idlerBlock (∑ m, lifted m * ρ * lifted m) i j).trace = (idlerBlock ρ i j).trace
  rw [scale, Matrix.trace_sum]
  simp_rw [lifted, idlerBlock_right, idlerBlock_left, sandwich_trace _ _ (hP _)]
  rw [← Matrix.trace_sum, ← Matrix.sum_mul, hc, one_mul]

theorem signal_effect_invariance {α β η : Type*} [Fintype α] [Fintype β] [Fintype η]
    [DecidableEq α] [DecidableEq β] (ρ : Matrix (α × β) (α × β) ℂ)
    (P : η → Matrix β β ℂ) (F : Matrix α α ℂ)
    (hP : ∀ m, P m * P m = P m) (hc : ∑ m, P m = 1) :
    (partialTraceB_gen (∑ m, tensor (1 : Matrix α α ℂ) (P m) *
      ρ * tensor (1 : Matrix α α ℂ) (P m)) * F).trace = (partialTraceB_gen ρ * F).trace := by
  rw [nonselective_partial_trace ρ P hP hc]

theorem conditional_state_preparation {α β η : Type*} [Fintype α] [Fintype β] [Fintype η]
    [DecidableEq α] [DecidableEq β]
    (ρ : Matrix (α × β) (α × β) ℂ) (P : η → Matrix β β ℂ) (F : Matrix α α ℂ)
    (hP : ∀ m, P m * P m = P m) (hc : ∑ m, P m = 1)
    (θ : ℝ) :
    (partialTraceB_gen (∑ m, tensor (1 : Matrix α α ℂ) (P m) *
      ρ * tensor (1 : Matrix α α ℂ) (P m)) * F).trace = (partialTraceB_gen ρ * F).trace ∧
    partialTraceB (condMap (idlerProjector (outer ketPlus)) rhoPhiPlus) = outer ketPlus ∧
    partialTraceB (condMap (idlerProjector (outer ketMinus)) rhoPhiPlus) = outer ketMinus ∧
    expectation plusPair (outer (psiPhi θ)) -
      expectation plusPair (dephasePaths (outer (psiPhi θ))) = (Real.cos θ : ℂ) / 4 ∧
    (1 / 2 : ℝ) * screenProbability θ ketPlus + (1 / 2 : ℝ) * screenProbability θ ketMinus = 1 / 2 :=
  ⟨signal_effect_invariance ρ P F hP hc, conditional_plus, conditional_minus,
    two_path_interference θ, aggregate_fringe θ⟩

end QBDMathlib.Ch15
