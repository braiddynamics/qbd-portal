module

public import QBD.Ch03.L3_5_4_HardConstraintValidity
public import QBD.Ch03.BinaryPauli

@[expose] public section

namespace QBD.Ch03

variable {N : Nat}

def pauliZ (e : OffDiagonal N) : Diagonal N := fun x => if x e then -1 else 1

def pairProductCheck (e f : OffDiagonal N) : Diagonal N := fun x => pauliZ e x * pauliZ f x

/-- Diagonal operators commute by multiplication of their basis eigenvalues. -/
theorem stabilizer_commutativity (a b ψ : Diagonal N) :
    actDiagonal a (actDiagonal b ψ) = actDiagonal b (actDiagonal a ψ) := by
  funext x
  change a x * (b x * ψ x) = b x * (a x * ψ x)
  rw [← Rat.mul_assoc, ← Rat.mul_assoc, Rat.mul_comm (a x) (b x)]

/-- Every occupancy basis vector has an eigenvalue for every diagonal operator. -/
theorem occupancy_basis_eigenvector (a : Diagonal N) (x : LoopFreeAdjacency N) :
    actDiagonal a (occupancyBasis x) = fun y => a x * occupancyBasis x y := by
  classical
  funext y
  by_cases same : y = x
  · subst y; rfl
  · simp [actDiagonal, occupancyBasis, same]

theorem hard_projections_idempotent (F : GeneralizedStabilizerFormulation N) (e : OffDiagonal N)
    (ψ : Diagonal N) :
    actDiagonal (cycleProjector e) (actDiagonal (cycleProjector e) ψ) = actDiagonal (cycleProjector e) ψ ∧
    actDiagonal (localityProjector F e) (actDiagonal (localityProjector F e) ψ) =
      actDiagonal (localityProjector F e) ψ := by
  constructor <;> funext x
  · cases keep : GeneralizedStabilizerFormulation.cycleKeeps x e <;> simp [actDiagonal, cycleProjector, keep]
  · cases keep : F.localityKeeps x e <;> simp [actDiagonal, localityProjector, keep]

theorem pauliZ_involutive (e : OffDiagonal N) (ψ : Diagonal N) :
    actDiagonal (pauliZ e) (actDiagonal (pauliZ e) ψ) = ψ := by
  funext x
  cases occupied : x e <;> simp [actDiagonal, pauliZ, occupied, Rat.neg_mul]

theorem pauliZ_and_pairProduct_commute (e f g : OffDiagonal N) (ψ : Diagonal N) :
    actDiagonal (pauliZ e) (actDiagonal (pairProductCheck e f) ψ) =
      actDiagonal (pairProductCheck e f) (actDiagonal (pauliZ e) ψ) ∧
    actDiagonal (pauliZ e) (actDiagonal (cycleProjector g) ψ) =
      actDiagonal (cycleProjector g) (actDiagonal (pauliZ e) ψ) ∧
    actDiagonal (pairProductCheck e f) (actDiagonal (cycleProjector g) ψ) =
      actDiagonal (cycleProjector g) (actDiagonal (pairProductCheck e f) ψ) :=
  ⟨stabilizer_commutativity _ _ _, stabilizer_commutativity _ _ _, stabilizer_commutativity _ _ _⟩

/-- Multiply the occupancy phases at the coordinates selected by the binary Z label. -/
def pureZDiagonal (op : PauliOp (N * (N - 1))) : Diagonal N := fun x =>
  ((List.finRange (N * (N - 1))).map fun i =>
    if op.z i then pauliZ (offDiagonalAt i) x else 1).prod

theorem pureZ_pauli_action_hom (a b : PauliOp (N * (N - 1)))
    (aPure : a.x = fun _ => false) (bPure : b.x = fun _ => false) (ψ : Diagonal N) :
    Commutes a b ∧
    actDiagonal (pureZDiagonal (pauli_mul a b)) ψ =
      actDiagonal (pureZDiagonal a) (actDiagonal (pureZDiagonal b) ψ) ∧
    actDiagonal (pureZDiagonal a) (actDiagonal (pureZDiagonal b) ψ) =
      actDiagonal (pureZDiagonal b) (actDiagonal (pureZDiagonal a) ψ) := by
  refine ⟨?_, ?_, stabilizer_commutativity _ _ _⟩
  · unfold Commutes symplectic_inner
    generalize List.finRange (N * (N - 1)) = indices
    induction indices with
    | nil => rfl
    | cons i rest ih => simp [symplectic_inner_aux, symplectic_term, aPure, bPure, ih]
  · funext x
    let phase (op : PauliOp (N * (N - 1))) (i : Fin (N * (N - 1))) :=
      if op.z i then pauliZ (offDiagonalAt i) x else 1
    have point (i : Fin (N * (N - 1))) : phase (pauli_mul a b) i = phase a i * phase b i := by
      cases az : a.z i <;> cases bz : b.z i <;> cases occupied : x (offDiagonalAt i) <;>
        simp [phase, pauli_mul, pauliZ, az, bz, occupied, Rat.mul_neg]
    have factors (indices : List (Fin (N * (N - 1)))) :
        (indices.map (phase (pauli_mul a b))).prod =
          (indices.map (phase a)).prod * (indices.map (phase b)).prod := by
      induction indices with
      | nil => simp
      | cons i rest ih =>
        simp only [List.map_cons, List.prod_cons, point, ih]
        simp only [Rat.mul_assoc]
        rw [← Rat.mul_assoc (phase b i), Rat.mul_comm (phase b i), Rat.mul_assoc]
    change ((List.finRange _).map (phase (pauli_mul a b))).prod * ψ x =
      ((List.finRange _).map (phase a)).prod * (((List.finRange _).map (phase b)).prod * ψ x)
    rw [factors, Rat.mul_assoc]

end QBD.Ch03

#print axioms QBD.Ch03.stabilizer_commutativity
#print axioms QBD.Ch03.hard_projections_idempotent
#print axioms QBD.Ch03.pauliZ_involutive
#print axioms QBD.Ch03.pauliZ_and_pairProduct_commute
#print axioms QBD.Ch03.pureZ_pauli_action_hom
