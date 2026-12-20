module

public import QBD.Ch04.L4_2_2_IdentityCaus
public import QBD.Ch04.L4_2_3_AssociativityCaus
public import QBD.Ch04.L4_2_4_TimestampMonotonicity
public import QBD.Ch04.L4_2_5_IdentityHist
public import QBD.Ch04.L4_2_6_AssociativityHist
public import QBD.Ch04.L4_2_7_TopologicalInjectivity
public import QBD.Ch04.L4_2_8_EffectiveInfluenceEncoding
public import QBD.Ch04.L4_2_9_PartialOrderProperty

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem categorical_validity {V : Type} (G : RelTimestampedGraph V)
    (acyclic : AcyclicEffectiveCausality G) :
    (∀ a b (p : CausHom G a b), causComp (causId G a) p = p ∧ causComp p (causId G b) = p) ∧
    (∀ a b c d (p : CausHom G a b) (q : CausHom G b c) (r : CausHom G c d),
      causComp (causComp p q) r = causComp p (causComp q r)) ∧
    (∀ a b, Nonempty (EffectiveHom G a b) ↔ Mediated G a b) ∧
    (∀ a, ¬ Reachable (Mediated G) a a) :=
  ⟨fun _ _ => caus_identity, fun _ _ _ _ => caus_associativity,
    effective_influence_encoding G, (influence_strict_partial_order G acyclic).2.1⟩

theorem historical_category_validity {N : Nat} (A B C D : History N)
    (h : HistoricalInclusion A B) (k : HistoricalInclusion B C) (l : HistoricalInclusion C D)
    (x : Subtype A) :
    historyInclude (historical_inclusion_id B) (historyInclude h x) = historyInclude h x ∧
    historyInclude (historical_inclusion_trans (historical_inclusion_trans h k) l) x =
      historyInclude (historical_inclusion_trans h (historical_inclusion_trans k l)) x ∧
    (∀ y : Subtype A, historyInclude h x = historyInclude h y → x = y) :=
  ⟨(historical_identity h x).1, historical_associativity h k l x,
    fun _ => historical_inclusion_injective h⟩

end QBD.Ch04

#print axioms QBD.Ch04.categorical_validity
#print axioms QBD.Ch04.historical_category_validity
