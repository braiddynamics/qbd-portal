module

public import QBD.Ch10.Defs

@[expose] public section

namespace QBD.Ch10

@[simp] theorem parityOn_false (es : List α) : parityOn (fun _ => false) es = false := by
  induction es with
  | nil => rfl
  | cons e es ih => simp [parityOn, ih]

theorem parityOn_even_iff (p : α → Bool) (es : List α) :
    parityOn p es = false ↔ (es.filter p).length % 2 = 0 := by
  induction es with
  | nil => simp [parityOn]
  | cons e es ih =>
    cases h : p e
    · simpa [parityOn, h] using ih
    · simp only [parityOn, h, List.filter_cons, ↓reduceIte, List.length_cons]
      cases hp : parityOn p es <;> simp [hp] at ih ⊢ <;> omega

theorem symplectic_symm (a b : PauliOp n) : symplecticInner a b = symplecticInner b a := by
  unfold symplecticInner
  congr 1
  funext e
  cases a.1 e <;> cases a.2 e <;> cases b.1 e <;> cases b.2 e <;> decide

theorem geometric_commute (c d : Support n) : pauliCommutes (pureZ c) (pureZ d) := by
  simp [pauliCommutes, symplecticInner, pureZ]

theorem geometric_vertex_commutes_iff (c s : Support n) :
    pauliCommutes (pureZ c) (pureX s) ↔ overlapSize c s % 2 = 0 := by
  simpa [pauliCommutes, symplecticInner, pureX, pureZ, overlapSize] using
    parityOn_even_iff (fun e => c e && s e) (List.finRange n)

theorem parityOn_single (es : List (Fin n)) (nodup : es.Nodup) (e : Fin n)
    (s : Support n) :
    parityOn (fun f => s f && single e f) es = (decide (e ∈ es) && s e) := by
  induction es with
  | nil => simp [parityOn]
  | cons f es ih =>
    have h := List.nodup_cons.mp nodup
    simp only [parityOn, ih h.2]
    by_cases he : f = e
    · subst f
      simp [single, h.1]
    · simp [single, he, Ne.symm he]

@[simp] theorem singleX_bit (z : Support n) (e : Fin n) :
    symplecticInner (pureZ z) (singleX e) = z e := by
  simpa [symplecticInner, singleX, pureX, pureZ] using
    parityOn_single (List.finRange n) (List.nodup_finRange n) e z

@[simp] theorem singleZ_bit (x : Support n) (e : Fin n) :
    symplecticInner (pureX x) (singleZ e) = x e := by
  simp only [symplecticInner, singleZ, pureX, pureZ, Bool.and_false, Bool.xor_false]
  simpa using parityOn_single (List.finRange n) (List.nodup_finRange n) e x

end QBD.Ch10
