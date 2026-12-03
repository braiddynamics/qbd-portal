module
public import QBDMathlib.Ch17.L17_4_4_SelfDualityModularS
@[expose] public section

open Matrix
open scoped BigOperators

namespace QBDMathlib.Ch17

def dualBy {V : Type*} (pairing : V → V → ℝ) (L : Set V) : Set V :=
  {v | ∀ w ∈ L, integralPairing (pairing v w)}

theorem dual_orthogonal_product {V W : Type*} [AddGroup V] [AddGroup W]
    (b : V → V → ℝ) (c : W → W → ℝ) (L : AddSubgroup V) (M : AddSubgroup W)
    (hb : ∀ v, b v 0 = 0) (hc : ∀ w, c w 0 = 0) :
    dualBy (fun v w : V × W => b v.1 w.1 + c v.2 w.2) ((L : Set V) ×ˢ (M : Set W)) =
      dualBy b L ×ˢ dualBy c M := by
  ext x
  constructor
  · intro h
    refine ⟨fun y hy => ?_, fun z hz => ?_⟩
    · simpa only [hc, add_zero] using h (y, 0) ⟨hy, M.zero_mem⟩
    · simpa only [hb, zero_add] using h (0, z) ⟨L.zero_mem, hz⟩
  · rintro ⟨h₁, h₂⟩ y ⟨hy, hz⟩
    obtain ⟨n, hn⟩ := h₁ y.1 hy
    obtain ⟨m, hm⟩ := h₂ y.2 hz
    exact ⟨n+m, by rw [Int.cast_add, ← hn, ← hm]⟩

theorem split_self_duality {V W : Type*} [AddGroup V] [AddGroup W]
    (b : V → V → ℝ) (c : W → W → ℝ) (L : AddSubgroup V) (M : AddSubgroup W)
    (hb : ∀ v, b v 0 = 0) (hc : ∀ w, c w 0 = 0)
    (hs : dualBy (fun v w : V × W => b v.1 w.1 + c v.2 w.2)
      ((L : Set V) ×ˢ (M : Set W)) = (L : Set V) ×ˢ (M : Set W)) :
    dualBy b L = L ∧ dualBy c M = M := by
  rw [dual_orthogonal_product b c L M hb hc] at hs
  have h := (Set.prod_eq_prod_iff_of_nonempty
    (show ((L : Set V) ×ˢ (M : Set W)).Nonempty from ⟨(0, 0), L.zero_mem, M.zero_mem⟩)).mp hs.symm
  exact ⟨h.1.symm, h.2.symm⟩

theorem split_evenness {V W : Type*} [AddGroup V] [AddGroup W]
    (b : V → V → ℝ) (c : W → W → ℝ) (L : AddSubgroup V) (M : AddSubgroup W)
    (hb : b 0 0 = 0) (hc : c 0 0 = 0)
    (he : ∀ x ∈ L, ∀ y ∈ M, ∃ z : ℤ, b x x + c y y = 2*z) :
    (∀ x ∈ L, ∃ z : ℤ, b x x = 2*z) ∧ (∀ y ∈ M, ∃ z : ℤ, c y y = 2*z) := by
  exact ⟨fun x hx => by simpa [hc] using he x hx 0 M.zero_mem,
    fun y hy => by simpa [hb] using he 0 L.zero_mem y hy⟩

theorem selfDual_sublattice_no_enlargement {V : Type*} [AddGroup V]
    (b : V → V → ℝ) (L M : AddSubgroup V) (hle : L ≤ M)
    (hs : dualBy b L = (L : Set V)) (hi : ∀ x ∈ M, ∀ y ∈ M, integralPairing (b x y)) :
    L = M := by
  apply le_antisymm hle
  intro x hx
  have hd : x ∈ dualBy b L := fun y hy => hi x hx y (hle hy)
  rw [hs] at hd
  exact hd

def e8Gram : Matrix (Fin 8) (Fin 8) ℤ :=
  !![2,-1,0,0,0,0,0,0;
     -1,2,-1,0,0,0,0,0;
     0,-1,2,-1,0,0,0,0;
     0,0,-1,2,-1,0,0,0;
     0,0,0,-1,2,-1,-1,0;
     0,0,0,0,-1,2,0,0;
     0,0,0,0,-1,0,2,-1;
     0,0,0,0,0,0,-1,2]

def doubledE8Basis : Matrix (Fin 8) (Fin 8) ℤ :=
  !![2,-2,0,0,0,0,0,0;
     0,2,-2,0,0,0,0,0;
     0,0,2,-2,0,0,0,0;
     0,0,0,2,-2,0,0,0;
     0,0,0,0,2,-2,0,0;
     0,0,0,0,0,2,-2,0;
     0,0,0,0,0,2,2,0;
     -1,-1,-1,-1,-1,-1,-1,-1]

theorem e8_gram_from_basis (i j : Fin 8) :
    ∑ k : Fin 8, doubledE8Basis i k * doubledE8Basis j k = 4 * e8Gram i j := by
  fin_cases i <;> fin_cases j <;> decide +kernel

theorem e8Gram_diagonal (i : Fin 8) : e8Gram i i = 2 := by
  fin_cases i <;> rfl

/-- Exact Laplace expansion on the first row, skipping zero entries. -/
def integralDet : (n : ℕ) → Matrix (Fin n) (Fin n) ℤ → ℤ
  | 0, _ => 1
  | n+1, A => ∑ j : Fin (n+1),
      if A 0 j = 0 then 0 else
        (-1)^j.val * A 0 j * integralDet n (A.submatrix Fin.succ j.succAbove)

theorem integralDet_correct (n : ℕ) (A : Matrix (Fin n) (Fin n) ℤ) :
    integralDet n A = A.det := by
  induction n with
  | zero => simp [integralDet]
  | succ n ih =>
    rw [integralDet, Matrix.det_succ_row_zero]
    apply Finset.sum_congr rfl
    intro j _
    rw [ih]
    split_ifs with h
    · simp [h]
    · rfl

set_option maxRecDepth 4096 in
set_option maxHeartbeats 2000000 in
theorem e8Gram_det : e8Gram.det = 1 := by
  rw [← integralDet_correct]
  decide +kernel

/-- Doubled coordinates for the integer coset, with increasing support indices. -/
def e8IntegerRoots : List (List ℤ) :=
  (List.range 8).flatMap fun i =>
    ((List.range 8).filter (i < ·)).flatMap fun j =>
      ([-2, 2] : List ℤ).flatMap fun a =>
        ([-2, 2] : List ℤ).map fun b =>
          (List.range 8).map fun k => if k = i then a else if k = j then b else 0

def e8HalfRoots : List (List ℤ) :=
  ((List.range 256).map fun n =>
      (List.range 8).map fun k => if n.testBit k then (-1 : ℤ) else 1).filter
    (fun v => v.count (-1) % 2 = 0)

def e8Roots : List (List ℤ) := e8IntegerRoots ++ e8HalfRoots

def doubledNorm (v : List ℤ) : ℤ := (v.map fun x => x*x).sum

theorem e8_root_counts :
    e8IntegerRoots.length = 112 ∧ e8HalfRoots.length = 128 ∧ e8Roots.length = 240 := by
  decide +kernel

set_option maxRecDepth 4096 in
set_option maxHeartbeats 2000000 in
theorem e8_root_enumeration :
    e8Roots.Nodup ∧ e8Roots.all (fun v => v.length = 8 && doubledNorm v = 8) = true := by
  decide +kernel

def e8DoubledLattice (v : List ℤ) : Prop :=
  v.length = 8 ∧ v.sum % 4 = 0 ∧
    ((∀ x ∈ v, x % 2 = 0) ∨ (∀ x ∈ v, x % 2 = 1))

theorem doubledNorm_coordinate (v : List ℤ) (x : ℤ) (hx : x ∈ v) :
    x*x ≤ doubledNorm v := by
  have hb (xs : List ℤ) : 0 ≤ doubledNorm xs := by
    apply List.sum_nonneg
    intro y hy
    obtain ⟨z, _, rfl⟩ := List.mem_map.mp hy
    exact mul_self_nonneg z
  induction v with
  | nil => contradiction
  | cons y v ih =>
    change x*x ≤ y*y + doubledNorm v
    rcases List.mem_cons.mp hx with rfl | h
    · linarith [hb v]
    · linarith [ih h, mul_self_nonneg y]

/-- Every norm-two lattice vector has one of the two root shapes. -/
theorem e8_norm_two_shapes (v : List ℤ) (hL : e8DoubledLattice v) (hN : doubledNorm v = 8) :
    ((∀ x ∈ v, x = -2 ∨ x = 0 ∨ x = 2) ∧ v.countP (· != 0) = 2) ∨
    ((∀ x ∈ v, x = -1 ∨ x = 1) ∧ v.count (-1) % 2 = 0) := by
  obtain ⟨hlen, hsum, hpar | hpar⟩ := hL
  · have hc (x : ℤ) (hx : x ∈ v) : x = -2 ∨ x = 0 ∨ x = 2 := by
      have hs : x*x ≤ 8 := (doubledNorm_coordinate v x hx).trans_eq hN
      have h₁ : x < 3 := by
        by_contra! hn
        nlinarith [mul_nonneg (by omega : 0 ≤ x-3) (by omega : 0 ≤ x+3)]
      have h₂ : -3 < x := by
        by_contra! hn
        nlinarith [mul_nonneg (by omega : 0 ≤ -x-3) (by omega : 0 ≤ -x+3)]
      have := hpar x hx
      omega
    have he (xs : List ℤ) (h : ∀ x ∈ xs, x = -2 ∨ x = 0 ∨ x = 2) :
        doubledNorm xs = 4 * (xs.countP (· != 0) : ℤ) := by
      induction xs with
      | nil => rfl
      | cons x xs ih =>
        have hh := ih (fun y hy => h y (List.mem_cons_of_mem _ hy))
        change x*x + doubledNorm xs = _
        rcases h x (by simp) with rfl | rfl | rfl <;>
          simp [hh] <;> ring
    have h := he v hc
    exact Or.inl ⟨hc, by omega⟩
  · have hc (x : ℤ) (hx : x ∈ v) : x = -1 ∨ x = 1 := by
      have hs : x*x ≤ 8 := (doubledNorm_coordinate v x hx).trans_eq hN
      have h₁ : x < 3 := by
        by_contra! hn
        nlinarith [mul_nonneg (by omega : 0 ≤ x-3) (by omega : 0 ≤ x+3)]
      have h₂ : -3 < x := by
        by_contra! hn
        nlinarith [mul_nonneg (by omega : 0 ≤ -x-3) (by omega : 0 ≤ -x+3)]
      have := hpar x hx
      omega
    have he (xs : List ℤ) (h : ∀ x ∈ xs, x = -1 ∨ x = 1) :
        xs.sum = (xs.length : ℤ) - 2 * (xs.count (-1) : ℤ) := by
      induction xs with
      | nil => rfl
      | cons x xs ih =>
        have hh := ih (fun y hy => h y (List.mem_cons_of_mem _ hy))
        rcases h x (by simp) with rfl | rfl <;> simp [hh] <;> ring
    have h := he v hc
    exact Or.inr ⟨hc, by omega⟩

private def encodeEvenCoordinate (k : Fin 3) : ℤ := 2*(k.val : ℤ)-2
private def encodeOddCoordinate (k : Fin 2) : ℤ := 2*(k.val : ℤ)-1

set_option maxRecDepth 16384 in
set_option maxHeartbeats 5000000 in
private theorem even_root_codes : ∀ x : Fin 8 → Fin 3,
    let v := List.ofFn (fun i => encodeEvenCoordinate (x i))
    doubledNorm v = 8 → v ∈ e8IntegerRoots := by
  decide +kernel

set_option maxRecDepth 16384 in
set_option maxHeartbeats 5000000 in
private theorem odd_root_codes : ∀ x : Fin 8 → Fin 2,
    let v := List.ofFn (fun i => encodeOddCoordinate (x i))
    v.count (-1) % 2 = 0 → v ∈ e8HalfRoots := by
  decide +kernel

theorem e8_norm_two_complete (v : List ℤ) (hL : e8DoubledLattice v) (hN : doubledNorm v = 8) :
    v ∈ e8Roots := by
  let w (i : Fin 8) : ℤ := v.get ⟨i.val, by rw [hL.1]; exact i.isLt⟩
  have hw : List.ofFn w = v := by
    apply List.ext_getElem
    · simpa using hL.1.symm
    · intro i hi hj
      rw [List.getElem_ofFn]
      rfl
  have hm (i : Fin 8) : w i ∈ v := by
    rw [← hw]
    exact List.mem_ofFn.mpr ⟨i, rfl⟩
  rw [e8Roots, List.mem_append]
  rcases e8_norm_two_shapes v hL hN with ⟨hc, _⟩ | ⟨hc, hcount⟩
  · let x (i : Fin 8) : Fin 3 := if w i = -2 then 0 else if w i = 0 then 1 else 2
    have he : (fun i => encodeEvenCoordinate (x i)) = w := by
      funext i
      rcases hc _ (hm i) with h | h | h <;> norm_num [x, encodeEvenCoordinate, h]
    apply Or.inl
    simpa only [he, hw] using even_root_codes x (by simpa only [he, hw] using hN)
  · let x (i : Fin 8) : Fin 2 := if w i = -1 then 0 else 1
    have he : (fun i => encodeOddCoordinate (x i)) = w := by
      funext i
      rcases hc _ (hm i) with h | h <;> norm_num [x, encodeOddCoordinate, h]
    apply Or.inr
    simpa only [he, hw] using odd_root_codes x (by simpa only [he, hw] using hcount)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 2000000 in
private theorem e8_root_lattice_certificate :
    e8Roots.all (fun v => v.length == 8 && v.sum % 4 == 0 &&
      (v.all (fun x => x % 2 == 0) || v.all (fun x => x % 2 == 1)) &&
      doubledNorm v == 8) = true := by decide +kernel

theorem e8_norm_two_iff (v : List ℤ) :
    v ∈ e8Roots ↔ e8DoubledLattice v ∧ doubledNorm v = 8 := by
  constructor
  · intro hv
    have h := List.all_eq_true.mp e8_root_lattice_certificate v hv
    simp only [Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq, List.all_eq_true] at h
    exact ⟨⟨h.1.1.1, h.1.1.2, h.1.2⟩, h.2⟩
  · exact fun h => e8_norm_two_complete v h.1 h.2

theorem rank8_root_system (cs : List QBD.Ch17.ADEComponent)
    (hr : QBD.Ch17.ADEComponent.totalRank cs ≤ 8)
    (hc : QBD.Ch17.ADEComponent.totalRoots cs = 240) : cs = [.E8] :=
  QBD.Ch17.ADEComponent.rank8_classification cs hr hc

end QBDMathlib.Ch17
