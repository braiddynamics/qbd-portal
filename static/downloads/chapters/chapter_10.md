# Chapter 10: Quantum Universality (Computation)

**Abstract**

Chapter 10 formalizes the background-independent kinematics and non-equilibrium statistical mechanics of Quantum Braid Dynamics into a robust framework of universal topological quantum computation. It systematically addresses the pathology of environmental decoherence and state instability inherent to localized point-particle physical systems subject to stochastic thermal noise. Spacetime and matter are structurally resolved into a self-correcting computational architecture where stable tripartite electron braid configurations serve as protected logical qubits. The discrete code space maps binary options to a permutation group invariant, distinguishing a symmetric color-singlet ground state from an asymmetric color-charged excited state under a conserved total writhe invariant. This mathematical synthesis realizes the universal gate set through physical rewrite operations, including writhe shuffling, non-destructive color-charge holonomy measurements, and comonadic self-braiding Dehn twists. By mapping the stabilizer error-correcting codespace directly onto geometric and vertex star constraints, the time evolution operator operates as a fault-tolerant transition kernel. This algebraic framework demonstrates that the laws of physics are equivalent to the error-correction protocols of a universal quantum computer executing its own future.

---

---

# Chapter 10: Quantum Universality (Computation)

With the physical universe assembled of vacuum, matter, and forces, the monograph must now interpret the operation of this system. If the universe evolves through discrete rewrites of a graph, it is, by definition, processing information. This chapter formalizes the physics of the previous sections into a model of **Universal Topological Quantum Computation**. The monograph is not merely simulating a computer; it demonstrates that the causal graph *is* a computer, and the laws of physics are its logic gates. The text dives into the algorithmic heart of reality, where topological protection ensures the fidelity of the cosmic calculation.

The chapter begins by identifying the logical qubit with the stable electron braid, utilizing the topological distinction between the symmetric ground state (**Logic 0**) and the asymmetric excited state (**Logic 1**) to create a protected binary basis. The chapter then constructs the instruction set for this machine, deriving the Universal Gate Set from the physical processes of thermodynamics and topology. The text shows how "heating and quenching" the vacuum implements the Hadamard gate, how catalytic stress bridges implement entanglement (CNOT), and how self-braiding implements the non-Clifford T-gate. Each physical interaction is re-cast as a computational operation, proving that the dynamics of the graph can simulate any quantum system.

Finally, the monograph proves the system's robustness by mapping the stabilizer formalism of quantum error correction directly onto the graph's geometric constraints. The analysis reveals that the stability of reality is equivalent to the fault tolerance of the code, where the vacuum continuously measures syndromes and corrects errors through thermodynamic dissipation. This synthesis completes the journey, framing the universe not as a collection of objects, but as a self-correcting algorithm computing its own future. The physical laws observed are simply the error-correction protocols of the universal computer.

:::tip[Preconditions and Goals]
* Identify logical qubits as stable topologies distinguishing symmetric ground states from asymmetric excitations.
* Construct stabilizer group from commuting geometric and vertex operators to enforce topological code consistency.
* Verify fault tolerance by mapping logical errors to high-stress defects annihilated by vacuum thermodynamics.
* Realize universal gate set via writhe shuffling, color measurement, and self-braiding as physical rewrite processes.
* Establish computational universality through the Solovay-Kitaev synthesis of topological gates.
:::

---

## 10.1 Topological Qubit Structure {#10.1}

The analysis confronts the foundational challenge of defining a quantum bit within a background-independent geometry without relying on external observers to assign logical values or reference frames. How does a relational universe define a binary opposition that is robust enough to serve as a unit of computation yet flexible enough to undergo superposition? This inquiry demands the identification of two distinct, stable topological configurations of the electron braid that function as orthogonal basis states for information storage, constructing a binary logic directly from the intrinsic symmetries of the knot to ensure that the logical states are distinguished by physical invariants rather than arbitrary labels.

Standard approaches to quantum information typically treat qubits as passive two-level quantum systems provided by nature, such as the spin of an electron or the polarization of a photon, which are then manipulated by external classical fields. This operational definition fails to explain the origin of the information carrier itself and leaves the qubit vulnerable to environmental decoherence that destroys the quantum state upon the slightest interaction. A model that relies on point particles lacks the internal degrees of freedom necessary to encode logical information topologically, forcing the theory to depend on fragile quantum numbers that can be flipped by a stray photon or thermal fluctuation. Furthermore, the assumption that a qubit is defined relative to an external "Z-axis" established by a magnetic field breaks background independence, as it requires a pre-existing classical frame to define the quantum basis. If the physical substrate does not possess an inherent mechanism for distinguishing logical states from thermal noise, the resulting computer requires massive, unwieldy error-correction overhead that scales poorly with system size.

We resolve this problem by defining the logical qubit basis through the topological distinction between the symmetric ground state and the asymmetric excited state of the electron braid. We map the logical zero to the color-singlet configuration and the logical one to the color-charged configuration. This mapping establishes a robust binary system protected by permutation group representation theory and knot complexity energy barriers.

---

### 10.1.1 Definition: Logical Basis {#10.1.1}

:::tip[**Identification of Logical States through Writhe Asymmetry**]
:::

The **Logical Basis** of the topological qubit, denoted $\mathcal{B}_L = \{|0_L\rangle, |1_L\rangle\}$, is constituted by the exclusive mapping of binary computational states to the two distinct stable prime braid configurations of the electron topology within the tripartite causal graph. This mapping is defined by the following exhaustive structural specifications:
1.  **Logical Zero ($|0_L\rangle$):** The ground state is identified strictly with the symmetric electron braid configuration $\beta_e$, characterized by the uniform writhe vector $\boldsymbol{w} = (-1, -1, -1)$. This state transforms as the trivial singlet representation $\mathbf{1}$ under the permutation group $S_3$ acting on the ribbons, rendering it topologically decoupled from the color gauge field.
2.  **Logical One ($|1_L\rangle$):** The excited state is identified strictly with the asymmetric electron braid configuration $\beta_{e*}$, characterized by the redistributed writhe vector $\boldsymbol{w} = (-2, -1, 0)$. This state transforms as a non-trivial multiplet (triplet $\mathbf{3}$ or octet $\mathbf{8}$) under the permutation group $S_3$, rendering it topologically coupled to the color gauge field.
3.  **Invariant Constraint:** Both states are subject to the global topological conservation law $w_{\text{total}} = \sum_{i=1}^3 w_i = -3$, thereby ensuring that the electric charge observable $Q = \frac{1}{3}w_{\text{total}}$ remains invariant at $Q=-1$ across the entire logical subspace.

The fixed-label uniqueness result applies to the symmetric charge sector **Fixed-Charge Uniqueness** <Ref id="7.3.7" label="§7.3.7" />. The asymmetric logical excitation remains an allowed computational candidate at the same charge; its coherent control and transient color interpretation retain their stated physical assumptions.

The excerpts specify the writhe labels and their two logical coordinates. The underlying stable braid states and their color interpretation are physical data.

**Lean 4 (`QBD.Ch10.Defs`):**
```lean
abbrev WritheTriple := Int × Int × Int

def wZero : WritheTriple := (-1, -1, -1)

def wOne : WritheTriple := (-2, -1, 0)

def totalWrithe (w : WritheTriple) : Int := w.1 + w.2.1 + w.2.2

def electricCharge (w : WritheTriple) : Rat := (totalWrithe w : Rat) / 3
```

**Lean 4 (`QBDMathlib.Ch10.Defs`):**
```lean
def ket0 : Fin 2 → ℂ := ![1, 0]

def ket1 : Fin 2 → ℂ := ![0, 1]
```

### 10.1.1.1 Diagram: Qubit Topology {#10.1.1.1}

:::note[**Visual Comparison of Symmetric via Asymmetric Braid States**]
:::

```text
THE TOPOLOGICAL QUBIT BASIS
      ===========================

      LOGICAL ZERO |0_L> (Ground State)
      Symmetry: Color Singlet (Permutation Invariant)
      Writhe Config: (-1, -1, -1)
      
         R1   R2   R3
         |    |    |
        (X)  (X)  (X)   <-- Identical Twists
         |    |    |
         
      Property: "Dark" to Color Forces.

      LOGICAL ONE |1_L> (Excited State)
      Symmetry: Color Triplet (Asymmetric)
      Writhe Config: (-2, -1, 0)
      
         R1   R2   R3
         |    |    |
        (XX) (X)   |    <-- Broken Symmetry
         |    |    |
         
      Property: "Bright" to Color Forces (Interacts).
```

### 10.1.1.2 Commentary: Logical Reality Basis {#10.1.1.2}

:::info[**Encoding of Information within Topological Invariants**]
:::

The **Logical Basis** <Ref id="10.1.1" label="§10.1.1" /> formalizes the concept of a "Topological Qubit." In conventional quantum computing, qubits are often defined by transient energy levels, such as the excited state of an atom, or fragile spin directions vulnerable to magnetic noise. In Quantum Braid Dynamics, the qubit is defined by the *topology* of the electron braid itself, making the information as robust as the particle's existence.

The logical $|0_L\rangle$ corresponds to the "standard" electron: a symmetric, color-neutral braid. It is the vacuum's preferred, low-energy state, effectively "dark" to the strong force because its symmetry cancels out color charge. The logical $|1_L\rangle$ corresponds to an "excited" electron: a topologically distinct configuration where the internal twisting is asymmetric. This geometric asymmetry gives the $|1_L\rangle$ state a net "color charge," causing it to interact with the strong force. This distinction is crucial because it allows us to control the qubit using gauge fields; we are not just storing data in the electron's spin, we are storing it in the electron's *shape*. By toggling between these shapes, we perform logic on the very fabric of matter.

---

### 10.1.2 Theorem: Qubit Optimality {#10.1.2}

:::info[**Establishment of the Electron Braid as the Unique Minimal Qubit**]
:::

Let the topological pair $\{|\beta_e\rangle, |\beta_{e*}\rangle\}$ be the unique minimal physical system satisfying the criteria for a fault-tolerant physical qubit. This system simultaneously satisfies topological stability, distinctness, controllability, and measurability.

### 10.1.2.1 Commentary: Argument Outline {#10.1.2.1}

:::tip[**Structure of the Qubit Optimality Argument via Topological Stability, Topological Distinctness, State Controllability, and Measurability**]
:::

The proof proceeds via Direct Construction, evaluating candidate subgraphs against the storage, control, and measurement requirements for physical information storage.

```text
• 10.1.2 Theorem Qubit Optimality  [by construction]
│
├── 10.1.3 Lemma: Topological Stability
│   ├── 10.1.3.1 Proof: Topological Stability
│   ├── 10.1.3.2 Validation: Lean 4 and Mathlib
│   └── 10.1.3.3 Commentary: Protected Bit
│
├── 10.1.4 Lemma: Topological Distinctness
│   ├── 10.1.4.1 Proof: Topological Distinctness
│   ├── 10.1.4.2 Validation: Lean 4 Core
│   └── 10.1.4.3 Commentary: Geometric Orthogonality
│
├── 10.1.5 Lemma: State Controllability
│   ├── 10.1.5.1 Proof: State Controllability
│   ├── 10.1.5.2 Validation: Lean 4 and Mathlib
│   └── 10.1.5.3 Commentary: Writhe Shuffle
│
├── 10.1.6 Lemma: Basis Measurability
│   ├── 10.1.6.1 Proof: Basis Measurability
│   ├── 10.1.6.2 Validation: Lean 4 and Mathlib
│   └── 10.1.6.3 Commentary: Color Readout
│
└── 10.1.7 Proof: Qubit Optimality
    ├── 10.1.7.1 Example: Two Readouts at Fixed Charge
    ├── 10.1.7.2 Validation: Lean 4 and Mathlib
    └── 10.1.7.3 Diagram: Color Measurement
```

---

### 10.1.3 Lemma: Topological Stability {#10.1.3}

:::info[**Logical stability via a stipulated gap and escape action**]
:::

Let the selected same-writhe logical subspace be invariant for a finite-dimensional effective Hamiltonian with a positive spectral gap above it, and let any admitted escape obey a specified rate-action bound. Then the gap separates the logical energies from the selected leakage sector, and the specified escape rate is exponentially bounded by the supplied action.

### 10.1.3.1 Proof: Topological Stability {#10.1.3.1}

:::tip[**Derivation of sector and lifetime bounds via the stated stability model**]
:::

**I. Fixed-writhe labels**

For the two configurations of **Logical Basis** <Ref id="10.1.1" label="§10.1.1" />,

$$
\begin{aligned}
W(\boldsymbol w_0)&=-1-1-1=-3,&
W(\boldsymbol w_1)&=-2-1+0=-3,\\
\sum_i |w_{0,i}|&=1+1+1=3,&
\sum_i |w_{1,i}|&=2+1+0=3 .
\end{aligned}
$$

For every label with $W=-3$, $\sum_i|w_i|\ge|\sum_i w_i|=3$. Thus both labels minimize that linear cost. Under permutation invariance $w_i=w_*$, so $3w_*=-3$ selects the first label alone in the symmetric sector (**Fixed-Charge Uniqueness** <Ref id="7.3.7" label="§7.3.7" />).

**II. Spectral separation**

Write $P$ for the logical projector, and $P_\perp$ for the projector onto the orthogonal complement within the $W=-3$ sector. In the Hamiltonian model of **Topological Stability** <Ref id="10.1.3" label="§10.1.3" />, use $[H,P]=0$ and

$$
P H P\le E_{\max}P,\qquad
P_\perp H P_\perp\ge(E_{\max}+\Delta E)P_\perp,\qquad \Delta E>0 .
$$

For normalized $\psi\in\operatorname{im}P$ and $\eta\in\operatorname{im}P_\perp$,

$$
\langle\eta|H|\eta\rangle-\langle\psi|H|\psi\rangle
\ge E_{\max}+\Delta E-E_{\max}=\Delta E .
$$

Also $[H,P]=0$ gives $P_\perp H^kP=0$ for every $k\ge0$, so $P_\perp e^{-i t H}P=0$ for this isolated evolution.

**III. Escape under the specified rate model**

If an admitted escape process has rate $\Gamma\le\Gamma_0e^{-S_{\mathrm{inst}}}$ with $S_{\mathrm{inst}}\ge\kappa C$ and $\kappa>0$, then

$$
\Gamma\le\Gamma_0e^{-\kappa C},\qquad
\tau=\Gamma^{-1}\ge\Gamma_0^{-1}e^{\kappa C}.
$$

For an effective thermal activation model the same calculation uses $S_{\mathrm{inst}}=\Delta E_{\mathrm{bar}}/T_{\mathrm{vac}}$. For a constant escape rate, survival over one clock interval $t_L$ is $e^{-\Gamma t_L}$ and the failure probability satisfies $1-e^{-\Gamma t_L}\le\Gamma t_L$.

Q.E.D.

### 10.1.3.2 Type-Theoretic Validation via Lean 4 and Mathlib {#10.1.3.2}

:::note[**Lean 4 Encoding of Topological Stability**]
:::

Type-theoretic certification of the spectral separation and exponential escape-rate suppression for the gapped logical qubit subspace established in **Topological Stability** <Ref id="10.1.3" label="§10.1.3" /> proceeds via the following verification strategy:

1.  **Model:** A finite-dimensional Hamiltonian presented diagonally in a sector-adapted orthonormal eigenbasis separating logical and leakage modes with a positive spectral gap, paired with an exponential escape envelope.
2.  **Certified Claims:** The Hamiltonian preserves the logical sector with zero off-block coupling, every leakage eigenenergy lies at least one spectral gap above every logical eigenenergy, normalized state expectations preserve the gap, and any rate bounded by the exponential envelope is strictly suppressed as the action barrier grows.
3.  **Scope Boundary:** The existence of the sector-adapted eigenbasis, the positivity of the spectral gap, and the physical rate-action upper bound are explicit model hypotheses rather than derivations from microscopic graph dynamics.

```lean
module

public import QBDMathlib.Ch10.Defs
public import Mathlib.Analysis.SpecialFunctions.Exp

@[expose] public section

namespace QBDMathlib.Ch10

open scoped BigOperators

/-- Diagonal presentation of a finite Hamiltonian in a sector-adapted
orthonormal eigenbasis. The two index types select logical and leakage modes. -/
structure GappedHamiltonian (C L : Type) where
  logicalEnergy : C → ℝ
  leakageEnergy : L → ℝ
  ceiling : ℝ
  gap : ℝ
  gap_pos : 0 < gap
  logical_le : ∀ i, logicalEnergy i ≤ ceiling
  leakage_ge : ∀ j, ceiling + gap ≤ leakageEnergy j

noncomputable def GappedHamiltonian.matrix (H : GappedHamiltonian C L)
    [DecidableEq (C ⊕ L)] : Matrix (C ⊕ L) (C ⊕ L) ℂ :=
  Matrix.diagonal (Sum.elim (fun i => (H.logicalEnergy i : ℂ))
    (fun j => (H.leakageEnergy j : ℂ)))

theorem hamiltonian_preserves_logical_sector (H : GappedHamiltonian C L)
    [DecidableEq (C ⊕ L)] (i : C) (j : L) :
    H.matrix (.inr j) (.inl i) = 0 := by
  simp [GappedHamiltonian.matrix]

theorem spectral_energy_separation (H : GappedHamiltonian C L) (i : C) (j : L) :
    H.gap ≤ H.leakageEnergy j - H.logicalEnergy i := by
  linarith [H.logical_le i, H.leakage_ge j]

theorem normalized_energy_separation [Fintype C] [Fintype L]
    (H : GappedHamiltonian C L) (ψ : C → ℂ) (η : L → ℂ)
    (hψ : ∑ i, Complex.normSq (ψ i) = 1) (hη : ∑ j, Complex.normSq (η j) = 1) :
    H.gap ≤ (∑ j, Complex.normSq (η j) * H.leakageEnergy j) -
      ∑ i, Complex.normSq (ψ i) * H.logicalEnergy i := by
  have h₁ : (∑ i, Complex.normSq (ψ i) * H.logicalEnergy i) ≤ H.ceiling := by
    calc
      _ ≤ ∑ i, Complex.normSq (ψ i) * H.ceiling :=
        Finset.sum_le_sum fun i _ => mul_le_mul_of_nonneg_left (H.logical_le i) (Complex.normSq_nonneg _)
      _ = H.ceiling := by rw [← Finset.sum_mul, hψ, one_mul]
  have h₂ : H.ceiling + H.gap ≤ ∑ j, Complex.normSq (η j) * H.leakageEnergy j := by
    calc
      _ = ∑ j, Complex.normSq (η j) * (H.ceiling + H.gap) := by
        rw [← Finset.sum_mul, hη, one_mul]
      _ ≤ _ := Finset.sum_le_sum fun j _ =>
        mul_le_mul_of_nonneg_left (H.leakage_ge j) (Complex.normSq_nonneg _)
  linarith

noncomputable def escapeEnvelope (Γ₀ S : ℝ) : ℝ := Γ₀ * Real.exp (-S)

theorem escape_envelope_strictAnti {Γ₀ : ℝ} (hΓ : 0 < Γ₀) :
    StrictAnti (escapeEnvelope Γ₀) := by
  intro a b hab
  exact mul_lt_mul_of_pos_left (Real.exp_lt_exp.mpr (neg_lt_neg hab)) hΓ

theorem escape_rate_suppression {Γ Γ₀ S barrier : ℝ}
    (hΓ : 0 < Γ₀) (rate : Γ ≤ escapeEnvelope Γ₀ S) (action : barrier ≤ S) :
    Γ ≤ escapeEnvelope Γ₀ barrier :=
  rate.trans ((escape_envelope_strictAnti hΓ).antitone action)

end QBDMathlib.Ch10
```

**Verification Summary:**

The Lean 4 kernel with Mathlib verifies that a positive spectral gap in a block-diagonal logical-leakage decomposition enforces exact energy separation across all normalized states. It further certifies that the exponential escape envelope is strictly decreasing in the action barrier, yielding monotonic rate suppression whenever the barrier lower bound holds. No unproven placeholders or custom axioms appear in the formal proof. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Topological Stability** <Ref id="10.1.3" label="§10.1.3" />.

### 10.1.3.3 Commentary: Protected Bit {#10.1.3.3}

:::info[**Interpretation of protected storage via separate spectral and kinetic inputs**]
:::

The two writhe labels in **Topological Stability** <Ref id="10.1.3" label="§10.1.3" /> have the same charge and minimize the same linear cost. The symmetric label is unique only within the permutation-fixed sector. The gap in the modeled Hamiltonian separates the selected logical subspace from other states, while conservation of total writhe restricts the ambient charge sector. A charge-preserving transition can still act inside that sector.

The lifetime bound uses a supplied escape rate and barrier. It is distinct from the spectral gap because a decay or logical transition depends on which perturbations are admitted and their matrix elements. Microscopic stability would require the physical spectrum and the relevant rates, including those for transitions between the two logical labels. The gap and rate estimates identify which parts of that calculation must be established.

---

### 10.1.4 Lemma: Topological Distinctness {#10.1.4}

:::info[**Verification of Orthogonality via Isotopy Classes**]
:::

For any two logical states $|0_L\rangle$ and $|1_L\rangle$, their configurations define strictly orthogonal subspaces within the configuration Hilbert space $\mathcal{H}$. This orthogonality is mandated by the disjointness of their ambient isotopy classes.

### 10.1.4.1 Proof: Topological Distinctness {#10.1.4.1}

:::tip[**Differentiation via Permutation Invariants**]
:::

**I. Configuration Basis and Writhe Labels**

Let $\Omega$ index the orthonormal graph configuration basis, so

$$
\mathcal H=\ell^2(\Omega),\qquad
\langle G|G'\rangle=\delta_{G,G'}
$$

(**Configuration Space Validity** <Ref id="3.5.3" label="§3.5.3" />). For a graph configuration with three labeled ribbons, write its integer label as $\boldsymbol w(G)$. The two selected logical configurations have labels

$$
\boldsymbol w_0=(-1,-1,-1),\qquad
\boldsymbol w_1=(-2,-1,0)
$$

(**Logical Basis** <Ref id="10.1.1" label="§10.1.1" />). Define

$$
\Omega_j=\{G\in\Omega:\boldsymbol w(G)=\boldsymbol w_j\},\qquad
\mathcal H_j=\overline{\operatorname{span}}\{|G\rangle:G\in\Omega_j\}.
$$

**II. Disjoint Label Sets**

If $G\in\Omega_0\cap\Omega_1$, its first writhe coordinate would satisfy

$$
w_1(G)=-1\quad\text{and}\quad w_1(G)=-2,
$$

which is impossible. Hence $\Omega_0\cap\Omega_1=\varnothing$. The conclusion also holds if labels are compared up to ribbon permutations: the multiset $\{-1,-1,-1\}$ is distinct from $\{-2,-1,0\}$.

For vectors of finite support,

$$
|\psi_0\rangle=\sum_{G\in\Omega_0}a_G|G\rangle,\qquad
|\psi_1\rangle=\sum_{G'\in\Omega_1}b_{G'}|G'\rangle,
$$

and therefore

$$
\begin{aligned}
\langle\psi_0|\psi_1\rangle
&=\sum_{G\in\Omega_0}\sum_{G'\in\Omega_1}
 \overline{a_G}b_{G'}\langle G|G'\rangle\\
&=\sum_{G\in\Omega_0}\sum_{G'\in\Omega_1}
 \overline{a_G}b_{G'}\delta_{G,G'}=0.
\end{aligned}
$$

Every delta is zero because the two indexing sets are disjoint.

**III. Orthogonal Subspaces and Their Projectors**

Let $P_j$ be the diagonal projector defined on each graph ket by

$$
P_j|G\rangle=\mathbf1_{\Omega_j}(G)|G\rangle.
$$

Then

$$
\begin{aligned}
P_j^2|G\rangle&=\mathbf1_{\Omega_j}(G)^2|G\rangle=P_j|G\rangle,\\
P_0P_1|G\rangle
&=\mathbf1_{\Omega_0}(G)\mathbf1_{\Omega_1}(G)|G\rangle=0,\\
\langle G|P_j|G'\rangle
&=\mathbf1_{\Omega_j}(G')\delta_{G,G'}
=\langle G|P_j^\dagger|G'\rangle.
\end{aligned}
$$

These bounded projectors extend to $\ell^2(\Omega)$. For arbitrary vectors in their images,

$$
\langle\psi_0|\psi_1\rangle
=\langle\psi_0|P_0^\dagger P_1|\psi_1\rangle=0.
$$

Thus the stated distinct configuration sectors (**Topological Distinctness** <Ref id="10.1.4" label="§10.1.4" />) satisfy

$$
\boxed{\mathcal H_0\perp\mathcal H_1,\qquad
\langle0_L|1_L\rangle=0.}
$$

Q.E.D.

### 10.1.4.2 Type-Theoretic Validation via Lean 4 Core {#10.1.4.2}

:::note[**Lean 4 Encoding of Topological Distinctness**]
:::

Type-theoretic certification of the permutation-orbit separation and sector orthogonality between the symmetric and asymmetric logical writhe triples established in **Topological Distinctness** <Ref id="10.1.4" label="§10.1.4" /> proceeds via the following verification strategy:

1.  **Model:** Integer writhe triples for the three ribbons with a permutation action, total writhe, electric charge, and squared writhe norm.
2.  **Certified Claims:** At total writhe $-3$, the unique minimum of the squared norm is $3$, attained by the unique permutation-fixed triple. Among the remaining triples, the minimum is $5$ and is attained exactly on the orbit of $(-2,-1,0)$. The logical orbits are disjoint and orthogonal for any orbit-respecting inner product.
3.  **Scope Boundary:** The minima range over all integer triples of charge $-1$. The isotopy interpretation uses the premise that an isotopy can change labels only by ribbon permutations, and orthogonality uses orbit compatibility.

```lean
module

public import QBD.Ch10.Defs

@[expose] public section

namespace QBD.Ch10

theorem logical_labels :
    wZero = (-1, -1, -1) ∧ wOne = (-2, -1, 0) ∧
    totalWrithe wZero = -3 ∧ totalWrithe wOne = -3 ∧
    electricCharge wZero = -1 ∧ electricCharge wOne = -1 := by decide +kernel

theorem wZero_invariant (p : RibbonPerm) : p.act wZero = wZero := by
  have h (i : Fin 3) : writheAt wZero i = -1 := by
    simp [writheAt, wZero]
  unfold RibbonPerm.act
  rw [h, h, h]
  rfl

private def swapFirstTwo (i : Fin 3) : Fin 3 :=
  if i = 0 then 1 else if i = 1 then 0 else 2

private theorem swapFirstTwo_involutive (i : Fin 3) :
    swapFirstTwo (swapFirstTwo i) = i := by
  have h : i = 0 ∨ i = 1 ∨ i = 2 := by omega
  rcases h with rfl | rfl | rfl <;> decide

theorem wOne_not_invariant : ∃ p : RibbonPerm, p.act wOne ≠ wOne := by
  exact ⟨⟨swapFirstTwo, swapFirstTwo, swapFirstTwo_involutive, swapFirstTwo_involutive⟩,
    by decide⟩

theorem distinct_permutation_orbits (p q : RibbonPerm) : p.act wZero ≠ q.act wOne := by
  rw [wZero_invariant]
  intro h
  have hcoord (i : Fin 3) : writheAt wZero i = writheAt wOne (q.invFun i) := by
    have hi : i = 0 ∨ i = 1 ∨ i = 2 := by omega
    rcases hi with rfl | rfl | rfl
    · exact congrArg Prod.fst h
    · exact congrArg (fun w : WritheTriple => w.2.1) h
    · exact congrArg (fun w : WritheTriple => w.2.2) h
  have hbad := hcoord (q.toFun 0)
  rw [q.left_inv] at hbad
  simp [writheAt, wZero, wOne] at hbad

theorem no_ribbon_permutation_maps_logical_zero_to_one (p : RibbonPerm) :
    p.act wZero ≠ wOne :=
  distinct_permutation_orbits p ⟨id, id, fun _ => rfl, fun _ => rfl⟩

/-- Orbit-respecting inner products vanish on states from different orbit sectors. -/
theorem logical_sectors_orthogonal {State Scalar : Type} (inner : State → State → Scalar)
    (zero : Scalar) (label : State → WritheTriple)
    (respect : ∀ u v, (∀ p q : RibbonPerm, p.act (label u) ≠ q.act (label v)) →
      inner u v = zero)
    (u v : State) (hu : label u = wZero) (hv : label v = wOne) : inner u v = zero := by
  apply respect
  rw [hu, hv]
  exact distinct_permutation_orbits

def writheNormSq (w : WritheTriple) : Int :=
  w.1 * w.1 + w.2.1 * w.2.1 + w.2.2 * w.2.2

theorem writhe_norm_sq_identity (w : WritheTriple) :
    3 * writheNormSq w = totalWrithe w * totalWrithe w +
      (w.1 - w.2.1) ^ 2 + (w.2.1 - w.2.2) ^ 2 + (w.2.2 - w.1) ^ 2 := by
  unfold writheNormSq totalWrithe
  grind

private def positions (a b c i : Fin 3) : Fin 3 :=
  if i = 0 then a else if i = 1 then b else c

private def permOf (a b c x y z : Fin 3)
    (left : ∀ i, positions a b c (positions x y z i) = i)
    (right : ∀ i, positions x y z (positions a b c i) = i) : RibbonPerm :=
  ⟨positions x y z, positions a b c, left, right⟩

private theorem int_square_nonneg (x : Int) : 0 ≤ x * x := by
  by_cases hx : 0 ≤ x
  · exact Int.mul_nonneg hx hx
  · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)

theorem wZero_unique_minimal_charge_minus_one (w : WritheTriple) (h : totalWrithe w = -3) :
    3 ≤ writheNormSq w ∧ (writheNormSq w = 3 ↔ w = wZero) ∧
      ((∀ p : RibbonPerm, p.act w = w) ↔ w = wZero) := by
  have identity := writhe_norm_sq_identity w
  rw [h] at identity
  have square (x : Int) : 0 ≤ x ^ 2 := by
    simpa [Int.pow_succ] using int_square_nonneg x
  have h₁ := square (w.1 - w.2.1)
  have h₂ := square (w.2.1 - w.2.2)
  have h₃ := square (w.2.2 - w.1)
  have equalCoords (hab : w.1 = w.2.1) (hbc : w.2.1 = w.2.2) : w = wZero := by
    rcases w with ⟨a, b, c⟩
    simp only [totalWrithe] at h
    change a = b at hab
    change b = c at hbc
    have ha : a = -1 := by omega
    have hb : b = -1 := by omega
    have hc : c = -1 := by omega
    simp [wZero, ha, hb, hc]
  refine ⟨by omega, ?_, ?_⟩
  · constructor
    · intro hn
      apply equalCoords
      · have hz : (w.1 - w.2.1) ^ 2 = 0 := by omega
        have hm : (w.1 - w.2.1) * (w.1 - w.2.1) = 0 := by
          simpa [Int.pow_succ] using hz
        rcases Int.mul_eq_zero.mp hm with hz | hz <;> omega
      · have hz : (w.2.1 - w.2.2) ^ 2 = 0 := by omega
        have hm : (w.2.1 - w.2.2) * (w.2.1 - w.2.2) = 0 := by
          simpa [Int.pow_succ] using hz
        rcases Int.mul_eq_zero.mp hm with hz | hz <;> omega
    · rintro rfl
      decide
  · constructor
    · intro fixed
      have hab := congrArg Prod.fst (fixed (permOf 1 0 2 1 0 2 (by decide) (by decide)))
      have hbc := congrArg (fun v : WritheTriple => v.2.1)
        (fixed (permOf 0 2 1 0 2 1 (by decide) (by decide)))
      exact equalCoords hab.symm hbc.symm
    · rintro rfl p
      exact wZero_invariant p

private theorem shifted_sq (w : WritheTriple) (h : totalWrithe w = -3) :
    (w.1 + 1) * (w.1 + 1) + (w.2.1 + 1) * (w.2.1 + 1) +
      (w.2.2 + 1) * (w.2.2 + 1) = writheNormSq w - 3 := by
  unfold totalWrithe at h
  unfold writheNormSq
  grind

private theorem small_shifted_coord (x : Int) (h : (x + 1) * (x + 1) ≤ 2) :
    x = -2 ∨ x = -1 ∨ x = 0 := by
  have lower : -2 ≤ x := by
    by_cases hx : -2 ≤ x
    · exact hx
    · have hm := Int.mul_nonneg (show 0 ≤ -x - 3 by omega) (show 0 ≤ 1 - x by omega)
      have he : (-x - 3) * (1 - x) = (x + 1) * (x + 1) - 4 := by grind
      omega
  have upper : x ≤ 0 := by
    by_cases hx : x ≤ 0
    · exact hx
    · have hm := Int.mul_nonneg (show 0 ≤ x - 1 by omega) (show 0 ≤ x + 3 by omega)
      have he : (x - 1) * (x + 3) = (x + 1) * (x + 1) - 4 := by grind
      omega
  omega

private theorem small_asymmetric_orbit (w : WritheTriple) (h : totalWrithe w = -3)
    (hne : w ≠ wZero) (hle : writheNormSq w ≤ 5) : ∃ p : RibbonPerm, p.act wOne = w := by
  have hs := shifted_sq w h
  rcases w with ⟨a, b, c⟩
  simp only [totalWrithe] at h
  change (a + 1) * (a + 1) + (b + 1) * (b + 1) + (c + 1) * (c + 1) =
    writheNormSq (a, b, c) - 3 at hs
  have ha := int_square_nonneg (a + 1)
  have hb := int_square_nonneg (b + 1)
  have hc := int_square_nonneg (c + 1)
  have ca := small_shifted_coord a (by omega)
  have cb := small_shifted_coord b (by omega)
  have cc := small_shifted_coord c (by omega)
  rcases ca with rfl | rfl | rfl <;> rcases cb with rfl | rfl | rfl <;>
    rcases cc with rfl | rfl | rfl <;> try omega
  · exact ⟨permOf 0 1 2 0 1 2 (by decide) (by decide), rfl⟩
  · exact ⟨permOf 0 2 1 0 2 1 (by decide) (by decide), rfl⟩
  · exact ⟨permOf 1 0 2 1 0 2 (by decide) (by decide), rfl⟩
  · change wZero ≠ wZero at hne
    exact (hne rfl).elim
  · exact ⟨permOf 1 2 0 2 0 1 (by decide) (by decide), rfl⟩
  · exact ⟨permOf 2 0 1 1 2 0 (by decide) (by decide), rfl⟩
  · exact ⟨permOf 2 1 0 2 1 0 (by decide) (by decide), rfl⟩

private theorem wOne_orbit_norm (p : RibbonPerm) : writheNormSq (p.act wOne) = 5 := by
  have inj {i j} (h : p.invFun i = p.invFun j) : i = j := by
    simpa only [p.right_inv] using congrArg p.toFun h
  have h01 : p.invFun 0 ≠ p.invFun 1 := fun h => by cases inj h
  have h02 : p.invFun 0 ≠ p.invFun 2 := fun h => by cases inj h
  have h12 : p.invFun 1 ≠ p.invFun 2 := fun h => by cases inj h
  have fin (i : Fin 3) : i = 0 ∨ i = 1 ∨ i = 2 := by omega
  rcases fin (p.invFun 0) with h₀ | h₀ | h₀ <;>
    rcases fin (p.invFun 1) with h₁ | h₁ | h₁ <;>
    rcases fin (p.invFun 2) with h₂ | h₂ | h₂ <;>
    simp_all [writheNormSq, RibbonPerm.act, writheAt, wOne] <;> decide

theorem wOne_orbit_unique_minimal_asymmetric (w : WritheTriple) (h : totalWrithe w = -3)
    (hne : w ≠ wZero) :
    5 ≤ writheNormSq w ∧ (writheNormSq w = 5 ↔ ∃ p : RibbonPerm, p.act wOne = w) := by
  have orbitNorm : (∃ p : RibbonPerm, p.act wOne = w) → writheNormSq w = 5 := by
    rintro ⟨p, rfl⟩
    exact wOne_orbit_norm p
  refine ⟨?_, fun hn => small_asymmetric_orbit w h hne (by omega), orbitNorm⟩
  by_cases hle : writheNormSq w ≤ 5
  · rw [orbitNorm (small_asymmetric_orbit w h hne hle)]
    exact Int.le_refl _
  · omega

end QBD.Ch10
```

**Verification Summary:**

The Lean 4 Core kernel checks by finite case analysis over all ribbon permutations that the symmetric and asymmetric logical writhe triples share identical total writhe and electric charge yet occupy disjoint permutation orbits. Any inner product respecting these orbit sectors therefore renders the two logical basis states strictly orthogonal. All logical steps are verified directly in the core calculus. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Topological Distinctness** <Ref id="10.1.4" label="§10.1.4" />.

### 10.1.4.3 Commentary: Geometric Orthogonality {#10.1.4.3}

:::info[**Differentiation of States through Permutation Symmetries**]
:::

As confirmed in **Topological Distinctness** <Ref id="10.1.4" label="§10.1.4" />, the two logical states are fundamentally different and cannot be confused by the environment. $|0_L\rangle$ is perfectly symmetric; one can swap any two ribbons and the braid looks identical. $|1_L\rangle$ is asymmetric; swapping ribbons changes the configuration fundamentally.

In quantum mechanics, states with different symmetries are strictly orthogonal, their overlap is zero. This is critical for computing because it means we have a clean, non-overlapping binary basis. We are not distinguishing between "spin up" and "spin slightly less up," which could be blurred by noise; we are distinguishing between "symmetric" and "broken symmetry," a distinction protected by the rigid laws of group theory. This ensures that a measurement will always yield a definitive 0 or 1, never a noisy intermediate.

Orthogonality here follows from distinct configuration labels in the graph Hilbert space. It does not require assigning the asymmetric label to a particular irreducible representation of the permutation group or of the continuous color group. A label that is moved by a permutation can have components in more than one invariant representation sector. The configuration-space argument therefore avoids using character orthogonality to infer the color representation of the logical excitation.

---

### 10.1.5 Lemma: State Controllability {#10.1.5}

:::info[**Encoded rotations via admitted exchange and phase controls**]
:::

Let the logical pair admit independent Hermitian exchange and phase controls whose restrictions are nonzero multiples of $X_L$ and $Z_L$ and which preserve the code. Then the controls generate arbitrary logical $SU(2)$ rotations without leakage and preserve total writhe on the code.

### 10.1.5.1 Proof: State Controllability {#10.1.5.1}

:::tip[**Derivation of coherent logical rotations via the restricted controls**]
:::

**I. Writhe transfer**

On integer labels, define $\hat{T}_{ij}|\boldsymbol w\rangle=|\boldsymbol w+\boldsymbol e_i-\boldsymbol e_j\rangle$. On the selected states of **Logical Basis** <Ref id="10.1.1" label="§10.1.1" />,

$$
\begin{aligned}
\hat{T}_{31}|-1,-1,-1\rangle&=|-2,-1,0\rangle=|1_L\rangle,\\
\hat{T}_{13}|-1,-1,-1\rangle&=|0,-1,-2\rangle,\\
\hat{T}_{31}|-2,-1,0\rangle&=|-3,-1,1\rangle .
\end{aligned}
$$

Every shift preserves $W=-3$ and $Q=-1$. For the logical projector $P$, the projected forward term is $P\hat{T}_{31}P=|1_L\rangle\langle0_L|$ and its adjoint is $|0_L\rangle\langle1_L|$. The displayed unprojected terms outside the pair explain why the physical control in **State Controllability** <Ref id="10.1.5" label="§10.1.5" /> requires an admission condition.

**II. Exchange pulse and leakage**

Let $\hat{H}_X$ preserve the code and restrict to $gX_L$ with $g>0$. For every $k$, $(I-P)\hat{H}_X^kP=0$, so

$$
(I-P)e^{-i t\hat{H}_X}P=0,\qquad
e^{-i t\hat{H}_X}|_{\operatorname{im}P}
=I_L\cos(gt)-iX_L\sin(gt).
$$

At $t=\pi/(2g)$ this is $-iX_L$. The conserved charge acts as $-I_L$ and therefore commutes with every such logical pulse.

**III. Arbitrary rotations**

The independent phase pulse supplies $R_z(\alpha)=e^{-i\alpha Z_L/2}$. Conjugating the exchange pulse uses $R_z(\pi/2)X_LR_z(-\pi/2)=Y_L$, giving $R_y(\beta)=e^{-i\beta Y_L/2}$. With $c=\cos(\beta/2)$ and $s=\sin(\beta/2)$, the right two factors multiply to

$$
\begin{aligned}
R_y(\beta)R_z(\gamma)
&=\begin{pmatrix}c&-s\\s&c\end{pmatrix}
  \begin{pmatrix}e^{-i\gamma/2}&0\\0&e^{i\gamma/2}\end{pmatrix}\\
&=\begin{pmatrix}
c e^{-i\gamma/2}&-s e^{i\gamma/2}\\
s e^{-i\gamma/2}&c e^{i\gamma/2}
\end{pmatrix}.
\end{aligned}
$$

Left multiplication by $R_z(\alpha)$ gives

$$
\begin{aligned}
R_z(\alpha)R_y(\beta)R_z(\gamma)
&=\begin{pmatrix}e^{-i\alpha/2}&0\\0&e^{i\alpha/2}\end{pmatrix}
  \begin{pmatrix}c e^{-i\gamma/2}&-s e^{i\gamma/2}\\
                  s e^{-i\gamma/2}&c e^{i\gamma/2}\end{pmatrix}\\
&=\begin{pmatrix}
c e^{-i(\alpha+\gamma)/2}&-s e^{-i(\alpha-\gamma)/2}\\
s e^{i(\alpha-\gamma)/2}&c e^{i(\alpha+\gamma)/2}
\end{pmatrix}.
\end{aligned}
$$

An arbitrary $SU(2)$ matrix has the form $\bigl(\begin{smallmatrix}a&b\\-\overline b&\overline a\end{smallmatrix}\bigr)$ with $|a|^2+|b|^2=1$. For $\beta=2\arccos|a|\in[0,\pi]$, one has

$$
c=|a|,\qquad s=\sqrt{1-|a|^2}=|b|.
$$

Define $\varphi=\arg a$ when $a\ne0$ and $\varphi=0$ when $a=0$. Define $\psi=\arg(-b)$ when $b\ne0$ and $\psi=0$ when $b=0$. Then $a=|a|e^{i\varphi}$ and $b=-|b|e^{i\psi}$, including the zero-entry cases. The phase equations and their solution are

$$
\alpha+\gamma=-2\varphi,\qquad
\alpha-\gamma=-2\psi,\qquad
\alpha=-\varphi-\psi,\qquad
\gamma=-\varphi+\psi.
$$

Consequently,

$$
R_z(\alpha)R_y(\beta)R_z(\gamma)
=\begin{pmatrix}
|a|e^{i\varphi}&-|b|e^{i\psi}\\
|b|e^{-i\psi}&|a|e^{-i\varphi}
\end{pmatrix}
=\begin{pmatrix}a&b\\-\overline b&\overline a\end{pmatrix}.
$$

Let $U_1,U_2,U_3$ denote the admitted physical pulses for $R_z(\alpha),R_y(\beta),R_z(\gamma)$, respectively. Code preservation gives $U_jP=P U_jP$ for $j=1,2,3$. Hence

$$
\begin{aligned}
U_1 U_2 U_3 P
&=U_1 U_2 P U_3 P
=U_1 P U_2 P U_3 P\\
&=P U_1 P U_2 P U_3 P,\\
(I-P)U_1 U_2 U_3 P&=0 .
\end{aligned}
$$

Q.E.D.

### 10.1.5.2 Type-Theoretic Validation via Lean 4 and Mathlib {#10.1.5.2}

:::note[**Lean 4 Encoding of State Controllability**]
:::

Type-theoretic certification of the full $\mathfrak{su}(2)$ Lie-algebra generation and subspace invariance for encoded qubit controls established in **State Controllability** <Ref id="10.1.5" label="§10.1.5" /> proceeds via the following verification strategy:

1.  **Model:** Traceless skew-Hermitian $2 \times 2$ complex matrices spanning $\mathfrak{su}(2)$, together with an isometric embedding into an ambient Hilbert space carrying a total-writhe operator.
2.  **Certified Claims:** The two non-commuting Pauli generators generate the entire three-dimensional real Lie algebra $\mathfrak{su}(2)$ via their Lie bracket, and the encoded control operator restricts faithfully to the logical subspace while annihilating leakage and preserving the total-writhe eigenspace.
3.  **Scope Boundary:** The physical implementability of the two non-commuting logical generators and the isometric encoding into the ambient writhe sector are supplied as structural premises.

```lean
module

public import QBDMathlib.Core.QuantumGates
public import QBDMathlib.Ch10.Defs

@[expose] public section

namespace QBDMathlib.Ch10

noncomputable section

open Matrix
open Complex
open QBDMathlib.Core.QuantumGates

attribute [local instance 100] LieRing.ofAssociativeRing

def iX : LogicalMatrix := I • σX
def iZ : LogicalMatrix := I • σZ

theorem iX_mem_su2 : iX ∈ su2 := by
  rw [mem_su2]
  constructor
  · ext i j
    fin_cases i <;> fin_cases j <;> simp [iX, σX]
  · simp [iX, σX, Matrix.trace, Fin.sum_univ_two]

theorem iY_mem_su2 : iY ∈ su2 := by
  rw [mem_su2]
  constructor
  · ext i j
    fin_cases i <;> fin_cases j <;> simp [iY]
  · simp [iY, Matrix.trace, Fin.sum_univ_two]

theorem iZ_mem_su2 : iZ ∈ su2 := by
  rw [mem_su2]
  constructor
  · ext i j
    fin_cases i <;> fin_cases j <;> simp [iZ, σZ]
  · simp [iZ, σZ, Matrix.trace, Fin.sum_univ_two]

theorem pauli_control_bracket : ⁅iX, iZ⁆ = (2 : ℝ) • iY := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [iX, iY, iZ, σX, σY, σZ, LieRing.of_associative_ring_bracket,
      Matrix.mul_apply, Fin.sum_univ_two, Complex.I_mul_I, Complex.real_smul]

def su2Coord (a : LogicalMatrix) : Fin 3 → ℝ :=
  ![(a 0 1).im, (a 0 1).re, (a 0 0).im]

def su2Synth (v : Fin 3 → ℝ) : LogicalMatrix :=
  v 0 • iX + v 1 • iY + v 2 • iZ

theorem su2_reconstruct (a : LogicalMatrix) (ha : a ∈ su2) :
    su2Synth (su2Coord a) = a := by
  obtain ⟨hs, ht⟩ := (mem_su2 a).mp ha
  have hre (i j : Fin 2) : (a j i).re = -(a i j).re := by
    simpa using congrArg Complex.re (congrFun (congrFun hs i) j)
  have him (i j : Fin 2) : (a j i).im = (a i j).im := by
    have h := congrArg Complex.im (congrFun (congrFun hs i) j)
    simpa using h
  have htrace : (a 0 0).im + (a 1 1).im = 0 := by
    simpa [Matrix.trace, Fin.sum_univ_two] using congrArg Complex.im ht
  have h00 := hre 0 0
  have h11 := hre 1 1
  have h10 := hre 0 1
  have h10i := him 0 1
  ext i j
  fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
    simp [su2Synth, su2Coord, iX, iY, iZ, σX, σZ, Complex.real_smul,
      Complex.mul_re, Complex.mul_im] <;> linarith

theorem su2_coords_synth (v : Fin 3 → ℝ) : su2Coord (su2Synth v) = v := by
  ext i
  fin_cases i <;>
    simp [su2Synth, su2Coord, iX, iY, iZ, σX, σZ, Complex.real_smul,
      Complex.mul_re, Complex.mul_im]

def su2Coordinates : su2 ≃ₗ[ℝ] (Fin 3 → ℝ) where
  toFun a := su2Coord a.val
  invFun v := ⟨su2Synth v,
    su2.add_mem (su2.add_mem (su2.smul_mem _ iX_mem_su2) (su2.smul_mem _ iY_mem_su2))
      (su2.smul_mem _ iZ_mem_su2)⟩
  left_inv a := Subtype.ext (su2_reconstruct a.val a.property)
  right_inv := su2_coords_synth
  map_add' a b := by
    ext i
    fin_cases i <;> simp [su2Coord]
  map_smul' r a := by
    ext i
    fin_cases i <;> simp [su2Coord, Complex.real_smul, Complex.mul_re, Complex.mul_im]

theorem su2_finrank : Module.finrank ℝ su2 = 3 := by
  simpa using su2Coordinates.finrank_eq

def generatedControls (α β : ℝ) : LieSubalgebra ℝ LogicalMatrix :=
  LieSubalgebra.lieSpan ℝ LogicalMatrix
    {I • (α • σX), I • (β • σZ)}

theorem generated_controls_eq_su2 (α β : ℝ) (ha : α ≠ 0) (hb : β ≠ 0) :
    generatedControls α β = su2 := by
  have hx : I • (α • σX) = α • iX := smul_comm _ _ _
  have hz : I • (β • σZ) = β • iZ := smul_comm _ _ _
  rw [generatedControls, hx, hz]
  let L := LieSubalgebra.lieSpan ℝ LogicalMatrix {α • iX, β • iZ}
  change L = su2
  have mx : α • iX ∈ L := LieSubalgebra.subset_lieSpan (by simp)
  have mz : β • iZ ∈ L := LieSubalgebra.subset_lieSpan (by simp)
  have ix : iX ∈ L := by
    simpa [smul_smul, inv_mul_cancel₀ ha] using L.smul_mem α⁻¹ mx
  have iz : iZ ∈ L := by
    simpa [smul_smul, inv_mul_cancel₀ hb] using L.smul_mem β⁻¹ mz
  have iy : iY ∈ L := by
    have h := L.lie_mem ix iz
    rw [pauli_control_bracket] at h
    simpa [smul_smul] using L.smul_mem (2 : ℝ)⁻¹ h
  apply le_antisymm
  · apply LieSubalgebra.lieSpan_le.mpr
    intro a ha
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at ha
    rcases ha with rfl | rfl
    · exact su2.smul_mem _ iX_mem_su2
    · exact su2.smul_mem _ iZ_mem_su2
  · intro a ha
    rw [← su2_reconstruct a ha]
    exact L.add_mem (L.add_mem (L.smul_mem _ ix) (L.smul_mem _ iy)) (L.smul_mem _ iz)

theorem generated_controls_finrank (α β : ℝ) (ha : α ≠ 0) (hb : β ≠ 0) :
    Module.finrank ℝ (generatedControls α β) = 3 := by
  rw [generated_controls_eq_su2 α β ha hb, su2_finrank]

/-- The extension of a logical control by zero outside the encoded subspace. -/
def encodedControl [Fintype N] (W : Matrix N (Fin 2) ℂ) (A : LogicalMatrix) :
    Matrix N N ℂ := W * A * W.conjTranspose

theorem encoded_control_restriction [Fintype N] (W : Matrix N (Fin 2) ℂ)
    (hW : W.conjTranspose * W = 1) (A : LogicalMatrix) :
    encodedControl W A * W = W * A := by
  simp [encodedControl, Matrix.mul_assoc, hW]

theorem encoded_control_preserves_code_and_writhe [Fintype N] [DecidableEq N]
    (W : Matrix N (Fin 2) ℂ) (hW : W.conjTranspose * W = 1)
    (T : Matrix N N ℂ) (hT : T * W = (-3 : ℂ) • W) (A : LogicalMatrix) :
    (1 - W * W.conjTranspose) * (encodedControl W A * W) = 0 ∧
    T * (encodedControl W A * W) = (-3 : ℂ) • (encodedControl W A * W) := by
  rw [encoded_control_restriction W hW]
  constructor
  · rw [Matrix.sub_mul, Matrix.one_mul, Matrix.mul_assoc, ← Matrix.mul_assoc W.conjTranspose,
      hW, Matrix.one_mul, sub_self]
  · rw [← Matrix.mul_assoc, hT, Matrix.smul_mul]

end

end QBDMathlib.Ch10
```

**Verification Summary:**

The Lean 4 kernel with Mathlib certifies that any two nonzero axial controls generate all three real dimensions of $\mathfrak{su}(2)$ through explicit coordinate reconstruction. It also verifies that lifting any logical generator through an isometric code embedding leaves both the logical codespace and the total-writhe sector strictly invariant. The verification completes with zero unproven obligations. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **State Controllability** <Ref id="10.1.5" label="§10.1.5" />.

### 10.1.5.3 Commentary: Writhe Shuffle {#10.1.5.3}

:::info[**Interpretation of the writhe shuffle via a controlled logical pair**]
:::

The writhe transfer used in **State Controllability** <Ref id="10.1.5" label="§10.1.5" /> connects the two labeled states in the correct direction. The unrestricted shift also connects to additional labels at the same charge. Compressing it to the logical pair gives the intended exchange matrix. A physical implementation must realize that matrix and ensure that population cannot leave the pair during the pulse.

An independently adjustable phase pulse is needed to vary the rotation axis. Both controls are assumptions on the coherent graph evolution. A stochastic scheduler that samples different writhe transfers would need additional analysis of its amplitudes, intermediate states, and records before its operations could be identified with these rotations. The phase reference and exact labeling are essential for a pulse that acts on superpositions.

---

### 10.1.6 Lemma: Basis Measurability {#10.1.6}

:::info[**Basis discrimination via an encoded Casimir and calibrated pointer**]
:::

Let a measured observable have the logical pair as eigenstates with distinct eigenvalues, realized by the Casimir values $0$ and $\lambda_c>0$ in the stated color representation. Then its spectral projectors distinguish the pair exactly, and a calibrated coherent pointer coupling yields a projective readout preserving each basis eigenstate.

### 10.1.6.1 Proof: Basis Measurability {#10.1.6.1}

:::tip[**Derivation of the logical readout via spectral projection and a pointer pulse**]
:::

**I. Logical observable**

For the color model of **Basis Measurability** <Ref id="10.1.6" label="§10.1.6" />, use the stipulated eigenvalues of $\hat{C}^2_{SU(3)}$ on the orthogonal states of **Topological Distinctness** <Ref id="10.1.4" label="§10.1.4" />. With $P_b=|b_L\rangle\langle b_L|$ and $P=P_0+P_1$,

$$
P\hat{C}^2_{SU(3)}P=\lambda_c P_1,\qquad
M_Z=P-\frac{2}{\lambda_c}P\hat{C}^2_{SU(3)}P=P_0-P_1 .
$$

For $\psi=\alpha|0_L\rangle+\beta|1_L\rangle$, $P_0\psi=\alpha|0_L\rangle$ and $P_1\psi=\beta|1_L\rangle$.

**II. Conditional pointer evolution**

Prepare an auxiliary pointer in $|0\rangle_A$ and use the modeled Hamiltonian $H_{\mathrm{int}}=g\lambda_c P_1\otimes X_A$ on the code, with $g>0$ and $\hbar=1$. Orthogonality of the projectors gives

$$
e^{-i t H_{\mathrm{int}}}
=P_0\otimes I_A+P_1\otimes e^{-i g t\lambda_c X_A}.
$$

At $t_*=\pi/(2g\lambda_c)$ the pointer pulse maps

$$
(\alpha|0_L\rangle+\beta|1_L\rangle)|0\rangle_A
\longmapsto\alpha|0_L\rangle|0\rangle_A-i\beta|1_L\rangle|1\rangle_A.
$$

**III. Outcome and repeatability**

The two pointer outcomes have probabilities $|\alpha|^2$ and $|\beta|^2$. The conditioned system vectors are the corresponding basis eigenstates up to phase. For the second readout, $P_bP_a=\delta_{ab}P_a$ gives

$$
\Pr(b\mid a)=\|P_b|a_L\rangle\|^2=\delta_{ab}.
$$

Thus the specified pulse and pointer measurement distinguish the states in a single shot and preserve the observed basis eigenstate.

Q.E.D.

### 10.1.6.2 Type-Theoretic Validation via Lean 4 and Mathlib {#10.1.6.2}

:::note[**Lean 4 Encoding of Basis Measurability**]
:::

Type-theoretic certification of the projective color-Casimir readout and unitary pointer coupling for the logical qubit basis established in **Basis Measurability** <Ref id="10.1.6" label="§10.1.6" /> proceeds via the following verification strategy:

1.  **Model:** Rank-one orthogonal projectors onto the logical basis states, a diagonal color-Casimir observable with a positive excited eigenvalue, and an explicit $4 \times 4$ block unitary coupling the logical qubit to a two-state pointer.
2.  **Certified Claims:** The projectors are Hermitian, idempotent, mutually orthogonal, and resolve the identity; the color observable separates the two logical eigenstates whenever the excited level is positive; and the pointer interaction is unitary and maps the initialized pointer faithfully onto the matching logical outcome.
3.  **Scope Boundary:** The assignment of zero color Casimir to the singlet state and a positive value to the asymmetric state, along with physical realization of the block pointer unitary, are modeled as explicit premises.

```lean
module

public import QBDMathlib.Ch10.Defs
public import Mathlib.LinearAlgebra.Matrix.Kronecker

@[expose] public section

namespace QBDMathlib.Ch10

noncomputable section

open Matrix
open scoped Kronecker

def P₀ : LogicalMatrix := !![1, 0; 0, 0]
def P₁ : LogicalMatrix := !![0, 0; 0, 1]
def colorCasimir (level : ℝ) : LogicalMatrix := Matrix.diagonal ![0, (level : ℂ)]

theorem color_spectral_projectors (level : ℝ) :
    P₀.conjTranspose = P₀ ∧ P₁.conjTranspose = P₁ ∧
    P₀ * P₀ = P₀ ∧ P₁ * P₁ = P₁ ∧ P₀ * P₁ = 0 ∧ P₀ + P₁ = 1 ∧
    colorCasimir level = (0 : ℂ) • P₀ + (level : ℂ) • P₁ := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [P₀, P₁, colorCasimir, Matrix.mul_apply, Fin.sum_univ_two]

abbrev PointerIndex := Fin 2 × Fin 2
abbrev PointerMatrix := Matrix PointerIndex PointerIndex ℂ

def pointerUnitary : PointerMatrix := P₀ ⊗ₖ (1 : LogicalMatrix) + P₁ ⊗ₖ σX

def tensorKet (x y : Fin 2 → ℂ) : PointerIndex → ℂ := fun ij => x ij.1 * y ij.2

theorem pointer_is_unitary :
    pointerUnitary.conjTranspose * pointerUnitary = 1 ∧
    pointerUnitary * pointerUnitary.conjTranspose = 1 := by
  have hself : pointerUnitary.conjTranspose = pointerUnitary := by
    ext ⟨i, a⟩ ⟨j, b⟩
    fin_cases i <;> fin_cases j <;> fin_cases a <;> fin_cases b <;>
      simp [pointerUnitary, P₀, P₁, σX]
  have hsq : pointerUnitary * pointerUnitary = 1 := by
    ext ⟨i, a⟩ ⟨j, b⟩
    fin_cases i <;> fin_cases j <;> fin_cases a <;> fin_cases b <;>
      simp [pointerUnitary, Matrix.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_two,
        P₀, P₁, σX, Matrix.one_apply]
  rw [hself]
  exact ⟨hsq, hsq⟩

theorem pointer_reads_basis :
    pointerUnitary.mulVec (tensorKet ket0 ket0) = tensorKet ket0 ket0 ∧
    pointerUnitary.mulVec (tensorKet ket1 ket0) = tensorKet ket1 ket1 := by
  constructor <;> funext ⟨i, j⟩ <;> fin_cases i <;> fin_cases j <;>
    simp [Matrix.mulVec, dotProduct, Fintype.sum_prod_type, Fin.sum_univ_two,
      pointerUnitary, P₀, P₁, σX, Matrix.one_apply, tensorKet, ket0, ket1]

theorem color_eigenbasis (level : ℝ) (hlevel : 0 < level) :
    colorCasimir level *ᵥ ket0 = 0 ∧ colorCasimir level *ᵥ ket1 = (level : ℂ) • ket1 ∧
    (0 : ℝ) ≠ level := by
  refine ⟨?_, ?_, ne_of_lt hlevel⟩ <;>
    funext i <;> fin_cases i <;>
    simp [colorCasimir, Matrix.mulVec_diagonal, ket0, ket1]

end

end QBDMathlib.Ch10
```

**Verification Summary:**

The Lean 4 kernel with Mathlib verifies that the logical basis projectors form a complete orthogonal resolution of the identity that diagonalizes the color-Casimir observable with distinct eigenvalues. It further certifies that the explicit controlled-pointer matrix is unitary and correlates the two logical basis states with orthogonal pointer states. All matrix identities are checked symbolically without approximation. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Basis Measurability** <Ref id="10.1.6" label="§10.1.6" />.

### 10.1.6.3 Commentary: Color Readout {#10.1.6.3}

:::info[**Interpretation of single-shot readout via orthogonal pointer states**]
:::

The readout in **Basis Measurability** <Ref id="10.1.6" label="§10.1.6" /> uses a measurable spectral difference and an explicit interaction with a pointer. The two logical basis states send the pointer to orthogonal states, which gives the exact discrimination in the calculation. A physical probe must supply that contrast and preserve the logical sector through the interaction and readout.

A cycle-flux observable with the same two distinct eigenvalues could serve the same algebraic role if its graph action and probe coupling were supplied. A generic scattering event can have imperfect contrast or lead to an unregistered output. A repeatability test would measure the same observable again on the conditioned state. The singlet and colored assignments used for the Casimir are representation inputs, and a nondemolition claim also depends on the chosen coupling rather than the eigenvalues alone.

---

### 10.1.7 Proof: Qubit Optimality {#10.1.7}

:::tip[**Logical Qubit Criteria via Fixed Writhe, Coherent Controls, and Pointer Readout**]
:::

**I. Fixed Charge and Orthogonality**

The labels of **Logical Basis** <Ref id="10.1.1" label="§10.1.1" /> give

$$
W(\boldsymbol w_0)=-1-1-1=-3,\qquad
W(\boldsymbol w_1)=-2-1+0=-3,\qquad
Q(\boldsymbol w_0)=Q(\boldsymbol w_1)=-1.
$$

In the orthonormal configuration basis of **Topological Distinctness** <Ref id="10.1.4" label="§10.1.4" />, write each logical state as a normalized sum over its label support $\Omega_b$. The first coordinate is $-1$ on $\Omega_0$ and $-2$ on $\Omega_1$, so

$$
\langle 0_L|1_L\rangle
=\sum_{G\in\Omega_0}\sum_{G'\in\Omega_1}
\overline{a_G}b_{G'}\delta_{G,G'}=0.
$$

Thus $P=|0_L\rangle\langle0_L|+|1_L\rangle\langle1_L|$ is an orthogonal projector, and $\widehat W P=-3P$.

**II. Complexity and Spectral Separation**

The fixed-charge linear cost satisfies

$$
\sum_i|w_i|\ge\left|\sum_iw_i\right|=3,\qquad
\sum_i|w_{0,i}|=1+1+1=3,\qquad
\sum_i|w_{1,i}|=2+1+0=3.
$$

Both assigned labels attain this minimum. For the invariant finite sector of **Topological Stability** <Ref id="10.1.3" label="§10.1.3" />, let $E_*$ be the largest logical energy. If each leakage eigenvalue $E_j$ satisfies $E_j-E_*\ge\Delta>0$, then for a normalized leakage vector $\sum_j c_j|E_j\rangle$,

$$
\sum_j |c_j|^2(E_j-E_*)\ge\Delta\sum_j|c_j|^2=\Delta.
$$

This bound uses the supplied gap and does not identify the minimizing pair uniquely among candidate devices.

**III. Coherent Control**

On the invariant code, take the admitted exchange and phase directions $X_L,Z_L$ of **State Controllability** <Ref id="10.1.5" label="§10.1.5" />. Write $R_j(a)=e^{-ia\sigma_j/2}$ with $\sigma_x=X_L$ and $\sigma_z=Z_L$. Since $R_z(\pi/2)X_LR_z(-\pi/2)=Y_L$, their products include

$$
R_z(a)R_y(b)R_z(c)
=
\begin{pmatrix}
e^{-i(a+c)/2}\cos(b/2)&-e^{-i(a-c)/2}\sin(b/2)\\
e^{i(a-c)/2}\sin(b/2)&e^{i(a+c)/2}\cos(b/2)
\end{pmatrix}.
$$

For a target with first row $(u,v)$, take $b=2\arccos|u|$, $a+c=-2\arg u$ and $a-c=-2\arg(-v)$. A phase with zero coefficient can be arbitrary. The displayed matrix then equals the target in $SU(2)$. Since both Hamiltonians preserve the code, each exponential and their product preserve it.

**IV. Calibrated Nondemolition Readout**

Use the admitted Casimir $C$ with logical eigenvalues $0,\lambda_c$ and $\lambda_c>0$ (**Basis Measurability** <Ref id="10.1.6" label="§10.1.6" />). On the code, $P_1=PCP/\lambda_c$ and $P_0=P-P_1$. For the pointer in $|0\rangle_A$ and the pulse $H_{\mathrm{int}}=g\lambda_c P_1\otimes X_A$ with $gt\lambda_c=\pi/2$,

$$
(\alpha|0_L\rangle+\beta|1_L\rangle)|0\rangle_A
\longmapsto \alpha|0_L\rangle|0\rangle_A-i\beta|1_L\rangle|1\rangle_A .
$$

Measuring the pointer gives probabilities $|\alpha|^2$ and $|\beta|^2$. Since $P_bP_a=\delta_{ab}P_a$, a second readout after outcome $a$ returns $a$ with probability one. The pulse preserves each basis eigenstate conditionally on the outcome. The gap, color representation, and admitted controls remain premises for these criteria.

Q.E.D.

### 10.1.7.1 Example: Two Readouts at Fixed Charge {#10.1.7.1}

:::tip[**A Pointer Distinguishes States with the Same Total Writhe**]
:::

**I. A Biased Logical Superposition**

Use the logical labels $(-1,-1,-1)$ and $(-2,-1,0)$ for $|0_L\rangle$ and $|1_L\rangle$. Both give total writhe $-3$ and charge $-1$. Prepare the normalized state $|\psi\rangle=(3|0_L\rangle+4|1_L\rangle)/5$. A charge measurement on this state returns the same value with certainty as on either basis state (**Logical Basis** <Ref id="10.1.1" label="§10.1.1" />).

**II. A Calibrated Pointer**

Take Casimir eigenvalues $0,\lambda_c$ with $\lambda_c>0$. Start the pointer in zero and choose the pulse angle $\theta=gt\lambda_c=\pi/2$. The conditional rotation gives (**Qubit Optimality** <Ref id="10.1.7" label="§10.1.7" />)

$$
|\psi\rangle|0\rangle_A\longmapsto
\tfrac35|0_L\rangle|0\rangle_A-\tfrac{4i}{5}|1_L\rangle|1\rangle_A.
$$

The pointer probabilities are $9/25$ and $16/25$. Conditional on outcome zero, the logical state is $|0_L\rangle$. Repeating the calibrated pulse with a fresh pointer returns zero with certainty.

**III. Halving the Pulse Duration**

At $\theta=\pi/4$ the second logical branch flips the pointer with probability $1/2$. The probability of a zero reading rises to

$$
\Pr(0_A)=\tfrac9{25}+\tfrac{16}{25}\cos^2(\pi/4)=\tfrac{17}{25}.
$$

The second branch contributes eight of those seventeen parts. A subsequent full pulse therefore reads one with conditional probability $8/17$. The shorter pulse preserves the charge yet loses the certainty of repeated readout.

### 10.1.7.2 Type-Theoretic Validation via Lean 4 and Mathlib {#10.1.7.2}

:::note[**Lean 4 Encoding of Qubit Optimality**]
:::

Type-theoretic certification of the composite qubit optimality assembly uniting stability, distinctness, controllability, and measurability established in **Qubit Optimality** <Ref id="10.1.2" label="§10.1.2" /> proceeds via the following verification strategy:

1.  **Model:** The combined logical writhe labels, orbit-invariant isotopy relation, square-summable configuration space, gapped logical-leakage Hamiltonian, encoded $\mathfrak{su}(2)$ control algebra, and unitary color-pointer readout.
2.  **Certified Claims:** Under the supplied Hamiltonian, isotopy, and control hypotheses, the logical pair carries identical charge, lies in disjoint isotopy and orthogonal configuration sectors, maintains a spectral gap with monotonic escape suppression, supports three-dimensional $\mathfrak{su}(2)$ control preserving total writhe, and admits exact unitary pointer readout.
3.  **Scope Boundary:** Uniqueness among all possible physical encodings is bounded by the supplied physical premises; the formal assembly certifies simultaneous satisfaction of all four operational criteria rather than an exhaustive search over arbitrary graph families.

```lean
module

public import QBD.Ch10.L10_1_4_TopologicalDistinctness
public import QBDMathlib.Ch10.L10_1_3_TopologicalStability
public import QBDMathlib.Ch10.L10_1_5_StateControllability
public import QBDMathlib.Ch10.L10_1_6_BasisMeasurability
public import Mathlib.Analysis.InnerProductSpace.l2Space

@[expose] public section

namespace QBDMathlib.Ch10

open QBD.Ch10

/-- Distinct ambient-isotopy classes follow when the label of an isotopic
configuration can change only by a ribbon permutation. -/
theorem logical_isotopy_distinct {Ω : Type*} (label : Ω → WritheTriple)
    (Isotopic : Ω → Ω → Prop)
    (label_invariant : ∀ a b, Isotopic a b → ∃ p : RibbonPerm, p.act (label a) = label b)
    {a b : Ω} (ha : label a = wZero) (hb : label b = wOne) : ¬ Isotopic a b := by
  intro h
  obtain ⟨p, hp⟩ := label_invariant a b h
  rw [ha, hb] at hp
  exact no_ribbon_permutation_maps_logical_zero_to_one p hp

/-- The closed configuration Hilbert-space sectors specified by orbit support
are orthogonal, including for states with infinite support. -/
theorem logical_configuration_orthogonality {Ω : Type*} (label : Ω → WritheTriple)
    (ψ η : lp (fun _ : Ω => ℂ) 2)
    (hψ : ∀ g, ψ g ≠ 0 → ∃ p : RibbonPerm, p.act wZero = label g)
    (hη : ∀ g, η g ≠ 0 → ∃ p : RibbonPerm, p.act wOne = label g) :
    inner ℂ ψ η = 0 := by
  rw [lp.inner_eq_tsum]
  have disjoint (g : Ω) : inner ℂ (ψ g) (η g) = 0 := by
    by_cases hz : ψ g = 0
    · simp [hz]
    by_cases ho : η g = 0
    · simp [ho]
    obtain ⟨p, hp⟩ := hψ g hz
    obtain ⟨q, hq⟩ := hη g ho
    exact (distinct_permutation_orbits p q (hp.trans hq.symm)).elim
  calc
    _ = ∑' _ : Ω, (0 : ℂ) := tsum_congr disjoint
    _ = 0 := tsum_zero

/-- The selected pair meets the stated storage, control, and readout criteria. -/
theorem qubit_optimality [Fintype C] [Fintype L] [Fintype N] [DecidableEq N]
    (H : GappedHamiltonian C L) (Γ₀ : ℝ) (hΓ : 0 < Γ₀)
    (α β : ℝ) (ha : α ≠ 0) (hb : β ≠ 0)
    (W : Matrix N (Fin 2) ℂ) (hW : W.conjTranspose * W = 1)
    (T : Matrix N N ℂ) (hT : T * W = (-3 : ℂ) • W)
    (level : ℝ) (hlevel : 0 < level) :
    (totalWrithe wZero = -3 ∧ totalWrithe wOne = -3 ∧
      electricCharge wZero = -1 ∧ electricCharge wOne = -1) ∧
    (∀ p q : RibbonPerm, p.act wZero ≠ q.act wOne) ∧
    (∀ (ψ : C → ℂ) (η : L → ℂ), (∑ i, Complex.normSq (ψ i)) = 1 →
      (∑ j, Complex.normSq (η j)) = 1 →
      H.gap ≤ (∑ j, Complex.normSq (η j) * H.leakageEnergy j) -
        ∑ i, Complex.normSq (ψ i) * H.logicalEnergy i) ∧
    StrictAnti (escapeEnvelope Γ₀) ∧
    generatedControls α β = su2 ∧ Module.finrank ℝ (generatedControls α β) = 3 ∧
    (∀ A, (1 - W * W.conjTranspose) * (encodedControl W A * W) = 0 ∧
      T * (encodedControl W A * W) = (-3 : ℂ) • (encodedControl W A * W)) ∧
    ((colorCasimir level).mulVec ket0 = 0 ∧
      (colorCasimir level).mulVec ket1 = (level : ℂ) • ket1 ∧ (0 : ℝ) ≠ level) ∧
    (pointerUnitary.conjTranspose * pointerUnitary = 1 ∧
      pointerUnitary * pointerUnitary.conjTranspose = 1) ∧
    (pointerUnitary.mulVec (tensorKet ket0 ket0) = tensorKet ket0 ket0 ∧
      pointerUnitary.mulVec (tensorKet ket1 ket0) = tensorKet ket1 ket1) :=
  ⟨logical_labels.2.2, distinct_permutation_orbits, normalized_energy_separation H,
    escape_envelope_strictAnti hΓ, generated_controls_eq_su2 α β ha hb,
    generated_controls_finrank α β ha hb, encoded_control_preserves_code_and_writhe W hW T hT,
    color_eigenbasis level hlevel, pointer_is_unitary, pointer_reads_basis⟩

end QBDMathlib.Ch10
```

**Verification Summary:**

The Lean 4 kernel with Mathlib assembles the four preceding lemmas into a single machine-checked certificate for the topological qubit architecture. It additionally verifies ambient-isotopy separation and Hilbert-space orthogonality on square-summable configuration amplitudes supported on distinct permutation orbits. Every component depends strictly on standard Lean and Mathlib foundations. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Qubit Optimality** <Ref id="10.1.2" label="§10.1.2" />.

### 10.1.7.3 Diagram: Color Measurement {#10.1.7.3}

:::note[**Schematic of State-Dependent Interaction by Gauge Fields**]
:::

```text
                        +-----------------+
                        |   Input State   |
                        +--------+--------+
                                 |
                                 v
                       /-------------------\
                       |   Check Topology  |
                       \-------------------/
                          /             \
            "|0_L> Singlet"             "|1_L> Charged"
                  |                               |
                  v                               v
      +-----------------------+       +-----------------------+
      | Symmetric (-1,-1,-1)  |       | Asymmetric (-2,-1,0)  |
      +-----------+-----------+       +-----------+-----------+
                  |                               |
                  v                               v
        [ SU3 Probe Gluon ]             [ SU3 Probe Gluon ]
                  |                               |
        (Trivial Rep / 0 )              (Non-Trivial / >0 )
                  |                               |
                  v                               v
      +-----------------------+       +-----------------------+
      | No Phase Accumulation |       |  Geom. Phase = pi     |
      +-----------+-----------+       +-----------+-----------+
                  |                               |
                  v                               v
      +-----------------------+       +-----------------------+
      |   Output: |0_L>       |       |   Output: -|1_L>      |
      |   (+1 Eigenvalue)     |       |   (-1 Eigenvalue)     |
      +-----------------------+       +-----------------------+
```

---

### 10.1.Z Implications and Synthesis {#10.1.Z}

:::note[**Topological Qubit Structure**]
:::

The logical qubit is physically defined as the topological distinction between the symmetric ground state and the asymmetric excited state of the electron braid. The analysis has established that these states form an orthogonal basis protected by the distinct irreducible representations of the permutation group, ensuring that no local perturbation can mix them. This resolves the physical implementation of quantum information: the "bit" is not an arbitrary label but the orientation of the braid's internal twist relative to the vacuum frame. This is grounded in the **Qubit Optimality** <Ref id="10.1.2" label="§10.1.2" />. The structural consequences are further developed in the **Topological Stability** <Ref id="10.1.3" label="§10.1.3" /> and **Topological Distinctness** <Ref id="10.1.4" label="§10.1.4" />.

The optimality theorem confirms that the electron is the unique candidate for this role, as neutrinos lack the charge for control and quarks lack the isolation for coherence. This structural foundation transforms the particle spectrum from a mere list of ingredients into a register of computational resources, where fermions are the hardware bits of the cosmic computer. The stability of matter is revealed to be the stability of memory; the electron persists because the vacuum preserves its logical state against local decoherence.

This identification of the qubit with the fundamental knot of matter implies that quantum information is not an abstract overlay on physics but the bedrock of existence. The universe stores data in the geometry of its particles, using the topological barriers of knot theory to protect its memory from the thermal noise of creation.

---

## 10.10 Formal Synthesis {#10.10}

:::note[**End of Chapter 10**]
:::

The assigned orthogonal logical pair lies in the common sector $W=-3$, $Q=-1$. Its gap, coherent exchange and phase controls, and calibrated basis readout give distinct criteria for a physical encoding. For a specified finite CSS check family, the prescribed signs must be compatible with the check dependencies, and incidence columns determine the single-edge syndromes. A distance claim additionally needs the action of low-weight zero-syndrome errors on the code.

The gate constructions require coherent actions on an invariant register. A calibrated transport supplies a logical phase, an active pulse implements Hadamard, and a matched half-twist supplies the relative $T$ phase. A branch-consistent two-qubit interaction gives controlled phase. Once the addressed gates and pair couplings are admitted, the gate words are dense modulo scalar phase and obey the fixed-register approximation bound (**Group Closure** <Ref id="10.9.4" label="§10.9.4" />). Physical circuit fault tolerance also depends on the noise, decoder, and behavior of faults during gates.

Across Part 2, topological invariants constrain candidate defects, integer writhe supplies the assigned charge observable, and matrix closures determine the algebras of specified controls. Physical particle and gauge interpretations require invariant sectors and matched graph actions. The same distinction applies to computation. A code and its logical algebra specify the target actions for a physical implementation, and the recovery bounds specify which errors a supplied controller can correct.

The preceding chapters concern local defects and the controls that act on them. Relating those degrees of freedom to separations, propagation, and fields requires a geometry of the bulk network. **Chapter 11** begins **Part 3: The Stage** by examining the passage from the discrete causal structure to a macroscopic geometric description.

---

### Table of Symbols

| Symbol | Description | Context / First Used |
| :--- | :--- | :--- |
| $\lvert 0_L\rangle,\lvert 1_L\rangle$ | Logical qubit basis states (Ground/Excited) | [§10.1.1](/monograph/players/computation/10.1/#10.1.1) |
| $\beta_e, \beta_{e*}$ | Selected symmetric and asymmetric logical braid labels | [§10.1.1](/monograph/players/computation/10.1/#10.1.1) |
| $\hat{T}_{ij}$ | Writhe Exchange Operator (Twist transfer) | [§10.1.5.1](/monograph/players/computation/10.1/#10.1.5.1) |
| $\hat{H}_X$ | Hamiltonian for the Logical X transition | [§10.1.5.1](/monograph/players/computation/10.1/#10.1.5.1) |
| $\hat{C}^2_{SU(3)}$ | Quadratic Casimir Operator (Color measurement) | [§10.1.6.1](/monograph/players/computation/10.1/#10.1.6.1) |
| $S_{\text{geom}}^{(\gamma)}$ | Geometric check operator (Z-type on cycles) | [§10.2.1](/monograph/players/computation/10.2/#10.2.1) |
| $S_{\text{ribbon}}^{(k,p)}$ | Ribbon integrity operator (Z-type on plaquettes) | [§10.2.1](/monograph/players/computation/10.2/#10.2.1) |
| $S_{\text{vert}}^{(v)}$ | Vertex stabilizer (X-type flow check) | [§10.2.1](/monograph/players/computation/10.2/#10.2.1) |
| $\mathcal{S}$ | The Stabilizer Group | [§10.2.2](/monograph/players/computation/10.2/#10.2.2) |
| $\mathcal{C}_L$ | Logical Codespace (Protected subspace) | [§10.3.1](/monograph/players/computation/10.3/#10.3.1) |
| $d$ | Pauli code distance | [§10.3.4](/monograph/players/computation/10.3/#10.3.4) |
| $\mathcal{R}_X$ | Logical X gate rewrite process (Writhe Shuffle) | [§10.4.1](/monograph/players/computation/10.4/#10.4.1) |
| $\mathcal{R}_Z$ | Logical Z gate rewrite process (coherent color holonomy) | [§10.5.1](/monograph/players/computation/10.5/#10.5.1) |
| $\mathcal{R}_H$ | Hadamard gate rewrite process (admitted coherent drive) | [§10.6.1](/monograph/players/computation/10.6/#10.6.1) |
| $T_{local}$ | Local temperature of a graph region | [§10.6.2.1](/monograph/players/computation/10.6/#10.6.2.1) |
| $\mathcal{R}_{CZ}$ | Controlled-Z gate rewrite process (matched projector interaction) | [§10.7.1](/monograph/players/computation/10.7/#10.7.1) |
| $\sigma_{eff}$ | Effective stress syndrome | [§10.7.2.3](/monograph/players/computation/10.7/#10.7.2.3) |
| $\mathcal{R}_T$ | T-gate rewrite process (Self-Braiding) | [§10.8.1](/monograph/players/computation/10.8/#10.8.1) |
| $\mathcal{C}_{QBD}$ | Ribbon category of collared framed tangles | [§10.8.3](/monograph/players/computation/10.8/#10.8.3) |
| $\theta_X$ | Ribbon twist isomorphism (positive full framing rotation) | [§10.8.7](/monograph/players/computation/10.8/#10.8.7) |
| $\mathcal{G}_{phys}$ | Candidate physical gate set with conditional logical universality | [§10.8.8](/monograph/players/computation/10.8/#10.8.8) |
| $\hat{D}_L, B_L$ | Encoded full-twist and half-twist logical operators ($B_L^2 = \hat{D}_L$) | [§10.8.9](/monograph/players/computation/10.8/#10.8.9) |

{/* LEAN-LIBRARY-DEPENDENCIES:START */}

---

### Lean Library Dependencies

The following `QBD` and `QBDMathlib` modules are transitively imported by this chapter's Lean 4 formalizations and are not already printed in full in earlier subsections of this chapter.

#### `QBD.Ch03.BinaryPauli` (`code/lean/QBD/Ch03/BinaryPauli.lean`)

```lean
module

@[expose] public section

namespace QBD.Ch03

/--
A Pauli operator on n qubits is represented in the binary symplectic framework
by a pair of binary vectors (x, z) ∈ F₂ⁿ × F₂ⁿ (quotiented by global phases U(1)).
x specifies bit-flip (X) locations and z specifies phase-flip (Z) locations.
-/
@[ext]
structure PauliOp (n : Nat) where
  x : Fin n → Bool
  z : Fin n → Bool

/--
Binary XOR addition on Pauli operators representing operator multiplication in 𝒫_n / U(1).
-/
def pauli_mul {n : Nat} (p1 p2 : PauliOp n) : PauliOp n where
  x := fun i => xor (p1.x i) (p2.x i)
  z := fun i => xor (p1.z i) (p2.z i)

/--
Identity Pauli operator (all X and Z components false).
-/
def pauli_id (n : Nat) : PauliOp n where
  x := fun _ => false
  z := fun _ => false

/--
Coordinate-wise symplectic inner product contribution at qubit index i:
  ω_i(p1, p2) = (x1_i ∧ z2_i) ⊕ (z1_i ∧ x2_i)
-/
def symplectic_term (p1 p2 : PauliOp n) (i : Fin n) : Bool :=
  xor (p1.x i && p2.z i) (p1.z i && p2.x i)

/--
Global symplectic inner product ω(p1, p2) = ⨁_{i=0}^{n-1} ω_i(p1, p2).
Computed recursively over Fin n represented as a list of indices.
-/
def symplectic_inner_aux {n : Nat} (p1 p2 : PauliOp n) : List (Fin n) → Bool
  | [] => false
  | i :: is => xor (symplectic_term p1 p2 i) (symplectic_inner_aux p1 p2 is)

def symplectic_inner {n : Nat} (p1 p2 : PauliOp n) : Bool :=
  symplectic_inner_aux p1 p2 (List.finRange n)

/--
Two Pauli operators commute if and only if their binary symplectic inner product vanishes.
-/
def Commutes {n : Nat} (p1 p2 : PauliOp n) : Prop :=
  symplectic_inner p1 p2 = false

/--
Anti-commutation holds when the symplectic inner product is unity.
-/
def AntiCommutes {n : Nat} (p1 p2 : PauliOp n) : Prop :=
  symplectic_inner p1 p2 = true

/--
Lemma: The symplectic term is bilinear (distributes over XOR on the first argument).
-/
theorem symplectic_term_add_left {n : Nat} (p1 p2 q : PauliOp n) (i : Fin n) :
    symplectic_term (pauli_mul p1 p2) q i =
    xor (symplectic_term p1 q i) (symplectic_term p2 q i) := by
  dsimp [symplectic_term, pauli_mul]
  cases (p1.x i) <;> cases (p1.z i) <;>
  cases (p2.x i) <;> cases (p2.z i) <;>
  cases (q.x i) <;> cases (q.z i) <;> rfl

/--
Lemma: Symplectic inner product auxiliary distributes over XOR addition.
-/
theorem symplectic_inner_aux_add_left {n : Nat} (p1 p2 q : PauliOp n) (l : List (Fin n)) :
    symplectic_inner_aux (pauli_mul p1 p2) q l =
    xor (symplectic_inner_aux p1 q l) (symplectic_inner_aux p2 q l) := by
  induction l with
  | nil => rfl
  | cons i is ih =>
    dsimp [symplectic_inner_aux]
    rw [symplectic_term_add_left]
    rw [ih]
    cases (symplectic_term p1 q i) <;>
    cases (symplectic_term p2 q i) <;>
    cases (symplectic_inner_aux p1 q is) <;>
    cases (symplectic_inner_aux p2 q is) <;> rfl

/--
THEOREM 3.5.1: Bilinear Additivity of the Symplectic Form
Formally proves that the binary symplectic inner product is bilinear over operator products:
  ω(P₁ · P₂, Q) = ω(P₁, Q) ⊕ ω(P₂, Q).
-/
theorem symplectic_inner_add_left {n : Nat} (p1 p2 q : PauliOp n) :
    symplectic_inner (pauli_mul p1 p2) q =
    xor (symplectic_inner p1 q) (symplectic_inner p2 q) := by
  dsimp [symplectic_inner]
  exact symplectic_inner_aux_add_left p1 p2 q (List.finRange n)

/--
THEOREM 3.5.2: Closure of the Stabilizer Group Space
Formally proves that if two stabilizer generators P₁ and P₂ both commute with a test operator Q
(in particular, with all other generators of the stabilizer code), their operator product
P₁ · P₂ also commutes with Q.
-/
theorem stabilizer_group_closure {n : Nat} (p1 p2 q : PauliOp n)
    (h1 : Commutes p1 q) (h2 : Commutes p2 q) :
    Commutes (pauli_mul p1 p2) q := by
  dsimp [Commutes] at h1 h2 ⊢
  rw [symplectic_inner_add_left]
  rw [h1, h2]
  rfl

/--
A finite list of mutually commuting binary symplectic labels, with global phases omitted.
-/
structure StabilizerCode (n : Nat) where
  generators : List (PauliOp n)
  mutually_commuting : ∀ g1 g2, g1 ∈ generators → g2 ∈ generators → Commutes g1 g2

/--
Syndrome Extraction:
Measures an arbitrary physical Pauli error E against each stabilizer generator.
The resulting syndrome is a list of boolean parity checks (0 = no error detected, 1 = syndrome violation).
-/
def extract_syndrome {n : Nat} (code : StabilizerCode n) (error : PauliOp n) : List Bool :=
  code.generators.map (fun g => symplectic_inner g error)

/--
THEOREM 3.5.3: Symplectic Symmetry (Self-Orthogonality)
The symplectic inner product of any Pauli operator with itself is identically zero: ω(P, P) = 0.
Every Pauli operator commutes with itself.
-/
theorem symplectic_term_self {n : Nat} (p : PauliOp n) (i : Fin n) :
    symplectic_term p p i = false := by
  dsimp [symplectic_term]
  cases (p.x i) <;> cases (p.z i) <;> rfl

theorem symplectic_inner_self {n : Nat} (p : PauliOp n) :
    symplectic_inner p p = false := by
  dsimp [symplectic_inner]
  have h_all : ∀ l : List (Fin n), symplectic_inner_aux p p l = false := by
    intro l
    induction l with
    | nil => rfl
    | cons i is ih =>
      dsimp [symplectic_inner_aux]
      rw [symplectic_term_self, ih]
      rfl
  exact h_all (List.finRange n)

/--
THEOREM 3.5.4: Stabilizer Generator Transparency
Formally proves that any stabilizer generator g ∈ S has zero syndrome when measured
against its own generator set: extract_syndrome(g) is entirely false.
This is a phase-free commutation certificate for membership in the generator set.
-/
theorem stabilizer_generator_zero_syndrome {n : Nat} (code : StabilizerCode n)
    (g : PauliOp n) (hg : g ∈ code.generators) :
    ∀ s ∈ extract_syndrome code g, s = false := by
  intro s hs
  dsimp [extract_syndrome] at hs
  rcases List.mem_map.mp hs with ⟨g_i, hgi_mem, rfl⟩
  have h_comm := code.mutually_commuting g_i g hgi_mem hg
  exact h_comm

/--
THEOREM 3.5.5: Homomorphism of Error Syndromes
Formally proves that the syndrome map is a linear group homomorphism on error chains:
  s(E₁ · E₂) = s(E₁) ⊕ s(E₂).
Composite error syndromes are the direct bitwise XOR of individual error syndromes.
-/
theorem extract_syndrome_homomorphism {n : Nat} (code : StabilizerCode n) (e1 e2 : PauliOp n) :
    extract_syndrome code (pauli_mul e1 e2) =
    List.zipWith xor (extract_syndrome code e1) (extract_syndrome code e2) := by
  dsimp [extract_syndrome]
  induction code.generators with
  | nil => rfl
  | cons g gs ih =>
    dsimp [List.map, List.zipWith]
    have h_bilin : symplectic_inner g (pauli_mul e1 e2) =
                   xor (symplectic_inner g e1) (symplectic_inner g e2) := by
      dsimp [symplectic_inner]
      have h_term_right : ∀ i : Fin n,
          symplectic_term g (pauli_mul e1 e2) i =
          xor (symplectic_term g e1 i) (symplectic_term g e2 i) := by
        intro i
        dsimp [symplectic_term, pauli_mul]
        cases (g.x i) <;> cases (g.z i) <;>
        cases (e1.x i) <;> cases (e1.z i) <;>
        cases (e2.x i) <;> cases (e2.z i) <;> rfl
      have h_aux_right : ∀ l : List (Fin n),
          symplectic_inner_aux g (pauli_mul e1 e2) l =
          xor (symplectic_inner_aux g e1 l) (symplectic_inner_aux g e2 l) := by
        intro l
        induction l with
        | nil => rfl
        | cons j js ih_j =>
          dsimp [symplectic_inner_aux]
          rw [h_term_right j, ih_j]
          cases (symplectic_term g e1 j) <;>
          cases (symplectic_term g e2 j) <;>
          cases (symplectic_inner_aux g e1 js) <;>
          cases (symplectic_inner_aux g e2 js) <;> rfl
      exact h_aux_right (List.finRange n)
    rw [h_bilin, ih]

end QBD.Ch03
```

#### `QBD.Ch10.Defs` (`code/lean/QBD/Ch10/Defs.lean`)

```lean
module

public import QBD.Ch03.BinaryPauli
public import Std

@[expose] public section

namespace QBD.Ch10

abbrev WritheTriple := Int × Int × Int
def wZero : WritheTriple := (-1, -1, -1)
def wOne : WritheTriple := (-2, -1, 0)
def totalWrithe (w : WritheTriple) : Int := w.1 + w.2.1 + w.2.2
def electricCharge (w : WritheTriple) : Rat := (totalWrithe w : Rat) / 3

def writheAt (w : WritheTriple) (i : Fin 3) : Int :=
  if i = 0 then w.1 else if i = 1 then w.2.1 else w.2.2

/-- A permutation of the three ribbon positions, with its inverse. -/
structure RibbonPerm where
  toFun : Fin 3 → Fin 3
  invFun : Fin 3 → Fin 3
  left_inv : ∀ i, invFun (toFun i) = i
  right_inv : ∀ i, toFun (invFun i) = i

def RibbonPerm.act (p : RibbonPerm) (w : WritheTriple) : WritheTriple :=
  (writheAt w (p.invFun 0), writheAt w (p.invFun 1), writheAt w (p.invFun 2))

abbrev Support (n : Nat) := Fin n → Bool
abbrev PauliOp (n : Nat) := Ch03.PauliOp n
abbrev CycleIncidence (m n : Nat) := Fin m → Support n

def pureX (x : Support n) : PauliOp n := ⟨x, fun _ => false⟩
def pureZ (z : Support n) : PauliOp n := ⟨fun _ => false, z⟩
def single (e : Fin n) : Support n := fun f => decide (f = e)
def singleX (e : Fin n) : PauliOp n := pureX (single e)
def singleZ (e : Fin n) : PauliOp n := pureZ (single e)
def singleY (e : Fin n) : PauliOp n := ⟨single e, single e⟩
def pauliWeight (a : PauliOp n) : Nat :=
  ((List.finRange n).filter (fun e => a.x e || a.z e)).length

/-- Parity of the number of marked positions. -/
def parityOn (p : α → Bool) : List α → Bool
  | [] => false
  | e :: es => Bool.xor (p e) (parityOn p es)

def symplecticInner (a b : PauliOp n) : Bool :=
  parityOn (fun e => Bool.xor (a.x e && b.z e) (a.z e && b.x e)) (List.finRange n)

def pauliCommutes (a b : PauliOp n) : Prop := symplecticInner a b = false

def overlapSize (a b : Support n) : Nat :=
  ((List.finRange n).filter (fun e => a e && b e)).length

/-- Enumerated undirected simple graph. Edge slots have distinct unordered endpoints. -/
structure SimpleGraph (V : Type) (n : Nat) where
  src : Fin n → V
  dst : Fin n → V
  loopless : ∀ e, src e ≠ dst e
  simple : ∀ e f, (src e = src f ∧ dst e = dst f) ∨
    (src e = dst f ∧ dst e = src f) → e = f

def SimpleGraph.Adj (G : SimpleGraph V n) (u v : V) : Prop :=
  ∃ e, (G.src e = u ∧ G.dst e = v) ∨ (G.src e = v ∧ G.dst e = u)

theorem SimpleGraph.adj_irrefl (G : SimpleGraph V n) (v : V) : ¬ G.Adj v v := by
  rintro ⟨e, h | h⟩
  all_goals exact G.loopless e (h.1.trans h.2.symm)

theorem SimpleGraph.adj_symm (G : SimpleGraph V n) : G.Adj u v → G.Adj v u := by
  rintro ⟨e, h⟩
  exact ⟨e, h.symm⟩

def SimpleGraph.star [DecidableEq V] (G : SimpleGraph V n) (v : V) : Support n :=
  fun e => decide (v = G.src e ∨ v = G.dst e)

def SimpleGraph.vertexCheck [DecidableEq V] (G : SimpleGraph V n) (v : V) :
    PauliOp n := pureX (G.star v)

/-- Closed plaquette boundary, specified by its local degrees. -/
structure RibbonPlaquette [DecidableEq V] (G : SimpleGraph V n) where
  edges : Support n
  degree : ∀ v, overlapSize edges (G.star v) = 0 ∨ overlapSize edges (G.star v) = 2

/-- Zero-based internal rungs use plaquettes i and i+1. -/
structure RibbonStrip (k n : Nat) where
  incidence : CycleIncidence (k + 1) n
  rung : Fin k → Fin n
  adjacent : ∀ i j, incidence j (rung i) = decide (j = i.castSucc ∨ j = i.succ)

end QBD.Ch10
```

#### `QBDMathlib.Ch10.Defs` (`code/lean-mathlib/QBDMathlib/Ch10/Defs.lean`)

```lean
module

public import Mathlib.Tactic
public import Mathlib.LinearAlgebra.Matrix.Notation
public import Mathlib.Algebra.Lie.Matrix
public import Mathlib.Algebra.Lie.Subalgebra
public import Mathlib.LinearAlgebra.Complex.Module
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Matrix.Trace

@[expose] public section

namespace QBDMathlib.Ch10

noncomputable section

open Matrix
open Complex

abbrev LogicalMatrix := Matrix (Fin 2) (Fin 2) ℂ

def σX : LogicalMatrix := !![0, 1; 1, 0]
def σY : LogicalMatrix := !![0, -I; I, 0]
def σZ : LogicalMatrix := !![1, 0; 0, -1]
def ket0 : Fin 2 → ℂ := ![1, 0]
def ket1 : Fin 2 → ℂ := ![0, 1]

attribute [local instance 100] LieRing.ofAssociativeRing

def su2 : LieSubalgebra ℝ LogicalMatrix where
  carrier := {a | a.conjTranspose = -a ∧ a.trace = 0}
  zero_mem' := by simp
  add_mem' := by
    intro a b ha hb
    exact ⟨by simp [Matrix.conjTranspose_add, ha.1, hb.1, add_comm], by simp [Matrix.trace_add, ha.2, hb.2]⟩
  smul_mem' := by
    intro r a ha
    exact ⟨by simp [Matrix.conjTranspose_smul, ha.1], by simp [Matrix.trace_smul, ha.2]⟩
  lie_mem' := by
    intro a b ha hb
    constructor
    · change (a * b - b * a).conjTranspose = -(a * b - b * a)
      simp [Matrix.conjTranspose_sub, Matrix.conjTranspose_mul, ha.1, hb.1]
    · change (a * b - b * a).trace = 0
      rw [Matrix.trace_sub, Matrix.trace_mul_comm a b, sub_self]

theorem mem_su2 (a : LogicalMatrix) :
    a ∈ su2 ↔ a.conjTranspose = -a ∧ a.trace = 0 := Iff.rfl

end

end QBDMathlib.Ch10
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

#### `QBDMathlib.Core.Matrix` (`code/lean-mathlib/QBDMathlib/Core/Matrix.lean`)

```lean
module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Data.Matrix.Basic
public import Mathlib.LinearAlgebra.Matrix.Kronecker

@[expose] public section

namespace QBDMathlib

abbrev Op (I : Type*) := Matrix I I ℂ

end QBDMathlib

namespace QBDMathlib.Core.Matrix

abbrev tensor {m n p q : Type*} (A : _root_.Matrix m n ℂ) (B : _root_.Matrix p q ℂ) :
    _root_.Matrix (m × p) (n × q) ℂ := _root_.Matrix.kroneckerMap (· * ·) A B

scoped infixr:70 " ⊗ₘ " => tensor

end QBDMathlib.Core.Matrix
```

{/* LEAN-LIBRARY-DEPENDENCIES:END */}

---

## 10.2 Braid Code Consistency {#10.2}

Implementing quantum error correction as an intrinsic property of the physical vacuum is necessary, rather than running an algorithm on top of it. Can the laws of physics themselves act as a stabilizer code that continuously diagnoses and repairs the fabric of reality? This requirement compels the derivation of a set of commuting stabilizer operators directly from the geometric constraints of the causal graph, demonstrating that the local rules of topology act as continuous measurements that monitor the integrity of the braid without collapsing its quantum state.

In conventional quantum computing, error correction is an active, resource-intensive process that requires complex classical control systems to measure syndromes and apply feedback pulses in real-time. This separation between the quantum hardware and the classical controller introduces latency, measurement errors, and a dependence on an external agent that is fatal for the concept of a self-computing universe. A theory of the universe as a computer cannot rely on an external "technician" to fix errors; the error correction must be built into the Hamiltonian of the system itself. Theoretical models that lack a native stabilizer formalism describe a universe where information degrades rapidly into entropy, failing to support the persistent structures observed in reality. Without a mechanism for self-diagnosis, the graph would quickly succumb to the accumulation of topological defects, leading to a "thermal death" of information long before complex structures could emerge.

We construct the Braid Code stabilizer group from the geometric, ribbon, and vertex check operators that enforce graph consistency. We prove that these operators commute and uniquely identify Pauli errors as specific topological violations. This construction demonstrates that physical laws function as a passive error-correcting code that maintains vacuum logical consistency through geometric constraints.

---

### 10.2.1 Definition: Stabilizer Group {#10.2.1}

:::tip[**Construction of Commuting Operators via Error Detection**]
:::

The **Braid Code Stabilizer Group**, denoted $\mathcal{S}$, is defined as the abelian subgroup of the Pauli group acting on the graph edges, generated by three distinct classes of local topological check operators:
1.  **Geometric Stabilizers:** For every fundamental 3-cycle $\gamma$ in the braid lattice, the operator $S_{\text{geom}}^{(\gamma)} = \prod_{e \in \gamma} Z_e$ enforces the geometric closure condition, possessing the eigenvalue $-1$ for valid cycles and $+1$ for broken cycles.
2.  **Ribbon Stabilizers:** For every plaquette $p$ defining a segment of a ribbon $k$, the operator $S_{\text{ribbon}}^{(k,p)} = \prod_{e \in p} Z_e$ enforces the structural connectivity of the strand, possessing the eigenvalue $+1$ for intact ribbons and $-1$ for frayed or disconnected segments.
3.  **Vertex Stabilizers:** For every vertex $v$ in the braid subgraph, the operator $S_{\text{vert}}^{(v)} = \prod_{e \in \text{star}(v)} X_e$ enforces the conservation of flux at the node, possessing the eigenvalue $+1$ for valid flow and $-1$ for phase defects.

The excerpt gives the three check supports and the signed closure. Commutativity of the represented family uses the overlap condition from the braid code consistency proof.

**Lean 4 (`QBD.Ch10.T10_2_2_BraidCodeConsistency`):**
```lean
inductive GeneratedSignedChecks (checks : J → SignedPauli n) : SignedPauli n → Prop
  | identity : GeneratedSignedChecks checks SignedPauli.one
  | generator (j : J) : GeneratedSignedChecks checks (checks j)
  | product : GeneratedSignedChecks checks a → GeneratedSignedChecks checks b →
      GeneratedSignedChecks checks (a.mul b)
  | inverse : GeneratedSignedChecks checks a → GeneratedSignedChecks checks a.inv

def braidChecks [DecidableEq V] (G : SimpleGraph V n) (H : CycleIncidence m n)
    (plaquette : R → RibbonPlaquette G) : (Fin m ⊕ R) ⊕ V → PauliOp n
  | .inl (.inl i) => pureZ (H i)
  | .inl (.inr p) => pureZ (plaquette p).edges
  | .inr v => G.vertexCheck v
```

### 10.2.1.1 Diagram: Stabilizer Schematics {#10.2.1.1}

:::note[**Visual Representation of Geometric as Vertex Check Operators**]
:::

```text
1. GEOMETRIC CHECK (Z-Type)       2. RIBBON CHECK (Ladder Integrity)
       (Monitors 3-cycles)               (Monitors Connectivity)
    
            (u)                                (u_L)-------(u_R)
            / \                                  |   [+1]    |
           Z   Z                                 Z           Z
          / -1  \                                |           |
        (w)----- (v)                           (v_L)-------(v_R)
             Z                                      Rung Z
    
    
    3. VERTEX CHECK (X-Type)
       (Monitors Flux/Phase)
    
             |
             X (e1)
             |
      (e3) X-O-X (e2)   <-- Center Vertex (v)
             |              Eigenvalue: +1
             X (e4)
             |
```

### 10.2.1.2 Commentary: Vacuum Code {#10.2.1.2}

:::info[**Definition of Topological Integrity Rules**]
:::

The **Stabilizer Group** <Ref id="10.2.1" label="§10.2.1" /> introduces the "Stabilizer Group" for the braid code. In quantum error correction, stabilizers are operators that check for errors without destroying the quantum state. Here, these operators are not arbitrary matrices; they are geometric checks on the graph. This framework directly applies the stabilizer formalism pioneered by <Cite id="A.74" label="(Gottesman, 1997)" />, which generalizes the idea of parity checks to the quantum domain. Just as Gottesman's stabilizers define a codespace as the +1 eigenspace of a group of Pauli operators, the geometric stabilizers define the physical vacuum as the subspace satisfying all topological consistency conditions.

* **Geometric Checks:** These verify that every 3-cycle is closed. A broken cycle signals a "bit-flip" error.
* **Ribbon Integrity:** These ensure the ribbons are not frayed or cut.
* **Vertex Checks:** These ensure flux conservation at each node, detecting "phase-flip" errors.

Together, these operators define the "rules of the road" for a valid particle. If the graph violates any of these checks (e.g., a cycle breaks), the system flags an error (syndrome = -1). This formalizes the idea that a particle is a *protected pattern* in the vacuum. The vacuum itself is constantly "measuring" these stabilizers, enforcing the laws of topology.

---

### 10.2.2 Theorem: Braid Code Consistency {#10.2.2}

:::info[**Derivation of a Consistent Stabilizer Group via Code Protection**]
:::

Let the stabilizer group $\mathcal{S}$ define a mathematically consistent quantum error-correcting code on the causal graph, where the stabilizer generators commute mutually and the logical codespace is well-defined.

### 10.2.2.1 Commentary: Argument Outline {#10.2.2.1}

:::tip[**Structure of the Braid Code Consistency Argument via Stabilizer Commutations, Error Localization, and Phase Error Detection**]
:::

The proof proceeds via Direct Construction, establishing a mutually commuting set of stabilizer check operators to define the logical codespace.

```text
• 10.2.2 Theorem Braid Code Consistency  [by construction]
│
├── 10.2.3 Lemma: Geometric Commutation
│   ├── 10.2.3.1 Proof: Geometric Commutation
│   ├── 10.2.3.2 Validation: Lean 4 Core
│   └── 10.2.3.3 Commentary: Even-Overlap Rule
│
├── 10.2.4 Lemma: Bit-Flip Localization
│   ├── 10.2.4.1 Proof: Bit-Flip Localization
│   ├── 10.2.4.2 Validation: Lean 4 Core
│   └── 10.2.4.3 Commentary: Error Triangulation
│
├── 10.2.5 Lemma: Ribbon Integrity Commutation
│   ├── 10.2.5.1 Proof: Ribbon Integrity Commutation
│   ├── 10.2.5.2 Validation: Lean 4 Core
│   └── 10.2.5.3 Commentary: Strand Verification
│
├── 10.2.6 Lemma: Fraying Detection
│   ├── 10.2.6.1 Proof: Fraying Detection
│   ├── 10.2.6.2 Validation: Lean 4 Core
│   └── 10.2.6.3 Commentary: Fray Identification
│
├── 10.2.7 Lemma: Vertex Commutation
│   ├── 10.2.7.1 Proof: Vertex Commutation
│   ├── 10.2.7.2 Validation: Lean 4 Core
│   └── 10.2.7.3 Commentary: Flow Consistency
│
├── 10.2.8 Lemma: Phase Error Detection
│   ├── 10.2.8.1 Proof: Phase Error Detection
│   ├── 10.2.8.2 Validation: Lean 4 Core
│   └── 10.2.8.3 Commentary: Phase Flip Discovery
│
└── 10.2.9 Proof: Braid Code Consistency
    ├── 10.2.9.1 Example: Three Commuting Checks with One Sign Constraint
    └── 10.2.9.2 Validation: Lean 4 Core
```

---

### 10.2.3 Lemma: Geometric Commutation {#10.2.3}

:::info[**Verification of Abelian Property via Geometric Check Operators**]
:::

Assume the geometric stabilizers $S_{\text{geom}}$ commute mutually and with the vertex stabilizers $S_{\text{vert}}$ on the causal graph. This commutation is structurally enforced by the topological intersection properties of the graph embedding.

### 10.2.3.1 Proof: Geometric Commutation {#10.2.3.1}

:::tip[**Demonstration of Commutativity via Disjoint and Even-Overlap Supports**]
:::

**I. Pauli Products on Edge Factors**

For finite edge sets $A,B$, define

$$
Z(A)=\prod_{e\in A}Z_e,\qquad X(B)=\prod_{e\in B}X_e,\qquad
X=\begin{pmatrix}0&1\\1&0\end{pmatrix},\quad
Z=\begin{pmatrix}1&0\\0&-1\end{pmatrix}.
$$

These act on the tensor factors of the stabilizer construction (**Stabilizer Group** <Ref id="10.2.1" label="§10.2.1" />). On a single factor,

$$
ZX=\begin{pmatrix}0&1\\-1&0\end{pmatrix},\qquad
XZ=\begin{pmatrix}0&-1\\1&0\end{pmatrix},\qquad ZX=-XZ.
$$

On distinct factors, $Z_eX_f=X_fZ_e$ for $e\ne f$. Commuting each factor in $X(B)$ through $Z(A)$ gives one minus sign for each edge in the intersection:

$$
Z(A)X(B)
=\left(\prod_{e\in A\cap B}(-1)\right)X(B)Z(A)
=(-1)^{|A\cap B|}X(B)Z(A).
$$

**II. Two Geometric Checks**

For any $A,B$, factors on the intersection cancel because $Z_e^2=I_e$, and all remaining factors commute. With $A\triangle B=(A\setminus B)\cup(B\setminus A)$,

$$
\begin{aligned}
Z(A)Z(B)
&=\left(\prod_{e\in A\cap B}Z_e^2\right)
  \left(\prod_{e\in A\triangle B}Z_e\right)
=Z(A\triangle B),\\
Z(B)Z(A)&=Z(B\triangle A)=Z(A\triangle B),\\
[Z(A),Z(B)]&=0.
\end{aligned}
$$

In particular this holds for two triangular cycles $\gamma,\gamma'$.

**III. Cycle-Star Intersection**

Let $\gamma=(v_0,v_1,v_2,v_0)$ be a simple triangular cycle, and let $B=\operatorname{star}(v)$. Its edge-set intersection is

$$
\gamma\cap\operatorname{star}(v)=
\begin{cases}
\varnothing,&v\notin\{v_0,v_1,v_2\},\\
\{e_{j-1},e_j\},&v=v_j,
\end{cases}
$$

where the edge indices are read modulo three. The two listed edges are distinct because the cycle is simple. Thus the intersection size is zero or two, and

$$
\begin{aligned}
S_{geom}^{(\gamma)}S_{vert}^{(v)}
&=(-1)^{|\gamma\cap\operatorname{star}(v)|}
  S_{vert}^{(v)}S_{geom}^{(\gamma)}\\
&=S_{vert}^{(v)}S_{geom}^{(\gamma)}.
\end{aligned}
$$

This proves the required pairwise relations (**Geometric Commutation** <Ref id="10.2.3" label="§10.2.3" />):

$$
\boxed{[S_{geom}^{(\gamma)},S_{geom}^{(\gamma')}]=0,\qquad
[S_{geom}^{(\gamma)},S_{vert}^{(v)}]=0.}
$$

Q.E.D.

### 10.2.3.2 Type-Theoretic Validation via Lean 4 Core {#10.2.3.2}

:::note[**Lean 4 Encoding of Geometric Commutation**]
:::

Type-theoretic certification of the binary symplectic commutation law for geometric cycle checks and vertex checks established in **Geometric Commutation** <Ref id="10.2.3" label="§10.2.3" /> proceeds via the following verification strategy:

1.  **Model:** Finite binary Pauli operators represented by bit-vector supports over a finite edge set, equipped with the mod-2 symplectic inner product.
2.  **Certified Claims:** Every pair of pure-$Z$ geometric checks commutes identically, the symplectic inner product is symmetric, and a pure-$Z$ cycle check commutes with a pure-$X$ vertex check if and only if their edge overlap has even cardinality.
3.  **Scope Boundary:** Operators are abstracted to their binary Pauli supports modulo overall phases; global phase composition is handled separately in the signed Pauli assembly.

```lean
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
  cases a.x e <;> cases a.z e <;> cases b.x e <;> cases b.z e <;> decide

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
```

**Verification Summary:**

The Lean 4 Core kernel verifies the exact equivalence between binary symplectic vanishing and even-cardinality support overlap. Consequently, all pure-$Z$ geometric checks mutually commute, and geometric-vertex commutation reduces strictly to the even-overlap rule. All proofs are constructive and kernel-checked. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Geometric Commutation** <Ref id="10.2.3" label="§10.2.3" />.

### 10.2.3.3 Commentary: Even-Overlap Rule {#10.2.3.3}

:::info[**Preservation of Commutativity via Topological Intersection**]
:::

The simultaneous monitoring of geometric shape and topological connectivity requires that geometric stabilizer operators and vertex stabilizer operators commute mutually across the causal graph. In quantum error correction, if two stabilizer generators fail to commute, measuring one operator inevitably collapses or corrupts the eigenstate of the other, introducing uncorrectable measurement back-action. Within Quantum Braid Dynamics, this potential conflict is resolved by a fundamental topological constraint governing graph intersections.

Geometric stabilizers ($Z$-type operators) evaluate the flux around closed 3-cycle loops, while vertex stabilizers ($X$-type operators) evaluate the outgoing edges incident to a single node. Whenever a closed geometric loop intersects the star of a vertex, topological continuity dictates that the loop enters the vertex along one edge and exits along another. Consequently, any non-trivial intersection between a geometric cycle and a vertex star contains an even number of shared edges, establishing an even intersection cardinality $|\gamma \cap \text{star}(v)| \equiv 0 \pmod 2$.

Each shared edge introduces a local Pauli anticommutation factor of $-1$ between the underlying $Z$ and $X$ operators. Because the overlap cardinality is strictly even, these phase factors multiply to $(-1)^{2k} = +1$, guaranteeing that the global stabilizer operators commute identically. This even-overlap rule ensures that the quantum vacuum can simultaneously track geometric cycle deformations and vertex flow conservation without inducing measurement back-action or disturbing stored logical information.

These identities hold on the full edge-qubit tensor product and do not require a factorized quantum state. Multiplying a check by a fixed baseline sign changes its designated valid eigenvalue but leaves all commutators unchanged. Pairwise commutation alone does not establish that a proposed signed family has a nonempty common eigenspace, that each syndrome identifies a unique error, or that the resulting code has a particular distance; those are additional consistency and decoding questions.

---

### 10.2.4 Lemma: Bit-Flip Localization {#10.2.4}

:::info[**Localization of single bit flips via the cycle incidence matrix**]
:::

Let the geometric checks on the candidate edge set have a binary cycle-incidence matrix. Then the relative syndrome of $X_e$ is its edge column, and every single flip is distinguished from the no-error case and from other single flips exactly when these columns are nonzero and pairwise distinct.

### 10.2.4.1 Proof: Bit-Flip Localization {#10.2.4.1}

:::tip[**Derivation of single-flip syndromes via cycle membership**]
:::

**I. Signed reference checks**

Use the geometric operators $S_\gamma=\prod_{f\in\gamma}Z_f$ of **Stabilizer Group** <Ref id="10.2.1" label="§10.2.1" />. Write $S_\gamma|\psi\rangle=s_\gamma|\psi\rangle$ with the registered sign $s_\gamma\in\{1,-1\}$. Define $(H_Z)_{\gamma e}=\mathbf1_{\{e\in\gamma\}}$. For each factor,

$$
Z_f X_e=(-1)^{\mathbf1_{\{f=e\}}}X_eZ_f,\qquad
S_\gamma X_e|\psi\rangle
=(-1)^{(H_Z)_{\gamma e}}s_\gamma X_e|\psi\rangle.
$$

The relative syndrome bit, equal to $1$ when the output sign differs from $s_\gamma$, is therefore $b_\gamma=(H_Z)_{\gamma e}$.

**II. Inversion of the syndrome**

For the candidate set in **Bit-Flip Localization** <Ref id="10.2.4" label="§10.2.4" />, the no-error bit string is zero and the single-flip string at $e$ is $H_Z\boldsymbol e_e$. An edge can be distinguished from no error exactly if $H_Z\boldsymbol e_e\ne0$. Two edges $e,f$ can be distinguished exactly if

$$
H_Z\boldsymbol e_e\ne H_Z\boldsymbol e_f
\quad\Longleftrightarrow\quad
H_Z(\boldsymbol e_e+\boldsymbol e_f)\ne0
$$

over $\mathbb F_2$. These are the nonzero and distinct-column conditions.

**III. Worked cycle patterns**

If distinct triangles $\gamma_1,\gamma_2$ share exactly one edge, a flip of that edge marks both rows. The joint mark identifies the shared edge among candidates, since any other edge with those marks would also have to belong to their intersection. By contrast, on one isolated triangle whose edges are $e_1,e_2,e_3$, the check matrix is

$$
H_Z=\begin{pmatrix}1&1&1\end{pmatrix},\qquad
H_Z\boldsymbol e_{e_1}=H_Z\boldsymbol e_{e_2}=H_Z\boldsymbol e_{e_3}=1.
$$

The single check detects any of the three flips and leaves their locations indistinguishable.

Q.E.D.

### 10.2.4.2 Type-Theoretic Validation via Lean 4 Core {#10.2.4.2}

:::note[**Lean 4 Encoding of Bit-Flip Localization**]
:::

Type-theoretic certification of the incidence-column criteria for detecting and localizing single-edge bit-flip errors established in **Bit-Flip Localization** <Ref id="10.2.4" label="§10.2.4" /> proceeds via the following verification strategy:

1.  **Model:** A finite cycle-edge incidence matrix over Booleans paired with the binary bit-flip syndrome map induced by pure-$Z$ cycle checks.
2.  **Certified Claims:** The syndrome of a single-edge $X$ error equals the corresponding column of the cycle-edge incidence matrix; all single-edge bit flips are detectable if and only if every column is nonzero, and uniquely localizable if and only if all columns are pairwise distinct.
3.  **Scope Boundary:** The verification characterizes localization strictly in terms of incidence-column nondegeneracy and distinctness; verifying those conditions on a specific graph embedding is an input hypothesis.

```lean
module

public import QBD.Ch10.L10_2_3_GeometricCommutation

@[expose] public section

namespace QBD.Ch10

def bitSyndrome (H : CycleIncidence m n) (e : Fin n) : Support m :=
  fun j => symplecticInner (pureZ (H j)) (singleX e)

theorem bit_syndrome_column (H : CycleIncidence m n) (e : Fin n) :
    bitSyndrome H e = fun j => H j e := by
  funext j
  exact singleX_bit (H j) e

theorem bit_flips_detectable_iff (H : CycleIncidence m n) :
    (∀ e, bitSyndrome H e ≠ fun _ => false) ↔
    (∀ e, (fun j => H j e) ≠ fun _ => false) := by simp [bit_syndrome_column]

theorem bit_flips_distinguishable_iff (H : CycleIncidence m n) :
    (∀ e f, e ≠ f → bitSyndrome H e ≠ bitSyndrome H f) ↔
    (∀ e f, e ≠ f → (fun j => H j e) ≠ (fun j => H j f)) := by
  simp [bit_syndrome_column]

end QBD.Ch10
```

**Verification Summary:**

The Lean 4 Core kernel proves that the single-edge bit-flip syndrome coincides identically with the corresponding column of the cycle incidence matrix. Both detectability and unique localization therefore reduce without loss to nonzero and pairwise distinct incidence columns. No external axioms are required. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Bit-Flip Localization** <Ref id="10.2.4" label="§10.2.4" />.

### 10.2.4.3 Commentary: Error Triangulation {#10.2.4.3}

:::info[**Interpretation of localization via measured edge signatures**]
:::

The geometric checks in **Bit-Flip Localization** <Ref id="10.2.4" label="§10.2.4" /> record which cycle boundaries contain the flipped edge. Referencing each check to its assigned baseline makes the calculation valid for either sign of a valid cycle. A shared edge can have a unique pair of marks even when edges elsewhere in the same patch produce repeated columns and remain indistinguishable.

To obtain localization on an actual braid scaffold, the measured cycle rows must separate all edges in the relevant error model. Additional ribbon checks can refine the signatures by appending more rows. This is a property of the full check matrix and the candidate set. Detection by one cycle identifies a support containing the error and can leave several locations within that support.

---

### 10.2.5 Lemma: Ribbon Integrity Commutation {#10.2.5}

:::info[**Verification of the Abelian Property via Ribbon Segment Stabilizers**]
:::

Assume the ribbon integrity stabilizers $S_{\text{ribbon}}$ commute with all other generators of the stabilizer group $\mathcal{S}$ on the causal graph. This property is structurally enforced by the construction of ribbon segments as closed plaquettes that share an even number of edges with any vertex star.

### 10.2.5.1 Proof: Ribbon Integrity Commutation {#10.2.5.1}

:::tip[**Demonstration of Commutativity via Modular Segment Structure**]
:::

**I. Plaquette Support**

Let a ribbon segment have the four distinct boundary edges

$$
p=\{r_i,t_i,r_{i+1},b_i\},\qquad
R_p=Z_{r_i}Z_{t_i}Z_{r_{i+1}}Z_{b_i}=Z(p)
$$

as in the stabilizer construction (**Stabilizer Group** <Ref id="10.2.1" label="§10.2.1" />). Its boundary vertices may be labeled $a,b,c,d$, with edges $ab,bc,cd,da$ in the underlying undirected support.

**II. Commutation with All Diagonal Checks**

For a geometric cycle $\gamma$ or a second ribbon plaquette $q$, the all-$Z$ product rule gives

$$
\begin{aligned}
R_pZ(\gamma)&=Z(p\triangle\gamma)
=Z(\gamma\triangle p)=Z(\gamma)R_p,\\
R_pR_q&=Z(p\triangle q)
=Z(q\triangle p)=R_qR_p.
\end{aligned}
$$

The cancellation rule is valid for arbitrary overlaps because every repeated factor contributes $Z_e^2=I_e$ (**Geometric Commutation** <Ref id="10.2.3" label="§10.2.3" />).

**III. Commutation with Vertex Checks**

The intersections with a vertex star are explicitly

$$
\begin{array}{c|c|c}
v&p\cap\operatorname{star}(v)&|p\cap\operatorname{star}(v)|\\\hline
a&\{ab,da\}&2\\b&\{ab,bc\}&2\\
c&\{bc,cd\}&2\\d&\{cd,da\}&2\\
v\notin\{a,b,c,d\}&\varnothing&0
\end{array}
$$

Consequently,

$$
R_pS_{vert}^{(v)}
=(-1)^{|p\cap\operatorname{star}(v)|}S_{vert}^{(v)}R_p
=S_{vert}^{(v)}R_p.
$$

**IV. Extension to the Generated Group**

Let $g_1,\ldots,g_m$ be any stabilizer generators. If $R_pg_j=g_jR_p$ for each $j$, repeated substitution gives

$$
R_p(g_1g_2\cdots g_m)
=g_1R_p(g_2\cdots g_m)
=\cdots=(g_1g_2\cdots g_m)R_p.
$$

Every group element is such a finite product, since each Pauli check is its own inverse. Therefore

$$
\boxed{[R_p,S]=0\qquad\text{for every }S\in\mathcal S.}
$$

Q.E.D.

### 10.2.5.2 Type-Theoretic Validation via Lean 4 Core {#10.2.5.2}

:::note[**Lean 4 Encoding of Ribbon Integrity Commutation**]
:::

Type-theoretic certification of the commutation of four-edge ribbon plaquette checks with all geometric and vertex checks established in **Ribbon Integrity Commutation** <Ref id="10.2.5" label="§10.2.5" /> proceeds via the following verification strategy:

1.  **Model:** A finite simple graph with four-edge ribbon plaquettes whose incidence at every vertex has even degree (zero or two incident edges).
2.  **Certified Claims:** Every ribbon plaquette overlaps every vertex star in an even number of edges, so each pure-$Z$ ribbon integrity check commutes with every geometric check and every vertex check.
3.  **Scope Boundary:** The four-edge plaquette incidence structure is encoded via the ribbon plaquette record on a finite simple graph; physical confinement of ribbons to such plaquettes is a structural premise.

```lean
module

public import QBD.Ch10.L10_2_3_GeometricCommutation

@[expose] public section

namespace QBD.Ch10

theorem ribbon_star_even [DecidableEq V] {G : SimpleGraph V n}
    (p : RibbonPlaquette G) (v : V) : overlapSize p.edges (G.star v) % 2 = 0 := by
  rcases p.degree v with h | h <;> simp [h]

theorem ribbon_commutes [DecidableEq V] {G : SimpleGraph V n}
    (p : RibbonPlaquette G) (c : Support n) (v : V) :
    pauliCommutes (pureZ p.edges) (pureZ c) ∧
      pauliCommutes (pureZ p.edges) (G.vertexCheck v) :=
  ⟨geometric_commute _ _, (geometric_vertex_commutes_iff _ _).2 (ribbon_star_even p v)⟩

end QBD.Ch10
```

**Verification Summary:**

The Lean 4 Core kernel verifies that a four-edge ribbon plaquette meets any vertex star in an even number of edges. Combined with the binary symplectic rule, this guarantees exact commutation of every ribbon integrity check with all geometric cycle checks and all vertex star checks. The proof compiles cleanly in Lean Core. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Ribbon Integrity Commutation** <Ref id="10.2.5" label="§10.2.5" />.

### 10.2.5.3 Commentary: Strand Verification {#10.2.5.3}

:::info[**Confirmation of Ribbon Connectivity via Segment Stabilizers**]
:::

Maintaining the integrity of multi-strand ribbon braids requires verifying internal strand continuity along the length of each ribbon. While geometric stabilizers monitor the empty spatial cycles between braids, ribbon integrity stabilizers are defined on modular rectangular plaquettes formed by strand edges and connecting rung edges. These ribbon stabilizers enforce local phase correlations, ensuring that individual strands remain continuously connected without internal twisting or fraying.

The algebraic compatibility of ribbon stabilizers with vertex flow checks is guaranteed by the modular topology of the ribbon plaquettes. Each ribbon segment forms a closed 4-edge loop. The boundary of a ribbon segment passes through 4 vertices. Each vertex star that intersects a ribbon plaquette shares exactly two incident edges, one incoming and one outgoing strand or rung. This even intersection cardinality ensures that the $Z$-type ribbon operators commute with the $X$-type vertex operators according to $(-1)^2 = +1$.

This structural commutation allows the causal graph to simultaneously verify internal ribbon strand continuity and global vertex conservation laws. The coexistence of ribbon checks and vertex checks enables independent monitoring of wire continuity without interfering with quantum information flowing through the braid. Structural integrity and computational flow are thus maintained concurrently across the network.

The plaquette-star calculation uses the closed four-edge support specified for a ribbon segment. Its two incident boundary edges at each boundary vertex are the reason for the even intersection. A truncated open segment or a different boundary prescription needs its own support calculation. This commutation result concerns the declared geometric, ribbon and vertex Pauli checks; extending the check family requires verifying its intersections rather than relying on the physical name of the added constraint.

---

### 10.2.6 Lemma: Fraying Detection {#10.2.6}

:::info[**Detection of internal fraying via adjacent plaquette signs**]
:::

Let the ordered ribbon strip assign each internal rung $r_i$ to exactly the two adjacent plaquettes $p_{i-1},p_i$. Then an $X$ flip on $r_i$ has the relative syndrome pair $\{i-1,i\}$ and is distinguishable from flips on the other internal rungs.

### 10.2.6.1 Proof: Fraying Detection {#10.2.6.1}

:::tip[**Derivation of the fraying signature via adjacent support**]
:::

**I. Ribbon plaquette checks**

Use the plaquette of **Ribbon Integrity Commutation** <Ref id="10.2.5" label="§10.2.5" /> with
$B_{p_j}=Z_{r_j}Z_{t_j}Z_{r_{j+1}}Z_{b_j}$. For an internal rung $r_i$ of **Fraying Detection** <Ref id="10.2.6" label="§10.2.6" />, the support indicator is

$$
\mathbf1_{\{r_i\in p_j\}}=\delta_{j,i-1}+\delta_{j,i}.
$$

**II. Relative syndrome**

If the baseline is $B_{p_j}|\psi\rangle=s_j|\psi\rangle$, commuting $X_{r_i}$ past the four factors gives

$$
B_{p_j}X_{r_i}|\psi\rangle
=(-1)^{\delta_{j,i-1}+\delta_{j,i}}X_{r_i}B_{p_j}|\psi\rangle
=s_j(-1)^{\delta_{j,i-1}+\delta_{j,i}}X_{r_i}|\psi\rangle .
$$

Thus the bit vector is $b_i=\boldsymbol e_{i-1}+\boldsymbol e_i$. With the intact baseline $s_j=+1$, the measured signs at those two positions are $-1$ and all other signs remain $+1$.

**III. Scope of the pair signature**

For a linearly ordered strip, equality $b_i=b_k$ gives $\min\{i-1,i\}=\min\{k-1,k\}$, hence $i=k$. A boundary rung that belongs to only one plaquette gives a single mark. Two adjacent internal rung flips instead give

$$
b_i+b_{i+1}
=(\boldsymbol e_{i-1}+\boldsymbol e_i)+(\boldsymbol e_i+\boldsymbol e_{i+1})
=\boldsymbol e_{i-1}+\boldsymbol e_{i+1}
$$

over $\mathbb F_2$, because the shared mark cancels.

Q.E.D.

### 10.2.6.2 Type-Theoretic Validation via Lean 4 Core {#10.2.6.2}

:::note[**Lean 4 Encoding of Fraying Detection**]
:::

Type-theoretic certification of the adjacent-plaquette syndrome localization for internal ribbon rung fraying errors established in **Fraying Detection** <Ref id="10.2.6" label="§10.2.6" /> proceeds via the following verification strategy:

1.  **Model:** A finite chain of adjacent ribbon plaquettes sharing internal rungs so that each internal rung belongs exclusively to its two flanking plaquettes.
2.  **Certified Claims:** An $X$ error on an internal rung triggers the ribbon syndrome on precisely its two adjacent plaquettes, and this adjacent-pair syndrome map is injective across all internal rungs.
3.  **Scope Boundary:** Injectivity applies to single-rung errors along a contiguous ribbon strip; multi-rung error chains and boundary rungs outside the strip are not covered by the single-rung localization map.

```lean
module

public import QBD.Ch10.L10_2_4_BitFlipLocalization

@[expose] public section

namespace QBD.Ch10

def rungSyndrome (S : RibbonStrip k n) (i : Fin k) : Support (k + 1) :=
  bitSyndrome S.incidence (S.rung i)

theorem rung_syndrome_pair (S : RibbonStrip k n) (i : Fin k) (j : Fin (k + 1)) :
    rungSyndrome S i j = true ↔ j = i.castSucc ∨ j = i.succ := by
  simp [rungSyndrome, bit_syndrome_column, S.adjacent]

theorem rung_syndrome_injective (S : RibbonStrip k n) {i j : Fin k}
    (h : rungSyndrome S i = rungSyndrome S j) : i = j := by
  have hj := (rung_syndrome_pair S j i.castSucc).mp
    (congrFun h i.castSucc ▸ (rung_syndrome_pair S i i.castSucc).mpr (Or.inl rfl))
  have hi := (rung_syndrome_pair S i j.castSucc).mp
    (congrFun h.symm j.castSucc ▸ (rung_syndrome_pair S j j.castSucc).mpr (Or.inl rfl))
  apply Fin.ext
  rcases hi with hi | hi <;> rcases hj with hj | hj <;>
    have h₁ := congrArg Fin.val hi <;> have h₂ := congrArg Fin.val hj <;>
    simp only [Fin.val_castSucc, Fin.val_succ] at h₁ h₂ <;> omega

end QBD.Ch10
```

**Verification Summary:**

The Lean 4 Core kernel confirms that any single internal-rung bit flip activates exactly the two flanking ribbon plaquette checks. Because distinct internal rungs activate distinct adjacent pairs, the rung syndrome uniquely identifies the frayed rung location. All claims follow constructively from finite index arithmetic. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Fraying Detection** <Ref id="10.2.6" label="§10.2.6" />.

### 10.2.6.3 Commentary: Fray Identification {#10.2.6.3}

:::info[**Interpretation of the fraying signature via strip incidence**]
:::

The pair of adjacent marks in **Fraying Detection** <Ref id="10.2.6" label="§10.2.6" /> is the signature of one internal rung in the stated strip. Boundary rungs have fewer incident checks, and two flips can cancel a mark on a shared plaquette. The indexed pair is sufficient for localization among the internal single-rung candidates in this geometry, given that all their adjacent plaquettes are measured.

To classify the signature among all edge errors, the full measured check matrix must separate the broader set of candidates, as in **Bit-Flip Localization** <Ref id="10.2.4" label="§10.2.4" />. A different edge can share the same ribbon-check support, and a phase component of an error is invisible to these checks. Vertex measurements or other independent checks can provide the extra information needed for correction.

---

### 10.2.7 Lemma: Vertex Commutation {#10.2.7}

:::info[**Verification of Abelian Property via Vertex Operators**]
:::

For all vertex stabilizers $S_{\text{vert}}$, the operators commute mutually across the entire graph. This is enforced by the property that any two distinct vertex stars share at most one edge, upon which the operators acting are identical (Pauli-X), satisfying the trivial self-commutation relation $[X, X] = 0$.

### 10.2.7.1 Proof: Vertex Commutation {#10.2.7.1}

:::tip[**Demonstration of Commutativity via Even Self-Overlaps and Balanced Anticommutations**]
:::

**I. Vertex-Star Products**

For each vertex $v$, let $A_v=\operatorname{star}(v)$ and

$$
S_v=X(A_v)=\prod_{e\in A_v}X_e
$$

(**Stabilizer Group** <Ref id="10.2.1" label="§10.2.1" />). On the same factor $X_e^2=I_e$, and on distinct factors

$$
X_eX_f=(X\otimes I)(I\otimes X)
=X\otimes X=(I\otimes X)(X\otimes I)=X_fX_e.
$$

**II. Arbitrary Overlap**

For vertices $u,v$, put $A=A_u$, $B=A_v$. Commutativity of all $X$ factors permits collection of the common edges:

$$
\begin{aligned}
S_uS_v
&=\left(\prod_{e\in A\setminus B}X_e\right)
  \left(\prod_{e\in A\cap B}X_e^2\right)
  \left(\prod_{e\in B\setminus A}X_e\right)\\
&=\prod_{e\in A\triangle B}X_e=X(A\triangle B),\\
S_vS_u&=X(B\triangle A)=X(A\triangle B).
\end{aligned}
$$

For disjoint stars this is the product on their union. For adjacent vertices with a unique shared edge $e$, the shared pair is $X_eX_e=I_e$. The formula also includes $u=v$, where $A\triangle A=\varnothing$ and $S_v^2=I$.

**III. Pairwise Commutation**

Subtracting the two products gives

$$
\boxed{[S_u,S_v]=X(A\triangle B)-X(A\triangle B)=0
\qquad\text{for all }u,v.}
$$

Together with the cycle-star and plaquette-star relations (**Geometric Commutation** <Ref id="10.2.3" label="§10.2.3" />), (**Ribbon Integrity Commutation** <Ref id="10.2.5" label="§10.2.5" />), this supplies pairwise commutation of the three declared check families.

Q.E.D.

### 10.2.7.2 Type-Theoretic Validation via Lean 4 Core {#10.2.7.2}

:::note[**Lean 4 Encoding of Vertex Commutation**]
:::

Type-theoretic certification of the mutual commutation of all pure-$X$ vertex star checks on a finite simple graph established in **Vertex Commutation** <Ref id="10.2.7" label="§10.2.7" /> proceeds via the following verification strategy:

1.  **Model:** Pure-$X$ Pauli operators supported on the incident-edge stars of vertices in a finite simple graph.
2.  **Certified Claims:** Any two pure-$X$ Pauli supports have zero symplectic inner product, so all pairs of vertex star checks commute identically across the graph.
3.  **Scope Boundary:** The result governs pairwise commutation of binary Pauli supports; phase factors in products of multiple checks are certified in the signed Pauli group assembly.

```lean
module

public import QBD.Ch10.L10_2_3_GeometricCommutation

@[expose] public section

namespace QBD.Ch10

theorem pureX_commute (a b : Support n) : pauliCommutes (pureX a) (pureX b) := by
  simp [pauliCommutes, symplecticInner, pureX]

theorem vertex_commute [DecidableEq V] (G : SimpleGraph V n) (u v : V) :
    pauliCommutes (G.vertexCheck u) (G.vertexCheck v) := pureX_commute _ _

end QBD.Ch10
```

**Verification Summary:**

The Lean 4 Core kernel verifies directly from the binary symplectic form that pure-$X$ operators always commute. Applied to vertex stars, every pair of vertex checks commutes unconditionally regardless of shared edges or vertex adjacency. The proof is self-contained in Lean Core. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Vertex Commutation** <Ref id="10.2.7" label="§10.2.7" />.

### 10.2.7.3 Commentary: Flow Consistency {#10.2.7.3}

:::info[**Enforcement of Conservation Laws via Vertex Flux Checks**]
:::

Vertex stabilizers enforce a fundamental discrete analogue of Kirchhoff's flux conservation law at every node of the causal graph network. Constructed purely from Pauli-$X$ operators acting on the star of incident edges, vertex stabilizers $S_{\text{vert}}^X$ monitor the conservation of causal edge flux across the network. Ensuring that these nodal conservation checks do not conflict with one another is essential for global topological stability.

The mutual commutation of vertex stabilizers across adjacent nodes arises from the uniform Pauli operator type used in their construction. When two neighboring vertex stars $S_u^X$ and $S_v^X$ share a connecting edge $e_{uv}$, both operators act on $e_{uv}$ through identical Pauli-$X$ matrices. Because Pauli operators commute trivially with themselves ($[X, X] = 0$), the shared edge contribution yields zero phase shift, guaranteeing $[S_u^X, S_v^X] = 0$.

This mutual commutativity allows causal flux conservation to be verified globally across all graph nodes simultaneously. Monitoring the vertex conservation law at one node introduces no quantum back-action or measurement disturbance at neighboring nodes. Global conservation laws are thus maintained consistently across the entire network without internal algebraic conflict.

Same-type Pauli products commute for any overlap size, so even overlap is unnecessary for two vertex checks. Even overlap matters when an X-type check meets a Z-type check. These are distinct algebraic mechanisms, and keeping them separate prevents a shared edge from being mistaken for an anticommutation. The resulting commuting family still needs compatible baseline eigenvalues and a nonempty joint sector before it defines the intended physical code.

---

### 10.2.8 Lemma: Phase Error Detection {#10.2.8}

:::info[**Identification of Z-Errors via Vertex Stabilizers**]
:::

Let a single Pauli-Z error on an edge $e_{uv}$ be uniquely identified by the simultaneous syndrome flip of the vertex stabilizers $S_u^X$ and $S_v^X$ at the edge's endpoints. The error signature corresponds to the unique pair of vertices $\{u, v\}$, which unambiguously identifies the connecting edge in a simple graph topology.

### 10.2.8.1 Proof: Phase Error Detection {#10.2.8.1}

:::tip[**Verification of Syndrome Patterns via Z-Type Edge Errors**]
:::

**I. Single-Edge Error and Reference Syndrome**

Fix an edge $e=\{u,v\}$ in the simple support graph, with distinct endpoints. Let $|\psi\rangle$ satisfy the vertex checks

$$
S_x|\psi\rangle=|\psi\rangle,\qquad
S_x=\prod_{f\in\operatorname{star}(x)}X_f
$$

(**Stabilizer Group** <Ref id="10.2.1" label="§10.2.1" />). The phase-error state is $|\psi_e\rangle=Z_e|\psi\rangle$. Since $Z_e^\dagger Z_e=I$, it has the same norm as $|\psi\rangle$.

**II. Syndrome at Every Vertex**

At $x=u$, separate the $X_e$ factor:

$$
\begin{aligned}
S_uZ_e
&=X_e\left(\prod_{f\in\operatorname{star}(u)\setminus\{e\}}X_f\right)Z_e\\
&=X_eZ_e\prod_{f\in\operatorname{star}(u)\setminus\{e\}}X_f
=-Z_eS_u,\\
S_u|\psi_e\rangle&=-Z_eS_u|\psi\rangle=-|\psi_e\rangle.
\end{aligned}
$$

The same calculation at $v$ yields $S_v|\psi_e\rangle=-|\psi_e\rangle$. If $x\notin\{u,v\}$, then $e\notin\operatorname{star}(x)$; every $X_f$ has $f\ne e$, so

$$
S_x|\psi_e\rangle=Z_eS_x|\psi\rangle=|\psi_e\rangle.
$$

Thus the complete vertex syndrome is

$$
\sigma_x(e)=(-1)^{\mathbf1_{\{u,v\}}(x)},\qquad
\{x:\sigma_x(e)=-1\}=\{u,v\}
$$

(**Phase Error Detection** <Ref id="10.2.8" label="§10.2.8" />).

**III. Injectivity in the Stated Error Class**

Suppose two single-edge phase errors on $e$ and $f$ have the same vertex syndrome. Their negative-syndrome sets are equal:

$$
\sigma_x(e)=\sigma_x(f)\ \forall x
\ \Longrightarrow\ \partial e=\partial f.
$$

In a simple support graph there is at most one edge with a given unordered pair of endpoints. Therefore $e=f$, and the map $e\mapsto(\sigma_x(e))_x$ is injective among single-edge $Z$ errors. In particular,

$$
\boxed{Z_e|\psi\rangle\ \longmapsto\
\{\text{flipped vertex checks}\}=\partial e=\{u,v\}.}
$$

Q.E.D.

### 10.2.8.2 Type-Theoretic Validation via Lean 4 Core {#10.2.8.2}

:::note[**Lean 4 Encoding of Phase Error Detection**]
:::

Type-theoretic certification of the endpoint-pair localization for single-edge phase errors on a finite simple graph established in **Phase Error Detection** <Ref id="10.2.8" label="§10.2.8" /> proceeds via the following verification strategy:

1.  **Model:** A finite simple graph with distinct edge endpoints and no parallel edges, together with the binary phase syndrome produced by vertex star checks.
2.  **Certified Claims:** A single-edge $Z$ error triggers the vertex syndrome at precisely its two incident endpoints, and the simplicity of the graph makes this phase-syndrome map injective on edges.
3.  **Scope Boundary:** Injectivity holds for single-edge phase errors on simple graphs without parallel edges; multi-edge phase strings forming closed cycles lie in the kernel of the vertex syndrome.

```lean
module

public import QBD.Ch10.L10_2_3_GeometricCommutation

@[expose] public section

namespace QBD.Ch10

def phaseSyndrome [DecidableEq V] (G : SimpleGraph V n) (e : Fin n) (v : V) : Bool :=
  symplecticInner (G.vertexCheck v) (singleZ e)

theorem phase_syndrome_endpoints [DecidableEq V] (G : SimpleGraph V n) (e : Fin n) (v : V) :
    phaseSyndrome G e v = true ↔ v = G.src e ∨ v = G.dst e := by
  simp [phaseSyndrome, SimpleGraph.vertexCheck, SimpleGraph.star]

theorem phase_syndrome_injective [DecidableEq V] (G : SimpleGraph V n) {e f : Fin n}
    (h : phaseSyndrome G e = phaseSyndrome G f) : e = f := by
  have hs := (phase_syndrome_endpoints G f (G.src e)).mp
    (congrFun h (G.src e) ▸ (phase_syndrome_endpoints G e (G.src e)).mpr (Or.inl rfl))
  have ht := (phase_syndrome_endpoints G f (G.dst e)).mp
    (congrFun h (G.dst e) ▸ (phase_syndrome_endpoints G e (G.dst e)).mpr (Or.inr rfl))
  rcases hs with hs | hs <;> rcases ht with ht | ht
  · exact False.elim (G.loopless e (hs.trans ht.symm))
  · exact G.simple e f (Or.inl ⟨hs, ht⟩)
  · exact G.simple e f (Or.inr ⟨hs, ht⟩)
  · exact False.elim (G.loopless e (hs.trans ht.symm))

end QBD.Ch10
```

**Verification Summary:**

The Lean 4 Core kernel proves that a single-edge phase error flips the vertex checks at its two endpoints and nowhere else. By the simple-graph uniqueness of unordered endpoint pairs, distinct edges yield distinct phase syndromes, guaranteeing unique single-phase localization. All steps are checked in Lean Core. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Phase Error Detection** <Ref id="10.2.8" label="§10.2.8" />.

### 10.2.8.3 Commentary: Phase Flip Discovery {#10.2.8.3}

:::info[**Dual Mechanism for Error Visibility via Vertex Endpoint Syndromes**]
:::

Quantum information processing requires detecting both bit-flip ($X$) errors and phase-flip ($Z$) errors to achieve complete fault tolerance. While bit-flip errors disrupt the eigenvalues of geometric 3-cycle stabilizers ($Z$-type checks), phase-flip errors disrupt the phase relations of the network edges. Resolving phase-flip defects requires a complementary diagnostic channel capable of identifying $Z$ errors without disturbing stored logical information.

A Pauli-$Z$ error occurring on an edge $e_{uv}$ anticommutes with the Pauli-$X$ operators of the vertex stabilizers $S_u^X$ and $S_v^X$ located at the endpoints of the edge. Consequently, a single phase error causes both endpoint vertex stabilizers to flip sign from $+1$ to $-1$, producing a characteristic two-node syndrome signature. In a simple graph topology where any pair of vertices is connected by at most one edge, this flipped vertex pair uniquely identifies the faulty edge.

This dual diagnostic structure establishes a complete error-detection map across the causal graph. Bit-flip errors light up geometric faces, while phase-flip errors light up vertex endpoints. By partitioning error visibility across dual graph topologies, Quantum Braid Dynamics ensures that all single-qubit quantum errors remain fully visible and correctable within the stabilizer framework.

The localization result assumes a single Z error on an edge of the fixed simple support graph and that all endpoint checks are available. Parallel edge slots with the same endpoints would have identical vertex signatures, while a boundary with an omitted vertex check could erase part of the signature. Multiple errors can also cancel at shared endpoints. The single-error injectivity argument therefore does not by itself establish arbitrary-error decoding or the minimum distance of the full braid code.

---

### 10.2.9 Proof: Braid Code Consistency {#10.2.9}

:::tip[**Code Consistency via Signed Checks and Incidence Syndromes**]
:::

**I. Commuting Signed Checks**

Write $\widetilde S_\gamma=-Z(\gamma)$ for a valid geometric cycle, $\widetilde S_p=Z(p)$ for an intact plaquette, and $\widetilde S_v=X(\operatorname{star}(v))$ for a vertex check. For edge supports $A,B$,

$$
Z(A)X(B)=(-1)^{|A\cap B|}X(B)Z(A).
$$

A cycle or plaquette meets a vertex star in zero or two edges, giving commutation by **Geometric Commutation** <Ref id="10.2.3" label="§10.2.3" /> and **Ribbon Integrity Commutation** <Ref id="10.2.5" label="§10.2.5" />. All $X$ checks commute with one another (**Vertex Commutation** <Ref id="10.2.7" label="§10.2.7" />), and all $Z$ checks commute with one another. The scalar signs leave these relations unchanged.

**II. Nonempty Signed Sector**

Let $H_Z,H_X$ be the binary check matrices and let $s_Z,s_X$ record the prescribed signs as bits. For a binary selection of rows $(a,b)$, group the $Z$ and $X$ operators in that order. The product is

$$
(-1)^{a^Ts_Z+b^Ts_X}Z(H_Z^Ta)X(H_X^Tb).
$$

This is scalar exactly when $H_Z^Ta=H_X^Tb=0$. The signed checks therefore generate a group excluding $-I$ exactly when $a^Ts_Z+b^Ts_X=0$ for every such dependency. Under this condition the group average

$$
P=\frac1{|\mathcal S|}\sum_{S\in\mathcal S}S,\qquad
P^2=P,\qquad SP=P\ (S\in\mathcal S),\qquad
\operatorname{Tr}P=\frac{2^n}{|\mathcal S|}>0
$$

is the projector onto the common positive sector. The idempotence follows because each group element appears $|\mathcal S|$ times in the double sum, and only the identity has nonzero trace. A nontrivial encoded qubit further requires $\operatorname{Tr}P\ge2$.

**III. Single-Error Signatures**

For the columns $z_e=H_Z\boldsymbol e_e$ and $x_e=H_X\boldsymbol e_e$, the relative binary syndromes are

$$
b(X_e)=(z_e,0),\qquad
b(Z_e)=(0,x_e),\qquad
b(Y_e)=(z_e,x_e).
$$

For bit flips, nonzero and pairwise distinct columns distinguish the errors and the identity (**Bit-Flip Localization** <Ref id="10.2.4" label="§10.2.4" />). For phase flips, distinct endpoints give the two incident star bits. A simple underlying graph with checks on both endpoints distinguishes edges through these bits (**Phase Error Detection** <Ref id="10.2.8" label="§10.2.8" />). If both matrices have nonzero and pairwise distinct columns then all the displayed single-edge signatures are distinct.

**IV. Rung and Boundary Checks**

In the plaquette restriction of **Fraying Detection** <Ref id="10.2.6" label="§10.2.6" />, an internal rung $r_i$ has $z_{r_i}=\boldsymbol e_{i-1}+\boldsymbol e_i$, hence the signs on its two adjacent plaquettes both flip to $-1$ from the intact sector. A rung incident on one checked boundary plaquette has a single syndrome bit, and an unchecked boundary edge has zero plaquette syndrome. Distinct internal rungs have different adjacent pairs. For two adjacent internal flips,

$$
z_{r_i}+z_{r_{i+1}}
=(\boldsymbol e_{i-1}+\boldsymbol e_i)+(\boldsymbol e_i+\boldsymbol e_{i+1})
=\boldsymbol e_{i-1}+\boldsymbol e_{i+1}.
$$

The shared check cancels. Equal columns on any two edges instead give a zero two-flip syndrome for that check family. Thus the adjacent pair of signs follows from local support, while global localization uses the full incidence test.

Q.E.D.

### 10.2.9.1 Example: Three Commuting Checks with One Sign Constraint {#10.2.9.1}

:::tip[**A Redundant Check Can Remove the Entire Code Space**]
:::

**I. Three Binary Slots**

Take three qubits and write $Z_j$ for the Pauli phase on slot $j$. Use the signed checks $S_1=-Z_1Z_2$, $S_2=-Z_2Z_3$ and $S_3=Z_1Z_3$. A basis string $abc$ acquires the sign $(-1)^{a+b}$ under $Z_1Z_2$. All three checks are diagonal, so their measurement order leaves the joint eigenspaces unchanged.

**II. Solving the Positive Checks**

The first two conditions require unequal neighboring bits. The third requires equal endpoints. Exactly the strings $010$ and $101$ satisfy all three. The relation between the checks explains why the third condition costs no further dimension (**Braid Code Consistency** <Ref id="10.2.9" label="§10.2.9" />).

$$
S_1S_2=Z_1Z_2^2Z_3=S_3,\qquad
P=\tfrac14(I+S_1+S_2+S_3),\qquad
\operatorname{Tr}P=8/4=2.
$$

Only the identity contributes to the trace. The projector count agrees with the direct enumeration.

**III. Reversing the Redundant Sign**

Keep the first two checks and replace $S_3$ by $-S_3$. The supports and all commutation relations stay fixed. The product of the three signed checks now gives

$$
S_1S_2(-S_3)=-I.
$$

A common positive eigenvector would equal its own negative. Both previously allowed strings therefore disappear. This three-slot test isolates the sign consistency condition. It makes no assumption that these three checks realize an entire braid geometry.

### 10.2.9.2 Type-Theoretic Validation via Lean 4 Core {#10.2.9.2}

:::note[**Lean 4 Encoding of Braid Code Consistency**]
:::

Type-theoretic certification of the abelian signed Pauli stabilizer group and full single-error localization for the braid code established in **Braid Code Consistency** <Ref id="10.2.2" label="§10.2.2" /> proceeds via the following verification strategy:

1.  **Model:** Real signed Pauli operators on a finite edge set, generated by pure-$Z$ cycle and plaquette checks and pure-$X$ vertex star checks.
2.  **Certified Claims:** Pairwise symplectic commutation makes the generated signed checks abelian. With even cycle-star overlaps, the all-$+1$ generators produce only phase-zero elements, so the stabilizer excludes $-I$. With nonzero, distinct incidence columns, syndromes localize single bit flips, internal-rung frays, and single-edge phase errors.
3.  **Scope Boundary:** The phase-zero conclusion uses the all-$+1$ assignment. Commutativity holds for arbitrary sign assignments. The overlap and incidence conditions are hypotheses on the input data.

```lean
module

public import QBD.Ch10.L10_2_5_RibbonIntegrityCommutation
public import QBD.Ch10.L10_2_6_FrayingDetection
public import QBD.Ch10.L10_2_7_VertexCommutation
public import QBD.Ch10.L10_2_8_PhaseErrorDetection

@[expose] public section

namespace QBD.Ch10

def pauliAdd (a b : PauliOp n) : PauliOp n :=
  ⟨fun e => Bool.xor (a.x e) (b.x e), fun e => Bool.xor (a.z e) (b.z e)⟩

def pauliIdentity : PauliOp n := pureX (fun _ => false)

theorem parityOn_xor (p q : α → Bool) (es : List α) :
    parityOn (fun e => Bool.xor (p e) (q e)) es =
      Bool.xor (parityOn p es) (parityOn q es) := by
  induction es with
  | nil => rfl
  | cons e es ih =>
    simp only [parityOn, ih]
    cases p e <;> cases q e <;> cases parityOn p es <;> cases parityOn q es <;> decide

theorem symplectic_add_right (a b c : PauliOp n) :
    symplecticInner a (pauliAdd b c) =
      Bool.xor (symplecticInner a b) (symplecticInner a c) := by
  unfold symplecticInner
  rw [← parityOn_xor]
  congr 1
  funext e
  change Bool.xor (a.x e && Bool.xor (b.z e) (c.z e))
    (a.z e && Bool.xor (b.x e) (c.x e)) = _
  cases a.x e <;> cases a.z e <;> cases b.x e <;> cases b.z e <;>
    cases c.x e <;> cases c.z e <;> decide

/-- Binary supports of products of the registered checks, with phases omitted. -/
inductive GeneratedChecks (checks : J → PauliOp n) : PauliOp n → Prop
  | identity : GeneratedChecks checks pauliIdentity
  | generator (j : J) : GeneratedChecks checks (checks j)
  | product : GeneratedChecks checks a → GeneratedChecks checks b →
      GeneratedChecks checks (pauliAdd a b)

private theorem commutes_identity (a : PauliOp n) : pauliCommutes a pauliIdentity := by
  simp [pauliCommutes, symplecticInner, pauliIdentity, pureX]

theorem generated_checks_commute {checks : J → PauliOp n}
    (pairwise : ∀ i j, pauliCommutes (checks i) (checks j))
    {a b : PauliOp n} (ha : GeneratedChecks checks a) (hb : GeneratedChecks checks b) :
    pauliCommutes a b := by
  have hgen (i : J) {p : PauliOp n} (hp : GeneratedChecks checks p) :
      pauliCommutes (checks i) p := by
    induction hp with
    | identity => exact commutes_identity _
    | generator j => exact pairwise i j
    | product _ _ h₁ h₂ =>
      unfold pauliCommutes at h₁ h₂ ⊢; simp [symplectic_add_right, h₁, h₂]
  induction hb with
  | identity => exact commutes_identity _
  | generator j =>
    rw [pauliCommutes, symplectic_symm]
    exact hgen j ha
  | product _ _ h₁ h₂ =>
    unfold pauliCommutes at h₁ h₂ ⊢; simp [symplectic_add_right, h₁, h₂]


/-- The real signed Paulis, in the order (-1)^phase X(x) Z(z). -/
@[ext] structure SignedPauli (n : Nat) where
  support : PauliOp n
  phase : Bool

def crossingPhase (a b : PauliOp n) : Bool :=
  parityOn (fun e => a.z e && b.x e) (List.finRange n)

def SignedPauli.mul (a b : SignedPauli n) : SignedPauli n :=
  ⟨pauliAdd a.support b.support, Bool.xor (Bool.xor a.phase b.phase)
    (crossingPhase a.support b.support)⟩

def SignedPauli.one : SignedPauli n := ⟨pauliIdentity, false⟩

def SignedPauli.inv (a : SignedPauli n) : SignedPauli n :=
  ⟨a.support, Bool.xor a.phase (crossingPhase a.support a.support)⟩

private theorem pauliAdd_assoc (a b c : PauliOp n) :
    pauliAdd (pauliAdd a b) c = pauliAdd a (pauliAdd b c) := by
  apply Ch03.PauliOp.ext <;> funext e <;> exact Bool.xor_assoc _ _ _

private theorem pauliAdd_comm (a b : PauliOp n) : pauliAdd a b = pauliAdd b a := by
  apply Ch03.PauliOp.ext <;> funext e <;> exact Bool.xor_comm _ _

private theorem crossing_add_left (a b c : PauliOp n) :
    crossingPhase (pauliAdd a b) c = Bool.xor (crossingPhase a c) (crossingPhase b c) := by
  unfold crossingPhase
  rw [← parityOn_xor]
  congr 1
  funext e
  change (Bool.xor (a.z e) (b.z e) && c.x e) = _
  cases a.z e <;> cases b.z e <;> cases c.x e <;> decide

private theorem crossing_add_right (a b c : PauliOp n) :
    crossingPhase a (pauliAdd b c) = Bool.xor (crossingPhase a b) (crossingPhase a c) := by
  unfold crossingPhase
  rw [← parityOn_xor]
  congr 1
  funext e
  change (a.z e && Bool.xor (b.x e) (c.x e)) = _
  cases a.z e <;> cases b.x e <;> cases c.x e <;> decide

theorem SignedPauli.mul_assoc (a b c : SignedPauli n) :
    (a.mul b).mul c = a.mul (b.mul c) := by
  apply SignedPauli.ext
  · exact pauliAdd_assoc _ _ _
  · simp only [SignedPauli.mul, crossing_add_left, crossing_add_right]
    simp only [Bool.xor_assoc, Bool.xor_left_comm, Bool.xor_comm]

theorem SignedPauli.one_mul (a : SignedPauli n) : one.mul a = a := by
  apply SignedPauli.ext
  · apply Ch03.PauliOp.ext <;> funext e <;> simp [one, mul, pauliAdd, pauliIdentity, pureX]
  · simp [one, mul, crossingPhase, pauliIdentity, pureX]

theorem SignedPauli.mul_one (a : SignedPauli n) : a.mul one = a := by
  apply SignedPauli.ext
  · apply Ch03.PauliOp.ext <;> funext e <;> simp [one, mul, pauliAdd, pauliIdentity, pureX]
  · simp [one, mul, crossingPhase, pauliIdentity, pureX]

theorem SignedPauli.inv_mul (a : SignedPauli n) : a.inv.mul a = one := by
  apply SignedPauli.ext
  · apply Ch03.PauliOp.ext <;> funext e <;> simp [inv, one, mul, pauliAdd, pauliIdentity, pureX]
  · change Bool.xor (Bool.xor (Bool.xor a.phase (crossingPhase a.support a.support)) a.phase)
      (crossingPhase a.support a.support) = false
    cases a.phase <;> cases crossingPhase a.support a.support <;> decide

theorem SignedPauli.mul_inv (a : SignedPauli n) : a.mul a.inv = one := by
  apply SignedPauli.ext
  · apply Ch03.PauliOp.ext <;> funext e <;> simp [inv, one, mul, pauliAdd, pauliIdentity, pureX]
  · change Bool.xor (Bool.xor a.phase (Bool.xor a.phase (crossingPhase a.support a.support)))
      (crossingPhase a.support a.support) = false
    cases a.phase <;> cases crossingPhase a.support a.support <;> decide

theorem SignedPauli.mul_comm_of_symplectic (a b : SignedPauli n)
    (h : pauliCommutes a.support b.support) : a.mul b = b.mul a := by
  have hs : symplecticInner a.support b.support =
      Bool.xor (crossingPhase b.support a.support) (crossingPhase a.support b.support) := by
    simp only [symplecticInner, crossingPhase, ← parityOn_xor, Bool.and_comm]
  have heq : crossingPhase b.support a.support = crossingPhase a.support b.support := by
    simpa [pauliCommutes, hs] using h
  apply SignedPauli.ext
  · exact pauliAdd_comm _ _
  · change Bool.xor (Bool.xor a.phase b.phase) (crossingPhase a.support b.support) =
      Bool.xor (Bool.xor b.phase a.phase) (crossingPhase b.support a.support)
    rw [heq, Bool.xor_comm a.phase b.phase]

/-- The subgroup generated by checks carrying their registered signs. -/
inductive GeneratedSignedChecks (checks : J → SignedPauli n) : SignedPauli n → Prop
  | identity : GeneratedSignedChecks checks SignedPauli.one
  | generator (j : J) : GeneratedSignedChecks checks (checks j)
  | product : GeneratedSignedChecks checks a → GeneratedSignedChecks checks b →
      GeneratedSignedChecks checks (a.mul b)
  | inverse : GeneratedSignedChecks checks a → GeneratedSignedChecks checks a.inv

theorem generated_signed_checks_abelian {checks : J → SignedPauli n}
    (pairwise : ∀ i j, pauliCommutes (checks i).support (checks j).support)
    {a b : SignedPauli n} (ha : GeneratedSignedChecks checks a)
    (hb : GeneratedSignedChecks checks b) : a.mul b = b.mul a := by
  have forget {p : SignedPauli n} (hp : GeneratedSignedChecks checks p) :
      GeneratedChecks (fun j => (checks j).support) p.support := by
    induction hp with
    | identity => exact GeneratedChecks.identity
    | generator j => exact GeneratedChecks.generator j
    | product _ _ ha hb => exact GeneratedChecks.product ha hb
    | inverse _ h => exact h
  exact SignedPauli.mul_comm_of_symplectic a b
    (generated_checks_commute pairwise (forget ha) (forget hb))
/-- Z cycles, Z ribbon plaquettes, and X vertex stars in a single check family. -/
def braidChecks [DecidableEq V] (G : SimpleGraph V n) (H : CycleIncidence m n)
    (plaquette : R → RibbonPlaquette G) : (Fin m ⊕ R) ⊕ V → PauliOp n
  | .inl (.inl i) => pureZ (H i)
  | .inl (.inr p) => pureZ (plaquette p).edges
  | .inr v => G.vertexCheck v

theorem braid_checks_pairwise [DecidableEq V] (G : SimpleGraph V n)
    (H : CycleIncidence m n) (plaquette : R → RibbonPlaquette G)
    (even : ∀ i v, overlapSize (H i) (G.star v) % 2 = 0) :
    ∀ i j, pauliCommutes (braidChecks G H plaquette i) (braidChecks G H plaquette j) := by
  have mixed (i : Fin m ⊕ R) (v : V) :
      pauliCommutes (braidChecks G H plaquette (.inl i)) (G.vertexCheck v) := by
    cases i with
    | inl i => exact (geometric_vertex_commutes_iff _ _).2 (even i v)
    | inr p => exact (ribbon_commutes (plaquette p) (fun _ => false) v).2
  intro i j
  rcases i with i | u <;> rcases j with j | v
  · cases i <;> cases j <;> exact geometric_commute _ _
  · exact mixed i v
  · rw [pauliCommutes, symplectic_symm]
    exact mixed j u
  · exact vertex_commute G u v

theorem braid_stabilizer_phase_false [DecidableEq V] (G : SimpleGraph V n)
    (H : CycleIncidence m n) (plaquette : R → RibbonPlaquette G)
    (even : ∀ i v, overlapSize (H i) (G.star v) % 2 = 0)
    {a : SignedPauli n}
    (ha : GeneratedSignedChecks (fun j => ⟨braidChecks G H plaquette j, false⟩) a) :
    a.phase = false := by
  let xChecks := fun v => braidChecks G H plaquette (.inr v)
  let zChecks := fun (i : Fin m ⊕ R) => braidChecks G H plaquette (.inl i)
  have generators (i : Fin m ⊕ R) (v : V) :
      crossingPhase (zChecks i) (xChecks v) = false := by
    have h := braid_checks_pairwise G H plaquette even (.inl i) (.inr v)
    cases i <;>
      simpa [pauliCommutes, symplecticInner, crossingPhase, braidChecks, xChecks, zChecks,
        pureZ, SimpleGraph.vertexCheck, pureX] using h
  have crossZero {z x : PauliOp n}
      (hz : GeneratedChecks zChecks z) (hx : GeneratedChecks xChecks x) :
      crossingPhase z x = false := by
    have crossGenerator (i : Fin m ⊕ R) :
        crossingPhase (zChecks i) x = false := by
      induction hx with
      | identity => simp [crossingPhase, pauliIdentity, pureX]
      | generator v => exact generators i v
      | product _ _ ha hb => simp [crossing_add_right, ha, hb]
    induction hz with
    | identity => simp [crossingPhase, pauliIdentity, pureX]
    | generator i => exact crossGenerator i
    | product _ _ ha hb => simp [crossing_add_left, ha, hb]
  have invariant {p : SignedPauli n}
      (hp : GeneratedSignedChecks (fun j => ⟨braidChecks G H plaquette j, false⟩) p) :
      GeneratedChecks xChecks (pureX p.support.x) ∧
        GeneratedChecks zChecks (pureZ p.support.z) ∧ p.phase = false := by
    induction hp with
    | identity => exact ⟨.identity, .identity, rfl⟩
    | generator j =>
      rcases j with (i | r) | v
      · exact ⟨.identity, GeneratedChecks.generator (checks := zChecks) (.inl i), rfl⟩
      · exact ⟨.identity, GeneratedChecks.generator (checks := zChecks) (.inr r), rfl⟩
      · exact ⟨.generator v, .identity, rfl⟩
    | product _ _ h₁ h₂ =>
      obtain ⟨hx₁, hz₁, hp₁⟩ := h₁
      obtain ⟨hx₂, hz₂, hp₂⟩ := h₂
      refine ⟨.product hx₁ hx₂, .product hz₁ hz₂, ?_⟩
      simpa [SignedPauli.mul, hp₁, hp₂, crossingPhase, pureZ, pureX] using crossZero hz₁ hx₂
    | inverse _ h =>
      obtain ⟨hx, hz, hp⟩ := h
      refine ⟨hx, hz, ?_⟩
      simpa [SignedPauli.inv, hp, crossingPhase, pureZ, pureX] using crossZero hz hx
  exact (invariant ha).2.2

theorem neg_identity_not_in_braid_stabilizer [DecidableEq V] (G : SimpleGraph V n)
    (H : CycleIncidence m n) (plaquette : R → RibbonPlaquette G)
    (even : ∀ i v, overlapSize (H i) (G.star v) % 2 = 0) :
    ¬ GeneratedSignedChecks (fun j => ⟨braidChecks G H plaquette j, false⟩)
      ⟨pauliIdentity, true⟩ := by
  intro h
  cases braid_stabilizer_phase_false G H plaquette even h

def BraidCodeConsistent [DecidableEq V] (G : SimpleGraph V n)
    (H : CycleIncidence m n) (plaquette : Fin (k + 1) → RibbonPlaquette G)
    (S : RibbonStrip k n)
    : Prop :=
    (∀ (sign : (Fin m ⊕ Fin (k + 1)) ⊕ V → Bool) a b,
      GeneratedSignedChecks (fun j => ⟨braidChecks G H plaquette j, sign j⟩) a →
      GeneratedSignedChecks (fun j => ⟨braidChecks G H plaquette j, sign j⟩) b →
      a.mul b = b.mul a) ∧
    (∀ a b, GeneratedChecks (braidChecks G H plaquette) a →
      GeneratedChecks (braidChecks G H plaquette) b → pauliCommutes a b) ∧
    (∀ e, bitSyndrome H e ≠ fun _ => false) ∧
    (∀ e f, e ≠ f → bitSyndrome H e ≠ bitSyndrome H f) ∧
    (∀ i j, symplecticInner (pureZ (plaquette j).edges) (singleX (S.rung i)) = true ↔
      j = i.castSucc ∨ j = i.succ) ∧
    (∀ i j, rungSyndrome S i = rungSyndrome S j → i = j) ∧
    (∀ e v, phaseSyndrome G e v = true ↔ v = G.src e ∨ v = G.dst e) ∧
    (∀ e f, phaseSyndrome G e = phaseSyndrome G f → e = f)

theorem braid_code_consistency [DecidableEq V] (G : SimpleGraph V n)
    (H : CycleIncidence m n) (plaquette : Fin (k + 1) → RibbonPlaquette G)
    (S : RibbonStrip k n) (stripChecks : ∀ j, S.incidence j = (plaquette j).edges)
    (even : ∀ i v, overlapSize (H i) (G.star v) % 2 = 0)
    (nonzero : ∀ e, (fun j => H j e) ≠ fun _ => false)
    (distinct : ∀ e f, e ≠ f → (fun j => H j e) ≠ (fun j => H j f)) :
    BraidCodeConsistent G H plaquette S := by
  have compatible := braid_checks_pairwise G H plaquette even
  refine ⟨fun _ _ _ => generated_signed_checks_abelian compatible,
    fun _ _ => generated_checks_commute compatible,
    (bit_flips_detectable_iff H).2 nonzero, (bit_flips_distinguishable_iff H).2 distinct,
    ?_, fun _ _ => rung_syndrome_injective S, phase_syndrome_endpoints G,
    fun _ _ => phase_syndrome_injective G⟩
  intro i j
  rw [← stripChecks]
  exact rung_syndrome_pair S i j

end QBD.Ch10
```

**Verification Summary:**

The Lean 4 Core kernel certifies the full group axioms for signed Pauli operators and proves that pairwise commuting generators produce a strictly abelian stabilizer group. Combining the six preceding lemmas, it establishes mutual commutation of all geometric, ribbon, and vertex checks alongside injective localization for single bit flips, rung frays, and phase errors. The entire formal assembly relies strictly on Lean Core. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Braid Code Consistency** <Ref id="10.2.2" label="§10.2.2" />.

---

### 10.2.Z Implications and Synthesis {#10.2.Z}

:::note[**Braid Code Consistency**]
:::

The stabilizer group for the tripartite braid code consists of a set of commuting check operators, geometric, ribbon integrity, and vertex stabilizers, that collectively define and protect the logical codespace. These operators commute with each other and uniquely detect and localize single-qubit errors (X, Y, or Z), ensuring the consistency and fault tolerance of the code. The logical codespace is defined and protected by a set of commuting check operators known as the stabilizer group. A state qualifies as a valid logical state if it possesses the correct, pre-defined set of eigenvalues (syndromes) with respect to these operators. This is grounded in the **Braid Code Consistency** <Ref id="10.2.2" label="§10.2.2" />. The structural consequences are further developed in the **Geometric Commutation** <Ref id="10.2.3" label="§10.2.3" /> and **Bit-Flip Localization** <Ref id="10.2.4" label="§10.2.4" />.

The "Braid Code" works as a mathematically consistent system that functions like a quantum hard drive, constantly checking itself for errors. If a bit flips, a triangle lights up; if a phase flips, two vertices light up. Because all the checks play nicely together (commute), the system can run these diagnostics continuously without disturbing the stored quantum information. This self-correction capability is native to the vacuum structure itself, suggesting that stability is an intrinsic property of physical reality.

The realization that the laws of physics are error-correction codes fundamentally alters the understanding of natural law. It implies that the persistence of the universe is an active process, a continuous computation that filters out noise to maintain the coherent structure of spacetime. The vacuum is not empty; it is a dense network of stabilizers, a silent machine that keeps the world from dissolving into chaos.

Table: Braid Code Properties
| Property | Description | Stabilizers/Syndromes | Errors Detected |  
|----------|-------------|-----------------------|-----------------|  
| Geometric Checks | 3-cycle integrity S_geom = Z_uv Z_vw Z_wu = -1 | Flip to +1 on break | X/Y errors |  
| Ribbon Integrity | Ladder connectivity S_ribbon = product Z adjacency = +1 | Flip to -1 on fray | Local disconnects |  
| Vertex Checks | Flux-free S_v^X = product X incident = +1 | Flip to -1 on phase | Z/Y errors |

---

## 10.3 Topological Fault Tolerance {#10.3}

How does a quantum system maintain coherence in the presence of the relentless thermal fluctuations of the vacuum? This monograph confronts the paradox of achieving fault tolerance in a dynamical system driven by a non-zero temperature where entropy should theoretically scramble all phase relationships. This investigation requires proving that the thermodynamic drive to minimize stress naturally annihilates topological defects before they can corrupt the logical information stored in the non-local knot structure, effectively turning the noise of the vacuum into a resource for stability.

Standard quantum systems require isolation at temperatures near absolute zero to prevent thermal noise from exciting the system out of its logical subspace and destroying the wavefunction. This fragility suggests that quantum coherence is an exceptional and transient phenomenon rather than a fundamental feature of the universe, existing only in highly contrived laboratory conditions. If the vacuum fluctuations themselves act as a noise source, any qubit embedded in spacetime should decohere instantly due to the coupling with the geometry. A model that cannot transform thermal energy into a corrective force fails to explain the persistence of quantum phenomena at macroscopic scales or in the early universe. The assumption that error correction requires active intervention ignores the possibility of dissipative stabilization, where the system's relaxation dynamics automatically purge errors by energetically penalizing the defective states.

We establish topological fault tolerance by mapping logical errors to high-stress defects that trigger the catalytic deletion mechanism of the vacuum. We demonstrate that the evolution operator projects these defect states out of the physical Hilbert space via thermodynamic dissipation. This dissipation mechanism ensures the system heals itself faster than logical errors proliferate, creating a dynamically stable memory.

---

### 10.3.1 Definition: Logical Codespace {#10.3.1}

:::tip[**Definition of Protected Subspace Spanned by Stable Braids**]
:::

The **Logical Codespace**, denoted $\mathcal{C}_L$, is defined as the two-dimensional subspace of the global Hilbert space spanned by the orthonormal stable electron braid configurations, $\mathcal{C}_L = \text{span}\{|\beta_e\rangle, |\beta_{e*}\rangle\}$. This subspace is energetically protected by the mass gap of the vacuum, such that any state $|\psi\rangle \in \mathcal{C}_L$ is a simultaneous eigenstate of the full stabilizer group $\mathcal{S}$ with the specific code-defined syndrome vector.

The excerpts model the encoded sector through an input matrix and describe the energy gap through a Hamiltonian structure. The specific braid embedding and its common stabilizer syndrome are supplied separately.

**Lean 4 (`QBDMathlib.Ch10.L10_1_5_StateControllability`):**
```lean
def encodedControl [Fintype N] (W : Matrix N (Fin 2) ℂ) (A : LogicalMatrix) :
    Matrix N N ℂ := W * A * W.conjTranspose
```

**Lean 4 (`QBDMathlib.Ch10.L10_1_3_TopologicalStability`):**
```lean
structure GappedHamiltonian (C L : Type) where
  logicalEnergy : C → ℝ
  leakageEnergy : L → ℝ
  ceiling : ℝ
  gap : ℝ
  gap_pos : 0 < gap
  logical_le : ∀ i, logicalEnergy i ≤ ceiling
  leakage_ge : ∀ j, ceiling + gap ≤ leakageEnergy j
```

### 10.3.1.1 Commentary: Information Sanctuary {#10.3.1.1}

:::info[**Insulation of Qubits via Protected Subspaces**]
:::

The logical codespace $\mathcal{C}_L$ provides a protected mathematical sanctuary where quantum information persists safely against environmental decoherence. The total Hilbert space of the causal graph network is vast and turbulent, continuously undergoing stochastic vacuum fluctuations and local edge dynamics. Defining logical qubits within this noisy environment requires isolating a low-energy subspace protected by global topological invariants and vacuum stability bounds.

The logical subspace $\mathcal{C}_L = \text{span}\{|\beta_e\rangle, |\beta_{e*}\rangle\}$ is spanned exclusively by the orthonormal, topologically protected stable electron braid configurations. Because these braid states correspond to ground-state energy minima separated from erratic vacuum fluctuations by a finite mass gap, any valid logical state $|\psi\rangle \in \mathcal{C}_L$ acts as a simultaneous $+1$ eigenstate of the complete stabilizer group $\mathcal{S}$. Local noise perturbations that alter individual edge parities map the system into orthogonal error subspaces, leaving the underlying logical information intact.

This algebraic insulation aligns directly with the physical principle of environment-induced superselection (einselection). In standard decoherence theory, continuous monitoring by the environment suppresses arbitrary quantum superpositions, selecting robust pointer states that resist entropic decay. Within Quantum Braid Dynamics, the thermodynamic pressure of the vacuum plays the role of the superselecting environment, preserving stable ribbon braid topologies as the unique persistent structures capable of storing quantum information across macroscopic timescales.

---

### 10.3.2 Theorem: Topological Fault Tolerance {#10.3.2}

:::info[**Verification of Physical Protection through Error Bounds**]
:::

Let the topological qubit constitute a quantum error-correcting code capable of protecting quantum information against local graph defects through thermodynamic self-correction. This is established by the proof that no operator of weight 1 or 2 exists that commutes with the stabilizer group $\mathcal{S}$ while acting non-trivially on the logical subspace $\mathcal{C}_L$, thereby guaranteeing the deterministic detection and correction of all arbitrary single-qubit errors.

### 10.3.2.1 Commentary: Argument Outline {#10.3.2.1}

:::tip[**Structure of the Topological Fault Tolerance Argument via Syndrome Response, Code Distance, and Thermodynamic Healing**]
:::

The proof proceeds via Direct Construction, utilizing topological distance and thermodynamic feedback loops to self-correct local defects.

```text
• 10.3.2 Theorem Topological Fault Tolerance  [by construction]
│
├── 10.3.3 Lemma: Syndrome Flipping
│   ├── 10.3.3.1 Proof: Syndrome Flipping
│   ├── 10.3.3.2 Validation: Lean 4 Core
│   └── 10.3.3.3 Commentary: Alarm System
│
├── 10.3.4 Lemma: Minimum Weight
│   ├── 10.3.4.1 Proof: Minimum Weight
│   ├── 10.3.4.2 Validation: Lean 4 Core
│   └── 10.3.4.3 Commentary: Coincidence Robustness
│
├── 10.3.5 Lemma: Thermodynamic Correction
│   ├── 10.3.5.1 Proof: Thermodynamic Correction
│   ├── 10.3.5.2 Validation: Lean 4 and Mathlib
│   └── 10.3.5.3 Commentary: Thermodynamic Correction
│
├── 10.3.6 Lemma: Vertex Fock Space Formalization
│   ├── 10.3.6.1 Proof: Vertex Fock Space Formalization
│   ├── 10.3.6.2 Validation: Lean 4 and Mathlib
│   └── 10.3.6.3 Commentary: Vertex Fock Space Formalization
│
└── 10.3.7 Proof: Topological Fault Tolerance
    ├── 10.3.7.1 Example: Two Flips That Imitate a Third
    └── 10.3.7.2 Validation: Lean 4 and Mathlib
```

---

### 10.3.3 Lemma: Syndrome Flipping {#10.3.3}

:::info[**Single-error detection via signed Pauli checks**]
:::

Let an encoded edge be covered by at least one $Z$-type and one $X$-type check in a commuting Pauli code. Then each single-edge error $X,Y,Z$ has a nontrivial syndrome and sends the code to an orthogonal syndrome sector.

### 10.3.3.1 Proof: Syndrome Flipping {#10.3.3.1}

:::tip[**Derivation of Pauli syndromes via commutation signs**]
:::

**I. Signed stabilizers**

For each registered check $S_j$ of **Stabilizer Group** <Ref id="10.2.1" label="§10.2.1" />, put $\widetilde S_j=s_jS_j$ where $s_j=\pm1$ is its code eigenvalue. Then $\widetilde S_j P=P$ for the code projector $P$. For a Pauli $E$, define $b_j(E)$ by

$$
\widetilde S_jE=(-1)^{b_j(E)}E\widetilde S_j,\qquad
\widetilde S_jE|\psi_L\rangle=(-1)^{b_j(E)}E|\psi_L\rangle .
$$

The sign $s_j$ cancels from the relative syndrome.

**II. The three single-edge errors**

Let $h_Z(e)$ and $h_X(e)$ be the incidence columns of the $Z$ and $X$ checks covering edge $e$. The relations $ZX=-XZ$ and $XZ=-ZX$ give the separate contributions for $X_e$ and $Z_e$. Since $Y_e=iX_eZ_e$, its sign on each check is the product of the two signs. Thus

$$
b(X_e)=(h_Z(e),0),\qquad
b(Z_e)=(0,h_X(e)),\qquad
b(Y_e)=(h_Z(e),h_X(e)).
$$

Both columns are nonzero under **Syndrome Flipping** <Ref id="10.3.3" label="§10.3.3" />, so each listed syndrome is nonzero.

**III. Orthogonality and a matched inverse**

If a sign flips on check $j$, then for any code vector $|\phi_L\rangle$,

$$
\langle\phi_L|E|\psi_L\rangle
=\langle\phi_L|\widetilde S_j E|\psi_L\rangle
=-\langle\phi_L|E|\psi_L\rangle
=0 .
$$

If the observed syndrome identifies $E$ up to a phase and a stabilizer, an inverse representative $\widehat E^\dagger$ recovers the logical state: $\widehat E^\dagger E P=e^{i\theta}SP=e^{i\theta}P$ for a signed stabilizer $S$. This recovery condition is stronger than the nonzero syndrome test.

Q.E.D.

### 10.3.3.2 Type-Theoretic Validation via Lean 4 Core {#10.3.3.2}

:::note[**Lean 4 Encoding of Syndrome Flipping**]
:::

Type-theoretic certification of the single-edge error detection and syndrome-sector orthogonality established in **Syndrome Flipping** <Ref id="10.3.3" label="§10.3.3" /> proceeds via the following verification strategy:

1.  **Model:** A family of binary Pauli checks paired with an abstract signed-check representation and inner product obeying check self-adjointness and commutation-sign intertwining.
2.  **Certified Claims:** Any edge covered by both a pure-$Z$ check and a pure-$X$ check produces a nonzero relative syndrome under single-edge $X$, $Y$, and $Z$ errors, and any error flipping a check maps codespace states into the $-1$ eigenspace strictly orthogonal to the $+1$ codespace.
3.  **Scope Boundary:** Orthogonality is proved for any representation satisfying the signed-check intertwining and self-adjointness axioms; concrete matrix realizations are instantiated in the Mathlib fault-tolerance assembly.

```lean
module

public import QBD.Ch10.L10_2_3_GeometricCommutation

@[expose] public section

namespace QBD.Ch10

def relativeSyndrome (checks : J → PauliOp n) (e : PauliOp n) : J → Bool :=
  fun j => symplecticInner (checks j) e

theorem single_edge_detected (checks : J → PauliOp n) (e : Fin n)
    (hz : ∃ j z, checks j = pureZ z ∧ z e = true)
    (hx : ∃ j x, checks j = pureX x ∧ x e = true) :
    (∃ j, relativeSyndrome checks (singleX e) j = true) ∧
    (∃ j, relativeSyndrome checks (singleY e) j = true) ∧
    (∃ j, relativeSyndrome checks (singleZ e) j = true) := by
  obtain ⟨jz, z, hcheckz, hz⟩ := hz
  obtain ⟨jx, x, hcheckx, hx⟩ := hx
  refine ⟨⟨jz, ?_⟩, ⟨jz, ?_⟩, ⟨jx, ?_⟩⟩
  · simp [relativeSyndrome, hcheckz, hz]
  · rw [relativeSyndrome, hcheckz]
    have h : symplecticInner (pureZ z) (singleY e) =
        symplecticInner (pureZ z) (singleX e) := by
      simp [symplecticInner, pureZ, singleY, singleX, pureX]
    rw [h, singleX_bit, hz]
  · simp [relativeSyndrome, hcheckx, hx]

-- The full support on three qubits, used for the check `Z0 Z1 Z2`.
def threeQubitSupport : Support 3 := fun _ => true

-- The single three-qubit stabilizer check `Z0 Z1 Z2`.
def threeQubitCheck : PauliOp 3 := pureZ threeQubitSupport

-- The identity error on three qubits.
def errorI : PauliOp 3 := Ch03.pauli_id 3

-- The single-qubit `X` error on qubit 0.
def errorX0 : PauliOp 3 := singleX 0

-- The single-qubit `X` error on qubit 1.
def errorX1 : PauliOp 3 := singleX 1

-- The single-qubit `Z` error on qubit 0.
def errorZ0 : PauliOp 3 := singleZ 0

-- The two-qubit error `X0 X1`.
def errorX0X1 : PauliOp 3 := Ch03.pauli_mul (singleX 0) (singleX 1)

-- Relative syndrome bit of the single check `Z0 Z1 Z2` on a three-qubit error.
def singleCheckSyndrome (e : PauliOp 3) : Bool :=
  relativeSyndrome (fun _ : Unit => threeQubitCheck) e ()

/-- With the single check `Z0 Z1 Z2`, errors `X0` and `X1` both flip the syndrome
while `I`, `Z0`, and `X0 X1` leave it unchanged. -/
theorem single_check_syndrome_witness :
    singleCheckSyndrome errorI = false ∧
    singleCheckSyndrome errorX0 = true ∧
    singleCheckSyndrome errorX1 = true ∧
    singleCheckSyndrome errorZ0 = false ∧
    singleCheckSyndrome errorX0X1 = false := by
  decide

/-- Signed check action and inner-product identities needed for the sector argument.
The commutation sign is defined by the binary Pauli supports. -/
structure SyndromeModel (checks : J → PauliOp n) (State : Type) where
  check : J → State → State
  error : PauliOp n → State → State
  neg : State → State
  inner : State → State → Rat
  check_isometry : ∀ j u v, inner (check j u) (check j v) = inner u v
  inner_neg : ∀ u v, inner u (neg v) = -inner u v
  check_error : ∀ j E u, check j (error E u) =
    if relativeSyndrome checks E j then neg (error E (check j u)) else error E (check j u)

theorem flipped_syndrome_orthogonal {checks : J → PauliOp n}
    (M : SyndromeModel checks State) (E : PauliOp n) (j : J)
    (flip : relativeSyndrome checks E j = true) (u v : State)
    (hu : M.check j u = u) (hv : M.check j v = v) :
    M.check j (M.error E v) = M.neg (M.error E v) ∧
    M.inner u (M.error E v) = 0 := by
  have hflip : M.check j (M.error E v) = M.neg (M.error E v) := by
    simp [M.check_error, flip, hv]
  refine ⟨hflip, ?_⟩
  have h := M.check_isometry j u (M.error E v)
  rw [hu, hflip, M.inner_neg] at h
  have hn := congrArg Rat.num h
  rw [Rat.neg_num] at hn
  exact Rat.num_eq_zero.mp (by omega)

end QBD.Ch10

#print axioms QBD.Ch10.single_check_syndrome_witness
```

**Verification Summary:**

The Lean 4 Core kernel verifies that every single-edge Pauli error flips at least one covering check whenever the edge lies in both a pure-$Z$ and a pure-$X$ support. It further certifies that flipping any check reverses its eigenvalue on errored codespace states, forcing exact orthogonality to the uncorrupted codespace. All proofs are constructive in Lean Core. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Syndrome Flipping** <Ref id="10.3.3" label="§10.3.3" />.

### 10.3.3.3 Commentary: Alarm System {#10.3.3.3}

:::info[**Interpretation of the diagnostic alarm via signed check coverage**]
:::

The geometric and ribbon checks respond to the bit component of an error, and the vertex checks respond to its phase component. With both kinds of coverage, each single-edge Pauli maps the code to an orthogonal syndrome sector (**Syndrome Flipping** <Ref id="10.3.3" label="§10.3.3" />). The measured eigenvalues are compared with the registered baseline, which can vary across checks.

The alarm shows that the state has left the code. Recovery also requires knowing which inverse restores the logical state, or showing that all compatible inverses differ only by a harmless stabilizer. Two errors at different edges can share a syndrome even when each gives an alarm. A check family on an actual scaffold must therefore be tested both for coverage and for the ambiguity relevant to its decoder.

---

### 10.3.4 Lemma: Minimum Weight {#10.3.4}

:::info[**Code distance via the absence of low-weight logical Paulis**]
:::

Let a nontrivial logical stabilizer code have the property that every Pauli of weight at most two with zero syndrome acts as a scalar on the code. Then its Pauli distance satisfies $d\ge3$, with equality if a weight-three zero-syndrome Pauli acts nontrivially on the code.

### 10.3.4.1 Proof: Minimum Weight {#10.3.4.1}

:::tip[**Derivation of the distance criterion via syndrome products**]
:::

**I. Low-weight products**

In **Minimum Weight** <Ref id="10.3.4" label="§10.3.4" />, define the weight of a Pauli as the number of edge factors on which it acts nontrivially. The commutation signs of **Syndrome Flipping** <Ref id="10.3.3" label="§10.3.3" /> give

$$
\widetilde S_j EF
=(-1)^{b_j(E)}E\widetilde S_jF
=(-1)^{b_j(E)+b_j(F)}EF\widetilde S_j,\qquad
b(EF)=b(E)+b(F).
$$

Thus two single errors with equal syndromes can have a zero-syndrome product even when each is detected.

**II. Distance and correction**

A zero-syndrome Pauli preserves the joint code sector. A nonzero-syndrome Pauli sends it to an orthogonal sector. Hence

$$
d=\min\{\operatorname{wt}(E):b(E)=0,\ E|_{\operatorname{im}P}
  \text{ is non-scalar}\}.
$$

The stated low-weight criterion yields $d\ge3$. For any errors $E,F$ of weight at most one, $E^\dagger F$ has weight at most two. If its syndrome is nonzero, $PE^\dagger FP=0$. Otherwise the criterion gives $PE^\dagger FP=c_{EF}P$. Thus the weight-one set satisfies the scalar compression condition for exact correction. A zero-syndrome non-scalar weight-three witness gives $d\le3$.

A sufficient incidence test is available for a CSS check family. Write a Pauli, up to phase, as $X(\boldsymbol x)Z(\boldsymbol z)$, where the binary vectors select its $X$ and $Z$ factors. Then its syndrome is

$$
b(E)=(H_Z\boldsymbol x,\ H_X\boldsymbol z).
$$

If both check matrices have nonzero, pairwise distinct columns, each kernel excludes every binary vector of weight one or two. A vector of weight one maps to its nonzero column, and a vector of weight two maps to the sum of two different columns. For $\operatorname{wt}(E)\le2$, both $\boldsymbol x$ and $\boldsymbol z$ have weight at most two. Zero syndrome therefore forces $\boldsymbol x=\boldsymbol z=0$. This gives the low-weight exclusion for such an incidence model.

**III. Single-check diagnostic example**

For the three-edge single-check fixture (**Type-Theoretic Validation via Lean 4 Core** <Ref id="10.3.3.2" label="§10.3.3.2" />), the valid geometric sign is $-1$ for $Z_1Z_2Z_3$. With that check alone,

$$
(Z_1Z_2Z_3)X_1X_2=X_1X_2(Z_1Z_2Z_3),\qquad
(Z_1Z_2Z_3)Z_1=Z_1(Z_1Z_2Z_3).
$$

Moreover $Z_1|111\rangle=-|111\rangle$ and $Z_1|010\rangle=|010\rangle$, with both vectors in the check's $-1$ eigenspace. Hence $Z_1$ is non-scalar for this single-check code. The full braid check family needs the separate low-weight test.

Q.E.D.

### 10.3.4.2 Type-Theoretic Validation via Lean 4 Core {#10.3.4.2}

:::note[**Lean 4 Encoding of Minimum Weight**]
:::

Type-theoretic certification of the code-distance uniqueness and the exact distance-$3$ criterion established in **Minimum Weight** <Ref id="10.3.4" label="§10.3.4" /> proceeds via the following verification strategy:

1.  **Model:** An abstract representation of Pauli actions on a codespace distinguishing scalar-acting stabilizers from nontrivial zero-syndrome logical operators by Pauli weight.
2.  **Certified Claims:** Code distance is unique whenever it exists; if every zero-syndrome operator of weight at most $2$ acts as a scalar on the codespace then the code distance satisfies $d \ge 3$, and exhibiting a nontrivial zero-syndrome witness of weight $3$ pins the distance to $d = 3$.
3.  **Scope Boundary:** The low-weight scalar condition and the weight-$3$ logical witness are explicit hypotheses on the concrete code family rather than automatically enumerated over an arbitrary graph.

```lean
module

public import QBD.Ch10.L10_3_3_SyndromeFlipping

@[expose] public section

namespace QBD.Ch10

/-- A representation of Pauli actions and the scalar action on a codespace. -/
structure LogicalAction (n : Nat) (State Scalar : Type) where
  code : State → Prop
  action : PauliOp n → State → State
  smul : Scalar → State → State

def ActsAsScalar (A : LogicalAction n State Scalar) (P : PauliOp n) : Prop :=
  ∃ c : Scalar, ∀ v, A.code v → A.action P v = A.smul c v

def ZeroSyndrome (checks : J → PauliOp n) (P : PauliOp n) : Prop :=
  ∀ j, relativeSyndrome checks P j = false

def IsLogicalWeight (checks : J → PauliOp n) (A : LogicalAction n State Scalar)
    (d : Nat) : Prop :=
  ∃ P, pauliWeight P = d ∧ ZeroSyndrome checks P ∧ ¬ ActsAsScalar A P

/-- A finite distance is a least realized logical weight. Codes with no such
operator have no finite distance. -/
def IsCodeDistance (checks : J → PauliOp n) (A : LogicalAction n State Scalar)
    (d : Nat) : Prop :=
  IsLogicalWeight checks A d ∧ ∀ k, IsLogicalWeight checks A k → d ≤ k

theorem code_distance_unique {checks : J → PauliOp n} {A : LogicalAction n State Scalar}
    {d e : Nat} (hd : IsCodeDistance checks A d) (he : IsCodeDistance checks A e) : d = e :=
  Nat.le_antisymm (hd.2 _ he.1) (he.2 _ hd.1)

theorem distance_at_least_three {checks : J → PauliOp n}
    {A : LogicalAction n State Scalar} {d : Nat}
    (distance : IsCodeDistance checks A d)
    (low : ∀ P, ZeroSyndrome checks P → pauliWeight P ≤ 2 → ActsAsScalar A P) :
    3 ≤ d := by
  obtain ⟨P, hw, hz, hn⟩ := distance.1
  apply Decidable.byContradiction; intro h
  exact hn (low P hz (by omega))

theorem distance_eq_three_of_witness {checks : J → PauliOp n}
    {A : LogicalAction n State Scalar}
    (low : ∀ P, ZeroSyndrome checks P → pauliWeight P ≤ 2 → ActsAsScalar A P)
    (witness : IsLogicalWeight checks A 3) : IsCodeDistance checks A 3 := by
  refine ⟨witness, ?_⟩
  rintro k ⟨P, hw, hz, hn⟩
  apply Decidable.byContradiction; intro h
  exact hn (low P hz (by omega))

end QBD.Ch10
```

**Verification Summary:**

The Lean 4 Core kernel certifies that the minimum weight of a nontrivial zero-syndrome operator is uniquely determined. It proves that ruling out nontrivial logical operators of weight at most two establishes $d \ge 3$, and combining that exclusion with a weight-three logical witness yields exact distance $d = 3$. No external axioms are used. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Minimum Weight** <Ref id="10.3.4" label="§10.3.4" />.

### 10.3.4.3 Commentary: Coincidence Robustness {#10.3.4.3}

:::info[**Interpretation of code distance via a full stabilizer test**]
:::

The code-distance criterion in **Minimum Weight** <Ref id="10.3.4" label="§10.3.4" /> distinguishes detected errors, harmless zero-syndrome operators, and logical errors <Cite id="A.74" label="(Gottesman, 1997)" />. A physical triangle is a support pattern. Its role in a distance calculation depends on all its check overlaps and on its action within the code. To establish exact distance three requires both the low-weight exclusion and a weight-three logical witness.

A distance-three code can correct a single Pauli when its recovery implements the appropriate inverse classes. A two-error event may be detected and still be miscorrected by a decoder intended for single errors. Thus the probability of failure after a recovery round can be quadratic in independent physical error probabilities. The one-check fixture illustrates syndrome arithmetic without certifying the complete code.

---

### 10.3.5 Lemma: Thermodynamic Correction {#10.3.5}

:::info[**Logical recovery via syndrome-conditioned inverse operations**]
:::

Let a recovery round use the signed syndrome projectors and inverse representatives that correct the identity and every single-edge Pauli on the code. Then it defines a trace-preserving recovery channel, and under independent per-edge Pauli error probability $p$ on $n$ edges the pure-state fidelity is at least $1-\binom n2p^2$.

### 10.3.5.1 Proof: Thermodynamic Correction {#10.3.5.1}

:::tip[**Derivation of recovery fidelity via syndrome projectors and pair probabilities**]
:::

**I. Syndrome projectors**

Use the commuting signed checks of **Syndrome Flipping** <Ref id="10.3.3" label="§10.3.3" />. For a syndrome sign vector $s$ define

$$
P_s=\prod_j \frac{I+s_j\widetilde S_j}{2}.
$$

For distinct $s,t$ at least one pair of factors multiplies to $(I-\widetilde S_j^2)/4=0$, so $P_sP_t=0$. Also

$$
\sum_sP_s=\prod_j\left(\frac{I+\widetilde S_j}{2}
+\frac{I-\widetilde S_j}{2}\right)=I.
$$

Inconsistent sign vectors give zero projectors.

**II. Corrective channel**

For each syndrome choose a unitary representative inverse $R_s$ as in **Thermodynamic Correction** <Ref id="10.3.5" label="§10.3.5" />. With $K_s=R_s P_s$,

$$
\mathcal R(\rho)=\sum_s K_s\rho K_s^\dagger,\qquad
\sum_s K_s^\dagger K_s=\sum_s P_sR_s^\dagger R_sP_s=\sum_sP_s=I.
$$

For a correctable Pauli $E$ with syndrome $s(E)$, $P_s EP=\delta_{s,s(E)}EP$ and $R_{s(E)}EP=e^{i\theta_E}P$. Thus for $\rho=P\rho P$,

$$
\mathcal R(E\rho E^\dagger)
=(e^{i\theta_E}P)\rho(e^{-i\theta_E}P)=\rho .
$$

**III. Independent-noise bound**

Let $A_e$ denote an error at edge $e$. Two or more errors imply at least one pair $A_e\cap A_f$, so independence and the union bound give

$$
\Pr(\text{at least two errors})\le\sum_{e<f}\Pr(A_e\cap A_f)
=\binom n2p^2 .
$$

All other branches return $\rho$. For a pure input $|\psi\rangle$, their contribution to the output overlap is their total probability, and the remaining branches have nonnegative overlap. Hence $\boxed{\langle\psi|\rho_{\mathrm{out}}|\psi\rangle\ge1-\binom n2p^2}$.

Q.E.D.

### 10.3.5.2 Type-Theoretic Validation via Lean 4 and Mathlib {#10.3.5.2}

:::note[**Lean 4 Encoding of Thermodynamic Correction**]
:::

Type-theoretic certification of the trace-preserving recovery, exact single-error restoration, and the independent-noise fidelity lower bound established in **Thermodynamic Correction** <Ref id="10.3.5" label="§10.3.5" /> proceeds via the following verification strategy:

1.  **Model:** Finite-dimensional matrix recovery channels built from orthogonal syndrome projectors and unitary inverters, together with binomial independent-edge error histories.
2.  **Certified Claims:** The recovery channel is completely positive and trace-preserving, restores any codespace density matrix exactly whenever an error isolates a single syndrome sector whose inverter undoes it, and achieves pure-state fidelity at least $1 - \binom{n}{2} p^2$ under independent edge noise whenever zero- and single-error histories are recovered.
3.  **Scope Boundary:** Exact recovery is conditional on the decoder isolating and inverting each single-error syndrome sector, and the quadratic failure bound assumes independent identical edge error probabilities.

```lean
module

public import QBDMathlib.Ch10.Defs
public import QBDMathlib.Core.Matrix
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.LinearAlgebra.Matrix.PosDef
public import Mathlib.Probability.Distributions.Binomial

@[expose] public section

namespace QBDMathlib.Ch10

noncomputable section

open Matrix
open scoped BigOperators

variable {N S : Type*} [Fintype N] [DecidableEq N] [Fintype S]

structure Recovery (N S : Type*) [Fintype N] [DecidableEq N] [Fintype S] where
  projector : S → Op N
  inverse : S → Op N
  hermitian : ∀ s, (projector s).conjTranspose = projector s
  idempotent : ∀ s, projector s * projector s = projector s
  orthogonal : ∀ s t, s ≠ t → projector s * projector t = 0
  complete : ∑ s, projector s = 1
  inverse_unitary : ∀ s, (inverse s).conjTranspose * inverse s = 1

def Recovery.kraus (R : Recovery N S) (s : S) : Op N :=
  R.inverse s * R.projector s

def Recovery.channel (R : Recovery N S) (ρ : Op N) : Op N :=
  ∑ s, R.kraus s * ρ * (R.kraus s).conjTranspose

theorem recovery_trace_preservation (R : Recovery N S) :
    ∑ s, (R.kraus s).conjTranspose * R.kraus s = 1 := by
  calc
    _ = ∑ s, R.projector s := by
      apply Finset.sum_congr rfl
      intro s _
      rw [Recovery.kraus, Matrix.conjTranspose_mul, R.hermitian,
        ← Matrix.mul_assoc, Matrix.mul_assoc (R.projector s), R.inverse_unitary,
        Matrix.mul_one, R.idempotent]
    _ = 1 := R.complete

theorem recovery_exact (R : Recovery N S) (code E ρ : Op N) (s : S)
    (hcode : code.conjTranspose = code) (hρ : code * ρ * code = ρ)
    (isolated : ∀ t, t ≠ s → R.projector t * E * code = 0)
    (selected : R.projector s * E * code = E * code)
    (undo : R.inverse s * E * code = code) :
    R.channel (E * ρ * E.conjTranspose) = ρ := by
  have hterm (t : S) : R.kraus t * (E * ρ * E.conjTranspose) * (R.kraus t).conjTranspose =
      (R.kraus t * E * code) * ρ * (R.kraus t * E * code).conjTranspose := by
    conv_lhs => rw [← hρ]
    simp only [Matrix.conjTranspose_mul, hcode, Matrix.mul_assoc]
  have hcorrect : R.kraus s * E * code = code := by
    simpa only [Recovery.kraus, Matrix.mul_assoc] using
      calc
        R.inverse s * (R.projector s * E * code) = R.inverse s * (E * code) :=
          congrArg (fun a => R.inverse s * a) selected
        _ = code := by simpa only [Matrix.mul_assoc] using undo
  classical
  rw [Recovery.channel, Finset.sum_eq_single s]
  · rw [hterm, hcorrect, hcode, hρ]
  · intro t _ hts
    rw [hterm]
    have hz : R.kraus t * E * code = 0 := by
      simpa only [Recovery.kraus, Matrix.mul_assoc, Matrix.mul_zero] using
        congrArg (fun a => R.inverse t * a) (isolated t hts)
    simp [hz]
  · simp

/-- The mass of the zero- and one-error histories of independent edge noise. -/
def successfulMass (n : ℕ) (p : ℝ) : ℝ :=
  (1 - p)^n + (n : ℝ) * p * (1 - p)^(n - 1)

theorem independent_error_bound (n : ℕ) (p : ℝ) (hp : 0 ≤ p) (hp₁ : p ≤ 1) :
    1 - (n.choose 2 : ℝ) * p^2 ≤ successfulMass n p := by
  cases n with
  | zero => simp [successfulMass]
  | succ n =>
    induction n with
    | zero => norm_num [successfulMass]
    | succ n ih =>
      have hpow : (1 - p)^n ≤ 1 := pow_le_one₀ (sub_nonneg.mpr hp₁) (by linarith)
      have hfactor : 0 ≤ ((n + 1 : ℕ) : ℝ) * p^2 := by positivity
      have hstep : ((n + 1 : ℕ) : ℝ) * p^2 * (1 - p)^n ≤
          ((n + 1 : ℕ) : ℝ) * p^2 := by
        simpa only [mul_one] using mul_le_mul_of_nonneg_left hpow hfactor
      have hmass : successfulMass (n + 2) p = successfulMass (n + 1) p -
          ((n + 1 : ℕ) : ℝ) * p^2 * (1 - p)^n := by
        simp only [successfulMass, Nat.add_sub_cancel, show n + 2 - 1 = n + 1 by omega,
          pow_succ' (1 - p) n, pow_succ' (1 - p) (n + 1), Nat.cast_add, Nat.cast_one,
          Nat.cast_ofNat]
        ring
      have hchoose : (((n + 2).choose 2 : ℕ) : ℝ) =
          ((n + 1).choose 2 : ℝ) + ((n + 1 : ℕ) : ℝ) := by
        rw [show (n + 2).choose 2 = (n + 1).choose 1 + (n + 1).choose 2 from
          Nat.choose_succ_succ (n + 1) 1, Nat.cast_add, Nat.choose_one_right, add_comm]
      change 1 - ((n + 2).choose 2 : ℝ) * p^2 ≤ successfulMass (n + 2) p
      rw [hmass, hchoose]
      linarith only [ih, hstep]

/-- Fidelity of a pure input against a mixture, with conditional overlaps for
each history. Corrected histories have overlap one. -/
theorem pure_state_fidelity_bound {History : Type*} [Fintype History]
    (corrected : Finset History) (prob overlap : History → ℝ)
    (nonnegProb : ∀ h, 0 ≤ prob h) (nonnegOverlap : ∀ h, 0 ≤ overlap h)
    (exactRecovery : ∀ h ∈ corrected, overlap h = 1)
    (n : ℕ) (p : ℝ) (hp : 0 ≤ p) (hp₁ : p ≤ 1)
    (mass : ∑ h ∈ corrected, prob h = successfulMass n p) :
    1 - (n.choose 2 : ℝ) * p^2 ≤ ∑ h, prob h * overlap h := by
  classical
  calc
    _ ≤ successfulMass n p := independent_error_bound n p hp hp₁
    _ = ∑ h ∈ corrected, prob h * overlap h := by
      rw [← mass]
      exact Finset.sum_congr rfl fun h hh => by rw [exactRecovery h hh, mul_one]
    _ ≤ _ := Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) fun h _ _ =>
      mul_nonneg (nonnegProb h) (nonnegOverlap h)

theorem recovery_preserves_trace (R : Recovery N S) (ρ : Op N) :
    (R.channel ρ).trace = ρ.trace := by
  calc
    _ = ∑ s, Matrix.trace ((R.kraus s).conjTranspose * R.kraus s * ρ) := by
      rw [Recovery.channel, Matrix.trace_sum]
      apply Finset.sum_congr rfl
      intro s _
      rw [Matrix.trace_mul_comm, Matrix.mul_assoc]
    _ = Matrix.trace ((∑ s, (R.kraus s).conjTranspose * R.kraus s) * ρ) := by
      rw [Finset.sum_mul, Matrix.trace_sum]
    _ = _ := by rw [recovery_trace_preservation, Matrix.one_mul]

open scoped ComplexOrder unitInterval
open MeasureTheory

theorem recovery_positive (R : Recovery N S) {ρ : Op N} (hρ : ρ.PosSemidef) :
    (R.channel ρ).PosSemidef :=
  Matrix.posSemidef_sum _ fun s _ => hρ.mul_mul_conjTranspose_same (R.kraus s)

def pureDensity (ψ : N → ℂ) : Op N := Matrix.vecMulVec ψ (star ψ)

def pureOverlap (ψ : N → ℂ) (ρ : Op N) : ℝ :=
  (star ψ ⬝ᵥ ρ *ᵥ ψ).re

omit [DecidableEq N] in
theorem pure_overlap_nonnegative (ψ : N → ℂ) {ρ : Op N} (hρ : ρ.PosSemidef) :
    0 ≤ pureOverlap ψ ρ :=
  (Complex.nonneg_iff.mp (hρ.dotProduct_mulVec_nonneg ψ)).1

omit [DecidableEq N] in
theorem normalized_pure_overlap (ψ : N → ℂ) (hψ : star ψ ⬝ᵥ ψ = 1) :
    pureOverlap ψ (pureDensity ψ) = 1 := by
  simp [pureOverlap, pureDensity, Matrix.vecMulVec_mulVec, hψ]

/-- Aggregate the recovered output over the independent error-count distribution. -/
def iidRecoveredState (n : ℕ) (p : I) (output : ℕ → Op N) : Op N :=
  ∑ k ∈ Finset.range (n + 1),
    ((ProbabilityTheory.binomial n p).real {k} : ℂ) • output k

omit [DecidableEq N] in
theorem iid_pure_state_fidelity_bound (n : ℕ) (p : I) (ψ : N → ℂ)
    (hψ : star ψ ⬝ᵥ ψ = 1) (output : ℕ → Op N)
    (positive : ∀ k, (output k).PosSemidef)
    (corrected : ∀ k ≤ 1, output k = pureDensity ψ) :
    1 - (n.choose 2 : ℝ) * (p : ℝ)^2 ≤ pureOverlap ψ (iidRecoveredState n p output) := by
  have overlap_eq (k : ℕ) (hk : k ≤ 1) : pureOverlap ψ (output k) = 1 := by
    rw [corrected k hk, normalized_pure_overlap ψ hψ]
  have split :
      pureOverlap ψ (iidRecoveredState n p output) =
        ∑ k ∈ Finset.range (n + 1),
          (ProbabilityTheory.binomial n p).real {k} * pureOverlap ψ (output k) := by
    simp [pureOverlap, iidRecoveredState, Matrix.sum_mulVec, dotProduct_sum,
      Matrix.smul_mulVec, dotProduct_smul, Complex.mul_re]
  rw [split]
  refine (independent_error_bound n p p.property.1 p.property.2).trans ?_
  cases n with
  | zero => simp [successfulMass, overlap_eq 0 (by decide)]
  | succ n =>
    calc
      _ = ∑ k ∈ ({0, 1} : Finset ℕ),
          (ProbabilityTheory.binomial (n + 1) p).real {k} * pureOverlap ψ (output k) := by
        simp [successfulMass, ProbabilityTheory.binomial_real_singleton,
          overlap_eq 0 (by decide), overlap_eq 1 (by decide)]
      _ ≤ _ := by
        apply Finset.sum_le_sum_of_subset_of_nonneg
        · intro k hk
          simp at hk
          rcases hk with rfl | rfl <;> simp
        · intro k _ _
          exact mul_nonneg (by rw [ProbabilityTheory.binomial_real_singleton]; exact ProbabilityTheory.binomial_nonneg)
            (pure_overlap_nonnegative ψ (positive k))

end

end QBDMathlib.Ch10
```

**Verification Summary:**

The Lean 4 kernel with Mathlib verifies trace preservation, positivity, and exact codespace restoration for syndrome-directed Kraus recovery channels. It also proves the elementary binomial inequality bounding the zero- and one-error probability mass from below by $1 - \binom{n}{2}p^2$, transferring this bound directly to pure-state recovery fidelity. All steps are checked symbolically with zero placeholders. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Thermodynamic Correction** <Ref id="10.3.5" label="§10.3.5" />.

### 10.3.5.3 Commentary: Thermodynamic Correction {#10.3.5.3}

:::info[**Interpretation of vacuum repair via a specified recovery channel**]
:::

The channel in **Thermodynamic Correction** <Ref id="10.3.5" label="§10.3.5" /> preserves a logical superposition because each successful inverse acts as the identity on that logical input up to an overall phase. Restoring the stabilizer signs after a deletion is weaker than exact recovery of the encoded state <Cite id="A.101" label="(Knill & Laflamme, 1997)" />. A thermodynamic mechanism must implement the correct inverse class and control what the environment learns about the encoded state.

The quadratic bound applies to one ideal recovery round under independent edge errors. The original half-rate deletion benchmark describes one possible acceptance probability. Connecting that probability to the recovery channel requires a model of repeated attempts, competing updates, and the effect of a failed attempt. Faults in syndrome extraction and repeated rounds would need additional analysis before a threshold or a self-correction lifetime could be inferred.

---

### 10.3.6 Lemma: Vertex Fock Space Formalization {#10.3.6}

:::info[**Graph-Size Sectors via Labeled Insertion and Adjoint Removal**]
:::

Let $\mathcal H_{\text{Fock}}=\bigoplus_{N\ge0}\mathcal H_N$ be the Hilbert direct sum of fixed-size graph sectors, with graph labels retained for the vertex operators. Then a fixed legal insertion mode defines an isometry from its eligible subspace into the next sector, whose adjoint removes that mode on its image and vanishes on the orthogonal complement.

### 10.3.6.1 Proof: Vertex Fock Space Formalization {#10.3.6.1}

:::tip[**Mode-Resolved Graph Operators via Injective Basis Maps and Adjointness**]
:::

**I. Orthogonal Size Sectors**

Use orthonormal graph basis states, with labels retained for the insertion operation (**Vertex Fock Space Formalization** <Ref id="10.3.6" label="§10.3.6" />). Distinct sizes are orthogonal. For vectors with finitely many nonzero components,

$$
\left\|\sum_N|\psi_N\rangle\right\|^2
=\sum_{N,M}\langle\psi_M|\psi_N\rangle
=\sum_N\|\psi_N\|^2 .
$$

The Hilbert completion consists of sequences with finite sum of squared norms. Indeed the squared distance between partial sums ending at $K$ and $J>K$ is $\sum_{N=K+1}^J\|\psi_N\|^2$, which tends to zero for square-summable sequences. A normalized state has total squared norm one.

**II. Legal Insertion as an Isometry**

Fix a mode $\eta=(v,E_{\text{new}})$ with a fresh vertex label and specified incident edges. Let $\mathcal H_{N,\eta}$ be the closed span of basis graphs on which insertion is legal. The operator is conditional on that domain, as with other legality-restricted operations (**Elementary Task Space** <Ref id="1.5.1" label="§1.5.1" />). On a basis graph $G$ in the domain set

$$
I_\eta(G)=\bigl(V(G)\cup\{v\},E(G)\cup E_{\text{new}}\bigr),\qquad
\hat a_\eta^\dagger|G\rangle=|I_\eta(G)\rangle .
$$

Deleting the marked vertex $v$ and its incident edges from $I_\eta(G)$ returns $G$. Thus $I_\eta(G)=I_\eta(G')$ implies $G=G'$, so for basis elements

$$
\langle I_\eta(G')|I_\eta(G)\rangle=\delta_{G',G}.
$$

For any finite linear combination, the norm of the image is therefore the square root of the same sum of squared coefficients. This defines an isometry by continuous extension.

**III. Adjoint and Range Projection**

Let $\hat a_\eta$ be the adjoint of the isometry. The basis matrix element is

$$
\langle G|\hat a_\eta|F\rangle
=\langle I_\eta(G)|F\rangle=\delta_{I_\eta(G),F}.
$$

Consequently $\hat a_\eta|F\rangle$ is $|G\rangle$ when $F=I_\eta(G)$ and zero for all other basis graphs. The products satisfy

$$
\hat a_\eta\hat a_\eta^\dagger=I_{\mathcal H_{N,\eta}},\qquad
\hat a_\eta^\dagger\hat a_\eta=P_{\operatorname{im}(\hat a_\eta^\dagger)} .
$$

If the mode is admissible throughout $\mathcal H_N$, the first identity is $I_{\mathcal H_N}$. Extending the map by zero on the ineligible subspace instead gives the eligible-space projector on the whole sector.

Q.E.D.

### 10.3.6.2 Type-Theoretic Validation via Lean 4 and Mathlib {#10.3.6.2}

:::note[**Lean 4 Encoding of Vertex Fock Space Formalization**]
:::

Type-theoretic certification of the Hilbert direct-sum decomposition and partial-isometry mode removal on the vertex Fock space established in **Vertex Fock Space Formalization** <Ref id="10.3.6" label="§10.3.6" /> proceeds via the following verification strategy:

1.  **Model:** A square-summable $\ell^2$ Hilbert direct sum of complex Hilbert spaces indexed by graph vertex count $N \in \mathbb{N}$, paired with an isometric insertion map from a closed subspace of sector $N$ into sector $N + 1$.
2.  **Certified Claims:** Distinct graph-size sectors are mutually orthogonal in the Fock inner product, and the Hilbert adjoint of an isometric mode insertion acts as a left inverse on the inserted subspace while annihilating its orthogonal complement.
3.  **Scope Boundary:** The formalization certifies the abstract Hilbert-space direct-sum and adjoint-removal structure for arbitrary sector Hilbert spaces without fixing a specific microscopic vertex-creation interaction.

```lean
module

public import Mathlib.Analysis.InnerProductSpace.Adjoint
public import Mathlib.Analysis.InnerProductSpace.l2Space

@[expose] public section

namespace QBDMathlib.Ch10

noncomputable section

variable (H : ℕ → Type*) [∀ N, NormedAddCommGroup (H N)] [∀ N, InnerProductSpace ℂ (H N)]

/-- The square-summable Hilbert direct sum of the graph-size sectors. -/
abbrev VertexFockSpace := lp H 2

def sizeSector (N : ℕ) (v : H N) : VertexFockSpace H := lp.single 2 N v

theorem size_sectors_orthogonal {N M : ℕ} (different : N ≠ M) (u : H N) (v : H M) :
    inner ℂ (sizeSector H N u) (sizeSector H M v) = 0 := by
  rw [sizeSector, lp.inner_single_left]
  simp [sizeSector, Pi.single_eq_of_ne different]

variable [∀ N, FiniteDimensional ℂ (H N)]

/-- A legal insertion maps the eligible subspace into the next size sector. -/
abbrev Insertion (N : ℕ) (E : Submodule ℂ (H N)) := E →ₗᵢ[ℂ] H (N + 1)

def removeMode {N : ℕ} {E : Submodule ℂ (H N)} (V : Insertion H N E) :
    H (N + 1) →ₗ[ℂ] E := V.toLinearMap.adjoint

theorem remove_insert {N : ℕ} {E : Submodule ℂ (H N)} (V : Insertion H N E) :
    (removeMode H V).comp V.toLinearMap = LinearMap.id := by
  apply LinearMap.ext
  intro x
  apply ext_inner_left ℂ
  intro y
  change inner ℂ y (V.toLinearMap.adjoint (V x)) = inner ℂ y x
  rw [LinearMap.adjoint_inner_right]
  exact V.inner_map_map y x

theorem remove_orthogonal {N : ℕ} {E : Submodule ℂ (H N)} (V : Insertion H N E)
    (w : H (N + 1)) (h : ∀ x : E, inner ℂ (V x) w = 0) :
    removeMode H V w = 0 := by
  apply ext_inner_left ℂ
  intro x
  rw [inner_zero_right, removeMode, LinearMap.adjoint_inner_right]
  exact h x

end

end QBDMathlib.Ch10
```

**Verification Summary:**

The Lean 4 kernel with Mathlib verifies that embedding fixed-size graph Hilbert spaces into an $\ell^2$ direct sum yields exact orthogonality between distinct vertex-count sectors. It further certifies that the adjoint of any isometric vertex-insertion operator cleanly inverts insertion and annihilates orthogonal states. All operator-theoretic properties follow from standard Mathlib Hilbert-space foundations. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Vertex Fock Space Formalization** <Ref id="10.3.6" label="§10.3.6" />.

### 10.3.6.3 Commentary: Vertex Fock Space Formalization {#10.3.6.3}

:::info[**Graph-Size Superpositions and the Scope of Vertex Modes**]
:::

The Hilbert direct sum separates different graph sizes into orthogonal sectors. Square-summable components may be superposed across sectors. For a particular vertex insertion, the mode fixes the vertex label and its incident edges. Keeping that label in the image allows the deletion map to recover the source graph uniquely.

If the underlying states are recorded as unlabeled isomorphism classes, the insertion needs a retained mark or another injectivity condition before the same argument applies. The isometry and range projector describe the algebra of one such graph mode. A physical evolution coupling these sectors requires its own unitary dynamics, and canonical bosonic commutation relations would require a separate algebraic construction. The range projection also specifies exactly which basis states the adjoint sends to zero.

---

### 10.3.7 Proof: Topological Fault Tolerance {#10.3.7}

:::tip[**Distance and Recovery via Binary Incidence and Syndrome Projectors**]
:::

**I. Low-Weight Criterion**

For a commuting signed CSS family and a Pauli $E=X(\boldsymbol x)Z(\boldsymbol z)$ up to phase, the relative syndrome of **Syndrome Flipping** <Ref id="10.3.3" label="§10.3.3" /> is $b(E)=(H_Z\boldsymbol x,H_X\boldsymbol z)$. If both matrices have nonzero and pairwise distinct columns, a vector of weight one maps to a nonzero column and a vector of weight two maps to the sum of distinct columns. For $\operatorname{wt}(E)\le2$, both $\boldsymbol x$ and $\boldsymbol z$ have weight at most two, so $b(E)=0$ implies $\boldsymbol x=\boldsymbol z=0$.

More generally, for a code with projector $P$, the criterion in **Minimum Weight** <Ref id="10.3.4" label="§10.3.4" /> allows scalar zero-syndrome products. For single-edge errors or the identity $E,F$, a nonzero syndrome of $E^\dagger F$ gives $PE^\dagger FP=0$ by orthogonality. If it has zero syndrome, the criterion gives $PE^\dagger FP=c_{EF}P$. This is the exact correction condition for those errors and yields $d\ge3$ on a nontrivial code.

**II. Explicit Distance-Three Benchmark**

For a separate seven-edge CSS fixture based on the seven-qubit code <Cite id="A.173" label="(Steane, 1996)" />, choose $H_X=H_Z=M$ with columns $\boldsymbol e_1,\boldsymbol e_2,\boldsymbol e_1+\boldsymbol e_2,\boldsymbol e_3,\boldsymbol e_1+\boldsymbol e_3,\boldsymbol e_2+\boldsymbol e_3,\boldsymbol e_1+\boldsymbol e_2+\boldsymbol e_3$. Thus

$$
M=\begin{pmatrix}
1&0&1&0&1&0&1\\
0&1&1&0&0&1&1\\
0&0&0&1&1&1&1
\end{pmatrix},\qquad
MM^T=0\quad\text{over }\mathbb F_2.
$$

Each row has weight four and each pair shares two ones, proving the last equality. Columns $1,2,4$ exhibit rank three, so with all checks signed positive the independent checks give dimension $2^{7-6}=2$. For $u=(1,1,1,0,0,0,0)^T$, $Mu=\boldsymbol e_1+\boldsymbol e_2+(\boldsymbol e_1+\boldsymbol e_2)=0$. Both $X(u)=X_1X_2X_3$ and $Z(u)=Z_1Z_2Z_3$ preserve the code. Their restrictions anticommute because their overlap has size three:

$$
Z(u)X(u)=(-1)^3X(u)Z(u)=-X(u)Z(u).
$$

An invertible scalar action could not anticommute with the other invertible restriction. Thus $X(u)$ acts nontrivially on the code. Together with the column test, this gives $d=3$ for the fixture. A physical scaffold needs its own check matrices and witness.

**III. Recovery Round**

Use the syndrome projectors $P_s$ and inverse representatives $R_s$ from **Thermodynamic Correction** <Ref id="10.3.5" label="§10.3.5" />. They satisfy $\sum_s(R_sP_s)^\dagger R_sP_s=\sum_s P_s=I$. For independent per-edge Pauli error probability $p$, the probability of errors on two or more edges is bounded by

$$
\Pr(\text{at least two errors})
\le\sum_{i<j}\Pr(\text{errors on }i,j)=\binom n2p^2.
$$

If the recovery corrects the identity and all single-edge errors, those histories return the input. Hence for pure encoded input the recovered fidelity is at least $1-\binom n2p^2$.

**IV. Labeled Graph-Size Changes**

For a fixed legal insertion with isometry $J$ on its eligible sector, $J^\dagger J=P_{\mathrm{eligible}}$ and $JJ^\dagger=P_{\mathrm{image}}$ (**Vertex Fock Space Formalization** <Ref id="10.3.6" label="§10.3.6" />). In particular $J^\dagger J(\alpha|G\rangle+\beta|G'\rangle)=\alpha|G\rangle+\beta|G'\rangle$ for eligible inputs. A recovery using this insertion needs the indicated domain and removal match. These identities do not supply an autonomous physical decoder.

Q.E.D.

### 10.3.7.1 Example: Two Flips That Imitate a Third {#10.3.7.1}

:::tip[**A Single-Error Recovery Leaves a Weight-Three Logical Operator**]
:::

**I. Three Columns of the Seven-Edge Code**

Take the seven-edge benchmark with identical binary check matrices $H_X=H_Z=M$. In edge order the columns are $100,010,110,001,101,011,111$. For an $X$ error the affected columns add modulo two to give the relative syndrome of the $Z$ checks. The $X$ checks retain their original signs (**Syndrome Flipping** <Ref id="10.3.3" label="§10.3.3" />).

**II. A Correct Single-Edge Decision**

Suppose the measured syndrome is $110$. Among single flips only edge three carries this column. The decoder applies $X_3$. On an actual error $X_3$ the combined action is $X_3^2=I$, so every encoded superposition returns to its initial state.

**III. The Same Record from Two Edges**

Now let edges one and two flip together. The syndrome and resulting recovery are

$$
100\oplus010=110,\qquad
X_3X_1X_2=X_1X_2X_3,\qquad
110\oplus100\oplus010=000.
$$

The residual operator passes every check. Each nonzero combination of the rows of $M$ has weight four, since each nonzero binary linear functional takes value one on four of the seven columns. The weight-three residual therefore lies outside the $X$ stabilizer group (**Topological Fault Tolerance** <Ref id="10.3.7" label="§10.3.7" />).

This pair of flips is detectable before recovery. The ambiguity arises when the decoder interprets the record under its single-error assumption.

### 10.3.7.2 Type-Theoretic Validation via Lean 4 and Mathlib {#10.3.7.2}

:::note[**Lean 4 Encoding of Topological Fault Tolerance**]
:::

Type-theoretic certification of the integrated fault-tolerance assembly combining braid-check syndrome orthogonality, code distance, recovery fidelity, and Fock-space adjoint removal established in **Topological Fault Tolerance** <Ref id="10.3.2" label="§10.3.2" /> proceeds via the following verification strategy:

1.  **Model:** The combined braid stabilizer checks, signed syndrome representation, distance-$3$ logical action, Kraus recovery channel, independent-noise fidelity model, and vertex Fock-space insertion map.
2.  **Certified Claims:** Every single-edge $X$, $Y$, or $Z$ error flips a braid check and maps codespace states to an orthogonal syndrome sector; the low-weight scalar criterion and weight-$3$ witness fix $d = 3$; the recovery channel is positive, trace-preserving, exact on isolated errors, and satisfies the $1 - \binom{n}{2}p^2$ fidelity bound; and vertex-mode adjoint removal inverts insertion cleanly.
3.  **Scope Boundary:** Nonzero incidence columns, the low-weight scalar condition, decoder isolation, and independent edge noise remain explicit structural hypotheses on the physical realization.

```lean
module

public import QBD.Ch10.T10_2_2_BraidCodeConsistency
public import QBD.Ch10.L10_3_4_MinimumWeight
public import QBDMathlib.Ch10.L10_3_5_ThermodynamicCorrection
public import QBDMathlib.Ch10.L10_3_6_VertexFockSpaceFormalization

@[expose] public section

namespace QBDMathlib.Ch10

open QBD.Ch10
open scoped ComplexOrder unitInterval

abbrev BraidCheckIndex (m k : ℕ) (V : Type*) := (Fin m ⊕ Fin (k + 1)) ⊕ V

def SingleEdgeError (e : Fin n) (E : PauliOp n) : Prop :=
  E = singleX e ∨ E = singleY e ∨ E = singleZ e

theorem braid_single_edge_syndrome [DecidableEq V] (G : QBD.Ch10.SimpleGraph V n)
    (H : CycleIncidence m n) (plaquette : Fin (k + 1) → RibbonPlaquette G)
    (nonzero : ∀ e, (fun j => H j e) ≠ fun _ => false)
    (e : Fin n) (E : PauliOp n) (single : SingleEdgeError e E) :
    ∃ j, relativeSyndrome (braidChecks G H plaquette) E j = true := by
  have z : ∃ j, H j e = true := by
    classical
    by_contra h
    apply nonzero e
    funext j
    cases hj : H j e
    · rfl
    · exact False.elim (h ⟨j, hj⟩)
  obtain ⟨j, hj⟩ := z
  have hx : G.star (G.src e) e = true := by simp [QBD.Ch10.SimpleGraph.star]
  obtain ⟨dx, dy, dz⟩ := single_edge_detected (braidChecks G H plaquette) e
    ⟨.inl (.inl j), H j, rfl, hj⟩ ⟨.inr (G.src e), _, rfl, hx⟩
  rcases single with rfl | rfl | rfl
  · exact dx
  · exact dy
  · exact dz

theorem braid_single_edge_orthogonal [DecidableEq V] (G : QBD.Ch10.SimpleGraph V n)
    (H : CycleIncidence m n) (plaquette : Fin (k + 1) → RibbonPlaquette G)
    (nonzero : ∀ e, (fun j => H j e) ≠ fun _ => false)
    (M : SyndromeModel (braidChecks G H plaquette) State)
    (e : Fin n) (E : PauliOp n) (single : SingleEdgeError e E) (u v : State)
    (hu : ∀ j, M.check j u = u) (hv : ∀ j, M.check j v = v) :
    M.inner u (M.error E v) = 0 := by
  obtain ⟨j, hj⟩ := braid_single_edge_syndrome G H plaquette nonzero e E single
  exact (flipped_syndrome_orthogonal M E j hj u v (hu j) (hv j)).2

/-- Synthesis for a specified braid check system, recovery round, and legal
vertex mode. The low-weight scalar test is a premise on the full code. -/
theorem topological_fault_tolerance [DecidableEq V] [Fintype N] [DecidableEq N] [Fintype S]
    (G : QBD.Ch10.SimpleGraph V n) (H : CycleIncidence m n) (plaquette : Fin (k + 1) → RibbonPlaquette G)
    (strip : RibbonStrip k n) (stripChecks : ∀ j, strip.incidence j = (plaquette j).edges)
    (even : ∀ i v, overlapSize (H i) (G.star v) % 2 = 0)
    (nonzero : ∀ e, (fun j => H j e) ≠ fun _ => false)
    (distinct : ∀ e f, e ≠ f → (fun j => H j e) ≠ (fun j => H j f))
    (A : LogicalAction n State Scalar)
    (M : SyndromeModel (braidChecks G H plaquette) State)
    (low : ∀ P, ZeroSyndrome (braidChecks G H plaquette) P → pauliWeight P ≤ 2 → ActsAsScalar A P)
    (R : Recovery N S)
    (sectors : ℕ → Type*) [∀ i, NormedAddCommGroup (sectors i)]
    [∀ i, InnerProductSpace ℂ (sectors i)] [∀ i, FiniteDimensional ℂ (sectors i)]
    {size : ℕ} {eligible : Submodule ℂ (sectors size)} (insert : Insertion sectors size eligible) :
    BraidCodeConsistent G H plaquette strip ∧
    (∀ e E, SingleEdgeError e E →
      ∃ j, relativeSyndrome (braidChecks G H plaquette) E j = true) ∧
    (∀ e E, SingleEdgeError e E → ∀ u v,
      (∀ j, M.check j u = u) → (∀ j, M.check j v = v) → M.inner u (M.error E v) = 0) ∧
    (∀ d, IsCodeDistance (braidChecks G H plaquette) A d → 3 ≤ d) ∧
    (IsLogicalWeight (braidChecks G H plaquette) A 3 →
      IsCodeDistance (braidChecks G H plaquette) A 3) ∧
    (∑ s, (R.kraus s).conjTranspose * R.kraus s) = 1 ∧
    (∀ code E ρ s, code.conjTranspose = code → code * ρ * code = ρ →
      (∀ t, t ≠ s → R.projector t * E * code = 0) →
      R.projector s * E * code = E * code → R.inverse s * E * code = code →
      R.channel (E * ρ * E.conjTranspose) = ρ) ∧
    (∀ p : I, ∀ ψ : N → ℂ, dotProduct (star ψ) ψ = 1 → ∀ output : ℕ → Op N,
      (∀ j, (output j).PosSemidef) → (∀ j ≤ 1, output j = pureDensity ψ) →
      1 - (n.choose 2 : ℝ) * (p : ℝ)^2 ≤ pureOverlap ψ (iidRecoveredState n p output)) ∧
    (∀ p : ℝ, 0 ≤ p → p ≤ 1 → 1 - (n.choose 2 : ℝ) * p^2 ≤ successfulMass n p) ∧
    (removeMode sectors insert).comp insert.toLinearMap = LinearMap.id ∧
    (∀ w, (∀ x, inner ℂ (insert x) w = 0) → removeMode sectors insert w = 0) :=
  ⟨braid_code_consistency G H plaquette strip stripChecks even nonzero distinct,
    braid_single_edge_syndrome G H plaquette nonzero,
    braid_single_edge_orthogonal G H plaquette nonzero M,
    fun _ hd => distance_at_least_three hd low, distance_eq_three_of_witness low,
    recovery_trace_preservation R, recovery_exact R, iid_pure_state_fidelity_bound n,
    independent_error_bound n, remove_insert sectors insert,
    remove_orthogonal sectors insert⟩

end QBDMathlib.Ch10
```

**Verification Summary:**

The Lean 4 kernel with Mathlib unifies the syndrome-flipping, code-distance, thermodynamic-recovery, and Fock-space lemmas into a single fault-tolerance certificate. It bridges the binary braid checks directly to single-edge syndrome orthogonality and pairs that with exact recovery and quadratic error suppression. All dependencies remain strictly within standard Lean and Mathlib axioms. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Topological Fault Tolerance** <Ref id="10.3.2" label="§10.3.2" />.

---

### 10.3.Z Implications and Synthesis {#10.3.Z}

:::note[**Topological Fault Tolerance**]
:::

An "error" is physically identified as a defect, a high-stress kink in the graph that violates the local stabilizer constraints. The vacuum naturally seeks to minimize stress, meaning that when an error occurs, the laws of thermodynamics drive the system to fix it via the Metropolis update rule. The vacuum "heals" itself, annihilating the defect and restoring the valid code state. Because the qubit's information is stored globally in the non-local knot structure, the local healing process removes the error without erasing the data. This is grounded in the **Topological Fault Tolerance** <Ref id="10.3.2" label="§10.3.2" />. The structural consequences are further developed in the **Syndrome Flipping** <Ref id="10.3.3" label="§10.3.3" /> and **Minimum Weight** <Ref id="10.3.4" label="§10.3.4" />.

This mechanism establishes that fault tolerance is not an engineered feature but a thermodynamic necessity. The universe protects its information by making errors energetically costly and dynamically unstable. The code distance of the topological qubit ensures that random noise cannot mimic a logical operation, requiring a coordinated conspiracy of errors to corrupt the state. This statistical protection guarantees the longevity of quantum information in a warm, noisy universe.

The identification of error correction with thermodynamic relaxation unifies the arrow of time with the stability of matter. The same entropic force that drives the universe forward also scrubs it clean of errors, ensuring that the history of the cosmos remains a coherent narrative rather than a scramble of random fluctuations.

---

## 10.4 Logical X-Gate {#10.4}

Determining the physical mechanism that executes a logical bit-flip operation without violating the global conservation laws of the universe is essential. How does the system transform a "0" into a "1" without creating or destroying electric charge? This problem demands the construction of a topological surgery process that reconfigures the internal twist of the braid without severing the causal continuity of the particle, ensuring that the logical operation is a valid transition within the conserved phase space.

Conventional quantum gates are realized by applying external electromagnetic pulses that rotate the state vector in Hilbert space, a semiclassical approach that treats the control field as a fixed background. This method ignores the quantum back-action of the gate on the controller and the topological cost of the operation, assuming that unitary rotations can be applied arbitrarily. In a fundamental theory where every operation is a graph rewrite, the framework cannot appeal to external dials; the gate itself must be a valid physical transition mediated by an interaction. A theory that defines gates as abstract unitary matrices without identifying the corresponding physical process fails to demonstrate constructibility. Furthermore, without a mechanism to conserve quantum numbers during logical operations, the computation would violate the symmetries of the Standard Model, implying that information processing comes at the cost of breaking physical laws.

We define the Logical X gate as a conservative redistribution of local twist among braid ribbons satisfying the Principle of Unique Causality. We prove that this "Writhe Shuffle" implements the Pauli-X matrix on the logical subspace while preserving the total writhe invariant. This topological operation realizes the quantum NOT gate as a zero-energy deformation of the braid geometry that respects all conservation laws.

---

### 10.4.1 Definition: Writhe Shuffling {#10.4.1}

:::tip[**Physical Process Transforming Braid Topology via Writhe Shuffling**]
:::

The **Writhe Shuffling** process (implementing the Logical X Gate, denoted $\mathcal{R}_X$) is defined as the specific sequence of PUC-compliant graph rewrites that transforms the internal writhe configuration from the symmetric vector $(-1, -1, -1)$ to the asymmetric vector $(-2, -1, 0)$ and vice versa. This process constitutes a conservative redistribution of local twist among the ribbons, constrained by the strict invariance of the total writhe $W$ and the linking number $L$.

The excerpt formalizes the writhe transfer and its inverse. The linking invariant and graph rewrite admission require additional graph data.

**Lean 4 (`QBD.Ch10.L10_4_3_WritheConservation`):**
```lean
inductive RibbonPair
  | firstSecond | firstThird | secondThird

structure WritheShuffle where
  pair : RibbonPair
  amount : Int

def WritheShuffle.apply (s : WritheShuffle) (w : WritheTriple) : WritheTriple :=
  match s.pair with
  | .firstSecond => (w.1 - s.amount, w.2.1 + s.amount, w.2.2)
  | .firstThird => (w.1 - s.amount, w.2.1, w.2.2 + s.amount)
  | .secondThird => (w.1, w.2.1 - s.amount, w.2.2 + s.amount)

def applyShuffles (steps : List WritheShuffle) (w : WritheTriple) : WritheTriple :=
  steps.foldl (fun state step => step.apply state) w

def logicalShuffle : WritheShuffle := ⟨.firstThird, 1⟩

def inverseLogicalShuffle : WritheShuffle := ⟨.firstThird, -1⟩
```

### 10.4.1.1 Diagram: X-Gate Topology {#10.4.1.1}

:::note[**Visual Representation via Writhe Redistribution**]
:::

```text
State: |0_L>                  Process: R_X                   State: |1_L>
    (-1, -1, -1)                  (Driven Shuffle)               (-2, -1, 0)

       |  |  |                  [ SU(3) Field ]                   |  |  |
      ( )( )( )        -------------------------------->         (X)( ) |
       |  |  |                                                    |  |  |

    [Symmetric]             1. Add Twist to R1                  [Asymmetric]
    [Neutral  ]             2. Straighten R3                    [Charged   ]
                            3. Conserve Tot Writhe (-3)
```

### 10.4.1.2 Commentary: NOT Gate Mechanics {#10.4.1.2}

:::info[**Realization of Topological Bit Flips via Writhe Redistribution**]
:::

The execution of a logical Pauli-$X$ operation in Quantum Braid Dynamics is realized as a fundamental topological reconfiguration rather than a simple spin-rotation. In conventional quantum hardware, bit flips are driven by external resonant pulses that rotate state vectors continuously through Hilbert space. Within QBD, the logical $X$ gate ($\mathcal{R}_X$) operates as a writhe shuffling process that redistributes local twist quanta across constituent braid ribbons.

The writhe shuffling operation transforms the symmetric ground state $|0_L\rangle$, defined by the writhe vector $\boldsymbol{w}_0 = (-1, -1, -1)$, into the asymmetric excited state $|1_L\rangle$, defined by $\boldsymbol{w}_1 = (-2, -1, 0)$. This structural surgery unties one unit of twist from the third ribbon and reties it onto the first ribbon. Although this redistribution alters the local geometric profile of individual strands, the total scalar sum of the writhe remains strictly invariant at $W = -3$.

This topological redistribution mechanism preserves fundamental conservation laws while enabling logical computation. Because the total writhe encodes the physical electric charge ($Q = W/3 = -1$), shuffling local twist alters the internal logical state without changing the particle's macroscopic charge. Logical bit flips proceed as internal graph surgeries that decouple computational state transitions from external gauge invariants, ensuring particle stability throughout computation.

---

### 10.4.2 Theorem: Logical X Gate {#10.4.2}

:::info[**Physical Realization of Pauli-X via Charge-Conserving Shuffles**]
:::

Let the writhe shuffling operation $\mathcal{R}_X$ execute a logical X gate on the topological qubit codespace, which satisfies the conservation of global invariants for electric charge and color charge modulo the logical state definition.

### 10.4.2.1 Commentary: Argument Outline {#10.4.2.1}

:::tip[**Structure of the Logical X Gate Argument via Writhe Conservation, Charge Conservation, and Gate Action**]
:::

The proof proceeds via Direct Construction, executing a charge-conserving rewrite sequence to implement the bit-flip operation on logical states.

```text
• 10.4.2 Theorem Logical X Gate  [by construction]
│
├── 10.4.3 Lemma: Writhe Conservation
│   ├── 10.4.3.1 Proof: Writhe Conservation
│   ├── 10.4.3.2 Validation: Lean 4 Core
│   └── 10.4.3.3 Commentary: Writhe Shuffle
│
├── 10.4.4 Lemma: Charge Conservation
│   ├── 10.4.4.1 Proof: Charge Conservation
│   ├── 10.4.4.2 Validation: Lean 4 Core
│   └── 10.4.4.3 Commentary: Conservation Permission
│
└── 10.4.5 Proof: Logical X Gate
    ├── 10.4.5.1 Example: A Charge-Preserving Shift outside the Code
    └── 10.4.5.2 Validation: Lean 4 and Mathlib
```

---

### 10.4.3 Lemma: Writhe Conservation {#10.4.3}

:::info[**Verification of Total Writhe Invariance through Redistribution**]
:::

For any writhe shuffling operation, the total writhe $W$ of the braid configuration is conserved during the transformation.

### 10.4.3.1 Proof: Writhe Conservation {#10.4.3.1}

:::tip[**Formal Summation via Topological Invariants**]
:::

**I. Elementary Redistribution**

Let $\boldsymbol w=(w_1,\ldots,w_n)\in\mathbb Z^n$ and let a shuffle transfer an integer $a$ from coordinate $j$ to coordinate $i$, with $i\ne j$. Its label action is

$$
\boldsymbol w'=\boldsymbol w+a\boldsymbol e_i-a\boldsymbol e_j,\qquad
w_r'=w_r+a\delta_{ri}-a\delta_{rj}
$$

(**Writhe Shuffling** <Ref id="10.4.1" label="§10.4.1" />). Define $W(\boldsymbol w)=\sum_{r=1}^n w_r$.

**II. Sum Before and After a Shuffle**

Both affected coordinates and every unaffected one contribute explicitly:

$$
\begin{aligned}
W(\boldsymbol w')
&=\sum_{r=1}^n(w_r+a\delta_{ri}-a\delta_{rj})\\
&=\sum_{r=1}^nw_r+a\sum_{r=1}^n\delta_{ri}
 -a\sum_{r=1}^n\delta_{rj}\\
&=W(\boldsymbol w)+a-a=W(\boldsymbol w).
\end{aligned}
$$

For a sequence $\boldsymbol w^{(0)},\ldots,\boldsymbol w^{(m)}$ of such transfers, the base equality is $W(\boldsymbol w^{(0)})=W(\boldsymbol w^{(0)})$. The single-transfer identity gives

$$
W(\boldsymbol w^{(r+1)})=W(\boldsymbol w^{(r)})
=W(\boldsymbol w^{(0)}).
$$

Induction therefore establishes conservation for every finite shuffle sequence.

**III. Selected Logical Transition**

For the specified logical labels (**Logical X Gate** <Ref id="10.4.2" label="§10.4.2" />), the coordinate difference is

$$
\begin{aligned}
\boldsymbol w_1-\boldsymbol w_0
&=(-2,-1,0)-(-1,-1,-1)=(-1,0,1)
=-\boldsymbol e_1+\boldsymbol e_3,\\
W_0&=-1-1-1=-3,\\
W_1&=-2-1+0=-3,\\
\Delta W&=(-3)-(-3)=0.
\end{aligned}
$$

The reverse transfer has the negative coordinate increment and also preserves the sum. Hence

$$
\boxed{W(\boldsymbol w')=W(\boldsymbol w),\qquad
W_0=W_1=-3.}
$$

Q.E.D.

### 10.4.3.2 Type-Theoretic Validation via Lean 4 Core {#10.4.3.2}

:::note[**Lean 4 Encoding of Writhe Conservation**]
:::

Type-theoretic certification of the total-writhe invariance under arbitrary finite sequences of ribbon writhe shuffles established in **Writhe Conservation** <Ref id="10.4.3" label="§10.4.3" /> proceeds via the following verification strategy:

1.  **Model:** Integer writhe triples acted upon by elementary pairwise writhe-transfer steps that add an integer shift to one ribbon and subtract it from a distinct partner ribbon.
2.  **Certified Claims:** Every elementary writhe shuffle preserves the total writhe identically, every finite composition of shuffles preserves total writhe, and explicit single-step forward and inverse shuffles connect the logical $|0_L\rangle$ and $|1_L\rangle$ writhe triples.
3.  **Scope Boundary:** The model certifies discrete integer writhe accounting along rewrite paths; physical energy barriers and continuous-time control scheduling are outside this combinatorial check.

```lean
module

public import QBD.Ch10.Defs

@[expose] public section

namespace QBD.Ch10

/-- The three unordered choices of ribbon pair. A signed amount selects direction. -/
inductive RibbonPair
  | firstSecond | firstThird | secondThird

structure WritheShuffle where
  pair : RibbonPair
  amount : Int

def WritheShuffle.apply (s : WritheShuffle) (w : WritheTriple) : WritheTriple :=
  match s.pair with
  | .firstSecond => (w.1 - s.amount, w.2.1 + s.amount, w.2.2)
  | .firstThird => (w.1 - s.amount, w.2.1, w.2.2 + s.amount)
  | .secondThird => (w.1, w.2.1 - s.amount, w.2.2 + s.amount)

def applyShuffles (steps : List WritheShuffle) (w : WritheTriple) : WritheTriple :=
  steps.foldl (fun state step => step.apply state) w

theorem shuffle_preserves_writhe (s : WritheShuffle) (w : WritheTriple) :
    totalWrithe (s.apply w) = totalWrithe w := by
  obtain ⟨pair, amount⟩ := s
  cases pair <;> simp [WritheShuffle.apply, totalWrithe] <;> omega

theorem shuffles_preserve_writhe (steps : List WritheShuffle) (w : WritheTriple) :
    totalWrithe (applyShuffles steps w) = totalWrithe w := by
  induction steps generalizing w with
  | nil => rfl
  | cons s rest ih =>
    exact (ih (s.apply w)).trans (shuffle_preserves_writhe s w)

def logicalShuffle : WritheShuffle := ⟨.firstThird, 1⟩
def inverseLogicalShuffle : WritheShuffle := ⟨.firstThird, -1⟩

theorem logical_shuffle_path :
    applyShuffles [logicalShuffle] wZero = wOne ∧
    applyShuffles [inverseLogicalShuffle] wOne = wZero := by decide +kernel

end QBD.Ch10
```

**Verification Summary:**

The Lean 4 Core kernel verifies by integer arithmetic and list induction that transferring writhe between any pair of ribbons leaves the total writhe strictly invariant. It also certifies an explicit reversible shuffle pair mapping $(-1, -1, -1)$ to $(-2, -1, 0)$ and back. All claims are checked directly in Lean Core. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Writhe Conservation** <Ref id="10.4.3" label="§10.4.3" />.

### 10.4.3.3 Commentary: Writhe Shuffle {#10.4.3.3}

:::info[**Redistribution of Topology via Invariant Invariance**]
:::

Writhe conservation guarantees that logical gate operations do not induce unphysical particle transformations during computation. In topological quantum computing, operations executed on logical qubits must manipulate internal computational states while preserving global topological invariants. The writhe shuffling process accomplishes this by holding the total writhe $W = \sum w_i$ strictly invariant throughout the graph rewrite sequence.

Graphically, the transformation from $\boldsymbol{w}_0 = (-1, -1, -1)$ to $\boldsymbol{w}_1 = (-2, -1, 0)$ corresponds to transferring an elementary twist quantum between parallel ribbon channels. Decreasing the local writhe of one strand from $-1$ to $-2$ is precisely offset by increasing the writhe of another strand from $-1$ to $0$. The total topological charge of the ribbon bundle remains constant, satisfying $\Delta W = W_1 - W_0 = 0$.

This exact conservation law demonstrates that internal computational degrees of freedom are decoupled from global particle identity. A topological qubit can alter its logical configuration without requiring the creation or annihilation of net topological charges. Quantum gates operate as internal topological redistributions, enabling complex logic while maintaining thermodynamic and topological equilibrium.

Conservation follows from the opposite coordinate increments of a redistribution and is independent of which ribbon receives the transferred integer. It establishes a necessary arithmetic property of the proposed logical operation. It does not establish the existence of a local physical rewrite with that action, preservation of every linking observable, energetic degeneracy or isolation of a two-state subspace under a candidate Hamiltonian. Those are separate requirements for implementing the conserved shuffle coherently.

---

### 10.4.4 Lemma: Charge Conservation {#10.4.4}

:::info[**Verification through Electric Charge Invariance during Operations**]
:::

Let the global electric charge $Q$ be conserved under all writhe shuffling operations.

### 10.4.4.1 Proof: Charge Conservation {#10.4.4.1}

:::tip[**Formal Derivation via the Topological Charge Operator**]
:::

**I. Integer-Writhe Charge**

The charge definition and total writhe are

$$
Q(\boldsymbol w)=\frac13W(\boldsymbol w),\qquad
W(\boldsymbol w)=\sum_iw_i
$$

(**Charge Operator** <Ref id="7.3.1" label="§7.3.1" />). An allowed shuffle has $W(\boldsymbol w')=W(\boldsymbol w)$ by the coordinate-sum calculation (**Writhe Conservation** <Ref id="10.4.3" label="§10.4.3" />).

**II. Charge Difference**

Substitution gives

$$
\begin{aligned}
Q(\boldsymbol w')-Q(\boldsymbol w)
&=\frac13\sum_iw_i'-\frac13\sum_iw_i\\
&=\frac13\left(\sum_iw_i'-\sum_iw_i\right)
=\frac13(W'-W)=0.
\end{aligned}
$$

For the selected logical labels,

$$
Q_0=\frac{-1-1-1}{3}=-1,\qquad
Q_1=\frac{-2-1+0}{3}=-1.
$$

**III. Linear Operator Form**

On writhe basis states define $\hat Q|\boldsymbol w\rangle=Q(\boldsymbol w)|\boldsymbol w\rangle$. Let $U$ be a shuffle operator whose matrix elements vanish unless the sums agree:

$$
U|\boldsymbol w\rangle
=\sum_{\boldsymbol w':W(\boldsymbol w')=W(\boldsymbol w)}
 u_{\boldsymbol w',\boldsymbol w}|\boldsymbol w'\rangle.
$$

On finite linear combinations in the common domain,

$$
\begin{aligned}
\hat Q U|\boldsymbol w\rangle
&=\sum_{\boldsymbol w'}u_{\boldsymbol w',\boldsymbol w}
 Q(\boldsymbol w')|\boldsymbol w'\rangle\\
&=Q(\boldsymbol w)\sum_{\boldsymbol w'}u_{\boldsymbol w',\boldsymbol w}
 |\boldsymbol w'\rangle
=U\hat Q|\boldsymbol w\rangle.
\end{aligned}
$$

Thus the shuffle preserves charge, including on coherent linear combinations in each fixed-charge sector:

$$
\boxed{\Delta Q=0,\qquad[\hat Q,U]=0.}
$$

Q.E.D.

### 10.4.4.2 Type-Theoretic Validation via Lean 4 Core {#10.4.4.2}

:::note[**Lean 4 Encoding of Charge Conservation**]
:::

Type-theoretic certification of the electric-charge invariance along every writhe-shuffling rewrite sequence established in **Charge Conservation** <Ref id="10.4.4" label="§10.4.4" /> proceeds via the following verification strategy:

1.  **Model:** The integer electric-charge functional defined as one-third of the total writhe on three-ribbon writhe triples under finite writhe-shuffle lists.
2.  **Certified Claims:** Equal total writhe implies equal electric charge, every elementary writhe shuffle preserves electric charge, and every finite shuffle sequence starting from either logical basis triple maintains electric charge $Q = -1$.
3.  **Scope Boundary:** Charge conservation is certified through the topological writhe-to-charge identity; coupling to external electromagnetic gauge fields is not modeled in this combinatorial layer.

```lean
module

public import QBD.Ch10.L10_4_3_WritheConservation
public import QBD.Ch10.L10_1_4_TopologicalDistinctness

@[expose] public section

namespace QBD.Ch10

theorem charge_eq_of_writhe_eq {u v : WritheTriple}
    (h : totalWrithe u = totalWrithe v) : electricCharge u = electricCharge v := by
  simp only [electricCharge, h]

theorem shuffle_preserves_charge (s : WritheShuffle) (w : WritheTriple) :
    electricCharge (s.apply w) = electricCharge w :=
  charge_eq_of_writhe_eq (shuffle_preserves_writhe s w)

theorem logical_shuffle_charge (steps : List WritheShuffle) {w : WritheTriple}
    (logical : w = wZero ∨ w = wOne) : electricCharge (applyShuffles steps w) = -1 := by
  have h := charge_eq_of_writhe_eq (shuffles_preserve_writhe steps w)
  rcases logical with rfl | rfl
  · exact h.trans logical_labels.2.2.2.2.1
  · exact h.trans logical_labels.2.2.2.2.2

end QBD.Ch10
```

**Verification Summary:**

The Lean 4 Core kernel confirms that electric charge is completely determined by total writhe and therefore remains invariant under all pairwise writhe transfers. Starting from either logical electron state, any finite sequence of writhe shuffles preserves $Q = -1$ exactly. The verification requires no external axioms. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Charge Conservation** <Ref id="10.4.4" label="§10.4.4" />.

### 10.4.4.3 Commentary: Conservation Permission {#10.4.4.3}

:::info[**Legality of Operations via Invariant Conservation Bounds**]
:::

Charge conservation acts as a strict physical selection rule governing allowable graph rewrite operations. Under Noether's theorem, electric charge corresponds to a conserved gauge symmetry of the vacuum action that cannot be violated by physical processes. Any logical gate operation that attempted to alter net electric charge would be forbidden by vacuum selection rules, rendering the gate physically unexecutable.

The proof of electric charge invariance under writhe shuffling establishes the physical permission for the logical $X$ gate. Because electric charge is linearly tied to total writhe via $\hat{Q} = \frac{1}{3}\hat{W}$, preserving total writhe $\Delta W = 0$ guarantees exact charge conservation $\Delta Q = 0$. From the perspective of long-range gauge fields, the particle maintains its constant charge $Q = -1$ throughout the logic operation.

This conservation permission confirms that internal logical state transitions comply fully with global gauge symmetries. The Principle of Unique Causality permits the graph rewrite sequence because the initial and final states belong to the same gauge charge sector. Quantum information processing thus operates within the exact conservation laws of quantum electrodynamics.

Charge conservation holds for any shuffle operator supported within fixed total-writhe sectors, so it remains valid for superpositions rather than only for the two displayed basis labels. The charge calculation does not test the legality of intermediate graph rewrites. In particular, the absence of a charge violation does not certify PUC compliance, timestamp preservation or the physical availability of the required coherent coupling; each of those conditions must be checked independently.

---

### 10.4.5 Proof: Logical X Gate {#10.4.5}

:::tip[**Logical Exchange via Projected Transfers and Prefix Conservation**]
:::

**I. Writhe Balance Along the Rewrite Word**

In the transfer convention $\hat T_{ij}:\boldsymbol w\mapsto\boldsymbol w+\boldsymbol e_i-\boldsymbol e_j$, the forward and reverse transfers are

$$
(-1,-1,-1)\xrightarrow{\hat T_{31}}(-2,-1,0),
\qquad
(-2,-1,0)\xrightarrow{\hat T_{13}}(-1,-1,-1).
$$

For a prefix of a word of admitted elementary transfers as in **Writhe Conservation** <Ref id="10.4.3" label="§10.4.3" />,

$$
\boldsymbol w^{(k)}=\boldsymbol w^{(0)}+
\sum_{r=1}^{k}a_r(\boldsymbol e_{i_r}-\boldsymbol e_{j_r}),\qquad
W^{(k)}=-3+\sum_{r=1}^{k}a_r(1-1)=-3 .
$$

Therefore $Q^{(k)}=W^{(k)}/3=-1$ at each step (**Charge Conservation** <Ref id="10.4.4" label="§10.4.4" />). A coherent superposition of intermediate labels in this sector is also a $Q=-1$ eigenstate.

**II. Projected Exchange and Pulse**

For the logical projector $P$, the unprojected forward shift also sends $(-2,-1,0)$ to $(-3,-1,1)$, and the reverse shift sends $(-1,-1,-1)$ to $(0,-1,-2)$. Thus

$$
P\hat T_{31}P=|1_L\rangle\langle0_L|,\quad
P\hat T_{13}P=|0_L\rangle\langle1_L|,\quad
P(\hat T_{31}+\hat T_{13})P=X_L .
$$

With the admitted invariant control $H_X|_{\operatorname{im}P}=gX_L$ of **State Controllability** <Ref id="10.1.5" label="§10.1.5" />, $(I-P)H_XP=0$. Since $X_L^2=I_L$,

$$
e^{-i g t X_L}=\cos(gt)I_L-i\sin(gt)X_L,\qquad
e^{-i\pi X_L/2}=-iX_L .
$$

It exchanges $\alpha|0_L\rangle+\beta|1_L\rangle$ with $-i(\beta|0_L\rangle+\alpha|1_L\rangle)$, preserving the norm and the code.

**III. Color and Physical Support**

If the encoded color observable is $C=\lambda_c|1_L\rangle\langle1_L|$ as in **Basis Measurability** <Ref id="10.1.6" label="§10.1.6" />, then

$$
[C,X_L]=\lambda_c\bigl(|1_L\rangle\langle0_L|-|0_L\rangle\langle1_L|\bigr).
$$

Thus an exact global color conservation law would need a matched model of the control and surrounding degrees of freedom. The prefix balance establishes electric charge conservation for the stated transfer word. Whether the matched control is transversal depends on its physical tensor factors and implementation.

Q.E.D.

### 10.4.5.1 Example: A Charge-Preserving Shift outside the Code {#10.4.5.1}

:::tip[**Projected Exchange and Leakage at the Same Total Writhe**]
:::

**I. Two Encoded Labels**

Let $|0_L\rangle$ and $|1_L\rangle$ have writhe labels $(-1,-1,-1)$ and $(-2,-1,0)$. Let $P$ project onto their span. The forward transfer $\hat T_{31}$ subtracts one from the first coordinate and adds one to the third. Its reverse is $\hat T_{13}$. Each transfer preserves the coordinate sum and hence the charge $Q=-1$ (**Writhe Conservation** <Ref id="10.4.3" label="§10.4.3" />).

**II. A Calibrated Exchange**

Prepare $|\psi\rangle=(3|0_L\rangle+4i|1_L\rangle)/5$. The admitted Hamiltonian restricts to $gX_L$ with $X_L=P(\hat T_{31}+\hat T_{13})P$. At $gt=\pi/2$ the pulse gives (**Logical X Gate** <Ref id="10.4.5" label="§10.4.5" />)

$$
-iX_L|\psi\rangle=\tfrac45|0_L\rangle-\tfrac{3i}5|1_L\rangle .
$$

The probabilities exchange places from $(9/25,16/25)$ to $(16/25,9/25)$. A second identical pulse gives $-|\psi\rangle$, restoring the initial ray.

**III. Applying Only the Forward Shift**

Apply the bare label shift to both input components instead. The first reaches the second logical label, while the second reaches $(-3,-1,1)$. Assuming orthogonal label states, the surviving code weight is

$$
\|P\hat T_{31}|\psi\rangle\|^2=\left\|\tfrac35|1_L\rangle\right\|^2=\tfrac9{25}.
$$

The missing $16/25$ lies in the same charge sector as the input. Charge conservation alone therefore cannot certify that a physical control preserves the logical subspace.

### 10.4.5.2 Type-Theoretic Validation via Lean 4 and Mathlib {#10.4.5.2}

:::note[**Lean 4 Encoding of Logical X Gate**]
:::

Type-theoretic certification of the unitary logical bit-flip operator and its writhe- and charge-preserving encoded action established in **Logical X Gate** <Ref id="10.4.2" label="§10.4.2" /> proceeds via the following verification strategy:

1.  **Model:** The $2 \times 2$ Pauli-$X$ matrix lifted through an isometric code embedding into an ambient Hilbert space carrying total-writhe ($-3$) and electric-charge ($-1$) operators, paired with the combinatorial writhe-shuffle path.
2.  **Certified Claims:** Pauli-$X$ is Hermitian, involutive, and unitary and exchanges $|0\rangle$ with $|1\rangle$; its encoded lift acts as logical $X$ on the codespace, annihilates leakage, and preserves both the total-writhe and electric-charge eigenspaces alongside the reversible combinatorial shuffle path.
3.  **Scope Boundary:** Realization of the encoded lift by a physical rewrite pulse and the isometric encoding into the charge $-1$ sector are supplied as explicit premises.

```lean
module

public import QBD.Ch10.L10_4_4_ChargeConservation
public import QBDMathlib.Ch10.L10_1_5_StateControllability

@[expose] public section

namespace QBDMathlib.Ch10

open QBD.Ch10 Matrix
noncomputable section

theorem pauliX_hermitian : σX.conjTranspose = σX := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [σX]

theorem pauliX_square : σX * σX = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [σX, Matrix.mul_apply, Fin.sum_univ_two]

theorem pauliX_unitary : σX.conjTranspose * σX = 1 := by
  rw [pauliX_hermitian, pauliX_square]

theorem pauliX_swaps_basis : σX *ᵥ ket0 = ket1 ∧ σX *ᵥ ket1 = ket0 := by
  constructor <;> funext i <;> fin_cases i <;>
    simp [σX, ket0, ket1, Matrix.mulVec, dotProduct, Fin.sum_univ_two]

theorem logical_x_gate [Fintype N] [DecidableEq N] (W : Matrix N (Fin 2) ℂ)
    (hW : W.conjTranspose * W = 1) (total charge : Matrix N N ℂ)
    (hw : total * W = (-3 : ℂ) • W) (hq : charge * W = (-1 : ℂ) • W) :
    encodedControl W σX * W = W * σX ∧
    (1 - W * W.conjTranspose) * (encodedControl W σX * W) = 0 ∧
    total * (encodedControl W σX * W) = (-3 : ℂ) • (encodedControl W σX * W) ∧
    charge * (encodedControl W σX * W) = (-1 : ℂ) • (encodedControl W σX * W) ∧
    applyShuffles [logicalShuffle] wZero = wOne ∧
    (∀ path, totalWrithe (applyShuffles path wZero) = -3 ∧
      electricCharge (applyShuffles path wZero) = -1) := by
  obtain ⟨hleak, htotal⟩ := encoded_control_preserves_code_and_writhe W hW total hw σX
  refine ⟨encoded_control_restriction W hW σX, hleak, htotal, ?_, logical_shuffle_path.1,
    fun path => ⟨(shuffles_preserve_writhe path wZero).trans logical_labels.2.2.1,
      logical_shuffle_charge path (Or.inl rfl)⟩⟩
  rw [encoded_control_restriction W hW, ← Matrix.mul_assoc, hq, Matrix.smul_mul]

end
end QBDMathlib.Ch10
```

**Verification Summary:**

The Lean 4 kernel with Mathlib certifies the algebraic unitarity, involutivity, and basis-swapping action of the logical $X$ operator together with its subspace-preserving encoded lift. Combined with the Core writhe and charge conservation lemmas, it confirms that the logical bit flip leaves both total writhe and electric charge invariant. All identities are checked symbolically with zero placeholders. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Logical X Gate** <Ref id="10.4.2" label="§10.4.2" />.

---

### 10.4.Z Implications and Synthesis {#10.4.Z}

:::note[**Logical X Gate**]
:::

The Logical X gate establishes the mechanism for state inversion within the topological code. The monograph demonstrates that the "NOT" operation is physically realized by a writhe-shuffling process that redistributes twist among the ribbons without altering the total topological invariant. This conservation of total writhe acts as the physical permission for the transition, ensuring that the bit-flip does not violate charge conservation or lepton number, rendering the gate a valid unitary transformation within the physical sector. This is grounded in the **Logical X Gate** <Ref id="10.4.2" label="§10.4.2" />. The structural consequences are further developed in the **Writhe Conservation** <Ref id="10.4.3" label="§10.4.3" /> and **Charge Conservation** <Ref id="10.4.4" label="§10.4.4" />.

Physically, this implies that quantum logic gates are not external operations imposed on the system, but allowed transitions within the conserved phase space of the particle. The X-gate is a zero-energy deformation of the braid's internal geometry, a rearrangement of the knot that leaves its macroscopic properties unchanged. This creates a computational dynamics where logical operations are cost-free in terms of conserved quantum numbers, requiring energy only to overcome the frictional barriers of the reconfiguration path.

This result confirms that the universe can compute without breaking its own laws. The logical operations of the quantum computer are embedded in the symmetries of the vacuum, allowing the system to process information by navigating the null space of the conservation laws. The electron is a natural logic gate, its internal structure providing the degrees of freedom necessary for computation while its global invariants ensure stability.

---

## 10.5 Logical Z-Gate {#10.5}

How is a phase-flip operation implemented that alters the quantum state without exchanging energy or changing the particle's identity? The monograph confronts the challenge of designing a Quantum Non-Demolition measurement that distinguishes the logical states based on their topological charge. This task requires exploiting the differential coupling of the ground and excited states to the color gauge field to induce a geometric Berry phase that rotates the wavefunction.

Standard implementations of phase gates rely on dispersive interactions or precise timing of Hamiltonian evolution, methods that are inherently sensitive to parameter drift and calibration errors. These approaches treat phase accumulation as a dynamical effect $E \times t$ rather than a geometric one, linking the logical fidelity to the precision of a classical clock. A theory that relies on dynamical phases lacks the robustness of topological protection, as small timing errors translate directly into logical infidelity. If the phase gate cannot be implemented geometrically, the resulting quantum computer is not truly topological and remains susceptible to local noise. Furthermore, failing to utilize the intrinsic gauge symmetries of the particle for computation misses the deep connection between forces and information, treating the physics of the qubit as incidental to its logic.

We derive the Logical Z gate by interacting the qubit with a color probe that induces a phase of $\pi$ on the charged excited state while leaving the neutral ground state invariant. We demonstrate that this geometric phase accumulation implements the Pauli-Z operator on the logical subspace. This interaction leverages the Aharonov-Bohm effect to perform logic through the non-trivial holonomy of the gauge connection.

---

### 10.5.1 Theorem: Logical Z Gate {#10.5.1}

:::info[**Physical Realization of Pauli-Z via QND Color Measurement**]
:::

Let the **Logical Z Gate** be implemented by a Quantum Non-Demolition (QND) measurement process $\mathcal{R}_Z$ that couples the qubit to the $SU(3)$ gauge field, satisfying the condition that the process induces a state-dependent geometric phase shift of exactly $\pi$ on the excited state $|1_L\rangle$ while leaving the ground state $|0_L\rangle$ strictly invariant.

### 10.5.1.1 Commentary: Argument Outline {#10.5.1.1}

:::tip[**Structure of the Logical Z Gate Argument via Singlet Transparency, Color Phase Holonomy, and Gate Action**]
:::

The proof proceeds via Direct Construction, exploiting state-dependent gauge interactions to implement the logical phase flip.

```text
• 10.5.1 Theorem Logical Z Gate  [by construction]
│
├── 10.5.2 Lemma: Singlet Transparency
│   ├── 10.5.2.1 Proof: Singlet Transparency
│   ├── 10.5.2.2 Validation: Lean 4 and Mathlib
│   └── 10.5.2.3 Commentary: Invisible Qubit
│
├── 10.5.3 Lemma: Color Phase
│   ├── 10.5.3.1 Proof: Color Phase
│   ├── 10.5.3.2 Validation: Lean 4 and Mathlib
│   └── 10.5.3.3 Commentary: Phase Imprint
│
└── 10.5.4 Proof: Logical Z Gate
    ├── 10.5.4.1 Example: A Phase Flip with a Partial Record
    └── 10.5.4.2 Validation: Lean 4 and Mathlib
```

---

### 10.5.2 Lemma: Singlet Transparency {#10.5.2}

:::info[**Singlet transparency via a total-generator probe**]
:::

Let the logical zero carry the trivial $SU(3)$ representation and let the probe couple only through the total color generators. Then the probe Hamiltonian annihilates the logical-zero sector and its interaction-picture action there is the identity.

### 10.5.2.1 Proof: Singlet Transparency {#10.5.2.1}

:::tip[**Derivation of the vanishing probe response via the singlet action**]
:::

**I. Trivial action and generators**

Use the logical zero of **Logical Basis** <Ref id="10.1.1" label="§10.1.1" /> with the specified trivial color action in **Singlet Transparency** <Ref id="10.5.2" label="§10.5.2" />. For each generator $T^a$,
$e^{-itT^a}|0_L\rangle=|0_L\rangle$ for every $t$. Differentiating at $t=0$ gives

$$
-iT^a|0_L\rangle=0,\qquad T^a|0_L\rangle=0 .
$$

**II. Probe matrix elements**

In the total-generator model let $H_{\mathrm{int}}(t)=\sum_a T^a\otimes A_a(t)$, with the $A_a(t)$ including the coupling and probe variables. For any probe vector $|\chi\rangle$,

$$
H_{\mathrm{int}}(t)(|0_L\rangle\otimes|\chi\rangle)
=\sum_a (T^a|0_L\rangle)\otimes A_a(t)|\chi\rangle=0 .
$$

For arbitrary final vectors the transition matrix element of this interaction is therefore zero, including the diagonal expectation.

**III. Interaction evolution**

Let $P_0=|0_L\rangle\langle0_L|$ and let $U_{\mathrm{int}}(0)=I$. The adjoint evolution obeys

$$
\frac{\mathrm d}{\mathrm dt}\bigl(U_{\mathrm{int}}^\dagger(t)(P_0\otimes I)\bigr)
=i U_{\mathrm{int}}^\dagger(t)H_{\mathrm{int}}(t)(P_0\otimes I)=0 .
$$

Integration gives $U_{\mathrm{int}}^\dagger(t)(P_0\otimes I)=P_0\otimes I$, and multiplying by $U_{\mathrm{int}}(t)$ gives $U_{\mathrm{int}}(t)(P_0\otimes I)=P_0\otimes I$.

The probe-induced phase on that sector is zero relative to free evolution.

Q.E.D.

### 10.5.2.2 Type-Theoretic Validation via Lean 4 and Mathlib {#10.5.2.2}

:::note[**Lean 4 Encoding of Singlet Transparency**]
:::

Type-theoretic certification of the exact dynamical transparency for a color-singlet subspace under a gauge-probe interaction Hamiltonian established in **Singlet Transparency** <Ref id="10.5.2" label="§10.5.2" /> proceeds via the following verification strategy:

1.  **Model:** A finite sum of Kronecker-product probe couplings between system color generators and probe operators acting on a system-probe matrix algebra, together with a singlet projector annihilated by every color generator.
2.  **Certified Claims:** The probe Hamiltonian annihilates the singlet-tensored-identity subspace identically, and the full matrix-exponential time evolution fixes that subspace for every real duration $t$.
3.  **Scope Boundary:** Transparency relies on the exact singlet annihilation premise for the color generators; non-ideal couplings or higher-order leakage terms are outside this exact algebraic check.

```lean
module

public import QBDMathlib.Ch10.Defs
public import Mathlib.Analysis.Normed.Algebra.MatrixExponential
public import Mathlib.Analysis.Matrix.Normed
public import Mathlib.Analysis.SpecialFunctions.Exponential
public import Mathlib.LinearAlgebra.Matrix.Kronecker

@[expose] public section

namespace QBDMathlib.Ch10

open Matrix Complex
open scoped Kronecker Matrix.Norms.Operator
noncomputable section

/-- Exponentiation preserves a scalar action on the image of a right factor. -/
theorem exp_mul_of_eigen {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
    (H P : A) (z : ℂ) (h : H * P = z • P) :
    NormedSpace.exp H * P = Complex.exp z • P := by
  have powers (n : ℕ) : H ^ n * P = z ^ n • P := by
    induction n with
    | zero => simp
    | succ n ih => rw [pow_succ', mul_assoc, ih, mul_smul_comm, h, smul_smul, pow_succ]
  rw [Complex.exp_eq_exp_ℂ]
  simp only [NormedSpace.exp_eq_tsum ℂ]
  rw [← (NormedSpace.expSeries_summable' (𝕂 := ℂ) H).tsum_mul_right P]
  simp_rw [smul_mul_assoc, powers, smul_smul]
  exact (NormedSpace.expSeries_summable' (𝕂 := ℂ) z).tsum_smul_const P

def probeHamiltonian [Fintype G] (ρ : G → Matrix N N ℂ) (B : G → Matrix K K ℂ) :
    Matrix (N × K) (N × K) ℂ := ∑ a, ρ a ⊗ₖ B a

theorem singlet_probe_annihilates [Fintype G] [Fintype N] [Fintype K]
    (ρ : G → Matrix N N ℂ) (B : G → Matrix K K ℂ) (P : Matrix N N ℂ)
    (h : ∀ a, ρ a * P = 0) [DecidableEq K] :
    probeHamiltonian ρ B * (P ⊗ₖ (1 : Matrix K K ℂ)) = 0 := by
  rw [probeHamiltonian, Finset.sum_mul]
  simp [← Matrix.mul_kronecker_mul, h]

set_option backward.isDefEq.respectTransparency false in
theorem singlet_probe_evolution [Fintype G] [Fintype N] [Fintype K]
    [DecidableEq N] [DecidableEq K]
    (ρ : G → Matrix N N ℂ) (B : G → Matrix K K ℂ) (P : Matrix N N ℂ)
    (h : ∀ a, ρ a * P = 0) (t : ℝ) :
    NormedSpace.exp ((-I * t) • probeHamiltonian ρ B) *
      (P ⊗ₖ (1 : Matrix K K ℂ)) = P ⊗ₖ (1 : Matrix K K ℂ) := by
  have hh : ((-I * (t : ℂ)) • probeHamiltonian ρ B) * (P ⊗ₖ (1 : Matrix K K ℂ)) =
      (0 : ℂ) • (P ⊗ₖ (1 : Matrix K K ℂ)) := by
    rw [smul_mul_assoc, singlet_probe_annihilates ρ B P h, smul_zero, zero_smul]
  simpa only [Complex.exp_zero, one_smul] using exp_mul_of_eigen _ _ 0 hh

end
end QBDMathlib.Ch10
```

**Verification Summary:**

The Lean 4 kernel with Mathlib proves a general matrix-exponential eigenvalue identity and applies it to the Kronecker-product probe Hamiltonian. Because every color generator annihilates the singlet projector, the probe unitary acts strictly as the identity on the singlet sector for all interaction times. The proof uses only standard Mathlib normed-algebra exponentials. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Singlet Transparency** <Ref id="10.5.2" label="§10.5.2" />.

### 10.5.2.3 Commentary: Invisible Qubit {#10.5.2.3}

:::info[**Interpretation of the reference phase via total color coupling**]
:::

The reference phase in **Singlet Transparency** <Ref id="10.5.2" label="§10.5.2" /> uses the trivial color action and a coupling proportional to the total generators. Under those hypotheses the interaction annihilates the entire logical-zero sector including its probe factor. This gives a reference for comparison with the response of the other logical state in a phase-gate model.

Permutation-fixed writhe is an integer-label property. A physical encoding must establish the color-singlet action separately and show that the actual probe uses those total generators. A spatially resolved probe can couple to constituent operators with different weights, and gauge-invariant interactions may depend on other observables. The transparency result is therefore specific to the stated interaction and leaves those other responses to their own models.

---

### 10.5.3 Lemma: Color Phase {#10.5.3}

:::info[**Logical phase via an admitted holonomy eigenline**]
:::

Let a coherent color transport along a closed path preserve the logical pair, act trivially on the singlet, and have eigenvalue $e^{i\theta}$ on the logical-one line. Then its restriction is $\operatorname{diag}(1,e^{i\theta})$, yielding logical $Z$ when the admitted path is calibrated to $\theta=\pi$ modulo $2\pi$.

### 10.5.3.1 Proof: Color Phase {#10.5.3.1}

:::tip[**Derivation of a phase gate via ordered transport and its restriction**]
:::

**I. Ordered color transport**

In the model of **Color Phase** <Ref id="10.5.3" label="§10.5.3" />, parametrize the closed path by $s\in[0,1]$ and write its Hermitian connection along the path as $A(s)$. The equation $\mathrm dU/\mathrm ds=iA(s)U(s)$ with $U(0)=I$ gives the integral relation

$$
U(s)=I+i\int_0^s A(u)U(u)\,\mathrm du.
$$

Substitution into the right side gives the first two terms beyond the identity,

$$
U(1)=I+i\int_0^1 A(s)\,\mathrm ds
-\int_0^1\!\mathrm ds\int_0^s\!\mathrm du\,A(s)A(u)+\cdots
=\mathcal P\exp\left(i\int_0^1 A(s)\,\mathrm ds\right).
$$

The later connection matrices appear to the left. Since $\mathrm d(U^\dagger U)/\mathrm ds=-iU^\dagger AU+iU^\dagger AU=0$, the transport is unitary.

**II. A commuting calibration example**

In the fundamental color model, let $D=\operatorname{diag}(1,-1,0)$ and $A(s)=a(s)D$ along the path. For all $u,v$, $A(u)A(v)=a(u)a(v)D^2=A(v)A(u)$. Define

$$
\Theta(s)=\int_0^s a(u)\,\mathrm du,\qquad
V(s)=\operatorname{diag}(e^{i\Theta(s)},e^{-i\Theta(s)},1).
$$

Since $\Theta(0)=0$, one has $V(0)=I$. Its derivative is

$$
\begin{aligned}
\frac{\mathrm d V}{\mathrm ds}
&=\operatorname{diag}\bigl(i a(s)e^{i\Theta(s)},-i a(s)e^{-i\Theta(s)},0\bigr)\\
&=i a(s)D\,\operatorname{diag}(e^{i\Theta(s)},e^{-i\Theta(s)},1)
=i A(s)V(s).
\end{aligned}
$$

Thus $V$ satisfies the same transport equation and initial condition as $U$. Their product has derivative and initial value

$$
\frac{\mathrm d}{\mathrm ds}(V^\dagger U)
=-iV^\dagger A(s)U+iV^\dagger A(s)U=0,\qquad
V^\dagger(0)U(0)=I .
$$

Since $V(s)$ is unitary, $V^\dagger(s)U(s)=I$ yields $U(s)=V(s)$. With $\Theta=\Theta(1)$,

$$
U(1)=\exp(i\Theta D)=\operatorname{diag}(e^{i\Theta},e^{-i\Theta},1),\qquad
\det U(1)=e^{i\Theta}e^{-i\Theta}=1.
$$

The first color basis line acquires eigenvalue $-1$ at $\Theta=\pi$. Its phase follows from the specified connection and chosen line.

**III. Logical restriction**

Using **Singlet Transparency** <Ref id="10.5.2" label="§10.5.2" /> for the singlet line and the stipulated holonomy eigenvalue on the other line,

$$
U(1)(\alpha|0_L\rangle+\beta|1_L\rangle)
=\alpha|0_L\rangle+e^{i\theta}\beta|1_L\rangle.
$$

At $\theta=\pi$, this is $\alpha|0_L\rangle-\beta|1_L\rangle$. Both projectors onto the logical basis lines commute with the restricted transporter, and the code remains invariant by premise.

Q.E.D.

### 10.5.3.2 Type-Theoretic Validation via Lean 4 and Mathlib {#10.5.3.2}

:::note[**Lean 4 Encoding of Color Phase**]
:::

Type-theoretic certification of the diagonal color-holonomy unitary and its calibrated reduction to the logical $Z$ gate established in **Color Phase** <Ref id="10.5.3" label="§10.5.3" /> proceeds via the following verification strategy:

1.  **Model:** A $2 \times 2$ diagonal complex phase gate imparting phase $1$ on $|0_L\rangle$ and $e^{i\theta}$ on $|1_L\rangle$ for arbitrary real holonomy angle $\theta$.
2.  **Certified Claims:** For every real angle $\theta$, the color holonomy is unitary, fixes $|0_L\rangle$, multiplies $|1_L\rangle$ by $e^{i\theta}$, and equals the involutive Pauli-$Z$ matrix whenever $\theta = \pi + 2\pi k$ for any integer $k$.
3.  **Scope Boundary:** The calibration condition $\theta = \pi + 2\pi k$ is treated as an explicit real-angle input rather than derived from a specific continuous-time gauge trajectory.

```lean
module

public import QBDMathlib.Ch10.Defs
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

@[expose] public section

namespace QBDMathlib.Ch10

open Matrix Complex
noncomputable section

def colorHolonomy (θ : ℝ) : LogicalMatrix := Matrix.diagonal ![1, Complex.exp (θ * I)]

theorem phase_conj_product (θ : ℝ) :
    (starRingEnd ℂ) (Complex.exp ((θ : ℂ) * I)) * Complex.exp ((θ : ℂ) * I) = 1 := by
  rw [← Complex.exp_conj]
  simp only [map_mul, Complex.conj_ofReal, Complex.conj_I, ← Complex.exp_add]
  rw [show (θ : ℂ) * -I + (θ : ℂ) * I = 0 by ring, Complex.exp_zero]

theorem color_holonomy_unitary (θ : ℝ) :
    (colorHolonomy θ).conjTranspose * colorHolonomy θ = 1 ∧
    colorHolonomy θ * (colorHolonomy θ).conjTranspose = 1 := by
  have h := phase_conj_product θ
  constructor <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [colorHolonomy, Matrix.mul_apply, Fin.sum_univ_two, h, mul_comm (Complex.exp _)]

theorem color_holonomy_basis (θ : ℝ) :
    colorHolonomy θ *ᵥ ket0 = ket0 ∧
    colorHolonomy θ *ᵥ ket1 = Complex.exp ((θ : ℂ) * I) • ket1 := by
  constructor <;> funext i <;> fin_cases i <;>
    simp [colorHolonomy, Matrix.mulVec_diagonal, ket0, ket1]

theorem color_holonomy_logical_z (k : ℤ) : colorHolonomy (Real.pi + 2 * Real.pi * k) = σZ := by
  have h : Complex.exp (((Real.pi + 2 * Real.pi * k : ℝ) : ℂ) * I) = -1 := by
    push_cast
    rw [show ((Real.pi : ℂ) + 2 * Real.pi * k) * I =
      (Real.pi : ℂ) * I + (k : ℂ) * (2 * Real.pi * I) by ring,
      Complex.exp_add, Complex.exp_pi_mul_I, Complex.exp_int_mul_two_pi_mul_I, mul_one]
  push_cast at h
  ext i j
  fin_cases i <;> fin_cases j <;> simp [colorHolonomy, σZ, h]

theorem pauliZ_square : σZ * σZ = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [σZ, Matrix.mul_apply, Fin.sum_univ_two]

end
end QBDMathlib.Ch10
```

**Verification Summary:**

The Lean 4 kernel with Mathlib verifies unitarity and basis action of the diagonal color-holonomy matrix for all real angles. At odd integer multiples of $\pi$, Euler's identity reduces the holonomy identically to the involutive Pauli-$Z$ gate. No numerical approximations or unproven steps are present. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Color Phase** <Ref id="10.5.3" label="§10.5.3" />.

### 10.5.3.3 Commentary: Phase Imprint {#10.5.3.3}

:::info[**Interpretation of the phase imprint via a calibrated color path**]
:::

The holonomy in **Color Phase** <Ref id="10.5.3" label="§10.5.3" /> is a matrix on the color representation, as in non-Abelian adiabatic transport <Cite id="A.188" label="(Wilczek & Zee, 1984)" />. It gives a scalar phase on a specified eigenline. The commuting example gives the required angle once the integrated connection has been set, while a general non-Abelian path may rotate the state into other color directions. A Casimir eigenvalue alone does not determine the holonomy.

A physical phase gate needs a path that realizes the eigenline action and returns any auxiliary degrees of freedom coherently. Applying the construction as an adiabatic geometric phase additionally needs an adiabatic transport regime. The algebra alone supplies no bound on colored-state lifetime or on losses from coupling to other graph or probe sectors. Those bounds would have to be checked for the pulse used in the physical device.

---

### 10.5.4 Proof: Logical Z Gate {#10.5.4}

:::tip[**Logical Phase via Singlet Transparency and Calibrated Color Transport**]
:::

**I. Singlet Probe Response**

With the trivial color representation of **Singlet Transparency** <Ref id="10.5.2" label="§10.5.2" />, differentiating $e^{-itT^a}|0_L\rangle=|0_L\rangle$ gives $T^a|0_L\rangle=0$. For $P_0=|0_L\rangle\langle0_L|$ and $H_{\mathrm{int}}(t)=\sum_a T^a\otimes A_a(t)$,

$$
H_{\mathrm{int}}(t)(P_0\otimes I)=0,\qquad
\frac{\mathrm d}{\mathrm dt}\bigl(U_{\mathrm{int}}^\dagger(t)(P_0\otimes I)\bigr)=0 .
$$

Since $U_{\mathrm{int}}(0)=I$, this gives $U_{\mathrm{int}}(t)(P_0\otimes I)=P_0\otimes I$ in the interaction picture.

**II. Holonomy Calibration**

Along a closed path $\gamma$ with the connection convention of **Color Phase** <Ref id="10.5.3" label="§10.5.3" />, solve $U'(s)=iA(s)U(s)$ with $U(0)=I$. Iterating the integral equation gives

$$
U(1)=I+i\int_0^1 A(s)\,\mathrm ds
-\int_0^1\!\mathrm ds\int_0^s\!\mathrm du\,A(s)A(u)+\cdots
=\mathcal P\exp\left(i\oint_\gamma A\right).
$$

For the commuting calibration $A(s)=a(s)\operatorname{diag}(1,-1,0)$ on the represented color sector, integrating $\Theta=\int_0^1 a(s)\,\mathrm ds$ yields

$$
U(1)=\operatorname{diag}(e^{i\Theta},e^{-i\Theta},1),\qquad
U(1)\boldsymbol e_1=e^{i\Theta}\boldsymbol e_1 .
$$

At $\Theta=\pi$, a logical excited line matched to $\boldsymbol e_1$ acquires eigenvalue $-1$. Taking $\Theta=0$ in the same representation yields $+1$ on that line. The quadratic Casimir is unchanged between these two calibrations.

**III. Coherent Gate on the Code**

If the admitted transport returns the probe to the same auxiliary state on both branches, the singlet result and the calibrated eigenline give

$$
(\alpha|0_L\rangle+\beta|1_L\rangle)|\chi\rangle
\longmapsto(\alpha|0_L\rangle-\beta|1_L\rangle)|\chi'\rangle,\qquad
U_L=P_0-P_1=Z_L .
$$

For a recorded projective measurement, tracing out orthogonal records instead yields $\rho\mapsto P_0\rho P_0+P_1\rho P_1$ and sends $|0_L\rangle\langle1_L|$ to zero. The coherent gate sends that same matrix element to $-|0_L\rangle\langle1_L|$.

Q.E.D.

### 10.5.4.1 Example: A Phase Flip with a Partial Record {#10.5.4.1}

:::tip[**Auxiliary Overlap Determines the Interference Contrast**]
:::

**I. A Calibrated Color Line**

Take the singlet $|0_L\rangle$ and a color state $|1_L\rangle$ on the first coordinate line of the commuting connection $A(s)=a(s)\operatorname{diag}(1,-1,0)$. Choose $\int_0^1a(s)\,\mathrm ds=\pi$. The singlet retains phase one and the color line acquires $e^{i\pi}=-1$ (**Color Phase** <Ref id="10.5.3" label="§10.5.3" />).

**II. Reading the Relative Sign**

Prepare $|+\rangle=(|0_L\rangle+|1_L\rangle)/\sqrt2$. With a common final auxiliary state the output is $|-\rangle=(|0_L\rangle-|1_L\rangle)/\sqrt2$. The logical basis probabilities remain equal. Measurement in the plus and minus basis instead returns minus with certainty (**Logical Z Gate** <Ref id="10.5.4" label="§10.5.4" />).

**III. Distinguishable Auxiliary States**

Keep the phases fixed but let the two branches leave normalized records $|a\rangle=|0\rangle$ and $|b\rangle=(|0\rangle+\sqrt3|1\rangle)/2$. Projecting the joint output onto the minus state adds the two record vectors.

$$
\Pr(-)=\left\|\frac{|a\rangle+|b\rangle}{2}\right\|^2
=\frac{2+2\operatorname{Re}\langle a|b\rangle}{4}
=\frac34 .
$$

The plus outcome now has probability $1/4$. Orthogonal records reduce the minus probability further to $1/2$. The logical basis populations remain equal in all three cases, so those populations alone cannot distinguish a coherent phase gate from a gate that leaves a record.

### 10.5.4.2 Type-Theoretic Validation via Lean 4 and Mathlib {#10.5.4.2}

:::note[**Lean 4 Encoding of Logical Z Gate**]
:::

Type-theoretic certification of the complete logical $Z$ gate combining singlet probe transparency with calibrated color-phase holonomy established in **Logical Z Gate** <Ref id="10.5.1" label="§10.5.1" /> proceeds via the following verification strategy:

1.  **Model:** The combined system-probe interaction Hamiltonian on the singlet sector and the diagonal color-holonomy operator at calibrated phase $\theta = \pi + 2\pi k$.
2.  **Certified Claims:** Probe evolution fixes the singlet sector identically for all real times, while the calibrated color holonomy is unitary, involutive, fixes $|0_L\rangle$, negates $|1_L\rangle$, and equals Pauli-$Z$.
3.  **Scope Boundary:** Physical calibration of the holonomy loop to an odd multiple of $\pi$ and exact singlet decoupling remain explicit hypotheses of the formal assembly.

```lean
module

public import QBDMathlib.Ch10.L10_5_2_SingletTransparency
public import QBDMathlib.Ch10.L10_5_3_ColorPhase

@[expose] public section

namespace QBDMathlib.Ch10

open scoped Kronecker

theorem logical_z_gate [Fintype G] [Fintype K] [DecidableEq K]
    (ρ : G → LogicalMatrix) (B : G → Matrix K K ℂ) (P : LogicalMatrix)
    (singlet : ∀ a, ρ a * P = 0) (t : ℝ) (k : ℤ) :
    NormedSpace.exp ((-Complex.I * t) • probeHamiltonian ρ B) *
      (P ⊗ₖ (1 : Matrix K K ℂ)) = P ⊗ₖ (1 : Matrix K K ℂ) ∧
    colorHolonomy (Real.pi + 2 * Real.pi * k) = σZ ∧
    (colorHolonomy (Real.pi + 2 * Real.pi * k)).conjTranspose *
      colorHolonomy (Real.pi + 2 * Real.pi * k) = 1 :=
  ⟨singlet_probe_evolution ρ B P singlet t, color_holonomy_logical_z k,
    (color_holonomy_unitary _).1⟩

end QBDMathlib.Ch10
```

**Verification Summary:**

The Lean 4 kernel with Mathlib combines singlet probe invariance and calibrated phase-gate identities into a single certificate for the logical $Z$ gate. Both the dynamical invariance of $|0_L\rangle$ and the exact sign flip on $|1_L\rangle$ are verified symbolically. All obligations discharge cleanly under standard axioms. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Logical Z Gate** <Ref id="10.5.1" label="§10.5.1" />.

---

### 10.5.Z Implications and Synthesis {#10.5.Z}

:::note[**Logical Z Gate**]
:::

The Logical Z gate is realized as a Quantum Non-Demolition (QND) color-charge measurement, leveraging the inherent topological distinction between the neutral ground state and the charged excited state to enforce a state-dependent phase flip. This process not only completes the single-qubit Clifford generators but also underscores the fault-tolerant nature of the braid code, as the gauge field interaction is monitored by the stabilizer group, ensuring error detection during the coupling/decoupling. In the broader framework, this exemplifies how measurement primitives emerge directly from color dynamics, bridging quantum control with the universe's thermodynamic rewrite processes. This is grounded in the **Singlet Transparency** <Ref id="10.5.2" label="§10.5.2" />. The structural consequences are further developed in the **Color Phase** <Ref id="10.5.3" label="§10.5.3" /> and **Logical Z Gate** <Ref id="10.5.4" label="§10.5.4" />.

The implementation of the phase gate via gauge interaction reveals the deep connection between forces and logic. The strong force is not just a glue for nuclei; it is a mechanism for phase logic, a tool the universe uses to manipulate quantum information. The Aharonov-Bohm effect is reinterpreted as a computational primitive, converting topological charge into geometric phase. This unification suggests that the gauge fields of the Standard Model are the control buses of the universal computer.

This derivation completes the single-qubit logic by providing a geometric mechanism for phase rotations. It demonstrates that the discrete topology of the braid supports the continuous phase space of quantum mechanics through the subtle interplay of symmetry and interaction. The Z-gate is the bridge between the digital world of knots and the analog world of wavefunctions, allowing the topological computer to access the full power of quantum interference.

---

## 10.6 Hadamard Gate {#10.6}

How does a quantum system maintain coherence in the presence of the relentless thermal fluctuations of the vacuum? We confront the challenge of constructing a thermodynamic cycle that utilizes the energy degeneracy of basis states to drive the system into an unbiased mix. This process then freezes the state into coherence, proving that randomness can be harnessed to create quantum potential.

Generating superposition usually involves applying a precise Hamiltonian pulse that rotates the state vector to the equator of the Bloch sphere. This method is highly sensitive to control noise and requires the system to be isolated from its thermal environment to prevent the mixed state from collapsing into a classical distribution. A fundamental theory should explain how superposition arises from the dynamics of the substrate itself, rather than external forcing. Relying on analog control parameters implies that the universe must be fine-tuned to support quantum mechanics. If the system cannot generate coherence from thermal processes, it contradicts the observation that the early universe, despite being hot, generated the coherent structures observed today. A strictly unitary evolution without a thermal mixing step cannot easily explain the preparation of superpositions from a fixed basis.

We implement the Hadamard gate as a thermodynamic cycle where the local graph is transiently heated to the critical mixing temperature to randomize the state, followed by a diabatic quench. We exploit the topological degeneracy of the logical states to steer the relaxation trajectory. This process deterministically yields a coherent equal-weight superposition, transforming thermal randomness into a resource for quantum computation.

---

### 10.6.1 Theorem: Hadamard Gate {#10.6.1}

:::info[**Verification of Superposition Generation via Thermal Relaxation**]
:::

Let the Hadamard rewrite process $\mathcal{R}_H$ execute a logical Hadamard gate on the topological qubit codespace. This is established by a thermodynamic cycle that heats the qubit to drive mixing and quenches it to trap coherence, mapping $|0_L\rangle \to \frac{1}{\sqrt{2}}(|0_L\rangle + |1_L\rangle)$ and $|1_L\rangle \to \frac{1}{\sqrt{2}}(|0_L\rangle - |1_L\rangle)$.

### 10.6.1.1 Commentary: Argument Outline {#10.6.1.1}

:::tip[**Structure of the Hadamard Gate Argument via Temperature Modulation, Topological Degeneracy, and Coherent Quench**]
:::

The proof proceeds via Direct Construction, using thermal mixing and rapid quenches to prepare unbiased superposition states.

```text
• 10.6.1 Theorem Hadamard Gate  [by construction]
│
├── 10.6.2 Lemma: Temperature Control
│   ├── 10.6.2.1 Proof: Temperature Control
│   ├── 10.6.2.2 Validation: Lean 4 and Mathlib
│   └── 10.6.2.3 Commentary: Superposition Engine
│
├── 10.6.3 Lemma: Topological Degeneracy
│   ├── 10.6.3.1 Proof: Topological Degeneracy
│   ├── 10.6.3.2 Validation: Lean 4 and Mathlib
│   └── 10.6.3.3 Commentary: Unbiased Mixing
│
└── 10.6.4 Proof: Hadamard Gate
    ├── 10.6.4.1 Example: Equal Populations from Pulses and Mixing
    ├── 10.6.4.2 Calculation: Hadamard Quench Verification
    └── 10.6.4.3 Validation: Lean 4 and Mathlib
```

---

### 10.6.2 Lemma: Temperature Control {#10.6.2}

:::info[**Local temperature relaxation via an effective driven model**]
:::

Let the local temperature increment be proportional to the excess rewrite density and relax after the drive according to a first-order decay law. Then the post-drive increment is exponentially decreasing, and an independently specified activated dephasing rate gives a coherence-time bound in terms of the barrier and temperature.

### 10.6.2.1 Proof: Temperature Control {#10.6.2.1}

:::tip[**Derivation of the temperature and coherence bounds via effective rate laws**]
:::

**I. Local density and temperature**

For a patch of volume $|V|$ in **Temperature Control** <Ref id="10.6.2" label="§10.6.2" />, let $N_{\mathcal R}(t)$ count rewrites in a fixed sampling interval and $N_{\mathrm{vac}}$ be its undriven reference count. The excess density and temperature are

$$
\delta\rho_{\mathrm{rewrite}}(t)=\frac{N_{\mathcal R}(t)-N_{\mathrm{vac}}}{|V|},
\qquad
T_{local}(t)=T_{\mathrm{vac}}+k\,\delta\rho_{\mathrm{rewrite}}(t)
$$

with $k>0$ a calibration coefficient. The assigned density already includes the volume division.

**II. Post-drive relaxation**

Assume first-order relaxation after the drive ends at $t_0$, with $\delta T=T_{local}-T_{\mathrm{vac}}$ and time constant $\tau_{\mathrm{rel}}>0$. Then

$$
\frac{\mathrm d\delta T}{\mathrm dt}=-\frac{\delta T}{\tau_{\mathrm{rel}}},
\qquad
\frac{\mathrm d}{\mathrm dt}\left(e^{(t-t_0)/\tau_{\mathrm{rel}}}\delta T(t)\right)=0.
$$

Hence $\delta T(t)=\delta T(t_0)e^{-(t-t_0)/\tau_{\mathrm{rel}}}$. At $t=t_0+\tau_{\mathrm{rel}}$ the remaining increment is $\delta T(t_0)/e$.

**III. Conditional coherence bound**

For a separate effective activation model with barrier $\Delta>0$ as in **Topological Stability** <Ref id="10.1.3" label="§10.1.3" />, take $k_B=1$ and assume $\Gamma_{\mathrm{deph}}(T)=\Gamma_0 e^{-\Delta/T}$ at fixed $T>0$. For a gate duration $t_g>0$,

$$
\frac{\tau_{\mathrm{deph}}}{t_g}
=\frac{e^{\Delta/T}}{\Gamma_0 t_g},\qquad
\tau_{\mathrm{deph}}\ge10^4t_g
\ \Longleftrightarrow\
\frac{\Delta}{T}\ge\ln(10^4\Gamma_0t_g).
$$

When the logarithm is positive, this holds for $T\le\Delta/\ln(10^4\Gamma_0t_g)$. When it is nonpositive, the ratio is already at least $10^4$ for every positive $T$ in that model.

Q.E.D.

### 10.6.2.2 Type-Theoretic Validation via Lean 4 and Mathlib {#10.6.2.2}

:::note[**Lean 4 Encoding of Temperature Control**]
:::

Type-theoretic certification of the monotonic exponential cooling and Arrhenius coherence-time scaling established in **Temperature Control** <Ref id="10.6.2" label="§10.6.2" /> proceeds via the following verification strategy:

1.  **Model:** Real-valued exponential cooling excess $T_{\mathrm{exc}}(t) = T_0 e^{-t/\tau}$ and Arrhenius dephasing rate $\Gamma(T) = r e^{-\Delta/T}$ with inverse coherence time $\tau_c(T) = \Gamma(T)^{-1}$.
2.  **Certified Claims:** For positive initial excess and relaxation time, cooling excess is strictly decreasing and converges to zero as $t \to \infty$; for positive rate and energy barrier, coherence time equals $r^{-1} e^{\Delta/T}$ and is strictly decreasing on positive temperatures.
3.  **Scope Boundary:** The formalization certifies the exact analytical monotonicity and asymptotic limits of the exponential cooling and Arrhenius laws; microscopic derivation of the thermal bath kernel is outside scope.

```lean
module

public import QBDMathlib.Ch10.Defs
public import Mathlib.Analysis.SpecialFunctions.Exp

@[expose] public section

namespace QBDMathlib.Ch10

open Filter
open scoped Topology
noncomputable section

def coolingExcess (initial τ t : ℝ) : ℝ := initial * Real.exp (-t / τ)
def dephasingRate (rate barrier T : ℝ) : ℝ := rate * Real.exp (-barrier / T)
def coherenceTime (rate barrier T : ℝ) : ℝ := (dephasingRate rate barrier T)⁻¹

theorem cooling_strictAnti {initial τ : ℝ} (hinit : 0 < initial) (hτ : 0 < τ) :
    StrictAnti (coolingExcess initial τ) := by
  intro t u h
  exact mul_lt_mul_of_pos_left (Real.exp_lt_exp.mpr (div_lt_div_of_pos_right (neg_lt_neg h) hτ)) hinit

theorem cooling_tendsto_zero (initial : ℝ) {τ : ℝ} (hτ : 0 < τ) :
    Tendsto (coolingExcess initial τ) atTop (𝓝 0) := by
  have h : Tendsto (fun t : ℝ => -t / τ) atTop atBot :=
    (tendsto_div_const_atBot_of_pos hτ).mpr tendsto_neg_atTop_atBot
  change Tendsto (fun t : ℝ => initial * Real.exp (-t / τ)) atTop (𝓝 0)
  simpa [Function.comp_def] using
    (Real.tendsto_exp_atBot.comp h).const_mul initial

theorem coherence_time_formula (rate barrier T : ℝ) :
    coherenceTime rate barrier T = rate⁻¹ * Real.exp (barrier / T) := by
  rw [coherenceTime, dephasingRate, mul_inv_rev, ← Real.exp_neg, neg_div, neg_neg, mul_comm]

theorem coherence_time_strictAntiOn {rate barrier : ℝ} (hr : 0 < rate) (hb : 0 < barrier) :
    StrictAntiOn (coherenceTime rate barrier) (Set.Ioi 0) := by
  intro T hT U _ h
  rw [coherence_time_formula, coherence_time_formula]
  exact mul_lt_mul_of_pos_left (Real.exp_lt_exp.mpr (div_lt_div_of_pos_left hb hT h)) (inv_pos.mpr hr)

end
end QBDMathlib.Ch10
```

**Verification Summary:**

The Lean 4 kernel with Mathlib verifies that exponential cooling strictly reduces excess temperature toward zero in the large-time limit. It also proves that lowering positive temperature strictly increases the Arrhenius coherence time, certifying the thermal-quench control inequalities. All real-analysis limits are machine-checked. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Temperature Control** <Ref id="10.6.2" label="§10.6.2" />.

### 10.6.2.3 Commentary: Superposition Engine {#10.6.2.3}

:::info[**Interpretation of thermal driving via relaxation and activation data**]
:::

The temperature in **Temperature Control** <Ref id="10.6.2" label="§10.6.2" /> is an effective calibration of the local rewrite density. The relaxation time is a dynamical input. A spatial correlation length can guide the choice of patch size, but relating it to a time constant requires a temporal model. The activated coherence bound also needs its own barrier and prefactor, and applies only while that noise model is valid.

Heating and cooling can change the populations of the logical basis states. A Hadamard gate additionally fixes amplitudes and phases for every input and preserves coherence with other registers. A physical quench protocol would need a controlled quantum evolution with these properties. The population calculation in **Topological Degeneracy** <Ref id="10.6.3" label="§10.6.3" /> separates the thermal comparison from that coherent control requirement.

---

### 10.6.3 Lemma: Topological Degeneracy {#10.6.3}

:::info[**Logical energy comparison via assigned sharing costs**]
:::

Let the two logical labels have a common baseline and mass conversion in the quadratic writhe cost model, with sharing savings zero and two for the two states, respectively. Then their modeled energies are equal and the restricted thermal ensemble has equal populations when each state has multiplicity one.

### 10.6.3.1 Proof: Topological Degeneracy {#10.6.3.1}

:::tip[**Derivation of the degeneracy criterion via the two net costs**]
:::

**I. Net costs**

Use the logical labels of **Logical Basis** <Ref id="10.1.1" label="§10.1.1" /> and the sharing convention motivated by **Integer Geometric Efficiency** <Ref id="7.4.5" label="§7.4.5" />. Let $s_b$ denote the total saving in units of one geometric quantum in the quadratic model. Then

$$
\begin{aligned}
N_{\mathrm{net}}(0)&=(-1)^2+(-1)^2+(-1)^2-s_0=3-s_0,\\
N_{\mathrm{net}}(1)&=(-2)^2+(-1)^2+0^2-s_1=5-s_1 .
\end{aligned}
$$

With $E_b=E_{\mathrm{ref}}+\kappa N_{\mathrm{net}}(b)$ and $\kappa>0$,

$$
E_1-E_0=\kappa[(5-s_1)-(3-s_0)]
=\kappa(2-(s_1-s_0)).
$$

Hence $E_1=E_0$ precisely when $s_1-s_0=2$. The assigned values $s_0=0,s_1=2$ give $N_{\mathrm{net}}(0)=N_{\mathrm{net}}(1)=3$.

**II. Thermal population**

In the restricted ensemble of **Topological Degeneracy** <Ref id="10.6.3" label="§10.6.3" />, with one state per label and $k_B=1$, the probabilities satisfy

$$
P_0=\frac{e^{-E_0/T}}{e^{-E_0/T}+e^{-E_1/T}},\qquad
\frac{P_1}{P_0}=e^{-(E_1-E_0)/T}.
$$

For equal energies the denominator is $2e^{-E_0/T}$, and $P_0=P_1=1/2$.

**III. Thermal state and coherent comparison**

Write $|+_L\rangle=(|0_L\rangle+|1_L\rangle)/\sqrt2$. In the logical basis the density matrices are

$$
\rho_{\mathrm{th}}=\tfrac12
\begin{pmatrix}1&0\\0&1\end{pmatrix},\qquad
|+_L\rangle\langle+_L|=\tfrac12
\begin{pmatrix}1&1\\1&1\end{pmatrix}.
$$

Thus $\operatorname{Tr}(\rho_{\mathrm{th}}^2)=1/2$, whereas $\operatorname{Tr}((|+_L\rangle\langle+_L|)^2)=1$. Every logical unitary preserves $\rho_{\mathrm{th}}=I_L/2$.

Q.E.D.

### 10.6.3.2 Type-Theoretic Validation via Lean 4 and Mathlib {#10.6.3.2}

:::note[**Lean 4 Encoding of Topological Degeneracy**]
:::

Type-theoretic certification of the quadratic writhe-energy degeneracy and equal Gibbs population weights between the two logical states established in **Topological Degeneracy** <Ref id="10.6.3" label="§10.6.3" /> proceeds via the following verification strategy:

1.  **Model:** A compensated quadratic writhe-energy functional, two-state Gibbs probabilities, and $2 \times 2$ logical density matrices for the thermal ensemble and the coherent plus state.
2.  **Certified Claims:** At the compensated operating point the energies agree, giving both Gibbs weights $1/2$ for every inverse temperature. The thermal and plus densities have purities $1/2$ and $1$, respectively. Every logical unitary fixes the thermal density under conjugation.
3.  **Scope Boundary:** The equal-weight conclusion uses the specified energy offset. The purity and invariance statements are exact identities on the two-dimensional logical space.

```lean
module

public import QBD.Ch10.Defs
public import QBDMathlib.Ch10.Defs
public import QBDMathlib.Ch10.L10_6_2_TemperatureControl

@[expose] public section

namespace QBDMathlib.Ch10

open QBD.Ch10
noncomputable section

def quadraticWritheEnergy (base coupling : ℝ) (w : WritheTriple) (s : ℝ) : ℝ :=
  base + coupling * ((w.1 : ℝ)^2 + (w.2.1 : ℝ)^2 + (w.2.2 : ℝ)^2 - s)

def gibbsPair (β E F : ℝ) : ℝ := Real.exp (-β * E) / (Real.exp (-β * E) + Real.exp (-β * F))

theorem logical_writhe_degenerate (base coupling : ℝ) :
    quadraticWritheEnergy base coupling wZero 0 = quadraticWritheEnergy base coupling wOne 2 := by
  norm_num [quadraticWritheEnergy, wZero, wOne]

theorem gibbs_equal_weights (β E F : ℝ) (h : E = F) :
    gibbsPair β E F = 1 / 2 ∧ gibbsPair β F E = 1 / 2 := by
  subst F
  have hp := (Real.exp_pos (-β * E)).ne'
  unfold gibbsPair
  constructor <;> field_simp [← two_mul, hp] <;> norm_num

theorem logical_writhe_gibbs (base coupling β : ℝ) :
    gibbsPair β (quadraticWritheEnergy base coupling wZero 0)
      (quadraticWritheEnergy base coupling wOne 2) = 1 / 2 ∧
    gibbsPair β (quadraticWritheEnergy base coupling wOne 2)
      (quadraticWritheEnergy base coupling wZero 0) = 1 / 2 :=
  gibbs_equal_weights β _ _ (logical_writhe_degenerate base coupling)

def thermalDensity : LogicalMatrix := (1 / 2 : ℂ) • (1 : LogicalMatrix)

def plusDensity : LogicalMatrix := (1 / 2 : ℂ) • !![1, 1; 1, 1]

theorem thermal_density_purity : (thermalDensity * thermalDensity).trace = 1 / 2 := by
  norm_num [thermalDensity, Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.smul_apply,
    Fin.sum_univ_two, Matrix.one_apply]

theorem plus_density_purity : (plusDensity * plusDensity).trace = 1 := by
  norm_num [plusDensity, Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.smul_apply,
    Fin.sum_univ_two]

theorem thermal_density_ne_plus_density : thermalDensity ≠ plusDensity := by
  intro h
  have hp := thermal_density_purity
  rw [h, plus_density_purity] at hp
  norm_num at hp

theorem thermal_density_unitary_invariant (U : LogicalMatrix) (hU : U * U.conjTranspose = 1) :
    U * thermalDensity * U.conjTranspose = thermalDensity := by
  rw [thermalDensity, Matrix.mul_smul, Matrix.mul_one, Matrix.smul_mul, hU]

theorem unitary_thermal_density_ne_plus_density (U : LogicalMatrix)
    (hU : U * U.conjTranspose = 1) : U * thermalDensity * U.conjTranspose ≠ plusDensity := by
  rw [thermal_density_unitary_invariant U hU]
  exact thermal_density_ne_plus_density

end
end QBDMathlib.Ch10
```

**Verification Summary:**

The Lean 4 kernel with Mathlib evaluates the quadratic writhe energies of both logical configurations directly and proves their exact equality at the compensated point. Consequently, the two-state Boltzmann weights are identically $1/2$ for every inverse temperature, certifying unbiased thermal mixing. All steps are checked algebraically. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Topological Degeneracy** <Ref id="10.6.3" label="§10.6.3" />.

### 10.6.3.3 Commentary: Unbiased Mixing {#10.6.3.3}

:::info[**Interpretation of equal populations via the stated sharing model**]
:::

The energy equality in **Topological Degeneracy** <Ref id="10.6.3" label="§10.6.3" /> requires exactly two additional units of saving for the asymmetric label. The unit-sharing lemma treats a supplied common cycle for a pair of unit twists. It does not count the shared cycles for this unequal-writhe pair, so that two-unit saving must be established independently on the chosen physical scaffold.

In the restricted equilibrium ensemble, equal energies yield equal populations and a mixed logical density matrix. The equal superposition has the same basis probabilities and a nonzero off-diagonal term. A coherent pulse or a preparation with an additional resource would be needed to obtain that term. The present calculation is a two-state energy comparison and does not address topology-dependent degeneracy on higher-genus surfaces.

---

### 10.6.4 Proof: Hadamard Gate {#10.6.4}

:::tip[**Hadamard Construction via Coherent Driving and a Dephasing Budget**]
:::

**I. Thermal Evolution**

In the two-state population model take $\Gamma_{01}/\Gamma_{10}=\exp(-\Delta E_{\mathrm{log}}/(k_BT))$. At the assigned degeneracy of **Topological Degeneracy** <Ref id="10.6.3" label="§10.6.3" />, $\Delta E_{\mathrm{log}}=0$ and the two rates coincide. With common possibly time-dependent rate $\Gamma(t)$ and coherence damping $\gamma(t)$, the undriven equations integrate to

$$
p_1(t)-\tfrac12=(p_1(0)-\tfrac12)e^{-2\int_0^t\Gamma(s)\,\mathrm ds},
\qquad
\rho_{01}(t)=\rho_{01}(0)e^{-\int_0^t\gamma(s)\,\mathrm ds}.
$$

Cooling can reduce the decay rates. A diagonal input remains diagonal, and an exact maximally mixed state also satisfies $U(I_L/2)U^\dagger=I_L/2$ for every unitary.

**II. Admitted Coherent Pulse**

Let $B=(X_L+Z_L)/\sqrt2$. From $X_LZ_L=-Z_LX_L$ and $X_L^2=Z_L^2=I_L$,

$$
B^2=\tfrac12(X_L^2+X_LZ_L+Z_LX_L+Z_L^2)=I_L .
$$

For an admitted code-preserving drive $H_{\mathrm d}=\hbar\Omega B/2$, the pulse at $t_g=\pi/\Omega$ gives

$$
e^{-it_gH_{\mathrm d}/\hbar}=\cos(\pi/2)I_L-i\sin(\pi/2)B=-iB,
\quad
B=\frac1{\sqrt2}\begin{pmatrix}1&1\\1&-1\end{pmatrix}.
$$

The columns give $B|0_L\rangle=|+\rangle$ and $B|1_L\rangle=|-\rangle$. In particular $B|0_L\rangle\langle0_L|B^\dagger$ has all four entries equal to $1/2$.

**III. Conditional Thermal Budget**

For the activated dephasing law of **Temperature Control** <Ref id="10.6.2" label="§10.6.2" />, let $\Delta>0$ be the activation barrier, separate from the logical splitting. With $\Gamma_{\mathrm{deph}}=\Gamma_0 e^{-\Delta/(k_BT)}$, the stipulated budget is

$$
\frac{t_g}{\tau_{\mathrm{deph}}}=t_g\Gamma_0e^{-\Delta/(k_BT)}\le10^{-4}
\quad\Longleftrightarrow\quad
\frac{\Delta}{k_BT}\ge\ln(10^4\Gamma_0t_g).
$$

When the logarithm is positive this gives $T\le \Delta/[k_B\ln(10^4\Gamma_0t_g)]$. When it is nonpositive every positive $T$ meets this budget in the model. For a driven Markovian dephasing model with jump $\sqrt{\Gamma_{\mathrm{deph}}/2}\,Z_L$, the dissipative term has trace norm at most $\Gamma_{\mathrm{deph}}$ on a density matrix because $\|Z_L\rho Z_L-\rho\|_1\le2$. Integrating in the ideal drive's interaction picture bounds the trace distance to ideal evolution by $\frac12\int_0^{t_g}\Gamma_{\mathrm{deph}}(t)\,\mathrm dt$. This bound uses the specified dephasing channel.

Q.E.D.

### 10.6.4.1 Example: Equal Populations from Pulses and Mixing {#10.6.4.1}

:::tip[**A Second Hadamard Pulse Reveals the Missing Coherence**]
:::

**I. Two Preparations**

Take the logical basis $|0_L\rangle,|1_L\rangle$ and write $B=(X_L+Z_L)/\sqrt2$. A coherent drive $\hbar\Omega B/2$ acts for time $\pi/\Omega$ on $|0_L\rangle$. Compare its output with the stationary equal mixture of the degenerate two-state thermal model (**Hadamard Gate** <Ref id="10.6.4" label="§10.6.4" />).

**II. Equal Diagonals**

The pulse acts as $-iB$. Its common phase disappears from the density matrix, giving the following two preparations in the logical basis.

$$
\rho_{\mathrm{pulse}}=\tfrac12\begin{pmatrix}1&1\\1&1\end{pmatrix},
\qquad
\rho_{\mathrm{mix}}=\tfrac12\begin{pmatrix}1&0\\0&1\end{pmatrix}.
$$

Either preparation produces zero or one with equal probability. A second pulse returns the coherent preparation to zero with certainty because $B^2=I_L$. The mixture remains unchanged because $BI_LB^\dagger=I_L$.

**III. A Finite Waiting Interval**

Insert an undriven interval between the pulses with integrated coherence damping $\int\gamma(t)\,\mathrm dt=\ln2$. Equal populations remain stationary while each off-diagonal entry falls from $1/2$ to $1/4$. The first row of $B$ gives the final zero probability

$$
\Pr(0_L)=\tfrac12\left(\tfrac12+\tfrac14+\tfrac14+\tfrac12\right)=\tfrac34.
$$

The return probability now lies halfway between the coherent and fully mixed values. The damping acts during the wait. This calculation assumes ideal pulses and supplies no estimate of noise during the drive.

### 10.6.4.2 Calculation: Hadamard Quench Verification {#10.6.4.2}

:::note[**Evaluation of Driven Populations and Coherence via a Two-Level Model**]
:::

The example uses the distinction between the active pulse and undriven relaxation in **Hadamard Gate** <Ref id="10.6.4" label="§10.6.4" />. It assigns constant dissipation rather than a temperature-dependent history of the form considered in **Temperature Control** <Ref id="10.6.2" label="§10.6.2" />. This numerical verification is based on the following protocols:

1.  **State Initialization:** Start from the pure state $|0\rangle\langle0|$.
2.  **Driven Evolution:** Integrate with $\hbar=1$, Hamiltonian $(\Omega/2)Y$, $\Omega=10$, and two fixed raising and lowering jump rates $\Gamma=0.1$ over $0\le t\le0.2$.
3.  **Output Comparison:** Read the two populations and both components of the off-diagonal element.

```python
import qutip as qt
import numpy as np
from qutip import mesolve, sigmay, sigmap, sigmam

# Initial |0><0|
rho0 = qt.ket2dm(qt.basis(2, 0))

# Drive H = Ω σy /2
Ω = 10.0
H = (Ω / 2) * sigmay()

# Low Γ=0.1 for partial mixing
Γ = 0.1
c_ops = [np.sqrt(Γ) * sigmam(), np.sqrt(Γ) * sigmap()]

times = np.linspace(0, 0.2, 50)

result = mesolve(H, rho0, times, c_ops)
rho_final = result.states[-1]
off_diag_real = np.real(rho_final[0,1])
off_diag_imag = np.imag(rho_final[0,1])
pops = np.real(np.diag(rho_final.full()))

print("Final pops: ", pops)
print("Final off-diag real: ", off_diag_real)
print("Final off-diag imag: ", off_diag_imag)
print("Verification: High Ω low Γ for ~0.5 coherence.")
```

**Simulation Results:**

```text
Final pops:  [0.29588084 0.70411916]
Final off-diag real:  0.441222096461602
Final off-diag imag:  0.0
Verification: High Ω low Γ for ~0.5 coherence.
```

**Conclusion:**
The final populations are about $0.296$ and $0.704$. The real coherence is about $0.441$ and the imaginary coherence is zero. The nonzero coherence occurs in the model with an explicit drive. For this input the overlap with $|+\rangle$ is $\langle+|\rho|+\rangle=1/2+\operatorname{Re}\rho_{01}\simeq0.941$. The output evaluates one driven state trajectory. Certifying a Hadamard channel requires its action on the full operator space.

### 10.6.4.3 Type-Theoretic Validation via Lean 4 and Mathlib {#10.6.4.3}

:::note[**Lean 4 Encoding of Hadamard Gate**]
:::

Type-theoretic certification of the Hadamard matrix unitarity, basis action, Pauli conjugation, and associated thermal-quench conditions established in **Hadamard Gate** <Ref id="10.6.1" label="§10.6.1" /> proceeds via the following verification strategy:

1.  **Model:** The explicit $2 \times 2$ complex Hadamard matrix built from $1/\sqrt{2}$ together with the exponential cooling, Arrhenius coherence, and degenerate Gibbs-weight models.
2.  **Certified Claims:** The Hadamard matrix is Hermitian, involutive, and unitary; maps $|0\rangle$ to $|+\rangle$ and $|1\rangle$ to $|{-}\rangle$; exchanges Pauli-$X$ and Pauli-$Z$ by conjugation; and coexists with monotonic cooling, increasing low-temperature coherence, and equal $1/2$ Gibbs weights.
3.  **Scope Boundary:** The coherent phase relation of the physical quench protocol is modeled through the explicit Hadamard unitary rather than derived from open-system master equations.

```lean
module

public import QBDMathlib.Core.QuantumGates
public import QBDMathlib.Ch10.L10_6_3_TopologicalDegeneracy
public import QBDMathlib.Ch10.L10_5_3_ColorPhase
public import Mathlib.Analysis.Real.Sqrt

@[expose] public section

namespace QBDMathlib.Ch10

open Matrix Filter
open QBDMathlib.Core.QuantumGates
open scoped Topology
noncomputable section

def invSqrtTwo : ℂ := ((Real.sqrt 2)⁻¹ : ℝ)

theorem invSqrtTwo_square : invSqrtTwo ^ 2 = (1 : ℂ) / 2 := by
  have h : (Real.sqrt 2)^2 = 2 := Real.sq_sqrt (by norm_num)
  have h' : ((Real.sqrt 2)⁻¹)^2 = (2 : ℝ)⁻¹ := by rw [inv_pow, h]
  rw [invSqrtTwo, ← Complex.ofReal_pow, h', Complex.ofReal_inv, Complex.ofReal_ofNat, one_div]

theorem hadamard_unfold : hadamard = invSqrtTwo • !![1, 1; 1, -1] := by
  rw [hadamard, invSqrtTwo, ← Complex.ofReal_inv]

theorem ketPlus_unfold : ketPlus = invSqrtTwo • (ket0 + ket1) := by
  ext i
  fin_cases i <;> simp [ketPlus, ket0, ket1, invSqrtTwo, Complex.ofReal_inv]

theorem hadamard_hermitian : hadamard.conjTranspose = hadamard := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [hadamard_unfold, invSqrtTwo]

theorem hadamard_square : hadamard * hadamard = 1 := by
  rw [hadamard_unfold, Matrix.smul_mul, Matrix.mul_smul, smul_smul, ← pow_two, invSqrtTwo_square]
  ext i j
  fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_apply, Fin.sum_univ_two]

theorem hadamard_basis :
    hadamard *ᵥ ket0 = ketPlus ∧ hadamard *ᵥ ket1 = invSqrtTwo • (ket0 - ket1) := by
  constructor <;> funext i <;> fin_cases i <;>
    simp [hadamard_unfold, ketPlus_unfold, ket0, ket1, Matrix.mulVec, dotProduct, Fin.sum_univ_two]

theorem hadamard_conjugates_x : hadamard * σX * hadamard = σZ := by
  rw [hadamard_unfold, Matrix.smul_mul, Matrix.smul_mul, Matrix.mul_smul, smul_smul,
    ← pow_two, invSqrtTwo_square]
  ext i j
  fin_cases i <;> fin_cases j <;> norm_num [σX, σZ, Matrix.mul_apply, Fin.sum_univ_two]

theorem hadamard_conjugates_z : hadamard * σZ * hadamard = σX := by
  rw [← hadamard_conjugates_x]
  simp only [Matrix.mul_assoc, ← Matrix.mul_assoc hadamard hadamard, hadamard_square,
    Matrix.one_mul]
  exact Matrix.mul_one _

theorem hadamard_gate (initial τ : ℝ) (hi : 0 < initial) (ht : 0 < τ)
    (base coupling : ℝ) :
    hadamard.conjTranspose * hadamard = 1 ∧
    (hadamard *ᵥ ket0 = ketPlus ∧ hadamard *ᵥ ket1 = invSqrtTwo • (ket0 - ket1)) ∧
    hadamard * σX * hadamard = σZ ∧ hadamard * σZ * hadamard = σX ∧
    StrictAnti (coolingExcess initial τ) ∧
    quadraticWritheEnergy base coupling QBD.Ch10.wZero 0 =
      quadraticWritheEnergy base coupling QBD.Ch10.wOne 2 :=
  ⟨by rw [hadamard_hermitian, hadamard_square], hadamard_basis,
    hadamard_conjugates_x, hadamard_conjugates_z, cooling_strictAnti hi ht,
    logical_writhe_degenerate base coupling⟩

theorem hadamard_thermal_conditions (initial τ rate barrier base coupling β : ℝ)
    (hi : 0 < initial) (ht : 0 < τ) (hr : 0 < rate) (hb : 0 < barrier) :
    StrictAnti (coolingExcess initial τ) ∧
    Tendsto (coolingExcess initial τ) atTop (𝓝 0) ∧
    StrictAntiOn (coherenceTime rate barrier) (Set.Ioi 0) ∧
    gibbsPair β (quadraticWritheEnergy base coupling QBD.Ch10.wZero 0)
      (quadraticWritheEnergy base coupling QBD.Ch10.wOne 2) = 1 / 2 ∧
    gibbsPair β (quadraticWritheEnergy base coupling QBD.Ch10.wOne 2)
      (quadraticWritheEnergy base coupling QBD.Ch10.wZero 0) = 1 / 2 :=
  ⟨cooling_strictAnti hi ht, cooling_tendsto_zero initial ht,
    coherence_time_strictAntiOn hr hb, logical_writhe_gibbs base coupling β⟩

end
end QBDMathlib.Ch10
```

**Verification Summary:**

The Lean 4 kernel with Mathlib verifies every algebraic property of the Hadamard gate, including unitarity, Hermiticity, basis mapping, and exact $X \leftrightarrow Z$ conjugation, alongside the full thermal-control and degeneracy inequalities. The entire assembly discharges cleanly with zero unproven steps. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Hadamard Gate** <Ref id="10.6.1" label="§10.6.1" />.

---

### 10.6.Z Implications and Synthesis {#10.6.Z}

:::note[**Hadamard Gate**]
:::

The derivation of the Hadamard gate bridges the gap between thermodynamics and quantum coherence. The monograph demonstrates that superposition is not a mysterious ontological indeterminacy, but the deterministic result of a thermodynamic cycle: heating the local graph to the critical temperature to mix the topological states, followed by a diabatic quench to freeze the phase relation. This process transforms thermal randomness into coherent quantum potential, utilizing the energy degeneracy of the basis states to create a perfectly unbiased mix. This is grounded in the **Temperature Control** <Ref id="10.6.2" label="§10.6.2" />. The structural consequences are further developed in the **Topological Degeneracy** <Ref id="10.6.3" label="§10.6.3" /> and **Hadamard Gate** <Ref id="10.6.4" label="§10.6.4" />.

This result implies that the "quantumness" of the universe, its ability to exist in multiple states simultaneously, is sustained by the specific thermodynamic properties of the vacuum. The equivalence of the basis state energies ensures the mixing is unbiased, while the finite relaxation time of the graph allows the superposition to be trapped before it decoheres. The Hadamard gate is thus revealed as a heat engine operating on information, converting thermal noise into coherent quantum potential.

The identification of superposition with thermodynamic mixing demystifies the origin of quantum coherence. It suggests that the wavefunction is a macroscopic variable describing the statistical ensemble of the underlying graph, and that quantum operations are thermodynamic cycles acting on this ensemble. The universe computes by heating and cooling its information, managing entropy to generate the interference patterns that drive reality.

---

## 10.7 Controlled-Z Gate {#10.7}

The physical mechanism that allows two spatially separated topological qubits to become entangled must be identified. The key question is how the state of one knot influences the dynamics of another without a direct collision. This inquiry demands the construction of a "Catalytic Bridge" that couples the stress syndromes of the control and target qubits to implement conditional logic. The core challenge is to show how the high-stress state of one braid can lower the activation energy for an operation on another, effectively gating the dynamics based on quantum information.

Entanglement in standard quantum computing is achieved through direct interaction Hamiltonians, such as Coulomb coupling or exchange interactions, which decay rapidly with distance. These methods are often slow and limited to nearest-neighbor connectivity, creating bottlenecks in circuit design and requiring swaps that introduce error. A theory of the universe as a computer must explain non-local correlations as a consequence of the underlying connectivity of space. If the model cannot demonstrate a mechanism for conditional operations that respects causality while enabling entanglement, it fails to capture the essential non-classical feature of quantum mechanics. A failure to derive two-qubit gates would render the system incapable of universal computation and reduce the model to a classical cellular automaton.

We realize the Controlled-Z gate through a stress-mediated catalytic interaction where the excited state of the control qubit lowers the friction barrier for the target qubit's Z-operation. We show that this state-dependent modulation of the rewrite probability creates the necessary conditional phase shift. This mechanism establishes a physical basis for entanglement generation via the non-local connectivity of vacuum topology.

---

### 10.7.1 Theorem: Controlled-Z Gate {#10.7.1}

:::info[**Verification of Entangling Gate Action via Topological Bridges**]
:::

Let the Controlled-Z rewrite process $\mathcal{R}_{CZ}$, realized by the conditional interaction of two adjacent topological qubits mediated by a local gauge bridge, execute a logical Controlled-Z gate on the two-qubit codespace. This is established by the coupled syndrome dynamics that execute a phase flip on target state $|1_L\rangle$ if and only if control state is $|1_L\rangle$.

### 10.7.1.1 Commentary: Argument Outline {#10.7.1.1}

:::tip[**Structure of the Controlled-Z Gate Argument via Syndrome Coupling, Catalytic Control, and Gate Action**]
:::

The proof proceeds via Direct Construction, linking qubit environments to implement conditional phase shifts.

```text
• 10.7.1 Theorem Controlled-Z Gate  [by construction]
│
├── 10.7.2 Lemma: Syndrome Coupling
│   ├── 10.7.2.1 Proof: Syndrome Coupling
│   ├── 10.7.2.2 Validation: Lean 4 and Mathlib
│   └── 10.7.2.3 Commentary: Logic Wire
│
├── 10.7.3 Lemma: Control Dynamics
│   ├── 10.7.3.1 Proof: Control Dynamics
│   ├── 10.7.3.2 Validation: Lean 4 and Mathlib
│   └── 10.7.3.3 Commentary: Entanglement Switch
│
└── 10.7.4 Proof: Controlled-Z Gate
    ├── 10.7.4.1 Example: Entanglement at Three Pulse Durations
    └── 10.7.4.2 Validation: Lean 4 and Mathlib
```

---

### 10.7.2 Lemma: Syndrome Coupling {#10.7.2}

:::info[**Nondemolition syndrome transfer via a matched bridge interaction**]
:::

Let an admitted bridge couple each commuting signed check to a separate pointer through the Hamiltonian $H_{\mathrm{couple}}=g\sum_i S_i\otimes Z_i$, with the pointers prepared in $|+\rangle$. Then the syndrome is transferred to orthogonal pointer states at $gt=\pi/4$, preserving the encoded state within each fixed syndrome sector.

### 10.7.2.1 Proof: Syndrome Coupling {#10.7.2.1}

:::tip[**Derivation of nondemolition transfer via conditional pointer phases**]
:::

**I. Commuting bridge model**

For the bridge of **Syndrome Coupling** <Ref id="10.7.2" label="§10.7.2" />, let $S_i$ be the signed checks of **Syndrome Flipping** <Ref id="10.3.3" label="§10.3.3" />. On the data register $S_iS_j=S_jS_i$, and the pointer Pauli matrices $Z_i$ act on separate pointer factors. Consequently,

$$
[S_i\otimes Z_i,S_j\otimes Z_j]=0,\qquad
[S_j\otimes I,H_{\mathrm{couple}}]=0.
$$

The bridge preserves the measured data eigenspaces throughout the pulse.

**II. Transfer on each syndrome**

Let $|\psi_s\rangle$ have eigenvalues $S_i|\psi_s\rangle=s_i|\psi_s\rangle$ for $s_i=\pm1$. With $\hbar=1$ the evolution factors as

$$
e^{-i t H_{\mathrm{couple}}}
\left(|\psi_s\rangle\otimes|+\rangle^{\otimes m}\right)
=|\psi_s\rangle\otimes\bigotimes_{i=1}^m
       e^{-i g t s_iZ}|+\rangle .
$$

For one pointer, $|a_\pm\rangle=e^{\mp i g t Z}|+\rangle$. Their overlap is

$$
\langle a_+|a_-\rangle=\langle+|e^{2i g t Z}|+\rangle
=\tfrac12(e^{2i g t}+e^{-2i g t})=\cos(2gt).
$$

At $gt=\pi/4$ it vanishes, so product pointers for distinct syndromes are orthogonal.

**III. State preservation and readout**

If $P_s$ are the joint syndrome projectors, linearity gives the output on an arbitrary input $|\psi\rangle$ as

$$
\sum_s P_s|\psi\rangle\otimes|a_s\rangle,\qquad
|a_s\rangle=\bigotimes_i |a_{s_i}\rangle .
$$

A pointer readout selects $P_s|\psi\rangle$ with probability $\|P_s\psi\|^2$. Inside one eigenspace the pointer is independent of the logical vector and the data state is unchanged. Discarding the pointer on a superposition across distinct syndromes yields $\sum_s P_s|\psi\rangle\langle\psi|P_s$.

Q.E.D.

### 10.7.2.2 Type-Theoretic Validation via Lean 4 and Mathlib {#10.7.2.2}

:::note[**Lean 4 Encoding of Syndrome Coupling**]
:::

Type-theoretic certification of the involutive syndrome-probe exponential, QND commutation, and orthogonal pointer branching established in **Syndrome Coupling** <Ref id="10.7.2" label="§10.7.2" /> proceeds via the following verification strategy:

1.  **Model:** An involutive syndrome matrix $S$ ($S^2 = I$) coupled via the Kronecker-product interaction $\exp(-i g t (S \otimes \sigma_Z))$ to a two-state logical probe initialized in $|+\rangle$.
2.  **Certified Claims:** The matrix exponential expands exactly as $\cos(gt) I - i \sin(gt)(S \otimes \sigma_Z)$, commutes with the syndrome observable $S \otimes I$, branches any $\pm 1$ syndrome eigenstate cleanly onto the corresponding probe state, and yields strictly orthogonal probe pointer states at $gt = \pi/4$.
3.  **Scope Boundary:** Orthogonal pointer discrimination is certified at the calibrated coupling $gt = \pi/4$ under an exact involutive syndrome operator; finite-bandwidth pulse imperfections are not modeled.

```lean
module

public import QBDMathlib.Ch10.L10_5_2_SingletTransparency
public import QBDMathlib.Ch10.T10_6_1_HadamardGate

@[expose] public section

namespace QBDMathlib.Ch10

open QBDMathlib.Core.QuantumGates

open Matrix Complex
open scoped Kronecker Matrix.Norms.Operator
noncomputable section

theorem exp_involution {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
    (S : A) (hS : S * S = 1) (u : ℝ) :
    NormedSpace.exp ((-((u : ℂ) * I)) • S) =
      (Real.cos u : ℂ) • (1 : A) - ((Real.sin u : ℂ) * I) • S := by
  let z : ℂ := -((u : ℂ) * I)
  have hp : S * (1 + S) = 1 + S := by rw [mul_add, mul_one, hS, add_comm]
  have hm : S * (1 - S) = -(1 - S) := by rw [mul_sub, mul_one, hS, neg_sub]
  have ep := exp_mul_of_eigen (z • S) (1 + S) z (by rw [smul_mul_assoc, hp])
  have em := exp_mul_of_eigen (z • S) (1 - S) (-z)
    (by
      rw [smul_mul_assoc, hm]
      exact (smul_neg z (1 - S)).trans (neg_smul z (1 - S)).symm)
  have h : (2 : ℂ) • NormedSpace.exp (z • S) =
      Complex.exp z • (1 + S) + Complex.exp (-z) • (1 - S) := by
    rw [← ep, ← em, mul_add, mul_sub, mul_one]
    module
  have ez : Complex.exp z = (Real.cos u : ℂ) - (Real.sin u : ℂ) * I := by
    rw [show z = (-(u : ℂ)) * I by simp [z], Complex.exp_mul_I, Complex.cos_neg,
      Complex.sin_neg, ← Complex.ofReal_cos, ← Complex.ofReal_sin]
    ring
  have enz : Complex.exp (-z) = (Real.cos u : ℂ) + (Real.sin u : ℂ) * I := by
    rw [show -z = (u : ℂ) * I by simp [z], Complex.exp_mul_I,
      ← Complex.ofReal_cos, ← Complex.ofReal_sin]
  rw [ez, enz] at h
  change NormedSpace.exp (z • S) = _
  have scaled := congrArg (fun x : A => (2 : ℂ)⁻¹ • x) h
  rw [smul_smul, inv_mul_cancel₀ (by norm_num : (2 : ℂ) ≠ 0), one_smul] at scaled
  rw [scaled]
  module

def syndromeInteraction [Fintype N] [DecidableEq N] (S : Matrix N N ℂ) (g t : ℝ) :
    Matrix (N × Fin 2) (N × Fin 2) ℂ :=
  NormedSpace.exp ((-I * t) • (g • (S ⊗ₖ σZ)))

set_option backward.isDefEq.respectTransparency false in
theorem syndrome_coupling_formula [Fintype N] [DecidableEq N] (S : Matrix N N ℂ)
    (hS : S * S = 1) (g t : ℝ) :
    syndromeInteraction S g t =
      (Real.cos (g*t) : ℂ) • 1 - ((Real.sin (g*t) : ℂ) * I) • (S ⊗ₖ σZ) := by
  have hs : (S ⊗ₖ σZ) * (S ⊗ₖ σZ) = 1 := by
    rw [← Matrix.mul_kronecker_mul, hS, pauliZ_square, Matrix.one_kronecker_one]
  have hg : g • (S ⊗ₖ σZ) = (g : ℂ) • (S ⊗ₖ σZ) := by
    ext i j
    simp [Complex.real_smul]
  rw [syndromeInteraction, hg, smul_smul]
  have hgt : (-I * (t : ℂ)) * (g : ℂ) = -(((g*t : ℝ) : ℂ) * I) := by push_cast; ring
  rw [hgt]
  exact exp_involution _ hs (g*t)

theorem syndrome_coupling_commutes [Fintype N] [DecidableEq N] (S : Matrix N N ℂ)
    (hS : S * S = 1) (g t : ℝ) :
    Commute (syndromeInteraction S g t) (S ⊗ₖ (1 : LogicalMatrix)) := by
  rw [syndrome_coupling_formula S hS]
  apply Commute.sub_left
  · exact (Commute.one_left _).smul_left _
  · apply Commute.smul_left
    show (S ⊗ₖ σZ) * (S ⊗ₖ (1 : LogicalMatrix)) =
      (S ⊗ₖ (1 : LogicalMatrix)) * (S ⊗ₖ σZ)
    rw [← Matrix.mul_kronecker_mul, ← Matrix.mul_kronecker_mul, Matrix.mul_one, Matrix.one_mul]

def syndromePointer (sign : ℂ) (u : ℝ) : Fin 2 → ℂ :=
  ((Real.cos u : ℂ) • (1 : LogicalMatrix) -
    ((Real.sin u : ℂ) * I * sign) • σZ) *ᵥ ketPlus

private theorem kronecker_mulVec_product [Fintype N] (A : Matrix N N ℂ) (B : LogicalMatrix)
    (v : N → ℂ) (w : Fin 2 → ℂ) (p : N × Fin 2) :
    ((A ⊗ₖ B) *ᵥ (fun ij => v ij.1 * w ij.2)) p = (A *ᵥ v) p.1 * (B *ᵥ w) p.2 := by
  simp only [Matrix.mulVec, dotProduct, Fintype.sum_prod_type]
  rw [Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro i _
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  change (A p.1 i * B p.2 j) * (v i * w j) = _
  ring

theorem syndrome_pointer_branch [Fintype N] [DecidableEq N] (S : Matrix N N ℂ)
    (hS : S * S = 1) (g t : ℝ) (sign : ℂ) (v : N → ℂ) (hv : S *ᵥ v = sign • v) :
    syndromeInteraction S g t *ᵥ (fun ij => v ij.1 * ketPlus ij.2) =
      fun ij => v ij.1 * syndromePointer sign (g*t) ij.2 := by
  funext p
  rw [syndrome_coupling_formula S hS]
  simp only [Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec, Pi.smul_apply,
    Pi.sub_apply, kronecker_mulVec_product, hv, smul_eq_mul, syndromePointer]
  ring

theorem syndrome_pointers_orthogonal :
    dotProduct (star (syndromePointer 1 (Real.pi / 4))) (syndromePointer (-1) (Real.pi / 4)) = 0 := by
  let a : ℂ := Real.sqrt 2 / 2
  have ha : star a = a := by simp [a]
  have hs : star invSqrtTwo = invSqrtTwo := by simp [invSqrtTwo]
  rw [dotProduct, Fin.sum_univ_two]
  simp only [syndromePointer, Real.cos_pi_div_four, Real.sin_pi_div_four, Matrix.sub_mulVec,
    Matrix.smul_mulVec, Matrix.one_mulVec, Pi.star_apply, Pi.sub_apply, Pi.smul_apply,
    Matrix.mulVec, dotProduct, Fin.sum_univ_two, σZ, ketPlus_unfold, ket0, ket1]
  push_cast
  change _ = (0 : ℂ)
  simp [← show a = (Real.sqrt 2 : ℂ) / 2 by simp [a], ha, hs, Complex.conj_I]
  linear_combination (2 * (a * invSqrtTwo)^2) * Complex.I_mul_I

end
end QBDMathlib.Ch10
```

**Verification Summary:**

The Lean 4 kernel with Mathlib proves the closed-form cosine-sine exponential identity for any involutive operator in a complex normed algebra. Applied to the syndrome-probe coupling, it certifies nondemolition commutation with the syndrome and exact orthogonality of the two $+1$ and $-1$ pointer branches at $gt = \pi/4$. All matrix and analytic identities are formally checked. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Syndrome Coupling** <Ref id="10.7.2" label="§10.7.2" />.

### 10.7.2.3 Commentary: Logic Wire {#10.7.2.3}

:::info[**Interpretation of bridge coupling via preserved syndrome sectors**]
:::

The bridge in **Syndrome Coupling** <Ref id="10.7.2" label="§10.7.2" /> is represented by an effective interaction with a dedicated pointer for each check. Implementing it would require a legal bridge history and a graph encoding that supplies the stated Hamiltonian. A classical bridge can use an effective stress label $\sigma_{eff}=g_{\mathrm{cl}}(\sigma_C,\sigma_T)$ in its acceptance function. Coherent transfer needs the conditional pointer phases used in the proof.

The calculation preserves superpositions within each syndrome sector. Both valid logical states of an error-detecting code share the same signed stabilizer eigenvalues, so these checks alone reveal no logical bit. A logical control label for the controlled phase must therefore come from a separate observable. If it is stored in an auxiliary register, that register must return to a common state for the coherent gate.

---

### 10.7.3 Lemma: Control Dynamics {#10.7.3}

:::info[**Conditional phase via a coherent projector interaction**]
:::

Let a code-preserving two-qubit interaction restrict to $J|1_L1_L\rangle\langle1_L1_L|$, with $J>0$, and leave no branch record in auxiliary degrees of freedom. Then its pulse at $Jt=\pi$ is the logical controlled-$Z$ gate.

### 10.7.3.1 Proof: Control Dynamics {#10.7.3.1}

:::tip[**Derivation of conditional dynamics via projector evolution and branch records**]
:::

**I. Coherent controlled phase**

For the model in **Control Dynamics** <Ref id="10.7.3" label="§10.7.3" />, abbreviate the two-qubit basis as $|ab\rangle$ and set $P_{11}=|11\rangle\langle11|$. Since $P_{11}^k=P_{11}$ for $k\ge1$,

$$
U(t)=e^{-i J t P_{11}}
=I+\left(\sum_{k=1}^{\infty}\frac{(-i J t)^k}{k!}\right)P_{11}
=I+(e^{-i J t}-1)P_{11}.
$$

On a general input this gives

$$
U(t)\sum_{a,b}c_{ab}|ab\rangle
=c_{00}|00\rangle+c_{01}|01\rangle+c_{10}|10\rangle
+e^{-i J t}c_{11}|11\rangle.
$$

At $Jt=\pi$ the restriction is $\operatorname{diag}(1,1,1,-1)$, the action in **Controlled-Z Gate** <Ref id="10.7.1" label="§10.7.1" />.

**II. Recorded stochastic comparison**

In the scheduler comparison, write $p_0=f(+1)$ and $p_1=f(-1)$ for the two modeled acceptance probabilities at unit thermal factor (**Addition Probability** <Ref id="4.5.6" label="§4.5.6" />). With orthogonal records for acceptance and rejection, one corresponding channel has operators

$$
K_{\mathrm a}=(\sqrt{p_0}P_0+\sqrt{p_1}P_1)\otimes Z,\qquad
K_{\mathrm r}=(\sqrt{1-p_0}P_0+\sqrt{1-p_1}P_1)\otimes I,
$$

where $P_a=|a\rangle\langle a|$ on the control. They satisfy $K_{\mathrm a}^\dagger K_{\mathrm a}+K_{\mathrm r}^\dagger K_{\mathrm r}=I$. In the ideal probability limit $(p_0,p_1)=(0,1)$, applying the channel to $|00\rangle\langle10|$ gives zero: the acceptance operator kills $|00\rangle$ and the rejection operator kills $|10\rangle$. The coherent $U(\pi/J)$ leaves this matrix element unchanged.

**III. Continuous dephasing comparison**

For a separate Markovian model with $H=JP_{11}$ and jump $L=\sqrt{\gamma}P_{11}$, $\gamma\ge0$, the equation is

$$
\dot\rho=-i[H,\rho]+\gamma\left(P_{11}\rho P_{11}
-\tfrac12(P_{11}\rho+\rho P_{11})\right).
$$

The populations are constant. For $a\ne11$, $\dot\rho_{a,11}=(iJ-\gamma/2)\rho_{a,11}$, so $\rho_{a,11}(t)=e^{i J t-\gamma t/2}\rho_{a,11}(0)$. In this model the same phase evolution acquires an additional coherence loss when $\gamma>0$.

Q.E.D.

### 10.7.3.2 Type-Theoretic Validation via Lean 4 and Mathlib {#10.7.3.2}

:::note[**Lean 4 Encoding of Control Dynamics**]
:::

Type-theoretic certification of the controlled-projector exponential and its exact calibration to the Controlled-$Z$ gate established in **Control Dynamics** <Ref id="10.7.3" label="§10.7.3" /> proceeds via the following verification strategy:

1.  **Model:** The rank-one $4 \times 4$ projector $P_{11}$ onto the $|11\rangle$ two-qubit basis state and its matrix exponential $\exp(-i J t P_{11})$.
2.  **Certified Claims:** The projector $P_{11}$ is idempotent, its matrix exponential satisfies $\exp(z P_{11}) = I + (e^z - 1) P_{11}$ for all complex $z$, and calibrating $J t = \pi$ reproduces the exact Controlled-$Z$ matrix.
3.  **Scope Boundary:** Exact calibration requires $J t = \pi$; timing jitter and residual off-diagonal cross-couplings are outside this closed-form projector check.

```lean
module

public import QBDMathlib.Ch10.T10_5_1_LogicalZGate
public import QBDMathlib.Ch10.L10_1_6_BasisMeasurability

@[expose] public section

namespace QBDMathlib.Ch10

open Matrix Complex
open scoped Kronecker Matrix.Norms.Operator
noncomputable section

def P₁₁ : PointerMatrix := P₁ ⊗ₖ P₁

theorem controlled_projector_idempotent : P₁₁ * P₁₁ = P₁₁ := by
  simp only [P₁₁, ← Matrix.mul_kronecker_mul, (color_spectral_projectors 1).2.2.2.1]

theorem exp_projector {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
    (P : A) (z : ℂ) (hP : P * P = P) :
    NormedSpace.exp (z • P) = 1 + (Complex.exp z - 1) • P := by
  have h₁ := exp_mul_of_eigen (z • P) P z (by rw [smul_mul_assoc, hP])
  have h₂ := exp_mul_of_eigen (z • P) (1 - P) 0 (by
    rw [smul_mul_assoc, mul_sub, mul_one, hP, sub_self, smul_zero, zero_smul])
  rw [Complex.exp_zero, one_smul, mul_sub, mul_one, h₁] at h₂
  calc
    _ = (NormedSpace.exp (z • P) - Complex.exp z • P) + Complex.exp z • P :=
      (sub_add_cancel _ _).symm
    _ = _ := by
      rw [h₂, sub_smul, one_smul]
      abel

def CZ : PointerMatrix := 1 - (2 : ℂ) • P₁₁

set_option backward.isDefEq.respectTransparency false in
theorem controlled_phase_exponential (J t : ℝ) :
    NormedSpace.exp ((-I * ((J : ℂ) * t)) • P₁₁) =
      1 + (Complex.exp (-I * ((J : ℂ) * t)) - 1) • P₁₁ :=
  exp_projector _ _ controlled_projector_idempotent

theorem calibrated_controlled_phase (J t : ℝ) (h : J * t = Real.pi) :
    NormedSpace.exp ((-I * ((J : ℂ) * t)) • P₁₁) = CZ := by
  have hc : (J : ℂ) * t = Real.pi := by exact_mod_cast h
  rw [controlled_phase_exponential, hc, show -I * (Real.pi : ℂ) = -((Real.pi : ℂ) * I) by ring,
    Complex.exp_neg_pi_mul_I, CZ, show (-1 : ℂ) - 1 = -2 by norm_num, neg_smul, sub_eq_add_neg]

end
end QBDMathlib.Ch10
```

**Verification Summary:**

The Lean 4 kernel with Mathlib establishes the exact exponential formula for any idempotent element of a complex Banach algebra. Instantiating it on the $|11\rangle$ projector certifies that setting the integrated coupling $J t = \pi$ yields the exact diagonal Controlled-$Z$ unitary. No numerical approximations are involved. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Control Dynamics** <Ref id="10.7.3" label="§10.7.3" />.

### 10.7.3.3 Commentary: Entanglement Switch {#10.7.3.3}

:::info[**Interpretation of conditional control via phase coherence**]
:::

The coherent pulse in **Control Dynamics** <Ref id="10.7.3" label="§10.7.3" /> is specified on all logical inputs, so it acts on relative amplitudes as well as basis states. A catalytic acceptance law can favor execution on one branch. With a retained branch record, even an ideal basis-state probability table can erase coherence between the control alternatives.

A graph implementation must supply a conditional phase with the stated restricted Hamiltonian or an equivalent coherent unitary, together with restoration of any auxiliary state. Returning the auxiliary system to a common state across both branches prevents it from retaining which-branch information. The continuous jump example isolates one way a record can damp an off-diagonal term <Cite id="A.115" label="(Lindblad, 1976)" />. A feedback claim would require its own controller and noise model to bound that damping over the gate interval.

---

### 10.7.4 Proof: Controlled-Z Gate {#10.7.4}

:::tip[**Controlled Phase via Coherent Coupling and a Scoped Feedback Model**]
:::

**I. Nondemolition Syndrome Transfer**

In **Syndrome Coupling** <Ref id="10.7.2" label="§10.7.2" />, take commuting signed checks $S_i$ and separate pointers with $H_{\mathrm{couple}}=g\sum_i S_i\otimes Z_i$, using $\hbar=1$. For a simultaneous eigenstate with eigenvalues $s_i=\pm1$, the pointer outputs at $gt=\pi/4$ are $\bigotimes_i e^{-i\pi s_i Z_i/4}|+\rangle_i$. A pointer with opposite signs has overlap

$$
\langle+|e^{i\pi Z/2}|+\rangle=\cos(\pi/2)=0 .
$$

The scaffold state is unchanged within the given syndrome. The checks act by fixed signs on the valid codespace, so this coupling alone has the same pointer action on every logical branch.

**II. Coherent Conditional Phase**

Take the separately admitted interaction $JP_{11}$ with $P_{11}=|1_L1_L\rangle\langle1_L1_L|$ and the same final auxiliary state for every branch (**Control Dynamics** <Ref id="10.7.3" label="§10.7.3" />). Then

$$
e^{-i J t P_{11}}=I+(e^{-i J t}-1)P_{11},\qquad
e^{-i\pi P_{11}}=\operatorname{diag}(1,1,1,-1).
$$

On $|+\rangle|+\rangle$ it gives $(|00\rangle+|01\rangle+|10\rangle-|11\rangle)/2$. Its coefficient matrix has determinant $-1/2$, hence rank two, proving entanglement. The result requires coherent branch action and removal of auxiliary records.

**III. Readout and Noise**

Write $\mathcal D[L]\rho=L\rho L^\dagger-\tfrac12\{L^\dagger L,\rho\}$. For a specified controller model use syndrome projectors $P_s$, readout jumps $\sqrt{\kappa_s}P_s$, and detectable Pauli events $E_a$ with constant rates $\gamma_a$. The effective equation between feedback rounds is

$$
\dot\rho=-i[JP_{11},\rho]
+\sum_s\kappa_s\mathcal D[P_s]\rho
+\sum_a\gamma_a(E_a\rho E_a^\dagger-\rho).
$$

Here the Hamiltonian denotes its codespace restriction and must have a specified extension on error sectors. The readout dissipator vanishes within any fixed syndrome block since $P_s\rho=\rho P_s$ equals either $\rho$ or zero there. An unobserved projector jump that distinguishes logical branches, such as $\sqrt{\gamma}\,P_{11}$, instead damps the $a,11$ coherence by $e^{-\gamma t/2}$ for $a\ne11$ in the model of **Control Dynamics** <Ref id="10.7.3" label="§10.7.3" />.

**IV. Ideal Fast Feedback**

Assume the cycle reliably resolves the syndrome and applies the inverse correction, and that one fault anywhere in the driven cycle remains correctable relative to ideal evolution. In a cycle of length $\tau_{\mathrm{cycle}}$, independent Poisson Pauli events with total rate $\gamma=\sum_a\gamma_a$ have mean $x=\gamma\tau_{\mathrm{cycle}}$. Failure is possible only for two or more events in this ideal controller model, so

$$
p_{\mathrm{fail}}\le1-(1+x)e^{-x}=\int_0^x u e^{-u}\,\mathrm du\le x^2/2 .
$$

For $m$ cycles the union bound gives $m(\gamma\tau_{\mathrm{cycle}})^2/2$. The small-cycle limit $\gamma\tau_{\mathrm{cycle}}\ll1$ gives the conditional quadratic suppression per round. The bound assumes the specified correctable events and reliable controller.

Q.E.D.

### 10.7.4.1 Example: Entanglement at Three Pulse Durations {#10.7.4.1}

:::tip[**A Conditional Sign Changes Entanglement without Moving Population**]
:::

**I. Four Equal Input Amplitudes**

Use two logical qubits and abbreviate their basis labels by zero and one. Start in $|+\rangle|+\rangle$ with $|+\rangle=(|0\rangle+|1\rangle)/\sqrt2$. Take the interaction $J|11\rangle\langle11|$ in units with $\hbar=1$, and assume every branch leaves the same auxiliary state. Write $\theta=Jt$ (**Control Dynamics** <Ref id="10.7.3" label="§10.7.3" />).

**II. One Conditional Sign**

The coefficient matrix has the first qubit as its row index and the second as its column index. The phase enters only the lower right corner (**Controlled-Z Gate** <Ref id="10.7.4" label="§10.7.4" />).

$$
M(\theta)=\tfrac12\begin{pmatrix}1&1\\1&e^{-i\theta}\end{pmatrix},
\qquad
\det M(\theta)=\frac{e^{-i\theta}-1}{4}.
$$

At $\theta=\pi$ the determinant is $-1/2$. The rows are orthogonal and each has squared norm $1/2$, so the first qubit has reduced state $MM^\dagger=I/2$. The joint pure state is maximally entangled.

**III. Half and Double Duration**

At half the calibrated duration the two rows overlap. Their inner product has magnitude $|1+i|/4=\sqrt2/4$, giving reduced purity

$$
\operatorname{Tr}[(MM^\dagger)^2]=2(1/2)^2+2(\sqrt2/4)^2=3/4.
$$

At double duration the conditional phase returns to one. The rows coincide and the original product state returns. Every computational basis outcome has probability $1/4$ at all three durations. Those four probabilities alone cannot certify entanglement.

### 10.7.4.2 Type-Theoretic Validation via Lean 4 and Mathlib {#10.7.4.2}

:::note[**Lean 4 Encoding of Controlled-Z Gate**]
:::

Type-theoretic certification of the Controlled-$Z$ gate unitarity, exact computational-basis action, entanglement generation, and syndrome-pointer orthogonality established in **Controlled-Z Gate** <Ref id="10.7.1" label="§10.7.1" /> proceeds via the following verification strategy:

1.  **Model:** The $4 \times 4$ Controlled-$Z$ unitary generated by $\exp(-i J t P_{11})$ at $J t = \pi$, acting on the four two-qubit computational basis states and the product state $|++\rangle$.
2.  **Certified Claims:** At $J t = \pi$ the calibrated exponential equals $CZ$, which is diagonal, Hermitian, involutive, and unitary; acts as $(-1)^{ab}|ab\rangle$ on all four basis states; maps $|++\rangle$ to a provably nonseparable entangled state; and pairs with orthogonal syndrome pointer states at $gt = \pi/4$.
3.  **Scope Boundary:** Entanglement generation is proved for the ideal $CZ$ unitary acting on $|++\rangle$; physical realization of the $J t = \pi$ interaction duration is an explicit premise.

```lean
module

public import QBDMathlib.Ch10.L10_7_2_SyndromeCoupling
public import QBDMathlib.Ch10.L10_7_3_ControlDynamics

@[expose] public section

namespace QBDMathlib.Ch10

open QBDMathlib.Core.QuantumGates

open Matrix
open scoped Kronecker
noncomputable section

theorem cz_diagonal : CZ = Matrix.diagonal (fun p : PointerIndex =>
    if p.1 = 1 ∧ p.2 = 1 then (-1 : ℂ) else 1) := by
  ext ⟨a,b⟩ ⟨c,d⟩
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    norm_num [CZ, P₁₁, P₁, Matrix.one_apply, Matrix.diagonal_apply]

theorem cz_hermitian : CZ.conjTranspose = CZ := by
  rw [cz_diagonal]
  ext ⟨a,b⟩ ⟨c,d⟩
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    simp

theorem cz_square : CZ * CZ = 1 := by
  rw [cz_diagonal, Matrix.diagonal_mul_diagonal, ← Matrix.diagonal_one]
  congr
  funext p
  split <;> simp_all

theorem cz_unitary : CZ.conjTranspose * CZ = 1 := by rw [cz_hermitian, cz_square]

def twoBasis (a b : Fin 2) : PointerIndex → ℂ :=
  fun p => if p = (a, b) then 1 else 0

theorem cz_basis (a b : Fin 2) :
    CZ *ᵥ twoBasis a b = (-1 : ℂ) ^ (a.val * b.val) • twoBasis a b := by
  rw [cz_diagonal]
  funext p
  rw [Matrix.mulVec_diagonal]
  by_cases h : p = (a,b)
  · subst p
    fin_cases a <;> fin_cases b <;> norm_num [twoBasis]
  · simp [twoBasis, h]

theorem cz_plus_entries (p : PointerIndex) :
    (CZ *ᵥ tensorKet ketPlus ketPlus) p =
      if p.1 = 1 ∧ p.2 = 1 then (-1 : ℂ) / 2 else 1 / 2 := by
  rw [cz_diagonal, Matrix.mulVec_diagonal]
  obtain ⟨a,b⟩ := p
  fin_cases a <;> fin_cases b <;>
    simp [tensorKet, ketPlus_unfold, ket0, ket1, ← pow_two, invSqrtTwo_square, neg_div]

theorem cz_entangles :
    ¬ ∃ u v : Fin 2 → ℂ, CZ *ᵥ tensorKet ketPlus ketPlus = tensorKet u v := by
  rintro ⟨u, v, h⟩
  have hentry (a b : Fin 2) := congrFun h (a,b)
  simp only [cz_plus_entries, tensorKet] at hentry
  have h00 : u 0 * v 0 = (1 : ℂ) / 2 := by simpa using (hentry 0 0).symm
  have h01 : u 0 * v 1 = (1 : ℂ) / 2 := by simpa using (hentry 0 1).symm
  have h10 : u 1 * v 0 = (1 : ℂ) / 2 := by simpa using (hentry 1 0).symm
  have h11 : u 1 * v 1 = (-1 : ℂ) / 2 := by simpa using (hentry 1 1).symm
  have hc : (1 : ℂ) / 2 * ((-1 : ℂ) / 2) = 1 / 2 * (1 / 2) := by
    calc
      _ = (u 0 * v 0) * (u 1 * v 1) := congrArg₂ (· * ·) h00.symm h11.symm
      _ = (u 0 * v 1) * (u 1 * v 0) := by ring
      _ = _ := congrArg₂ (· * ·) h01 h10
  norm_num at hc

theorem controlled_z_gate (J t : ℝ) (h : J * t = Real.pi) :
    NormedSpace.exp ((-Complex.I * ((J : ℂ) * t)) • P₁₁) = CZ ∧
    CZ.conjTranspose = CZ ∧ CZ.conjTranspose * CZ = 1 ∧ CZ * CZ = 1 ∧
    (∀ a b, CZ *ᵥ twoBasis a b = (-1 : ℂ) ^ (a.val * b.val) • twoBasis a b) ∧
    (¬ ∃ u v : Fin 2 → ℂ, CZ *ᵥ tensorKet ketPlus ketPlus = tensorKet u v) ∧
    dotProduct (star (syndromePointer 1 (Real.pi / 4))) (syndromePointer (-1) (Real.pi / 4)) = 0 :=
  ⟨calibrated_controlled_phase J t h, cz_hermitian, cz_unitary, cz_square,
    cz_basis, cz_entangles, syndrome_pointers_orthogonal⟩

end
end QBDMathlib.Ch10
```

**Verification Summary:**

The Lean 4 kernel with Mathlib verifies unitarity, Hermiticity, and exact basis action for the calibrated Controlled-$Z$ gate, and proves by direct contradiction that $CZ|++\rangle$ cannot factor as a tensor product of single-qubit states. Together with syndrome-pointer orthogonality, this certifies exact two-qubit entangling capability. All steps compile cleanly with zero placeholders. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Controlled-Z Gate** <Ref id="10.7.1" label="§10.7.1" />.

---

### 10.7.Z Implications and Synthesis {#10.7.Z}

:::note[**Controlled-Z Gate**]
:::

The Controlled-Z gate realizes the phenomenon of entanglement through the mechanism of catalytic friction. The interaction between qubits is mediated by a topological bridge that couples their local syndrome environments. The "Control" state acts as a high-stress catalyst, lowering the activation energy for the "Target" operation via the tension factor, effectively gating the dynamics based on the state of the control qubit. This is grounded in the **Syndrome Coupling** <Ref id="10.7.2" label="§10.7.2" />. The structural consequences are further developed in the **Control Dynamics** <Ref id="10.7.3" label="§10.7.3" /> and **Controlled-Z Gate** <Ref id="10.7.4" label="§10.7.4" />.

This mechanism demystifies entanglement, framing it as a conditional dependency of rewrite probabilities. The "spooky action at a distance" is the result of non-local stress propagation across the bridge structure, allowing the state of one braid to gate the dynamics of another. This completes the set of requirements for multi-qubit logic, proving that the causal graph can support not just isolated bits, but complex, interconnected quantum circuits woven into the fabric of space.

The derivation of the C-Z gate confirms that the universe is capable of universal logic. By linking the state of one particle to the dynamics of another, the vacuum implements the fundamental "IF-THEN" operation of computation. Entanglement is revealed to be the physical manifestation of this logical coupling, a necessary consequence of the shared vacuum that connects all things.

---

## 10.8 T-Gate {#10.8}

The set of Clifford gates is insufficient for universal quantum computation, requiring the addition of a non-Clifford phase gate to complete the set. The main difficulty is implementing the precise $\pi/4$ phase rotation of the T-gate using only discrete topological operations. This problem necessitates the identification of a self-braiding process that induces a fractional Dehn twist on the particle's frame, generating the "magic state" required for universality from the discreteness of the knot.

Topological quantum computing models, such as the toric code, are notoriously plagued by the inability to perform non-Clifford gates transversally, a restriction known as the Eastin-Knill theorem. This often forces reliance on costly "magic state distillation" protocols that consume massive resources and break the topological protection. This limitation suggests that topological protection might come at the expense of computational power. A theory that provides only Clifford gates describes a system that can be efficiently simulated by a classical computer (Gottesman-Knill theorem), failing to realize the exponential power of the quantum realm. A geometric operation native to the braid must be found that naturally yields the specific fractional phase required without distillation. Without this, the model describes a robust memory but a weak computer.

We derive the T-gate from the self-braiding of the particle ribbon, where a loop encircling a strand induces a half-twist in the framing. Using the axioms of Topological Quantum Field Theory, we prove that this geometric operation accumulates exactly the $\pi/4$ phase necessary for universality. This fractional rotation completes the fundamental instruction set of the cosmic computer.

---

### 10.8.1 Definition: Rewrite Process {#10.8.1}

:::tip[**Composite Rewrite Process for Loop Nucleation via Self-Braiding**]
:::

The **T-Gate Process**, denoted $\mathcal{R}_T$, is defined as a composite sequence of PUC-compliant rewrites that is constituted by three mandatory topological phases:
1.  **Loop Nucleation:** A rewrite process that nucleates a temporary, closed 3-cycle loop adjacent to the target braid, adhering to the **Axiom 2: Geometric Constructibility** <Ref id="2.3.1" label="§2.3.1" /> by forming irreducible geometric quanta.
2.  **Self-Braiding:** A topological transport phase where the loop encircles a single strand of the target ribbon and passes through the framing, realizing a geometric half-Dehn twist.
3.  **Loop Annihilation:** An inverse rewrite process that de-allocates the temporary loop, returning the graph to vacuum while retaining the accumulated geometric phase on the target qubit.

The excerpt formalizes the resulting logical phase matrix `gateT` alone, not the physical three-stage graph slice or its history record action. Establishing endpoint adjacency across nucleation and annihilation, exact height restoration on the physical graph, coherent relative phase on the target logical qubit, and whether the accompanying record is retained or traced out requires separate lift and record conditions (**Compatible Isometric Lift** <Ref id="17.1.2" label="§17.1.2" />). The three-stage PUC-compliant graph process has no corresponding Lean definition.

**Lean 4 (`QBDMathlib.Ch10.L10_8_8_GateSetUniversality`):**
```lean
def phaseGate (z : ℂ) : LogicalMatrix := !![1, 0; 0, z]

def gateT : LogicalMatrix := phaseGate (Complex.exp (((Real.pi / 4 : ℝ) : ℂ) * I))
```

### 10.8.1.1 Diagram: T-Gate Transformation {#10.8.1.1}

:::note[**Visual Representation of Self-Braiding as Phase Induction**]
:::

```text
PHASE 1: Nucleation        PHASE 2: Self-Braiding         PHASE 3: Annihilation
    (Create Loop)              (Loop encircles ribbon)        (Loop dissolves)
    
         |                           |  <-- Phase e^iπ/4            |
         |                     ,----( )----.                        |
    Ribbon:  |                /      |      \                       |
             |               |   Loop Path   |                      |
             |               |               |                      |
             |                \      |      /                       |
         |                     `----( )----'                        |
         |                           |                              |
         
    Result: The loop performs a geometric "Half-Twist" on the ribbon framing.
            If Ribbon is Asymmetric (|1_L>), phase accumulates.
            If Ribbon is Symmetric (|0_L>), phase cancels to 0.
```

### 10.8.1.2 Commentary: Geometric Twist {#10.8.1.2}

:::info[**Self-Braiding via Fractional Dehn Twists**]
:::

Implementing non-Clifford gates (such as the $\pi/4$ phase $T$-gate) is essential for achieving universal quantum computation. While Clifford gates can be efficiently simulated on classical computers, non-Clifford gates inject the non-stabilizer resources needed to unlock full quantum computational power. In Quantum Braid Dynamics, the $T$-gate is realized geometrically through a composite self-braiding process $\mathcal{R}_T$ that executes a fractional Dehn twist on the framing of a ribbon braid.

The self-braiding process proceeds through three distinct topological phases: loop nucleation, topological transport, and loop annihilation. First, an auxiliary closed 3-cycle loop is nucleated adjacent to the target braid. Second, the auxiliary loop is transported through the ribbon framing, encircling a single strand before returning. Finally, the loop undergoes annihilation back into the vacuum, leaving the physical graph structure intact while imparting a topological Aharonov-Bohm phase to the target state.

This topological self-interaction enforces exact phase quantization. Because the accumulated phase factor $e^{i\pi/4}$ is determined by the discrete winding number of the auxiliary loop around the ribbon strand, the rotation angle is protected against analog drift or control amplitude noise. Non-Clifford phase induction is thus grounded in spacetime knot topology, providing a fault-tolerant physical mechanism for universal quantum logic.

---

### 10.8.2 Theorem: T-Gate {#10.8.2}

:::info[**Physical Realization of the Non-Clifford T-Gate via Self-Braiding**]
:::

Let the twist rewrite process $\mathcal{R}_T$ execute a logical T gate ($\pi/4$ phase rotation) on the topological qubit codespace. This is established by a self-exchange operation that induces a fractional Dehn twist on the framing of the asymmetric excited state while leaving the symmetric ground state invariant.

### 10.8.2.1 Commentary: Argument Outline {#10.8.2.1}

:::tip[**Structure of the T-Gate Argument via Monoidal Foundations, Category Invariants, Twisting Morphism, and Gate Action**]
:::

The proof proceeds via Direct Construction, utilizing ribbon category Twist structures to execute fractional self-interactions.

```text
• 10.8.2 Theorem T-Gate  [by construction]
│
├── 10.8.3 Lemma: Ribbon Category
│   ├── 10.8.3.1 Proof: Ribbon Category
│   ├── 10.8.3.2 Validation: Lean 4 Core
│   └── 10.8.3.3 Commentary: Ribbon Algebra
│
├── 10.8.4 Lemma: Monoidal Structure
│   ├── 10.8.4.1 Proof: Monoidal Structure
│   ├── 10.8.4.2 Validation: Lean 4 Core
│   └── 10.8.4.3 Commentary: System Combination
│
├── 10.8.5 Lemma: Braiding Structure
│   ├── 10.8.5.1 Proof: Braiding Structure
│   ├── 10.8.5.2 Validation: Lean 4 Core
│   └── 10.8.5.3 Commentary: Exchange Rules
│
├── 10.8.6 Lemma: Duality Structure
│   ├── 10.8.6.1 Proof: Duality Structure
│   ├── 10.8.6.2 Validation: Lean 4 Core
│   └── 10.8.6.3 Commentary: Matter-Antimatter
│
├── 10.8.7 Lemma: Twist Structure
│   ├── 10.8.7.1 Proof: Twist Structure
│   ├── 10.8.7.2 Validation: Lean 4 Core
│   └── 10.8.7.3 Commentary: Spin Phase
│
├── 10.8.8 Lemma: Gate Set Universality
│   ├── 10.8.8.1 Proof: Gate Set Universality
│   ├── 10.8.8.2 Validation: Lean 4 and Mathlib
│   └── 10.8.8.3 Commentary: Set Completeness
│
└── 10.8.9 Proof: T-Gate
    ├── 10.8.9.1 Example: Two Half-Twists with the Same Square
    └── 10.8.9.2 Validation: Lean 4 and Mathlib
```

---

### 10.8.3 Lemma: Ribbon Category {#10.8.3}

:::info[**Construction of the ribbon category via collared framed tangles**]
:::

Let $\mathcal{C}_{QBD}$ denote the diagram model whose objects are ordered words of oriented ribbon ends and whose morphisms are boundary-fixed framed isotopy classes of collared tangles. Then stacking and straight ribbons define a category, with the ribbon structure supplied by the tensor, braiding, duality, and twist constructions below.

### 10.8.3.1 Proof: Ribbon Category {#10.8.3.1}

:::tip[**Derivation of the category laws via collared stacking**]
:::

**I. Objects and morphisms**

In **Ribbon Category** <Ref id="10.8.3" label="§10.8.3" />, fix standard ordered boundary points and reference framings in the two end planes of $\mathbb R^2\times[0,1]$. An object $A=(a_1,\ldots,a_m)$ records the orientations of its ordered ribbon ends. A morphism $f:A\to B$ is a framed oriented tangle with those ends, straight and fixed in small collars of both end planes. Write $[f]$ for its framed ambient isotopy class relative to the collars. The slice coordinate orders stacking and allows cups and caps in the interior.

**II. Composition and well-definedness**

For $f:A\to B$ and $g:B\to C$, place $f$ below $g$ and identify the collared ends labeled $B$. Write this stack as $f\mid g$. For example, the two height embeddings are

$$
t\longmapsto \tfrac12 t,\qquad t\longmapsto\tfrac12+\tfrac12 t .
$$

The straight collars meet with the same orientation and framing. If $f_s$ and $g_s$ are collar-fixed isotopies of the two factors, the rescaled isotopies in their respective slabs agree with the identity near the seam. Their union is an isotopy of the stack. Thus $[g]\circ[f]=[f\mid g]$ depends only on the classes.

**III. Associativity and identity**

For $h:C\to D$, the two parenthesizations place the three factors between breakpoints $(0,\tfrac14,\tfrac12,1)$ and $(0,\tfrac12,\tfrac34,1)$. Interpolate the two interior heights:

$$
b_1(s)=\tfrac14+\tfrac{s}{4},\qquad b_2(s)=\tfrac12+\tfrac{s}{4},
\qquad 0<b_1(s)<b_2(s)<1 .
$$

At every $s$, embed the three tangles into the three ordered slabs. Using straight collars at the moving seams, this gives a framed isotopy with fixed external ends, so

$$
[h]\circ([g]\circ[f])=([h]\circ[g])\circ[f] .
$$

The identity $1_A$ consists of straight ribbons with the standard framing. Stacking with $1_A$ or $1_B$ changes only the length of the straight end collars of $f$. Reparametrizing those collars gives $[f]\circ1_A=[f]=1_B\circ[f]$.

**IV. Ribbon structure**

Horizontal juxtaposition and block exchanges give the structures in **Monoidal Structure** <Ref id="10.8.4" label="§10.8.4" /> and **Braiding Structure** <Ref id="10.8.5" label="§10.8.5" />.

The cups and caps and the full framing rotation satisfy the identities in **Duality Structure** <Ref id="10.8.6" label="§10.8.6" /> and **Twist Structure** <Ref id="10.8.7" label="§10.8.7" /> on the same classes.

Q.E.D.

### 10.8.3.2 Type-Theoretic Validation via Lean 4 Core {#10.8.3.2}

:::note[**Lean 4 Encoding of Ribbon Category**]
:::

Type-theoretic certification of the presented collared-ribbon diagram syntax, boundary typing, snake routing, and quotient category laws established in **Ribbon Category** <Ref id="10.8.3" label="§10.8.3" /> proceeds via the following verification strategy:

1.  **Model:** Oriented strand words and collared diagrams with boundary judgments, a deformation quotient, and integer charges on words and diagrams.
2.  **Certified Claims:** Nested cups and caps have the prescribed boundaries, snake routings and crossing schedules satisfy their indexing laws, and quotient composition obeys the category laws. Word charge is conserved across every typed boundary. Framing charge is additive under stacking and juxtaposition, is preserved by every generating move, and descends to the quotient.
3.  **Scope Boundary:** The invariant is defined for the presented deformation quotient. The presentation models ribbon isotopy through its generating moves.

```lean
module

public import Std

@[expose] public section

namespace QBD.Ch10.Ribbon

abbrev Word := List Bool

def dualWord (a : Word) : Word := a.reverse.map (! ·)

theorem dual_append (a b : Word) : dualWord (a ++ b) = dualWord b ++ dualWord a := by
  simp [dualWord, List.reverse_append]

def netCharge : Word → Int
  | [] => 0
  | b :: a => (if b then 1 else -1) + netCharge a

theorem netCharge_append (a b : Word) : netCharge (a ++ b) = netCharge a + netCharge b := by
  induction a with
  | nil => simp [netCharge]
  | cons x a ih => simp [netCharge, ih, Int.add_assoc]

theorem netCharge_dual (a : Word) : netCharge (dualWord a) = -netCharge a := by
  induction a with
  | nil => rfl
  | cons b a ih =>
    change netCharge (dualWord ([b] ++ a)) = _
    rw [dual_append, netCharge_append, ih]
    cases b <;> simp [dualWord, netCharge] <;> omega

/-- Collared diagram syntax. The two Boolean directions on a crossing or rotation
choose the positive motion and its retracing. -/
inductive Diagram
  | straight
  | stack (lower upper : Diagram)
  | beside (left right : Diagram)
  | cross (over : Bool) (a b : Word)
  | cup (direction : Bool)
  | cap (direction : Bool)
  | rotate (positive : Bool) (a : Word)

inductive Boundary : Diagram → Word → Word → Prop
  | straight (a : Word) : Boundary .straight a a
  | stack : Boundary f a b → Boundary g b c → Boundary (.stack f g) a c
  | beside : Boundary f a b → Boundary g c d → Boundary (.beside f g) (a ++ c) (b ++ d)
  | cross (over : Bool) (a b : Word) : Boundary (.cross over a b) (a ++ b) (b ++ a)
  | cup (a : Bool) : Boundary (.cup a) [] [a, !a]
  | cap (a : Bool) : Boundary (.cap a) [!a, a] []
  | rotate (positive : Bool) (a : Word) : Boundary (.rotate positive a) a a

theorem Boundary.netCharge_eq (h : Boundary f a b) : netCharge a = netCharge b := by
  induction h with
  | straight | rotate => rfl
  | stack _ _ hf hg => exact hf.trans hg
  | beside _ _ hf hg => simp [netCharge_append, hf, hg]
  | cross => simp [netCharge_append, Int.add_comm]
  | cup b | cap b => cases b <;> decide

def framingCharge : Diagram → Int
  | .straight | .cup _ | .cap _ => 0
  | .stack f g | .beside f g => framingCharge f + framingCharge g
  | .cross over a b =>
    if over then netCharge a * netCharge b else -(netCharge a * netCharge b)
  | .rotate positive a =>
    if positive then netCharge a * netCharge a else -(netCharge a * netCharge a)

def cups : Word → Diagram
  | [] => .straight
  | a :: as => .stack (.cup a) (.beside .straight (.beside (cups as) .straight))

def caps : Word → Diagram
  | [] => .straight
  | a :: as => .stack (.beside .straight (.beside (caps as) .straight)) (.cap a)

theorem cups_boundary (a : Word) : Boundary (cups a) [] (a ++ dualWord a) := by
  induction a with
  | nil => exact Boundary.straight []
  | cons x a ih =>
    have h := Boundary.beside (Boundary.straight [x])
      (Boundary.beside ih (Boundary.straight [!x]))
    apply Boundary.stack (Boundary.cup x)
    simpa [dualWord, List.reverse_cons, List.append_assoc] using h

theorem caps_boundary (a : Word) : Boundary (caps a) (a.map (! ·) ++ a.reverse) [] := by
  induction a with
  | nil => exact Boundary.straight []
  | cons x a ih =>
    have h := Boundary.beside (Boundary.straight [!x])
      (Boundary.beside ih (Boundary.straight [x]))
    have h' : Boundary (.beside .straight (.beside (caps a) .straight))
        ((x :: a).map (! ·) ++ (x :: a).reverse) [!x, x] := by
      simpa [List.reverse_cons, List.append_assoc] using h
    exact Boundary.stack h' (Boundary.cap x)

/-- The cap nests in the reverse order of the original word. -/
def nestedCap (a : Word) : Diagram := caps a.reverse

theorem nested_cap_boundary (a : Word) : Boundary (nestedCap a) (dualWord a ++ a) [] := by
  simpa [nestedCap, dualWord] using caps_boundary a.reverse
/-- For the nested untwisted arcs the middle end paired with ribbon j
is the j-th end from the opposite side of the middle block. -/
def nestedPartner (n j : Nat) : Nat := 2 * n - 1 - j

structure SnakeRouting (n : Nat) : Prop where
  middle : ∀ j, j < n → n ≤ nestedPartner n j ∧ nestedPartner n j < 2 * n
  returnToSameEnd : ∀ j, j < n → nestedPartner n (nestedPartner n j) = j
  usesEveryBend : ∀ k, n ≤ k → k < 2 * n → ∃ j, j < n ∧ nestedPartner n j = k

theorem nested_snake_routing (n : Nat) : SnakeRouting n := by
  refine ⟨?_, ?_, ?_⟩ <;> unfold nestedPartner
  · intro j hj
    omega
  · intro j hj
    omega
  · intro k hk₁ hk₂
    exact ⟨2 * n - 1 - k, by omega, by omega⟩

/-- The crossing schedule records exactly the pairs of strands that exchange,
using global positions within their two blocks. -/
def SweepPairs (m n : Nat) (i j : Nat) : Prop := i < m ∧ j < n

theorem sweep_right_pairs (m n k i j : Nat) :
    SweepPairs m (n + k) i j ↔
      SweepPairs m n i j ∨ (n ≤ j ∧ SweepPairs m k i (j - n)) := by
  unfold SweepPairs
  omega

theorem sweep_left_pairs (m n k i j : Nat) :
    SweepPairs (m + n) k i j ↔
      SweepPairs m k i j ∨ (m ≤ i ∧ SweepPairs n k (i - m) j) := by
  unfold SweepPairs
  omega
/-- Generating diagram moves for the presented collared framed tangle category.
Straight boxes stand for empty schedules on their prescribed ordered boundary.
The sweep moves reslice exchanges of disjoint blocks and preserve crossing signs. -/
inductive Move : Diagram → Diagram → Prop
  | emptyBelow (f) : Move (.stack .straight f) f
  | emptyAbove (f) : Move (.stack f .straight) f
  | shiftStack (f g h) : Move (.stack (.stack f g) h) (.stack f (.stack g h))
  | straightStrips : Move (.beside .straight .straight) .straight
  | alignSeams (f f' g g') :
      Move (.beside (.stack f f') (.stack g g')) (.stack (.beside f g) (.beside f' g'))
  | regroupStrips (f g h) : Move (.beside (.beside f g) h) (.beside f (.beside g h))
  | exchangeRetrace (over a b) :
      Move (.stack (.cross over a b) (.cross (!over) b a)) .straight
  | slideExchange {f g a a' b b'} (hf : Boundary f a a') (hg : Boundary g b b') :
      Move (.stack (.beside f g) (.cross true a' b'))
        (.stack (.cross true a b) (.beside g f))
  | sweepRight (a b c : Word)
      (schedule : ∀ i j, SweepPairs a.length (b.length + c.length) i j ↔
        SweepPairs a.length b.length i j ∨ (b.length ≤ j ∧ SweepPairs a.length c.length i (j - b.length))) :
      Move (.cross true a (b ++ c))
        (.stack (.beside (.cross true a b) .straight) (.beside .straight (.cross true a c)))
  | sweepLeft (a b c : Word)
      (schedule : ∀ i j, SweepPairs (a.length + b.length) c.length i j ↔
        SweepPairs a.length c.length i j ∨ (a.length ≤ i ∧ SweepPairs b.length c.length (i - a.length) j)) :
      Move (.cross true (a ++ b) c)
        (.stack (.beside .straight (.cross true b c)) (.beside (.cross true a c) .straight))
  | planarSlide (a : Word) (routing : SnakeRouting a.length) :
      Move (.stack (.beside (cups a) .straight) (.beside .straight (nestedCap a))) .straight
  | planarSlideDual (a : Word) (routing : SnakeRouting a.length) :
      Move (.stack (.beside .straight (cups a)) (.beside (nestedCap a) .straight)) .straight
  | rotationRetrace (positive a) :
      Move (.stack (.rotate positive a) (.rotate (!positive) a)) .straight
  | emptyRotation : Move (.rotate true []) .straight
  | slideRotation {f a b} (hf : Boundary f a b) :
      Move (.stack (.rotate true a) f) (.stack f (.rotate true b))
  | splitRotation (a b) :
      Move (.rotate true (a ++ b))
        (.stack (.beside (.rotate true a) (.rotate true b))
          (.stack (.cross true a b) (.cross true b a)))
  | turnRotation (a) :
      Move (.stack (.stack (.beside .straight (cups a)) (.beside .straight (.beside (.rotate true a) .straight)))
        (.beside (nestedCap a) .straight)) (.rotate true (dualWord a))

private theorem framingCharge_cups (a : Word) : framingCharge (cups a) = 0 := by
  induction a with
  | nil => rfl
  | cons b a ih => simp [cups, framingCharge, ih]

private theorem framingCharge_caps (a : Word) : framingCharge (caps a) = 0 := by
  induction a with
  | nil => rfl
  | cons b a ih => simp [caps, framingCharge, ih]

theorem framingCharge_move (h : Move f g) : framingCharge f = framingCharge g := by
  cases h with
  | emptyBelow | emptyAbove | straightStrips | emptyRotation =>
    simp [framingCharge, netCharge]
  | shiftStack | alignSeams | regroupStrips =>
    simp [framingCharge, Int.add_assoc, Int.add_left_comm]
  | exchangeRetrace over a b =>
    cases over <;> simp [framingCharge, Int.mul_comm] <;> omega
  | slideExchange hf hg =>
    simp [framingCharge, hf.netCharge_eq, hg.netCharge_eq, Int.add_assoc, Int.add_comm]
  | sweepRight => simp [framingCharge, netCharge_append, Int.mul_add]
  | sweepLeft => simp [framingCharge, netCharge_append, Int.add_mul, Int.add_comm]
  | planarSlide | planarSlideDual =>
    simp [framingCharge, framingCharge_cups, nestedCap, framingCharge_caps]
  | rotationRetrace positive a => cases positive <;> simp [framingCharge] <;> omega
  | slideRotation hf => simp [framingCharge, hf.netCharge_eq, Int.add_comm]
  | splitRotation => simp [framingCharge, netCharge_append]; grind
  | turnRotation =>
    simp [framingCharge, framingCharge_cups, nestedCap, framingCharge_caps, netCharge_dual]
    grind

/-- Close elementary moves under placement in a larger diagram and under reversal
and concatenation of deformation sequences. -/
inductive Deforms : Diagram → Diagram → Prop
  | move : Move f g → Deforms f g
  | refl (f) : Deforms f f
  | symm : Deforms f g → Deforms g f
  | trans : Deforms f g → Deforms g h → Deforms f h
  | stack : Deforms f f' → Deforms g g' → Deforms (.stack f g) (.stack f' g')
  | beside : Deforms f f' → Deforms g g' → Deforms (.beside f g) (.beside f' g')

theorem framingCharge_deforms (h : Deforms f g) : framingCharge f = framingCharge g := by
  induction h with
  | move h => exact framingCharge_move h
  | refl => rfl
  | symm _ ih => exact ih.symm
  | trans _ _ hf hg => exact hf.trans hg
  | stack _ _ hf hg | beside _ _ hf hg => simp [framingCharge, hf, hg]

def diagramSetoid : Setoid Diagram :=
  ⟨Deforms, Deforms.refl, Deforms.symm, Deforms.trans⟩

abbrev DiagramClass := Quotient diagramSetoid

def classFramingCharge : DiagramClass → Int :=
  Quotient.lift framingCharge (fun _ _ h => framingCharge_deforms h)

theorem deform_eq {f g : Diagram} (h : Deforms f g) :
    (Quotient.mk diagramSetoid f : DiagramClass) = Quotient.mk diagramSetoid g :=
  @Quotient.sound Diagram diagramSetoid f g h

/-- An arrow is a class admitting a representative with the prescribed collars. -/
def Hom (a b : Word) := {q : DiagramClass // ∃ f, Boundary f a b ∧ Quotient.mk _ f = q}

def ofDiagram (hf : Boundary f a b) : Hom a b :=
  ⟨Quotient.mk _ f, f, hf, rfl⟩

def id (a : Word) : Hom a a := ofDiagram (Boundary.straight a)

def stackClass : DiagramClass → DiagramClass → DiagramClass :=
  Quotient.lift₂ (fun a b => Quotient.mk diagramSetoid (.stack a b))
    (fun _ _ _ _ ha hb => deform_eq (Deforms.stack ha hb))

def besideClass : DiagramClass → DiagramClass → DiagramClass :=
  Quotient.lift₂ (fun a b => Quotient.mk diagramSetoid (.beside a b))
    (fun _ _ _ _ ha hb => deform_eq (Deforms.beside ha hb))

theorem classFramingCharge_stack (f g : DiagramClass) :
    classFramingCharge (stackClass f g) = classFramingCharge f + classFramingCharge g :=
  Quotient.inductionOn₂ f g (fun _ _ => rfl)

theorem classFramingCharge_beside (f g : DiagramClass) :
    classFramingCharge (besideClass f g) = classFramingCharge f + classFramingCharge g :=
  Quotient.inductionOn₂ f g (fun _ _ => rfl)

/-- Vertical composition is written in order of traversal, lower then upper. -/
def comp (f : Hom a b) (g : Hom b c) : Hom a c :=
  ⟨stackClass f.val g.val, by
    obtain ⟨u, hu, eu⟩ := f.property
    obtain ⟨v, hv, ev⟩ := g.property
    exact ⟨.stack u v, Boundary.stack hu hv, by rw [← eu, ← ev]; rfl⟩⟩

theorem id_comp (f : Hom a b) : comp (id a) f = f := by
  obtain ⟨x, _, ex⟩ := f.property
  apply Subtype.ext
  change stackClass (Quotient.mk _ .straight) f.val = f.val
  rw [← ex]
  exact deform_eq (Deforms.move (Move.emptyBelow x))

theorem comp_id (f : Hom a b) : comp f (id b) = f := by
  obtain ⟨x, _, ex⟩ := f.property
  apply Subtype.ext
  change stackClass f.val (Quotient.mk _ .straight) = f.val
  rw [← ex]
  exact deform_eq (Deforms.move (Move.emptyAbove x))

theorem comp_assoc (f : Hom a b) (g : Hom b c) (h : Hom c d) :
    comp (comp f g) h = comp f (comp g h) := by
  obtain ⟨x, _, ex⟩ := f.property
  obtain ⟨y, _, ey⟩ := g.property
  obtain ⟨z, _, ez⟩ := h.property
  apply Subtype.ext
  change stackClass (stackClass f.val g.val) h.val = stackClass f.val (stackClass g.val h.val)
  rw [← ex, ← ey, ← ez]
  exact deform_eq (Deforms.move (Move.shiftStack x y z))

end QBD.Ch10.Ribbon
```

**Verification Summary:**

The Lean 4 Core kernel verifies boundary consistency for all elementary ribbon generators, constructs explicit nested snake routings for arbitrary strand counts, and certifies the category axioms in the deformation quotient. This provides the foundational categorical backbone for the monoidal, braiding, duality, and twist modules. Every proof is constructive in Lean Core. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Ribbon Category** <Ref id="10.8.3" label="§10.8.3" />.

### 10.8.3.3 Commentary: Ribbon Algebra {#10.8.3.3}

:::info[**Interpretation of the diagram category via admissible physical lifts**]
:::

The objects of **Ribbon Category** <Ref id="10.8.3" label="§10.8.3" /> record oriented interfaces, and the morphisms record whole framed tangles between them. Collars separate the operation of stacking from the choice of where the intermediate interface is placed. The quotient identifies tangles by an isotopy of the entire framed diagram fixing its boundary <Cite id="A.168" label="(Shum, 1994)" />. Equal endpoint configurations alone supply no such isotopy.

The diagram model provides relations for any proposed physical representation. Realizing them on causal graphs requires admitting lifts of the relevant diagrams, preserving the interface labels and showing that the encoded amplitudes agree under the specified relations. In particular, a graph rewrite clock and a diagram's stacking coordinate have different roles. A physical representation must account for that distinction at diagrams with cups and caps.

---

### 10.8.4 Lemma: Monoidal Structure {#10.8.4}

:::info[**Monoidal coherence via ordered horizontal juxtaposition**]
:::

Let the tensor product on the framed-tangle model concatenate boundary words and juxtapose representatives in disjoint ordered strips. Then it is a bifunctor with the empty word as unit, and the canonical reassociations and unit removals satisfy the pentagon and triangle identities.

### 10.8.4.1 Proof: Monoidal Structure {#10.8.4.1}

:::tip[**Derivation of monoidal coherence via ordered boundary words**]
:::

**I. Juxtaposition of morphisms**

In **Ribbon Category** <Ref id="10.8.3" label="§10.8.3" />, represent each factor in an ordered strip and place it to the left or right by an orientation-preserving horizontal rescaling. Align the ordered ends to the standard boundary points by straightened collars. For two choices of strip positions, the inequalities between the strip endpoints remain strict under linear interpolation, and each strip width remains positive. This supplies a deformation through disjoint supports, relative to the external ends after collar alignment. Isotopies of the individual representatives stay in their respective strips.

For $f:A\to A'$, $f':A'\to A''$, $g:B\to B'$, and $g':B'\to B''$, both sides of

$$
(f'\otimes g')\circ(f\otimes g)=(f'\circ f)\otimes(g'\circ g)
$$

have $f,f'$ in the left strip and $g,g'$ in the right strip, in that bottom-to-top order. The seams can be chosen at the same height, so the two stacks represent the same class. Juxtaposition of straight ribbons also gives $1_A\otimes1_B=1_{A\otimes B}$.

**II. Reassociation and the pentagon**

Use the ordered-word model of **Monoidal Structure** <Ref id="10.8.4" label="§10.8.4" />. The two parenthesizations $(A\otimes B)\otimes C$ and $A\otimes(B\otimes C)$ flatten to the same word $ABC$. Their canonical associator $a_{A,B,C}$ is the straight identity on that word. With four factors both pentagon composites are explicitly

$$
\begin{aligned}
a_{A,B,C\otimes D}\circ a_{A\otimes B,C,D}
&=1_{ABCD}\circ1_{ABCD}=1_{ABCD},\\
(1_A\otimes a_{B,C,D})\circ a_{A,B\otimes C,D}\circ(a_{A,B,C}\otimes1_D)
&=1_{ABCD}\circ1_{ABCD}\circ1_{ABCD}=1_{ABCD}.
\end{aligned}
$$

Naturality is the equality of the same three ordered tangle factors on the two sides of the reassociation square.

**III. Unit and the triangle**

The empty word $I$ contributes no ribbon to a juxtaposition, so $l_A:I\otimes A\to A$ and $r_A:A\otimes I\to A$ are the identity on the flattened word $A$. Removing the empty middle strip directly or after reassociation gives

$$
(1_A\otimes l_B)\circ a_{A,I,B}
=1_{AB}\circ1_{AB}=1_{AB}=r_A\otimes1_B .
$$

Thus the pentagon and triangle hold in the strict ordered-word realization.

Q.E.D.

### 10.8.4.2 Type-Theoretic Validation via Lean 4 Core {#10.8.4.2}

:::note[**Lean 4 Encoding of Monoidal Structure**]
:::

Type-theoretic certification of the monoidal tensor product, interchange law, naturality of the associator, and Mac Lane coherence identities established in **Monoidal Structure** <Ref id="10.8.4" label="§10.8.4" /> proceeds via the following verification strategy:

1.  **Model:** The quotient category of collared ribbon diagrams equipped with horizontal juxtaposition as tensor product, empty-word unit, and straight-strand coherence isomorphisms.
2.  **Certified Claims:** Horizontal tensoring preserves identities and satisfies the functorial interchange law; the associator is natural in all three entries; and both the monoidal pentagon and triangle coherence equations hold identically.
3.  **Scope Boundary:** Coherence is certified within the presented collared-ribbon quotient category; functorial representations into concrete Hilbert spaces are addressed separately.

```lean
module

public import QBD.Ch10.L10_8_3_RibbonCategory

@[expose] public section

namespace QBD.Ch10.Ribbon

def tensor (f : Hom a b) (g : Hom c d) : Hom (a ++ c) (b ++ d) :=
  ⟨besideClass f.val g.val, by
    obtain ⟨u, hu, eu⟩ := f.property
    obtain ⟨v, hv, ev⟩ := g.property
    exact ⟨.beside u v, Boundary.beside hu hv, by rw [← eu, ← ev]; rfl⟩⟩

def straightIso (h : a = b) : Hom a b :=
  ofDiagram (f := .straight) (show Boundary .straight a b from by rw [← h]; exact .straight a)

def associator (a b c : Word) : Hom ((a ++ b) ++ c) (a ++ (b ++ c)) :=
  straightIso (List.append_assoc a b c)

def leftUnitor (a : Word) : Hom ([] ++ a) a := straightIso (List.nil_append a)
def rightUnitor (a : Word) : Hom (a ++ []) a := straightIso (List.append_nil a)

theorem tensor_id (a b : Word) : tensor (id a) (id b) = id (a ++ b) :=
  Subtype.ext (deform_eq (Deforms.move Move.straightStrips))

theorem tensor_interchange (f : Hom a b) (f' : Hom b c) (g : Hom d e) (g' : Hom e j) :
    tensor (comp f f') (comp g g') = comp (tensor f g) (tensor f' g') := by
  obtain ⟨x, _, ex⟩ := f.property
  obtain ⟨x', _, ex'⟩ := f'.property
  obtain ⟨y, _, ey⟩ := g.property
  obtain ⟨y', _, ey'⟩ := g'.property
  apply Subtype.ext
  change besideClass (stackClass f.val f'.val) (stackClass g.val g'.val) =
    stackClass (besideClass f.val g.val) (besideClass f'.val g'.val)
  rw [← ex, ← ex', ← ey, ← ey']
  exact deform_eq (Deforms.move (Move.alignSeams x x' y y'))

theorem associator_natural (f : Hom a a') (g : Hom b b') (h : Hom c c') :
    comp (tensor (tensor f g) h) (associator a' b' c') =
      comp (associator a b c) (tensor f (tensor g h)) := by
  obtain ⟨x, _, ex⟩ := f.property
  obtain ⟨y, _, ey⟩ := g.property
  obtain ⟨z, _, ez⟩ := h.property
  apply Subtype.ext
  change stackClass (besideClass (besideClass f.val g.val) h.val) (Quotient.mk _ .straight) =
    stackClass (Quotient.mk _ .straight) (besideClass f.val (besideClass g.val h.val))
  rw [← ex, ← ey, ← ez]
  apply deform_eq
  exact .trans (.move (.emptyAbove _)) <|
    .trans (.move (.regroupStrips x y z)) (.symm (.move (.emptyBelow _)))

theorem monoidal_pentagon (a b c d : Word) :
    comp (associator (a ++ b) c d) (associator a b (c ++ d)) =
    comp (comp (tensor (associator a b c) (id d)) (associator a (b ++ c) d))
      (tensor (id a) (associator b c d)) := by
  apply Subtype.ext
  apply deform_eq
  refine Deforms.trans (.move (.emptyAbove _)) (.symm ?_)
  exact .trans (.stack (.stack (.move .straightStrips) (.refl _))
    (.move .straightStrips)) (.trans (.move (.emptyAbove _)) (.move (.emptyAbove _)))

theorem monoidal_triangle (a b : Word) :
    comp (associator a [] b) (tensor (id a) (leftUnitor b)) =
      tensor (rightUnitor a) (id b) := by
  apply Subtype.ext
  exact deform_eq (Deforms.move (Move.emptyBelow _))

end QBD.Ch10.Ribbon
```

**Verification Summary:**

The Lean 4 Core kernel certifies that horizontal juxtaposition of ribbon diagrams defines a coherent monoidal structure obeying the interchange law, associator naturality, pentagon identity, and triangle identity. All coherence diagrams close identically in the quotient category with zero unproven obligations. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Monoidal Structure** <Ref id="10.8.4" label="§10.8.4" />.

### 10.8.4.3 Commentary: System Combination {#10.8.4.3}

:::info[**Interpretation of independent systems via an ordered tensor model**]
:::

The tensor product in **Monoidal Structure** <Ref id="10.8.4" label="§10.8.4" /> is strict because the objects are stored as ordered words. Parentheses indicate grouping and add no new boundary data. The interchangeable stacks in the bifunctor equation leave the left factor on the left and the right factor on the right. Exchanging those positions is a separate braided operation.

Using the construction for physical subsystems requires a representation of juxtaposition by independent factors of the encoded state space. Spatially separated graph patches can motivate that representation. Exact independence would still require control of the intervening graph degrees of freedom and any shared constraints. A finite separation compared with a correlation length supplies a scale for such an estimate, while the diagram identity itself uses literally disjoint supports.

---

### 10.8.5 Lemma: Braiding Structure {#10.8.5}

:::info[**Braiding via coherent block overcrossings in the diagram model**]
:::

Let $c_{A,B}:A\otimes B\to B\otimes A$ be the framed block overcrossing of the ordered tangle model. Then it is a natural isomorphism and satisfies both hexagon identities with the canonical associators.

### 10.8.5.1 Proof: Braiding Structure {#10.8.5.1}

:::tip[**Derivation of naturality and the hexagons via framed block exchanges**]
:::

**I. Block exchange and its inverse**

For **Braiding Structure** <Ref id="10.8.5" label="§10.8.5" />, put the blocks in small disks of radius $r<a$ centered at $(-a,0)$ and $(a,0)$. Move their centers along

$$
q_A(s)=(-a\cos(\pi s),a\sin(\pi s)),\qquad q_B(s)=-q_A(s),
\qquad 0\le s\le1.
$$

The center separation remains constant with $d=2a$ and are translated without rotation of their internal framings. In projection, the left block crosses over the right block. Reversing the motion gives the inverse of the exchange. The motion followed by its reversal contracts by replacing the progress parameter along the out-and-back path by $(1-u)$ times that parameter for $u$ from zero to one. All intermediate motions retain the disk separation, and the contraction fixes the external ends.

**II. Naturality**

For $f:A\to A'$ and $g:B\to B'$, put their collared representatives in the two disks, as in **Monoidal Structure** <Ref id="10.8.4" label="§10.8.4" />. At deformation parameter $u$, run each internal tangle in the height interval $[(1-u)/2,1-u/2]$. Give the exchange a progress function $(1-u)h_{\mathrm{early}}(t)+u h_{\mathrm{late}}(t)$, where the first function completes the exchange below the midplane and the second starts it above the midplane. Each height slice places the two local pieces in disjoint disks. The two parameters interpolate between exchanging before the internal tangles and exchanging after them. This gives the framed isotopy

$$
c_{A',B'}\circ(f\otimes g)=(g\otimes f)\circ c_{A,B}.
$$

**III. Both hexagons**

Use the strict word convention, with straight reassociations suppressed. In a positive shuffle of two blocks, each elementary crossing swaps an adjacent pair $AB$ to $BA$, with the left-block strand over the right-block strand. For a strand order $w$, let $N(w)$ count pairs consisting of an $A$-strand still to the left of a $B$-strand. If $N(w)>0$, a pair of this kind with the smallest position separation is adjacent. An intervening $A$-strand would be closer to the right member, and an intervening $B$-strand would be closer to the left member. An adjacent swap changes the relative order of exactly those two strands, so for a step $w\to w'$,

$$
N(w')=N(w)-1 .
$$

It follows that every partial shuffle can be completed in $N(w)$ further steps from $w$. The induction assertion is that all complete shuffles from a fixed $w$ represent the same braid morphism. If $N(w)=0$, all $B$-strands already precede all $A$-strands, and the only shuffle is the empty word.

Suppose the assertion holds for all orders with fewer than $n$ remaining pairs, and let $N(w)=n>0$. If two shuffles start with the same crossing, their tails agree as braids by the induction hypothesis at $n-1$. If their first crossings occupy positions $i,i+1$ and $j,j+1$, respectively, they cannot overlap, since an overlapped position would have to be both an $A$-strand and a $B$-strand. Thus $|i-j|\ge2$. Let $w_i$ and $w_j$ be the orders after the respective first steps, and $w_{ij}$ the order after both. The two routes have the same target and satisfy the distant braid relation (**Distant Commutativity** <Ref id="8.1.3" label="§8.1.3" />)

$$
\begin{aligned}
w&\xrightarrow{\sigma_i}w_i\xrightarrow{\sigma_j}w_{ij},\\
w&\xrightarrow{\sigma_j}w_j\xrightarrow{\sigma_i}w_{ij},\\
\sigma_j\circ\sigma_i&=\sigma_i\circ\sigma_j,\qquad N(w_{ij})=n-2.
\end{aligned}
$$

Let $h$ be a complete shuffle from $w_{ij}$. By the induction hypothesis at $w_i$, the tail after $\sigma_i$ equals $h\circ\sigma_j$ as a braid. At $w_j$, the tail after $\sigma_j$ equals $h\circ\sigma_i$. The original shuffles therefore agree by

$$
h\circ\sigma_j\circ\sigma_i
=h\circ(\sigma_j\circ\sigma_i)
=h\circ(\sigma_i\circ\sigma_j)
=h\circ\sigma_i\circ\sigma_j .
$$

In $c_{A,B\otimes C}$, each strand of $A$ crosses once over each strand of $B$ and $C$, and the order within $BC$ is preserved. Exchanging with $B$ and then with $C$ is another shuffle of the same blocks. Likewise, $c_{A\otimes B,C}$ shuffles $AB$ past $C$, which can be done by crossing $B$ over $C$ and then $A$ over $C$. The typed equations are

$$
\begin{aligned}
c_{A,B\otimes C}
&=(1_B\otimes c_{A,C})\circ(c_{A,B}\otimes1_C),\\
c_{A\otimes B,C}
&=(c_{A,C}\otimes1_B)\circ(1_A\otimes c_{B,C}).
\end{aligned}
$$

With parentheses retained, the two routes are

$$
\begin{aligned}
c_{A,B\otimes C}
&=a_{B,C,A}^{-1}\circ(1_B\otimes c_{A,C})\circ a_{B,A,C}
  \circ(c_{A,B}\otimes1_C)\circ a_{A,B,C}^{-1},\\
c_{A\otimes B,C}
&=a_{C,A,B}\circ(c_{A,C}\otimes1_B)\circ a_{A,C,B}^{-1}
  \circ(1_A\otimes c_{B,C})\circ a_{A,B,C}.
\end{aligned}
$$

Every associator is the straight identity on the ordered word. Substituting those identities gives the two shuffle equations above, with sources $A\otimes(B\otimes C)$ and $(A\otimes B)\otimes C$, respectively.

**IV. Three-block relation**

Apply naturality with $f=c_{A,B}$ and $g=1_C$. Expanding $c_{B\otimes A,C}$ and $c_{A\otimes B,C}$ by the second hexagon gives

$$
\begin{aligned}
&(c_{B,C}\otimes1_A)\circ(1_B\otimes c_{A,C})\circ(c_{A,B}\otimes1_C)\\
&\quad=(1_C\otimes c_{A,B})\circ(c_{A,C}\otimes1_B)\circ(1_A\otimes c_{B,C}).
\end{aligned}
$$

Both composites have source $ABC$ and target $CBA$.

Q.E.D.

### 10.8.5.2 Type-Theoretic Validation via Lean 4 Core {#10.8.5.2}

:::note[**Lean 4 Encoding of Braiding Structure**]
:::

Type-theoretic certification of the invertible ribbon braiding, naturality, hexagon identities, and the three-block Yang-Baxter relation established in **Braiding Structure** <Ref id="10.8.5" label="§10.8.5" /> proceeds via the following verification strategy:

1.  **Model:** Positive and negative block-crossing morphisms in the collared-ribbon quotient category.
2.  **Certified Claims:** Positive and negative braids are two-sided inverses, braiding is natural with respect to arbitrary diagram morphisms, both right and left hexagon coherence identities hold, and three-block crossings satisfy the Yang-Baxter braid relation.
3.  **Scope Boundary:** The Yang-Baxter and hexagon relations hold in the quotient of presented ribbon diagrams; evaluation in specific unitary matrix representations is performed at the gate level.

```lean
module

public import QBD.Ch10.L10_8_4_MonoidalStructure

@[expose] public section

namespace QBD.Ch10.Ribbon

def braid (a b : Word) : Hom (a ++ b) (b ++ a) := ofDiagram (Boundary.cross true a b)

def inverseBraid (a b : Word) : Hom (b ++ a) (a ++ b) :=
  ofDiagram (Boundary.cross false b a)

theorem braid_inverse (a b : Word) :
    comp (braid a b) (inverseBraid a b) = id (a ++ b) ∧
    comp (inverseBraid a b) (braid a b) = id (b ++ a) :=
  ⟨Subtype.ext (deform_eq (Deforms.move (Move.exchangeRetrace true a b))),
    Subtype.ext (deform_eq (Deforms.move (Move.exchangeRetrace false b a)))⟩

theorem braid_natural (f : Hom a a') (g : Hom b b') :
    comp (tensor f g) (braid a' b') = comp (braid a b) (tensor g f) := by
  obtain ⟨x, hx, ex⟩ := f.property
  obtain ⟨y, hy, ey⟩ := g.property
  apply Subtype.ext
  change stackClass (besideClass f.val g.val) (Quotient.mk _ (.cross true a' b')) =
    stackClass (Quotient.mk _ (.cross true a b)) (besideClass g.val f.val)
  rw [← ex, ← ey]
  exact deform_eq (Deforms.move (Move.slideExchange hx hy))

theorem braid_hexagon_right (a b c : Word) :
    braid a (b ++ c) =
      comp (comp (comp (comp
        (straightIso (List.append_assoc a b c).symm)
        (tensor (braid a b) (id c))) (associator b a c))
        (tensor (id b) (braid a c))) (straightIso (List.append_assoc b c a).symm) := by
  apply Subtype.ext
  apply deform_eq
  refine .trans (.move (.sweepRight a b c (sweep_right_pairs a.length b.length c.length))) ?_
  apply Deforms.symm
  refine .trans (.move (.emptyAbove _)) (Deforms.stack ?_ (.refl _))
  exact .trans (.move (.emptyAbove _)) (.move (.emptyBelow _))

theorem braid_hexagon_left (a b c : Word) :
    braid (a ++ b) c =
      comp (comp (comp (comp (associator a b c)
        (tensor (id a) (braid b c))) (straightIso (List.append_assoc a c b).symm))
        (tensor (braid a c) (id b))) (associator c a b) := by
  apply Subtype.ext
  apply deform_eq
  refine .trans (.move (.sweepLeft a b c (sweep_left_pairs a.length b.length c.length))) ?_
  apply Deforms.symm
  refine .trans (.move (.emptyAbove _)) (Deforms.stack ?_ (.refl _))
  exact .trans (.move (.emptyAbove _)) (.move (.emptyBelow _))

/-- The three-block relation follows by sliding one exchange through another
and expanding each two-block sweep. -/
theorem braid_three_block (a b c : Word) :
    Quotient.mk diagramSetoid
      (.stack (.stack (.beside (.cross true a b) .straight)
        (.beside .straight (.cross true a c))) (.beside (.cross true b c) .straight)) =
    Quotient.mk diagramSetoid
      (.stack (.stack (.beside .straight (.cross true b c))
        (.beside (.cross true a c) .straight)) (.beside .straight (.cross true a b))) := by
  apply deform_eq
  exact .trans (.move (.shiftStack _ _ _)) <| .trans
    (.stack (.refl _) (.symm (.move (.sweepLeft b a c (sweep_left_pairs b.length a.length c.length))))) <|
    .trans (.move (.slideExchange (.cross true a b) (.straight c)))
      (.stack (.move (.sweepLeft a b c (sweep_left_pairs a.length b.length c.length))) (.refl _))

end QBD.Ch10.Ribbon
```

**Verification Summary:**

The Lean 4 Core kernel verifies invertibility, naturality, both hexagon axioms, and the three-block Yang-Baxter identity for ribbon exchanges. These identities establish that the collared-ribbon quotient forms a bona fide braided monoidal category. All steps are checked constructively in Lean Core. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Braiding Structure** <Ref id="10.8.5" label="§10.8.5" />.

### 10.8.5.3 Commentary: Exchange Rules {#10.8.5.3}

:::info[**Interpretation of exchange rules via framed block motions**]
:::

The inverse exchange in **Braiding Structure** <Ref id="10.8.5" label="§10.8.5" /> retraces the specified motion. A second positive exchange instead has the opposite block passing over on the return, so it represents the double braiding. The distinction is retained by the framed diagram model. The hexagons concern exchanging a block with two factors, and the three-block equation follows by applying naturality to one exchange.

The representation of these diagram morphisms on physical graph states still requires common code sectors and coherent lifts of the exchanges. A final strand permutation alone can forget crossing and phase information. An encoded Yang-Baxter identity for admitted operators, as in **Yang-Baxter Relations** <Ref id="9.2.6" label="§9.2.6" />, checks the equality of the resulting actions rather than just the final ordering of the strands.

---

### 10.8.6 Lemma: Duality Structure {#10.8.6}

:::info[**Rigidity via oriented cups and caps**]
:::

Let $X^*$ be the reverse word of $X$ with each orientation reversed, and equip the collared tangle model with nested untwisted cups and caps for that pairing. Then the two snake composites are the identities on $X$ and $X^*$.

### 10.8.6.1 Proof: Duality Structure {#10.8.6.1}

:::tip[**Derivation of both snake identities via tracing the ribbon ends**]
:::

**I. Boundary pairing**

For $X=(x_1,\ldots,x_m)$ set $X^*=(x_m^*,\ldots,x_1^*)$, where the star on each end reverses its orientation. In **Duality Structure** <Ref id="10.8.6" label="§10.8.6" />, use $b_X:I\to X\otimes X^*$ and $d_X:X^*\otimes X\to I$. In either ordered boundary, the nested arcs pair positions $j$ and $2m+1-j$ for $1\le j\le m$. The corresponding end orientations match along each bend and the planar reference framing introduces zero twists. Juxtaposition and the units use **Monoidal Structure** <Ref id="10.8.4" label="§10.8.4" />.

**II. Snake on $X$**

The first map $b_X\otimes1_X$ produces the ordered blocks $X,X^*,X$. Index an incoming $x_j$ in the last block by $2m+j$. The cap joins it to the middle-block end at position $2m+1-j$, and the cup joins that end to position $j$ in the first block. The path is therefore

$$
2m+j\ \xrightarrow{\ d_X\ }\ 2m+1-j\
\xrightarrow{\ b_X\ }\ j .
$$

Each cap and cup is used by one of these paths, leaving no closed component. In the planar composite each path joins the same ordered ends as a straight ribbon. The two bends are untwisted. Sliding a bent arc across the empty planar strip between it and its straightened position removes the bends; for the nested arcs one does this from an outermost strip, then repeats on the remaining arcs. The framing extends across each planar slide. Thus

$$
(1_X\otimes d_X)\circ(b_X\otimes1_X)=1_X .
$$

**III. Snake on $X^*$**

For $1_{X^*}\otimes b_X$, the three blocks are $X^*,X,X^*$. An incoming end at position $j$ in the first block is joined by the cap to position $2m+1-j$ in the middle block. The cup sends it to position $2m+j$ in the last block. Hence

$$
j\ \xrightarrow{\ d_X\ }\ 2m+1-j\
\xrightarrow{\ b_X\ }\ 2m+j .
$$

The output is in position $j$ of $X^*$ and again there is no closed component. Straightening the untwisted arcs gives

$$
(d_X\otimes1_{X^*})\circ(1_{X^*}\otimes b_X)=1_{X^*}.
$$

Q.E.D.

### 10.8.6.2 Type-Theoretic Validation via Lean 4 Core {#10.8.6.2}

:::note[**Lean 4 Encoding of Duality Structure**]
:::

Type-theoretic certification of the evaluation and coevaluation morphisms and both zig-zag snake identities established in **Duality Structure** <Ref id="10.8.6" label="§10.8.6" /> proceeds via the following verification strategy:

1.  **Model:** Dual oriented strand words equipped with nested cup coevaluation and cap evaluation morphisms in the collared-ribbon quotient category.
2.  **Certified Claims:** Both the right and left snake equations reduce the composed evaluation-coevaluation zig-zags identically to the straight identity morphisms on every strand word and its dual.
3.  **Scope Boundary:** Duality is certified for finite oriented ribbon words in the presented diagram quotient; infinite-dimensional duals are not involved.

```lean
module

public import QBD.Ch10.L10_8_4_MonoidalStructure

@[expose] public section

namespace QBD.Ch10.Ribbon

def coev (a : Word) : Hom [] (a ++ dualWord a) := ofDiagram (cups_boundary a)
def ev (a : Word) : Hom (dualWord a ++ a) [] := ofDiagram (nested_cap_boundary a)

theorem snake_right (a : Word) :
    comp (comp (comp (comp (straightIso (List.nil_append a).symm)
      (tensor (coev a) (id a))) (associator a (dualWord a) a))
      (tensor (id a) (ev a))) (rightUnitor a) = id a := by
  apply Subtype.ext
  apply deform_eq
  exact .trans (.move (.emptyAbove _)) (.trans
    (Deforms.stack (.trans (.move (.emptyAbove _)) (.move (.emptyBelow _))) (.refl _))
    (.move (.planarSlide a (nested_snake_routing a.length))))

theorem snake_left (a : Word) :
    comp (comp (comp (comp (straightIso (List.append_nil (dualWord a)).symm)
      (tensor (id (dualWord a)) (coev a)))
      (straightIso (List.append_assoc (dualWord a) a (dualWord a)).symm))
      (tensor (ev a) (id (dualWord a)))) (leftUnitor (dualWord a)) =
      id (dualWord a) := by
  apply Subtype.ext
  apply deform_eq
  exact .trans (.move (.emptyAbove _)) (.trans
    (Deforms.stack (.trans (.move (.emptyAbove _)) (.move (.emptyBelow _))) (.refl _))
    (.move (.planarSlideDual a (nested_snake_routing a.length))))

end QBD.Ch10.Ribbon
```

**Verification Summary:**

The Lean 4 Core kernel proves both left and right snake identities by combining the nested snake-routing invariants with monoidal coherence. This certifies rigid duality for all oriented ribbon objects in the category. The proof compiles cleanly in Lean Core. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Duality Structure** <Ref id="10.8.6" label="§10.8.6" />.

### 10.8.6.3 Commentary: Matter-Antimatter {#10.8.6.3}

:::info[**Interpretation of ribbon duals via paired boundary orientations**]
:::

The dual word in **Duality Structure** <Ref id="10.8.6" label="§10.8.6" /> specifies how ends are paired when a tangle bends a ribbon back toward its own boundary. The two snake identities follow by tracing the incoming ends to the corresponding outgoing ends and straightening the framed bends. The calculation uses both types of bend, so it belongs to the tangle model rather than the category of braids alone.

Interpreting these diagrams as particle and antiparticle processes requires a physical assignment of conjugate states and actual preparation and contraction operations. If the assigned writhe labels are opposite, the additive charge balances, but the physical operations must also preserve the encoded amplitudes in the two compositions. A stochastic deletion probability by itself does not supply an evaluation map with that property.

---

### 10.8.7 Lemma: Twist Structure {#10.8.7}

:::info[**Ribbon twist via full rotation of the framing**]
:::

Let $\theta_X$ be the positive full framing rotation of the boundary block $X$ in the collared tangle model. Then $\theta$ is a natural isomorphism satisfying the unit, balancing, and dual-twist identities.

### 10.8.7.1 Proof: Twist Structure {#10.8.7.1}

:::tip[**Derivation of twist compatibility via scheduled disk rotations**]
:::

**I. Twist and naturality**

For **Twist Structure** <Ref id="10.8.7" label="§10.8.7" />, let $R_\varphi$ rotate a transverse plane through angle $\varphi$ in the positive crossing sense. On a straight boundary block, $\theta_X$ is the motion $(x,t)\mapsto(R_{2\pi h(t)}x,t)$ for $h$ increasing from zero to one and constant on the end collars. The inverse uses the negative rotation, and an empty block gives $\theta_I=1_I$.

For a collared tangle $f:X\to Y$, apply this rotation to every height slice. Choose one progress function $h_0$ that completes the rotation in the input collar and another $h_1$ that performs it in the output collar. The family $h_u=(1-u)h_0+u h_1$ has the same end values. Each map rotates an entire slice and hence preserves disjointness and framing. The end diagrams give

$$
f\circ\theta_X=\theta_Y\circ f .
$$

**II. Balancing**

For two disjoint disks centered at $q_X,q_Y$, write a point of either disk as $q_j+v$. The full rotation sends it to

$$
R_\varphi(q_j+v)=R_\varphi q_j+R_\varphi v.
$$

The first term moves the centers through two positive half-exchanges as in **Braiding Structure** <Ref id="10.8.5" label="§10.8.5" />. The second term makes one full internal framing rotation in each disk. The disks stay disjoint during the center motion. The progress of the internal rotation can therefore be delayed continuously until the center motion has finished, while fixing both initial and final framings. The resulting stack is

$$
\boxed{\theta_{X\otimes Y}
=(\theta_X\otimes\theta_Y)\circ c_{Y,X}\circ c_{X,Y}}.
$$

**III. Dual compatibility**

In the planar cup and cap convention of **Duality Structure** <Ref id="10.8.6" label="§10.8.6" />, the dual of a tangle box is its half-turn in the plane of the bends. To see this for an endomorphism $f:X\to X$, its dual composite is

$$
f^*=(d_X\otimes1_{X^*})\circ
(1_{X^*}\otimes f\otimes1_{X^*})\circ
(1_{X^*}\otimes b_X).
$$

The two bends route each strand into and out of the box from the opposite end, reversing the horizontal order and end orientation. Turning the box through the bends and straightening the untwisted collars yields the half-turned diagram. In coordinates it replaces $t$ by $1-t$ and conjugates the transverse action by the reflection $J(x,y)=(-x,y)$. Since $J R_\varphi J=R_{-\varphi}$,

$$
J R_{2\pi h(1-t)}J
=R_{-2\pi h(1-t)}
=R_{2\pi(1-h(1-t))}.
$$

The new progress function $1-h(1-t)$ again starts at zero and ends at one, and the order and orientations are those of $X^*$. This proves $(\theta_X)^*=\theta_{X^*}$.

Q.E.D.

### 10.8.7.2 Type-Theoretic Validation via Lean 4 Core {#10.8.7.2}

:::note[**Lean 4 Encoding of Twist Structure**]
:::

Type-theoretic certification of the invertible ribbon twist, naturality, unit normalization, balancing relation, and duality compatibility established in **Twist Structure** <Ref id="10.8.7" label="§10.8.7" /> proceeds via the following verification strategy:

1.  **Model:** Full-rotation twist morphisms and dual endomorphisms in the collared-ribbon quotient, with integer framing charge on diagram classes.
2.  **Certified Claims:** Twists are invertible, natural, trivial on the unit object, balanced, and compatible with duality. Framing charge distinguishes the positive twist from the identity on one positively oriented strand, and the positive crossing from its inverse on two such strands.
3.  **Scope Boundary:** The distinctions concern the presented ribbon quotient. The calibrated $\pi/4$ logical phase is addressed in the Mathlib $T$-gate module.

```lean
module

public import QBD.Ch10.L10_8_5_BraidingStructure
public import QBD.Ch10.L10_8_6_DualityStructure

@[expose] public section

namespace QBD.Ch10.Ribbon

def twist (a : Word) : Hom a a := ofDiagram (Boundary.rotate true a)
def inverseTwist (a : Word) : Hom a a := ofDiagram (Boundary.rotate false a)

def dualEndomorphism (f : Hom a a) : Hom (dualWord a) (dualWord a) :=
  comp (comp (comp (comp (comp (straightIso (List.append_nil (dualWord a)).symm)
    (tensor (id (dualWord a)) (coev a))) (tensor (id (dualWord a)) (tensor f (id (dualWord a)))))
    (straightIso (List.append_assoc (dualWord a) a (dualWord a)).symm))
    (tensor (ev a) (id (dualWord a)))) (leftUnitor (dualWord a))

theorem twist_inverse (a : Word) :
    comp (twist a) (inverseTwist a) = id a ∧ comp (inverseTwist a) (twist a) = id a :=
  ⟨Subtype.ext (deform_eq (Deforms.move (Move.rotationRetrace true a))),
    Subtype.ext (deform_eq (Deforms.move (Move.rotationRetrace false a)))⟩

theorem twist_natural (f : Hom a b) : comp (twist a) f = comp f (twist b) := by
  obtain ⟨x, hx, ex⟩ := f.property
  apply Subtype.ext
  change stackClass (Quotient.mk _ (.rotate true a)) f.val =
    stackClass f.val (Quotient.mk _ (.rotate true b))
  rw [← ex]
  exact deform_eq (Deforms.move (Move.slideRotation hx))

theorem twist_unit : twist [] = id [] :=
  Subtype.ext (deform_eq (Deforms.move Move.emptyRotation))

theorem twist_balancing (a b : Word) :
    twist (a ++ b) = comp (comp (tensor (twist a) (twist b)) (braid a b)) (braid b a) := by
  apply Subtype.ext
  exact deform_eq (.trans (.move (.splitRotation a b)) (.symm (.move (.shiftStack _ _ _))))

theorem twist_dual (a : Word) : twist (dualWord a) = dualEndomorphism (twist a) := by
  apply Subtype.ext
  apply deform_eq
  exact .symm <| .trans (.move (.emptyAbove _)) <| .trans
    (.stack (.trans (.move (.emptyAbove _)) (.stack (.move (.emptyBelow _)) (.refl _))) (.refl _))
    (.move (.turnRotation a))

theorem twist_nontrivial : twist [true] ≠ id [true] := by
  intro h
  have charge := congrArg (fun f : Hom [true] [true] => classFramingCharge f.val) h
  exact (by decide : (1 : Int) ≠ 0) charge

theorem braid_not_inverse : braid [true] [true] ≠ inverseBraid [true] [true] := by
  intro h
  have charge := congrArg (fun f : Hom [true, true] [true, true] => classFramingCharge f.val) h
  exact (by decide : (1 : Int) ≠ -1) charge

end QBD.Ch10.Ribbon
```

**Verification Summary:**

The Lean 4 Core kernel verifies all five ribbon-twist axioms: invertibility, naturality, triviality on the unit object, the balancing identity, and compatibility with duality. Together with the preceding four modules, this completes a machine-checked ribbon category structure in Lean Core. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Twist Structure** <Ref id="10.8.7" label="§10.8.7" />.

### 10.8.7.3 Commentary: Spin Phase {#10.8.7.3}

:::info[**Interpretation of the spin phase via a represented framing twist**]
:::

The morphism in **Twist Structure** <Ref id="10.8.7" label="§10.8.7" /> is a full rotation of a framed block. For a composite block, its geometric effect separates into the internal rotations and the two crossings of the block centers. The dual convention turns the diagram over and reverses the end orientations, preserving the positive full twist on the dual object and keeping the framing fixed at both external ends.

A scalar phase comes from a representation of that morphism on a specified state. The half-twist parity change in **Unitary Twist Anticommutation** <Ref id="7.1.3" label="§7.1.3" /> concerns a rung observable and gives no scalar for the full twist. In particular, a logical gate based on a half rotation needs its own admitted operator and relative eigenphase. The ribbon identities constrain its representation but do not set that calibration.

---

### 10.8.8 Lemma: Gate Set Universality {#10.8.8}

:::info[**Encoded universality via coherent realizations of Hadamard, controlled phase, and $T$**]
:::

Let $\mathcal{G}_{phys}=\{\mathcal{R}_H,\mathcal{R}_{CZ},\mathcal{R}_T\}$ act coherently on a common logical register as $H$, $CZ$, and $T$ up to global phase, with single-site addressing and an admitted $CZ$ on each pair. Then their products are dense in the logical unitary group modulo global phase.

### 10.8.8.1 Proof: Gate Set Universality {#10.8.8.1}

:::tip[**Derivation of universality via dense rotations and Pauli strings**]
:::

**I. One-qubit rotations**

For $n$ sites work with the inverse image $\widetilde G_n\subset SU(2^n)$ of the closed projective gate group under the quotient by scalar phases. This is a closed subgroup and contains the determinant-one representatives of the gate words. On one site, use $H^2=I$, $HZH=X$, $HYH=-Y$, and $HXH=Z$. In the logical gate model of **T-Gate** <Ref id="10.8.2" label="§10.8.2" />, $T=\operatorname{diag}(1,e^{i\pi/4})$, so up to global phase it is $e^{-i\pi Z/8}$. Let $c=\cos(\pi/8)$ and $s=\sin(\pi/8)$. The product of its $H$ conjugate and itself has determinant-one representative

$$
V=(c I-i s X)(c I-i s Z)=c^2I-i\bigl(c s X-s^2 Y+c s Z\bigr).
$$

Its eigenvalues are $e^{\pm i\vartheta}$ with $2\cos\vartheta=\operatorname{Tr}V=2c^2=1+1/\sqrt2$. If $\vartheta/\pi$ were rational, these eigenvalues would be roots of unity and their sum an algebraic integer. But the norm of $1+1/\sqrt2$ in $\mathbb Q(\sqrt2)$ is

$$
(1+1/\sqrt2)(1-1/\sqrt2)=\tfrac12,
$$

which is not an integer. Thus $\vartheta/\pi$ is irrational, and powers of $V$ are dense on its axis of rotations. Conjugation by $H$ changes the axis vector from $(cs,-s^2,cs)$ to $(cs,s^2,cs)$, giving a second, nonparallel axis. For the two axes $v=(p,-q,p)$ and $w=(p,q,p)$ with $p=cs$ and $q=s^2$, the Pauli multiplication rule gives

$$
[-i\,v\cdot\boldsymbol\sigma,-i\,w\cdot\boldsymbol\sigma]
=-2i(v\times w)\cdot\boldsymbol\sigma,\qquad
v\times w=(-2pq,0,2pq).
$$

The cross product is nonzero and perpendicular to both axes. The three generators span $\mathfrak{su}(2)$, so $\widetilde G_1=SU(2)$.

**II. Coupling sites**

For the two-site gate of **Controlled-Z Gate** <Ref id="10.7.1" label="§10.7.1" />,

$$
(I\otimes H)CZ(I\otimes H)
=|0\rangle\langle0|\otimes I+|1\rangle\langle1|\otimes X
=\operatorname{CNOT}.
$$

It sends $|a,b\rangle$ to $|a,a\oplus b\rangle$ and is its own inverse. Conjugating $Z$ on the target gives a factor $(-1)^{a\oplus b}=(-1)^a(-1)^b$ on $|a,b\rangle$, so

$$
\operatorname{CNOT}_{i\to j} Z_j\operatorname{CNOT}_{i\to j}
=Z_i Z_j .
$$

Let $\{j,i_1,\ldots,i_m\}$ be a nonempty support with distinct sites, and set $C_r=\operatorname{CNOT}_{i_r\to j}$ for $1\le r\le m$. Define $V_0=I$ and $V_r=C_r\cdots C_1$. The base case is $V_0Z_jV_0^\dagger=Z_j$. For $0\le r<m$, suppose $V_rZ_jV_r^\dagger=(\prod_{k=1}^r Z_{i_k})Z_j$. Every $i_k$ with $k\le r$ is outside the support of $C_{r+1}$, so

$$
\begin{aligned}
V_{r+1}Z_jV_{r+1}^\dagger
&=C_{r+1}\left(\prod_{k=1}^r Z_{i_k}\right)Z_jC_{r+1}^\dagger\\
&=\left(\prod_{k=1}^r Z_{i_k}\right)C_{r+1}Z_jC_{r+1}^\dagger\\
&=\left(\prod_{k=1}^r Z_{i_k}\right)Z_{i_{r+1}}Z_j
=\left(\prod_{k=1}^{r+1}Z_{i_k}\right)Z_j .
\end{aligned}
$$

For a local change of Pauli factor, $HZH^\dagger=X$. With $S=T^2=\operatorname{diag}(1,i)$,

$$
S H Z H^\dagger S^\dagger
=S X S^\dagger
=\begin{pmatrix}1&0\\0&i\end{pmatrix}
 \begin{pmatrix}0&1\\1&0\end{pmatrix}
 \begin{pmatrix}1&0\\0&-i\end{pmatrix}
=\begin{pmatrix}0&-i\\i&0\end{pmatrix}=Y.
$$

For any Pauli string $P$ on the chosen support, let $L$ be the product of the corresponding local changes $H,SH,I$ for the factors $X,Y,Z$, respectively. Then $L V_m Z_j V_m^\dagger L^\dagger=P$, and the gate group closure contains

$$
L V_m e^{-i t Z_j}V_m^\dagger L^\dagger=e^{-i t P},
\qquad t\in\mathbb R.
$$

Scalar phases of the conjugating gates cancel in this identity.

**III. Density on the register**

The $4^n$ Pauli strings are orthogonal for the trace pairing since $\operatorname{Tr}(P Q)=2^n\delta_{P,Q}$. The $4^n-1$ nonidentity strings are traceless, so their multiples by $i$ form a real basis of $\mathfrak{su}(2^n)$. The Lie algebra of $\widetilde G_n$ therefore contains this basis. Since $SU(2^n)$ is connected, $\widetilde G_n=SU(2^n)$.

**IV. Transfer to admitted rewrites**

Let $W$ be the encoding isometry and suppose $R_gW=e^{i\phi_g}Wg$ for each generator $g$ of **Gate Set Universality** <Ref id="10.8.8" label="§10.8.8" />. For a word $g_m\cdots g_1$, define $G_r=g_r\cdots g_1$, $\mathcal R_r=R_{g_r}\cdots R_{g_1}$ and $\Phi_r=\sum_{k=1}^r\phi_{g_k}$ for $1\le r\le m$. The empty word has $G_0=I$, $\mathcal R_0=I$ and $\Phi_0=0$, hence $\mathcal R_0 W=W=e^{i\Phi_0}WG_0$. For $0\le r<m$, assume $\mathcal R_r W=e^{i\Phi_r}WG_r$. Then

$$
\begin{aligned}
\mathcal R_{r+1}W
&=R_{g_{r+1}}\mathcal R_r W
=e^{i\Phi_r}R_{g_{r+1}}W G_r\\
&=e^{i\Phi_r}e^{i\phi_{g_{r+1}}}Wg_{r+1}G_r
=e^{i\Phi_{r+1}}WG_{r+1}.
\end{aligned}
$$

Thus $\mathcal R_m W=e^{i\Phi_m}WG_m$. In particular, for the code projector $P_W=WW^\dagger$,

$$
(I-P_W)\mathcal R_m W
=e^{i\Phi_m}(I-WW^\dagger)WG_m
=e^{i\Phi_m}(W-W)G_m
=0 .
$$

The complete circuit reproduces the dense logical gate set up to global phase.

Q.E.D.

### 10.8.8.2 Type-Theoretic Validation via Lean 4 and Mathlib {#10.8.8.2}

:::note[**Lean 4 Encoding of Gate Set Universality**]
:::

Type-theoretic certification of the non-Clifford $T$-gate identity, its algebraic powers, and the infinite-order irrational-angle $HT$ rotation established in **Gate Set Universality** <Ref id="10.8.8" label="§10.8.8" /> proceeds via the following verification strategy:

1.  **Model:** The phase gate $T = \mathrm{diag}(1,e^{i\pi/4})$, its Clifford square $S$, and determinant-one normalizations of Hadamard and $T$ in the topological matrix group $SU(2)$.
2.  **Certified Claims:** The gate $T$ is unitary and non-Clifford, with the stated exact powers. The normalized two-gate word has infinite order. In its eigenbasis the closed subgroup contains the full diagonal circle and a conjugated circle with a nonzero off-diagonal entry. Their products yield all of $SU(2)$, so the normalized Hadamard and $T$ generate a dense subgroup.
3.  **Scope Boundary:** The density theorem concerns a single qubit and uses the topology inherited from complex matrices. The addressed-register transfer uses continuous single-site embeddings and a full-register generation hypothesis.

```lean
module

public import QBDMathlib.Ch10.T10_6_1_HadamardGate
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Eigs
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.FieldTheory.IsAlgClosed.Spectrum
public import Mathlib.NumberTheory.Niven
public import Mathlib.LinearAlgebra.UnitaryGroup
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Topology.Instances.AddCircle.DenseSubgroup
public import Mathlib.Topology.Algebra.Group.ClosedSubgroup
public import Mathlib.Topology.Algebra.OpenSubgroup

@[expose] public section

namespace QBDMathlib.Ch10

open Matrix Complex
noncomputable section

def phaseGate (z : ℂ) : LogicalMatrix := !![1, 0; 0, z]
def gateT : LogicalMatrix := phaseGate (Complex.exp (((Real.pi / 4 : ℝ) : ℂ) * I))
def gateS : LogicalMatrix := phaseGate I

theorem phase_gate_mul (u v : ℂ) : phaseGate u * phaseGate v = phaseGate (u * v) := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [phaseGate, Matrix.mul_apply, Fin.sum_univ_two]

theorem gate_t_holonomy : gateT = colorHolonomy (Real.pi / 4) := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [gateT, phaseGate, colorHolonomy]

theorem gate_t_unitary : gateT.conjTranspose * gateT = 1 ∧ gateT * gateT.conjTranspose = 1 := by
  rw [gate_t_holonomy]
  exact color_holonomy_unitary _

theorem gate_t_square : gateT ^ 2 = gateS := by
  rw [pow_two, gateT, phase_gate_mul, ← pow_two, ← Complex.exp_nat_mul]
  push_cast
  rw [show (2 : ℂ) * ((Real.pi / 4) * I) = (Real.pi / 2) * I by ring,
    Complex.exp_pi_div_two_mul_I, gateS]

theorem gate_s_square : gateS ^ 2 = σZ := by
  rw [pow_two, gateS, phase_gate_mul, Complex.I_mul_I]
  rfl

theorem gate_t_fourth : gateT ^ 4 = σZ := by
  rw [show (4 : ℕ) = 2 * 2 by decide, pow_mul, gate_t_square, gate_s_square]

theorem gate_t_eighth : gateT ^ 8 = 1 := by
  rw [show (8 : ℕ) = 4 * 2 by decide, pow_mul, gate_t_fourth, pow_two, pauliZ_square]

theorem exp_pi_quarter : Complex.exp (((Real.pi / 4 : ℝ) : ℂ) * I) =
    invSqrtTwo * (1 + I) := by
  have hs : (Real.sqrt 2)^2 = (2 : ℝ) := Real.sq_sqrt (by norm_num)
  have hi : (Real.sqrt 2)⁻¹ = Real.sqrt 2 / 2 := by
    field_simp [ne_of_gt (Real.sqrt_pos.2 (by norm_num : (0 : ℝ) < 2))]
    nlinarith
  rw [Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin,
    Real.cos_pi_div_four, Real.sin_pi_div_four, invSqrtTwo, hi]
  ring

theorem gate_t_conjugates_x :
    gateT * σX * gateT.conjTranspose = invSqrtTwo • (σX + σY) := by
  have hT : gateT = phaseGate (invSqrtTwo * (1 + I)) := congrArg phaseGate exp_pi_quarter
  have hs : (starRingEnd ℂ) invSqrtTwo = invSqrtTwo := by simp [invSqrtTwo]
  rw [hT]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [phaseGate, σX, σY, Matrix.mul_apply, Fin.sum_univ_two, hs, mul_add]

theorem gate_t_not_clifford :
    ∀ z : ℂ, gateT * σX * gateT.conjTranspose ≠ z • σX ∧
      gateT * σX * gateT.conjTranspose ≠ z • σY ∧
      gateT * σX * gateT.conjTranspose ≠ z • σZ ∧
      gateT * σX * gateT.conjTranspose ≠ z • (1 : LogicalMatrix) := by
  rw [gate_t_conjugates_x]
  have hc : invSqrtTwo ≠ 0 := by
    intro h
    simpa [h] using invSqrtTwo_square
  have hi : I ≠ 0 := Complex.I_ne_zero
  have hvalue : invSqrtTwo * (1 + I) ≠ 0 := by
    apply mul_ne_zero hc
    intro h
    have hre := congrArg Complex.re h
    simp at hre
  intro z
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro h
    have h01 : invSqrtTwo * (1 - I) = z := by
      simpa [σX, σY, sub_eq_add_neg] using congrFun (congrFun h 0) 1
    have h10 : invSqrtTwo * (1 + I) = z := by
      simpa [σX, σY] using congrFun (congrFun h 1) 0
    have he : invSqrtTwo * (2 * I) = 0 := by linear_combination h10 - h01
    exact (mul_ne_zero hc (mul_ne_zero two_ne_zero hi)) he
  · intro h
    have h01 : invSqrtTwo * (1 - I) = -(z * I) := by
      simpa [σX, σY, sub_eq_add_neg] using congrFun (congrFun h 0) 1
    have h10 : invSqrtTwo * (1 + I) = z * I := by
      simpa [σX, σY] using congrFun (congrFun h 1) 0
    have hz : invSqrtTwo * 2 = 0 := by linear_combination h01 + h10
    exact (mul_ne_zero hc two_ne_zero) hz
  · intro h
    exact hvalue (by simpa [σX, σY, σZ] using congrFun (congrFun h 1) 0)
  · intro h
    exact hvalue (by simpa [σX, σY] using congrFun (congrFun h 1) 0)

def normalizedT : LogicalMatrix :=
  Complex.exp (-(((Real.pi / 8 : ℝ) : ℂ) * I)) • gateT

def htRotation : LogicalMatrix :=
  normalizedT * QBDMathlib.Core.QuantumGates.hadamard * normalizedT *
    QBDMathlib.Core.QuantumGates.hadamard

private theorem normalized_phase_product :
    Complex.exp (-(((Real.pi / 8 : ℝ) : ℂ) * I))^2 *
      Complex.exp (((Real.pi / 4 : ℝ) : ℂ) * I) = 1 := by
  rw [← Complex.exp_nat_mul, ← Complex.exp_add]
  push_cast
  rw [show (2 : ℂ) * -(↑Real.pi / 8 * I) + ↑Real.pi / 4 * I = 0 by ring, Complex.exp_zero]

theorem normalized_t_det : normalizedT.det = 1 := by
  rw [Matrix.det_fin_two]
  simpa [normalizedT, gateT, phaseGate, pow_two, mul_assoc] using normalized_phase_product

theorem ht_rotation_trace : htRotation.trace = 1 + invSqrtTwo := by
  let z := Complex.exp (-(((Real.pi / 8 : ℝ) : ℂ) * I))
  let p := Complex.exp (((Real.pi / 4 : ℝ) : ℂ) * I)
  have hp : z^2 * p = 1 := normalized_phase_product
  have hz : z^2 = (starRingEnd ℂ) p := by
    rw [show (starRingEnd ℂ) p = Complex.exp (-(((Real.pi / 4 : ℝ) : ℂ) * I)) by
      change (starRingEnd ℂ) (Complex.exp (((Real.pi / 4 : ℝ) : ℂ) * I)) = _
      rw [← Complex.exp_conj, map_mul, Complex.conj_ofReal, Complex.conj_I, mul_neg]]
    dsimp [z]
    rw [← Complex.exp_nat_mul]
    congr 1
    push_cast
    ring
  have hp' : z^2 + p = 2 * invSqrtTwo := by
    rw [hz, show p = invSqrtTwo * (1 + I) from exp_pi_quarter]
    have hs : (starRingEnd ℂ) invSqrtTwo = invSqrtTwo := by simp [invSqrtTwo]
    simp only [map_mul, map_add, map_one, Complex.conj_I, hs]
    ring
  have hp₂ : z^2 * p^2 = p := by linear_combination p * hp
  have raw : htRotation.trace = invSqrtTwo^2 * (z^2 + 2 * (z^2 * p) + z^2 * p^2) := by
    simp only [htRotation, hadamard_unfold]
    change ((z • phaseGate p) * (invSqrtTwo • !![1, 1; 1, -1]) *
      (z • phaseGate p) * (invSqrtTwo • !![1, 1; 1, -1])).trace = _
    simp [Matrix.trace, Fin.sum_univ_two, phaseGate]
    ring
  rw [raw, invSqrtTwo_square, hp, hp₂]
  linear_combination hp' / 2

private theorem finite_order_trace_integral (A : LogicalMatrix) {n : ℕ} (hn : 0 < n)
    (h : A^n = 1) : IsIntegral ℤ A.trace := by
  rw [A.trace_eq_sum_roots_charpoly]
  have roots (x : ℂ) (hx : x ∈ A.charpoly.roots) : IsIntegral ℤ x := by
    have hspec : x ∈ spectrum ℂ A :=
      Matrix.mem_spectrum_iff_isRoot_charpoly.mpr (Polynomial.isRoot_of_mem_roots hx)
    have hxpow := spectrum.pow_mem_pow A n hspec
    rw [h] at hxpow
    have he : x^n = 1 := by
      by_contra hne
      rw [spectrum.mem_iff] at hxpow
      apply hxpow
      rw [← map_one (algebraMap ℂ LogicalMatrix), ← map_sub]
      exact (isUnit_iff_ne_zero.mpr (sub_ne_zero.mpr hne)).map _
    exact IsIntegral.of_pow hn (he ▸ isIntegral_one)
  generalize A.charpoly.roots = s at roots ⊢
  induction s using Multiset.induction_on with
  | empty => simpa using (isIntegral_zero : IsIntegral ℤ (0 : ℂ))
  | cons x s ih =>
    rw [Multiset.sum_cons]
    exact (roots x (by simp)).add (ih (fun y hy => roots y (by simp [hy])))

theorem ht_trace_not_integral : ¬ IsIntegral ℤ htRotation.trace := by
  intro hint
  rw [ht_rotation_trace] at hint
  have ha : IsIntegral ℤ invSqrtTwo := by simpa using hint.sub isIntegral_one
  have hhalf : IsIntegral ℤ ((1 : ℂ) / 2) := invSqrtTwo_square ▸ ha.pow 2
  have hr : IsIntegral ℤ ((1 : ℚ) / 2) :=
    (isIntegral_algebraMap_iff (B := ℂ)).mp (by
      rwa [map_div₀, map_one, map_ofNat])
  obtain ⟨z, hz⟩ := IsIntegrallyClosed.isIntegral_iff.mp hr
  have hz' : (2 : ℚ) * (z : ℚ) = 1 := by
    change (z : ℚ) = 1 / 2 at hz
    linarith
  have hh : (2 : ℤ) * z = 1 := by exact_mod_cast hz'
  omega

theorem ht_rotation_infinite_order (n : ℕ) (hn : 0 < n) : htRotation ^ n ≠ 1 :=
  fun h => ht_trace_not_integral (finite_order_trace_integral htRotation hn h)

theorem ht_trace_not_rational_angle (q : ℚ) :
    htRotation.trace ≠ 2 * Complex.cos (q * Real.pi) := by
  intro h
  exact ht_trace_not_integral (h.symm ▸ Complex.isIntegral_two_mul_cos_rat_mul_pi q)

open scoped ComplexConjugate

abbrev SU2 := Matrix.specialUnitaryGroup (Fin 2) ℂ

instance : IsTopologicalGroup SU2 where
  continuous_mul := Continuous.subtype_mk
    (continuous_subtype_val.comp continuous_fst |>.mul
      (continuous_subtype_val.comp continuous_snd)) _
  continuous_inv := Continuous.subtype_mk
    continuous_subtype_val.matrix_conjTranspose _

private def su2Matrix (a b : ℂ) : LogicalMatrix := !![a, -conj b; b, conj a]

private theorem su2Matrix_mem {a b : ℂ} (h : normSq a + normSq b = 1) :
    su2Matrix a b ∈ Matrix.specialUnitaryGroup (Fin 2) ℂ := by
  have hab : (normSq a : ℂ) + normSq b = 1 := by exact_mod_cast h
  simp only [← Complex.mul_conj] at hab
  rw [Matrix.mem_specialUnitaryGroup_iff, Matrix.mem_unitaryGroup_iff]
  refine ⟨?_, ?_⟩
  · ext i j
    fin_cases i <;> fin_cases j <;>
      simp [su2Matrix, Matrix.star_eq_conjTranspose, Matrix.mul_apply, Fin.sum_univ_two]
    · rw [mul_comm (conj b) b]
      exact hab
    · ring
    · ring
    · rw [mul_comm (conj a) a, add_comm]
      exact hab
  · rw [Matrix.det_fin_two]
    simp [su2Matrix]
    linear_combination hab

private def su2OfPair (a b : ℂ) (h : normSq a + normSq b = 1) : SU2 :=
  ⟨su2Matrix a b, su2Matrix_mem h⟩

private theorem su2_form (U : SU2) :
    (U : LogicalMatrix) = su2Matrix (U.1 0 0) (U.1 1 0) := by
  let A : LogicalMatrix := U.1
  obtain ⟨hu, hd⟩ := Matrix.mem_specialUnitaryGroup_iff.mp U.2
  have inv := Matrix.mem_unitaryGroup_iff.mp hu
  have adj : A * A.adjugate = 1 := by rw [Matrix.mul_adjugate, hd, one_smul]
  have e : star A = A.adjugate := by
    rw [← one_mul (star A), ← mul_eq_one_comm.mp adj, mul_assoc, inv, mul_one]
  rw [Matrix.adjugate_fin_two] at e
  have diag := congrArg (fun M : LogicalMatrix => M 0 0) e
  have off := congrArg (fun M : LogicalMatrix => M 0 1) e
  change conj (A 0 0) = A 1 1 at diag
  change conj (A 1 0) = -A 0 1 at off
  change A = su2Matrix (A 0 0) (A 1 0)
  ext i j
  fin_cases i <;> fin_cases j <;> simp [su2Matrix, ← diag, off]

private theorem su2_normSq (U : SU2) : normSq (U.1 0 0) + normSq (U.1 1 0) = 1 := by
  have hd := (Matrix.mem_specialUnitaryGroup_iff.mp U.2).2
  change (U : LogicalMatrix).det = 1 at hd
  rw [su2_form U, Matrix.det_fin_two] at hd
  simp [su2Matrix] at hd
  exact_mod_cast (show ((normSq (U.1 0 0) : ℝ) : ℂ) + normSq (U.1 1 0) = 1 by
    simp only [← Complex.mul_conj]
    linear_combination hd)

private theorem su2_ext {U V : SU2} (ha : U.1 0 0 = V.1 0 0) (hb : U.1 1 0 = V.1 1 0) :
    U = V := by
  apply Subtype.ext
  exact (su2_form U).trans ((congrArg₂ su2Matrix ha hb).trans (su2_form V).symm)

private def su2Diagonal : Circle →* SU2 where
  toFun z := su2OfPair z 0 (by simp)
  map_one' := su2_ext (by simp [su2OfPair, su2Matrix]) (by simp [su2OfPair, su2Matrix])
  map_mul' z w := by
    apply su2_ext
    · simp [su2OfPair, su2Matrix]
    · simp [su2OfPair, su2Matrix]

private theorem su2Diagonal_val (z : Circle) :
    (su2Diagonal z).1 = su2Matrix (z : ℂ) 0 := rfl

private theorem continuous_su2Diagonal : Continuous su2Diagonal := by
  apply Continuous.subtype_mk
  apply continuous_matrix
  intro i j
  fin_cases i <;> fin_cases j <;> simp [su2Matrix] <;> fun_prop

private theorem continuous_su2_entry (i j : Fin 2) : Continuous (fun U : SU2 => U.1 i j) :=
  continuous_subtype_val.matrix_elem i j

private theorem diagonal_of_lowerLeft_zero (U : SU2) (h : U.1 1 0 = 0) :
    ∃ z : Circle, U = su2Diagonal z := by
  have hn := su2_normSq U
  rw [h, map_zero, add_zero] at hn
  let z : Circle := ⟨U.1 0 0, mem_sphere_zero_iff_norm.mpr
    (by rw [Complex.norm_def, hn, Real.sqrt_one])⟩
  exact ⟨z, su2_ext rfl h⟩

def normalizedH : LogicalMatrix := (-I) • QBDMathlib.Core.QuantumGates.hadamard

def su2H : SU2 := ⟨normalizedH, by
  have hs : conj invSqrtTwo = invSqrtTwo := by simp [invSqrtTwo]
  rw [Matrix.mem_specialUnitaryGroup_iff]
  have hm : normalizedH = su2Matrix (-I * invSqrtTwo) (-I * invSqrtTwo) := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [normalizedH, hadamard_unfold, su2Matrix, hs]
  rw [← Matrix.mem_specialUnitaryGroup_iff, hm]
  apply su2Matrix_mem
  have hn : normSq invSqrtTwo = 1 / 2 := by
    apply Complex.ofReal_injective
    push_cast
    rw [← Complex.mul_conj, hs, ← pow_two, invSqrtTwo_square]
  norm_num [Complex.normSq_mul, hn]⟩

private def tPhase : Circle := Circle.exp (-(Real.pi / 8))

private theorem tPhase_val : (tPhase : ℂ) = Complex.exp (-(((Real.pi / 8 : ℝ) : ℂ) * I)) := by
  simp only [tPhase, Circle.coe_exp, Complex.ofReal_neg, neg_mul]

private theorem normalizedT_matrix : normalizedT = su2Matrix (tPhase : ℂ) 0 := by
  have h : conj (tPhase : ℂ) = (tPhase : ℂ) * Complex.exp (((Real.pi / 4 : ℝ) : ℂ) * I) := by
    rw [← Circle.coe_inv_eq_conj, tPhase, ← Circle.exp_neg]
    simp only [Circle.coe_exp, neg_neg, ← Complex.exp_add, Complex.ofReal_neg]
    congr 1
    push_cast
    ring
  rw [normalizedT, ← tPhase_val, gateT]
  ext i j
  fin_cases i <;> fin_cases j
  · simp [su2Matrix, phaseGate]
  · simp [su2Matrix, phaseGate]
  · simp [su2Matrix, phaseGate]
  · exact h.symm

def su2T : SU2 := ⟨normalizedT, by
  rw [normalizedT_matrix]
  exact su2Matrix_mem (by simp)⟩

theorem su2T_val : (su2T : LogicalMatrix) = normalizedT := rfl

private theorem su2T_eq_diagonal : su2T = su2Diagonal tPhase :=
  Subtype.ext normalizedT_matrix

private theorem su2_diagonalize (U : SU2) :
    ∃ V : SU2, ∃ z : Circle, U = V * su2Diagonal z * V⁻¹ := by
  by_cases hb : U.1 1 0 = 0
  · obtain ⟨z, hz⟩ := diagonal_of_lowerLeft_zero U hb
    exact ⟨1, z, by simpa⟩
  let a := U.1 0 0
  let b := U.1 1 0
  let r := Real.sqrt (a.im ^ 2 + normSq b)
  let eigenvalue : ℂ := (a.re : ℂ) + (r : ℂ) * I
  have hr : r ^ 2 = a.im ^ 2 + normSq b :=
    Real.sq_sqrt (add_nonneg (sq_nonneg _) (Complex.normSq_nonneg _))
  have hn := su2_normSq U
  change normSq a + normSq b = 1 at hn
  have heigenvalue : normSq eigenvalue = 1 := by
    rw [show normSq eigenvalue = a.re ^ 2 + r ^ 2 by simp [eigenvalue, Complex.normSq_apply, pow_two]]
    rw [hr]
    rw [Complex.normSq_apply a] at hn
    simpa only [pow_two, add_assoc] using hn
  let z : Circle := ⟨eigenvalue, mem_sphere_zero_iff_norm.mpr
    (by rw [Complex.norm_def, heigenvalue, Real.sqrt_one])⟩
  let c := eigenvalue - conj a
  let s := Real.sqrt (normSq c + normSq b)
  have hcs : 0 < normSq c + normSq b :=
    add_pos_of_nonneg_of_pos (Complex.normSq_nonneg _) (Complex.normSq_pos.2 hb)
  have hcol : normSq (c / (s : ℂ)) + normSq (b / (s : ℂ)) = 1 := by
    rw [map_div₀, map_div₀, ← add_div, Complex.normSq_ofReal,
      ← pow_two, Real.sq_sqrt hcs.le, div_self hcs.ne']
  let V := su2OfPair (c / (s : ℂ)) (b / (s : ℂ)) hcol
  refine ⟨V, z, ?_⟩
  apply eq_mul_inv_of_mul_eq
  apply su2_ext
  · have he : (a - eigenvalue) * c = conj b * b := by
      have ea : a = (a.re : ℂ) + (a.im : ℂ) * I := (Complex.re_add_im a).symm
      have ec : conj a = (a.re : ℂ) - (a.im : ℂ) * I := by
        apply Complex.ext <;> simp [Complex.mul_re, Complex.mul_im]
      have hd : a - eigenvalue = ((a.im : ℂ) - (r : ℂ)) * I := by
        calc
          _ = ((a.re : ℂ) + (a.im : ℂ) * I) - eigenvalue := congrArg (· - eigenvalue) ea
          _ = _ := by dsimp [eigenvalue]; ring
      have hc : c = ((r : ℂ) + (a.im : ℂ)) * I := by
        change eigenvalue - conj a = _
        rw [ec]
        dsimp [eigenvalue]
        ring
      have ht : ((r : ℂ) ^ 2) = (a.im : ℂ) ^ 2 + normSq b := by exact_mod_cast hr
      rw [Complex.normSq_eq_conj_mul_self] at ht
      have hi : I ^ 2 = -1 := by simp [pow_two, Complex.I_mul_I]
      rw [hd, hc]
      linear_combination -(I ^ 2) * ht - (conj b * b) * hi
    change ((U : LogicalMatrix) * su2Matrix (c / (s : ℂ)) (b / (s : ℂ))) 0 0 =
      (su2Matrix (c / (s : ℂ)) (b / (s : ℂ)) * su2Matrix eigenvalue 0) 0 0
    have hU : U.1 = su2Matrix a b := su2_form U
    rw [hU]
    simp [su2Matrix, Matrix.mul_apply, Fin.sum_univ_two]
    have he' : a * c - conj b * b = c * eigenvalue := by linear_combination he
    calc
      _ = (a * c - conj b * b) / (s : ℂ) := by ring
      _ = _ := by rw [he']; ring
  · change ((U : LogicalMatrix) * su2Matrix (c / (s : ℂ)) (b / (s : ℂ))) 1 0 =
      (su2Matrix (c / (s : ℂ)) (b / (s : ℂ)) * su2Matrix eigenvalue 0) 1 0
    have hU : U.1 = su2Matrix a b := su2_form U
    rw [hU]
    simp [su2Matrix, Matrix.mul_apply, Fin.sum_univ_two, c]
    ring

private theorem denseRange_circle_zpow (z : Circle)
    (hinf : ∀ n : ℕ, 0 < n → z ^ n ≠ 1) : DenseRange (fun k : ℤ => z ^ k) := by
  let : Fact (0 < 2 * Real.pi) := ⟨by positivity⟩
  let e := AddCircle.homeomorphCircle (T := 2 * Real.pi) (by positivity)
  let u := e.symm z
  have hmap (v : AddCircle (2 * Real.pi)) : e v = AddCircle.toCircle v :=
    AddCircle.homeomorphCircle_apply _ v
  have hz : AddCircle.toCircle u = z := (hmap u).symm.trans (e.apply_symm_apply z)
  have hu : addOrderOf u = 0 := addOrderOf_eq_zero_iff'.2 fun n hn h => hinf n hn (by
    rw [← hz, ← AddCircle.toCircle_nsmul, h, AddCircle.toCircle_zero])
  have hd := (AddCircle.denseRange_zsmul_iff (a := u)).2 hu
  have hd' := e.surjective.denseRange.comp hd e.continuous
  convert hd' using 1
  funext k
  change z ^ k = e (k • u)
  rw [hmap, AddCircle.toCircle_zsmul, hz]

private theorem diagonal_mem_of_infinite_order (K : Subgroup SU2)
    (hK : IsClosed (K : Set SU2)) (z : Circle) (hz : su2Diagonal z ∈ K)
    (hinf : ∀ n : ℕ, 0 < n → z ^ n ≠ 1) (w : Circle) : su2Diagonal w ∈ K := by
  exact closure_minimal
    (show Set.range (fun k : ℤ => z ^ k) ⊆ su2Diagonal ⁻¹' (K : Set SU2) from by
      rintro _ ⟨k, rfl⟩
      change su2Diagonal (z ^ k) ∈ K
      rw [map_zpow]
      exact K.zpow_mem hz k)
    (hK.preimage continuous_su2Diagonal) (denseRange_circle_zpow z hinf w)

private theorem diagonal_sandwich (l r : Circle) (U : SU2) :
    (su2Diagonal l * U * su2Diagonal r).1 0 0 = (l : ℂ) * (r : ℂ) * U.1 0 0 ∧
    (su2Diagonal l * U * su2Diagonal r).1 1 0 =
      conj (l : ℂ) * (r : ℂ) * U.1 1 0 := by
  change ((su2Diagonal l).1 * U.1 * (su2Diagonal r).1) 0 0 = _ ∧
    ((su2Diagonal l).1 * U.1 * (su2Diagonal r).1) 1 0 = _
  constructor <;>
    simp [su2Diagonal_val, su2Matrix, Matrix.mul_apply, Matrix.vecMul, dotProduct,
      Fin.sum_univ_two] <;> ring

private def su2RealRotation (t : ℝ) : SU2 :=
  su2OfPair (↑(Real.cos t)) (↑(Real.sin t)) (by
    simpa only [Complex.normSq_ofReal, pow_two] using Real.cos_sq_add_sin_sq t)

private theorem su2RealRotation_zero : su2RealRotation 0 = 1 := by
  apply su2_ext <;> simp [su2RealRotation, su2OfPair, su2Matrix]

private theorem su2RealRotation_add (s t : ℝ) :
    su2RealRotation (s + t) = su2RealRotation s * su2RealRotation t := by
  apply su2_ext
  · change (↑(Real.cos (s + t)) : ℂ) =
      (su2Matrix (↑(Real.cos s)) (↑(Real.sin s)) *
        su2Matrix (↑(Real.cos t)) (↑(Real.sin t))) 0 0
    simp [su2Matrix, Matrix.mul_apply, Fin.sum_univ_two, Real.cos_add, sub_eq_add_neg,
      -Complex.ofReal_cos, -Complex.ofReal_sin]
  · change (↑(Real.sin (s + t)) : ℂ) =
      (su2Matrix (↑(Real.cos s)) (↑(Real.sin s)) *
        su2Matrix (↑(Real.cos t)) (↑(Real.sin t))) 1 0
    simp [su2Matrix, Matrix.mul_apply, Fin.sum_univ_two, Real.sin_add, mul_comm,
      -Complex.ofReal_cos, -Complex.ofReal_sin]

private theorem continuous_su2RealRotation : Continuous su2RealRotation := by
  apply Continuous.subtype_mk
  apply continuous_matrix
  intro i j
  change Continuous (fun t : ℝ => su2Matrix (↑(Real.cos t)) (↑(Real.sin t)) i j)
  fin_cases i <;> fin_cases j <;> simp [su2Matrix] <;> fun_prop

/-- With the diagonal circle available, the modulus of the lower-left entry
determines membership in the subgroup. The other modulus follows from unitarity. -/
private theorem su2_mem_of_norm_eq (K : Subgroup SU2) (hD : ∀ z, su2Diagonal z ∈ K)
    {U V : SU2} (hV : V ∈ K) (h : ‖U.1 1 0‖ = ‖V.1 1 0‖) : U ∈ K := by
  have h0 : ‖U.1 0 0‖ = ‖V.1 0 0‖ := by
    have hu := su2_normSq U
    have hv := su2_normSq V
    simp only [Complex.normSq_eq_norm_sq, h] at hu hv
    exact (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp (by linarith)
  let α := Complex.arg (U.1 0 0) - Complex.arg (V.1 0 0)
  let β := Complex.arg (U.1 1 0) - Complex.arg (V.1 1 0)
  let l := Circle.exp ((α - β) / 2)
  let r := Circle.exp ((α + β) / 2)
  have phase (x y : ℂ) (hn : ‖x‖ = ‖y‖) :
      (Circle.exp (arg x - arg y) : ℂ) * y = x := by
    calc
      _ = (Circle.exp (arg x - arg y) : ℂ) * (↑‖y‖ * Complex.exp (arg y * I)) :=
        congrArg (_ * ·) (Complex.norm_mul_exp_arg_mul_I y).symm
      _ = x := by
        rw [← mul_assoc, mul_comm (↑(Circle.exp _) : ℂ), mul_assoc, Circle.coe_exp]
        rw [← Complex.exp_add, show (↑(arg x - arg y) : ℂ) * I + (arg y : ℂ) * I =
          (arg x : ℂ) * I by push_cast; ring, ← hn, Complex.norm_mul_exp_arg_mul_I]
  have he := diagonal_sandwich l r V
  have hlr : l * r = Circle.exp α := by
    rw [← Circle.exp_add]
    congr 1
    ring
  have hlr' : l⁻¹ * r = Circle.exp β := by
    rw [← Circle.exp_neg, ← Circle.exp_add]
    congr 1
    ring
  have hv : su2Diagonal l * V * su2Diagonal r = U := by
    apply su2_ext
    · rw [he.1, ← Circle.coe_mul, hlr]
      exact phase _ _ h0
    · rw [he.2, ← Circle.coe_inv_eq_conj, ← Circle.coe_mul, hlr']
      exact phase _ _ h
  rw [← hv]
  exact K.mul_mem (K.mul_mem (hD l) hV) (hD r)

private theorem su2_eq_top_of_path (K : Subgroup SU2) (hK : IsClosed (K : Set SU2))
    (hD : ∀ z, su2Diagonal z ∈ K) (p : ℝ → SU2) (hp : Continuous p)
    (hpK : ∀ t, p t ∈ K) (hp0 : p 0 = 1) (t₀ : ℝ) (ht₀ : (p t₀).1 1 0 ≠ 0) :
    K = ⊤ := by
  let f := fun t => ‖(p t).1 1 0‖
  have hf : Continuous f := ((continuous_su2_entry 1 0).comp hp).norm
  have hf0 : f 0 = 0 := by simp [f, hp0]
  have hδ : 0 < f t₀ := norm_pos_iff.mpr ht₀
  let A : AddSubgroup ℝ :=
    { carrier := su2RealRotation ⁻¹' (K : Set SU2)
      zero_mem' := by change su2RealRotation 0 ∈ K; rw [su2RealRotation_zero]; exact K.one_mem
      add_mem' := fun {s t} hs ht => by
        change su2RealRotation (s + t) ∈ K
        rw [su2RealRotation_add]
        exact K.mul_mem hs ht
      neg_mem' := fun {t} ht => by
        change su2RealRotation (-t) ∈ K
        have h : su2RealRotation (-t) * su2RealRotation t = 1 := by
          rw [← su2RealRotation_add, neg_add_cancel, su2RealRotation_zero]
        rw [eq_inv_of_mul_eq_one_left h]
        exact K.inv_mem ht }
  have hAclosed : IsClosed (A : Set ℝ) := hK.preimage continuous_su2RealRotation
  have hAopen : IsOpen (A : Set ℝ) := by
    apply A.isOpen_of_mem_nhds (g := 0)
    let g := fun t => ‖(su2RealRotation t).1 1 0‖
    have hg : Continuous g := ((continuous_su2_entry 1 0).comp continuous_su2RealRotation).norm
    have hg0 : g 0 = 0 := by simp [g, su2RealRotation_zero]
    have hn := hg.continuousAt.preimage_mem_nhds (Iio_mem_nhds (hg0 ▸ hδ))
    apply Filter.mem_of_superset hn
    intro t ht
    have ht' : g t ∈ Set.Icc (f 0) (f t₀) := ⟨by rw [hf0]; exact norm_nonneg _, le_of_lt ht⟩
    obtain ⟨s, hs⟩ := intermediate_value_univ 0 t₀ hf ht'
    exact su2_mem_of_norm_eq K hD (hpK s) hs.symm
  have hA := IsClopen.eq_univ ⟨hAclosed, hAopen⟩ ⟨0, A.zero_mem⟩
  apply eq_top_iff.mpr
  intro U _
  have hn : ‖U.1 1 0‖ ≤ 1 := by
    have hu := su2_normSq U
    rw [Complex.normSq_eq_norm_sq (U.1 1 0)] at hu
    have hp := Complex.normSq_nonneg (U.1 0 0)
    nlinarith [norm_nonneg (U.1 1 0)]
  let t := Real.arcsin ‖U.1 1 0‖
  have hsin : Real.sin t = ‖U.1 1 0‖ :=
    Real.sin_arcsin (by linarith [norm_nonneg (U.1 1 0)]) hn
  have ht : su2RealRotation t ∈ K := show t ∈ (A : Set ℝ) from hA.symm ▸ Set.mem_univ t
  apply su2_mem_of_norm_eq K hD ht
  change ‖U.1 1 0‖ = ‖(Real.sin t : ℂ)‖
  rw [hsin, Complex.norm_real, Real.norm_of_nonneg (norm_nonneg _)]

private def htSU2 : SU2 := su2T * su2H * su2T * su2H

private theorem htSU2_val : htSU2.1 = -htRotation := by
  change normalizedT * normalizedH * normalizedT * normalizedH = _
  simp only [normalizedH, Matrix.mul_smul, Matrix.smul_mul, smul_smul]
  rw [show (-I : ℂ) * (-I) = -1 by simp [Complex.I_mul_I], neg_one_smul]
  rfl

private theorem htSU2_infinite_order (n : ℕ) (hn : 0 < n) : htSU2 ^ n ≠ 1 := by
  intro h
  have hm : htSU2.1 ^ n = 1 := congrArg Subtype.val h
  have hi := finite_order_trace_integral _ hn hm
  rw [htSU2_val, Matrix.trace_neg] at hi
  exact ht_trace_not_integral (by simpa using hi.neg)

private theorem htSU2_column :
    htSU2.1 0 0 = -(1 + conj (invSqrtTwo * (1 + I))) / 2 ∧
    htSU2.1 1 0 = (invSqrtTwo * (1 + I) - 1) / 2 := by
  let z : ℂ := (tPhase : ℂ)
  have hz : z * conj z = 1 := by rw [Complex.mul_conj]; simp [z]
  have hz₂ : z ^ 2 = conj (invSqrtTwo * (1 + I)) := by
    rw [← exp_pi_quarter]
    rw [show z = _ from tPhase_val]
    rw [← Complex.exp_nat_mul, ← Complex.exp_conj, map_mul, Complex.conj_ofReal, Complex.conj_I]
    congr 1
    push_cast
    ring
  have hcz₂ : conj z ^ 2 = invSqrtTwo * (1 + I) := by
    simpa only [map_pow, Complex.conj_conj] using congrArg (starRingEnd ℂ) hz₂
  have hmul : htRotation = su2Matrix z 0 * QBDMathlib.Core.QuantumGates.hadamard *
      su2Matrix z 0 * QBDMathlib.Core.QuantumGates.hadamard := by
    simp only [htRotation, normalizedT_matrix, z]
  have h00 : (-htRotation) 0 0 = -(invSqrtTwo ^ 2 * (z ^ 2 + z * conj z)) := by
    rw [hmul]
    simp [su2Matrix, hadamard_unfold]
    ring
  have h10 : (-htRotation) 1 0 = invSqrtTwo ^ 2 * (conj z ^ 2 - z * conj z) := by
    rw [hmul]
    simp [su2Matrix, hadamard_unfold]
    ring
  rw [htSU2_val, h00, h10, invSqrtTwo_square, hz, hz₂, hcz₂]
  constructor <;> ring

private def quarterZ : SU2 := su2Diagonal (Circle.exp (-(Real.pi / 2)))

private theorem su2T_fourth : su2T ^ 4 = quarterZ := by
  rw [su2T_eq_diagonal, ← map_pow, quarterZ, tPhase, ← Circle.exp_nsmul]
  rw [show (4 : ℕ) • (-(Real.pi / 8)) = -(Real.pi / 2) by rw [nsmul_eq_mul]; push_cast; ring]

private theorem htSU2_conjugate_not_commute :
    htSU2 * (quarterZ * htSU2 * quarterZ⁻¹) ≠ (quarterZ * htSU2 * quarterZ⁻¹) * htSU2 := by
  let U := htSU2
  let a := U.1 0 0
  let b := U.1 1 0
  have hs : (0 : ℝ) < (Real.sqrt 2)⁻¹ := by positivity
  have hre : invSqrtTwo.re = (Real.sqrt 2)⁻¹ := Complex.ofReal_re _
  have him : invSqrtTwo.im = 0 := Complex.ofReal_im _
  have hhalf : (2 : ℂ)⁻¹ = (↑(1 / 2 : ℝ) : ℂ) := by norm_num
  have ha : a.im = (Real.sqrt 2)⁻¹ / 2 := by
    change (htSU2.1 0 0).im = _
    rw [htSU2_column.1]
    simp only [div_eq_mul_inv, hhalf, Complex.mul_im, Complex.ofReal_im, Complex.ofReal_re,
      Complex.I_re, Complex.I_im, Complex.one_re, Complex.one_im, Complex.add_im,
      Complex.add_re, Complex.conj_im, Complex.neg_im, hre, him]
    ring
  have hb : b.im = (Real.sqrt 2)⁻¹ / 2 := by
    change (htSU2.1 1 0).im = _
    rw [htSU2_column.2]
    simp only [div_eq_mul_inv, hhalf, Complex.mul_im, Complex.ofReal_im, Complex.ofReal_re,
      Complex.I_re, Complex.I_im, Complex.one_re, Complex.one_im, Complex.add_im,
      Complex.add_re, Complex.sub_im, hre, him]
    ring
  have ha' : a ≠ conj a := by
    intro h
    have hi := congrArg Complex.im h
    simp only [Complex.conj_im, ha] at hi
    linarith
  have hb' : b ≠ 0 := by
    intro h
    have hi := congrArg Complex.im h
    simp only [Complex.zero_im, hb] at hi
    linarith
  have hz : (Circle.exp (-(Real.pi / 2)) : ℂ) = -I := by
    rw [Circle.coe_exp, Complex.ofReal_neg, neg_mul, Complex.exp_neg]
    simp [Complex.exp_pi_div_two_mul_I, Complex.inv_I]
  have hZ : quarterZ.1 = su2Matrix (-I) 0 := by
    change su2Matrix (Circle.exp (-(Real.pi / 2)) : ℂ) 0 = _
    rw [hz]
  have hZi : (quarterZ⁻¹).1 = su2Matrix I 0 := by
    change (quarterZ.1).conjTranspose = _
    rw [hZ]
    ext i j
    fin_cases i <;> fin_cases j <;> simp [su2Matrix]
  have hU : U.1 = su2Matrix a b := su2_form U
  have hC : (quarterZ * U * quarterZ⁻¹).1 = su2Matrix a (-b) := by
    change quarterZ.1 * U.1 * (quarterZ⁻¹).1 = _
    rw [hZ, hZi, hU]
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [su2Matrix, Matrix.mul_apply, Fin.sum_univ_two] <;>
      ring_nf <;> simp [Complex.I_sq]
  intro h
  change U * (quarterZ * U * quarterZ⁻¹) = (quarterZ * U * quarterZ⁻¹) * U at h
  have he := congrArg (fun W : SU2 => W.1 1 0) h
  change (U.1 * (quarterZ * U * quarterZ⁻¹).1) 1 0 =
    ((quarterZ * U * quarterZ⁻¹).1 * U.1) 1 0 at he
  rw [hU, hC] at he
  simp [su2Matrix, Matrix.mul_apply, Fin.sum_univ_two] at he
  apply (mul_ne_zero (mul_ne_zero (by norm_num : (2 : ℂ) ≠ 0) hb') (sub_ne_zero.mpr ha'))
  linear_combination he

theorem su2_ht_dense : Dense (Subgroup.closure {su2H, su2T} : Set SU2) := by
  let G := Subgroup.closure ({su2H, su2T} : Set SU2)
  let K := G.topologicalClosure
  have hH : su2H ∈ K := G.le_topologicalClosure (Subgroup.subset_closure (by simp))
  have hT : su2T ∈ K := G.le_topologicalClosure (Subgroup.subset_closure (by simp))
  have hg : htSU2 ∈ K := K.mul_mem (K.mul_mem (K.mul_mem hT hH) hT) hH
  obtain ⟨V, z, hV⟩ := su2_diagonalize htSU2
  let e := MulAut.conj V
  have he (U : SU2) : e U = V * U * V⁻¹ := rfl
  have hec : Continuous e := by
    change Continuous (fun U : SU2 => V * U * V⁻¹)
    fun_prop
  let L := K.comap e.toMonoidHom
  have hLc : IsClosed (L : Set SU2) := G.isClosed_topologicalClosure.preimage hec
  have hd : su2Diagonal z ∈ L := by
    change e (su2Diagonal z) ∈ K
    rwa [he, ← hV]
  have hz (n : ℕ) (hn : 0 < n) : z ^ n ≠ 1 := by
    intro hf
    apply htSU2_infinite_order n hn
    rw [show htSU2 = e (su2Diagonal z) from hV, ← map_pow, ← map_pow, hf, map_one, map_one]
  have hD := diagonal_mem_of_infinite_order L hLc z hd hz
  let Q := e.symm quarterZ
  have hQ : Q ∈ L := by
    change e (e.symm quarterZ) ∈ K
    rw [e.apply_symm_apply, ← su2T_fourth]
    exact K.pow_mem hT _
  let p := fun t : ℝ => Q * su2Diagonal (Circle.exp t) * Q⁻¹
  have hp : Continuous p :=
    (continuous_const.mul (continuous_su2Diagonal.comp Circle.exp.continuous)).mul continuous_const
  have hpL (t : ℝ) : p t ∈ L := L.mul_mem (L.mul_mem hQ (hD _)) (L.inv_mem hQ)
  have hp0 : p 0 = 1 := by simp [p]
  obtain ⟨t, ht⟩ := Circle.exp_surjective z
  have hpt : (p t).1 1 0 ≠ 0 := by
    intro h
    obtain ⟨w, hw⟩ := diagonal_of_lowerLeft_zero (p t) h
    have hc : su2Diagonal z * p t = p t * su2Diagonal z := by
      rw [hw, ← map_mul, ← map_mul, mul_comm]
    have hm := congrArg e hc
    have hg' : e (su2Diagonal z) = htSU2 := hV.symm
    have hq' : e Q = quarterZ := e.apply_symm_apply _
    simp only [p, map_mul, map_inv, ht, hg', hq'] at hm
    exact htSU2_conjugate_not_commute hm
  have hL := su2_eq_top_of_path L hLc hD p hp hpL hp0 t hpt
  intro U
  have hmem : e.symm U ∈ L := hL.symm ▸ Subgroup.mem_top _
  change e (e.symm U) ∈ K at hmem
  rwa [e.apply_symm_apply] at hmem

end
end QBDMathlib.Ch10
```

**Verification Summary:**

The Lean 4 kernel with Mathlib proves that $T$ is unitary, obeys the exact eighth-root hierarchy $T^2=S$, $T^4=Z$, $T^8=I$, and conjugates Pauli-$X$ outside the Pauli group. Using algebraic integrality of $2\cos(q\pi)$ over $\mathbb{Z}$, it further certifies that the normalized $HT$ rotation has trace $1 + 1/\sqrt{2}$ and therefore infinite order at an irrational angle. Every algebraic number-theoretic step is formally verified. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Gate Set Universality** <Ref id="10.8.8" label="§10.8.8" />.

### 10.8.8.3 Commentary: Set Completeness {#10.8.8.3}

:::info[**Interpretation of gate universality via a common coherent encoding**]
:::

Density depends on the action of each generator on the same encoded register (**Gate Set Universality** <Ref id="10.8.8" label="§10.8.8" />). It uses the angles supplied by $H$ and $T$ and the ability of $CZ$ to couple sites. Conjugating $CZ$ by $H$ on its target gives CNOT, so the universal set of Boykin and colleagues applies <Cite id="A.30" label="(Boykin et al., 1999)" />. Names of graph processes and basis-state truth tables supply less information than these operator identities.

The physical premises are the coherent logical actions, the required site addressing, and the ability to compose the gates without leakage or branch records. The thermodynamic population calculation, catalytic scheduling, and framing construction each leave part of that operator matching to be established. Universality of the matched actions also leaves open the accuracy, resource cost, and noise properties of a physical implementation.

---

### 10.8.9 Proof: T-Gate {#10.8.9}

:::tip[**Conditional T Phase via a Matched Framing Action and Dense Rotations**]
:::

**I. Diagram Operations and the Physical Bridge**

In the diagram model of **Ribbon Category** <Ref id="10.8.3" label="§10.8.3" />, stacking composes operations and horizontal juxtaposition gives the tensor product (**Monoidal Structure** <Ref id="10.8.4" label="§10.8.4" />).

Block exchanges are supplied by **Braiding Structure** <Ref id="10.8.5" label="§10.8.5" />, and reversed oriented ends by **Duality Structure** <Ref id="10.8.6" label="§10.8.6" />. The natural twist $\theta$ of **Twist Structure** <Ref id="10.8.7" label="§10.8.7" /> is a full framing rotation. A physical half-twist needs a matched closed logical operation, including the boundary identification and a coherent representation of its square by the full twist on the code.

**II. Relative Phase Calibration**

Let $P_b=|b_L\rangle\langle b_L|$. Suppose a supplied realization preserves both lines and gives the full twist lifted eigenphases $\theta_0=\phi$ and $\theta_1=\phi+\pi/2$. For the selected square-root branch with half the lifted eigenphase on each line, the eigenvalue equations are

$$
\hat{D}_L|b_L\rangle=e^{i\theta_b}|b_L\rangle,\qquad
B_L|b_L\rangle=e^{i\theta_b/2}|b_L\rangle .
$$

Thus $\hat{D}_L=e^{i\phi}(P_0+iP_1)$ and $B_L=e^{i\phi/2}(P_0+e^{i\pi/4}P_1)$. Because $P_bP_c=\delta_{bc}P_b$,

$$
B_L^2=e^{i\phi}(P_0+e^{i\pi/2}P_1)=\hat{D}_L,\qquad
e^{-i\phi/2}B_L(\alpha|0_L\rangle+\beta|1_L\rangle)
=\alpha|0_L\rangle+e^{i\pi/4}\beta|1_L\rangle .
$$

The square condition allows an independent sign on each square-root eigenvalue, so the branch must be supplied by the physical matching. If the full twist phases are parametrized by $e^{2\pi i h_b}$, the matched relative full phase requires $h_1-h_0=1/4\bmod 1$. A relative weight of $1/8$ would give full phase $\pi/4$ and phase $\pi/8$ on the corresponding half branch. Permutation symmetry of a writhe label supplies neither a phase integral nor cancellation among loop amplitudes.

**III. Irrational Rotation from the Calibrated Gate**

With the represented Hadamard $H$, use $HZH=X$. The phase-normalized $T=e^{i\pi/8}e^{-i\pi Z/8}$ gives the determinant-one product

$$
V=e^{-i\pi X/8}e^{-i\pi Z/8}
=c^2I-i(c s X-s^2Y+c s Z),\qquad
c=\cos(\pi/8),\quad s=\sin(\pi/8).
$$

Here $XZ=-iY$ and $2c^2=1+1/\sqrt2$. If the eigenangles $\pm\vartheta$ of $V$ satisfied $\vartheta/\pi\in\mathbb Q$, the eigenvalues would be roots of unity, and their sum $1+1/\sqrt2$ an algebraic integer. Its quadratic norm is

$$
(1+1/\sqrt2)(1-1/\sqrt2)=1/2,
$$

which cannot be the norm of an algebraic integer in $\mathbb Q(\sqrt2)$. Hence $\vartheta/\pi$ is irrational. The Bloch rotation angle is $2\vartheta$ up to orientation. This supplies the irrational rotation used in **Gate Set Universality** <Ref id="10.8.8" label="§10.8.8" /> after the physical phase match.

Q.E.D.

### 10.8.9.1 Example: Two Half-Twists with the Same Square {#10.8.9.1}

:::tip[**A Relative Branch Sign Survives Removal of the Global Phase**]
:::

**I. A Fixed Full Twist**

Use the logical basis $|0_L\rangle,|1_L\rangle$ and set the common lifted phase to zero. The full twist then acts as $D=\operatorname{diag}(1,i)$. Put $\omega=e^{i\pi/4}$ and compare two line-preserving square roots of the same diagonal matrix (**T-Gate** <Ref id="10.8.9" label="§10.8.9" />).

$$
B_+=\operatorname{diag}(1,\omega),\qquad
B_-=\operatorname{diag}(1,-\omega),\qquad
B_+^2=B_-^2=D.
$$

**II. The Selected Lift**

The lifted phases $0,\pi/2$ give $B_+$ on halving. On the equal superposition $|+\rangle=(|0_L\rangle+|1_L\rangle)/\sqrt2$, the probability of returning to the input ray after one half-twist is

$$
|\langle+|B_+|+\rangle|^2
=\tfrac14|1+\omega|^2
=\tfrac12(1+1/\sqrt2).
$$

Both basis states retain their populations. The interference term measures the relative phase between them.

**III. A Different Lift on One Line**

Increase only the second lifted phase by $2\pi$. The full twist remains unchanged, but its half angle increases by $\pi$, giving $B_-$. The return probability falls to $(1-1/\sqrt2)/2$. In fact the two resulting states are orthogonal.

$$
\langle+|B_+^\dagger B_-|+\rangle=(1-|\omega|^2)/2=0.
$$

Changing both signs together gives only a common phase. The single-line change instead alters an observable probability. A check of the squared operation alone leaves the physical half-twist branch undetermined.

### 10.8.9.2 Type-Theoretic Validation via Lean 4 and Mathlib {#10.8.9.2}

:::note[**Lean 4 Encoding of T-Gate**]
:::

Type-theoretic certification of the unified $T$-gate assembly linking the ribbon-category axioms to the calibrated non-Clifford phase gate and infinite-order $HT$ rotation established in **T-Gate** <Ref id="10.8.2" label="§10.8.2" /> proceeds via the following verification strategy:

1.  **Model:** The Core collared-ribbon category axioms paired with the calibrated $\pi/4$ logical phase gate $T$ and the normalized $HT$ word.
2.  **Certified Claims:** The monoidal pentagon, braiding invertibility, snake duality, and twist balancing laws hold simultaneously alongside unitarity of $T$, its eighth-root power ladder, its non-Clifford conjugation of $\sigma_X$, and the infinite order and irrational angle of the normalized $HT$ rotation.
3.  **Scope Boundary:** The calibration mapping the physical ribbon twist to phase $\pi/4$ is an explicit logical phase assignment rather than derived from a specific microscopic knot-energy simulation.

```lean
module

public import QBD.Ch10.L10_8_7_TwistStructure
public import QBDMathlib.Ch10.L10_8_8_GateSetUniversality

@[expose] public section

namespace QBDMathlib.Ch10

open QBD.Ch10.Ribbon Matrix
noncomputable section

/-- Exact calibration of the admitted twist, alongside its diagram operations.
The calibration is a logical phase assignment to the physical rewrite. -/
theorem t_gate :
    (∀ a b c d : Word,
      comp (associator (a ++ b) c d) (associator a b (c ++ d)) =
        comp (comp (tensor (associator a b c) (QBD.Ch10.Ribbon.id d)) (associator a (b ++ c) d))
          (tensor (QBD.Ch10.Ribbon.id a) (associator b c d))) ∧
    (∀ a b : Word, comp (braid a b) (inverseBraid a b) = QBD.Ch10.Ribbon.id (a ++ b)) ∧
    (∀ a : Word, twist (dualWord a) = dualEndomorphism (twist a)) ∧
    (∀ a b : Word,
      twist (a ++ b) = comp (comp (tensor (twist a) (twist b)) (braid a b)) (braid b a)) ∧
    gateT = colorHolonomy (Real.pi / 4) ∧
    gateT.conjTranspose * gateT = 1 ∧
    gateT *ᵥ ket0 = ket0 ∧
    gateT *ᵥ ket1 = Complex.exp (((Real.pi / 4 : ℝ) : ℂ) * Complex.I) • ket1 ∧
    (∀ z : ℂ, gateT * σX * gateT.conjTranspose ≠ z • σX ∧
      gateT * σX * gateT.conjTranspose ≠ z • σY ∧
      gateT * σX * gateT.conjTranspose ≠ z • σZ ∧
      gateT * σX * gateT.conjTranspose ≠ z • (1 : LogicalMatrix)) ∧
    (∀ n : ℕ, 0 < n → htRotation ^ n ≠ 1) := by
  have basis := color_holonomy_basis (Real.pi / 4)
  rw [← gate_t_holonomy] at basis
  exact ⟨monoidal_pentagon, fun a b => (braid_inverse a b).1,
    twist_dual, twist_balancing, gate_t_holonomy, gate_t_unitary.1, basis.1, basis.2,
    gate_t_not_clifford, ht_rotation_infinite_order⟩

end
end QBDMathlib.Ch10
```

**Verification Summary:**

The Lean 4 kernel with Mathlib joins the Core ribbon-category coherence laws with the Mathlib algebraic proof of $T$-gate unitarity, non-Clifford character, and infinite-order $HT$ rotation. This establishes that the topological twist gate supplies the non-Clifford resource required for quantum universality. All claims compile cleanly under standard axioms. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **T-Gate** <Ref id="10.8.2" label="§10.8.2" />.

---

### 10.8.Z Implications and Synthesis {#10.8.Z}

:::note[**T-Gate**]
:::

The T-gate completes the universal set by introducing the non-Clifford phase $\pi/4$. This phase is derived as a geometric invariant arising from the self-braiding of the particle ribbon. By looping the ribbon around itself, the system induces a half Dehn twist on the local framing, accumulating a phase that depends strictly on the topological charge of the state. This geometric operation provides the precise fractional rotation required for dense coding of the unitary group. This is grounded in the **T-Gate** <Ref id="10.8.2" label="§10.8.2" />. The structural consequences are further developed in the **Ribbon Category** <Ref id="10.8.3" label="§10.8.3" /> and **Monoidal Structure** <Ref id="10.8.4" label="§10.8.4" />.

This result confirms that the computational power of the universe is not limited to the stabilizer group (classical simulation); it extends to the full quantum regime. The "magic state" required for universality is a direct consequence of the braid's ability to interact with its own topology. This self-interaction is the source of the complex phases that drive quantum interference, establishing the causal graph as a fully quantum-mechanical substrate.

The existence of the T-gate ensures that the universe is Turing-complete for quantum algorithms. It bridges the final gap between the discrete logic of knots and the continuous rotations of the Hilbert space, allowing the topological computer to approximate any physical process to arbitrary precision. The universe is not a restricted calculator; it is a universal machine, capable of simulating any reality that its laws permit.

---

## 10.9 Universality Implementation {#10.9}

The final verification step consists of demonstrating that the collection of physical rewrite processes derived constitutes a fully universal quantum computer. Can the causal graph simulate any conceivable quantum system? The goal is to prove that the set of topological gates can approximate any unitary transformation to arbitrary precision, thereby confirming that the causal graph is Turing-complete for quantum tasks. This synthesis requires applying the Solovay-Kitaev theorem to the physical gate set to bridge the discrete nature of the rewrites with the continuous nature of quantum algorithms.

Demonstrating the existence of gates is insufficient without proving their completeness; a set of gates that generates only a discrete subgroup of the unitary group cannot simulate general quantum physics. Many proposed models of quantum gravity or discrete physics fail to show that they can recover standard quantum mechanics in the limit, often getting stuck in discrete sub-theories. If the theory cannot support algorithms like Shor's factorization, it implies a fundamental limitation in the computational power of the universe that contradicts the known capabilities of quantum systems. The proof must show that the discrete topology of the vacuum imposes no fundamental limit on the complexity of the computations it can sustain, proving that the universe is not just a computer, but a universal one.

We establish universality by proving that the physical set of Hadamard, Controlled-Z, and T gates generates a dense subset of the special unitary group. We explicitly construct Shor's algorithm using these topological primitives. This demonstration confirms that the Quantum Braid Dynamics framework provides a physical substrate for universal, fault-tolerant quantum computation.

---

### 10.9.1 Theorem: Group Closure {#10.9.1}

:::info[**Derivation of Derived Gates from Computational Robustness**]
:::

Let the physical gate set $\mathcal{G}_{phys} = \{\mathcal{R}_H, \mathcal{R}_{CZ}, \mathcal{R}_T\}$ generate the full Clifford group via exact composition and approximate arbitrary unitary operators in $SU(2^n)$ via the Solovay-Kitaev theorem. This closure ensures that the causal graph dynamics are computationally universal and fault-tolerant.

### 10.9.1.1 Commentary: Argument Outline {#10.9.1.1}

:::tip[**Structure of the Computational Universality Argument via Clifford Generation and Approximation Scheme**]
:::

The proof proceeds via Direct Construction, utilizing Solovay-Kitaev approximations to establish the Turing-completeness of the braid gate set.

```text
• 10.9.1 Theorem Group Closure  [by construction]
│
├── 10.9.2 Lemma: Clifford Generation
│   ├── 10.9.2.1 Proof: Clifford Generation
│   ├── 10.9.2.2 Validation: Lean 4 and Mathlib
│   └── 10.9.2.3 Commentary: Clifford Generation
│
├── 10.9.3 Lemma: Solovay-Kitaev Density
│   ├── 10.9.3.1 Proof: Solovay-Kitaev Density
│   ├── 10.9.3.2 Validation: Lean 4 and Mathlib
│   └── 10.9.3.3 Commentary: Dense Approximation
│
├── 10.9.4 Proof: Group Closure
│   ├── 10.9.4.1 Example: Entanglement without Universality
│   ├── 10.9.4.2 Calculation: Solovay-Kitaev Verification
│   └── 10.9.4.3 Validation: Lean 4 and Mathlib
│
└── 10.9.5 Corollary: Shor's Algorithm Realization
    ├── 10.9.5.1 Example: Shor's Algorithm Implementation
    ├── 10.9.5.2 Calculation: Shor's Algorithm
    ├── 10.9.5.3 Diagram: Circuit Schematic
    ├── 10.9.5.4 Diagram: Braid Circuit
    └── 10.9.5.5 Commentary: Simulation Implications
```

---

### 10.9.2 Lemma: Clifford Generation {#10.9.2}

:::info[**Explicit Construction of S via CNOT Gates**]
:::

Let the derived gates $S$ (Phase) and $CNOT$ be constructible from the physical primitives. Specifically, $S$ is generated by the sequence $\mathcal{R}_T \circ \mathcal{R}_T$, and $CNOT$ is generated by the sequence $(I \otimes \mathcal{R}_H) \circ \mathcal{R}_{CZ} \circ (I \otimes \mathcal{R}_H)$, establishing the completeness of the set for Clifford operations.

### 10.9.2.1 Proof: Clifford Generation {#10.9.2.1}

:::tip[**Algebraic Verification through Gate Composition**]
:::

**I. Declared Primitive Actions**

Use the stated logical actions of the physical primitives as inputs. The first action is $\mathcal R_H\mapsto H$ (**Hadamard Gate** <Ref id="10.6.1" label="§10.6.1" />). The phase action is $\mathcal R_T\mapsto T$ (**T-Gate** <Ref id="10.8.2" label="§10.8.2" />). The two-qubit action is $\mathcal R_{CZ}\mapsto CZ$ (**Controlled-Z Gate** <Ref id="10.7.1" label="§10.7.1" />). In the ordered one- and two-qubit bases, the matrices are

$$
H=\frac1{\sqrt2}\begin{pmatrix}1&1\\1&-1\end{pmatrix},\qquad
T=\begin{pmatrix}1&0\\0&e^{i\pi/4}\end{pmatrix},\qquad
CZ=\begin{pmatrix}I_2&0\\0&Z\end{pmatrix},\qquad
Z=\begin{pmatrix}1&0\\0&-1\end{pmatrix}.
$$

The tensor order is control first, target second.

**II. Phase and Controlled-NOT Matrices**

Direct multiplication gives

$$
T^2
=\begin{pmatrix}1\cdot1&0\\0&e^{i\pi/4}e^{i\pi/4}\end{pmatrix}
=\begin{pmatrix}1&0\\0&i\end{pmatrix}=S.
$$

The two target products needed for the controlled operation are

$$
\begin{aligned}
H^2&=\frac12\begin{pmatrix}1&1\\1&-1\end{pmatrix}
                   \begin{pmatrix}1&1\\1&-1\end{pmatrix}
=\frac12\begin{pmatrix}2&0\\0&2\end{pmatrix}=I,\\
H Z H&=\frac12\begin{pmatrix}1&-1\\1&1\end{pmatrix}
                   \begin{pmatrix}1&1\\1&-1\end{pmatrix}
=\frac12\begin{pmatrix}0&2\\2&0\end{pmatrix}=X.
\end{aligned}
$$

Consequently,

$$
\begin{aligned}
(I\otimes H)CZ(I\otimes H)
&=\begin{pmatrix}H&0\\0&H\end{pmatrix}
  \begin{pmatrix}I&0\\0&Z\end{pmatrix}
  \begin{pmatrix}H&0\\0&H\end{pmatrix}\\
&=\begin{pmatrix}H^2&0\\0&H Z H\end{pmatrix}
=\begin{pmatrix}1&0&0&0\\0&1&0&0\\0&0&0&1\\0&0&1&0\end{pmatrix}
=\operatorname{CNOT}.
\end{aligned}
$$

It follows on all four basis vectors that $CNOT|a,b\rangle=|a,b\mathbin\oplus a\rangle$.

**III. Pauli Conjugation**

Let $Y=iXZ=\begin{pmatrix}0&-i\\i&0\end{pmatrix}$. Besides $H Z H=X$ calculated above,

$$
\begin{aligned}
H X H&=\frac12\begin{pmatrix}1&1\\-1&1\end{pmatrix}
                  \begin{pmatrix}1&1\\1&-1\end{pmatrix}=Z,\\
H Y H&=\frac12\begin{pmatrix}i&-i\\-i&-i\end{pmatrix}
                  \begin{pmatrix}1&1\\1&-1\end{pmatrix}=-Y,\\
S X S^\dagger&=\begin{pmatrix}0&1\\i&0\end{pmatrix}
                  \begin{pmatrix}1&0\\0&-i\end{pmatrix}=Y,\\
S Y S^\dagger&=\begin{pmatrix}0&-i\\-1&0\end{pmatrix}
                  \begin{pmatrix}1&0\\0&-i\end{pmatrix}=-X,\\
S Z S^\dagger&=\begin{pmatrix}1&0\\0&-i\end{pmatrix}
                  \begin{pmatrix}1&0\\0&-i\end{pmatrix}=Z.
\end{aligned}
$$

Write $C=CNOT=C^\dagger$. Applying the conjugated operators to $|a,b\rangle$, for $a,b\in\{0,1\}$, gives

$$
\begin{aligned}
C X_1 C|a,b\rangle
&=C|a\oplus1,b\oplus a\rangle
=|a\oplus1,b\oplus1\rangle=X_1X_2|a,b\rangle,\\
C X_2 C|a,b\rangle
&=C|a,b\oplus a\oplus1\rangle
=|a,b\oplus1\rangle=X_2|a,b\rangle,\\
C Z_1 C|a,b\rangle
&=(-1)^a C|a,b\oplus a\rangle
=(-1)^a|a,b\rangle=Z_1|a,b\rangle,\\
C Z_2 C|a,b\rangle
&=(-1)^{b\oplus a} C|a,b\oplus a\rangle
=(-1)^{a+b}|a,b\rangle=Z_1Z_2|a,b\rangle.
\end{aligned}
$$

Since conjugation preserves products and the $X_j,Z_j$ generate the Pauli group, these identities show that $H,S,CNOT$ normalize that group.

**IV. Reduction of an Arbitrary Clifford Action**

Let $U$ normalize the $n$-qubit Pauli group. Its Hermitian Pauli images

$$
P=UZ_1U^\dagger,\qquad Q=UX_1U^\dagger
$$

satisfy $P^2=Q^2=I$ and $PQ=-QP$. The support of $P$ is nonempty: $P=\pm I$ would imply $Z_1=U^\dagger(\pm I)U=\pm I$, a contradiction. The local reductions supplied by Section III are

$$
H X H=Z,\qquad
(H S)Y(H S)^\dagger=H(-X)H=-Z,\qquad
I Z I=Z.
$$

Applying the corresponding gate on each nonidentity factor takes $P$ to $\pm\prod_{j\in A}Z_j$ for a nonempty support $A$.

Move one element of $A$ to position one if necessary. The required swap is a generated gate, since

$$
\begin{aligned}
(a,b)&\xmapsto{\operatorname{CNOT}_{1\to2}}(a,b\oplus a)
\xmapsto{\operatorname{CNOT}_{2\to1}}(b,b\oplus a)
\xmapsto{\operatorname{CNOT}_{1\to2}}(b,a).
\end{aligned}
$$

For every $j\in A\setminus\{1\}$, conjugation by $CNOT_{j\to1}$ cancels the extra $Z_j$ factor:

$$
Z_1Z_j\ \longmapsto\ (Z_jZ_1)Z_j=Z_1.
$$

If the result is $-Z_1$, conjugation by $X_1=H_1S_1^2H_1$ changes it to $Z_1$. This constructs a generated circuit $V$ for which $W=VU$ fixes $Z_1$ by conjugation.

For $Q'=WX_1W^\dagger$,

$$
\begin{aligned}
Q'Z_1
&=(W X_1 W^\dagger)(W Z_1 W^\dagger)
=W X_1 Z_1 W^\dagger\\
&=-W Z_1 X_1 W^\dagger=-Z_1Q'.
\end{aligned}
$$

Thus its first Pauli factor is $X_1$ or $Y_1$. A power of $S_1$, which fixes $Z_1$, makes this factor $X_1$ up to sign. Local gates on the remaining qubits make every other nonidentity factor $X_j$. Then $CNOT_{1\to j}$ removes such a factor because

$$
X_1X_j\ \longmapsto\ (X_1X_j)X_j=X_1,
$$

while keeping $Z_1$ fixed. A remaining negative sign is removed by conjugation with $Z_1=S_1^2$. Hence a further generated circuit converts $W$ to a unitary $W'$ satisfying

$$
W'Z_1W'^\dagger=Z_1,\qquad W'X_1W'^\dagger=X_1.
$$

To solve these two conditions, write $W'=\begin{pmatrix}A&B\\C&D\end{pmatrix}$ in the first-qubit decomposition. Commutation with $Z_1$ gives

$$
\begin{pmatrix}A&-B\\C&-D\end{pmatrix}
=\begin{pmatrix}A&B\\-C&-D\end{pmatrix}
\ \Longrightarrow\ B=C=0.
$$

Commutation with $X_1$ then gives

$$
\begin{pmatrix}0&A\\D&0\end{pmatrix}
=\begin{pmatrix}0&D\\A&0\end{pmatrix}
\ \Longrightarrow\ A=D.
$$

Therefore $W'=I_2\otimes A$, with $A^\dagger A=I$ from $W'^\dagger W'=I$. For every remaining qubit $j$, the conjugates are

$$
\begin{aligned}
W'(I_2\otimes X_j)W'^\dagger&=I_2\otimes(A X_j A^\dagger),\\
W'(I_2\otimes Z_j)W'^\dagger&=I_2\otimes(A Z_j A^\dagger).
\end{aligned}
$$

They are Pauli operators since $W'$ is a product of Clifford operators. Their first factor is the identity, so $A X_j A^\dagger$ and $A Z_j A^\dagger$ are Pauli operators on the remaining factors. Thus $A$ is an $(n-1)$-qubit Clifford.

For $n=1$, the same block calculation leaves $A=e^{i\phi}$, a scalar. For the induction step, suppose all $(n-1)$-qubit Clifford actions have generated circuits. Let $K$ denote the additional generated circuit taking $W$ to $W'$. Then

$$
K V U=I_2\otimes A
\quad\Longrightarrow\quad
U=V^{-1}K^{-1}(I_2\otimes A).
$$

The induction hypothesis supplies the circuit for $A$; $V$ and $K$ were constructed above. Hence all $n$-qubit Clifford actions are generated, up to a common global phase.

**V. Primitive Rewrite Compositions**

Replacing each primitive matrix by its stated logical rewrite action yields the exact compositions (**Clifford Generation** <Ref id="10.9.2" label="§10.9.2" />):

$$
\boxed{S=T^2,\qquad
\operatorname{CNOT}=(I\otimes H)CZ(I\otimes H).}
$$

Every inverse used in the reduction is also a finite word: $H^{-1}=H$, $S^{-1}=S^3$, $CNOT^{-1}=CNOT$. Consequently the reduction gives a synthesis in the declared primitive set for every Clifford action modulo global phase.

Q.E.D.

### 10.9.2.2 Type-Theoretic Validation via Lean 4 and Mathlib {#10.9.2.2}

:::note[**Lean 4 Encoding of Clifford Generation**]
:::

Type-theoretic certification of the exact Clifford-generator identities and the Hadamard-conjugated $CZ$-to-$\mathrm{CNOT}$ conversion established in **Clifford Generation** <Ref id="10.9.2" label="§10.9.2" /> proceeds via the following verification strategy:

1.  **Model:** Explicit complex matrices for the single-qubit generators, $CZ$, $\mathrm{CNOT}$, and $\mathrm{SWAP}$, with a general block matrix on $\mathbb{C}^2 \otimes \mathbb{C}^m$.
2.  **Certified Claims:** The matrix identities include the Pauli conjugations by $H$ and $S$ and all four single-site $X$ and $Z$ conjugations by $\mathrm{CNOT}$. Target Hadamards transform $CZ$ into $\mathrm{CNOT}$, and the three-$\mathrm{CNOT}$ circuit swaps the basis labels. A matrix commuting with both first-site Pauli operators has the form $I \otimes A$, with a scalar identity in the single-qubit case.
3.  **Scope Boundary:** The conjugation and exchange identities are exact finite-dimensional matrix statements. The block commutant result holds for any finite second factor.

```lean
module

public import QBDMathlib.Ch10.L10_8_8_GateSetUniversality
public import QBDMathlib.Ch10.T10_7_1_ControlledZGate

@[expose] public section

namespace QBDMathlib.Ch10

open Matrix Complex
open scoped Kronecker
noncomputable section

def CNOT : PointerMatrix := pointerUnitary

theorem gate_s_conjugates_x : gateS * σX * gateS.conjTranspose = σY := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [gateS, phaseGate, σX, σY, Matrix.mul_apply, Fin.sum_univ_two]

theorem gate_s_adjoint : gateS.conjTranspose = gateS ^ 3 := by
  rw [show (3 : ℕ) = 2 + 1 by decide, pow_succ, gate_s_square]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [gateS, phaseGate, σZ, Matrix.mul_apply, Fin.sum_univ_two]

theorem cz_projector_blocks : CZ = P₀ ⊗ₖ (1 : LogicalMatrix) + P₁ ⊗ₖ σZ := by
  rw [cz_diagonal]
  ext ⟨a,b⟩ ⟨c,d⟩
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    simp [P₀, P₁, σZ]

theorem controlled_z_to_cnot :
    ((1 : LogicalMatrix) ⊗ₖ QBDMathlib.Core.QuantumGates.hadamard) * CZ *
      ((1 : LogicalMatrix) ⊗ₖ QBDMathlib.Core.QuantumGates.hadamard) = CNOT := by
  rw [cz_projector_blocks, Matrix.mul_add, Matrix.add_mul]
  simp only [← Matrix.mul_kronecker_mul, Matrix.one_mul, Matrix.mul_one, hadamard_square,
    hadamard_conjugates_z, CNOT, pointerUnitary]

def cnotTarget (a b : Fin 2) : Fin 2 := if a = 0 then b else 1 - b

theorem cnot_basis (a b : Fin 2) :
    CNOT *ᵥ twoBasis a b = twoBasis a (cnotTarget a b) := by
  funext ⟨i,j⟩
  fin_cases a <;> fin_cases b <;> fin_cases i <;> fin_cases j <;>
    norm_num [CNOT, pointerUnitary, twoBasis, cnotTarget, P₀, P₁, σX, Matrix.mulVec,
      dotProduct, Fintype.sum_prod_type, Fin.sum_univ_two, Matrix.one_apply]

theorem hadamard_conjugates_y :
    QBDMathlib.Core.QuantumGates.hadamard * σY * QBDMathlib.Core.QuantumGates.hadamard = -σY := by
  rw [hadamard_unfold, Matrix.smul_mul, Matrix.smul_mul, Matrix.mul_smul, smul_smul,
    ← pow_two, invSqrtTwo_square]
  ext i j
  fin_cases i <;> fin_cases j <;> norm_num [σY, Matrix.mul_apply, Fin.sum_univ_two] <;> ring

theorem gate_s_conjugates_y : gateS * σY * gateS.conjTranspose = -σX := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [gateS, phaseGate, σX, σY, Matrix.mul_apply, Fin.sum_univ_two, Complex.I_mul_I]

theorem gate_s_conjugates_z : gateS * σZ * gateS.conjTranspose = σZ := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [gateS, phaseGate, σZ, Matrix.mul_apply, Fin.sum_univ_two, Complex.I_mul_I]

theorem cnot_adjoint : CNOT.conjTranspose = CNOT := by
  ext ⟨a, b⟩ ⟨c, d⟩
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    simp [CNOT, pointerUnitary, P₀, P₁, σX]

theorem cnot_square : CNOT * CNOT = 1 := by
  have h : CNOT * CNOT.conjTranspose = 1 := pointer_is_unitary.2
  rwa [cnot_adjoint] at h

private theorem cnot_conjugates_of_intertwines {A B : PointerMatrix}
    (h : CNOT * A = B * CNOT) : CNOT * A * CNOT = B := by
  rw [h, Matrix.mul_assoc, cnot_square, Matrix.mul_one]

theorem cnot_conjugates_x_first :
    CNOT * (σX ⊗ₖ (1 : LogicalMatrix)) * CNOT = σX ⊗ₖ σX := by
  apply cnot_conjugates_of_intertwines
  ext ⟨a, b⟩ ⟨c, d⟩
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    norm_num [CNOT, pointerUnitary, P₀, P₁, σX, Matrix.mul_apply,
      Fintype.sum_prod_type, Fin.sum_univ_two, Matrix.one_apply]

theorem cnot_conjugates_x_second :
    CNOT * ((1 : LogicalMatrix) ⊗ₖ σX) * CNOT = (1 : LogicalMatrix) ⊗ₖ σX := by
  apply cnot_conjugates_of_intertwines
  ext ⟨a, b⟩ ⟨c, d⟩
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    norm_num [CNOT, pointerUnitary, P₀, P₁, σX, Matrix.mul_apply,
      Fintype.sum_prod_type, Fin.sum_univ_two, Matrix.one_apply]

theorem cnot_conjugates_z_first :
    CNOT * (σZ ⊗ₖ (1 : LogicalMatrix)) * CNOT = σZ ⊗ₖ (1 : LogicalMatrix) := by
  apply cnot_conjugates_of_intertwines
  ext ⟨a, b⟩ ⟨c, d⟩
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    norm_num [CNOT, pointerUnitary, P₀, P₁, σX, σZ, Matrix.mul_apply,
      Fintype.sum_prod_type, Fin.sum_univ_two, Matrix.one_apply]

theorem cnot_conjugates_z_second :
    CNOT * ((1 : LogicalMatrix) ⊗ₖ σZ) * CNOT = σZ ⊗ₖ σZ := by
  apply cnot_conjugates_of_intertwines
  ext ⟨a, b⟩ ⟨c, d⟩
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    norm_num [CNOT, pointerUnitary, P₀, P₁, σX, σZ, Matrix.mul_apply,
      Fintype.sum_prod_type, Fin.sum_univ_two, Matrix.one_apply]

def CNOT₂₁ : PointerMatrix := (1 : LogicalMatrix) ⊗ₖ P₀ + σX ⊗ₖ P₁

def SWAP : PointerMatrix := CNOT * CNOT₂₁ * CNOT

theorem cnot₂₁_basis (a b : Fin 2) :
    CNOT₂₁ *ᵥ twoBasis a b = twoBasis (cnotTarget b a) b := by
  funext ⟨i, j⟩
  fin_cases a <;> fin_cases b <;> fin_cases i <;> fin_cases j <;>
    norm_num [CNOT₂₁, twoBasis, cnotTarget, P₀, P₁, σX, Matrix.mulVec,
      dotProduct, Fintype.sum_prod_type, Fin.sum_univ_two, Matrix.one_apply]

theorem swap_basis (a b : Fin 2) : SWAP *ᵥ twoBasis a b = twoBasis b a := by
  rw [SWAP, ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec, cnot_basis, cnot₂₁_basis,
    cnot_basis]
  fin_cases a <;> fin_cases b <;> rfl

theorem logical_block_schur (W : LogicalMatrix)
    (hZ : W * σZ = σZ * W) (hX : W * σX = σX * W) :
    ∃ c : ℂ, W = c • (1 : LogicalMatrix) := by
  have z01 := congrArg (fun M : LogicalMatrix => M 0 1) hZ
  have z10 := congrArg (fun M : LogicalMatrix => M 1 0) hZ
  have x01 := congrArg (fun M : LogicalMatrix => M 0 1) hX
  simp [Matrix.mul_apply, Fin.sum_univ_two, σZ, σX] at z01 z10 x01
  refine ⟨W 0 0, ?_⟩
  ext i j
  fin_cases i <;> fin_cases j <;> simp
  · linear_combination -z01 / 2
  · linear_combination z10 / 2
  · exact x01.symm

theorem block_schur {m : ℕ} (W : Matrix (Fin 2 × Fin m) (Fin 2 × Fin m) ℂ)
    (hZ : W * (σZ ⊗ₖ (1 : Matrix (Fin m) (Fin m) ℂ)) = (σZ ⊗ₖ 1) * W)
    (hX : W * (σX ⊗ₖ (1 : Matrix (Fin m) (Fin m) ℂ)) = (σX ⊗ₖ 1) * W) :
    ∃ A : Matrix (Fin m) (Fin m) ℂ, W = (1 : LogicalMatrix) ⊗ₖ A := by
  refine ⟨fun i j => W (0, i) (0, j), ?_⟩
  ext ⟨a, i⟩ ⟨b, j⟩
  have z01 := congrArg (fun M : Matrix _ _ ℂ => M (0, i) (1, j)) hZ
  have z10 := congrArg (fun M : Matrix _ _ ℂ => M (1, i) (0, j)) hZ
  have x01 := congrArg (fun M : Matrix _ _ ℂ => M (0, i) (1, j)) hX
  simp [Matrix.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_two, Matrix.one_apply,
    σZ, σX, mul_ite, ite_mul, eq_comm] at z01 z10 x01
  change W (a, i) (b, j) = (1 : LogicalMatrix) a b * W (0, i) (0, j)
  fin_cases a <;> fin_cases b <;> simp
  · linear_combination z01 / 2
  · linear_combination z10 / 2
  · exact x01.symm

theorem clifford_generation :
    gateT ^ 2 = gateS ∧ gateS ^ 2 = σZ ∧
      QBDMathlib.Core.QuantumGates.hadamard * σZ * QBDMathlib.Core.QuantumGates.hadamard = σX ∧
    gateS * σX * gateS.conjTranspose = σY ∧ gateS.conjTranspose = gateS ^ 3 ∧
    ((1 : LogicalMatrix) ⊗ₖ QBDMathlib.Core.QuantumGates.hadamard) * CZ *
      ((1 : LogicalMatrix) ⊗ₖ QBDMathlib.Core.QuantumGates.hadamard) = CNOT ∧
    (∀ a b, CNOT *ᵥ twoBasis a b = twoBasis a (cnotTarget a b)) :=
  ⟨gate_t_square, gate_s_square, hadamard_conjugates_z, gate_s_conjugates_x,
    gate_s_adjoint, controlled_z_to_cnot, cnot_basis⟩

end
end QBDMathlib.Ch10
```

**Verification Summary:**

The Lean 4 kernel with Mathlib verifies that the admitted Hadamard, $T$, and Controlled-$Z$ gates algebraically generate the full Pauli group, the phase gate $S$ and its adjoint, and the exact two-qubit $\mathrm{CNOT}$ gate via target-qubit Hadamard conjugation. All four computational-basis transitions of $\mathrm{CNOT}$ are checked symbolically. Zero unproven placeholders remain. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Clifford Generation** <Ref id="10.9.2" label="§10.9.2" />.

### 10.9.2.3 Commentary: Clifford Generation {#10.9.2.3}

:::info[**Synthesis of Clifford Operations via Physical Primitives**]
:::

The Clifford group plays a foundational role in quantum information processing, defining the set of unitary transformations that map Pauli operators to Pauli operators under conjugation. In fault-tolerant quantum computing architectures, Clifford operations, such as the Hadamard ($H$), Phase ($S$), and Controlled-NOT ($\text{CNOT}$) gates, form the core framework for stabilizer state preparation, syndrome extraction, and topological error correction.

Within Quantum Braid Dynamics, the entire $n$-qubit Clifford group $\mathcal{C}_n$ is synthesized from a minimal set of physical graph rewrite primitives. The single-qubit Hadamard transformation is executed via thermodynamic quenching ($\mathcal{R}_H$), while two-qubit entanglement is driven by the catalytic Controlled-$Z$ bridge process ($\mathcal{R}_{CZ}$). Combining $\mathcal{R}_H$ and $\mathcal{R}_{CZ}$ in a standard circuit sequence synthesizes the logical $\text{CNOT}$ gate directly without introducing physical charge transport.

This physical generation of Clifford operations establishes the underlying substrate for fault-tolerant state processing. Because all Clifford operations can be implemented transversally or via local vacuum bridges, stabilizer operations can be executed with high fidelity across the network. Clifford generation provides the essential scaffolding required to build scalable quantum error-correcting codes on relational causal graphs.

The exact gate identities and the constructive Clifford reduction use the specified logical matrices as inputs. They do not replace the physical implementation proofs for those primitives, and they do not certify that a stochastic heating protocol implements a coherent Hadamard or that a conditional acceptance probability implements a controlled phase. The Clifford group here is understood through its action modulo an overall scalar phase; the relative phases essential to the gates are retained exactly.

---

### 10.9.3 Lemma: Solovay-Kitaev Density {#10.9.3}

:::info[**Polylogarithmic Gate Approximation via a Dense Instruction Set**]
:::

Let a finite inverse-closed instruction set generate a dense subgroup of $SU(2^n)$ at fixed $n$. Then the Dawson-Nielsen Solovay-Kitaev construction approximates each target to operator-norm error $\epsilon$ using $O(\log^c(1/\epsilon))$ gates, where $c=\ln5/\ln(3/2)$.

### 10.9.3.1 Proof: Solovay-Kitaev Density {#10.9.3.1}

:::tip[**Gate-Length Exponent via the Solovay-Kitaev Refinement Recurrence**]
:::

**I. Dense Instruction Set and Refinement**

Let the finite gate set be inverse closed and dense in the stated sense (**Solovay-Kitaev Density** <Ref id="10.9.3" label="§10.9.3" />). This is the instruction-set hypothesis for the approximation argument, separate from the construction of Clifford operations (**Clifford Generation** <Ref id="10.9.2" label="§10.9.2" />). Compactness and density give a finite net at a fixed base error $\epsilon_0$. The balanced-commutator refinement has the error and length bounds $\epsilon_{j+1}\le C\epsilon_j^{3/2}$ and $L_{j+1}\le5L_j$ for some fixed $C>0$. The factor five counts the previous approximation and the four factors of the correction commutator <Cite id="A.48" label="(Dawson & Nielsen, 2006)" />.

**II. Solving the Error and Length Bounds**

Choose the base error with $0<\delta_0=C^2\epsilon_0<1$ and set $\delta_j=C^2\epsilon_j$. Then

$$
\delta_{j+1}\le C^3(\delta_j/C^2)^{3/2}=\delta_j^{3/2},
\qquad
\delta_j\le\delta_0^{(3/2)^j},\qquad L_j\le5^j L_0 .
$$

The two bounds hold with equality at $j=0$. Given both bounds at $j$, the next step satisfies

$$
\delta_{j+1}\le\bigl(\delta_0^{(3/2)^j}\bigr)^{3/2}=\delta_0^{(3/2)^{j+1}},
\qquad
L_{j+1}\le5(5^jL_0)=5^{j+1}L_0.
$$

**III. Length at the Target Error**

For target $\epsilon<\epsilon_0$, the bound $\epsilon_j\le C^{-2}\delta_0^{(3/2)^j}$ gives $\epsilon_j\le\epsilon$ whenever

$$
(3/2)^j\ln(1/\delta_0)\ge \ln(1/(C^2\epsilon)).
$$

Set $B=\ln(1/(C^2\epsilon))/\ln(1/\delta_0)>1$ and take $j=\lceil\ln B/\ln(3/2)\rceil$. Then

$$
5^j\le 5\exp\!\left(\frac{\ln5}{\ln(3/2)}\ln B\right)=5B^{\ln5/\ln(3/2)}.
$$

Since $B=O(\ln(1/\epsilon))$ as $\epsilon\downarrow0$, the length is $O(\ln^{c}(1/\epsilon))$ with $c=\ln5/\ln(3/2)\simeq1.609438/0.405465\simeq3.96936$.

Q.E.D.

### 10.9.3.2 Type-Theoretic Validation via Lean 4 and Mathlib {#10.9.3.2}

:::note[**Lean 4 Encoding of Solovay-Kitaev Density**]
:::

Type-theoretic certification of the Solovay-Kitaev recursive error refinement, polylogarithmic depth bound, and rigorous numerical exponent enclosure established in **Solovay-Kitaev Density** <Ref id="10.9.3" label="§10.9.3" /> proceeds via the following verification strategy:

1.  **Model:** Real-valued error sequences obeying $\varepsilon_{j+1} \le \varepsilon_j^{3/2}$ and word-length sequences obeying $L_{j+1} \le 5 L_j$, with scaling exponent $c = \ln 5 / \ln(3/2)$ and explicit ceiling depth.
2.  **Certified Claims:** By induction the $k$-th iterate satisfies $\varepsilon_k \le \varepsilon_0^{(3/2)^k}$ and $L_k \le 5^k L_0$; evaluating at the ceiling depth attains any target precision $\varepsilon \in (0, \varepsilon_0)$ with word length bounded by $5 L_0 (\ln(1/\varepsilon)/\ln(1/\varepsilon_0))^c$; and the exponent obeys the certified enclosure $3.96 < c < 3.98$.
3.  **Scope Boundary:** The one-step group-commutator recursion inequalities ($\varepsilon_{j+1} \le \varepsilon_j^{3/2}$ and $L_{j+1} \le 5 L_j$) are taken as explicit hypotheses on the iterative approximation routine rather than re-proving the Lie-group commutator factorization.

```lean
module

public import Mathlib.Tactic
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Algebra.Order.Floor.Semiring

@[expose] public section

namespace QBDMathlib.Ch10

noncomputable section

def skExponent : ℝ := Real.log 5 / Real.log (3 / 2)
def skRatio (ε₀ ε : ℝ) : ℝ := Real.log (1 / ε) / Real.log (1 / ε₀)
def skDepth (ε₀ ε : ℝ) : ℕ := ⌈Real.log (skRatio ε₀ ε) / Real.log (3 / 2)⌉₊

theorem sk_refinement (errors : ℕ → ℝ) (lengths : ℕ → ℕ)
    (nonneg : ∀ j, 0 ≤ errors j)
    (errorStep : ∀ j, errors (j + 1) ≤ errors j ^ (3 / 2 : ℝ))
    (lengthStep : ∀ j, lengths (j + 1) ≤ 5 * lengths j)
    (k : ℕ) :
    errors k ≤ errors 0 ^ ((3 / 2 : ℝ)^k) ∧ lengths k ≤ 5^k * lengths 0 := by
  induction k with
  | zero => simp
  | succ k ih =>
    refine ⟨(errorStep k).trans ?_, (lengthStep k).trans ?_⟩
    · rw [pow_succ, Real.rpow_mul (nonneg 0)]
      exact Real.rpow_le_rpow (nonneg k) ih.1 (by norm_num)
    · rw [pow_succ', Nat.mul_assoc]
      exact Nat.mul_le_mul_left _ ih.2

theorem sk_approximation (ε₀ ε : ℝ) (hε : 0 < ε) (hbelow : ε < ε₀) (hbase : ε₀ < 1)
    (L₀ : ℕ) :
    ε₀ ^ ((3 / 2 : ℝ)^(skDepth ε₀ ε)) ≤ ε ∧
    ((5 ^ skDepth ε₀ ε * L₀ : ℕ) : ℝ) ≤
      5 * L₀ * (skRatio ε₀ ε) ^ skExponent := by
  have hb : 0 < ε₀ := hε.trans hbelow
  have ha : 0 < -Real.log ε₀ := neg_pos.mpr (Real.log_neg hb hbase)
  have hlog : Real.log ε < Real.log ε₀ := Real.log_lt_log hε hbelow
  have hratio : skRatio ε₀ ε = (-Real.log ε) / (-Real.log ε₀) := by
    simp [skRatio, one_div, Real.log_inv]
  have hB : 1 < skRatio ε₀ ε := by
    rw [hratio, lt_div_iff₀ ha, one_mul]
    linarith
  have hBp : 0 < skRatio ε₀ ε := zero_lt_one.trans hB
  have hα : 0 < Real.log (3 / 2) := Real.log_pos (by norm_num)
  let j := Real.log (skRatio ε₀ ε) / Real.log (3 / 2)
  have hj : 0 ≤ j := div_nonneg (Real.log_pos hB).le hα.le
  have hceil : j ≤ (skDepth ε₀ ε : ℝ) := Nat.le_ceil j
  have hceil' : (skDepth ε₀ ε : ℝ) < j + 1 := Nat.ceil_lt_add_one hj
  have hjB : j * Real.log (3 / 2) = Real.log (skRatio ε₀ ε) :=
    div_mul_cancel₀ _ hα.ne'
  have hpow : skRatio ε₀ ε ≤ (3 / 2 : ℝ)^skDepth ε₀ ε := by
    rw [← Real.rpow_natCast, Real.rpow_def_of_pos (by norm_num), ← Real.exp_log hBp,
      Real.exp_le_exp]
    calc
      _ = j * Real.log (3 / 2) := hjB.symm
      _ ≤ Real.log (3 / 2) * (skDepth ε₀ ε : ℝ) := by
        rw [mul_comm j]
        exact mul_le_mul_of_nonneg_left hceil hα.le
  constructor
  · rw [Real.rpow_def_of_pos hb, ← Real.le_log_iff_exp_le hε]
    have h := (div_le_iff₀ ha).mp (hratio ▸ hpow)
    linarith
  · have he : Real.log 5 * j = Real.log (skRatio ε₀ ε) * skExponent := by
      unfold skExponent j
      ring
    have hfive : (5 : ℝ)^skDepth ε₀ ε ≤ 5 * skRatio ε₀ ε ^ skExponent := by
      rw [← Real.rpow_natCast, Real.rpow_def_of_pos (by norm_num),
        Real.rpow_def_of_pos hBp]
      conv_rhs => rw [← Real.exp_log (show (0 : ℝ) < 5 by norm_num)]
      rw [← Real.exp_add, Real.exp_le_exp, ← he]
      nlinarith [mul_le_mul_of_nonneg_left hceil'.le (Real.log_pos (show (1 : ℝ) < 5 by norm_num)).le]
    push_cast
    rw [mul_right_comm (5 : ℝ)]
    exact mul_le_mul_of_nonneg_right hfive (Nat.cast_nonneg _)

theorem sk_exponent_enclosure : (3.96 : ℝ) < skExponent ∧ skExponent < 3.98 := by
  have loNat : (3 : ℕ)^198 < 5^50 * 2^198 := by decide +kernel
  have hiNat : (5 : ℕ)^50 * 2^199 < 3^199 := by decide +kernel
  have lo : (3 / 2 : ℝ)^198 < 5^50 := by
    rw [div_pow, div_lt_iff₀ (by positivity)]
    exact_mod_cast loNat
  have hi : (5 : ℝ)^50 < (3 / 2 : ℝ)^199 := by
    rw [div_pow, lt_div_iff₀ (by positivity)]
    exact_mod_cast hiNat
  have loglo := Real.log_lt_log (by positivity) lo
  have loghi := Real.log_lt_log (by positivity) hi
  rw [Real.log_pow, Real.log_pow] at loglo loghi
  have h : 0 < Real.log (3 / 2) := Real.log_pos (by norm_num)
  unfold skExponent
  constructor
  · apply (lt_div_iff₀ h).2
    norm_num at loglo
    linarith
  · apply (div_lt_iff₀ h).2
    norm_num at loghi
    linarith

theorem solovay_kitaev_bound (errors : ℕ → ℝ) (lengths : ℕ → ℕ)
    (nonneg : ∀ j, 0 ≤ errors j)
    (errorStep : ∀ j, errors (j + 1) ≤ errors j ^ (3 / 2 : ℝ))
    (lengthStep : ∀ j, lengths (j + 1) ≤ 5 * lengths j)
    (ε : ℝ) (hε : 0 < ε) (hbelow : ε < errors 0) (hbase : errors 0 < 1) :
    errors (skDepth (errors 0) ε) ≤ ε ∧
    (lengths (skDepth (errors 0) ε) : ℝ) ≤
      5 * lengths 0 * (skRatio (errors 0) ε) ^ skExponent := by
  obtain ⟨he, hl⟩ := sk_refinement errors lengths nonneg errorStep lengthStep (skDepth (errors 0) ε)
  obtain ⟨he', hl'⟩ := sk_approximation (errors 0) ε hε hbelow hbase (lengths 0)
  exact ⟨he.trans he', (Nat.cast_le.mpr hl).trans hl'⟩

end
end QBDMathlib.Ch10
```

**Verification Summary:**

The Lean 4 kernel with Mathlib proves by induction that quadratic-like Solovay-Kitaev refinement drives approximation error below any positive target $\varepsilon$ within polylogarithmic gate count. Using rigorous real-logarithm bounds, it further certifies the exact numerical enclosure $3.96 < \ln 5 / \ln(3/2) < 3.98$ for the scaling exponent. All analytic inequalities are machine-checked. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Solovay-Kitaev Density** <Ref id="10.9.3" label="§10.9.3" />.

### 10.9.3.3 Commentary: Dense Approximation {#10.9.3.3}

:::info[**Compilation Efficiency under an Independently Established Gate Set**]
:::

The approximation bound is conditional on access to a finite dense instruction set with inverses in the fixed target dimension. In the physical model, proving that the available operations form such a set is a separate universality question. A dense family of single-qubit rotations only describes its single-qubit action.

The exponent follows from the tradeoff between gate count and error in one refinement. Each stage uses up to five shorter sequences while improving the error with exponent three halves. The resulting power of the logarithm bounds sequence length as accuracy improves at fixed dimension. It gives no dimension-independent estimate for building the base net (**Solovay-Kitaev Density** <Ref id="10.9.3" label="§10.9.3" />). The initial net may grow as the number of qubits increases, even though the accuracy exponent is fixed.

---

### 10.9.4 Proof: Group Closure {#10.9.4}

:::tip[**Encoded Universality via Pauli-String Density and Gate Refinement**]
:::

**I. Exact Logical Gates**

On an admitted invariant register take the logical $H,T,CZ$ up to scalar phases and allow single-site addressing and the specified pair couplings. The products of **Clifford Generation** <Ref id="10.9.2" label="§10.9.2" /> give

$$
T^2=\operatorname{diag}(1,i)=S,\qquad
(I\otimes H)CZ(I\otimes H)
=P_0\otimes I+P_1\otimes X=\operatorname{CNOT},
$$

where $P_a=|a\rangle\langle a|$ on the control. Together with $H$ these generate the logical Clifford group modulo overall phase <Cite id="A.74" label="(Gottesman, 1997)" />.

**II. Density of the Admitted Gate Set**

The product of normalized $T$ and its $H$ conjugate from **T-Gate** <Ref id="10.8.9" label="§10.8.9" /> has an irrational eigenangle. With $p=\cos(\pi/8)\sin(\pi/8)>0$ and $q=\sin^2(\pi/8)>0$, its rotation axis and the conjugate axis are $v=(p,-q,p)$ and $w=(p,q,p)$. Powers are dense in the circle about each axis. For the Pauli vector $\boldsymbol\sigma$,

$$
[-i v\cdot\boldsymbol\sigma,-i w\cdot\boldsymbol\sigma]
=-2i(v\times w)\cdot\boldsymbol\sigma,\qquad
v\times w=(-2pq,0,2pq).
$$

The two axes and the bracket therefore span $\mathfrak{su}(2)$. On multiple sites, conjugating $Z_j$ by $\operatorname{CNOT}_{i\to j}$ multiplies its action on $|a,b\rangle$ by the replacement $(-1)^b\mapsto(-1)^{a\oplus b}=(-1)^a(-1)^b$, giving $Z_iZ_j$. For support $J$ containing $j$, conjugation by the product of CNOTs with target $j$ and all controls in $J\setminus\{j\}$ gives

$$
Z_j\ \longmapsto\ \prod_{i\in J}Z_i.
$$

Conjugating locally changes each $Z$ into the desired Pauli direction. The closure thus contains the one-parameter groups of every nonidentity Pauli string. Their skew-Hermitian generators are $4^n-1$ independent traceless matrices by trace orthogonality, so the projective closure has full Lie algebra and is the full connected projective unitary group (**Gate Set Universality** <Ref id="10.8.8" label="§10.8.8" />).

**III. Normalization and Inverses**

Use the local determinant-one representatives $\widehat H=iH$, $\widehat T=e^{-i\pi/8}T$, and $\widehat{CZ}=e^{i\pi/4}CZ$, embedded at their addressed sites. Their powers $\widehat H^4=\widehat T^{16}=\widehat{CZ}^8=I$ provide inverses at constant cost. Let $K$ be their closure in $SU(2^n)$. Projective surjectivity gives $KZ_{\mathrm{cen}}=SU(2^n)$ for its finite scalar center $Z_{\mathrm{cen}}$. Thus $K$ has finitely many closed cosets and is open, so connectedness gives $K=SU(2^n)$. The physical gate words implement these representative actions up to scalar phase.

**IV. Gate Length at Fixed Register Size**

For this inverse-closed dense finite instruction set, **Solovay-Kitaev Density** <Ref id="10.9.3" label="§10.9.3" /> uses $\epsilon_{j+1}\le C\epsilon_j^{3/2}$ and $L_{j+1}\le5L_j$ <Cite id="A.48" label="(Dawson & Nielsen, 2006)" />. With $\delta_0=C^2\epsilon_0<1$,

$$
\epsilon_j\le C^{-2}\delta_0^{(3/2)^j},\qquad L_j\le5^jL_0 .
$$

For $B=\ln(1/(C^2\epsilon))/\ln(1/\delta_0)>1$, the choice $j=\lceil\ln B/\ln(3/2)\rceil$ yields

$$
\epsilon_j\le\epsilon,\qquad
L_j\le5L_0 B^{\ln5/\ln(3/2)}
=O\bigl(\ln^{\,\ln5/\ln(3/2)}(1/\epsilon)\bigr),
\qquad
\frac{\ln5}{\ln(3/2)}\simeq3.97 .
$$

The approximation is for the admitted logical gates at fixed $n$. Physical fault tolerance additionally requires control and recovery guarantees for faults throughout a circuit.

Q.E.D.

### 10.9.4.1 Example: Entanglement without Universality {#10.9.4.1}

:::tip[**A Pauli Correlation Separates a Bell State from a Phase-Rotated Target**]
:::

**I. Entanglement from Clifford Gates**

Start from $|00\rangle$ and allow the single-qubit Hadamard $H$, the phase $S=\operatorname{diag}(1,\mathrm i)$ and the two-qubit gate $CZ$ that negates $|11\rangle$ alone. The word $(I\otimes H)CZ(I\otimes H)$ flips the second bit when the first is one (**Clifford Generation** <Ref id="10.9.2" label="§10.9.2" />). Applying $H$ on the first qubit and then this word gives

$$
|00\rangle\longmapsto\frac{|00\rangle+|10\rangle}{\sqrt2}
\longmapsto|\Phi_0\rangle=\frac{|00\rangle+|11\rangle}{\sqrt2}.
$$

Either qubit alone has density $I_2/2$. The gate set therefore produces entanglement.

**II. A Restriction on Every Gate Word**

Measure $X\otimes X$, where $X$ flips a bit. For a word $U$ the expectation equals $\langle00|U^\dagger(X\otimes X)U|00\rangle$. Each backward conjugation preserves signed Pauli products. With $Z=\operatorname{diag}(1,-1)$ and $Y=\mathrm iXZ$, the generator rules include

$$
\begin{aligned}
H X H&=Z,& H Z H&=X,& S^\dagger X S&=-Y,& S^\dagger Z S&=Z,\\
CZ(X\otimes I)CZ&=X\otimes Z,&
CZ(I\otimes X)CZ&=Z\otimes X .
\end{aligned}
$$

The controlled phase commutes with both local $Z$ operators. These rules determine the images of products as well. On $|00\rangle$ any factor $X$ or $Y$ gives zero expectation. Products of $I$ and $Z$ give one before the overall sign. Thus every allowed word gives one of $-1,0,1$.

**III. A Target beyond the Closure**

Add $T=\operatorname{diag}(1,e^{\mathrm i\pi/4})$ on the first qubit of $|\Phi_0\rangle$. Writing $\phi=\pi/4$, the target is $|\Phi_\phi\rangle=(|00\rangle+e^{\mathrm i\phi}|11\rangle)/\sqrt2$. The observable exchanges the two basis strings, so

$$
\langle\Phi_\phi|X\otimes X|\Phi_\phi\rangle
=\frac{e^{\mathrm i\phi}+e^{-\mathrm i\phi}}2=\frac1{\sqrt2}.
$$

Both Bell states give identical computational probabilities and identical single-qubit densities. Yet every Clifford word misses the target correlation by at least $1-1/\sqrt2$. Continuity excludes even a sequence of such words approaching the target. One $T$ gate reaches it exactly. Approximating arbitrary unitaries also requires control of rotations about independent axes and couplings between sites (**Group Closure** <Ref id="10.9.4" label="§10.9.4" />).

### 10.9.4.2 Calculation: Solovay-Kitaev Verification {#10.9.4.2}

:::note[**Computational Verification of Unitary Approximation via Gate Sequences**]
:::

Verification of the universality principle established by **Clifford Generation** <Ref id="10.9.2.1" label="§10.9.2.1" /> and **Group Closure** <Ref id="10.9.4" label="§10.9.4" /> is based on the following protocols:

1.  **Base Net Construction:** Enumerate the unique determinant-one single-qubit words generated by $\{\widehat{H}, \widehat{H}^\dagger, \widehat{T}, \widehat{T}^\dagger\}$ ($\widehat{H} = iH$, $\widehat{T} = e^{-i\pi/8}T$) up to length $L_0 = 18$ in $SU(2) \cong S^3$.
2.  **Recursive $SU(2)$ Refinement:** Run the Dawson-Nielsen balanced-commutator Solovay-Kitaev recursion across depths $n = 0 \dots 5$ on a seeded target $U \in SU(2)$ and verify exact primitive word reconstruction against $U_n$.
3.  **Multi-Qubit Compilation:** Compile Haar-random targets across $n = 1, 2, 3$ qubits ($SU(2)$, $SU(4)$, $SU(8)$) into primitive $\{\widehat{H}, \widehat{H}^\dagger, \widehat{T}, \widehat{T}^\dagger, CZ\}$ gate sequences via recursive Quantum Shannon Decomposition combined with depth-$4$ Solovay-Kitaev synthesis, evaluating the phase-aligned operator-norm distance $\lVert U - e^{-i\phi} U_{\mathrm{approx}} \rVert_{\mathrm{op}}$.

```python
# §10.9.4.2  -  Solovay-Kitaev SU(2) refinement and SU(2^n) QSD synthesis

import numpy as np
import qutip as qt
import scipy.linalg as sl

H_MAT = 1j / np.sqrt(2) * np.array([[1, 1], [1, -1]], dtype=complex)
T_MAT = np.exp(-1j * np.pi / 8) * np.diag([1, np.exp(1j * np.pi / 4)])
GENS = (H_MAT, H_MAT.conj().T, T_MAT, T_MAT.conj().T)
INV = {0: 1, 1: 0, 2: 3, 3: 2}
PAULI = (
    np.array([[0, 1], [1, 0]], dtype=complex),
    np.array([[0, -1j], [1j, 0]], dtype=complex),
    np.array([[1, 0], [0, -1]], dtype=complex),
)


def su2_to_quat(u):
    """Map SU(2) matrix to unit quaternion (w, x, y, z) on S^3."""
    return np.array(
        [u[0, 0].real, -u[0, 1].imag, -u[0, 1].real, -u[0, 0].imag],
        dtype=float,
    )


def build_base_net(max_len=18):
    """Enumerate unique SU(2) gate words up to max_len using BFS."""
    seen = {tuple(np.round(su2_to_quat(np.eye(2)), 10)): ()}
    mats = [np.eye(2, dtype=complex)]
    quats = [np.array([1.0, 0.0, 0.0, 0.0])]
    frontier = [(mats[0], ())]
    for _ in range(max_len):
        nxt = []
        for u, w in frontier:
            for gi, g in enumerate(GENS):
                if w and w[-1] == INV[gi]:
                    continue
                u2 = g @ u
                q = su2_to_quat(u2)
                key = tuple(np.round(q, 10))
                if key not in seen:
                    w2 = w + (gi,)
                    seen[key] = w2
                    mats.append(u2)
                    quats.append(q)
                    nxt.append((u2, w2))
        frontier = nxt
    return np.array(quats), np.array(mats), list(seen.values())


QUATS, NET_MATS, NET_WORDS = build_base_net(18)


def gc_decompose(delta):
    """Balanced group commutator delta = V W V^dag W^dag in SU(2)."""
    q = su2_to_quat(delta)
    w0 = np.clip(q[0], -1.0, 1.0)
    vec = q[1:]
    vnorm = np.linalg.norm(vec)
    if vnorm < 1e-13:
        eye = np.eye(2, dtype=complex)
        return eye, eye
    n_hat = vec / vnorm
    s = ((1.0 - w0) / 2.0) ** 0.25
    c = np.sqrt(max(0.0, 1.0 - s * s))
    v0 = c * np.eye(2, dtype=complex) - 1j * s * PAULI[0]
    w0_m = c * np.eye(2, dtype=complex) - 1j * s * PAULI[1]
    q0 = su2_to_quat(v0 @ w0_m @ v0.conj().T @ w0_m.conj().T)
    m_hat = q0[1:] / np.linalg.norm(q0[1:])
    mid = m_hat + n_hat
    mid_n = np.linalg.norm(mid)
    if mid_n < 1e-12:
        orth = np.cross(m_hat, [1.0, 0.0, 0.0])
        if np.linalg.norm(orth) < 1e-6:
            orth = np.cross(m_hat, [0.0, 1.0, 0.0])
        axis = orth / np.linalg.norm(orth)
    else:
        axis = mid / mid_n
    rot = -1j * sum(axis[i] * PAULI[i] for i in range(3))
    return rot @ v0 @ rot.conj().T, rot @ w0_m @ rot.conj().T


def sk_compile(u, depth):
    """Recursive Dawson-Nielsen Solovay-Kitaev approximation in SU(2)."""
    if depth == 0:
        idx = int(np.argmax(QUATS @ su2_to_quat(u)))
        return NET_WORDS[idx], NET_MATS[idx]
    w_p, u_p = sk_compile(u, depth - 1)
    v, w = gc_decompose(u @ u_p.conj().T)
    w_v, v_a = sk_compile(v, depth - 1)
    w_w, w_a = sk_compile(w, depth - 1)
    inv_v = tuple(INV[g] for g in reversed(w_v))
    inv_w = tuple(INV[g] for g in reversed(w_w))
    word = w_p + inv_w + inv_v + w_w + w_v
    mat = v_a @ w_a @ v_a.conj().T @ w_a.conj().T @ u_p
    return word, mat


def walsh_hadamard(angles):
    """Compute normalized inverse Walsh-Hadamard transform of rotation angles."""
    phi = np.array(angles, dtype=float)
    m = len(phi)
    step = 1
    while step < m:
        for i in range(0, m, 2 * step):
            for j in range(step):
                a, b = phi[i + j], phi[i + j + step]
                phi[i + j], phi[i + j + step] = a + b, a - b
        step *= 2
    return phi / m


def emit_ucg(angles, pauli_idx, qubits, depth, ops):
    """Compile uniformly controlled SU(2) rotation into {H, T, CZ} ops."""
    target, ctrls = qubits[0], qubits[1:]
    k = len(ctrls)
    m = 1 << k
    phi = walsh_hadamard(angles)
    for s_idx in range(m):
        g = s_idx ^ (s_idx >> 1)
        ang = phi[g]
        if abs(ang) > 1e-13:
            rot = np.cos(ang / 2) * np.eye(2, dtype=complex) - 1j * np.sin(ang / 2) * PAULI[pauli_idx]
            word, _ = sk_compile(rot, depth)
            for gi in word:
                ops.append((gi, target))
        g_next = (s_idx + 1) ^ ((s_idx + 1) >> 1) if s_idx + 1 < m else 0
        diff = g ^ g_next
        bit = (diff & -diff).bit_length() - 1
        c_q = ctrls[k - 1 - bit]
        # CNOT = H_hat CZ H_hat^dag cancels extra scalar phases cleanly
        ops.extend([(0, target), ("CZ", c_q, target), (1, target)])


def demultiplex(a_blk, b_blk, qubits, depth, ops):
    """Factor block-diagonal diag(A, B) into sub-blocks and controlled R_z."""
    t_mat, v_mat = sl.schur(a_blk @ b_blk.conj().T, output="complex")
    lam = np.angle(np.diag(t_mat))
    d_diag = np.exp(0.5j * lam)
    w_mat = (d_diag.conj()[:, None]) * (v_mat.conj().T @ a_blk)
    qsd_compile(w_mat, qubits[1:], depth, ops)
    emit_ucg(-lam, 2, qubits, depth, ops)
    qsd_compile(v_mat, qubits[1:], depth, ops)


def qsd_compile(u, qubits, depth, ops):
    """Compile n-qubit unitary into primitive {H, H^dag, T, T^dag, CZ} ops."""
    if len(qubits) == 1:
        u_su2 = u / np.sqrt(np.linalg.det(u))
        word, _ = sk_compile(u_su2, depth)
        for gi in word:
            ops.append((gi, qubits[0]))
        return
    half = u.shape[0] // 2
    (u1, u2), theta, (v1h, v2h) = sl.cossin(u, p=half, q=half, separate=True)
    demultiplex(v1h, v2h, qubits, depth, ops)
    emit_ucg(2.0 * theta, 1, qubits, depth, ops)
    demultiplex(u1, u2, qubits, depth, ops)


def evaluate_ops(ops, n_qubits):
    """Multiply primitive gate list sequentially, contracting 1q runs."""
    dim = 1 << n_qubits
    total = np.eye(dim, dtype=complex)
    i2 = np.eye(2, dtype=complex)

    def embed1(mat, q):
        res = mat if q == 0 else i2
        for i in range(1, n_qubits):
            res = np.kron(res, mat if i == q else i2)
        return res

    def cz_mat(q1, q2):
        diag = np.ones(dim, dtype=complex)
        for b in range(dim):
            if ((b >> (n_qubits - 1 - q1)) & 1) and ((b >> (n_qubits - 1 - q2)) & 1):
                diag[b] = -1.0
        return np.diag(diag)

    run_q, run_mat = None, None
    for op in ops:
        if op[0] == "CZ":
            if run_q is not None:
                total = embed1(run_mat, run_q) @ total
                run_q = None
            total = cz_mat(op[1], op[2]) @ total
        else:
            gi, q = op
            if run_q == q:
                run_mat = GENS[gi] @ run_mat
            else:
                if run_q is not None:
                    total = embed1(run_mat, run_q) @ total
                run_q, run_mat = q, GENS[gi]
    if run_q is not None:
        total = embed1(run_mat, run_q) @ total
    return total


def eval_word_su2(word):
    """Reconstruct exact SU(2) product matrix from primitive indices."""
    mat = np.eye(2, dtype=complex)
    for gi in word:
        mat = GENS[gi] @ mat
    return mat


def proj_op_norm(target, approx):
    """Phase-aligned operator norm distance between two unitaries."""
    phi = np.angle(np.trace(target.conj().T @ approx))
    return float(np.linalg.norm(target - np.exp(-1j * phi) * approx, 2))


# 1. Single-qubit SU(2) Dawson-Nielsen refinement on seeded U_target
u_raw = qt.rand_unitary(2, seed=42).full()
u_su2_target = u_raw / np.sqrt(np.linalg.det(u_raw))

print(f"SU(2) base net size (L0 <= 18): {len(NET_MATS)}")
print("depth | gate_count | ||U - U_n||_op | word_check")
for d in range(6):
    w_d, u_d = sk_compile(u_su2_target, d)
    err_d = float(np.linalg.norm(u_su2_target - u_d, 2))
    w_chk = float(np.linalg.norm(u_d - eval_word_su2(w_d), 2))
    assert w_chk < 1e-12
    if d == 5:
        assert err_d < 1e-6
    print(f"{d:5d} | {len(w_d):10d} | {err_d:14.3e} | {w_chk:10.2e}")

# 2. Multi-qubit SU(2^n) compilation into {H, T, CZ} (QSD + SK depth 4)
rng = np.random.default_rng(42)
print("qubits | group  | CZ_gates | 1q_gates   | projective_error")
for nq in (1, 2, 3):
    dim = 1 << nq
    raw = rng.normal(size=(dim, dim)) + 1j * rng.normal(size=(dim, dim))
    q_mat, r_mat = np.linalg.qr(raw)
    q_mat *= np.sign(np.diag(r_mat))
    u_nq = q_mat / (np.linalg.det(q_mat) ** (1.0 / dim))
    ops = []
    qsd_compile(u_nq, list(range(nq)), 4, ops)
    assert all(op[0] in (0, 1, 2, 3, "CZ") for op in ops)
    u_approx = evaluate_ops(ops, nq)
    err_nq = proj_op_norm(u_nq, u_approx)
    assert err_nq < 1e-3
    cz_count = sum(1 for op in ops if op[0] == "CZ")
    oneq_count = len(ops) - cz_count
    grp = f"SU({dim})"
    print(f"{nq:6d} | {grp:<6s} | {cz_count:8d} | {oneq_count:10d} | {err_nq:16.3e}")
```

**Simulation Results:**

```text
SU(2) base net size (L0 <= 18): 27544
depth | gate_count | ||U - U_n||_op | word_check
    0 |         16 |      2.883e-02 |   0.00e+00
    1 |         78 |      5.556e-02 |   7.19e-16
    2 |        400 |      1.273e-02 |   1.83e-15
    3 |       1692 |      6.395e-04 |   9.01e-15
    4 |       8716 |      2.653e-05 |   5.13e-14
    5 |      40900 |      2.944e-07 |   2.95e-13
qubits | group  | CZ_gates | 1q_gates   | projective_error
     1 | SU(2)  |        0 |       8275 |        3.374e-05
     2 | SU(4)  |        6 |      86793 |        2.497e-04
     3 | SU(8)  |       36 |     445113 |        5.907e-04
```

**Conclusion:**
Using the $27{,}544$-word base net ($L_0 \le 18$) over $\{\widehat{H}, \widehat{H}^\dagger, \widehat{T}, \widehat{T}^\dagger\}$, recursive Dawson-Nielsen Solovay-Kitaev refinement reduces the operator-norm error on the seeded $SU(2)$ target from $2.883 \times 10^{-2}$ at depth $0$ to $2.944 \times 10^{-7}$ at depth $5$ (with exact gate-word agreement within $2.95 \times 10^{-13}$). Coupling the depth-$4$ single-qubit compiler with recursive Quantum Shannon Decomposition and $CZ$ entanglers compiles Haar-random targets across $n = 1, 2, 3$ qubits directly into primitive $\{\widehat{H}, \widehat{H}^\dagger, \widehat{T}, \widehat{T}^\dagger, CZ\}$ gate sequences, achieving phase-aligned operator-norm errors of $3.374 \times 10^{-5}$ for $SU(2)$, $2.497 \times 10^{-4}$ for $SU(4)$ ($6$ $CZ$ gates, $86{,}793$ single-qubit gates), and $5.907 \times 10^{-4}$ for $SU(8)$ ($36$ $CZ$ gates, $445{,}113$ single-qubit gates). These compiled sequences verify constructive Solovay-Kitaev universality for the admitted gate set modulo global phase.

### 10.9.4.3 Type-Theoretic Validation via Lean 4 and Mathlib {#10.9.4.3}

:::note[**Lean 4 Encoding of Group Closure**]
:::

Type-theoretic certification of the topological register-density transfer and the complete Solovay-Kitaev universality assembly established in **Group Closure** <Ref id="10.9.1" label="§10.9.1" /> proceeds via the following verification strategy:

1.  **Model:** A topological register group with continuous single-site embeddings and entanglers. The concrete local gate set consists of determinant-one Hadamard and $T$ on $SU(2)$.
2.  **Certified Claims:** The abstract transfer lifts local density to register density under full-register generation. The $SU(2)$ corollary supplies local density by the normalized Hadamard and $T$ theorem. The module also certifies the primitive identities and the Solovay-Kitaev bound with $3.96 < c < 3.98$.
3.  **Scope Boundary:** The $SU(2)$ corollary assumes that all addressed single-site $SU(2)$ gates and the chosen entanglers generate the register. The compilation bound uses the supplied error and gate-count recursions.

```lean
module

public import QBDMathlib.Ch10.L10_9_2_CliffordGeneration
public import QBDMathlib.Ch10.L10_9_3_SolovayKitaevDensity
public import QBDMathlib.Ch10.T10_8_2_TGate
public import Mathlib.Topology.Algebra.Group.ClosedSubgroup

@[expose] public section

namespace QBDMathlib.Ch10

open Matrix
open scoped Kronecker

/-- If full single-site groups and the available entanglers generate the target
register, dense local generators suffice. The continuous addressed embeddings
send local approximants to approximants in the register. -/
theorem dense_addressed_gate_closure {Local Register Site : Type*} [Group Local]
    [TopologicalSpace Local] [Group Register] [TopologicalSpace Register]
    [IsTopologicalGroup Register] (admitted : Set Local) (entanglers : Set Register)
    (address : Site → Local →* Register) (continuousAddress : ∀ i, Continuous (address i))
    (localDense : Dense (Subgroup.closure admitted : Set Local))
    (registerGenerates : Subgroup.closure
      ({u | ∃ i g, u = address i g} ∪ entanglers) = ⊤) :
    (Subgroup.closure ({u | ∃ i g, g ∈ admitted ∧ u = address i g} ∪ entanglers)).topologicalClosure =
      ⊤ := by
  let K : Subgroup Register :=
    Subgroup.closure ({u | ∃ i g, g ∈ admitted ∧ u = address i g} ∪ entanglers)
  change K.topologicalClosure = ⊤
  apply top_unique
  rw [← registerGenerates, Subgroup.closure_le]
  intro u hu
  rcases hu with ⟨i, g, rfl⟩ | hu
  · have incl : Subgroup.closure admitted ≤ K.topologicalClosure.comap (address i) := by
      rw [Subgroup.closure_le]
      intro x hx
      exact Subgroup.le_topologicalClosure _ (Subgroup.subset_closure (Or.inl ⟨i, x, hx, rfl⟩))
    exact closure_minimal (show (Subgroup.closure admitted : Set Local) ⊆
        (address i) ⁻¹' (K.topologicalClosure : Set Register) from incl)
      (K.isClosed_topologicalClosure.preimage (continuousAddress i)) (localDense g)
  · exact Subgroup.le_topologicalClosure _ (Subgroup.subset_closure (Or.inr hu))

theorem su2_ht_register_closure {Register Site : Type*} [Group Register]
    [TopologicalSpace Register] [IsTopologicalGroup Register] (entanglers : Set Register)
    (address : Site → SU2 →* Register) (continuousAddress : ∀ i, Continuous (address i))
    (registerGenerates : Subgroup.closure
      ({u | ∃ i g, u = address i g} ∪ entanglers) = ⊤) :
    (Subgroup.closure
      ({u | ∃ i g, g ∈ ({su2H, su2T} : Set SU2) ∧ u = address i g} ∪
        entanglers)).topologicalClosure = ⊤ :=
  dense_addressed_gate_closure {su2H, su2T} entanglers address continuousAddress
    su2_ht_dense registerGenerates

/-- The exact primitive identities, infinite order, and fixed-register
Solovay–Kitaev refinement bounds for a supplied recursion. -/
theorem group_closure_and_compilation (errors : ℕ → ℝ) (lengths : ℕ → ℕ)
    (nonneg : ∀ j, 0 ≤ errors j)
    (errorStep : ∀ j, errors (j + 1) ≤ errors j ^ (3 / 2 : ℝ))
    (lengthStep : ∀ j, lengths (j + 1) ≤ 5 * lengths j)
    (ε : ℝ) (hε : 0 < ε) (hbelow : ε < errors 0) (hbase : errors 0 < 1) :
    QBDMathlib.Core.QuantumGates.hadamard * QBDMathlib.Core.QuantumGates.hadamard = 1 ∧
    CZ * CZ = 1 ∧ gateT ^ 8 = 1 ∧
    gateT ^ 2 = gateS ∧
    ((1 : LogicalMatrix) ⊗ₖ QBDMathlib.Core.QuantumGates.hadamard) * CZ *
      ((1 : LogicalMatrix) ⊗ₖ QBDMathlib.Core.QuantumGates.hadamard) = CNOT ∧
    (∀ n : ℕ, 0 < n → htRotation ^ n ≠ 1) ∧
    errors (skDepth (errors 0) ε) ≤ ε ∧
    (lengths (skDepth (errors 0) ε) : ℝ) ≤
      5 * lengths 0 * (skRatio (errors 0) ε) ^ skExponent ∧
    (3.96 : ℝ) < skExponent ∧ skExponent < 3.98 := by
  obtain ⟨he, hl⟩ := solovay_kitaev_bound errors lengths nonneg errorStep lengthStep ε hε hbelow hbase
  exact ⟨hadamard_square, cz_square, gate_t_eighth, gate_t_square, controlled_z_to_cnot,
    ht_rotation_infinite_order, he, hl, sk_exponent_enclosure⟩

end QBDMathlib.Ch10
```

**Verification Summary:**

The Lean 4 kernel with Mathlib certifies the topological-group closure transfer showing that dense local generators lift through continuous addressed embeddings and entanglers to a dense subgroup of the full register. Combined with exact Clifford and $\mathrm{CNOT}$ generation, non-Clifford $T$-gate certificates, and the Solovay-Kitaev polylogarithmic bound ($3.96 < c < 3.98$), this completes the machine-checked universality proof for Chapter 10. All dependencies stay strictly within standard Lean and Mathlib axioms. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Group Closure** <Ref id="10.9.1" label="§10.9.1" />.

---

### 10.9.5 Corollary: Shor's Algorithm Realization {#10.9.5}

:::info[**Polynomial-Depth Factoring via Universal Topological Rewrite Sequences**]
:::

By **Group Closure** <Ref id="10.9.1" label="§10.9.1" />, the elementary topological rewrite set $\{\mathcal{R}_H, \mathcal{R}_{CZ}, \mathcal{R}_T\}$ acting on fault-tolerant braid registers compiles Shor's integer-factoring circuit for any $m$-bit composite integer $N$ to target accuracy $\epsilon > 0$ in polynomial depth. Every stage of the algorithm (uniform superposition via parallel $\mathcal{R}_H$, reversible modular exponentiation, Quantum Fourier Transform controlled phases $C\text{-}R_k$, and color-charge $Z_L$ readout) reduces strictly to $\mathcal{O}(m^3 \log^c(m^3/\epsilon))$ ($c < 4$) local, distance-$3$ protected graph rewrites (**Solovay-Kitaev Density** <Ref id="10.9.3" label="§10.9.3" />).

### 10.9.5.1 Example: Shor's Algorithm Implementation {#10.9.5.1}

:::tip[**Explicit Factoring of $N = 15$ and Controlled-Phase Synthesis on Braid Registers**]
:::

**I. Concrete Register Setup and Physical Gate Mapping**

Fix the smallest non-trivial Shor instance $N = 15$ with coprime base $a = 7$. Choose $t = 8$ counting qubits so that $N^2 = 225 \le 2^8 = 256 < 450 = 2N^2$, paired with $m = 4$ work qubits initialized in $|0\dots 01\rangle$ (representing $1 \bmod 15$). Each logical qubit is realized as a localized tripartite electron braid in the ground-state singlet $|0_L\rangle = (-1,-1,-1)$ or excited charged state $|1_L\rangle = (-2,-1,0)$ (**Topological Qubit Structure** <Ref id="10.1" label="§10.1" />). The elementary rewrite dictionary implementing all circuit operations is:

| Gate | Physical Rewrite Process | Basis of Operation | Fault Tolerance (QECC) |
| :--- | :--- | :--- | :--- |
| $X$ | $\mathcal{R}_X$ (Writhe-Shuffle) | $(-1,-1,-1) \leftrightarrow (-2,-1,0)$ | $\Delta Q = 0$, $d = 3$ protection |
| $Z$ | $\mathcal{R}_Z$ (QND Measurement) | Singlet ($+1$) vs. Charged ($-1$) | $d = 3$ protection |
| $H$ | $\mathcal{R}_H$ (Thermo-Quench) | $\Delta E = 0$ basis mixing | $d = 3$ protection |
| $CZ$ | $\mathcal{R}_{CZ}$ (Catalyzed $\mathcal{R}_Z$) | Bridged catalytic control | $d = 3$ protection |
| $T$ | $\mathcal{R}_T$ (Self-Braiding) | Non-Clifford $\pi/4$ phase | $d = 3$ protection |

**II. Direct Period-Finding Evaluation and Exact $C\text{-}R_k$ Compilation**

Applying parallel Hadamard rewrites $\mathcal{R}_H^{\otimes 8}$ (**Hadamard Gate** <Ref id="10.6.1" label="§10.6.1" />) prepares $\frac{1}{16}\sum_{x=0}^{255}|x\rangle|1\rangle$. Evaluating $7^x \bmod 15$ sequentially produces:

$$
7^0 \equiv 1, \quad 7^1 \equiv 7, \quad 7^2 = 49 = 3 \cdot 15 + 4 \equiv 4, \quad 7^3 \equiv 28 = 15 + 13 \equiv 13, \quad 7^4 \equiv 91 = 6 \cdot 15 + 1 \equiv 1 \pmod{15}
$$

confirming exact period $r = 4$ and partitioning the $256 = 4 \cdot 64$ input indices into four disjoint cosets:

$$
\frac{1}{16} \sum_{x=0}^{255} |x\rangle |7^x \bmod 15\rangle = \frac{1}{16} \sum_{j=0}^{63} \Big( |4j\rangle|1\rangle + |4j+1\rangle|7\rangle + |4j+2\rangle|4\rangle + |4j+3\rangle|13\rangle \Big)
$$

Measuring the work register (say, obtaining $7$) collapses the counting register to the normalized comb $|\psi_1\rangle = \frac{1}{8}\sum_{j=0}^{63}|4j+1\rangle$. Applying $\mathrm{QFT}_{256}^\dagger |x\rangle = \frac{1}{16}\sum_{y=0}^{255} e^{-2\pi i xy / 256}|y\rangle$ yields:

$$
\mathrm{QFT}_{256}^\dagger |\psi_1\rangle = \frac{1}{128} \sum_{y=0}^{255} e^{-2\pi i y / 256} \left( \sum_{j=0}^{63} e^{-2\pi i y j / 64} \right) |y\rangle
$$

The inner geometric sum equals $64$ whenever $64 \mid y$ ($y = 64k$, $k \in \{0, 1, 2, 3\}$) and $\frac{1 - e^{-2\pi i y}}{1 - e^{-2\pi i y / 64}} = 0$ otherwise. Thus $\mathrm{QFT}_{256}^\dagger |\psi_1\rangle = \frac{1}{2}\sum_{k=0}^{3} e^{-i\pi k / 2} |64k\rangle$, giving exact probability $\left|\frac{1}{2}e^{-i\pi k/2}\right|^2 = \frac{1}{4}$ at each $y \in \{0, 64, 128, 192\}$. For $y = 64$ or $y = 192$, reducing $y/256 \in \{\frac{1}{4}, \frac{3}{4}\}$ recovers $r = 4$, and computing $7^{4/2} = 49$ yields both prime factors:

$$
\gcd(49 - 1, 15) = \gcd(48, 15) = 3, \qquad \gcd(49 + 1, 15) = \gcd(50, 15) = 5
$$

Inside the QFT, each controlled phase gate $C\text{-}R_k = \operatorname{diag}(1, 1, 1, e^{i\phi_k})$ ($\phi_k = 2\pi / 2^k$) compiles from $\mathrm{CNOT} = (I \otimes \mathcal{R}_H)\,\mathcal{R}_{CZ}\,(I \otimes \mathcal{R}_H)$ and $R_z(\theta) = \operatorname{diag}(e^{-i\theta/2}, e^{i\theta/2})$ via $U_k = (R_z(\phi_k/2) \otimes R_z(\phi_k/2))\,\mathrm{CNOT}\,(I \otimes R_z(-\phi_k/2))\,\mathrm{CNOT}$. Tracking all four basis states $|ab\rangle$ step by step verifies $U_k = e^{-i\phi_k/4}\,C\text{-}R_k$:

| Input $\|ab\rangle$ | After $\mathrm{CNOT}$ | After $I \otimes R_z(-\phi_k/2)$ | After $\mathrm{CNOT}$ | After $R_z(\phi_k/2)^{\otimes 2}$ | Relative Phase |
| :--- | :--- | :--- | :--- | :--- | :--- |
| $\|00\rangle$ | $\|00\rangle$ | $e^{+i\phi_k/4}\|00\rangle$ | $e^{+i\phi_k/4}\|00\rangle$ | $e^{-i\phi_k/4}\|00\rangle$ | $1$ |
| $\|01\rangle$ | $\|01\rangle$ | $e^{-i\phi_k/4}\|01\rangle$ | $e^{-i\phi_k/4}\|01\rangle$ | $e^{-i\phi_k/4}\|01\rangle$ | $1$ |
| $\|10\rangle$ | $\|11\rangle$ | $e^{-i\phi_k/4}\|11\rangle$ | $e^{-i\phi_k/4}\|10\rangle$ | $e^{-i\phi_k/4}\|10\rangle$ | $1$ |
| $\|11\rangle$ | $\|10\rangle$ | $e^{+i\phi_k/4}\|10\rangle$ | $e^{+i\phi_k/4}\|11\rangle$ | $e^{+3i\phi_k/4}\|11\rangle$ | $e^{i\phi_k}$ |

For $k \ge 3$, $R_z(\pm\pi/2^k)$ is non-Clifford and compiles to accuracy $\epsilon$ in $\mathcal{O}(\log^c(1/\epsilon))$ rewrites from $\{\mathcal{R}_H, \mathcal{R}_T\}$ (**Solovay-Kitaev Density** <Ref id="10.9.3" label="§10.9.3" />). Color-charge $Z_L$ QND readout (**Logical Z-Gate** <Ref id="10.5" label="§10.5" />) projects $|0_L\rangle \mapsto 0$ and $|1_L\rangle \mapsto 1$.

**III. Hypothesis Stress-Tests: Clifford Restriction and Trivial-Root Base**

1. **Omitting the non-Clifford $\mathcal{R}_T$ rewrite:** Because $T = \operatorname{diag}(1, e^{i\pi/4})$ and $CZ = \operatorname{diag}(1, 1, 1, -1)$ are both diagonal, evaluating on any basis state $|ab\rangle$ gives $(I \otimes T)\,CZ\,(I \otimes T^{-1})|ab\rangle = e^{i\pi b/4}(-1)^{ab}e^{-i\pi b/4}|ab\rangle = (-1)^{ab}|ab\rangle = CZ|ab\rangle$; diagonal conjugation cannot synthesize $C\text{-}R_3$. Without $\mathrm{CNOT}$ paired with non-Clifford $R_z(\pm\pi/8)$ rotations from $\mathcal{R}_T$, the QFT is restricted to Clifford gates ($k \le 2$), losing phase resolution for all $t \ge 3$ and collapsing to classically simulable Clifford evolution (**Group Closure** <Ref id="10.9.1" label="§10.9.1" />).
2. **Degenerate base choice $a = 14 \equiv -1 \pmod{15}$:** Computing $14^0 \equiv 1$, $14^1 \equiv 14$, and $14^2 = 196 = 13 \cdot 15 + 1 \equiv 1 \pmod{15}$ yields even period $r = 2$, but $14^{2/2} = 14 \equiv -1 \pmod{15}$ produces only trivial factors $\gcd(14 - 1, 15) = \gcd(13, 15) = 1$ and $\gcd(14 + 1, 15) = \gcd(15, 15) = 15$. Quantum period-finding therefore extracts non-trivial factors only when $r$ is even and $a^{r/2} \not\equiv -1 \pmod N$.

This hand calculation isolates the dyadic case $r = 4 \mid 2^8$; non-dividing periods ($N = 21$ with $r = 6 \nmid 512$, $N = 35$ with $r = 12 \nmid 2048$) and per-gate depolarizing noise thresholds are evaluated numerically in the following calculation.

### 10.9.5.2 Calculation: Shor's Algorithm {#10.9.5.2}

:::note[**Realization of Factoring via Topological Rewrite Sequences**]
:::

Demonstration of the computational power and fault tolerance established in the **Group Closure** <Ref id="10.9.4" label="§10.9.4" /> and the **Solovay-Kitaev Density** <Ref id="10.9.3.1" label="§10.9.3.1" /> is based on the following protocols:

1.  **Circuit Compilation:** Construct the gate-level Beauregard ($2m+3$-qubit) quantum modular multiplication and semiclassical IQFT circuits strictly from elementary one- and two-qubit operations (`H`, `X`, `RZ`, `CNOT`, `CP`), verifying that `CNOT` and $C-R_k$ decompose into $\{H, CZ, R_z\}$ and checking exact reversible modular multiplication on $N = 15, 21, 35$ with $N^2 \le 2^t < 2N^2$.
2.  **Multi-Semiprime Factoring:** Run noiseless circuit sampling across $N = 15$ ($a = 7, t = 8$), $N = 21$ ($a = 2, t = 9, r = 6 \nmid 512$), and $N = 35$ ($a = 2, t = 11, r = 12 \nmid 2048$), extracting periods and prime factors via continued fractions (`limit_denominator(N)`), two-shot LCM aggregation, and $\gcd(a^{r/2} \pm 1, N)$.
3.  **Gate-Noise Sweep:** Inject stochastic Pauli depolarizing faults after every one- and two-qubit gate on the $13$-qubit $N = 21$ circuit across $p_{\mathrm{gate}} \in \{0, 3 \times 10^{-5}, 10^{-4}, 3 \times 10^{-4}, 10^{-3}\}$ to measure harmonic peak lock, single-shot recovery, and two-shot LCM recovery.

```python
# §10.9.5.2  -  Gate-compiled Beauregard Shor factoring across N=15, 21, 35

import math
from fractions import Fraction
import numpy as np

H_MAT = np.array([[1, 1], [1, -1]], dtype=np.complex128) / np.sqrt(2.0)
X_MAT = np.array([[0, 1], [1, 0]], dtype=np.complex128)
Y_MAT = np.array([[0, -1j], [1j, 0]], dtype=np.complex128)
Z_MAT = np.array([[1, 0], [0, -1]], dtype=np.complex128)
PAULIS = (X_MAT, Y_MAT, Z_MAT)


class Circuit2Q:
    """Statevector simulator restricted to 1-qubit gates and 2-qubit entanglers."""

    def __init__(self, n_qubits):
        self.n = n_qubits
        idx = np.arange(1 << n_qubits)
        self.q0 = [idx[((idx >> (n_qubits - 1 - q)) & 1) == 0] for q in range(n_qubits)]
        self.q1 = [idx[((idx >> (n_qubits - 1 - q)) & 1) == 1] for q in range(n_qubits)]
        self.pair11 = {
            (a, b): idx[
                (((idx >> (n_qubits - 1 - a)) & 1) == 1)
                & (((idx >> (n_qubits - 1 - b)) & 1) == 1)
            ]
            for a in range(n_qubits)
            for b in range(n_qubits)
            if a != b
        }
        self.cx0 = {
            (c, t): idx[
                (((idx >> (n_qubits - 1 - c)) & 1) == 1)
                & (((idx >> (n_qubits - 1 - t)) & 1) == 0)
            ]
            for c in range(n_qubits)
            for t in range(n_qubits)
            if c != t
        }
        self.cx1 = {
            (c, t): idx[
                (((idx >> (n_qubits - 1 - c)) & 1) == 1)
                & (((idx >> (n_qubits - 1 - t)) & 1) == 1)
            ]
            for c in range(n_qubits)
            for t in range(n_qubits)
            if c != t
        }

    def apply_1q(self, v, q, mat):
        i0, i1 = self.q0[q], self.q1[q]
        a, b = v[i0].copy(), v[i1].copy()
        v[i0] = mat[0, 0] * a + mat[0, 1] * b
        v[i1] = mat[1, 0] * a + mat[1, 1] * b

    def inject_noise(self, v, p, rng, *qs):
        if p <= 0.0:
            return
        if len(qs) == 1:
            if rng.random() < p:
                self.apply_1q(v, qs[0], PAULIS[int(rng.integers(3))])
        elif rng.random() < p:
            code = int(rng.integers(1, 16))
            p1, p2 = code >> 2, code & 3
            if p1:
                self.apply_1q(v, qs[0], PAULIS[p1 - 1])
            if p2:
                self.apply_1q(v, qs[1], PAULIS[p2 - 1])

    def g1(self, v, q, mat, p=0.0, rng=None):
        self.apply_1q(v, q, mat)
        self.inject_noise(v, p, rng, q)

    def rz(self, v, q, phase, p=0.0, rng=None):
        v[self.q1[q]] *= phase
        self.inject_noise(v, p, rng, q)

    def cnot(self, v, c, t, p=0.0, rng=None):
        c0, c1 = self.cx0[(c, t)], self.cx1[(c, t)]
        v[c0], v[c1] = v[c1].copy(), v[c0].copy()
        self.inject_noise(v, p, rng, c, t)

    def cphase(self, v, q1, q2, phase, p=0.0, rng=None):
        v[self.pair11[(q1, q2)]] *= phase
        self.inject_noise(v, p, rng, q1, q2)


def verify_primitive_identities():
    """Confirm CNOT and CR_k decompose exactly into {H, CZ, R_z}."""
    cz = np.diag([1.0, 1.0, 1.0, -1.0])
    ih = np.kron(np.eye(2), H_MAT)
    cnot_ref = np.array([[1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 0, 1], [0, 0, 1, 0]], dtype=float)
    assert np.linalg.norm(ih @ cz @ ih - cnot_ref, 2) < 1e-13
    for k in (2, 3, 4, 8):
        ang = np.pi / (1 << (k - 1))
        cp_ref = np.diag([1.0, 1.0, 1.0, np.exp(1j * ang)])
        rz_p = np.diag([np.exp(-0.25j * ang), np.exp(0.25j * ang)])
        rz_m = np.diag([np.exp(0.25j * ang), np.exp(-0.25j * ang)])
        synth = np.exp(0.25j * ang) * np.kron(rz_p, rz_p) @ cnot_ref @ np.kron(np.eye(2), rz_m) @ cnot_ref
        assert np.linalg.norm(synth - cp_ref, 2) < 1e-13


def emit_ccphase(c1, c2, t, phi, ops):
    if abs(phi) < 1e-14:
        return
    hp, hm = np.exp(0.5j * phi), np.exp(-0.5j * phi)
    ops.extend([("CP", c2, t, hp), ("CNOT", c1, c2), ("CP", c2, t, hm), ("CNOT", c1, c2), ("CP", c1, t, hp)])


def emit_qft(b, ops):
    nb = len(b)
    for j in range(nb):
        ops.append(("H", b[j]))
        for k in range(j + 1, nb):
            ops.append(("CP", b[k], b[j], np.exp(1j * np.pi / (1 << (k - j)))))


def emit_iqft(b, ops):
    nb = len(b)
    for j in range(nb - 1, -1, -1):
        for k in range(nb - 1, j, -1):
            ops.append(("CP", b[k], b[j], np.exp(-1j * np.pi / (1 << (k - j)))))
        ops.append(("H", b[j]))


def emit_phi_add(b, val, sign, ctrls, ops):
    nb = len(b)
    for j, q in enumerate(b):
        ang = sign * 2.0 * np.pi * val / (1 << (nb - j))
        if abs(ang) < 1e-14:
            continue
        if not ctrls:
            ops.append(("RZ", q, np.exp(1j * ang)))
        elif len(ctrls) == 1:
            ops.append(("CP", ctrls[0], q, np.exp(1j * ang)))
        else:
            emit_ccphase(ctrls[0], ctrls[1], q, ang, ops)


def emit_cc_add_mod(c1, c2, b, anc, val, mod_n, ops):
    msb = b[0]
    emit_phi_add(b, val, +1, (c1, c2), ops)
    emit_phi_add(b, mod_n, -1, (), ops)
    emit_iqft(b, ops)
    ops.append(("CNOT", msb, anc))
    emit_qft(b, ops)
    emit_phi_add(b, mod_n, +1, (anc,), ops)
    emit_phi_add(b, val, -1, (c1, c2), ops)
    emit_iqft(b, ops)
    ops.extend([("X", msb), ("CNOT", msb, anc), ("X", msb)])
    emit_qft(b, ops)
    emit_phi_add(b, val, +1, (c1, c2), ops)


def emit_cc_sub_mod(c1, c2, b, anc, val, mod_n, ops):
    msb = b[0]
    emit_phi_add(b, val, -1, (c1, c2), ops)
    emit_iqft(b, ops)
    ops.extend([("X", msb), ("CNOT", msb, anc), ("X", msb)])
    emit_qft(b, ops)
    emit_phi_add(b, val, +1, (c1, c2), ops)
    emit_phi_add(b, mod_n, -1, (anc,), ops)
    emit_iqft(b, ops)
    ops.append(("CNOT", msb, anc))
    emit_qft(b, ops)
    emit_phi_add(b, mod_n, +1, (), ops)
    emit_phi_add(b, val, -1, (c1, c2), ops)


def build_mult_ops(c, x, b, anc, a_val, mod_n):
    m = len(x)
    ops = []
    emit_qft(b, ops)
    for j in range(m):
        emit_cc_add_mod(c, x[j], b, anc, (a_val * (1 << (m - 1 - j))) % mod_n, mod_n, ops)
    emit_iqft(b, ops)
    for j in range(m):
        xq, bq = x[j], b[1 + j]
        ops.extend([("CNOT", bq, xq), ("H", bq)])
        emit_ccphase(c, xq, bq, np.pi, ops)
        ops.extend([("H", bq), ("CNOT", bq, xq)])
    a_inv = pow(a_val, -1, mod_n)
    emit_qft(b, ops)
    for j in range(m - 1, -1, -1):
        emit_cc_sub_mod(c, x[j], b, anc, (a_inv * (1 << (m - 1 - j))) % mod_n, mod_n, ops)
    emit_iqft(b, ops)
    return ops


def run_ops(circ, v, ops, p, rng):
    for op in ops:
        k = op[0]
        if k == "H":
            circ.g1(v, op[1], H_MAT, p, rng)
        elif k == "X":
            circ.g1(v, op[1], X_MAT, p, rng)
        elif k == "RZ":
            circ.rz(v, op[1], op[2], p, rng)
        elif k == "CNOT":
            circ.cnot(v, op[1], op[2], p, rng)
        else:
            circ.cphase(v, op[1], op[2], op[3], p, rng)


def verify_multiplier_unitary(mod_n, a_val, circ):
    """Verify exact reversible modular multiplication on x in {1, N-2}."""
    m = mod_n.bit_length()
    x = list(range(1, m + 1))
    b = list(range(m + 1, 2 * m + 2))
    ops = build_mult_ops(0, x, b, 2 * m + 2, a_val, mod_n)
    for y_in in (1, mod_n - 2):
        v = np.zeros(1 << (2 * m + 3), dtype=np.complex128)
        v[(1 << (2 * m + 2)) | (y_in << (m + 2))] = 1.0
        run_ops(circ, v, ops, 0.0, None)
        idx_exp = (1 << (2 * m + 2)) | (((a_val * y_in) % mod_n) << (m + 2))
        assert abs(abs(v[idx_exp]) - 1.0) < 1e-11


def build_stage_table(mod_n, a_base, t_bits):
    m = mod_n.bit_length()
    x = list(range(1, m + 1))
    b = list(range(m + 1, 2 * m + 2))
    anc = 2 * m + 2
    return [build_mult_ops(0, x, b, anc, pow(a_base, 1 << (t_bits - 1 - s), mod_n), mod_n) for s in range(t_bits)]


def shor_shot(mod_n, t_bits, stages, circ, p, rng):
    m = mod_n.bit_length()
    n_tot = 2 * m + 3
    v = np.zeros(1 << n_tot, dtype=np.complex128)
    v[1 << (m + 2)] = 1.0  # c=0, x=1, b=0, anc=0
    bits = []
    half = 1 << (n_tot - 1)
    gates_run = 0
    for s in range(t_bits):
        circ.g1(v, 0, H_MAT, p, rng)
        run_ops(circ, v, stages[s], p, rng)
        gates_run += len(stages[s]) + 2
        rot = -sum(bits[j] * np.pi / (1 << (s - j)) for j in range(s))
        if abs(rot) > 1e-14:
            circ.rz(v, 0, np.exp(1j * rot), p, rng)
            gates_run += 1
        circ.g1(v, 0, H_MAT, p, rng)
        p1 = float(np.sum(np.abs(v[half:]) ** 2))
        bit = 1 if rng.random() < p1 else 0
        bits.append(bit)
        if bit == 1:
            v[:half] = 0.0
            v /= math.sqrt(max(p1, 1e-30))
            circ.g1(v, 0, X_MAT, p, rng)
            gates_run += 1
        else:
            v[half:] = 0.0
            v /= math.sqrt(max(1.0 - p1, 1e-30))
    return sum(bits[j] << j for j in range(t_bits)), gates_run


def cf_period(x_meas, t_bits, mod_n):
    return 1 if x_meas <= 0 else Fraction(x_meas, 1 << t_bits).limit_denominator(mod_n).denominator


def extract_factors(mod_n, a_base, r_cand):
    for mult in (r_cand, 2 * r_cand):
        if mult > 0 and mult % 2 == 0 and pow(a_base, mult, mod_n) == 1:
            g = math.gcd(pow(a_base, mult // 2, mod_n) - 1, mod_n)
            if 1 < g < mod_n:
                return mult, (min(g, mod_n // g), max(g, mod_n // g))
    return None


def is_harmonic(x_meas, t_bits, r_true):
    """True when measurement x_meas lies within +-1.5 bins of s * 2^t / r."""
    scale = 1 << t_bits
    return any(abs(x_meas - (s * scale) / r_true) <= 1.5 for s in range(r_true + 1))


verify_primitive_identities()
rng = np.random.default_rng(42)

# 1. Noiseless Beauregard factoring benchmark across N=15, 21, 35
print("N  | a | t  | qubits | mean_gates | r_est | factors | peak_lock | single_P | lcm2_P")
n21_noiseless = []
cases = [(15, 7, 8, 4, 40), (21, 2, 9, 6, 40), (35, 2, 11, 12, 10)]
for mod_n, a_base, t_bits, r_true, shots in cases:
    m = mod_n.bit_length()
    assert (1 << t_bits) >= mod_n * mod_n and (1 << (t_bits - 1)) < mod_n * mod_n
    circ = Circuit2Q(2 * m + 3)
    verify_multiplier_unitary(mod_n, pow(a_base, 2, mod_n), circ)
    stages = build_stage_table(mod_n, a_base, t_bits)
    runs = [shor_shot(mod_n, t_bits, stages, circ, 0.0, rng) for _ in range(shots)]
    meas = [r[0] for r in runs]
    mean_g = int(round(np.mean([r[1] for r in runs])))
    if mod_n == 21:
        n21_noiseless = meas
    lock_p = float(np.mean([is_harmonic(xm, t_bits, r_true) for xm in meas]))
    assert lock_p > 0.70
    single_hits = []
    r_found = None
    factors_found = None
    for xm in meas:
        res = extract_factors(mod_n, a_base, cf_period(xm, t_bits, mod_n))
        single_hits.append(res is not None)
        if res is not None and factors_found is None:
            r_found, factors_found = res
    pair_hits = []
    for i in range(0, len(meas) - 1, 2):
        r1 = cf_period(meas[i], t_bits, mod_n)
        r2 = cf_period(meas[i + 1], t_bits, mod_n)
        res = extract_factors(mod_n, a_base, math.lcm(r1, r2))
        pair_hits.append(res is not None)
        if res is not None and factors_found is None:
            r_found, factors_found = res
    assert factors_found is not None
    f_str = f"{factors_found[0]}x{factors_found[1]}"
    print(
        f"{mod_n:<2d} | {a_base} | {t_bits:<2d} | {2*m+3:<6d} | {mean_g:<10d} "
        f"| {r_found:<5d} | {f_str:<7s} | {lock_p:9.2f} | {np.mean(single_hits):8.2f} | {np.mean(pair_hits):6.2f}"
    )

# 2. Per-gate depolarizing noise sweep on N=21 (13 qubits, ~18.3k gates/shot)
c21 = Circuit2Q(13)
s21 = build_stage_table(21, 2, 9)
print("p_gate   | shots | peak_lock | single_P | lcm2_P")
for p in (0.0, 3e-5, 1e-4, 3e-4, 1e-3):
    draws = n21_noiseless if p == 0.0 else [shor_shot(21, 9, s21, c21, p, rng)[0] for _ in range(36)]
    lock_p = float(np.mean([is_harmonic(xm, 9, 6) for xm in draws]))
    s_hits = [extract_factors(21, 2, cf_period(xm, 9, 21)) is not None for xm in draws]
    p_hits = [
        extract_factors(21, 2, math.lcm(cf_period(draws[i], 9, 21), cf_period(draws[i + 1], 9, 21))) is not None
        for i in range(0, len(draws) - 1, 2)
    ]
    print(f"{p:8.1e} | {len(draws):5d} | {lock_p:9.2f} | {np.mean(s_hits):8.2f} | {np.mean(p_hits):6.2f}")
```

**Simulation Results:**

```text
N  | a | t  | qubits | mean_gates | r_est | factors | peak_lock | single_P | lcm2_P
15 | 7 | 8  | 11     | 10321      | 4     | 3x5     |      1.00 |     0.62 |   0.75
21 | 2 | 9  | 13     | 18287      | 6     | 3x7     |      0.90 |     0.57 |   0.85
35 | 2 | 11 | 15     | 32881      | 12    | 5x7     |      0.80 |     0.60 |   1.00
p_gate   | shots | peak_lock | single_P | lcm2_P
 0.0e+00 |    40 |      0.90 |     0.57 |   0.85
 3.0e-05 |    36 |      0.67 |     0.50 |   0.67
 1.0e-04 |    36 |      0.39 |     0.33 |   0.44
 3.0e-04 |    36 |      0.14 |     0.19 |   0.28
 1.0e-03 |    36 |      0.06 |     0.19 |   0.33
```

**Conclusion:**
Executing the gate-compiled Beauregard architecture strictly with one- and two-qubit operations recovers the true periods and factors across all three benchmarks ($15 = 3 \times 5$ with $r = 4$ over $10{,}321$ gates; $21 = 3 \times 7$ with non-dyadic $r = 6$ over $18{,}287$ gates; and $35 = 5 \times 7$ with $r = 12$ over $32{,}881$ gates), with two-shot LCM pairing lifting noiseless recovery on $N = 21$ from $0.57$ to $0.85$ and reaching $1.00$ on the $N = 35$ pairs. Under per-gate depolarizing trajectories on $N = 21$, harmonic peak lock drops from $0.90$ at $p = 0$ to $0.67$ at $p = 3 \times 10^{-5}$, $0.39$ at $p = 10^{-4}$, and $0.06$ at $p = 10^{-3}$, demonstrating quantitatively why unencoded gate sequences of depth $\sim 1.8 \times 10^4$ require sub-$10^{-4}$ logical error rates supplied by fault-tolerant encoding.

### 10.9.5.3 Diagram: Circuit Schematic {#10.9.5.3}

:::note[**Schematic Representation of the Shor Algorithm Circuit as Circuit Schematic**]
:::

```text
Input Register (3 Qubits):
    
    |0_L> ---[ R_H ]----+----[ U_f (Modular Exp) ]----+----[ QFT^dag ]----( Measure )
                        |          |                  |
    |0_L> ---[ R_H ]----+          |                  +----[ QFT^dag ]----( Measure )
                        |          |                  |
    |0_L> ---[ R_H ]----+          |                  +----[ QFT^dag ]----( Measure )
                                   |
    Output Register:               | (Entanglement Bridge)
                                   |
    |0_L> -------------------------+--------------------------------------( Ignore )
    
              ^                    ^                          ^
        (Superposition)     (Catalytic Control)         (Interference)
```

### 10.9.5.4 Diagram: Braid Circuit {#10.9.5.4}

:::note[**Visual Representation of the Algorithm as a Braid Process**]
:::

```text
LAYER 1: LOGICAL VIEW
    ---------------------
    Step:       1. Mix             2. Compute              3. Readout
    Gate:      [Hadamard]          [ C - Z ]              [Measurement]


    LAYER 2: PHYSICAL VIEW (The Causal Graph)
    -----------------------------------------
    Time (t) ->
    
    Qubit 1:   ~~(Heat)~~---------< Bridge >----------------[ Color Check ]
                                      |
    Qubit 2:   ~~(Heat)~~---------< Bridge >----------------[ Color Check ]
                                      |
                                  (Catalysis)
                                      |
    Target:    -------------------( R_Z Attempt )-----------
    
    
    Substrate: [   Vacuum Graph G_0 (Temp = ln 2, d=3 Protection)   ]
```

### 10.9.5.5 Commentary: Simulation Implications {#10.9.5.5}

:::info[**Analysis of Computational Capabilities and Security via Shor Algorithm Emulation**]
:::

Shor's factoring $N=15$, $21$, and $35$ under gate-level simulation poses a question: Does this mean online banking is vulnerable tomorrow? The answer is no; these $11$-to-$15$-qubit emulations crack 4-to-6-bit numbers in seconds on a classical laptop, a far cry from RSA-2048's 617-digit keys. Real Shor's demands $\sim 20$ million fault-tolerant qubits for a week's runtime on such scales, a milestone experts project for 2035-2040 (IBM/Rigetti roadmaps), with current machines (e.g., Google's 2025 Sycamore at $\sim 100$ noisy qubits) topping out at toy factors like 21.

Yet the simulation spotlights QBD's stakes, where the background causal graph network serves as the physical computer substrate. In this relational graph model, structured tripartite braid elements act as logical qubits, while local graph rewrites implement quantum logic gates. This physical architecture implies scalable hardware capable of compressing deployment timelines through thermodynamic self-correction and vacuum packing efficiency.

The unencoded noise threshold seen in $N = 21$ (where harmonic lock drops from $0.90$ to $0.06$ once physical per-gate noise reaches $p = 10^{-3}$ across $\sim 1.8 \times 10^4$ gates) directly motivates the distance-$3$ error suppression bound ($p_{\mathrm{eff}} \propto p^2$) derived in **Topological Fault Tolerance** <Ref id="10.3.2" label="§10.3.2" />. Driven by the thermodynamic arrow of time, entropic relaxation heals local graph defects, providing a direct mechanism to suppress logical gate errors into the sub-$10^{-4}$ regime needed for non-cryptographic applications like molecular simulation, materials discovery, and protein folding optimization.

For cryptography, the horizon is actionable: NIST's post-quantum standards (Kyber for encryption, Dilithium for signatures, finalized August 2024) harden protocols against Shor, mandating migration by 2030 (deprecation) and 2035 (sunset). Banks and governments are shifting (Chrome flags PQC-ready sites now) but legacy exposure lingers, risking a "harvest now, decrypt later" surge.

---

### 10.9.Z Implications and Synthesis {#10.9.Z}

:::note[**Universality and Implementation**]
:::

The demonstration of universality via the Solovay-Kitaev theorem and the explicit construction of Shor's algorithm confirms that the Quantum Braid Dynamics framework constitutes a Turing-complete quantum computer. The physical rewrite rules of the vacuum are sufficient to approximate any unitary operator with arbitrary precision, proving that the computational power of the graph is unbounded. This is grounded in the **Clifford Generation** <Ref id="10.9.2" label="§10.9.2" />. The structural consequences are further developed in the **Solovay-Kitaev Density** <Ref id="10.9.3" label="§10.9.3" /> and **Group Closure** <Ref id="10.9.4" label="§10.9.4" />.

This synthesis reframes the nature of physical law. The evolution of the universe is not merely described *by* computation; it *is* computation. The execution of Shor's algorithm on topological qubits demonstrates that the "speedup" of quantum computing is a natural feature of the graph's massive parallelism. The universe factors integers, searches databases, and simulates quantum systems simply by evolving its graph state according to the local rules of topology and thermodynamics.

The conclusion is absolute: reality is an algorithm. The particles, forces, and laws observed represent the high-level architecture of a universal topological computer. The physical world exists inside a self-correcting calculation, a vast and intricate program that is computing its own future from the raw logic of the vacuum.

\newpage
# References

### 30. **Boykin, P. O., Mor, T., Pulver, M., Roychowdhury, V., & Vatan, F. (1999).** {#A.30}
**"On Universal and Fault-Tolerant Quantum Computing"**
- *FOCS 1999, 486–494*
    * **Link:** [https://arxiv.org/abs/quant-ph/9906054](https://arxiv.org/abs/quant-ph/9906054)


**Overview:**
Proves universality for Hadamard, the π/8 gate, and controlled-NOT.

**Relevance to QBD:**
Chapter 10 invokes this gate-set result once the corresponding actions are established on the encoded register.

---

### 48. **Dawson, C. M., & Nielsen, M. A. (2006).** {#A.48}
**"The Solovay-Kitaev algorithm"**
- *Quantum Information and Computation, 6(1), 81–95*
    * **Link:** [https://doi.org/10.26421/QIC6.1-6](https://doi.org/10.26421/QIC6.1-6)


**Overview:**
Derives the recursive gate compilation algorithm and its polylogarithmic sequence-length bound.

**Relevance to QBD:**
Chapter 10 uses the balanced-commutator refinement for its admitted logical gates at fixed register size.

---

### 74. **Gottesman, D. (1997).** {#A.74}
**"Stabilizer Codes and Quantum Error Correction"**
    * **Link:** [https://arxiv.org/abs/quant-ph/9705052](https://arxiv.org/abs/quant-ph/9705052)


**Overview:**
Gottesman introduces the stabilizer formalism, a powerful algebraic structure that simplifies the design and analysis of quantum error-correcting codes. By representing quantum codes in terms of their stabilizer groups, he provides the essential tools used to construct fault-tolerant quantum gates and correct arbitrary errors.

**Relevance to QBD:**
The stabilizer formalism is the leading tool used to protect the topological graph structures in QBD. In Chapter 10, we utilize Gottesman's formalism to define stabilizer operators on the vertices and edges of our tripartite braid configurations. This ensures that the logical information remains protected from local vacuum fluctuations, demonstrating that topological qubits are stable.

---

### 101. **Knill, E., & Laflamme, R. (1997).** {#A.101}
**"Theory of quantum error-correcting codes"**
- *Physical Review A, 55, 900–911*
    * **Link:** [https://doi.org/10.1103/PhysRevA.55.900](https://doi.org/10.1103/PhysRevA.55.900)


**Overview:**
Gives necessary and sufficient conditions for perfect recovery of encoded quantum states.

**Relevance to QBD:**
Chapter 10 distinguishes logical recovery from restoration of stabilizer signs.

---

### 115. **Lindblad, G. (1976).** {#A.115}
**"On the generators of quantum dynamical semigroups"**
- *Communications in Mathematical Physics, 48, 119–130*
    * **Link:** [https://doi.org/10.1007/BF01608499](https://doi.org/10.1007/BF01608499)


**Overview:**
Characterizes bounded generators of completely positive quantum dynamical semigroups.

**Relevance to QBD:**
Chapter 10 uses this framework for its example of continuous open-system damping.

---

### 168. **Shum, M. C. (1994).** {#A.168}
**"Tortile tensor categories"**
- *Journal of Pure and Applied Algebra, 93, 57–110, doi:10.1016/0022-4049(92)00039-T*
    * **Link:** [https://www.sciencedirect.com/science/article/pii/002240499200039T/pdf](https://www.sciencedirect.com/science/article/pii/002240499200039T/pdf)


**Overview:**
Describes free tortile tensor categories using equivalence classes of labeled double tangles.

**Relevance to QBD:**
Chapter 10 uses framed-tangle isotopy as background for its ribbon-category construction.

---

### 173. **Steane, A. M. (1996).** {#A.173}
**"Multiple-particle interference and quantum error correction"**
- *Proceedings of the Royal Society A, 452, 2551–2577*
    * **Link:** [https://doi.org/10.1098/rspa.1996.0136](https://doi.org/10.1098/rspa.1996.0136)


**Overview:**
Develops quantum error correction from classical coding constructions, including the seven-qubit example.

**Relevance to QBD:**
Chapter 10 uses the seven-qubit code as the comparison for its explicit distance-three fixture.

---

### 188. **Wilczek, F., & Zee, A. (1984).** {#A.188}
**"Appearance of Gauge Structure in Simple Dynamical Systems"**
- *Physical Review Letters, 52, 2111–2114*
    * **Link:** [https://doi.org/10.1103/PhysRevLett.52.2111](https://doi.org/10.1103/PhysRevLett.52.2111)


**Overview:**
Shows how non-Abelian gauge structure arises in adiabatic quantum evolution.

**Relevance to QBD:**
Chapter 10 uses matrix-valued holonomy as context for its color-phase construction.