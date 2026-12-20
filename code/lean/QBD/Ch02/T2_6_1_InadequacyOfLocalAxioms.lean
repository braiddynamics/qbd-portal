module

public import QBD.Ch02.L2_6_2_EffectiveInfluence
public import QBD.Ch02.L2_6_3_StrictTimestamps
public import QBD.Ch02.L2_6_4_FailureOfReflexivity
public import QBD.Ch02.L2_6_5_FailureOfAsymmetry
public import QBD.Ch02.L2_6_6_CausalAcyclicityVsSpatialTriangulation
public import QBD.Ch02.L2_6_7_LeastConstructiveCountermodel
public import QBD.Ch02.L2_6_8_LeastStaticCountermodel

@[expose] public section

namespace QBD.Ch02

/-- The two local axioms permit both mutual effective influence and a closure diagonal. -/
theorem inadequacy_of_local_axioms :
    (∃ G : FinTimestampedGraph 4, SatisfiesAxiom1 G ∧ SatisfiesConstructiveAxiom2 G ∧
      ¬ SatisfiesAxiom3 G) ∧
    (∃ G : FinTimestampedGraph 5, SatisfiesAxiom1 G ∧ SatisfiesStaticAxiom2 G ∧
      SatisfiesConstructiveAxiom2 G ∧ (∀ a, ¬ FinMediated G a a) ∧
      ∃ a b, a ≠ b ∧ FinMediated G a b ∧ FinMediated G b a ∧ Reachable (FinMediated G) a a) := by
  obtain ⟨links, static, built, forward, backward, loop, _⟩ := butterfly_countermodel
  exact ⟨least_constructive_countermodel.2,
    ⟨butterfly, links, static, built, mediated_irreflexive _, 0, 2, by decide, forward, backward, loop⟩⟩

end QBD.Ch02

#print axioms QBD.Ch02.inadequacy_of_local_axioms
