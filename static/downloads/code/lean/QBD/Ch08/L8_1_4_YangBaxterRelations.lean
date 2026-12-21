module

public import QBD.Ch08.L8_1_2_BraidGroupIsomorphism

@[expose] public section

open QBD.Ch06

namespace QBD.Ch08

theorem yang_baxter {n : Nat} (i j : Fin (n - 1)) (adjacent : i.val + 1 = j.val) :
    ArtinBraid.ofWord [generator i] * ArtinBraid.ofWord [generator j] * ArtinBraid.ofWord [generator i] =
      ArtinBraid.ofWord [generator j] * ArtinBraid.ofWord [generator i] * ArtinBraid.ofWord [generator j] :=
  Quot.sound (.braid i j adjacent [])

/-- An intertwiner transfers the slide to the encoded invariant image. -/
theorem yang_baxter_on_image {S V : Type} (encode : S → V)
    (a b : S → S) (A B : V → V) (ia : ∀ x, A (encode x) = encode (a x))
    (ib : ∀ x, B (encode x) = encode (b x)) (slide : ∀ x, a (b (a x)) = b (a (b x))) :
    ∀ x, A (B (A (encode x))) = B (A (B (encode x))) := by
  intro x
  simp only [ia, ib, slide]

end QBD.Ch08

#print axioms QBD.Ch08.yang_baxter
#print axioms QBD.Ch08.yang_baxter_on_image
