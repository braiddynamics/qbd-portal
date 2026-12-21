module

public import QBD.Ch08.L8_1_2_BraidGroupIsomorphism
public import QBD.Ch08.L8_1_3_DistantCommutativity
public import QBD.Ch08.L8_1_4_YangBaxterRelations

@[expose] public section

open QBD.Ch06

namespace QBD.Ch08

theorem represented_artin_relations {n : Nat} {M : Type} [Mul M] [One M]
    (A : ArtinAssignment n M) (i j : Fin (n - 1)) :
    (i.val + 1 < j.val → A.pos i * A.pos j = A.pos j * A.pos i) ∧
    (i.val + 1 = j.val → A.pos i * A.pos j * A.pos i = A.pos j * A.pos i * A.pos j) := by
  constructor
  · intro gap
    simpa only [A.represent_mul, A.represent_generator] using congrArg A.represent
      (distant_commutativity i j gap)
  · intro adjacent
    simpa only [A.represent_mul, A.represent_generator] using congrArg A.represent
      (yang_baxter i j adjacent)

end QBD.Ch08

#print axioms QBD.Ch08.represented_artin_relations
