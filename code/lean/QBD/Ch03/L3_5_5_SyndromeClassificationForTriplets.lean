module

public import QBD.Ch03.Defs
public import QBD.Ch03.BinaryPauli

@[expose] public section

namespace QBD.Ch03

abbrev OccupancyTriplet := Bool × Bool × Bool

def pairSyndrome (x : OccupancyTriplet) : OccupancyTriplet :=
  (xor x.1 x.2.1, xor x.2.1 x.2.2, xor x.2.2 x.1)

def complementTriplet (x : OccupancyTriplet) : OccupancyTriplet := (!x.1, !x.2.1, !x.2.2)

def volumeParity (x : OccupancyTriplet) : Bool := xor x.1 (xor x.2.1 x.2.2)

theorem pair_syndrome_even (x : OccupancyTriplet) : volumeParity (pairSyndrome x) = false := by
  obtain ⟨a, b, c⟩ := x
  cases a <;> cases b <;> cases c <;> rfl

theorem equal_pair_syndrome_iff (x y : OccupancyTriplet) :
    pairSyndrome x = pairSyndrome y ↔ y = x ∨ y = complementTriplet x := by
  obtain ⟨a, b, c⟩ := x
  obtain ⟨d, e, f⟩ := y
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> decide

theorem syndrome_classification_for_triplets :
    Function.Injective (fun x : OccupancyTriplet => (pairSyndrome x, volumeParity x)) := by
  intro x y combined
  obtain ⟨a, b, c⟩ := x
  obtain ⟨d, e, f⟩ := y
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;>
    simp [pairSyndrome, volumeParity] at combined ⊢

-- Explicit F2 inverse recovering (x1, x2, x3) from flattened syndrome (s1, s2, s3, t).
def syndromeInverse (st : Bool × Bool × Bool × Bool) : OccupancyTriplet :=
  let (s1, s2, s3, t) := st
  (xor t s2, xor t s3, xor t s1)

/-- The explicit inverse `(t ⊕ s₂, t ⊕ s₃, t ⊕ s₁)` recovers any triad from its syndrome. -/
theorem syndrome_inverse_left (x : OccupancyTriplet) :
    let s := pairSyndrome x
    syndromeInverse (s.1, s.2.1, s.2.2, volumeParity x) = x := by
  obtain ⟨a, b, c⟩ := x
  cases a <;> cases b <;> cases c <;> rfl

/-- On any even-parity syndrome `(s₁, s₂, s₃)` and volume bit `t`, re-encoding the inverse
    reproduces `(s₁, s₂, s₃, t)`. -/
theorem syndrome_inverse_right (s1 s2 s3 t : Bool) (h : xor s1 (xor s2 s3) = false) :
    let x := syndromeInverse (s1, s2, s3, t)
    let s := pairSyndrome x
    (s.1, s.2.1, s.2.2, volumeParity x) = (s1, s2, s3, t) := by
  cases s1 <;> cases s2 <;> cases s3 <;> cases t <;>
    simp_all [syndromeInverse, pairSyndrome, volumeParity]

-- Pure Z-type Pauli operator on 3 qubits specified by its Z support triple.
def zTriadOp (z0 z1 z2 : Bool) : PauliOp 3 where
  x := fun _ => false
  z := fun i => match i.val with
    | 0 => z0
    | 1 => z1
    | _ => z2

-- Single-edge Pauli operator on qubit `q` with bit-flip flag `px` and phase-flip flag `pz`.
def singleEdgePauli (q : Fin 3) (px pz : Bool) : PauliOp 3 where
  x := fun i => if i = q then px else false
  z := fun i => if i = q then pz else false

-- Diagonal triad stabilizer checks: S1 = ZZI, S2 = IZZ, S3 = ZIZ, V = ZZZ.
def triadChecks : StabilizerCode 3 where
  generators :=
    [ zTriadOp true true false
    , zTriadOp false true true
    , zTriadOp true false true
    , zTriadOp true true true ]
  mutually_commuting := by
    intro g1 g2 hg1 hg2
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hg1 hg2
    rcases hg1 with rfl | rfl | rfl | rfl <;>
    rcases hg2 with rfl | rfl | rfl | rfl <;>
    rfl

/-- Exact syndrome signatures of all 10 single-edge Pauli channels (`III`, `X_i`, `Y_i`, `Z_i`)
    against the four diagonal triad checks `(ZZI, IZZ, ZIZ, ZZZ)`. -/
theorem triad_channel_detection_table :
    extract_syndrome triadChecks (pauli_id 3) = [false, false, false, false] ∧
    extract_syndrome triadChecks (singleEdgePauli 0 true false) = [true, false, true, true] ∧
    extract_syndrome triadChecks (singleEdgePauli 0 true true) = [true, false, true, true] ∧
    extract_syndrome triadChecks (singleEdgePauli 0 false true) = [false, false, false, false] ∧
    extract_syndrome triadChecks (singleEdgePauli 1 true false) = [true, true, false, true] ∧
    extract_syndrome triadChecks (singleEdgePauli 1 true true) = [true, true, false, true] ∧
    extract_syndrome triadChecks (singleEdgePauli 1 false true) = [false, false, false, false] ∧
    extract_syndrome triadChecks (singleEdgePauli 2 true false) = [false, true, true, true] ∧
    extract_syndrome triadChecks (singleEdgePauli 2 true true) = [false, true, true, true] ∧
    extract_syndrome triadChecks (singleEdgePauli 2 false true) = [false, false, false, false] := by
  decide

end QBD.Ch03

#print axioms QBD.Ch03.pair_syndrome_even
#print axioms QBD.Ch03.equal_pair_syndrome_iff
#print axioms QBD.Ch03.syndrome_classification_for_triplets
#print axioms QBD.Ch03.syndrome_inverse_left
#print axioms QBD.Ch03.triad_channel_detection_table
