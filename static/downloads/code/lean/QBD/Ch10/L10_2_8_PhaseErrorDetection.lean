module

public import QBD.Ch10.L10_2_3_GeometricCommutation

@[expose] public section

namespace QBD.Ch10

def phaseSyndrome [DecidableEq V] (G : SimpleGraph V n) (e : Fin n) (v : V) : Bool :=
  symplecticInner (G.vertexCheck v) (singleZ e)

theorem phase_syndrome_endpoints [DecidableEq V] (G : SimpleGraph V n) (e : Fin n) (v : V) :
    phaseSyndrome G e v = true ↔ v = G.src e ∨ v = G.dst e := by
  simp [phaseSyndrome, SimpleGraph.vertexCheck, SimpleGraph.star]

theorem phase_syndrome_injective [DecidableEq V] (G : SimpleGraph V n) {e f : Fin n}
    (h : phaseSyndrome G e = phaseSyndrome G f) : e = f := by
  have hs := (phase_syndrome_endpoints G f (G.src e)).mp
    (congrFun h (G.src e) ▸ (phase_syndrome_endpoints G e (G.src e)).mpr (Or.inl rfl))
  have ht := (phase_syndrome_endpoints G f (G.dst e)).mp
    (congrFun h (G.dst e) ▸ (phase_syndrome_endpoints G e (G.dst e)).mpr (Or.inr rfl))
  rcases hs with hs | hs <;> rcases ht with ht | ht
  · exact False.elim (G.loopless e (hs.trans ht.symm))
  · exact G.simple e f (Or.inl ⟨hs, ht⟩)
  · exact G.simple e f (Or.inr ⟨hs, ht⟩)
  · exact False.elim (G.loopless e (hs.trans ht.symm))

end QBD.Ch10
