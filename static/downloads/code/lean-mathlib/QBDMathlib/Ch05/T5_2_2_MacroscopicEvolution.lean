module

public import QBDMathlib.Ch05.L5_2_3_VacuumPermittivity
public import QBDMathlib.Ch05.L5_2_4_GeometricAutocatalysis
public import QBDMathlib.Ch05.L5_2_5_FrictionalSuppression
public import QBDMathlib.Ch05.L5_2_6_EntropicCatalyticDecay
public import QBDMathlib.Ch05.L5_2_7_KramersMoyalExpansion
public import QBD.Ch05.L5_2_8_InitialDepthChordBound

@[expose] public section

open QBDMathlib.Ch04

namespace QBDMathlib.Ch05

theorem macroscopic_evolution (drive friction catalysis density : ℝ) :
    netFlux drive friction catalysis density =
      (drive + 9 * density ^ 2) * Real.exp (-6 * friction * density) -
        (1 / 2) * density * (1 + 6 * catalysis * density) := by
  unfold netFlux creationFlux
  rw [← additionProbability, frictional_suppression]
  rfl

theorem birth_death_moments (size birth death : ℝ) (nonzero : size ≠ 0) :
    (∑ j : Bool, ((if j then 1 else -1 : ℝ) / size) ^ (1 : ℕ) *
      (size * (if j then birth else death))) = birth - death ∧
    (∑ j : Bool, ((if j then 1 else -1 : ℝ) / size) ^ (2 : ℕ) *
      (size * (if j then birth else death))) = (birth + death) / size := by
  constructor
  · rw [kramers_moyal_expansion size nonzero]
    simp
    ring
  · rw [kramers_moyal_expansion size nonzero]
    norm_num [Fintype.sum_bool]
    ring

open Filter
open scoped Topology

theorem birth_death_generator_tendsto_netFlux (drive friction catalysis density : ℝ)
    (f : ℝ → ℝ) (x f' : ℝ) (derivative : HasDerivAt f f' x) :
    Tendsto (fun N : ℕ => jumpGenerator (N : ℝ) (fun b : Bool => if b then 1 else -1)
      (fun b => if b then creationFlux drive friction density
        else baselineDeletionFlux catalysis density) f x)
      atTop (𝓝 (netFlux drive friction catalysis density * f')) := by
  simpa [Fintype.sum_bool, netFlux, sub_eq_add_neg, add_comm] using
    kramers_moyal_taylor_limit (fun b : Bool => if b then 1 else -1)
      (fun b => if b then creationFlux drive friction density
        else baselineDeletionFlux catalysis density) f x f' derivative

end QBDMathlib.Ch05

#print axioms QBDMathlib.Ch05.macroscopic_evolution
#print axioms QBDMathlib.Ch05.birth_death_moments
#print axioms QBDMathlib.Ch05.birth_death_generator_tendsto_netFlux
