module

public import QBD.Ch10.L10_2_3_GeometricCommutation

@[expose] public section

namespace QBD.Ch10

theorem pureX_commute (a b : Support n) : pauliCommutes (pureX a) (pureX b) := by
  simp [pauliCommutes, symplecticInner, pureX]

theorem vertex_commute [DecidableEq V] (G : SimpleGraph V n) (u v : V) :
    pauliCommutes (G.vertexCheck u) (G.vertexCheck v) := pureX_commute _ _

end QBD.Ch10
