# Chapter 7: Quantum Numbers (Topology)

**Abstract**

Chapter 7: Quantum Numbers (Topology) formalizes the pre-geometric derivation of intrinsic particle properties within the Quantum Braid Dynamics (QBD) framework, resolving the pathology of arbitrary parameter fine-tuning in standard quantum field theory. Instead of treating spin, exclusion, charge, and mass as axiomatic inputs, this topological formulation constructs them as invariants of the tripartite braid codespace $\mathcal{C}$. Spin-1/2 statistics and the spin-statistics connection are structurally resolved via the global Spin Operator $L_S$, where a $\pi$ half-twist introduces an odd parity of rung excitations, making particle exchange isotopic to a self-rotation that yields a global phase of minus one. Pauli exclusion is enforced mechanically by the binary capacity of causal links, projecting overlapping identical fermion states out of the physical Hilbert space due to forbidden directed 2-cycle loop closures. Electric charge emerges as the normalized total writhe $w(\beta)$ of the braid, where triality dictates rational Standard Model fractions ($0, -1, -1/3, +2/3$) under a strict charge normalization constraint driven by anomaly cancellation. Finally, inertial rest mass is derived from a complexity functional mapping linear crossing configurations and quadratic torsional strain directly to network resource expenditure.

---

---

# Chapter 7: Quantum Numbers (Topology)

A pivotal question arises: if particles emerge as stable braids in the causal graph, how do the familiar quantum numbers of spin, exclusion, charge, and mass arise not as added labels, but as direct consequences of the braid's topological structure? These numbers govern every interaction in the Standard Model, yet here they must follow from the same relational rules that build the vacuum itself. Translating the geometric features of a knot into the conserved quantities of quantum mechanics is required to ensure that global topology enforces local quantum rules.

The approach proceeds layer by layer, deriving each property from a specific topological invariant. **Spin-1/2** statistics are derived from the exchange phases of twisted ribbons, proving that the causal ordering of a braid swap is isotopic to a rotation. Pauli exclusion is proved as a consequence of binary edge saturation preventing causal loops, treating the "antisymmetry" of the wavefunction as a collision of causal paths. Electric charge is established as a normalized measure of the braid's total writhe, while mass is formulated as the "informational inertia" of the particle, quantifying the geometric resources required to sustain its complexity against the vacuum.

This arc reveals how global topology enforces local quantum rules, setting the stage for gauge symmetries in the chapters ahead. The payoff is clear: a particle ontology without parameters, where the electron's charge of **minus one** is no fiat, but the minimal twist in a **three-ribbon** knot. The discrete spectrum of particle properties is found to be a direct reflection of the discrete topology of the braid, bridging the gap between the abstract algebra of quantum mechanics and the concrete geometry of the causal graph.

:::tip[Preconditions and Goals]
* Derive spin-1/2 statistics from topological phase accumulation in tripartite braids.
* Prove Pauli exclusion via binary edge saturation and QECC annihilation of forbidden cycles.
* Establish electric charge as a normalized writhe invariant yielding Standard Model fractions.
* Formulate mass as net 3-cycle quanta derived from crossings, torsions, and geometric sharing.
* Synthesize quantum numbers as topological invariants matching the first-generation Standard Model.
:::

---

## 7.1 Spin and Statistics {#7.1}

The foundational necessity is faced to derive the spin-statistics theorem from a substrate that lacks the continuous Lorentz invariance usually invoked to guarantee it. How does a discrete network of events devoid of continuous symmetries enforce the rigid statistical dichotomy between fermions and bosons without appealing to a pre-existing background manifold? This inquiry demands the extraction of the antisymmetric exchange phase of matter directly from the topological ordering of the causal graph to prove that the geometry of a knot dictates the statistics of the particle.

Conventional quantum field theory postulates spin as an intrinsic label arising from the representation theory of the Poincaré group which treats the antisymmetry of the wavefunction as an axiomatic input rather than a derived consequence of interaction. This reliance on a continuous background obscures the physical origin of the exclusion principle by assuming that rotation and exchange are operations on a smooth manifold rather than discrete rearrangements of a relational structure. In a relational graph where space and time are emergent approximations, continuous rotations or reference frames cannot be appealed to to explain why a 360-degree turn fails to restore a system to its initial state. A model that treats particles as point-like excitations on a manifold fails to account for the extended topological connectivity required to track the history of an exchange and leaves the origin of the minus sign as an unexplained phase factor. Without a geometric mechanism to record the winding number of a swap, the graph would produce a universe of indistinguishable bosons incapable of forming stable matter.

This foundational crisis is resolved by identifying the spin operator with the parity of the braid's internal rungs and proving that the topological exchange of two particles is isotopic to a self-rotation that inverts this parity. By demonstrating that the unitary twist operator anticommutes with the spin stabilizer, the physical exchange of two fermions is guaranteed to introduce a global phase of minus one into the state vector. This derivation grounds the Pauli exclusion principle in the non-commutative algebra of the braid group and establishes the spin-statistics connection as a theorem of the discrete topology.

---

### 7.1.1 Definition: Spin Operator {#7.1.1}

:::tip[**Parity Measurement via Rung Excitations using Z-Product Stabilizers**]
:::

The **Spin Operator**, denoted $L_S$, is defined strictly as the global stabilizer check operator acting upon the transverse rung edges of a framed ribbon configuration within the causal graph $G_t$. The operator is constituted by the tensor product of Pauli-Z operators assigned to the set of rung edges $\{e_i\}$, formulated as $L_S = \prod_{i=1}^n Z_{e_i}$. This operator functions as a parity measurement device on the computational basis of the edge qubits, possessing the following invariant properties:
1.  **Eigenvalue Spectrum:** The operator admits exactly two eigenvalues, $\lambda \in \{+1, -1\}$, determined by the parity of the Hamming weight of the rung state vector. The eigenvalue $\lambda = +1$ corresponds to an even count of excited rungs (untwisted/bosonic), while $\lambda = -1$ corresponds to an odd count (twisted/fermionic).
2.  **Topological Correlation:** The spectral outcome of $L_S$ correlates strictly with the geometric torsion of the ribbon, wherein the odd parity condition ($\lambda = -1$) encodes the half-integer spin character ($s=1/2$) intrinsic to the single half-twist topology.
3.  **Stabilizer Action:** Within the Quantum Error-Correcting Code architecture, $L_S$ acts as a syndrome extraction operator, partitioning the Hilbert space into orthogonal subspaces corresponding to distinct spin statistics without altering the underlying graph connectivity.

**Lean 4 (`QBDMathlib.Ch07.Defs`):**
```lean
/-- §7.1.1. The product of Pauli Z checks on the finite-support rung basis. -/
def SpinOperator (n : Nat) : ((Fin n → Bool) →₀ ℂ) →ₗ[ℂ] ((Fin n → Bool) →₀ ℂ) :=
  Finsupp.lsum ℂ fun bits =>
    LinearMap.smulRight LinearMap.id (Finsupp.single bits (spinSign (List.ofFn bits) : ℂ))
```

### 7.1.1.1 Commentary: Quantum of Spin {#7.1.1.1}

:::info[**Characterization of Intrinsic Angular Momentum as Rung Parity**]
:::

The Spin Operator $L_S$ provides a mechanism for extracting the intrinsic angular momentum of a ribbon directly from its discrete geometry. In continuous spacetime, spin arises from representations of the Lorentz group; in the causal graph, it emerges from the parity of "rung excitations." This topological view of spin is consistent with the framework of <Cite id="A.16" label="(Baader & Nipkow, 1998)" /> on term rewriting, where properties are derived from the reduction rules of the system rather than assumed as primitives. Here, the "term" is the ribbon configuration, and the "reduction" is the measurement of its twist parity.

Consider the ribbon as a ladder structure. In the ground state (untwisted), the rungs align without topological distortion. A twist introduces a disturbance that manifests as an excitation on the rungs. Specifically, the presence of a directed edge where vacuum quiescence would otherwise exist, or a flip in orientation relative to the frame. The operator $L_S$ acts as a parity checker for these excitations. It measures not the continuous angle of rotation but the discrete number of half-twists modulo 2.

If the number of twists is even, the product of $Z$ operators yields +1, corresponding to Bosonic statistics. If the number is odd, the product yields -1, corresponding to Fermionic statistics. This binary outcome constitutes the origin of the spin-statistics connection. The operator effectively queries the ribbon regarding its orientation relative to the vacuum. The answer, inverted (-1) or aligned (+1), determines the particle's quantum statistics. This formulation demystifies spin, revealing it not as an intrinsic vector attached to a point, but as the accumulated parity of topological defects distributed along the world-tube.

---

### 7.1.2 Theorem: Topological Statistics {#7.1.2}

:::info[**Derivation of Fermionic Exchange Phases from Braid Topology**]
:::

Given any physical exchange of two identical tripartite braids, $\beta_1$ and $\beta_2$, the joint wavefunction necessitates the accumulation of a global phase factor $\phi = -1$, thereby enforcing Fermi-Dirac statistics. This statistical behavior is derived from the conjugation of the joint spin projector $\Pi_{joint}$ by the Exchange Operator $\hat{P}_{12}$ under two conditions: the execution of $\hat{P}_{12}$ inducing a geometric phase $\phi = (-1)^{2s}$ where the spin quantum number $s=1/2$ is fixed by twist parity, and the non-commutative algebra of braid generators enforcing anticommutation between the unitary twist and spin stabilizer. Furthermore, the resultant phase $\phi$ remains invariant under ambient isotopy, ensuring that all physical realizations of the particle exchange trajectory within the codespace $\mathcal{C}$ yield the fermionic sign independent of the specific sequence of local rewrite operations.

### 7.1.2.1 Commentary: Argument Outline {#7.1.2.1}

:::tip[**Structure of the Fermionic Statistics Argument via Spin Identification, Twist Anticommutation, and Exchange Equivalence**]
:::

The proof proceeds via Direct Construction, mapping topological phases under physical exchanges to rotational symmetries.

```text
• 7.1.2 Theorem Topological Statistics  [by construction]
│
├── 7.1.3 Lemma: Unitary Twist Anticommutation
│   ├── 7.1.3.1 Proof: Unitary Twist Anticommutation
│   ├── 7.1.3.2 Validation: Lean 4 Core
│   ├── 7.1.3.3 Validation: Lean 4 and Mathlib
│   ├── 7.1.3.4 Diagram: Causal Dirac Sequence
│   └── 7.1.3.5 Commentary: Anticommutation Mechanism
│
├── 7.1.4 Lemma: Exchange-Rotation Equivalence
│   ├── 7.1.4.1 Proof: Exchange-Rotation Equivalence
│   ├── 7.1.4.2 Validation: Lean 4 Core
│   ├── 7.1.4.3 Validation: Lean 4 and Mathlib
│   ├── 7.1.4.4 Diagram: Exchange via Deletion
│   └── 7.1.4.5 Commentary: Exchange-Rotation Identity
│
└── 7.1.5 Proof: Topological Statistics
    ├── 7.1.5.1 Example: Two Exchange Signs with the Same Rail Readout
    └── 7.1.5.2 Validation: Lean 4 and Mathlib
```

---

### 7.1.3 Lemma: Unitary Twist Anticommutation {#7.1.3}

:::info[**Inversion of rung parity via odd encoded twist overlap**]
:::

Let the encoded half-twist $\hat{\mathcal{T}}$ act as a rail permutation preserving the rung set and a Pauli-$X$ word whose parity of rung flips is the parity of the rail exchange (**Spin Operator** <Ref id="7.1.1" label="§7.1.1" />). Then the half-twist satisfies $\hat{\mathcal{T}}L_S\hat{\mathcal{T}}^\dagger=-L_S$ and exchanges the two $L_S$ eigenspaces.

### 7.1.3.1 Proof: Unitary Twist Anticommutation {#7.1.3.1}

:::tip[**Derivation of the eigenvalue shift via a signed Pauli product**]
:::

**I. Rail exchange and rung overlap**

For the encoded ribbon of **Unitary Twist Anticommutation** <Ref id="7.1.3" label="§7.1.3" />, let $E_{\mathrm{rung}}$ be the rung set and $L_S=\prod_{e\in E_{\mathrm{rung}}} Z_e$. Write $r_j\in\{0,1\}$ for the rail label along the tracked framing path after the $j$th step. The encoding assigns a change of rail to a rung flip, counted with its multiplicity in the word. With $e_j$ the flipped edge at step $j$, this gives

$$
\eta=\sum_{j=1}^M\mathbf 1_{\{e_j\in E_{\mathrm{rung}}\}}
\equiv\sum_{j=1}^M(r_j-r_{j-1})
=r_M-r_0\pmod 2.
$$

For a half-twist $r_M=1-r_0$, so $\eta\equiv1-2r_0\equiv1\pmod 2$. An edge flipped twice contributes zero to this congruence.

**II. Pauli-word conjugation**

Use $Z_e|b\rangle_e=(-1)^b|b\rangle_e$ and $X_e|b\rangle_e=|1-b\rangle_e$ on the edge bit basis of **Configuration Space Validity** <Ref id="3.5.3" label="§3.5.3" />. For $b\in\{0,1\}$,

$$
X_eZ_eX_e|b\rangle_e
=X_eZ_e|1-b\rangle_e
=(-1)^{1-b}|b\rangle_e
=-Z_e|b\rangle_e.
$$

Distinct edge factors commute. With $B=X_{e_M}\cdots X_{e_1}$ and a unitary permutation $P$ preserving the rung set,

$$
\begin{aligned}
X_{e_j}L_SX_{e_j}&=(-1)^{\mathbf 1_{\{e_j\in E_{\mathrm{rung}}\}}}L_S,\\
BL_SB^\dagger&=\prod_{j=1}^{M}(-1)^{\mathbf 1_{\{e_j\in E_{\mathrm{rung}}\}}}L_S=(-1)^\eta L_S,\\
PL_SP^\dagger&=\prod_{e\in E_{\mathrm{rung}}}Z_{P(e)}=L_S.
\end{aligned}
$$

With $\hat{\mathcal{T}}=PB$, the conjugation is therefore

$$
\boxed{\hat{\mathcal{T}} L_S\hat{\mathcal{T}}^\dagger
=P(-1)^\eta L_SP^\dagger=-L_S.}
$$

**III. Eigenspace exchange**

For $\lambda\in\{1,-1\}$ put $P_\lambda=\tfrac12(I+\lambda L_S)$. Then

$$
\hat{\mathcal{T}}P_\lambda\hat{\mathcal{T}}^\dagger
=\tfrac12(I-\lambda L_S)=P_{-\lambda},\qquad
\hat{\mathcal{T}}^2 P_\lambda(\hat{\mathcal{T}}^\dagger)^2=P_\lambda .
$$

In particular, for $L_S|\psi\rangle=\lambda|\psi\rangle$,

$$
L_S\hat{\mathcal{T}}|\psi\rangle=-\hat{\mathcal{T}}L_S|\psi\rangle
=-\lambda\hat{\mathcal{T}}|\psi\rangle .
$$

Q.E.D.

### 7.1.3.2 Type-Theoretic Validation via Lean 4 Core {#7.1.3.2}

:::note[**Lean 4 Encoding of Unitary Twist Anticommutation via Rung Parity and Hamming Weight**]
:::

Type-theoretic certification of the discrete rung-parity spectrum and odd-flip sign reversal established in **Unitary Twist Anticommutation** <Ref id="7.1.3" label="§7.1.3" /> proceeds via the following verification strategy:

1.  **Model:** Boolean rung-occupancy lists, integer Pauli-sign products, Hamming weights, and bitwise flip masks represent the diagonal spin parity of a framed ribbon.
2.  **Certified Claims:** The module certifies that the diagonal rung-check sign takes values in $\{+1, -1\}$, equals $(-1)$ raised to the Hamming weight of occupied rungs, multiplies by the mask sign under bitwise flipping, and reverses sign whenever an odd number of rungs are flipped in **Unitary Twist Anticommutation** <Ref id="7.1.3.1" label="§7.1.3.1" />.
3.  **Scope Boundary:** This Core module certifies the combinatorial sign algebra on basis bitstrings. Complex linear-operator unitarity and spinor rotation periodicity are certified separately in **Type-Theoretic Validation via Lean 4 and Mathlib** <Ref id="7.1.3.3" label="§7.1.3.3" />.

```lean
module

public import QBD.Ch07.Defs

@[expose] public section

namespace QBD.Ch07

def rungWeight (bits : List Bool) : Nat := (bits.map Bool.toNat).sum

theorem spin_sign_spectrum (bits : List Bool) : spinSign bits = 1 ∨ spinSign bits = -1 := by
  induction bits with
  | nil => exact .inl rfl
  | cons bit bits ih =>
    rcases ih with ih | ih <;> cases bit <;>
      simp_all [spinSign, pauliSign]

theorem spin_sign_hamming_weight (bits : List Bool) : spinSign bits = (-1 : Int) ^ rungWeight bits := by
  induction bits with
  | nil => rfl
  | cons bit bits ih =>
    change pauliSign bit * spinSign bits = (-1 : Int) ^ (bit.toNat + rungWeight bits)
    rw [Int.pow_add, ih]
    cases bit <;> rfl

/-- An encoded X word flips exactly those rungs marked by its mask. -/
theorem rung_flip_sign {bits mask : List Bool} (sameLength : bits.length = mask.length) :
    spinSign (List.zipWith Bool.xor bits mask) = spinSign bits * spinSign mask := by
  induction bits generalizing mask with
  | nil => cases mask <;> simp_all [spinSign]
  | cons bit tail ih =>
    cases mask with
    | nil => simp at sameLength
    | cons flip rest =>
      have ht := ih (by simpa using sameLength)
      have sign : pauliSign (Bool.xor bit flip) = pauliSign bit * pauliSign flip := by
        cases bit <;> cases flip <;> rfl
      change pauliSign (Bool.xor bit flip) * spinSign (List.zipWith Bool.xor tail rest) = _
      rw [ht, sign]
      change _ = (pauliSign bit * spinSign tail) * (pauliSign flip * spinSign rest)
      ac_rfl

theorem odd_rung_flip_reverses_spin {bits mask : List Bool}
    (sameLength : bits.length = mask.length) (odd : spinSign mask = -1) :
    spinSign (List.zipWith Bool.xor bits mask) = -spinSign bits := by
  rw [rung_flip_sign sameLength, odd]
  omega

end QBD.Ch07

#print axioms QBD.Ch07.spin_sign_spectrum
#print axioms QBD.Ch07.spin_sign_hamming_weight
#print axioms QBD.Ch07.rung_flip_sign
#print axioms QBD.Ch07.odd_rung_flip_reverses_spin
```

**Verification Summary:**

The machine-checked proofs establish the $\pm 1$ rung-parity spectrum, its Hamming-weight formula, and exact sign reversal under odd-weight rung flips. Complex unitary matrix representations and continuous spinor rotations are verified in the companion Mathlib module. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the combinatorial parity claims of **Unitary Twist Anticommutation** <Ref id="7.1.3" label="§7.1.3" />.

### 7.1.3.3 Type-Theoretic Validation via Lean 4 and Mathlib {#7.1.3.3}

:::note[**Lean 4 Encoding of Unitary Twist Anticommutation via Complex Pauli Operators and Spinor Periods**]
:::

Type-theoretic certification of the complex spin-operator action, half-twist anticommutation, and spinor rotation periodicity established in **Unitary Twist Anticommutation** <Ref id="7.1.3" label="§7.1.3" /> proceeds via the following verification strategy:

1.  **Model:** Complex finite-support rung spaces, linear Pauli spin operators, $2 \times 2$ complex Pauli matrices, and diagonal unit-circle spinor rotations represent unitary half-twist dynamics.
2.  **Certified Claims:** The module certifies the diagonal basis action of the complex spin operator, unitarity and anticommutation of the Pauli half-twist with the diagonal spin matrix, unitarity of continuous spinor rotations, and exact $-I$ and $+I$ periods at $2\pi$ and $4\pi$ in **Unitary Twist Anticommutation** <Ref id="7.1.3.1" label="§7.1.3.1" />.
3.  **Scope Boundary:** The operator algebra is certified on the finite-dimensional complex spinor and rung spaces. Continuum Lorentz-covariant Dirac fields remain outside this finite-dimensional operator certificate.

```lean
module

public import QBD.Ch07.L7_1_3_UnitaryTwistAnticommutation
public import QBDMathlib.Ch07.Defs
public import Mathlib.Tactic.FinCases

@[expose] public section

open QBD.Ch07

namespace QBDMathlib.Ch07

open QBDMathlib.Core.QuantumGates

theorem rung_basis_spin (bits : Fin n → Bool) :
    SpinOperator n (Finsupp.single bits 1) =
      Finsupp.single bits (spinSign (List.ofFn bits) : ℂ) := by
  rw [SpinOperator, Finsupp.lsum_single]
  simp

theorem pauli_half_twist_unitary : pauliX.conjTranspose * pauliX = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [pauliX, Matrix.conjTranspose_apply, Matrix.mul_apply, Fin.sum_univ_two]

theorem pauli_half_twist_anticommutes :
    pauliX * pauliZ = -(pauliZ * pauliX) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [pauliX, pauliZ, Matrix.mul_apply, Fin.sum_univ_two]

theorem spinor_rotation_unitary (angle : ℝ) :
    (spinorRotation angle).conjTranspose * spinorRotation angle = 1 := by
  rw [spinorRotation, Matrix.diagonal_conjTranspose, Matrix.diagonal_mul_diagonal]
  ext i j
  by_cases h : i = j
  · subst j
    simp only [Matrix.diagonal_apply_eq, Matrix.one_apply_eq]
    let z := Circle.exp (if i = 0 then -(angle / 2) else angle / 2)
    change star (z : ℂ) * (z : ℂ) = 1
    rw [Complex.star_def, ← Circle.coe_inv_eq_conj, ← Circle.coe_mul, inv_mul_cancel, Circle.coe_one]
  · simp [Matrix.diagonal, h]

theorem spinor_rotation_periods :
    spinorRotation (2 * Real.pi) = -1 ∧ spinorRotation (4 * Real.pi) = 1 := by
  have hp : (2 * Real.pi) / 2 = Real.pi := by ring
  have htp : (4 * Real.pi) / 2 = 2 * Real.pi := by ring
  constructor <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [spinorRotation, Matrix.diagonal, hp, htp, Complex.exp_neg, Complex.exp_two_pi_mul_I]

end QBDMathlib.Ch07

#print axioms QBDMathlib.Ch07.rung_basis_spin
#print axioms QBDMathlib.Ch07.pauli_half_twist_unitary
#print axioms QBDMathlib.Ch07.pauli_half_twist_anticommutes
#print axioms QBDMathlib.Ch07.spinor_rotation_unitary
#print axioms QBDMathlib.Ch07.spinor_rotation_periods
```

**Verification Summary:**

The machine-checked proofs confirm the complex rung-basis spin action, unitarity and anticommutation of the Pauli half-twist, and exact $2\pi$ negation and $4\pi$ periodicity of spinor rotations. Continuum relativistic Dirac field quantization remains outside this finite-dimensional operator module. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the operator claims of **Unitary Twist Anticommutation** <Ref id="7.1.3" label="§7.1.3" />.

### 7.1.3.4 Diagram: Causal Dirac Sequence {#7.1.3.4}

:::note[**Visual Demonstration of Phase Accumulation through Causal Ordering**]
:::

```text
THE CAUSAL DIRAC SEQUENCE (4π Rotation)
---------------------------------------
Demonstrating the accumulation of geometric phase via causal ordering ($H_t$).
Time flows downward ($t_L$ increases).

(A) STATE |ψ_0>: UNTWISTED (0π)
    H_t = 0
    [ End1 ]---------(Path A)---------[ End2 ]
       |                                 |
       | (Parity: +1)                    |
       |                                 |

(B) STATE |ψ_1>: HALF-TWISTED (2π)
    H_t = k
    [ End1 ] \                       [ End2 ]
              \ (Causal Delay)      /
               \                   /
                \                 /
                 \               /
                  \_____________/
                  /             \
                 /               \
                /                 \
               /                   \
      (Cross) X                     \
             / \                     \
            /   \                     \
    [ End1 ]     \ (Lagged Path)       [ End2 ]

    Result: Crossing applies odd # of X-flips to Rung.
    Algebra: T L_S T† = -L_S
    Phase:   -1 (Fermionic)

(C) STATE |ψ_0'>: RESTORED (4π)
    H_t = k + n
    [ End1 ]---------(Path A')--------[ End2 ]
       |                                 |
       | (Parity: -1 * -1 = +1)          |
       |                                 |

    Result: Second 2π rotation applies second -1 phase.
    Total Phase: +1 (Bosonic/Restored).
```

### 7.1.3.5 Commentary: Anticommutation Mechanism {#7.1.3.5}

:::info[**Change of spin diagnostic via odd rung overlap**]
:::

The sign in **Unitary Twist Anticommutation** <Ref id="7.1.3" label="§7.1.3" /> belongs to the rung observable. Within the stated encoding, a half-twist swaps the rail label and crosses the two eigenvalue sectors of that observable. Repeated flips must be counted modulo two because two Pauli flips on the same edge cancel. The edge-word calculation is valid for any two words implementing the same rail exchange through the specified correspondence.

Applying the half-twist twice restores the rung eigenvalue. Multiplying the twist unitary by any scalar phase leaves its conjugation of the rung observable unchanged, so that conjugation cannot fix the phase of the squared unitary. The physical rotation phase and the action on a pair of defects use the separate representation bridge described in **Exchange-Rotation Equivalence** <Ref id="7.1.4" label="§7.1.4" />. Establishing the encoded rail and rung correspondence for microscopic graph rewrites remains part of realizing this argument on a physical ribbon.

---

### 7.1.4 Lemma: Exchange-Rotation Equivalence {#7.1.4}

:::info[**Exchange Phase via a Framed Spinor Representation Bridge**]
:::

Let $L_1,L_2$ be commuting self-adjoint involutions and let a unitary $U$ satisfy $UL_1U^\dagger=-L_2$ and $UL_2U^\dagger=-L_1$, with the physical exchange phase specified by a representation bridge that identifies the framed exchange with a $2\pi$ spinor rotation after comparing the output in the exchanged labeling. Then $U$ preserves $L_1L_2$ and maps the joint negative sector to the joint positive sector, while the specified spinor bridge yields exchange phase $-1$.

### 7.1.4.1 Proof: Exchange-Rotation Equivalence {#7.1.4.1}

:::tip[**Product Stabilizer and Spinor Phase via Conjugation and Exponentiation**]
:::

**I. Stabilizers and Joint Projectors**

Let $L_j^\dagger=L_j$, $L_j^2=I$, and $L_1L_2=L_2L_1$. Write $P_j^\pm=(I\pm L_j)/2$ for the individual parity projectors (**Spin Operator** <Ref id="7.1.1" label="§7.1.1" />). For either sign,

$$
(P_j^\pm)^2=\tfrac14(I\pm 2L_j+L_j^2)
=\tfrac12(I\pm L_j)=P_j^\pm,\qquad
L_jP_j^\pm=\pm P_j^\pm .
$$

Thus $P_{--}=P_1^-P_2^-$ and $P_{++}=P_1^+P_2^+$ project onto the two indicated joint sectors.

**II. Product Invariance and Sector Transport**

Under the stipulated conjugations $UL_1U^\dagger=-L_2$ and $UL_2U^\dagger=-L_1$,

$$
\begin{aligned}
U(L_1L_2)U^\dagger
&=(UL_1U^\dagger)(UL_2U^\dagger)
=(-L_2)(-L_1)=L_1L_2,\\
UP_{--}U^\dagger
&=\tfrac14(I-UL_1U^\dagger)(I-UL_2U^\dagger)\\
&=\tfrac14(I+L_2)(I+L_1)=P_{++}.
\end{aligned}
$$

Both sectors have product eigenvalue $+1$. For $U_\theta=e^{i\theta}U$, one has $U_\theta L_j U_\theta^\dagger=e^{i\theta}e^{-i\theta}UL_jU^\dagger=UL_jU^\dagger$. The stabilizer conjugations are therefore independent of the phase $\theta$.

**III. Spinor Rotation and Exchange Phase**

For the physical exchange, assume the framed representation bridge in **Exchange-Rotation Equivalence** <Ref id="7.1.4" label="§7.1.4" />. Let $\mathcal H$ be the encoded two-particle sector, let $J$ be its isometric identification with a spinor description, and let $S_{12}$ be the label exchange from the incoming to the exchanged ordering. The bridge identifies the operator $S_{12}^{-1}\hat P_{12}$ on $\mathcal H$ with the spinor rotation in the chosen frame,

$$
S_{12}^{-1}\hat P_{12}=J^\dagger R_{\boldsymbol n}(2\pi)J,\qquad J^\dagger J=I_{\mathcal H}.
$$

For a unit vector $\boldsymbol n$ and Pauli matrices $\sigma_i$, the generator $\Sigma=\sum_{i=1}^{3}n_i\sigma_i$ obeys

$$
\Sigma^2=\sum_{i=1}^3n_i^2 I
+\sum_{i<j}n_in_j(\sigma_i\sigma_j+\sigma_j\sigma_i)=I .
$$

Expanding the exponential in even and odd powers therefore gives

$$
\begin{aligned}
R_{\boldsymbol n}(2\pi)
&=e^{-i\pi\Sigma}
=\sum_{k\ge0}\frac{(-1)^k\pi^{2k}}{(2k)!}I
-i\sum_{k\ge0}\frac{(-1)^k\pi^{2k+1}}{(2k+1)!}\Sigma\\
&=\cos\pi\,I-i\sin\pi\,\Sigma=-I,\\
S_{12}^{-1}\hat P_{12}
&=J^\dagger(-I)J=-I_{\mathcal H}.
\end{aligned}
$$

Thus $\hat P_{12}|\psi\rangle=-S_{12}|\psi\rangle$ for $|\psi\rangle\in\mathcal H$ under the stated bridge.

Q.E.D.

### 7.1.4.2 Type-Theoretic Validation via Lean 4 Core {#7.1.4.2}

:::note[**Lean 4 Encoding of Exchange-Rotation Equivalence via Belt Quarter Turns and Framed Transport**]
:::

Type-theoretic certification of the discrete belt-trick frame turns and framed ribbon transport established in **Exchange-Rotation Equivalence** <Ref id="7.1.4" label="§7.1.4" /> proceeds via the following verification strategy:

1.  **Model:** Oriented two-rail frame pairs with sign tracking, discrete belt quarter-turn maps, and framed three-strand Artin braid exchanges represent topological exchange and $2\pi$ rotation.
2.  **Certified Claims:** The module certifies that two belt quarter turns reverse the frame sign while preserving orientation, that four quarter turns restore the exact initial frame, that framed Artin exchange transports twist labels along strand endpoints, and that two positive exchanges remain distinct from a pure twist in **Exchange-Rotation Equivalence** <Ref id="7.1.4.1" label="§7.1.4.1" />.
3.  **Scope Boundary:** This Core module certifies discrete belt-turn periods and Artin writhe transport. Complex spinor-level belt exchange and parity conjugation are certified separately in **Type-Theoretic Validation via Lean 4 and Mathlib** <Ref id="7.1.4.3" label="§7.1.4.3" />.

```lean
module

public import QBD.Ch07.Defs
public import QBD.Ch06.ThreeStrand

@[expose] public section

open QBD.Ch06

namespace QBD.Ch07

/-- A quarter turn of an oriented two-rail frame, with the second bit tracking the sign. -/
def beltQuarterTurn (frame : Bool × Bool) : Bool × Bool :=
  (!frame.1, Bool.xor frame.1 frame.2)

theorem belt_half_turn (frame : Bool × Bool) :
    beltQuarterTurn (beltQuarterTurn frame) = (frame.1, !frame.2) := by
  obtain ⟨rail, sign⟩ := frame
  cases rail <;> cases sign <;> rfl

theorem belt_full_turn (frame : Bool × Bool) :
    beltQuarterTurn (beltQuarterTurn (beltQuarterTurn (beltQuarterTurn frame))) = frame := by
  rw [belt_half_turn (beltQuarterTurn (beltQuarterTurn frame)), belt_half_turn]
  simp

/-- The exchange moves framing data with its ribbon, using the actual Artin endpoint action. -/
theorem framed_exchange_transports_twist (incoming outgoing : WritheVector) :
    let a : TripartiteBraid := ⟨[s1], incoming⟩
    let b : TripartiteBraid := ⟨[], outgoing⟩
    (a.stack b).twist 0 = incoming 0 + outgoing 1 ∧
    (a.stack b).twist 1 = incoming 1 + outgoing 0 ∧
    (a.stack b).twist 2 = incoming 2 + outgoing 2 :=
  ⟨rfl, rfl, rfl⟩

/-- Forgetting the spinor lift, two positive exchanges have nonzero Artin writhe. -/
theorem double_exchange_distinct_from_pure_twist (framing : WritheVector) :
    (⟨[s1, s1], framing⟩ : TripartiteBraid).braid ≠
      (⟨[], framing⟩ : TripartiteBraid).braid := by
  intro h
  have lift := congrArg ArtinBraid.exponentSum h
  change (2 : Int) = 0 at lift
  omega

end QBD.Ch07

#print axioms QBD.Ch07.belt_half_turn
#print axioms QBD.Ch07.belt_full_turn
#print axioms QBD.Ch07.framed_exchange_transports_twist
#print axioms QBD.Ch07.double_exchange_distinct_from_pure_twist
```

**Verification Summary:**

The machine-checked proofs establish the two-turn sign reversal and four-turn identity of the discrete belt frame, verify twist transport under framed Artin exchange, and distinguish double positive exchange from pure twist by nonzero writhe. Complex spinor lifting is verified in the companion Mathlib module. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the framed-exchange claims of **Exchange-Rotation Equivalence** <Ref id="7.1.4" label="§7.1.4" />.

### 7.1.4.3 Type-Theoretic Validation via Lean 4 and Mathlib {#7.1.4.3}

:::note[**Lean 4 Encoding of Exchange-Rotation Equivalence via Explicit Belt Spinor Lift**]
:::

Type-theoretic certification of the complex spinor exchange action and explicit belt-lift realization established in **Exchange-Rotation Equivalence** <Ref id="7.1.4" label="§7.1.4" /> proceeds via the following verification strategy:

1.  **Model:** Two-particle complex spinor spaces, joint parity operators, belt quarter-turn lifts, and explicit signed frame bases represent the algebraic equivalence between ribbon exchange and $2\pi$ rotation.
2.  **Certified Claims:** The module certifies that exchange conjugates individual parities while preserving joint parity, transports negative-parity sectors, realizes the $2\pi$ rotation factor $-1$ on spinors via two explicit belt quarter turns, squares to the identity, and acts with exact phase on the signed frame basis in **Exchange-Rotation Equivalence** <Ref id="7.1.4.1" label="§7.1.4.1" />.
3.  **Scope Boundary:** The explicit belt-exchange operator requires no abstract rotation bridge on the encoded spinor space. Identifying this encoded operator with physical spatial exchange of world-tubes remains a separate physical premise.

```lean
module

public import QBD.Ch07.L7_1_4_ExchangeRotationEquivalence
public import QBDMathlib.Ch07.L7_1_3_UnitaryTwistAnticommutation
public import Mathlib.LinearAlgebra.Matrix.ToLin

@[expose] public section

open QBD.Ch07
open scoped Matrix

namespace QBDMathlib.Ch07

abbrev PairSpinor := Bool × Bool → ℂ

noncomputable def firstParity (ψ : PairSpinor) : PairSpinor :=
  fun q => (pauliSign q.1 : ℂ) * ψ q

noncomputable def secondParity (ψ : PairSpinor) : PairSpinor :=
  fun q => (pauliSign q.2 : ℂ) * ψ q

def swapAndFlip (ψ : PairSpinor) : PairSpinor :=
  fun q => ψ (!q.2, !q.1)

/-- The signed rail exchange intertwines each parity with the negative of the other. -/
theorem exchange_conjugates_parities (ψ : PairSpinor) :
    swapAndFlip (firstParity ψ) = -secondParity (swapAndFlip ψ) ∧
    swapAndFlip (secondParity ψ) = -firstParity (swapAndFlip ψ) := by
  constructor <;> funext q <;> obtain ⟨a,b⟩ := q <;> cases a <;> cases b <;>
    simp [swapAndFlip, firstParity, secondParity, pauliSign]

theorem exchange_preserves_joint_parity (ψ : PairSpinor) :
    swapAndFlip (firstParity (secondParity ψ)) = firstParity (secondParity (swapAndFlip ψ)) := by
  funext q
  obtain ⟨a,b⟩ := q
  cases a <;> cases b <;> simp [swapAndFlip, firstParity, secondParity, pauliSign]

theorem exchange_transports_negative_sector (ψ : PairSpinor) (h₁ : firstParity ψ = -ψ)
    (h₂ : secondParity ψ = -ψ) :
    firstParity (swapAndFlip ψ) = swapAndFlip ψ ∧
    secondParity (swapAndFlip ψ) = swapAndFlip ψ := by
  have exchange := exchange_conjugates_parities ψ
  rw [h₁, h₂] at exchange
  exact ⟨neg_injective exchange.2.symm, neg_injective exchange.1.symm⟩

/-- The supplied representation bridge compares the exchanged labeling to a
two-pi spinor rotation. The sign follows from the explicit rotation matrix. -/
theorem exchange_rotation_equivalence {S : Type} [AddCommGroup S] [Module ℂ S]
    (exchange relabel : S →ₗ[ℂ] S) (encode : S →ₗ[ℂ] Spinor)
    (decode : Spinor →ₗ[ℂ] S) (inverse : ∀ ψ, decode (encode ψ) = ψ)
    (bridge : ∀ ψ, exchange ψ = relabel (decode (spinorRotation (2 * Real.pi) *ᵥ encode ψ))) :
    ∀ ψ, exchange ψ = -relabel ψ := by
  intro ψ
  rw [bridge, spinor_rotation_periods.1, Matrix.neg_mulVec, Matrix.one_mulVec,
    map_neg, inverse, map_neg]

/-- The linear extension of the signed rail move. -/
noncomputable def beltLift : Matrix (Fin 2) (Fin 2) ℂ :=
  fun i j => if i = j then 0 else if i = 0 then -1 else 1

noncomputable def beltBasis (frame : Bool × Bool) : Spinor :=
  fun i => if i = (if frame.1 then 1 else 0) then (pauliSign frame.2 : ℂ) else 0

/-- The encoded frame move realizes the two-pi sign after two steps and the
four-pi identity after four steps. -/
theorem belt_lift_realization :
    (∀ frame, beltLift *ᵥ beltBasis frame = beltBasis (beltQuarterTurn frame)) ∧
    beltLift * beltLift = spinorRotation (2 * Real.pi) ∧
    (beltLift * beltLift) * (beltLift * beltLift) = spinorRotation (4 * Real.pi) := by
  have square : beltLift * beltLift = -1 := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [beltLift, Matrix.mul_apply, Fin.sum_univ_two]
  refine ⟨?_, square.trans spinor_rotation_periods.1.symm, ?_⟩
  · rintro ⟨rail, sign⟩
    funext i
    cases rail <;> cases sign <;> fin_cases i <;>
      simp [beltLift, beltBasis, beltQuarterTurn, pauliSign, Matrix.mulVec, dotProduct]
  · rw [square, spinor_rotation_periods.2]
    simp

/-- The concrete framed exchange is the linear action of two signed quarter turns. -/
noncomputable def beltExchange : Spinor →ₗ[ℂ] Spinor :=
  (beltLift * beltLift).mulVecLin

theorem beltExchange_eq_neg (ψ : Spinor) : beltExchange ψ = -ψ := by
  change (beltLift * beltLift) *ᵥ ψ = -ψ
  rw [belt_lift_realization.2.1, spinor_rotation_periods.1, Matrix.neg_mulVec, Matrix.one_mulVec]

theorem beltExchange_sq (ψ : Spinor) : beltExchange (beltExchange ψ) = ψ := by
  rw [beltExchange_eq_neg, beltExchange_eq_neg, neg_neg]

theorem beltExchange_on_basis (frame : Bool × Bool) :
    beltExchange (beltBasis frame) = beltBasis (beltQuarterTurn (beltQuarterTurn frame)) := by
  change (beltLift * beltLift) *ᵥ beltBasis frame = _
  rw [← Matrix.mulVec_mulVec, belt_lift_realization.1, belt_lift_realization.1]

end QBDMathlib.Ch07

#print axioms QBDMathlib.Ch07.exchange_rotation_equivalence
#print axioms QBDMathlib.Ch07.belt_lift_realization
#print axioms QBDMathlib.Ch07.beltExchange_eq_neg
#print axioms QBDMathlib.Ch07.beltExchange_sq
#print axioms QBDMathlib.Ch07.beltExchange_on_basis
```

**Verification Summary:**

The machine-checked proofs confirm parity conjugation, joint-parity conservation, and the concrete belt-lift realization sending every spinor to its negative while squaring to the identity. Identifying the encoded belt operator with physical particle exchange remains an external physical premise. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the spinor-exchange claims of **Exchange-Rotation Equivalence** <Ref id="7.1.4" label="§7.1.4" />.

### 7.1.4.4 Diagram: Exchange via Deletion {#7.1.4.4}

:::note[**Visualization of Topological Transformation from Exchange to Rotation**]
:::

```text
TOPOLOGICAL PHASE VIA REIDEMEISTER III
--------------------------------------
Transforming Particle Exchange (P_12) into Self-Rotation (Twist).
Mechanism: PUC-Compliant Rewrite Sequence ($R$).

STATE 1: THE EXCHANGE (σ1)
   Ribbon 1 (Twisted)      Ribbon 2 (Twisted)
          \                  /
           \                /
            \              /
             \            /
              \          /
               \        /
                \      /
                 \    /
                  \  /
                   \/
                   /\
                  /  \
                 /    \
                /      \
               /        \
              /          \

STATE 2: THE DELETION (Opening the 2-Path)
   Action: Delete shared rung at crossing.
   Trigger: Geometric Stress ($\sigma = -1$).
   Constraint: PUC (Post-delete path must be unique).

          \                  /
           \                /
            \              /
             \            /
              \          /
               \        /
                \      /
                 \    /
                  |  |  <-- Open Region (No Crossing)

STATE 3: THE SHIFT (Adding New Rung)
   Action: Add rung connecting Ribbon 1 to itself (Loop).
   Result: Topology isotopy to 2π Twist on Ribbon 1.

          \
           \
            \
             \
            ( O )  <-- Full Twist Loop (Phase -1)
             /
            /
           /
          /
         |
     Ribbon 2 (Straight)
```

### 7.1.4.5 Commentary: Exchange-Rotation Identity {#7.1.4.5}

:::info[**Single-Ribbon Parity and Framed Two-Ribbon Exchange**]
:::

A single half-twist reverses the stabilizer of its ribbon (**Unitary Twist Anticommutation** <Ref id="7.1.3.1" label="§7.1.3.1" />). The two conjugations in the proof interchange and invert the individual parity labels, sending the joint negative sector to the joint positive sector. The product parity survives both sign changes. Its invariance describes the product eigenspace, which contains both joint sectors.

The exchange phase is measured relative to the comparison of the initial and exchanged labels. The Dirac belt-trick interpretation supplies the representation premise that the framed exchange, compared in those labels, acts as a full spinor rotation. The spinor calculation gives its sign. A microscopic realization of that premise requires identifying the framed graph rewrite path and its action on the encoded sector. The parity-conjugating operator and the represented exchange consequently play separate roles in this argument.

---

### 7.1.5 Proof: Topological Statistics {#7.1.5}

:::tip[**Derivation of the represented exchange sign via parity and spinor rotation**]
:::

**I. Model premises**

Let $L_1,L_2$ be commuting self-adjoint rung involutions, as in **Spin Operator** <Ref id="7.1.1" label="§7.1.1" />. Use the encoded rung-flip action of **Unitary Twist Anticommutation** <Ref id="7.1.3" label="§7.1.3" /> for the rail diagnostic. For the physical two-particle exchange on the encoded sector $\mathcal H$, assume the framed spinor bridge of **Exchange-Rotation Equivalence** <Ref id="7.1.4" label="§7.1.4" /> with isometry $J$ and label exchange $S_{12}$.

**II. Rail-label conjugation**

For $\lambda_1,\lambda_2\in\{-1,1\}$ put

$$
P_{\lambda_1\lambda_2}
=\tfrac14(I+\lambda_1L_1)(I+\lambda_2L_2).
$$

For the flip-and-swap diagnostic $U$ with $UL_1U^\dagger=-L_2$ and $UL_2U^\dagger=-L_1$,

$$
\begin{aligned}
UP_{\lambda_1\lambda_2}U^\dagger
&=\tfrac14(I-\lambda_1 L_2)(I-\lambda_2 L_1)
=P_{-\lambda_2,-\lambda_1},\\
UP_{--}U^\dagger&=P_{++},\\
U(L_1L_2)U^\dagger&=(-L_2)(-L_1)=L_1L_2 .
\end{aligned}
$$

Moreover $(e^{i\varphi}U)L_j(e^{i\varphi}U)^\dagger=UL_jU^\dagger$ for every $\varphi$. The product check is preserved and the joint parity sector changes, with the same conjugations for every scalar phase.

**III. Framed physical exchange**

The bridge for the physical operator is $S_{12}^{-1}\hat P_{12}=J^\dagger R_{\boldsymbol n}(2\pi)J$, with $J^\dagger J=I_{\mathcal H}$. Let $\Sigma=\boldsymbol n\cdot\boldsymbol\sigma$ for a unit vector $\boldsymbol n$. The Pauli identities give

$$
\Sigma^2=\sum_i n_i^2 I
+\sum_{i<j}n_i n_j(\sigma_i\sigma_j+\sigma_j\sigma_i)=I .
$$

Separating the even and odd powers in the full spinor rotation yields

$$
\begin{aligned}
R_{\boldsymbol n}(2\pi)
&=e^{-i\pi\Sigma}
=I\sum_{k\ge0}\frac{(-1)^k\pi^{2k}}{(2k)!}
-i\Sigma\sum_{k\ge0}\frac{(-1)^k\pi^{2k+1}}{(2k+1)!}\\
&=I\cos\pi-i\Sigma\sin\pi=-I,\\
S_{12}^{-1}\hat P_{12}
&=J^\dagger(-I)J=-I_{\mathcal H}.
\end{aligned}
$$

Thus for every encoded input $|\psi\rangle$ in that sector,

$$
\boxed{\hat P_{12}|\psi\rangle=-S_{12}|\psi\rangle.}
$$

Two admitted histories satisfying the same bridge in the same output labeling have this same action on $\mathcal H$.

Q.E.D.

### 7.1.5.1 Example: Two Exchange Signs with the Same Rail Readout {#7.1.5.1}

:::tip[**Phase Cancellation in Conjugation and Sign Reversal under a Full Turn**]
:::

**I. Four Rail Labels**

Take two binary rails in the ordered basis $|00\rangle,|01\rangle,|10\rangle,|11\rangle$. Put $Z=\operatorname{diag}(1,-1)$, $L_1=Z\otimes I$ and $L_2=I\otimes Z$. Let $U$ swap the two bits and complement both. The two negative rung eigenvalues select $|11\rangle$ (**Spin Operator** <Ref id="7.1.1" label="§7.1.1" />).

**II. Opposite Amplitudes, Equal Projectors**

Compare $U$ and $-U$ on this input. The first gives $|00\rangle$ and the second gives $-|00\rangle$. With $P_{--}=|11\rangle\langle11|$, the two signs cancel in the second conjugation.

$$
UP_{--}U^\dagger=(-U)P_{--}(-U)^\dagger
=|00\rangle\langle00|=P_{++}.
$$

The product $L_1L_2$ has eigenvalue $+1$ on both the initial and final vectors. Even the individual rail readouts agree between the two trials. These measurements cannot select the exchange sign.

**III. A Fixed Spinor Axis**

For the physical exchange, impose the framed rotation relation and choose the spinor axis along $z$. The two diagonal entries of the rotation are explicit (**Topological Statistics** <Ref id="7.1.5" label="§7.1.5" />).

$$
R_z(2\pi)=\operatorname{diag}(e^{-i\pi},e^{i\pi})=-I,
\qquad R_z(4\pi)=(-I)^2=I.
$$

With $J^\dagger J=I$, removing the label swap from one exchange gives $J^\dagger(-I)J=-I$. A second full turn restores the positive sign. The framed rotation relation supplies the phase information that the rail projectors discard.

### 7.1.5.2 Type-Theoretic Validation via Lean 4 and Mathlib {#7.1.5.2}

:::note[**Lean 4 Encoding of Topological Statistics via Unified Concrete Spinor Exchange Synthesis**]
:::

Type-theoretic certification of the formal assembly connecting odd-rung sign reversal, spinor rotation periodicity, and unified concrete fermionic exchange negation in **Topological Statistics** <Ref id="7.1.2" label="§7.1.2" /> proceeds via the following verification strategy:

1.  **Model:** The assembly module imports the certified twist-anticommutation and exchange-rotation modules to establish the abstract representation-bridge statement, the concrete belt-exchange spinor statistics statement, and the unified concrete topological-statistics synthesis.
2.  **Certified Claims:** The module certifies exchange negation under an abstract $2\pi$ rotation bridge, proves concrete spinor exchange negation directly from the explicit belt quarter-turn operator, and establishes the unified concrete topological-statistics statement combining rung-parity reversal, unitary half-twist anticommutation, $2\pi$/$4\pi$ spinor periods, and concrete belt-exchange negation in **Topological Statistics** <Ref id="7.1.5" label="§7.1.5" />.
3.  **Scope Boundary:** The unified concrete certificate establishes all algebraic and spinor exchange properties without an abstract rotation bridge. Identifying the encoded belt-exchange operator with physical spatial exchange of fermionic world-tubes remains a separate physical premise.

```lean
module

public import QBDMathlib.Ch07.L7_1_3_UnitaryTwistAnticommutation
public import QBDMathlib.Ch07.L7_1_4_ExchangeRotationEquivalence

@[expose] public section

open scoped Matrix

namespace QBDMathlib.Ch07

open QBDMathlib.Core.QuantumGates

/-- In the encoded model the odd X word reverses rung parity. The physical
exchange, given the spinor bridge, is the negative of the output relabeling. -/
theorem topological_statistics {S : Type} [AddCommGroup S] [Module ℂ S]
    (exchange relabel : S →ₗ[ℂ] S) (encode : S →ₗ[ℂ] Spinor)
    (decode : Spinor →ₗ[ℂ] S) (inverse : ∀ ψ, decode (encode ψ) = ψ)
    (bridge : ∀ ψ, exchange ψ = relabel (decode (spinorRotation (2 * Real.pi) *ᵥ encode ψ)))
    {bits mask : List Bool} (lengths : bits.length = mask.length)
    (odd : QBD.Ch07.spinSign mask = -1) :
    QBD.Ch07.spinSign (List.zipWith Bool.xor bits mask) = -QBD.Ch07.spinSign bits ∧
    pauliX * pauliZ = -(pauliZ * pauliX) ∧
    (∀ ψ, exchange ψ = -relabel ψ) ∧
    beltLift * beltLift = spinorRotation (2 * Real.pi) ∧ spinorRotation (4 * Real.pi) = 1 :=
  ⟨QBD.Ch07.odd_rung_flip_reverses_spin lengths odd, pauli_half_twist_anticommutes,
    exchange_rotation_equivalence exchange relabel encode decode inverse bridge,
    belt_lift_realization.2.1, spinor_rotation_periods.2⟩

/-- The encoded exchange sends every spinor to its negative and implements
the two quarter turns on every signed ribbon-frame basis vector. -/
theorem concrete_topological_statistics :
    (∀ ψ : Spinor, beltExchange ψ = -ψ ∧ beltExchange (beltExchange ψ) = ψ) ∧
    (∀ frame : Bool × Bool,
      beltExchange (beltBasis frame) = beltBasis (QBD.Ch07.beltQuarterTurn (QBD.Ch07.beltQuarterTurn frame))) :=
  ⟨fun ψ => ⟨beltExchange_eq_neg ψ, beltExchange_sq ψ⟩, beltExchange_on_basis⟩

/-- The concrete encoding realizes odd-mask parity reversal, Pauli
anticommutation, and belt exchange with the spinor rotation periods. -/
theorem unified_concrete_topological_statistics :
    (∀ bits mask : List Bool, bits.length = mask.length → QBD.Ch07.spinSign mask = -1 →
      QBD.Ch07.spinSign (List.zipWith Bool.xor bits mask) = -QBD.Ch07.spinSign bits) ∧
    pauliX * pauliZ = -(pauliZ * pauliX) ∧
    (∀ ψ : Spinor, beltExchange ψ = -ψ ∧ beltExchange (beltExchange ψ) = ψ) ∧
    (∀ frame : Bool × Bool, beltExchange (beltBasis frame) =
      beltBasis (QBD.Ch07.beltQuarterTurn (QBD.Ch07.beltQuarterTurn frame))) ∧
    beltLift * beltLift = spinorRotation (2 * Real.pi) ∧
    (beltLift * beltLift) * (beltLift * beltLift) = spinorRotation (4 * Real.pi) ∧
    spinorRotation (4 * Real.pi) = 1 :=
  ⟨fun _ _ lengths odd => QBD.Ch07.odd_rung_flip_reverses_spin lengths odd,
    pauli_half_twist_anticommutes, concrete_topological_statistics.1,
    concrete_topological_statistics.2, belt_lift_realization.2.1,
    belt_lift_realization.2.2, spinor_rotation_periods.2⟩

end QBDMathlib.Ch07

#print axioms QBDMathlib.Ch07.topological_statistics
#print axioms QBDMathlib.Ch07.concrete_topological_statistics
#print axioms QBDMathlib.Ch07.unified_concrete_topological_statistics
```

**Verification Summary:**

The machine-checked proofs establish fermionic exchange negation both under an abstract spinor-rotation bridge and in a unified concrete synthesis combining rung-parity reversal, unitary half-twist anticommutation, $2\pi$/$4\pi$ spinor periods, and explicit belt-exchange negation. Identifying the encoded operator with physical world-tube exchange remains outside this formal assembly. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying **Topological Statistics** <Ref id="7.1.5" label="§7.1.5" />.

---

### 7.1.Z Implications and Synthesis {#7.1.Z}

:::note[**Spin and Statistics**]
:::

The emergence of spin and statistics from the topology of braided defects marks a profound unification of quantum mechanics' most enigmatic features with the underlying geometry of the causal graph. At its core, this spin-statistics correspondence reveals that the half-integer spin of fermions is not an abstract label imposed on point particles but a direct consequence of the odd parity inherent in the half-twist of a ribbon's frame, satisfying the **Topological Statistics** <Ref id="7.1.2" label="§7.1.2" /> theorem. When two such braids exchange positions, the causal ordering of their world-tubes enforces a geometric phase that inverts the wavefunction's sign, compelling antisymmetric behavior under permutation.

This implies a radical rethinking of quantum foundations: the Dirac equation's spinors, traditionally derived from Lorentz representations, now arise as the natural eigenvectors of the rung-parity stabilizer **Spin Operator** <Ref id="7.1.1" label="§7.1.1" />, with the minus-one phase accumulating not from abstract group actions but from the concrete flips induced by local rewrites during exchange, satisfying **Exchange-Rotation Equivalence** <Ref id="7.1.4" label="§7.1.4" />. The braid's internal twist acts as a built-in gyroscope, registering angular momentum through the discrete count of causal intersections, much like how a classical gyroscope resists reorientation due to conserved angular momentum. This geometric encoding ensures that fermions inherently "remember" their orientation relative to the vacuum's causal flow, providing a mechanism for intrinsic angular momentum that aligns seamlessly with the graph's directed edges.

The broader ramification extends to the fabric of reality itself: in a universe where particles are knots in spacetime, spin becomes a measure of how tightly those knots resist unravelling under rotation. This not only reproduces the observed fermionic statistics but suggests that bosonic behavior, symmetric under exchange, would require even-parity configurations, perhaps foreshadowing the integer spins of force carriers in subsequent chapters. Ultimately, the topological spin-statistics derivation posits that quantum weirdness like antisymmetry is not a departure from classical intuition but a restoration of it at a deeper level, where the "classical" objects are extended topological entities rather than points.

---

## 7.2 Pauli Exclusion Principle {#7.2}

Can two distinct entities occupy the exact same locus of causal influence without generating a logical contradiction? Grounding the Pauli exclusion principle in the hard geometry of the graph (rather than treating it as a statistical artifact of wavefunction antisymmetry) stands as a foundational challenge. Resolving this challenge requires demonstrating that the superposition of identical fermions inevitably creates a topological pathology that the axioms of the system cannot tolerate.

Traditional quantum mechanics enforces exclusion by mandating that the global wavefunction vanish upon the exchange of identical fermions, which essentially forbids the state by fiat without explaining the underlying physical obstruction that prevents superposition. Treating exclusion as a statistical probability allows for the conceptual possibility of violation under extreme conditions or modifications to the theory. In a discrete causal structure, simply assigning a zero probability is insufficient to prevent the formation of invalid states because the system must mechanically reject the attempt to create them. If multiple fermions occupied the same edge, the system would implicitly possess a Hilbert space with infinite local capacity, which violates the holographic bounds of the theory and ignores the finitary nature of information transfer. A theory that permits local stacking of excitations fails to prevent the collapse of matter into degenerate singularities where all structure dissolves into a single point.

Exclusion is established as a consequence of the binary saturation of causal links, where the attempt to superimpose identical states inevitably generates a forbidden directed two-cycle that the vacuum annihilates. By identifying the dual occupancy state as a violation of the acyclicity axiom, the evolution operator projects these configurations out of the physical Hilbert space. This mechanism transforms the exclusion principle from a quantum rule into a geometric impossibility and ensures that fermions must occupy distinct topological states to exist.

---

### 7.2.1 Theorem: Pauli Exclusion Principle {#7.2.1}

:::info[**Prohibition of Identical Fermion Occupancy via Causal Graph Axioms**]
:::

Every simultaneous occupancy of a single quantum state by two identical fermions is topologically forbidden due to the structural incompatibility between dual occupancy and the axiomatic constraints of the causal graph. In particular, the occupation of a causal link $(u, v)$ by a fermion saturates the local capacity to $|1\rangle_{uv}$, whereas encoding a second identical fermion locally necessitates the reverse link $(v, u)$ to form a directed 2-cycle that violates the asymmetry of the **Directed Causal Link** <Ref id="2.1.1" label="§2.1.1" />.
Consequently, the quantum state representing dual occupancy lies within the kernel of the Hard Constraint Projector $\Pi_{\text{cycle}}$, resulting in a transition probability of identically zero.

### 7.2.1.1 Commentary: Argument Outline {#7.2.1.1}

:::tip[**Structure of the Pauli Exclusion Argument via Binary Capacity, Forbidden Occupancy, and Projection Annihilation**]
:::

The proof proceeds via Contradiction, assuming that two fermions can occupy the same quantum state to show that this leads to a violation of the spacetime asymmetry axiom.

```text
• 7.2.1 Theorem Pauli Exclusion Principle  [by contradiction]
│
├── 7.2.2 Lemma: Binary State Principle
│   ├── 7.2.2.1 Proof: Binary State Principle
│   ├── 7.2.2.2 Validation: Lean 4 Core
│   └── 7.2.2.3 Commentary: Quantum Bit Limit
│
├── 7.2.3 Lemma: Forbidden Occupancy
│   ├── 7.2.3.1 Proof: Forbidden Occupancy
│   ├── 7.2.3.2 Validation: Lean 4 Core
│   ├── 7.2.3.3 Validation: Lean 4 and Mathlib
│   ├── 7.2.3.4 Diagram: Exclusion Barrier
│   └── 7.2.3.5 Commentary: Exclusion Barrier
│
└── 7.2.4 Proof: Pauli Exclusion Principle
    ├── 7.2.4.1 Example: Equal Exclusion Rates with Unequal Coherence
    └── 7.2.4.2 Validation: Lean 4 and Mathlib
```

---

### 7.2.2 Lemma: Binary State Principle {#7.2.2}

:::info[**Restriction via Edge Occupancy to Single-Bit Capacity**]
:::

For any directed edge $(u, v)$ within the causal graph, the information capacity is strictly restricted to a binary value $n \in \{0, 1\}$ because the edge set $E$ is defined as a subset of $V \times V$ and the configuration space $\mathcal{H}$ assigns a single qubit subsystem $q_{uv}$ restricting local basis states to $\{|0\rangle, |1\rangle\}$. This restriction is preserved by the algebraic set of rewrite operations $\{\mathcal{R}_i\}$ acting exclusively via Pauli-X bit-flips, thereby preserving the binary dimensionality of the local Hilbert space and prohibiting higher-occupancy states.

### 7.2.2.1 Proof: Binary State Principle {#7.2.2.1}

:::tip[**Verification of the Single-Bit Capacity of Causal Edges through Binary State Principle**]
:::

**I. Membership Coordinates**

Fix distinct vertices $u,v$ and the potential directed edge $e=(u,v)$. The graph datum is a set $E\subseteq V\times V$ (**Axiom 1: The Directed Causal Link** <Ref id="2.1.1" label="§2.1.1" />). Define

$$
n_e=\chi_E(e)=\begin{cases}0,&e\notin E,\\1,&e\in E.\end{cases}
\qquad n_e^2=n_e.
$$

Set union and difference act on this coordinate by

$$
\begin{array}{c|c c}
n_e&\chi_{E\cup\{e\}}(e)&\chi_{E\setminus\{e\}}(e)\\\hline
0&1&0\\1&1&0
\end{array}
$$

In particular, $E\cup\{e,e\}=E\cup\{e\}$: a repeated insertion does not create a third value of $n_e$.

**II. Number Operator and Its Spectrum**

On the edge factor $\mathcal H_e=\mathbb C^2$ of the graph configuration space (**Configuration Space Validity** <Ref id="3.5.3" label="§3.5.3" />),

$$
|0\rangle=\begin{pmatrix}1\\0\end{pmatrix},\qquad
|1\rangle=\begin{pmatrix}0\\1\end{pmatrix},\qquad
\hat n_e=|1\rangle\langle1|=\begin{pmatrix}0&0\\0&1\end{pmatrix}.
$$

For $|\psi\rangle=\alpha|0\rangle+\beta|1\rangle$,

$$
\hat n_e|\psi\rangle=\beta|1\rangle,\qquad
\hat n_e^2|\psi\rangle=\beta|1\rangle=\hat n_e|\psi\rangle.
$$

If $\hat n_e|\psi\rangle=\lambda|\psi\rangle$ with $|\psi\rangle\ne0$, then

$$
0=(\hat n_e^2-\hat n_e)|\psi\rangle
 =\lambda(\lambda-1)|\psi\rangle
\ \Longrightarrow\ \lambda\in\{0,1\}.
$$

Both values occur on the displayed basis vectors. For a normalized vector,

$$
P(n_e=0)=|\alpha|^2,\quad P(n_e=1)=|\beta|^2,\quad
\langle\hat n_e\rangle=|\beta|^2\in[0,1].
$$

**III. Rewrite Action Inside the Same Factor**

The bit flip and the number projector obey

$$
\begin{aligned}
X_e&=\begin{pmatrix}0&1\\1&0\end{pmatrix},\qquad X_e^2=I_e,\\
X_e\hat n_eX_e
&=\begin{pmatrix}0&1\\1&0\end{pmatrix}
  \begin{pmatrix}0&0\\0&1\end{pmatrix}
  \begin{pmatrix}0&1\\1&0\end{pmatrix}
 =\begin{pmatrix}1&0\\0&0\end{pmatrix}=I_e-\hat n_e,\\
X_e(\alpha|0\rangle+\beta|1\rangle)&=\beta|0\rangle+\alpha|1\rangle\in\mathcal H_e.
\end{aligned}
$$

Every product of such edge operators acts on the same tensor product of two-dimensional factors. Restricting its action by legality projectors selects a subspace; it adds no local occupation eigenvalue. Thus

$$
\boxed{\operatorname{spec}(\hat n_e)=\{0,1\},\qquad
\dim_{\mathbb C}\mathcal H_e=2.}
$$

Q.E.D.

### 7.2.2.2 Type-Theoretic Validation via Lean 4 Core {#7.2.2.2}

:::note[**Lean 4 Encoding of Binary State Principle via Boolean Edge Occupancy**]
:::

Type-theoretic certification of the binary occupancy, idempotence, and involution identities established in **Binary State Principle** <Ref id="7.2.2" label="§7.2.2" /> proceeds via the following verification strategy:

1.  **Model:** Loop-free Boolean adjacency relations on finite vertex sets, natural occupancy indicators, and single-edge toggle maps represent elementary causal channel states.
2.  **Certified Claims:** The module certifies that every directed off-diagonal edge has occupancy strictly in $\{0, 1\}$, that edge occupancy is idempotent under squaring, and that toggling an edge twice restores the exact adjacency configuration in **Binary State Principle** <Ref id="7.2.2.1" label="§7.2.2.1" />.
3.  **Scope Boundary:** The certificate applies to simple directed causal graphs without parallel multi-edges. Multi-particle Fock-space antisymmetrization is formalized separately in exclusion modules.

```lean
module

public import QBD.Ch07.Defs

@[expose] public section

namespace QBD.Ch07

def edgeOccupancy (x : LoopFreeAdjacency N) (e : OffDiagonal N) : Nat := (x e).toNat

def flipEdge (x : LoopFreeAdjacency N) (e : OffDiagonal N) : LoopFreeAdjacency N :=
  fun f => if f.source = e.source ∧ f.target = e.target then !(x f) else x f

theorem edge_occupancy_binary (x : LoopFreeAdjacency N) (e : OffDiagonal N) :
    edgeOccupancy x e = 0 ∨ edgeOccupancy x e = 1 := by
  cases h : x e <;> simp [edgeOccupancy, h]

theorem edge_presence_idempotent (x : LoopFreeAdjacency N) (e : OffDiagonal N) :
    edgeOccupancy x e * edgeOccupancy x e = edgeOccupancy x e := by
  rcases edge_occupancy_binary x e with h | h <;> simp [h]

theorem flip_edge_twice (x : LoopFreeAdjacency N) (e : OffDiagonal N) :
    flipEdge (flipEdge x e) e = x := by
  funext f
  by_cases h : f.source = e.source ∧ f.target = e.target <;> simp [flipEdge, h]

end QBD.Ch07

#print axioms QBD.Ch07.edge_occupancy_binary
#print axioms QBD.Ch07.edge_presence_idempotent
#print axioms QBD.Ch07.flip_edge_twice
```

**Verification Summary:**

The machine-checked proofs confirm that off-diagonal directed edge occupancy is strictly binary, idempotent under squaring, and involutive under double toggling. Multi-particle quantum antisymmetrization remains outside this single-channel Core module. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the binary-capacity claims of **Binary State Principle** <Ref id="7.2.2" label="§7.2.2" />.

### 7.2.2.3 Commentary: Quantum Bit Limit {#7.2.2.3}

:::info[**Exclusion of Continuous Occupancy by Discrete Saturation**]
:::

The Binary State Principle asserts a fundamental discreteness: existence does not permit a continuum. An edge in the causal graph either connects two events, or it does not. No "partial connection" or "weighted influence" exists at the fundamental level. This strict binary encoding is a direct consequence of the graph-theoretic nature of the substrate, paralleling the foundational logic of <Cite id="A.51" label="(Diestel, 2017)" />, where edges are crisp set-theoretic relations.

This binary nature restricts the information capacity of any local region. A pair of vertices $(u, v)$ can support exactly two states: connected ($|1\rangle$) or disconnected ($|0\rangle$). This constitutes the physical realization of a qubit. By enforcing strict binary encoding, the theory prohibits the "stacking" of multiple particles on the same link. A state with "two edges" connecting $u$ and $v$ in the same direction does not exist in the configuration space. This saturation of local degrees of freedom serves as the precursor to the Pauli Exclusion Principle. Once a quantum state (an edge) is occupied, placing another particle there becomes physically impossible without altering the topology (creating a cycle), which the system forbids. The vacuum functions as a digital computer, not an analog one.

Binary edge occupancy is a restriction on the configuration coordinate assigned to one ordered vertex pair. A superposition may have an expectation value between zero and one while its occupation measurement still has only the two stated outcomes. This local restriction supplies neither antisymmetry of a multi-particle wavefunction nor the canonical anticommutation relations of fermionic creation operators; the spin-statistics and particle-encoding arguments must establish those additional structures separately.

---

### 7.2.3 Lemma: Forbidden Occupancy {#7.2.3}

:::info[**Exclusion of paired edge occupation via directed asymmetry**]
:::

Let an encoded mode on distinct vertices $\{u,v\}$ use only the directed slots $(u,v)$ and $(v,u)$, with each defect represented by occupation of a separate slot (**Binary State Principle** <Ref id="7.2.2" label="§7.2.2" />). Then double occupation in that encoding is excluded by the reciprocal-edge constraint, and the cycle projector annihilates the double-occupation subspace.

### 7.2.3.1 Proof: Forbidden Occupancy {#7.2.3.1}

:::tip[**Derivation of forbidden occupancy via the two-slot projector**]
:::

**I. Occupation of the directed slots**

In the two-slot encoding of **Forbidden Occupancy** <Ref id="7.2.3" label="§7.2.3" />, let $n_{uv}=\tfrac12(I-Z_{uv})$ and $n_{vu}=\tfrac12(I-Z_{vu})$. On the basis $|a,b\rangle=|a\rangle_{uv}\otimes|b\rangle_{vu}$ with $a,b\in\{0,1\}$,

$$
n_{uv}|a,b\rangle=a|a,b\rangle,\qquad
n_{vu}|a,b\rangle=b|a,b\rangle,\qquad
(n_{uv}+n_{vu})|a,b\rangle=(a+b)|a,b\rangle.
$$

Thus the local occupation-two eigenspace is $\operatorname{span}\{|1,1\rangle\}$.

**II. Reciprocal-edge contradiction**

For a graph basis state $|G\rangle$ in this eigenspace, its edge set satisfies

$$
\{(u,v),(v,u)\}\subseteq E(G)
\quad\Longrightarrow\quad
u\longrightarrow v\longrightarrow u.
$$

Under **The Directed Causal Link** <Ref id="2.1.1" label="§2.1.1" />, $(u,v)\in E(G)$ implies $(v,u)\notin E(G)$. In the partial order of **Acyclic Effective Causality** <Ref id="2.7.1" label="§2.7.1" />, these two arrows would also give $u\preceq v$ and $v\preceq u$, hence $u=v$, contrary to the choice of vertices.

**III. Projection and surviving sectors**

Use the reciprocal-edge projector of **Hard Constraint Validity** <Ref id="3.5.4" label="§3.5.4" />:

$$
\begin{aligned}
\Pi_{\mathrm{cycle}}(u,v)&=I-n_{uv}n_{vu},\\
\Pi_{\mathrm{cycle}}(u,v)|a,b\rangle&=(1-ab)|a,b\rangle .
\end{aligned}
$$

Hence $|0,0\rangle$, $|1,0\rangle$, and $|0,1\rangle$ have eigenvalue $1$, whereas $|1,1\rangle$ has eigenvalue $0$. Even with an arbitrary state $|\chi\rangle$ on the other edges,

$$
\boxed{\bigl\|(\Pi_{\mathrm{cycle}}(u,v)\otimes I)
  (|1,1\rangle\otimes|\chi\rangle)\bigr\|^2
=\bigl\|0\cdot |1,1\rangle\otimes|\chi\rangle\bigr\|^2=0.}
$$

Q.E.D.

### 7.2.3.2 Type-Theoretic Validation via Lean 4 Core {#7.2.3.2}

:::note[**Lean 4 Encoding of Forbidden Occupancy via Asymmetric Reciprocal Slot Capacity**]
:::

Type-theoretic certification of the reciprocal slot capacity bound and hard-constraint double-slot projection established in **Forbidden Occupancy** <Ref id="7.2.3" label="§7.2.3" /> proceeds via the following verification strategy:

1.  **Model:** Asymmetric loop-free directed adjacency configurations and the Chapter 3 hard-constraint stabilizer projector represent the two-slot encoding of reciprocal causal links.
2.  **Certified Claims:** The module certifies that the combined occupancy of any reciprocal edge pair $(u, v)$ and $(v, u)$ is at most one under asymmetry and that any double-occupied reciprocal slot is annihilated by the hard-constraint projector in **Forbidden Occupancy** <Ref id="7.2.3.1" label="§7.2.3.1" />.
3.  **Scope Boundary:** This Core module certifies exclusion in the discrete two-slot adjacency encoding. Complex antisymmetric amplitude vanishing is certified separately in **Type-Theoretic Validation via Lean 4 and Mathlib** <Ref id="7.2.3.3" label="§7.2.3.3" />.

```lean
module

public import QBD.Ch07.L7_2_2_BinaryStatePrinciple
public import QBD.Ch03.L3_5_4_HardConstraintValidity

@[expose] public section

open QBD.Ch03

namespace QBD.Ch07

theorem reciprocal_slot_capacity (x : LoopFreeAdjacency N) (legal : AsymmetricAdjacency x)
    (e : OffDiagonal N) : edgeOccupancy x e + edgeOccupancy x e.reverse ≤ 1 := by
  cases active : x e
  · cases h : x e.reverse <;> simp [edgeOccupancy, active, h]
  · have reverse := legal e active
    simp [edgeOccupancy, active, reverse]

/-- The double slot is killed by the Chapter 3 hard-constraint projector. -/
theorem double_slot_projected_out (x : LoopFreeAdjacency N) (e : OffDiagonal N)
    (both : edgeOccupancy x e + edgeOccupancy x e.reverse = 2) :
    actDiagonal (cycleProjector e) (occupancyBasis x) = fun _ => 0 := by
  have h : x e = true ∧ x e.reverse = true := by
    cases a : x e <;> cases b : x e.reverse <;> simp [edgeOccupancy, a, b] at both ⊢
  exact cycle_projector_annihilates x e h.1 h.2

end QBD.Ch07

#print axioms QBD.Ch07.reciprocal_slot_capacity
#print axioms QBD.Ch07.double_slot_projected_out
```

**Verification Summary:**

The machine-checked proofs establish that reciprocal edge pairs have combined occupancy at most one under asymmetry and that double-occupied reciprocal slots are annihilated by the hard-constraint projector. Antisymmetric complex-amplitude vanishing is verified in the companion Mathlib module. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the discrete exclusion claims of **Forbidden Occupancy** <Ref id="7.2.3" label="§7.2.3" />.

### 7.2.3.3 Type-Theoretic Validation via Lean 4 and Mathlib {#7.2.3.3}

:::note[**Lean 4 Encoding of Forbidden Occupancy via Antisymmetric Fermion Amplitude Vanishing**]
:::

Type-theoretic certification of the antisymmetric state vanishing and zero identical-mode probability established in **Forbidden Occupancy** <Ref id="7.2.3" label="§7.2.3" /> proceeds via the following verification strategy:

1.  **Model:** Complex two-particle wavefunctions satisfying fermionic exchange antisymmetry and squared-norm transition probabilities represent identical-state occupancy amplitudes.
2.  **Certified Claims:** The module certifies that any antisymmetric two-particle state negates under coordinate exchange, vanishes identically when both particles occupy the same mode, and yields exact zero probability for identical-mode occupancy in **Forbidden Occupancy** <Ref id="7.2.3.1" label="§7.2.3.1" />.
3.  **Scope Boundary:** The certificate consumes antisymmetry under two-particle exchange as an explicit hypothesis. Relativistic spin-statistics theorems on continuous spacetimes remain outside this algebraic amplitude certificate.

```lean
module

public import QBD.Ch07.L7_2_3_ForbiddenOccupancy
public import QBDMathlib.Ch07.Defs

@[expose] public section

namespace QBDMathlib.Ch07

/-- Coefficients of the two-fermion exterior product in a common one-particle basis. -/
noncomputable def antisymmetrize (ψ χ : Label → ℂ) : Label → Label → ℂ :=
  fun i j => ψ i * χ j - χ i * ψ j

theorem fermion_exchange_sign (ψ χ : Label → ℂ) (i j : Label) :
    antisymmetrize ψ χ j i = -antisymmetrize ψ χ i j := by
  unfold antisymmetrize
  ring

theorem identical_fermion_state_vanishes (ψ : Label → ℂ) : antisymmetrize ψ ψ = 0 := by
  funext i j
  simp [antisymmetrize]

theorem identical_mode_probability_zero (ψ χ : Label → ℂ) (i : Label) :
    ‖antisymmetrize ψ χ i i‖ ^ 2 = 0 := by
  simp [antisymmetrize, mul_comm]

end QBDMathlib.Ch07

#print axioms QBDMathlib.Ch07.fermion_exchange_sign
#print axioms QBDMathlib.Ch07.identical_fermion_state_vanishes
#print axioms QBDMathlib.Ch07.identical_mode_probability_zero
```

**Verification Summary:**

The machine-checked proofs establish that antisymmetric complex two-particle amplitudes vanish identically on coinciding modes and yield zero occupancy probability. Continuum relativistic field-theoretic spin-statistics derivations remain outside this finite-amplitude formalization. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the amplitude-vanishing claims of **Forbidden Occupancy** <Ref id="7.2.3" label="§7.2.3" />.

### 7.2.3.4 Diagram: Exclusion Barrier {#7.2.3.4}

:::note[**Phase Diagram Illustrating Energetic Prohibition of Dual Occupancy via Topological Projectors**]
:::

```text
PHASE DIAGRAM: FERMION OCCUPANCY
--------------------------------
Energy ($E$) vs. Number of Particles ($n$) in local state.

      Energy
        ^
        |
      ∞ +  / (FORBIDDEN ZONE)
        | /
        |/
        |   <-- The O(N) Barrier
        |       (Non-local encoding required for n=2)
        |
        |
      E1+          (STABLE STATE)
        |          n=1: Single Fermion
        |          (Local Min, ΔF > 0 to decay)
        | \
        |  \
        |   \
      E0+    \____ (VACUUM)
        |          n=0
        |
      --+-----+-----+----------------------> Occupancy n
        0     1     2

      Mechanism:
      n=2 requires 2-cycle encoding.
      Projector P_cycle annihilates state ($\sigma=0$).
      Result: Probability = 0.
```

### 7.2.3.5 Commentary: Exclusion Barrier {#7.2.3.5}

:::info[**Kinematic exclusion via the reciprocal-edge constraint**]
:::

In the mode encoding used by **Forbidden Occupancy** <Ref id="7.2.3" label="§7.2.3" />, occupation is counted on two specified directed edge slots. The binary state principle already prevents placing two occupation units in a single slot. The two-slot projector then removes the sole remaining basis pattern with local occupation number two. The vanishing projected norm describes an exact constraint in that encoding and gives a graph-level instance of an exclusion mechanism.

A physical Pauli statement also needs an encoding of the complete one-particle mode, including its internal labels, that maps a repeated occupation to this forbidden sector. Alternative ribbon supports or paths through extra vertices are outside the specified two-slot model. The half-twist operation of **Unitary Twist Anticommutation** <Ref id="7.1.3" label="§7.1.3" /> is a framing operation, so applying it twice alone supplies no double-occupation encoding.

---

### 7.2.4 Proof: Pauli Exclusion Principle {#7.2.4}

:::tip[**Derivation of the occupancy constraint via the forbidden component**]
:::

**I. Model premises**

Use the two-slot mode encoding of **Forbidden Occupancy** <Ref id="7.2.3" label="§7.2.3" /> on distinct vertices $u,v$. The **Binary State Principle** <Ref id="7.2.2" label="§7.2.2" /> allows at most one occupation unit in either slot. In this encoding, repeated occupation of the same mode therefore has both directed slots occupied.

**II. Local projector and the forbidden component**

Let $Q_{uv}=|11\rangle_{uv,vu}\langle11|\otimes I_{\mathrm{env}}$ and $P_{uv}=I-Q_{uv}$, the reciprocal-edge constraint of **Hard Constraint Validity** <Ref id="3.5.4" label="§3.5.4" />. Write an arbitrary vector as

$$
|\Psi\rangle=\sum_{a,b\in\{0,1\}}|a,b\rangle_{uv,vu}\otimes|\Phi_{ab}\rangle .
$$

Then $|\psi_{violation}\rangle=Q_{uv}|\Psi\rangle=|11\rangle\otimes|\Phi_{11}\rangle$, and

$$
\begin{aligned}
P_{uv}|\psi_{violation}\rangle
&=\bigl(|11\rangle-|11\rangle\langle11|11\rangle\bigr)\otimes|\Phi_{11}\rangle=0,\\
P_{uv}|\Psi\rangle
&=\sum_{(a,b)\ne(1,1)}|a,b\rangle\otimes|\Phi_{ab}\rangle .
\end{aligned}
$$

Thus the local constraint leaves each of the other three slot components unchanged.

**III. Full physical projection**

Let $\Pi_{\mathcal C}$ be the orthogonal projector onto the physical code, contained in the allowed subspace of $P_{uv}$. Then $P_{uv}\Pi_{\mathcal C}=\Pi_{\mathcal C}$ and, taking adjoints, $\Pi_{\mathcal C}P_{uv}=\Pi_{\mathcal C}$. Consequently

$$
\Pi_{\mathcal C}Q_{uv}
=\Pi_{\mathcal C}-\Pi_{\mathcal C}P_{uv}=0 .
$$

For a general input, define $|\psi_{\mathrm{phys}}\rangle=\Pi_{\mathcal C}|\Psi\rangle$ and $|\psi_{\mathrm{other}}\rangle=(P_{uv}-\Pi_{\mathcal C})|\Psi\rangle$. The orthogonal decomposition is

$$
\begin{aligned}
|\Psi\rangle&=|\psi_{\mathrm{phys}}\rangle+|\psi_{\mathrm{other}}\rangle+|\psi_{violation}\rangle,\\
P_{uv}|\Psi\rangle&=|\psi_{\mathrm{phys}}\rangle+|\psi_{\mathrm{other}}\rangle,\\
\Pi_{\mathcal C}|\Psi\rangle&=|\psi_{\mathrm{phys}}\rangle .
\end{aligned}
$$

When there are no other constraint violations, the middle component is zero and the decomposition has just the physical and reciprocal-edge components.

**IV. Born weight of the attempted occupancy**

Let $\mathcal R$ be a linear proposal operator on the Hilbert space, distinct in type from the classical stochastic constructor selecting accepted graph updates (**Universal Constructor** <Ref id="4.5.1" label="§4.5.1" />) and from symmetric filtering. For a normalized allowed input $|\Psi_{\mathrm{in}}\rangle$, extract the branch with both slots occupied as $Q_{uv}\mathcal R|\Psi_{\mathrm{in}}\rangle$. Because $\Pi_{\mathcal C}Q_{uv}=0$ from the reciprocal-edge Hilbert-space projector, its weight after the physical projection of **Evolution Operator** <Ref id="4.6.1" label="§4.6.1" /> is

$$
\boxed{\bigl\|\Pi_{\mathcal C}Q_{uv}\mathcal R|\Psi_{\mathrm{in}}\rangle\bigr\|^2=0 .}
$$

This excludes repeated occupation in the specified mode encoding directly from the reciprocal projector; lifting a classical stochastic transition table to an isometric quantum evolution with history records requires separate lift data (**Compatible Isometric Lift** <Ref id="17.1.2" label="§17.1.2" />).

Q.E.D.

### 7.2.4.1 Example: Equal Exclusion Rates with Unequal Coherence {#7.2.4.1}

:::tip[**A Record of the Allowed Occupations Survives Projection**]
:::

**I. Two Proposals with the Same Slot Probabilities**

Order the directed slots as $u\to v$ and $v\to u$. Let a third qubit $E$ store a record. For $j=0,1$ take

$$
|\Psi_j\rangle=
\tfrac12|00\rangle|0\rangle_E+
\tfrac12|10\rangle|j\rangle_E+
\tfrac1{\sqrt2}|11\rangle|1\rangle_E .
$$

Both preparations give slot probabilities $1/4,1/4,1/2$ on $00,10,11$. In the first preparation the two allowed terms share the same record. In the second their records are orthogonal.

**II. Conditioning on Local Acceptance**

The reciprocal-edge projector $P=(I-|11\rangle\langle11|)\otimes I_E$ removes the double occupation (**Forbidden Occupancy** <Ref id="7.2.3" label="§7.2.3" />). For either input the accepted weight is $1/4+1/4=1/2$. Dividing by its square root gives

$$
|\phi_j\rangle=\frac{|00\rangle|0\rangle_E+|10\rangle|j\rangle_E}{\sqrt2}.
$$

Tracing out the slots leaves $|0\rangle\langle0|$ on $E$ for $j=0$ and $I_2/2$ for $j=1$. For $j=1$ a measurement of $E$ in the computational basis identifies which allowed occupation remains.

**III. An Interference Test on the Allowed Subspace**

Trace out $E$ instead. In the ordered basis $00,10$ the off-diagonal entry is $\langle j|0\rangle/2$, giving

$$
\rho_0=\tfrac12\begin{pmatrix}1&1\\1&1\end{pmatrix},\qquad
\rho_1=\tfrac12\begin{pmatrix}1&0\\0&1\end{pmatrix}.
$$

Both slot measurements still assign probability one half to each allowed string. For the test vector $|s\rangle=(|00\rangle+|10\rangle)/\sqrt2$ the conditional probabilities separate,

$$
\langle s|\rho_0|s\rangle=1,\qquad
\langle s|\rho_1|s\rangle=\tfrac12 .
$$

The local constraint excludes $11$ exactly in both trials. The loss of interference occurs because the inaccessible record distinguishes the surviving alternatives. This test assumes access to superpositions within the local allowed subspace.

### 7.2.4.2 Type-Theoretic Validation via Lean 4 and Mathlib {#7.2.4.2}

:::note[**Lean 4 Encoding of Pauli Exclusion Principle via Two-Slot Capacity and Antisymmetry Synthesis**]
:::

Type-theoretic certification of the formal assembly combining binary occupancy, asymmetric reciprocal capacity, hard-constraint projection, and antisymmetric amplitude vanishing in **Pauli Exclusion Principle** <Ref id="7.2.1" label="§7.2.1" /> proceeds via the following verification strategy:

1.  **Model:** The assembly module imports the certified binary-state and forbidden-occupancy modules to join discrete two-slot exclusion with complex antisymmetric probability vanishing.
2.  **Certified Claims:** The module certifies simultaneously that legal asymmetric configurations bound reciprocal slot occupancy by one, annihilate double-occupied reciprocal slots under the hard-constraint projector, and force identical-mode antisymmetric probabilities to zero in **Pauli Exclusion Principle** <Ref id="7.2.4" label="§7.2.4" />.
3.  **Scope Boundary:** The discrete exclusion clause assumes the two-slot reciprocal encoding, and the amplitude clause assumes antisymmetric exchange. Multi-body Slater determinant constructions beyond two modes remain outside this assembly.

```lean
module

public import QBD.Ch07.L7_2_2_BinaryStatePrinciple
public import QBDMathlib.Ch07.L7_2_3_ForbiddenOccupancy

@[expose] public section

open QBD QBD.Ch03 QBD.Ch07

namespace QBDMathlib.Ch07

theorem pauli_exclusion_principle (x : LoopFreeAdjacency N) (legal : AsymmetricAdjacency x)
    (e : OffDiagonal N) (ψ χ : Label → ℂ) :
    edgeOccupancy x e * edgeOccupancy x e = edgeOccupancy x e ∧
    edgeOccupancy x e + edgeOccupancy x e.reverse ≤ 1 ∧
    (edgeOccupancy x e + edgeOccupancy x e.reverse = 2 →
      actDiagonal (cycleProjector e) (occupancyBasis x) = fun _ => 0) ∧
    antisymmetrize ψ ψ = 0 ∧ ∀ i, ‖antisymmetrize ψ χ i i‖ ^ 2 = 0 :=
  ⟨edge_presence_idempotent x e, reciprocal_slot_capacity x legal e, double_slot_projected_out x e,
    identical_fermion_state_vanishes ψ, identical_mode_probability_zero ψ χ⟩

end QBDMathlib.Ch07

#print axioms QBDMathlib.Ch07.pauli_exclusion_principle
```

**Verification Summary:**

The machine-checked proof synthesizes binary edge capacity, asymmetric reciprocal exclusion, hard-constraint projection, and zero identical-mode probability for antisymmetric states. General multi-fermion Fock-space representations remain outside this two-mode formal assembly. The Lean 4 and Mathlib kernel accepts the closed proof term using only standard axioms, certifying **Pauli Exclusion Principle** <Ref id="7.2.4" label="§7.2.4" />.

---

### 7.2.Z Implications and Synthesis {#7.2.Z}

:::note[**Pauli Exclusion Principle**]
:::

The Pauli exclusion principle, long a cornerstone of quantum theory that underpins the diversity of matter from atomic shells to neutron stars, finds its origin here not in some mysterious antisymmetry of wavefunctions but in the stark geometry of the causal graph's binary edges. At heart, this topological exclusion derivation demonstrates that attempting to place two identical fermions in the same state inevitably forges a forbidden two-cycle, a closed causal loop that collapses the partial order of time into a paradox. This is grounded in the **Binary State Principle** <Ref id="7.2.2" label="§7.2.2" /> and **Forbidden Occupancy** <Ref id="7.2.3" label="§7.2.3" />. Attempting to force two fermions to occupy the same state violates the underlying causal geometry of the **Principle of Unique Causality (PUC)** <Ref id="2.3.4" label="§2.3.4" />.

For those versed in quantum foundations, this geometric exclusion recasts Pauli's rule as a causality safeguard: the binary saturation of edges mirrors the qubit nature of relational links, where occupancy flips from vacant to filled without room for multiplicity. Superimposing a second fermion demands a reverse path to encode distinction, but this creates the very reciprocity that the causal primitive forbids, triggering syndrome errors that the evolution operator erases outright. This mechanism elevates exclusion from a statistical preference to a logical necessity, akin to how digital bits cannot hold fractional values without error.

This principle illuminates why the universe favors diversity over uniformity: without exclusion, matter would collapse into degenerate piles, unable to form the structured hierarchies of chemistry and life. The causal graph's refusal to tolerate loops ensures that fermions must spread out, filling states uniquely and building complexity layer by layer. This topological rigidity not only stabilizes atoms but primes the system for quantized charges, as the conserved writhe of braids provides the next invariant to label these exclusive occupants.

---

## 7.3 Quantized Electric Charge {#7.3}

Why does the electric charge spectrum manifest as a rigid set of integer and rational values rather than a continuous spectrum? Interrogating the origin of the precise assignments that govern the electromagnetic interactions of the Standard Model clarifies why the electron carries an integer charge while quarks carry fractional charges. This investigation seeks to derive these fundamental constants as inevitable outputs of the braid topology, rather than accepting them as arbitrary parameters fitted to experimental data.

The Standard Model successfully parametrizes these values to satisfy anomaly cancellation requirements, yet offers no fundamental reason for their specific magnitudes or ratios. It treats charge as an intrinsic quantum number attached to fields by convention, leaving the quantization of charge as an unexplained coincidence or a result of grand unification at inaccessible energy scales. In a topological framework, assigning arbitrary values to graph defects would sever the link between geometry and physics and introduce free parameters that the theory aims to eliminate. If charge were a continuous variable, the perfect neutrality of the hydrogen atom would require an implausible fine-tuning of the proton and electron charges to infinite precision. A theory that cannot derive these ratios from first principles fails to explain the exact balance of forces that permits the existence of stable atoms, leaving the rationality of the universe as a mystery.

Electric charge is defined as the normalized total writhe of the tripartite braid, ensuring that the rational charge spectrum emerges directly from the indivisibility of the topological twist among three ribbons. By setting the normalization constant through the requirement of anomaly cancellation, the exact fractional charges of the up and down quarks are recovered as the unique low-complexity solutions to the stability equation. This approach identifies the electric charge as a conserved topological invariant that measures the geometric torsion of the particle.

---

### 7.3.1 Definition: Charge Operator {#7.3.1}

:::tip[**Charge Operator as the Mathematical Data of the Encoded System**]
:::

The **Charge Operator** on integer ribbon-writhe labels $\boldsymbol w\in\mathbb Z^3$ is the diagonal normalized sum of the signed integer writhe operators. On the finite-support span of the writhe basis, its action is

$$
Q=\frac13\sum_{i=1}^{3}\widehat W_i,\qquad
\widehat W_i|\boldsymbol w\rangle=w_i|\boldsymbol w\rangle,\qquad
Q|\boldsymbol w\rangle=\frac{w_1+w_2+w_3}{3}|\boldsymbol w\rangle.
$$

The label-level definition assigns a rational charge to each integer configuration. A microscopic realization additionally identifies the graph observables with these signed integer writhe operators. The definition does not identify integer writhe with a two-valued parity operator.

**Lean 4 (`QBDMathlib.Ch07.Defs`):**
```lean
/-- §7.3.1. Rational charge in the normalization of the electron label. -/
def charge (w : WritheVector) : ℚ := (totalWrithe w : ℚ) / 3

/-- §7.3.1. Diagonal charge operator on the finite-support writhe basis. -/
def ChargeOperator : (WritheVector →₀ ℚ) →ₗ[ℚ] (WritheVector →₀ ℚ) :=
  Finsupp.lsum ℚ fun w => LinearMap.smulRight LinearMap.id (Finsupp.single w (charge w))
```

### 7.3.1.1 Commentary: Integer Writhe and Charge {#7.3.1.1}

:::info[**Interpretation of Integer Writhe and Charge in the Encoded Framework**]
:::

Electric charge records signed twist content in the stated integer-label description. Each component contributes one third of its integer writhe, so the sum distinguishes configurations that share the same ribbon parities but have different total writhe. The observable therefore retains the information required for neutral and fractionally charged labels. Replacing an integer contribution by its parity would discard this information and produce a different spectrum, even when both prescriptions agree on a particular electron label.

The diagonal action specifies the algebraic charge assignment on basis labels and finite superpositions. It does not by itself construct an infinite-dimensional self-adjoint operator from graph rewrites or prove that every integer label is a stable particle. Physical particle identification also uses the permitted topological sectors and selection conditions. Keeping these roles distinct permits the subsequent symmetry and complexity arguments to operate on a precise charge function without claiming that the entire integer lattice is the observed elementary-particle spectrum.

---

### 7.3.2 Definition: Ribbon Parity Diagnostic {#7.3.2}

:::tip[**Ribbon Parity Diagnostic as the Mathematical Data of the Encoded System**]
:::

The **Ribbon Parity Diagnostic** is the two-valued projection $P_i(\boldsymbol w)=(-1)^{w_i}$ of an integer writhe label. A graph rung product $\prod_{e\in\mathrm{rungs}(R_i)}Z_e$ represents this diagnostic only on an encoding for which the graph-to-writhe parity correspondence is established. Parity supplies syndrome information; it is not the integer writhe operator or a replacement for its contribution to physical charge.

**Lean 4 (`QBD.Ch07.Defs`):**
```lean
/-- §7.3.2. Parity of an individual integer label. -/
def ribbonParity (w : WritheVector) (i : Fin 3) : Int :=
  pauliSign (decide (w i % 2 = 1))
```

### 7.3.2.1 Commentary: Parity and Integer Writhe {#7.3.2.1}

:::info[**Interpretation of Parity and Integer Writhe in the Encoded Framework**]
:::

A parity diagnostic resolves whether an integer writhe component is even or odd. It does not determine the magnitude or sign of that component. Distinct integer configurations can therefore share all three parity values while carrying different physical charges. This loss of information is useful for a syndrome projection because a small diagnostic alphabet can identify classes of errors, but it prevents the same projection from serving as a complete count of signed twist content.

The rung-product operator belongs to a graph encoding, whereas the parity of an integer label belongs to the label description. Identifying the two requires an encoding correspondence and should not be assumed for arbitrary intermediate graphs. Once that correspondence holds, parity measurements remain partial observations of the writhe data. Their ability to distinguish two logical configurations also raises a coherence question if the outcome is recorded; preserving electric charge alone does not guarantee preservation of a superposition between differently diagnosed configurations.

---

### 7.3.3 Theorem: Emergence of Electric Charge {#7.3.3}

:::info[**Quantization of Charge via Selected Writhe Sectors**]
:::

Assume the signed integer-writhe charge definition and the stated physical sector and stability selections. Then the charge is integer on permutation-fixed labels, the first low-complexity symmetric sector has charges $0,\pm1$, and the selected down/up labels have charges $-1/3,2/3$. Total-writhe-preserving physical evolution preserves charge, with physical particle identification remaining a separate input.

### 7.3.3.1 Commentary: Argument Outline {#7.3.3.1}

:::tip[**Structure of the Emergence of Electric Charge Argument via Declared Inputs and Supporting Lemmas**]
:::

The proof proceeds by construction, assembling the supporting results in their stated domains.

```text
• 7.3.3 Theorem Emergence of Electric Charge  [by construction]
│
├── 7.3.4 Lemma: Gauge Symmetry
│   ├── 7.3.4.1 Proof: Gauge Symmetry
│   ├── 7.3.4.2 Validation: Lean 4 and Mathlib
│   └── 7.3.4.3 Commentary: Global Phase Unobservability
│
├── 7.3.5 Lemma: Conservation of Total Writhe
│   ├── 7.3.5.1 Proof: Conservation of Total Writhe
│   ├── 7.3.5.2 Validation: Lean 4 Core
│   ├── 7.3.5.3 Validation: Lean 4 and Mathlib
│   └── 7.3.5.4 Commentary: Invariant Preservation
│
├── 7.3.6 Lemma: Permutation-Fixed Writhe
│   ├── 7.3.6.1 Proof: Permutation-Fixed Writhe
│   ├── 7.3.6.2 Validation: Lean 4 and Mathlib
│   └── 7.3.6.3 Commentary: Fixed Labels and Quantum Singlets
│
├── 7.3.7 Lemma: Fixed-Charge Uniqueness
│   ├── 7.3.7.1 Proof: Fixed-Charge Uniqueness
│   ├── 7.3.7.2 Validation: Lean 4 and Mathlib
│   └── 7.3.7.3 Commentary: Ground State and Computational Excitation
│
├── 7.3.8 Lemma: Low-Complexity Lepton Spectrum
│   ├── 7.3.8.1 Proof: Low-Complexity Lepton Spectrum
│   ├── 7.3.8.2 Validation: Lean 4 and Mathlib
│   └── 7.3.8.3 Commentary: Symmetry and Complexity Selection
│
├── 7.3.9 Lemma: Quark Charge Solutions
│   ├── 7.3.9.1 Proof: Quark Charge Solutions
│   ├── 7.3.9.2 Validation: Lean 4 and Mathlib
│   ├── 7.3.9.3 Diagram: Fermion Writhe Topology
│   └── 7.3.9.4 Commentary: Fractional Charge Origin
│
├── 7.3.10 Lemma: Charge Normalization
│   ├── 7.3.10.1 Proof: Charge Normalization
│   ├── 7.3.10.2 Validation: Lean 4 and Mathlib
│   └── 7.3.10.3 Commentary: Fractional Necessity
│
└── 7.3.11 Proof: Emergence of Electric Charge
    ├── 7.3.11.1 Example: Two Ways to Distribute Writhe Two
    ├── 7.3.11.2 Validation: Lean 4 and Mathlib
    └── 7.3.11.3 Diagram: Charge, Symmetry, and Selection
```

---

### 7.3.4 Lemma: Gauge Symmetry {#7.3.4}

:::info[**Gauge covariance via writhe-preserving amplitudes and link phases**]
:::

Let an encoded evolution preserve total integer writhe $W$ and equip a graph phase model with vertex phases and oriented $U(1)$ link transports. Then the evolution is invariant under the global action $e^{i\alpha\widehat W}$, and the link model has gauge-invariant closed transports and covariant open transports.

### 7.3.4.1 Proof: Gauge Symmetry {#7.3.4.1}

:::tip[**Derivation of phase symmetry via charge sectors and endpoint cancellation**]
:::

**I. Global writhe phase**

On the finite-support writhe basis of the **Charge Operator** <Ref id="7.3.1" label="§7.3.1" />, put $W(\boldsymbol w)=w_1+w_2+w_3$ and $G(\alpha)|\boldsymbol w\rangle=e^{i\alpha W(\boldsymbol w)}|\boldsymbol w\rangle$. Let $R$ be an encoded evolution with $R_{\boldsymbol w'\boldsymbol w}=0$ unless $W(\boldsymbol w')=W(\boldsymbol w)$. Its matrix elements give

$$
\begin{aligned}
\langle\boldsymbol w'|G(\alpha)RG(\alpha)^\dagger|\boldsymbol w\rangle
&=e^{i\alpha(W(\boldsymbol w')-W(\boldsymbol w))} R_{\boldsymbol w'\boldsymbol w}\\
&=R_{\boldsymbol w'\boldsymbol w}.
\end{aligned}
$$

Thus $G(\alpha)RG(\alpha)^\dagger=R$. Since $W(\boldsymbol w)$ is integer, $G(\alpha+2\pi)=G(\alpha)$.

**II. Vertex phases and transport**

In the link model of **Gauge Symmetry** <Ref id="7.3.4" label="§7.3.4" />, write $\psi_v'=g_v\psi_v$ with $g_v=e^{i\alpha_v}$. Let $U_{uv}$ transport from the fiber at $v$ to the fiber at $u$, and require $U'_{uv}\psi'_v=g_u U_{uv}\psi_v$ for every $\psi_v$. Therefore

$$
U'_{uv}g_v=g_uU_{uv}
\quad\Longrightarrow\quad
U'_{uv}=g_uU_{uv}g_v^{-1}.
$$

The inverse link $U_{vu}=U_{uv}^{-1}$ represents reverse transport. Its transformation is $(U'_{uv})^{-1}=g_vU_{vu}g_u^{-1}$.

**III. Open and closed walks**

For a vertex sequence $p=(v_0,\ldots,v_m)$ along underlying edges, put $\mathcal W(p)=U_{v_0v_1}\cdots U_{v_{m-1}v_m}$. Successive endpoint phases cancel:

$$
\begin{aligned}
\mathcal W'(p)
&=(g_{v_0}U_{v_0v_1}g_{v_1}^{-1})
  (g_{v_1}U_{v_1v_2}g_{v_2}^{-1})
  \cdots(g_{v_{m-1}}U_{v_{m-1}v_m}g_{v_m}^{-1})\\
&=g_{v_0}\mathcal W(p)g_{v_m}^{-1}.
\end{aligned}
$$

For $v_m=v_0$, the Abelian multiplication law gives $\boxed{\mathcal W'(p)=\mathcal W(p)}$. For a causal closure with arrows $u\to v$, $v\to w$ and $u\to w$, the corresponding triangle uses the inverse transport in its last factor:

$$
\mathcal W(u,v,w,u)=U_{uv}U_{vw}U_{uw}^{-1}.
$$

For an open walk the scalar $\overline{\psi}_{v_0}\mathcal W(p)\psi_{v_m}$ is invariant because

$$
\overline{\psi'_{v_0}}\mathcal W'(p)\psi'_{v_m}
=\overline{\psi}_{v_0}g_{v_0}^{-1}g_{v_0}\mathcal W(p)g_{v_m}^{-1}g_{v_m}\psi_{v_m}
=\overline{\psi}_{v_0}\mathcal W(p)\psi_{v_m}.
$$

In particular, scalar rewrite weights built solely from these invariant quantities and unchanged graph data are unchanged under the local phase transformations.

Q.E.D.

### 7.3.4.2 Type-Theoretic Validation via Lean 4 and Mathlib {#7.3.4.2}

:::note[**Lean 4 Encoding of Gauge Symmetry via Global Phase Invariance and Parallel Transport**]
:::

Type-theoretic certification of the global writhe-phase invariance, periodicity, and holonomy covariance established in **Gauge Symmetry** <Ref id="7.3.4" label="§7.3.4" /> proceeds via the following verification strategy:

1.  **Model:** Complex unit-circle phase factors indexed by total writhe, squared-norm transition probabilities, and local gauge-transformed open and closed parallel-transport products represent discrete $U(1)$ symmetry.
2.  **Certified Claims:** The module certifies that global writhe-dependent phase rotations preserve transition probabilities, exhibit exact periodicity, leave observable expectations invariant, transform open parallel transport covariantly at endpoints, and leave closed-loop holonomies strictly invariant in **Gauge Symmetry** <Ref id="7.3.4.1" label="§7.3.4.1" />.
3.  **Scope Boundary:** Gauge covariance is verified for abelian $U(1)$ unit-circle link phases on discrete paths. Non-abelian Yang-Mills connection curvature remains outside this abelian phase certificate.

```lean
module

public import QBDMathlib.Ch07.Defs

@[expose] public section

open QBD QBD.Ch07

namespace QBDMathlib.Ch07

noncomputable def writhePhase (angle : ℝ) (w : WritheVector) : Circle :=
  Circle.exp (angle * (totalWrithe w : ℝ))

/-- A diagonal phase action preserves the probability of every basis amplitude. -/
theorem global_writhe_phase_probability (angle : ℝ) (w : WritheVector) (a : ℂ) :
    ‖(writhePhase angle w : ℂ) * a‖ ^ 2 = ‖a‖ ^ 2 := by
  rw [norm_mul, Circle.norm_coe, one_mul]

theorem global_writhe_phase_periodic (angle : ℝ) (w : WritheVector) :
    writhePhase (angle + 2 * Real.pi) w = writhePhase angle w := by
  apply Subtype.ext
  simp only [writhePhase, Circle.coe_exp, add_mul, Complex.ofReal_add, Complex.ofReal_mul,
    Complex.ofReal_ofNat, Complex.ofReal_intCast]
  rw [Complex.exp_add]
  have h : (2 * (Real.pi : ℂ) * (totalWrithe w : ℂ)) * Complex.I =
      (totalWrithe w : ℂ) * (2 * (Real.pi : ℂ) * Complex.I) := by ring
  rw [h, Complex.exp_int_mul_two_pi_mul_I, mul_one]

/-- Charge-sector preservation makes the global phase commute with the evolution kernel. -/
theorem gauge_symmetry (angle : ℝ) (kernel : WritheVector → WritheVector → ℂ)
    (preserves : ∀ out input, totalWrithe out ≠ totalWrithe input → kernel out input = 0)
    (out input : WritheVector) :
    (writhePhase angle out : ℂ) * kernel out input * ((writhePhase angle input)⁻¹ : Circle) =
      kernel out input := by
  by_cases same : totalWrithe out = totalWrithe input
  · have phase : writhePhase angle out = writhePhase angle input :=
      congrArg (fun k : Int => Circle.exp (angle * (k : ℝ))) same
    rw [phase, mul_comm (writhePhase angle input : ℂ), mul_assoc, ← Circle.coe_mul,
      mul_inv_cancel, Circle.coe_one, mul_one]
  · rw [preserves out input same, mul_zero, zero_mul]

noncomputable def linkTransport {V : Type} {G : DiGraph V} (link : V → V → Circle) :
    {u v : V} → Walk G u v → Circle
  | _, _, .nil _ => 1
  | u, _, @Walk.cons _ _ _ v _ _ tail => link u v * linkTransport link tail

noncomputable def gaugeLink (g : V → Circle) (link : V → V → Circle) : V → V → Circle :=
  fun u v => g u * link u v * (g v)⁻¹

theorem open_transport_covariant {V : Type} {G : DiGraph V} (g : V → Circle)
    (link : V → V → Circle) {u v : V} (path : Walk G u v) :
    linkTransport (gaugeLink g link) path = g u * linkTransport link path * (g v)⁻¹ := by
  induction path with
  | nil => simp [linkTransport]
  | @cons a b c _ tail ih =>
    simp only [linkTransport, gaugeLink] at ih ⊢
    rw [ih]
    group

theorem closed_transport_invariant {V : Type} {G : DiGraph V} (g : V → Circle)
    (link : V → V → Circle) {u : V} (path : Walk G u u) :
    linkTransport (gaugeLink g link) path = linkTransport link path := by
  rw [open_transport_covariant, mul_comm (g u), mul_assoc, mul_inv_cancel, mul_one]

end QBDMathlib.Ch07

#print axioms QBDMathlib.Ch07.global_writhe_phase_probability
#print axioms QBDMathlib.Ch07.global_writhe_phase_periodic
#print axioms QBDMathlib.Ch07.gauge_symmetry
#print axioms QBDMathlib.Ch07.open_transport_covariant
#print axioms QBDMathlib.Ch07.closed_transport_invariant
```

**Verification Summary:**

The machine-checked proofs confirm probability invariance and periodicity under global writhe-phase rotations alongside endpoint covariance of open parallel transport and strict gauge invariance of closed holonomies. Non-abelian gauge connections remain outside this abelian $U(1)$ module. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the symmetry claims of **Gauge Symmetry** <Ref id="7.3.4" label="§7.3.4" />.

### 7.3.4.3 Commentary: Global Phase Unobservability {#7.3.4.3}

:::info[**Separation of global and local phase actions via their generators**]
:::

The global phase acts diagonally on each total-writhe sector. This is the $U(1)$ action that enters the charge argument in **Emergence of Electric Charge** <Ref id="7.3.3" label="§7.3.3" />. An integer shift of all total-writhe labels changes the value of the charge observable and is a different transformation. The algebraic invariance under a global phase uses preservation of total writhe by the evolution.

Local rephasing compares choices of phase convention at different graph vertices. In the link formulation, transport compensates for these choices <Cite id="A.189" label="(Wilson, 1974)" />. Closed transports may use inverse links along an undirected loop, so they can exist on a directed acyclic graph. The local symmetry applies to amplitudes or rates built from the specified covariant data. Identifying the microscopic evolution with such amplitudes and obtaining a propagating continuum gauge field require separate dynamical input.

---

### 7.3.5 Lemma: Conservation of Total Writhe {#7.3.5}

:::info[**Conservation of signed writhe via a certified move family**]
:::

Let the isolated encoded ribbon sector identify its total integer writhe with the signed crossing sum and admit only surviving transitions certified as finite sequences of oriented Type II or Type III moves (**Reducibility of Trivial Topologies** <Ref id="6.1.3" label="§6.1.3" />). Then total writhe and charge are constant along each such transition, and the associated evolution is block diagonal in total writhe.

### 7.3.5.1 Proof: Conservation of Total Writhe {#7.3.5.1}

:::tip[**Derivation of total-writhe conservation via crossing and amplitude balances**]
:::

**I. Local signed sums**

In the encoding of **Conservation of Total Writhe** <Ref id="7.3.5" label="§7.3.5" />, count every registered signed crossing once. For a diagram $D$, write $\mathcal X(D)$ for the signed crossing set and $W(D)=\sum_{x\in\mathcal X(D)}\varepsilon_x$ with $\varepsilon_x=\pm1$. For a Type II insertion or deletion, the two affected signs are $s$ and $-s$. The changes are

$$
\Delta W_{\mathrm{II,add}}=s+(-s)=0,\qquad
\Delta W_{\mathrm{II,del}}=-\bigl(s+(-s)\bigr)=0 .
$$

For Type III, each pair of participating strands crosses with the same sign before and after the move. With signs $s_{12},s_{13},s_{23}$ indexed by those pairs,

$$
\Delta W_{\mathrm{III}}=(s_{12}+s_{13}+s_{23})-(s_{12}+s_{13}+s_{23})=0 .
$$

For example, on three strands labeled $A,B,C$ from left to right with downward orientations, read each positive Artin word from left to right. The two sequences of strand orders are

$$
\begin{aligned}
(A,B,C) &\xrightarrow{\sigma_1} (B,A,C)
        \xrightarrow{\sigma_2} (B,C,A)
        \xrightarrow{\sigma_1} (C,B,A),\\
(A,B,C) &\xrightarrow{\sigma_2} (A,C,B)
        \xrightarrow{\sigma_1} (C,A,B)
        \xrightarrow{\sigma_2} (C,B,A) .
\end{aligned}
$$

The pairs interchanged at these steps are

$$
\begin{aligned}
\sigma_1\sigma_2\sigma_1 &: (A,B),(A,C),(B,C),\\
\sigma_2\sigma_1\sigma_2 &: (B,C),(A,C),(A,B).
\end{aligned}
$$

If the strand orientations are multiplied by $t_A,t_B,t_C\in\{-1,1\}$, a crossing of $i$ and $j$ acquires the factor $t_i t_j$ on either side. The signed sums for this slide are

$$
W_{\mathrm{left}}=t_A t_B+t_A t_C+t_B t_C
=t_B t_C+t_A t_C+t_A t_B=W_{\mathrm{right}} .
$$

**II. Certified words**

For a certified word with successive diagrams $D_0,\ldots,D_m$, the total balance is

$$
W(D_m)-W(D_0)=\sum_{j=1}^{m}\bigl(W(D_j)-W(D_{j-1})\bigr)
=\sum_{j=1}^m0=0 .
$$

For a proposed kink in the specific reciprocal-edge encoding, the hard projector of **Hard Constraint Validity** <Ref id="3.5.4" label="§3.5.4" /> instead gives

$$
\Pi_{\mathrm{cycle}}(u,v)|1,1\rangle
=(I-n_{uv}n_{vu})|1,1\rangle
=|1,1\rangle-|1,1\rangle=0 .
$$

A self-link is already excluded by **The Directed Causal Link** <Ref id="2.1.1" label="§2.1.1" />. The move-family premise restricts the surviving terms of the evolution.

**III. Charge and the evolution**

For a linear evolution $R$ supported on the certified transitions, every term $R_{D'D}$ with $W(D')\ne W(D)$ is zero. Consequently,

$$
\begin{aligned}
(\widehat W R-R\widehat W)|D\rangle
&=\sum_{D'}(W(D')-W(D))R_{D'D}|D'\rangle
=0,\\
Q(D_m)-Q(D_0)&=\tfrac13\bigl(W(D_m)-W(D_0)\bigr)=0 .
\end{aligned}
$$

Thus $\boxed{[\widehat W,R]=[Q,R]=0}$ on the stated span (**Charge Operator** <Ref id="7.3.1" label="§7.3.1" />).

Q.E.D.

### 7.3.5.2 Type-Theoretic Validation via Lean 4 Core {#7.3.5.2}

:::note[**Lean 4 Encoding of Conservation of Total Writhe via Local Transfers and Protected Words**]
:::

Type-theoretic certification of the discrete writhe conservation and ribbon-parity invariance established in **Conservation of Total Writhe** <Ref id="7.3.5" label="§7.3.5" /> proceeds via the following verification strategy:

1.  **Model:** Three-component integer writhe vectors, pairwise local twist-transfer operations, protected elementary task words, and opposing-sign Artin crossing pairs represent charge-conserving local rewrites.
2.  **Certified Claims:** The module certifies that transferring any integer twist between distinct ribbons preserves total writhe, that protected task words preserve diagram writhe, that shifting a ribbon label by two preserves ribbon parity, and that inserting a cancelling generator pair preserves Artin writhe in **Conservation of Total Writhe** <Ref id="7.3.5.1" label="§7.3.5.1" />.
3.  **Scope Boundary:** This Core module certifies integer writhe conservation. Rational charge-operator eigenvalue conservation is certified separately in **Type-Theoretic Validation via Lean 4 and Mathlib** <Ref id="7.3.5.3" label="§7.3.5.3" />.

```lean
module

public import QBD.Ch07.Defs
public import QBD.Ch06.BraidAlgebra
public import QBD.Ch06.L6_1_5_TopologicalBarrier

@[expose] public section

open QBD.Ch06

namespace QBD.Ch07

def transferTwist (w : WritheVector) (source target : Fin 3) (amount : Int) : WritheVector :=
  fun i => w i + (if i = target then amount else 0) - (if i = source then amount else 0)

private theorem fin_three_values (i : Fin 3) : i = 0 ∨ i = 1 ∨ i = 2 := by
  have bound := i.isLt
  have h : i.val = 0 ∨ i.val = 1 ∨ i.val = 2 := by omega
  rcases h with h | h | h
  · exact .inl (Fin.ext h)
  · exact .inr (.inl (Fin.ext h))
  · exact .inr (.inr (Fin.ext h))

theorem transfer_twist_conserves (w : WritheVector) (source target : Fin 3) (amount : Int) :
    totalWrithe (transferTwist w source target amount) = totalWrithe w := by
  rcases fin_three_values source with rfl | rfl | rfl <;>
    rcases fin_three_values target with rfl | rfl | rfl <;>
    simp [totalWrithe, transferTwist] <;> omega

/-- An encoded protected task word preserves the Artin exponent sum. -/
theorem protected_diagram_writhe_conserved {V : Type} [DecidableEq V] {G H : TaskGraph V}
    (diagram : TaskGraph V → BraidWord 3) (trace : TaskWord G H)
    (moves : trace.Respects (fun {A B} _ => BraidEquiv (diagram A) (diagram B))) :
    writhe (diagram G) = writhe (diagram H) := by
  induction trace with
  | nil => rfl
  | cons _ _ ih => exact moves.1.writhe_eq.trans (ih moves.2)

theorem ribbon_parity_add_two (w : WritheVector) (i : Fin 3) :
    ribbonParity (fun j => w j + 2) i = ribbonParity w i := by
  unfold ribbonParity
  rw [show (w i + 2) % 2 = w i % 2 by omega]

theorem writhe_sign_pair_conserves (w : BraidWord n) (g : Crossing n) :
    writhe (g :: g.inverse :: w) = writhe w :=
  (BraidEquiv.cancel g w).writhe_eq

end QBD.Ch07

#print axioms QBD.Ch07.transfer_twist_conserves
#print axioms QBD.Ch07.protected_diagram_writhe_conserved
#print axioms QBD.Ch07.ribbon_parity_add_two
#print axioms QBD.Ch07.writhe_sign_pair_conserves
```

**Verification Summary:**

The machine-checked proofs establish total writhe invariance under pairwise ribbon twist transfers, protected task words, and cancelling crossing pairs, together with mod-two ribbon parity stability. Rational linear charge-operator conservation is verified in the companion Mathlib module. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the conservation claims of **Conservation of Total Writhe** <Ref id="7.3.5" label="§7.3.5" />.

### 7.3.5.3 Type-Theoretic Validation via Lean 4 and Mathlib {#7.3.5.3}

:::note[**Lean 4 Encoding of Conservation of Total Writhe via Linear Charge Operator Eigenvalues**]
:::

Type-theoretic certification of the rational charge-operator basis action and rewrite conservation established in **Conservation of Total Writhe** <Ref id="7.3.5" label="§7.3.5" /> proceeds via the following verification strategy:

1.  **Model:** Rational linear operators on the finite-support writhe-vector basis together with local twist transfers and certified writhe-preserving rewrites represent electric charge eigenvalues.
2.  **Certified Claims:** The module certifies that every writhe basis vector is an eigenvector of the charge operator with eigenvalue equal to one-third of its total writhe, and that both local twist transfers and certified writhe-preserving rewrites conserve rational electric charge in **Conservation of Total Writhe** <Ref id="7.3.5.1" label="§7.3.5.1" />.
3.  **Scope Boundary:** Charge conservation holds for rewrites preserving total writhe under the normalized one-third scaling. Continuum electromagnetic current divergence equations remain outside this algebraic eigenvalue certificate.

```lean
module

public import QBD.Ch07.L7_3_5_ConservationOfTotalWrithe
public import QBDMathlib.Ch07.Defs

@[expose] public section

open QBD.Ch06 QBD.Ch07

namespace QBDMathlib.Ch07

theorem charge_basis_action (w : WritheVector) :
    ChargeOperator (Finsupp.single w 1) = Finsupp.single w (charge w) := by
  rw [ChargeOperator, Finsupp.lsum_single]
  simp

theorem local_transfer_charge_conserved (w : WritheVector) (source target : Fin 3) (amount : Int) :
    charge (transferTwist w source target amount) = charge w := by
  rw [charge, charge, transfer_twist_conserves]

theorem certified_rewrite_charge_conserved {V : Type} [DecidableEq V] {G H : TaskGraph V}
    (labels : TaskGraph V → WritheVector) (diagram : TaskGraph V → BraidWord 3)
    (trace : TaskWord G H)
    (moves : trace.Respects (fun {A B} _ => BraidEquiv (diagram A) (diagram B)))
    (initial : totalWrithe (labels G) = writhe (diagram G))
    (final : totalWrithe (labels H) = writhe (diagram H)) :
    charge (labels G) = charge (labels H) := by
  rw [charge, charge, initial, final, protected_diagram_writhe_conserved diagram trace moves]

end QBDMathlib.Ch07

#print axioms QBDMathlib.Ch07.charge_basis_action
#print axioms QBDMathlib.Ch07.local_transfer_charge_conserved
#print axioms QBDMathlib.Ch07.certified_rewrite_charge_conserved
```

**Verification Summary:**

The machine-checked proofs confirm that writhe basis states are exact eigenstates of the rational charge operator and that local twist transfers and certified rewrites conserve electric charge. Continuum Maxwell current continuity remains outside this discrete operator formalization. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the charge-conservation claims of **Conservation of Total Writhe** <Ref id="7.3.5" label="§7.3.5" />.

### 7.3.5.4 Commentary: Invariant Preservation {#7.3.5.4}

:::info[**Conservation of charge via the surviving move family**]
:::

The signed-sum balance in **Conservation of Total Writhe** <Ref id="7.3.5" label="§7.3.5" /> applies after two identifications. The first assigns the encoded integer labels to signed crossing data, and the second identifies the physical transitions of the isolated sector with the certified move family. The opposite signs in Type II and the preserved pair signs in Type III then give exact conservation of the encoded charge on the whole word.

A Type I diagram move changes the signed sum by one. When a proposed graph implementation contains a reciprocal pair, the hard projector removes that particular implementation. Extending this rejection to every possible graph realization of a writhe-changing move requires a classification of the surviving microscopic tasks. The separate rung diagnostic in **Ribbon Parity Diagnostic** <Ref id="7.3.2" label="§7.3.2" /> can detect parity changes in a suitable encoding, while even changes in signed writhe require information beyond parity.

---

### 7.3.6 Lemma: Permutation-Fixed Writhe {#7.3.6}

:::info[**Characterization of Permutation-Fixed Writhe via Explicit Hypotheses**]
:::

For any individual writhe configuration $\boldsymbol w\in\mathbb Z^3$, the configuration is fixed under every coordinate permutation exactly when it is a constant vector $(k,k,k)$ for an integer $k$.

### 7.3.6.1 Proof: Permutation-Fixed Writhe {#7.3.6.1}

:::tip[**Construction of Permutation-Fixed Writhe via Explicit Identities**]
:::

**I. Coordinate Permutation Matrices**

Let $\boldsymbol w=(w_1,w_2,w_3)^T\in\mathbb Z^3$ and $(P_\sigma\boldsymbol w)_i=w_{\sigma^{-1}(i)}$ (**Permutation-Fixed Writhe** <Ref id="7.3.6" label="§7.3.6" />). Its charge coordinate is (**Charge Operator** <Ref id="7.3.1" label="§7.3.1" />)

$$
Q(\boldsymbol w)=\frac{w_1+w_2+w_3}{3}.
$$

The two transposition matrices are

$$
P_{12}=\begin{pmatrix}0&1&0\\1&0&0\\0&0&1\end{pmatrix},\qquad
P_{23}=\begin{pmatrix}1&0&0\\0&0&1\\0&1&0\end{pmatrix}.
$$

**II. Necessity of Equal Coordinates**

Assume $P_\sigma\boldsymbol w=\boldsymbol w$ for every $\sigma\in S_3$. Then

$$
\begin{aligned}
P_{12}\boldsymbol w
&=\begin{pmatrix}0w_1+1w_2+0w_3\\1w_1+0w_2+0w_3\\0w_1+0w_2+1w_3\end{pmatrix}
=\begin{pmatrix}w_2\\w_1\\w_3\end{pmatrix}
=\begin{pmatrix}w_1\\w_2\\w_3\end{pmatrix},\\
P_{23}\boldsymbol w
&=\begin{pmatrix}1w_1+0w_2+0w_3\\0w_1+0w_2+1w_3\\0w_1+1w_2+0w_3\end{pmatrix}
=\begin{pmatrix}w_1\\w_3\\w_2\end{pmatrix}
=\begin{pmatrix}w_1\\w_2\\w_3\end{pmatrix}.
\end{aligned}
$$

Therefore $w_2=w_1$, $w_3=w_2$, and

$$
\boldsymbol w=\begin{pmatrix}w_1\\w_1\\w_1\end{pmatrix}
=k\begin{pmatrix}1\\1\\1\end{pmatrix},\qquad k=w_1\in\mathbb Z.
$$

**III. Sufficiency for an Arbitrary Permutation**

Let $\boldsymbol w=k\boldsymbol1$. For every $\sigma\in S_3$ and $i=1,2,3$,

$$
\begin{aligned}
(P_\sigma\boldsymbol w)_i
&=\sum_{j=1}^3(P_\sigma)_{ij}w_j
=\sum_{j=1}^3\delta_{j,\sigma^{-1}(i)}k\\
&=k\sum_{j=1}^3\delta_{j,\sigma^{-1}(i)}=k=w_i.
\end{aligned}
$$

**IV. Fixed-Label Set**

$$
\boxed{\{\boldsymbol w\in\mathbb Z^3:P_\sigma\boldsymbol w=\boldsymbol w\ \forall\sigma\in S_3\}
=\{(k,k,k):k\in\mathbb Z\}.}
$$

Q.E.D.

### 7.3.6.2 Type-Theoretic Validation via Lean 4 and Mathlib {#7.3.6.2}

:::note[**Lean 4 Encoding of Permutation-Fixed Writhe via Symmetric-Group Invariance**]
:::

Type-theoretic certification of the symmetric-group fixed-point characterization and charge permutation invariance established in **Permutation-Fixed Writhe** <Ref id="7.3.6" label="§7.3.6" /> proceeds via the following verification strategy:

1.  **Model:** Three-ribbon integer writhe vectors under the symmetric group $S_3$ permutation action and rational total-writhe charge functionals represent color-singlet symmetry constraints.
2.  **Certified Claims:** The module certifies that a writhe vector is fixed by every ribbon permutation if and only if all three ribbon labels are equal, that total writhe equals the sum of all three coordinates, and that electric charge is invariant under every $S_3$ permutation in **Permutation-Fixed Writhe** <Ref id="7.3.6.1" label="§7.3.6.1" />.
3.  **Scope Boundary:** The characterization applies to coordinate permutations on three-ribbon integer labels. Continuous $SU(3)$ representation-theoretic singlet decomposition remains outside this finite permutation certificate.

```lean
module

public import QBDMathlib.Ch07.Defs
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Logic.Equiv.Basic

@[expose] public section

open QBD.Ch07

namespace QBDMathlib.Ch07

def permute (σ : Equiv.Perm (Fin 3)) (w : WritheVector) : WritheVector :=
  fun i => w (σ.symm i)

def PermutationFixed (w : WritheVector) : Prop := ∀ σ, permute σ w = w

/-- Fixed configurations are precisely the constant writhe vectors. -/
theorem fixed_configurations (w : WritheVector) :
    PermutationFixed w ↔ ∃ k : Int, w = uniform k := by
  constructor
  · intro h
    refine ⟨w 0, ?_⟩
    funext i
    have hs := congrFun (h (Equiv.swap (0 : Fin 3) i)) i
    simpa [permute, uniform] using hs.symm
  · rintro ⟨k, rfl⟩ σ
    rfl

theorem total_writhe_eq_sum (w : WritheVector) : totalWrithe w = ∑ i, w i := by
  simp [totalWrithe, Fin.sum_univ_succ, add_assoc]

theorem charge_permutation_invariant (σ : Equiv.Perm (Fin 3)) (w : WritheVector) :
    charge (permute σ w) = charge w := by
  unfold charge
  rw [total_writhe_eq_sum, total_writhe_eq_sum]
  exact congrArg (fun n : Int => (n : ℚ) / 3) (Equiv.sum_comp σ.symm w)

end QBDMathlib.Ch07

#print axioms QBDMathlib.Ch07.fixed_configurations
#print axioms QBDMathlib.Ch07.total_writhe_eq_sum
#print axioms QBDMathlib.Ch07.charge_permutation_invariant
```

**Verification Summary:**

The machine-checked proofs establish that $S_3$-fixed writhe vectors are precisely the uniform triples and confirm invariance of rational electric charge under arbitrary ribbon permutations. Continuous Lie-group singlet decompositions remain outside this discrete $S_3$ module. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the symmetry claims of **Permutation-Fixed Writhe** <Ref id="7.3.6" label="§7.3.6" />.

### 7.3.6.3 Commentary: Fixed Labels and Quantum Singlets {#7.3.6.3}

:::info[**Interpretation of Fixed Labels and Quantum Singlets in the Encoded Framework**]
:::

Pointwise permutation invariance places a restriction on each allowed writhe label. It selects constant coordinate vectors without invoking an energy comparison between them. This is the configuration-level symmetry used in the following uniqueness statement. Its role should remain distinct from the physical claim that a selected state transforms trivially under a continuous color group, which requires the actual representation and its action on the physical state space.

Quantum invariance permits further possibilities when superpositions of labels are allowed. Summing the permutation orbit of an asymmetric configuration can produce an invariant amplitude distribution even though none of its individual labels is fixed. The configuration lemma does not rule out that construction. Consequently the fixed-label predicate cannot be substituted for a complete quantum singlet classification. It supplies a precise restricted statement that can be used in the charge argument while the representation-theoretic identification remains an additional part of the physical model.

---

### 7.3.7 Lemma: Fixed-Charge Uniqueness {#7.3.7}

:::info[**Characterization of Fixed-Charge Uniqueness via Explicit Hypotheses**]
:::

For any integer $k$, the unique permutation-fixed writhe configuration of charge $k$ is $(k,k,k)$. In particular, fixed charge $-1$ selects the unique fixed label $(-1,-1,-1)$.

### 7.3.7.1 Proof: Fixed-Charge Uniqueness {#7.3.7.1}

:::tip[**Construction of Fixed-Charge Uniqueness via Explicit Identities**]
:::

**I. Charge and Fixed-Label Conditions**

Fix $k\in\mathbb Z$ and define

$$
\mathcal S_k=\{\boldsymbol w\in\mathbb Z^3:P_\sigma\boldsymbol w=\boldsymbol w\ \forall\sigma\in S_3, Q(\boldsymbol w)=k\}.
$$

The coordinate form of a fixed label is (**Permutation-Fixed Writhe** <Ref id="7.3.6" label="§7.3.6" />)

$$
\boldsymbol w\in\mathcal S_k\ \Longrightarrow\ \boldsymbol w=(a,a,a),\qquad a\in\mathbb Z.
$$

**II. Solving the Charge Equation**

The charge equation is (**Charge Operator** <Ref id="7.3.1" label="§7.3.1" />)

$$
\begin{aligned}
\boldsymbol w\in\mathcal S_k
&\ \Longrightarrow\ k=Q(a,a,a)
=\frac{a+a+a}{3}=\frac{3a}{3}=a\\
&\ \Longrightarrow\ \boldsymbol w=(k,k,k).
\end{aligned}
$$

Thus $\mathcal S_k\subseteq\{(k,k,k)\}$.

**III. Existence and Uniqueness**

For $\boldsymbol u=(k,k,k)$,

$$
(P_\sigma\boldsymbol u)_i=u_{\sigma^{-1}(i)}=k=u_i,\qquad
Q(\boldsymbol u)=\frac{k+k+k}{3}=k.
$$

Hence $\boldsymbol u\in\mathcal S_k$, giving $\{(k,k,k)\}\subseteq\mathcal S_k$. If $\boldsymbol v,\boldsymbol w\in\mathcal S_k$, Section II gives

$$
\boldsymbol v=(k,k,k)=\boldsymbol w.
$$

**IV. Singleton and the Selected Charge**

$$
\boxed{\mathcal S_k=\{(k,k,k)\},\qquad |\mathcal S_k|=1,\qquad
\mathcal S_{-1}=\{(-1,-1,-1)\}.}
$$

Q.E.D.

### 7.3.7.2 Type-Theoretic Validation via Lean 4 and Mathlib {#7.3.7.2}

:::note[**Lean 4 Encoding of Fixed-Charge Uniqueness via Uniform Triple Inversion**]
:::

Type-theoretic certification of the unique uniform writhe label at each integer charge established in **Fixed-Charge Uniqueness** <Ref id="7.3.7" label="§7.3.7" /> proceeds via the following verification strategy:

1.  **Model:** Uniform three-ribbon writhe vectors and rational electric charge functionals represent permutation-fixed lepton charge eigenstates.
2.  **Certified Claims:** The module certifies that every uniform triple $(k, k, k)$ carries rational charge equal to $k$, and that any permutation-fixed writhe vector with prescribed integer charge $q$ is uniquely equal to $(q, q, q)$ in **Fixed-Charge Uniqueness** <Ref id="7.3.7.1" label="§7.3.7.1" />.
3.  **Scope Boundary:** Uniqueness holds within the $S_3$-fixed uniform sector. Non-uniform color-triplet quark sectors are classified separately in subsequent modules.

```lean
module

public import QBDMathlib.Ch07.L7_3_6_PermutationFixedWrithe

@[expose] public section

open QBD.Ch07

namespace QBDMathlib.Ch07

theorem charge_uniform (k : Int) : charge (uniform k) = k := by
  unfold charge totalWrithe uniform
  push_cast
  ring

/-- A fixed label of integer charge k is exactly the constant vector k. -/
theorem fixed_charge (w : WritheVector) (k : Int) :
    (PermutationFixed w ∧ charge w = k) ↔ w = uniform k := by
  constructor
  · rintro ⟨fixed, selected⟩
    obtain ⟨a, rfl⟩ := (fixed_configurations w).mp fixed
    have h : (a : ℚ) = (k : ℚ) := by simpa [charge_uniform] using selected
    have same : a = k := by exact_mod_cast h
    rw [same]
  · rintro rfl
    exact ⟨(fixed_configurations (uniform k)).mpr ⟨k, rfl⟩, charge_uniform k⟩

end QBDMathlib.Ch07

#print axioms QBDMathlib.Ch07.charge_uniform
#print axioms QBDMathlib.Ch07.fixed_charge
```

**Verification Summary:**

The machine-checked proofs confirm that uniform writhe triples carry exact integer charge and uniquely determine every permutation-fixed state of given integer charge. Non-uniform fractional sectors are treated separately. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the uniqueness claims of **Fixed-Charge Uniqueness** <Ref id="7.3.7" label="§7.3.7" />.

### 7.3.7.3 Commentary: Ground State and Computational Excitation {#7.3.7.3}

:::info[**Interpretation of Ground State and Computational Excitation in the Encoded Framework**]
:::

The unique fixed charge-minus-one label is the symmetric electron configuration used as the reference state in the charge discussion. The asymmetric label with components minus two, minus one and zero has the same charge but lies outside the pointwise fixed-configuration domain. Its exclusion from that restricted domain is a direct consequence of the hypotheses, not an exclusion from every physical sector or from a computational state space that deliberately permits asymmetric excitations.

Chapter 10 explicitly uses the asymmetric configuration as a transient color-sensitive computational excitation alongside the symmetric reference configuration. The fixed-label theorem does not invalidate that choice. The relevant physical control, coherence and lifetime claims still require their stated mechanisms, including the phase-probe account and complexity-sharing comparison. Those mechanisms should be assessed on their own assumptions rather than replaced by a singlet-only restriction that the computational encoding does not impose. The distinction preserves both the charge-label theorem and the intended computational interpretation (**Logical Basis** <Ref id="10.1.1" label="§10.1.1" />).

---

### 7.3.8 Lemma: Low-Complexity Lepton Spectrum {#7.3.8}

:::info[**Characterization of Low-Complexity Lepton Spectrum via Explicit Hypotheses**]
:::

Assume an individual permutation-fixed writhe configuration satisfies the explicit cutoff $C=\sum_i|w_i|\le3$. Then its label is $(k,k,k)$ with $k\in\{-1,0,1\}$ and charge $k$, and conversely these three constant labels satisfy the hypotheses; physical lepton identification retains the additional particle and stability assumptions.

### 7.3.8.1 Proof: Low-Complexity Lepton Spectrum {#7.3.8.1}

:::tip[**Construction of Low-Complexity Lepton Spectrum via Explicit Identities**]
:::

**I. Reduction to the Constant Integer Label**

Let $P_\sigma\boldsymbol w=\boldsymbol w$ for every permutation. Then $\boldsymbol w=(k,k,k)$, $k\in\mathbb Z$ (**Permutation-Fixed Writhe** <Ref id="7.3.6" label="§7.3.6" />), and

$$
\begin{aligned}
C(\boldsymbol w)&=|w_1|+|w_2|+|w_3|=|k|+|k|+|k|=3|k|,\\
Q(\boldsymbol w)&=(w_1+w_2+w_3)/3=(k+k+k)/3=k.
\end{aligned}
$$

The fixed-charge solution set is a singleton (**Fixed-Charge Uniqueness** <Ref id="7.3.7" label="§7.3.7" />).

**II. Necessity of the Three Integers**

$$
C(\boldsymbol w)\le3
\ \Longleftrightarrow\ 3|k|\le3
\ \Longleftrightarrow\ |k|\le1
\ \Longleftrightarrow\ -1\le k\le1.
$$

For all other integers,

$$
\begin{array}{c|c|c}
\text{integer range}&|k|&C(k,k,k)\\\hline
k\ge2&|k|=k\ge2&3|k|\ge6>3\\
k\le-2&|k|=-k\ge2&3|k|\ge6>3
\end{array}
$$

Therefore $k\in\{-1,0,1\}$.

**III. Converse Evaluations**

$$
\begin{array}{c|c|c|c}
k&\boldsymbol w&C(\boldsymbol w)&Q(\boldsymbol w)\\\hline
-1&(-1,-1,-1)&|-1|+|-1|+|-1|=3&(-1-1-1)/3=-1\\
0&(0,0,0)&|0|+|0|+|0|=0&(0+0+0)/3=0\\
1&(1,1,1)&|1|+|1|+|1|=3&(1+1+1)/3=1
\end{array}
$$

For each row, $(P_\sigma\boldsymbol w)_i=k=w_i$ for every permutation and coordinate, and $C(\boldsymbol w)\le3$.

**IV. Restricted Configuration Set and Charge Image**

$$
\boxed{\begin{aligned}
\{\boldsymbol w:P_\sigma\boldsymbol w=\boldsymbol w\ \forall\sigma,\ C(\boldsymbol w)\le3\}
&=\{(-1,-1,-1),(0,0,0),(1,1,1)\},\\
Q\bigl(\{(-1,-1,-1),(0,0,0),(1,1,1)\}\bigr)&=\{-1,0,1\}.
\end{aligned}}
$$

Q.E.D.

### 7.3.8.2 Type-Theoretic Validation via Lean 4 and Mathlib {#7.3.8.2}

:::note[**Lean 4 Encoding of Low-Complexity Lepton Spectrum via Bounded Uniform Classification**]
:::

Type-theoretic certification of the low-complexity permutation-fixed lepton spectrum established in **Low-Complexity Lepton Spectrum** <Ref id="7.3.8" label="§7.3.8" /> proceeds via the following verification strategy:

1.  **Model:** Uniform three-ribbon integer writhe vectors, $\ell_1$ writhe complexity, and rational electric charge functionals represent bounded-complexity color-singlet excitations.
2.  **Certified Claims:** The module certifies that uniform triples $(k, k, k)$ have complexity $3|k|$, that imposing $S_3$-invariance and complexity at most three restricts electric charge strictly to $\{-1, 0, +1\}$, and that these correspond uniquely to the triples $(-1, -1, -1)$, $(0, 0, 0)$, and $(1, 1, 1)$ in **Low-Complexity Lepton Spectrum** <Ref id="7.3.8.1" label="§7.3.8.1" />.
3.  **Scope Boundary:** The classification applies under the stated complexity cutoff of three within the $S_3$-fixed sector. Higher-generation leptons and neutrino mass mixing remain outside this first-layer charge spectrum certificate.

```lean
module

public import QBDMathlib.Ch07.L7_3_7_FixedChargeUniqueness

@[expose] public section

open QBD.Ch07

namespace QBDMathlib.Ch07

def complexity (w : WritheVector) : Int := ∑ i, |w i|

theorem complexity_uniform (k : Int) : complexity (uniform k) = 3 * |k| := by
  simp [complexity, uniform]

theorem selected_charges (w : WritheVector) (fixed : PermutationFixed w)
    (cutoff : complexity w ≤ 3) : charge w = -1 ∨ charge w = 0 ∨ charge w = 1 := by
  obtain ⟨k, rfl⟩ := (fixed_configurations w).mp fixed
  rw [complexity_uniform] at cutoff
  have bound : |k| ≤ 1 := by omega
  have h := abs_le.mp bound
  have casesK : k = -1 ∨ k = 0 ∨ k = 1 := by omega
  rcases casesK with rfl | rfl | rfl <;> norm_num [charge_uniform]

theorem low_complexity_fixed_classification (w : WritheVector) :
    (PermutationFixed w ∧ complexity w ≤ 3) ↔
      w = uniform (-1) ∨ w = uniform 0 ∨ w = uniform 1 := by
  constructor
  · rintro ⟨fixed, cutoff⟩
    have h := selected_charges w fixed cutoff
    rcases h with h | h | h
    · exact .inl ((fixed_charge w (-1)).mp ⟨fixed, by simpa using h⟩)
    · exact .inr (.inl ((fixed_charge w 0).mp ⟨fixed, by simpa using h⟩))
    · exact .inr (.inr ((fixed_charge w 1).mp ⟨fixed, by simpa using h⟩))
  · rintro (rfl | rfl | rfl) <;>
      exact ⟨fun _ => rfl, by norm_num [complexity_uniform]⟩

end QBDMathlib.Ch07

#print axioms QBDMathlib.Ch07.complexity_uniform
#print axioms QBDMathlib.Ch07.selected_charges
#print axioms QBDMathlib.Ch07.low_complexity_fixed_classification
```

**Verification Summary:**

The machine-checked proofs evaluate uniform triple complexity and classify all $S_3$-fixed writhe states of complexity at most three into exactly the charges $-1$, $0$, and $+1$. Higher-generation lepton masses and mixing remain outside this finite classification module. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the lepton-spectrum claims of **Low-Complexity Lepton Spectrum** <Ref id="7.3.8" label="§7.3.8" />.

### 7.3.8.3 Commentary: Symmetry and Complexity Selection {#7.3.8.3}

:::info[**Interpretation of Symmetry and Complexity Selection in the Encoded Framework**]
:::

Permutation symmetry permits constant labels at every integer writhe, so it does not by itself restrict charge to the first-generation list. The complexity cutoff is a second restriction on the configuration set. Once it is stated, the selected list follows by integer arithmetic and each selected fixed charge has a unique constant label. The argument therefore separates the origin of integer quantization from the selection of a particular low-complexity sector.

Higher constant labels remain mathematically allowed and carry larger integer charges in this label description. Their physical suppression, interpretation or exclusion requires the framework’s stability and particle-selection arguments. The present result records only the explicit restricted sector and avoids turning a Boltzmann suppression factor into an exact algebraic prohibition. It also does not identify an asymmetric computational excitation with an additional fixed-sector ground state, because the computational encoding and its complexity-sharing energy comparison use a different set of physical conditions.

---

### 7.3.9 Lemma: Quark Charge Solutions {#7.3.9}

:::info[**Fractional charge assignments via fixed writhe and unit caps**]
:::

Let the down and up sectors be selected at total writhes $W=-1$ and $W=2$, respectively, with integer coordinates satisfying $|w_i|\le1$ and complexity $C=\sum_i|w_i|$ (**Charge Operator** <Ref id="7.3.1" label="§7.3.1" />). Then the unique minimum-complexity permutation orbits in the selected sectors are represented by $(-1,0,0)$ and $(1,1,0)$ and carry charges $-1/3$ and $2/3$.

### 7.3.9.1 Proof: Quark Charge Solutions {#7.3.9.1}

:::tip[**Derivation of selected quark charges via signed count enumeration**]
:::

**I. Count variables and complexity bound**

In the capped sectors of **Quark Charge Solutions** <Ref id="7.3.9" label="§7.3.9" />, let $p$, $n$, and $z$ count the coordinates equal to $1$, $-1$, and $0$. Then

$$
p+n+z=3,\qquad W=p-n,\qquad C=p+n\ge|p-n|=|W|.
$$

In the full integer lattice the same lower bound follows from the triangle inequality,

$$
\left|\sum_i w_i\right|\le\sum_i|w_i|.
$$

**II. Selected down orbit**

For $W=-1$, $n=p+1$. Hence

$$
(p,n,z)=(p,p+1,2-2p),\qquad C=2p+1.
$$

Nonnegativity gives $p=0$ or $p=1$. The two count triples are $(0,1,2)$ with $C=1$ and $(1,2,0)$ with $C=3$. The minimum has exactly one negative unit and two zeros. Its orbit and charge are

$$
\begin{aligned}
\mathcal O_d&=\{(-1,0,0),(0,-1,0),(0,0,-1)\},\\
Q_d&=\tfrac13(-1+0+0)=-\tfrac13 .
\end{aligned}
$$

Negating a label gives $C(-\boldsymbol w)=C(\boldsymbol w)$ and $Q(-\boldsymbol w)=-Q(\boldsymbol w)$, so the conjugate orbit represented by $(1,0,0)$ has charge $1/3$.

**III. Selected up orbit**

For $W=2$, $p=n+2$. Therefore

$$
(p,n,z)=(n+2,n,1-2n),\qquad C=2n+2 .
$$

The inequality $1-2n\ge0$ forces $n=0$, so the capped sector has exactly two positive units and one zero. Its orbit and charge are

$$
\begin{aligned}
\mathcal O_u&=\{(1,1,0),(1,0,1),(0,1,1)\},\\
Q_u&=\tfrac13(1+1+0)=\tfrac23 .
\end{aligned}
$$

The uncapped complexity comparison distinguishes the role of the cap:

$$
W(2,0,0)=W(1,1,0)=2,\qquad C(2,0,0)=C(1,1,0)=2.
$$

By contrast the mixed-sign pattern $(1,-1,0)$ has $C=2$ and $W=0$, so it lies in a different charge sector.

For an uncapped cost comparison under the additional one-quantum sharing premise, the split pattern costs two isolated units less one shared unit. If the concentrated pattern has cost two and shares no support, then

$$
C_{\mathrm{eff}}(1,1,0)=2-1=1<2-0=2=C_{\mathrm{eff}}(2,0,0).
$$

This comparison uses **Integer Geometric Efficiency** <Ref id="7.4.5" label="§7.4.5" /> only for the admitted shared support.

**IV. Charge and orbit size**

Both selected patterns have two equal coordinates and a third distinct coordinate. Their stabilizers in $S_3$ therefore have order two. With the **Charge Operator** <Ref id="7.3.1" label="§7.3.1" /> constant on permutations, this gives

$$
|\mathcal O_d|=|\mathcal O_u|=\frac{3!}{2!}=3,
\qquad \boxed{(Q_d,Q_u)=\left(-\tfrac13,\tfrac23\right).}
$$

Q.E.D.

### 7.3.9.2 Type-Theoretic Validation via Lean 4 and Mathlib {#7.3.9.2}

:::note[**Lean 4 Encoding of Quark Charge Solutions via Global Writhe Minimization and S3 Orbits**]
:::

Type-theoretic certification of the fractional quark charge orbits, global linear and quadratic energy minima, and exact orbit cardinalities established in **Quark Charge Solutions** <Ref id="7.3.9" label="§7.3.9" /> proceeds via the following verification strategy:

1.  **Model:** Unbounded integer three-ribbon writhe vectors, $\ell_1$ linear complexity, $\ell_2$ quadratic torsional energy, $S_3$ permutation orbits, doublet shifts, and charge conjugation represent fractional quark color triplets.
2.  **Certified Claims:** The module certifies capped and global unbounded minima at total writhe $\pm 1$ (attained exclusively on single-unit orbits of charge $\pm 1/3$ and cardinality three) and at total writhe $\pm 2$ (quadratic minimum attained exclusively on two-unit orbits of charge $\pm 2/3$ and cardinality three), together with doublet shift and conjugation invariance of quadratic energy and orbit size in **Quark Charge Solutions** <Ref id="7.3.9.1" label="§7.3.9.1" />.
3.  **Scope Boundary:** Global minimization ranges over all integer writhe triples without artificial coordinate caps. Identifying the three-element $S_3$ orbits with physical $SU(3)$ quark colors remains a model correspondence outside this combinatorial classification.

```lean
module

public import QBDMathlib.Ch07.L7_3_8_LowComplexityLeptonSpectrum
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Data.Fintype.Perm
public import Mathlib.Tactic.FinCases

@[expose] public section

open QBD.Ch07

namespace QBDMathlib.Ch07

def triplet (a b c : Int) : WritheVector := ![a, b, c]

def unitOrbit (sign : Int) : List WritheVector :=
  [triplet sign 0 0, triplet 0 sign 0, triplet 0 0 sign]

def mixedOrbit (sign : Int) : List WritheVector :=
  [triplet (-sign) sign sign, triplet sign (-sign) sign, triplet sign sign (-sign)]

def twoUnitOrbit (sign : Int) : List WritheVector :=
  [triplet 0 sign sign, triplet sign 0 sign, triplet sign sign 0]

def UnitCapped (w : WritheVector) : Prop := ∀ i, (w i).natAbs ≤ 1

private theorem vector_eq (u v : WritheVector) :
    u = v ↔ u 0 = v 0 ∧ u 1 = v 1 ∧ u 2 = v 2 := by
  constructor
  · rintro rfl
    exact ⟨rfl, rfl, rfl⟩
  · rintro ⟨h₀, h₁, h₂⟩
    funext i
    fin_cases i
    · exact h₀
    · exact h₁
    · exact h₂

private theorem unit_values (w : WritheVector) (cap : UnitCapped w) (i : Fin 3) :
    w i = -1 ∨ w i = 0 ∨ w i = 1 := by
  have h := cap i
  omega

/-- Total writhe of magnitude one has exactly the single-unit and mixed-sign orbits. -/
theorem capped_unit_writhe_orbits (w : WritheVector) {s : Int} (sign : s = 1 ∨ s = -1) :
    (UnitCapped w ∧ totalWrithe w = s) ↔ w ∈ unitOrbit s ∨ w ∈ mixedOrbit s := by
  constructor
  · rintro ⟨cap, total⟩
    rcases sign with rfl | rfl <;>
      rcases unit_values w cap 0 with h₀ | h₀ | h₀ <;>
      rcases unit_values w cap 1 with h₁ | h₁ | h₁ <;>
      rcases unit_values w cap 2 with h₂ | h₂ | h₂ <;>
      simp [totalWrithe, h₀, h₁, h₂] at total <;>
      simp [unitOrbit, mixedOrbit, vector_eq, triplet, h₀, h₁, h₂]
  · intro member
    simp only [unitOrbit, mixedOrbit, List.mem_cons, List.not_mem_nil, or_false] at member
    rcases sign with rfl | rfl <;>
      rcases member with (rfl | rfl | rfl) | (rfl | rfl | rfl) <;>
      refine ⟨?_, rfl⟩ <;> intro i <;> fin_cases i <;> decide

/-- Total writhe of magnitude two has exactly the two-unit orbit. -/
theorem capped_two_writhe_orbit (w : WritheVector) {s : Int} (sign : s = 1 ∨ s = -1) :
    (UnitCapped w ∧ totalWrithe w = 2 * s) ↔ w ∈ twoUnitOrbit s := by
  constructor
  · rintro ⟨cap, total⟩
    rcases sign with rfl | rfl <;>
      rcases unit_values w cap 0 with h₀ | h₀ | h₀ <;>
      rcases unit_values w cap 1 with h₁ | h₁ | h₁ <;>
      rcases unit_values w cap 2 with h₂ | h₂ | h₂ <;>
      simp [totalWrithe, h₀, h₁, h₂] at total <;>
      simp [twoUnitOrbit, vector_eq, triplet, h₀, h₁, h₂]
  · intro member
    simp only [twoUnitOrbit, List.mem_cons, List.not_mem_nil, or_false] at member
    rcases sign with rfl | rfl <;> rcases member with rfl | rfl | rfl <;>
      refine ⟨?_, rfl⟩ <;> intro i <;> fin_cases i <;> decide

theorem capped_unit_minimum (w : WritheVector) {s : Int} (sign : s = 1 ∨ s = -1)
    (cap : UnitCapped w) (total : totalWrithe w = s) :
    (w ∈ unitOrbit s ∧ writheComplexity w = 1) ∨
      (w ∈ mixedOrbit s ∧ writheComplexity w = 3) := by
  obtain one | many := (capped_unit_writhe_orbits w sign).mp ⟨cap, total⟩
  · refine .inl ⟨one, ?_⟩
    simp only [unitOrbit, List.mem_cons, List.not_mem_nil, or_false] at one
    rcases sign with rfl | rfl <;> rcases one with rfl | rfl | rfl <;> rfl
  · refine .inr ⟨many, ?_⟩
    simp only [mixedOrbit, List.mem_cons, List.not_mem_nil, or_false] at many
    rcases sign with rfl | rfl <;> rcases many with rfl | rfl | rfl <;> rfl

theorem fractional_quark_charges :
    charge (triplet (-1) 0 0) = -1 / 3 ∧ charge (triplet 1 1 0) = 2 / 3 ∧
    charge (triplet 1 0 0) = 1 / 3 ∧ charge (triplet (-1) (-1) 0) = -2 / 3 := by
  norm_num [charge, totalWrithe, triplet]

theorem two_unit_complexity (w : WritheVector) {s : Int} (sign : s = 1 ∨ s = -1)
    (member : w ∈ twoUnitOrbit s) : writheComplexity w = 2 := by
  simp only [twoUnitOrbit, List.mem_cons, List.not_mem_nil, or_false] at member
  rcases sign with rfl | rfl <;> rcases member with rfl | rfl | rfl <;> rfl

/-- Quadratic torsional energy in units of the per-ribbon twist cost. -/
def quadEnergy (w : WritheVector) : Nat := ∑ i : Fin 3, (w i).natAbs ^ 2

private theorem abs_total_le_complexity (w : WritheVector) :
    (totalWrithe w).natAbs ≤ writheComplexity w := by
  unfold totalWrithe writheComplexity
  have h₁ := Int.natAbs_add_le (w 0) (w 1)
  have h₂ := Int.natAbs_add_le (w 0 + w 1) (w 2)
  omega

private theorem nat_le_square (n : Nat) : n ≤ n ^ 2 := by
  cases n with
  | zero => exact le_rfl
  | succ n =>
    simpa only [pow_two, Nat.mul_one] using
      Nat.mul_le_mul_left (n + 1) (Nat.succ_le_succ (Nat.zero_le n))

private theorem complexity_le_quadEnergy (w : WritheVector) :
    writheComplexity w ≤ quadEnergy w := by
  unfold writheComplexity quadEnergy
  rw [Fin.sum_univ_three]
  have h₀ := nat_le_square (w 0).natAbs
  have h₁ := nat_le_square (w 1).natAbs
  have h₂ := nat_le_square (w 2).natAbs
  omega

private theorem cap_of_linear_cost_one {w : WritheVector} (cost : writheComplexity w = 1) :
    UnitCapped w := by
  intro i
  have term : (w i).natAbs ≤ ∑ j : Fin 3, (w j).natAbs :=
    Finset.single_le_sum (f := fun j : Fin 3 => (w j).natAbs)
      (fun _ _ => Nat.zero_le _) (Finset.mem_univ i)
  rw [Fin.sum_univ_three] at term
  exact term.trans (by simpa only [writheComplexity] using cost.le)

private theorem cap_of_quad_cost_le_two {w : WritheVector} (cost : quadEnergy w ≤ 2) :
    UnitCapped w := by
  intro i
  have term : (w i).natAbs ^ 2 ≤ quadEnergy w :=
    Finset.single_le_sum (f := fun j : Fin 3 => (w j).natAbs ^ 2)
      (fun _ _ => Nat.zero_le _) (Finset.mem_univ i)
  by_contra tooLarge
  have square := Nat.pow_le_pow_left (show 2 ≤ (w i).natAbs by omega) 2
  omega

private theorem quad_eq_linear_of_capped (w : WritheVector) (cap : UnitCapped w) :
    quadEnergy w = writheComplexity w := by
  have square (i : Fin 3) : (w i).natAbs ^ 2 = (w i).natAbs := by
    have bound := cap i
    have h : (w i).natAbs = 0 ∨ (w i).natAbs = 1 := by omega
    rcases h with h | h <;> rw [h] <;> decide
  simp only [quadEnergy, Fin.sum_univ_three, square, writheComplexity]

theorem global_unit_writhe_min_complexity (w : WritheVector) {s : Int}
    (sign : s = 1 ∨ s = -1) (total : totalWrithe w = s) :
    1 ≤ writheComplexity w ∧ (writheComplexity w = 1 ↔ w ∈ unitOrbit s) := by
  have lower := abs_total_le_complexity w
  rw [total, show s.natAbs = 1 by rcases sign with rfl | rfl <;> rfl] at lower
  refine ⟨lower, ?_, ?_⟩
  · intro cost
    obtain ⟨one, _⟩ | ⟨_, mixedCost⟩ :=
      capped_unit_minimum w sign (cap_of_linear_cost_one cost) total
    · exact one
    · omega
  · intro member
    simp only [unitOrbit, List.mem_cons, List.not_mem_nil, or_false] at member
    rcases sign with rfl | rfl <;> rcases member with rfl | rfl | rfl <;> rfl

theorem global_unit_writhe_min_quad (w : WritheVector) {s : Int}
    (sign : s = 1 ∨ s = -1) (total : totalWrithe w = s) :
    1 ≤ quadEnergy w ∧ (quadEnergy w = 1 ↔ w ∈ unitOrbit s) := by
  have lin := global_unit_writhe_min_complexity w sign total
  have lower := le_trans lin.1 (complexity_le_quadEnergy w)
  refine ⟨lower, ?_, ?_⟩
  · intro cost
    have cap := cap_of_quad_cost_le_two (w := w) (by omega)
    exact lin.2.mp ((quad_eq_linear_of_capped w cap).symm.trans cost)
  · intro member
    have cost := lin.2.mpr member
    exact (quad_eq_linear_of_capped w (cap_of_linear_cost_one cost)).trans cost

theorem global_two_writhe_min_quad (w : WritheVector) {s : Int}
    (sign : s = 1 ∨ s = -1) (total : totalWrithe w = 2 * s) :
    2 ≤ quadEnergy w ∧ (quadEnergy w = 2 ↔ w ∈ twoUnitOrbit s) := by
  have lower := abs_total_le_complexity w
  rw [total, show (2 * s).natAbs = 2 by rcases sign with rfl | rfl <;> rfl] at lower
  refine ⟨le_trans lower (complexity_le_quadEnergy w), ?_, ?_⟩
  · intro cost
    exact (capped_two_writhe_orbit w sign).mp
      ⟨cap_of_quad_cost_le_two (w := w) (by omega), total⟩
  · intro member
    have cap := ((capped_two_writhe_orbit w sign).mpr member).1
    exact (quad_eq_linear_of_capped w cap).trans (two_unit_complexity w sign member)

theorem double_coordinate_costs {s : Int} (sign : s = 1 ∨ s = -1) :
    writheComplexity (triplet (2 * s) 0 0) = 2 ∧ quadEnergy (triplet (2 * s) 0 0) = 4 := by
  rcases sign with rfl | rfl <;> norm_num [writheComplexity, quadEnergy, Fin.sum_univ_three, triplet]

/-- The finite set of relabelings by all permutations of the three ribbons. -/
noncomputable def s3Orbit (w : WritheVector) : Finset WritheVector := by
  classical
  exact Finset.univ.image (fun σ : Equiv.Perm (Fin 3) => permute σ w)

private theorem mem_s3Orbit {w v : WritheVector} :
    v ∈ s3Orbit w ↔ ∃ σ : Equiv.Perm (Fin 3), permute σ w = v := by
  classical
  simp [s3Orbit]

theorem singlet_orbit_card (k : Int) : (s3Orbit (uniform k)).card = 1 := by
  classical
  have same : s3Orbit (uniform k) = {uniform k} := by
    ext v
    rw [mem_s3Orbit, Finset.mem_singleton]
    exact ⟨fun ⟨_, h⟩ => h.symm, fun h => ⟨Equiv.refl _, h.symm⟩⟩
  rw [same, Finset.card_singleton]

private def markedRibbon (marked common : Int) (i : Fin 3) : WritheVector :=
  fun j => if j = i then marked else common

private theorem permute_markedRibbon (σ : Equiv.Perm (Fin 3)) (marked common : Int) (i : Fin 3) :
    permute σ (markedRibbon marked common i) = markedRibbon marked common (σ i) := by
  funext j
  simp [permute, markedRibbon, Equiv.symm_apply_eq]

private theorem marked_ribbon_orbit_card {marked common : Int} (different : marked ≠ common)
    (i : Fin 3) : (s3Orbit (markedRibbon marked common i)).card = 3 := by
  classical
  have same : s3Orbit (markedRibbon marked common i) =
      Finset.univ.image (markedRibbon marked common) := by
    ext w
    simp only [mem_s3Orbit, Finset.mem_image, Finset.mem_univ, true_and]
    constructor
    · rintro ⟨σ, rfl⟩
      exact ⟨σ i, (permute_markedRibbon σ marked common i).symm⟩
    · rintro ⟨j, rfl⟩
      refine ⟨Equiv.swap i j, ?_⟩
      rw [permute_markedRibbon, Equiv.swap_apply_left]
  have injective : Function.Injective (markedRibbon marked common) := by
    intro a b h
    by_contra unequal
    have value := congrFun h a
    exact different (by simpa [markedRibbon, unequal] using value)
  rw [same, Finset.card_image_of_injective _ injective]
  simp

theorem unit_orbit_card {s : Int} (hs : s = 1 ∨ s = -1) (w : WritheVector)
    (hw : w ∈ unitOrbit s) : (s3Orbit w).card = 3 := by
  have different : s ≠ 0 := by omega
  obtain ⟨i, rfl⟩ : ∃ i, w = markedRibbon s 0 i := by
    simp only [unitOrbit, List.mem_cons, List.not_mem_nil, or_false] at hw
    rcases hw with rfl | rfl | rfl
    · exact ⟨0, (vector_eq _ _).2 (by simp [markedRibbon, triplet])⟩
    · exact ⟨1, (vector_eq _ _).2 (by simp [markedRibbon, triplet])⟩
    · exact ⟨2, (vector_eq _ _).2 (by simp [markedRibbon, triplet])⟩
  exact marked_ribbon_orbit_card different i

theorem two_unit_orbit_card {s : Int} (hs : s = 1 ∨ s = -1) (w : WritheVector)
    (hw : w ∈ twoUnitOrbit s) : (s3Orbit w).card = 3 := by
  have different : 0 ≠ s := by omega
  obtain ⟨i, rfl⟩ : ∃ i, w = markedRibbon 0 s i := by
    simp only [twoUnitOrbit, List.mem_cons, List.not_mem_nil, or_false] at hw
    rcases hw with rfl | rfl | rfl
    · exact ⟨0, (vector_eq _ _).2 (by simp [markedRibbon, triplet])⟩
    · exact ⟨1, (vector_eq _ _).2 (by simp [markedRibbon, triplet])⟩
    · exact ⟨2, (vector_eq _ _).2 (by simp [markedRibbon, triplet])⟩
  exact marked_ribbon_orbit_card different i

def shiftPlusOne (w : WritheVector) : WritheVector := fun i => w i + 1

theorem shiftPlusOne_lepton_doublet : shiftPlusOne (uniform (-1)) = uniform 0 := rfl

theorem shiftPlusOne_quark_doublet (w : WritheVector) :
    w ∈ unitOrbit (-1) ↔ shiftPlusOne w ∈ twoUnitOrbit 1 := by
  simp only [unitOrbit, twoUnitOrbit, List.mem_cons, List.not_mem_nil, or_false, vector_eq]
  simp [shiftPlusOne, triplet]
  omega

def conjugate (w : WritheVector) : WritheVector := fun i => -w i

theorem quadEnergy_conjugate (w : WritheVector) :
    quadEnergy (conjugate w) = quadEnergy w := by
  simp [quadEnergy, conjugate]

theorem s3Orbit_card_conjugate (w : WritheVector) :
    (s3Orbit (conjugate w)).card = (s3Orbit w).card := by
  let embed : WritheVector ↪ WritheVector :=
    ⟨conjugate, fun a b h => funext fun i => neg_injective (congrFun h i)⟩
  have same : s3Orbit (conjugate w) = (s3Orbit w).map embed := by
    ext v
    simp only [mem_s3Orbit, Finset.mem_map]
    constructor
    · rintro ⟨σ, rfl⟩
      exact ⟨permute σ w, ⟨σ, rfl⟩, rfl⟩
    · rintro ⟨_, ⟨σ, rfl⟩, rfl⟩
      exact ⟨σ, rfl⟩
  rw [same, Finset.card_map]

end QBDMathlib.Ch07

#print axioms QBDMathlib.Ch07.global_unit_writhe_min_complexity
#print axioms QBDMathlib.Ch07.global_unit_writhe_min_quad
#print axioms QBDMathlib.Ch07.global_two_writhe_min_quad
#print axioms QBDMathlib.Ch07.unit_orbit_card
#print axioms QBDMathlib.Ch07.two_unit_orbit_card
```

**Verification Summary:**

The machine-checked proofs classify both capped and unbounded global linear and quadratic minima at total writhe $\pm 1$ and $\pm 2$, confirming exact fractional charges $\pm 1/3$ and $\pm 2/3$, orbit cardinality three, and conjugation invariance. Identifying discrete permutation orbits with continuous color gauge triplets remains outside this combinatorial module. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the quark-sector claims of **Quark Charge Solutions** <Ref id="7.3.9" label="§7.3.9" />.

### 7.3.9.3 Diagram: Fermion Writhe Topology {#7.3.9.3}

:::note[**Visual Taxonomy of Writhe Configurations via First-Generation Fermions**]
:::

```text
TOPOLOGICAL ANATOMY OF FIRST-GENERATION FERMIONS
------------------------------------------------
Legend: | = Straight (w=0), X = Half-Twist (w=±1)
        Q = Total Charge (k * Σw, k=1/3)

1. NEUTRINO (ν_e) - The Trivial Singlet
   R1:  |      R2:  |      R3:  |
        |           |           |
        |           |           |
   Writhe: (0, 0, 0) -> Total w=0 -> Q=0

2. ELECTRON (e⁻) - The Minimal Singlet
   R1:  \ /    R2:  \ /    R3:  \ /
         X           X           X
        / \         / \         / \
   Writhe: (-1, -1, -1) -> Total w=-3 -> Q=-1

3. DOWN QUARK (d) - The Minimal Non-Singlet
   R1:  \ /    R2:  |      R3:  |
         X          |           |
        / \         |           |
   Writhe: (-1, 0, 0) -> Total w=-1 -> Q=-1/3

4. UP QUARK (u) - The Parallel Non-Singlet
   R1:  / \    R2:  / \    R3:  |
         X           X          |
        \ /         \ /         |
   Writhe: (+1, +1, 0) -> Total w=+2 -> Q=+2/3
   Note: Parallel twists (++, low friction) = Attractive = Stable.
```

### 7.3.9.4 Commentary: Fractional Charge Origin {#7.3.9.4}

:::info[**Fractional charge assignments via selected permutation orbits**]
:::

The two selections in **Quark Charge Solutions** <Ref id="7.3.9" label="§7.3.9" /> keep the total writhe fixed before minimizing complexity. The cap selects the distributed up pattern among tied minima of the unrestricted linear count. Within the mass model, a separate sharing mechanism can distinguish the distributed and concentrated configurations if the shared cycle is admitted (**Integer Geometric Efficiency** <Ref id="7.4.5" label="§7.4.5" />).

Permutation asymmetry alone allows other orbit sizes and charges. The three distinct coordinates of $(1,-1,0)$ give an orbit of six elements and an integer total charge of zero. The selected orbits have three elements and the stated fractional charges. Their identification with physical color triplets requires the separate representation on the ribbon states. The enumeration fixes the charges of the selected labels and leaves the microscopic sector and stability selection to that physical model.

---

### 7.3.10 Lemma: Charge Normalization {#7.3.10}

:::info[**Charge Normalization via the Electron Unit and Conjugate Pairing**]
:::

Let $Q = kW$ for integer total writhe $W$ (**Charge Operator** <Ref id="7.3.1" label="§7.3.1" />) and assign the permutation-fixed electron label $(-1,-1,-1)$ ($W = -3$) electric charge $Q(e_L) = -1$. Then $k = 1/3$; over the unpaired low-complexity writhe sectors alone (the trivial singlet $(0,0,0)$, the fixed electron label $(-1,-1,-1)$, and the three-element orbits $\mathcal{O}_u$ and $\mathcal{O}_d$ counted with their $S_3$ orbit sizes), the linear charge sum vanishes ($\sum_{\mathrm{left}} Q_f = 0$) whereas the cubic charge sum is $-2/9 \neq 0$, while adjoining the orientation-reversed conjugate labels $\boldsymbol{w} \mapsto -\boldsymbol{w}$ yields a charge-balanced 15-state set in which both $\sum_f Q_f = 0$ and $\sum_f Q_f^3 = 0$ vanish identically under any common rescaling $Q_f \mapsto cQ_f$.

### 7.3.10.1 Proof: Charge Normalization {#7.3.10.1}

:::tip[**Charge Normalization via the Electron Unit, Unpaired Cubic Sums, and Conjugate Pairing**]
:::

**I. Electron Unit and Orientation-Reversed Writhe Sectors**

The permutation-fixed singlet electron has integer writhe $W = (-1) + (-1) + (-1) = -3$ (**Permutation-Fixed Writhe** <Ref id="7.3.6" label="§7.3.6" />). Requiring $Q(e_L) = -1$ under $Q = kW$ uniquely fixes the proportionality constant:

$$
Q(e_L) = -1 = -3k, \qquad k = \frac{-1}{-3} = \frac{1}{3}.
$$

The trivial fixed singlet $\nu_L$ carries $(0,0,0)$ with $W = 0$ (**Low-Complexity Lepton Spectrum** <Ref id="7.3.8.1" label="§7.3.8.1" />), and the minimum-complexity three-element quark orbits $\mathcal{O}_u$ and $\mathcal{O}_d$ carry $W = 2$ and $W = -1$ (**Quark Charge Solutions** <Ref id="7.3.9" label="§7.3.9" />). Orientation reversal $\boldsymbol{w} \mapsto -\boldsymbol{w}$ preserves complexity $C(-\boldsymbol{w}) = C(\boldsymbol{w})$ and negates total writhe and charge, $Q(-\boldsymbol{w}) = -Q(\boldsymbol{w})$ (**Quark Charge Solutions** <Ref id="7.3.9.1" label="§7.3.9.1" />), generating the conjugate orbits $\mathcal{O}_u^c = -\mathcal{O}_u$ ($W = -2$) and $\mathcal{O}_d^c = -\mathcal{O}_d$ ($W = 1$), together with the conjugate fixed label $e_L^c$ represented by $(1,1,1)$ ($W = 3$). Counting each permutation orbit by its $S_3$ size ($|\mathcal{O}| = 1$ for fixed singlets and $|\mathcal{O}| = 3$ for the asymmetric quark orbits) yields $1 + 1 + 3 + 3 + 3 + 3 + 1 = 15$ states:

$$
\begin{array}{c|r r r r r r r}
 &\nu_L&e_L&u_L&d_L&u_L^c&d_L^c&e_L^c\\\hline
\text{orbit size}&1&1&3&3&3&3&1\\
W&0&-3&2&-1&-2&1&3\\
Q&0&-1&2/3&-1/3&-2/3&1/3&1
\end{array}
$$

**II. Unpaired Sums Versus Conjugate Cancellation**

Restricting to the eight unpaired left-sector labels ($\nu_L, e_L, u_L, d_L$, orbit sizes $1, 1, 3, 3$), the linear electric-charge sum vanishes, whereas the cubic electric-charge sum fails to cancel:

$$
\begin{aligned}
\sum_{\mathrm{left}} Q_f &= 0 - 1 + 3(2/3) + 3(-1/3) = -1 + 2 - 1 = 0, \\
\sum_{\mathrm{left}} Q_f^3 &= 0 - 1 + 3(8/27) + 3(-1/27) = -1 + \frac{24 - 3}{27} = -1 + \frac{7}{9} = -\frac{2}{9} \neq 0.
\end{aligned}
$$

Adjoining the orientation-reversed conjugate labels ($u_L^c, d_L^c, e_L^c$, orbit sizes $3, 3, 1$) restores exact linear and cubic cancellation across all fifteen states by oddness of $Q$ and $Q^3$:

$$
\begin{aligned}
\sum_f Q_f &= 0 - 1 + 3(2/3) + 3(-1/3) + 3(-2/3) + 3(1/3) + 1 \\
&= (-1 + 1) + (2 - 2) + (-1 + 1) = 0, \\
\sum_f Q_f^3 &= 0 - 1 + 3(8/27) + 3(-1/27) + 3(-8/27) + 3(1/27) + 1 \\
&= (-1 + 1) + \frac{24 - 24 - 3 + 3}{27} = 0.
\end{aligned}
$$

**III. Effect of a Common Rescaling**

For any common rescaling $Q_f' = cQ_f$ (equivalently changing $k \mapsto ck$), the homogeneous degree-1 and degree-3 sums transform covariantly:

$$
\sum_f Q_f' = c \sum_f Q_f = c \cdot 0 = 0, \qquad
\sum_f (Q_f')^3 = c^3 \sum_f Q_f^3 = c^3 \cdot 0 = 0.
$$

Thus the vanishing of $\sum_f Q_f$ and $\sum_f Q_f^3$ is automatic for any conjugate-paired charge set and cannot determine $k$; fixing $k = 1/3$ rests exclusively on the unit assignment $Q(e_L) = -1$ ($c = 1$).

Q.E.D.

### 7.3.10.2 Type-Theoretic Validation via Lean 4 and Mathlib {#7.3.10.2}

:::note[**Lean 4 Encoding of Charge Normalization via One-Third Quantization and Generation Neutrality**]
:::

Type-theoretic certification of the electron charge normalization, one-third quantization, doublet shifts, and generation neutrality established in **Charge Normalization** <Ref id="7.3.10" label="§7.3.10" /> proceeds via the following verification strategy:

1.  **Model:** Rational charge functionals on integer writhe triples, uniform doublet-shift maps, sign-reversing conjugation maps, and orbit-weighted generation charge sums represent charge quantization and anomaly neutrality.
2.  **Certified Claims:** The module certifies normalization of the $(-1, -1, -1)$ electron state to charge $-1$, quantization of every writhe charge as an integer multiple of $1/3$, integrality if and only if total writhe is divisible by three, unit charge elevation under uniform doublet shifts, sign reversal under conjugation, and exact zero total charge across an orbit-weighted generation in **Charge Normalization** <Ref id="7.3.10.1" label="§7.3.10.1" />.
3.  **Scope Boundary:** Charge quantization follows from the three-ribbon integer writhe sum and electron normalization. Full chiral gauge anomaly cancellation in continuum quantum field theory remains outside this algebraic charge-sum certificate.

```lean
module

public import QBDMathlib.Ch07.L7_3_9_QuarkChargeSolutions

@[expose] public section

open QBD.Ch07

namespace QBDMathlib.Ch07

theorem electron_charge_normalization (scale : ℚ)
    (electron : scale * (totalWrithe (uniform (-1)) : ℚ) = -1) : scale = 1 / 3 := by
  norm_num [totalWrithe, uniform] at electron
  linarith

theorem charge_quantized (w : WritheVector) : ∃ n : Int, charge w = (n : ℚ) / 3 :=
  ⟨totalWrithe w, rfl⟩

theorem charge_integral_iff (w : WritheVector) :
    (∃ n : Int, charge w = (n : ℚ)) ↔ totalWrithe w % 3 = 0 := by
  constructor
  · rintro ⟨n, hn⟩
    have h : (totalWrithe w : ℚ) = 3 * (n : ℚ) := by
      dsimp only [charge] at hn
      linarith
    have equality : totalWrithe w = 3 * n := by exact_mod_cast h
    omega
  · intro divisible
    let n := totalWrithe w / 3
    have h : totalWrithe w = 3 * n := by dsimp [n]; omega
    refine ⟨n, ?_⟩
    rw [charge, h]
    push_cast
    ring

/-- The explicit unpaired selection has vanishing linear sum and a nonzero cubic sum. -/
theorem unpaired_charge_sums :
    let charges := (uniform 0 :: uniform (-1) :: (twoUnitOrbit 1 ++ unitOrbit (-1))).map charge
    charges.sum = 0 ∧ (charges.map (· ^ 3)).sum = -2 / 9 := by
  norm_num [charge, totalWrithe, unitOrbit, twoUnitOrbit, uniform, triplet]

theorem charge_shiftPlusOne (w : WritheVector) : charge (shiftPlusOne w) = charge w + 1 := by
  unfold charge totalWrithe shiftPlusOne
  push_cast
  ring

theorem charge_conjugate (w : WritheVector) : charge (conjugate w) = -charge w := by
  unfold charge totalWrithe conjugate
  push_cast
  ring

theorem generation_charge_neutrality :
    charge (uniform 0) + charge (uniform (-1)) + 3 * charge (triplet 1 1 0) +
      3 * charge (triplet (-1) 0 0) = 0 := by
  norm_num [charge_uniform, fractional_quark_charges.1, fractional_quark_charges.2.1]

/-- Pairing every label with its orientation reverse cancels the odd charge
moments, including after a common rescaling. -/
theorem conjugate_charge_sums (labels : List WritheVector) (scale : ℚ) :
    let charges := (labels ++ labels.map (fun w i => -w i)).map (fun w => scale * charge w)
    charges.sum = 0 ∧ (charges.map (· ^ 3)).sum = 0 := by
  have negCharge (w : WritheVector) : charge (fun i => -w i) = -charge w :=
    charge_conjugate w
  simp only [List.map_append, List.map_map, Function.comp_def, negCharge, List.sum_append]
  induction labels with
  | nil => simp
  | cons w tail ih =>
    simp only [List.map_cons, List.sum_cons]
    exact ⟨by linarith [ih.1], by linear_combination ih.2⟩

end QBDMathlib.Ch07

#print axioms QBDMathlib.Ch07.charge_integral_iff
#print axioms QBDMathlib.Ch07.charge_shiftPlusOne
#print axioms QBDMathlib.Ch07.charge_conjugate
#print axioms QBDMathlib.Ch07.generation_charge_neutrality
#print axioms QBDMathlib.Ch07.conjugate_charge_sums
```

**Verification Summary:**

The machine-checked proofs establish electron charge normalization, $1/3$-quantization, divisibility-by-three integrality, unit doublet shifts, conjugation sign reversal, and exact generation charge neutrality. Continuum chiral anomaly calculations remain outside this rational arithmetic module. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the normalization claims of **Charge Normalization** <Ref id="7.3.10" label="§7.3.10" />.

### 7.3.10.3 Commentary: Fractional Necessity {#7.3.10.3}

:::info[**Comparison with Standard Model Hypercharge Assignments**]
:::

In the intrinsic writhe accounting of **Charge Normalization** <Ref id="7.3.10" label="§7.3.10" />, the electron unit fixes $k = 1/3$ alone, while cubic electric-charge cancellation follows automatically once orientation-reversed conjugates ($\boldsymbol{w} \mapsto -\boldsymbol{w}$) pair up every charged sector. As an external comparison against the downstream electroweak and grand-unified gauge structure, identifying the three-element quark orbits with physical color triplets maps these fifteen states onto one Standard Model $\bar{\mathbf{5}} \oplus \mathbf{10}$ left-handed Weyl generation equipped with weak isospin $T_3$ and weak hypercharge $Y$ through $Q = T_3 + Y$.

Subtracting the two weak-isospin eigenvalues $T_3 = \pm 1/2$ from the quark and lepton doublet charges yields $Y = 1/6$ for $(u_L, d_L)$ and $Y = -1/2$ for $(\nu_L, e_L)$, whereas the weak-singlet conjugate states carry $Y = Q$. Unlike electromagnetic conjugate pairing, chiral weak-hypercharge cancellation $\sum_f Y_f = \sum_f Y_f^3 = 0$ is non-vectorlike because the left-handed doublets carry nonconjugate hypercharges and cancel against the weak singlets only across the complete 15-component multiplet; deriving the chiral $\mathrm{SU}(3) \times \mathrm{SU}(2) \times \mathrm{U}(1)$ quantum numbers and physical color multiplicity requires the separate gauge-representation bridge independently of integer-writhe charge arithmetic.

| Left-handed field | Multiplicity | $Y$ | Multiplicity times $Y^3$ |
| --- | ---: | ---: | ---: |
| $(u_L,d_L)$ | 6 | $1/6$ | $1/36$ |
| $(\nu_L,e_L)$ | 2 | $-1/2$ | $-1/4$ |
| $u_L^c$ | 3 | $-2/3$ | $-8/9$ |
| $d_L^c$ | 3 | $1/3$ | $1/9$ |
| $e_L^c$ | 1 | $1$ | $1$ |

$$
\begin{aligned}
\sum_f Y_f &= 1 - 1 - 2 + 1 + 1 = 0, \\
\sum_f Y_f^3 &= \tfrac{1}{36} - \tfrac{1}{4} - \tfrac{8}{9} + \tfrac{1}{9} + 1
= \tfrac{1 - 9 - 32 + 4 + 36}{36} = 0.
\end{aligned}
$$

---

### 7.3.11 Proof: Emergence of Electric Charge {#7.3.11}

:::tip[**Derivation of the selected charges via writhe conservation and normalization**]
:::

**I. Model premises and normalization**

Use the signed integer writhe basis of **Charge Operator** <Ref id="7.3.1" label="§7.3.1" /> with $W(\boldsymbol w)=w_1+w_2+w_3$ and $Q=kW$. Adopt the fixed-label lepton sector and the selected, unit-capped quark sectors. For the specified electron label,

$$
W(-1,-1,-1)=-3,\qquad
-1=Q(-1,-1,-1)=-3k
\quad\Longrightarrow\quad k=\tfrac13.
$$

This is the electron-unit matching of **Charge Normalization** <Ref id="7.3.10" label="§7.3.10" />.

**II. Conservation and the global phase**

Use the certified Type II and III rewrite family of **Conservation of Total Writhe** <Ref id="7.3.5" label="§7.3.5" />. A Type II insertion or deletion changes the signed sum by $\pm(s-s)=0$. A Type III move preserves the three participating pair signs, so its change is also zero. For a word of such moves,

$$
W_m-W_0=\sum_{j=1}^m(W_j-W_{j-1})=0,\qquad
Q_m-Q_0=(W_m-W_0)/3=0 .
$$

For a represented rewrite $R$, only matrix elements with $W(\boldsymbol w')=W(\boldsymbol w)$ survive. Thus for the global action $G(\alpha)=e^{i\alpha\widehat W}$,

$$
\langle\boldsymbol w'|G(\alpha)RG(\alpha)^\dagger|\boldsymbol w\rangle
=e^{i\alpha(W(\boldsymbol w')-W(\boldsymbol w))}R_{\boldsymbol w'\boldsymbol w}
=R_{\boldsymbol w'\boldsymbol w}.
$$

Here $G(\alpha+2\pi)=G(\alpha)$ because $W$ is integral. In charge units $G(\alpha)=e^{3i\alpha Q}$, as in the global phase construction of **Gauge Symmetry** <Ref id="7.3.4" label="§7.3.4" />.

**III. Fixed labels and selected permutation orbits**

The transpositions $(12)$ and $(23)$ fix $\boldsymbol w$ exactly when $w_1=w_2=w_3=r$ (**Permutation-Fixed Writhe** <Ref id="7.3.6" label="§7.3.6" />). Then

$$
Q(r,r,r)=r,\qquad
\{\boldsymbol w:\boldsymbol w\ \text{is permutation-fixed},\ Q(\boldsymbol w)=r\}
=\{(r,r,r)\}.
$$

This is the uniqueness in **Fixed-Charge Uniqueness** <Ref id="7.3.7" label="§7.3.7" />. In the selected sector, $C(r,r,r)=3|r|\le3$, hence $Q\in\{-1,0,1\}$ (**Low-Complexity Lepton Spectrum** <Ref id="7.3.8" label="§7.3.8" />).

For the selected labels of **Quark Charge Solutions** <Ref id="7.3.9" label="§7.3.9" />, let $\boldsymbol d_i=-\boldsymbol e_i$ and $\boldsymbol u_i=\boldsymbol 1-\boldsymbol e_i$, where $\boldsymbol e_i$ are coordinate unit vectors and $\boldsymbol 1=(1,1,1)$. Then

$$
P_\sigma\boldsymbol d_i=\boldsymbol d_{\sigma(i)},\qquad
P_\sigma\boldsymbol u_i=\boldsymbol u_{\sigma(i)},\qquad
Q(\boldsymbol d_i)=-\tfrac13,\qquad Q(\boldsymbol u_i)=\tfrac23 .
$$

Each orbit has three distinct labels. For each $f\in\{d,u\}$, identifying its orbit basis vector $|\boldsymbol f_i\rangle$ with the $i$th coordinate vector in $\mathbb C^3$ sends the label permutation to the coordinate permutation. The continuous color assignment uses a separate representation on this basis, with the appropriate conjugate action for antiparticles.

**IV. Generation sums**

For the stated left-handed generation, the writhe labels are $(0,-3,2,-1,-2,1,3)$ with multiplicities $(1,1,3,3,3,3,1)$, giving $15$ components. The linear and cubic sums are

$$
\begin{aligned}
\sum_f Q_f
&=k\bigl[0-3+3(2-1-2+1)+3\bigr]=0,\\
\sum_f Q_f^3
&=k^3\bigl[0-27+3(8-1-8+1)+27\bigr]=0 .
\end{aligned}
$$

Both brackets vanish for every common $k$. The electron condition fixes $k=1/3$, and these sums check the assigned generation at that normalization.

Q.E.D.

### 7.3.11.1 Example: Two Ways to Distribute Writhe Two {#7.3.11.1}

:::tip[**A Second Minimum-Cost Orbit when the Unit Cap Is Removed**]
:::

**I. The Capped Sector**

Take integer labels $\boldsymbol w=(w_1,w_2,w_3)$ with total writhe $W=2$, complexity $C=\sum_i|w_i|$ and charge $Q=W/3$. Under the cap $|w_i|\le1$, a negative coordinate leaves the total at most $-1+1+1=1$. Thus two entries equal one and the remaining entry vanishes (**Quark Charge Solutions** <Ref id="7.3.9" label="§7.3.9" />).

**II. Three Positions for the Zero**

The permutations of $(1,1,0)$ give the complete capped sector. The parity readout on ribbon $i$ is $(-1)^{w_i}$ (**Ribbon Parity Diagnostic** <Ref id="7.3.2" label="§7.3.2" />).

| Label | Parity readout | Complexity | Charge |
| --- | --- | --- | --- |
| $(1,1,0)$ | $(-1,-1,+1)$ | $2$ | $2/3$ |
| $(1,0,1)$ | $(-1,+1,-1)$ | $2$ | $2/3$ |
| $(0,1,1)$ | $(+1,-1,-1)$ | $2$ | $2/3$ |

Permuting the ribbons moves the positive parity entry while preserving the charge. Each row attains the lower bound $C\ge|W|=2$.

**III. Allowing a Double Twist**

Raise the cap to two without changing the total writhe. Concentrating both units on the first ribbon gives

$$
\boldsymbol w=(2,0,0),\qquad C=2,\qquad Q=\tfrac23,
\qquad (P_1,P_2,P_3)=(+1,+1,+1).
$$

Its three permutations form a second minimizing orbit. No permutation of the original labels creates an entry of magnitude two. The charge survives the relaxed cap, but uniqueness of the minimizing orbit fails. The new parity readout also coincides with that of $(0,0,0)$, whose charge is zero.

### 7.3.11.2 Type-Theoretic Validation via Lean 4 and Mathlib {#7.3.11.2}

:::note[**Lean 4 Encoding of Emergence of Electric Charge via Global Minima and Multiplet Synthesis**]
:::

Type-theoretic certification of the formal assembly unifying gauge invariance, writhe conservation, lepton and quark global minima, and orbit-weighted generation neutrality in **Emergence of Electric Charge** <Ref id="7.3.3" label="§7.3.3" /> proceeds via the following verification strategy:

1.  **Model:** The assembly module imports all certified Chapter 7 gauge, conservation, permutation-fixed, quark-minimization, and normalization modules to synthesize the complete first-generation charge multiplet.
2.  **Certified Claims:** The module certifies gauge-invariant conserved quantized charges, both capped and unbounded global quark-sector minima, exact orbit sizes ($1$ for leptons and $3$ for quarks), doublet shifts, conjugation symmetries, and exact orbit-weighted first-generation charge neutrality in **Emergence of Electric Charge** <Ref id="7.3.11" label="§7.3.11" />.
3.  **Scope Boundary:** The classification consumes the integer three-ribbon writhe encoding and electron normalization. Identifying these discrete charge multiplets with physical electromagnetic coupling constants remains an interpretive correspondence outside this formal assembly.

```lean
module

public import QBDMathlib.Ch07.L7_3_4_GaugeSymmetry
public import QBDMathlib.Ch07.L7_3_5_ConservationOfTotalWrithe
public import QBDMathlib.Ch07.L7_3_6_PermutationFixedWrithe
public import QBDMathlib.Ch07.L7_3_7_FixedChargeUniqueness
public import QBDMathlib.Ch07.L7_3_8_LowComplexityLeptonSpectrum
public import QBDMathlib.Ch07.L7_3_9_QuarkChargeSolutions
public import QBDMathlib.Ch07.L7_3_10_ChargeNormalization

@[expose] public section

open QBD.Ch07

namespace QBDMathlib.Ch07

/-- Integer and fractional eigencharges follow from the selected writhe labels.
A writhe-preserving evolution respects the same global phase grading. -/
theorem emergence_of_electric_charge (w : WritheVector) (angle : ℝ)
    (kernel : WritheVector → WritheVector → ℂ)
    (preserves : ∀ out input, totalWrithe out ≠ totalWrithe input → kernel out input = 0) :
    ((∃ n : Int, charge w = (n : ℚ)) ↔ totalWrithe w % 3 = 0) ∧
    (∀ k : Int, (PermutationFixed w ∧ charge w = k) ↔ w = uniform k) ∧
    (PermutationFixed w → complexity w ≤ 3 → charge w = -1 ∨ charge w = 0 ∨ charge w = 1) ∧
    charge (triplet (-1) 0 0) = -1 / 3 ∧ charge (triplet 1 1 0) = 2 / 3 ∧
    (∀ source target amount, charge (transferTwist w source target amount) = charge w) ∧
    (∀ out input, (writhePhase angle out : ℂ) * kernel out input *
      ((writhePhase angle input)⁻¹ : Circle) = kernel out input) :=
  ⟨charge_integral_iff w, fixed_charge w, selected_charges w, fractional_quark_charges.1,
    fractional_quark_charges.2.1, local_transfer_charge_conserved w, gauge_symmetry angle kernel preserves⟩

/-- In the capped sectors, minimizing the down-label cost selects the
single-unit orbit, while every up label belongs to the two-unit orbit. -/
theorem selected_quark_sectors (down up : WritheVector)
    (downCap : UnitCapped down) (upCap : UnitCapped up)
    (downWrithe : totalWrithe down = -1) (upWrithe : totalWrithe up = 2) :
    (writheComplexity down = 1 ↔ down ∈ unitOrbit (-1)) ∧
    up ∈ twoUnitOrbit 1 ∧ writheComplexity up = 2 ∧
    charge down = -1 / 3 ∧ charge up = 2 / 3 := by
  have upOrbit := (capped_two_writhe_orbit up (s := 1) (.inl rfl)).mp
    ⟨upCap, by simpa using upWrithe⟩
  refine ⟨?_, upOrbit, two_unit_complexity up (.inl rfl) upOrbit, ?_, ?_⟩
  · obtain ⟨one, cost⟩ | ⟨_, cost⟩ :=
      capped_unit_minimum down (.inr rfl) downCap downWrithe
    · exact ⟨fun _ => one, fun _ => cost⟩
    · constructor
      · omega
      · intro one
        have downMin : writheComplexity down = 1 := by
          simp only [unitOrbit, List.mem_cons, List.not_mem_nil, or_false] at one
          rcases one with rfl | rfl | rfl <;> rfl
        exact downMin
  · norm_num [charge, downWrithe]
  · norm_num [charge, upWrithe]

/-- The selected fractional sectors are characterized by global minima
on the full lattice of integer ribbon labels. -/
theorem unbounded_quark_sector_minima (w : WritheVector) {s : Int} (sign : s = 1 ∨ s = -1) :
    (totalWrithe w = s →
      (1 ≤ writheComplexity w ∧ (writheComplexity w = 1 ↔ w ∈ unitOrbit s)) ∧
      (1 ≤ quadEnergy w ∧ (quadEnergy w = 1 ↔ w ∈ unitOrbit s))) ∧
    (totalWrithe w = 2 * s → 2 ≤ quadEnergy w ∧ (quadEnergy w = 2 ↔ w ∈ twoUnitOrbit s)) ∧
    writheComplexity (triplet (2 * s) 0 0) = 2 ∧ quadEnergy (triplet (2 * s) 0 0) = 4 :=
  ⟨fun total => ⟨global_unit_writhe_min_complexity w sign total,
      global_unit_writhe_min_quad w sign total⟩,
    global_two_writhe_min_quad w sign, double_coordinate_costs sign⟩

/-- Orbit sizes, doublet shifts, and conjugation for the selected generation labels. -/
theorem first_generation_quantum_numbers :
    (∀ k : Int, (s3Orbit (uniform k)).card = 1) ∧
    (∀ s : Int, s = 1 ∨ s = -1 → ∀ w : WritheVector,
      (w ∈ unitOrbit s → (s3Orbit w).card = 3) ∧
      (w ∈ twoUnitOrbit s → (s3Orbit w).card = 3)) ∧
    shiftPlusOne (uniform (-1)) = uniform 0 ∧
    (∀ w : WritheVector, w ∈ unitOrbit (-1) ↔ shiftPlusOne w ∈ twoUnitOrbit 1) ∧
    (∀ w : WritheVector, charge (shiftPlusOne w) = charge w + 1 ∧
      charge (conjugate w) = -charge w ∧ quadEnergy (conjugate w) = quadEnergy w ∧
      (s3Orbit (conjugate w)).card = (s3Orbit w).card) :=
  ⟨singlet_orbit_card, fun _ sign w => ⟨unit_orbit_card sign w, two_unit_orbit_card sign w⟩,
    shiftPlusOne_lepton_doublet, shiftPlusOne_quark_doublet,
    fun w => ⟨charge_shiftPlusOne w, charge_conjugate w, quadEnergy_conjugate w, s3Orbit_card_conjugate w⟩⟩

/-- The generation charge sum weighted by the actual finite orbit sizes. -/
theorem generation_orbit_weighted_neutrality :
    ((s3Orbit (uniform 0)).card : ℚ) * charge (uniform 0) +
    ((s3Orbit (uniform (-1))).card : ℚ) * charge (uniform (-1)) +
    ((s3Orbit (triplet 1 1 0)).card : ℚ) * charge (triplet 1 1 0) +
    ((s3Orbit (triplet (-1) 0 0)).card : ℚ) * charge (triplet (-1) 0 0) = 0 := by
  rw [singlet_orbit_card, singlet_orbit_card,
    two_unit_orbit_card (.inl rfl) (triplet 1 1 0) (by simp [twoUnitOrbit]),
    unit_orbit_card (.inr rfl) (triplet (-1) 0 0) (by simp [unitOrbit])]
  simpa only [Nat.cast_one, Nat.cast_ofNat, one_mul] using generation_charge_neutrality

end QBDMathlib.Ch07

#print axioms QBDMathlib.Ch07.emergence_of_electric_charge
#print axioms QBDMathlib.Ch07.selected_quark_sectors
#print axioms QBDMathlib.Ch07.unbounded_quark_sector_minima
#print axioms QBDMathlib.Ch07.first_generation_quantum_numbers
#print axioms QBDMathlib.Ch07.generation_orbit_weighted_neutrality
```

**Verification Summary:**

The machine-checked proofs assemble gauge invariance, writhe conservation, unbounded global quark and lepton minima, exact orbit cardinalities, doublet and conjugation relations, and orbit-weighted generation neutrality. Physical electromagnetic coupling calibration remains outside this formal assembly. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying **Emergence of Electric Charge** <Ref id="7.3.11" label="§7.3.11" />.

### 7.3.11.3 Diagram: Charge, Symmetry, and Selection {#7.3.11.3}

:::note[**Structure of Charge, Symmetry, and Selection via Logical Dependencies**]
:::

```text
Integer writhe labels (w1,w2,w3)
              |
              +--> charge Q = (w1+w2+w3)/3
              |
              +--> parity diagnostics: even / odd only
              |
              +--> pointwise permutation fixed?
                     |
                     +--> yes: (k,k,k), Q=k
                     |       |
                     |       +--> cutoff C<=3: k=-1,0,1
                     |       +--> at Q=-1: unique (-1,-1,-1)
                     |
                     +--> no: asymmetric labels
                             |
                             +--> Chapter 10 excitation (-2,-1,0)
                                  Q=-1; not excluded by fixed-label theorem
```

---

### 7.3.Z Implications and Synthesis {#7.3.Z}

:::note[**Quantized Electric Charge**]
:::

The **Charge Operator** <Ref id="7.3.1" label="§7.3.1" /> assigns one third of the signed total writhe to each integer label. The electron anchor fixes that factor. The linear and cubic electric-charge sums of the specified generation are homogeneous in the charge unit, so their vanishing checks the assignments at any common normalization (**Charge Normalization** <Ref id="7.3.10" label="§7.3.10" />). In the selected sectors, the low-complexity fixed labels give $-1,0,1$ and the two quark orbits give $-1/3,2/3$ (**Emergence of Electric Charge** <Ref id="7.3.3" label="§7.3.3" />).

The three positions of the distinguished coordinate index the states in each selected quark orbit. A physical color triplet additionally requires a continuous color representation on those states. A permutation-fixed integer label also differs from an invariant superposition of graph states. Those distinctions matter when the label-level classification is applied to the quantum state space.

A rewrite that preserves total writhe commutes with the corresponding global phase action (**Conservation of Total Writhe** <Ref id="7.3.5" label="§7.3.5" />). Local gauge covariance uses vertex phases together with links transforming at their endpoints (**Gauge Symmetry** <Ref id="7.3.4" label="§7.3.4" />). A physical connection and a law for its propagation require a microscopic matching of those variables and dynamics. Global charge conservation is established for the specified rewrite family and provides a condition that such a matching must respect.

---

## 7.4 Topological Mass Functional {#7.4}

How does a purely relational web of causal links acquire the property of inertia that resists acceleration? Deriving the fermion mass hierarchy from the combinatorics of the causal graph (without relying on arbitrary coupling constants to the Higgs field) stands as a primary physical requirement. This task demands translating the abstract complexity of knots into a quantifiable energy cost that determines the rest mass of the particle.

The Higgs mechanism provides a consistent description of how mass arises through symmetry breaking, but offers no prediction for the specific values of the fermion masses, which remain free parameters that must be measured and inserted into the theory manually. Attempts to model quarks and leptons as composite structures of smaller preons typically succumb to the mass paradox, where the binding energy required to confine the constituents exceeds the mass of the composite particle itself. A geometric theory that ignores the energetic cost of maintaining topology cannot explain why the top quark is orders of magnitude heavier than the up quark, despite sharing similar quantum numbers. Treating mass as a scalar field interaction glosses over the internal structural differences that distinguish the generations, and fails to provide a first-principles derivation of the mass spectrum.

Mass is formulated as the informational inertia of the particle, defined by the total count of geometric quanta required to sustain the braid's crossing and torsional complexity against the vacuum. By distinguishing between the linear cost of crossings and the quadratic cost of writhe, a mass functional is derived that naturally generates the large gaps between fermion generations. This definition identifies mass as a measure of the graph resources consumed by the particle, and resolves the preon paradox by distributing the binding energy across the topology of the knot.

---

### 7.4.1 Definition: Mass as Informational Inertia {#7.4.1}

:::tip[**Characterization of Mass as Resistance to Topological Reconfiguration**]
:::

The **Inertial Mass** $m$ of a stable particle is defined as the measure of its **Informational Inertia**, quantified by the total count of Geometric Quanta $N_3$ required to sustain its topological structure within the causal graph. This quantity represents the resistance of the braid configuration to acceleration or deformation under the local rewrite rule $\mathcal{R}$, subject to the following scaling properties:
1.  **Resource Counting:** Mass is proportional to the aggregate number of 3-cycles embedded in the braid, $m \propto N_3$.
2.  **Extended Structure:** The mass arises from the spatially extended nature of the topological defect, preventing the divergence of energy density associated with point-like preon models.

**Lean 4 (`QBD.Ch07.Defs`):**
```lean
/-- §7.4.1. Geometric quanta counted once in the registered configuration. -/
def informationalInertia (quanta : List Cycle) : Nat := quanta.length
```

### 7.4.1.1 Commentary: Complexity Cost {#7.4.1.1}

:::info[**Origin of Inertia in a Discrete Relational Universe**]
:::

In Quantum Braid Dynamics, rest mass receives a topological definition. Classical physics treats mass as scalar "stuff," whereas QBD treats mass as informational "trouble", specifically, the computational cost and graph real estate the universe incurs to maintain a complex topological structure against vacuum decay.

A particle exists as a knot in the causal graph. To persist, this knot requires a specific allocation of edges and 3-cycles to define its shape. This allocation constitutes its "informational inertia." The more complex the knot (more crossings, more twists), the more geometric quanta ($N_3$) are required to sustain it against the vacuum's tendency to smooth it out.

The **Mass as Informational Inertia** <Ref id="7.4.1" label="§7.4.1" /> resolves the "Preon Paradox", the problem that composite particles should be enormously heavy due to binding energy. Here, no "binding energy" exists in the traditional sense. The mass *is* the structure. The Top quark is heavy not because it contains huge energy, but because its braid is incredibly twisted, requiring a vast number of 3-cycles to define its topology. Mass is simply a measure of how much "graph real estate" a particle occupies.

---

### 7.4.2 Theorem: Topological Mass Functional {#7.4.2}

:::info[**Proportionality via Inertial Mass to Total Topological Complexity**]
:::

Let the rest mass $m$ of a fermion braid be determined by the topological complexity functional $m = \kappa_m \left( \sum_{i=1}^3 N_3(R_i) - k_{\text{share}} \cdot |L_{ij}|_{\parallel} \right)$ anchored to the electron mass constant $\kappa_m \approx 0.170$ MeV. This functional is defined by the sum of isolated ribbon complexities $\sum N_3(R_i)$ representing crossing and torsion costs, reduced by the geometric efficiency term $k_{\text{share}} \cdot |L_{ij}|_{\parallel}$ representing shared quanta between parallel ribbons. Under this formulation, the discrete mass spectrum of the Standard Model fermions arises from the quantized integer topologies of their constituent ribbons (**Mass as Informational Inertia** <Ref id="7.4.1" label="§7.4.1" />).

### 7.4.2.1 Commentary: Argument Outline {#7.4.2.1}

:::tip[**Structure of the Topological Mass Functional Argument via Thermodynamic Equivalence, Crossing Scaling, and Sharing Efficiency**]
:::

The proof proceeds via Direct Construction, integrating crossing scaling and sharing efficiencies to construct the discrete mass spectrum.

```text
• 7.4.2 Theorem Topological Mass Functional  [by construction]
│
├── 7.4.3 Lemma: Thermodynamic Equivalence
│   ├── 7.4.3.1 Proof: Thermodynamic Equivalence
│   ├── 7.4.3.2 Validation: Lean 4 and Mathlib
│   └── 7.4.3.3 Commentary: Thermodynamic Isolation
│
├── 7.4.4 Lemma: Base Mass Linear Scaling
│   ├── 7.4.4.1 Proof: Base Mass Linear Scaling
│   ├── 7.4.4.2 Validation: Lean 4 Core
│   └── 7.4.4.3 Commentary: Complexity Additivity
│
├── 7.4.5 Lemma: Integer Geometric Efficiency
│   ├── 7.4.5.1 Proof: Integer Geometric Efficiency
│   ├── 7.4.5.2 Validation: Lean 4 Core
│   └── 7.4.5.3 Commentary: Isospin Symmetry
│
└── 7.4.6 Proof: Topological Mass Functional
    ├── 7.4.6.1 Example: Equal Pairwise Savings, Unequal Support Costs
    ├── 7.4.6.2 Calculation: Generational Mass Hierarchy Verification
    └── 7.4.6.3 Validation: Lean 4 and Mathlib
```

---

### 7.4.3 Lemma: Thermodynamic Equivalence {#7.4.3}

:::info[**Identity of Free Energy via Internal Energy for Protected States**]
:::

For any stable prime braid configuration, the Helmholtz Free Energy $F$ is strictly equal to its Internal Energy $U$ ($F[\beta] = U[\beta]$) due to the Zero Entropy Condition restricting the particle to a single valid logical microstate with Boltzmann entropy $S = 0$. Consequently, the inertial mass of the particle remains independent of the vacuum temperature $T$ and is determined solely by the structural energy of the graph (**Mass as Informational Inertia** <Ref id="7.4.1" label="§7.4.1" />).

### 7.4.3.1 Proof: Thermodynamic Equivalence {#7.4.3.1}

:::tip[**Verification of Zero Entropy via Unique Logical Microstates**]
:::

**I. Fixed Structural State and Zero-Entropy Input**

Fix a braid $\beta$ and its structural quantum count $N_3(\beta)$. The energy assigned to that fixed configuration is

$$
U(\beta)=\epsilon_{geo}N_3(\beta),\qquad
\epsilon_{geo}=\frac{\ln2}{4}E_P
$$

in the stated mass-energy model (**Mass as Informational Inertia** <Ref id="7.4.1" label="§7.4.1" />). The zero-entropy condition used here is the nondegenerate-state premise

$$
\Omega(\beta)=1
$$

(**Entropy Negligibility** <Ref id="6.3.6" label="§6.3.6" />).

**II. Entropy and Helmholtz Potential**

For this ensemble,

$$
\begin{aligned}
S(\beta)&=k_B\ln\Omega(\beta)=k_B\ln1=0,\\
T S(\beta)&=T\cdot0=0,\\
F(\beta;T)&=U(\beta)-T S(\beta)\\
&=\epsilon_{geo}N_3(\beta)-0
 =\epsilon_{geo}N_3(\beta)=U(\beta).
\end{aligned}
$$

An equivalent calculation from the single-state partition sum gives

$$
Z_\beta(T)=e^{-U(\beta)/(k_BT)},\qquad
-k_BT\ln Z_\beta(T)
=-k_BT\left(-\frac{U(\beta)}{k_BT}\right)=U(\beta)
\quad(T>0).
$$

**III. Temperature Dependence for the Fixed Configuration**

Holding $N_3(\beta)$ and the conversion scale $\epsilon_{geo}$ fixed,

$$
\begin{aligned}
F(\beta;T_2)-F(\beta;T_1)
&=\epsilon_{geo}N_3(\beta)-\epsilon_{geo}N_3(\beta)=0,\\
\left.\frac{\partial F}{\partial T}\right|_{\beta,\epsilon_{geo}}
&=0,\qquad
m(\beta)=\frac{F(\beta;T)}{c^2}
=\frac{\epsilon_{geo}N_3(\beta)}{c^2}.
\end{aligned}
$$

Therefore, under the zero-entropy input and fixed structural energy,

$$
\boxed{F(\beta;T)=U(\beta)=m(\beta)c^2.}
$$

Q.E.D.

### 7.4.3.2 Type-Theoretic Validation via Lean 4 and Mathlib {#7.4.3.2}

:::note[**Lean 4 Encoding of Thermodynamic Equivalence via One-State Collapse and Polynomial Asymptotics**]
:::

Type-theoretic certification of the single-microstate free-energy collapse, temperature independence, and asymptotic vanishing of thermal mass corrections established in **Thermodynamic Equivalence** <Ref id="7.4.3" label="§7.4.3" /> proceeds via the following verification strategy:

1.  **Model:** Real Helmholtz free-energy functionals, calibrated thermal mass maps, single-microstate degeneracies, and polynomially bounded multiplicity sequences at infinity represent entropic isolation of protected braids.
2.  **Certified Claims:** The module certifies exact equality of free energy and internal energy for a unique microstate, temperature independence of one-state thermal mass, and asymptotic convergence to zero of the relative thermal entropy correction under polynomial multiplicity growth for both real energies and integer quanta counts in **Thermodynamic Equivalence** <Ref id="7.4.3.1" label="§7.4.3.1" />.
3.  **Scope Boundary:** Asymptotic equivalence assumes polynomial multiplicity growth at fixed temperature and nonzero mass conversion. Exponentially degenerate thermal ensembles remain outside this protected-sector certificate.

```lean
module

public import QBDMathlib.Ch07.Defs
public import QBDMathlib.Ch06.L6_3_6_EntropyNegligibility

@[expose] public section

open QBDMathlib.Ch06 Filter
open scoped Topology

namespace QBDMathlib.Ch07

theorem one_state_thermodynamic_equivalence (boltzmann energy temperature : ℝ) :
    configurationalEntropy boltzmann 1 = 0 ∧
    helmholtz energy (configurationalEntropy boltzmann 1) temperature = energy :=
  entropy_negligibility boltzmann energy temperature

theorem thermal_mass_unique_microstate (conversion boltzmann temperature : ℝ) (count : Nat) :
    thermalMass conversion boltzmann temperature count 1 = massFromQuanta conversion count := by
  unfold thermalMass massFromQuanta
  rw [(one_state_thermodynamic_equivalence boltzmann count temperature).2]

theorem thermal_mass_temperature_independent
    (conversion boltzmann low high : ℝ) (count : Nat) :
    thermalMass conversion boltzmann low count 1 = thermalMass conversion boltzmann high count 1 := by
  rw [thermal_mass_unique_microstate, thermal_mass_unique_microstate]

/-- The thermal mass model evaluated at a real energy and multiplicity. -/
noncomputable def thermalMassAtEnergy
    (conversion boltzmann temperature energy multiplicity : ℝ) : ℝ :=
  conversion * helmholtz energy (boltzmann * Real.log multiplicity) temperature

/-- The relative correction to the calibrated mass vanishes under polynomial
growth of microstate multiplicity. -/
theorem asymptotic_thermodynamic_equivalence
    (k : Nat) {C a b kB T conversion : ℝ} (Cpos : 0 < C) (bpos : 0 < b)
    (kBnonneg : 0 ≤ kB) (Tnonneg : 0 ≤ T) (calibrated : conversion ≠ 0)
    (Ω : Nat → ℝ) (lower : ∀ w, 1 ≤ Ω w) (upper : ∀ w, Ω w ≤ C * ((w : ℝ) + 1) ^ k) :
    Tendsto (fun w : Nat =>
      (thermalMassAtEnergy conversion kB T (a + b * (w : ℝ) ^ 2) (Ω w) -
        conversion * (a + b * (w : ℝ) ^ 2)) / (conversion * (a + b * (w : ℝ) ^ 2)))
      atTop (𝓝 0) := by
  have correction := polynomial_multiplicity_entropy_negligible (a := a)
    k Cpos bpos kBnonneg Tnonneg Ω lower upper
  have relative (energy multiplicity : ℝ) :
      (thermalMassAtEnergy conversion kB T energy multiplicity - conversion * energy) /
        (conversion * energy) = -(T * (kB * Real.log multiplicity) / energy) := by
    unfold thermalMassAtEnergy helmholtz
    rw [← mul_sub, mul_div_mul_left _ _ calibrated]
    rw [show energy - T * (kB * Real.log multiplicity) - energy =
      -(T * (kB * Real.log multiplicity)) by ring, neg_div]
  simpa only [relative, neg_zero] using correction.neg

/-- Specialization to the original integral quanta and microstate counts. -/
theorem asymptotic_thermal_mass_equivalence
    (k a b : Nat) {C kB T conversion : ℝ} (Cpos : 0 < C) (bpos : 0 < b)
    (kBnonneg : 0 ≤ kB) (Tnonneg : 0 ≤ T) (calibrated : conversion ≠ 0)
    (Ω : Nat → Nat) (lower : ∀ w, 1 ≤ Ω w)
    (upper : ∀ w, (Ω w : ℝ) ≤ C * ((w : ℝ) + 1) ^ k) :
    Tendsto (fun w : Nat =>
      (thermalMass conversion kB T (a + b * w ^ 2) (Ω w) -
        conversion * ((a + b * w ^ 2 : Nat) : ℝ)) / (conversion * ((a + b * w ^ 2 : Nat) : ℝ)))
      atTop (𝓝 0) := by
  have bReal : (0 : ℝ) < b := by exact_mod_cast bpos
  have lowerReal (w : Nat) : (1 : ℝ) ≤ Ω w := by exact_mod_cast lower w
  simpa only [thermalMass, thermalMassAtEnergy, configurationalEntropy, Nat.cast_add, Nat.cast_mul,
    Nat.cast_pow] using asymptotic_thermodynamic_equivalence (a := (a : ℝ))
      k Cpos bReal kBnonneg Tnonneg calibrated (fun w => (Ω w : ℝ)) lowerReal upper

end QBDMathlib.Ch07

#print axioms QBDMathlib.Ch07.one_state_thermodynamic_equivalence
#print axioms QBDMathlib.Ch07.thermal_mass_unique_microstate
#print axioms QBDMathlib.Ch07.thermal_mass_temperature_independent
#print axioms QBDMathlib.Ch07.asymptotic_thermodynamic_equivalence
#print axioms QBDMathlib.Ch07.asymptotic_thermal_mass_equivalence
```

**Verification Summary:**

The machine-checked proofs establish exact one-state free-energy collapse, temperature independence of unique-microstate mass, and asymptotic vanishing of relative entropy corrections under polynomial multiplicity growth. Exponentially degenerate disordered regimes remain outside this thermodynamic module. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the equivalence claims of **Thermodynamic Equivalence** <Ref id="7.4.3" label="§7.4.3" />.

### 7.4.3.3 Commentary: Thermodynamic Isolation {#7.4.3.3}

:::info[**Decoupling of Particle Mass from Vacuum Thermal Fluctuations**]
:::

Fundamental particles maintain stable rest masses despite the thermodynamic nature of the vacuum. As demonstrated in **Thermodynamic Equivalence** <Ref id="7.4.3.1" label="§7.4.3.1" />, the entropy $S$ vanishes for a protected topological state. This implies the particle effectively exists at absolute zero temperature, even if the surrounding vacuum is "hot" with fluctuations. This result resonates with the findings of <Cite id="A.183" label="(Verlinde, 2011)" /> on entropic gravity, where the emergence of inertia and mass is linked to the information content on holographic screens. Here, the "screen" is the topological boundary of the braid itself, which locks in a fixed information content (zero entropy) for the particle state.

Because the particle constitutes a single, rigid logical state (a code word), it lacks internal microstates that thermal noise could excite without breaking the particle entirely. The free energy $F = U - TS$ reduces to $F = U$. The mass is purely determined by the internal structural energy (the number of 3-cycles). This isolation shields the properties of matter from the chaotic environment of the quantum foam. An electron possesses the same mass whether in a cryostat or the center of a star because its topology protects its internal "machinery" from thermal degradation.

The zero-entropy condition is an input to the thermodynamic identity. It must be distinguished from merely satisfying stabilizer checks: a protected codespace can contain several logical states, and a mixed ensemble of those states can carry entropy. The temperature comparison here keeps the graph configuration and its energy conversion scale fixed. Changes of configuration, temperature-dependent effective parameters or thermal occupation of excited states require a separate thermodynamic calculation.

---

### 7.4.4 Lemma: Base Mass Linear Scaling {#7.4.4}

:::info[**Linear Contribution via Complexity to Base Mass**]
:::

Every base component of the topological mass scales linearly with the number of geometric quanta $N_3$ because the total complexity is the arithmetic sum of the complexity of independent crossings ($N_3 \propto C[\beta]$). This linear scaling enforces the quantization of the mass spectrum into discrete integer multiples of the fundamental mass constant $\kappa_m$ (**Mass as Informational Inertia** <Ref id="7.4.1" label="§7.4.1" />).

### 7.4.4.1 Proof: Base Mass Linear Scaling {#7.4.4.1}

:::tip[**Linear Induction of Mass Scaling from Crossing Number**]
:::

**I. Additive Crossing Resources**

Let $M=C[\beta]\in\mathbb N$ count the minimal crossings in the additive model, and let $k_c\in\mathbb N$ be the fixed quantum count per independent crossing (**Linear Scaling of Crossings** <Ref id="6.3.4" label="§6.3.4" />). Let $N_{cross}(M)$ denote the crossing contribution, with

$$
N_{cross}(0)=0,\qquad
N_{cross}(M+1)-N_{cross}(M)=k_c.
$$

The base case gives $N_{cross}(0)=k_c\cdot0$. If $N_{cross}(M)=k_cM$, then

$$
N_{cross}(M+1)=N_{cross}(M)+k_c
=k_cM+k_c=k_c(M+1).
$$

Thus $N_{cross}(M)=k_cM$ for every nonnegative integer $M$. Equivalently, summing the increments gives

$$
N_{cross}(M)=N_{cross}(0)+\sum_{j=0}^{M-1}
  \bigl(N_{cross}(j+1)-N_{cross}(j)\bigr)
=\sum_{j=0}^{M-1}k_c=k_cM.
$$

**II. Conversion to the Base Mass**

The mass definition assigns $\kappa_m$ units of mass per geometric quantum (**Mass as Informational Inertia** <Ref id="7.4.1" label="§7.4.1" />). Applying it to the crossing contribution gives

$$
\begin{aligned}
m_{base}(M)&=\kappa_mN_{cross}(M)=\kappa_m k_cM,\\
m_{base}(M+1)-m_{base}(M)
&=\kappa_m k_c(M+1)-\kappa_m k_cM=\kappa_m k_c.
\end{aligned}
$$

For the minimal choice $k_c=1$,

$$
\{m_{base}(M):M\in\mathbb N\}
=\{0,\kappa_m,2\kappa_m,3\kappa_m,\ldots\}.
$$

**III. Additivity and Separate Contributions**

For two disjoint collections of independent crossing supports,

$$
\begin{aligned}
m_{base}(M_1+M_2)
&=\kappa_m k_c(M_1+M_2)\\
&=\kappa_m k_cM_1+\kappa_m k_cM_2
=m_{base}(M_1)+m_{base}(M_2).
\end{aligned}
$$

Writing the prescribed full count as $N_3=N_{cross}+N_{torsion}$ gives

$$
m=\kappa_mN_3
=\underbrace{\kappa_m k_c C[\beta]}_{m_{base}}
 +\kappa_mN_{torsion}.
$$

The base contribution is therefore

$$
\boxed{m_{base}=\kappa_m k_c C[\beta],\qquad
m_{base}\in\kappa_m\mathbb N\quad(k_c\in\mathbb N).}
$$

Q.E.D.

### 7.4.4.2 Type-Theoretic Validation via Lean 4 Core {#7.4.4.2}

:::note[**Lean 4 Encoding of Base Mass Linear Scaling via Additive Crossing Resources**]
:::

Type-theoretic certification of the additive excess crossing resources and isolated ribbon quanta sums established in **Base Mass Linear Scaling** <Ref id="7.4.4" label="§7.4.4" /> proceeds via the following verification strategy:

1.  **Model:** Artin braid words, minimal-crossing positive words, linear crossing-quanta counts, and quadratic torsional quanta sums represent isolated constituent ribbon resources.
2.  **Certified Claims:** The module certifies exact additivity of baseline-subtracted crossing resources under word concatenation, exact minimal-crossing resource additivity for positive braid words, and the isolated ribbon quanta decomposition combining crossing and torsional contributions in **Base Mass Linear Scaling** <Ref id="7.4.4.1" label="§7.4.4.1" />.
3.  **Scope Boundary:** This Core module certifies discrete integer resource additivity prior to shared-cycle registration. Real-valued mass calibration and shared-cycle deductions are certified in subsequent modules.

```lean
module

public import QBD.Ch07.Defs
public import QBD.Ch06.L6_3_4_LinearScalingOfCrossings
public import QBD.Ch06.L6_3_5_QuadraticScalingOfTorsion

@[expose] public section

open QBD.Ch06

namespace QBD.Ch07

/-- Independent crossing constructions add their baseline-subtracted costs. -/
theorem crossing_resource_additivity (unitCost baseline : Nat) (a b : BraidWord n) :
    crossingQuanta unitCost baseline (a ++ b) =
      baseline + CrossingComplexity unitCost a.length + CrossingComplexity unitCost b.length := by
  rw [linear_scaling_of_crossings, List.length_append]
  simp [CrossingComplexity, Nat.mul_add, Nat.add_assoc]

theorem minimal_positive_crossing_resources (unitCost baseline : Nat) {a b : BraidWord n}
    (pa : IsPositiveWord a) (pb : IsPositiveWord b) :
    IsMinimalCrossingDiagram (a ++ b) ∧
      crossingQuanta unitCost baseline (a ++ b) - baseline =
        CrossingComplexity unitCost a.length + CrossingComplexity unitCost b.length := by
  refine ⟨(positive_append_minimal pa pb).1, ?_⟩
  rw [crossing_resource_additivity, Nat.add_assoc, Nat.add_sub_cancel_left]

theorem isolated_ribbon_quanta (crossingUnit torsionUnit baseline : Nat)
    (word : BraidWord n) (twist : Int) :
    crossingQuanta crossingUnit baseline word - baseline + torsionQuanta torsionUnit twist.natAbs =
      CrossingComplexity crossingUnit word.length + TorsionalComplexity torsionUnit twist := by
  rw [linear_scaling_of_crossings, Nat.add_sub_cancel_left, torsion_quanta_eq_complexity]

end QBD.Ch07

#print axioms QBD.Ch07.crossing_resource_additivity
#print axioms QBD.Ch07.minimal_positive_crossing_resources
#print axioms QBD.Ch07.isolated_ribbon_quanta
```

**Verification Summary:**

The machine-checked proofs confirm exact additivity of baseline-subtracted crossing resources, minimal-crossing additivity on positive words, and the isolated ribbon quanta decomposition. Real mass calibration and shared-cycle efficiency savings are certified separately. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the linear-scaling claims of **Base Mass Linear Scaling** <Ref id="7.4.4" label="§7.4.4" />.

### 7.4.4.3 Commentary: Complexity Additivity {#7.4.4.3}

:::info[**Quantization of Mass into Discrete Topological Steps**]
:::

As established in **Base Mass Linear Scaling** <Ref id="7.4.4" label="§7.4.4" />, crossing number and mass exhibit a linear relationship, implying that topological complexity accumulates additively. Taking a braid with 3 crossings and adding another crossing increases the mass by a fixed amount, the mass of one geometric quantum.

This linearity is crucial. It signifies that mass is quantized. A particle with "3.5" crossings cannot exist. The mass spectrum of the universe builds from integer blocks of complexity. The base mass of the electron derives from its minimal 3 crossings. The differences between particle masses correspond not to random continuous values but to discrete steps on a topological ladder. This quantization of mass constitutes a direct prediction of the discrete nature of the causal graph.

The linear term concerns the crossing contribution under the fixed marginal-cost and independence assumptions. Torsional strain and resource sharing remain separate terms of the full mass model. Electron calibration can choose a numerical mass quantum once its net count has been supplied, but that calibration is not a derivation of the count from the writhe label alone. The step identifying construction crossings with minimal crossings remains the responsibility of the earlier crossing-resource argument.

---

### 7.4.5 Lemma: Integer Geometric Efficiency {#7.4.5}

:::info[**Integer sharing via a common registered cycle**]
:::

Let two unit-twist supports each require one registered Geometric Quantum when isolated, and let an admitted parallel configuration realize both supports with the same single quantum and no additional support cost (**Linear Scaling of Crossings** <Ref id="6.3.4" label="§6.3.4" />). Then the saving is $k_{\text{share}}=1$, which cancels one unit of twist cost in the common-scale mass model.

### 7.4.5.1 Proof: Integer Geometric Efficiency {#7.4.5.1}

:::tip[**Derivation of the unit saving via inclusion and exclusion of support cycles**]
:::

**I. Isolated and common supports**

For the supports in **Integer Geometric Efficiency** <Ref id="7.4.5" label="§7.4.5" />, let $\Gamma_A$ and $\Gamma_B$ be the registered support-cycle sets in the joint graph. First count isolated supports with multiplicity. In the stated unit-cost case,

$$
N_{\mathrm{iso}}=|\Gamma_A|+|\Gamma_B|=1+1=2 .
$$

In the admitted common-cycle configuration, the worked support is $C_{\mathrm{shared}}=(u_A,u_B,v_{\mathrm{bridge}})$, with

$$
\Gamma_A=\{C_{\mathrm{shared}}\},\qquad
\Gamma_B=\{C_{\mathrm{shared}}\}.
$$

The quantum is counted once in the joint graph. Using the set decomposition into $\Gamma_A\setminus\Gamma_B$, $\Gamma_B\setminus\Gamma_A$, and $\Gamma_A\cap\Gamma_B$ gives

$$
\begin{aligned}
N_{\mathrm{merged}}
&=|\Gamma_A\cup\Gamma_B|
=|\Gamma_A|+|\Gamma_B|-|\Gamma_A\cap\Gamma_B|=1+1-1=1,\\
k_{\mathrm{share}}
&=N_{\mathrm{iso}}-N_{\mathrm{merged}}
=|\Gamma_A\cap\Gamma_B|=1 .
\end{aligned}
$$

For any two such singleton supports, $|\Gamma_A\cap\Gamma_B|\le\min(1,1)=1$, with equality exactly when they name the same quantum.

**II. General integer count**

For a family of registered supports $\Gamma_1,\ldots,\Gamma_k$, write $\Gamma=\bigcup_{i=1}^{k}\Gamma_i$ and $m_\gamma=\#\{i:\gamma\in\Gamma_i\}$ for the multiplicity of each quantum in the separate counts. Counting the pairs $(i,\gamma)$ with $\gamma\in\Gamma_i$ by the cycle instead of by the support gives

$$
\begin{aligned}
\sum_{i=1}^k|\Gamma_i|&=\sum_{\gamma\in\Gamma}m_\gamma,\\
\sum_{i=1}^k|\Gamma_i|-|\Gamma|&=\sum_{\gamma\in\Gamma}(m_\gamma-1)\in\mathbb Z_{\ge0}.
\end{aligned}
$$

**III. Common-scale mass comparison**

In the unit-twist model of **Mass as Informational Inertia** <Ref id="7.4.1" label="§7.4.1" />, let $\kappa>0$ convert a net cycle cost to mass. For a common baseline $m_0$, the single twist of the down label and the two twists of the up label give

$$
m_d=m_0+\kappa(1-0),\qquad
m_u=m_0+\kappa(2-k_{\mathrm{share}})=m_0+\kappa(2-1).
$$

Thus $\boxed{m_u-m_d=0}$ for this contribution to the topological mass.

Q.E.D.

### 7.4.5.2 Type-Theoretic Validation via Lean 4 Core {#7.4.5.2}

:::note[**Lean 4 Encoding of Integer Geometric Efficiency via Registered Cycle Deduplication**]
:::

Type-theoretic certification of the registered cycle-sharing balance and integer geometric efficiency established in **Integer Geometric Efficiency** <Ref id="7.4.5" label="§7.4.5" /> proceeds via the following verification strategy:

1.  **Model:** Duplicate-free registered cycle supports partitioned into private ribbon cycles and pairwise-shared cycles represent exact combinatorial deduplication of overlapping 3-cycles.
2.  **Certified Claims:** The module certifies that the sum of isolated ribbon cycle counts equals the combined registered cycle count plus the number of pairwise-shared cycles, proves exact integer geometric efficiency savings, and exhibits the unit saving of one quantum when two twists share a single registered cycle in **Integer Geometric Efficiency** <Ref id="7.4.5.1" label="§7.4.5.1" />.
3.  **Scope Boundary:** The sharing identity assumes pairwise-registered cycle supports without triple-counted overlaps. Physical mass-energy calibration of individual 3-cycles remains outside this combinatorial Core certificate.

```lean
module

public import QBD.Ch07.Defs

@[expose] public section

namespace QBD.Ch07

/-- Isolated accounting counts each shared cycle twice, while registration counts it once. -/
theorem registered_sharing_balance (s : RegisteredSupport Cycle) :
    informationalInertia s.combined + s.savings =
      (s.isolated 0).length + (s.isolated 1).length + (s.isolated 2).length := by
  simp [informationalInertia, RegisteredSupport.combined, RegisteredSupport.isolated,
    RegisteredSupport.savings]
  omega

theorem integer_geometric_efficiency (s : RegisteredSupport Cycle) :
    informationalInertia s.combined =
      (s.isolated 0).length + (s.isolated 1).length + (s.isolated 2).length - s.savings := by
  have h := registered_sharing_balance s
  omega

/-- A single registered quantum supporting two isolated unit twists saves one quantum. -/
theorem unit_shared_saving (cycle : Cycle) :
    let s : RegisteredSupport Cycle := ⟨[], [], [], [cycle], [], [], by simp⟩
    (s.isolated 0).length = 1 ∧ (s.isolated 1).length = 1 ∧
      informationalInertia s.combined = 1 ∧ s.savings = 1 :=
  ⟨rfl, rfl, rfl, rfl⟩

end QBD.Ch07

#print axioms QBD.Ch07.registered_sharing_balance
#print axioms QBD.Ch07.integer_geometric_efficiency
#print axioms QBD.Ch07.unit_shared_saving
```

**Verification Summary:**

The machine-checked proofs establish the exact balance between isolated ribbon counts, combined registered counts, and pairwise-shared cycle savings, together with the unit single-cycle sharing witness. Physical mass calibration of geometric quanta remains outside this combinatorial Core module. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the efficiency claims of **Integer Geometric Efficiency** <Ref id="7.4.5" label="§7.4.5" />.

### 7.4.5.3 Commentary: Isospin Symmetry {#7.4.5.3}

:::info[**Modeled isospin degeneracy via a shared support quantum**]
:::

The one-unit saving in **Integer Geometric Efficiency** <Ref id="7.4.5" label="§7.4.5" /> counts a single registered quantum that supports both unit twists in the proposed parallel configuration. Sharing a vertex or edge alone does not identify the support cycles. The common-cycle configuration must be realizable by the legal rewrites, and any additional supporting quanta must be included in the total cost. The integer counting identity applies once the support sets have been supplied.

With a common baseline and unit mass conversion, the extra twist in the up label adds one unit of cost and the admitted sharing subtracts one. This accounts for a zeroth-order degeneracy in the stated topological mass model. A physical mass splitting requires the remaining interaction terms and the appropriate physical mass definition. The cycle count concerns this particular sharing channel and leaves optimal packing across arbitrary multi-ribbon graphs open.

---

### 7.4.6 Proof: Topological Mass Functional {#7.4.6}

:::tip[**Derivation of zeroth-order mass equality via registered cycle sharing**]
:::

**I. Model premises**

Use the selected unit-twist labels and restrict the thermodynamic comparison to the fixed-state ensemble of **Thermodynamic Equivalence** <Ref id="7.4.3" label="§7.4.3" />, where $F=U$. Each isolated unit twist costs one quantum. Use a common baseline $m_0$ and conversion $\kappa>0$ from excess quanta to mass. For the parallel up configuration, assume one admitted common support quantum.

**II. Isolated and merged counts**

With the unit cost in **Base Mass Linear Scaling** <Ref id="7.4.4" label="§7.4.4" />, for $\boldsymbol w_d=(-1,0,0)$, the isolated count is $|-1|+|0|+|0|=1$. There is one active support and no pair to share. For $\boldsymbol w_u=(1,1,0)$, the isolated count is $|1|+|1|+|0|=2$. The two active support sets $\Gamma_1,\Gamma_2$ are singletons naming the same quantum. Hence

$$
|\Gamma_1\cup\Gamma_2|
=|\Gamma_1|+|\Gamma_2|-|\Gamma_1\cap\Gamma_2|
=1+1-1=1 .
$$

The saving is $k_{\mathrm{share}}=1$ for the admitted parallel pair (**Integer Geometric Efficiency** <Ref id="7.4.5" label="§7.4.5" />). The down configuration has saving zero.

**III. Mass comparison**

Using the common baseline, the two zeroth-order masses are

$$
\begin{aligned}
m_d^{(0)}&=m_0+\kappa(1-0)=m_0+\kappa,\\
m_u^{(0)}&=m_0+\kappa(2-1)=m_0+\kappa,\\
m_u^{(0)}-m_d^{(0)}&=\boxed{0}.
\end{aligned}
$$

For the zero-baseline benchmark with $\kappa=0.511\,\mathrm{MeV}/3$, the two excess masses are each approximately $0.170\,\mathrm{MeV}$.

**IV. Check of a charge-squared correction**

For a hypothetical positive common self-energy term $\delta m_f=AQ_f^2$ with $A>0$, the selected charges in **Quark Charge Solutions** <Ref id="7.3.9" label="§7.3.9" /> give

$$
\delta m_d-\delta m_u
=A\left[\left(-\tfrac13\right)^2-\left(\tfrac23\right)^2\right]
=-\tfrac A3<0 .
$$

In this correction model the contribution has the opposite sign to a positive down-minus-up mass splitting.

Q.E.D.

### 7.4.6.1 Example: Equal Pairwise Savings, Unequal Support Costs {#7.4.6.1}

:::tip[**Counting a Registered Quantum Shared by Three Ribbons**]
:::

**I. A Partial Overlap**

Let $A,B,C,D$ name distinct registered geometric quanta. In a counting model each ribbon uses two quanta in isolation. Count each distinct quantum once in the joint support, with mass $m=m_0+\kappa N$ for $N$ distinct quanta and $\kappa>0$ (**Base Mass Linear Scaling** <Ref id="7.4.4" label="§7.4.4" />).

Fix $\Gamma_1=\{A,B\}$. With a second support $\Gamma_2$, the common count gives the saving (**Integer Geometric Efficiency** <Ref id="7.4.5" label="§7.4.5" />).

| $\Gamma_2$ | Common quanta | Distinct quanta | Excess mass |
| --- | --- | --- | --- |
| $\{C,D\}$ | 0 | 4 | $4\kappa$ |
| $\{A,C\}$ | 1 | 3 | $3\kappa$ |
| $\{A,B\}$ | 2 | 2 | $2\kappa$ |

**II. Adding a Third Ribbon**

Keep the middle row. Compare two choices for $\Gamma_3$. In each case all three pairwise intersections have size one.

| $\Gamma_3$ | $\Gamma_1\cap\Gamma_2$ | $\Gamma_1\cap\Gamma_3$ | $\Gamma_2\cap\Gamma_3$ | Joint support |
| --- | --- | --- | --- | --- |
| $\{B,C\}$ | $\{A\}$ | $\{B\}$ | $\{C\}$ | $\{A,B,C\}$ |
| $\{A,D\}$ | $\{A\}$ | $\{A\}$ | $\{A\}$ | $\{A,B,C,D\}$ |

Subtracting three pairwise savings from six isolated quanta predicts three in both rows. Direct enumeration gives four in the second row.

**III. Locating the Missing Quantum**

In the second row the isolated sum counts $A$ three times. Subtracting it once for each pair leaves zero copies. Restoring one copy gives

$$
N=6-3+|\Gamma_1\cap\Gamma_2\cap\Gamma_3|
=\begin{cases}3&\Gamma_3=\{B,C\},\\4&\Gamma_3=\{A,D\}.\end{cases}
$$

The second configuration costs an additional $\kappa$ despite identical pairwise counts. A support register that retains only the sizes of the intersections loses the identity of the shared quantum. This test extends the counting rule beyond the two unit twists of the mass comparison. It assumes no physical braid realization of either triple.

### 7.4.6.2 Calculation: Generational Mass Hierarchy Verification {#7.4.6.2}

:::note[**Mass comparison via assigned integer writhe labels**]
:::

The example evaluates the quadratic cost ansatz on an assigned sequence of writhe labels for the three generations. Its first-generation unit-twist cases illustrate the zero-baseline model of **Topological Mass Functional** <Ref id="7.4.6" label="§7.4.6" />. The comparison is based on the following protocols:

1.  **Parameter Definition:** The example sets the zero baseline and fixes the scale $\kappa_m=0.511/3\,\mathrm{MeV}$ from the input electron mass under **Mass as Informational Inertia** <Ref id="7.4.1" label="§7.4.1" />. It assigns the sharing rule used in the up-type ansatz.
2.  **Topological Harmonics:** Using unit-writhe baseline inputs $w=1$ for the first generation and assigned benchmark integers $w \in \{14, 24, 62, 59, 157, 712\}$ for the heavier rows, the program evaluates three cost formulas:
    * **Down-Type** $(-w, 0, 0) \implies N_{net} = w^2$
    * **Up-Type** $(w, w, 0) \implies N_{net} = 2w^2 - w$ (Accounting for parallel sharing)
    * **Lepton** $(-w, -w, -w) \implies N_{net} = 3w^2$ (Singlet symmetry prevents color-sharing)
3.  **Spectrum Matching:** The program reports absolute percentage differences from the reference masses supplied in its table.

```python
import pandas as pd

def verify_full_mass_hierarchy():
    print("--- §7.4.6.2 Generational Mass Hierarchy ---")
    
    # 1. Constants
    # Mass Constant (kappa_m) anchored to Electron
    # m_e = 0.511 MeV. Net Complexity N_e = 3. 
    KAPPA_M = 0.511 / 3.0 
    
    # Standard Model Reference Masses (in MeV; 2 GeV MS-bar values for light quarks)
    sm_masses = {
        "Electron": 0.511, "Muon": 105.66, "Tau": 1776.8,
        "Down": 4.7, "Strange": 95.0, "Bottom": 4180.0,
        "Up": 2.2, "Charm": 1275.0, "Top": 172900.0
    }

    # 2. Particle Topology Class Definitions
    def calc_lepton(w): 
        return 3 * (w**2)   # (-w, -w, -w) -> no color sharing
        
    def calc_d_type(w): 
        return w**2         # (-w, 0, 0) -> no sharing
        
    def calc_u_type(w): 
        return 2*(w**2) - w # (w, w, 0) -> w parallel sharing instances

    # 3. Assigned Benchmark Integer Writhes (First gen w=1; higher gens fixed to match spectrum)
    particles = [
        # First Generation (unit-writhe baseline inputs)
        {"name": "Electron", "type": "Lepton", "w": 1, "calc": calc_lepton},
        {"name": "Down", "type": "D-Type", "w": 1, "calc": calc_d_type},
        {"name": "Up", "type": "U-Type", "w": 1, "calc": calc_u_type},
        # Second Generation (assigned benchmark writhes)
        {"name": "Muon", "type": "Lepton", "w": 14, "calc": calc_lepton},
        {"name": "Strange", "type": "D-Type", "w": 24, "calc": calc_d_type},
        {"name": "Charm", "type": "U-Type", "w": 62, "calc": calc_u_type},
        # Third Generation (assigned benchmark writhes)
        {"name": "Tau", "type": "Lepton", "w": 59, "calc": calc_lepton},
        {"name": "Bottom", "type": "D-Type", "w": 157, "calc": calc_d_type},
        {"name": "Top", "type": "U-Type", "w": 712, "calc": calc_u_type}
    ]

    results = []
    for p in particles:
        w = p["w"]
        n_net = p["calc"](w)
        mass_mev = KAPPA_M * n_net
        empirical = sm_masses[p["name"]]
        
        # Calculate Delta (%)
        delta_pct = abs(mass_mev - empirical) / empirical * 100
        
        if p["type"] == "Lepton": config = f"(-{w}, -{w}, -{w})"
        elif p["type"] == "D-Type": config = f"(-{w}, 0, 0)"
        else: config = f"({w}, {w}, 0)"
        
        results.append({
            "Particle": p["name"],
            "Writhe Config": config,
            "Net N3": n_net,
            "Topo Mass (MeV)": f"{mass_mev:.3f}",
            "Observed (MeV)": f"{empirical:.3f}",
            "Δ (%)": f"{delta_pct:.2f}"
        })

    # 4. Output Table
    df = pd.DataFrame(results)
    print(df.to_string(index=False))

if __name__ == "__main__":
    verify_full_mass_hierarchy()
```

**Simulation Results:**

```text
--- §7.4.6.2 Generational Mass Hierarchy ---
Particle   Writhe Config  Net N3 Topo Mass (MeV) Observed (MeV) Δ (%)
Electron    (-1, -1, -1)       3           0.511          0.511  0.00
    Down      (-1, 0, 0)       1           0.170          4.700 96.38
      Up       (1, 1, 0)       1           0.170          2.200 92.26
    Muon (-14, -14, -14)     588         100.156        105.660  5.21
 Strange     (-24, 0, 0)     576          98.112         95.000  3.28
   Charm     (62, 62, 0)    7626        1298.962       1275.000  1.88
     Tau (-59, -59, -59)   10443        1778.791       1776.800  0.11
  Bottom    (-157, 0, 0)   24649        4198.546       4180.000  0.44
     Top   (712, 712, 0) 1013176      172577.645     172900.000  0.19
```

**Conclusion:**
With the mass scale anchored to the electron ($\kappa_m \approx 0.170\,\mathrm{MeV}$ at $N_3 = 3$), the zero-baseline unit-writhe formulas yield $0.170\,\mathrm{MeV}$ for both $u$ and $d$ ($N_3 = 1$), deviating by $92.26\%$ and $96.38\%$ from the supplied $2\,\mathrm{GeV}$ reference values ($2.200\,\mathrm{MeV}$ and $4.700\,\mathrm{MeV}$). Across the assigned higher-generation benchmark integers $(14, 24, 62, 59, 157, 712)$, the resulting quadratic counts produce relative deviations from $0.11\%$ ($\tau$) to $5.21\%$ ($\mu$). These data validate the algebraic cost evaluation and zeroth-order light-quark degeneracy established in the derivation (**Topological Mass Functional** <Ref id="7.4.6" label="§7.4.6" />).

### 7.4.6.3 Type-Theoretic Validation via Lean 4 and Mathlib {#7.4.6.3}

:::note[**Lean 4 Encoding of Topological Mass Functional via Registered Quantization and Ratio Invariance**]
:::

Type-theoretic certification of the formal assembly combining thermodynamic equivalence, linear base scaling, integer shared-cycle efficiency, and calibration-independent mass ratios in **Topological Mass Functional** <Ref id="7.4.2" label="§7.4.2" /> proceeds via the following verification strategy:

1.  **Model:** The assembly module imports the certified thermodynamic-equivalence, base-scaling, and registered-efficiency modules alongside real mass-conversion coefficients and dimensionless mass ratios.
2.  **Certified Claims:** The module certifies real linear base-mass scaling, the exact registered topological mass formula equating combined mass to isolated ribbon mass minus shared-cycle savings, integer quantization of registered mass in units of the conversion scale, and cancellation of any common nonzero calibration from dimensionless mass ratios in **Topological Mass Functional** <Ref id="7.4.6" label="§7.4.6" />.
3.  **Scope Boundary:** The formula assumes one logical microstate, a pairwise-registered cycle realization, and a supplied conversion constant. Physical particle mass calibration and radiative loop corrections remain outside this formal assembly.

```lean
module

public import QBDMathlib.Ch07.L7_4_3_ThermodynamicEquivalence
public import QBD.Ch07.L7_4_4_BaseMassLinearScaling
public import QBD.Ch07.L7_4_5_IntegerGeometricEfficiency
public import QBDMathlib.Ch06.T6_3_3_TopologicalMass

@[expose] public section

open QBD.Ch07

namespace QBDMathlib.Ch07

theorem base_mass_linear_scaling (conversion : ℝ) (unitCost baseline : Nat)
    (word : QBD.Ch06.BraidWord n) :
    massFromQuanta conversion (QBD.Ch06.crossingQuanta unitCost baseline word - baseline) =
      (conversion * unitCost) * word.length := by
  rw [QBD.Ch06.linear_scaling_of_crossings, Nat.add_sub_cancel_left]
  simp [massFromQuanta, QBD.Ch06.CrossingComplexity, Nat.cast_mul, mul_assoc]

/-- The support registration supplies the shared-cycle count. Isolated
supports are realized by crossing costs and twist interactions for each ribbon. -/
theorem topological_mass_functional {Cycle : Type} (support : RegisteredSupport Cycle)
    (b : QBD.Ch06.TripartiteBraid) (diagram : Fin 3 → QBD.Ch06.BraidWord n)
    (crossingUnit torsionUnit baseline : Nat) (conversion boltzmann temperature : ℝ)
    (realizes : ∀ i, (support.isolated i).length =
      QBD.Ch06.crossingQuanta crossingUnit baseline (diagram i) - baseline +
      QBD.Ch06.torsionQuanta torsionUnit (b.twist i).natAbs) :
    let cost := fun i =>
      QBD.Ch06.CrossingComplexity crossingUnit (diagram i).length +
      QBD.Ch06.TorsionalComplexity torsionUnit (b.twist i)
    thermalMass conversion boltzmann temperature (informationalInertia support.combined) 1 =
      conversion * ((cost 0 : ℝ) + (cost 1 : ℝ) + (cost 2 : ℝ) - support.savings) := by
  dsimp only
  rw [thermal_mass_unique_microstate, massFromQuanta]
  have balance := registered_sharing_balance support
  have isolated (i : Fin 3) := (realizes i).trans
    (isolated_ribbon_quanta crossingUnit torsionUnit baseline (diagram i) (b.twist i))
  rw [isolated 0, isolated 1, isolated 2] at balance
  have cast := congrArg (fun x : Nat => (x : ℝ)) balance
  push_cast at cast
  congr 1
  push_cast
  linarith

theorem registered_mass_quantized {Cycle : Type} (support : RegisteredSupport Cycle)
    (conversion boltzmann temperature : ℝ) :
    ∃ count : Nat,
      thermalMass conversion boltzmann temperature (informationalInertia support.combined) 1 =
        conversion * count :=
  ⟨_, thermal_mass_unique_microstate conversion boltzmann temperature _⟩

/-- A common nonzero calibration cancels from the dimensionless mass ratio. -/
theorem mass_ratio_calibration_independent {conversion : ℝ} (calibrated : conversion ≠ 0)
    (q₁ q₂ : Nat) :
    massFromQuanta conversion q₁ / massFromQuanta conversion q₂ = (q₁ : ℝ) / (q₂ : ℝ) := by
  unfold massFromQuanta
  exact mul_div_mul_left _ _ calibrated

end QBDMathlib.Ch07

#print axioms QBDMathlib.Ch07.base_mass_linear_scaling
#print axioms QBDMathlib.Ch07.topological_mass_functional
#print axioms QBDMathlib.Ch07.registered_mass_quantized
#print axioms QBDMathlib.Ch07.mass_ratio_calibration_independent
```

**Verification Summary:**

The machine-checked proofs establish linear base-mass scaling, the exact registered topological mass formula with shared-cycle savings, integer quantization in conversion units, and calibration independence of dimensionless mass ratios. Empirical mass calibration and radiative corrections remain outside this formal assembly. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying **Topological Mass Functional** <Ref id="7.4.6" label="§7.4.6" />.

---

### 7.4.Z Implications and Synthesis {#7.4.Z}

:::note[**Topological Mass Functional**]
:::

| Particle | Type | Writhe Config | Net Complexity ($N_3$) | Topo Mass (MeV) | Observed (MeV) |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Neutrino** ($\nu_e$) | Lepton | $(0, 0, 0)$ | **0** | 0.000 | ~0.0 |
| **Electron** ($e^-$) | Lepton | $(-1, -1, -1)$ | **3** | 0.511 | 0.511 |
| **Down** ($d$) | Quark | $(-1, 0, 0)$ | **1** | 0.170 | 4.700* |
| **Up** ($u$) | Quark | $(1, 1, 0)$ | **1** | 0.170 | 2.200* |
| **Muon** ($\mu^-$) | Lepton | $(-14, -14, -14)$ | **588** | 100.156 | 105.660 |
| **Strange** ($s$) | Quark | $(-24, 0, 0)$ | **576** | 98.112 | 95.000 |
| **Charm** ($c$) | Quark | $(62, 62, 0)$ | **7,626** | 1,298.962 | 1,275.000 |
| **Tau** ($\tau^-$) | Lepton | $(-59, -59, -59)$ | **10,443** | 1,778.791 | 1,776.800 |
| **Bottom** ($b$) | Quark | $(-157, 0, 0)$ | **24,649** | 4,198.546 | 4,180.000 |
| **Top** ($t$) | Quark | $(712, 712, 0)$ | **1,013,176** | 172,577.645 | 172,900.000 |

The topological mass functional defines rest inertia as the count of geometric quanta sustaining a braid against vacuum erasure, resolving the preon mass paradox by distributing structural cost across an extended causal topology (**Mass as Informational Inertia** <Ref id="7.4.1" label="§7.4.1" />). Under the zero-entropy single-state condition ($F=U$) and the unit-twist sharing saving ($k_{\mathrm{share}}=1$), the bare excess mass is strictly degenerate between the first-generation up and down configurations, yielding $0.170\,\mathrm{MeV}$ for both before electroweak and strong scale effects enter (**Integer Geometric Efficiency** <Ref id="7.4.5" label="§7.4.5" />).

Two distinct modeling boundaries separate this algebraic benchmark from a complete first-principles Standard Model spectrum. First, the higher-generation writhe integers $(14, 24, 62, 59, 157, 712)$ enter as phenomenological fit inputs rather than eigenvalues of a stability equation; dynamically deriving those excited attractors remains a separate problem. Second, matching the $0.170\,\mathrm{MeV}$ zeroth-order $u$ and $d$ values to the $2\,\mathrm{GeV}$ $\overline{\mathrm{MS}}$ running masses ($m_d\simeq4.70\,\mathrm{MeV}$ and $m_u\simeq2.16\,\mathrm{MeV}$) <Cite id="A.10" label="(Antusch et al., 2026)" /> requires electroweak Yukawa splitting ($y_d > y_u$) and renormalization-group matching across strong interactions rather than an electrostatic charge-squared shift.

Viewed as an effective scaling law, the quadratic torsion dependence explains why moderate increases in writhe span six orders of magnitude in rest mass once topological sectors are populated, grounding quantum numbers as structural invariants of the causal weave (**Topological Mass Functional** <Ref id="7.4.2" label="§7.4.2" />). Together with spin-1/2 exchange phases, binary exclusion, and quantized electric charge, this resource functional completes the local kinematic profile of first-generation braids and transfers the question of local gauge interactions, electroweak symmetry breaking, and fermion Yukawa splittings to Chapter 8.

---

## 7.5 Formal Synthesis {#7.5}

:::note[**End of Chapter 7**]
:::

The exchange calculation gives the spinor phase $-1$ when the supplied representation identifies a framed exchange with the full spinor rotation and accounts for the permutation of output labels. The rung stabilizer tracks parity. The two-slot exclusion calculation gives zero projected weight for double occupation when the encoding represents that occupation by reciprocal edges. Applying these conclusions to physical fermions requires the corresponding exchange and mode encodings.

The electric-charge operator assigns one third of total integer writhe, with the factor fixed by the electron anchor. It gives charges $0,-1,-1/3,2/3$ on the selected neutrino, electron, down, and up labels. Writhe-preserving evolution conserves this charge, while rung parity records a coarser syndrome. The fixed-state sharing model also gives equal zeroth-order masses to the selected up and down labels under its common-baseline and overlap assumptions (**Topological Mass Functional** <Ref id="7.4.6" label="§7.4.6" />).

The charge construction fixes a global phase action on the specified sectors. A local gauge action also requires transformation laws for links and coherent controls on an invariant sector. **Chapter 8: Gauge Symmetries** studies which Lie algebras those controls generate and which physical premises connect the matrix results to graph dynamics.

---

### Table of Symbols

| Symbol | Description | Context / First Used |
| :--- | :--- | :--- |
| $L_S$ | Rung parity product (spin diagnostic) | [§7.1.1](/monograph/players/topology/7.1/#7.1.1) |
| $Z_{e_i}$ | Pauli-Z operator on rung edge $e_i$ | [§7.1.1](/monograph/players/topology/7.1/#7.1.1) |
| $\hat{P}_{12}$ | Particle Exchange Operator | [§7.1.2](/monograph/players/topology/7.1/#7.1.2) |
| $s$ | Spin quantum number ($1/2$) | [§7.1.2](/monograph/players/topology/7.1/#7.1.2) |
| $\phi$ | Topological phase factor ($-1$) | [§7.1.2](/monograph/players/topology/7.1/#7.1.2) |
| $\Pi_{joint}$ | Joint spin projector | [§7.1.2](/monograph/players/topology/7.1/#7.1.2) |
| $\hat{\mathcal{T}}$ | Unitary Twist Operator | [§7.1.3](/monograph/players/topology/7.1/#7.1.3) |
| $P_\lambda$ | Single-ribbon parity projector ($\lambda \in \{\pm 1\}$) | [§7.1.3.1](/monograph/players/topology/7.1/#7.1.3.1) |
| $P_{\lambda_1\lambda_2}$ | Two-particle joint parity projector | [§7.1.5](/monograph/players/topology/7.1/#7.1.5) |
| $\Pi_{\text{cycle}}$ | Hard Constraint Projector (2-Cycle) | [§7.2.1](/monograph/players/topology/7.2/#7.2.1) |
| $\lvert\psi_{\mathrm{violation}}\rangle$ | State of dual fermion occupancy (Forbidden) | [§7.2.4](/monograph/players/topology/7.2/#7.2.4) |
| $Q_{uv}, P_{uv}$ | Forbidden reciprocal-pair projector and orthogonal complement | [§7.2.4](/monograph/players/topology/7.2/#7.2.4) |
| $\Pi_{\mathcal C}$ | Orthogonal projector onto physical codespace $\mathcal C$ | [§7.2.4](/monograph/players/topology/7.2/#7.2.4) |
| $Q$ | Electric Charge Operator | [§7.3.1](/monograph/players/topology/7.3/#7.3.1) |
| $\boldsymbol w$ | Integer ribbon-writhe label vector in $\mathbb Z^3$ | [§7.3.1](/monograph/players/topology/7.3/#7.3.1) |
| $\widehat W_i$ | Signed integer writhe operator on ribbon $i$ | [§7.3.1](/monograph/players/topology/7.3/#7.3.1) |
| $P_i(\boldsymbol w)$ | Integer-label ribbon parity diagnostic | [§7.3.2](/monograph/players/topology/7.3/#7.3.2) |
| $W(\boldsymbol w)$ | Total integer writhe functional ($w_1+w_2+w_3$) | [§7.3.4.1](/monograph/players/topology/7.3/#7.3.4.1) |
| $Q(\boldsymbol w)$ | Normalized charge evaluation on writhe label $\boldsymbol w$ | [§7.3.6.1](/monograph/players/topology/7.3/#7.3.6.1) |
| $C(\boldsymbol{w})$ | Topological Complexity (Sum of absolute writhes) | [§7.3.8.1](/monograph/players/topology/7.3/#7.3.8.1) |
| $Q_d, Q_u$ | Charge of down quark ($-1/3$), up quark ($+2/3$) | [§7.3.9.1](/monograph/players/topology/7.3/#7.3.9.1) |
| $k$ | Charge normalization constant ($1/3$) | [§7.3.10](/monograph/players/topology/7.3/#7.3.10) |
| $Y$ | Hypercharge | [§7.3.10.3](/monograph/players/topology/7.3/#7.3.10.3) |
| $m$ | Topological Mass (Informational Inertia) | [§7.4.1](/monograph/players/topology/7.4/#7.4.1) |
| $\kappa_m$ | Modeled mass per quantum ($\approx 0.170$ MeV) | [§7.4.2](/monograph/players/topology/7.4/#7.4.2) |
| $U(\beta)$ | Internal Energy of fixed braid configuration $\beta$ | [§7.4.3.1](/monograph/players/topology/7.4/#7.4.3.1) |
| $S(\beta)$ | Configurational Entropy of restricted braid sector ($0$) | [§7.4.3.1](/monograph/players/topology/7.4/#7.4.3.1) |
| $\epsilon_{geo}$ | Geometric Self-Energy | [§7.4.3.1](/monograph/players/topology/7.4/#7.4.3.1) |
| $k_{\text{share}}$ | Geometric Sharing Integer ($1$) | [§7.4.5](/monograph/players/topology/7.4/#7.4.5) |

{/* LEAN-LIBRARY-DEPENDENCIES:START */}

---

### Lean Library Dependencies

The following `QBD` and `QBDMathlib` modules are transitively imported by this chapter's Lean 4 formalizations and are not already printed in full in earlier subsections of this chapter.

#### `QBD.Core.Graph` (`code/lean/QBD/Core/Graph.lean`)

```lean
module

@[expose] public section

namespace QBD

universe u

/-- An ordered pair of vertices. -/
abbrev Edge (V : Type u) := V × V

/-- A directed graph on the vertex type `V`. -/
structure DiGraph (V : Type u) where
  Adj : V → V → Prop

/-- A Boolean adjacency table on a fixed finite vertex set. -/
abbrev FinDiGraph (n : Nat) := Edge (Fin n) → Bool

def FinDiGraph.toDiGraph {n : Nat} (G : FinDiGraph n) : DiGraph (Fin n) :=
  ⟨fun u v => G (u, v) = true⟩

def DiGraph.HasEdge {V : Type u} (G : DiGraph V) (e : Edge V) : Prop := G.Adj e.1 e.2

def DiGraph.Bipartite {V : Type u} (G : DiGraph V) : Prop :=
  ∃ side : V → Bool, ∀ ⦃u v⦄, G.Adj u v → side u ≠ side v

def DiGraph.TwoPath {V : Type u} (G : DiGraph V) (v w u : V) : Prop :=
  v ≠ w ∧ w ≠ u ∧ v ≠ u ∧ G.Adj v w ∧ G.Adj w u

def DiGraph.TwoCycle {V : Type u} (G : DiGraph V) (u v : V) : Prop :=
  u ≠ v ∧ G.Adj u v ∧ G.Adj v u

def DiGraph.ThreeCycle {V : Type u} (G : DiGraph V) (v w u : V) : Prop :=
  G.TwoPath v w u ∧ G.Adj u v

/-- Nonempty directed reachability for an arbitrary relation. -/
inductive Reachable {V : Type u} (adj : V → V → Prop) : V → V → Prop where
  | single {u v} : adj u v → Reachable adj u v
  | tail {u v w} : Reachable adj u v → adj v w → Reachable adj u w

/-- No nonempty directed walk returns to its start. -/
def DiGraph.DAG {V : Type u} (G : DiGraph V) : Prop :=
  ∀ v, ¬ Reachable G.Adj v v

/-- The active adjacency excludes self-edges and opposite orientations. -/
def CausalAdjacency {n : Nat} (G : FinDiGraph n) : Prop :=
  (∀ x, G (x, x) = false) ∧ (∀ u v, G (u, v) = true → G (v, u) = false)

/-- The ordered pairs of different vertices. -/
structure OffDiagonal (N : Nat) where
  source : Fin N
  target : Fin N
  different : target ≠ source

abbrev LoopFreeAdjacency (N : Nat) := OffDiagonal N → Bool

def OffDiagonal.reverse {N : Nat} (edge : OffDiagonal N) : OffDiagonal N :=
  ⟨edge.target, edge.source, Ne.symm edge.different⟩

/-- Replace a single coordinate of a function. -/
def updateAt {α : Type u} {β : Type v} [DecidableEq α]
    (f : α → β) (key : α) (value : β) : α → β :=
  fun x => if x = key then value else f x

-- The incoming neighbors of a vertex in ambient vertex order.
def inNeighbors {N : Nat} (G : FinDiGraph N) (x : Fin N) : List (Fin N) :=
  (List.finRange N).filter (fun y => G (y, x))

-- The outgoing neighbors of a vertex in ambient vertex order.
def outNeighbors {N : Nat} (G : FinDiGraph N) (x : Fin N) : List (Fin N) :=
  (List.finRange N).filter (fun y => G (x, y))

-- Incoming degree counts the sources of present incoming edges.
def d_in {N : Nat} (G : FinDiGraph N) (x : Fin N) : Nat := (inNeighbors G x).length

-- Outgoing degree counts the targets of present outgoing edges.
def d_out {N : Nat} (G : FinDiGraph N) (x : Fin N) : Nat := (outNeighbors G x).length

-- Total incidence degree is the sum of the incoming and outgoing degrees.
def d_tot {N : Nat} (G : FinDiGraph N) (x : Fin N) : Nat := d_in G x + d_out G x

-- An active vertex has positive total incidence degree.
def V_act {N : Nat} (G : FinDiGraph N) (x : Fin N) : Prop := 0 < d_tot G x

end QBD
```

#### `QBD.Core.Walk` (`code/lean/QBD/Core/Walk.lean`)

```lean
module

public import QBD.Core.Graph

@[expose] public section

namespace QBD

universe u

theorem Reachable.trans {V : Type u} {adj : V → V → Prop} {a b c : V}
    (first : Reachable adj a b) (second : Reachable adj b c) : Reachable adj a c := by
  induction second with
  | single step => exact .tail first step
  | tail _ step ih => exact .tail ih step

/-- A directed walk, including the length-zero walk at any vertex. -/
inductive Walk {V : Type u} (G : DiGraph V) : V → V → Type u where
  | nil (v : V) : Walk G v v
  | cons {u v w : V} : G.Adj u v → Walk G v w → Walk G u w

namespace Walk

variable {V : Type u} {G : DiGraph V} {u v w : V}

def length : {a b : V} → Walk G a b → Nat
  | _, _, .nil _ => 0
  | _, _, .cons _ rest => rest.length + 1

def vertices : {a b : V} → Walk G a b → List V
  | _, _, .nil x => [x]
  | x, _, .cons _ rest => x :: rest.vertices

def edges : {a b : V} → Walk G a b → List (Edge V)
  | _, _, .nil _ => []
  | x, _, @cons _ _ _ y _ _ rest => (x, y) :: rest.edges

theorem edge_adj (path : Walk G u v) {e : Edge V} (member : e ∈ path.edges) :
    G.Adj e.1 e.2 := by
  induction path with
  | nil => simp [edges] at member
  | cons step rest ih =>
    rcases List.mem_cons.mp member with rfl | tail
    · exact step
    · exact ih tail

theorem length_edges (path : Walk G u v) : path.edges.length = path.length := by
  induction path with
  | nil => rfl
  | cons step rest ih => simp [edges, length, ih]

def append : {a b c : V} → Walk G a b → Walk G b c → Walk G a c
  | _, _, _, .nil _, second => second
  | _, _, _, .cons step rest, second => .cons step (rest.append second)

theorem length_append (first : Walk G u v) (second : Walk G v w) :
    (first.append second).length = first.length + second.length := by
  induction first with
  | nil => simp [append, length]
  | cons step rest ih => simp only [append, length, ih]; omega

def snoc (p : Walk G u v) (step : G.Adj v w) : Walk G u w :=
  p.append (.cons step (.nil w))

@[simp] theorem length_snoc (p : Walk G u v) (step : G.Adj v w) :
    (p.snoc step).length = p.length + 1 := by simp [snoc, length_append, length]

theorem vertices_length (p : Walk G u v) : p.vertices.length = p.length + 1 := by
  induction p with
  | nil => rfl
  | cons _ _ ih => simp [vertices, length, ih]

theorem start_mem (p : Walk G u v) : u ∈ p.vertices := by cases p <;> exact List.mem_cons_self ..

theorem end_mem (p : Walk G u v) : v ∈ p.vertices := by
  induction p with
  | nil => exact List.mem_cons_self ..
  | cons _ _ ih => exact List.mem_cons_of_mem _ ih

theorem exists_snoc (p : Walk G u v) :
    (∃ eq : u = v, p = (eq ▸ Walk.nil u : Walk G u v)) ∨
      ∃ (mid : V) (q : Walk G u mid) (step : G.Adj mid v), p = q.snoc step := by
  induction p with
  | nil => exact Or.inl ⟨rfl, rfl⟩
  | cons first rest ih =>
    rcases ih with ⟨eq, rfl⟩ | ⟨mid, q, step, rfl⟩
    · cases eq
      exact Or.inr ⟨_, .nil _, first, rfl⟩
    · exact Or.inr ⟨mid, .cons first q, step, rfl⟩

def map {H : DiGraph V} (includeEdge : ∀ ⦃a b⦄, G.Adj a b → H.Adj a b) :
    {a b : V} → Walk G a b → Walk H a b
  | _, _, .nil x => .nil x
  | _, _, .cons step rest => .cons (includeEdge step) (map includeEdge rest)

theorem length_map {H : DiGraph V} (includeEdge : ∀ ⦃a b⦄, G.Adj a b → H.Adj a b)
    (p : Walk G u v) : (p.map includeEdge).length = p.length := by
  induction p with
  | nil => rfl
  | cons _ rest ih => exact congrArg (· + 1) ih

theorem vertices_map {H : DiGraph V} (includeEdge : ∀ ⦃a b⦄, G.Adj a b → H.Adj a b)
    (p : Walk G u v) : (p.map includeEdge).vertices = p.vertices := by
  induction p with
  | nil => rfl
  | cons _ rest ih => exact congrArg (_ :: ·) ih

def reverse (symm : ∀ ⦃a b⦄, G.Adj a b → G.Adj b a) : {a b : V} → Walk G a b → Walk G b a
  | _, _, .nil x => .nil x
  | _, _, .cons step rest => (reverse symm rest).snoc (symm step)

theorem predecessor (p : Walk G u v) {z : V} (visited : z ∈ p.vertices) (notStart : z ≠ u) :
    ∃ x ∈ p.vertices, G.Adj x z := by
  induction p with
  | nil => exact False.elim (notStart (List.mem_singleton.mp visited))
  | @cons a b c step rest ih =>
    have tail := (List.mem_cons.mp visited).resolve_left notStart
    by_cases atHead : z = b
    · exact ⟨a, List.mem_cons_self .., atHead.symm ▸ step⟩
    · obtain ⟨x, inside, edge⟩ := ih tail atHead
      exact ⟨x, List.mem_cons_of_mem _ inside, edge⟩

theorem vertices_snoc (p : Walk G u v) (step : G.Adj v w) :
    (p.snoc step).vertices = p.vertices ++ [w] := by
  induction p with
  | nil => rfl
  | cons _ _ ih => simp only [snoc, append, vertices, List.cons_append]; exact congrArg (_ :: ·) (ih step)

theorem closed_predecessor (p : Walk G u u) (positive : 0 < p.length) {z : V}
    (visited : z ∈ p.vertices) : ∃ x ∈ p.vertices, G.Adj x z := by
  by_cases equal : z = u
  · subst z
    rcases p.exists_snoc with ⟨eq, rfl⟩ | ⟨x, q, step, rfl⟩
    · exact False.elim (Nat.lt_irrefl 0 positive)
    · exact ⟨x, by rw [vertices_snoc]; exact List.mem_append_left _ q.end_mem, step⟩
  · exact p.predecessor visited equal

theorem suffix (p : Walk G u v) {z : V} (visited : z ∈ p.vertices) : Nonempty (Walk G z v) := by
  induction p with
  | nil => obtain rfl := List.mem_singleton.mp visited; exact ⟨.nil _⟩
  | cons step rest ih =>
    rcases List.mem_cons.mp visited with rfl | tail
    · exact ⟨.cons step rest⟩
    · exact ih tail

theorem simple_suffix (p : Walk G u v) (simple : p.vertices.Nodup) {z : V} (visited : z ∈ p.vertices) :
    ∃ q : Walk G z v, q.vertices.Nodup := by
  induction p with
  | nil => obtain rfl := List.mem_singleton.mp visited; exact ⟨.nil _, simple⟩
  | cons step rest ih =>
    rcases List.mem_cons.mp visited with rfl | tail
    · exact ⟨.cons step rest, simple⟩
    · exact ih (List.nodup_cons.mp simple).2 tail

theorem simple_prefix (p : Walk G u v) (simple : p.vertices.Nodup) {z : V} (visited : z ∈ p.vertices) :
    ∃ q : Walk G u z, q.vertices.Nodup ∧ q.vertices ⊆ p.vertices := by
  induction p with
  | nil => obtain rfl := List.mem_singleton.mp visited; exact ⟨.nil _, simple, fun _ h => h⟩
  | cons step rest ih =>
    rcases List.mem_cons.mp visited with rfl | tail
    · exact ⟨.nil _, by simp [vertices], fun _ h => List.mem_singleton.mp h ▸ List.mem_cons_self ..⟩
    · obtain ⟨q, distinct, sub⟩ := ih (List.nodup_cons.mp simple).2 tail
      refine ⟨.cons step q, List.nodup_cons.mpr ⟨fun h => (List.nodup_cons.mp simple).1 (sub h), distinct⟩, ?_⟩
      intro a member
      exact (List.mem_cons.mp member).elim (fun eq => List.mem_cons.mpr (Or.inl eq))
        (fun h => List.mem_cons_of_mem _ (sub h))

theorem exists_simple (p : Walk G u v) : ∃ q : Walk G u v, q.vertices.Nodup := by
  classical
  induction p with
  | nil => exact ⟨.nil _, by simp [vertices]⟩
  | @cons a b c step _ ih =>
    obtain ⟨q, distinct⟩ := ih
    by_cases repeated : a ∈ q.vertices
    · exact q.simple_suffix distinct repeated
    · exact ⟨.cons step q, List.nodup_cons.mpr ⟨repeated, distinct⟩⟩

def IsSimple (path : Walk G u v) : Prop := path.vertices.Nodup

/-- The endpoint is repeated once to close the walk. -/
def IsCycle (path : Walk G u u) : Prop := 0 < path.length ∧ path.vertices.dropLast.Nodup

theorem reachable_of_positive_length (path : Walk G u v) (positive : 0 < path.length) :
    Reachable G.Adj u v := by
  induction path with
  | nil => exact False.elim (Nat.lt_irrefl 0 positive)
  | cons step rest ih =>
    cases rest with
    | nil => exact .single step
    | cons next tail => exact (.single step : Reachable G.Adj _ _).trans (ih (Nat.zero_lt_succ _))

theorem exists_positive_walk (path : Reachable G.Adj u v) :
    ∃ walk : Walk G u v, 0 < walk.length := by
  induction path with
  | single step => exact ⟨.cons step (.nil _), Nat.zero_lt_succ _⟩
  | tail _ step ih =>
    obtain ⟨walk, _⟩ := ih
    refine ⟨walk.append (.cons step (.nil _)), ?_⟩
    rw [length_append]
    exact Nat.zero_lt_succ _

theorem dag_iff_no_closed_walk : G.DAG ↔ ∀ x (walk : Walk G x x), walk.length = 0 := by
  constructor
  · intro dag x walk
    by_cases zero : walk.length = 0
    · exact zero
    · exact False.elim (dag x (walk.reachable_of_positive_length (Nat.zero_lt_of_ne_zero zero)))
  · intro noClosedWalk x reachable
    obtain ⟨walk, positive⟩ := exists_positive_walk reachable
    rw [noClosedWalk x walk] at positive
    exact Nat.lt_irrefl 0 positive

theorem no_cycle_in_dag (dag : G.DAG) (walk : Walk G u u) : ¬ walk.IsCycle :=
  fun cycle => dag u (walk.reachable_of_positive_length cycle.1)

end Walk

end QBD
```

#### `QBD.Core.EdgePath` (`code/lean/QBD/Core/EdgePath.lean`)

```lean
module

public import QBD.Core.Walk

@[expose] public section

namespace QBD

universe u

variable {V : Type u}

/-- Ordered edge lists retain the endpoints of a directed walk. -/
def DirectedEdgePath (E : Edge V → Prop) (start finish : V) : List (Edge V) → Prop
  | [] => start = finish
  | e :: rest => E e ∧ e.1 = start ∧ DirectedEdgePath E e.2 finish rest

instance directedEdgePathDecidable [DecidableEq V] (E : Edge V → Prop) [DecidablePred E]
    (start finish : V) (path : List (Edge V)) : Decidable (DirectedEdgePath E start finish path) :=
  match path with
  | [] => inferInstanceAs (Decidable (start = finish))
  | e :: rest =>
    letI := directedEdgePathDecidable E e.2 finish rest
    inferInstanceAs (Decidable (E e ∧ e.1 = start ∧ DirectedEdgePath E e.2 finish rest))

def IsEdgePathMonotone (height : Edge V → Nat) (path : List (Edge V)) : Prop :=
  path.Pairwise (fun e next => height e < height next)

def IsAdjacentHeightIncreasing (height : Edge V → Nat) : List (Edge V) → Prop
  | [] => True
  | [_] => True
  | e :: next :: rest => height e < height next ∧ IsAdjacentHeightIncreasing height (next :: rest)

def IsSimple (start : V) (path : List (Edge V)) : Prop := (start :: path.map Prod.snd).Nodup

instance [DecidableEq V] (start : V) (path : List (Edge V)) : Decidable (IsSimple start path) :=
  inferInstanceAs (Decidable (start :: path.map Prod.snd).Nodup)

def edgesFrom (start : V) : List V → List (Edge V)
  | [] => []
  | next :: rest => (start, next) :: edgesFrom next rest

def cycleEdges : List V → List (Edge V)
  | [] => []
  | start :: rest => edgesFrom start (rest ++ [start])

def IsSimpleCycle (E : Edge V → Prop) (vertices : List V) : Prop :=
  vertices ≠ [] ∧ vertices.Nodup ∧ ∀ e ∈ cycleEdges vertices, E e

instance [DecidableEq V] (E : Edge V → Prop) [DecidablePred E] (vertices : List V) :
    Decidable (IsSimpleCycle E vertices) := by
  unfold IsSimpleCycle
  infer_instance

theorem DirectedEdgePath.append {E : Edge V → Prop} {a b c : V} {p q : List (Edge V)}
    (first : DirectedEdgePath E a b p) (second : DirectedEdgePath E b c q) :
    DirectedEdgePath E a c (p ++ q) := by
  induction p generalizing a with
  | nil => exact (show a = b from first) ▸ second
  | cons e rest ih => exact ⟨first.1, first.2.1, ih first.2.2⟩

theorem DirectedEdgePath.edgesFrom_rebuild {E : Edge V → Prop} {a b : V} {path : List (Edge V)}
    (directed : DirectedEdgePath E a b path) : edgesFrom a (path.map Prod.snd) = path := by
  induction path generalizing a with
  | nil => rfl
  | cons e rest ih =>
    obtain ⟨_, source, tail⟩ := directed
    rw [← source]
    change (e.1, e.2) :: edgesFrom e.2 (rest.map Prod.snd) = e :: rest
    rw [ih tail]

theorem Walk.directedEdgePath {G : DiGraph V} {a b : V} (walk : Walk G a b) :
    DirectedEdgePath G.HasEdge a b walk.edges := by
  induction walk with
  | nil => rfl
  | cons step rest ih => exact ⟨step, rfl, ih⟩

theorem Reachable.prepend {R : V → V → Prop} {a b c : V} (step : R a b)
    (rest : Reachable R b c) : Reachable R a c := (Reachable.single step).trans rest

theorem Reachable.first {R : V → V → Prop} {a b : V} (path : Reachable R a b) : ∃ x, R a x := by
  induction path with
  | single edge => exact ⟨_, edge⟩
  | tail _ _ ih => exact ih

/-- A nonempty relation chain with its number of steps. -/
inductive RelationChain (R : V → V → Prop) : Nat → V → V → Prop where
  | one {a b} : R a b → RelationChain R 1 a b
  | cons {a b c m} : R a b → RelationChain R m b c → RelationChain R (m + 1) a c

theorem RelationChain.toReachable {R : V → V → Prop} {m : Nat} {a b : V}
    (chain : RelationChain R m a b) : Reachable R a b := by
  induction chain with
  | one edge => exact .single edge
  | cons edge _ ih => exact .prepend edge ih

theorem RelationChain.snoc {R : V → V → Prop} {m : Nat} {a b c : V}
    (chain : RelationChain R m a b) (edge : R b c) : RelationChain R (m + 1) a c := by
  induction chain with
  | one first => exact .cons first (.one edge)
  | cons first _ ih => exact .cons first (ih edge)

theorem Reachable.toChain {R : V → V → Prop} {a b : V} (path : Reachable R a b) :
    ∃ m, RelationChain R m a b := by
  induction path with
  | single edge => exact ⟨1, .one edge⟩
  | tail _ edge ih =>
    obtain ⟨m, initial⟩ := ih
    exact ⟨m + 1, initial.snoc edge⟩

end QBD
```

#### `QBD.Core.Finite` (`code/lean/QBD/Core/Finite.lean`)

```lean
module

public import QBD.Core.Graph

@[expose] public section

namespace QBD

universe u

/-- Enumerate all lists of entries from a finite alphabet up to a length bound. -/
def boundedLists {α : Type u} (alphabet : List α) : Nat → List (List α)
  | 0 => [[]]
  | bound + 1 => [] :: alphabet.flatMap (fun a => (boundedLists alphabet bound).map (a :: ·))

theorem mem_boundedLists {n bound : Nat} {xs : List (Fin n)} (length : xs.length ≤ bound) :
    xs ∈ boundedLists (List.finRange n) bound := by
  induction bound generalizing xs with
  | zero => simp [List.length_eq_zero_iff.mp (Nat.eq_zero_of_le_zero length), boundedLists]
  | succ bound ih =>
    cases xs with
    | nil => simp [boundedLists]
    | cons v rest =>
      exact List.mem_cons_of_mem _ (List.mem_flatMap.mpr ⟨v, List.mem_finRange v,
        List.mem_map.mpr ⟨rest, ih (by simpa using length), rfl⟩⟩)

theorem nodup_fin_length {n : Nat} {xs : List (Fin n)} (distinct : xs.Nodup) : xs.length ≤ n := by
  simpa using distinct.length_le_of_subset (fun v _ => List.mem_finRange v)

instance finForallDecidable {n : Nat} (P : Fin n → Prop) [DecidablePred P] : Decidable (∀ v, P v) :=
  decidable_of_iff (∀ v ∈ List.finRange n, P v)
    ⟨fun all v => all v (List.mem_finRange v), fun all v _ => all v⟩

-- Compress the indices of `Fin (n + 1)` after removing one index.
def removeIndex {n : Nat} (hole x : Fin (n + 1)) (different : x ≠ hole) : Fin n :=
  if below : x.val < hole.val then ⟨x.val, Nat.lt_of_lt_of_le below (Nat.le_of_lt_succ hole.isLt)⟩
  else ⟨x.val - 1, by
    have ne : x.val ≠ hole.val := fun eq => different (Fin.ext eq)
    have bound := x.isLt
    omega⟩

-- Expand a compressed index, skipping the removed index.
def insertIndex {n : Nat} (hole : Fin (n + 1)) (x : Fin n) : Fin (n + 1) :=
  if x.val < hole.val then ⟨x.val, by omega⟩ else ⟨x.val + 1, by omega⟩

-- The expanded index lies outside the hole.
/-- The retained index is below the hole or its successor is strictly above it. -/
theorem insertIndex_ne {n : Nat} (hole : Fin (n + 1)) (x : Fin n) :
    insertIndex hole x ≠ hole := by
  intro eq
  have values := congrArg Fin.val eq
  unfold insertIndex at values
  split at values <;> simp only at values <;> omega

-- Expansion recovers every original index other than the hole.
/-- Compression subtracts one only above the deleted index, where expansion adds it back. -/
private theorem insert_removeIndex {n : Nat} (hole x : Fin (n + 1)) (different : x ≠ hole) :
    insertIndex hole (removeIndex hole x different) = x := by
  have ne : x.val ≠ hole.val := fun eq => different (Fin.ext eq)
  apply Fin.ext
  unfold removeIndex
  split <;> rename_i side
  · unfold insertIndex
    simp only [ite_eq_left side]
  · have notBelow : ¬ x.val - 1 < hole.val := by omega
    unfold insertIndex
    simp only [ite_eq_right notBelow]
    omega

-- Compression recovers the index used to expand outside the hole.
/-- Expanding and then deleting the skipped index leaves a compressed index unchanged. -/
private theorem remove_insertIndex {n : Nat} (hole : Fin (n + 1)) (x : Fin n) :
    removeIndex hole (insertIndex hole x) (insertIndex_ne hole x) = x := by
  apply Fin.ext
  by_cases below : x.val < hole.val
  · have expandedBelow : (insertIndex hole x).val < hole.val := by
      simpa only [insertIndex, ite_eq_left below] using below
    rw [removeIndex, dite_eq_left expandedBelow]
    simp only [insertIndex, ite_eq_left below]
  · have expandedNotBelow : ¬ (insertIndex hole x).val < hole.val := by
      simp only [insertIndex, ite_eq_right below]
      omega
    rw [removeIndex, dite_eq_right expandedNotBelow]
    change (insertIndex hole x).val - 1 = x.val
    simp only [insertIndex, ite_eq_right below]
    omega

-- Injecting into a finite index type cannot increase its cardinality.
/-- Delete the last source index and its image, then apply induction on the target size. -/
theorem injective_history_capacity {h M : Nat} (encode : Fin h → Fin M)
    (injective : ∀ ⦃i j⦄, encode i = encode j → i = j) : h ≤ M := by
  induction M generalizing h with
  | zero =>
    cases h with
    | zero => exact Nat.le_refl _
    | succ h => exact Fin.elim0 (encode ⟨0, Nat.zero_lt_succ h⟩)
  | succ M ih =>
    cases h with
    | zero => exact Nat.zero_le _
    | succ h =>
      let hole := encode (Fin.last h)
      have avoids (i : Fin h) : encode i.castSucc ≠ hole := by
        intro eq
        have same := congrArg Fin.val (injective eq)
        exact (Nat.ne_of_lt i.isLt) same
      let reduced (i : Fin h) := removeIndex hole (encode i.castSucc) (avoids i)
      have reducedInjective : ∀ ⦃i j⦄, reduced i = reduced j → i = j := by
        intro i j eq
        have expanded := congrArg (insertIndex hole) eq
        change insertIndex hole (removeIndex hole _ _) = insertIndex hole (removeIndex hole _ _) at expanded
        rw [insert_removeIndex, insert_removeIndex] at expanded
        have same := congrArg Fin.val (injective expanded)
        exact Fin.ext same
      exact Nat.succ_le_succ (ih reduced reducedInjective)

-- Pigeonhole collisions can be given in increasing observation order.
/-- If all distinct indices had distinct images, capacity would imply `m + 1 ≤ m`. -/
theorem finite_pigeonhole (m : Nat) (f : Fin (m + 1) → Fin m) :
    ∃ i j, i < j ∧ f i = f j := by
  classical
  by_cases collision : ∃ i j, i < j ∧ f i = f j
  · exact collision
  · have injective : ∀ ⦃i j⦄, f i = f j → i = j := by
      intro i j same
      rcases Nat.lt_trichotomy i.val j.val with before | equal | after
      · exact False.elim (collision ⟨i, j, before, same⟩)
      · exact Fin.ext equal
      · exact False.elim (collision ⟨j, i, after, same.symm⟩)
    exact False.elim ((Nat.not_succ_le_self m) (injective_history_capacity f injective))

-- Row-major indexing of a product of two finite index types.
def productIndex {m n : Nat} (row : Fin m) (column : Fin n) : Fin (m * n) :=
  ⟨row.val * n + column.val, by
    have up := Nat.mul_le_mul_right n (Nat.succ_le_of_lt row.isLt)
    rw [Nat.succ_mul] at up
    omega⟩

-- Quotient and remainder recover both coordinates of a product index.
/-- The column is strictly less than the row width, so it cannot carry into the row. -/
private theorem productIndex_injective {m n : Nat} {a c : Fin m} {b d : Fin n}
    (equal : productIndex a b = productIndex c d) : a = c ∧ b = d := by
  have positive := Nat.lt_of_le_of_lt (Nat.zero_le _) b.isLt
  have values : a.val * n + b.val = c.val * n + d.val := congrArg Fin.val equal
  have columns := congrArg (· % n) values
  rw [Nat.mul_add_mod_self_right, Nat.mul_add_mod_self_right,
    Nat.mod_eq_of_lt b.isLt, Nat.mod_eq_of_lt d.isLt] at columns
  refine ⟨Fin.ext ?_, Fin.ext columns⟩
  have rows := congrArg (· / n) values
  rw [Nat.add_comm (a.val * n), Nat.add_comm (c.val * n),
    Nat.add_mul_div_right _ _ positive, Nat.add_mul_div_right _ _ positive,
    Nat.div_eq_of_lt b.isLt, Nat.div_eq_of_lt d.isLt, Nat.zero_add, Nat.zero_add] at rows
  exact rows

/-- More observations than an injective finite state code can represent force recurrence. -/
theorem finite_trajectory_recurrence {S : Type u} (m : Nat) (encode : S → Fin m)
    (injective : ∀ ⦃a b⦄, encode a = encode b → a = b) (trajectory : Fin (m + 1) → S) :
    ∃ i j, i < j ∧ trajectory i = trajectory j := by
  obtain ⟨i, j, ordered, collision⟩ := finite_pigeonhole m (fun t => encode (trajectory t))
  exact ⟨i, j, ordered, injective collision⟩

-- The two endpoints determine an off-diagonal pair.
/-- Proofs of different endpoints identify the same edge once its endpoints agree. -/
private theorem offDiagonal_ext {N : Nat} {a b : OffDiagonal N}
    (source : a.source = b.source) (target : a.target = b.target) : a = b := by
  cases a
  cases b
  cases source
  cases target
  rfl

-- Index each source row by the targets remaining after removing its diagonal entry.
def offDiagonalIndex : {N : Nat} → OffDiagonal N → Fin (N * (N - 1))
  | 0, edge => Fin.elim0 edge.source
  | _n + 1, edge => productIndex edge.source (removeIndex edge.source edge.target edge.different)

-- Recover the source and the target from an off-diagonal coordinate.
def offDiagonalAt : {N : Nat} → Fin (N * (N - 1)) → OffDiagonal N
  | 0, i => Fin.elim0 i
  | n + 1, i =>
    have positive : 0 < n := by
      have bound := i.isLt
      change i.val < (n + 1) * n at bound
      by_cases zero : n = 0
      · simp [zero] at bound
      · omega
    let source : Fin (n + 1) := ⟨i.val / n, (Nat.div_lt_iff_lt_mul positive).2 i.isLt⟩
    let column : Fin n := ⟨i.val % n, Nat.mod_lt _ positive⟩
    ⟨source, insertIndex source column, insertIndex_ne source column⟩

-- Every ordered pair is recovered from its coordinate.
/-- Quotient and remainder recover the compressed position, then expansion skips the diagonal. -/
theorem offDiagonal_at_index {N : Nat} (edge : OffDiagonal N) :
    offDiagonalAt (offDiagonalIndex edge) = edge := by
  cases N with
  | zero => exact Fin.elim0 edge.source
  | succ n =>
    obtain ⟨source, target, different⟩ := edge
    let column := removeIndex source target different
    have positive := Nat.lt_of_le_of_lt (Nat.zero_le _) column.isLt
    have row : (source.val * n + column.val) / n = source.val := by
      rw [Nat.add_comm, Nat.add_mul_div_right _ _ positive, Nat.div_eq_of_lt column.isLt, Nat.zero_add]
    have col : (source.val * n + column.val) % n = column.val := Nat.mul_add_mod_of_lt column.isLt
    have sameSource : (offDiagonalAt (offDiagonalIndex ⟨source, target, different⟩)).source = source :=
      Fin.ext row
    have sameColumn : (⟨(source.val * n + column.val) % n, Nat.mod_lt _ positive⟩ : Fin n) = column :=
      Fin.ext col
    have sameTarget : (offDiagonalAt (offDiagonalIndex ⟨source, target, different⟩)).target = target := by
      change insertIndex (offDiagonalAt (offDiagonalIndex ⟨source, target, different⟩)).source
        ⟨(source.val * n + column.val) % n, Nat.mod_lt _ positive⟩ = target
      rw [sameSource, sameColumn, insert_removeIndex]
    exact offDiagonal_ext sameSource sameTarget

-- Every coordinate is recovered from its ordered pair.
/-- Deleting the expanded target position recovers the remainder in the division algorithm. -/
theorem offDiagonal_index_at {N : Nat} (i : Fin (N * (N - 1))) :
    offDiagonalIndex (offDiagonalAt i) = i := by
  cases N with
  | zero => exact Fin.elim0 i
  | succ n =>
    have positive : 0 < n := by
      have bound := i.isLt
      change i.val < (n + 1) * n at bound
      by_cases zero : n = 0
      · simp [zero] at bound
      · omega
    let source := (offDiagonalAt i).source
    let column : Fin n := ⟨i.val % n, Nat.mod_lt _ positive⟩
    change productIndex source (removeIndex source (insertIndex source column) (insertIndex_ne _ _)) = i
    rw [remove_insertIndex]
    apply Fin.ext
    change i.val / n * n + i.val % n = i.val
    rw [Nat.mul_comm, Nat.add_comm, Nat.mod_add_div]

-- Encode a finite Boolean vector by adding the last bit as the least significant digit.
def bitVectorCode : (n : Nat) → (Fin n → Bool) → Fin (2 ^ n)
  | 0, _ => ⟨0, by decide⟩
  | n + 1, bits =>
    let earlier := bitVectorCode n (fun i => bits i.castSucc)
    let digit := (bits (Fin.last n)).toNat
    ⟨2 * earlier.val + digit, by
      have digitBound : digit < 2 := by
        dsimp [digit]
        cases bits (Fin.last n) <;> decide
      have prefixBound := earlier.isLt
      rw [Nat.pow_succ, Nat.mul_comm (2 ^ n)]
      omega⟩

-- Boolean vector codes distinguish all coordinates.
/-- Equality of codes gives equality of the final bit and of the two prefix codes. -/
private theorem bitVectorCode_injective (n : Nat) {a b : Fin n → Bool}
    (same : bitVectorCode n a = bitVectorCode n b) : a = b := by
  induction n with
  | zero => funext i; exact Fin.elim0 i
  | succ n ih =>
    have values := congrArg Fin.val same
    change 2 * (bitVectorCode n (fun i => a i.castSucc)).val + (a (Fin.last n)).toNat =
      2 * (bitVectorCode n (fun i => b i.castSucc)).val + (b (Fin.last n)).toNat at values
    have digitBound (digit : Bool) : digit.toNat < 2 := by cases digit <;> decide
    have aDigit := digitBound (a (Fin.last n))
    have bDigit := digitBound (b (Fin.last n))
    have digits : (a (Fin.last n)).toNat = (b (Fin.last n)).toNat := by omega
    have sameLast : a (Fin.last n) = b (Fin.last n) := by
      revert digits
      cases a (Fin.last n) <;> cases b (Fin.last n) <;> decide
    have sameEarlier : (bitVectorCode n (fun i => a i.castSucc)).val =
        (bitVectorCode n (fun i => b i.castSucc)).val := by omega
    have prefixes := ih (Fin.ext sameEarlier)
    funext i
    exact Fin.lastCases sameLast (fun j => congrFun prefixes j) i

/-- Encode each off-diagonal adjacency bit into a finite state index. -/
def loopFreeAdjacencyCode (N : Nat) (adjacency : LoopFreeAdjacency N) : Fin (2 ^ (N * (N - 1))) :=
  bitVectorCode _ (fun i => adjacency (offDiagonalAt i))

theorem loopFreeAdjacencyCode_injective {N : Nat} {a b : LoopFreeAdjacency N}
    (equal : loopFreeAdjacencyCode N a = loopFreeAdjacencyCode N b) : a = b := by
  funext edge
  have bits := congrFun (bitVectorCode_injective _ equal) (offDiagonalIndex edge)
  simpa only [offDiagonal_at_index] using bits

-- The active ordered pairs of an adjacency, listed in coordinate order.
def activeEdges {N : Nat} (adjacency : LoopFreeAdjacency N) : List (OffDiagonal N) :=
  (List.ofFn (fun i : Fin (N * (N - 1)) => offDiagonalAt i)).filter adjacency

-- Count the active ordered pairs at a snapshot.
def edgeCount {N : Nat} (adjacency : LoopFreeAdjacency N) : Nat := (activeEdges adjacency).length

-- An active edge excludes the reversed edge at the same snapshot.
def AsymmetricAdjacency {N : Nat} (adjacency : LoopFreeAdjacency N) : Prop :=
  ∀ edge, adjacency edge = true → adjacency edge.reverse = false

-- The active list is duplicate-free and contains precisely the present edges.
/-- The off-diagonal coordinates enumerate distinct edges, and filtering preserves distinctness. -/
private theorem activeEdges_spec {N : Nat} (adjacency : LoopFreeAdjacency N) :
    (activeEdges adjacency).Nodup ∧ ∀ edge, edge ∈ activeEdges adjacency ↔ adjacency edge = true := by
  constructor
  · have allDistinct : (List.ofFn (fun i : Fin (N * (N - 1)) => offDiagonalAt i)).Nodup := by
      apply List.nodup_iff_eq_of_getElem_eq.2
      intro i j hi hj eq
      simp only [List.getElem_ofFn] at eq
      have indices := congrArg offDiagonalIndex eq
      rw [offDiagonal_index_at, offDiagonal_index_at] at indices
      exact congrArg Fin.val indices
    exact allDistinct.filter _
  · intro edge
    unfold activeEdges
    rw [List.mem_filter]
    refine ⟨And.right, fun present => ⟨?_, present⟩⟩
    exact List.mem_ofFn.2 ⟨offDiagonalIndex edge, offDiagonal_at_index edge⟩

-- An asymmetric loop-free graph uses at most half the off-diagonal pairs.
/-- Assign each active edge both its own coordinate and the unused reverse coordinate.
    Asymmetry separates the two classes, and reversal is injective. -/
theorem asymmetric_adjacency_edge_bound {N : Nat} (adjacency : LoopFreeAdjacency N)
    (asymmetric : AsymmetricAdjacency adjacency) :
    2 * edgeCount adjacency ≤ N * (N - 1) ∧ edgeCount adjacency ≤ N * (N - 1) / 2 := by
  let edges := activeEdges adjacency
  let count := edgeCount adjacency
  have posInList (i : Fin (2 * count)) : i.val / 2 < edges.length := by
    change i.val / 2 < count
    have bound := i.isLt
    omega
  let edgeAt (i : Fin (2 * count)) := edges[i.val / 2]'(posInList i)
  let oriented (i : Fin (2 * count)) := if i.val % 2 = 0 then edgeAt i else (edgeAt i).reverse
  have present (i : Fin (2 * count)) : adjacency (edgeAt i) = true :=
    (activeEdges_spec adjacency).2 _ |>.1 (List.getElem_mem (posInList i))
  have sameEdgeIndex {i j : Fin (2 * count)} (eq : edgeAt i = edgeAt j) : i.val / 2 = j.val / 2 :=
    (activeEdges_spec adjacency).1.eq_of_getElem_eq (posInList i) (posInList j) eq
  have sameOrientation {i j : Fin (2 * count)} (eq : oriented i = oriented j) : i = j := by
    have orientation (k : Fin (2 * count)) : adjacency (oriented k) = decide (k.val % 2 = 0) := by
      by_cases even : k.val % 2 = 0
      · simpa [oriented, even] using present k
      · simpa [oriented, even] using asymmetric (edgeAt k) (present k)
    have parityTest := congrArg adjacency eq
    rw [orientation, orientation] at parityTest
    have parity : i.val % 2 = j.val % 2 := by
      by_cases even : i.val % 2 = 0 <;> by_cases other : j.val % 2 = 0 <;>
        simp [even, other] at parityTest <;> omega
    have original : edgeAt i = edgeAt j := by
      by_cases even : i.val % 2 = 0
      · have other : j.val % 2 = 0 := parity ▸ even
        simpa [oriented, even, other] using eq
      · have other : ¬ j.val % 2 = 0 := parity ▸ even
        have reversed : (edgeAt i).reverse = (edgeAt j).reverse := by
          simpa [oriented, even, other] using eq
        exact congrArg OffDiagonal.reverse reversed
    have positions := sameEdgeIndex original
    apply Fin.ext
    omega
  have doubled : 2 * count ≤ N * (N - 1) :=
    injective_history_capacity (fun i => offDiagonalIndex (oriented i)) (by
      intro i j eq
      exact sameOrientation (by simpa only [offDiagonal_at_index] using congrArg offDiagonalAt eq))
  exact ⟨doubled, (Nat.le_div_iff_mul_le (by decide : 0 < 2)).2
    (by rwa [Nat.mul_comm count 2])⟩

-- An unordered pair of distinct vertices, represented in canonical increasing order.
structure OrderedPair (N : Nat) where
  source : Fin N
  target : Fin N
  ordered : source.val < target.val

-- Enumerate all strictly increasing vertex pairs in `Fin N`.
def orderedPairs : (N : Nat) → List (OrderedPair N)
  | 0 => []
  | n + 1 =>
    (orderedPairs n).map (fun p => ⟨p.source.castSucc, p.target.castSucc, p.ordered⟩) ++
      (List.finRange n).map (fun i => ⟨i.castSucc, Fin.last n, i.isLt⟩)

private theorem mul_succ_step (k : Nat) : (k + 2) * (k + 1) = (k + 1) * k + 2 * (k + 1) := by
  calc
    (k + 2) * (k + 1) = (k + 1) * (k + 2) := Nat.mul_comm _ _
    _ = (k + 1) * k + (k + 1) * 2 := Nat.mul_add (k + 1) k 2
    _ = (k + 1) * k + 2 * (k + 1) := by rw [Nat.mul_comm (k + 1) 2]

private theorem even_mul_pred (n : Nat) : 2 ∣ n * (n - 1) := by
  induction n with
  | zero => exact ⟨0, rfl⟩
  | succ k ih =>
    cases k with
    | zero => exact ⟨0, rfl⟩
    | succ m =>
      obtain ⟨q, hq⟩ := ih
      refine ⟨q + (m + 1), ?_⟩
      simp only [Nat.succ_sub_one] at hq ⊢
      rw [mul_succ_step, hq]
      omega

-- There are exactly `N * (N - 1) / 2` unordered pairs of distinct vertices.
theorem orderedPairs_length (N : Nat) : (orderedPairs N).length = N * (N - 1) / 2 := by
  induction N with
  | zero => rfl
  | succ n ih =>
    simp only [orderedPairs, List.length_append, List.length_map, List.length_finRange, ih,
      Nat.succ_sub_one]
    cases n with
    | zero => rfl
    | succ k =>
      obtain ⟨q, hq⟩ := even_mul_pred (k + 1)
      simp only [Nat.succ_sub_one] at hq ⊢
      rw [mul_succ_step, hq, ← Nat.mul_add, Nat.mul_div_cancel_left _ (by decide : 0 < 2),
        Nat.mul_div_cancel_left _ (by decide : 0 < 2)]

-- Every strictly increasing pair appears in the canonical enumeration.
theorem orderedPairs_complete {N : Nat} (p : OrderedPair N) : p ∈ orderedPairs N := by
  induction N with
  | zero => exact Fin.elim0 p.source
  | succ n ih =>
    simp only [orderedPairs, List.mem_append, List.mem_map, List.mem_finRange, true_and]
    by_cases hLast : p.target.val = n
    · right
      have hsLt : p.source.val < n := by have := p.ordered; omega
      refine ⟨⟨p.source.val, hsLt⟩, ?_⟩
      cases p with
      | mk s t ord =>
        have hs : (⟨s.val, hsLt⟩ : Fin n).castSucc = s := Fin.ext rfl
        have ht : Fin.last n = t := Fin.ext hLast.symm
        cases hs; cases ht; rfl
    · left
      have htLt : p.target.val < n := by
        have := p.target.isLt
        omega
      have hsLt : p.source.val < n := Nat.lt_trans p.ordered htLt
      refine ⟨⟨⟨p.source.val, hsLt⟩, ⟨p.target.val, htLt⟩, p.ordered⟩, ih _, ?_⟩
      cases p; rfl

-- Encode a list of ternary digits into `Fin (3 ^ digits.length)`.
def ternaryListCode : (digits : List (Fin 3)) → Fin (3 ^ digits.length)
  | [] => ⟨0, by decide⟩
  | d :: rest =>
    let tailCode := ternaryListCode rest
    ⟨d.val + 3 * tailCode.val, by
      have hd := d.isLt
      have ht := tailCode.isLt
      rw [List.length_cons, Nat.pow_succ, Nat.mul_comm (3 ^ rest.length)]
      omega⟩

private theorem ternaryListCode_injective :
    ∀ {a b : List (Fin 3)}, a.length = b.length →
      (ternaryListCode a).val = (ternaryListCode b).val → a = b
  | [], [], _, _ => rfl
  | _ :: _, [], h, _ => by simp at h
  | [], _ :: _, h, _ => by simp at h
  | da :: ra, db :: rb, hLen, hVal => by
    have hLen' : ra.length = rb.length := by simpa using hLen
    change da.val + 3 * (ternaryListCode ra).val = db.val + 3 * (ternaryListCode rb).val at hVal
    have hda := da.isLt
    have hdb := db.isLt
    have hDigit : da.val = db.val := by omega
    have hTail : (ternaryListCode ra).val = (ternaryListCode rb).val := by omega
    rw [Fin.ext hDigit, ternaryListCode_injective hLen' hTail]

-- Canonical forward and reverse off-diagonal edges of a strictly increasing pair.
def OrderedPair.forward {N : Nat} (p : OrderedPair N) : OffDiagonal N :=
  ⟨p.source, p.target, fun h => Nat.ne_of_gt p.ordered (congrArg Fin.val h)⟩

def OrderedPair.backward {N : Nat} (p : OrderedPair N) : OffDiagonal N :=
  ⟨p.target, p.source, fun h => Nat.ne_of_lt p.ordered (congrArg Fin.val h)⟩

-- Ternary state of an unordered pair under an asymmetric adjacency: 0 absent, 1 forward, 2 reverse.
def pairOrientationState {N : Nat} (adjacency : LoopFreeAdjacency N) (p : OrderedPair N) : Fin 3 :=
  if adjacency p.forward then ⟨1, by decide⟩
  else if adjacency p.backward then ⟨2, by decide⟩
  else ⟨0, by decide⟩

/-- Encode an asymmetric loop-free adjacency into `Fin (3 ^ (N * (N - 1) / 2))`. -/
def asymmetricAdjacencyCode (N : Nat) (adjacency : LoopFreeAdjacency N) :
    Fin (3 ^ (N * (N - 1) / 2)) :=
  let digits := (orderedPairs N).map (pairOrientationState adjacency)
  have hLen : digits.length = N * (N - 1) / 2 := by
    simp [digits, orderedPairs_length]
  Fin.cast (congrArg (3 ^ ·) hLen) (ternaryListCode digits)

theorem asymmetricAdjacencyCode_injective {N : Nat} {a b : LoopFreeAdjacency N}
    (ha : AsymmetricAdjacency a) (hb : AsymmetricAdjacency b)
    (equal : asymmetricAdjacencyCode N a = asymmetricAdjacencyCode N b) : a = b := by
  have hVal : (ternaryListCode ((orderedPairs N).map (pairOrientationState a))).val =
      (ternaryListCode ((orderedPairs N).map (pairOrientationState b))).val := by
    simpa [asymmetricAdjacencyCode] using congrArg Fin.val equal
  have hList : (orderedPairs N).map (pairOrientationState a) =
      (orderedPairs N).map (pairOrientationState b) :=
    ternaryListCode_injective (by simp) hVal
  have hPair : ∀ p : OrderedPair N, pairOrientationState a p = pairOrientationState b p := by
    intro p
    have hMem := orderedPairs_complete p
    have hEq : ∀ (xs : List (OrderedPair N)),
        xs.map (pairOrientationState a) = xs.map (pairOrientationState b) →
        ∀ x ∈ xs, pairOrientationState a x = pairOrientationState b x := by
      intro xs
      induction xs with
      | nil => intro _ _ h; cases h
      | cons y ys ih =>
        intro h x hx
        simp only [List.map_cons, List.cons.injEq] at h
        rcases List.mem_cons.1 hx with rfl | hTail
        · exact h.1
        · exact ih h.2 x hTail
    exact hEq (orderedPairs N) hList p hMem
  funext edge
  obtain ⟨u, v, hne⟩ := edge
  have hLtOrGt : u.val < v.val ∨ v.val < u.val := by
    have : v.val ≠ u.val := fun h => hne (Fin.ext h)
    omega
  rcases hLtOrGt with hlt | hgt
  · let p : OrderedPair N := ⟨u, v, hlt⟩
    have hEdge : (⟨u, v, hne⟩ : OffDiagonal N) = p.forward := rfl
    rw [hEdge]
    have hp := congrArg Fin.val (hPair p)
    unfold pairOrientationState at hp
    cases hau : a p.forward <;> cases hbu : b p.forward
    · rfl
    · simp only [hau, hbu, Bool.false_eq_true, ↓reduceIte] at hp
      split at hp <;> simp at hp
    · simp only [hau, hbu, Bool.false_eq_true, ↓reduceIte] at hp
      split at hp <;> simp at hp
    · rfl
  · let p : OrderedPair N := ⟨v, u, hgt⟩
    have hEdge : (⟨u, v, hne⟩ : OffDiagonal N) = p.backward := rfl
    rw [hEdge]
    have hp := congrArg Fin.val (hPair p)
    unfold pairOrientationState at hp
    cases hau : a p.backward <;> cases hbu : b p.backward
    · rfl
    · have hbRev : b p.forward = false := hb p.backward hbu
      simp only [hau, hbu, hbRev, Bool.false_eq_true, ↓reduceIte] at hp
      split at hp <;> simp at hp
    · have haRev : a p.forward = false := ha p.backward hau
      simp only [hau, hbu, haRev, Bool.false_eq_true, ↓reduceIte] at hp
      split at hp <;> simp at hp
    · rfl

-- Sum a natural quantity over the vertices or other indices of a finite type.
def finSum {n : Nat} (f : Fin n → Nat) : Nat := ((List.finRange n).map f).sum

end QBD
```

#### `QBD.Core.Timestamp` (`code/lean/QBD/Core/Timestamp.lean`)

```lean
module

public import QBD.Core.Walk

@[expose] public section

namespace QBD

universe u

/-- A directed adjacency table and the creation height at each coordinate. -/
structure TimestampedGraph (V : Type u) (Membership : Type := Bool) where
  E : Edge V → Membership
  H : Edge V → Nat

theorem TimestampedGraph.ext {V : Type u} {Membership : Type}
    {first second : TimestampedGraph V Membership}
    (adjacency : first.E = second.E) (heights : first.H = second.H) : first = second := by
  cases first
  cases second
  exact (TimestampedGraph.mk.injEq ..).mpr ⟨adjacency, heights⟩

def TimestampedGraph.toDiGraph {V : Type u} (G : TimestampedGraph V) : DiGraph V :=
  ⟨fun u v => G.E (u, v) = true⟩

abbrev TimestampedGraph.edges {V : Type u} (G : TimestampedGraph V) (e : Edge V) : Prop :=
  G.E e = true

abbrev TimestampedGraph.height {V : Type u} (G : TimestampedGraph V) : Edge V → Nat := G.H

@[simp] theorem TimestampedGraph.toDiGraph_adj {V : Type u} (G : TimestampedGraph V) (a b : V) :
    G.toDiGraph.Adj a b ↔ G.edges (a, b) := Iff.rfl

instance {V : Type u} (G : TimestampedGraph V) (a b : V) : Decidable (G.toDiGraph.Adj a b) :=
  inferInstanceAs (Decidable (G.E (a, b) = true))

def TimestampedGraph.ofOptionalHeights {V : Type u} (heightAt : Edge V → Option Nat) : TimestampedGraph V :=
  ⟨fun e => (heightAt e).isSome, fun e => (heightAt e).getD 0⟩

abbrev RelTimestampedGraph (V : Type u) := TimestampedGraph V Prop

abbrev RelTimestampedGraph.edges {V : Type u} (G : RelTimestampedGraph V) : Edge V → Prop := G.E

abbrev RelTimestampedGraph.height {V : Type u} (G : RelTimestampedGraph V) : Edge V → Nat := G.H

def TimestampedGraph.toRel {V : Type u} (G : TimestampedGraph V) : RelTimestampedGraph V :=
  ⟨G.edges, G.H⟩

@[simp] theorem TimestampedGraph.toRel_edges {V : Type u} (G : TimestampedGraph V) (e : Edge V) :
    G.toRel.edges e ↔ G.edges e := Iff.rfl

@[simp] theorem TimestampedGraph.toRel_height {V : Type u} (G : TimestampedGraph V) (e : Edge V) :
    G.toRel.height e = G.height e := rfl

/-- The heights increase across direct dependencies between occurrences. -/
def StrictCausalMonotonicity {Ω : Type u} (D : Ω → Ω → Prop) (h : Ω → Nat) : Prop :=
  ∀ ⦃ω η⦄, D ω η → h ω < h η

theorem StrictCausalMonotonicity.onReachable {Ω : Type u} {D : Ω → Ω → Prop} {h : Ω → Nat}
    (monotone : StrictCausalMonotonicity D h) : StrictCausalMonotonicity (Reachable D) h := by
  intro ω η path
  induction path with
  | single step => exact monotone step
  | tail _ step ih => exact Nat.lt_trans ih (monotone step)

theorem StrictCausalMonotonicity.dag {Ω : Type u} {D : Ω → Ω → Prop} {h : Ω → Nat}
    (monotone : StrictCausalMonotonicity D h) : (DiGraph.mk D).DAG :=
  fun ω loop => Nat.lt_irrefl (h ω) (monotone.onReachable loop)

variable {Ω : Type u}

-- An attained maximum among zero and the heights of the selected elements.
def AttainedHeightMaximum (selected : Ω → Prop) (h : Ω → Nat) (m : Nat) : Prop :=
  (∀ ω, selected ω → h ω ≤ m) ∧ (m = 0 ∨ ∃ ω, selected ω ∧ m = h ω)

/-- The maximum active incoming height, with zero included for a source without incoming edges. -/
def TimestampedGraph.incomingMaximum {N : Nat} (G : TimestampedGraph (Fin N)) (source : Fin N) : Nat :=
  (0 :: (inNeighbors G.E source).map (fun x => G.H (x, source))).max (by simp)

theorem TimestampedGraph.incomingMaximum_spec {N : Nat} (G : TimestampedGraph (Fin N))
    (source : Fin N) : AttainedHeightMaximum (fun x => G.E (x, source) = true)
      (fun x => G.H (x, source)) (G.incomingMaximum source) := by
  constructor
  · intro x incoming
    have listed : x ∈ inNeighbors G.E source := by simpa [inNeighbors] using incoming
    have listedHeight : G.H (x, source) ∈ (inNeighbors G.E source).map (fun y => G.H (y, source)) :=
      List.mem_map.2 ⟨x, listed, rfl⟩
    have heightListed := List.mem_cons_of_mem 0 listedHeight
    exact List.le_max_of_mem heightListed
  · have member : G.incomingMaximum source ∈ 0 :: (inNeighbors G.E source).map (fun x => G.H (x, source)) :=
      List.max_mem _
    rcases List.mem_cons.1 member with zero | heightListed
    · exact Or.inl zero
    · obtain ⟨x, listed, height⟩ := List.mem_map.1 heightListed
      exact Or.inr ⟨x, by simpa [inNeighbors] using listed, height.symm⟩

-- The shifted attained maximum at a later creation occurrence.
def ShiftedSourceMaximum (D : Ω → Ω → Prop) (h : Ω → Nat) (η : Ω) : Prop :=
  (1 ≤ h η ∧ ∀ ω, D ω η → h ω + 1 ≤ h η) ∧
  (h η = 1 ∨ ∃ ω, D ω η ∧ h η = h ω + 1)

-- The birth conditions on direct dependencies between creation occurrences.
structure CausalBirthRules (birth : Ω → Nat) (D : Ω → Ω → Prop) : Prop where
  initial_no_predecessors : ∀ η, birth η = 0 → ∀ ω, ¬ D ω η
  predecessor_earlier : ∀ {ω η}, D ω η → birth ω < birth η

-- Zero initialization and the source-maximum recurrence at later births.
def SourceMaximumHeight (birth : Ω → Nat) (D : Ω → Ω → Prop) (h : Ω → Nat) : Prop :=
  (∀ η, birth η = 0 → h η = 0) ∧
  (∀ η, 0 < birth η → ShiftedSourceMaximum D h η)

-- The later-birth floor and direct dependency bounds on a natural labeling.
def AdmissibleLabeling (birth : Ω → Nat) (D : Ω → Ω → Prop) (c : Ω → Nat) : Prop :=
  (∀ η, 0 < birth η → 1 ≤ c η) ∧ (∀ ω η, D ω η → c ω + 1 ≤ c η)

-- An admissible labeling bounded above pointwise by every admissible labeling.
def PointwiseLeastAdmissible (birth : Ω → Nat) (D : Ω → Ω → Prop) (h : Ω → Nat) : Prop :=
  AdmissibleLabeling birth D h ∧ ∀ c, AdmissibleLabeling birth D c → ∀ η, h η ≤ c η

-- The unshifted and shifted source-maximum specifications are equivalent.
/-- Adding one to an attained maximum with floor zero gives exactly the attained maximum
    of successor heights with floor one. Subtracting one recovers the original maximum. -/
theorem source_max_shifted_iff (D : Ω → Ω → Prop) (h : Ω → Nat) (η : Ω) :
    (∃ m, AttainedHeightMaximum (fun ω => D ω η) h m ∧ h η = 1 + m) ↔
    ShiftedSourceMaximum D h η := by
  constructor
  · intro ⟨m, ⟨bounds, attained⟩, recurrence⟩
    rw [Nat.add_comm 1 m] at recurrence
    refine ⟨⟨?_, ?_⟩, ?_⟩
    · rw [recurrence]
      exact Nat.succ_le_succ (Nat.zero_le m)
    · intro ω predecessor
      rw [recurrence]
      exact Nat.succ_le_succ (bounds ω predecessor)
    · rcases attained with zero | ⟨ω, predecessor, equal⟩
      · exact Or.inl (recurrence.trans (congrArg (· + 1) zero))
      · exact Or.inr ⟨ω, predecessor, recurrence.trans (congrArg (· + 1) equal)⟩
  · intro ⟨⟨floor, bounds⟩, attained⟩
    have recurrence : h η = (h η - 1) + 1 := (Nat.sub_add_cancel floor).symm
    refine ⟨h η - 1, ⟨?_, ?_⟩, recurrence.trans (Nat.add_comm _ _)⟩
    · intro ω predecessor
      have bound := bounds ω predecessor
      rw [recurrence] at bound
      exact Nat.le_of_succ_le_succ bound
    · rcases attained with one | ⟨ω, predecessor, equal⟩
      · exact Or.inl (congrArg (· - 1) one)
      · exact Or.inr ⟨ω, predecessor, (congrArg (· - 1) equal).trans (Nat.add_sub_cancel _ _)⟩

-- The source-maximum height is admissible.
/-- The shifted recurrence supplies the later-birth floor and every direct dependency bound. -/
theorem source_max_is_admissible {birth : Ω → Nat} {D : Ω → Ω → Prop} {h : Ω → Nat}
    (birthRules : CausalBirthRules birth D) (source : SourceMaximumHeight birth D h) :
    AdmissibleLabeling birth D h := by
  constructor
  · intro η later
    exact (source.2 η later).1.1
  · intro ω η predecessor
    rcases Nat.eq_zero_or_pos (birth η) with initial | later
    · exact False.elim (birthRules.initial_no_predecessors η initial ω predecessor)
    · exact (source.2 η later).1.2 ω predecessor

end QBD
```

#### `QBD.Core` (`code/lean/QBD/Core.lean`)

```lean
module

public import QBD.Core.Graph
public import QBD.Core.Walk
public import QBD.Core.EdgePath
public import QBD.Core.Finite
public import QBD.Core.Timestamp
```

#### `QBD.Ch06.Defs` (`code/lean/QBD/Ch06/Defs.lean`)

```lean
module

public import QBD.Core

@[expose] public section

namespace QBD.Ch06

/-- Signed adjacent Artin generators on `n` strands. -/
structure Crossing (n : Nat) where
  index : Fin (n - 1)
  positive : Bool
  deriving DecidableEq, Repr

def Crossing.inverse (g : Crossing n) : Crossing n :=
  ⟨g.index, !g.positive⟩

def Crossing.sign (g : Crossing n) : Int := if g.positive then 1 else -1

abbrev BraidWord (n : Nat) := List (Crossing n)

def generator (i : Fin (n - 1)) : Crossing n := ⟨i, true⟩

/-- Artin equivalence, with every relation allowed inside a word. -/
inductive BraidEquiv : BraidWord n → BraidWord n → Prop where
  | refl (word) : BraidEquiv word word
  | symm : BraidEquiv a b → BraidEquiv b a
  | trans : BraidEquiv a b → BraidEquiv b c → BraidEquiv a c
  | cons (g) : BraidEquiv a b → BraidEquiv (g :: a) (g :: b)
  | cancel (g) (tail) : BraidEquiv (g :: g.inverse :: tail) tail
  | braid (i j : Fin (n - 1)) (adjacent : i.val + 1 = j.val) (tail) :
      BraidEquiv (generator i :: generator j :: generator i :: tail)
        (generator j :: generator i :: generator j :: tail)
  | commute (i j : Fin (n - 1)) (apart : i.val + 1 < j.val) (tail) :
      BraidEquiv (generator i :: generator j :: tail) (generator j :: generator i :: tail)

/-- The Artin presentation of the braid group. -/
def ArtinBraid (n : Nat) := Quot (@BraidEquiv n)

def writhe : BraidWord n → Int
  | [] => 0
  | g :: tail => g.sign + writhe tail

/-- §6.2.1. A three-strand braid diagram with integer framing on the input ribbons. -/
structure TripartiteBraid where
  word : BraidWord 3
  twist : Fin 3 → Int

def TripartiteBraid.braid (b : TripartiteBraid) : ArtinBraid 3 := Quot.mk _ b.word

def TripartiteBraid.diagramWrithe (b : TripartiteBraid) : Int := writhe b.word

/-- The crossing number in the Artin presentation, expressed as a minimum predicate. -/
def IsMinimalCrossingDiagram (word : BraidWord n) : Prop :=
  ∀ other, BraidEquiv word other → word.length ≤ other.length

/-- §6.3.1. Crossing complexity evaluated at a minimal crossing count. -/
def CrossingComplexity (unitCost minimalCrossings : Nat) : Nat :=
  unitCost * minimalCrossings

/-- §6.3.2. Exact torsional complexity in an integral writhe coordinate. -/
def TorsionalComplexity (unitCost : Nat) (w : Int) : Nat :=
  unitCost * w.natAbs ^ 2

/-- A finite directed edge set, represented by a duplicate-free list. -/
structure TaskGraph (V : Type) where
  edges : List (Edge V)
  distinct : edges.Nodup

def TaskGraph.toDiGraph (G : TaskGraph V) : DiGraph V :=
  ⟨fun u v => (u, v) ∈ G.edges⟩

def TaskGraph.add (G : TaskGraph V) (e : Edge V) (fresh : e ∉ G.edges) : TaskGraph V :=
  ⟨e :: G.edges, List.nodup_cons.mpr ⟨fresh, G.distinct⟩⟩

def TaskGraph.delete [DecidableEq V] (G : TaskGraph V) (e : Edge V) : TaskGraph V :=
  ⟨G.edges.erase e, G.distinct.erase e⟩

/-- A legal addition excludes loops and an existing directed channel of length one or two. -/
structure LegalAdd (G : TaskGraph V) (e : Edge V) : Prop where
  notLoop : e.1 ≠ e.2
  fresh : e ∉ G.edges
  noTwoPath : ¬ ∃ w, G.toDiGraph.TwoPath e.1 w e.2

inductive Task [DecidableEq V] : TaskGraph V → TaskGraph V → Type where
  | add {G : TaskGraph V} (e) (legal : LegalAdd G e) : Task G (G.add e legal.fresh)
  | del {G : TaskGraph V} (e) (present : e ∈ G.edges) : Task G (G.delete e)

def Task.edge [DecidableEq V] {G H : TaskGraph V} : Task G H → Edge V
  | .add e _ | .del e _ => e

/-- The supplied footprint may include read sites as well as modified endpoints. -/
def Task.HorizonSupported [DecidableEq V] {G H : TaskGraph V}
    (dist : V → V → Nat) (radius : Nat) (footprint : V → Prop) (task : Task G H) : Prop :=
  footprint task.edge.1 ∧ footprint task.edge.2 ∧
    ∀ v, footprint v → dist task.edge.1 v ≤ radius ∨ dist task.edge.2 v ≤ radius

inductive TaskWord [DecidableEq V] : TaskGraph V → TaskGraph V → Type where
  | nil (G) : TaskWord G G
  | cons : Task G H → TaskWord H K → TaskWord G K

def Task.isAddition [DecidableEq V] {G H : TaskGraph V} : Task G H → Bool
  | .add .. => true
  | .del .. => false

def TaskWord.additions [DecidableEq V] {G H : TaskGraph V} : TaskWord G H → Nat
  | .nil _ => 0
  | .cons t tail => tail.additions + t.isAddition.toNat

def TaskWord.deletions [DecidableEq V] {G H : TaskGraph V} : TaskWord G H → Nat
  | .nil _ => 0
  | .cons t tail => tail.deletions + (!t.isAddition).toNat

def TaskWord.Respects [DecidableEq V] {G H : TaskGraph V}
    (allowed : ∀ {G H : TaskGraph V}, Task G H → Prop) : TaskWord G H → Prop
  | .nil _ => True
  | .cons t tail => allowed t ∧ tail.Respects allowed

/-- §6.1.1. A legal, horizon-supported rewrite to a simpler configuration, preserving
the registered invariant. The caller supplies the graph realization of the invariant
and the predicate selecting vacuum representatives. -/
def LocalReducibility [DecidableEq V] {I : Type}
    (horizon : ∀ {G H : TaskGraph V}, Task G H → Prop)
    (invariant : TaskGraph V → I) (vacuum : TaskGraph V → Prop)
    (cycleCount : TaskGraph V → Nat) (G : TaskGraph V) : Prop :=
  ∃ (H : TaskGraph V) (word : TaskWord G H), word.Respects horizon ∧
    (H.edges.length < G.edges.length ∨ cycleCount H < cycleCount G) ∧
    invariant H = invariant G ∧ vacuum H

/-- §6.4.1. A linear lower bound on admitted unwinding costs above the horizon. -/
def LinearBarrier {Path : Type} (admitted : Path → Prop) (cost : Path → Nat)
    (scale complexity horizon : Nat) : Prop :=
  0 < scale ∧ horizon < scale * complexity ∧
    ∀ p, admitted p → scale * complexity ≤ cost p

end QBD.Ch06
```

#### `QBD.Ch07.Defs` (`code/lean/QBD/Ch07/Defs.lean`)

```lean
module

public import QBD.Ch06.Defs

@[expose] public section

namespace QBD.Ch07

/-- §7.1.1. Eigenvalue of a Pauli Z factor on a computational basis bit. -/
def pauliSign (bit : Bool) : Int := if bit then -1 else 1

/-- §7.1.1. Diagonal eigenvalue of the product of rung checks. -/
def spinSign (rungs : List Bool) : Int := (rungs.map pauliSign).prod

/-- §7.3.1. Signed integral labels of the three input ribbons. -/
abbrev WritheVector := Fin 3 → Int

def totalWrithe (w : WritheVector) : Int := w 0 + w 1 + w 2

/-- §7.3.2. Parity of an individual integer label. -/
def ribbonParity (w : WritheVector) (i : Fin 3) : Int :=
  pauliSign (decide (w i % 2 = 1))

def uniform (k : Int) : WritheVector := fun _ => k

def writheComplexity (w : WritheVector) : Nat :=
  (w 0).natAbs + (w 1).natAbs + (w 2).natAbs

/-- §7.4.1. Geometric quanta counted once in the registered configuration. -/
def informationalInertia (quanta : List Cycle) : Nat := quanta.length

/-- Registered supports with private cycles and cycles shared by exactly one pair.
The registration law makes each cycle identifier unique in the combined support. -/
structure RegisteredSupport (Cycle : Type) where
  private₀ : List Cycle
  private₁ : List Cycle
  private₂ : List Cycle
  shared₀₁ : List Cycle
  shared₀₂ : List Cycle
  shared₁₂ : List Cycle
  unique : (private₀ ++ private₁ ++ private₂ ++ shared₀₁ ++ shared₀₂ ++ shared₁₂).Nodup

def RegisteredSupport.combined (s : RegisteredSupport Cycle) : List Cycle :=
  s.private₀ ++ s.private₁ ++ s.private₂ ++ s.shared₀₁ ++ s.shared₀₂ ++ s.shared₁₂

def RegisteredSupport.isolated (s : RegisteredSupport Cycle) (i : Fin 3) : List Cycle :=
  if i = 0 then s.private₀ ++ s.shared₀₁ ++ s.shared₀₂
  else if i = 1 then s.private₁ ++ s.shared₀₁ ++ s.shared₁₂
  else s.private₂ ++ s.shared₀₂ ++ s.shared₁₂

def RegisteredSupport.savings (s : RegisteredSupport Cycle) : Nat :=
  s.shared₀₁.length + s.shared₀₂.length + s.shared₁₂.length

end QBD.Ch07
```

#### `QBD.Ch06.BraidAlgebra` (`code/lean/QBD/Ch06/BraidAlgebra.lean`)

```lean
module

public import QBD.Ch06.Defs

@[expose] public section

namespace QBD.Ch06

@[simp] theorem Crossing.inverse_inverse (g : Crossing n) : g.inverse.inverse = g := by
  cases g with | mk i p => cases p <;> rfl

@[simp] theorem Crossing.inverse_sign (g : Crossing n) : g.inverse.sign = -g.sign := by
  cases g with | mk i p => cases p <;> rfl

theorem BraidEquiv.append_right {a b : BraidWord n} (h : BraidEquiv a b) (suffix : BraidWord n) :
    BraidEquiv (a ++ suffix) (b ++ suffix) := by
  induction h with
  | refl => exact .refl _
  | symm _ ih => exact .symm ih
  | trans _ _ ih₁ ih₂ => exact .trans ih₁ ih₂
  | cons g _ ih => exact .cons g ih
  | cancel g tail => exact .cancel g (tail ++ suffix)
  | braid i j h tail => exact .braid i j h (tail ++ suffix)
  | commute i j h tail => exact .commute i j h (tail ++ suffix)

theorem BraidEquiv.append_left {a b : BraidWord n} (h : BraidEquiv a b) (head : BraidWord n) :
    BraidEquiv (head ++ a) (head ++ b) := by
  induction head with
  | nil => exact h
  | cons g _ ih => exact .cons g ih

theorem writhe_append (a b : BraidWord n) : writhe (a ++ b) = writhe a + writhe b := by
  induction a with
  | nil => simp [writhe]
  | cons g _ ih => simp [writhe, ih, Int.add_assoc]

theorem BraidEquiv.writhe_eq (h : BraidEquiv a b) : writhe a = writhe b := by
  induction h with
  | refl => rfl
  | symm _ ih => exact ih.symm
  | trans _ _ ih₁ ih₂ => exact ih₁.trans ih₂
  | cons g _ ih => simp [writhe, ih]
  | cancel g tail => simp [writhe]; omega
  | braid | commute => rfl

def s1 : Crossing 3 := generator 0
def s2 : Crossing 3 := generator 1

/-- The undirected edge between adjacent strand positions used by a crossing in the word. -/
def StrandAdjacent (word : BraidWord n) (i j : Fin n) : Prop :=
  ∃ g ∈ word, (i.val = g.index.val ∧ j.val = g.index.val + 1) ∨
    (j.val = g.index.val ∧ i.val = g.index.val + 1)

def StrandConnected (word : BraidWord n) : Prop :=
  ∀ i j : Fin n, i = j ∨ QBD.Reachable (StrandAdjacent word) i j

private theorem cut_has_crossing {word : BraidWord n} (connected : StrandConnected word)
    (cut : Fin (n - 1)) : cut ∈ word.map Crossing.index := by
  apply Decidable.byContradiction
  intro absent
  have cutBound := cut.isLt
  let left : Fin n := ⟨cut.val, by omega⟩
  let right : Fin n := ⟨cut.val + 1, by omega⟩
  have preserves {i j : Fin n} (h : StrandAdjacent word i j) :
      i.val ≤ cut.val ↔ j.val ≤ cut.val := by
    obtain ⟨g, hg, endpoints⟩ := h
    have different : g.index.val ≠ cut.val := by
      intro he
      exact absent (List.mem_map.mpr ⟨g, hg, Fin.ext he⟩)
    rcases endpoints with ⟨hi, hj⟩ | ⟨hj, hi⟩ <;> omega
  obtain same | path := connected left right
  · have hv := congrArg Fin.val same
    dsimp [left, right] at hv
    omega
  · have reachPreserves {i j : Fin n} (path : QBD.Reachable (StrandAdjacent word) i j) :
        i.val ≤ cut.val ↔ j.val ≤ cut.val := by
      induction path with
      | single h => exact preserves h
      | tail _ h ih => exact ih.trans (preserves h)
    have impossible := (reachPreserves path).mp (Nat.le_refl cut.val)
    change cut.val + 1 ≤ cut.val at impossible
    omega

/-- Every cut between consecutive strands must be crossed at least once. -/
theorem strand_connected_crossing_lower_bound {word : BraidWord n}
    (connected : StrandConnected word) : n - 1 ≤ word.length := by
  have subset : List.finRange (n - 1) ⊆ word.map Crossing.index :=
    fun cut _ => cut_has_crossing connected cut
  simpa using (List.nodup_finRange (n - 1)).length_le_of_subset subset

private theorem fin_three_cases (i : Fin 3) : i = 0 ∨ i = 1 ∨ i = 2 := by
  have bound := i.isLt
  have casesI : i.val = 0 ∨ i.val = 1 ∨ i.val = 2 := by omega
  rcases casesI with h | h | h
  · exact .inl (Fin.ext h)
  · exact .inr (.inl (Fin.ext h))
  · exact .inr (.inr (Fin.ext h))

theorem tripartite_reference_connected :
    StrandConnected [s1, s2] ∧ ([s1, s2] : BraidWord 3).length = 3 - 1 := by
  refine ⟨?_, rfl⟩
  have e01 : StrandAdjacent [s1, s2] 0 1 := ⟨s1, by simp, .inl ⟨rfl, rfl⟩⟩
  have e10 : StrandAdjacent [s1, s2] 1 0 := ⟨s1, by simp, .inr ⟨rfl, rfl⟩⟩
  have e12 : StrandAdjacent [s1, s2] 1 2 := ⟨s2, by simp, .inl ⟨rfl, rfl⟩⟩
  have e21 : StrandAdjacent [s1, s2] 2 1 := ⟨s2, by simp, .inr ⟨rfl, rfl⟩⟩
  intro i j
  rcases fin_three_cases i with rfl | rfl | rfl <;>
    rcases fin_three_cases j with rfl | rfl | rfl
  · exact .inl rfl
  · exact .inr (.single e01)
  · exact .inr (.tail (.single e01) e12)
  · exact .inr (.single e10)
  · exact .inl rfl
  · exact .inr (.single e12)
  · exact .inr (.tail (.single e21) e10)
  · exact .inr (.single e21)
  · exact .inl rfl

theorem connected_crossing_cost_gap {word : BraidWord n} {unitCost : Nat}
    (higher : 4 ≤ n) (connected : StrandConnected word) (costPos : 0 < unitCost) :
    CrossingComplexity unitCost 2 < CrossingComplexity unitCost word.length := by
  have count := strand_connected_crossing_lower_bound connected
  exact Nat.mul_lt_mul_of_pos_left (by omega) costPos

namespace ArtinBraid

def ofWord (word : BraidWord n) : ArtinBraid n := Quot.mk _ word

def mul (a b : ArtinBraid n) : ArtinBraid n :=
  Quot.liftOn a
    (fun x => Quot.liftOn b (fun y => ofWord (x ++ y))
      (fun _ _ h => Quot.sound (h.append_left x)))
    (fun _ _ h => Quot.inductionOn b fun z => Quot.sound (h.append_right z))

instance : Mul (ArtinBraid n) := ⟨mul⟩
instance : One (ArtinBraid n) := ⟨ofWord []⟩

def exponentSum (b : ArtinBraid n) : Int := Quot.liftOn b writhe fun _ _ h => h.writhe_eq

theorem mul_assoc (a b c : ArtinBraid n) : (a * b) * c = a * (b * c) := by
  induction a using Quot.inductionOn with | _ a =>
    induction b using Quot.inductionOn with | _ b =>
      induction c using Quot.inductionOn with | _ c =>
        exact congrArg ofWord (List.append_assoc a b c)

theorem one_mul (b : ArtinBraid n) : 1 * b = b := by
  exact Quot.inductionOn b fun _ => rfl

theorem mul_one (b : ArtinBraid n) : b * 1 = b := by
  exact Quot.inductionOn b fun w => congrArg ofWord (List.append_nil w)

def IsAbelian (n : Nat) : Prop := ∀ a b : ArtinBraid n, a * b = b * a

/-- An inverse representative cancels from the middle out. -/
theorem cancel_reverse (word : BraidWord n) :
    BraidEquiv ((word.reverse.map Crossing.inverse) ++ word) [] := by
  induction word with
  | nil => exact .refl _
  | cons g tail ih =>
    simp only [List.reverse_cons, List.map_append, List.map_cons, List.map_nil, List.append_assoc]
    have cancel : BraidEquiv (g.inverse :: g :: tail) tail := by
      simpa only [Crossing.inverse_inverse] using BraidEquiv.cancel g.inverse tail
    exact .trans (cancel.append_left _) ih

/-- Multiplication has a left and a right inverse for every braid class. -/
theorem exists_inverse (b : ArtinBraid n) : ∃ c, c * b = 1 ∧ b * c = 1 := by
  induction b using Quot.inductionOn with | _ w =>
    refine ⟨ofWord (w.reverse.map Crossing.inverse), Quot.sound (cancel_reverse w), ?_⟩
    have h := cancel_reverse (w.reverse.map Crossing.inverse)
    simp [List.map_reverse, List.map_map, Function.comp_def] at h
    exact Quot.sound (by simpa [List.map_reverse] using h)

end ArtinBraid

end QBD.Ch06

#print axioms QBD.Ch06.strand_connected_crossing_lower_bound
#print axioms QBD.Ch06.tripartite_reference_connected
#print axioms QBD.Ch06.connected_crossing_cost_gap
```

#### `QBD.Ch06.L6_1_3_ReducibilityOfTrivialTopologies` (`code/lean/QBD/Ch06/L6_1_3_ReducibilityOfTrivialTopologies.lean`)

```lean
module

public import QBD.Ch06.BraidAlgebra

@[expose] public section

namespace QBD.Ch06

inductive ReidLetter where
  | typeI_restorative | typeII_reducing | typeIII_slide

inductive TaskKind where
  | del | add_then_del

def phi : ReidLetter → TaskKind
  | .typeI_restorative | .typeII_reducing => .del
  | .typeIII_slide => .add_then_del

def reid_to_braid : ReidLetter → BraidWord 3
  | .typeI_restorative => [s1, s1.inverse]
  | .typeII_reducing => [s2, s2.inverse]
  | .typeIII_slide => [s1, s2, s1]

theorem artin_braid_relation : BraidEquiv [s1, s2, s1] [s2, s1, s2] :=
  .braid 0 1 (by decide) []

theorem typeI_is_trivial_braid : BraidEquiv (reid_to_braid .typeI_restorative) [] :=
  .cancel s1 []

theorem typeIII_realizes_braid_relation :
    BraidEquiv (reid_to_braid .typeIII_slide) [s2, s1, s2] :=
  artin_braid_relation

/-- Both the legacy edge-list deletion and legal graph-set deletion remove one entry. -/
theorem erase_length_add_one {V : Type} [DecidableEq V] (edges : List (Edge V))
    (e : Edge V) (present : e ∈ edges) : (edges.erase e).length + 1 = edges.length := by
  have h := List.length_erase_of_mem present
  have hp := List.length_pos_of_mem present
  omega

/-- A present edge can be deleted with strict decrease, also on legacy edge lists. -/
theorem del_decreases_complexity {V : Type} [DecidableEq V] (edges : List (Edge V))
    (e : Edge V) (present : e ∈ edges) : (edges.erase e).length < edges.length := by
  have h := erase_length_add_one edges e present
  omega

private theorem task_balance {V : Type} [DecidableEq V] {G H : TaskGraph V}
    (task : Task G H) :
    (H.edges.length : Int) - (G.edges.length : Int) =
      (task.isAddition.toNat : Int) - ((!task.isAddition).toNat : Int) := by
  cases task with
  | add => simp [Task.isAddition, TaskGraph.add]; omega
  | del e present =>
    have h := erase_length_add_one _ e present
    simp [Task.isAddition, TaskGraph.delete]
    omega

/-- §6.1.3. Exact edge-count balance for any word of certified elementary tasks. -/
theorem certified_edge_balance {V : Type} [DecidableEq V] {G H : TaskGraph V}
    (word : TaskWord G H) :
    (H.edges.length : Int) - (G.edges.length : Int) =
      (word.additions : Int) - (word.deletions : Int) := by
  induction word with
  | nil => simp [TaskWord.additions, TaskWord.deletions]
  | cons task tail ih =>
    have h := task_balance task
    simp only [TaskWord.additions, TaskWord.deletions, Int.natCast_add]
    omega

theorem certified_slide_neutral {V : Type} [DecidableEq V] (G : TaskGraph V)
    (e f : Edge V) (legal : LegalAdd G e) (present : f ∈ (G.add e legal.fresh).edges) :
    ((G.add e legal.fresh).delete f).edges.length = G.edges.length := by
  have h := erase_length_add_one _ f present
  simp [TaskGraph.add, TaskGraph.delete] at *
  omega

def emptyTaskGraph (V : Type) : TaskGraph V := ⟨[], List.nodup_nil⟩

/-- Delete the head edge at each step. Its membership certifies the deletion. -/
def deleteAllEdges {V : Type} [DecidableEq V] (G : TaskGraph V) :
    TaskWord G (emptyTaskGraph V) :=
  match G with
  | ⟨[], _⟩ => .nil _
  | ⟨e :: tail, distinct⟩ => by
    have present : e ∈ (e :: tail) := List.mem_cons_self
    have step := Task.del (G := ⟨e :: tail, distinct⟩) e present
    have deleted : (TaskGraph.mk (e :: tail) distinct).delete e =
        ⟨tail, (List.nodup_cons.mp distinct).2⟩ := by
      simp [TaskGraph.delete]
    exact .cons (deleted ▸ step) (deleteAllEdges ⟨tail, (List.nodup_cons.mp distinct).2⟩)
termination_by G.edges.length

private theorem deleteAllEdges_respects {V : Type} [DecidableEq V] (G : TaskGraph V)
    (allowed : ∀ {A B : TaskGraph V}, Task A B → Prop)
    (allowsDeletion : ∀ {A : TaskGraph V} e (present : e ∈ A.edges), allowed (.del e present)) :
    (deleteAllEdges G).Respects allowed := by
  cases G with
  | mk edges distinct =>
    induction edges with
    | nil => simp [deleteAllEdges, TaskWord.Respects]
    | cons e tail ih =>
      rw [deleteAllEdges]
      simp only [TaskWord.Respects]
      constructor
      · have transport {A B C : TaskGraph V} (eq : B = C) (t : Task A B)
            (ht : allowed t) : allowed (eq ▸ t) := by
          cases eq
          exact ht
        exact transport _ _ (allowsDeletion _ _)
      · exact ih _

/-- In a trivial sector, deletion alone witnesses reducibility to the empty graph. -/
theorem locally_reducible_by_deletion {V I : Type} [DecidableEq V] (G : TaskGraph V)
    (nonempty : G.edges ≠ []) (horizon : ∀ {A B : TaskGraph V}, Task A B → Prop)
    (allowsDeletion : ∀ {A : TaskGraph V} e (present : e ∈ A.edges), horizon (.del e present))
    (invariant : TaskGraph V → I) (trivial : invariant (emptyTaskGraph V) = invariant G)
    (cycles : TaskGraph V → Nat) :
    LocalReducibility horizon invariant (· = emptyTaskGraph V) cycles G :=
  ⟨emptyTaskGraph V, deleteAllEdges G, deleteAllEdges_respects G horizon allowsDeletion,
    .inl (List.length_pos_iff.mpr nonempty), trivial, rfl⟩

/-- For trivial edge-only configurations, each deletion has an endpoint-only
footprint at radius zero and the registered invariant is constant. -/
theorem edge_only_locally_reducible {V : Type} [DecidableEq V] (G : TaskGraph V)
    (nonempty : G.edges ≠ []) (dist : V → V → Nat) (self : ∀ v, dist v v = 0) :
    LocalReducibility
      (fun t => t.HorizonSupported dist 0 (fun v => v = t.edge.1 ∨ v = t.edge.2))
      (fun _ => ()) (· = emptyTaskGraph V) (fun _ => 0) G := by
  apply locally_reducible_by_deletion G nonempty _ _ _ rfl
  intro A e present
  change (e.1 = e.1 ∨ e.1 = e.2) ∧ (e.2 = e.1 ∨ e.2 = e.2) ∧
    ∀ v, (v = e.1 ∨ v = e.2) → dist e.1 v ≤ 0 ∨ dist e.2 v ≤ 0
  refine ⟨.inl rfl, .inr rfl, ?_⟩
  intro v h
  rcases h with rfl | rfl
  · exact .inl (Nat.le_of_eq (self _))
  · exact .inr (Nat.le_of_eq (self _))

theorem cancelling_pair_reduces {n : Nat} (g : Crossing n) :
    BraidEquiv [g, g.inverse] [] := .cancel g []

-- §6.1.3.2 fixture: Type II digon (direct edge plus length-2 path).
def fixtureDigon : TaskGraph (Fin 4) :=
  ⟨[(0, 1), (0, 2), (2, 1)], by decide⟩

/-- Deleting the redundant direct edge strictly reduces the Type II digon. -/
theorem fixtureDigon_del_reduces :
    (0, 1) ∈ fixtureDigon.edges ∧
      (fixtureDigon.delete (0, 1)).edges.length < fixtureDigon.edges.length :=
  ⟨by decide, del_decreases_complexity fixtureDigon.edges (0, 1) (by decide)⟩

-- §6.1.3.2 fixture: Type II double path (two length-2 paths 0→1→3 and 0→2→3).
def fixtureDoublePath : TaskGraph (Fin 4) :=
  ⟨[(0, 1), (1, 3), (0, 2), (2, 3)], by decide⟩

/-- Deleting the first edge of one parallel path strictly reduces the double path. -/
theorem fixtureDoublePath_del_reduces :
    (0, 1) ∈ fixtureDoublePath.edges ∧
      (fixtureDoublePath.delete (0, 1)).edges.length < fixtureDoublePath.edges.length :=
  ⟨by decide, del_decreases_complexity fixtureDoublePath.edges (0, 1) (by decide)⟩

-- §6.1.3.2 fixture: Type III slide base path (0→1→2).
def fixtureSlidePath : TaskGraph (Fin 4) :=
  ⟨[(0, 1), (1, 2)], by decide⟩

/-- Closing the 2-path 0→1→2 with (2, 0) satisfies PUC legality. -/
theorem fixtureSlidePath_legal_add : LegalAdd fixtureSlidePath (2, 0) where
  notLoop := by decide
  fresh := by decide
  noTwoPath := by
    rintro ⟨w, _, _, _, h2w, _⟩
    simp [TaskGraph.toDiGraph, fixtureSlidePath] at h2w

/-- The Type III slide add (2, 0) then delete (0, 1) preserves edge complexity. -/
theorem fixtureSlidePath_slide_neutral :
    ((fixtureSlidePath.add (2, 0) fixtureSlidePath_legal_add.fresh).delete (0, 1)).edges.length =
      fixtureSlidePath.edges.length :=
  certified_slide_neutral fixtureSlidePath (2, 0) (0, 1) fixtureSlidePath_legal_add (by decide)

-- §6.1.3.2 fixture: single edge used to test self-loop rejection.
def fixtureSingleEdge : TaskGraph (Fin 4) :=
  ⟨[(0, 1)], by decide⟩

/-- A self-loop (0, 0) is rejected by `LegalAdd`. -/
theorem fixtureSelfLoop_rejected : ¬ LegalAdd fixtureSingleEdge (0, 0) :=
  fun h => h.notLoop rfl

-- §6.1.3.2 fixture: isolated directed 3-cycle (0→1→2→0).
def fixtureThreeCycle : TaskGraph (Fin 4) :=
  ⟨[(0, 1), (1, 2), (2, 0)], by decide⟩

/-- Deleting any edge of the isolated 3-cycle is legal and strictly reduces complexity. -/
theorem fixtureThreeCycle_del_reduces (e : Edge (Fin 4)) (he : e ∈ fixtureThreeCycle.edges) :
    (fixtureThreeCycle.delete e).edges.length < fixtureThreeCycle.edges.length :=
  del_decreases_complexity fixtureThreeCycle.edges e he

/-- Analytic Bernoulli survival bound: after 40 steps at Q_del = 1/2, survival is below 10^(-12). -/
theorem three_cycle_survival_bound_40 : 10 ^ 12 < 2 ^ 40 := by
  have h1 : 10 ^ 3 < 2 ^ 10 := by decide
  have h2 : (10 ^ 3) ^ 2 < (2 ^ 10) ^ 2 := by
    change 10 ^ 3 * 10 ^ 3 < 2 ^ 10 * 2 ^ 10
    exact Nat.mul_lt_mul_of_lt_of_lt h1 h1
  have h4 : ((10 ^ 3) ^ 2) ^ 2 < ((2 ^ 10) ^ 2) ^ 2 := by
    change (10 ^ 3) ^ 2 * (10 ^ 3) ^ 2 < (2 ^ 10) ^ 2 * (2 ^ 10) ^ 2
    exact Nat.mul_lt_mul_of_lt_of_lt h2 h2
  calc
    10 ^ 12 = ((10 ^ 3) ^ 2) ^ 2 := by simp
    _ < ((2 ^ 10) ^ 2) ^ 2 := h4
    _ = 2 ^ 40 := by simp

end QBD.Ch06

#print axioms QBD.Ch06.edge_only_locally_reducible
#print axioms QBD.Ch06.del_decreases_complexity
#print axioms QBD.Ch06.certified_edge_balance
#print axioms QBD.Ch06.locally_reducible_by_deletion
#print axioms QBD.Ch06.cancelling_pair_reduces
#print axioms QBD.Ch06.three_cycle_survival_bound_40
```

#### `QBD.Ch06.ThreeStrand` (`code/lean/QBD/Ch06/ThreeStrand.lean`)

```lean
module

public import QBD.Ch06.L6_1_3_ReducibilityOfTrivialTopologies

@[expose] public section

namespace QBD.Ch06

def swap (i x : Nat) : Nat :=
  if x = i then i + 1 else if x = i + 1 then i else x

private theorem swap_twice (i x : Nat) : swap i (swap i x) = x := by
  by_cases hx : x = i
  · subst x
    simp [swap]
  by_cases hy : x = i + 1
  · subst x
    simp [swap]
  · simp [swap, hx, hy]

private def position (word : BraidWord 3) (x : Nat) : Nat :=
  word.foldl (fun p g => swap g.index.val p) x

private theorem position_equiv (h : BraidEquiv (n := 3) a b) :
    ∀ x, position a x = position b x := by
  induction h with
  | refl => intro x; rfl
  | symm _ ih => exact fun x => (ih x).symm
  | trans _ _ ih₁ ih₂ => exact fun x => (ih₁ x).trans (ih₂ x)
  | cons g _ ih => exact fun x => ih (swap g.index.val x)
  | cancel g tail =>
    intro x
    change position tail (swap g.index.val (swap g.index.val x)) = position tail x
    rw [swap_twice]
  | braid i j adjacent tail =>
    intro x
    have hi : i.val = 0 := by have h := j.isLt; omega
    have hj : j.val = 1 := by omega
    change position tail (swap i.val (swap j.val (swap i.val x))) =
      position tail (swap j.val (swap i.val (swap j.val x)))
    rw [hi, hj]
    congr 1
    by_cases x0 : x = 0
    · subst x; decide
    by_cases x1 : x = 1
    · subst x; decide
    by_cases x2 : x = 2
    · subst x; decide
    simp [swap, x0, x1, show x ≠ 1 + 1 from x2]
  | commute i j apart tail => have h := j.isLt; omega

theorem three_ribbon_nonabelian : ¬ ArtinBraid.IsAbelian 3 := by
  intro abelian
  have h := abelian (ArtinBraid.ofWord [s1]) (ArtinBraid.ofWord [s2])
  change Quot.mk BraidEquiv [s1, s2] = Quot.mk BraidEquiv [s2, s1] at h
  let action : ArtinBraid 3 → Nat := Quot.lift (fun w => position w 0)
    (fun _ _ e => position_equiv e 0)
  have incompatible := congrArg action h
  change (2 : Nat) = 1 at incompatible
  omega


def swapFin (g : Crossing 3) (x : Fin 3) : Fin 3 :=
  ⟨swap g.index.val x.val, by
    have hg := g.index.isLt
    have hx := x.isLt
    unfold swap
    split <;> (try split) <;> omega⟩

private theorem swapFin_inverse (g : Crossing 3) (x : Fin 3) :
    swapFin g.inverse (swapFin g x) = x := Fin.ext (swap_twice _ _)

/-- The output position of an input ribbon. -/
def endpoint (word : BraidWord 3) (x : Fin 3) : Fin 3 :=
  word.foldl (fun p g => swapFin g p) x

theorem endpoint_invariant (h : BraidEquiv (n := 3) a b) (x : Fin 3) :
    endpoint a x = endpoint b x := by
  have val_eq (word : BraidWord 3) (p : Fin 3) : (endpoint word p).val = position word p.val := by
    induction word generalizing p with
    | nil => rfl
    | cons g tail ih => exact ih (swapFin g p)
  exact Fin.ext ((val_eq a x).trans ((position_equiv h x.val).trans (val_eq b x).symm))

/-- Stack framed diagrams, carrying the second twist through the first endpoint permutation. -/
def TripartiteBraid.stack (a b : TripartiteBraid) : TripartiteBraid :=
  ⟨a.word ++ b.word, fun x => a.twist x + b.twist (endpoint a.word x)⟩

theorem TripartiteBraid.stack_assoc (a b c : TripartiteBraid) :
    (a.stack b).stack c = a.stack (b.stack c) := by
  simp [TripartiteBraid.stack, endpoint, List.foldl_append, List.append_assoc, Int.add_assoc]

def pairHit (g : Crossing 3) (x y : Fin 3) : Bool :=
  (x.val == g.index.val && y.val == g.index.val + 1) ||
    (y.val == g.index.val && x.val == g.index.val + 1)

/-- Signed crossings between two input labels. For pure braid closures this
is the diagrammatic count used before dividing by two to compute linking. -/
def pairCrossings : BraidWord 3 → Fin 3 → Fin 3 → Int
  | [], _, _ => 0
  | g :: tail, x, y =>
    (if pairHit g x y then g.sign else 0) + pairCrossings tail (swapFin g x) (swapFin g y)

private theorem pair_crossings_append (a b : BraidWord 3) (x y : Fin 3) :
    pairCrossings (a ++ b) x y =
      pairCrossings a x y + pairCrossings b (endpoint a x) (endpoint a y) := by
  induction a generalizing x y with
  | nil => simp [pairCrossings, endpoint]
  | cons g tail ih =>
    change _ + pairCrossings (tail ++ b) (swapFin g x) (swapFin g y) = _
    rw [ih]
    exact (Int.add_assoc _ _ _).symm

private theorem fin3_cases (x : Fin 3) : x = 0 ∨ x = 1 ∨ x = 2 := by
  have bound := x.isLt
  have h : x.val = 0 ∨ x.val = 1 ∨ x.val = 2 := by omega
  rcases h with a | b | c
  · exact .inl (Fin.ext a)
  · exact .inr (.inl (Fin.ext b))
  · exact .inr (.inr (Fin.ext c))

private theorem pair_hit_after_swap (g : Crossing 3) (x y : Fin 3) :
    pairHit g.inverse (swapFin g x) (swapFin g y) = pairHit g x y := by
  obtain ⟨i, p⟩ := g
  have bound := i.isLt
  have indices : i = 0 ∨ i = 1 := by
    have h : i.val = 0 ∨ i.val = 1 := by omega
    exact h.elim (fun h => .inl (Fin.ext h)) (fun h => .inr (Fin.ext h))
  rcases indices with rfl | rfl <;>
    rcases fin3_cases x with rfl | rfl | rfl <;>
    rcases fin3_cases y with rfl | rfl | rfl <;> rfl

private theorem pair_crossings_artin (x y : Fin 3) :
    pairCrossings [s1, s2, s1] x y = pairCrossings [s2, s1, s2] x y := by
  rcases fin3_cases x with rfl | rfl | rfl <;>
    rcases fin3_cases y with rfl | rfl | rfl <;> decide

theorem pair_crossings_invariant (h : BraidEquiv (n := 3) a b) (x y : Fin 3) :
    pairCrossings a x y = pairCrossings b x y := by
  induction h generalizing x y with
  | refl => rfl
  | symm _ ih => exact (ih x y).symm
  | trans _ _ ih₁ ih₂ => exact (ih₁ x y).trans (ih₂ x y)
  | cons g _ ih => simp only [pairCrossings, ih]
  | cancel g tail =>
    simp only [pairCrossings, pair_hit_after_swap, swapFin_inverse, Crossing.inverse_sign]
    cases pairHit g x y <;> simp <;> omega
  | braid i j adjacent tail =>
    have bound := j.isLt
    have hi : i.val = 0 := by omega
    have hj : j.val = 1 := by omega
    have hi' : i = 0 := Fin.ext hi
    have hj' : j = 1 := Fin.ext hj
    subst i
    subst j
    change pairCrossings ([s1, s2, s1] ++ tail) x y =
      pairCrossings ([s2, s1, s2] ++ tail) x y
    simp only [pair_crossings_append, pair_crossings_artin,
      endpoint_invariant artin_braid_relation]
  | commute i j apart _ => have bound := j.isLt; omega

/-- Writhe vanishes on this commutator even though its strand permutation is nontrivial. -/
theorem zero_writhe_nontrivial :
    ∃ word : BraidWord 3, writhe word = 0 ∧ ¬ BraidEquiv word [] := by
  refine ⟨[s1, s2, s1.inverse, s2.inverse], rfl, ?_⟩
  intro h
  have impossible := position_equiv h 0
  change (1 : Nat) = 0 at impossible
  omega

end QBD.Ch06

#print axioms QBD.Ch06.three_ribbon_nonabelian
#print axioms QBD.Ch06.endpoint_invariant
#print axioms QBD.Ch06.TripartiteBraid.stack_assoc
#print axioms QBD.Ch06.pair_crossings_invariant
#print axioms QBD.Ch06.zero_writhe_nontrivial
```

#### `QBD.Ch01.Defs` (`code/lean/QBD/Ch01/Defs.lean`)

```lean
module

public import QBD.Core

@[expose] public section

namespace QBD.Ch01

universe u v

/-- §1.2.3 Directed path, including paths of length zero. -/
abbrev DirectedPath {V : Type u} (G : DiGraph V) (a b : V) := Walk G a b

/-- §1.2.5 Simple directed two-path. -/
abbrev TwoPath {V : Type u} (G : DiGraph V) (a b c : V) := G.TwoPath a b c

/-- §1.2.6 Positive-length closed path, simple before returning to its start. -/
abbrev Cycle {V : Type u} {G : DiGraph V} {a : V} (path : DirectedPath G a a) := path.IsCycle

/-- §1.2.7 Directed two-cycle. -/
abbrev TwoCycle {V : Type u} (G : DiGraph V) (a b : V) := G.TwoCycle a b

/-- §1.2.8 Directed three-cycle. -/
abbrev ThreeCycle {V : Type u} (G : DiGraph V) (a b c : V) := G.ThreeCycle a b c

/-- §1.3.2 Proper duration from the path length and its edge heights in path order. -/
def emergentPhysicalTime {V : Type u} {Duration : Type v} {a b : V}
    (G : TimestampedGraph V) (f : Nat → List Nat → Duration)
    (path : DirectedPath G.toDiGraph a b) : Duration :=
  f path.length (path.edges.map G.H)

/-- §1.3.3 Global logical time counts forward updates from zero. -/
abbrev LogicalTime := Nat

/-- §1.4.2 A persistent abstract event in a fixed ambient vertex type. -/
abbrev AbstractEvent (N : Nat) := Fin N

/-- An edge creation record, with separate birth tick and causal height. -/
structure CreationOccurrence (N : Nat) where
  edge : Edge (AbstractEvent N)
  birth : LogicalTime
  height : Nat
  deriving DecidableEq

/-- §1.4.1 The active graph, its birth coordinates, and the retained creation ledger. -/
structure CausalGraphSubstrate (N : Nat) where
  tick : LogicalTime
  snapshot : TimestampedGraph (AbstractEvent N)
  activeBirth : Edge (AbstractEvent N) → LogicalTime
  ledger : List (CreationOccurrence N)

/-- §1.4.3 A causal relation is an ordered pair present in the active graph. -/
abbrev CausalRelation {N : Nat} (G : CausalGraphSubstrate N) :=
  {e : Edge (AbstractEvent N) // G.snapshot.E e = true}

/-- §1.4.4 The height of the active occurrence of a causal relation. -/
def creationTimestamp {N : Nat} (G : CausalGraphSubstrate N) (e : CausalRelation G) : Nat :=
  G.snapshot.H e.val

def CausalGraphSubstrate.activeOccurrence {N : Nat} (G : CausalGraphSubstrate N)
    (e : CausalRelation G) : CreationOccurrence N :=
  ⟨e.val, G.activeBirth e.val, creationTimestamp G e⟩

/-- The spatial and historical invariants of a well-formed substrate snapshot. -/
def CausalGraphSubstrate.Valid {N : Nat} (G : CausalGraphSubstrate N) : Prop :=
  CausalAdjacency G.snapshot.E ∧
  (∀ e, G.snapshot.E e = false → G.snapshot.H e = 0) ∧
  (∀ e : CausalRelation G, G.activeOccurrence e ∈ G.ledger) ∧
  (G.ledger.map (fun ω => (ω.edge, ω.birth))).Nodup ∧
  (∀ ω ∈ G.ledger, ω.birth ≤ G.tick) ∧
  (∀ ω ∈ G.ledger, ω.birth = 0 → ω.height = 0)

/-- §1.4.4 Height assigned to a new edge from `source`, using the input snapshot. -/
def newCreationHeight {N : Nat} (G : TimestampedGraph (AbstractEvent N))
    (source : AbstractEvent N) : Nat :=
  1 + G.incomingMaximum source

def addRecordedEdge {V : Type u} [DecidableEq V] (e : Edge V) (height : Nat)
    (G : TimestampedGraph V) : TimestampedGraph V :=
  ⟨updateAt G.E e true, updateAt G.H e height⟩

def deleteRecordedEdge {V : Type u} [DecidableEq V] (e : Edge V)
    (G : TimestampedGraph V) : TimestampedGraph V × Nat :=
  (⟨updateAt G.E e false, updateAt G.H e 0⟩, G.H e)

def addAdjacency {N : Nat} (u v : Fin N) (G : FinDiGraph N) : FinDiGraph N :=
  updateAt G (u, v) true

def delAdjacency {N : Nat} (u v : Fin N) (G : FinDiGraph N) : FinDiGraph N :=
  updateAt G (u, v) false

inductive VacuumTask (N : Nat) where
  | add (u v : AbstractEvent N)
  | del (u v : AbstractEvent N)

def VacuumTask.result {N : Nat} (task : VacuumTask N) (G : FinDiGraph N) : FinDiGraph N :=
  match task with
  | .add u v => addAdjacency u v G
  | .del u v => delAdjacency u v G

def VacuumTask.Legal {N : Nat} (task : VacuumTask N) (G : FinDiGraph N) : Prop :=
  match task with
  | .add u v => u ≠ v ∧ G (u, v) = false ∧ G (v, u) = false
  | .del u v => u ≠ v ∧ G (u, v) = true

/-- §1.5.1 Elementary tasks admissible at the input snapshot. -/
abbrev ElementaryTaskSpace {N : Nat} (G : CausalGraphSubstrate N) :=
  {task : VacuumTask N // task.Legal G.snapshot.E}

/-- §1.5.2 Insert one edge with its source-side height and append its creation record. -/
def edgeAdditionTask {N : Nat} (G : CausalGraphSubstrate N) (u v : AbstractEvent N)
    (_legal : (VacuumTask.add u v).Legal G.snapshot.E) : CausalGraphSubstrate N :=
  let height := newCreationHeight G.snapshot u
  let birth := G.tick + 1
  { tick := birth
    snapshot := addRecordedEdge (u, v) height G.snapshot
    activeBirth := updateAt G.activeBirth (u, v) birth
    ledger := G.ledger ++ [⟨(u, v), birth, height⟩] }

/-- §1.5.3 Delete an active edge while retaining its record in the ledger. -/
def edgeDeletionTask {N : Nat} (G : CausalGraphSubstrate N) (u v : AbstractEvent N)
    (_legal : (VacuumTask.del u v).Legal G.snapshot.E) : CausalGraphSubstrate N :=
  { tick := G.tick + 1
    snapshot := (deleteRecordedEdge (u, v) G.snapshot).1
    activeBirth := updateAt G.activeBirth (u, v) 0
    ledger := G.ledger }

def ElementaryTaskSpace.apply {N : Nat} {G : CausalGraphSubstrate N} :
    ElementaryTaskSpace G → CausalGraphSubstrate N
  | ⟨.add u v, legal⟩ => edgeAdditionTask G u v legal
  | ⟨.del u v, legal⟩ => edgeDeletionTask G u v legal

end QBD.Ch01
```

#### `QBD.Ch02.Defs` (`code/lean/QBD/Ch02/Defs.lean`)

```lean
module

public import QBD.Core
public import QBD.Ch01.Defs

@[expose] public section

namespace QBD.Ch02

universe u

/-- §2.1.1 Axiom 1. Each active edge has distinct endpoints and excludes its reverse. -/
def DirectedCausalLink {V : Type u} (E : V → V → Prop) : Prop :=
  ∀ u v, E u v → u ≠ v ∧ ¬ E v u

/-- Exclude a direct bypass and alternative middle vertices. -/
def UniqueTwoPathSupport {V : Type u} (E : V → V → Prop) (v w u : V) : Prop :=
  ¬ E v u ∧ (∀ x, E v x ∧ E x u → x = w)

def IsCompliant2Path {V : Type u} (E : V → V → Prop) (v w u : V) : Prop :=
  E v w ∧ E w u ∧ UniqueTwoPathSupport E v w u

/-- §2.3.1 Axiom 2. The return chord of this simple two-path passes candidate-relative PUC. -/
def GeometricConstructibility {V : Type u} (G : DiGraph V) (v w u : V) : Prop :=
  G.TwoPath v w u ∧ UniqueTwoPathSupport G.Adj v w u

/-- A simple directed witness with at least two edges and strictly increasing active heights. -/
def IsMediatedPath {V : Type u} (G : RelTimestampedGraph V) (a b : V)
    (path : List (Edge V)) : Prop :=
  2 ≤ path.length ∧ DirectedEdgePath G.edges a b path ∧
    IsEdgePathMonotone G.height path ∧ IsSimple a path

def Mediated {V : Type u} (G : RelTimestampedGraph V) (a b : V) : Prop :=
  ∃ path, IsMediatedPath G a b path

/-- §2.7.1 Axiom 3. The nonempty closure of effective influence is irreflexive. -/
def AcyclicEffectiveCausality {V : Type u} (G : RelTimestampedGraph V) : Prop :=
  (DiGraph.mk (Mediated G)).DAG

def ThreeDistinct {V : Type u} (v w u : V) : Prop := v ≠ w ∧ v ≠ u ∧ w ≠ u

structure FourDistinct {V : Type u} (v w u x : V) : Prop where
  vw : v ≠ w
  vu : v ≠ u
  vx : v ≠ x
  wu : w ≠ u
  wx : w ≠ x
  ux : u ≠ x

def IsCreationHeight {V : Type u} (G : RelTimestampedGraph V) (source : V) (height : Nat) : Prop :=
  ∃ m, height = 1 + m ∧ AttainedHeightMaximum (fun x => G.edges (x, source))
    (fun x => G.height (x, source)) m

end QBD.Ch02
```

#### `QBD.Ch03.Defs` (`code/lean/QBD/Ch03/Defs.lean`)

```lean
module

public import QBD.Core
public import QBD.Ch01.Defs
public import QBD.Ch02.Defs

@[expose] public section

namespace QBD.Ch03

universe u

/-- §3.1.2. An initial rooted digraph with bounded branching and reachability,
and a unique parent wherever one exists. -/
structure VacuumTopology (N : Nat) where
  E : FinDiGraph N
  r : Fin N
  branching : Nat
  horizon : Nat
  root_no_incoming : ∀ x, E (x, r) = false
  non_reconvergence : ∀ x y z, E (x, z) = true → E (y, z) = true → x = y
  bounded_branching : ∀ x, d_out E x ≤ branching
  reachable : ∀ v, ∃ p : Walk E.toDiGraph r v, p.length ≤ horizon

namespace VacuumTopology

variable {N : Nat} (G : VacuumTopology N)

abbrev D (x y : Fin N) : Prop := G.E (x, y) = true
abbrev U (x y : Fin N) : Prop := G.D x y ∨ G.D y x
abbrev directed : DiGraph (Fin N) := G.E.toDiGraph
abbrev undirected : DiGraph (Fin N) := ⟨G.U⟩
abbrev parents := inNeighbors G.E
abbrev children := outNeighbors G.E
abbrev indegree := d_in G.E
abbrev outdegree := d_out G.E

def initialSnapshot : TimestampedGraph (Fin N) := ⟨G.E, fun _ => 0⟩

noncomputable def rootPath (v : Fin N) : Walk G.directed G.r v := Classical.choose (G.reachable v)

noncomputable def depth (v : Fin N) : Nat := (G.rootPath v).length

structure RegularBranching (b : Nat) : Prop where
  degree_bound : 3 ≤ b
  root_degree : G.outdegree G.r = b
  internal_degree : ∀ v, v ≠ G.r → 0 < G.outdegree v → G.outdegree v = b - 1

end VacuumTopology

/-- §3.2.1. A full outward trivalent fragment with a common positive leaf depth. -/
structure RegularBetheFragment {N : Nat} (G : VacuumTopology N) (d : Nat) : Prop where
  positive_depth : 0 < d
  branching : G.RegularBranching 3
  depth_bound : ∀ v, G.depth v ≤ d
  leaves_at_depth : ∀ v, G.outdegree v = 0 ↔ G.depth v = d

/-- §3.3.1. A timestamped active snapshot with finite vertex and active-edge labels. -/
structure AnnotatedStateSpace (N vertexLabels edgeLabels : Nat) where
  snapshot : TimestampedGraph (Fin N)
  vertexLabel : Fin N → Fin vertexLabels
  edgeLabel : {e : Edge (Fin N) // snapshot.edges e} → Fin edgeLabels

structure GraphAutomorphism (V : Type u) (E : Edge V → Prop) where
  perm : V → V
  bijective : Function.Injective perm ∧ ∀ y, ∃ x, perm x = y
  preserves_edges : ∀ u v, E (perm u, perm v) ↔ E (u, v)

structure AnnotatedAutomorphism {N nv ne : Nat} (G : AnnotatedStateSpace N nv ne) extends
    GraphAutomorphism (Fin N) G.snapshot.edges where
  height : ∀ u v, G.snapshot.edges (u, v) →
    G.snapshot.height (perm u, perm v) = G.snapshot.height (u, v)
  vertex : ∀ u, G.vertexLabel (perm u) = G.vertexLabel u
  edge : ∀ u v (active : G.snapshot.edges (u, v)),
    G.edgeLabel ⟨(perm u, perm v), (preserves_edges u v).mpr active⟩ = G.edgeLabel ⟨(u, v), active⟩

/-- §3.3.2. Eligibility, footprints, proposals, and deterministic joint updates respect relabeling. -/
structure FormalSymmetryFramework (Symmetry State Site Footprint Proposal : Type u) where
  relabelState : Symmetry → State → State
  relabelSite : Symmetry → Site → Site
  relabelFootprint : Symmetry → Footprint → Footprint
  relabelProposal : Symmetry → Proposal → Proposal
  footprint : Site → Footprint
  proposal : Site → Proposal
  eligible : State → Site → Prop
  update : State → (Site → Prop) → State
  site_bijective : ∀ g, Function.Injective (relabelSite g) ∧ ∀ y, ∃ x, relabelSite g x = y
  footprint_equivariant : ∀ g s, footprint (relabelSite g s) = relabelFootprint g (footprint s)
  proposal_equivariant : ∀ g s, proposal (relabelSite g s) = relabelProposal g (proposal s)
  eligibility_equivariant : ∀ g x s, eligible (relabelState g x) (relabelSite g s) ↔ eligible x s
  joint_equivariant : ∀ g x selected, relabelState g (update x selected) =
    update (relabelState g x) (fun s => ∃ t, selected t ∧ relabelSite g t = s)

/-- §3.5.1. A fixed mask on the off-diagonal occupancy basis. -/
structure GeneralizedStabilizerFormulation (N : Nat) where
  forbidden : OffDiagonal N → Bool

namespace GeneralizedStabilizerFormulation

variable {N : Nat} (F : GeneralizedStabilizerFormulation N)

def Valid (x : LoopFreeAdjacency N) : Prop :=
  AsymmetricAdjacency x ∧ ∀ e, F.forbidden e = true → x e = false

abbrev Configurations := {x : LoopFreeAdjacency N // F.Valid x}

def cycleKeeps (x : LoopFreeAdjacency N) (e : OffDiagonal N) : Bool := !(x e && x e.reverse)

def localityKeeps (x : LoopFreeAdjacency N) (e : OffDiagonal N) : Bool := !(F.forbidden e && x e)

end GeneralizedStabilizerFormulation

end QBD.Ch03
```

#### `QBD.Ch03.L3_5_3_ConfigurationSpaceValidity` (`code/lean/QBD/Ch03/L3_5_3_ConfigurationSpaceValidity.lean`)

```lean
module

public import QBD.Ch03.Defs
public import Init.Data.Rat

@[expose] public section

namespace QBD.Ch03

variable {N : Nat}

/-- One Boolean occupation per off-diagonal ordered pair, in the Core coordinate order. -/
def encodeOccupancy (G : LoopFreeAdjacency N) : Fin (N * (N - 1)) → Bool :=
  fun i => G (offDiagonalAt i)

def decodeOccupancy (bits : Fin (N * (N - 1)) → Bool) : LoopFreeAdjacency N :=
  fun e => bits (offDiagonalIndex e)

theorem decode_encode_occupancy (G : LoopFreeAdjacency N) : decodeOccupancy (encodeOccupancy G) = G := by
  funext e
  simp [decodeOccupancy, encodeOccupancy, offDiagonal_at_index]

theorem encode_decode_occupancy (bits : Fin (N * (N - 1)) → Bool) :
    encodeOccupancy (decodeOccupancy bits) = bits := by
  funext i
  simp [decodeOccupancy, encodeOccupancy, offDiagonal_index_at]

theorem configuration_space_validity : Function.Injective (@encodeOccupancy N) :=
  fun {a b} eq => by simpa only [decode_encode_occupancy] using congrArg decodeOccupancy eq

/-- The coefficient of basis point `x` in the occupancy vector indexed by `label`. -/
noncomputable def occupancyBasis (label x : LoopFreeAdjacency N) : Rat := by
  classical
  exact if x = label then 1 else 0

theorem distinct_occupancy_supports_are_disjoint {a b : LoopFreeAdjacency N} (different : a ≠ b)
    (x : LoopFreeAdjacency N) : occupancyBasis a x * occupancyBasis b x = 0 := by
  classical
  by_cases same : x = a
  · subst x
    simp [occupancyBasis, different]
  · simp [occupancyBasis, same]

end QBD.Ch03

#print axioms QBD.Ch03.decode_encode_occupancy
#print axioms QBD.Ch03.encode_decode_occupancy
#print axioms QBD.Ch03.configuration_space_validity
#print axioms QBD.Ch03.distinct_occupancy_supports_are_disjoint
```

#### `QBD.Ch03.L3_5_4_HardConstraintValidity` (`code/lean/QBD/Ch03/L3_5_4_HardConstraintValidity.lean`)

```lean
module

public import QBD.Ch03.L3_5_3_ConfigurationSpaceValidity

@[expose] public section

namespace QBD.Ch03

variable {N : Nat}

abbrev Diagonal (N : Nat) := LoopFreeAdjacency N → Rat

def actDiagonal (scale : Diagonal N) (ψ : Diagonal N) : Diagonal N := fun x => scale x * ψ x

def cycleProjector (e : OffDiagonal N) : Diagonal N :=
  fun x => if GeneralizedStabilizerFormulation.cycleKeeps x e then 1 else 0

def localityProjector (F : GeneralizedStabilizerFormulation N) (e : OffDiagonal N) : Diagonal N :=
  fun x => if F.localityKeeps x e then 1 else 0

theorem hard_constraint_validity (F : GeneralizedStabilizerFormulation N) (x : LoopFreeAdjacency N) :
    F.Valid x ↔ ∀ e, GeneralizedStabilizerFormulation.cycleKeeps x e = true ∧ F.localityKeeps x e = true := by
  unfold GeneralizedStabilizerFormulation.Valid AsymmetricAdjacency
  constructor
  · intro valid e
    constructor
    · cases present : x e <;> simp [GeneralizedStabilizerFormulation.cycleKeeps, present, valid.1]
    · cases masked : F.forbidden e <;> simp [GeneralizedStabilizerFormulation.localityKeeps, masked, valid.2]
  · intro keep
    constructor
    · intro e present
      simpa [GeneralizedStabilizerFormulation.cycleKeeps, present] using (keep e).1
    · intro e masked
      simpa [GeneralizedStabilizerFormulation.localityKeeps, masked] using (keep e).2

theorem cycle_projector_annihilates (x : LoopFreeAdjacency N) (e : OffDiagonal N)
    (active : x e = true) (reverse : x e.reverse = true) :
    actDiagonal (cycleProjector e) (occupancyBasis x) = fun _ => 0 := by
  classical
  funext y
  by_cases same : y = x
  · subst y
    simp [actDiagonal, cycleProjector, GeneralizedStabilizerFormulation.cycleKeeps, active, reverse]
  · simp [actDiagonal, occupancyBasis, same]

theorem locality_projector_annihilates (F : GeneralizedStabilizerFormulation N) (x : LoopFreeAdjacency N)
    (e : OffDiagonal N) (masked : F.forbidden e = true) (active : x e = true) :
    actDiagonal (localityProjector F e) (occupancyBasis x) = fun _ => 0 := by
  classical
  funext y
  by_cases same : y = x
  · subst y
    simp [actDiagonal, localityProjector, GeneralizedStabilizerFormulation.localityKeeps, masked, active]
  · simp [actDiagonal, occupancyBasis, same]

end QBD.Ch03

#print axioms QBD.Ch03.hard_constraint_validity
#print axioms QBD.Ch03.cycle_projector_annihilates
#print axioms QBD.Ch03.locality_projector_annihilates
```

#### `QBD.Ch06.L6_1_5_TopologicalBarrier` (`code/lean/QBD/Ch06/L6_1_5_TopologicalBarrier.lean`)

```lean
module

public import QBD.Ch06.ThreeStrand

@[expose] public section

namespace QBD.Ch06

/-- A protected word preserves the registered invariant by telescoping its steps. -/
theorem protected_word_preserves {V I : Type} [DecidableEq V] {G H : TaskGraph V}
    (invariant : TaskGraph V → I) (word : TaskWord G H)
    (protectedWord : word.Respects (fun {A B} _ => invariant A = invariant B)) :
    invariant G = invariant H := by
  induction word with
  | nil => rfl
  | cons _ _ ih => exact protectedWord.1.trans (ih protectedWord.2)

theorem invariant_change_requires_unprotected_task {V I : Type} [DecidableEq V]
    {G H : TaskGraph V} (invariant : TaskGraph V → I) (word : TaskWord G H)
    (different : invariant G ≠ invariant H) :
    ¬ word.Respects (fun {A B} _ => invariant A = invariant B) :=
  fun h => different (protected_word_preserves invariant word h)

/-- Each of the three registered invariants independently distinguishes this
diagram from the vacuum. The diagram map supplies the graph realization. -/
theorem tripartite_vacuum_obstruction {V : Type} [DecidableEq V] {G H : TaskGraph V}
    (diagram : TaskGraph V → BraidWord 3) (source : diagram G = [s1, s2])
    (vacuum : diagram H = []) (word : TaskWord G H) :
    (¬ word.Respects (fun {A B} _ => writhe (diagram A) = writhe (diagram B))) ∧
    (¬ word.Respects (fun {A B} _ => endpoint (diagram A) 0 = endpoint (diagram B) 0)) ∧
    (¬ word.Respects (fun {A B} _ =>
      pairCrossings (diagram A) 0 1 = pairCrossings (diagram B) 0 1)) := by
  refine ⟨invariant_change_requires_unprotected_task (fun A => writhe (diagram A)) word ?_,
    invariant_change_requires_unprotected_task (fun A => endpoint (diagram A) 0) word ?_,
    invariant_change_requires_unprotected_task (fun A => pairCrossings (diagram A) 0 1) word ?_⟩
  all_goals simp only [source, vacuum]; decide

/-- The endpoint obstruction also works on a braid with zero writhe. -/
theorem zero_writhe_commutator_vacuum_obstruction {V : Type} [DecidableEq V]
    {G H : TaskGraph V} (diagram : TaskGraph V → BraidWord 3)
    (source : diagram G = [s1, s2, s1.inverse, s2.inverse]) (vacuum : diagram H = [])
    (word : TaskWord G H) :
    writhe (diagram G) = 0 ∧
    ¬ word.Respects (fun {A B} _ => endpoint (diagram A) 0 = endpoint (diagram B) 0) := by
  refine ⟨?_, invariant_change_requires_unprotected_task (fun A => endpoint (diagram A) 0)
    word ?_⟩
  all_goals simp only [source, vacuum]; decide

end QBD.Ch06

#print axioms QBD.Ch06.protected_word_preserves
#print axioms QBD.Ch06.invariant_change_requires_unprotected_task
#print axioms QBD.Ch06.tripartite_vacuum_obstruction
#print axioms QBD.Ch06.zero_writhe_commutator_vacuum_obstruction
```

#### `QBD.Ch06.L6_3_4_LinearScalingOfCrossings` (`code/lean/QBD/Ch06/L6_3_4_LinearScalingOfCrossings.lean`)

```lean
module

public import QBD.Ch06.BraidAlgebra

@[expose] public section

namespace QBD.Ch06

/-- Existence of a minimum follows by choosing a shortest equivalent word. -/
theorem exists_minimal_crossing_diagram (word : BraidWord n) :
    ∃ diagram, BraidEquiv word diagram ∧ IsMinimalCrossingDiagram diagram := by
  suffices ∀ bound (w : BraidWord n), w.length ≤ bound →
      ∃ d, BraidEquiv w d ∧ IsMinimalCrossingDiagram d by
    exact this word.length word (Nat.le_refl _)
  intro bound
  induction bound using Nat.strongRecOn with
  | ind bound ih =>
    intro w fits
    classical
    by_cases smaller : ∃ other, BraidEquiv w other ∧ other.length < w.length
    · obtain ⟨other, hw, shorter⟩ := smaller
      obtain ⟨d, hd, min⟩ := ih other.length (Nat.lt_of_lt_of_le shorter fits) other (Nat.le_refl _)
      exact ⟨d, hw.trans hd, min⟩
    · exact ⟨w, .refl w, fun other h => Nat.le_of_not_gt (fun lt => smaller ⟨other, h, lt⟩)⟩

/-- A diagram's quanta are counted by a baseline plus the per-crossing contributions. -/
def crossingQuanta (unitCost baseline : Nat) (word : BraidWord n) : Nat :=
  word.foldr (fun _ current => unitCost + current) baseline

theorem linear_scaling_of_crossings (unitCost baseline : Nat) (word : BraidWord n) :
    crossingQuanta unitCost baseline word = baseline + CrossingComplexity unitCost word.length := by
  induction word with
  | nil => simp [crossingQuanta, CrossingComplexity]
  | cons g tail ih =>
    simp only [crossingQuanta, List.foldr_cons] at ih ⊢
    simp only [List.length_cons, CrossingComplexity, Nat.mul_succ] at ih ⊢
    omega

def IsPositiveWord (word : BraidWord n) : Prop :=
  ∀ g ∈ word, g.positive = true

theorem writhe_eq_length_of_positive {word : BraidWord n} (positive : IsPositiveWord word) :
    writhe word = (word.length : Int) := by
  induction word with
  | nil => rfl
  | cons g tail ih =>
    have hg := positive g List.mem_cons_self
    have ht := ih (fun x hx => positive x (List.mem_cons_of_mem _ hx))
    simp [writhe, Crossing.sign, hg, ht]
    omega

theorem abs_writhe_le_length (word : BraidWord n) : (writhe word).natAbs ≤ word.length := by
  induction word with
  | nil => exact Nat.le_refl _
  | cons g tail ih =>
    have h := Int.natAbs_add_le g.sign (writhe tail)
    have unit : g.sign.natAbs = 1 := by cases g with | mk _ p => cases p <;> rfl
    simp only [unit] at h
    simp only [writhe, List.length_cons]
    omega

theorem positive_word_minimal {word : BraidWord n} (positive : IsPositiveWord word) :
    IsMinimalCrossingDiagram word := by
  intro other equivalent
  have h := abs_writhe_le_length other
  rwa [← equivalent.writhe_eq, writhe_eq_length_of_positive positive, Int.natAbs_natCast] at h

theorem positive_append_minimal {a b : BraidWord n} (ha : IsPositiveWord a) (hb : IsPositiveWord b) :
    IsMinimalCrossingDiagram (a ++ b) ∧ (a ++ b).length = a.length + b.length := by
  refine ⟨positive_word_minimal ?_, List.length_append⟩
  intro g hg
  exact (List.mem_append.mp hg).elim (ha g) (hb g)

end QBD.Ch06

#print axioms QBD.Ch06.linear_scaling_of_crossings
#print axioms QBD.Ch06.writhe_eq_length_of_positive
#print axioms QBD.Ch06.abs_writhe_le_length
#print axioms QBD.Ch06.positive_word_minimal
#print axioms QBD.Ch06.positive_append_minimal
```

#### `QBD.Ch06.L6_3_5_QuadraticScalingOfTorsion` (`code/lean/QBD/Ch06/L6_3_5_QuadraticScalingOfTorsion.lean`)

```lean
module

public import QBD.Ch06.Defs

@[expose] public section

namespace QBD.Ch06

/-- With marginal costs equal to consecutive odd multiples of the unit cost, the sum is quadratic. -/
def torsionQuanta (unitCost : Nat) : Nat → Nat
  | 0 => 0
  | k + 1 => torsionQuanta unitCost k + unitCost * (2 * k + 1)

theorem quadratic_scaling_of_torsion (unitCost k : Nat) :
    torsionQuanta unitCost k = unitCost * k ^ 2 := by
  induction k with
  | zero => simp [torsionQuanta]
  | succ k ih =>
    rw [torsionQuanta, ih, ← Nat.mul_add]
    congr 1
    simp only [Nat.pow_two, Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul]
    omega

theorem torsion_quanta_eq_complexity (unitCost : Nat) (w : Int) :
    torsionQuanta unitCost w.natAbs = TorsionalComplexity unitCost w :=
  quadratic_scaling_of_torsion unitCost w.natAbs

/-- The monograph's zero-based linear marginal schedule starting at one half-twist. -/
def halfTwistStrain (base marginal : Nat) : Nat → Nat
  | 0 => base
  | k + 1 => halfTwistStrain base marginal k + marginal * (k + 1)

theorem half_twist_strain_exact (base marginal k : Nat) :
    2 * halfTwistStrain base marginal k = 2 * base + marginal * k * (k + 1) := by
  induction k with
  | zero => simp [halfTwistStrain]
  | succ k ih =>
    rw [halfTwistStrain, Nat.mul_add, ih]
    have h : marginal * (k + 1 + 1) = marginal * k + marginal + marginal := by
      simp [Nat.mul_add]
    rw [show marginal * (k + 1) * (k + 1 + 1) =
      (marginal * (k + 1 + 1)) * (k + 1) by ac_rfl, h]
    simp only [Nat.add_mul]
    omega

/-- Enumerate one interaction for each ordered pair of twist units, including self-interactions. -/
def orderedTwistInteractions (unitCost w : Nat) : List Nat :=
  (List.range w).flatMap fun _ => (List.range w).map fun _ => unitCost

theorem ordered_twist_interaction_cost (unitCost w : Nat) :
    (orderedTwistInteractions unitCost w).sum = unitCost * w ^ 2 := by
  have row (indices : List Nat) : (indices.map (fun _ => unitCost)).sum = indices.length * unitCost := by
    induction indices with
    | nil => simp
    | cons _ _ ih => simp [ih, Nat.add_mul, Nat.add_comm]
  have total (indices : List Nat) :
      (indices.flatMap (fun _ => (List.range w).map (fun _ => unitCost))).sum =
        indices.length * (w * unitCost) := by
    induction indices with
    | nil => simp
    | cons _ _ ih =>
      simp [List.sum_append, row, ih, Nat.add_mul, Nat.add_comm]
  rw [orderedTwistInteractions, total, List.length_range, Nat.pow_two]
  ac_rfl

/-- Each distinct unordered pair is listed once, with its smaller index first. -/
def distinctTwistPairs : Nat → List (Nat × Nat)
  | 0 => []
  | w + 1 => distinctTwistPairs w ++ (List.range w).map (fun i => (i, w))

theorem distinct_twist_pair_balance (w : Nat) :
    2 * (distinctTwistPairs w).length + w = w ^ 2 := by
  induction w with
  | zero => rfl
  | succ w ih =>
    simp only [distinctTwistPairs, List.length_append, List.length_map, List.length_range,
      Nat.mul_add, Nat.pow_two, Nat.add_mul, Nat.one_mul, Nat.mul_one] at ih ⊢
    omega

end QBD.Ch06

#print axioms QBD.Ch06.quadratic_scaling_of_torsion
#print axioms QBD.Ch06.torsion_quanta_eq_complexity
#print axioms QBD.Ch06.half_twist_strain_exact
#print axioms QBD.Ch06.ordered_twist_interaction_cost
#print axioms QBD.Ch06.distinct_twist_pair_balance
```

#### `QBDMathlib.Ch06.Defs` (`code/lean-mathlib/QBDMathlib/Ch06/Defs.lean`)

```lean
module

public import QBD.Ch06.Defs
public import Mathlib.Analysis.SpecialFunctions.Log.Basic

@[expose] public section

namespace QBDMathlib.Ch06

noncomputable section

/-- §6.3.1. Real crossing cost for a minimal Artin diagram. -/
def CrossingComplexity (unitCost : ℝ) (minimalCrossings : Nat) : ℝ :=
  unitCost * minimalCrossings

/-- §6.3.2. Real torsional cost at a specified writhe coordinate. -/
def TorsionalComplexity (unitCost writhe : ℝ) : ℝ := unitCost * writhe ^ 2

def configurationalEntropy (boltzmann : ℝ) (degeneracy : Nat) : ℝ :=
  boltzmann * Real.log degeneracy

def helmholtz (energy entropy temperature : ℝ) : ℝ := energy - temperature * entropy

def boltzmannWeight (multiplicity energy temperature : ℝ) : ℝ :=
  multiplicity * Real.exp (-(energy / temperature))

/-- §6.4.1. A path whose topology-changing traversal has a real progress coordinate. -/
inductive Traversal (advance : ℝ) : Nat → ℝ → ℝ → Prop where
  | nil : Traversal advance 0 x x
  | cons : |y - x| ≤ advance → Traversal advance count y z →
      Traversal advance (count + 1) x z

/-- The cost accounting of a specified escape path with per-step conditional weights. -/
structure EscapePath (advance length : ℝ) where
  weights : List ℝ
  traversal : Traversal advance weights.length 0 length

def EscapePath.weight (path : EscapePath advance length) : ℝ := path.weights.prod

end

end QBDMathlib.Ch06
```

#### `QBDMathlib.Core.QuantumGates` (`code/lean-mathlib/QBDMathlib/Core/QuantumGates.lean`)

```lean
module

public import Mathlib.Data.Matrix.Basic
public import Mathlib.LinearAlgebra.Matrix.Notation
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Analysis.Complex.Basic

@[expose] public section

namespace QBDMathlib.Core.QuantumGates

/-- Pauli `X`: the bit-flip gate on a logical qubit. -/
def pauliX : Matrix (Fin 2) (Fin 2) ℂ := !![0, 1; 1, 0]

/-- Pauli `Z`: the phase-flip gate on a logical qubit. -/
def pauliZ : Matrix (Fin 2) (Fin 2) ℂ := !![1, 0; 0, -1]

/-- The Hadamard gate on a logical qubit. -/
noncomputable def hadamard : Matrix (Fin 2) (Fin 2) ℂ :=
  ((Real.sqrt 2 : ℂ)⁻¹) • !![1, 1; 1, -1]

/-- The `|+⟩` qubit state. -/
noncomputable def ketPlus : Fin 2 → ℂ :=
  ![((Real.sqrt 2 : ℂ)⁻¹), ((Real.sqrt 2 : ℂ)⁻¹)]

/-- `i` times the Pauli `Y` matrix on a logical qubit. -/
def iY : Matrix (Fin 2) (Fin 2) ℂ := !![0, 1; -1, 0]

end QBDMathlib.Core.QuantumGates
```

#### `QBDMathlib.Ch07.Defs` (`code/lean-mathlib/QBDMathlib/Ch07/Defs.lean`)

```lean
module

public import QBDMathlib.Core.QuantumGates
public import QBD.Ch07.Defs
public import QBDMathlib.Ch06.Defs
public import Mathlib.Analysis.Complex.Circle
public import Mathlib.LinearAlgebra.Finsupp.LSum
public import Mathlib.Data.Matrix.Basic

@[expose] public section

open QBD.Ch07

namespace QBDMathlib.Ch07

noncomputable section

/-- §7.1.1. The product of Pauli Z checks on the finite-support rung basis. -/
def SpinOperator (n : Nat) : ((Fin n → Bool) →₀ ℂ) →ₗ[ℂ] ((Fin n → Bool) →₀ ℂ) :=
  Finsupp.lsum ℂ fun bits =>
    LinearMap.smulRight LinearMap.id (Finsupp.single bits (spinSign (List.ofFn bits) : ℂ))

/-- §7.3.1. Rational charge in the normalization of the electron label. -/
def charge (w : WritheVector) : ℚ := (totalWrithe w : ℚ) / 3

/-- §7.3.1. Diagonal charge operator on the finite-support writhe basis. -/
def ChargeOperator : (WritheVector →₀ ℚ) →ₗ[ℚ] (WritheVector →₀ ℚ) :=
  Finsupp.lsum ℚ fun w => LinearMap.smulRight LinearMap.id (Finsupp.single w (charge w))

/-- §7.4.1. Conversion from a registered cycle count to the mass unit. -/
def massFromQuanta (conversion : ℝ) (count : Nat) : ℝ := conversion * count

def thermalMass (conversion boltzmann temperature : ℝ) (count degeneracy : Nat) : ℝ :=
  conversion * QBDMathlib.Ch06.helmholtz count
    (QBDMathlib.Ch06.configurationalEntropy boltzmann degeneracy) temperature

abbrev Spinor := Fin 2 → ℂ

def spinorRotation (angle : ℝ) : Matrix (Fin 2) (Fin 2) ℂ :=
  Matrix.diagonal fun i => (Circle.exp (if i = 0 then -(angle / 2) else angle / 2) : ℂ)

end

end QBDMathlib.Ch07
```

#### `QBDMathlib.Ch06.L6_3_6_EntropyNegligibility` (`code/lean-mathlib/QBDMathlib/Ch06/L6_3_6_EntropyNegligibility.lean`)

```lean
module

public import QBDMathlib.Ch06.Defs
public import Mathlib.Analysis.SpecificLimits.Basic

@[expose] public section

open Filter Asymptotics
open scoped Topology

namespace QBDMathlib.Ch06

theorem entropy_negligibility (boltzmann energy temperature : ℝ) :
    configurationalEntropy boltzmann 1 = 0 ∧
      helmholtz energy (configurationalEntropy boltzmann 1) temperature = energy := by
  simp [configurationalEntropy, helmholtz]

theorem logarithmic_entropy_sublinear : Real.log =o[atTop] (fun x : ℝ => x) :=
  Real.isLittleO_log_id_atTop

theorem logarithmic_entropy_subquadratic : Real.log =o[atTop] (fun x : ℝ => x ^ 2) := by
  apply Real.isLittleO_log_id_atTop.trans_isBigO
  apply Asymptotics.IsBigO.of_bound 1
  filter_upwards [eventually_ge_atTop (1 : ℝ)] with x hx
  have nonneg : 0 ≤ x := by linarith
  rw [id_eq, Real.norm_eq_abs, Real.norm_eq_abs, abs_of_nonneg nonneg, abs_of_nonneg (sq_nonneg x), one_mul]
  nlinarith [mul_nonneg nonneg (sub_nonneg.mpr hx)]

/-- A polynomial bound on multiplicity gives a subquadratic thermal correction.
The offset can be negative because the denominator is eventually positive. -/
theorem polynomial_multiplicity_entropy_negligible
    (k : Nat) {C a b kB T : ℝ} (Cpos : 0 < C) (bpos : 0 < b)
    (kBnonneg : 0 ≤ kB) (Tnonneg : 0 ≤ T) (Ω : Nat → ℝ)
    (lower : ∀ w, 1 ≤ Ω w) (upper : ∀ w, Ω w ≤ C * ((w : ℝ) + 1) ^ k) :
    Tendsto (fun w : Nat => (T * (kB * Real.log (Ω w))) / (a + b * (w : ℝ) ^ 2))
      atTop (𝓝 0) := by
  let D : ℝ := |Real.log C| + k
  let factor : ℝ := T * kB
  have Dnonneg : 0 ≤ D := by dsimp [D]; positivity
  have factorNonneg : 0 ≤ factor := mul_nonneg Tnonneg kBnonneg
  have eventual : ∀ᶠ w : Nat in atTop,
      1 ≤ (w : ℝ) ∧ 2 * |a| / b ≤ (w : ℝ) :=
    tendsto_natCast_atTop_atTop.eventually
      ((eventually_ge_atTop (1 : ℝ)).and (eventually_ge_atTop (2 * |a| / b)))
  have denominator (x : ℝ) (hx : 1 ≤ x) (large : 2 * |a| / b ≤ x) :
      b / 2 * x ^ 2 ≤ a + b * x ^ 2 := by
    have hx0 : 0 ≤ x := by linarith
    have hxSquare : x ≤ x ^ 2 := by nlinarith [mul_nonneg hx0 (sub_nonneg.mpr hx)]
    have h₁ := (div_le_iff₀ bpos).mp large
    have h₂ := mul_le_mul_of_nonneg_left hxSquare bpos.le
    linarith [neg_abs_le a]
  have logBound (w : Nat) (hx : 1 ≤ (w : ℝ)) : Real.log (Ω w) ≤ D * w := by
    have argPos : 0 < (w : ℝ) + 1 := by linarith
    have mon := Real.log_le_log (zero_lt_one.trans_le (lower w)) (upper w)
    rw [Real.log_mul Cpos.ne' (pow_ne_zero _ argPos.ne'), Real.log_pow] at mon
    have step := Real.log_le_sub_one_of_pos argPos
    have powTerm := mul_le_mul_of_nonneg_left step (Nat.cast_nonneg k : (0 : ℝ) ≤ k)
    have constTerm := mul_le_mul_of_nonneg_left hx (abs_nonneg (Real.log C))
    dsimp [D]
    rw [add_mul]
    linarith [le_abs_self (Real.log C)]
  apply squeeze_zero' (g := fun w : Nat => (2 * (factor * D) / b) / (w : ℝ))
  · filter_upwards [eventual] with w ⟨hx, large⟩
    have denPos : 0 < b / 2 * (w : ℝ) ^ 2 := by positivity
    exact div_nonneg (mul_nonneg Tnonneg (mul_nonneg kBnonneg (Real.log_nonneg (lower w))))
      (denPos.le.trans (denominator _ hx large))
  · filter_upwards [eventual] with w ⟨hx, large⟩
    have wpos : 0 < (w : ℝ) := zero_lt_one.trans_le hx
    have denPos : 0 < b / 2 * (w : ℝ) ^ 2 := by positivity
    have den := denominator _ hx large
    have scaled := mul_le_mul_of_nonneg_left (logBound w hx) factorNonneg
    rw [← mul_assoc]
    change (factor * Real.log (Ω w)) / _ ≤ _
    calc
      _ ≤ (factor * (D * (w : ℝ))) / (a + b * (w : ℝ) ^ 2) :=
        div_le_div_of_nonneg_right scaled (denPos.le.trans den)
      _ ≤ (factor * (D * (w : ℝ))) / (b / 2 * (w : ℝ) ^ 2) :=
        div_le_div_of_nonneg_left (by positivity) denPos den
      _ = _ := by
        field_simp [bpos.ne', wpos.ne']
  · exact tendsto_const_div_atTop_nhds_zero_nat _

end QBDMathlib.Ch06

#print axioms QBDMathlib.Ch06.entropy_negligibility
#print axioms QBDMathlib.Ch06.logarithmic_entropy_sublinear
#print axioms QBDMathlib.Ch06.logarithmic_entropy_subquadratic
#print axioms QBDMathlib.Ch06.polynomial_multiplicity_entropy_negligible
```

#### `QBDMathlib.Ch06.T6_3_3_TopologicalMass` (`code/lean-mathlib/QBDMathlib/Ch06/T6_3_3_TopologicalMass.lean`)

```lean
module

public import QBD.Ch06.L6_3_4_LinearScalingOfCrossings
public import QBD.Ch06.L6_3_5_QuadraticScalingOfTorsion
public import QBDMathlib.Ch06.L6_3_6_EntropyNegligibility
public import Mathlib.Data.Nat.Choose.Basic

@[expose] public section

open QBD.Ch06
open scoped Topology

namespace QBDMathlib.Ch06

/-- With mass modeled by the converted free energy, the one-state sector
has precisely the baseline-subtracted crossing cost plus the torsional cost. -/
theorem topological_mass (b : TripartiteBraid) (diagram : BraidWord 3)
    (represents : BraidEquiv b.word diagram) (minimal : IsMinimalCrossingDiagram diagram)
    (crossingUnit torsionUnit baseline : Nat) (conversion boltzmann temperature : ℝ) :
    let energy := ((crossingQuanta crossingUnit baseline diagram - baseline : Nat) : ℝ) +
      (torsionQuanta torsionUnit b.diagramWrithe.natAbs : ℝ)
    conversion * helmholtz energy (configurationalEntropy boltzmann 1) temperature =
      conversion * (CrossingComplexity crossingUnit diagram.length +
        TorsionalComplexity torsionUnit (writhe diagram)) ∧
      ∀ other, BraidEquiv b.word other → diagram.length ≤ other.length := by
  dsimp only
  refine ⟨?_, fun other h => minimal other (represents.symm.trans h)⟩
  rw [(entropy_negligibility boltzmann _ temperature).2, linear_scaling_of_crossings,
    Nat.add_sub_cancel_left, torsion_quanta_eq_complexity]
  have same : b.diagramWrithe = writhe diagram := represents.writhe_eq
  rw [same]
  simp [QBD.Ch06.CrossingComplexity, QBD.Ch06.TorsionalComplexity,
    CrossingComplexity, TorsionalComplexity, sq_abs]

theorem distinct_twist_pairs_choose (w : Nat) :
    (distinctTwistPairs w).length = w.choose 2 := by
  induction w with
  | zero => rfl
  | succ w ih =>
    rw [distinctTwistPairs, List.length_append, List.length_map, List.length_range,
      ih, Nat.choose_succ_succ w 1, Nat.choose_one_right, Nat.add_comm]

theorem twist_pair_choose_balance (w : Nat) : 2 * w.choose 2 + w = w ^ 2 := by
  rw [← distinct_twist_pairs_choose]
  exact distinct_twist_pair_balance w

open Filter in
/-- For a fixed positive crossing diagram, the minimum crossing cost is exact.
As the torsion coordinate grows, free energy divided by the model energy tends to one. -/
theorem positive_word_mass_asymptotic {word : BraidWord n} (positive : IsPositiveWord word)
    (k : Nat) {C crossingUnit torsionUnit kB temperature : ℝ}
    (Cpos : 0 < C) (crossingNonneg : 0 ≤ crossingUnit) (torsionPos : 0 < torsionUnit)
    (kBnonneg : 0 ≤ kB) (tempNonneg : 0 ≤ temperature) (Ω : Nat → ℝ)
    (lower : ∀ w, 1 ≤ Ω w) (upper : ∀ w, Ω w ≤ C * ((w : ℝ) + 1) ^ k) :
    IsMinimalCrossingDiagram word ∧
    let energy := fun w : Nat =>
      CrossingComplexity crossingUnit word.length + TorsionalComplexity torsionUnit w
    Tendsto (fun w : Nat => helmholtz (energy w) (kB * Real.log (Ω w)) temperature / energy w)
      atTop (𝓝 1) := by
  refine ⟨positive_word_minimal positive, ?_⟩
  let energy := fun w : Nat =>
    CrossingComplexity crossingUnit word.length + TorsionalComplexity torsionUnit w
  change Tendsto (fun w : Nat => helmholtz (energy w) (kB * Real.log (Ω w)) temperature / energy w)
    atTop (𝓝 1)
  have correction := polynomial_multiplicity_entropy_negligible (a := CrossingComplexity crossingUnit word.length)
    k Cpos torsionPos kBnonneg tempNonneg Ω lower upper
  change Tendsto (fun w : Nat => temperature * (kB * Real.log (Ω w)) / energy w) atTop (𝓝 0) at correction
  have main : Tendsto (fun w : Nat => 1 - temperature * (kB * Real.log (Ω w)) / energy w) atTop (𝓝 1) := by
    simpa only [sub_zero] using
      (tendsto_const_nhds : Tendsto (fun _ : Nat => (1 : ℝ)) atTop (𝓝 1)).sub correction
  apply main.congr'
  filter_upwards [eventually_ge_atTop (1 : Nat)] with w hw
  have wpos : (0 : ℝ) < w := by exact_mod_cast (show 0 < w by omega)
  have energyPos : 0 < energy w := by
    unfold energy CrossingComplexity TorsionalComplexity
    positivity
  rw [helmholtz, sub_div, div_self energyPos.ne']

end QBDMathlib.Ch06

#print axioms QBDMathlib.Ch06.topological_mass
#print axioms QBDMathlib.Ch06.distinct_twist_pairs_choose
#print axioms QBDMathlib.Ch06.twist_pair_choose_balance
#print axioms QBDMathlib.Ch06.positive_word_mass_asymptotic
```

{/* LEAN-LIBRARY-DEPENDENCIES:END */}

\newpage
# References

### 10. **Antusch, S., Hinze, K., & Saad, S. (2026).** {#A.10}
**"Updated running quark and lepton parameters at various scales"**
- *Physical Review D, 113, 095011*
    * **Link:** [https://doi.org/10.1103/fdcc-ycph](https://doi.org/10.1103/fdcc-ycph)


**Overview:**
Updates fermion Yukawa couplings and quark mixing parameters across energy scales using low-energy inputs.

**Relevance to QBD:**
Chapter 7 uses the quoted up- and down-quark masses at 2 GeV as external benchmarks.

---

### 16. **Baader, F., & Nipkow, T. (1998).** {#A.16}
**"Term Rewriting and All That"**
    * **Link:** [http://dx.doi.org/10.1017/CBO9781139172752](http://dx.doi.org/10.1017/CBO9781139172752)


**Overview:**
Baader and Nipkow present a comprehensive guide to the theory of term rewriting systems. They cover abstract reduction systems, confluence, termination, and unification. Their work documents the core logical principles that govern how symbolic expressions can be systematically modified under a set of deterministic rewrite rules.

**Relevance to QBD:**
QBD operates as a discrete dynamical system driven by graph rewriting. In Chapter 2, we prove that the update rule is confluent and terminating within the causal horizon, ensuring that physical history is unique and well-defined. Appealing to Baader and Nipkow supplies the logical tools required for this confluence proof, showing that our local rewrite rules behave as a consistent term rewriting system.

---

### 51. **Diestel, R. (2017).** {#A.51}
**"Graph Theory (5th ed.)"**
- *Springer*
    * **Link:** [https://diestel-graph-theory.com/](https://diestel-graph-theory.com/)


**Overview:**
Diestel presents a detailed and standard textbook on graph theory. The author covers infinite graphs, graph limits, topological aspects of graphs, and the structural properties that emerge in large-scale networks. The book serves as the leading reference for advanced graph-theoretic structures.

**Relevance to QBD:**
This textbook is the foundation for the graph-theoretic proofs across the monograph. In Chapter 11, we utilize Diestel's theorems on infinite graphs to formulate the infinite-volume limit of our causal network. The connection to these results confirms that the discrete graph structures remain mathematically consistent and well-defined even when the number of vertices approaches infinity, paving the way for the continuous spacetime manifold.

---

### 124. **Maldacena, J. M. (1998).** {#A.124}
**"The Large N Limit of Superconformal Field Theories and Supergravity"**
    * **Link:** [https://arxiv.org/abs/hep-th/9711200](https://arxiv.org/abs/hep-th/9711200)


**Overview:**
Maldacena introduces the Anti-de Sitter / Conformal Field Theory (AdS/CFT) correspondence, proposing a duality between a gravity theory in the bulk of a spacetime and a gauge theory on its boundary. This holographic duality proves that continuous gravitational degrees of freedom can be completely mapped to lower-dimensional, non-gravitational quantum field theories.

**Relevance to QBD:**
This seminal duality provides the central conceptual paradigm for the holographic screens developed in Chapter 16. In QBD, the interior causal graph represents the gravitational bulk, which is mapped to a discrete boundary screen through code mappings. Maldacena's correspondence grounds the theoretical precedent for our discrete holographic mapping, demonstrating that our graph-theoretic bulk arises from a boundary code.

---

### 161. **Sachs, H. (1962).** {#A.161}
**"Über selbstkomplementäre Graphen"**
- *Publicationes Mathematicae Debrecen*, 9, 270-288
    * **Link:** [https://scispace.com/pdf/uber-selbstkomplementare-graphen-2cpuwz9n.pdf](https://scispace.com/pdf/uber-selbstkomplementare-graphen-2cpuwz9n.pdf)


**Overview:**
Sachs presents the foundational work on self-complementary graphs, which are graphs that are isomorphic to their own complement. He derives key algebraic properties and structural constraints that govern the distribution of edges in these graphs, establishing precise bounds on their cycle structure.

**Relevance to QBD:**
This reference is necessary for the tripartite braid audits conducted in Chapter 6. We model the stable particle braids using self-complementary topological configurations. Sachs's structural constraints confirm that these self-complementary configurations are protected from untying by local graph updates, supporting the stability of fermions.

---

### 183. **Verlinde, E. (2011).** {#A.183}
**"On the Origin of Gravity and the Laws of Newton"**
    * **Link:** [https://arxiv.org/abs/1001.0785](https://arxiv.org/abs/1001.0785)


**Overview:**
Verlinde proposes that gravity is not a fundamental interaction but rather an entropic force arising from information changes on holographic screens. By combining Bekenstein's horizon thermodynamics with holographic principles, he derives Newton's laws and the Einstein field equations as emergent thermodynamic equations of state.

**Relevance to QBD:**
Verlinde's entropic gravity is a central conceptual foundation for the discrete field equations formulated in Chapter 13. In QBD, the spatial curvature of the causal graph is shown to emerge from the entropic forces generated by local graph update fluxes. Verlinde's treatment supports our interpretation of gravity as an entropic force, showing that geometry is an emergent information phenomenon.

---

### 189. **Wilson, K. G. (1974).** {#A.189}
**"Confinement of quarks"**
- *Physical Review D, 10(8), 2445–2459.*
    * **Link:** [https://doi.org/10.1103/PhysRevD.10.2445](https://doi.org/10.1103/PhysRevD.10.2445)


**Overview:**
Wilson formulates gauge theory on a lattice and uses observables formed from gauge transport around closed paths to study confinement.

**Relevance to QBD:**
Chapter 2 draws an analogy between a closed graph perimeter and the closed path underlying a Wilson loop. The gauge transport is additional structure.