module

public import QBD.Ch14.Defs

@[expose] public section

namespace QBD.Ch14

open QBD.Ch11

private theorem walk_append {V : Type} {r : V → V → Prop} {x y z : V} {m n : Nat}
    (h : CausalGraph.Walk r x y m) (k : CausalGraph.Walk r y z n) :
    CausalGraph.Walk r x z (n + m) := by
  induction h with
  | nil => exact k
  | cons edge _ ih => exact .cons edge (ih k)

theorem causalOrder_trans {V : Type} (G : CausalGraph V) {x y z : V}
    (h : CausalOrder G x y) (k : CausalOrder G y z) : CausalOrder G x z := by
  obtain ⟨m, hm, hw⟩ := h
  obtain ⟨n, hn, kw⟩ := k
  exact ⟨n + m, by omega, walk_append hw kw⟩

theorem causalOrder_strict {V : Type} (G : CausalGraph V) (h : IsAcyclic G) :
    (∀ x, ¬ CausalOrder G x x) ∧
    (∀ x y, CausalOrder G x y → ¬ CausalOrder G y x) ∧
    (∀ x y z, CausalOrder G x y → CausalOrder G y z → CausalOrder G x z) :=
  ⟨h, fun x _ hxy hyx => h x (causalOrder_trans G hxy hyx),
    fun _ _ _ => causalOrder_trans G⟩

def causalIsomorphism {V M : Type} (r : V → V → Prop) (s : M → M → Prop)
    (φ : V → M) (hinj : Function.Injective φ) (hsurj : Function.Surjective φ)
    (hrel : ∀ x y, r x y ↔ s (φ x) (φ y)) : OrderIsomorphism r s :=
  ⟨⟨φ, hinj, hrel⟩, hsurj⟩

namespace OrderIsomorphism

variable {V M : Type} {r : V → V → Prop} {s : M → M → Prop}
    (φ : OrderIsomorphism r s)

theorem future_iff (p x : V) : causalFuture r p x ↔ causalFuture s (φ.toFun p) (φ.toFun x) :=
  or_congr ⟨congrArg φ.toFun, fun e => φ.injective e⟩ (φ.map_rel_iff p x)

theorem past_iff (q x : V) : causalPast r q x ↔ causalPast s (φ.toFun q) (φ.toFun x) :=
  φ.future_iff x q

theorem diamond_iff (p q x : V) :
    causalDiamond r p q x ↔ causalDiamond s (φ.toFun p) (φ.toFun q) (φ.toFun x) :=
  and_congr (φ.future_iff p x) (φ.past_iff q x)

theorem future_image (p : V) (z : M) :
    (∃ x, causalFuture r p x ∧ φ.toFun x = z) ↔ causalFuture s (φ.toFun p) z := by
  obtain ⟨x, rfl⟩ := φ.surjective z
  exact ⟨fun ⟨y, hy, h⟩ => φ.future_iff _ _ |>.mp (φ.injective h ▸ hy),
    fun h => ⟨x, (φ.future_iff _ _).mpr h, rfl⟩⟩

theorem past_image (q : V) (z : M) :
    (∃ x, causalPast r q x ∧ φ.toFun x = z) ↔ causalPast s (φ.toFun q) z := by
  obtain ⟨x, rfl⟩ := φ.surjective z
  exact ⟨fun ⟨y, hy, h⟩ => φ.past_iff _ _ |>.mp (φ.injective h ▸ hy),
    fun h => ⟨x, (φ.past_iff _ _).mpr h, rfl⟩⟩

theorem diamond_image (p q : V) (z : M) :
    (∃ x, causalDiamond r p q x ∧ φ.toFun x = z) ↔
      causalDiamond s (φ.toFun p) (φ.toFun q) z := by
  obtain ⟨x, rfl⟩ := φ.surjective z
  exact ⟨fun ⟨y, hy, h⟩ => φ.diamond_iff _ _ _ |>.mp (φ.injective h ▸ hy),
    fun h => ⟨x, (φ.diamond_iff _ _ _).mpr h, rfl⟩⟩

end OrderIsomorphism
end QBD.Ch14
