module

public import QBD.Ch09.L9_2_5_DistantCommutativity

@[expose] public section

namespace QBD.Ch09

abbrev Register3 (K : Type) := K × K × K
abbrev Register5 (K : Type) := K × K × K × K × K

def firstPair (R : K × K → K × K) (p : Register3 K) : Register3 K :=
  let q := R (p.1, p.2.1)
  (q.1, q.2, p.2.2)

def secondPair (R : K × K → K × K) (p : Register3 K) : Register3 K :=
  (p.1, R p.2)

def liftPair (R : K × K → K × K) (i : Fin 4) (p : Register5 K) : Register5 K :=
  match i.val with
  | 0 =>
    let q := R (p.1, p.2.1)
    (q.1, q.2, p.2.2)
  | 1 =>
    let q := R (p.2.1, p.2.2.1)
    (p.1, q.1, q.2, p.2.2.2)
  | 2 =>
    let q := R (p.2.2.1, p.2.2.2.1)
    (p.1, p.2.1, q.1, q.2, p.2.2.2.2)
  | _ => (p.1, p.2.1, p.2.2.1, R p.2.2.2)

private theorem generator_cases (i : Fin 4) : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by
  decide +revert

private theorem adjacent_cases (i : Fin 3) : i = 0 ∨ i = 1 ∨ i = 2 := by
  decide +revert

theorem liftPair_inverse (R S : K × K → K × K) (h : ∀ p, S (R p) = p)
    (i : Fin 4) (p : Register5 K) : liftPair S i (liftPair R i p) = p := by
  rcases generator_cases i with rfl | rfl | rfl | rfl
  · exact congrArg (fun q : K × K => (q.1, q.2, p.2.2)) (h (p.1, p.2.1))
  · exact congrArg (fun q : K × K => (p.1, q.1, q.2, p.2.2.2)) (h (p.2.1, p.2.2.1))
  · exact congrArg (fun q : K × K => (p.1, p.2.1, q.1, q.2, p.2.2.2.2))
      (h (p.2.2.1, p.2.2.2.1))
  · exact congrArg (fun q : K × K => (p.1, p.2.1, p.2.2.1, q)) (h p.2.2.2)

theorem liftPair_distant (R : K × K → K × K) (i j : Fin 4) (h : Distant i j)
    (p : Register5 K) : liftPair R i (liftPair R j p) = liftPair R j (liftPair R i p) := by
  rcases generator_cases i with rfl | rfl | rfl | rfl <;>
    rcases generator_cases j with rfl | rfl | rfl | rfl <;>
    first | rfl | exact False.elim ((by decide : ¬ Distant _ _) h)

theorem liftPair_yang_baxter (R : K × K → K × K)
    (h : ∀ p, firstPair R (secondPair R (firstPair R p)) =
      secondPair R (firstPair R (secondPair R p))) (i : Fin 3) (p : Register5 K) :
    liftPair R i.castSucc (liftPair R i.succ (liftPair R i.castSucc p)) =
      liftPair R i.succ (liftPair R i.castSucc (liftPair R i.succ p)) := by
  rcases adjacent_cases i with rfl | rfl | rfl
  · exact congrArg (fun q : Register3 K => (q.1, q.2.1, q.2.2, p.2.2.2))
      (h (p.1, p.2.1, p.2.2.1))
  · exact congrArg (fun q : Register3 K => (p.1, q.1, q.2.1, q.2.2, p.2.2.2.2))
      (h (p.2.1, p.2.2.1, p.2.2.2.1))
  · exact congrArg (fun q : Register3 K => (p.1, p.2.1, q)) (h p.2.2)

theorem lifted_artin_relations (R S : K × K → K × K)
    (left : ∀ p, S (R p) = p) (right : ∀ p, R (S p) = p)
    (yangBaxter : ∀ p, firstPair R (secondPair R (firstPair R p)) =
      secondPair R (firstPair R (secondPair R p))) :
    (∀ i p, liftPair S i (liftPair R i p) = p ∧ liftPair R i (liftPair S i p) = p) ∧
    (∀ i j, Distant i j → ∀ p,
      liftPair R i (liftPair R j p) = liftPair R j (liftPair R i p)) ∧
    (∀ (i : Fin 3) p,
      liftPair R i.castSucc (liftPair R i.succ (liftPair R i.castSucc p)) =
        liftPair R i.succ (liftPair R i.castSucc (liftPair R i.succ p))) :=
  ⟨fun i p => ⟨liftPair_inverse R S left i p, liftPair_inverse S R right i p⟩,
    liftPair_distant R, liftPair_yang_baxter R yangBaxter⟩

/-- Pull back coefficient functions by a register map. For a reversible gate,
using the inverse map here gives its linear action on the configuration basis. -/
def coefficientLift (S : K × K → K × K) (i : Fin 4) (v : Register5 K → Rat) :
    Register5 K → Rat := fun p => v (liftPair S i p)

theorem coefficientLift_add (S : K × K → K × K) (i : Fin 4)
    (u v : Register5 K → Rat) :
    coefficientLift S i (fun p => u p + v p) =
      fun p => coefficientLift S i u p + coefficientLift S i v p := rfl

theorem coefficientLift_smul (S : K × K → K × K) (i : Fin 4) (a : Rat)
    (v : Register5 K → Rat) :
    coefficientLift S i (fun p => a * v p) = fun p => a * coefficientLift S i v p := rfl

theorem coefficientLift_artin (S : K × K → K × K)
    (yangBaxter : ∀ p, firstPair S (secondPair S (firstPair S p)) =
      secondPair S (firstPair S (secondPair S p))) :
    (∀ i j, Distant i j → ∀ v,
       coefficientLift S i (coefficientLift S j v) =
        coefficientLift S j (coefficientLift S i v)) ∧
    (∀ (i : Fin 3) v,
       coefficientLift S i.castSucc (coefficientLift S i.succ (coefficientLift S i.castSucc v)) =
        coefficientLift S i.succ (coefficientLift S i.castSucc (coefficientLift S i.succ v))) := by
  constructor
  · intro i j h v
    exact funext (fun p => congrArg v (liftPair_distant S j i (h.elim Or.inr Or.inl) p))
  · intro i v
    exact funext (fun p => congrArg v (liftPair_yang_baxter S yangBaxter i p))

end QBD.Ch09
