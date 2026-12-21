module

public import QBD.Ch15.L15_3_3_MinCutOptimalityCore
public import Mathlib.Tactic

@[expose] public section

namespace QBDMathlib.Ch15

open QBD.Ch15

noncomputable def cutEdges {V : Type*} [Fintype V]
    (adj : V → V → Prop) (S : V → Prop) : Finset (V × V) :=
  by classical exact Finset.univ.filter (fun e => adj e.1 e.2 ∧ CutEdge S e)

def Separates {V : Type*} (S A B : V → Prop) : Prop :=
  (∀ v, A v → S v) ∧ (∀ v, B v → ¬ S v)

theorem cut_capacity_lower {V : Type*} [Fintype V] {adj : V → V → Prop} {k : ℕ}
    {S A B : V → Prop} (hs : Separates S A B) (start finish : Fin k → V)
    (P : ∀ i, CutWalk adj (start i) (finish i))
    (ha : ∀ i, A (start i)) (hb : ∀ i, B (finish i))
    (hd : ∀ i j, i ≠ j → ∀ e ∈ CutWalk.pathEdges (P i), e ∉ CutWalk.pathEdges (P j)) :
    k ≤ (cutEdges adj S).card := by
  classical
  obtain ⟨f, hf, hi⟩ := crossing_assignment S start finish P
    (fun i => hs.1 _ (ha i)) (fun i => hs.2 _ (hb i)) hd
  simpa using
    (Finset.card_le_card_of_injOn f (s := Finset.univ) (t := cutEdges adj S)
      (fun i _ => by
        simpa [cutEdges] using And.intro (CutWalk.edge_adj (P i) (hf i).1) (hf i).2)
      (fun i _ j _ h => hi i j h))

theorem cut_capacity_minimum {V : Type*} [Fintype V] {adj : V → V → Prop} {k : ℕ}
    {S₀ A B : V → Prop} (hs₀ : Separates S₀ A B) (hcard : (cutEdges adj S₀).card = k)
    (start finish : Fin k → V) (P : ∀ i, CutWalk adj (start i) (finish i))
    (ha : ∀ i, A (start i)) (hb : ∀ i, B (finish i))
    (hd : ∀ i j, i ≠ j → ∀ e ∈ CutWalk.pathEdges (P i), e ∉ CutWalk.pathEdges (P j)) :
    IsLeast {n | ∃ S, Separates S A B ∧ (cutEdges adj S).card = n} k := by
  refine ⟨⟨S₀, hs₀, hcard⟩, ?_⟩
  rintro _ ⟨S, hs, rfl⟩
  exact cut_capacity_lower hs start finish P ha hb hd

end QBDMathlib.Ch15
