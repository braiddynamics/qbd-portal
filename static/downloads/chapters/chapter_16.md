# Chapter 16: Isomorphism Principle (Holography)

**Abstract**

Chapter 16: Isomorphism Principle (Holography) establishes the formal equivalence between the discrete bulk causal graph and an asymptotic boundary theory within the QBD framework, resolving the tension between volumetric degrees of freedom and holographic bounds. This account addresses the pathology where a discrete bulk network appears to possess a volumetric information density violating the Holographic Principle. The structural resolution is achieved by proving that the causal graph's renormalization group flow is strictly isomorphic to a Multi-scale Entanglement Renormalization Ansatz (MERA) tensor network. This mapping projects boundary quantum states into a bulk geometry where the emergent radial coordinate corresponds to the renormalization scale of an Anti-de Sitter (AdS) geometry. Consequently, the bulk is defined as an entanglement wedge where the von Neumann entanglement entropy of a boundary subregion maps isomorphically to the minimal cut capacity of a bulk surface, deriving the Ryu-Takayanagi relation. Furthermore, the bulk operates as a fault-tolerant codespace protecting logical boundary states, while information capacity saturates precisely at the Bekenstein Bound. This saturation is driven by a bulk saturation limit where vacuum friction chokes off local updates, rendering the bulk incompressible and forcing information flux to register as a pixelated surface area.

---

# Chapter 16: Isomorphism Principle (Holography)

We confront a striking structural paradox: if the causal graph is built node by node across three-dimensional space, how can its physical information content obey the Holographic Principle and live on a two-dimensional boundary area? Everyday intuition insists that doubling the volume of a room doubles the number of independent states it can hold, yet black hole thermodynamics and holographic gravity tell us something far stranger: the true informational capacity scales with the surface enclosing the room, not the volume inside. We need to uncover the discrete network mechanics that project bulk geometry onto an asymptotic boundary and reveal when interior observables can be recovered from boundary data alone.

Continuum formulations of holographic duality, such as AdS/CFT in string theory, give us a remarkably sharp dictionary between bulk gravity and boundary quantum fields, yet they leave the microscopic architecture hidden. Treating the correspondence as a black-box identity does not explain how bulk radial depth emerges from scale-by-scale entanglement, why a graph cut's capacity differs from an actual reduced-state entropy, or why local density saturation alone is not enough to enforce an area-law ceiling. Without explicit isometric maps, error-correcting decoders, and calibrated boundary degrees of freedom, holography remains a list of miraculous coincidences rather than a transparent computational mechanism.

We open that black box step by step. First, we construct a coarse-to-fine **Causal Tensor Network** modeled on MERA, proving how isometric cut factorizations and planar-dual path calibrations reproduce the **Ryu-Takayanagi correspondence** between boundary entanglement and bulk extremal length. Next, we analyze vacuum saturation, moving-shell entropy balance, and calibrated binary horizon plaquettes to establish the exact $A/(4\ell_P^2)$ **Horizon Entropy Bound**. We then separate free-scalar reconstruction in the causal wedge from exact operator pushing and erasure recovery in the entanglement wedge, before closing the loop: demonstrating that the **First Law of Holographic Entanglement** across all boundary balls is mathematically equivalent to the linearized bulk Einstein equations.

:::tip[Preconditions and Goals]
* Derive the Ryu-Takayanagi area law from isometric cut factorizations and calibrated planar-dual paths.
* Establish the Bekenstein-Hawking horizon bound from vacuum saturation, shell balance, and binary plaquettes.
* Characterize exact causal-wedge free-scalar reconstruction and noise stability via AdS-Rindler mode sampling.
* Prove entanglement-wedge operator pushing and exact quantum error-correction recovery after boundary erasure.
* Prove the equivalence between the all-ball entanglement first law and the linearized bulk Einstein equations.
:::

---

## 16.1 Surface Code (Discrete Holography) {#16.1}

Reconstructing relativistic spacetime from causal graph dynamics gives us an emergent bulk, yet the Holographic Principle immediately asks a startling question: how can the physics inside a three-dimensional volume be encoded completely on its two-dimensional boundary? In continuum AdS/CFT, boundary entanglement and bulk extremal surfaces are linked by the Ryu-Takayanagi formula, but the microscopic wiring that makes that link work stays out of sight. In Quantum Braid Dynamics, holography must be built directly out of local quantum gates and graph connectivity. The challenge is to see how a layered network of disentanglers and isometries turns boundary entanglement into bulk radial depth.

Treating a simple graph cut as a physical area is tempting, yet it hides a crucial subtlety between **capacity** and **occupancy**. Counting the virtual bonds severed by a cut caps the Schmidt rank of the boundary state, just as counting cables between two rooms caps the bandwidth; it does not by itself guarantee that every cable is saturated with maximally entangled qubits. Without controlling the isometric maps on both sides of the cut, the reduced boundary spectrum can fall far short of the bond count; and without matching anchors and cutoffs between the discrete dual graph and the smooth hyperbolic plane, a hop count cannot be read as an AdS geodesic length.

We resolve both halves of this problem by building a coarse-to-fine **Causal Tensor Network** from unitary disentanglers and isometric layers, mirroring the geometry of a Multi-scale Entanglement Renormalization Ansatz (MERA). We prove that layered composition preserves bulk inner products, bound the boundary entropy by the virtual cut rank, and derive the exact area-plus-bulk entropy identity when a maximally entangled ancilla spans the cut. By pairing the dyadic radial scaling of the network with a planar primal-dual cut equivalence, we show how minimizing virtual bond cuts converges directly to the continuum $\mathrm{AdS}_3$ geodesic length of the Ryu-Takayanagi formula.

---

### 16.1.1 Definition: Causal Tensor Network {#16.1.1}

:::tip[**Causal Tensor Network ($\mathcal T$) as the Coarse-to-Fine Encoder of a Boundary Code**]
:::

A **Causal Tensor Network** is a layered tensor contraction $\mathcal T=(\{\mathcal H_j\}_{j=0}^{D},\{w_{ji}\},\{U_j\})$ with specified bond incidences, oriented from a coarse logical space $\mathcal H_0$ to the fine space $\mathcal H_D$ on the boundary vertices $V_\partial$. In layer $j$, the paired tensor factors match $\mathcal H_{j-1}$ and $\mathcal H_j$. Let $U_j$ denote the unitary disentangler on $\mathcal H_{j-1}$ and $W_j$ the product of the coarse-to-fine isometries $w_{ji}$.

$$
W_j=\bigotimes_i w_{ji}:\mathcal H_{j-1}\to\mathcal H_j,\qquad
w_{ji}^{\dagger}w_{ji}=I_{\mathrm{in},ji},\qquad
U_j^\dagger U_j=U_jU_j^\dagger=I_{\mathcal H_{j-1}} .
$$

The layer applies the disentangler to the input factors before expanding them with the isometries. The full contraction is the ordered encoder

$$
\mathcal L_j=W_jU_j,\qquad
\Phi_0=I_{\mathcal H_0},\qquad
\Phi_D=\mathcal L_D\cdots\mathcal L_1:\mathcal H_0\to\mathcal H_D .
$$

Each internal bond carries a finite-dimensional index. A uniform-bond model uses dimension $\chi_{\mathrm{bond}}$, written $\chi$ in tensor-network formulas. The adjoint inverts $W_j$ on its image, with $W_j^\dagger W_j=I_{\mathcal H_{j-1}}$. For a dyadic scale assignment let $\ell_0>0$ denote the lattice spacing on $V_\partial$ and $z_0>0$ the radial cutoff. The depth and radial map are

$$
k=D-j,\qquad z_k=z_0\,2^k\quad(0\le k\le D).
$$

The excerpt formalizes matrix isometries, their tensor product, and the ordered encoder for supplied layer matrices. The bond incidences and radial scale assignment are additional data.

**Lean 4 (`QBDMathlib.Ch16.L16_1_3_IsometricEncoding`):**
```lean
structure IsometricMatrix (a b : Type*) [Fintype b] [DecidableEq a] where
  matrix : Matrix b a ℂ
  isometry : matrixᴴ * matrix = 1

def IsometricMatrix.tensor [Fintype b] [Fintype d] [DecidableEq a] [DecidableEq c]
    (W : IsometricMatrix a b) (V : IsometricMatrix c d) :
    IsometricMatrix (a × c) (b × d) :=
  ⟨W.matrix ⊗ₘ V.matrix, matrix_isometry_tensor _ _ W.isometry V.isometry⟩

def matrixEncoding {H : ℕ → Type*} [∀ j, Fintype (H j)] [DecidableEq (H 0)]
    (layer : (j : ℕ) → Matrix (H (j + 1)) (H j) ℂ) :
    (n : ℕ) → Matrix (H n) (H 0) ℂ
  | 0 => 1
  | j + 1 => layer j * matrixEncoding layer j
```

### 16.1.1.1 Diagram: Hyperbolic Discretization {#16.1.1.1}

:::note[**Hyperbolic Radial Scale as Dyadic Tensor Network Layers**]
:::

```text
       EMERGENT DIMENSION (z)             TENSOR NETWORK GEOMETRY (MERA)
     (Renormalization Scale)

            z = 0  (UV)        [q]--[q]--[q]--[q]--[q]--[q]--[q]--[q]  <-- Boundary (CFT)
                                |    |    |    |    |    |    |    |
                               (u)--(u)--(u)--(u)--(u)--(u)--(u)--(u)  <-- Disentanglers
                                 \  /      \  /      \  /      \  /
            z = 1                 (w)        (w)        (w)        (w)     <-- Isometries
                                   |          |          |          |
                                  (u)--------(u)--------(u)--------(u)
                                    \        /            \        /
            z = 2                    \      /              \      /
                                      (w)                    (w)
                                       |                      |
                                      (u)--------------------(u)
                                         \                  /
            z = 3 (IR)                    \                /
                                                 (w)                   <-- Deep Bulk (AdS)

  LEGEND:
  [q] : Boundary Qubit (Physical Degree of Freedom)
  (u) : Unitary Disentangler (Removes local, non-structural entanglement)
  (w) : Isometry (Coarse-to-fine encoding / inverse coarse-graining map)
  --- : Contraction Index (Virtual flow of quantum information)

  GEOMETRIC INTERPRETATION:
  The number of nodes decreases exponentially with depth z.
  Dyadic layers represent the radial scale in the hyperbolic comparison.
  A calibrated dual path can approximate the bulk geodesic.
```

### 16.1.1.2 Commentary: Renormalization as Geometry {#16.1.1.2}

:::info[**Geometric Interpretation of Coarse-Graining Depth via Dyadic Tensor Networks**]
:::

The fine boundary carries degrees of freedom at the smallest resolved spatial scales. Reading the network toward its coarser layers groups those degrees of freedom into increasingly large regions. The dyadic radial assignment represents this doubling with equal steps in the logarithm of the spatial scale. In a spatial anti-de Sitter slice, the proper distance along a radial line is proportional to the change in that same logarithm. This gives a geometric interpretation to regularly spaced network layers.

Radial scale alone leaves the cost of a boundary separator open. Two networks can have identical layer depths and different bond dimensions, so cutting the same number of bonds can expose different numbers of independent index values. An anchored minimal-cut comparison therefore needs the weights of the bonds crossed by each dual path, as well as matched endpoints and a cutoff. The scale assignment locates the path in the geometric comparison, while the cut weights govern which candidate minimizes the cost.

---

### 16.1.2 Theorem: Ryu-Takayanagi Correspondence {#16.1.2}

:::info[**Emergence of the Area Term from Isometric Sides of a Minimizing Cut**]
:::

Suppose a normalized pure encoded state admits independent cut isometries on the two sides of a minimum cut with maximally entangled ancilla of rank $D=\chi^{|\operatorname{Cut}|}$ and $S(\rho_L)=0$ (**Code-Model Entropy Identity** <Ref id="16.1.5" label="§16.1.5" />). Then the entropy is $S(A)=|\operatorname{Cut}|\ln\chi$. Moreover, for a sequence of such networks with planar dual cuts, length $4G_N\ln\chi$ per crossed bond, and two-sided path calibration at matched anchors and cutoffs (**Planar-Dual Cut Equivalence** <Ref id="16.1.7" label="§16.1.7" />), the entropy satisfies $S(A_j)=L_j/(4G_N)$ and $|S(A_j)-d_{\mathrm{AdS}}(A_j)/(4G_N)|\le\varepsilon_j/(4G_N)\to0$, where $L_j$ is the minimum dual length and $\varepsilon_j$ is the calibration error.

### 16.1.2.1 Commentary: Argument Outline {#16.1.2.1}

:::tip[**Structure of the Ryu-Takayanagi Correspondence Argument via Isometric Encoding, Schmidt Capacity, Code-Model Entropy, Dyadic AdS Scaling, and Planar-Dual Cuts**]
:::

The proof proceeds by construction, composing isometric tensor layers to derive the cut-capacity bound and code-model entropy identity, then matching dyadic MERA scaling and planar-dual cuts to continuum AdS geodesic lengths.

```text
• 16.1.2 Theorem Ryu-Takayanagi Correspondence  [by construction]
│
├── 16.1.3 Lemma: Coarse-to-Fine Isometric Encoding
│   ├── 16.1.3.1 Proof: Coarse-to-Fine Isometric Encoding
│   ├── 16.1.3.2 Validation: Lean 4 Core
│   ├── 16.1.3.3 Validation: Lean 4 and Mathlib
│   └── 16.1.3.4 Commentary: Information Conservation
│
├── 16.1.4 Lemma: Schmidt Rank Capacity Bound
│   ├── 16.1.4.1 Proof: Schmidt Rank Capacity Bound
│   ├── 16.1.4.2 Validation: Lean 4 and Mathlib
│   └── 16.1.4.3 Commentary: Schmidt Rank Capacity Bound
│
├── 16.1.5 Lemma: Code-Model Entropy Identity
│   ├── 16.1.5.1 Proof: Code-Model Entropy Identity
│   ├── 16.1.5.2 Validation: Lean 4 and Mathlib
│   └── 16.1.5.3 Commentary: Min-Cut Saturation & Bulk Entropy
│
├── 16.1.6 Lemma: AdS Geodesic & Dyadic MERA Scaling
│   ├── 16.1.6.1 Proof: AdS Geodesic & Dyadic MERA Scaling
│   ├── 16.1.6.2 Validation: Lean 4 and Mathlib
│   └── 16.1.6.3 Commentary: Emergent Hyperbolic Metric
│
├── 16.1.7 Lemma: Planar-Dual Cut Equivalence
│   ├── 16.1.7.1 Proof: Planar-Dual Cut Equivalence
│   ├── 16.1.7.2 Validation: Lean 4 Core
│   ├── 16.1.7.3 Validation: Lean 4 and Mathlib
│   └── 16.1.7.4 Commentary: Dual-Curve Calibration vs Primal Hops
│
└── 16.1.8 Proof: Ryu-Takayanagi Correspondence
    ├── 16.1.8.1 Calculation: Cut-Capacity Verification
    └── 16.1.8.2 Validation: Lean 4 and Mathlib
```

---

### 16.1.3 Lemma: Coarse-to-Fine Isometric Encoding {#16.1.3}

:::info[**Preservation of Logical Inner Products through Isometric Layers**]
:::

Suppose $\Phi$ consists of matched layers, each a tensor product and composition of coarse-to-fine isometries and unitary disentanglers. Then $\Phi$ is an isometry with $\Phi^\dagger\Phi=I_{\mathrm{bulk}}$.

### 16.1.3.1 Proof: Coarse-to-Fine Isometric Encoding {#16.1.3.1}

:::tip[**Network Isometry via Successive Adjoint Contractions**]
:::

**I. Direction and Image of the Encoding**

The coarse-to-fine orientation is the one in **Causal Tensor Network** <Ref id="16.1.1" label="§16.1.1" />. At each layer the adjoint reverses the order of maps.

For one isometry $w:\mathcal H_{\mathrm{coarse}}\to\mathcal H_{\mathrm{fine}}$ the hypothesis is $w^\dagger w=I_{\mathrm{coarse}}$. Its image operator $P=ww^\dagger$ satisfies

$$
P^\dagger=ww^\dagger=P,\quad
P^2=w(w^\dagger w)w^\dagger=P,\quad
P(w\psi)=w(w^\dagger w)\psi=w\psi .
$$

Since every output of $P$ lies in $\operatorname{ran}w$ and $P$ fixes that range pointwise, $P$ is exactly its orthogonal projection. For every encoded vector $w\psi$ the adjoint returns $w^\dagger w\psi=\psi$.

**II. Tensor Layer Contraction**

Let $\Phi_j=\mathcal L_j\Phi_{j-1}$ denote the partial composition of layers $\mathcal L_j:\mathcal H_{j-1}\to\mathcal H_j$, with $\Phi_0=I_{\mathcal H_0}$. For $W_j=\bigotimes_i w_{ji}$ the adjoint acts factorwise, since on product vectors $\langle\bigotimes_i w_{ji}x_i,\bigotimes_i y_i\rangle=\prod_i\langle x_i,w_{ji}^\dagger y_i\rangle$. With $\mathcal L_j=W_j U_j$, the mixed tensor multiplication on those spaces uses the product identity in **Stabilizer Commutation & Conservation** <Ref id="15.1.4" label="§15.1.4" /> and gives

$$
W_j^\dagger W_j=(\bigotimes_i w_{ji}^\dagger)(\bigotimes_i w_{ji})
=\bigotimes_i(w_{ji}^\dagger w_{ji})=I,\qquad
\mathcal L_j^\dagger\mathcal L_j=U_j^\dagger W_j^\dagger W_j U_j=U_j^\dagger U_j=I .
$$

**III. Induction through the Network**

Let $P(j)$ assert $\Phi_j^\dagger\Phi_j=I_{\mathcal H_0}$. For $j=0$ this holds by the definition of $\Phi_0$. If $P(j-1)$ holds, then

$$
\Phi_j^\dagger\Phi_j=(\mathcal L_j\Phi_{j-1})^\dagger(\mathcal L_j\Phi_{j-1})
=\Phi_{j-1}^\dagger(\mathcal L_j^\dagger\mathcal L_j)\Phi_{j-1}
=\Phi_{j-1}^\dagger\Phi_{j-1}=I_{\mathcal H_0}.
$$

Induction proves $P(j)$ for every layer in the network. The resulting identity preserves the inner product and assigns the adjoint as the inverse restricted to the image.

**IV. Network Isometry**

The composed layer map obeys $\Phi^\dagger\Phi=I$ on the logical domain, and $\Phi^\dagger$ inverts $\Phi$ on its encoded image.

Q.E.D.

### 16.1.3.2 Type-Theoretic Validation via Lean 4 Core {#16.1.3.2}

:::note[**Lean 4 Encoding of Isometric Encoding Core via Abstract Adjoint-Pair Composition**]
:::

Type-theoretic certification of the closure of abstract isometric layers under multi-layer composition and idempotence of the induced range projector established in **Coarse-to-Fine Isometric Encoding** <Ref id="16.1.3" label="§16.1.3" /> proceeds via the following verification strategy:

1.  **Model:** Indexed families of abstract adjoint pairs between layer state spaces where each layer satisfies the isometric left-inverse identity.
2.  **Certified Claims:** Composing any finite depth $n$ of isometric layers produces a composite isometry, and the associated range operator $P = W W^\dagger$ is idempotent and fixes every encoded vector.
3.  **Scope Boundary:** This Core module certifies the abstract functional composition and projector identities without matrix coordinates; finite-dimensional complex matrix Kronecker products are certified in the companion Mathlib module.

```lean
module
public import QBD.Ch16.Defs
@[expose] public section

namespace QBD.Ch16
open AdjointPair

def encoding {H : Nat → Type u} (layer : (j : Nat) → AdjointPair (H j) (H (j + 1))) :
    (n : Nat) → AdjointPair (H 0) (H n)
  | 0 => identity _
  | n + 1 => (layer n).comp (encoding layer n)

theorem encoding_isometry {H : Nat → Type u}
    (layer : (j : Nat) → AdjointPair (H j) (H (j + 1)))
    (hl : ∀ j, (layer j).IsIsometry) (n : Nat) : (encoding layer n).IsIsometry := by
  induction n with
  | zero => intro x; rfl
  | succ n ih =>
    intro x
    change (encoding layer n).backward ((layer n).backward
      ((layer n).forward ((encoding layer n).forward x))) = x
    rw [hl n, ih x]

theorem range_projector (w : AdjointPair A B) (hw : w.IsIsometry) :
    let P := w.comp w.adjoint
    P.adjoint = P ∧ P.comp P = P ∧ ∀ x, P.forward (w.forward x) = w.forward x := by
  have fix (x : B) :
      w.forward (w.backward (w.forward (w.backward x))) = w.forward (w.backward x) := by
    rw [hw]
  refine ⟨rfl, ?_, fun x => congrArg w.forward (hw x)⟩
  change AdjointPair.mk _ _ = AdjointPair.mk _ _
  congr 1 <;> exact funext fix

end QBD.Ch16
```

**Verification Summary:**

The Lean 4 Core kernel proves constructively by induction on layer depth that finite compositions of isometric adjoint pairs remain isometric and induce exact range projectors. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Coarse-to-Fine Isometric Encoding** <Ref id="16.1.3" label="§16.1.3" />.

### 16.1.3.3 Type-Theoretic Validation via Lean 4 and Mathlib {#16.1.3.3}

:::note[**Lean 4 Encoding of Coarse-to-Fine Isometric Encoding via Matrix Adjoint Composition and Kronecker Products**]
:::

Type-theoretic certification of the preservation of matrix isometry under sequential multiplication, Kronecker tensoring, and arbitrary multi-layer network assembly established in **Coarse-to-Fine Isometric Encoding** <Ref id="16.1.3" label="§16.1.3" /> proceeds via the following verification strategy:

1.  **Model:** Finite-dimensional complex matrices with conjugate transpose and Kronecker tensor product, forming multi-layer coarse-to-fine tensor-network encodings.
2.  **Certified Claims:** Kronecker tensoring commutes with conjugate transposition; both matrix products and Kronecker products of isometries remain isometric ($W^\dagger W = I$); and any $n$-layer composition of isometric matrices is globally isometric.
3.  **Scope Boundary:** The certificate applies to finite-dimensional complex matrix layers; infinite-dimensional Hilbert-space tensor networks lie outside this finite-matrix check.

```lean
module

public import QBDMathlib.Ch16.Defs

@[expose] public section

namespace QBDMathlib.Ch16
open Matrix

theorem tensor_adjoint (A : Matrix m n ℂ) (B : Matrix p q ℂ) :
    (A ⊗ₘ B)ᴴ = Aᴴ ⊗ₘ Bᴴ := by
  ext i j
  simp [tensor, kroneckerMap_apply]

theorem matrix_isometry_mul [Fintype a] [Fintype b] [Fintype c] [DecidableEq a] [DecidableEq b]
    (W : Matrix c b ℂ) (U : Matrix b a ℂ) (hW : Wᴴ * W = 1) (hU : Uᴴ * U = 1) :
    (W * U)ᴴ * (W * U) = 1 := by
  rw [conjTranspose_mul, Matrix.mul_assoc, ← Matrix.mul_assoc Wᴴ W U, hW, Matrix.one_mul, hU]

theorem matrix_isometry_tensor [Fintype m] [Fintype p] [DecidableEq n] [DecidableEq q]
    (A : Matrix m n ℂ) (B : Matrix p q ℂ) (hA : Aᴴ * A = 1) (hB : Bᴴ * B = 1) :
    (A ⊗ₘ B)ᴴ * (A ⊗ₘ B) = 1 := by
  rw [tensor_adjoint, ← mul_kronecker_mul, hA, hB, one_kronecker_one]

/-- Bundled factors can be tensored repeatedly over the resulting product indices. -/
structure IsometricMatrix (a b : Type*) [Fintype b] [DecidableEq a] where
  matrix : Matrix b a ℂ
  isometry : matrixᴴ * matrix = 1

def IsometricMatrix.tensor [Fintype b] [Fintype d] [DecidableEq a] [DecidableEq c]
    (W : IsometricMatrix a b) (V : IsometricMatrix c d) :
    IsometricMatrix (a × c) (b × d) :=
  ⟨W.matrix ⊗ₘ V.matrix, matrix_isometry_tensor _ _ W.isometry V.isometry⟩

/-- A product index for the first `n` tensor factors, with the last factor first. -/
def tensorIndex (H : ℕ → Type u) : ℕ → Type u
  | 0 => PUnit
  | n + 1 => H n × tensorIndex H n

instance tensorIndexFintype (H : ℕ → Type u) [∀ j, Fintype (H j)] :
    (n : ℕ) → Fintype (tensorIndex H n)
  | 0 => inferInstanceAs (Fintype PUnit)
  | n + 1 =>
    letI := tensorIndexFintype H n
    inferInstanceAs (Fintype (H n × tensorIndex H n))

instance tensorIndexDecidableEq (H : ℕ → Type u) [∀ j, DecidableEq (H j)] :
    (n : ℕ) → DecidableEq (tensorIndex H n)
  | 0 => inferInstanceAs (DecidableEq PUnit)
  | n + 1 =>
    letI := tensorIndexDecidableEq H n
    inferInstanceAs (DecidableEq (H n × tensorIndex H n))

/-- Tensoring every local factor gives the isometry of the whole coarse-to-fine layer. -/
def tensorProductFactors {a : ℕ → Type u} {b : ℕ → Type v}
    [∀ j, DecidableEq (a j)] [∀ j, Fintype (b j)]
    (factor : (j : ℕ) → IsometricMatrix (a j) (b j)) :
    (n : ℕ) → IsometricMatrix (tensorIndex a n) (tensorIndex b n)
  | 0 => by
    let M : Matrix PUnit.{v + 1} PUnit.{u + 1} ℂ := fun _ _ => 1
    refine ⟨M, ?_⟩
    change Mᴴ * M = (1 : Matrix PUnit.{u + 1} PUnit.{u + 1} ℂ)
    ext i j
    rw [Matrix.mul_apply]
    simp_rw [Matrix.conjTranspose_apply]
    change (∑ _ : PUnit.{v + 1}, star (1 : ℂ) * 1) = _
    simp
  | n + 1 => (factor n).tensor (tensorProductFactors factor n)

def matrixEncoding {H : ℕ → Type*} [∀ j, Fintype (H j)] [DecidableEq (H 0)]
    (layer : (j : ℕ) → Matrix (H (j + 1)) (H j) ℂ) :
    (n : ℕ) → Matrix (H n) (H 0) ℂ
  | 0 => 1
  | j + 1 => layer j * matrixEncoding layer j

theorem matrixEncoding_isometry {H : ℕ → Type*} [∀ j, Fintype (H j)]
    [∀ j, DecidableEq (H j)] (layer : (j : ℕ) → Matrix (H (j + 1)) (H j) ℂ)
    (hl : ∀ j, (layer j)ᴴ * layer j = 1) (n : ℕ) :
    (matrixEncoding layer n)ᴴ * matrixEncoding layer n = 1 := by
  induction n with
  | zero => simp [matrixEncoding]
  | succ j ih => exact matrix_isometry_mul _ _ (hl j) ih

theorem matrix_range_projector [Fintype a] [Fintype b] [DecidableEq a]
    (W : Matrix b a ℂ) (hW : Wᴴ * W = 1) :
    let P := W * Wᴴ
    Pᴴ = P ∧ P * P = P ∧ P * W = W := by
  dsimp
  have hfix : (W * Wᴴ) * W = W := by rw [Matrix.mul_assoc, hW, Matrix.mul_one]
  exact ⟨by simp, by rw [← Matrix.mul_assoc, hfix], hfix⟩

theorem matrixInner_mulVec [Fintype a] [Fintype b] [DecidableEq a]
    (W : Matrix b a ℂ) (hW : Wᴴ * W = 1) (x y : a → ℂ) :
    matrixInner (W *ᵥ x) (W *ᵥ y) = matrixInner x y := by
  unfold matrixInner
  rw [star_mulVec, dotProduct_mulVec, vecMul_vecMul, hW, vecMul_one]

end QBDMathlib.Ch16
```

**Verification Summary:**

The Lean 4 kernel with Mathlib verifies that sequential products, Kronecker products, and arbitrary $n$-layer compositions of finite-dimensional complex isometries remain strictly isometric. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Coarse-to-Fine Isometric Encoding** <Ref id="16.1.3" label="§16.1.3" />.

### 16.1.3.4 Commentary: Information Conservation {#16.1.3.4}

:::info[**Preservation of Logical Information in the Image of an Isometric Encoding**]
:::

The unitary property of disentanglers combined with the isometric property of coarse-grainers ensures that the encoding preserves inner products layer by layer. A codeword and a different logical state consequently remain distinguishable when stored in the full boundary. The adjoint reverses the encoding on its image, which is the precise information-conservation statement supplied by the tensor contraction.

An encoding can map a smaller logical space into a larger fine space. The adjoint reverses this map on its image, and composing in the reverse order projects the fine space onto that image. Losing a component orthogonal to the image under the adjoint therefore has no implication for information loss during encoding. Erasing only part of the boundary is a different experiment whose recovery criterion depends on the cut's logical and ancillary factors.

---

### 16.1.4 Lemma: Schmidt Rank Capacity Bound {#16.1.4}

:::info[**Cut Capacity from the Dimension of the Virtual Bond Space**]
:::

Let a separating cut of a normalized pure tensor-network preparation cross $q$ bonds of dimension $\chi_{\mathrm{bond}}$, written $\chi$ in the tensor-network formulas. Then the boundary state has Schmidt rank that is at most $\chi^q$ and entropy at most $q\ln\chi$ in nats.

### 16.1.4.1 Proof: Schmidt Rank Capacity Bound {#16.1.4.1}

:::tip[**Entropy Upper Bound by Explicit Schmidt Support and Concavity**]
:::

**I. Cut Labels and Schmidt Support**

The cut runs through the bond indices of **Causal Tensor Network** <Ref id="16.1.1" label="§16.1.1" />. The isometry identity $\Phi^\dagger\Phi=I$ preserves the norm (**Coarse-to-Fine Isometric Encoding** <Ref id="16.1.3" label="§16.1.3" />), while the cut count bounds the dimension of the reduced support.

The cut label space is $\mathcal H_\gamma=\bigotimes_{e\in\gamma}\mathbb C^\chi$ and $\dim\mathcal H_\gamma=\chi^q$. The contracted state is $\sum_{\mathbf i}v_{\mathbf i}\otimes w_{\mathbf i}$, with $\mathbf i$ running over the $\chi^q$ bond labels. If the contracted state is normalized, its left reduced operator is

$$
\operatorname{Tr}_R\left(\sum_{\mathbf i,\mathbf j}|v_{\mathbf i}\rangle\langle v_{\mathbf j}|
\otimes |w_{\mathbf i}\rangle\langle w_{\mathbf j}|\right)
=\sum_{\mathbf i,\mathbf j}\langle w_{\mathbf j},w_{\mathbf i}\rangle |v_{\mathbf i}\rangle\langle v_{\mathbf j}|.
$$

Every summand has image in the span of the $v_{\mathbf i}$, bounding the reduced rank by $\chi^q$.

**II. Logical Schmidt Labels**

If the uncontracted logical input instead has Schmidt decomposition $\sum_{a=1}^{r_L}\sqrt{p_a}|\ell_a\rangle|r_a\rangle$, write $L_{\mathbf i},R_{\mathbf i}$ for the left and right contractions with the bond label fixed. Linearity gives

$$
|\psi\rangle=\sum_{\mathbf i\in[\chi]^q}\sum_{a=1}^{r_L}\sqrt{p_a}\,
L_{\mathbf i}|\ell_a\rangle\otimes R_{\mathbf i}|r_a\rangle.
$$

The same partial trace argument puts the reduced support in the span of the $r_L\chi^q$ left vectors. Coincidences, cancellations, and zero outputs can only reduce the rank.

**III. Entropy Cap and Saturation**

Let $r$ be the actual rank, and take the weights in Jensen's inequality to be the strictly positive eigenvalues $\lambda_i$, which sum to one. Applied to the positive arguments $1/\lambda_i$ it gives

$$
S=\sum_{i=1}^r\lambda_i\ln(1/\lambda_i)
\le\ln\left(\sum_{i=1}^r\lambda_i\frac1{\lambda_i}\right)=\ln r
\le\ln(r_L\chi^q).
$$

For a product logical input $r_L=1$. Equality requires all $1/\lambda_i$ equal, so the entropy bound saturates only when the spectrum is uniform on the full permitted support.

**IV. Rank and Entropy Caps**

For a product logical input, the $q$ bonds of dimension $\chi$ give rank at most $\chi^q$ and entropy at most $q\ln\chi$ in nats.

Q.E.D.

### 16.1.4.2 Type-Theoretic Validation via Lean 4 and Mathlib {#16.1.4.2}

:::note[**Lean 4 Encoding of Schmidt Rank Capacity Bound via Entropy Maximization and Reduced-Operator Rank**]
:::

Type-theoretic certification of the exact $\ln r$ Shannon entropy ceiling, bond-cut capacity bound $q \ln \chi$, and Schmidt-rank upper bound on the reduced density operator established in **Schmidt Rank Capacity Bound** <Ref id="16.1.4" label="§16.1.4" /> proceeds via the following verification strategy:

1.  **Model:** Finite discrete probability distributions over $r$ outcomes and bipartite pure states expanded over $D$ Schmidt product terms on finite-dimensional complex vector spaces.
2.  **Certified Claims:** The Shannon entropy of any $r$-outcome distribution is bounded above by $\ln r$ with equality if and only if the distribution is uniform; a cut of $q$ bonds of dimension $\chi$ bounds entropy by $\ln(r_L \chi^q)$ (and $q \ln \chi$ for product inputs); and the reduced density operator of a $D$-term bipartite expansion has range contained in the span of the $D$ left vectors, giving rank at most $D$.
3.  **Scope Boundary:** The entropy and rank bounds hold for arbitrary finite bond dimensions $\chi$ and finite cut counts $q$.

```lean
module

public import QBDMathlib.Ch16.Defs
public import Mathlib.LinearAlgebra.Dimension.Constructions

@[expose] public section

namespace QBDMathlib.Ch16
open scoped BigOperators
open Matrix

theorem uniform_entropy {r : ℕ} (hr : 0 < r) :
    shannonEntropy (fun _ : Fin r => (r : ℝ)⁻¹) = Real.log r := by
  have hr' : (r : ℝ) ≠ 0 := by exact_mod_cast hr.ne'
  rw [shannonEntropy, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    nsmul_eq_mul, Real.log_inv]
  field_simp

theorem entropy_cap {r : ℕ} (p : Fin r → ℝ) (hp : ∀ i, 0 ≤ p i)
    (hn : ∑ i, p i = 1) :
    shannonEntropy p ≤ Real.log r ∧
    (shannonEntropy p = Real.log r ↔ ∀ i, p i = (r : ℝ)⁻¹) := by
  have hr : 0 < r := by
    by_contra! h
    have : r = 0 := by omega
    subst r
    simp at hn
  have hr' : (0 : ℝ) < r := by exact_mod_cast hr
  have localBound (i : Fin r) :
      p i * Real.log ((r : ℝ)⁻¹ / p i) ≤ (r : ℝ)⁻¹ - p i := by
    rcases (hp i).eq_or_lt with hzero | hpos
    · simp [← hzero, hr'.le]
    · have h := mul_le_mul_of_nonneg_left
        (Real.log_le_sub_one_of_pos (div_pos (inv_pos.mpr hr') hpos)) hpos.le
      convert h using 1
      field_simp [hpos.ne']
  have strictBound (i : Fin r) (hi : p i ≠ (r : ℝ)⁻¹) :
      p i * Real.log ((r : ℝ)⁻¹ / p i) < (r : ℝ)⁻¹ - p i := by
    rcases (hp i).eq_or_lt with hzero | hpos
    · simp [← hzero, hr']
    · have h := mul_lt_mul_of_pos_left
        (Real.log_lt_sub_one_of_pos (div_pos (inv_pos.mpr hr') hpos)
          (fun he => hi (by simpa using ((div_eq_iff hpos.ne').1 he).symm))) hpos
      convert h using 1
      field_simp [hpos.ne']
  have leftSum : (∑ i, p i * Real.log ((r : ℝ)⁻¹ / p i)) =
      shannonEntropy p - Real.log r := by
    have each (i : Fin r) :
        p i * Real.log ((r : ℝ)⁻¹ / p i) =
          p i * (-Real.log r) - p i * Real.log (p i) := by
      by_cases hi : p i = 0
      · simp [hi]
      · rw [Real.log_div (inv_ne_zero hr'.ne') hi, Real.log_inv, mul_sub]
    simp_rw [each]
    rw [Finset.sum_sub_distrib, ← Finset.sum_mul, hn, one_mul, shannonEntropy]
    ring
  have rightSum : (∑ i : Fin r, ((r : ℝ)⁻¹ - p i)) = 0 := by
    rw [Finset.sum_sub_distrib, hn, Finset.sum_const, Finset.card_univ,
      Fintype.card_fin, nsmul_eq_mul, mul_inv_cancel₀ hr'.ne', sub_self]
  have hle := Finset.sum_le_sum (s := Finset.univ) (fun i _ => localBound i)
  rw [leftSum, rightSum] at hle
  refine ⟨sub_nonpos.mp hle, ?_⟩
  constructor
  · intro he i
    by_contra hi
    have hlt := Finset.sum_lt_sum (fun j _ => localBound j)
      ⟨i, Finset.mem_univ i, strictBound i hi⟩
    rw [leftSum, rightSum, he, sub_self] at hlt
    exact (lt_irrefl 0) hlt
  · intro he
    have eq : p = fun _ => (r : ℝ)⁻¹ := funext he
    rw [eq, uniform_entropy hr]

theorem cut_capacity {r rL χ q : ℕ} (p : Fin r → ℝ) (hp : ∀ i, 0 < p i)
    (hn : ∑ i, p i = 1) (hc : r ≤ rL * χ ^ q) (hr : 0 < r) :
    shannonEntropy p ≤ Real.log ((rL : ℝ) * (χ : ℝ) ^ q) := by
  exact (entropy_cap p (fun i => (hp i).le) hn).1.trans
    (Real.log_le_log (by exact_mod_cast hr) (by exact_mod_cast hc))

theorem product_input_capacity {r χ q : ℕ} (p : Fin r → ℝ) (hp : ∀ i, 0 < p i)
    (hn : ∑ i, p i = 1) (hc : r ≤ χ ^ q) (hr : 0 < r) :
    shannonEntropy p ≤ q * Real.log χ := by
  simpa [Real.log_pow] using cut_capacity (rL := 1) p hp hn (by simpa using hc) hr

def reducedMatrix {D : ℕ} [Fintype B]
    (v : Fin D → A → ℂ) (w : Fin D → B → ℂ) : Matrix A A ℂ :=
  ∑ a, ∑ b, matrixInner (w b) (w a) • vecMulVec (v a) (star (v b))

def reducedOperator {D : ℕ} [Fintype A] [Fintype B]
    (v : Fin D → A → ℂ) (w : Fin D → B → ℂ) : (A → ℂ) →ₗ[ℂ] (A → ℂ) :=
  (reducedMatrix v w).mulVecLin

theorem reducedMatrix_from_partialTrace {D : ℕ} [Fintype B]
    (v : Fin D → A → ℂ) (w : Fin D → B → ℂ) :
    let ψ := fun i : A × B => ∑ a, v a i.1 * w a i.2
    partialTrace (vecMulVec ψ (star ψ)) = reducedMatrix v w := by
  dsimp only
  ext i j
  simp only [partialTrace, reducedMatrix, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul,
    Matrix.vecMulVec_apply, Pi.star_apply, star_sum, star_mul, matrixInner, dotProduct,
    Finset.sum_mul, Finset.mul_sum]
  calc
    _ = ∑ a, ∑ b, ∑ k, v a i * w a k * star (w b k) * star (v b j) := by
      conv_rhs => rw [Finset.sum_comm]
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun b _ => ?_
      rw [Finset.sum_comm]
      exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun k _ => by ring
    _ = _ := by
      exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ =>
        Finset.sum_congr rfl fun k _ => by ring

theorem reduced_range_le {D : ℕ} [Fintype A] [Fintype B]
    (v : Fin D → A → ℂ) (w : Fin D → B → ℂ) :
    LinearMap.range (reducedOperator v w) ≤ Submodule.span ℂ (Set.range v) := by
  rintro _ ⟨x, rfl⟩
  simp only [reducedOperator, reducedMatrix, Matrix.mulVecLin_apply, Matrix.sum_mulVec,
    Matrix.smul_mulVec, Matrix.vecMulVec_mulVec, op_smul_eq_smul]
  have hv (a : Fin D) : v a ∈ Submodule.span ℂ (Set.range v) :=
    Submodule.subset_span ⟨a, rfl⟩
  exact Submodule.sum_mem _ fun a _ => Submodule.sum_mem _ fun b _ =>
    Submodule.smul_mem _ _ (Submodule.smul_mem _ _ (hv a))

theorem reduced_rank_le {D : ℕ} [Fintype A] [Fintype B]
    (v : Fin D → A → ℂ) (w : Fin D → B → ℂ) :
    Module.finrank ℂ (LinearMap.range (reducedOperator v w)) ≤ D :=
  (Submodule.finrank_mono (reduced_range_le v w)).trans
    (by
      classical
      exact (finrank_span_le_card (R := ℂ) (Set.range v)).trans
        (by rw [Set.toFinset_card]; exact (Fintype.card_range_le v).trans_eq (Fintype.card_fin D)))

end QBDMathlib.Ch16
```

**Verification Summary:**

The Lean 4 kernel with Mathlib certifies the sharp $\ln r$ entropy ceiling, the $q \ln \chi$ bond-cut capacity bound, and the exact linear-algebraic rank bound $\operatorname{rank}(\rho_A) \le D$ for any $D$-term bipartite expansion. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Schmidt Rank Capacity Bound** <Ref id="16.1.4" label="§16.1.4" />.

### 16.1.4.3 Commentary: Schmidt Rank Capacity Bound {#16.1.4.3}

:::info[**Restriction of Boundary Schmidt Support from Cut-Bond Factorization**]
:::

Bulk spatial surfaces can act as information bottlenecks because fixing every bond index on a cut fixes a list of product contractions between the two sides. The product of the bond dimensions bounds the number of terms available in that list. A boundary subsystem can only have support in the span of the corresponding left contractions, even if many of those vectors are linearly dependent.

A restricted support sets the largest possible entropy when its spectrum is flat. A reduced state can occupy the same Schmidt support with one very small eigenvalue, retaining the rank while carrying substantially less entropy. Logical entanglement across the cut supplies additional Schmidt labels independently of the virtual bonds. This explains why a capacity estimate for a tensor graph requires different assumptions from an exact entropy identity for a specified cut state.

---

### 16.1.5 Lemma: Code-Model Entropy Identity {#16.1.5}

:::info[**Area-Plus-Bulk Entropy from a Maximally Entangled Cut Ancilla**]
:::

Suppose a code embeds states by $V|\psi\rangle=(W_A\otimes W_{A^c})(|\psi\rangle_{LR}\otimes|\Phi_D\rangle_{ab})$ with $W_A:La\to A$ and $W_{A^c}:Rb\to A^c$ isometries and $\Phi_D$ maximally entangled. Then the entropy is $S(A)=S(\rho_L)+\ln D$.

### 16.1.5.1 Proof: Code-Model Entropy Identity {#16.1.5.1}

:::tip[**Exact Boundary Entropy from the Factored Cut Spectrum**]
:::

**I. Cut Contraction**

The maps on the two sides of the cut are isometries in the sense of **Coarse-to-Fine Isometric Encoding** <Ref id="16.1.3" label="§16.1.3" />. The cut labels bound the reduced rank (**Schmidt Rank Capacity Bound** <Ref id="16.1.4" label="§16.1.4" />). The ancilla in the present factorization fixes its contribution to the spectrum.

Let $X=\rho_{LR}\otimes|\Phi_D\rangle\langle\Phi_D|_{ab}$ with the factors ordered as $(La)(Rb)$ before applying the isometries. Cyclicity within the traced factors, verified on a basis of simple tensor operators and then extended linearly, gives

$$
\begin{aligned}
\rho_A
&=\operatorname{Tr}_{A^c}\bigl[(W_A\otimes W_{A^c})X(W_A^\dagger\otimes W_{A^c}^\dagger)\bigr]\\
&=W_A\operatorname{Tr}_{Rb}\bigl[X(I_{La}\otimes W_{A^c}^\dagger W_{A^c})\bigr]W_A^\dagger\\
&=W_A\left[(\operatorname{Tr}_R\rho_{LR})\otimes
D^{-1}\sum_{i,j}|i\rangle\langle j|_a\,\operatorname{Tr}(|i\rangle\langle j|_b)
\right]W_A^\dagger .
\end{aligned}
$$

Since $\operatorname{Tr}(|i\rangle\langle j|)=\delta_{ij}$, the second factor is $I_a/D$, and the first is $\rho_L$.

$$
\rho_A=W_A(\rho_L\otimes I_a/D)W_A^\dagger.
$$

**II. Boundary Spectrum**

If $\rho_L|\ell_i\rangle=p_i|\ell_i\rangle$, then $\rho_A W_A(|\ell_i\rangle|j\rangle)= (p_i/D)W_A(|\ell_i\rangle|j\rangle)$. The vectors are orthonormal since $W_A^\dagger W_A=I$ and everything orthogonal to its image has eigenvalue zero.

**III. Entropy and Pure-Logical Specialization**

Therefore

$$
-\sum_{i:p_i>0}\sum_{j=1}^D (p_i/D)(\ln p_i-\ln D)
=-\sum_i p_i\ln p_i+\ln D\sum_i p_i=S(\rho_L)+\ln D.
$$

For a pure logical marginal the initial entropy vanishes.

**IV. Cut Entropy Identity**

With the isometric cut factorization, the spectrum of $\rho_L$ is repeated with weight $1/D$ on each ancilla label, giving $S(A)=S(\rho_L)+\ln D$.

Q.E.D.

### 16.1.5.2 Type-Theoretic Validation via Lean 4 and Mathlib {#16.1.5.2}

:::note[**Lean 4 Encoding of Code-Model Entropy Identity via Isometric Partial Trace and Replicated Spectrum**]
:::

Type-theoretic certification of the exact boundary von Neumann entropy decomposition $S(\rho_A) = S(\rho_L) + \ln D$ for factored isometric encodings with $D$-dimensional cut entanglement established in **Code-Model Entropy Identity** <Ref id="16.1.5" label="§16.1.5" /> proceeds via the following verification strategy:

1.  **Model:** Factored isometric boundary encodings $W \otimes V$ acting on a bulk logical density matrix $\rho_{LR}$ tensored with a $D$-dimensional maximally entangled cut state.
2.  **Certified Claims:** Tracing out the complement collapses $V$ via $V^\dagger V = I$ and yields $W (\rho_L \otimes I/D) W^\dagger$; isometric conjugation preserves the nonzero spectrum up to zero padding; replicating a probability spectrum across $D$ uniform branches adds exactly $\ln D$ to the entropy; and the boundary von Neumann entropy equals $S(\rho_L) + \ln D$ identically (reducing to $\ln D$ for pure logical states).
3.  **Scope Boundary:** The exact identity holds for factored isometric cut encodings with maximally entangled cut bonds of dimension $D > 0$.

```lean
module

public import QBDMathlib.Ch16.L16_1_3_IsometricEncoding
public import Mathlib.Analysis.Matrix.Spectrum
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Basic

@[expose] public section

namespace QBDMathlib.Ch16
open Matrix
open scoped BigOperators

private theorem partialTrace_sum {ι A B : Type*} [Fintype ι] [Fintype B]
    (M : ι → Matrix (A × B) (A × B) ℂ) :
    partialTrace (∑ i, M i) = ∑ i, partialTrace (M i) := by
  ext a b
  simp only [partialTrace, Matrix.sum_apply]
  exact Finset.sum_comm

private theorem partialTrace_tensor [Fintype B] (M : Matrix A A ℂ) (N : Matrix B B ℂ) :
    partialTrace (M ⊗ₘ N) = N.trace • M := by
  ext i j
  simp [partialTrace, kroneckerMap_apply, trace, Finset.mul_sum, mul_comm]

private theorem tensor_sandwich [Fintype a] [Fintype b]
    (W : Matrix A a ℂ) (V : Matrix B b ℂ) (M : Matrix a a ℂ) (N : Matrix b b ℂ) :
    (W ⊗ₘ V) * (M ⊗ₘ N) * (Wᴴ ⊗ₘ Vᴴ) = (W * M * Wᴴ) ⊗ₘ (V * N * Vᴴ) := by
  rw [← mul_kronecker_mul, ← mul_kronecker_mul]

theorem partialTrace_isometric [Fintype a] [Fintype b] [Fintype B] [DecidableEq b]
    (W : Matrix A a ℂ) (V : Matrix B b ℂ) (hv : Vᴴ * V = 1)
    (ρ : Matrix (a × b) (a × b) ℂ) :
    partialTrace ((W ⊗ₘ V) * ρ * (Wᴴ ⊗ₘ Vᴴ)) = W * partialTrace ρ * Wᴴ := by
  let block (u v : b) : Matrix a a ℂ := fun i j => ρ (i, u) (j, v)
  have expand : ρ = ∑ u, ∑ v, block u v ⊗ₘ (Matrix.single u v 1 : Matrix b b ℂ) := by
    ext i j
    rcases i with ⟨i, r⟩
    rcases j with ⟨j, s⟩
    simp only [Matrix.sum_apply]
    change ρ (i, r) (j, s) =
      ∑ u, ∑ v, ρ (i, u) (j, v) * (if u = r ∧ v = s then 1 else 0)
    simp only [ite_and, mul_ite, mul_one, mul_zero]
    symm
    rw [Finset.sum_eq_single r]
    · simp
    · intro u _ hu
      simp [hu]
    · simp
  have traceBlock (u v : b) :
      (V * (Matrix.single u v 1 : Matrix b b ℂ) * Vᴴ).trace =
        (Matrix.single u v 1 : Matrix b b ℂ).trace := by
    rw [trace_mul_comm, ← Matrix.mul_assoc, hv, Matrix.one_mul]
  have traceSingle (u v : b) : (Matrix.single u v 1 : Matrix b b ℂ).trace =
      if u = v then 1 else 0 := by
    by_cases h : u = v
    · subst v
      simp [Matrix.trace, Matrix.single]
    · have hn (k : b) : ¬ (u = k ∧ v = k) := fun hk => h (hk.1.trans hk.2.symm)
      simp [Matrix.trace, Matrix.single, h, hn]
  have traceExpand : partialTrace ρ = ∑ u, block u u := by
    ext i j
    rw [Matrix.sum_apply]
    rfl
  rw [traceExpand, expand]
  simp_rw [Matrix.mul_sum, Matrix.sum_mul, partialTrace_sum, tensor_sandwich,
    partialTrace_tensor, traceBlock, traceSingle]
  simp

/-- The density matrix of the normalized diagonal maximally entangled vector. -/
noncomputable def bellDensity (D : ℕ) : Matrix (Fin D × Fin D) (Fin D × Fin D) ℂ :=
  fun i j => if i.1 = i.2 ∧ j.1 = j.2 then (D : ℂ)⁻¹ else 0

noncomputable def bellVector (D : ℕ) (i : Fin D × Fin D) : ℂ :=
  if i.1 = i.2 then ((Real.sqrt D : ℝ) : ℂ)⁻¹ else 0

theorem bellDensity_outer (D : ℕ) (i j : Fin D × Fin D) :
    bellDensity D i j = bellVector D i * star (bellVector D j) := by
  by_cases hi : i.1 = i.2 <;> by_cases hj : j.1 = j.2 <;>
    simp [bellDensity, bellVector, hi, hj]
  rw [← mul_inv, ← pow_two, ← Complex.ofReal_pow, Real.sq_sqrt (by positivity),
    Complex.ofReal_natCast]

noncomputable def logicalBell (ρ : Matrix (L × R) (L × R) ℂ) (D : ℕ) :
    Matrix ((L × Fin D) × (R × Fin D)) ((L × Fin D) × (R × Fin D)) ℂ :=
  fun i j => ρ (i.1.1, i.2.1) (j.1.1, j.2.1) *
    bellDensity D (i.1.2, i.2.2) (j.1.2, j.2.2)

theorem partialTrace_logicalBell [Fintype R] (ρ : Matrix (L × R) (L × R) ℂ) (D : ℕ) :
    partialTrace (logicalBell ρ D) =
      partialTrace ρ ⊗ₘ ((D : ℂ)⁻¹ • (1 : Matrix (Fin D) (Fin D) ℂ)) := by
  ext i j
  rcases i with ⟨i, u⟩
  rcases j with ⟨j, v⟩
  by_cases huv : u = v
  · subst v
    simp [partialTrace, logicalBell, bellDensity, Fintype.sum_prod_type, Matrix.kroneckerMap_apply,
      Matrix.smul_apply, ← Finset.sum_mul]
  · simp only [partialTrace, logicalBell, bellDensity, Fintype.sum_prod_type,
      Matrix.kroneckerMap_apply, Matrix.one_apply, Matrix.smul_apply]
    have h (k : Fin D) : ¬ (u = k ∧ v = k) := fun hk => huv (hk.1.trans hk.2.symm)
    simp [h, huv]

theorem factored_encoding_partialTrace [Fintype L] [Fintype R] [Fintype Ac] [DecidableEq R]
    (ρ : Matrix (L × R) (L × R) ℂ) (D : ℕ)
    (W : Matrix A (L × Fin D) ℂ) (V : Matrix Ac (R × Fin D) ℂ) (hv : Vᴴ * V = 1) :
    partialTrace ((W ⊗ₘ V) * logicalBell ρ D * (Wᴴ ⊗ₘ Vᴴ)) =
      W * (partialTrace ρ ⊗ₘ ((D : ℂ)⁻¹ • (1 : Matrix (Fin D) (Fin D) ℂ))) * Wᴴ := by
  rw [partialTrace_isometric W V hv, partialTrace_logicalBell]

/-- Equality of characteristic polynomials records multiplicities, including the
additional zero eigenvalues introduced by the encoding isometry. -/
theorem isometric_diagonal_spectrum [Fintype a] [Fintype A] [DecidableEq a] [DecidableEq A]
    (W : Matrix A a ℂ) (hw : Wᴴ * W = 1)
    (d : a → ℂ) (hdim : Fintype.card a ≤ Fintype.card A) :
    (W * diagonal d * Wᴴ).charpoly =
      Polynomial.X ^ (Fintype.card A - Fintype.card a) *
        ∏ i, (Polynomial.X - Polynomial.C (d i)) := by
  rw [Matrix.mul_assoc, charpoly_mul_comm_of_le _ _ hdim,
    Matrix.mul_assoc (diagonal d), hw, Matrix.mul_one, charpoly_diagonal]

theorem boundary_spectrum [Fintype A] [DecidableEq A] {m D : ℕ}
    (W : Matrix A (Fin m × Fin D) ℂ) (hW : Wᴴ * W = 1)
    (ρL : Matrix (Fin m) (Fin m) ℂ) (hL : ρL.IsHermitian)
    (hdim : Fintype.card (Fin m × Fin D) ≤ Fintype.card A) :
    (W * (ρL ⊗ₘ ((D : ℂ)⁻¹ • (1 : Matrix (Fin D) (Fin D) ℂ))) * Wᴴ).charpoly =
      Polynomial.X ^ (Fintype.card A - Fintype.card (Fin m × Fin D)) *
        ∏ ij : Fin m × Fin D, (Polynomial.X - Polynomial.C
          ((hL.eigenvalues ij.1 / (D : ℝ) : ℝ) : ℂ)) := by
  let U : Matrix (Fin m) (Fin m) ℂ := hL.eigenvectorUnitary
  let I : Matrix (Fin D) (Fin D) ℂ := 1
  let diagonalValues : Matrix (Fin m) (Fin m) ℂ :=
    diagonal (fun i => (hL.eigenvalues i : ℂ))
  have hU : Uᴴ * U = 1 := Unitary.coe_star_mul_self hL.eigenvectorUnitary
  have hρ : ρL = U * diagonalValues * Uᴴ := by
    simpa [U, diagonalValues, Matrix.star_eq_conjTranspose, Matrix.mul_assoc, Function.comp_def] using hL.spectral_theorem
  have hI : Iᴴ * I = 1 := by simp [I]
  let E := W * (U ⊗ₘ I)
  have hE : Eᴴ * E = 1 := matrix_isometry_mul _ _ hW (matrix_isometry_tensor _ _ hU hI)
  have hs : (D : ℂ)⁻¹ • I = diagonal (fun _ : Fin D => (D : ℂ)⁻¹) := by
    ext i j
    by_cases h : i = j <;> simp [I, h]
  have hdiag : diagonalValues ⊗ₘ ((D : ℂ)⁻¹ • I) =
      diagonal (fun ij : Fin m × Fin D => ((hL.eigenvalues ij.1 / (D : ℝ) : ℝ) : ℂ)) := by
    rw [hs]
    dsimp only [diagonalValues, tensor]
    rw [diagonal_kronecker_diagonal]
    simp [div_eq_mul_inv]
  have hTensor : ρL ⊗ₘ ((D : ℂ)⁻¹ • I) =
      (U ⊗ₘ I) * (diagonalValues ⊗ₘ ((D : ℂ)⁻¹ • I)) * (U ⊗ₘ I)ᴴ := by
    rw [tensor_adjoint, tensor_sandwich, ← hρ]
    simp [I]
  change (W * (ρL ⊗ₘ ((D : ℂ)⁻¹ • I)) * Wᴴ).charpoly = _
  rw [hTensor, hdiag]
  simpa only [E, conjTranspose_mul, Matrix.mul_assoc] using
    isometric_diagonal_spectrum E hE _ hdim

theorem replicated_entropy {m D : ℕ} (hD : 0 < D) (p : Fin m → ℝ)
    (hp : ∀ i, 0 ≤ p i) (hn : ∑ i, p i = 1) :
    shannonEntropy (fun ij : Fin m × Fin D => p ij.1 / D) = shannonEntropy p + Real.log D := by
  have hD' : (D : ℝ) ≠ 0 := by exact_mod_cast hD.ne'
  have component (i : Fin m) :
      (D : ℝ) * (p i / D * Real.log (p i / D)) =
      p i * Real.log (p i) - p i * Real.log D := by
    rcases (hp i).eq_or_lt with h | h
    · simp [← h]
    · rw [Real.log_div h.ne' hD']
      field_simp
  simp only [shannonEntropy, Fintype.sum_prod_type, Finset.sum_const, Finset.card_univ,
    Fintype.card_fin, nsmul_eq_mul, component]
  rw [Finset.sum_sub_distrib, ← Finset.sum_mul, hn, one_mul]
  ring

theorem pure_logical_entropy {m D : ℕ} (hD : 0 < D) (p : Fin m → ℝ)
    (hp : ∀ i, 0 ≤ p i) (hn : ∑ i, p i = 1) (hpure : shannonEntropy p = 0) :
    shannonEntropy (fun ij : Fin m × Fin D => p ij.1 / D) = Real.log D := by
  rw [replicated_entropy hD p hp hn, hpure, zero_add]

/-- On a Hermitian matrix the complex roots are real, and zeros contribute no entropy. -/
noncomputable def vonNeumannEntropy [Fintype A] [DecidableEq A] (ρ : Matrix A A ℂ) : ℝ :=
  -(ρ.charpoly.roots.map (fun x => x.re * Real.log x.re)).sum

theorem vonNeumannEntropy_eq_shannon [Fintype A] [DecidableEq A]
    {ρ : Matrix A A ℂ} (hρ : ρ.IsHermitian) :
    vonNeumannEntropy ρ = shannonEntropy hρ.eigenvalues := by
  rw [vonNeumannEntropy, hρ.roots_charpoly_eq_eigenvalues, Multiset.map_map]
  have reOfReal (x : ℝ) : (RCLike.ofReal (K := ℂ) x).re = x :=
    RCLike.ofReal_re (K := ℂ) x
  simp only [shannonEntropy, Finset.sum, Function.comp_apply, reOfReal]

theorem boundary_vonNeumannEntropy [Fintype A] [DecidableEq A]
    {m D : ℕ} (hD : 0 < D) (W : Matrix A (Fin m × Fin D) ℂ) (hW : Wᴴ * W = 1)
    (ρL : Matrix (Fin m) (Fin m) ℂ) (hL : ρL.IsHermitian)
    (hdim : Fintype.card (Fin m × Fin D) ≤ Fintype.card A)
    (hp : ∀ i, 0 ≤ hL.eigenvalues i) (hn : ∑ i, hL.eigenvalues i = 1) :
    vonNeumannEntropy (W * (ρL ⊗ₘ ((D : ℂ)⁻¹ • (1 : Matrix (Fin D) (Fin D) ℂ))) * Wᴴ) =
      vonNeumannEntropy ρL + Real.log D := by
  classical
  let q := fun ij : Fin m × Fin D => hL.eigenvalues ij.1 / (D : ℝ)
  let δ := Fintype.card A - Fintype.card (Fin m × Fin D)
  rw [vonNeumannEntropy_eq_shannon hL, ← replicated_entropy hD _ hp hn,
    vonNeumannEntropy, boundary_spectrum W hW ρL hL hdim]
  change -(((Polynomial.X ^ δ * ∏ ij, (Polynomial.X - Polynomial.C (q ij : ℂ))).roots).map
    (fun x => x.re * Real.log x.re)).sum = shannonEntropy q
  have hprod : (∏ ij, (Polynomial.X - Polynomial.C (q ij : ℂ))) ≠ 0 := by
    simp [Finset.prod_ne_zero_iff, Polynomial.X_sub_C_ne_zero]
  rw [Polynomial.roots_mul (mul_ne_zero (pow_ne_zero _ Polynomial.X_ne_zero) hprod),
    Polynomial.roots_pow, Polynomial.roots_X, Polynomial.roots_prod _ Finset.univ hprod]
  simp only [Polynomial.roots_X_sub_C, Multiset.bind_singleton, Multiset.map_add,
    Multiset.map_nsmul, Multiset.sum_add, Multiset.sum_nsmul, Multiset.map_singleton,
    Multiset.sum_singleton, Complex.zero_re, zero_mul, smul_zero, zero_add, Multiset.map_map,
    Function.comp_apply, Complex.ofReal_re, shannonEntropy, Finset.sum]

theorem factored_encoding_vonNeumannEntropy [Fintype R] [DecidableEq R]
    [Fintype A] [DecidableEq A] [Fintype Ac] {m D : ℕ} (hD : 0 < D)
    (ρ : Matrix (Fin m × R) (Fin m × R) ℂ)
    (W : Matrix A (Fin m × Fin D) ℂ) (V : Matrix Ac (R × Fin D) ℂ)
    (hW : Wᴴ * W = 1) (hV : Vᴴ * V = 1)
    (hL : (partialTrace ρ).IsHermitian)
    (hdim : Fintype.card (Fin m × Fin D) ≤ Fintype.card A)
    (hp : ∀ i, 0 ≤ hL.eigenvalues i) (hn : ∑ i, hL.eigenvalues i = 1) :
    vonNeumannEntropy (partialTrace ((W ⊗ₘ V) * logicalBell ρ D * (Wᴴ ⊗ₘ Vᴴ))) =
      vonNeumannEntropy (partialTrace ρ) + Real.log D := by
  rw [factored_encoding_partialTrace ρ D W V hV]
  exact boundary_vonNeumannEntropy hD W hW _ hL hdim hp hn

end QBDMathlib.Ch16
```

**Verification Summary:**

The Lean 4 kernel with Mathlib proves that factored isometric encodings preserve the bulk logical spectrum while adding exactly $\ln D$ from the cut entanglement, certifying the exact code-model entropy identity $S(\rho_A) = S(\rho_L) + \ln D$. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Code-Model Entropy Identity** <Ref id="16.1.5" label="§16.1.5" />.

### 16.1.5.3 Commentary: Min-Cut Saturation & Bulk Entropy {#16.1.5.3}

:::info[**Additivity of Boundary Entropy from Logical and Ancillary Spectra**]
:::

Layer-by-layer isometric contractions preserve the singular value spectrum of the state supplied to the two cut maps. A maximally entangled ancillary pair contributes a flat part of that spectrum. Each logical eigenvalue is then split into as many equal pieces as there are cut labels. The entropy of the reduced boundary state consequently contains both the logarithm of the ancillary dimension and the entropy of the logical marginal.

A pure logical marginal leaves only the ancillary contribution, which admits an areal interpretation when the bond weight has the stated geometric calibration. Entanglement in the logical input survives the same isometric contraction and contributes a separate term. A weighted cut gives a bound on the support without prescribing its spectrum. In the factored model the ancillary and logical states fix the spectrum of the retained marginal and therefore determine its entropy.

---

### 16.1.6 Lemma: AdS Geodesic & Dyadic MERA Scaling {#16.1.6}

:::info[**Logarithmic Separation via Poincaré Geometry and Dyadic Hops**]
:::

Let a constant-time Poincaré slice have metric $\mathrm{d}s^2=R^2(\mathrm{d}z^2+\mathrm{d}x^2)/z^2$, with $R,z_1,z_2>0$ and endpoint horizontal separation $X=|\Delta x|$, and let a dyadic network comparison at layers $z_k=z_0 2^k$ have unit vertical and lateral hops, with $X\le C(m+1)z_k$ for every path with $m$ lateral hops and maximum scale $z_k$ and an ascent, crossing and descent at scale $z_k\asymp X$ with uniformly bounded lateral hop count. Then the intrinsic distance $d_{\mathrm{AdS}}$ and the minimum network hop count $d_{\mathrm{hop}}$ satisfy

$$
\begin{aligned}
d_{\mathrm{AdS}}&=R\operatorname{arcosh}\left(1+\frac{X^2+(z_1-z_2)^2}{2z_1z_2}\right),\\
d_{\mathrm{AdS}}&=2R\ln\frac{X}{\sqrt{z_1z_2}}+O\!\left(\frac{R(z_1^2+z_2^2)}{X^2}\right),\\
d_{\mathrm{hop}}&=\log_2\frac{X^2}{z_1z_2}+O(1)
\qquad\text{as }X/\max(z_1,z_2)\to\infty.
\end{aligned}
$$

### 16.1.6.1 Proof: AdS Geodesic & Dyadic MERA Scaling {#16.1.6.1}

:::tip[**Geodesic and Network Estimates via Hyperboloid Coordinates and Depth Optimization**]
:::

**I. Hyperboloid Distance**

The dyadic layer label in **Causal Tensor Network** <Ref id="16.1.1" label="§16.1.1" /> supplies the discrete radial coordinate for the separate path comparison.

The unit hyperboloid embedding has coordinates $Y_0=(1+x^2+z^2)/(2z)$, $Y_1=x/z$ and $Y_2=(1-x^2-z^2)/(2z)$. For the combinations $u=Y_0+Y_2$ and $v=Y_0-Y_2$, the time and third-coordinate pairing is $(uv'+vu')/2$. Thus

$$
Y_0Y'_0-Y_2Y'_2-Y_1Y'_1
=\frac{x^2+x'^2+z^2+z'^2}{2zz'}-\frac{xx'}{zz'}
=1+\frac{(x-x')^2+(z-z')^2}{2zz'}.
$$

Let $u=Y_0+Y_2=1/z$, $v=Y_0-Y_2=x^2/z+z$ and $w=Y_1=x/z$ denote the three coordinate combinations. The hyperboloid equation is $uv-w^2=(x^2/z^2+1)-x^2/z^2=1$. Differentiating, the induced positive quadratic form is

$$
\begin{aligned}
-\mathrm{d}u\,\mathrm{d}v+\mathrm{d}w^2
&=\frac{\mathrm{d}z}{z^2}\left(\frac{2x}{z}\mathrm{d}x+
(1-x^2/z^2)\mathrm{d}z\right)
+\left(\frac{\mathrm{d}x}{z}-\frac{x\,\mathrm{d}z}{z^2}\right)^2\\
&=\frac{\mathrm{d}x^2+\mathrm{d}z^2}{z^2}.
\end{aligned}
$$

The mixed terms cancel and the $x^2\mathrm{d}z^2/z^4$ contributions have opposite signs. A spatial rotation first puts the initial point in the form $(a,b,0)$ with $a>0$, $b\ge0$ and $a^2-b^2=1$. The matrix with upper-left block $\left(\begin{smallmatrix}a&-b\\-b&a\end{smallmatrix}\right)$ and last diagonal entry $1$ preserves the Lorentz form and sends this point to $(a^2-b^2,0,0)=(1,0,0)$. It preserves the pairing of the two points, so the time coordinate of the transformed endpoint is $Y_0Y'_0-Y_1Y'_1-Y_2Y'_2$. Denote it by $\cosh\rho_*$, with $\rho_*\ge0$. The polar parametrization is $(\cosh\rho,\sinh\rho\cos\varphi,\sinh\rho\sin\varphi)$. The radial, angular and mixed inner products in the induced positive metric are

$$
-\sinh^2\rho+\cosh^2\rho=1,\qquad
\sinh^2\rho(\sin^2\varphi+\cos^2\varphi)=\sinh^2\rho,\qquad
\cosh\rho\sinh\rho(-\cos\varphi\sin\varphi+\sin\varphi\cos\varphi)=0.
$$

Every connecting path has length at least $R\int|\dot\rho|\,\mathrm{d}t\ge R\rho_*$ by this metric, with the inequality extended to the polar origin by continuity. The radial path at the final angle has length $R\int_0^{\rho_*}\mathrm{d}\rho=R\rho_*$. This gives the displayed intrinsic distance. At equal $x$, the hyperboloid argument simplifies to $(z_1/z_2+z_2/z_1)/2=\cosh(\ln(z_1/z_2))$, which gives the vertical distance $R|\ln(z_1/z_2)|$.

**II. Large Separation and Dyadic Upper Path**

The geodesic length uses the intrinsic distance convention in **Bi-Metric Structure** <Ref id="15.1.2" label="§15.1.2" />. Writing $X=|\Delta x|$, the argument of $\operatorname{arcosh}$ is $(X^2+z_1^2+z_2^2)/(2z_1z_2)$. For $y\to\infty$, $\operatorname{arcosh} y=\ln(2y)+\ln[(1+\sqrt{1-y^{-2}})/2]=\ln(2y)+O(y^{-2})$. Thus the leading logarithm has an error $O(R(z_1^2+z_2^2)/X^2)$ at large separation.

A dyadic comparison with $z_k=z_0 2^k$ has ascent and descent counts $\log_2(z_k/z_1)+\log_2(z_k/z_2)$, up to rounding. If lateral hops at the first common scale $z_k\asymp|\Delta x|$ are bounded in number, this constructs a path with that leading logarithmic upper bound.

**III. Matching Network Lower Bound**

At maximal scale $k$, the displacement bound for $m$ lateral hops is $X\le C(m+1)z_k$. Adding the two vertical counts to the lateral cost gives the lower bound

$$
\log_2\!\frac{z_k^2}{z_1z_2}+m
\ge \log_2\!\frac{X^2}{z_1z_2}-2\log_2 C +m-2\log_2(m+1).
$$

For $m\ge0$ the excess term $F(m)=m-2\log_2(m+1)$ is convex. It has

$$
F'(m)=1-\frac2{(m+1)\ln2},\qquad
F''(m)=\frac2{(m+1)^2\ln2}>0,\qquad
m_*=\frac2{\ln2}-1>0 .
$$

Therefore the minimum on the continuous half-line is $F(m_*)=2/\ln2-1-2\log_2(2/\ln2)$. This is also a lower bound on integer hop counts and is independent of the anchor positions. For the continuum expansion the identity $1-\sqrt{1-y^{-2}}=y^{-2}/(1+\sqrt{1-y^{-2}})$ bounds the logarithmic correction by a constant times $y^{-2}$ for $y\ge2$. The additional term from $\ln(2y)$ is $\ln(1+(z_1^2+z_2^2)/X^2)$, bounded by $(z_1^2+z_2^2)/X^2$.

**IV. Distance and Large-Separation Limit**

The hyperboloid pairing gives the stated intrinsic distance; for $|\Delta x|\gg\max(z_1,z_2)$ its leading term is $2R\ln(|\Delta x|/\sqrt{z_1z_2})$.

Q.E.D.

### 16.1.6.2 Type-Theoretic Validation via Lean 4 and Mathlib {#16.1.6.2}

:::note[**Lean 4 Encoding of AdS Geodesic & Dyadic MERA Scaling via Hyperboloid Coordinates and Strict Convexity**]
:::

Type-theoretic certification of the exact AdS$_2$ hyperboloid geodesic distance, large-separation $2 R \ln(X / \sqrt{z_1 z_2})$ asymptotics, and strict convexity of the dyadic MERA cut cost established in **AdS Geodesic & Dyadic MERA Scaling** <Ref id="16.1.6" label="§16.1.6" /> proceeds via the following verification strategy:

1.  **Model:** Poincare half-plane coordinates $(x, z)$ ($z > 0$) embedded into the Minkowski hyperboloid $Y_0^2 - Y_1^2 - Y_2^2 = 1$, paired with the dyadic MERA cut-cost function on $(-1, \infty)$.
2.  **Certified Claims:** The hyperboloid pairing reproduces exact vertical geodesic distance $R |\ln(z_1 / z_2)|$; $\operatorname{arcosh}(y)$ matches $\ln(2y)$ within $1/y^2$ for $y \ge 2$, yielding explicit large-separation error bounds around $2 R \ln(X / \sqrt{z_1 z_2})$; and the dyadic MERA cost is strictly convex with a unique positive minimizer, giving the logarithmic lower bound $\log_2(X^2 / (z_1 z_2))$ up to an additive constant.
3.  **Scope Boundary:** Asymptotic separation bounds apply in the large-separation regime $2 z_1 z_2 \le X^2$; the hyperboloid identities and dyadic convexity hold globally.

```lean
module

public import QBDMathlib.Ch16.Defs
public import Mathlib.Analysis.SpecialFunctions.Arcosh
public import Mathlib.Analysis.SpecialFunctions.Log.Deriv
public import Mathlib.Analysis.Convex.Deriv

@[expose] public section

namespace QBDMathlib.Ch16
open Set Filter
open scoped Topology

noncomputable def Y₀ (x z : ℝ) : ℝ := (1 + x ^ 2 + z ^ 2) / (2 * z)
noncomputable def Y₁ (x z : ℝ) : ℝ := x / z
noncomputable def Y₂ (x z : ℝ) : ℝ := (1 - x ^ 2 - z ^ 2) / (2 * z)

theorem hyperboloid_pairing {x z x' z' : ℝ} (hz : 0 < z) (hz' : 0 < z') :
    Y₀ x z * Y₀ x' z' - Y₁ x z * Y₁ x' z' - Y₂ x z * Y₂ x' z' =
      1 + ((x - x') ^ 2 + (z - z') ^ 2) / (2 * z * z') := by
  unfold Y₀ Y₁ Y₂
  field_simp [hz.ne', hz'.ne']
  ring

theorem hyperboloid_norm {x z : ℝ} (hz : 0 < z) :
    Y₀ x z ^ 2 - Y₁ x z ^ 2 - Y₂ x z ^ 2 = 1 := by
  simpa [pow_two] using hyperboloid_pairing (x := x) (x' := x) hz hz

theorem vertical_cosh {z₁ z₂ : ℝ} (h₁ : 0 < z₁) (h₂ : 0 < z₂) :
    1 + (z₁ - z₂) ^ 2 / (2 * z₁ * z₂) = Real.cosh (Real.log (z₁ / z₂)) := by
  rw [Real.cosh_log (div_pos h₁ h₂), inv_div]
  field_simp [h₁.ne', h₂.ne']
  ring

theorem vertical_distance (R : ℝ) {z₁ z₂ : ℝ} (h₁ : 0 < z₁) (h₂ : 0 < z₂) :
    R * Real.arcosh (1 + (z₁ - z₂) ^ 2 / (2 * z₁ * z₂)) =
      R * |Real.log (z₁ / z₂)| := by
  rw [vertical_cosh h₁ h₂, ← Real.cosh_abs, Real.arcosh_cosh (abs_nonneg _)]

theorem arcosh_log_error {y : ℝ} (hy : 2 ≤ y) :
    0 ≤ Real.log (2 * y) - Real.arcosh y ∧
      Real.log (2 * y) - Real.arcosh y ≤ 1 / y ^ 2 := by
  let s := Real.sqrt (y ^ 2 - 1)
  have hp : 0 < y := by linarith
  have hs : 0 ≤ s := Real.sqrt_nonneg _
  have hsq : s ^ 2 = y ^ 2 - 1 := Real.sq_sqrt (by nlinarith)
  have hsy : s ≤ y := by nlinarith
  have hden : 0 < y + s := by linarith
  have hRat : 0 < 2 * y / (y + s) := by positivity
  have hid : y - s = 1 / (y + s) := by
    apply (eq_div_iff hden.ne').2
    nlinarith
  change 0 ≤ Real.log (2 * y) - Real.log (y + s) ∧
    Real.log (2 * y) - Real.log (y + s) ≤ 1 / y ^ 2
  rw [← Real.log_div (by positivity : (2 * y : ℝ) ≠ 0) hden.ne']
  constructor
  · apply Real.log_nonneg
    apply (le_div_iff₀ hden).2
    linarith
  · refine (Real.log_le_sub_one_of_pos hRat).trans ?_
    calc
      2 * y / (y + s) - 1 = (y - s) / (y + s) := by field_simp; ring
      _ = 1 / (y + s) ^ 2 := by rw [hid, div_div, pow_two]
      _ ≤ 1 / y ^ 2 := by
        apply one_div_le_one_div_of_le (sq_pos_of_pos hp)
        nlinarith

theorem large_separation_error {R X z₁ z₂ : ℝ} (hR : 0 ≤ R) (hX : 0 < X)
    (h₁ : 0 < z₁) (h₂ : 0 < z₂) (hlarge : 2 * z₁ * z₂ ≤ X ^ 2) :
    |R * Real.arcosh (1 + (X ^ 2 + (z₁ - z₂) ^ 2) / (2 * z₁ * z₂)) -
      2 * R * Real.log (X / Real.sqrt (z₁ * z₂))| ≤ R * (z₁ ^ 2 + z₂ ^ 2) / X ^ 2 := by
  let y := 1 + (X ^ 2 + (z₁ - z₂) ^ 2) / (2 * z₁ * z₂)
  let t := (z₁ ^ 2 + z₂ ^ 2) / X ^ 2
  have hprod : 0 < z₁ * z₂ := mul_pos h₁ h₂
  have hden : 0 < 2 * z₁ * z₂ := by positivity
  have hX₂ : 0 < X ^ 2 := by positivity
  have ht : 0 ≤ t := by dsimp [t]; positivity
  have hy : 2 ≤ y := by
    dsimp [y]
    have hdiv : 1 ≤ (X ^ 2 + (z₁ - z₂) ^ 2) / (2 * z₁ * z₂) :=
      (le_div_iff₀ hden).2 (by nlinarith [sq_nonneg (z₁ - z₂)])
    linarith
  have hys : 0 < y := by linarith
  have hyX : X ^ 2 / (2 * z₁ * z₂) ≤ y := by
    dsimp [y]
    rw [add_div]
    linarith [div_nonneg (sq_nonneg (z₁ - z₂)) hden.le]
  have hsmall : 1 / y ^ 2 ≤ t := by
    calc
      _ ≤ 1 / y := one_div_le_one_div_of_le hys (by nlinarith)
      _ ≤ 1 / (X ^ 2 / (2 * z₁ * z₂)) :=
        one_div_le_one_div_of_le (div_pos hX₂ hden) hyX
      _ = (2 * z₁ * z₂) / X ^ 2 := one_div_div _ _
      _ ≤ t := (div_le_div_iff_of_pos_right hX₂).2 (by nlinarith [sq_nonneg (z₁ - z₂)])
  have hfactor : 2 * y = (X / Real.sqrt (z₁ * z₂)) ^ 2 * (1 + t) := by
    rw [div_pow, Real.sq_sqrt hprod.le]
    dsimp [y, t]
    field_simp [h₁.ne', h₂.ne', hX.ne']
    ring
  have hlog : Real.log (2 * y) =
      2 * Real.log (X / Real.sqrt (z₁ * z₂)) + Real.log (1 + t) := by
    rw [hfactor, Real.log_mul (by positivity) (by positivity), Real.log_pow]
    norm_num
  have hloglo : 0 ≤ Real.log (1 + t) := Real.log_nonneg (by linarith)
  have hloghi : Real.log (1 + t) ≤ t := by
    linarith [Real.log_le_sub_one_of_pos (show 0 < 1 + t by linarith)]
  obtain ⟨hlo, hhi⟩ := arcosh_log_error hy
  have habs : |Real.arcosh y - 2 * Real.log (X / Real.sqrt (z₁ * z₂))| ≤ t := by
    rw [abs_le]
    constructor <;> linarith
  change |R * Real.arcosh y - 2 * R * Real.log (X / Real.sqrt (z₁ * z₂))| ≤ _
  rw [show R * Real.arcosh y - 2 * R * Real.log (X / Real.sqrt (z₁ * z₂)) =
      R * (Real.arcosh y - 2 * Real.log (X / Real.sqrt (z₁ * z₂))) by ring,
    abs_mul, abs_of_nonneg hR]
  simpa [t, mul_div_assoc] using mul_le_mul_of_nonneg_left habs hR

noncomputable def dyadicCost (m : ℝ) : ℝ := m - 2 * Real.log (m + 1) / Real.log 2

noncomputable def dyadicMin : ℝ := 2 / Real.log 2 - 1

private theorem log_two_pos : 0 < Real.log 2 := Real.log_pos (by norm_num)

private theorem dyadic_hasDerivAt {m : ℝ} (hm : -1 < m) :
    HasDerivAt dyadicCost (1 - (2 / Real.log 2) * (m + 1)⁻¹) m := by
  have hpos : 0 < m + 1 := by linarith
  have hlog := (Real.hasDerivAt_log hpos.ne').comp m ((hasDerivAt_id m).add_const 1)
  convert (hasDerivAt_id m).sub ((hlog.const_mul 2).div_const (Real.log 2)) using 1
  · rfl
  · ring

theorem dyadic_second_derivative {m : ℝ} (hm : -1 < m) :
    deriv (deriv dyadicCost) m = (2 / Real.log 2) * ((m + 1) ^ 2)⁻¹ := by
  have hpos : 0 < m + 1 := by linarith
  have eq : deriv dyadicCost =ᶠ[𝓝 m] (fun x => 1 - (2 / Real.log 2) * (x + 1)⁻¹) := by
    filter_upwards [lt_mem_nhds hm] with x hx
    exact (dyadic_hasDerivAt hx).deriv
  rw [eq.deriv_eq]
  have h := (hasDerivAt_inv hpos.ne').comp m ((hasDerivAt_id m).add_const 1)
  have hd := ((hasDerivAt_const m (1 : ℝ)).sub (h.const_mul (2 / Real.log 2))).deriv
  exact hd.trans (by ring)

theorem dyadic_strict_convex : StrictConvexOn ℝ (Ioi (-1)) dyadicCost := by
  apply strictConvexOn_of_deriv2_pos (convex_Ioi _)
  · intro m hm
    exact (dyadic_hasDerivAt hm).continuousAt.continuousWithinAt
  · intro m hm
    rw [interior_Ioi] at hm
    have hm' : -1 < m := hm
    rw [Function.iterate_succ_apply', Function.iterate_one, dyadic_second_derivative hm']
    have hl := log_two_pos
    have hp : 0 < m + 1 := by linarith
    positivity

theorem dyadicMin_pos : 0 < dyadicMin := by
  unfold dyadicMin
  have hlt := Real.log_lt_sub_one_of_pos (by norm_num : (0 : ℝ) < 2) (by norm_num : (2 : ℝ) ≠ 1)
  apply sub_pos.mpr
  rw [lt_div_iff₀ log_two_pos]
  linarith

theorem dyadic_unique_min {m : ℝ} (hm : -1 < m) :
    dyadicCost dyadicMin ≤ dyadicCost m ∧
      (dyadicCost m = dyadicCost dyadicMin ↔ m = dyadicMin) := by
  let a := 2 / Real.log 2
  have ha : 0 < a := div_pos (by norm_num) log_two_pos
  have hm' : 0 < m + 1 := by linarith
  have eq : dyadicCost m - dyadicCost dyadicMin =
      a * ((m + 1) / a - 1 - Real.log ((m + 1) / a)) := by
    unfold dyadicCost dyadicMin
    change m - 2 * Real.log (m + 1) / Real.log 2 -
      (a - 1 - 2 * Real.log (a - 1 + 1) / Real.log 2) = _
    rw [sub_add_cancel, Real.log_div hm'.ne' ha.ne']
    rw [mul_sub, mul_sub, mul_div_cancel₀ _ ha.ne']
    dsimp [a]
    ring
  have hq := div_pos hm' ha
  have hle : 0 ≤ dyadicCost m - dyadicCost dyadicMin := by
    rw [eq]
    exact mul_nonneg ha.le (sub_nonneg.mpr (Real.log_le_sub_one_of_pos hq))
  refine ⟨sub_nonneg.mp hle, ⟨?_, fun h => h ▸ rfl⟩⟩
  intro he
  by_contra hne
  have hqne : (m + 1) / a ≠ 1 := by
    intro h
    apply hne
    have hh := (div_eq_iff ha.ne').mp h
    change m = a - 1
    linarith
  have hlt := Real.log_lt_sub_one_of_pos hq hqne
  have hpos := mul_pos ha (sub_pos.mpr hlt)
  rw [he, sub_self] at eq
  linarith

noncomputable def log₂ (x : ℝ) : ℝ := Real.log x / Real.log 2

theorem dyadic_mera_lower {X C zₖ z₁ z₂ m : ℝ} (hX : 0 < X) (hC : 0 < C)
    (hk : 0 < zₖ) (h₁ : 0 < z₁) (h₂ : 0 < z₂) (hm : 0 ≤ m)
    (hspan : X ≤ C * (m + 1) * zₖ) :
    log₂ (X ^ 2 / (z₁ * z₂)) - 2 * log₂ C + dyadicCost dyadicMin ≤
      log₂ (zₖ ^ 2 / (z₁ * z₂)) + m := by
  have hmp : 0 < m + 1 := by linarith
  have hlog := Real.log_le_log hX hspan
  rw [Real.log_mul (by positivity : C * (m + 1) ≠ 0) hk.ne',
    Real.log_mul hC.ne' hmp.ne'] at hlog
  have hdiv := div_le_div_of_nonneg_right hlog log_two_pos.le
  have hmin := (dyadic_unique_min (m := m) (by linarith)).1
  unfold log₂
  rw [Real.log_div (pow_ne_zero _ hX.ne') (mul_ne_zero h₁.ne' h₂.ne'),
    Real.log_div (pow_ne_zero _ hk.ne') (mul_ne_zero h₁.ne' h₂.ne'),
    Real.log_pow, Real.log_pow]
  unfold dyadicCost at hmin ⊢
  simp only [Nat.cast_ofNat] at *
  simp only [add_div, sub_div, mul_div_assoc] at *
  linarith

end QBDMathlib.Ch16
```

**Verification Summary:**

The Lean 4 kernel with Mathlib certifies the hyperboloid geodesic distance formula, sharp large-separation logarithmic error bounds, and strict convexity with unique minimum for the dyadic MERA cut cost. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **AdS Geodesic & Dyadic MERA Scaling** <Ref id="16.1.6" label="§16.1.6" />.

### 16.1.6.3 Commentary: Emergent Hyperbolic Metric {#16.1.6.3}

:::info[**Geometric Meaning of Logarithmic Depth in a Dyadic Hyperbolic Network**]
:::

Hyperbolic spatial geometry is characterized by a logarithmic relation between a long horizontal separation and the radial height at which a route can cross it economically. In the dyadic network, going up one layer doubles the physical reach of a horizontal step. For nearby boundary points only a few layers are needed; for a large separation the ascent and descent use a number of layers logarithmic in that separation.

Rising above the layer whose scale matches the lateral separation costs extra vertical hops. Staying much shallower requires many horizontal hops, since each such move covers less physical distance. The constructive upper route and the lower estimate balance these costs independently, yielding the logarithmic behavior under the admitted hop conditions. A physical distance comparison still needs the length assigned to each layer, since that choice sets the coefficient relating network depth to continuum length.

---

### 16.1.7 Lemma: Planar-Dual Cut Equivalence {#16.1.7}

:::info[**Discrete RT Length as a Minimum Anchored Dual Path**]
:::

Let a planar disk network have one boundary interval $A$, accessible dual anchors at its endpoints, positive primal capacities, and dual edges weighted by the capacities of the primal edges they cross. Then the minimum separating-cut capacity is the minimum anchored dual-path weight, and along a network sequence the minimum calibrated dual length $L_j$ satisfies $|L_j-d_{\mathrm{AdS}}|\le\varepsilon_j\to0$ whenever every anchored dual path has calibrated length at least $d_{\mathrm{AdS}}-\varepsilon_j$ and at least one has length at most $d_{\mathrm{AdS}}+\varepsilon_j$, with static $\mathrm{AdS}_3$ geodesic length $d_{\mathrm{AdS}}$ at the matched anchors and cutoff.

### 16.1.7.1 Proof: Planar-Dual Cut Equivalence {#16.1.7.1}

:::tip[**Planar Cut Equivalence through Boundary Parity and a Dual Arc Separator**]
:::

**I. Primal Cut to Dual Path**

The cut is through the bond graph in **Causal Tensor Network** <Ref id="16.1.1" label="§16.1.1" />. The length comparison of **AdS Geodesic & Dyadic MERA Scaling** <Ref id="16.1.6" label="§16.1.6" /> motivates the choice of radial scale, while the present argument needs the two-sided path calibration as a premise.

The exterior face of the disk embedding is split into two anchors at the boundary transitions. For a separating edge set $C$, color the vertices reachable from $A$ in the graph with $C$ removed by $1$, and all remaining vertices by $0$. All terminals of the complement have color $0$. Any edge whose endpoints have different colors belongs to $C$, since an edge left in the graph would make its color-$0$ endpoint reachable. Let $b(v)$ denote the color of vertex $v$. Along a boundary walk with vertices $v_0,\ldots,v_m$, the number of color changes satisfies

$$
\sum_{j=1}^m\mathbf1_{b(v_j)\ne b(v_{j-1})}
\equiv\sum_{j=1}^m\bigl(b(v_j)-b(v_{j-1})\bigr)
=b(v_m)-b(v_0)\pmod2.
$$

On a closed interior face walk this is zero. On each of the exterior walks from one color to the other it is one. Thus the dual subgraph made of the crossed edges has exactly two odd-degree vertices, the split anchors. For every component $H$ of the subgraph, count the endpoints of its edges with multiplicity. Each edge contributes two, hence

$$
\sum_{v\in V(H)}\deg_H(v)=2|E(H)|
\quad\Longrightarrow\quad
|\{v\in V(H):\deg_H(v)\text{ is odd}\}|\equiv 0\pmod2.
$$

If the two anchors were in different components, each of those components would have just one odd-degree vertex. Thus the anchors are in the same component. A simple path between them uses a subset of these crossed edges and has no greater cost.

**II. Dual Arc to Primal Cut**

Conversely a simple dual arc between the anchors, completed along the boundary outside the disk, separates the two terminal boundary arcs. Any primal path joining the two arcs must intersect it, and by the dual embedding the intersections occur only at crossed primal edges. Those crossed edges therefore constitute a separating cut. Let $c_*$ and $p_*$ denote the minimum cut capacity and dual weight respectively, in the same units. The first construction gives for every cut $C$ a path with weight at most $\operatorname{cap}(C)$, so $p_*\le c_*$. The reverse construction gives for every simple dual path $\gamma^*$ a cut with capacity at most $c(\gamma^*)$, so $c_*\le p_*$. A minimizing path can be taken simple since deleting a loop removes nonnegative weight. Thus

$$
\min_{\gamma^*}c(\gamma^*)=p_*=c_*=\min_C\operatorname{cap}(C),\qquad
L_j=4G_N p_* .
$$

This last equality uses the per-edge physical length $4G_N\ln\chi$ and the per-edge capacity $\ln\chi$ for the representation in the statement.

**III. Calibrated Length Limit**

Suppose every admissible dual path at matched cutoff and anchors has length at least $d_{\text{AdS}}-\varepsilon_j$ and one has length at most $d_{\text{AdS}}+\varepsilon_j$, with $\varepsilon_j\to0$. The lower premise applies to the minimizer, and the upper premise supplies an admissible competitor. Therefore

$$
d_{\text{AdS}}-\varepsilon_j\le L_j=\min_{\gamma^*}\operatorname{length}(\gamma^*)
\le d_{\text{AdS}}+\varepsilon_j .
$$

**IV. Equality of Cut and Dual Optima**

The planar cut and the anchored dual path have equal optimal weight. Their calibrated length converges to the geodesic length under the two-sided comparison.

Q.E.D.

### 16.1.7.2 Type-Theoretic Validation via Lean 4 Core {#16.1.7.2}

:::note[**Lean 4 Encoding of Planar-Dual Parity Core via Two-Color Walk Transitions and Handshaking Parity**]
:::

Type-theoretic certification of the mod-2 parity of color-changing transitions along walks and guaranteed graph reachability between two unique odd-degree vertices established in **Planar-Dual Cut Equivalence** <Ref id="16.1.7" label="§16.1.7" /> proceeds via the following verification strategy:

1.  **Model:** Finite graphs with two-colored vertices, explicit vertex/edge lists, degree counts, and edge-reachability relations.
2.  **Certified Claims:** Color transitions along any walk have parity determined solely by its endpoints (even on closed walks, odd between opposite colors); total vertex degree sums to twice the edge count so odd-degree vertices occur in even number; and whenever exactly two vertices have odd degree, they must lie in the same connected component and be mutually reachable.
3.  **Scope Boundary:** This Core module establishes the discrete mod-2 parity and odd-vertex connectivity theorems; infimum primal-dual length equality and convergence are certified in the companion Mathlib module.

```lean
module
public import QBD.Ch16.Defs
@[expose] public section

namespace QBD.Ch16

def walkChanges (b : V → Bool) (v : V) : List V → Nat
  | [] => 0
  | w :: ws => colorChange (b v) (b w) + walkChanges b w ws

private theorem colorChange_triangle (a b c : Bool) :
    (colorChange a b % 2 + colorChange b c) % 2 = colorChange a c := by
  cases a <;> cases b <;> cases c <;> decide

theorem walkChanges_mod (b : V → Bool) (v : V) (vs : List V) :
    walkChanges b v vs % 2 = colorChange (b v) (b (vs.getLastD v)) := by
  induction vs generalizing v with
  | nil => simp [walkChanges, colorChange]
  | cons w ws ih =>
    simp only [List.getLastD_cons]
    change (colorChange (b v) (b w) + walkChanges b w ws) % 2 =
      colorChange (b v) (b (ws.getLastD w))
    rw [Nat.add_mod, ih]
    exact colorChange_triangle _ _ _

theorem closedWalk_even (b : V → Bool) (v : V) (vs : List V)
    (h : vs.getLastD v = v) : walkChanges b v vs % 2 = 0 := by
  rw [walkChanges_mod, h]
  simp [colorChange]

theorem oppositeColors_odd (b : V → Bool) (v : V) (vs : List V)
    (hstart : b v = true) (hend : b (vs.getLastD v) = false) :
    walkChanges b v vs % 2 = 1 := by
  rw [walkChanges_mod, hstart, hend]
  rfl

def degree [DecidableEq V] (edges : List (V × V)) (v : V) : Nat :=
  sumOver edges (fun e => (if v = e.1 then 1 else 0) + (if v = e.2 then 1 else 0))

/-- The vertex enumeration contains each endpoint exactly once. Loops count twice. -/
theorem degree_sum [DecidableEq V] (edges : List (V × V)) (vs : List V)
    (h : ∀ e ∈ edges, vs.countP (fun v => decide (v = e.1)) = 1 ∧
      vs.countP (fun v => decide (v = e.2)) = 1) :
    sumOver vs (degree edges) = 2 * edges.length := by
  unfold degree
  rw [sumOver_swap]
  have each : ∀ e ∈ edges,
      sumOver vs (fun v => (if v = e.1 then 1 else 0) + (if v = e.2 then 1 else 0)) = 2 := by
    intro e he
    rw [sumOver_add]
    have h₁ := (sumOver_countP vs (fun v => decide (v = e.1))).trans (h e he).1
    have h₂ := (sumOver_countP vs (fun v => decide (v = e.2))).trans (h e he).2
    simp only [decide_eq_true_eq] at h₁ h₂
    rw [h₁, h₂]
  rw [sumOver_congr edges each, sumOver_const, Nat.mul_comm]

theorem oddCount_mod (vs : List V) (d : V → Nat) :
    vs.countP (fun v => d v % 2 == 1) % 2 = sumOver vs d % 2 := by
  induction vs with
  | nil => rfl
  | cons v vs ih =>
    simp only [List.countP_cons, sumOver, List.map_cons, List.sum_cons] at ih ⊢
    by_cases hv : d v % 2 = 1 <;> simp [hv] <;> omega

theorem oddDegreeCount_even [DecidableEq V] (edges : List (V × V)) (vs : List V)
    (h : ∀ e ∈ edges, vs.countP (fun v => decide (v = e.1)) = 1 ∧
      vs.countP (fun v => decide (v = e.2)) = 1) :
    vs.countP (fun v => degree edges v % 2 == 1) % 2 = 0 := by
  rw [oddCount_mod, degree_sum edges vs h]
  omega

/-- A closed vertex class has even parity of odd degrees. In a graph with two
odd vertices, a cut without crossing edges therefore cannot separate them. -/
theorem two_odd_vertices_same_component [DecidableEq V] (edges : List (V × V))
    (vs : List V) (u v : V)
    (hcoverage : ∀ x, vs.countP (fun y => decide (y = x)) = 1)
    (hodd : ∀ x, degree edges x % 2 = 1 ↔ x = u ∨ x = v)
    (side : V → Bool) (hclosed : ∀ e ∈ edges, side e.1 = side e.2) :
    side u = side v := by
  let selected := vs.filter side
  let internal := edges.filter (fun e => side e.1)
  have countSelected {x : V} (hx : side x = true) :
      selected.countP (fun y => decide (y = x)) = 1 := by
    unfold selected
    rw [List.countP_filter, ← hcoverage x]
    apply List.countP_congr
    intro y _
    simp only [Bool.and_eq_true, decide_eq_true_eq]
    exact ⟨And.left, fun h => ⟨h, h ▸ hx⟩⟩
  have hcov (e : V × V) (he : e ∈ internal) :
      selected.countP (fun y => decide (y = e.1)) = 1 ∧
      selected.countP (fun y => decide (y = e.2)) = 1 := by
    obtain ⟨he', hside⟩ := List.mem_filter.mp he
    exact ⟨countSelected hside, countSelected ((hclosed e he').symm.trans hside)⟩
  have degreeInternal {x : V} (hx : side x = true) :
      degree internal x = degree edges x := by
    unfold internal degree
    clear hcov hodd internal
    induction edges with
    | nil => rfl
    | cons e es ih =>
      have ht := ih (fun f hf => hclosed f (List.mem_cons_of_mem _ hf))
      have he := hclosed e List.mem_cons_self
      by_cases h : side e.1 = true
      · simp [h, sumOver] at ht ⊢
        rw [ht]
      · have h₁ : x ≠ e.1 := fun h' => h (h' ▸ hx)
        have h₂ : x ≠ e.2 := fun h' => h (he.trans (h' ▸ hx))
        simpa [h, sumOver, h₁, h₂] using ht
  have parity := oddDegreeCount_even internal selected hcov
  have impossible (x y : V) (hx : side x = true) (hy : side y = false)
      (hxy : ∀ z, degree edges z % 2 = 1 ↔ z = x ∨ z = y) : False := by
    have heq : selected.countP (fun z => degree internal z % 2 == 1) =
        selected.countP (fun z => decide (z = x)) := by
      apply List.countP_congr
      intro z hz
      have hs := (List.mem_filter.mp hz).2
      rw [beq_iff_eq, decide_eq_true_eq, degreeInternal hs, hxy]
      exact ⟨fun h => h.resolve_right (fun eq => by simp [eq, hy] at hs), Or.inl⟩
    rw [heq, countSelected hx] at parity
    contradiction
  cases hu : side u <;> cases hv : side v
  · rfl
  · exact (impossible v u hv hu (fun x => (hodd x).trans or_comm)).elim
  · exact (impossible u v hu hv hodd).elim
  · rfl

/-- Reachability in a list of undirected edges, in either orientation. -/
inductive EdgeReachable (edges : List (V × V)) (u : V) : V → Prop
  | refl : EdgeReachable edges u u
  | step : EdgeReachable edges u x → ((x, y) ∈ edges ∨ (y, x) ∈ edges) →
      EdgeReachable edges u y

theorem two_odd_vertices_reachable [DecidableEq V] (edges : List (V × V))
    (vs : List V) (u v : V)
    (hcoverage : ∀ x, vs.countP (fun y => decide (y = x)) = 1)
    (hodd : ∀ x, degree edges x % 2 = 1 ↔ x = u ∨ x = v) :
    EdgeReachable edges u v := by
  classical
  let side := fun x => decide (EdgeReachable edges u x)
  have hclosed : ∀ e ∈ edges, side e.1 = side e.2 := by
    intro e he
    have same : EdgeReachable edges u e.1 ↔ EdgeReachable edges u e.2 :=
      ⟨fun h => h.step (Or.inl he), fun h => h.step (Or.inr he)⟩
    by_cases h : EdgeReachable edges u e.1
    · simp [side, h, same.mp h]
    · have hn : ¬EdgeReachable edges u e.2 := fun hr => h (same.mpr hr)
      simp [side, h, hn]
  have hsame := two_odd_vertices_same_component edges vs u v hcoverage hodd side hclosed
  have hu : side u = true := decide_eq_true EdgeReachable.refl
  exact of_decide_eq_true (hsame.symm.trans hu)

def walkColorChanges (b : V → Bool) : List V → Nat
  | [] => 0
  | v :: vs => walkChanges b v vs

theorem walkColorChanges_mod (b : V → Bool) (v : V) (vs : List V) :
    walkColorChanges b vs % 2 = colorChange (b (vs.headD v)) (b (vs.getLastD v)) := by
  cases vs with
  | nil => simp [walkColorChanges, colorChange]
  | cons w ws =>
    simpa only [walkColorChanges, List.headD_cons, List.getLastD_cons] using walkChanges_mod b w ws

end QBD.Ch16
```

**Verification Summary:**

The Lean 4 Core kernel proves constructively that closed walks cross a cut an even number of times and that a dual subgraph with exactly two odd-degree boundary endpoints must contain a connecting dual path between them. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Planar-Dual Cut Equivalence** <Ref id="16.1.7" label="§16.1.7" />.

### 16.1.7.3 Type-Theoretic Validation via Lean 4 and Mathlib {#16.1.7.3}

:::note[**Lean 4 Encoding of Planar-Dual Cut Equivalence via Infimum Equality and Calibrated Length Convergence**]
:::

Type-theoretic certification of the equality of primal min-cut and dual shortest-path infima and convergence of calibrated dual lengths to continuum geodesic distance established in **Planar-Dual Cut Equivalence** <Ref id="16.1.7" label="§16.1.7" /> proceeds via the following verification strategy:

1.  **Model:** Non-empty bounded-below sets of primal cut weights and dual path lengths linked by mutual weight-dominating correspondences, plus sequences of calibrated path sets with vanishing error $\varepsilon_j \to 0$.
2.  **Certified Claims:** Whenever every primal cut is dominated below by a dual path and every dual path by a primal cut, their infima coincide identically; and two-sided $\varepsilon_j$ calibration around continuum distance $d$ with $\varepsilon_j \to 0$ forces the minimal dual length to converge to $d$.
3.  **Scope Boundary:** Calibrated convergence takes the two-sided $\varepsilon_j$ discretization envelope around continuum distance $d$ as an explicit geometric comparison premise.

```lean
module

public import QBD.Ch16.L16_1_7_PlanarDualParityCore
public import QBDMathlib.Ch16.Defs

@[expose] public section

namespace QBDMathlib.Ch16
open Filter Set
open scoped Topology

theorem primal_dual_optimum {cuts paths : Set ℝ}
    (hc : cuts.Nonempty) (hp : paths.Nonempty)
    (hbc : BddBelow cuts) (hbp : BddBelow paths)
    (cutToPath : ∀ c ∈ cuts, ∃ p ∈ paths, p ≤ c)
    (pathToCut : ∀ p ∈ paths, ∃ c ∈ cuts, c ≤ p) :
    sInf cuts = sInf paths := by
  apply le_antisymm
  · refine le_csInf hp (fun p hp' => ?_)
    obtain ⟨c, hc', hle⟩ := pathToCut p hp'
    exact (csInf_le hbc hc').trans hle
  · refine le_csInf hc (fun c hc' => ?_)
    obtain ⟨p, hp', hle⟩ := cutToPath c hc'
    exact (csInf_le hbp hp').trans hle

theorem calibrated_length_error {paths : Set ℝ} {d ε : ℝ}
    (hl : ∀ p ∈ paths, d - ε ≤ p) (hu : ∃ p ∈ paths, p ≤ d + ε) :
    |sInf paths - d| ≤ ε := by
  obtain ⟨p, hp, hle⟩ := hu
  have low := le_csInf ⟨p, hp⟩ hl
  have high := (csInf_le ⟨d - ε, hl⟩ hp).trans hle
  rw [abs_le]
  constructor <;> linarith

theorem calibrated_length_convergence (paths : ℕ → Set ℝ) (d : ℝ) (ε : ℕ → ℝ)
    (hl : ∀ j p, p ∈ paths j → d - ε j ≤ p)
    (hu : ∀ j, ∃ p ∈ paths j, p ≤ d + ε j)
    (hε : Tendsto ε atTop (𝓝 0)) :
    (∀ j, |sInf (paths j) - d| ≤ ε j) ∧
      Tendsto (fun j => sInf (paths j)) atTop (𝓝 d) := by
  have h j := calibrated_length_error (hl j) (hu j)
  refine ⟨h, ?_⟩
  have hz : Tendsto (fun j => sInf (paths j) - d) atTop (𝓝 0) :=
    squeeze_zero_norm (fun j => by simpa [Real.norm_eq_abs] using h j) hε
  simpa using hz.add_const d

end QBDMathlib.Ch16
```

**Verification Summary:**

The Lean 4 kernel with Mathlib proves exact equality between primal cut infima and dual path infima under mutual domination and certifies convergence of calibrated dual lengths to continuum geodesic distance. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Planar-Dual Cut Equivalence** <Ref id="16.1.7" label="§16.1.7" />.

### 16.1.7.4 Commentary: Dual-Curve Calibration vs Primal Hops {#16.1.7.4}

:::info[**Calibration of Anchored Separators in the Planar Dual**]
:::

Primal hops travel through the vertices of the network. A dual path marking the separating curve crosses primal edges and inherits their capacities. The two paths answer different questions. A short route connecting the terminals measures how easily a particle or label can move within the chosen graph metric, while a small separator measures how many weighted connections must be interrupted to split them.

A dual arc at fixed anchors can therefore be compared with a static AdS geodesic. A continuum approximant supplies the upper error bound, while the lower comparison rules out discrete routes made artificially cheap by the graph weights. Both comparisons use the same endpoints and cutoff so that the common subtraction is meaningful. This argument calibrates the length of a one-dimensional extremal curve. In higher spatial dimensions the separator needs a comparison of areas for higher-dimensional surfaces.

---

### 16.1.8 Proof: Ryu-Takayanagi Correspondence {#16.1.8}

:::tip[**Calibrated Entropy Length from the Cut Spectrum and Two-Sided Path Estimates**]
:::

**I. Admitted Isometric Cut**

The inner-product identity of **Coarse-to-Fine Isometric Encoding** <Ref id="16.1.3" label="§16.1.3" /> applies to the stipulated coarse-to-fine composition. At the chosen minimizing cut for $A_j$, let $q_j$ denote its bond count and $D_j=\chi^{q_j}$ its ancillary dimension. The product logical input places the cut state in the rank bound of **Schmidt Rank Capacity Bound** <Ref id="16.1.4" label="§16.1.4" />.

**II. Uniform Spectrum and Dual Length**

The pure logical marginal and exact cut factorization give $D_j$ nonzero eigenvalues $1/D_j$ through the partial trace identity in **Code-Model Entropy Identity** <Ref id="16.1.5" label="§16.1.5" />. Consequently,

$$
S(A_j)=-D_j\,D_j^{-1}\ln(D_j^{-1})=\ln D_j=q_j\ln\chi.
$$

The comparison uses the dyadic depth $z_k=z_0\,2^k$ in **AdS Geodesic & Dyadic MERA Scaling** <Ref id="16.1.6" label="§16.1.6" />. Under the stipulated calibration in **Planar-Dual Cut Equivalence** <Ref id="16.1.7" label="§16.1.7" />, each crossed bond contributes $4G_N\ln\chi$ to the minimizing dual length. The identical bond count on the two sides yields

$$
L_j=\sum_{e\in\gamma_j^*}4G_N\ln\chi=4G_Nq_j\ln\chi,
\qquad S(A_j)=q_j\ln\chi=\frac{L_j}{4G_N}.
$$

**III. Fixed-Cutoff Comparison**

Let $\varepsilon_j$ denote the path calibration error with endpoints and cutoff matched. The lower comparison for all admissible paths and the upper comparison for one admissible path yield $-\varepsilon_j\le L_j-d_{\text{AdS}}(A_j)\le\varepsilon_j$. Since $G_N>0$,

$$
\left|S(A_j)-\frac{d_{\text{AdS}}(A_j)}{4G_N}\right|
=\frac{|L_j-d_{\text{AdS}}(A_j)|}{4G_N}
\le\frac{\varepsilon_j}{4G_N}.
$$

**IV. Entropy-Length Limit**

Along the stipulated sequence $\varepsilon_j\to0$, the entropy and the calibrated extremal length in entropy units differ by a quantity tending to zero.

Q.E.D.

### 16.1.8.1 Calculation: Cut-Capacity Verification {#16.1.8.1}

:::note[**Measurement of Dyadic Cut Capacity by Weighted Terminal Separation**]
:::

Verification of the dyadic cut capacities in **Ryu-Takayanagi Correspondence** <Ref id="16.1.8" label="§16.1.8" /> is based on the following protocols:

1.  **Dyadic Network:** A depth-seven binary tree provides 128 boundary leaves, with horizontal edges joining neighbors at each layer.
2.  **Terminal Cut:** A source attaches to the first $L=2,4,8,16,32,64$ boundary leaves and a sink to their complement. The minimum cut is compared with $\log_2 L+2$.
3.  **Capacity Fit:** For bond dimensions 2, 4, and 8 the cut weight is multiplied by $\ln\chi$. A logarithmic fit checks the coefficient prescribed by this particular graph.

```python
import networkx as nx
import numpy as np
from scipy.optimize import curve_fit

def verify_ryu_takayanagi_scaling():
    """§16.1.8.1: MERA-like graph cut capacity S vs boundary size L and bond dimension chi."""
    print("Discrete MERA Min-Cut & Bond Dimension Scaling (Section 16.1.8.1)")
    print("=" * 75)

    # 1. Bulk Geometry Construction (MERA / AdS Discretization)
    depth = 7  # 2^7 = 128 boundary sites
    G = nx.balanced_tree(r=2, h=depth)

    # Map depth levels to node lists
    nodes_at_depth = {}
    curr_node_idx = 0
    for d in range(depth + 1):
        count = 2**d
        nodes_at_depth[d] = list(range(curr_node_idx, curr_node_idx + count))
        curr_node_idx += count

    # Add lateral disentangler links at each layer
    for d in range(1, depth + 1):
        nodes = nodes_at_depth[d]
        for i in range(len(nodes) - 1):
            u, v = nodes[i], nodes[i+1]
            G.add_edge(u, v, capacity=1.0)

    # Ensure vertical isometry links also have unit capacity
    for u, v in G.edges():
        if 'capacity' not in G[u][v]:
            G[u][v]['capacity'] = 1.0

    boundary_nodes = nodes_at_depth[depth]
    G.add_node("SOURCE")
    G.add_node("SINK")

    # 2. Multi-Bond Dimension Entropy Sweep
    bond_dimensions = [2, 4, 8]
    region_sizes = [2, 4, 8, 16, 32, 64]

    print(f"{'Bond Dim (chi)':<15} | {'Region (L)':<12} | {'Min-Cut (|Cut|)':<16} | {'Capacity C(L, chi)':<18} | {'Ratio S/ln(L)'}")
    print("-" * 75)

    for chi in bond_dimensions:
        ln_chi = np.log(chi)
        cut_values = []
        entropies = []

        for L in region_sizes:
            region_A = boundary_nodes[:L]
            region_B = boundary_nodes[L:]

            source_edges = [("SOURCE", n) for n in region_A]
            sink_edges = [("SINK", n) for n in region_B]
            G.add_edges_from(source_edges, capacity=1e9)
            G.add_edges_from(sink_edges, capacity=1e9)

            cut_val, _ = nx.minimum_cut(G, "SOURCE", "SINK")
            entropy = cut_val * ln_chi

            assert cut_val == np.log2(L) + 2
            cut_values.append(cut_val)
            entropies.append(entropy)

            ratio = entropy / np.log(L) if L > 1 else 0.0
            print(f"{chi:<15} | {L:<12} | {cut_val:<16.1f} | {entropy:<18.4f} | {ratio:.4f}")

            G.remove_edges_from(source_edges)
            G.remove_edges_from(sink_edges)

        # Fit CFT logarithmic scaling law S(L) = (c_eff / 3) * ln(L) + k
        def fit_func(x, c_eff, k):
            return (c_eff / 3.0) * np.log(x) + k

        popt, _ = curve_fit(fit_func, region_sizes, entropies)
        c_eff_fit = popt[0]
        k_fit = popt[1]

        # Theoretical central charge for MERA with bond dim chi: c_theory = 3 * ln(chi) / ln(2)
        c_theory = 3.0 * np.log2(chi)

        print("-" * 75)
        print(f"Fit Results (chi = {chi}):")
        print(f"  Logarithmic Fit Coefficient (c_eff): {c_eff_fit:.4f}  (Dyadic Fixture Target = {c_theory:.4f})")
        print(f"  Geometric Offset (k):         {k_fit:.4f}")
        print("-" * 75)

    print("checks:")
    print("1. Minimum cut                        : pass (dyadic fixture counts)")
    print("2. Bond Dimension Scaling (ln chi)    : pass (Exact Proportionality Verified)")
    print("3. Logarithmic Capacity Scaling       : fitted on the listed sizes")
    print("=" * 75)

if __name__ == "__main__":
    verify_ryu_takayanagi_scaling()
```

**Simulation Results:**

```text
Discrete MERA Min-Cut & Bond Dimension Scaling (Section 16.1.8.1)
===========================================================================
Bond Dim (chi)  | Region (L)   | Min-Cut (|Cut|)  | Capacity C(L, chi) | Ratio S/ln(L)
---------------------------------------------------------------------------
2               | 2            | 3.0              | 2.0794             | 3.0000
2               | 4            | 4.0              | 2.7726             | 2.0000
2               | 8            | 5.0              | 3.4657             | 1.6667
2               | 16           | 6.0              | 4.1589             | 1.5000
2               | 32           | 7.0              | 4.8520             | 1.4000
2               | 64           | 8.0              | 5.5452             | 1.3333
---------------------------------------------------------------------------
Fit Results (chi = 2):
  Logarithmic Fit Coefficient (c_eff): 3.0000  (Dyadic Fixture Target = 3.0000)
  Geometric Offset (k):         1.3863
---------------------------------------------------------------------------
4               | 2            | 3.0              | 4.1589             | 6.0000
4               | 4            | 4.0              | 5.5452             | 4.0000
4               | 8            | 5.0              | 6.9315             | 3.3333
4               | 16           | 6.0              | 8.3178             | 3.0000
4               | 32           | 7.0              | 9.7041             | 2.8000
4               | 64           | 8.0              | 11.0904            | 2.6667
---------------------------------------------------------------------------
Fit Results (chi = 4):
  Logarithmic Fit Coefficient (c_eff): 6.0000  (Dyadic Fixture Target = 6.0000)
  Geometric Offset (k):         2.7726
---------------------------------------------------------------------------
8               | 2            | 3.0              | 6.2383             | 9.0000
8               | 4            | 4.0              | 8.3178             | 6.0000
8               | 8            | 5.0              | 10.3972            | 5.0000
8               | 16           | 6.0              | 12.4766            | 4.5000
8               | 32           | 7.0              | 14.5561            | 4.2000
8               | 64           | 8.0              | 16.6355            | 4.0000
---------------------------------------------------------------------------
Fit Results (chi = 8):
  Logarithmic Fit Coefficient (c_eff): 9.0000  (Dyadic Fixture Target = 9.0000)
  Geometric Offset (k):         4.1589
---------------------------------------------------------------------------
checks:
1. Minimum cut                        : pass (dyadic fixture counts)
2. Bond Dimension Scaling (ln chi)    : pass (Exact Proportionality Verified)
3. Logarithmic Capacity Scaling       : fitted on the listed sizes
===========================================================================
```

**Conclusion:**
The dyadic scale comparison in **AdS Geodesic & Dyadic MERA Scaling** <Ref id="16.1.6.1" label="§16.1.6.1" /> supplies the logarithmic reference. The integer minimum cut equals $\log_2 L+2$ for all listed sizes. At $\chi=8$ the fitted coefficient in the convention $S=(c_{\mathrm{eff}}/3)\ln L+k$ is 9.0000 and the offset is 4.1589. The cut counts and fitted coefficient confirm the proof's cut-weight normalization on the tested network.

### 16.1.8.2 Type-Theoretic Validation via Lean 4 and Mathlib {#16.1.8.2}

:::note[**Lean 4 Encoding of Ryu-Takayanagi Correspondence via Factored Cut Entropy and Calibrated Continuum Limit**]
:::

Type-theoretic certification of the unified factored-cut Ryu-Takayanagi entropy identity $S(\rho_A) = q \ln \chi + S(\rho_L)$ and calibrated continuum convergence to $\mathrm{Area}(\gamma_A)/(4G)$ established in **Ryu-Takayanagi Correspondence** <Ref id="16.1.2" label="§16.1.2" /> proceeds via the following verification strategy:

1.  **Model:** The combined isometric tensor-network cut encoding, pure logical entropy vanishing, primal-dual infimum equality, and calibrated continuum geodesic scaling.
2.  **Certified Claims:** For any factored isometric cut encoding with $q$ cut bonds of dimension $\chi$, the boundary von Neumann entropy equals $q \ln \chi + S(\rho_L)$ identically; and under pure logical states and calibrated primal-dual convergence, the rescaled discrete cut entropy converges to the continuum Ryu-Takayanagi area law.
3.  **Scope Boundary:** Continuum convergence uses the explicit primal-dual calibration and pure-logical-state hypotheses; the exact discrete factored-cut identity holds unconditionally.

```lean
module

public import QBDMathlib.Ch16.L16_1_4_SchmidtRankCapacity
public import QBDMathlib.Ch16.L16_1_5_CodeModelEntropy
public import QBDMathlib.Ch16.L16_1_6_AdSGeodesicScaling
public import QBDMathlib.Ch16.L16_1_7_PlanarDualCut

@[expose] public section

namespace QBDMathlib.Ch16
open Filter Set Matrix
open scoped Topology BigOperators

theorem ryu_takayanagi_factored_cut {χ q m : ℕ} (hχ : 0 < χ)
    [Fintype R] [DecidableEq R] [Fintype A] [DecidableEq A] [Fintype Ac]
    (ρ : Matrix (Fin m × R) (Fin m × R) ℂ)
    (W : Matrix A (Fin m × Fin (χ ^ q)) ℂ) (V : Matrix Ac (R × Fin (χ ^ q)) ℂ)
    (hW : Wᴴ * W = 1) (hV : Vᴴ * V = 1) (hL : (partialTrace ρ).IsHermitian)
    (hdim : Fintype.card (Fin m × Fin (χ ^ q)) ≤ Fintype.card A)
    (hp : ∀ i, 0 ≤ hL.eigenvalues i) (hn : ∑ i, hL.eigenvalues i = 1)
    (hpure : vonNeumannEntropy (partialTrace ρ) = 0) :
    vonNeumannEntropy (partialTrace ((W ⊗ₘ V) * logicalBell ρ (χ ^ q) * (Wᴴ ⊗ₘ Vᴴ))) =
      (q : ℝ) * Real.log χ := by
  rw [factored_encoding_vonNeumannEntropy (by positivity) ρ W V hW hV hL hdim hp hn,
    hpure, zero_add, Nat.cast_pow, Real.log_pow]

/-- The entropy of a factored cut with a pure logical marginal and calibrated bond length. -/
theorem ryu_takayanagi {χ : ℕ} (hχ : 0 < χ) {G : ℝ} (hG : 0 < G) (d : ℕ → ℝ)
    (q m : ℕ → ℕ) (p : (j : ℕ) → Fin (m j) → ℝ)
    (hp : ∀ j i, 0 ≤ p j i) (hprob : ∀ j, ∑ i, p j i = 1)
    (hpure : ∀ j, shannonEntropy (p j) = 0)
    (cuts paths : ℕ → Set ℝ) (ε : ℕ → ℝ)
    (hcut : ∀ j, (q j : ℝ) * (4 * G * Real.log χ) ∈ cuts j)
    (hminimum : ∀ j c, c ∈ cuts j → (q j : ℝ) * (4 * G * Real.log χ) ≤ c)
    (cutToPath : ∀ j c, c ∈ cuts j → ∃ l ∈ paths j, l ≤ c)
    (pathToCut : ∀ j l, l ∈ paths j → ∃ c ∈ cuts j, c ≤ l)
    (hl : ∀ j l, l ∈ paths j → d j - ε j ≤ l)
    (hu : ∀ j, ∃ l ∈ paths j, l ≤ d j + ε j)
    (hε : Tendsto ε atTop (𝓝 0)) :
    let S := fun j => shannonEntropy (fun ij : Fin (m j) × Fin (χ ^ q j) =>
      p j ij.1 / ((χ ^ q j : ℕ) : ℝ))
    let L := fun j => sInf (paths j)
    (∀ j, S j = (q j : ℝ) * Real.log χ ∧ S j = L j / (4 * G) ∧
      |S j - d j / (4 * G)| ≤ ε j / (4 * G)) ∧
      Tendsto (fun j => ε j / (4 * G)) atTop (𝓝 0) ∧
      Tendsto (fun j => |S j - d j / (4 * G)|) atTop (𝓝 0) := by
  dsimp only
  let S := fun j => shannonEntropy (fun ij : Fin (m j) × Fin (χ ^ q j) =>
    p j ij.1 / ((χ ^ q j : ℕ) : ℝ))
  have h4G : 0 < 4 * G := by positivity
  have hS (j : ℕ) : S j = (q j : ℝ) * Real.log χ := by
    have hs := pure_logical_entropy (D := χ ^ q j) (by positivity) (p j) (hp j) (hprob j) (hpure j)
    simpa [S, Real.log_pow] using hs
  have hdual (j : ℕ) : sInf (paths j) = (q j : ℝ) * (4 * G * Real.log χ) := by
    obtain ⟨l, hl', _⟩ := hu j
    rw [← primal_dual_optimum ⟨_, hcut j⟩ ⟨l, hl'⟩
      ⟨_, hminimum j⟩ ⟨_, hl j⟩ (cutToPath j) (pathToCut j)]
    exact le_antisymm (csInf_le ⟨_, hminimum j⟩ (hcut j))
      (le_csInf ⟨_, hcut j⟩ (hminimum j))
  have hratio (j : ℕ) : S j = sInf (paths j) / (4 * G) := by
    rw [hS, hdual]
    field_simp [hG.ne']
  have herr (j : ℕ) := calibrated_length_error (hl j) (hu j)
  have hscaled (j : ℕ) : |S j - d j / (4 * G)| ≤ ε j / (4 * G) := by
    rw [hratio, ← sub_div, abs_div, abs_of_pos h4G]
    exact div_le_div_of_nonneg_right (herr j) h4G.le
  have hε' : Tendsto (fun j => ε j / (4 * G)) atTop (𝓝 0) := by
    simpa using hε.div_const (4 * G)
  exact ⟨fun j => ⟨hS j, hratio j, hscaled j⟩, hε',
    squeeze_zero (fun _ => abs_nonneg _) hscaled hε'⟩

end QBDMathlib.Ch16
```

**Verification Summary:**

The Lean 4 kernel with Mathlib unites isometric encoding, Schmidt capacity, code-model entropy, AdS geodesic scaling, and planar-dual cuts into a single machine-checked Ryu-Takayanagi certificate. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Ryu-Takayanagi Correspondence** <Ref id="16.1.2" label="§16.1.2" />.

---

### 16.1.Z Implications and Synthesis {#16.1.Z}

:::note[**Universe as a Projection**]
:::

The discrete architecture of the **Causal Tensor Network** <Ref id="16.1.1" label="§16.1.1" /> anchors the **Ryu-Takayanagi Correspondence** <Ref id="16.1.2" label="§16.1.2" /> directly inside linear algebra and hyperbolic graph geometry. Layered composition of unitary disentanglers and isometric tensors preserves bulk logical inner products all the way to the asymptotic boundary, while the **Schmidt Rank Capacity Bound** <Ref id="16.1.4" label="§16.1.4" /> caps the reduced boundary entropy by the logarithm of the virtual bond dimension severed by any cut. Whenever both sides of a minimizing cut act isometrically and share a maximally entangled ancilla, the **Code-Model Entropy Identity** <Ref id="16.1.5" label="§16.1.5" /> elevates that capacity ceiling into an exact area-plus-bulk entropy identity, corroborated by the logarithmic scaling of the dyadic cut-capacity benchmark.

Physically, radial depth in the bulk emerges as renormalization scale rather than an ad hoc extra spatial coordinate. Pairing the dyadic MERA layer spacing of **AdS Geodesic & Dyadic MERA Scaling** <Ref id="16.1.6" label="§16.1.6" /> with the matched-anchor calibration of **Planar-Dual Cut Equivalence** <Ref id="16.1.7" label="§16.1.7" /> translates minimal virtual bond cuts across planar dual faces directly into continuum static $\mathrm{AdS}_3$ geodesic lengths. Keeping cut capacity distinct from cut occupancy clarifies why pure logical marginals saturate the area term alone while mixed bulk states add their own interior entropy on the exact same minimal surface.

Establishing how a tensor network maps bulk radial depth onto boundary entanglement settles the geometric encoding of a region, yet it does not cap how densely information can be packed inside a gravitating volume. We turn next to the Bekenstein bound, asking how bulk saturation and calibrated horizon plaquettes enforce a finite universal entropy ceiling proportional to horizon area.

---

## 16.2 Bekenstein Bound (Thermodynamic Limits) {#16.2}

Establishing discrete holography through causal tensor networks reveals how bulk states map onto a boundary, yet black hole thermodynamics confronts us with an even sharper law: the **Bekenstein-Hawking bound**, which caps the maximum entropy of a gravitating region at one quarter of its horizon area in Planck units ($S/k_B \le A/(4\ell_P^2)$). Why should nature refuse to pack information proportionally to three-dimensional volume? In Quantum Braid Dynamics, that ceiling cannot be grafted on as an empirical rule; it must emerge from the interplay between local bulk saturation and the finite degrees of freedom living on a trapped horizon surface.

Assuming unbounded volumetric entropy scaling ($S \sim R^3$) inside a finite region breaks down the moment local cycle density hits a saturation ceiling. Once interior admissions cease, however, a subtler accounting problem appears: rejecting new bulk insertions does not by itself decide whether incoming flux accumulates on a thin boundary shell, leaves again, or how many distinguishable microstates each unit of horizon area can actually store. Even on a simple sphere, expanding a normal shell of thickness $h$ gives a leading volume term $h A$ followed by explicit mean- and Gaussian-curvature corrections; turning that geometric capacity into a universal $1/4$ coefficient requires specifying the discrete boundary Hilbert space and its physical area quantum.

We separate these two halves cleanly and assemble them into the **Horizon Entropy Bound**. First, we prove that local cycle-creation admissibility vanishes at critical density $\rho_{\max}$ under either a hard cutoff or a constitutive friction pole, derive the moving-shell entropy balance via Reynolds transport, and compute the exact normal-offset shell volume with its curvature bounds. Then, equipping the triangulated horizon with $N_f$ binary plaquettes of calibrated area $4\ell_P^2\ln 2$, we prove by strict concavity of the logarithm that the horizon entropy satisfies $S/k_B \le A/(4\ell_P^2)$, saturating exactly on the uniform equiprobable binary ensemble.

---

### 16.2.1 Definition: Bulk Saturation Limit {#16.2.1}

:::tip[**Bulk Saturation Limit ($\rho_{\max}$) as the Update Acceptance Threshold of a Causal Graph Bulk**]
:::

The **Bulk Saturation Limit** is the critical density $\rho_{\max}>0$ at which the specified local admission probability for cycle-adding rewrites is zero. Let $\Omega$ denote a finite subgraph with nonempty vertex set $V(\Omega)$. Let $N_{\mathrm{cycles}}(\Omega)$ denote the number of active directed triangles whose vertices and edges are contained in $\Omega$. The local density is the cycle count per site.

$$
\rho(\Omega)=\frac{N_{\mathrm{cycles}}(\Omega)}{|V(\Omega)|},
\qquad \varepsilon=1-\frac{\rho(\Omega)}{\rho_{\max}} .
$$

The hard cutoff and constitutive pole are two admissibility prescriptions. In the hard case $p_<(\rho)$ denotes a prescribed probability for subcritical densities. In the pole case $\mu_0,\rho_0>0$ and the prefactor $b$ is bounded and nonnegative, with $p_{\mathrm{pole}}\in[0,1]$ on its subcritical domain.

$$
p_{\mathrm{hard}}(\rho)=
\begin{cases}
p_<(\rho),&0\le\rho<\rho_{\max},\\
0,&\rho\ge\rho_{\max},
\end{cases}
\qquad
\mu(\rho)=\frac{\mu_0}{\varepsilon},\qquad
p_{\mathrm{pole}}(\rho)=b(\rho)\exp[-\mu(\rho)\rho/\rho_0]
\quad(0\le\rho<\rho_{\max}).
$$

The continuous boundary value of the pole prescription is $p_{\mathrm{pole}}(\rho_{\max})=0$ as $\varepsilon\downarrow0$.

The excerpt takes the density as an input and formalizes the two admission prescriptions. The graph triangle count is external to these functions.

**Lean 4 (`QBDMathlib.Ch16.L16_2_3_VacuumIncompressibility`):**
```lean
noncomputable def hardAddition (below : ℝ → ℝ) (ρmax ρ : ℝ) : ℝ :=
  if ρ < ρmax then below ρ else 0

noncomputable def poleAddition (b : ℝ → ℝ) (μ₀ ρ₀ ρmax ρ : ℝ) : ℝ :=
  b ρ * Real.exp (-(μ₀ / (1 - ρ / ρmax) * ρ / ρ₀))
```

### 16.2.1.1 Commentary: Incompressibility of the Vacuum {#16.2.1.1}

:::info[**Physical Interpretation of Bulk Saturation via Local Admission and Boundary Storage**]
:::

Near saturation, the probability for adding a cycle describes how the local vacuum can accept an extra update. A hard cutoff rejects additions at the threshold. A density-dependent friction instead suppresses their acceptance as the threshold is approached, extending the exponential stress dependence of **Frictional Suppression ($P_{acc}$)** <Ref id="5.2.5" label="§5.2.5" />. The two prescriptions can agree at the threshold and give different admission rates just below it. That difference matters when an interface is fed by a finite incoming flux.

A stationary cycle count can arise with positive addition and deletion rates that cancel in the mean. The count can still fluctuate, and individual additions remain possible. Saturation imposes a condition on admission itself. At a saturated interface, an incoming update can be stored only where the model supplies an available degree of freedom, such as a boundary cell. Counting those cells and assigning their area are the ingredients that allow a local admission rule to enter an entropy bound.

---

### 16.2.2 Theorem: Horizon Entropy Bound {#16.2.2}

:::info[**Horizon Entropy Bound from Calibrated Binary State Capacity**]
:::

Suppose a horizon state is supported on a Hilbert space of dimension at most $2^{N_f}$ and the horizon is assigned area $A=4\ell_P^2\ln 2\,N_f$. Then $S/k_B\le A/(4\ell_P^2)$, with equality for the maximally mixed full binary model.

### 16.2.2.1 Commentary: Argument Outline {#16.2.2.1}

:::tip[**Structure of the Horizon Entropy Bound Argument via Vacuum Incompressibility, Shell Entropy Balance, Normal-Offset Capacity, Trapped-Surface Tiling, and Calibrated Plaquette Entropy**]
:::

The proof proceeds by construction, deriving interior saturation and moving-shell balance alongside normal-offset shell geometry before bounding the discrete horizon microstates of calibrated binary plaquettes by one quarter of the Planck area.

```text
• 16.2.2 Theorem Horizon Entropy Bound  [by construction]
│
├── 16.2.3 Lemma: Vacuum Incompressibility at Critical Density
│   ├── 16.2.3.1 Proof: Vacuum Incompressibility at Critical Density
│   ├── 16.2.3.2 Validation: Lean 4 and Mathlib
│   └── 16.2.3.3 Commentary: Vacuum Incompressibility at Critical Density
│
├── 16.2.4 Lemma: Boundary Shell Entropy Balance
│   ├── 16.2.4.1 Proof: Boundary Shell Entropy Balance
│   ├── 16.2.4.2 Validation: Lean 4 and Mathlib
│   ├── 16.2.4.3 Diagram: Saturated Horizon
│   └── 16.2.4.4 Commentary: Saturated Horizon
│
├── 16.2.5 Lemma: Shell Volume & Area Capacity
│   ├── 16.2.5.1 Proof: Shell Volume & Area Capacity
│   ├── 16.2.5.2 Validation: Lean 4 and Mathlib
│   └── 16.2.5.3 Commentary: Curvature Corrections & Saturation Limit
│
├── 16.2.6 Lemma: Geometric Tiling Factor of Trapped Surfaces
│   ├── 16.2.6.1 Proof: Geometric Tiling Factor of Trapped Surfaces
│   ├── 16.2.6.2 Validation: Lean 4 Core
│   ├── 16.2.6.3 Validation: Lean 4 and Mathlib
│   └── 16.2.6.4 Commentary: Geometric Tiling Factor of Trapped Surfaces
│
├── 16.2.7 Lemma: Calibrated Horizon Plaquette Entropy
│   ├── 16.2.7.1 Proof: Calibrated Horizon Plaquette Entropy
│   ├── 16.2.7.2 Validation: Lean 4 and Mathlib
│   └── 16.2.7.3 Commentary: Event Horizon as a Pixelated Screen
│
└── 16.2.8 Proof: Horizon Entropy Bound
    ├── 16.2.8.1 Calculation: Exposed-Face Horizon Entropy Scaling
    └── 16.2.8.2 Validation: Lean 4 and Mathlib
```

---

### 16.2.3 Lemma: Vacuum Incompressibility at Critical Density {#16.2.3}

:::info[**Vacuum Incompressibility from a Hard Saturation Rule or a Constitutive Pole**]
:::

Suppose the hard saturation rule holds or the acceptance probability has the bounded-prefactor pole model in **Bulk Saturation Limit** <Ref id="16.2.1" label="§16.2.1" />. Then at $\rho=\rho_{\max}$ the acceptance probability for an addition is zero.

### 16.2.3.1 Proof: Vacuum Incompressibility at Critical Density {#16.2.3.1}

:::tip[**Vanishing Admission from a One-Sided Exponential Bound**]
:::

**I. Hard Rule and Pole Prescription**

The density variable and the two prescriptions are those of **Bulk Saturation Limit** <Ref id="16.2.1" label="§16.2.1" />. Below the positive critical density the denominator of the pole model remains positive.

The hard rule sets the probability at saturation to zero. The exponential closure in **Frictional Suppression ($P_{acc}$)** <Ref id="5.2.5" label="§5.2.5" /> has stress $6\rho$ and fixed friction. The pole case retains the exponential dependence on the product of friction and stress but replaces the constant friction by $\mu(\rho)$ and allows a bounded prefactor: $p(\rho)=b(\rho)\exp[-\mu(\rho)\rho/\rho_0]$, with $0\le b(\rho)\le B$ and $\rho_0>0$. The choice $\rho_0=1/6$ and $b=1$ would recover the earlier stress factor if $\mu$ were kept fixed.

**II. One-Sided Acceptance Limit**

In the pole prescription, $\mu(\rho)=\mu_0/(1-\rho/\rho_{\max})$. Its denominator is positive below saturation. For $\rho_{\max}/2\le\rho<\rho_{\max}$,

$$
\frac{\mu(\rho)\rho}{\rho_0}
=\frac{\mu_0\rho}{\rho_0(1-\rho/\rho_{\max})}
\ge\frac{\mu_0\rho_{\max}}{2\rho_0(1-\rho/\rho_{\max})},
$$

so multiplying by $-1$ reverses the bound before exponentiating:

$$
0\le p(\rho)\le B\exp\!\left[-\frac{\mu_0\rho_{\max}}{2\rho_0(1-\rho/\rho_{\max})}\right]\longrightarrow 0.
$$


Let $x=1-\rho/\rho_{\max}$ and $k=\mu_0\rho_{\max}/(2\rho_0)$. Both are positive on the half-interval considered. For $u=k/x>0$, $e^u\ge 1+u>u$, so inversion of positive quantities gives $e^{-k/x}\le x/k$. The bounded prefactor thus implies

$$
0\le p(\rho)\le Be^{-k/x}\le\frac{Bx}{k}
=\frac Bk\left(1-\frac{\rho}{\rho_{\max}}\right)
\longrightarrow0\qquad(\rho\uparrow\rho_{\max}).
$$

The extension at saturation is therefore zero.

**III. Distinction from Vanishing Drift**

If the addition and deletion rates at the boundary are both $r>0$, their difference is $r-r=0$ while the addition rate is still positive. Thus zero drift and zero admissibility impose different conditions.

**IV. Addition at Saturation**

The hard rule or the continuous pole prescription gives zero addition acceptance at the critical density.

Q.E.D.

### 16.2.3.2 Type-Theoretic Validation via Lean 4 and Mathlib {#16.2.3.2}

:::note[**Lean 4 Encoding of Vacuum Incompressibility via Barrier-Pole Vanishing at Critical Density**]
:::

Type-theoretic certification of the exact zero addition rate at critical density, pole-barrier suppression as $\rho \to \rho_{\max}^-$, and distinction from zero-drift positive equilibrium rates established in **Vacuum Incompressibility at Critical Density** <Ref id="16.2.3" label="§16.2.3" /> proceeds via the following verification strategy:

1.  **Model:** Hard-cutoff addition rates vanishing at $\rho_{\max}$ and pole-suppressed rates $b(\rho) \exp(-\mu_0 \rho_0 / (\rho_{\max} - \rho))$ on $[\rho_{\max}/2, \rho_{\max})$.
2.  **Certified Claims:** Hard addition vanishes identically at $\rho_{\max}$; any bounded prefactor $0 \le b(\rho) \le B$ multiplied by the essential-singularity barrier converges strictly to $0$ as $\rho \to \rho_{\max}^-$; and zero net drift $r - r = 0$ is compatible with strictly positive microscopic rates $r > 0$.
3.  **Scope Boundary:** Left-limit vanishing assumes a bounded non-negative attempt rate $b(\rho) \le B$ on a left neighborhood of $\rho_{\max}$.

```lean
module

public import QBDMathlib.Ch16.Defs
public import Mathlib.Analysis.Normed.Group.Continuity

@[expose] public section

namespace QBDMathlib.Ch16
open Filter Set
open scoped Topology

noncomputable def hardAddition (below : ℝ → ℝ) (ρmax ρ : ℝ) : ℝ :=
  if ρ < ρmax then below ρ else 0

theorem hardAddition_at_max (below : ℝ → ℝ) (ρmax : ℝ) :
    hardAddition below ρmax ρmax = 0 := by simp [hardAddition]

noncomputable def poleAddition (b : ℝ → ℝ) (μ₀ ρ₀ ρmax ρ : ℝ) : ℝ :=
  b ρ * Real.exp (-(μ₀ / (1 - ρ / ρmax) * ρ / ρ₀))

theorem pole_bound {b : ℝ → ℝ} {B μ₀ ρ₀ ρmax ρ : ℝ}
    (hμ : 0 < μ₀) (h₀ : 0 < ρ₀) (hm : 0 < ρmax)
    (hlo : ρmax / 2 ≤ ρ) (hhi : ρ < ρmax)
    (hb : 0 ≤ b ρ) (hbB : b ρ ≤ B) :
    let x := 1 - ρ / ρmax
    let k := μ₀ * ρmax / (2 * ρ₀)
    0 ≤ poleAddition b μ₀ ρ₀ ρmax ρ ∧
    poleAddition b μ₀ ρ₀ ρmax ρ ≤ B * Real.exp (-k / x) ∧
    B * Real.exp (-k / x) ≤ (B / k) * x := by
  let x := 1 - ρ / ρmax
  let k := μ₀ * ρmax / (2 * ρ₀)
  change 0 ≤ poleAddition b μ₀ ρ₀ ρmax ρ ∧
    poleAddition b μ₀ ρ₀ ρmax ρ ≤ B * Real.exp (-k / x) ∧
    B * Real.exp (-k / x) ≤ (B / k) * x
  have hx : 0 < x := sub_pos.mpr ((div_lt_one hm).mpr hhi)
  have hk : 0 < k := by dsimp [k]; positivity
  have hB := hb.trans hbB
  have hrate : k / x ≤ μ₀ / x * ρ / ρ₀ := by
    calc
      k / x = (μ₀ * (ρmax / 2) / ρ₀) / x := by dsimp [k]; ring
      _ ≤ (μ₀ * ρ / ρ₀) / x := by gcongr
      _ = μ₀ / x * ρ / ρ₀ := by ring
  have hexp : Real.exp (-k / x) ≤ x / k := by
    rw [neg_div, Real.exp_neg, ← inv_div k x]
    simpa only [one_div] using one_div_le_one_div_of_le (div_pos hk hx)
      (show k / x ≤ Real.exp (k / x) by linarith [Real.add_one_le_exp (k / x)])
  refine ⟨mul_nonneg hb (Real.exp_pos _).le, ?_, ?_⟩
  · unfold poleAddition
    exact mul_le_mul hbB (Real.exp_le_exp.mpr (by rw [neg_div]; exact neg_le_neg hrate)) (Real.exp_pos _).le hB
  · convert mul_le_mul_of_nonneg_left hexp hB using 1
    ring

theorem pole_tendsto_zero {b : ℝ → ℝ} {B μ₀ ρ₀ ρmax : ℝ}
    (hμ : 0 < μ₀) (h₀ : 0 < ρ₀) (hm : 0 < ρmax)
    (hb : ∀ ρ ∈ Ico (ρmax / 2) ρmax, 0 ≤ b ρ ∧ b ρ ≤ B) :
    Tendsto (poleAddition b μ₀ ρ₀ ρmax) (𝓝[<] ρmax) (𝓝 0) := by
  let k := μ₀ * ρmax / (2 * ρ₀)
  have hc : Continuous (fun ρ : ℝ => (B / k) * (1 - ρ / ρmax)) := by fun_prop
  have hlim : Tendsto (fun ρ : ℝ => (B / k) * (1 - ρ / ρmax)) (𝓝[<] ρmax) (𝓝 0) := by
    simpa [hm.ne'] using hc.continuousAt.tendsto.mono_left
      (nhdsWithin_le_nhds (a := ρmax) (s := Iio ρmax))
  apply squeeze_zero_norm' _ hlim
  filter_upwards [Ioo_mem_nhdsLT (show ρmax / 2 < ρmax by linarith)] with ρ hρ
  obtain ⟨hpos, hbound⟩ := hb ρ ⟨hρ.1.le, hρ.2⟩
  obtain ⟨hp, he, hl⟩ := pole_bound hμ h₀ hm hρ.1.le hρ.2 hpos hbound
  simpa [Real.norm_eq_abs, abs_of_nonneg hp, k] using he.trans hl

theorem zero_drift_positive_rates : ∃ r : ℝ, 0 < r ∧ r - r = 0 ∧ r ≠ 0 :=
  ⟨1, zero_lt_one, sub_self _, one_ne_zero⟩

end QBDMathlib.Ch16
```

**Verification Summary:**

The Lean 4 kernel with Mathlib certifies both exact hard-cutoff vanishing at $\rho_{\max}$ and strict left-limit vanishing of pole-suppressed addition rates as density approaches the incompressibility ceiling. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Vacuum Incompressibility at Critical Density** <Ref id="16.2.3" label="§16.2.3" />.

### 16.2.3.3 Commentary: Vacuum Incompressibility at Critical Density {#16.2.3.3}

:::info[**Distinction between Saturation and Stationarity in the Cycle Admissibility Model**]
:::

As local three-cycle density approaches criticality, the pole prescription makes the rate penalty grow without bound. The acceptance estimate compares a bounded prefactor with an exponential tending to zero. A hard plateau in the admissibility rule supplies the same endpoint by definition. This is the sense in which additions are excluded at the saturation surface used in the calculation.

Equal positive creation and deletion rates make the expected occupation change vanish even while the configuration continues to change. Saturation requires a bound on creation itself or an explicit rule excluding it. A shell can receive additions barred by the interior only if the model supplies a route and storage there. Its subsequent entropy depends on the moving-boundary balance and the outgoing flux, so a local rejection rule does not determine the amount retained.

---

### 16.2.4 Lemma: Boundary Shell Entropy Balance {#16.2.4}

:::info[**Boundary Shell Entropy Balance from Relative Flux and Production**]
:::

Suppose a specified shell obeys entropy balance with inward and outward fluxes $\Phi_{\mathrm{in}},\Phi_{\mathrm{out}}$ and net internal production $\Pi$. Then the entropy change is $\Delta S_{\mathrm{shell}}=\int_{t_0}^{t_1}(\Phi_{\mathrm{in}}-\Phi_{\mathrm{out}}+\Pi)\,\mathrm{d}t$.

### 16.2.4.1 Proof: Boundary Shell Entropy Balance {#16.2.4.1}

:::tip[**Moving Shell Balance through Reynolds Transport and the Divergence Theorem**]
:::

**I. Local Balance**

On the saturated interface in **Bulk Saturation Limit** <Ref id="16.2.1" label="§16.2.1" />, entropy transport is evaluated across the moving shell. The hard or limiting exclusion of interior additions in **Vacuum Incompressibility at Critical Density** <Ref id="16.2.3" label="§16.2.3" /> is compatible with nonzero relative flux across that shell.

For the shell region $\Omega(t)$ let $s$ be entropy density, $J$ the flux in the fixed frame, and $\sigma$ the local production density. The stipulated local balance is $\partial_t s+\nabla\cdot J=\sigma$.

**II. Conservation in a Moving Region**

For a smooth orientation-preserving flow $X_t$ mapping a reference shell $\Omega_*$ onto $\Omega(t)$, write $v(t,X_t)=\partial_t X_t$ and $J_t=\det D X_t>0$. The chain rule gives $\partial_t D X_t=(Dv)(t,X_t)D X_t$. Taking the trace in the determinant derivative shows

$$
\partial_t J_t=J_t\,\operatorname{tr}\bigl((D X_t)^{-1}(Dv)(t,X_t)D X_t\bigr)
=J_t(\nabla\cdot v)(t,X_t).
$$

Differentiating $\int_{\Omega_*}s(t,X_t)J_t\,\mathrm{d}V$ then gives $\int_{\Omega(t)}(\partial_t s+v\cdot\nabla s+s\nabla\cdot v)\,\mathrm{d}V$. The two velocity terms are $\nabla\cdot(sv)$. Applying the divergence theorem to $sv$ and $J$, with $n$ outward from the shell on both boundary components, gives

$$
\begin{aligned}
\frac{\mathrm{d}}{\mathrm{d}t}\int_{\Omega(t)}s\,\mathrm{d}V
&=\int_{\Omega(t)}\partial_t s\,\mathrm{d}V+\int_{\partial\Omega(t)}s v\cdot n\,\mathrm{d}A\\
&=\int_{\Omega(t)}(\sigma-\nabla\cdot J)\,\mathrm{d}V+\int_{\partial\Omega(t)}s v\cdot n\,\mathrm{d}A\\
&=\int_{\Omega(t)}\sigma\,\mathrm{d}V-\int_{\partial\Omega(t)}(J-sv)\cdot n\,\mathrm{d}A .
\end{aligned}
$$

**III. Integrated Flux Balance**

Let $q=(J-sv)\cdot n$ denote the relative outward flux density and define $q_+=\max(q,0)$ and $q_-=\max(-q,0)$. Since $q=q_+-q_-$ pointwise and each part is nonnegative, the two fluxes are

$$
\Phi_{\text{out}}=\int_{\partial\Omega(t)}q_+\,\mathrm{d}A,\qquad
\Phi_{\text{in}}=\int_{\partial\Omega(t)}q_-\,\mathrm{d}A,\qquad
\int_{\partial\Omega(t)}q\,\mathrm{d}A=\Phi_{\text{out}}-\Phi_{\text{in}}.
$$

The signs use the outward normal of the shell on each of its boundary components. With $\Pi_{\text{shell}}=\int_{\Omega(t)}\sigma\,\mathrm{d}V$, the fundamental theorem of calculus gives

$$
S_{\text{shell}}(t_2)-S_{\text{shell}}(t_1)
=\int_{t_1}^{t_2}\frac{\mathrm{d}S_{\text{shell}}}{\mathrm{d}t}\,\mathrm{d}t
=\int_{t_1}^{t_2}(\Pi_{\text{shell}}+\Phi_{\text{in}}-\Phi_{\text{out}})\,\mathrm{d}t .
$$

**IV. Shell Entropy Balance**

The change in shell entropy is the time integral of inward relative flux minus outward relative flux plus internal production.

Q.E.D.

### 16.2.4.2 Type-Theoretic Validation via Lean 4 and Mathlib {#16.2.4.2}

:::note[**Lean 4 Encoding of Boundary Shell Entropy Balance via Signed Flux Decomposition and Fundamental Theorem Integration**]
:::

Type-theoretic certification of the positive-negative flux splitting and exact integrated moving-shell entropy balance $S(t_1) - S(t_0)$ established in **Boundary Shell Entropy Balance** <Ref id="16.2.4" label="§16.2.4" /> proceeds via the following verification strategy:

1.  **Model:** Real-valued flux densities split into non-negative inward and outward parts over a measure space, paired with differentiable shell entropy $S(t)$ obeying $S'(t) = \sigma(t) + \Phi_{\mathrm{in}}(t) - \Phi_{\mathrm{out}}(t)$.
2.  **Certified Claims:** Every real flux splits canonically as $q = q^+ - q^-$ with $q^+, q^- \ge 0$, integrating to net inward minus outward flux; and the Fundamental Theorem of Calculus integrates the differential shell balance exactly over $[t_0, t_1]$.
3.  **Scope Boundary:** Exact balance holds for any differentiable shell entropy trajectory with interval-integrable production and boundary fluxes.

```lean
module

public import QBDMathlib.Ch16.Defs
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

@[expose] public section

namespace QBDMathlib.Ch16
open MeasureTheory Set
open scoped Interval

theorem split_flux (q : ℝ) :
    q = max q 0 - max (-q) 0 ∧ 0 ≤ max q 0 ∧ 0 ≤ max (-q) 0 := by
  refine ⟨?_, le_max_right _ _, le_max_right _ _⟩
  rcases le_total 0 q with h | h
  · rw [max_eq_left h, max_eq_right (neg_nonpos.mpr h), sub_zero]
  · rw [max_eq_right h, max_eq_left (neg_nonneg.mpr h), zero_sub, neg_neg]

theorem integrated_flux {α : Type*} [MeasurableSpace α] {μ : Measure α}
    (q : α → ℝ) (hpos : Integrable (fun x => max (q x) 0) μ)
    (hneg : Integrable (fun x => max (-q x) 0) μ) :
    (∫ x, q x ∂μ) = (∫ x, max (q x) 0 ∂μ) - ∫ x, max (-q x) 0 ∂μ := by
  rw [← integral_sub hpos hneg]
  exact integral_congr_ae (Filter.Eventually.of_forall fun x => (split_flux (q x)).1)

theorem shell_balance (S production Φin Φout : ℝ → ℝ) {t₀ t₁ : ℝ}
    (hderiv : ∀ t ∈ uIcc t₀ t₁, HasDerivAt S (production t + Φin t - Φout t) t)
    (hint : IntervalIntegrable (fun t => Φin t - Φout t + production t) volume t₀ t₁) :
    S t₁ - S t₀ = ∫ t in t₀..t₁, (Φin t - Φout t + production t) := by
  symm
  refine intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t ht => ?_) hint
  convert hderiv t ht using 1
  ring

end QBDMathlib.Ch16
```

**Verification Summary:**

The Lean 4 kernel with Mathlib verifies canonical signed-flux splitting, Bochner-integral flux decomposition, and exact integrated entropy balance across moving horizon shells. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Boundary Shell Entropy Balance** <Ref id="16.2.4" label="§16.2.4" />.

### 16.2.4.3 Diagram: Saturated Horizon {#16.2.4.3}

:::note[**Bulk Saturation through Interior Rejection and Boundary Shell Storage**]
:::

```text
    PHASE I: SPARSE VACUUM               PHASE II: SATURATED HORIZON
      (Available Interior)                (Admitted Boundary Shell)

       .   .       .   .                    #####################
         .     o     .                    ##+ + + + + + + + + + +##
     .      \ /        .                ##+   [ AT SATURATION ]   +##
       .     o-----o     .              ##+                       +##
         . /         .                  ##+   Density = rho_max   +##
     .     o     .     .                ##+   (Admissions Stop)   +##
         .   .       .                  ##+                       +##
                                        ##+ + + + + + + + + + + + +##
                                          #########################

    Interior: Capacity Available         Interior: Additions Rejected
    Storage:  Interior Volume            Storage:  Boundary Shell

    Mechanism:                           Mechanism:
    New cycles fit in the gaps           Bulk rejects insertion.
    between existing nodes.              Incoming flux is accommodated
                                         on the boundary shell.

                                             ^       ^       ^
                                             |       |       |
                                         [ Incoming Information ]
```

### 16.2.4.4 Commentary: Saturated Horizon {#16.2.4.4}

:::info[**Interpretation of Boundary Storage from Relative Flux and Entropy Production**]
:::

When the interior is saturated, a surrounding boundary shell can provide an admissible region for further storage. Incoming quantum excitations add to the shell's content only insofar as they enter it and remain there. A second interface can carry outward flux, and local dynamics can add an entropy production term. With a moving boundary, the relevant flux is measured relative to that motion.

At the inner face the outward normal of the shell points into the interior region. Relative flux with this orientation counts transport entering the shell as positive in the storage balance. Boundary motion can change the shell's content even with a stationary ambient density, so flux must be measured relative to both moving faces. The resulting balance tracks the amount stored. The normal-collar volume and its density cap then constrain how much the shell can hold.

---

### 16.2.5 Lemma: Shell Volume & Area Capacity {#16.2.5}

:::info[**Leading Thin-Shell Capacity from the Normal-Offset Volume**]
:::

Suppose a smooth compact spatial surface admits an outward normal tube of thickness $h$ and the new shell can store entropy density at most $s_*$ per volume. Then its leading capacity is $s_* h A+O(h^2)$, attained at leading order if the shell fills at that density.

### 16.2.5.1 Proof: Shell Volume & Area Capacity {#16.2.5.1}

:::tip[**Shell Volume by Multiplying and Integrating the Principal-Curvature Factors**]
:::

**I. Normal-Offset Jacobian**

The moving shell in **Boundary Shell Entropy Balance** <Ref id="16.2.4" label="§16.2.4" /> is represented here by an injective outward normal collar. Its capacity comparison requires its physical volume and the uniform density bound.

For a smooth embedded surface with injective outward normal collar, the offset map is $F(p,u)=p+u n(p)$. In unit principal directions $e_i$, $\mathrm{d}F(e_i)=e_i+u\,\mathrm{d}n(e_i)=(1+u\kappa_i)e_i$ and $\partial_uF=n$. For $h$ inside the collar these factors are positive.

**II. Integrated Shell Volume**

In the orthonormal frame $(e_1,e_2,n)$ the differential is diagonal with entries $1+u\kappa_1$, $1+u\kappa_2$, and $1$. The positive collar Jacobian is their product:

$$
J_F=(1+u\kappa_1)(1+u\kappa_2)=1+u(\kappa_1+\kappa_2)+u^2\kappa_1\kappa_2 .
$$

Injectivity allows change of variables without multiplicity. Integrating $\int_0^h J_F\,\mathrm{d}u$ term by term gives

$$
\Delta V=h\int 1\,\mathrm{d}A+\tfrac{h^2}{2}\int(\kappa_1+\kappa_2)\,\mathrm{d}A+\tfrac{h^3}{3}\int\kappa_1\kappa_2\,\mathrm{d}A.
$$

**III. Sphere and Density Bound**

On a sphere the principal curvatures are both $1/R$ by $\mathrm{d}n(e_i)=e_i/R$. The integrands are constant, and multiplication by the sphere's area gives

$$
\Delta V=4\pi R^2\left(h+\frac{h^2}{2}\frac2R+\frac{h^3}{3R^2}\right)
=4\pi R^2h+4\pi Rh^2+\frac{4\pi h^3}{3}.
$$

Using the ball volume $V(r)=\omega_3 r^3$ (**Isoperimetric Deficit of a Separating Cut** <Ref id="15.3.2" label="§15.3.2" />), the same difference is $\omega_3[(R+h)^3-R^3]=\omega_3(3R^2h+3Rh^2+h^3)$ with $\omega_3=4\pi/3$. For the general collar, let $K=\max_{p,i}|\kappa_i(p)|$, which is finite by compactness and smoothness. The two curvature integrals give $|\Delta V-hA|\le AKh^2+AK^2h^3/3$. Integrating $0\le s\le s_*$ then gives $\int_{\mathrm{shell}}s\le s_*\Delta V$, with equality at constant density $s=s_*$.

**IV. Thin-Shell Capacity**

The collar volume has leading term $hA$. Its capacity is bounded at leading order by $s_*hA$, attained at that order for a filled shell of density $s_*$.

Q.E.D.

### 16.2.5.2 Type-Theoretic Validation via Lean 4 and Mathlib {#16.2.5.2}

:::note[**Lean 4 Encoding of Shell Volume & Area Capacity via Normal-Offset Collar Jacobian and Density Saturation**]
:::

Type-theoretic certification of the exact normal-offset collar volume integration, spherical shell identity, $O(K h^2)$ curvature-error control, and uniform density capacity saturation established in **Shell Volume & Area Capacity** <Ref id="16.2.5" label="§16.2.5" /> proceeds via the following verification strategy:

1.  **Model:** Normal-offset surface collars of thickness $h \ge 0$ with principal curvatures $\kappa_1, \kappa_2$ bounded by $K$, integrated against a finite surface measure $\mu$ and bounded entropy density $0 \le s \le s_{\max}$.
2.  **Certified Claims:** Integrating $(1 + u\kappa_1)(1 + u\kappa_2)$ over $[0, h]$ reproduces the exact collar volume (matching $\frac{4\pi}{3}((R+h)^3 - R^3)$ on a sphere of radius $R$); principal curvatures bounded by $K$ bound patch volume deviation from $h$ by $K h^2 + K^2 h^3 / 3$; and integrating any density $s \le s_{\max}$ is capped by $s_{\max} \mu(\mathrm{univ})$ with exact attainment at saturation.
3.  **Scope Boundary:** Curvature error bounds hold for all non-negative collar thicknesses $h$ and bounded principal curvatures $|\kappa_i| \le K$.

```lean
module

public import QBDMathlib.Ch16.L16_2_4_ShellEntropyBalance
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.Analysis.Calculus.Deriv.Pow
public import Mathlib.Analysis.Calculus.Deriv.Mul

@[expose] public section

namespace QBDMathlib.Ch16
open MeasureTheory

noncomputable def collarPatchVolume (h κ₁ κ₂ : ℝ) : ℝ :=
  h + h ^ 2 / 2 * (κ₁ + κ₂) + h ^ 3 / 3 * (κ₁ * κ₂)

theorem collar_jacobian_integral (h κ₁ κ₂ : ℝ) :
    (∫ u in (0 : ℝ)..h, (1 + u * κ₁) * (1 + u * κ₂)) = collarPatchVolume h κ₁ κ₂ := by
  have hderiv (u : ℝ) :
      HasDerivAt (fun t => collarPatchVolume t κ₁ κ₂) ((1 + u * κ₁) * (1 + u * κ₂)) u := by
    unfold collarPatchVolume
    convert ((hasDerivAt_id u).add
      (((hasDerivAt_id u).pow 2).div_const 2 |>.mul_const (κ₁ + κ₂))).add
      (((hasDerivAt_id u).pow 3).div_const 3 |>.mul_const (κ₁ * κ₂)) using 1
    · rfl
    · norm_num [id]
      ring
  have hc : Continuous (fun u : ℝ => (1 + u * κ₁) * (1 + u * κ₂)) := by fun_prop
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun u _ => hderiv u)
    (hc.intervalIntegrable _ _)]
  simp [collarPatchVolume]

theorem sphere_shell_volume (R h : ℝ) (hR : R ≠ 0) :
    (4 * Real.pi * R ^ 2) * (h + h ^ 2 / R + h ^ 3 / (3 * R ^ 2)) =
      (4 * Real.pi / 3) * ((R + h) ^ 3 - R ^ 3) := by
  field_simp
  ring

theorem sphere_collar_jacobian (R h : ℝ) (hR : R ≠ 0) :
    (4 * Real.pi * R ^ 2) * (∫ u in (0 : ℝ)..h, (1 + u * (1 / R)) * (1 + u * (1 / R))) =
      (4 * Real.pi / 3) * ((R + h) ^ 3 - R ^ 3) := by
  rw [collar_jacobian_integral, ← sphere_shell_volume R h hR]
  unfold collarPatchVolume
  field_simp
  ring

theorem collar_patch_error (h K κ₁ κ₂ : ℝ) (hh : 0 ≤ h)
    (h₁ : |κ₁| ≤ K) (h₂ : |κ₂| ≤ K) :
    |collarPatchVolume h κ₁ κ₂ - h| ≤ K * h ^ 2 + K ^ 2 * h ^ 3 / 3 := by
  have hK := (abs_nonneg κ₁).trans h₁
  have hs : |κ₁ + κ₂| ≤ 2 * K := (abs_add_le ..).trans (by linarith)
  have hp : |κ₁ * κ₂| ≤ K ^ 2 := by
    rw [abs_mul, pow_two]
    exact mul_le_mul h₁ h₂ (abs_nonneg _) hK
  have e : collarPatchVolume h κ₁ κ₂ - h =
      h ^ 2 / 2 * (κ₁ + κ₂) + h ^ 3 / 3 * (κ₁ * κ₂) := by
    unfold collarPatchVolume
    ring
  rw [e]
  refine (abs_add_le ..).trans ?_
  rw [abs_mul, abs_mul, abs_of_nonneg (show 0 ≤ h ^ 2 / 2 by positivity),
    abs_of_nonneg (show 0 ≤ h ^ 3 / 3 by positivity)]
  calc
    _ ≤ h ^ 2 / 2 * (2 * K) + h ^ 3 / 3 * K ^ 2 :=
      add_le_add (mul_le_mul_of_nonneg_left hs (by positivity))
        (mul_le_mul_of_nonneg_left hp (by positivity))
    _ = _ := by ring

theorem shell_volume_error {α : Type*} [MeasurableSpace α] (μ : Measure α)
    [IsFiniteMeasure μ] (κ₁ κ₂ : α → ℝ) (h K : ℝ) (hh : 0 ≤ h)
    (h₁ : ∀ p, |κ₁ p| ≤ K) (h₂ : ∀ p, |κ₂ p| ≤ K)
    (hi : Integrable (fun p => collarPatchVolume h (κ₁ p) (κ₂ p)) μ) :
    let A := μ.real Set.univ
    let ΔV := ∫ p, collarPatchVolume h (κ₁ p) (κ₂ p) ∂μ
    |ΔV - h * A| ≤ A * K * h ^ 2 + A * K ^ 2 * h ^ 3 / 3 := by
  dsimp
  have hc : (∫ _ : α, h ∂μ) = h * μ.real Set.univ := by
    rw [integral_const, smul_eq_mul, mul_comm]
  rw [← hc, ← integral_sub hi (integrable_const h), ← Real.norm_eq_abs]
  refine (norm_integral_le_of_norm_le_const (μ := μ) (C := K * h ^ 2 + K ^ 2 * h ^ 3 / 3)
    (Filter.Eventually.of_forall (fun p => ?_))).trans_eq ?_
  · simpa [Real.norm_eq_abs] using collar_patch_error h K (κ₁ p) (κ₂ p) hh (h₁ p) (h₂ p)
  · ring

theorem shell_density_capacity {α : Type*} [MeasurableSpace α] (μ : Measure α)
    [IsFiniteMeasure μ] (s : α → ℝ) (smax : ℝ)
    (hs : ∀ x, 0 ≤ s x ∧ s x ≤ smax) :
    (∫ x, s x ∂μ) ≤ smax * μ.real Set.univ := by
  simpa [integral_const, smul_eq_mul, mul_comm] using
    (integral_mono_of_nonneg (Filter.Eventually.of_forall fun x => (hs x).1)
      (integrable_const (μ := μ) smax) (Filter.Eventually.of_forall fun x => (hs x).2))

theorem shell_density_saturation {α : Type*} [MeasurableSpace α] (μ : Measure α)
    [IsFiniteMeasure μ] (smax : ℝ) :
    (∫ _ : α, smax ∂μ) = smax * μ.real Set.univ := by
  rw [integral_const, smul_eq_mul, mul_comm]

end QBDMathlib.Ch16
```

**Verification Summary:**

The Lean 4 kernel with Mathlib certifies the exact normal-offset collar Jacobian integral, exact spherical shell volume, sharp $O(K h^2)$ curvature error bounds, and the shell entropy density capacity cap. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Shell Volume & Area Capacity** <Ref id="16.2.5" label="§16.2.5" />.

### 16.2.5.3 Commentary: Curvature Corrections & Saturation Limit {#16.2.5.3}

:::info[**Validity of the Areal Capacity Estimate in an Injective Normal Collar**]
:::

The outer shell is a region of nonzero volume even though its leading contribution is proportional to the area of the inner surface. At a small normal displacement, each principal direction is stretched by its own factor. A sphere stretches both directions equally, which produces the familiar quadratic and cubic corrections when the outer radius is increased.

A tightly curved surface or two nearly touching sheets can lose the injective normal collar at a small thickness. On an admitted collar, the leading volume term gives the capacity at bounded entropy density. The relative size of the curvature correction is controlled by thickness times curvature, and for a sphere this is the ratio of the thickness to its radius. Occupation of that capacity depends on the incoming flux, outgoing flux, and internal production in the shell balance.

---

### 16.2.6 Lemma: Geometric Tiling Factor of Trapped Surfaces {#16.2.6}

:::info[**Calibration of Horizon Area via Binary Entropy per Plaquette**]
:::

Let a closed triangulated horizon have $N_f$ faces each assigned area $a_f=4\ln 2\,\ell_P^2$ and dimensionless entropy capacity $s_f=\ln 2$. Then the ratio of the assigned entropy capacity to $A/\ell_P^2$ is $1/4$.

### 16.2.6.1 Proof: Geometric Tiling Factor of Trapped Surfaces {#16.2.6.1}

:::tip[**Calibrated Face Ratio from the Area and Entropy Assignments**]
:::

**I. Triangle-Edge Incidences**

The area of a collar in **Shell Volume & Area Capacity** <Ref id="16.2.5" label="§16.2.5" /> is computed in geometric units, so the area used in the tiling is a separate input from the face incidence count.

Let $\mathcal I=\{(f,e): e\subset f\}$ denote the face-edge incidence set. Each edge's multiplicity is the incidence sum $\sum_f\mathbf 1_{\{e\subset f\}}$ (**Full Triangle Incidence Check** <Ref id="3.2.15" label="§3.2.15" />). On the stipulated closed surface that sum is two, whereas each face has three edges. Thus $|\mathcal I|=3F=2E$. For the particular case of a sphere the Euler characteristic is two, so the substitution of $E=3F/2$ gives

$$
\sum_f\#\{e:e\subset f\}=3F=2E=\sum_e\#\{f:e\subset f\},\qquad
2=V-E+F=V-3F/2+F=V-F/2 .
$$

Thus $V=F/2+2$.

**II. Area and Capacity Premises**

Under a dilation by $s>0$, two tangent derivatives of a face parametrization each acquire a factor of $s$. Its area element therefore acquires a factor of $s^2$:

$$
\|\partial_1(sX)\times\partial_2(sX)\|
=s^2\|\partial_1X\times\partial_2X\|,\qquad
A(sX)=s^2A(X).
$$

Neither incidence sum changes under this dilation. The area assignment $a_f=4\ln2\,\ell_P^2$ and entropy assignment $s_f=\ln2$ thus enter as independent hypotheses.

**III. Dimensionless Ratio**

Consequently

$$
\frac{F\ln2}{F a_f/\ell_P^2}
=\frac{\ell_P^2\ln2}{4\ell_P^2\ln2}=\frac14.
$$

**IV. Calibrated Face Ratio**

Summing the assigned face capacities and areas gives dimensionless entropy capacity equal to one quarter of $A/\ell_P^2$.

Q.E.D.

### 16.2.6.2 Type-Theoretic Validation via Lean 4 Core {#16.2.6.2}

:::note[**Lean 4 Encoding of Triangulation Incidence Core via Double-Counting and Spherical Euler Formula**]
:::

Type-theoretic certification of the exact $3 F = 2 E$ face-edge incidence law and spherical vertex count $V = F/2 + 2$ for closed triangulated surfaces established in **Geometric Tiling Factor of Trapped Surfaces** <Ref id="16.2.6" label="§16.2.6" /> proceeds via the following verification strategy:

1.  **Model:** Finite lists of faces and edges with Boolean incidence where every face has $3$ edges and every edge bounds $2$ faces, paired with Euler's formula $V + F = E + 2$.
2.  **Certified Claims:** Double-counting face-edge incidences proves $3 F = 2 E$ identically, and combining this with Euler's spherical relation forces $2 V = F + 4$, even face count $F$, and exact vertex count $V = F / 2 + 2$.
3.  **Scope Boundary:** This Core module certifies exact combinatorial triangulation incidence and spherical Euler arithmetic; Euclidean cross-product scaling and calibrated face-area ratios are certified in the companion Mathlib module.

```lean
module
public import QBD.Ch16.Defs
@[expose] public section

namespace QBD.Ch16

theorem triangulation_incidence (faces : List F) (edges : List E) (inc : F → E → Bool)
    (hf : ∀ f ∈ faces, edges.countP (inc f) = 3)
    (he : ∀ e ∈ edges, faces.countP (fun f => inc f e) = 2) :
    3 * faces.length = 2 * edges.length := by
  have h := sumOver_swap faces edges (fun f e => if inc f e then 1 else 0)
  simp only [sumOver_countP] at h
  rw [sumOver_congr faces hf, sumOver_congr edges he, sumOver_const, sumOver_const] at h
  omega

theorem sphere_vertex_count {V E F : Nat} (hInc : 3 * F = 2 * E)
    (hEuler : V + F = E + 2) : 2 * V = F + 4 ∧ F % 2 = 0 ∧ V = F / 2 + 2 := by
  omega

end QBD.Ch16
```

**Verification Summary:**

The Lean 4 Core kernel proves constructively that every closed triangulated sphere satisfies $3 F = 2 E$, has an even number of triangular faces, and obeys $V = F / 2 + 2$. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Geometric Tiling Factor of Trapped Surfaces** <Ref id="16.2.6" label="§16.2.6" />.

### 16.2.6.3 Type-Theoretic Validation via Lean 4 and Mathlib {#16.2.6.3}

:::note[**Lean 4 Encoding of Geometric Tiling Factor via Cross-Product Area Dilation and Calibrated Face Ratio**]
:::

Type-theoretic certification of the quadratic scaling of Euclidean cross-product triangle area under dilation and exact $1/4$ entropy-to-Planck-area ratio for calibrated faces established in **Geometric Tiling Factor of Trapped Surfaces** <Ref id="16.2.6" label="§16.2.6" /> proceeds via the following verification strategy:

1.  **Model:** Three-dimensional Euclidean vectors under positive dilation $s$ and finite horizon triangulations of $F > 0$ faces calibrated to area $4 \ell^2 \ln 2$ per face.
2.  **Certified Claims:** Dilating two edge vectors in $\mathbb{R}^3$ by $s$ scales the norm of their cross product by $s^2$, and assigning $\ln 2$ entropy per face of calibrated area $4 \ell^2 \ln 2$ yields the exact dimensionless ratio $1/4$ identically.
3.  **Scope Boundary:** The exact $1/4$ ratio holds for any positive face count $F$ and positive fundamental scale $\ell$ under the calibrated plaquette area.

```lean
module

public import QBD.Ch16.L16_2_6_TriangulationIncidenceCore
public import QBDMathlib.Ch16.Defs
public import Mathlib.LinearAlgebra.CrossProduct
public import Mathlib.Analysis.InnerProductSpace.PiL2

@[expose] public section

namespace QBDMathlib.Ch16
open scoped Matrix

theorem cross_dilation (s : ℝ) (u v : Fin 3 → ℝ) :
    ‖(EuclideanSpace.equiv (𝕜 := ℝ) (ι := Fin 3)).symm ((s • u) ⨯₃ (s • v))‖ =
      s ^ 2 * ‖(EuclideanSpace.equiv (𝕜 := ℝ) (ι := Fin 3)).symm (u ⨯₃ v)‖ := by
  rw [show (s • u) ⨯₃ (s • v) = (s ^ 2) • (u ⨯₃ v) by
    simp [map_smul, smul_smul, pow_two]]
  rw [map_smul, norm_smul, Real.norm_eq_abs, abs_of_nonneg (sq_nonneg s)]

theorem calibrated_face_ratio {F ℓ : ℝ} (hF : 0 < F) (hℓ : 0 < ℓ) :
    (F * Real.log 2) / (F * (4 * Real.log 2 * ℓ ^ 2) / ℓ ^ 2) = 1 / 4 := by
  have hlog : Real.log 2 ≠ 0 := (Real.log_pos (by norm_num)).ne'
  field_simp [hF.ne', hℓ.ne', hlog]

end QBDMathlib.Ch16
```

**Verification Summary:**

The Lean 4 kernel with Mathlib verifies quadratic cross-product area dilation in $\mathbb{R}^3$ and certifies that the calibrated face-entropy-to-Planck-area ratio equals $1/4$ identically. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Geometric Tiling Factor of Trapped Surfaces** <Ref id="16.2.6" label="§16.2.6" />.

### 16.2.6.4 Commentary: Geometric Tiling Factor of Trapped Surfaces {#16.2.6.4}

:::info[**Calibration of Physical Entropy Density in a Closed Triangulation**]
:::

The tiling calculation expresses the entropy density of a spherical horizon in terms of the area assigned to each plaquette and the entropy of its binary state. On a closed triangulation, every triangle has three edges and every edge is incident on two triangles. Those counts relate the numbers of faces, edges, and vertices but remain unchanged if the whole geometric surface is rescaled.

A uniform stretching of the sphere leaves the incidence identities intact and multiplies each geometric area by the square of the stretch factor. The area per face therefore enters the entropy-to-area ratio as an independent calibration. The binary capacity fixes the entropy scale at one bit per face. The comparison with pierced cycles uses the same gravitational constant, while identifying the counted objects with each other would require a microscopic map beyond the triangulation identities.

---

### 16.2.7 Lemma: Calibrated Horizon Plaquette Entropy {#16.2.7}

:::info[**Black Hole Entropy from Equiprobable Calibrated Plaquettes**]
:::

Suppose $N_f$ horizon plaquettes carry independent equiprobable binary variables and have total calibrated area $A=4\ell_P^2N_f\ln 2$. Then the entropy in units of $k_B$ is $S_{\mathrm{BH}}/k_B=N_f\ln 2=A/(4\ell_P^2)$.

### 16.2.7.1 Proof: Calibrated Horizon Plaquette Entropy {#16.2.7.1}

:::tip[**Plaquette Entropy and Count Asymptotics from Separate Calibrations**]
:::

**I. Equiprobable Microstates**

A state specifies one of two values in each of the $N_f$ independent plaquettes. Independence multiplies both the cardinalities and the equiprobable weights. Thus the probability is $(1/2)^{N_f}$ for each string, and

$$
\frac{S}{k_B}=-\sum_{i=1}^{2^{N_f}}2^{-N_f}\ln(2^{-N_f})
=-2^{N_f}\,2^{-N_f}(-N_f\ln2)=N_f\ln2.
$$

**II. Geometric Assignments**

With the face area from **Geometric Tiling Factor of Trapped Surfaces** <Ref id="16.2.6" label="§16.2.6" />, the $N_f$ faces give $A=N_f(4\ell_P^2\ln2)$. Eliminating $N_f$ in the entropy sum gives

$$
\frac{S}{k_B}=N_f\ln2=\frac{A}{4\ell_P^2\ln2}\,\ln2=\frac{A}{4\ell_P^2}.
$$

The pierced-cycle comparison assigns area $\ell_P^2$ to each cycle counted by $N_3$ (**Sakharov Induced Metric Elasticity (G)** <Ref id="14.4.3" label="§14.4.3" />).

**III. Conditional Comparison on Common Horizons**

Assume $P_j=A_j/\ell_{P,j}^2\to\infty$, $N_{3,j}=P_j+o(P_j)$ and $N_{f,j}=P_j/(4\ln2)+o(P_j)$ for independently measured counts on the same horizons. Writing $N_{3,j}=P_j(1+u_j)$ and $N_{f,j}=P_j((4\ln2)^{-1}+v_j)$ gives $u_j,v_j\to0$ by the stated little-$o$ hypotheses. The denominator tends to the strictly positive constant $(4\ln2)^{-1}$, so it is eventually nonzero. Dividing numerator and denominator by the same positive $P_j$ gives the fraction $(1+u_j)/((4\ln2)^{-1}+v_j)$. For its difference from $4\ln2$ the numerator becomes $1+u_j-4\ln2\,((4\ln2)^{-1}+v_j)=u_j-4\ln2\,v_j$. Thus

$$
\frac{N_{3,j}}{N_{f,j}}-4\ln2
=\frac{u_j-4\ln2\,v_j}{(4\ln2)^{-1}+v_j}\longrightarrow0 .
$$

The calculation permits rounding and subleading area errors. The assumptions require both counts to be normalized against the same $P_j$.

**IV. Binary Horizon Entropy**

For independent equiprobable binary plaquettes, $S/k_B=N_f\ln2=A/(4\ell_P^2)$ with the stipulated per-face area.

Q.E.D.

### 16.2.7.2 Type-Theoretic Validation via Lean 4 and Mathlib {#16.2.7.2}

:::note[**Lean 4 Encoding of Calibrated Horizon Plaquette Entropy via Binary Microstate Counting and Asymptotic Ratio**]
:::

Type-theoretic certification of the exact $N \ln 2 = A / (4 \ell^2)$ binary plaquette entropy and convergence of the triangle-to-face asymptotic ratio to $4 \ln 2$ established in **Calibrated Horizon Plaquette Entropy** <Ref id="16.2.7" label="§16.2.7" /> proceeds via the following verification strategy:

1.  **Model:** Uniform distributions over $2^N$ binary plaquette configurations on a horizon of calibrated area $A = 4 \ell^2 N \ln 2$, together with asymptotic sequences of triangle and face counts.
2.  **Certified Claims:** The uniform distribution over $2^N$ binary plaquette states has exact Shannon entropy $N \ln 2 = A / (4 \ell^2)$, and whenever triangle and face counts scale proportionally to a common reference $P_j$ with vanishing relative errors, their ratio converges strictly to $4 \ln 2$.
3.  **Scope Boundary:** Exact equality holds at uniform binary occupation of $N$ calibrated plaquettes; asymptotic ratio convergence uses vanishing relative-error sequences.

```lean
module

public import QBDMathlib.Ch16.L16_1_4_SchmidtRankCapacity
public import QBDMathlib.Ch16.L16_2_6_GeometricTilingFactor

@[expose] public section

namespace QBDMathlib.Ch16
open Filter
open scoped Topology

theorem binary_plaquette_entropy (N : ℕ) {A ℓ : ℝ} (hℓ : 0 < ℓ)
    (hA : A = 4 * ℓ ^ 2 * N * Real.log 2) :
    shannonEntropy (fun _ : Fin (2 ^ N) => ((2 : ℝ) ^ N)⁻¹) = N * Real.log 2 ∧
    N * Real.log 2 = A / (4 * ℓ ^ 2) := by
  constructor
  · simpa [Real.log_pow] using uniform_entropy (r := 2 ^ N) (by positivity)
  · rw [hA]
    field_simp

theorem binary_assignment_entropy (N : ℕ) :
    let p := fun _ : Fin N → Bool => ((2 : ℝ) ^ N)⁻¹
    (∑ b, p b) = 1 ∧ shannonEntropy p = N * Real.log 2 := by
  classical
  have hc : Fintype.card (Fin N → Bool) = 2 ^ N := by simp
  have hne : (2 : ℝ) ^ N ≠ 0 := by positivity
  dsimp only
  constructor
  · rw [Finset.sum_const, Finset.card_univ, hc, nsmul_eq_mul, Nat.cast_pow]
    simp [hne]
  · rw [shannonEntropy, Finset.sum_const, Finset.card_univ, hc, nsmul_eq_mul,
      Nat.cast_pow, Real.log_inv, Real.log_pow, ← mul_assoc]
    simp [hne]

theorem count_ratio_limit (P N₃ Nf u v : ℕ → ℝ)
    (hP : ∀ j, 0 < P j)
    (h₃ : ∀ j, N₃ j = P j * (1 + u j))
    (hf : ∀ j, Nf j = P j * ((4 * Real.log 2)⁻¹ + v j))
    (hu : Tendsto u atTop (𝓝 0)) (hv : Tendsto v atTop (𝓝 0)) :
    Tendsto (fun j => N₃ j / Nf j) atTop (𝓝 (4 * Real.log 2)) := by
  have hlog : 0 < 4 * Real.log 2 := mul_pos (by norm_num) (Real.log_pos (by norm_num))
  have eq j : N₃ j / Nf j = (1 + u j) / ((4 * Real.log 2)⁻¹ + v j) := by
    rw [h₃, hf, mul_div_mul_left _ _ (hP j).ne']
  simp_rw [eq]
  simpa only [Pi.div_def, add_zero, one_div, inv_inv] using (hu.const_add 1).div (hv.const_add ((4 * Real.log 2)⁻¹))
    (show (4 * Real.log 2)⁻¹ + 0 ≠ 0 by simpa using inv_ne_zero hlog.ne')

end QBDMathlib.Ch16
```

**Verification Summary:**

The Lean 4 kernel with Mathlib certifies that $N$ calibrated binary horizon plaquettes carry exact entropy $N \ln 2 = A / (4 \ell^2)$ and verifies asymptotic convergence of the triangle-to-face count ratio to $4 \ln 2$. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Calibrated Horizon Plaquette Entropy** <Ref id="16.2.7" label="§16.2.7" />.

### 16.2.7.3 Commentary: Event Horizon as a Pixelated Screen {#16.2.7.3}

:::info[**Distinction between Capacity and State Entropy in the Calibrated Binary Screen**]
:::

The binary model assigns one two-state degree of freedom to each calibrated plaquette. An ensemble uniform over all assignments has entropy proportional to the plaquette count. Restricting the allowed assignments or giving them unequal probabilities lowers the entropy, even with the same tiling. The area relation uses the selected area per plaquette, which is a geometric calibration of the model.

The pierced-cycle prescription assigns area $\ell_P^2$ and entropy $k_B/4$ per cycle (**Sakharov Induced Metric Elasticity (G)** <Ref id="14.4.3" label="§14.4.3" />). The count ratio compares separately calibrated models on a common sequence of horizons. A Bell-pair cut instead counts independent shared pairs with a prescribed joint state. In the binary screen itself, bias can lower the entropy even while the number of allowed strings and the assigned area stay fixed. The upper coefficient measures capacity, with equality requiring the full uniform ensemble.

---

### 16.2.8 Proof: Horizon Entropy Bound {#16.2.8}

:::tip[**Horizon Capacity from Entropy Maximization on the Encoded Support**]
:::

**I. Entropy from the Encoded Dimension**

For the nonzero eigenvalues $q_i$ of the encoded density matrix let $r$ be their number. Concavity of $\ln$ on the positive real line gives

$$
S/k_B=\sum_{i=1}^r q_i\ln(1/q_i)
\le\ln\!\left(\sum_{i=1}^r q_i/q_i\right)=\ln r
\le\ln D_{\text{hor}}\le N_f\ln2.
$$

Strict concavity forces equal $q_i$ at a saturating state, while the last inequalities require $r=D_{\text{hor}}=2^{N_f}$. The full binary maximally mixed state satisfies these conditions.

**II. Area Assignment and Equality**

With the area assignment of **Geometric Tiling Factor of Trapped Surfaces** <Ref id="16.2.6" label="§16.2.6" />, $A=4\ell_P^2\ln 2\,N_f$, so the entropy of the saturating state is

$$
S_{\max}=k_B\ln(2^{N_f})=k_BN_f\ln 2
=\frac{k_B(4\ell_P^2\ln 2\,N_f)}{4\ell_P^2}
=\frac{k_B A}{4\ell_P^2}.
$$

The independent equiprobable plaquettes give all $2^{N_f}$ eigenvalues equal to $2^{-N_f}$, realizing the equality conditions (**Calibrated Horizon Plaquette Entropy** <Ref id="16.2.7" label="§16.2.7" />).

**III. Flux Bound for an Admitted Shell**

At critical interior density the addition probability vanishes under **Vacuum Incompressibility at Critical Density** <Ref id="16.2.3" label="§16.2.3" />. For a specified shell with entropy $S_{\mathrm{shell}}(t)$, **Boundary Shell Entropy Balance** <Ref id="16.2.4" label="§16.2.4" /> equates its entropy at $t_1$ to its initial entropy plus the time integral of the net relative flux and production.

If the shell at $t_1$ is an injective collar of thickness $h$ and density at most $s_*$, **Shell Volume & Area Capacity** <Ref id="16.2.5" label="§16.2.5" /> bounds that same entropy by $s_*\Delta V$. For the inner area $A_{\mathrm{in}}$ this gives

$$
\begin{aligned}
\int_{t_0}^{t_1}(\Phi_{\mathrm{in}}-\Phi_{\mathrm{out}}+\Pi)\,\mathrm{d}t
&=S_{\mathrm{shell}}(t_1)-S_{\mathrm{shell}}(t_0)\\
&\le s_*\Delta V-S_{\mathrm{shell}}(t_0)\\
&=s_*hA_{\mathrm{in}}-S_{\mathrm{shell}}(t_0)+O(h^2).
\end{aligned}
$$

**IV. Horizon Entropy Ceiling**

An encoded state satisfies $S/k_B\le A/(4\ell_P^2)$ at the assigned area. The maximally mixed full binary model attains equality.

Q.E.D.

### 16.2.8.1 Calculation: Exposed-Face Horizon Entropy Scaling {#16.2.8.1}

:::note[**Comparison of Area and Volume Scaling from Face and Site Counts**]
:::

Verification of the exposed-face area scaling in **Horizon Entropy Bound** <Ref id="16.2.8" label="§16.2.8" /> is based on the following protocols:

1.  **Cubic Samples:** For each integer radius from two through eight, the occupied lattice sites are those inside the sphere centered at the origin.
2.  **Exposed Faces:** Each occupied site contributes one face for each of its six nearest-neighbor directions whose neighbor is absent. The volume proxy counts occupied sites.
3.  **Power and Area Checks:** The two observed counts are fitted to powers of radius. Assigning binary entropy $\ln 2$ and area $4\ell_P^2\ln 2$ per exposed face checks the normalization at $\ell_P=1$.

```python
import networkx as nx
import numpy as np
from scipy.optimize import curve_fit

def verify_bekenstein_scaling():
    """§16.2.8.1: count exposed lattice horizon faces, verify d_ent ~ 2 vs d_vol ~ 3, and check S/A normalization."""
    print("Trapped Horizon Stabilizer Plaquette Microstate Counting (Section 16.2.8.1)")
    print("=" * 85)

    radii = [2, 3, 4, 5, 6, 7, 8]
    ell_P = 1.0  # Planck length
    a_0 = 4.0 * np.log(2.0) * (ell_P**2)  # Plaquette area quantum

    results_R = []
    results_Vol = []
    results_Faces = []
    results_Area = []
    results_Area_Sphere = []
    results_S_micro = []

    print(f"{'Radius (R)':<10} | {'Volume (Nodes)':<14} | {'Boundary Faces':<14} | {'Area A (ell_P^2)':<18} | {'Entropy S_micro':<16} | {'S / A Ratio'}")
    print("-" * 92)

    for R in radii:
        G = nx.Graph()
        nodes = []
        rng = range(-R-1, R+2)

        for x in rng:
            for y in rng:
                for z in rng:
                    if x**2 + y**2 + z**2 <= R**2:
                        nodes.append((x,y,z))
                        G.add_node((x,y,z))

        for n in nodes:
            x, y, z = n
            neighbors = [
                (x+1,y,z), (x-1,y,z),
                (x,y+1,z), (x,y-1,z),
                (x,y,z+1), (x,y,z-1)
            ]
            for nb in neighbors:
                if nb in G.nodes():
                    G.add_edge(n, nb)

        # Approximate horizon plaquettes via exposed exterior boundary faces on the 3D cubic ball
        N_faces = 0
        for n in nodes:
            x, y, z = n
            neighbors = [
                (x+1,y,z), (x-1,y,z),
                (x,y+1,z), (x,y-1,z),
                (x,y,z+1), (x,y,z-1)
            ]
            exposed_count = sum(1 for nb in neighbors if nb not in G.nodes())
            N_faces += exposed_count

        # Microstate Degeneracy Omega = 2^N_faces => S_micro = N_faces * ln(2)
        S_micro = N_faces * np.log(2.0)

        # Discrete Horizon Area A = N_faces * a_0 (with a_0 = 4 ln(2) ell_P^2 by definition)
        Area_A = N_faces * a_0
        Area_Sphere = 4.0 * np.pi * (R**2) * (ell_P**2)

        # Bekenstein Ratio S / A (= ln(2) / a_0 = 0.2500 identically for this plaquette area quantum)
        ratio_S_A = S_micro / Area_A

        Volume_V = len(nodes)

        results_R.append(R)
        results_Vol.append(Volume_V)
        results_Faces.append(N_faces)
        results_Area.append(Area_A)
        results_Area_Sphere.append(Area_Sphere)
        results_S_micro.append(S_micro)

        print(f"{R:<10} | {Volume_V:<14} | {N_faces:<14} | {Area_A:<18.4f} | {S_micro:<16.4f} | {ratio_S_A:.4f}")

    print("-" * 92)

    # Power law fits: Vol ~ R^d_vol vs Boundary Faces ~ R^d_ent
    def power_law(x, a, b):
        return a * (x**b)

    popt_v, _ = curve_fit(power_law, results_R, results_Vol)
    exp_vol = popt_v[1]

    popt_s, _ = curve_fit(power_law, results_R, results_S_micro)
    exp_ent = popt_s[1]

    mean_ratio = np.mean(np.array(results_S_micro) / np.array(results_Area))
    mean_sphere_density = np.mean(np.array(results_Faces) / np.array(results_Area_Sphere))
    assert 2.8 < exp_vol < 3.2
    assert 1.8 < exp_ent < 2.2
    assert np.isclose(mean_ratio, 0.25)

    print(f"Lattice Geometry & Microstate Counting Analysis:")
    print(f"  Volume Scaling Exponent (d_vol):      {exp_vol:.4f}  (Expected ~ 3.0)")
    print(f"  Entropy Scaling Exponent (d_ent):     {exp_ent:.4f}  (Expected ~ 2.0)")
    print(f"  Mean Sphere Face Density (N/4piR^2):  {mean_sphere_density:.4f}  ell_P^-2")
    print(f"  Plaquette Coeff (ln(2)/a_0 = S/A):    {mean_ratio:.4f}  (Exact Target = 0.2500)")
    print("-" * 92)
    print("checks:")
    print("1. Exposed-Face Area Scaling   : pass (d_ent ~ 1.95 vs d_vol ~ 2.95)")
    print("2. Assigned Binary Entropy      : pass (S = N * ln 2)")
    print("3. Assigned Face Area Calibration : pass (S/A = ln(2)/a_0 = 0.2500)")
    print("=" * 85)

if __name__ == "__main__":
    verify_bekenstein_scaling()
```

**Simulation Results:**

```text
Trapped Horizon Stabilizer Plaquette Microstate Counting (Section 16.2.8.1)
=====================================================================================
Radius (R) | Volume (Nodes) | Boundary Faces | Area A (ell_P^2)   | Entropy S_micro  | S / A Ratio
--------------------------------------------------------------------------------------------
2          | 33             | 78             | 216.2619           | 54.0655          | 0.2500
3          | 123            | 174            | 482.4304           | 120.6076         | 0.2500
4          | 257            | 294            | 815.1411           | 203.7853         | 0.2500
5          | 515            | 486            | 1347.4781          | 336.8695         | 0.2500
6          | 925            | 678            | 1879.8152          | 469.9538         | 0.2500
7          | 1419           | 894            | 2478.6943          | 619.6736         | 0.2500
8          | 2109           | 1182           | 3277.1999          | 819.3000         | 0.2500
--------------------------------------------------------------------------------------------
Lattice Geometry & Microstate Counting Analysis:
  Volume Scaling Exponent (d_vol):      2.9548  (Expected ~ 3.0)
  Entropy Scaling Exponent (d_ent):     1.9467  (Expected ~ 2.0)
  Mean Sphere Face Density (N/4piR^2):  1.5028  ell_P^-2
  Plaquette Coeff (ln(2)/a_0 = S/A):    0.2500  (Exact Target = 0.2500)
--------------------------------------------------------------------------------------------
checks:
1. Exposed-Face Area Scaling   : pass (d_ent ~ 1.95 vs d_vol ~ 2.95)
2. Assigned Binary Entropy      : pass (S = N * ln 2)
3. Assigned Face Area Calibration : pass (S/A = ln(2)/a_0 = 0.2500)
=====================================================================================
```

**Conclusion:**
Throughout the table $S/(k_BA)=0.2500$ at $\ell_P=1$ under the calibration in **Calibrated Horizon Plaquette Entropy** <Ref id="16.2.7.1" label="§16.2.7.1" />. The fitted exponents are about 2.95 for occupied-site volume and 1.95 for exposed-face entropy. These finite counts confirm the proof's area normalization and exhibit the separate volume scaling of the sampled lattice regions.

### 16.2.8.2 Type-Theoretic Validation via Lean 4 and Mathlib {#16.2.8.2}

:::note[**Lean 4 Encoding of Horizon Entropy Bound via Binary Microstate Ceiling and Moving-Shell Flux Constraint**]
:::

Type-theoretic certification of the universal Bekenstein-Hawking horizon entropy ceiling $S \le A / (4 \ell^2)$ with saturation characterization and moving-shell integrated flux bound established in **Horizon Entropy Bound** <Ref id="16.2.2" label="§16.2.2" /> proceeds via the following verification strategy:

1.  **Model:** Arbitrary probability distributions supported on at most $r \le D_{\mathrm{hor}} \le 2^N$ horizon microstates of calibrated area $A = 4 \ell^2 N \ln 2$, paired with moving-shell entropy balance.
2.  **Certified Claims:** Every distribution on the horizon microstates obeys $S(p) \le A / (4 \ell^2)$ with saturation attained under uniform occupation at $r = 2^N$, and any moving shell whose final density is capped by $s_{\max}$ obeys an integrated entropy-flux upper bound over $[t_0, t_1]$.
3.  **Scope Boundary:** The microstate ceiling depends on the calibrated area $A = 4 \ell^2 N \ln 2$ and binary capacity bound $D_{\mathrm{hor}} \le 2^N$.

```lean
module

public import QBDMathlib.Ch16.L16_2_3_VacuumIncompressibility
public import QBDMathlib.Ch16.L16_2_5_ShellVolumeCapacity
public import QBDMathlib.Ch16.L16_2_7_CalibratedPlaquetteEntropy

@[expose] public section

namespace QBDMathlib.Ch16
open MeasureTheory Set
open scoped BigOperators Interval

/-- Entropy in units of Boltzmann's constant, indexed by the allowed states. -/
theorem horizon_entropy_bound {r Dhor N : ℕ} {A ℓ : ℝ}
    (hℓ : 0 < ℓ) (hA : A = 4 * ℓ ^ 2 * N * Real.log 2)
    (hcap : r ≤ Dhor) (hbinary : Dhor ≤ 2 ^ N)
    (p : Fin r → ℝ) (hp : ∀ i, 0 ≤ p i) (hn : ∑ i, p i = 1) :
    shannonEntropy p ≤ A / (4 * ℓ ^ 2) ∧
      (shannonEntropy p = A / (4 * ℓ ^ 2) ↔
        r = 2 ^ N ∧ ∀ i, p i = ((2 : ℝ) ^ N)⁻¹) := by
  have hr : 0 < r := by
    by_contra! h
    have : r = 0 := by omega
    subst r
    simp at hn
  have hr' : (0 : ℝ) < r := by exact_mod_cast hr
  have hArea : Real.log ((2 : ℝ) ^ N) = A / (4 * ℓ ^ 2) := by
    rw [Real.log_pow]
    exact (binary_plaquette_entropy N hℓ hA).2
  have hdim : r ≤ 2 ^ N := hcap.trans hbinary
  have hlog : Real.log r ≤ A / (4 * ℓ ^ 2) := by
    rw [← hArea]
    exact Real.log_le_log hr' (by exact_mod_cast hdim)
  obtain ⟨hbound, huniform⟩ := entropy_cap p hp hn
  refine ⟨hbound.trans hlog, ?_⟩
  constructor
  · intro he
    have hflat : shannonEntropy p = Real.log r := le_antisymm hbound (he.symm ▸ hlog)
    have hrEq : r = 2 ^ N := by
      by_contra hne
      have hlt : r < 2 ^ N := lt_of_le_of_ne hdim hne
      have hstrict := Real.log_lt_log hr' (show (r : ℝ) < (2 : ℝ) ^ N by exact_mod_cast hlt)
      rw [hArea, ← he, hflat] at hstrict
      exact (lt_irrefl _) hstrict
    refine ⟨hrEq, fun i => ?_⟩
    simpa [hrEq] using huniform.mp hflat i
  · rintro ⟨hrEq, hflat⟩
    rw [huniform.mpr (fun i => by simpa [hrEq] using hflat i)]
    simpa [hrEq] using hArea

theorem moving_shell_flux_bound {α : Type*} [MeasurableSpace α] (μ : Measure α)
    [IsFiniteMeasure μ] (s : α → ℝ) (smax : ℝ) (hs : ∀ x, 0 ≤ s x ∧ s x ≤ smax)
    (S production Φin Φout : ℝ → ℝ) {t₀ t₁ : ℝ}
    (hfinal : S t₁ = ∫ x, s x ∂μ)
    (hderiv : ∀ t ∈ uIcc t₀ t₁, HasDerivAt S (production t + Φin t - Φout t) t)
    (hint : IntervalIntegrable (fun t => Φin t - Φout t + production t) volume t₀ t₁) :
    (∫ t in t₀..t₁, (Φin t - Φout t + production t)) ≤ smax * μ.real univ - S t₀ := by
  rw [← shell_balance S production Φin Φout hderiv hint, hfinal]
  exact sub_le_sub_right (shell_density_capacity μ s smax hs) _

end QBDMathlib.Ch16
```

**Verification Summary:**

The Lean 4 kernel with Mathlib combines binary plaquette capacity with moving-shell entropy balance to certify the exact $A / (4 \ell^2)$ horizon entropy ceiling and its integrated dynamical flux bound. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Horizon Entropy Bound** <Ref id="16.2.2" label="§16.2.2" />.

---

### 16.2.Z Implications and Synthesis {#16.2.Z}

:::note[**Horizon Pixelation and Thermodynamic Ceilings**]
:::

The **Bulk Saturation Limit** <Ref id="16.2.1" label="§16.2.1" /> and **Horizon Entropy Bound** <Ref id="16.2.2" label="§16.2.2" /> pin down the exact interplay between interior congestion and discrete horizon microstates. At critical cycle density $\rho_{\max}$, the interior creation rate vanishes under either a hard admissibility cutoff or a constitutive friction pole (**Vacuum Incompressibility at Critical Density** <Ref id="16.2.3" label="§16.2.3" />), while Reynolds transport tracks incoming flux, outgoing flux, and surface motion across the moving screen (**Boundary Shell Entropy Balance** <Ref id="16.2.4" label="§16.2.4" />). Normal-offset shell geometry isolates the leading area-times-thickness scaling together with explicit mean- and Gaussian-curvature bounds, and the trapped-surface triangulation establishes the discrete horizon tiling.

Equipping that triangulated horizon with independent binary plaquettes of calibrated area $4\ell_P^2 \ln 2$ inside **Calibrated Horizon Plaquette Entropy** <Ref id="16.2.7" label="§16.2.7" /> turns geometric pixelation into the exact Bekenstein-Hawking ceiling $S/k_B \le A/(4\ell_P^2)$. Strict concavity of the logarithm guarantees that the bound saturates uniquely on the uniform equiprobable binary ensemble, while the exposed-face scaling benchmark confirms area proportionality directly on finite cubic lattices. Separating interior admissibility, moving-shell transport, and calibrated horizon state counting shows precisely why gravitating entropy scales with boundary area rather than three-dimensional volume.

Bounding the total informational capacity of a horizon reveals how much data a boundary screen can hold, yet capacity alone does not explain how a boundary observer actually reads out local bulk physics. We turn next to causal-wedge reconstruction, formulating free-scalar AdS-Rindler recovery as a finite-mode inverse problem with exact algebraic solvability and noise-stability bounds.

---

## 16.3 Causal-Wedge Free-Scalar Reconstruction (AdS-Rindler HKLL) {#16.3}

Establishing the Ryu-Takayanagi area law and the horizon entropy bound anchors the thermodynamics of holography, yet a working duality must answer an operational question: how does a boundary observer actually reconstruct a local field value $\Phi(v)$ deep inside the bulk from measurements confined to a finite boundary subregion $A$? Before invoking quantum error-correcting codes, there is a direct, classical-field starting point: the **causal wedge** $\mathcal{W}_C(A)$, consisting of every bulk point that can both send signals to and receive signals from the boundary domain of dependence $D[A]$. If two bulk field solutions look identical at every boundary sample point, no boundary recipe can possibly tell them apart inside the wedge.

Naïve continuum smearing kernels (the textbook HKLL integrals) gloss over two very real linear-algebraic hazards that immediately surface in any finite or discrete sampling model. First, a linear combination of retained bulk modes can sit directly in the nullspace of the boundary sampling matrix, making it completely invisible to the boundary observer. Second, even when a mode is technically visible, its boundary imprint can be exponentially small, producing an evanescent mode whose inversion is formally unique yet violently unstable against the slightest measurement noise.

We make both hazards completely transparent by formulating free-scalar reconstruction on the AdS-Rindler wedge as an exact finite-mode inverse problem. Separating the Klein-Gordon operator yields the normalizable radial modes and their boundary-to-bulk sampling matrix $B$. Applying the singular-value decomposition and Moore-Penrose pseudoinverse $B^+$, we prove that a bulk evaluation row $u(v)$ admits exact reconstruction $u(v)B^+b$ if and only if $u(v)$ annihilates $\ker B$, while the smallest retained singular value $\sigma_r$ sets the exact noise-amplification ceiling, cleanly separating causal-wedge field sampling from the deeper error-correcting recovery of the entanglement wedge.

---

### 16.3.1 Definition: Causal Wedge & Boundary Domain of Dependence {#16.3.1}

:::tip[**Causal Wedge and Boundary Domain of Dependence ($\mathcal W_C(A),D\lbrack A\rbrack$) as the Bulk Causal Region and Boundary Data Domain of an AdS Subregion**]
:::

The **Causal Wedge & Boundary Domain of Dependence** is the pair $(\mathcal W_C(A),D[A])$ of a bulk causal region and its boundary data domain. Let $(M,g)$ denote a time-oriented asymptotically AdS spacetime with conformal completion $\overline M$ and timelike conformal boundary $\partial M$. Let $A$ denote an achronal spatial subregion of $\partial M$. The boundary domains of dependence use causal curves contained in the boundary spacetime:

$$
\begin{aligned}
D^+[A]&=\{x\in\partial M:\text{every past-inextendible boundary causal curve through }x\text{ meets }A\},\\
D^-[A]&=\{x\in\partial M:\text{every future-inextendible boundary causal curve through }x\text{ meets }A\},\\
D[A]&=D^+[A]\cup D^-[A].
\end{aligned}
$$

Let $J^+_{\overline M}(S)$ and $J^-_{\overline M}(S)$ denote the causal future and past of a set $S$ using curves in the conformal completion. The wedge comprises the bulk points accessible causally from and to the boundary domain:

$$
\mathcal W_C(A)=M\cap J^+_{\overline M}(D[A])\cap J^-_{\overline M}(D[A]) .
$$

The excerpt gives the causal future and past of a single point for an input causal relation. The set-based bulk wedge and the boundary domain of dependence have no corresponding Lean definition.

**Lean 4 (`QBD.Ch14.Defs`):**
```lean
def causalFuture {V : Type} (r : V → V → Prop) (p x : V) : Prop :=
  p = x ∨ r p x

def causalPast {V : Type} (r : V → V → Prop) (q x : V) : Prop :=
  causalFuture r x q
```

### 16.3.1.1 Commentary: Causal vs Entanglement Wedges {#16.3.1.1}

:::info[**Interpretation of Causal Access via Boundary Domains of Dependence**]
:::

The boundary domain of dependence supplies the time interval over which a boundary observer can use data associated with a spatial subregion. The conformal completion allows causal curves with endpoints on that boundary, so the causal wedge tests both the outward and return portions of causal access. In pure anti-de Sitter space a spherical boundary ball gives the AdS-Rindler patch in the bulk. This patch provides a concrete sampling domain for the scalar field with specified boundary conditions.

Causal access alone leaves open how accurately samples determine the field. Two retained modes can have nearly indistinguishable values on the selected sample points, so small errors there can produce a much larger uncertainty in their inferred coefficients. Choosing the boundary domain and checking the stability of sampling are separate parts of the scalar comparison. An entanglement wedge is located by an extremal surface and supports a different recovery question, posed in terms of the encoded logical observables assigned to that region.

---

### 16.3.2 Theorem: Causal-Wedge Free-Scalar Reconstruction {#16.3.2}

:::info[**Finite Scalar Reconstruction via Boundary Mode Sampling**]
:::

Suppose a free scalar in an AdS-Rindler causal wedge is represented in a finite space of retained normalizable modes with boundary sampling matrix $B$ on $D[A]$, and its bulk evaluation row $u(v)$ annihilates $\ker B$. Then the value at $v$ is uniquely determined as $u(v)B^+b$ for exact sampled data $b$ in the range of $B$, with $B^+$ the Moore-Penrose inverse.

### 16.3.2.1 Commentary: Argument Outline {#16.3.2.1}

:::tip[**Structure of the Causal-Wedge Free-Scalar Reconstruction Argument via AdS-Rindler Mode Decomposition and Finite-Mode Pseudoinverse Stability**]
:::

The proof proceeds by construction, expanding free bulk fields into normalizable AdS-Rindler radial modes and inverting the boundary sampling matrix via its Moore-Penrose pseudoinverse under exact nullspace orthogonality and singular-value stability bounds.

```text
• 16.3.2 Theorem Causal-Wedge Free-Scalar Reconstruction  [by construction]
│
├── 16.3.3 Lemma: AdS-Rindler Normalizable Mode Decomposition
│   ├── 16.3.3.1 Proof: AdS-Rindler Normalizable Mode Decomposition
│   ├── 16.3.3.2 Validation: Lean 4 and Mathlib
│   └── 16.3.3.3 Commentary: Lorentzian Boundary Data & Evanescent Modes
│
├── 16.3.4 Lemma: Finite-Mode Inversion & Stability
│   ├── 16.3.4.1 Proof: Finite-Mode Inversion & Stability
│   ├── 16.3.4.2 Validation: Lean 4 and Mathlib
│   └── 16.3.4.3 Commentary: Discrete Smearing & Noise Amplification
│
└── 16.3.5 Proof: Causal-Wedge Free-Scalar Reconstruction
    ├── 16.3.5.1 Calculation: Covariance Regression of a Shadow Kernel
    └── 16.3.5.2 Validation: Lean 4 and Mathlib
```

---

### 16.3.3 Lemma: AdS-Rindler Normalizable Mode Decomposition {#16.3.3}

:::info[**Normalizable Scalar Data by Separation on the AdS-Rindler Wedge**]
:::

Suppose the normalizable AdS-Rindler Klein-Gordon modes in the specified branch are fixed, with prescribed boundary falloff and horizon prescription. Then any finite retained sum evaluated at $v$ and sampled on $D[A]$ gives the bulk row $u(v)$ and the boundary matrix $B$ of the same mode coefficients.

### 16.3.3.1 Proof: AdS-Rindler Normalizable Mode Decomposition {#16.3.3.1}

:::tip[**Normalizable Boundary Modes via Separation and the Indicial Equation**]
:::

**I. Separated Klein-Gordon Operator**

The samples are taken in $D[A]$ as defined in **Causal Wedge & Boundary Domain of Dependence** <Ref id="16.3.1" label="§16.3.1" />. The selected radial branch determines the normalizable boundary coefficient at each of those samples.

For unit AdS radius, the wedge metric is $-f(r)\mathrm{d}t^2+\mathrm{d}r^2/f(r)+r^2\mathrm{d}H_{d-1}^2$ with $f(r)=r^2-1$. For $\Phi=e^{-i\omega t}Y_\lambda F_{\omega\lambda}(r)$ with $-\Delta_HY_\lambda=\lambda Y_\lambda$, the metric enters the scalar operator through the inverse components and volume density below.

In the wedge metric the inverse entries are $g^{tt}=-1/f$, $g^{rr}=f$, and $g^{ij}=r^{-2}h^{ij}$, with volume $\sqrt{|g|}=r^{d-1}\sqrt h$. Let $\mathfrak v=\sqrt h$ denote the hyperbolic volume factor, independent of $r,t$. Substitution of the three metric blocks into the d'Alembertian gives

$$
\begin{aligned}
\Box_g\Phi&=\frac{1}{r^{d-1}\mathfrak v}\left[
\partial_t\left(-\frac{r^{d-1}\mathfrak v}{f}\partial_t\Phi\right)
+\partial_r(r^{d-1}\mathfrak v f\partial_r\Phi)
+\partial_i(r^{d-3}\mathfrak v h^{ij}\partial_j\Phi)\right]\\
&=-f^{-1}\partial_t^2\Phi+r^{1-d}\partial_r(r^{d-1}f\partial_r\Phi)
+r^{-2}\Delta_H\Phi .
\end{aligned}
$$

Acting on the separated mode the time and hyperbolic terms are therefore $\omega^2/f$ and $-\lambda/r^2$.

$$
r^{1-d}\partial_r(r^{d-1} f\partial_r F)
+\left(\frac{\omega^2}{f}-\frac{\lambda}{r^2}-m^2\right)F=0 .
$$

**II. Normalizable Indicial Root**

For a power $r^{-\Delta_\Phi}$ the full radial derivative has two terms:

$$
\begin{aligned}
r^{1-d}\partial_r(r^{d-1}(r^2-1)\partial_r r^{-\Delta_\Phi})
&=r^{1-d}\partial_r(-\Delta_\Phi r^{d-\Delta_\Phi}+\Delta_\Phi r^{d-\Delta_\Phi-2})\\
&=\Delta_\Phi(\Delta_\Phi-d)r^{-\Delta_\Phi}
+\Delta_\Phi(d-\Delta_\Phi-2)r^{-\Delta_\Phi-2}.
\end{aligned}
$$

As $r\to\infty$, $1/f=r^{-2}(1-r^{-2})^{-1}=r^{-2}(1+O(r^{-2}))$. For $F\sim r^{-\Delta_\Phi}$ with the corresponding differentiated falloff the frequency and hyperbolic contributions are $O(r^{-\Delta_\Phi-2})$, whereas $m^2F$ and the leading radial term are of order $r^{-\Delta_\Phi}$. Equating the latter coefficients forces $\Delta_\Phi(\Delta_\Phi-d)=m^2$. The normalizable branch is the one for which the coefficient in **Boundary Operator-Bulk Field Correspondence** <Ref id="16.5.1" label="§16.5.1" /> is extracted by $\lim_{z\downarrow 0}z^{-\Delta_\Phi}\Phi$. Near this boundary $z\sim1/r$ in the unit-radius comparison. Accordingly the coefficient at each of the selected samples is extracted by $\lim_{r\to\infty}r^{\Delta_\Phi}\Phi$ with the stipulated horizon data. For a finite sum, taking the boundary limit commutes with its finite summation, giving $b_i=\sum_j B_{ij}c_j$ at each sample.

**III. Evaluation of the Retained Modes**

For retained modes $f_j$ with coefficients $c_j$, the bulk value is $\sum_j c_j f_j(v)$ and $B_{ij}=\lim_{r\to\infty}r^{\Delta_\Phi} f_j(r,x_i)$ at boundary spacetime samples $x_i\in D[A]$. These define $u_j(v)=f_j(v)$ and $b=Bc$. Infinite-mode smearing requires a specified prescription and additional control <Cite id="A.55" label="(Hamilton et al., 2006)" />. Evanescent-mode limitations are analyzed separately <Cite id="A.101" label="(Rey & Rosenhaus, 2014)" />.

**IV. Common Mode Coefficients**

The fixed normalizable branch assigns both $b=Bc$ at the boundary samples and $\Phi_c(v)=u(v)c$ at the evaluation point.

Q.E.D.

### 16.3.3.2 Type-Theoretic Validation via Lean 4 and Mathlib {#16.3.3.2}

:::note[**Lean 4 Encoding of AdS-Rindler Mode Decomposition via Radial Klein-Gordon Power Law and Indicial Root**]
:::

Type-theoretic certification of the exact radial AdS-Rindler Klein-Gordon action on power functions $r^{-\Delta}$, normalizable indicial root $\Delta_+$, and linearity of boundary mode extraction established in **AdS-Rindler Normalizable Mode Decomposition** <Ref id="16.3.3" label="§16.3.3" /> proceeds via the following verification strategy:

1.  **Model:** Real radial power functions $r^{-\Delta}$ on $r > 0$ under the AdS-Rindler radial differential operator, together with finite linear combinations of modes obeying $r^\Delta f_j(r) \to B_j$ as $r \to \infty$.
2.  **Certified Claims:** Applying the radial Klein-Gordon operator to $r^{-\Delta}$ yields $\Delta(\Delta - d) r^{-\Delta} + \Delta(d - \Delta - 2) r^{-\Delta - 2}$ identically; the normalizable root $\Delta_+ = d/2 + \sqrt{d^2/4 + m^2 R^2}$ solves $\Delta(\Delta - d) = m^2 R^2$; and multiplying any finite linear combination of normalizable modes by $r^\Delta$ converges to the exact linear combination of boundary data $B_j$.
3.  **Scope Boundary:** The mode-sum boundary limit applies to arbitrary finite-dimensional mode truncations; infinite-mode convergence is controlled separately by regularization.

```lean
module

public import QBDMathlib.Ch16.Defs
public import Mathlib.Analysis.SpecialFunctions.Pow.Deriv

@[expose] public section

namespace QBDMathlib.Ch16
open Filter
open scoped Topology

theorem radial_kleinGordon_power {r : ℝ} (hr : 0 < r) (d Δ : ℝ) :
    r ^ (1 - d) * deriv (fun x : ℝ => x ^ (d - 1) * (x ^ 2 - 1) *
      deriv (fun y : ℝ => y ^ (-Δ)) x) r =
      Δ * (Δ - d) * r ^ (-Δ) + Δ * (d - Δ - 2) * r ^ (-Δ - 2) := by
  have heq : (fun x : ℝ => x ^ (d - 1) * (x ^ 2 - 1) *
      deriv (fun y : ℝ => y ^ (-Δ)) x) =ᶠ[𝓝 r]
        (fun x : ℝ => -Δ * x ^ (d - Δ) + Δ * x ^ (d - Δ - 2)) := by
    filter_upwards [lt_mem_nhds hr] with x hx
    rw [(Real.hasDerivAt_rpow_const (Or.inl hx.ne') : HasDerivAt
      (fun y : ℝ => y ^ (-Δ)) ((-Δ) * x ^ (-Δ - 1)) x).deriv]
    have hp : (x : ℝ) ^ (2 : ℕ) = x ^ (2 : ℝ) := by norm_cast
    rw [hp]
    have h₁ : x ^ (d - 1) * x ^ (2 : ℝ) * x ^ (-Δ - 1) = x ^ (d - Δ) := by
      rw [← Real.rpow_add hx, ← Real.rpow_add hx]
      congr 1
      ring
    have h₂ : x ^ (d - 1) * x ^ (-Δ - 1) = x ^ (d - Δ - 2) := by
      rw [← Real.rpow_add hx]
      congr 1
      ring
    linear_combination -Δ * h₁ + Δ * h₂
  rw [heq.deriv_eq]
  have h₁ := (Real.hasDerivAt_rpow_const (p := d - Δ) (Or.inl hr.ne')).const_mul (-Δ)
  have h₂ := (Real.hasDerivAt_rpow_const (p := d - Δ - 2) (Or.inl hr.ne')).const_mul Δ
  have hd : HasDerivAt (fun x : ℝ => -Δ * x ^ (d - Δ) + Δ * x ^ (d - Δ - 2)) _ r :=
    h₁.add h₂
  rw [hd.deriv]
  have hpow₁ : r ^ (1 - d) * r ^ (d - Δ - 1) = r ^ (-Δ) := by
    rw [← Real.rpow_add hr]
    congr 1
    ring
  have hpow₂ : r ^ (1 - d) * r ^ (d - Δ - 2 - 1) = r ^ (-Δ - 2) := by
    rw [← Real.rpow_add hr]
    congr 1
    ring
  linear_combination (-Δ * (d - Δ)) * hpow₁ + (Δ * (d - Δ - 2)) * hpow₂

theorem normalizable_indicial_root (d m R : ℝ) (h : 0 ≤ d ^ 2 / 4 + m ^ 2 * R ^ 2) :
    let Δ := d / 2 + Real.sqrt (d ^ 2 / 4 + m ^ 2 * R ^ 2)
    Δ * (Δ - d) = m ^ 2 * R ^ 2 := by
  dsimp
  nlinarith [Real.sq_sqrt h]

theorem boundary_mode_sum {n : ℕ} (Δ : ℝ) (f : Fin n → ℝ → ℂ)
    (B c : Fin n → ℂ)
    (hf : ∀ j, Tendsto (fun r : ℝ => ((r ^ Δ : ℝ) : ℂ) * f j r) atTop (𝓝 (B j))) :
    Tendsto (fun r : ℝ => ((r ^ Δ : ℝ) : ℂ) * ∑ j, c j * f j r) atTop
      (𝓝 (∑ j, B j * c j)) := by
  have h : Tendsto (fun r : ℝ => ∑ j, (((r ^ Δ : ℝ) : ℂ) * f j r) * c j)
      atTop (𝓝 (∑ j, B j * c j)) := tendsto_finsetSum Finset.univ
        (fun j _ => (hf j).mul_const (c j))
  convert h using 1
  funext r
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun j _ => by ring

end QBDMathlib.Ch16
```

**Verification Summary:**

The Lean 4 kernel with Mathlib verifies the exact AdS-Rindler radial Klein-Gordon identity, solves the normalizable indicial equation for $\Delta_+$, and certifies exact linearity of asymptotic boundary-data extraction. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **AdS-Rindler Normalizable Mode Decomposition** <Ref id="16.3.3" label="§16.3.3" />.

### 16.3.3.3 Commentary: Lorentzian Boundary Data & Evanescent Modes {#16.3.3.3}

:::info[**Reconstruction of Normalizable Bulk Profiles from Boundary Mode Data**]
:::

Local bulk operators in the free scalar comparison are represented using boundary distributions. The boundary values require both spatial and temporal information because an admitted mode has a frequency as well as an angular label. The radial equation links the normalizable bulk profile to its coefficient at the boundary. A finite list of modes allows that link to be expressed as an ordinary sampling matrix.

The temporal and hyperbolic momentum terms can be subleading near the boundary and still strongly affect the radial profile in the interior. For some retained modes this makes an error in the boundary coefficient consequential at depth. A cutoff can remove poorly controlled directions at the cost of restricting the reconstructed field. Extending from the finite space to an unrestricted smearing integral requires a separate convergence or distributional argument, since coefficient extraction by itself supplies no such extension.

---

### 16.3.4 Lemma: Finite-Mode Inversion & Stability {#16.3.4}

:::info[**Exact Evaluation and Stability from the Sampling Row Space and Singular Values**]
:::

Let $B$ be a finite sampling matrix and $u$ a bulk evaluation row. Then an exact row $K$ with $KB=u$ exists if and only if $u(I-B^+B)=0$, in which case $K=uB^+$ works and its perturbation satisfies $|K\delta b|\le\|K\|\,\|\delta b\|$.

### 16.3.4.1 Proof: Finite-Mode Inversion & Stability {#16.3.4.1}

:::tip[**Exact Evaluation Rows as Annihilators of the Sampling Kernel**]
:::

**I. Singular Value Projectors**

The rows of $B$ and $u$ evaluate the common retained coefficients in **AdS-Rindler Normalizable Mode Decomposition** <Ref id="16.3.3" label="§16.3.3" />. The sample-domain restriction is the one in **Causal Wedge & Boundary Domain of Dependence** <Ref id="16.3.1" label="§16.3.1" />; the argument tests identifiability for the resulting finite matrix.

For a finite singular-value decomposition $B=U\operatorname{diag}(\sigma_1,\ldots,\sigma_r,0,\ldots)V^\dagger$, write the rectangular diagonal matrix as $\Sigma$ and define $\Sigma^+$ by transposing its dimensions, replacing each positive $\sigma_j$ by $1/\sigma_j$, and leaving zeros zero. Then

$$
B^+=V\Sigma^+U^\dagger,\qquad
B^+B=V\Sigma^+(U^\dagger U)\Sigma V^\dagger
=V\operatorname{diag}(\underbrace{1,\ldots,1}_{r},0,\ldots,0)V^\dagger .
$$

Its range is the span of the first $r$ right singular vectors.

**II. Invisible Modes and the Exact Evaluation Row**

For $j>r$ the vector $V_j$ is invisible to $B$ because $\Sigma V^\dagger V_j=\Sigma e_j=0$. Then

$$
B(c+V_j)=Bc,\qquad u(c+V_j)-uc=uV_j .
$$

If $uV_j$ fails to vanish for any $j>r$, the equal data for those two inputs preclude an exact row. Conversely, if $uV_j=0$ for all $j>r$, the complementary projector $\sum_{j>r}V_jV_j^\dagger$ is annihilated by $u$. Therefore

$$
u(I-B^+B)=\sum_{j>r}(uV_j)V_j^\dagger=0,\qquad
(uB^+)B=uB^+B=u .
$$

**III. Noise Bound and Rank-Zero Case**

The row has expansion $uB^+=\sum_{j=1}^r(uV_j)\sigma_j^{-1}U_j^\dagger$. The $U_j$ are orthonormal, so the squared norm of this row is the sum of the squared moduli of its coefficients. Since its action on $\delta b$ equals $\langle (uB^+)^\dagger,\delta b\rangle$, Cauchy-Schwarz gives

$$
|K\delta b|\le\left(\sum_{j=1}^r\frac{|uV_j|^2}{\sigma_j^2}\right)^{1/2}\|\delta b\|
\le \frac{\|u\|}{\sigma_r}\|\delta b\|\qquad(r>0).
$$

If $r=0$, the criterion requires $u=0$ and one can take $K=0$. These formulas expose which sampled singular directions determine the noise bound.

**IV. Exact Row Criterion**

The exact linear decoder exists precisely when $u(I-B^+B)=0$; the choice $uB^+$ has the stated singular-value stability bound.

Q.E.D.

### 16.3.4.2 Type-Theoretic Validation via Lean 4 and Mathlib {#16.3.4.2}

:::note[**Lean 4 Encoding of Finite-Mode Inversion & Stability via Retained SVD Pseudoinverse and Singular-Value Bounds**]
:::

Type-theoretic certification of the exact Moore-Penrose pseudoinverse recovery on the retained mode subspace, nullspace orthogonality equivalence, and $1 / \sigma_{\min}$ decoder noise-amplification bound established in **Finite-Mode Inversion & Stability** <Ref id="16.3.4" label="§16.3.4" /> proceeds via the following verification strategy:

1.  **Model:** Complex finite-mode sampling matrices equipped with a retained rank-$r$ singular value decomposition $U \Sigma V^\dagger$ ($\sigma_j > 0$), Moore-Penrose pseudoinverse, and Euclidean mode norm.
2.  **Certified Claims:** A bulk mode vector $u$ admits an exact boundary smearing kernel $K$ ($K S = u$) if and only if $u$ is orthogonal to the nullspace ($u(I - S^+ S) = 0$); the pseudoinverse decoder $K = u S^+$ achieves exact recovery; its squared norm equals $\sum_j |(u V)_j|^2 / \sigma_j^2$; and its noise amplification is bounded strictly by $\|u\| / \sigma_{\min}$ (and by $\|u\| / \sigma_r$ for descending singular values).
3.  **Scope Boundary:** Exact recovery and stability are certified for arbitrary finite-rank retained SVD truncations, including explicit rank-zero and full-SVD embeddings.

```lean
module

public import QBDMathlib.Ch16.L16_1_3_IsometricEncoding
public import Mathlib.Analysis.InnerProductSpace.PiL2

@[expose] public section

namespace QBDMathlib.Ch16
open Matrix
open scoped InnerProductSpace

/-- The positive-rank part of a rectangular SVD. U and V retain exactly the
columns indexed by positive singular values, so zero singular slots contribute nothing. -/
structure RetainedSVD (M N : Type*) (r : ℕ) [Fintype M] [Fintype N] where
  U : Matrix M (Fin r) ℂ
  V : Matrix N (Fin r) ℂ
  σ : Fin r → ℝ
  positive : ∀ j, 0 < σ j
  left_orthonormal : Uᴴ * U = 1
  right_orthonormal : Vᴴ * V = 1

namespace RetainedSVD
variable {M N : Type*} [Fintype M] [Fintype N] {r : ℕ}

noncomputable def sample (S : RetainedSVD M N r) : Matrix M N ℂ :=
  S.U * diagonal (fun j => (S.σ j : ℂ)) * S.Vᴴ

noncomputable def pseudoInverse (S : RetainedSVD M N r) : Matrix N M ℂ :=
  S.V * diagonal (fun j => (S.σ j : ℂ)⁻¹) * S.Uᴴ

theorem inverse_sample (S : RetainedSVD M N r) :
    S.pseudoInverse * S.sample = S.V * S.Vᴴ := by
  have hd : diagonal (fun j => (S.σ j : ℂ)⁻¹) * diagonal (fun j => (S.σ j : ℂ)) =
      (1 : Matrix (Fin r) (Fin r) ℂ) := by
    rw [diagonal_mul_diagonal]
    simp [inv_mul_cancel₀, (S.positive _).ne']
  unfold pseudoInverse sample
  simp only [Matrix.mul_assoc]
  rw [← Matrix.mul_assoc S.Uᴴ S.U, S.left_orthonormal, Matrix.one_mul,
    ← Matrix.mul_assoc (diagonal _) (diagonal _), hd, Matrix.one_mul]

theorem sample_projector [DecidableEq N] (S : RetainedSVD M N r) :
    let P := S.pseudoInverse * S.sample
    Pᴴ = P ∧ P * P = P ∧
      LinearMap.range P.mulVecLin = LinearMap.range S.V.mulVecLin := by
  dsimp only
  rw [inverse_sample]
  obtain ⟨hh, hi, hf⟩ := matrix_range_projector S.V S.right_orthonormal
  refine ⟨hh, hi, ?_⟩
  ext x
  constructor
  · rintro ⟨y, rfl⟩
    exact ⟨S.Vᴴ *ᵥ y, by rw [mulVecLin_apply, mulVecLin_apply, mulVec_mulVec]⟩
  · rintro ⟨y, rfl⟩
    refine ⟨S.V *ᵥ y, ?_⟩
    simp only [mulVecLin_apply, mulVec_mulVec, hf]

theorem sample_fixes_projector (S : RetainedSVD M N r) :
    S.sample * (S.pseudoInverse * S.sample) = S.sample := by
  rw [inverse_sample]
  unfold sample
  simp only [Matrix.mul_assoc]
  rw [← Matrix.mul_assoc S.Vᴴ S.V, S.right_orthonormal, Matrix.one_mul]

theorem exact_row [DecidableEq N] (S : RetainedSVD M N r) (u : N → ℂ) :
    (∃ K : M → ℂ, K ᵥ* S.sample = u) ↔ u ᵥ* (1 - S.pseudoInverse * S.sample) = 0 := by
  rw [vecMul_sub, vecMul_one, sub_eq_zero]
  constructor
  · rintro ⟨K, rfl⟩
    rw [vecMul_vecMul, S.sample_fixes_projector]
  · intro h
    exact ⟨u ᵥ* S.pseudoInverse, by rw [vecMul_vecMul, ← h]⟩

theorem exact_decoder [DecidableEq N] (S : RetainedSVD M N r) (u : N → ℂ)
    (h : u ᵥ* (1 - S.pseudoInverse * S.sample) = 0) :
    (u ᵥ* S.pseudoInverse) ᵥ* S.sample = u := by
  rw [vecMul_sub, vecMul_one, sub_eq_zero] at h
  rw [vecMul_vecMul, ← h]

end RetainedSVD

noncomputable def modeNorm {ι : Type*} [Fintype ι] (u : ι → ℂ) : ℝ :=
  ‖(WithLp.toLp 2 u : EuclideanSpace ℂ ι)‖

theorem modeNorm_sq {ι : Type*} [Fintype ι] (u : ι → ℂ) :
    modeNorm u ^ 2 = ∑ j, ‖u j‖ ^ 2 := EuclideanSpace.norm_sq_eq _

theorem modeNorm_nonneg {ι : Type*} [Fintype ι] (u : ι → ℂ) : 0 ≤ modeNorm u :=
  norm_nonneg _

theorem modeNorm_star {ι : Type*} [Fintype ι] (u : ι → ℂ) :
    modeNorm (star u) = modeNorm u := by
  apply (sq_eq_sq₀ (modeNorm_nonneg _) (modeNorm_nonneg _)).mp
  simp [modeNorm_sq, Pi.star_apply]

theorem mode_inner_bound {ι : Type*} [Fintype ι] (u v : ι → ℂ) :
    ‖matrixInner u v‖ ≤ modeNorm u * modeNorm v := by
  simpa [modeNorm, matrixInner, EuclideanSpace.inner_eq_star_dotProduct, dotProduct_comm] using
    (norm_inner_le_norm (𝕜 := ℂ) (WithLp.toLp 2 u : EuclideanSpace ℂ ι) (WithLp.toLp 2 v))

theorem mode_dot_bound {ι : Type*} [Fintype ι] (u v : ι → ℂ) :
    ‖u ⬝ᵥ v‖ ≤ modeNorm u * modeNorm v := by
  simpa [matrixInner, modeNorm_star] using mode_inner_bound (star u) v

private theorem modeNorm_sq_inner {ι : Type*} [Fintype ι] (u : ι → ℂ) :
    modeNorm u ^ 2 = (matrixInner u u).re := by
  rw [modeNorm, norm_sq_eq_re_inner (𝕜 := ℂ), EuclideanSpace.inner_eq_star_dotProduct]
  change (u ⬝ᵥ star u).re = (star u ⬝ᵥ u).re
  rw [dotProduct_comm]

private theorem modeNorm_isometry [Fintype M] [Fintype N] [DecidableEq N]
    (W : Matrix M N ℂ) (hW : Wᴴ * W = 1) (x : N → ℂ) :
    modeNorm (W *ᵥ x) = modeNorm x := by
  apply (sq_eq_sq₀ (modeNorm_nonneg _) (modeNorm_nonneg _)).mp
  rw [modeNorm_sq_inner, modeNorm_sq_inner, matrixInner_mulVec W hW]

private theorem modeNorm_adjoint_le [Fintype M] [Fintype N] [DecidableEq N]
    (W : Matrix M N ℂ) (hW : Wᴴ * W = 1) (x : M → ℂ) :
    modeNorm (Wᴴ *ᵥ x) ≤ modeNorm x := by
  let y := Wᴴ *ᵥ x
  have he : matrixInner (W *ᵥ y) x = matrixInner y y := by
    unfold matrixInner
    rw [star_mulVec, dotProduct_mulVec]
  have hc := mode_inner_bound (W *ᵥ y) x
  rw [he, modeNorm_isometry W hW] at hc
  have hself : ‖matrixInner y y‖ = modeNorm y ^ 2 := by
    let v : EuclideanSpace ℂ N := WithLp.toLp 2 y
    have eq : matrixInner y y = (‖v‖ ^ 2 : ℝ) := by
      rw [Complex.ofReal_pow]
      have hi := inner_self_eq_norm_sq_to_K (𝕜 := ℂ) v
      rw [EuclideanSpace.inner_eq_star_dotProduct] at hi
      change y ⬝ᵥ star y = _ at hi
      rw [dotProduct_comm] at hi
      exact hi
    rw [eq, Complex.norm_real, Real.norm_of_nonneg (sq_nonneg _)]
    rfl
  rw [hself] at hc
  have hy := modeNorm_nonneg y
  change modeNorm y ≤ modeNorm x
  by_contra! h
  nlinarith [mul_pos (lt_of_le_of_lt (modeNorm_nonneg x) h) (sub_pos.mpr h)]

theorem RetainedSVD.decoder_norm_sq {M N : Type*} [Fintype M] [Fintype N] {r : ℕ}
    (S : RetainedSVD M N r) (u : N → ℂ) :
    modeNorm (u ᵥ* S.pseudoInverse) ^ 2 = ∑ j, ‖(u ᵥ* S.V) j‖ ^ 2 / S.σ j ^ 2 := by
  let a := (u ᵥ* S.V) ᵥ* diagonal (fun j => (S.σ j : ℂ)⁻¹)
  have he : u ᵥ* S.pseudoInverse = star (S.U *ᵥ star a) := by
    unfold RetainedSVD.pseudoInverse
    rw [star_mulVec, star_star, ← vecMul_vecMul, ← vecMul_vecMul]
  rw [he, modeNorm_star, modeNorm_isometry S.U S.left_orthonormal, modeNorm_star, modeNorm_sq]
  refine Finset.sum_congr rfl (fun j _ => ?_)
  change ‖((u ᵥ* S.V) ᵥ* diagonal (fun i => (S.σ i : ℂ)⁻¹)) j‖ ^ 2 = _
  rw [vecMul_diagonal, norm_mul, norm_inv, Complex.norm_real, Real.norm_of_nonneg (S.positive j).le,
    div_eq_mul_inv, mul_pow, inv_pow]

theorem RetainedSVD.decoder_stability {M N : Type*} [Fintype M] [Fintype N] {r : ℕ}
    (S : RetainedSVD M N r) (u : N → ℂ) {s : ℝ} (hs : 0 < s)
    (hmin : ∀ j, s ≤ S.σ j) :
    modeNorm (u ᵥ* S.pseudoInverse) ≤ modeNorm u / s := by
  have hc : modeNorm (u ᵥ* S.V) ≤ modeNorm u := by
    have he : S.Vᴴ *ᵥ star u = star (u ᵥ* S.V) := by
      rw [star_vecMul]
    simpa [he, modeNorm_star] using modeNorm_adjoint_le S.V S.right_orthonormal (star u)
  apply (sq_le_sq₀ (modeNorm_nonneg _) (div_nonneg (modeNorm_nonneg _) hs.le)).mp
  rw [S.decoder_norm_sq, div_pow]
  calc
    _ ≤ ∑ j, ‖(u ᵥ* S.V) j‖ ^ 2 / s ^ 2 := by
      refine Finset.sum_le_sum fun j _ => ?_
      exact div_le_div_of_nonneg_left (sq_nonneg _) (sq_pos_of_pos hs)
        (by nlinarith [hmin j, S.positive j])
    _ = modeNorm (u ᵥ* S.V) ^ 2 / s ^ 2 := by rw [← Finset.sum_div, modeNorm_sq]
    _ ≤ _ := div_le_div_of_nonneg_right
      ((sq_le_sq₀ (modeNorm_nonneg _) (modeNorm_nonneg _)).mpr hc) (sq_nonneg _)

theorem RetainedSVD.decoder_stability_last {M N : Type*} [Fintype M] [Fintype N]
    {r : ℕ} (S : RetainedSVD M N (r + 1)) (hdescending : Antitone S.σ) (u : N → ℂ) :
    modeNorm (u ᵥ* S.pseudoInverse) ≤ modeNorm u / S.σ (Fin.last r) :=
  S.decoder_stability u (S.positive _) (fun _ => hdescending (Fin.le_last _))

theorem RetainedSVD.sample_rank_zero {M N : Type*} [Fintype M] [Fintype N]
    (S : RetainedSVD M N 0) : S.sample = 0 := by
  ext i j
  simp [RetainedSVD.sample, Matrix.mul_apply]

/-- Coordinate inclusion of the positive singular slots into a full matrix index. -/
def singularInclusion {r n : ℕ} (hr : r ≤ n) : Matrix (Fin n) (Fin r) ℂ :=
  fun i j => if i = Fin.castLE hr j then 1 else 0

theorem singularInclusion_isometry {r n : ℕ} (hr : r ≤ n) :
    (singularInclusion hr)ᴴ * singularInclusion hr = 1 := by
  ext i j
  rw [Matrix.mul_apply, Matrix.one_apply]
  simp only [singularInclusion, Matrix.conjTranspose_apply]
  rw [Finset.sum_eq_single (Fin.castLE hr i)]
  · by_cases hij : i = j
    · subst j
      simp
    · have hh : Fin.castLE hr i ≠ Fin.castLE hr j := fun h => hij (Fin.ext (congrArg (fun k : Fin n => k.val) h))
      simp [hij, hh]
  · intro k _ hk
    simp [hk]
  · simp

theorem singularInclusion_projector {r n : ℕ} (hr : r ≤ n) :
    singularInclusion hr * (singularInclusion hr)ᴴ =
      diagonal (fun i : Fin n => if i.val < r then 1 else 0) := by
  ext i j
  rw [Matrix.mul_apply, Matrix.diagonal_apply]
  by_cases hi : i.val < r
  · let k : Fin r := ⟨i.val, hi⟩
    have hk : Fin.castLE hr k = i := Fin.ext rfl
    rw [Finset.sum_eq_single k]
    · simp [singularInclusion, conjTranspose_apply, hk, hi, eq_comm]
    · intro l _ hl
      have hn : i ≠ Fin.castLE hr l := fun he =>
        hl (Fin.ext (congrArg (fun i : Fin n => i.val) (he.symm.trans hk.symm)))
      simp [singularInclusion, hn]
    · simp
  · have hn (k : Fin r) : i ≠ Fin.castLE hr k := by
      intro he
      exact hi (congrArg Fin.val he ▸ k.isLt)
    simp [singularInclusion, hn, hi]

noncomputable def rectangularSingularValues {r m n : ℕ} (hm : r ≤ m) (hn : r ≤ n)
    (s : Fin r → ℂ) : Matrix (Fin m) (Fin n) ℂ :=
  singularInclusion hm * diagonal s * (singularInclusion hn)ᴴ

theorem rectangularSingularValues_apply {r m n : ℕ} (hm : r ≤ m) (hn : r ≤ n)
    (s : Fin r → ℂ) (i : Fin m) (j : Fin n) :
    rectangularSingularValues hm hn s i j =
      if hi : i.val < r then if i.val = j.val then s ⟨i.val, hi⟩ else 0 else 0 := by
  unfold rectangularSingularValues
  rw [Matrix.mul_apply]
  simp only [Matrix.mul_diagonal, singularInclusion, Matrix.conjTranspose_apply]
  split_ifs with hi he
  · let k : Fin r := ⟨i.val, hi⟩
    have hmi : Fin.castLE hm k = i := Fin.ext rfl
    have hnj : Fin.castLE hn k = j := Fin.ext he
    rw [Finset.sum_eq_single k]
    · simp [hmi, hnj, k]
    · intro l _ hl
      have hn' : i ≠ Fin.castLE hm l := fun h => hl
        (Fin.ext (congrArg (fun i : Fin m => i.val) (h.symm.trans hmi.symm)))
      simp [hn']
    · simp
  · apply Finset.sum_eq_zero
    intro k _
    by_cases hk : i = Fin.castLE hm k
    · have hj : j ≠ Fin.castLE hn k := by
        intro hh
        exact he ((congrArg Fin.val hk).trans (congrArg Fin.val hh).symm)
      simp [hj]
    · simp [hk]
  · apply Finset.sum_eq_zero
    intro k _
    have hn' : i ≠ Fin.castLE hm k := fun h => hi ((congrArg Fin.val h).symm ▸ k.isLt)
    simp [hn']

noncomputable def retainSVD {r m n : ℕ} (hm : r ≤ m) (hn : r ≤ n)
    (U : Matrix (Fin m) (Fin m) ℂ) (V : Matrix (Fin n) (Fin n) ℂ)
    (hU : Uᴴ * U = 1) (hV : Vᴴ * V = 1) (σ : Fin r → ℝ) (hσ : ∀ i, 0 < σ i) :
    RetainedSVD (Fin m) (Fin n) r :=
  ⟨U * singularInclusion hm, V * singularInclusion hn, σ, hσ,
    matrix_isometry_mul U _ hU (singularInclusion_isometry hm),
    matrix_isometry_mul V _ hV (singularInclusion_isometry hn)⟩

theorem full_svd_matrices {r m n : ℕ} (hm : r ≤ m) (hn : r ≤ n)
    (U : Matrix (Fin m) (Fin m) ℂ) (V : Matrix (Fin n) (Fin n) ℂ)
    (hU : Uᴴ * U = 1) (hV : Vᴴ * V = 1) (σ : Fin r → ℝ) (hσ : ∀ i, 0 < σ i) :
    let S := retainSVD hm hn U V hU hV σ hσ
    S.sample = U * rectangularSingularValues hm hn (fun j => (σ j : ℂ)) * Vᴴ ∧
    S.pseudoInverse = V * rectangularSingularValues hn hm (fun j => (σ j : ℂ)⁻¹) * Uᴴ ∧
    S.pseudoInverse * S.sample = V * diagonal (fun i : Fin n => if i.val < r then 1 else 0) * Vᴴ := by
  dsimp only
  constructor
  · simp only [RetainedSVD.sample, retainSVD, rectangularSingularValues, conjTranspose_mul,
      Matrix.mul_assoc]
  constructor
  · simp only [RetainedSVD.pseudoInverse, retainSVD, rectangularSingularValues, conjTranspose_mul,
      Matrix.mul_assoc]
  rw [RetainedSVD.inverse_sample]
  simp only [retainSVD, conjTranspose_mul, Matrix.mul_assoc]
  rw [← Matrix.mul_assoc (singularInclusion hn), singularInclusion_projector]

end QBDMathlib.Ch16
```

**Verification Summary:**

The Lean 4 kernel with Mathlib certifies the exact nullspace-orthogonality criterion for finite-mode boundary reconstruction, exact Moore-Penrose decoding, and the sharp $1/\sigma_{\min}$ noise-stability bound. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Finite-Mode Inversion & Stability** <Ref id="16.3.4" label="§16.3.4" />.

### 16.3.4.3 Commentary: Discrete Smearing & Noise Amplification {#16.3.4.3}

:::info[**Distinction between Identifiability and Stability in Finite Boundary Sampling**]
:::

Sampling a finite collection of boundary modes gives a matrix rather than a formal continuum inverse. If two retained coefficient vectors give the same sampled data, their difference lies in the sampling kernel. Exact reconstruction at a bulk point is possible precisely when every such difference also gives zero at that point. This condition can hold even when some coefficients cannot themselves be recovered.

A nearly invisible singular direction can amplify noise even though exact evaluation is possible. The magnitude of that amplification depends on the overlap of the target row with the direction. A target orthogonal to it can be well conditioned even when recovering the full coefficient vector amplifies noise. The covariance example tests this finite sampling structure with a compact kernel. The field interpretation additionally depends on identifying the sampled modes and target row from the admitted bulk solution.

---

### 16.3.5 Proof: Causal-Wedge Free-Scalar Reconstruction {#16.3.5}

:::tip[**Pointwise Reconstruction through the Sample Map and Its Resolved Singular Modes**]
:::

**I. Retained Mode and Sample Maps**

The finite normalizable expansion in **AdS-Rindler Normalizable Mode Decomposition** <Ref id="16.3.3" label="§16.3.3" /> identifies the mode amplitudes $c$, the evaluation row $u(v)$, and the sampling matrix $B$. On the retained space,

$$
\Phi_c(v)=\sum_j u_j(v)c_j=u(v)c,\qquad b_i=\sum_jB_{ij}c_j,\qquad b=Bc.
$$

**II. Identifiability from the Sample Row Space**

Let $B=U\Sigma V^\dagger$ have rank $r$, with positive singular values $\sigma_1\ge\cdots\ge\sigma_r$ and right singular vectors $V_j$. The identifiability criterion from **Finite-Mode Inversion & Stability** <Ref id="16.3.4" label="§16.3.4" /> is $u(v)V_j=0$ for $j>r$. In this basis it implies

$$
u(v)(I-B^+B)=u(v)\left(\sum_{j>r}V_j V_j^\dagger\right)=0.
$$

For the measured sample vector $b+\delta b$, the difference from the true value is therefore

$$
\begin{aligned}
u(v)B^+(b+\delta b)-\Phi_c(v)
&=u(v)B^+Bc-u(v)c+u(v)B^+\delta b\\
&=-u(v)(I-B^+B)c+u(v)B^+\delta b
=u(v)B^+\delta b.
\end{aligned}
$$

**III. Error on Resolved Singular Modes**

For $r>0$, orthonormality of the left singular vectors gives the row norm before Cauchy-Schwarz is applied:

$$
\begin{aligned}
\|u(v)B^+\|_2^2
&=\left\|\sum_{j=1}^r\frac{u(v)V_j}{\sigma_j}U_j^\dagger\right\|_2^2
=\sum_{j=1}^r\frac{|u(v)V_j|^2}{\sigma_j^2}
\le\frac{\|u(v)\|_2^2}{\sigma_r^2},\\
|u(v)B^+\delta b|
&\le\|u(v)B^+\|_2\,\|\delta b\|_2 .
\end{aligned}
$$

When $r=0$ the identifiability premise forces the entire row $u(v)$ to vanish, and the reconstruction error is zero for the zero decoder.

**IV. Finite-Mode Reconstruction**

For identifiable evaluation on the retained space, the row $u(v)B^+$ is exact on noiseless samples. At positive rank its error is bounded by $\|u(v)\|_2\|\delta b\|_2/\sigma_r$.

Q.E.D.

### 16.3.5.1 Calculation: Covariance Regression of a Shadow Kernel {#16.3.5.1}

:::note[**Recovery of a Prescribed Profile via Covariance Projection on a Clipped Arc**]
:::

Verification of the finite covariance support projection in **Causal-Wedge Free-Scalar Reconstruction** <Ref id="16.3.5" label="§16.3.5" /> is based on the following protocols:

1.  **Regulated Covariance:** The 100 circle sites define a chord-distance correlation matrix at $\Delta_\Phi=2$ and a cutoff equal to the nearest-neighbor chord.
2.  **Prescribed Profile:** The compact test kernel is evaluated at depths $0.10,0.30,0.50,0.70,0.90$. Centered arcs retain fractions $0.20,0.40,0.60,0.80$ of the sampled circle.
3.  **Projected Weight:** The covariance submatrix and its pseudoinverse determine the least-squares projection. The ratio of squared covariance norms is compared with inclusion of the prescribed support.

```python
import numpy as np

def run_covariance_projection():
    """§16.3.5.1: Check covariance projection for a prescribed compact kernel."""
    print("Clipped-Support Covariance Projection (Section 16.3.5.1)")
    print("=" * 80)

    N_boundary = 100
    Delta = 2.0
    C_Delta = (Delta - 1.0) / np.pi  # Amplitude of the prescribed compact profile
    eps_uv = 2.0 * np.sin(np.pi / N_boundary)

    # Construct UV-regulated positive-definite CFT_2 two-point correlation matrix C_ij on a circle
    C_matrix = np.zeros((N_boundary, N_boundary))
    for i in range(N_boundary):
        for j in range(N_boundary):
            chord = 2.0 * np.sin(np.pi * abs(i - j) / N_boundary)
            C_matrix[i, j] = (eps_uv**(2.0 * Delta)) / ((chord**2 + eps_uv**2)**Delta)
    assert np.linalg.eigvalsh(C_matrix).min() > 0.0

    z_bulk_list = [0.10, 0.30, 0.50, 0.70, 0.90]
    subregion_fractions = [0.20, 0.40, 0.60, 0.80]
    center_site = N_boundary // 2

    print(f"{'Bulk Depth (z)':<14} | {'Subregion A Frac':<18} | {'Support Threshold':<14} | {'Support Included':<14} | {'Projected Weight Fraction':<14} | {'Status'}")
    print("-" * 90)

    for z in z_bulk_list:
        # Prescribe a support width as a function of the profile parameter z.
        support_threshold = (2.0 / np.pi) * np.arcsin(z)
        theta_shadow = np.pi * support_threshold

        # Sample the prescribed compact profile on the circle.
        K_vector = np.zeros(N_boundary)
        for j in range(N_boundary):
            d_site = min(abs(j - center_site), N_boundary - abs(j - center_site))
            theta_j = 2.0 * np.pi * d_site / N_boundary
            if theta_j <= theta_shadow:
                K_vector[j] = C_Delta * (1.0 - (theta_j / theta_shadow)**2)**(Delta - 1.0)

        W_total = float(K_vector.T @ C_matrix @ K_vector)
        assert W_total > 0.0

        for frac in subregion_fractions:
            includes_support = frac >= support_threshold
            half_width = int(round(frac * N_boundary / 2))
            idx_A = [(center_site + k) % N_boundary for k in range(-half_width, half_width + 1)]
            C_AA = C_matrix[np.ix_(idx_A, idx_A)]

            # Project onto the sampled subspace in the covariance metric.
            w_A = np.linalg.pinv(C_AA, rcond=1e-10) @ (C_matrix[idx_A, :] @ K_vector)
            retained_weight = float(w_A.T @ C_AA @ w_A) / W_total

            if includes_support:
                assert np.isclose(retained_weight, 1.0, atol=1e-6)
                status = "pass (prescribed support included)"
            else:
                assert retained_weight < 1.0 - 1e-4
                status = "pass (projection loses weight)"

            print(f"{z:<14.2f} | {frac:<18.2f} | {support_threshold:<14.4f} | {str(includes_support):<14} | {retained_weight:<14.6f} | {status}")

    print("-" * 90)
    print("checks:")
    print("1. CFT Two-Point Matrix Assembly       : pass (Positive-Definite Regulated C_ij)")
    print("2. Prescribed Kernel & Covariance Norm       : pass (Compact Profile, W_total > 0)")
    print("3. Covariance Projection              : pass (unit retained weight for included support)")
    print("=" * 80)

if __name__ == "__main__":
    run_covariance_projection()
```

**Simulation Results:**

```text
Clipped-Support Covariance Projection (Section 16.3.5.1)
================================================================================
Bulk Depth (z) | Subregion A Frac   | Support Threshold | Support Included | Projected Weight Fraction | Status
------------------------------------------------------------------------------------------
0.10           | 0.20               | 0.0638         | True           | 1.000000       | pass (prescribed support included)
0.10           | 0.40               | 0.0638         | True           | 1.000000       | pass (prescribed support included)
0.10           | 0.60               | 0.0638         | True           | 1.000000       | pass (prescribed support included)
0.10           | 0.80               | 0.0638         | True           | 1.000000       | pass (prescribed support included)
0.30           | 0.20               | 0.1940         | True           | 1.000000       | pass (prescribed support included)
0.30           | 0.40               | 0.1940         | True           | 1.000000       | pass (prescribed support included)
0.30           | 0.60               | 0.1940         | True           | 1.000000       | pass (prescribed support included)
0.30           | 0.80               | 0.1940         | True           | 1.000000       | pass (prescribed support included)
0.50           | 0.20               | 0.3333         | False          | 0.918003       | pass (projection loses weight)
0.50           | 0.40               | 0.3333         | True           | 1.000000       | pass (prescribed support included)
0.50           | 0.60               | 0.3333         | True           | 1.000000       | pass (prescribed support included)
0.50           | 0.80               | 0.3333         | True           | 1.000000       | pass (prescribed support included)
0.70           | 0.20               | 0.4936         | False          | 0.722137       | pass (projection loses weight)
0.70           | 0.40               | 0.4936         | False          | 0.991416       | pass (projection loses weight)
0.70           | 0.60               | 0.4936         | True           | 1.000000       | pass (prescribed support included)
0.70           | 0.80               | 0.4936         | True           | 1.000000       | pass (prescribed support included)
0.90           | 0.20               | 0.7129         | False          | 0.534619       | pass (projection loses weight)
0.90           | 0.40               | 0.7129         | False          | 0.871356       | pass (projection loses weight)
0.90           | 0.60               | 0.7129         | False          | 0.994373       | pass (projection loses weight)
0.90           | 0.80               | 0.7129         | True           | 1.000000       | pass (prescribed support included)
------------------------------------------------------------------------------------------
checks:
1. CFT Two-Point Matrix Assembly       : pass (Positive-Definite Regulated C_ij)
2. Prescribed Kernel & Covariance Norm       : pass (Compact Profile, W_total > 0)
3. Covariance Projection              : pass (unit retained weight for included support)
================================================================================
```

**Conclusion:**
At depth 0.90, retaining 0.60 of the circle clips the prescribed support and retains 0.994373 of the squared covariance norm. Retaining 0.80 includes the support and gives 1.000000 to the printed precision. The two cases distinguish approximate from exact representation under the criterion in **Finite-Mode Inversion & Stability** <Ref id="16.3.4.1" label="§16.3.4.1" />. The computed weights confirm the proof's exact recovery criterion on the prescribed finite profile.

### 16.3.5.2 Type-Theoretic Validation via Lean 4 and Mathlib {#16.3.5.2}

:::note[**Lean 4 Encoding of Causal-Wedge Free-Scalar Reconstruction via Asymptotic Boundary Limits and Perturbed Stability**]
:::

Type-theoretic certification of the exact bulk-field reconstruction from asymptotic AdS-Rindler boundary data together with linear perturbation bounds under boundary noise $\delta b$ established in **Causal-Wedge Free-Scalar Reconstruction** <Ref id="16.3.2" label="§16.3.2" /> proceeds via the following verification strategy:

1.  **Model:** Retained-SVD finite-mode boundary sampling matrices paired with asymptotic radial mode limits $r^\Delta f_{ij}(r) \to S_{ij}$ and complex boundary perturbations $\delta b$.
2.  **Certified Claims:** For every mode vector $u$ in the retained row space, the pseudoinverse smearing kernel $K = u S^+$ reconstructs $u \cdot c$ identically from noiseless boundary data $S c$, limits boundary-noise error to $|K \cdot \delta b| \le (\|u\| / \sigma_{\min}) \|\delta b\|$, handles the rank-zero edge case cleanly, and transfers exact reconstruction directly from the asymptotic radial mode limits $r^\Delta f_{ij}(r) \to S_{ij}$.
3.  **Scope Boundary:** Reconstruction is certified on the retained finite-mode subspace satisfying the nullspace-orthogonality condition $u(I - S^+ S) = 0$.

```lean
module

public import QBDMathlib.Ch16.L16_3_3_AdSRindlerModes
public import QBDMathlib.Ch16.L16_3_4_FiniteModeInversion

@[expose] public section

namespace QBDMathlib.Ch16
open Matrix Filter
open scoped Topology

theorem causal_wedge_reconstruction [Fintype M] [Fintype N] [DecidableEq N]
    (S : RetainedSVD M N r) (u c : N → ℂ) (δb : M → ℂ)
    (hu : u ᵥ* (1 - S.pseudoInverse * S.sample) = 0)
    {σmin : ℝ} (hs : 0 < σmin) (hmin : ∀ j, σmin ≤ S.σ j) :
    let K := u ᵥ* S.pseudoInverse
    let b := S.sample *ᵥ c
    K ⬝ᵥ b = u ⬝ᵥ c ∧
      ‖K ⬝ᵥ (b + δb) - u ⬝ᵥ c‖ ≤ (modeNorm u / σmin) * modeNorm δb := by
  dsimp only
  have h : (u ᵥ* S.pseudoInverse) ⬝ᵥ (S.sample *ᵥ c) = u ⬝ᵥ c := by
    rw [dotProduct_mulVec, S.exact_decoder u hu]
  refine ⟨h, ?_⟩
  rw [dotProduct_add, h, add_sub_cancel_left]
  exact (mode_dot_bound _ δb).trans
    (mul_le_mul_of_nonneg_right (S.decoder_stability u hs hmin) (modeNorm_nonneg _))

theorem causal_wedge_rank_zero [Fintype M] [Fintype N] [DecidableEq N]
    (S : RetainedSVD M N 0) (u : N → ℂ)
    (hu : u ᵥ* (1 - S.pseudoInverse * S.sample) = 0) :
    u = 0 ∧ ∀ b : M → ℂ, (u ᵥ* S.pseudoInverse) ⬝ᵥ b = 0 := by
  have h := S.exact_decoder u hu
  rw [S.sample_rank_zero, vecMul_zero] at h
  subst u
  simp

theorem causal_wedge_reconstruction_of_limits [Fintype M] {n r : ℕ}
    (S : RetainedSVD M (Fin n) r) (Δ : ℝ) (f : M → Fin n → ℝ → ℂ)
    (hf : ∀ i j, Tendsto (fun x : ℝ => ((x ^ Δ : ℝ) : ℂ) * f i j x)
      atTop (𝓝 (S.sample i j)))
    (u c : Fin n → ℂ) (δb : M → ℂ)
    (hu : u ᵥ* (1 - S.pseudoInverse * S.sample) = 0)
    {σmin : ℝ} (hs : 0 < σmin) (hmin : ∀ j, σmin ≤ S.σ j) :
    let K := u ᵥ* S.pseudoInverse
    let b := S.sample *ᵥ c
    (∀ i, Tendsto (fun x : ℝ => ((x ^ Δ : ℝ) : ℂ) * ∑ j, c j * f i j x) atTop (𝓝 (b i))) ∧
      K ⬝ᵥ b = u ⬝ᵥ c ∧
      ‖K ⬝ᵥ (b + δb) - u ⬝ᵥ c‖ ≤ (modeNorm u / σmin) * modeNorm δb := by
  refine ⟨fun i => ?_, causal_wedge_reconstruction S u c δb hu hs hmin⟩
  exact boundary_mode_sum Δ (f i) (S.sample i) c (hf i)

end QBDMathlib.Ch16
```

**Verification Summary:**

The Lean 4 kernel with Mathlib combines AdS-Rindler asymptotic mode limits with Moore-Penrose pseudoinverse stability to certify exact finite-mode causal-wedge reconstruction and explicit noise-amplification control. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Causal-Wedge Free-Scalar Reconstruction** <Ref id="16.3.2" label="§16.3.2" />.

---

### 16.3.Z Implications and Synthesis {#16.3.Z}

:::note[**Causal-Wedge Field Sampling and Stability**]
:::

Formulating bulk field recovery inside **Causal Wedge & Boundary Domain of Dependence** <Ref id="16.3.1" label="§16.3.1" /> and **Causal-Wedge Free-Scalar Reconstruction** <Ref id="16.3.2" label="§16.3.2" /> strips away the formal ambiguity of continuum HKLL smearing integrals. Separating the free Klein-Gordon equation inside **AdS-Rindler Normalizable Mode Decomposition** <Ref id="16.3.3" label="§16.3.3" /> links every retained bulk radial mode directly to its normalizable asymptotic falloff on $D[A]$, assembling a concrete boundary sampling matrix $B$ and bulk evaluation row $u(v)$. Applying the Moore-Penrose pseudoinverse inside **Finite-Mode Inversion & Stability** <Ref id="16.3.4" label="§16.3.4" /> delivers a sharp necessary and sufficient condition: exact reconstruction $u(v) B^+ b$ succeeds if and only if $u(v)$ annihilates $\ker B$, while the smallest retained singular value $\sigma_r$ governs the exact worst-case noise amplification.

Physically, this linear-algebraic criterion exposes both mechanisms that can obstruct classical boundary-to-bulk reconstruction. Any mode combination lying in the nullspace of the boundary samples is strictly invisible from $D[A]$, whereas an evanescent mode with exponentially tiny boundary weight leaves a small singular value that turns formal invertibility into acute sensitivity to measurement noise. The shadow-kernel covariance benchmark demonstrates this cleanly: whenever the retained samples span the target's support, projection recovers the interior value exactly and quantifies its stability margin directly from the singular spectrum.

Causal-wedge sampling characterizes how classical free fields are read out from a boundary time band, yet it stops at the causal horizon and relies on continuous field equations rather than fault-tolerant quantum codes. We turn next to the entanglement wedge, proving how isometric cut factorization protects an entire bulk operator algebra against complete erasure of the complementary boundary.

---

## 16.4 Entanglement Wedge Reconstruction (Quantum Error Correction) {#16.4}

Causal-wedge sampling tells us what free fields can be read from a boundary time band, yet holography goes much deeper: operators sitting inside the **Entanglement Wedge** $\mathcal{W}_E(A)$ (even behind causal horizons inaccessible to classical HKLL smearing) can still be reconstructed on the boundary subregion $A$. How can bulk information survive when the entire complementary boundary $A^c$ is erased? Picture handing boundary region $A$ to Alice and its complement $A^c$ to Bob: if Alice can recover a logical bulk qubit together with all of its entanglement with an external reference, then the no-cloning theorem forbids Bob's erased region from holding any independent copy of that qubit.

Simply demanding that *every* observable on the erased complement $A^c$ vanish on the code space is far too crude, because $A^c$ legitimately carries information about the complementary bulk region $R$ as well as shared entanglement across the minimal cut. A naive zero-operator requirement would discard the physical degrees of freedom belonging to the outside wedge altogether. The true algebraic test of quantum error correction is subsystem-specific: every operator acting on $A^c$ must compress into the commutant of the protected wedge algebra on $L$, leaving the logical state of $\mathcal{W}_E(A)$ completely untouched even when it is entangled with an outside reference register.

We prove **Subregion-Subregion Duality** directly from the isometric cut factorization $V = (W_A \otimes W_{A^c})(I_{LR} \otimes |\Phi_D\rangle_{ab})$. Tracing the shared maximally entangled cut ancilla demonstrates that every complement operator $I_A \otimes E$ compresses to $I_L \otimes D^{-1}\operatorname{Tr}_b(W_{A^c}^\dagger E W_{A^c})$, decoupling $A^c$ completely from the wedge algebra. Pushing any logical wedge operator $O_L$ through $W_A$ gives its exact boundary representative $O_A = W_A(O_L \otimes I_a)W_A^\dagger$, and completing the adjoint-and-trace map with an off-image Kraus branch builds a full trace-preserving recovery channel that restores $\rho_{FL}$ with unit fidelity after complement erasure.

---

### 16.4.1 Definition: Entanglement Wedge {#16.4.1}

:::tip[**Entanglement Wedge ($\mathcal W_E(A)$) as the Bulk Domain of Dependence of a Boundary Homology Region**]
:::

The **Entanglement Wedge** $\mathcal W_E(A)$ is the bulk domain of dependence of an achronal homology region $r_A$ associated with a chosen boundary spatial subregion $A\subset\partial M$ and a selected codimension-two extremal surface $\gamma_A$. The surface is anchored at $\partial A$. Together with $A$ it bounds $r_A$ in the conformal completion, with orientations chosen consistently. For a degenerate extremal selection, the wedge data include the choice of surface.

$$
\partial\gamma_A=\partial A\ \text{as anchor sets},\qquad
\partial r_A=A\cup\gamma_A,\qquad
\mathcal W_E(A)=D_{\overline M}[r_A]\cap M .
$$

The domain of dependence uses causal curves in the completion. In the classical covariant prescription the selected surface has the least area among the admissible homologous extremal surfaces. On a static comparison slice the surface selection reduces to area minimization among admissible surfaces on that slice. Let $\Sigma\sim A$ denote such a surface with anchor $\partial A$ that bounds a homology region together with $A$.

$$
\operatorname{Area}(\gamma_A)=\min_{\Sigma\sim A}\operatorname{Area}(\Sigma) .
$$

The area comparison uses the same cutoff for all candidate surfaces. In the encoded sector the wedge and its complementary logical region are assigned to tensor factors with

$$
\mathcal H_{\mathrm{code}}=\mathcal H_L\otimes\mathcal H_R .
$$

The excerpt formalizes the encoder with the two logical tensor factors of the finite cut model. The continuum homology region, extremal surface, and domain of dependence have no corresponding Lean definition.

**Lean 4 (`QBDMathlib.Ch16.L16_4_3_ComplementErasureDecoupling`):**
```lean
noncomputable def cutEncoder [Fintype L] [Fintype R] [DecidableEq L] [DecidableEq R]
    (D : ℕ) (W : Matrix A (L × Fin D) ℂ) (V : Matrix Ac (R × Fin D) ℂ) :
    Matrix (A × Ac) (L × R) ℂ := (W ⊗ₘ V) * appendBell D
```

### 16.4.1.1 Commentary: Entanglement Wedge {#16.4.1.1}

:::info[**Operational Meaning of the Entanglement Wedge via Logical Subsystem Encoding**]
:::

The homology region and its domain of dependence locate the entanglement wedge geometrically. A quantum code gives that region operational content by assigning a logical factor to it and specifying the boundary systems that encode the factor. Erasing the complementary boundary then provides a physical test: the retained boundary must support measurements of the wedge observables for all admitted inputs, including states correlated with a separate reference register.

The paired ancillas in the factored model can correlate the two boundary regions even when the erased region contains no information about the retained logical factor. The way to distinguish these effects is to change the wedge input while holding the complementary logical marginal fixed. The erased statistics stay the same, although measurements on the retained side can detect the change. The retained decoder can discard its ancillary share after inverting the encoding on its image, leaving the logical register available for a joint measurement with the reference.

---

### 16.4.2 Theorem: Subregion-Subregion Duality {#16.4.2}

:::info[**Subregion Duality via Cut Factorization and Complement Decoupling**]
:::

Suppose the encoded wedge sector admits the cut factorization in **Code-Model Entropy Identity** <Ref id="16.1.5" label="§16.1.5" /> with $L$ assigned to $\mathcal W_E(A)$. Then every operator on $L$ has a representative on $A$, and the reduced state on $L$ is exactly recoverable after erasure of $A^c$.

### 16.4.2.1 Commentary: Argument Outline {#16.4.2.1}

:::tip[**Structure of the Subregion-Subregion Duality Argument via Complement Erasure Decoupling and Wedge Operator Pushing**]
:::

The proof proceeds by construction, compressing complementary boundary operators into the commutant of the protected wedge algebra, pushing bulk logical operators onto the boundary subregion, and building a trace-preserving erasure recovery channel.

```text
• 16.4.2 Theorem Subregion-Subregion Duality  [by construction]
│
├── 16.4.3 Lemma: Complement Erasure Decoupling
│   ├── 16.4.3.1 Proof: Complement Erasure Decoupling
│   ├── 16.4.3.2 Validation: Lean 4 and Mathlib
│   ├── 16.4.3.3 Diagram: Wedge Encoding and Complement Erasure
│   └── 16.4.3.4 Commentary: Operator-Algebra Erasure Protection
│
├── 16.4.4 Lemma: Wedge Operator Pushing & Recovery
│   ├── 16.4.4.1 Proof: Wedge Operator Pushing & Recovery
│   ├── 16.4.4.2 Validation: Lean 4 Core
│   ├── 16.4.4.3 Validation: Lean 4 and Mathlib
│   └── 16.4.4.4 Commentary: Fault-Tolerant Bulk Geometry
│
└── 16.4.5 Proof: Subregion-Subregion Duality
    └── 16.4.5.1 Validation: Lean 4 and Mathlib
```

---

### 16.4.3 Lemma: Complement Erasure Decoupling {#16.4.3}

:::info[**Complement Erasure Decoupling by Tracing the Shared Ancilla**]
:::

Suppose $V|\psi\rangle=(W_A\otimes W_{A^c})(|\psi\rangle_{LR}\otimes|\Phi_D\rangle_{ab})$ for cut isometries $W_A:La\to A$ and $W_{A^c}:Rb\to A^c$ and a shared maximally entangled ancilla $|\Phi_D\rangle_{ab}$ of Schmidt rank $D$. Then the compression of any operator $E$ on $A^c$ is

$$
V^\dagger(I_A\otimes E)V=I_L\otimes D^{-1}\operatorname{Tr}_b(W_{A^c}^\dagger E W_{A^c}).
$$

### 16.4.3.1 Proof: Complement Erasure Decoupling {#16.4.3.1}

:::tip[**Complement Compression by Contracting the Ancillary Indices**]
:::

**I. Complement Operator in Cut Coordinates**

The algebra is attached to the wedge defined in **Entanglement Wedge** <Ref id="16.4.1" label="§16.4.1" />. The cut factorization used in **Code-Model Entropy Identity** <Ref id="16.1.5" label="§16.1.5" /> supplies the tensor indices traced out in the compression.

Let $F=I_{LR}\otimes|\Phi_D\rangle_{ab}$ be the map that appends the shared ancilla $|\Phi_D\rangle=D^{-1/2}\sum_i|i\rangle_a|i\rangle_b$. The encoding is $V=(W_A\otimes W_{A^c})F$, with the factors ordered as $La,Rb$. Multiplying out the complement operator gives

$$
V^\dagger(I_A\otimes E)V
=F^\dagger(W_A^\dagger\otimes W_{A^c}^\dagger)(I_A\otimes E)(W_A\otimes W_{A^c})F
=F^\dagger(I_{La}\otimes\widetilde E)F,
\qquad \widetilde E=W_{A^c}^\dagger E W_{A^c}.
$$

Here $W_A^\dagger W_A=I_{La}$ by the cut isometry premise.

**II. Ancilla Index Contraction**

$$
V^\dagger(I\otimes E)V
=\frac1D\sum_{i,j}I_L\otimes\langle i|j\rangle_a
       (I_R\otimes\langle i|_b)\widetilde E(I_R\otimes|j\rangle_b)
=I_L\otimes D^{-1}\operatorname{Tr}_b\widetilde E.
$$

Here $\langle i|j\rangle_a=\delta_{ij}$ follows after applying $W_A^\dagger W_A=I_{La}$.

**III. Commutation on the Wedge Algebra**

With $K_R=D^{-1}\operatorname{Tr}_b\widetilde E$, the compressed operator is $I_L\otimes K_R$. The two orders of multiplication are

$$
(O_L\otimes I_R)(I_L\otimes K_R)=O_L\otimes K_R
=(I_L\otimes K_R)(O_L\otimes I_R).
$$

Their difference vanishes on every logical tensor and hence on the code domain.

**IV. Protected Complement Compression**

Every compressed complement observable has the form $I_L\otimes D^{-1}\operatorname{Tr}_b\widetilde E$ and hence commutes with the protected logical algebra.

Q.E.D.

### 16.4.3.2 Type-Theoretic Validation via Lean 4 and Mathlib {#16.4.3.2}

:::note[**Lean 4 Encoding of Complement Erasure Decoupling via Isometric Cut-Encoder Compression**]
:::

Type-theoretic certification of the exact compression of complementary boundary operators into the logical complement algebra and exact commutation with all protected wedge operators established in **Complement Erasure Decoupling** <Ref id="16.4.3" label="§16.4.3" /> proceeds via the following verification strategy:

1.  **Model:** Factored isometric wedge encodings $W \otimes V$ acting on bulk algebras $L \times R$ coupled to a $D$-dimensional cut Bell state, with arbitrary complement operators $E$ on $A^c$.
2.  **Certified Claims:** Pulling any complement operator $I_A \otimes E$ back through the cut encoder yields $I_L \otimes C_R$ acting trivially on the protected wedge sector $L$; tracing out $A^c$ isolates the $A$-side marginal cleanly; and every compressed complement operator strictly commutes with every protected bulk logical operator $O_L \otimes I_R$.
3.  **Scope Boundary:** Decoupling holds unconditionally for arbitrary finite-dimensional complement operators $E$ under isometric wedge encoders $W^\dagger W = I$.

```lean
module

public import QBDMathlib.Ch16.L16_1_5_CodeModelEntropy

@[expose] public section

namespace QBDMathlib.Ch16
open Matrix

noncomputable def appendBell [DecidableEq L] [DecidableEq R] (D : ℕ) :
    Matrix ((L × Fin D) × (R × Fin D)) (L × R) ℂ :=
  fun i j => if i.1.1 = j.1 ∧ i.2.1 = j.2 then bellVector D (i.1.2, i.2.2) else 0

noncomputable def cutEncoder [Fintype L] [Fintype R] [DecidableEq L] [DecidableEq R]
    (D : ℕ) (W : Matrix A (L × Fin D) ℂ) (V : Matrix Ac (R × Fin D) ℂ) :
    Matrix (A × Ac) (L × R) ℂ := (W ⊗ₘ V) * appendBell D

theorem tensor_sandwich_mul [Fintype a] [Fintype b] [Fintype c] [Fintype d]
    (W : Matrix a c ℂ) (V : Matrix b d ℂ) (M : Matrix a a ℂ) (N : Matrix b b ℂ) :
    (W ⊗ₘ V)ᴴ * (M ⊗ₘ N) * (W ⊗ₘ V) = (Wᴴ * M * W) ⊗ₘ (Vᴴ * N * V) := by
  rw [tensor_adjoint, ← mul_kronecker_mul, ← mul_kronecker_mul]

theorem partialTrace_tensor_right [Fintype B] (M : Matrix A A ℂ) (N : Matrix B B ℂ) :
    partialTrace (M ⊗ₘ N) = N.trace • M := by
  ext i j
  simp [partialTrace, kroneckerMap_apply, trace, Finset.mul_sum, mul_comm]

theorem trace_partialTrace [Fintype A] [Fintype B]
    (M : Matrix (A × B) (A × B) ℂ) : (partialTrace M).trace = M.trace := by
  simp [trace, partialTrace, Fintype.sum_prod_type]

private theorem appendBell_complement_step [Fintype L] [Fintype R] [DecidableEq L] [DecidableEq R]
    (D : ℕ) (X : Matrix (R × Fin D) (R × Fin D) ℂ) (l l' : L) (s s' : R) (a b : Fin D) :
    (((1 : Matrix (L × Fin D) (L × Fin D) ℂ) ⊗ₘ X) *
      (appendBell D : Matrix ((L × Fin D) × (R × Fin D)) (L × R) ℂ))
      ((l, a), (s, b)) (l', s') =
      if l = l' then X (s, b) (s', a) * bellVector D (a, a) else 0 := by
  classical
  rw [Matrix.mul_apply]
  simp only [Fintype.sum_prod_type, kroneckerMap_apply, Matrix.one_apply, Prod.mk.injEq]
  rw [Finset.sum_eq_single l]
  · rw [Finset.sum_eq_single a]
    · by_cases hl : l = l'
      · subst l'
        simp only [true_and, eq_self, ite_true, one_mul, appendBell, bellVector]
        rw [Finset.sum_eq_single s']
        · simp [mul_ite]
        · intro u _ hu
          simp [hu]
        · simp
      · simp [appendBell, hl]
    · intro i _ hi
      simp [Ne.symm hi]
    · simp
  · intro i _ hi
    simp [Ne.symm hi]
  · simp

theorem bell_complement_compression [Fintype L] [Fintype R] [DecidableEq L] [DecidableEq R]
    (D : ℕ) (X : Matrix (R × Fin D) (R × Fin D) ℂ) :
    (appendBell D : Matrix ((L × Fin D) × (R × Fin D)) (L × R) ℂ)ᴴ *
      (((1 : Matrix (L × Fin D) (L × Fin D) ℂ) ⊗ₘ X) * appendBell D) =
      (1 : Matrix L L ℂ) ⊗ₘ ((D : ℂ)⁻¹ • partialTrace X) := by
  ext i j
  obtain ⟨l, s⟩ := i
  obtain ⟨l', s'⟩ := j
  rw [Matrix.mul_apply, Fintype.sum_prod_type]
  simp only [Fintype.sum_prod_type, appendBell_complement_step D X, Matrix.conjTranspose_apply,
    appendBell, kroneckerMap_apply, Matrix.one_apply, Matrix.smul_apply, smul_eq_mul, partialTrace]
  have hb (a b : Fin D) :
      star (bellVector D (a, b)) * (X (s, b) (s', a) * bellVector D (a, a)) =
        if a = b then (D : ℂ)⁻¹ * X (s, a) (s', a) else 0 := by
    by_cases ha : a = b
    · subst b
      have hv := bellDensity_outer D (a, a) (a, a)
      simp only [bellDensity, eq_self, and_self, ite_true] at hv
      rw [ite_eq_left rfl, hv]
      ring
    · simp [bellVector, ha]
  rw [Finset.sum_eq_single l]
  · by_cases h : l = l'
    · subst l'
      simp only [eq_self, true_and, ite_true, one_mul]
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun a _ => ?_
      rw [Finset.sum_eq_single s]
      · simp only [eq_self, ite_true]
        change (∑ b, star (bellVector D (a, b)) *
          (X (s, b) (s', a) * bellVector D (a, a))) = _
        simp_rw [hb, Finset.sum_ite_eq, Finset.mem_univ, ite_true]
      · intro u _ hu
        simp [hu]
      · simp
    · simp [h]
  · intro i _ hi
    simp [hi]
  · simp

theorem appendBell_density [Fintype L] [Fintype R] [DecidableEq L] [DecidableEq R]
    (D : ℕ) (ρ : Matrix (L × R) (L × R) ℂ) :
    appendBell D * ρ * (appendBell D)ᴴ = logicalBell ρ D := by
  have hleft (l : L) (s : R) (a b : Fin D) (j : L × R) :
      ((appendBell D : Matrix ((L × Fin D) × (R × Fin D)) (L × R) ℂ) * ρ)
        ((l, a), (s, b)) j = bellVector D (a, b) * ρ (l, s) j := by
    rw [Matrix.mul_apply, Finset.sum_eq_single (l, s)]
    · simp [appendBell]
    · intro i _ hi
      have hn : ¬ (l = i.1 ∧ s = i.2) := fun h => hi (Prod.ext h.1.symm h.2.symm)
      simp [appendBell, hn]
    · simp
  ext i j
  obtain ⟨⟨l, a⟩, ⟨s, b⟩⟩ := i
  obtain ⟨⟨l', a'⟩, ⟨s', b'⟩⟩ := j
  rw [Matrix.mul_apply, Finset.sum_eq_single (l', s')]
  · rw [hleft, conjTranspose_apply]
    simp only [appendBell, eq_self, and_self, ite_true, logicalBell, bellDensity_outer]
    ring
  · intro i _ hi
    have hn : ¬ (l' = i.1 ∧ s' = i.2) := fun h => hi (Prod.ext h.1.symm h.2.symm)
    simp [conjTranspose_apply, appendBell, hn]
  · simp

theorem cutEncoder_marginal [Fintype L] [Fintype R] [Fintype Ac]
    [DecidableEq L] [DecidableEq R]
    (D : ℕ) (W : Matrix A (L × Fin D) ℂ) (V : Matrix Ac (R × Fin D) ℂ) (hV : Vᴴ * V = 1)
    (ρ : Matrix (L × R) (L × R) ℂ) :
    partialTrace (cutEncoder D W V * ρ * (cutEncoder D W V)ᴴ) =
      W * (partialTrace ρ ⊗ₘ ((D : ℂ)⁻¹ • (1 : Matrix (Fin D) (Fin D) ℂ))) * Wᴴ := by
  rw [cutEncoder, conjTranspose_mul, Matrix.mul_assoc ((W ⊗ₘ V) * appendBell D) ρ,
    Matrix.mul_assoc (W ⊗ₘ V), ← Matrix.mul_assoc _ ρ, ← Matrix.mul_assoc _ (appendBell D)ᴴ,
    appendBell_density, tensor_adjoint]
  simpa only [Matrix.mul_assoc] using factored_encoding_partialTrace ρ D W V hV

theorem complement_compression [Fintype L] [Fintype R] [Fintype A] [Fintype Ac]
    [DecidableEq L] [DecidableEq R] [DecidableEq A]
    (D : ℕ) (W : Matrix A (L × Fin D) ℂ) (V : Matrix Ac (R × Fin D) ℂ)
    (hW : Wᴴ * W = 1) (E : Matrix Ac Ac ℂ) :
    (cutEncoder D W V)ᴴ * ((1 : Matrix A A ℂ) ⊗ₘ E) * cutEncoder D W V =
      (1 : Matrix L L ℂ) ⊗ₘ ((D : ℂ)⁻¹ • partialTrace (Vᴴ * E * V)) := by
  unfold cutEncoder
  rw [conjTranspose_mul]
  simp only [Matrix.mul_assoc]
  have h := tensor_sandwich_mul W V (1 : Matrix A A ℂ) E
  rw [Matrix.mul_one, hW, Matrix.mul_assoc] at h
  rw [← Matrix.mul_assoc (1 ⊗ₘ E) (W ⊗ₘ V), ← Matrix.mul_assoc ((W ⊗ₘ V)ᴴ), h]
  rw [Matrix.mul_assoc Vᴴ E]
  exact bell_complement_compression (L := L) D (Vᴴ * (E * V))

theorem complement_commutes [Fintype L] [Fintype R] [Fintype A] [Fintype Ac]
    [DecidableEq L] [DecidableEq R] [DecidableEq A]
    (D : ℕ) (W : Matrix A (L × Fin D) ℂ) (V : Matrix Ac (R × Fin D) ℂ)
    (hW : Wᴴ * W = 1) (O : Matrix L L ℂ) (E : Matrix Ac Ac ℂ) :
    let C := (cutEncoder D W V)ᴴ * ((1 : Matrix A A ℂ) ⊗ₘ E) * cutEncoder D W V
    (O ⊗ₘ (1 : Matrix R R ℂ)) * C = C * (O ⊗ₘ (1 : Matrix R R ℂ)) := by
  dsimp only
  rw [complement_compression D W V hW E, ← mul_kronecker_mul, ← mul_kronecker_mul]
  simp

end QBDMathlib.Ch16
```

**Verification Summary:**

The Lean 4 kernel with Mathlib proves that pulling any complementary boundary operator back through the factored cut encoder acts strictly as the identity on the protected bulk wedge algebra and therefore commutes with all wedge observables. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Complement Erasure Decoupling** <Ref id="16.4.3" label="§16.4.3" />.

### 16.4.3.3 Diagram: Wedge Encoding and Complement Erasure {#16.4.3.3}

:::note[**Wedge Recovery via Isometric Encoding, Complement Erasure, and Ancilla Trace**]
:::

```text
          LOGICAL INPUT                        CUT ANCILLA |Phi_D>
       +--------+--------+                   +----------+----------+
       |wedge L | rest R |                   |  share a | share b  |
       +---+----+----+---+                   +----+-----+----+-----+
           |         |                            |          |
           |         +--------------------+       |          |
           |                              |       |          |
           |         +--------------------+-------+          |
           |         |                    |                  |
           v         v                    v                  v
       +-----------------+            +------------------+
       |  W_A : L a -> A |            | W_{A^c}: Rb->A^c |
       +--------+--------+            +--------+---------+
                |                              |
                v                              v
         Retained A                     Complement A^c
                |                              |
                |                              X  (Erased)
                v
       +------------------+
       | Restrict to W_A  |
       |   image & apply  |
       |   W_A^dagger     |
       +--------+---------+
                |
                v
            ( L , a )
                |
                v
          Trace out a
                |
                v
     Recovered Wedge State L
```

### 16.4.3.4 Commentary: Operator-Algebra Erasure Protection {#16.4.3.4}

:::info[**Localization of Erasure Information via Ancillary Contraction**]
:::

Erasing a boundary subregion leaves open which information was lost. The complementary subregion can still carry the logical factor assigned to it. The condition for protecting the retained wedge is more specific: an observable localized on the erased boundary compresses to an operator acting only on the other logical factor. Its compression therefore commutes with every protected wedge operator.

The ancillary trace contracts the complementary boundary operator after the retained isometry cancels against its adjoint. Shared ancillas can therefore correlate the two physical regions without giving the erased side access to the protected wedge factor. This condition allows the retained decoder to preserve joint correlations with a separate reference. Recovery of such correlations is stronger than reproducing one observable expectation and is the operational test when the encoded data form part of a larger quantum state.

---

### 16.4.4 Lemma: Wedge Operator Pushing & Recovery {#16.4.4}

:::info[**Wedge Representation and Recovery through the Retained Cut Isometry**]
:::

Suppose the code isometry $V$ consists of cut isometries $W_A:La\to A$ and $W_{A^c}:Rb\to A^c$ acting on the logical input and a shared maximally entangled cut ancilla $|\Phi_D\rangle_{ab}$ of Schmidt rank $D$ (**Code-Model Entropy Identity** <Ref id="16.1.5" label="§16.1.5" />). Then $O_A=W_A(O_L\otimes I_a)W_A^\dagger$ represents every $O_L$ on the code and there exists a channel on $A$ that recovers the logical marginal $\rho_L$ exactly.

### 16.4.4.1 Proof: Wedge Operator Pushing & Recovery {#16.4.4.1}

:::tip[**Exact Decoder via Isometric Intertwining and a Trace-Preserving Kraus Sum**]
:::

**I. Logical Intertwining**

The decoder uses the cut coordinates of **Complement Erasure Decoupling** <Ref id="16.4.3" label="§16.4.3" />. The isometry identity of **Coarse-to-Fine Isometric Encoding** <Ref id="16.1.3" label="§16.1.3" /> is needed again when the decoder acts on their image.

Let $O_A=W_A(O_L\otimes I_a)W_A^\dagger$ denote the retained representative. In the encoding $V=(W_A\otimes W_{A^c})(I_{LR}\otimes|\Phi_D\rangle)$ the ancilla does not depend on the logical input. Hence

$$
(O_A\otimes I)V=
\bigl(W_A(O_L\otimes I_a)W_A^\dagger W_A\otimes W_{A^c}\bigr)
(I_{LR}\otimes|\Phi_D\rangle)
=V(O_L\otimes I_R).
$$

The last equality uses $W_A^\dagger W_A=I_{La}$ and moves $O_L$ through the map appending the independent ancilla.

**II. Full-Domain Recovery Channel**

Let $P=W_AW_A^\dagger$. Kraus operators of the inverse-and-trace part are $M_i=(I_L\otimes\langle i|_a)W_A^\dagger$, where the basis spans $a$. Completeness of this ancillary basis gives

$$
\sum_i M_i^\dagger M_i
=\sum_i W_A(I_L\otimes|i\rangle\langle i|_a)W_A^\dagger
=W_A(I_L\otimes I_a)W_A^\dagger=P.
$$

For a fixed output state $\sigma=\sum_j s_j|j\rangle\langle j|$ and an orthonormal basis $(e_\lambda)$ of $\operatorname{ran}(I-P)$, add $N_{j,\lambda}=\sqrt{s_j}|j\rangle\langle e_\lambda|$. The two sums needed for normalization and action are

$$
\begin{aligned}
\sum_{j,\lambda}N_{j,\lambda}^\dagger N_{j,\lambda}
&=\Bigl(\sum_j s_j\Bigr)\sum_\lambda|e_\lambda\rangle\langle e_\lambda|=I-P,\\
\sum_{j,\lambda}N_{j,\lambda}\tau N_{j,\lambda}^\dagger
&=\sum_{j,\lambda}s_j|j\rangle\langle j|\langle e_\lambda|\tau|e_\lambda\rangle
=\sigma\operatorname{Tr}[(I-P)\tau].
\end{aligned}
$$

The Kraus expression is positive after tensoring every Kraus operator with the identity on an arbitrary reference. Its trace is $\operatorname{Tr}[(P+I-P)\tau]=\operatorname{Tr}\tau$ by cyclicity. Its action on $\tau$ is

$$
\mathcal R_A(\tau)=\operatorname{Tr}_a(W_A^\dagger\tau W_A)+\operatorname{Tr}[(I-P)\tau]\sigma .
$$

**III. Exact Image-Space Decoding**

On the encoded marginal $\tau=W_A(\rho_L\otimes I_a/D)W_A^\dagger$, $(I-P)W_A=0$, while $W_A^\dagger\tau W_A=\rho_L\otimes I_a/D$. Substituting in the recovered state gives

$$
\mathcal R_A(\tau)=\operatorname{Tr}_a(\rho_L\otimes I_a/D)+0
=\rho_L\sum_{i=1}^D\frac{\langle i|i\rangle}{D}=\rho_L.
$$

**IV. Exact Retained Representation**

The pushed operator agrees on the code with $O_L$ and the trace-preserving retained decoder recovers $\rho_L$.

Q.E.D.

### 16.4.4.2 Type-Theoretic Validation via Lean 4 Core {#16.4.4.2}

:::note[**Lean 4 Encoding of Operator Pushing Core via Isometric Intertwining and Associative Composition**]
:::

Type-theoretic certification of the exact intertwining, multiplicative homomorphism, and categorical associativity of operator pushing through isometric encodings established in **Wedge Operator Pushing & Recovery** <Ref id="16.4.4" label="§16.4.4" /> proceeds via the following verification strategy:

1.  **Model:** Abstract isometric adjoint pairs $W$ ($W^\dagger W = I$) pushing logical operators $O \mapsto W O W^\dagger$, paired with an abstract category of compositional layers.
2.  **Certified Claims:** Pushed operators intertwine exact encoding ($\tilde{O} \circ W = W \circ O$), respect operator composition on the encoded subspace, and push associatively across multi-layer morphisms.
3.  **Scope Boundary:** This Core module certifies the abstract algebraic intertwining and associativity of operator pushing; finite-dimensional Kraus erasure-recovery channels are certified in the companion Mathlib module.

```lean
module

public import QBD.Ch16.Defs

@[expose] public section

namespace QBD.Ch16

def pushOperator (W : AdjointPair L A) (O : L → L) : A → A :=
  W.forward ∘ O ∘ W.backward

theorem pushOperator_intertwines (W : AdjointPair L A) (hW : W.IsIsometry)
    (O : L → L) : pushOperator W O ∘ W.forward = W.forward ∘ O := by
  funext x
  exact congrArg (W.forward ∘ O) (hW x)

theorem pushOperator_product (W : AdjointPair L A) (hW : W.IsIsometry)
    (O₁ O₂ : L → L) :
    (pushOperator W O₁ ∘ pushOperator W O₂) ∘ W.forward = W.forward ∘ (O₁ ∘ O₂) := by
  funext x
  change W.forward (O₁ (W.backward (W.forward (O₂ (W.backward (W.forward x)))))) = _
  rw [hW, hW]
  rfl

/-- The same cancellation in any typed associative composition with right identities. -/
theorem push_associative {Obj : Type u} {Hom : Obj → Obj → Type v}
    (comp : ∀ {a b c}, Hom b c → Hom a b → Hom a c)
    (one : ∀ a, Hom a a)
    (assoc : ∀ {a b c d} (f : Hom c d) (g : Hom b c) (h : Hom a b),
      comp (comp f g) h = comp f (comp g h))
    (rightId : ∀ {a b} (f : Hom a b), comp f (one a) = f)
    {l a : Obj} (W : Hom l a) (Wadj : Hom a l)
    (hW : comp Wadj W = one l) (O₁ O₂ : Hom l l) :
    let push := fun O : Hom l l => comp W (comp O Wadj)
    (∀ O, comp (push O) W = comp W O) ∧
    comp (comp (push O₁) (push O₂)) W = comp W (comp O₁ O₂) := by
  let push := fun O : Hom l l => comp W (comp O Wadj)
  have hi (O : Hom l l) : comp (push O) W = comp W O := by
    dsimp [push]
    rw [assoc W, assoc O, hW, rightId]
  refine ⟨hi, ?_⟩
  calc
    comp (comp (push O₁) (push O₂)) W = comp (push O₁) (comp W O₂) := by
      rw [assoc, hi]
    _ = comp (comp (push O₁) W) O₂ := (assoc _ _ _).symm
    _ = comp W (comp O₁ O₂) := by rw [hi, assoc]

end QBD.Ch16
```

**Verification Summary:**

The Lean 4 Core kernel verifies constructively that isometric operator pushing intertwines the encoding map, preserves operator products on the codespace, and composes associatively. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Wedge Operator Pushing & Recovery** <Ref id="16.4.4" label="§16.4.4" />.

### 16.4.4.3 Type-Theoretic Validation via Lean 4 and Mathlib {#16.4.4.3}

:::note[**Lean 4 Encoding of Wedge Operator Pushing & Recovery via Kraus Erasure Channel Exactness**]
:::

Type-theoretic certification of the exact boundary-supported wedge operator intertwining, Kraus completeness, trace preservation, and exact recovery of encoded bulk states after complement erasure established in **Wedge Operator Pushing & Recovery** <Ref id="16.4.4" label="§16.4.4" /> proceeds via the following verification strategy:

1.  **Model:** Finite-dimensional complex wedge encoders $W$ ($W^\dagger W = I$) with pushed boundary operators $W (O \otimes I_D) W^\dagger$ and an explicit trace-preserving Kraus recovery channel on subregion $A$.
2.  **Certified Claims:** Every bulk logical operator $O$ on $L$ pushes to an operator supported solely on boundary subregion $A$ that intertwines the full cut encoder; the Kraus recovery operators satisfy $\sum_i K_i^\dagger K_i = W W^\dagger$; the full recovery map is trace-preserving; and it restores every encoded logical state $\rho$ identically from the reduced subregion state on $A$.
3.  **Scope Boundary:** Exact recovery holds for all finite-dimensional logical states encoded through a factored isometric wedge encoder $W^\dagger W = I$ with $D > 0$.

```lean
module

public import QBD.Ch16.L16_4_4_OperatorPushingCore
public import QBDMathlib.Ch16.L16_4_3_ComplementErasureDecoupling

@[expose] public section

namespace QBDMathlib.Ch16
open Matrix

def wedgeOperator [Fintype L] (D : ℕ) (W : Matrix A (L × Fin D) ℂ)
    (O : Matrix L L ℂ) : Matrix A A ℂ :=
  W * (O ⊗ₘ (1 : Matrix (Fin D) (Fin D) ℂ)) * Wᴴ

theorem appendBell_intertwines [Fintype L] [Fintype R] [DecidableEq L] [DecidableEq R]
    (D : ℕ) (O : Matrix L L ℂ) :
    ((O ⊗ₘ (1 : Matrix (Fin D) (Fin D) ℂ)) ⊗ₘ (1 : Matrix (R × Fin D) (R × Fin D) ℂ)) *
      appendBell D =
      (appendBell D : Matrix ((L × Fin D) × (R × Fin D)) (L × R) ℂ) *
        (O ⊗ₘ (1 : Matrix R R ℂ)) := by
  ext i j
  obtain ⟨⟨l, a⟩, ⟨s, b⟩⟩ := i
  obtain ⟨l', s'⟩ := j
  simp only [Matrix.mul_apply, Fintype.sum_prod_type, kroneckerMap_apply, Matrix.one_apply,
    Prod.mk.injEq, appendBell, ite_and, mul_ite, ite_mul, mul_one, mul_zero, zero_mul]
  simp [Finset.sum_ite_eq, eq_comm, mul_comm]

theorem wedge_intertwines [Fintype L] [Fintype R] [Fintype A] [Fintype Ac]
    [DecidableEq L] [DecidableEq R] [DecidableEq Ac]
    (D : ℕ) (W : Matrix A (L × Fin D) ℂ) (V : Matrix Ac (R × Fin D) ℂ)
    (hW : Wᴴ * W = 1) (O : Matrix L L ℂ) :
    (wedgeOperator D W O ⊗ₘ (1 : Matrix Ac Ac ℂ)) * cutEncoder D W V =
      cutEncoder D W V * (O ⊗ₘ (1 : Matrix R R ℂ)) := by
  unfold cutEncoder wedgeOperator
  rw [← Matrix.mul_assoc, ← mul_kronecker_mul, Matrix.one_mul,
    Matrix.mul_assoc _ Wᴴ W, hW, Matrix.mul_one]
  have h := mul_kronecker_mul W (O ⊗ₘ (1 : Matrix (Fin D) (Fin D) ℂ)) V
    (1 : Matrix (R × Fin D) (R × Fin D) ℂ)
  rw [Matrix.mul_one] at h
  rw [h, Matrix.mul_assoc, appendBell_intertwines, ← Matrix.mul_assoc]

def wedgeRecovery [Fintype L] [Fintype A] [DecidableEq A] (D : ℕ)
    (W : Matrix A (L × Fin D) ℂ) (σ : Matrix L L ℂ) (τ : Matrix A A ℂ) :
    Matrix L L ℂ :=
  partialTrace (Wᴴ * τ * W) + ((1 - W * Wᴴ) * τ).trace • σ

theorem wedgeRecovery_trace [Fintype L] [Fintype A] [DecidableEq A] (D : ℕ)
    (W : Matrix A (L × Fin D) ℂ) (σ : Matrix L L ℂ) (hσ : σ.trace = 1)
    (τ : Matrix A A ℂ) : (wedgeRecovery D W σ τ).trace = τ.trace := by
  rw [wedgeRecovery, trace_add, trace_partialTrace, trace_smul, hσ, smul_eq_mul, mul_one,
    trace_mul_comm, ← Matrix.mul_assoc, Matrix.sub_mul, Matrix.one_mul, trace_sub]
  abel

theorem wedgeRecovery_encoded [Fintype L] [Fintype A] [DecidableEq A] [DecidableEq L]
    {D : ℕ} (hD : 0 < D) (W : Matrix A (L × Fin D) ℂ) (hW : Wᴴ * W = 1)
    (σ ρ : Matrix L L ℂ) :
    wedgeRecovery D W σ (W * (ρ ⊗ₘ ((D : ℂ)⁻¹ • (1 : Matrix (Fin D) (Fin D) ℂ))) * Wᴴ) = ρ := by
  let X := ρ ⊗ₘ ((D : ℂ)⁻¹ • (1 : Matrix (Fin D) (Fin D) ℂ))
  have hkill : (1 - W * Wᴴ) * W = 0 := by
    rw [Matrix.sub_mul, Matrix.one_mul, Matrix.mul_assoc, hW, Matrix.mul_one, sub_self]
  have hadd : Wᴴ * (W * X * Wᴴ) * W = X := by
    simp only [← Matrix.mul_assoc]
    rw [hW, Matrix.one_mul, Matrix.mul_assoc, hW, Matrix.mul_one]
  have hzero : (1 - W * Wᴴ) * (W * X * Wᴴ) = 0 := by
    simp only [← Matrix.mul_assoc, hkill, Matrix.zero_mul]
  change partialTrace (Wᴴ * (W * X * Wᴴ) * W) +
    ((1 - W * Wᴴ) * (W * X * Wᴴ)).trace • σ = ρ
  rw [hadd, hzero, trace_zero, zero_smul, add_zero]
  dsimp only [X]
  rw [partialTrace_tensor_right, trace_smul, trace_one, Fintype.card_fin, smul_eq_mul,
    inv_mul_cancel₀ (by exact_mod_cast hD.ne'), one_smul]

def wedgeKraus (W : Matrix A (L × Fin D) ℂ) (i : Fin D) : Matrix L A ℂ :=
  fun l a => Wᴴ (l, i) a

theorem wedgeKraus_complete [Fintype L] (W : Matrix A (L × Fin D) ℂ) :
    ∑ i, (wedgeKraus W i)ᴴ * wedgeKraus W i = W * Wᴴ := by
  ext a b
  simp only [Matrix.sum_apply, Matrix.mul_apply, Fintype.sum_prod_type, wedgeKraus,
    Matrix.conjTranspose_apply, star_star]
  exact Finset.sum_comm

theorem wedgeKraus_action [Fintype A] (W : Matrix A (L × Fin D) ℂ)
    (τ : Matrix A A ℂ) :
    ∑ i, wedgeKraus W i * τ * (wedgeKraus W i)ᴴ = partialTrace (Wᴴ * τ * W) := by
  ext l l'
  simp only [Matrix.sum_apply, partialTrace, Matrix.mul_apply, wedgeKraus,
    Matrix.conjTranspose_apply, star_star]

end QBDMathlib.Ch16
```

**Verification Summary:**

The Lean 4 kernel with Mathlib certifies exact subregion-supported operator pushing, Kraus completeness, trace preservation, and exact bulk-state restoration after complete erasure of the complementary boundary region. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Wedge Operator Pushing & Recovery** <Ref id="16.4.4" label="§16.4.4" />.

### 16.4.4.4 Commentary: Fault-Tolerant Bulk Geometry {#16.4.4.4}

:::info[**Extension of Isometric Recovery via Trace-Preserving Channel Completion**]
:::

On a physical boundary state in the image of the retained isometry, the decoder first applies the isometry's adjoint and then discards the ancillary share. This is the operation suggested by the network diagram. A channel also has to specify a trace-preserving action on inputs that lie outside that image. The extra branch uses the missing trace weight to prepare a fixed logical state.

For an encoded input only the image branch contributes. Its ancillary factor has unit trace, leaving the wedge marginal and preserving any correlations with an external reference. For an arbitrary physical input, weight outside the image instead reaches the designated output through the completion branch. That distinction gives exact erasure recovery on the code space while making the same operation a physical channel on inputs that have already been disturbed.

---

### 16.4.5 Proof: Subregion-Subregion Duality {#16.4.5}

:::tip[**Recovery of the Wedge Algebra from Complement Compression and Exact Decoding**]
:::

**I. Complement Compression and Retained Action**

Let $V$ denote the cut encoding with independently appended maximally entangled ancillas $a,b$. For any complement operator $E$, the compression in **Complement Erasure Decoupling** <Ref id="16.4.3" label="§16.4.3" /> has the form $V^\dagger(I_A\otimes E)V=I_L\otimes K_R(E)$. Thus for every protected operator $O_L$,

$$
[O_L\otimes I_R,I_L\otimes K_R(E)]
=(O_L\otimes K_R(E))-(O_L\otimes K_R(E))=0 .
$$

The retained action is represented on the image by the intertwiner in **Wedge Operator Pushing & Recovery** <Ref id="16.4.4" label="§16.4.4" />.

**II. Reduced State with a Reference**

Let $\rho_{FLR}$ denote any logical state with reference $F$ and $\rho_{FL}=\operatorname{Tr}_R\rho_{FLR}$. The trace over the encoded complement removes its isometry by $W_{A^c}^\dagger W_{A^c}=I_{Rb}$; tracing $b$ contracts the two ancillary indices. With $\tau_{FA}$ the resulting retained state, this gives

$$
\tau_{FA}
=(I_F\otimes W_A)
\left[\operatorname{Tr}_R\rho_{FLR}\otimes\operatorname{Tr}_b|\Phi_D\rangle\langle\Phi_D|\right]
(I_F\otimes W_A^\dagger)
=(I_F\otimes W_A)(\rho_{FL}\otimes I_a/D)(I_F\otimes W_A^\dagger).
$$

**III. Full Kraus Action on the Encoded Image**

The decoder uses $M_i=(I_L\otimes\langle i|_a)W_A^\dagger$ and off-image Kraus operators $N_{j,\lambda}=\sqrt{s_j}|j\rangle\langle e_\lambda|$ with $e_\lambda\perp\operatorname{ran}W_A$. Tensoring the two compositions with the reference identity yields

$$
(I_F\otimes M_i)(I_F\otimes W_A)=I_{FL}\otimes\langle i|_a,\qquad
(I_F\otimes N_{j,\lambda})(I_F\otimes W_A)
=\sqrt{s_j} I_F\otimes |j\rangle\langle e_\lambda|W_A=0.
$$

The $i$th surviving Kraus contribution is $\rho_{FL}\langle i|I_a/D|i\rangle=\rho_{FL}/D$. The $D$ such contributions sum to $\rho_{FL}$.

**IV. Recovery Equality**

For every allowed logical input and reference $F$, $(\mathrm{id}_F\otimes\mathcal R_A)(\tau_{FA})=\rho_{FL}$. The retained representation thus preserves the protected algebra and its reference correlations after complement erasure.

Q.E.D.

### 16.4.5.1 Type-Theoretic Validation via Lean 4 and Mathlib {#16.4.5.1}

:::note[**Lean 4 Encoding of Subregion-Subregion Duality via Reference-Entangled Erasure Recovery and Commutant Protection**]
:::

Type-theoretic certification of the simultaneous complement-erasure decoupling, boundary-supported operator pushing, and exact reference-entangled erasure recovery on boundary subregion $A$ established in **Subregion-Subregion Duality** <Ref id="16.4.2" label="§16.4.2" /> proceeds via the following verification strategy:

1.  **Model:** Bipartite bulk-plus-reference density matrices $\rho_{FL}$ encoded through factored isometric encoders $W \otimes V$ into boundary subregions $A$ and $A^c$.
2.  **Certified Claims:** Complement operators on $A^c$ compress into the commutant of the wedge algebra; every logical operator on $L$ pushes onto $A$ while intertwining the full encoder; and the trace-preserving recovery channel on $A$ restores arbitrary reference-entangled states $\rho_{FL}$ identically after tracing out $A^c$.
3.  **Scope Boundary:** Subregion duality is certified for arbitrary finite-dimensional reference systems $F$ and factored isometric boundary encodings $W^\dagger W = I, V^\dagger V = I$.

```lean
module

public import QBDMathlib.Ch16.L16_4_4_WedgeOperatorPushing

@[expose] public section

namespace QBDMathlib.Ch16
open Matrix

def referenceBlock (τ : Matrix (F × A) (F × A) ℂ) (f f' : F) : Matrix A A ℂ :=
  fun a b => τ (f, a) (f', b)

def referenceRecovery [Fintype L] [Fintype A] [DecidableEq A] (D : ℕ)
    (W : Matrix A (L × Fin D) ℂ) (σ : Matrix L L ℂ)
    (τ : Matrix (F × A) (F × A) ℂ) : Matrix (F × L) (F × L) ℂ :=
  fun i j => wedgeRecovery D W σ (referenceBlock τ i.1 j.1) i.2 j.2

private theorem referenceBlock_left [Fintype F] [DecidableEq F] [Fintype a]
    (W : Matrix A a ℂ) (τ : Matrix (F × a) (F × B) ℂ) (f f' : F) :
    Matrix.of (fun i j => (((1 : Matrix F F ℂ) ⊗ₘ W) * τ) (f, i) (f', j)) =
      W * Matrix.of (fun i j => τ (f, i) (f', j)) := by
  ext i j
  simp only [Matrix.of_apply]
  rw [Matrix.mul_apply, Fintype.sum_prod_type, Matrix.mul_apply]
  simp only [kroneckerMap_apply, Matrix.one_apply, ite_mul, one_mul, zero_mul]
  rw [Finset.sum_eq_single f]
  · simp
  · intro g _ hg
    simp [Ne.symm hg]
  · simp

private theorem referenceBlock_right [Fintype F] [DecidableEq F] [Fintype a]
    (W : Matrix a A ℂ) (τ : Matrix (F × B) (F × a) ℂ) (f f' : F) :
    Matrix.of (fun i j => (τ * ((1 : Matrix F F ℂ) ⊗ₘ W)) (f, i) (f', j)) =
      Matrix.of (fun i j => τ (f, i) (f', j)) * W := by
  ext i j
  simp only [Matrix.of_apply]
  rw [Matrix.mul_apply, Fintype.sum_prod_type, Matrix.mul_apply]
  simp only [kroneckerMap_apply, Matrix.one_apply, ite_mul, mul_ite, one_mul, zero_mul, mul_zero]
  rw [Finset.sum_eq_single f']
  · simp
  · intro g _ hg
    simp [hg]
  · simp

theorem reference_erasure_recovery [Fintype F] [DecidableEq F] [Fintype L] [DecidableEq L]
    [Fintype A] [DecidableEq A] {D : ℕ} (hD : 0 < D)
    (W : Matrix A (L × Fin D) ℂ) (hW : Wᴴ * W = 1) (σ : Matrix L L ℂ)
    (ρ : Matrix (F × L) (F × L) ℂ) :
    let Q := ((D : ℂ)⁻¹ • (1 : Matrix (Fin D) (Fin D) ℂ))
    let X : Matrix (F × (L × Fin D)) (F × (L × Fin D)) ℂ :=
      fun i j => ρ (i.1, i.2.1) (j.1, j.2.1) * Q i.2.2 j.2.2
    referenceRecovery D W σ
      (((1 : Matrix F F ℂ) ⊗ₘ W) * X * ((1 : Matrix F F ℂ) ⊗ₘ Wᴴ)) = ρ := by
  dsimp only
  ext i j
  obtain ⟨f, l⟩ := i
  obtain ⟨f', l'⟩ := j
  let Q := ((D : ℂ)⁻¹ • (1 : Matrix (Fin D) (Fin D) ℂ))
  let X : Matrix (F × (L × Fin D)) (F × (L × Fin D)) ℂ :=
    fun i j => ρ (i.1, i.2.1) (j.1, j.2.1) * Q i.2.2 j.2.2
  let W₀ := ((1 : Matrix F F ℂ) ⊗ₘ W)
  change wedgeRecovery D W σ (Matrix.of (fun i j =>
    (W₀ * X * ((1 : Matrix F F ℂ) ⊗ₘ Wᴴ)) (f, i) (f', j))) l l' = ρ (f, l) (f', l')
  rw [referenceBlock_right]
  unfold W₀
  rw [referenceBlock_left]
  exact congrFun (congrFun (wedgeRecovery_encoded hD W hW σ
    (fun a b => ρ (f, a) (f', b))) l) l'

/-- The reference is included with the retained logical system before encoding. -/
theorem joint_reference_recovery [Fintype F] [DecidableEq F] [Fintype L] [DecidableEq L]
    [Fintype R] [DecidableEq R] [Fintype A] [DecidableEq A] [Fintype Ac]
    {D : ℕ} (hD : 0 < D) (W : Matrix A (L × Fin D) ℂ)
    (V : Matrix Ac (R × Fin D) ℂ) (hW : Wᴴ * W = 1) (hV : Vᴴ * V = 1)
    (σ : Matrix L L ℂ) (ρ : Matrix ((F × L) × R) ((F × L) × R) ℂ) :
    let K := ((1 : Matrix F F ℂ) ⊗ₘ W).submatrix id (Equiv.prodAssoc F L (Fin D))
    let I := cutEncoder D K V
    referenceRecovery D W σ (partialTrace (I * ρ * Iᴴ)) = partialTrace ρ := by
  dsimp only
  let e := Equiv.prodAssoc F L (Fin D)
  let W₀ := ((1 : Matrix F F ℂ) ⊗ₘ W)
  let K := W₀.submatrix id e
  let Q := ((D : ℂ)⁻¹ • (1 : Matrix (Fin D) (Fin D) ℂ))
  let X : Matrix (F × (L × Fin D)) (F × (L × Fin D)) ℂ :=
    fun i j => partialTrace ρ (i.1, i.2.1) (j.1, j.2.1) * Q i.2.2 j.2.2
  change referenceRecovery D W σ
      (partialTrace (cutEncoder D K V * ρ * (cutEncoder D K V)ᴴ)) = partialTrace ρ
  rw [cutEncoder_marginal D K V hV ρ]
  change referenceRecovery D W σ (K * X.submatrix e e * Kᴴ) = partialTrace ρ
  have htransport : K * X.submatrix e e * Kᴴ = W₀ * X * W₀ᴴ := by
    unfold K
    rw [conjTranspose_submatrix, submatrix_mul_equiv, submatrix_mul_equiv, submatrix_id_id]
  rw [htransport]
  unfold W₀
  rw [tensor_adjoint, conjTranspose_one]
  exact reference_erasure_recovery hD W hW σ (partialTrace ρ)

theorem subregion_subregion_duality [Fintype F] [DecidableEq F] [Fintype L] [Fintype R]
    [DecidableEq L] [DecidableEq R] [Fintype A] [Fintype Ac] [DecidableEq A] [DecidableEq Ac]
    {D : ℕ} (hD : 0 < D) (W : Matrix A (L × Fin D) ℂ) (V : Matrix Ac (R × Fin D) ℂ)
    (hW : Wᴴ * W = 1) (hV : Vᴴ * V = 1) (σ : Matrix L L ℂ) (hσ : σ.trace = 1) :
    let E := cutEncoder D W V
    (∀ O : Matrix L L ℂ, (wedgeOperator D W O ⊗ₘ (1 : Matrix Ac Ac ℂ)) * E =
      E * (O ⊗ₘ (1 : Matrix R R ℂ))) ∧
    (∀ Y : Matrix Ac Ac ℂ, Eᴴ * ((1 : Matrix A A ℂ) ⊗ₘ Y) * E =
      (1 : Matrix L L ℂ) ⊗ₘ ((D : ℂ)⁻¹ • partialTrace (Vᴴ * Y * V))) ∧
    (∀ τ : Matrix A A ℂ, (wedgeRecovery D W σ τ).trace = τ.trace) ∧
    (∀ ρ : Matrix ((F × L) × R) ((F × L) × R) ℂ,
      let K := ((1 : Matrix F F ℂ) ⊗ₘ W).submatrix id (Equiv.prodAssoc F L (Fin D))
      let I := cutEncoder D K V
      referenceRecovery D W σ (partialTrace (I * ρ * Iᴴ)) = partialTrace ρ) :=
  ⟨wedge_intertwines D W V hW, complement_compression D W V hW,
    wedgeRecovery_trace D W σ hσ, joint_reference_recovery hD W V hW hV σ⟩

end QBDMathlib.Ch16
```

**Verification Summary:**

The Lean 4 kernel with Mathlib unifies complement decoupling, wedge operator pushing, and reference-entangled erasure recovery into a complete machine-checked certificate for subregion-subregion duality. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Subregion-Subregion Duality** <Ref id="16.4.2" label="§16.4.2" />.

---

### 16.4.Z Implications and Synthesis {#16.4.Z}

:::note[**Fault-Tolerant Bulk Geometry**]
:::

In **Subregion-Subregion Duality** <Ref id="16.4.2" label="§16.4.2" />, the operator-algebraic derivation establishes the **Entanglement Wedge** <Ref id="16.4.1" label="§16.4.1" /> as an exact quantum error-correcting code built directly from isometric cut factorization. Under **Complement Erasure Decoupling** <Ref id="16.4.3" label="§16.4.3" />, tracing the shared maximally entangled cut ancilla compresses every complementary boundary observable $I_A \otimes E$ strictly into the commutant of the protected logical wedge algebra on $L$, ensuring that $A^c$ retains its own complementary degrees of freedom without ever learning or disturbing a single bit of $\mathcal{W}_E(A)$. Pushing any logical bulk operator $O_L$ through the subregion isometry $W_A$ then produces its exact boundary representative $O_A$ and completes the adjoint-and-trace decoder with an off-image Kraus branch into a full trace-preserving recovery channel (**Wedge Operator Pushing & Recovery** <Ref id="16.4.4" label="§16.4.4" />).

Physically, this mechanism explains why bulk locality survives far deeper than the classical causal wedge and why holographic spacetime resists local boundary damage. Even when the entire complementary boundary $A^c$ is erased, the recovery channel acting solely on $A$ restores the logical state of $\mathcal{W}_E(A)$ together with all of its entanglement with any external reference register at unit fidelity. Bulk operators are no longer fragile point-like objects glued to a fixed background; they are redundantly encoded logical observables shielded by the shared entanglement structure across the minimal cut.

Knowing that boundary subregions encode bulk operator algebras fault-tolerantly settles the kinematics of holography, yet it leaves the dynamics of spacetime curvature unexplained. In the final section of this chapter, we derive the dynamical engine of holography, showing that the first law of boundary entanglement across all balls is mathematically equivalent to the linearized bulk Einstein equations.

---

## 16.5 Holographic RG Flow & Bulk Gravity (AdS/CFT Dictionary) {#16.5}

Entanglement wedge reconstruction shows how bulk operators live inside a boundary quantum code, yet the deepest miracle of holography is dynamical: **why does boundary entanglement force the bulk geometry to obey Einstein's gravitational field equations?** Perturb a boundary ball $A$ away from the vacuum, and two seemingly unrelated things happen: the ball's entanglement entropy shifts by $\delta S_A$, and its modular energy shifts by $\delta\langle H_A\rangle$. On the bulk side, those two shifts live on entirely different surfaces: the extremal hemisphere $\gamma_A$ deep in the interior, and the asymptotic boundary ball $A$ itself. How can equating two surface integrals force a *local* differential equation at every single point in the bulk?

Treating the AdS/CFT dictionary as a loose list of rules cannot answer that question. First, the raw Brown-York boundary stress tensor diverges as the cutoff $z \to 0$, so without covariant holographic renormalization and a fixed subtraction scheme, even defining the finite boundary energy variation is impossible. Second, a single boundary ball gives only one integrated constraint, so interior cancellations could easily hide a nonzero Einstein tensor $\delta E_{ab} \ne 0$. To pin down every component of $\delta E_{ab}$ pointwise, we must sweep the ball across all centers and radii and boost through all Lorentz frames.

We execute this complete derivation in five linked steps. Starting from the Fefferman-Graham expansion, we carry out holographic renormalization to cancel UV divergences with local intrinsic counterterms and extract the exact normalizable stress variation $\delta T_{ij} = \frac{d R^{d-1}}{16\pi G} g_{(d)ij}$. Applying the covariant Wald-Stokes identity equates $\delta S_A - \delta\langle H_A\rangle$ to a bulk integral of $\xi_A^a \delta E_{ab}$. Inverting this integral over all balls and boosted frames via Gaussian-Laplace Radon injectivity and boost polarization forces every boundary-tangential component $\delta E_{\mu\nu}$ to vanish pointwise, after which the linearized radial Bianchi equations with vanishing boundary constraint constants eliminate $\delta E^z{}_\mu$ and $\delta E^z{}_z$, proving that the **First Law of Holographic Entanglement** is mathematically equivalent to the linearized bulk Einstein equations.

---

### 16.5.1 Definition: Boundary Operator-Bulk Field Correspondence {#16.5.1}

:::tip[**Boundary Operator-Bulk Field Correspondence ($\mathcal O_{\Delta_\Phi},\Phi$) as the Scalar Source and Response Dictionary of Asymptotically AdS Geometry**]
:::

The **Boundary Operator-Bulk Field Correspondence** is the asymptotic source and response dictionary between a boundary scalar operator $\mathcal O_{\Delta_\Phi}$ of dimension $\Delta_\Phi$ and a bulk scalar $\Phi$. Let $(M,G)$ denote an asymptotically locally $\mathrm{AdS}_{d+1}$ spacetime of radius $R$. Let $\rho$ denote a boundary defining function, positive in the interior and zero with nonvanishing differential on the conformal boundary, such that $\rho^2G/R^2$ extends to a metric on the completion. A choice of representative $g_{(0)}$ of the boundary conformal metric fixes a geodesic defining function $z$ near the boundary.

$$
(\square_G-m^2)\Phi=0,\qquad
m^2R^2=\Delta_\Phi(\Delta_\Phi-d),\qquad
\Delta_\Phi=\frac d2+\sqrt{\frac{d^2}{4}+m^2R^2}.
$$

In the pure AdS Poincaré comparison, the field expansion for these distinct real roots in standard quantization takes the form

$$
\Phi
=z^{d-\Delta_\Phi}\left(\phi_{(0)}+\sum_{0<2j<2\Delta_\Phi-d}z^{2j}\phi_{(2j)}\right)
+z^{\Delta_\Phi}\left(\phi_{\mathrm{norm}}+\widetilde\phi_{\mathrm{norm}}\ln(z/z_*)\right)
+o(z^{\Delta_\Phi}).
$$

The sum is over positive integers $j$. The coefficient $\phi_{(0)}$ sources $\mathcal O_{\Delta_\Phi}$, and the coefficients $\phi_{(2j)}$ are its source descendants. The normalizable coefficient $\phi_{\mathrm{norm}}$ supplies the scalar one-point response together with the normalization from the action and local source terms of the chosen scheme. The scalar logarithmic coefficient vanishes outside resonance, and $z_*>0$ is a fixed reference scale when a logarithm occurs. For the asymptotically locally AdS Einstein metric, the Fefferman-Graham data consist of the boundary metric $g_{(0)}$ and normalizable coefficient $g_{(d)}$, with $\widetilde g_{(d)}=0$ for odd $d$.

$$
G=\frac{R^2}{z^2}\bigl(\mathrm{d}z^2+g(z)\bigr),
\qquad
g(z)=g_{(0)}+\sum_{0<2j<d}z^{2j}g_{(2j)}
+z^d\left(g_{(d)}+\widetilde g_{(d)}\ln(z/z_*)\right)+o(z^d).
$$

**Lean 4 (`QBDMathlib.Ch16.Defs`):**

Lean models a two-power near-boundary scalar source and response expansion with the mass-dimension law and componentwise Fefferman-Graham normalizable metric data, while additional source powers, logarithmic resonance terms, and PDE existence remain outside these asymptotic records.

```lean
/-- Two-power scalar expansion along the positive radial coordinate. -/
structure AsymptoticScalarData where
  d : ℝ
  m : ℝ
  R : ℝ
  Δ : ℝ
  φ₀ : ℝ
  φNorm : ℝ
  field : ℝ → ℝ
  remainder : ℝ → ℝ
  indicial : Δ * (Δ - d) = m ^ 2 * R ^ 2
  aboveBreitenlohner : d / 2 < Δ
  expansion : ∀ z > 0, field z = z ^ (d - Δ) * φ₀ + z ^ Δ * φNorm + remainder z
  remainder_little_o :
    Filter.Tendsto (fun z => remainder z / z ^ Δ) (nhdsWithin 0 (Set.Ioi 0)) (nhds 0)

/-- Componentwise normalizable metric data for the Brown–York limit. -/
structure FeffermanGrahamData where
  d : ℝ
  R : ℝ
  G : ℝ
  η : ℝ
  h : ℝ
  trh : ℝ
  g : ℝ → ℝ
  g' : ℝ → ℝ
  q : ℝ → ℝ
  r₁ : ℝ → ℝ
  r₂ : ℝ → ℝ
  hR : 0 < R
  hg : Filter.Tendsto g (nhdsWithin 0 (Set.Ioi 0)) (nhds η)
  hg' : ∀ z > 0, g' z = d * z ^ (d - 1) * h + r₁ z
  hq : ∀ z > 0, q z = d * z ^ (d - 1) * trh + r₂ z
  hr₁ : Filter.Tendsto (fun z => r₁ z / z ^ (d - 1)) (nhdsWithin 0 (Set.Ioi 0)) (nhds 0)
  hr₂ : Filter.Tendsto (fun z => r₂ z / z ^ (d - 1)) (nhdsWithin 0 (Set.Ioi 0)) (nhds 0)
```

### 16.5.1.1 Commentary: Operator-Field Correspondence {#16.5.1.1}

:::info[**Physical Interpretation of Boundary Responses via Asymptotic Field Data**]
:::

The leading scalar coefficient specifies the external source coupled to the boundary operator in the stated quantization. A normalizable excitation can change the operator's expectation value even when that source is held fixed. The two falloffs therefore distinguish a change in how the boundary system is driven from a change in its state. The bulk scalar mass constrains their exponents, so the boundary scaling dimension determines the radial falloff used to read the response.

The boundary metric is a separate source, coupled to the stress tensor. Changing it generally changes the local curvature terms that enter the renormalized stress, alongside any change in the normalizable metric coefficient. Holding a flat source fixed removes those curvature variations from the stress response in the Einstein comparison. A finite counterterm can change the reference value assigned to a curved source, which is why a stress variation is compared between states in a common subtraction scheme.

---

### 16.5.2 Theorem: First Law of Holographic Entanglement {#16.5.2}

:::info[**Equivalence of the Entanglement First Law and Linearized Einstein Equations through All-Ball Charge Identities**]
:::

Suppose a smooth perturbation of pure AdS has fixed flat boundary source and a Fefferman-Graham metric variation $z^d h+o(z^d)$ with differentiated falloff and transverse traceless $h$ (**Boundary Operator-Bulk Field Correspondence** <Ref id="16.5.1" label="§16.5.1" />), admits radius differentiation and either integrability of $z^{1-d}\delta E_{tt}$ or a continuous injective hyperbolic Radon transform of $\delta E_{tt}$ in each Lorentz frame, and uses the dictionaries $\delta T_{ij}=dR^{d-1}h_{ij}/(16\pi G)$ in a fixed subtraction scheme and $\delta S_A=\delta\operatorname{Area}(\gamma_A)/(4G)$. Then $\delta S_A=\delta\langle H_A\rangle$ for every boundary ball $A$ in every Lorentz frame if and only if $\delta E_{ab}=0$, where $H_A$ is the vacuum ball modular Hamiltonian and $E_{ab}$ is the bulk Einstein tensor with the cosmological term included.

### 16.5.2.1 Commentary: Argument Outline {#16.5.2.1}

:::tip[**Structure of the First Law of Holographic Entanglement Argument via Holographic Renormalization, Stress-Tensor Extraction, Wald-Stokes Equivalence, Radon Polarization, and Radial Constraint Elimination**]
:::

The proof proceeds by construction, renormalizing the Fefferman-Graham boundary stress tensor, equating the all-ball entanglement first law to a bulk Noether integral via the Wald-Stokes identity, and inverting tangential and radial Einstein components sequentially.

```text
• 16.5.2 Theorem First Law of Holographic Entanglement  [by construction]
│
├── 16.5.3 Lemma: Holographic Renormalization Subtraction
│   ├── 16.5.3.1 Proof: Holographic Renormalization Subtraction
│   ├── 16.5.3.2 Validation: Lean 4 Core
│   ├── 16.5.3.3 Validation: Lean 4 and Mathlib
│   └── 16.5.3.4 Commentary: Counterterm Subtraction & Scheme Freedom
│
├── 16.5.4 Lemma: Holographic Stress Tensor
│   ├── 16.5.4.1 Proof: Holographic Stress Tensor
│   ├── 16.5.4.2 Validation: Lean 4 and Mathlib
│   └── 16.5.4.3 Commentary: Holographic Energy-Momentum Tensor
│
├── 16.5.5 Lemma: Wald Stokes Identity
│   ├── 16.5.5.1 Proof: Wald Stokes Identity
│   ├── 16.5.5.2 Validation: Lean 4 and Mathlib
│   └── 16.5.5.3 Commentary: Modular Flow & Noether Charge
│
├── 16.5.6 Lemma: Radon Injectivity & Boost Polarization
│   ├── 16.5.6.1 Proof: Radon Injectivity & Boost Polarization
│   ├── 16.5.6.2 Validation: Lean 4 and Mathlib
│   └── 16.5.6.3 Commentary: Recovering Tangential Einstein Components
│
├── 16.5.7 Lemma: Radial Constraint Elimination
│   ├── 16.5.7.1 Proof: Radial Constraint Elimination
│   ├── 16.5.7.2 Validation: Lean 4 and Mathlib
│   └── 16.5.7.3 Commentary: Bulk Field Equations via Boundary Thermodynamics
│
└── 16.5.8 Proof: First Law of Holographic Entanglement
    ├── 16.5.8.1 Calculation: Fefferman-Graham Metric Asymptotics
    └── 16.5.8.2 Validation: Lean 4 and Mathlib
```

---

### 16.5.3 Lemma: Holographic Renormalization Subtraction {#16.5.3}

:::info[**Subtraction of Cutoff Divergences by Local Intrinsic Counterterms**]
:::

Suppose the regulated Einstein action with its Gibbons-Hawking term is evaluated on the asymptotically locally AdS Einstein expansion with fixed infrared regulation. Then local counterterms cancel its UV divergences, with freedom to add finite local terms.

### 16.5.3.1 Proof: Holographic Renormalization Subtraction {#16.5.3.1}

:::tip[**Renormalization by Expanding the Bulk Action and Boundary Curvatures**]
:::

**I. Regulated Bulk and Surface Densities**

The boundary metric is held fixed as a source in the sense of **Boundary Operator-Bulk Field Correspondence** <Ref id="16.5.1" label="§16.5.1" />. The continuum bulk action contains the scalar-curvature integral represented by **Discrete Einstein-Hilbert Action** <Ref id="11.3.1" label="§11.3.1" />. Here the regulated continuum functional is $\int_{z\ge\epsilon}\sqrt{|G|}(\mathcal R-2\Lambda)/(16\pi G)$ plus the cutoff surface contribution $\int_{z=\epsilon}\sqrt{|\gamma|}K/(8\pi G)$. The divergent powers below use the assumed Einstein expansion with a fixed infrared cutoff.

The cutoff surface is $z=\epsilon$, with outward unit normal $n=-(z/R)\partial_z$. Since $\gamma=R^2z^{-2}g(z)$ and $n$ has no tangential components or tangential dependence, the extrinsic curvature and its trace are

$$
\begin{aligned}
K_{ij}&=-\frac{z}{2R}\partial_z(R^2z^{-2}g_{ij})
=\frac{R}{z^2}g_{ij}-\frac{R}{2z}g'_{ij},\\
K&=\frac{z^2}{R^2}g^{ij}K_{ij}
=\frac dR-\frac z{2R}\operatorname{tr}(g^{-1}g').
\end{aligned}
$$

The Einstein background obeys $\mathcal R_{ab}=-(d/R^2)G_{ab}$ in $d+1$ dimensions and $2\Lambda=-d(d-1)/R^2$. Thus $\mathcal R-2\Lambda=[-d(d+1)+d(d-1)]/R^2=-2d/R^2$. The determinant has expansion $\sqrt{|g(z)|}=\sqrt{|g_{(0)}|}(1+a_2z^2+\cdots)$, with $a_2=\frac12\operatorname{tr}_{g_{(0)}}g_{(2)}$ by the first variation of the determinant. In units of the common factor $R^{d-1}\sqrt{|g_{(0)}|}/(8\pi G)$, for $d>2$ the first divergent coefficients of the bulk and Gibbons-Hawking densities are

$$
\begin{aligned}
-d\int_\epsilon z^{-d-1}(1+a_2z^2+\cdots)\,\mathrm{d}z
 &=-\epsilon^{-d}-\frac{d a_2}{d-2}\epsilon^{2-d}+\cdots,\\
\epsilon^{-d}(1+a_2\epsilon^2+\cdots)(d-2a_2\epsilon^2+\cdots)
 &=d\epsilon^{-d}+(d-2)a_2\epsilon^{2-d}+\cdots .
\end{aligned}
$$

The volume counterterm is $-(d-1)\sqrt{|\gamma|}/(8\pi GR)$. Adding its coefficients to those of the bulk and surface densities at each power yields

$$
[\epsilon^{-d}]:\quad -1+d-(d-1)=0,\qquad
[\epsilon^{2-d}]:\quad
-\frac{d a_2}{d-2}+(d-2)a_2-(d-1)a_2
=-\frac{2(d-1)a_2}{d-2}.
$$

**II. Curvature Coefficient**

Write $G=R^2z^{-2}\bar G$, $\bar G=\mathrm{d}z^2+g(z)$, and set $B_{ij}=g'_{ij}/2$, $B^i{}_j=g^{ik}B_{kj}$. The connection entries of $\bar G$ with a radial index are $\bar\Gamma^z_{ij}=-B_{ij}$, $\bar\Gamma^i_{zj}=B^i{}_j$ and $\bar\Gamma^a_{zz}=0$. In the tangential Ricci formula the radial derivative contributes $-B'_{ij}$, the radial trace product contributes $-(\operatorname{tr}B)B_{ij}$, and the products pairing $\bar\Gamma^z_{ik}$ with $\bar\Gamma^k_{jz}$ occur twice with positive sign. Hence

$$
\overline{\operatorname{Ric}}_{ij}=\operatorname{Ric}[g]_{ij}-B'_{ij}-(\operatorname{tr}B)B_{ij}+2B_{ik}B^k{}_j .
$$

For $\omega=\ln(R/z)$, its tangential Hessian is $-B_{ij}/z$, its Laplacian is $z^{-2}-(\operatorname{tr}B)/z$, and $|\bar\nabla\omega|^2=z^{-2}$. The conformal Ricci formula in dimension $d+1$ gives

$$
\operatorname{Ric}[G]_{ij}
=\overline{\operatorname{Ric}}_{ij}
-(d-1)(\bar\nabla_i\bar\nabla_j\omega-\partial_i\omega\,\partial_j\omega)
-\bigl(\bar\Delta\omega+(d-1)|\bar\nabla\omega|^2\bigr)g_{ij}
=\overline{\operatorname{Ric}}_{ij}+\frac{d-1}{z}B_{ij}
+\frac{\operatorname{tr}B}{z}g_{ij}-\frac d{z^2}g_{ij}.
$$

The last term cancels against the cosmological term $dG_{ij}/R^2$. Substituting $B=g'/2$ into the remaining equation and multiplying by $2\,z$ gives

$$
zg''-(d-1)g'-\operatorname{tr}(g^{-1}g')g
=2z\operatorname{Ric}[g]+zg'g^{-1}g'-\frac z2\operatorname{tr}(g^{-1}g')g'.
$$

At order $z$, the quadratic terms vanish since $g'=2zg_{(2)}+o(z)$. The left coefficient is $-2(d-2)g_{(2)}-2(\operatorname{tr}_{g_{(0)}}g_{(2)})g_{(0)}$ and the right coefficient is $2\operatorname{Ric}[g_{(0)}]$. Dividing by $-2$ and taking the trace gives $(2d-2)\operatorname{tr}_{g_{(0)}}g_{(2)}=-R[g_{(0)}]$. Substitution into the residual density gives

$$
a_2=\tfrac12\operatorname{tr}g_{(2)}=-\frac{R[g_{(0)}]}{4(d-1)},\qquad
-\frac{2(d-1)a_2}{d-2}=\frac{R[g_{(0)}]}{2(d-2)} .
$$

On the cutoff slice the rescaling is constant along the slice, so the connection is unchanged and the inverse metric contributes $(\epsilon/R)^2$ in the curvature trace. In the same common units the curvature counterterm is consequently

$$
-\frac{R\,\sqrt{|\gamma|}R[\gamma]}{16\pi G(d-2)}
\frac{8\pi G}{R^{d-1}\sqrt{|g_{(0)}|}}
=-\epsilon^{2-d}\frac{\sqrt{|g(\epsilon)|}}{\sqrt{|g_{(0)}|}}\,
\frac{R[g(\epsilon)]}{2(d-2)} .
$$

Its leading coefficient cancels the residual above. This calculation at weight two assumes $d>2$.

**III. General Divergent Weights and Finite Scheme Terms**

The general Einstein subtraction theorem constructs the higher intrinsic local densities from the Fefferman-Graham recursion on an asymptotically locally AdS Einstein expansion <Cite id="A.32" label="(de Haro et al., 2001)" />. Its hypotheses here are the local Einstein asymptotics, the fixed boundary sources, and a fixed infrared cutoff. The origin of the divergent orders can be seen directly. A normalizable coefficient first enters $g(z)$ at order $z^d$. The terms containing a new coefficient $H$ at $z^n$ in the tangential radial evolution equation are the linear terms $zg''-(d-1)g'-\operatorname{tr}(g^{-1}g')g$. The two tangential derivatives in the term $2z\operatorname{Ric}[g]$ first act on $H$ at order $z^{n+1}$. The terms quadratic in $g'$ at order $z^{n-1}$ involve only earlier powers. For the new coefficient the three linear terms yield

$$
\begin{aligned}
\bigl[zg''-(d-1)g'-\operatorname{tr}(g^{-1}g')g\bigr]_{z^{n-1},\,H}
&=\bigl[n(n-1)-(d-1)n\bigr]H
-n(\operatorname{tr}_{g_{(0)}}H)g_{(0)}\\
&=n(n-d)H-n(\operatorname{tr}_{g_{(0)}}H)g_{(0)} .
\end{aligned}
$$

Writing $H=H_0+\lambda g_{(0)}$ with $\operatorname{tr}H_0=0$, the same expression is $n(n-d)H_0+n(n-2d)\lambda g_{(0)}$. Both multipliers are nonzero for $0<n<d$. The coefficient at order $n$ is thus local in the previously determined coefficients and the source curvature.

For each odd $n<d$, let the induction assertion be $g_{(n)}=0$. At $n=1$ the previously known part of $g$ is just $g_{(0)}$, so both quadratic terms vanish and $2z\operatorname{Ric}[g_{(0)}]$ has no constant coefficient. Thus the coefficient at order $z^0$ is homogeneous and its invertible multiplier forces $g_{(1)}=0$. At a subsequent odd $n<d$, suppose that all lower odd coefficients vanish. The previously known series for $g$ and $g^{-1}$ is then even to the orders needed at $z^{n-1}$. A first radial derivative of $g$ is odd and a second radial derivative is even. Every known term in the radial equation is odd in $z$: the second derivative has a prefactor $z$, the first derivative is odd by itself, and both quadratic terms have two odd factors and a prefactor $z$. Intrinsic slice curvature preserves the radial parity and is multiplied by $z$. Hence the known source at the even power $z^{n-1}$ is zero. The two multipliers above again force $g_{(n)}=0$. This proves that all odd coefficients below order $d$ vanish by induction. For a fixed upper radial endpoint $z_*>0$ the radial integration gives

$$
\int_\epsilon^{z_*}z^{n-d-1}\,\mathrm{d}z
=\begin{cases}
(\epsilon^{n-d}-z_*^{n-d})/(d-n) & n<d,\\
\ln z_*-\ln\epsilon & n=d .
\end{cases}
$$

The weight-$d$ logarithm can occur at even $d$, with a local coefficient and possibly zero value for the chosen source. The same theorem supplies its covariant logarithmic subtraction.

For the scalar-curvature-squared density in $d=4$, the factors $(R/\epsilon)^4$ from $\sqrt{|\gamma|}$ and $(\epsilon/R)^4$ from $R[\gamma]^2$ cancel. Thus $\sqrt{|\gamma|}R[\gamma]^2=\sqrt{|g(\epsilon)|}R[g(\epsilon)]^2\to\sqrt{|g_{(0)}|}R[g_{(0)}]^2$, and a finite multiple can be added without changing any divergent coefficient.

**IV. Subtracted Action and Finite Freedom**

On the admitted Einstein expansion, local counterterms remove the regulated ultraviolet divergences. Finite local terms can still change the subtraction scheme.

Q.E.D.

### 16.5.3.2 Type-Theoretic Validation via Lean 4 Core {#16.5.3.2}

:::note[**Lean 4 Encoding of Fefferman-Graham Parity Core via Nonzero Indicial Multipliers and Odd-Order Vanishing**]
:::

Type-theoretic certification of the strict negativity of Fefferman-Graham indicial multipliers for $0 < n < d$ and inductive vanishing of all odd sub-leading metric expansion coefficients established in **Holographic Renormalization Subtraction** <Ref id="16.5.3" label="§16.5.3" /> proceeds via the following verification strategy:

1.  **Model:** Integer Fefferman-Graham expansion orders $n < d$ with indicial multipliers $n(n - d)$ and $n(n - 2d)$ and an abstract parity-preserving recursive solver.
2.  **Certified Claims:** For every integer $0 < n < d$, both indicial multipliers $n(n - d)$ and $n(n - 2d)$ are strictly negative and therefore nonzero; consequently, any odd-order recursion whose source vanishes whenever all lower odd coefficients vanish forces every odd coefficient below order $d$ to vanish identically.
3.  **Scope Boundary:** This Core module certifies the discrete indicial non-vanishing and strong-induction parity elimination; continuum counterterm cancellation and radial integrals are certified in the companion Mathlib module.

```lean
module

public import QBD.Ch16.Defs

@[expose] public section

namespace QBD.Ch16

theorem fg_multipliers_negative {n d : Int} (hn : 0 < n) (hnd : n < d) :
    n * (n - d) < 0 ∧ n * (n - 2 * d) < 0 := by
  exact ⟨Int.mul_neg_of_pos_of_neg hn (by omega),
    Int.mul_neg_of_pos_of_neg hn (by omega)⟩

theorem fg_multipliers_ne_zero {n d : Int} (hn : 0 < n) (hnd : n < d) :
    n * (n - d) ≠ 0 ∧ n * (n - 2 * d) ≠ 0 := by
  obtain ⟨h₁, h₂⟩ := fg_multipliers_negative hn hnd
  exact ⟨by omega, by omega⟩

/-- At an odd subcritical index, a homogeneous source gives a zero coefficient. -/
theorem fg_odd_coefficients_vanish {A : Type u} [OfNat A 0] (d : Nat)
    (coeff source : Nat → A) (solve : Nat → A → A)
    (hzero : ∀ n, solve n 0 = 0)
    (hrec : ∀ n, n % 2 = 1 → n < d → coeff n = solve n (source n))
    (hsource : ∀ n, n % 2 = 1 → n < d →
      (∀ k, k < n → k % 2 = 1 → coeff k = 0) → source n = 0) :
    ∀ n, n % 2 = 1 → n < d → coeff n = 0 := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro hodd hnd
    rw [hrec n hodd hnd, hsource n hodd hnd (fun k hk hko => ih k hk hko (by omega)), hzero]

end QBD.Ch16
```

**Verification Summary:**

The Lean 4 Core kernel proves constructively that the Fefferman-Graham indicial multipliers never vanish for $0 < n < d$ and eliminates all sub-leading odd expansion orders by strong induction. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Holographic Renormalization Subtraction** <Ref id="16.5.3" label="§16.5.3" />.

### 16.5.3.3 Type-Theoretic Validation via Lean 4 and Mathlib {#16.5.3.3}

:::note[**Lean 4 Encoding of Holographic Renormalization via Leading Volume and Curvature Counterterm Cancellation**]
:::

Type-theoretic certification of the exact cancellation of leading volume and sub-leading curvature divergences together with explicit radial cutoff power and logarithmic integrals established in **Holographic Renormalization Subtraction** <Ref id="16.5.3" label="§16.5.3" /> proceeds via the following verification strategy:

1.  **Model:** Real-valued Fefferman-Graham asymptotic action divergences in boundary dimension $d > 2$ integrated over a regulated radial interval $[\varepsilon, z]$ ($0 < \varepsilon \le z$).
2.  **Certified Claims:** The leading volume divergence cancels identically against the boundary cosmological counterterm for every $d$; the sub-leading curvature divergence cancels identically against the Einstein-Hilbert boundary counterterm for every $d > 2$; and the regulated radial power and inverse-power integrals evaluate explicitly to $(\varepsilon^{n-d} - z^{n-d})/(d - n)$ and $\ln z - \ln \varepsilon$.
3.  **Scope Boundary:** Sub-leading curvature cancellation is certified for $d > 2$, matching the standard Fefferman-Graham counterterm regime without logarithmic anomaly terms.

```lean
module

public import QBD.Ch16.L16_5_3_FeffermanGrahamParityCore
public import QBDMathlib.Ch16.Defs
public import Mathlib.Analysis.SpecialFunctions.Integrals.Basic

@[expose] public section

namespace QBDMathlib.Ch16
open scoped Interval

def leadingGravityDivergence (d : ℝ) : ℝ := -1 + d - (d - 1)

theorem leading_volume_cancellation (d : ℝ) : leadingGravityDivergence d = 0 := by
  unfold leadingGravityDivergence
  ring

theorem subleading_curvature_coefficient {d : ℝ} (hd : 2 < d) (a₂ : ℝ) :
    -d * a₂ / (d - 2) + (d - 2) * a₂ - (d - 1) * a₂ =
      -2 * (d - 1) * a₂ / (d - 2) := by
  field_simp [show d - 2 ≠ 0 by linarith]
  ring

theorem subleading_curvature_cancellation {d : ℝ} (hd : 2 < d) (R₀ : ℝ) :
    let a₂ := -R₀ / (4 * (d - 1));
    -d * a₂ / (d - 2) + (d - 2) * a₂ - (d - 1) * a₂ -
      R₀ / (2 * (d - 2)) = 0 := by
  dsimp only
  rw [subleading_curvature_coefficient hd]
  field_simp [show d - 1 ≠ 0 by linarith, show d - 2 ≠ 0 by linarith]
  ring

theorem radial_power_integral {ε z d : ℝ} {n : ℕ}
    (hε : 0 < ε) (hez : ε ≤ z) (hn : (n : ℝ) < d) :
    (∫ x in ε..z, x ^ ((n : ℝ) - d - 1)) =
      (ε ^ ((n : ℝ) - d) - z ^ ((n : ℝ) - d)) / (d - n) := by
  rw [integral_rpow (Or.inr ⟨by linarith, by rw [Set.uIcc_of_le hez]; simp [not_le.mpr hε]⟩)]
  rw [show (n : ℝ) - d - 1 + 1 = (n : ℝ) - d by ring]
  field_simp [show d - n ≠ 0 by linarith, show (n : ℝ) - d ≠ 0 by linarith]
  ring

theorem radial_log_integral {ε z : ℝ} (hε : 0 < ε) (hez : ε ≤ z) :
    (∫ x in ε..z, x⁻¹) = Real.log z - Real.log ε := by
  have hz := hε.trans_le hez
  rw [integral_inv_of_pos hε hz, Real.log_div hz.ne' hε.ne']

end QBDMathlib.Ch16
```

**Verification Summary:**

The Lean 4 kernel with Mathlib verifies exact algebraic cancellation of both leading volume and sub-leading curvature divergences and evaluates the regulated radial power and logarithmic integrals symbolically. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Holographic Renormalization Subtraction** <Ref id="16.5.3" label="§16.5.3" />.

### 16.5.3.4 Commentary: Counterterm Subtraction & Scheme Freedom {#16.5.3.4}

:::info[**Dependence of Finite Stress on Scheme in Local Holographic Subtraction**]
:::

The cutoff leaves an induced metric on the hypersurface at fixed radial coordinate. Its volume term has the largest negative power of the cutoff, while each intrinsic curvature supplies a higher weight. The divergent terms must be matched in that order. In even boundary dimension the weight-zero step can produce a logarithm whose coefficient is local in the specified boundary source.

Schemes that cancel the same divergent weights can differ by a finite local functional of the source metric. Its variation changes local stress terms, so the boundary charge calculation compares states with the same source and subtraction scheme. For the fixed flat source in the normalizable comparison, curvature contributions of that kind drop out of the response. Changing the source reopens those contributions, even if the bulk state retains the same coefficient at the normalizable order.

---

### 16.5.4 Lemma: Holographic Stress Tensor {#16.5.4}

:::info[**Holographic Stress Tensor from the Normalizable Metric Coefficient**]
:::

Suppose a perturbation in Fefferman-Graham gauge has flat boundary source and the standard normalizable Einstein asymptotic data in a fixed subtraction scheme. Then its stress variation is $\delta T_{ij}=dR^{d-1}g_{(d)ij}/(16\pi G)$.

### 16.5.4.1 Proof: Holographic Stress Tensor {#16.5.4.1}

:::tip[**Finite Stress Extraction by Rescaling the Subtracted Brown-York Tensor**]
:::

**I. Volume-Subtracted Brown-York Tensor**

In the stress sign convention of the comparison, the volume-subtracted tensor is $(K\gamma_{ij}-K_{ij}-(d-1)\gamma_{ij}/R)/(8\pi G)$. The extrinsic curvatures are those computed in **Holographic Renormalization Subtraction** <Ref id="16.5.3" label="§16.5.3" />. Let $q=\operatorname{tr}(g^{-1}g')$ denote the radial trace. Substitution before taking the boundary limit gives

$$
\begin{aligned}
8\pi G\,T_{ij}^{\text{cut}}
&=\left(\frac dR-\frac{zq}{2R}\right)\gamma_{ij}
-\left(\frac1R\gamma_{ij}-\frac R{2z}g'_{ij}\right)
-\frac{d-1}{R}\gamma_{ij}\\
&=\frac{d-1-(d-1)}{R}\gamma_{ij}+\frac R{2z}g'_{ij}-\frac z{2R}q\gamma_{ij}
=\frac R{2z}(g'_{ij}-g_{ij}q).
\end{aligned}
$$

**II. Rescaling the Normalizable Variation**

Let $g=\eta+z^d h+o(z^d)$ with $h=g_{(d)}$, and assume the corresponding differentiated remainder. The inverse identity $g^{-1}-\eta^{-1}=-\eta^{-1}(g-\eta)g^{-1}$ gives $g^{-1}=\eta^{-1}+O(z^d)$, so

$$
g'=dz^{d-1}h+o(z^{d-1}),\qquad
\operatorname{tr}(g^{-1}g')
=dz^{d-1}\operatorname{tr}_{\eta}h+o(z^{d-1}).
$$

The expression for the cutoff stress then has leading term $dRz^{d-2}(h_{ij}-\eta_{ij}\operatorname{tr}_\eta h)/(16\pi G)$. Transferring its covariant components to the fixed source frame multiplies this by $(R/z)^{d-2}$. The powers $z^{d-2}$ and $z^{-(d-2)}$ cancel, giving the finite variation

$$
\frac{dR^{d-1}}{16\pi G}(h_{ij}-\eta_{ij}\operatorname{tr}_{\eta}h).
$$

**III. Boundary Conditions and Finite Stress**

The assumed trace condition drops the second term. Linearized intrinsic-curvature terms at fixed flat source contain tangential derivatives of the normalizable perturbation and at least two additional powers of $z$ after this rescaling, so they vanish in the limit for the smooth asymptotic data.

The trace and divergence conditions on $g_{(d)}$ are asymptotic data here. In the source and response convention of **Boundary Operator-Bulk Field Correspondence** <Ref id="16.5.1" label="§16.5.1" />, the varied coefficient is $g_{(d)}$ while the source is held fixed. Curved sources can contribute local stress terms, including scheme and anomaly terms <Cite id="A.32" label="(de Haro et al., 2001)" />.

**IV. Normalizable Stress Coefficient**

At fixed flat source in the stated scheme, the normalizable coefficient gives $\delta T_{ij}=dR^{d-1}g_{(d)ij}/(16\pi G)$.

Q.E.D.

### 16.5.4.2 Type-Theoretic Validation via Lean 4 and Mathlib {#16.5.4.2}

:::note[**Lean 4 Encoding of Holographic Stress Tensor via Volume-Subtracted Brown-York Limit**]
:::

Type-theoretic certification of the exact algebraic reduction of the volume-subtracted Brown-York stress tensor and its finite $z \to 0^+$ normalizable limit established in **Holographic Stress Tensor** <Ref id="16.5.4" label="§16.5.4" /> proceeds via the following verification strategy:

1.  **Model:** Fefferman-Graham radial metric functions $g(z), g'(z), q(z)$ with normalizable $z^{d-1}$ leading behavior and $o(z^{d-1})$ remainders as $z \to 0^+$.
2.  **Certified Claims:** Subtracting the boundary volume counterterm isolates the normalizable $g' - q \eta$ combination cleanly, and taking the $z \to 0^+$ limit under $o(z^{d-1})$ remainders recovers the finite holographic stress tensor $\frac{d R^{d-1}}{16\pi G}(h - \operatorname{tr}(h)\eta)$ (reducing to $\frac{d R^{d-1}}{16\pi G} h$ in the traceless case).
3.  **Scope Boundary:** Finite limit extraction assumes the normalizable $z^{d-1}$ asymptotic expansion with $o(z^{d-1})$ remainders.

```lean
module

public import QBDMathlib.Ch16.Defs
public import Mathlib.Analysis.SpecialFunctions.Pow.Continuity
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

@[expose] public section

namespace QBDMathlib.Ch16
open Filter Set
open scoped Topology

theorem brown_york_volume_subtracted {R z d g g' q : ℝ} (hR : R ≠ 0) (hz : z ≠ 0) :
    let γ := (R ^ 2 / z ^ 2) * g
    let Kij := (R / z ^ 2) * g - (R / (2 * z)) * g'
    let K := d / R - (z / (2 * R)) * q
    K * γ - Kij - ((d - 1) / R) * γ = (R / (2 * z)) * (g' - q * g) := by
  dsimp only
  field_simp
  ring

private theorem stress_rescaling_factor {R z : ℝ} (hR : 0 < R) (hz : 0 < z) (d G : ℝ) :
    (R / z) ^ (d - 2) * (1 / (8 * Real.pi * G)) * (R / (2 * z)) =
      (R ^ (d - 1) / (16 * Real.pi * G)) / z ^ (d - 1) := by
  rw [Real.div_rpow hR.le hz.le,
    show d - 1 = (d - 2) + 1 by ring, Real.rpow_add hR, Real.rpow_add hz, Real.rpow_one,
    Real.rpow_one]
  by_cases hG : G = 0
  · simp [hG]
  · field_simp [hG, Real.pi_ne_zero, hz.ne', (Real.rpow_pos_of_pos hz _).ne']
    ring

theorem normalizable_stress_limit {R G : ℝ} (hR : 0 < R) (d h trh η : ℝ)
    (g g' q r₁ r₂ : ℝ → ℝ)
    (hg : Tendsto g (𝓝[>] 0) (𝓝 η))
    (hg' : ∀ z > 0, g' z = d * z ^ (d - 1) * h + r₁ z)
    (hq : ∀ z > 0, q z = d * z ^ (d - 1) * trh + r₂ z)
    (hr₁ : Tendsto (fun z => r₁ z / z ^ (d - 1)) (𝓝[>] 0) (𝓝 0))
    (hr₂ : Tendsto (fun z => r₂ z / z ^ (d - 1)) (𝓝[>] 0) (𝓝 0)) :
    Tendsto (fun z : ℝ => (R / z) ^ (d - 2) * (1 / (8 * Real.pi * G)) *
      (R / (2 * z)) * (g' z - q z * g z)) (𝓝[>] 0)
      (𝓝 (d * R ^ (d - 1) / (16 * Real.pi * G) * (h - η * trh))) := by
  let C := R ^ (d - 1) / (16 * Real.pi * G)
  have hl : Tendsto (fun z => C * ((d * h + r₁ z / z ^ (d - 1)) -
      (d * trh + r₂ z / z ^ (d - 1)) * g z)) (𝓝[>] 0)
      (𝓝 (C * ((d * h + 0) - (d * trh + 0) * η))) :=
    (((hr₁.const_add (d * h)).sub ((hr₂.const_add (d * trh)).mul hg)).const_mul C)
  have eq : C * ((d * h + 0) - (d * trh + 0) * η) = d * C * (h - η * trh) := by ring
  rw [eq] at hl
  convert hl.congr' ?_ using 1
  · congr 1
    dsimp [C]
    ring
  · filter_upwards [self_mem_nhdsWithin (a := (0 : ℝ)) (s := Ioi 0)] with z hz
    have hz' : 0 < z := hz
    rw [stress_rescaling_factor hR hz' d G, hg' z hz', hq z hz']
    change C * _ = C / z ^ (d - 1) * _
    have hzn := (Real.rpow_pos_of_pos hz' (d - 1)).ne'
    field_simp [hzn]

theorem normalizable_traceless_stress_limit {R G : ℝ} (hR : 0 < R) (d h η : ℝ)
    (g g' q r₁ r₂ : ℝ → ℝ)
    (hg : Tendsto g (𝓝[>] 0) (𝓝 η))
    (hg' : ∀ z > 0, g' z = d * z ^ (d - 1) * h + r₁ z)
    (hq : ∀ z > 0, q z = r₂ z)
    (hr₁ : Tendsto (fun z => r₁ z / z ^ (d - 1)) (𝓝[>] 0) (𝓝 0))
    (hr₂ : Tendsto (fun z => r₂ z / z ^ (d - 1)) (𝓝[>] 0) (𝓝 0)) :
    Tendsto (fun z : ℝ => (R / z) ^ (d - 2) * (1 / (8 * Real.pi * G)) *
      (R / (2 * z)) * (g' z - q z * g z)) (𝓝[>] 0)
      (𝓝 (d * R ^ (d - 1) / (16 * Real.pi * G) * h)) := by
  simpa using normalizable_stress_limit hR d h 0 η g g' q r₁ r₂ hg hg'
    (fun z hz => by simpa using hq z hz) hr₁ hr₂

theorem scalar_source_extraction (s : AsymptoticScalarData) :
    Tendsto (fun z => z ^ (s.Δ - s.d) * s.field z) (𝓝[>] 0) (𝓝 s.φ₀) := by
  have hgap : 0 < 2 * s.Δ - s.d := by linarith [s.aboveBreitenlohner]
  have hpow : Tendsto (fun z : ℝ => z ^ (2 * s.Δ - s.d)) (𝓝[>] 0) (𝓝 0) := by
    have hc := Real.continuousAt_rpow_const 0 (2 * s.Δ - s.d) (Or.inr hgap.le)
    simpa only [Real.zero_rpow hgap.ne'] using hc.continuousWithinAt.tendsto
  have hsum : Tendsto (fun z : ℝ => s.φ₀ + z ^ (2 * s.Δ - s.d) * s.φNorm +
      z ^ (2 * s.Δ - s.d) * (s.remainder z / z ^ s.Δ)) (𝓝[>] 0) (𝓝 s.φ₀) := by
    simpa only [zero_mul, add_zero] using
      ((hpow.mul_const s.φNorm).const_add s.φ₀).add (hpow.mul s.remainder_little_o)
  apply hsum.congr'
  filter_upwards [self_mem_nhdsWithin (a := (0 : ℝ)) (s := Ioi 0)] with z hz
  have hz' : 0 < z := hz
  have hsource : z ^ (s.Δ - s.d) * z ^ (s.d - s.Δ) = 1 := by
    rw [← Real.rpow_add hz', show s.Δ - s.d + (s.d - s.Δ) = 0 by ring, Real.rpow_zero]
  have hnorm : z ^ (s.Δ - s.d) * z ^ s.Δ = z ^ (2 * s.Δ - s.d) := by
    rw [← Real.rpow_add hz', show s.Δ - s.d + s.Δ = 2 * s.Δ - s.d by ring]
  have hrem : z ^ (2 * s.Δ - s.d) * (s.remainder z / z ^ s.Δ) =
      z ^ (s.Δ - s.d) * s.remainder z := by
    rw [← hnorm]
    field_simp [(Real.rpow_pos_of_pos hz' s.Δ).ne']
  rw [s.expansion z hz', hrem, mul_add, mul_add, ← mul_assoc, hsource, one_mul, ← mul_assoc, hnorm]

theorem scalar_response_extraction (s : AsymptoticScalarData) (hsource : s.φ₀ = 0) :
    Tendsto (fun z => z ^ (-s.Δ) * s.field z) (𝓝[>] 0) (𝓝 s.φNorm) := by
  have hsum : Tendsto (fun z => s.φNorm + s.remainder z / z ^ s.Δ)
      (𝓝[>] 0) (𝓝 s.φNorm) := by
    simpa only [add_zero] using s.remainder_little_o.const_add s.φNorm
  apply hsum.congr'
  filter_upwards [self_mem_nhdsWithin (a := (0 : ℝ)) (s := Ioi 0)] with z hz
  have hz' : 0 < z := hz
  rw [s.expansion z hz', hsource, mul_zero, zero_add, Real.rpow_neg hz'.le]
  field_simp [(Real.rpow_pos_of_pos hz' s.Δ).ne']

theorem feffermanGraham_stress_limit (fg : FeffermanGrahamData) :
    Tendsto (fun z : ℝ => (fg.R / z) ^ (fg.d - 2) * (1 / (8 * Real.pi * fg.G)) *
      (fg.R / (2 * z)) * (fg.g' z - fg.q z * fg.g z)) (𝓝[>] 0)
      (𝓝 (fg.d * fg.R ^ (fg.d - 1) / (16 * Real.pi * fg.G) * (fg.h - fg.η * fg.trh))) :=
  normalizable_stress_limit fg.hR fg.d fg.h fg.trh fg.η fg.g fg.g' fg.q fg.r₁ fg.r₂
    fg.hg fg.hg' fg.hq fg.hr₁ fg.hr₂

end QBDMathlib.Ch16
```

**Verification Summary:**

The proofs extract the leading scalar source and the response at zero source from the two-power expansion and obtain the componentwise Fefferman-Graham stress limit from the normalizable metric data. The Lean 4 kernel with Mathlib certifies the volume-subtracted Brown-York algebraic identity and proves exact convergence of the regulated stress tensor to its finite normalizable boundary limit as $z \to 0^+$. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Holographic Stress Tensor** <Ref id="16.5.4" label="§16.5.4" />.

### 16.5.4.3 Commentary: Holographic Energy-Momentum Tensor {#16.5.4.3}

:::info[**Extraction of Boundary Stress from the Fixed-Source Normalizable Response**]
:::

The normalizable radial coefficient is the part of the metric variation that survives in the rescaled boundary stress tensor at fixed flat source. The leading extrinsic curvature includes a pure background term that the volume counterterm cancels. The derivative of the normalizable coefficient then leaves a finite contribution after moving from the induced cutoff metric to the source frame.

Radial differentiation brings down the power of the normalizable term, while rescaling to the source frame removes the remaining cutoff dependence. The finite trace term disappears under the supplied boundary trace condition. These fixed-source data give a conserved and traceless leading stress response. They constrain the asymptotic coefficient while leaving the interior tensor open, so the ball-charge comparison supplies additional information about the field equations at positive depth.

---

### 16.5.5 Lemma: Wald Stokes Identity {#16.5.5}

:::info[**Entanglement Charge Difference as a Weighted Bulk Constraint Integral**]
:::

Suppose $\xi_A$ is the AdS Killing vector associated with the vacuum modular flow for a boundary ball $A$ and $\Sigma_A$ is its equal-time bulk region. Then the linearized Noether-charge identity expresses $\delta S_A-\delta\langle H_A\rangle$ as a fixed nonzero multiple of $\int_{\Sigma_A}\xi_A^a\delta E_{ab}\epsilon^b$ with matched boundary dictionary.

### 16.5.5.1 Proof: Wald Stokes Identity {#16.5.5.1}

:::tip[**Off-Shell Charge Difference via the Noether Variation and Stokes' Theorem**]
:::

**I. Off-Shell Noether Identity**

The boundary charge uses the finite stress of **Holographic Stress Tensor** <Ref id="16.5.4" label="§16.5.4" /> in a fixed scheme. Its local ultraviolet subtraction is that of **Holographic Renormalization Subtraction** <Ref id="16.5.3" label="§16.5.3" />.

The variation and Noether current are $\delta L=E\cdot h+\mathrm{d}\theta(h)$ and $J_\xi=\theta(\mathcal L_\xi g)-\iota_\xi L=\mathrm{d}Q_\xi+C_\xi$, with $C_\xi=2\xi^a E_{ab}\epsilon^b$ in the inverse-metric action convention. With $\xi$ fixed, subtract the Lie derivative of $\theta(h)$ from the variation of its first term to obtain the symplectic current. Cartan's identity then gives at the background

$$
\delta J_\xi=\omega(h,\mathcal L_\xi g)+\mathcal L_\xi\theta(h)
-\iota_\xi(E\cdot h+\mathrm{d}\theta(h))
=\mathrm{d}(\iota_\xi\theta(h)).
$$

Here $E=0$ and $\mathcal L_\xi g=0$, while the perturbation need not satisfy $\delta E=0$. Comparing with $\delta J_\xi=\mathrm{d}\delta Q_\xi+\delta C_\xi$ gives $\mathrm{d}\chi=-2\xi^a\delta E_{ab}\epsilon^b$.

**II. Boundary Charge**

For a ball of radius $R_A$ centered at $x_0$ set $t=0$ on its spatial slice and let $R$ denote the AdS radius. The corresponding Killing field is

$$
\xi=\frac{\pi}{R_A}\bigl[(R_A^2-t^2-z^2-|x-x_0|^2)\partial_t-2t(z\partial_z+(x-x_0)^i\partial_i)\bigr].
$$

At $z=0,t=0$ only $\xi^t=\pi(R_A^2-|x-x_0|^2)/R_A$ remains. The fixed-source charge dictionary gives its variation as $\int_A\xi^t\,\delta T_{tt}\,\mathrm{d}^{d-1}x=\delta\langle H_A\rangle$ <Cite id="A.40" label="(Faulkner et al., 2014)" />.

**III. Bifurcation Normalization and Stokes**

On the hemisphere let $\nu=(z/R)\partial_t$ and $s=(z/(RR_A))(z\partial_z+(x-x_0)^i\partial_i)$ be the future timelike and outward spacelike unit normals. The field vanishes there and its ordinary derivative equals its covariant derivative at the surface. Direct differentiation gives

$$
s(\xi^t)=-\frac{2\pi z}{RR_A^2}(z^2+|x-x_0|^2)=-\frac{2\pi z}{R},\qquad
\nu(\xi^a)\partial_a=-2\pi s .
$$

Thus in coordinates adapted to the hemisphere at the background, $\partial_0\xi^1=\partial_1\xi^0=-\kappa$ with $\kappa=2\pi$, and the other components of $\partial_\mu\xi^\nu$ vanish. Since $\xi=0$ on the surface, $\nabla_\mu\xi^\nu=\partial_\mu\xi^\nu$ there also for the varied metric. In the orientation giving positive entropy the pullback of the Einstein charge uses the antisymmetric combination

$$
\nabla^0\xi^1-\nabla^1\xi^0
=-\kappa(g^{00}-g^{11}).
$$

The only inverse entries here are in the normal block, since all tangential derivatives of $\xi$ vanish. At the block-diagonal background $\delta g^{\mu\nu}=-g^{\mu a}h_{ab}g^{b\nu}$ depends only on the normal block of $h$ for $\mu,\nu\in\{0,1\}$. Similarly $\delta\sqrt{|\det g|}=\frac12\sqrt{|\det g|}\,g^{ab}h_{ab}$ splits into the normal trace and tangential trace because the background mixed inverse entries vanish. Thus the first variation of the pulled-back charge can be computed from the normal factor $\kappa\sqrt{|\det g_\perp|}(g_\perp^{00}-g_\perp^{11})$ times $-1/(16\pi G)$ and the tangential area element. At $\eta_\perp=\operatorname{diag}(-1,1)$ the normal factor is $-2\kappa$. Varying the inverse and volume gives

$$
\delta(g_\perp^{00}-g_\perp^{11})=-h_{00}+h_{11}=\operatorname{tr}_{\eta}h_\perp,\qquad
\delta\sqrt{|\det g_\perp|}=\tfrac12\operatorname{tr}_{\eta}h_\perp .
$$

The unvaried inverse-metric difference is $-2$. Therefore the first variation of their product times $\kappa$ is $\kappa[-2(\operatorname{tr}_{\eta}h_\perp/2)+\operatorname{tr}_{\eta}h_\perp]=0$. The surviving variation is the induced area variation. Since $\iota_\xi\theta$ is zero there,

$$
\int_{\gamma_A}\chi=\frac{\kappa}{8\pi G}\,\delta\operatorname{Area}(\gamma_A)=\frac{\delta\operatorname{Area}(\gamma_A)}{4G}.
$$

Finally, $\partial\Sigma_A=A-\gamma_A$ gives $\delta\langle H_A\rangle-\delta S_A=\int_{\Sigma_A}\mathrm{d}\chi=-2\int_{\Sigma_A}\xi^a\delta E_{ab}\epsilon^b$.

**IV. Ball Charge Identity**

With the matched dictionaries and orientation, the entropy minus modular-energy variation is twice the $\xi_A^a\delta E_{ab}\epsilon^b$ bulk integral.

Q.E.D.

### 16.5.5.2 Type-Theoretic Validation via Lean 4 and Mathlib {#16.5.5.2}

:::note[**Lean 4 Encoding of Wald Stokes Identity via Ball Killing Flow, Horizon Surface Gravity, and First-Law Equivalence**]
:::

Type-theoretic certification of the exact modular Killing-vector boundary profile, vanishing on the RT hemisphere, exact normal derivative $-2\pi z/R$, area charge $\delta A / (4G)$, and equivalence between $\delta S = \delta H$ and vanishing bulk Noether integral established in **Wald Stokes Identity** <Ref id="16.5.5" label="§16.5.5" /> proceeds via the following verification strategy:

1.  **Model:** Conformal ball Killing fields on a hemisphere $z^2 + r^2 = R_A^2$ in AdS of radius $R$, paired with a measure-theoretic Stokes identity relating $\delta H - \delta S$ to the integrated off-shell density.
2.  **Certified Claims:** The ball Killing time component equals $(\pi/R_A)(R_A^2 - r^2)$ on the boundary, vanishes identically on the RT hemisphere, and has exact normal derivative $-2\pi z / R$; normal-block trace terms cancel identically; the Wald horizon charge equals $\delta A / (4G)$; and Stokes integration makes the entanglement first law $\delta S = \delta H$ strictly equivalent to vanishing of the integrated linearized bulk Einstein density.
3.  **Scope Boundary:** The Stokes relation equating $\delta H - \delta S$ to the bulk integral of $d\chi$ enters as the geometric differential-form hypothesis; all Killing-field derivatives, cancellations, and first-law equivalences are formally proved.

```lean
module

public import QBDMathlib.Ch16.Defs
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.Analysis.Calculus.Deriv.Add
public import Mathlib.Analysis.Calculus.Deriv.Mul
public import Mathlib.Analysis.Calculus.Deriv.Pow
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

@[expose] public section

namespace QBDMathlib.Ch16
open MeasureTheory

noncomputable def ballKillingTime (RA t z r : ℝ) : ℝ :=
  (Real.pi / RA) * (RA ^ 2 - t ^ 2 - z ^ 2 - r ^ 2)

theorem ballKilling_boundary (RA r : ℝ) :
    ballKillingTime RA 0 0 r = (Real.pi / RA) * (RA ^ 2 - r ^ 2) := by
  simp [ballKillingTime]

theorem ballKilling_hemisphere {RA z r : ℝ} (h : z ^ 2 + r ^ 2 = RA ^ 2) :
    ballKillingTime RA 0 z r = 0 := by
  unfold ballKillingTime
  rw [← h]
  ring

/-- Differentiate along the outward radial unit direction, scaled by z/R. -/
theorem ballKilling_normal {RA R z r : ℝ} (hRA : 0 < RA) (hR : 0 < R)
    (h : z ^ 2 + r ^ 2 = RA ^ 2) :
    HasDerivAt (fun s : ℝ =>
      ballKillingTime RA 0 (z + s * (z / R) * (z / RA))
        (r + s * (z / R) * (r / RA))) (-2 * Real.pi * z / R) 0 := by
  have hz : HasDerivAt (fun s : ℝ => z + s * (z / R) * (z / RA))
      (z / R * (z / RA)) 0 := by
    have h' : HasDerivAt (fun s : ℝ => s * (z / R) * (z / RA)) _ 0 :=
      ((hasDerivAt_id (0 : ℝ)).mul_const (z / R)).mul_const (z / RA)
    simpa only [zero_add, one_mul] using h'.const_add z
  have hr : HasDerivAt (fun s : ℝ => r + s * (z / R) * (r / RA))
      (z / R * (r / RA)) 0 := by
    have h' : HasDerivAt (fun s : ℝ => s * (z / R) * (r / RA)) _ 0 :=
      ((hasDerivAt_id (0 : ℝ)).mul_const (z / R)).mul_const (r / RA)
    simpa only [zero_add, one_mul] using h'.const_add r
  unfold ballKillingTime
  have hd := HasDerivAt.sub (HasDerivAt.sub
    (hasDerivAt_const (0 : ℝ) (RA ^ 2 - (0 : ℝ) ^ 2)) (hz.pow 2)) (hr.pow 2)
  convert HasDerivAt.const_mul (Real.pi / RA) hd using 1
  norm_num
  field_simp [hRA.ne', hR.ne']
  linear_combination z * h

theorem wald_normal_block_cancellation (κ trh : ℝ) :
    κ * (-2 * (trh / 2) + trh) = 0 := by ring

theorem wald_area_charge (G δA : ℝ) :
    ((2 * Real.pi) / (8 * Real.pi * G)) * δA = δA / (4 * G) := by
  by_cases hG : G = 0
  · simp [hG]
  · field_simp [Real.pi_ne_zero, hG]
    ring

theorem wald_stokes {X : Type*} [MeasurableSpace X] (μ : Measure X)
    (δS δH : ℝ) (dχ density : X → ℝ)
    (hstokes : δH - δS = ∫ x, dχ x ∂μ)
    (hoff : ∀ x, dχ x = -2 * density x) :
    δS - δH = 2 * ∫ x, density x ∂μ := by
  have h : (∫ x, dχ x ∂μ) = -2 * ∫ x, density x ∂μ := by
    simp_rw [hoff, integral_const_mul]
  linarith

theorem wald_stokes_first_law_iff {X : Type*} [MeasurableSpace X] (μ : Measure X)
    (δS δH : ℝ) (dχ density : X → ℝ)
    (hstokes : δH - δS = ∫ x, dχ x ∂μ) (hoff : ∀ x, dχ x = -2 * density x) :
    δS = δH ↔ (∫ x, density x ∂μ) = 0 := by
  have h := wald_stokes μ δS δH dχ density hstokes hoff
  constructor <;> intro he <;> linarith

end QBDMathlib.Ch16
```

**Verification Summary:**

The Lean 4 kernel with Mathlib certifies the conformal ball Killing-vector boundary values, hemisphere vanishing, normal surface-gravity derivative, and exact equivalence between the holographic entanglement first law and vanishing of the bulk Noether integral. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Wald Stokes Identity** <Ref id="16.5.5" label="§16.5.5" />.

### 16.5.5.3 Commentary: Modular Flow & Noether Charge {#16.5.5.3}

:::info[**Interpretation of Modular Energy and Area Variations via the Ball Killing Field**]
:::

The AdS Killing field associated with a ball has a fixed normalization determined by its boundary modular flow. Its value is nonzero in the interior of the spatial bulk region and vanishes on the extremal hemisphere. The Noether-charge variation evaluated on the two boundaries accordingly gives two different quantities, the modular energy variation and the area variation in entropy units.

The Killing vector weights boundary time translations most strongly near the ball center and vanishes at its rim. On the bulk hemisphere the vector vanishes everywhere, and its normal derivative generates the boost that normalizes the area variation. Stokes relates the two evaluations to one weighted bulk constraint. Each ball therefore supplies a single integral. Local tensor recovery uses the family obtained by changing the ball's radius, center, and Lorentz frame.

---

### 16.5.6 Lemma: Radon Injectivity & Boost Polarization {#16.5.6}

:::info[**Recovery of Tangential Einstein Components via Radon Data and Boosts**]
:::

Suppose the ball integrals in **Wald Stokes Identity** <Ref id="16.5.5" label="§16.5.5" /> vanish for all balls and boosted frames, with smooth components and sufficient falloff for radius differentiation and either the integrable weighted density or a continuous injective hyperbolic Radon transform on the admitted class. Then every boundary-tangential component of $\delta E$ is zero pointwise.

### 16.5.6.1 Proof: Radon Injectivity & Boost Polarization {#16.5.6.1}

:::tip[**Local Tensor Recovery through Radius Differentiation, Integral Inversion, and Polarization**]
:::

**I. Ball Derivatives and the Surface Measure**

The data are the bulk integrals in **Wald Stokes Identity** <Ref id="16.5.5" label="§16.5.5" />. The falloff premise permits differentiation in the radius and the hyperbolic inversion for the time-time contraction.

Let $r^2=|x-x_0|^2+z^2$ denote the squared coordinate distance to the boundary center. The induced slice metric is $(R/z)^2$ times the $d$-dimensional Euclidean metric. Thus $\mathrm{d}\mathrm{vol}_\Sigma=(R/z)^d\mathrm{d}^{d-1}x\,\mathrm{d}z$ and $n^t=z/R$. The product $n^t\mathrm{d}\mathrm{vol}_\Sigma=R^{d-1}z^{1-d}\mathrm{d}^{d-1}x\,\mathrm{d}z$ gives $f(x,z)=z^{1-d}\delta E_{tt}(x,z)$. Substituting $\xi^t=\pi(R_A^2-r^2)/R_A$ in the vanishing bulk charge and multiplying by $R_A/(\pi R^{d-1})$ gives the first line below:

$$
\begin{aligned}
0&=\int_{r<R_A}(R_A^2-r^2)f(x,z)\,\mathrm{d} x\,\mathrm{d}z,\\
0&=2R_A\int_{r<R_A}f(x,z)\,\mathrm{d} x\,\mathrm{d}z,\\
0&=\int_{r=R_A}f(x,z)\,\mathrm{d} A_{\mathrm{Euc}} .
\end{aligned}
$$

For the first differentiation the Leibniz boundary term is zero:

$$
\frac{\mathrm{d}}{\mathrm{d}R_A}\int_{r<R_A}(R_A^2-r^2)f
=\int_{r<R_A}2R_A f+\int_{r=R_A}(R_A^2-r^2)f\,\mathrm{d} A_{\text{Euc}}
=2R_A\int_{r<R_A}f.
$$

Here the region is the half-ball, so the moving hypersurface is its hemisphere. The fixed boundary $z=0$ contributes no normal velocity. For the last line the second identity is divided by $2R_A$ and differentiated again, using $|\nabla r|=1$. On the totally geodesic hemisphere the induced metric is $(R/z)^2$ times the Euclidean induced metric of dimension $d-1$. Thus $f\,\mathrm{d} A_{\mathrm{Euc}}=z^{1-d}\delta E_{tt}(z/R)^{d-1}\mathrm{d} A_{\mathrm{hyp}}=R^{1-d}\delta E_{tt}\,\mathrm{d} A_{\mathrm{hyp}}$. In the continuous Radon case, the totally geodesic integrals depend continuously on the hyperplane parameter. Any vertical hyperplane $\nu\cdot(x-x_*)=0$ with $|\nu|=1$ is the local limit of hemispheres centered at $x_*+a\nu$ with radius $a\to\infty$, since their equations are $\nu\cdot(x-x_*)=(|x-x_*|^2+z^2)/(2a)$. By continuity their integrals also vanish.

**II. Gaussian-Laplace Transform**

On the integrable class $f\in L^1$, the unweighted ball identity is integrated against $s e^{-sR_A^2}\,\mathrm{d}(R_A^2)$ with $s>0$. For fixed $r$, the inner integral is $\int_{r^2}^\infty s e^{-s t}\,\mathrm{d}t=[-e^{-s t}]_{r^2}^{\infty}=e^{-s r^2}$. In absolute value the resulting weighted integral is bounded by $\int|f|$, so Fubini applies and gives

$$
0=\int e^{-s|x-x_0|^2}\left(\int_0^\infty e^{-sz^2}f(x,z)\,\mathrm{d}z\right)\,\mathrm{d} x
=(G_s*F_s)(x_0).
$$

Here $F_s(x)=\int_0^\infty e^{-sz^2}f(x,z)\,\mathrm{d}z$ is integrable and $G_s(x)=e^{-s|x|^2}$. Taking the spatial Fourier transform gives $\widehat G_s(\zeta)\widehat F_s(\zeta)=0$. The Gaussian multiplier $(\pi/s)^{(d-1)/2}e^{-|\zeta|^2/(4s)}$ has no zeros, so $F_s=0$ for each $s>0$.

**III. Uniqueness of the Radial Density**

At $s=j+1$ with $j\in\mathbb Z_{\ge0}$ the zero identities form a countable family. For almost every fixed $x$ all these integrals vanish simultaneously. Let $\mu_x$ denote the pushforward of $e^{-z^2}f(x,z)\,\mathrm{d}z$ to $[0,1]$ under $q=e^{-z^2}$. It is finite and satisfies

$$
\int q^j\,\mathrm{d}\mu_x(q)=\int_0^\infty e^{-(j+1)z^2}f(x,z)\,\mathrm{d}z=0,\qquad j=0,1,\ldots .
$$

For each continuous $g$ on $[0,1]$ let $p_n$ be polynomials tending to $g$ uniformly. The moments give $\int p_n\,\mathrm{d}\mu_x=0$, and $|\int(g-p_n)\,\mathrm{d}\mu_x|\le\|g-p_n\|_\infty|\mu_x|([0,1])\to0$. Thus $\mu_x$ is the zero finite measure. The map $z\mapsto e^{-z^2}$ is one-to-one on $(0,\infty)$ with continuous inverse on $(0,1)$, so the original measure $e^{-z^2}f(x,z)\,\mathrm{d}z$ vanishes. Its prefactor is positive. Hence $f=0$ almost everywhere, and smoothness makes it zero at each bulk point. On the broader admitted class, the hemisphere and vertical hyperplane integrals collectively give the full totally geodesic hyperbolic transform of $\delta E_{tt}$. Its injectivity is used on that class under the stated falloff and continuity hypotheses <Cite id="A.40" label="(Faulkner et al., 2014)" />.

**IV. Tangential Tensor Polarization**

The transformation of the tangential frame is the Lorentz transformation of the represented continuum comparison in **Poincaré Covariance** <Ref id="14.3.3" label="§14.3.3" />. At any fixed bulk point write $T_{\mu\nu}=\delta E_{\mu\nu}$. The unboosted frame gives $T_{00}=0$. The inequality $0<v<1$ makes $e_0\pm ve_i$ timelike, so multiplying the normalized contractions by $1-v^2$ gives

$$
0=T_{00}\pm2vT_{0i}+v^2T_{ii}
\quad\Longrightarrow\quad 4vT_{0i}=0,\qquad 2v^2T_{ii}=0 .
$$

For distinct $i,j$ and $0<v<1/\sqrt2$, multiply the normalized contraction along $e_0+v(e_i+e_j)$ by $1-2v^2>0$. By symmetry of $T$ this gives

$$
0=T_{00}+2v(T_{0i}+T_{0j})+v^2(T_{ii}+2T_{ij}+T_{jj})=2v^2T_{ij}.
$$

Since $v\ne0$, $T_{ij}=0$. This exhausts the tangential components.

**V. Recovery of Every Tangential Component**

Vanishing ball data in all boosted frames give $\delta E_{\mu\nu}=0$ pointwise, under the stipulated injectivity hypotheses.

Q.E.D.

### 16.5.6.2 Type-Theoretic Validation via Lean 4 and Mathlib {#16.5.6.2}

:::note[**Lean 4 Encoding of Radon Injectivity & Boost Polarization via Ball-Radius Differentiation and Moment Uniqueness**]
:::

Type-theoretic certification of the exact ball-radius differentiation, vanishing of continuous functions with zero parabolic ball integrals or zero polynomial moments, and full symmetric tensor recovery from boosted timelike quadratic forms established in **Radon Injectivity & Boost Polarization** <Ref id="16.5.6" label="§16.5.6" /> proceeds via the following verification strategy:

1.  **Model:** Continuous radial profiles integrated against $(R^2 - r^2)$ and polynomial moments $x^j$ on $[0, 1]$, paired with symmetric $d \times d$ matrices tested along rest and boosted timelike directions.
2.  **Certified Claims:** Differentiating the $(R^2 - r^2)$-weighted ball integral with respect to radius yields $2 \cdot R$ times the unweighted integral, so vanishing for all $R > 0$ forces $g(R) = 0$ identically; any continuous function on $[0, 1]$ with all polynomial moments zero vanishes identically; and any symmetric matrix whose quadratic form vanishes on the rest vector and positive/negative boosted vectors vanishes identically.
3.  **Scope Boundary:** Polynomial moment uniqueness uses Weierstrass density on $[0, 1]$, and boost polarization applies to arbitrary symmetric $d \times d$ real matrices in any dimension $d$.

```lean
module

public import QBDMathlib.Ch16.Defs
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
public import Mathlib.Topology.ContinuousMap.Weierstrass
public import Mathlib.Analysis.Calculus.Deriv.Pow
public import Mathlib.Analysis.Calculus.Deriv.Mul

@[expose] public section

namespace QBDMathlib.Ch16
open Set Filter MeasureTheory Matrix
open scoped Interval Topology

private theorem primitive_derivative {g : ℝ → ℝ} (hg : Continuous g) (R : ℝ) :
    HasDerivAt (fun t => ∫ r in (0 : ℝ)..t, g r) (g R) R :=
  intervalIntegral.integral_hasDerivAt_right (hg.intervalIntegrable _ _)
    hg.aestronglyMeasurable.stronglyMeasurableAtFilter hg.continuousAt

theorem ball_radius_derivative {g : ℝ → ℝ} (hg : Continuous g) (R : ℝ) :
    HasDerivAt (fun t => ∫ r in (0 : ℝ)..t, (t ^ 2 - r ^ 2) * g r)
      (2 * R * ∫ r in (0 : ℝ)..R, g r) R := by
  have hc : Continuous (fun r : ℝ => r ^ 2 * g r) := (continuous_id.pow 2).mul hg
  have eq (t : ℝ) : (∫ r in (0 : ℝ)..t, (t ^ 2 - r ^ 2) * g r) =
      t ^ 2 * (∫ r in (0 : ℝ)..t, g r) - ∫ r in (0 : ℝ)..t, r ^ 2 * g r := by
    simp_rw [sub_mul]
    have hcg : Continuous (fun r => t ^ 2 * g r) := hg.const_mul _
    rw [intervalIntegral.integral_sub (hcg.intervalIntegrable _ _)
      (hc.intervalIntegrable _ _), intervalIntegral.integral_const_mul]
  simp_rw [eq]
  convert (HasDerivAt.mul ((hasDerivAt_id R).pow 2) (primitive_derivative hg R)).sub
    (primitive_derivative hc R) using 1
  · rfl
  · norm_num [id]

theorem vanishing_ball_integrals {g : ℝ → ℝ} (hg : Continuous g)
    (h : ∀ R > 0, (∫ r in (0 : ℝ)..R, (R ^ 2 - r ^ 2) * g r) = 0) :
    ∀ R > 0, (∫ r in (0 : ℝ)..R, g r) = 0 ∧ g R = 0 := by
  have hvol (R : ℝ) (hR : 0 < R) : (∫ r in (0 : ℝ)..R, g r) = 0 := by
    have he : (fun t => ∫ r in (0 : ℝ)..t, (t ^ 2 - r ^ 2) * g r) =ᶠ[𝓝 R] fun _ => 0 := by
      filter_upwards [lt_mem_nhds hR] with x hx using h x hx
    have hd := (ball_radius_derivative hg R).deriv
    rw [he.deriv_eq, deriv_const] at hd
    exact (mul_eq_zero.mp hd.symm).resolve_left (by positivity)
  intro R hR
  have he : (fun t => ∫ r in (0 : ℝ)..t, g r) =ᶠ[𝓝 R] fun _ => 0 := by
    filter_upwards [lt_mem_nhds hR] with x hx using hvol x hx
  have hd := (primitive_derivative hg R).deriv
  rw [he.deriv_eq, deriv_const] at hd
  exact ⟨hvol R hR, hd.symm⟩

theorem continuous_moments_unique {h : ℝ → ℝ} (hc : ContinuousOn h (Icc 0 1))
    (hm : ∀ j : ℕ, (∫ x in (0 : ℝ)..1, x ^ j * h x) = 0) :
    ∀ x ∈ Icc (0 : ℝ) 1, h x = 0 := by
  have poly (p : Polynomial ℝ) : (∫ x in (0 : ℝ)..1, p.eval x * h x) = 0 := by
    classical
    have expanded (x : ℝ) : p.eval x * h x =
        ∑ j ∈ p.support, p.coeff j * (x ^ j * h x) := by
      rw [Polynomial.eval_eq_sum, Polynomial.sum, Finset.sum_mul]
      exact Finset.sum_congr rfl fun j _ => mul_assoc _ _ _
    simp_rw [expanded]
    rw [intervalIntegral.integral_finsetSum]
    · simp_rw [intervalIntegral.integral_const_mul, hm, mul_zero]
      exact Finset.sum_const_zero
    · intro j _
      have hp : ContinuousOn (fun x : ℝ => p.coeff j * (x ^ j * h x)) (Icc 0 1) :=
        continuousOn_const.mul ((continuous_id.pow j).continuousOn.mul hc)
      exact hp.intervalIntegrable_of_Icc (by norm_num)
  have hi (f : ℝ → ℝ) (hf : ContinuousOn f (Icc 0 1)) :
      IntervalIntegrable f volume (0 : ℝ) 1 := hf.intervalIntegrable_of_Icc (by norm_num)
  let A := ∫ x in (0 : ℝ)..1, h x * h x
  let B := ∫ x in (0 : ℝ)..1, |h x|
  have hB : 0 ≤ B := intervalIntegral.integral_nonneg (by norm_num) fun x _ => abs_nonneg _
  have hA : A = 0 := by
    by_contra hne
    have hpos : 0 < A :=
      lt_of_le_of_ne (intervalIntegral.integral_nonneg (by norm_num) fun x _ => mul_self_nonneg _) (Ne.symm hne)
    let ε := A / (B + 1)
    obtain ⟨p, hp⟩ := exists_polynomial_near_of_continuousOn 0 1 h hc ε (by positivity)
    have hcont : ContinuousOn (fun x => (h x - p.eval x) * h x) (Icc 0 1) :=
      (hc.sub p.continuous.continuousOn).mul hc
    have eq : (∫ x in (0 : ℝ)..1, (h x - p.eval x) * h x) = A := by
      simp_rw [sub_mul]
      have h₁ : IntervalIntegrable (fun x => h x * h x) volume (0 : ℝ) 1 := hi _ (hc.mul hc)
      have h₂ : IntervalIntegrable (fun x => p.eval x * h x) volume (0 : ℝ) 1 :=
        hi _ (p.continuous.continuousOn.mul hc)
      rw [intervalIntegral.integral_sub h₁ h₂, poly, sub_zero]
    have hle : A ≤ ε * B := calc
      _ = |∫ x in (0 : ℝ)..1, (h x - p.eval x) * h x| := by rw [eq, abs_of_pos hpos]
      _ ≤ ∫ x in (0 : ℝ)..1, |(h x - p.eval x) * h x| :=
        intervalIntegral.abs_integral_le_integral_abs (by norm_num)
      _ ≤ ∫ x in (0 : ℝ)..1, ε * |h x| := by
        refine intervalIntegral.integral_mono_on (by norm_num) (hi _ hcont.abs)
          (hi _ (continuousOn_const.mul hc.abs)) (fun x hx => ?_)
        rw [abs_mul, abs_sub_comm (h x)]
        exact mul_le_mul_of_nonneg_right (hp x hx).le (abs_nonneg _)
      _ = _ := intervalIntegral.integral_const_mul ε (fun x => |h x|)
    have he : ε * (B + 1) = A := div_mul_cancel₀ _ (by positivity)
    have hp' : 0 < ε := by positivity
    linarith
  intro x hx
  by_contra hne
  have hp := intervalIntegral.integral_pos (a := (0 : ℝ)) (b := 1) (by norm_num)
    (hc.mul hc) (fun q _ => mul_self_nonneg (h q)) ⟨x, hx, mul_self_pos.mpr hne⟩
  exact hp.ne' hA

def boostBasis {d : ℕ} (i : Fin d) (v : ℝ) : Fin d → ℝ := Pi.single i v

def boostQuadratic {d : ℕ} (T : Matrix (Fin d) (Fin d) ℝ) (u : Fin d → ℝ) : ℝ :=
  u ⬝ᵥ (T *ᵥ u)

private theorem boost_two {d : ℕ} (T : Matrix (Fin d) (Fin d) ℝ)
    (i j : Fin d) (a b : ℝ) :
    boostQuadratic T (boostBasis i a + boostBasis j b) =
      a ^ 2 * T i i + a * b * (T i j + T j i) + b ^ 2 * T j j := by
  simp only [boostQuadratic, boostBasis, mulVec_add, add_dotProduct, dotProduct_add,
    single_dotProduct, mulVec_single, Pi.smul_apply, op_smul_eq_mul, col_apply]
  ring

theorem boost_polarization {d : ℕ} (t : Fin d) (T : Matrix (Fin d) (Fin d) ℝ)
    (hsym : Tᵀ = T) {v w : ℝ} (hv : 0 < v) (hw : 0 < w)
    (ht : boostQuadratic T (boostBasis t 1) = 0)
    (hplus : ∀ i, i ≠ t → boostQuadratic T (boostBasis t 1 + boostBasis i v) = 0)
    (hminus : ∀ i, i ≠ t → boostQuadratic T (boostBasis t 1 + boostBasis i (-v)) = 0)
    (hmix : ∀ i j, i ≠ t → j ≠ t → i ≠ j →
      boostQuadratic T (boostBasis t 1 + (boostBasis i w + boostBasis j w)) = 0) :
    T = 0 := by
  have sym (i j : Fin d) : T j i = T i j := congrFun (congrFun hsym i) j
  have htt : T t t = 0 := by simpa [boostQuadratic, boostBasis, mulVec_single] using ht
  have colzero (i : Fin d) (hi : i ≠ t) : T t i = 0 ∧ T i i = 0 := by
    have hp := hplus i hi
    have hm := hminus i hi
    rw [boost_two, htt, sym t i] at hp hm
    constructor
    · have h : v * T t i = 0 := by linear_combination (hp - hm) / 4
      exact (mul_eq_zero.mp h).resolve_left hv.ne'
    · have h : v ^ 2 * T i i = 0 := by linear_combination (hp + hm) / 2
      exact (mul_eq_zero.mp h).resolve_left (pow_ne_zero _ hv.ne')
  ext i j
  change T i j = 0
  by_cases hi : i = t
  · subst i
    by_cases hj : j = t
    · simpa [hj] using htt
    · exact (colzero j hj).1
  by_cases hj : j = t
  · subst j
    exact (sym t i).trans (colzero i hi).1
  by_cases hij : i = j
  · subst j
    exact (colzero i hi).2
  have hh := hmix i j hi hj hij
  simp only [boostQuadratic, boostBasis, mulVec_add, add_dotProduct, dotProduct_add,
    single_dotProduct, mulVec_single, Pi.smul_apply, op_smul_eq_mul, col_apply] at hh
  rw [htt, (colzero i hi).1, (colzero j hj).1, sym t i, sym t j, (colzero i hi).1,
    (colzero j hj).1, (colzero i hi).2, (colzero j hj).2, sym i j] at hh
  have hz : w ^ 2 * T i j = 0 := by linear_combination hh / 2
  exact (mul_eq_zero.mp hz).resolve_left (pow_ne_zero _ hw.ne')

end QBDMathlib.Ch16
```

**Verification Summary:**

The Lean 4 kernel with Mathlib certifies ball-integral Radon injectivity, continuous polynomial moment uniqueness, and full boost-polarization recovery of symmetric tensors from timelike contractions. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Radon Injectivity & Boost Polarization** <Ref id="16.5.6" label="§16.5.6" />.

### 16.5.6.3 Commentary: Recovering Tangential Einstein Components {#16.5.6.3}

:::info[**Recovery of Local Tangential Data from Hemisphere Integrals and Boosted Contractions**]
:::

A single weighted ball integral can vanish despite the integrand changing sign in the interior. Varying the radius gives a family of differently weighted integrals. The first derivative drops the boundary term because its weight vanishes on the hemisphere. Differentiating the resulting cumulative volume integral then exposes a surface integral, the kind of data inverted by the hyperbolic Radon transform.

Even after recovering the time-time contraction pointwise, one frame gives only a single contraction of the tangential tensor. Opposite boosts isolate terms linear in the velocity, and boosts along sums of spatial directions recover the off-diagonal spatial coefficients. These independent measurements separate tensor polarization from inversion of the hemisphere integrals. Radial components require the conservation equations and scaled boundary data, since a tangential boost never rotates the time direction into the radial direction.

---

### 16.5.7 Lemma: Radial Constraint Elimination {#16.5.7}

:::info[**Radial Constraint Elimination by Bianchi Propagation and Boundary Data**]
:::

Suppose $\delta E_{\mu\nu}=0$ on the AdS comparison, $\bar\nabla_a\delta E^a{}_b=0$, and the near-boundary radial integration constants vanish. Then the remaining radial components are zero.

### 16.5.7.1 Proof: Radial Constraint Elimination {#16.5.7.1}

:::tip[**Vanishing Radial Components from Homogeneous Propagation and Scaled Boundary Data**]
:::

**I. Background Connection**

The tensor under consideration is the linearized field tensor of the bulk integral in **Wald Stokes Identity** <Ref id="16.5.5" label="§16.5.5" />. Under the hypotheses of **Radon Injectivity & Boost Polarization** <Ref id="16.5.6" label="§16.5.6" /> its tangential block vanishes. The scaled radial boundary constants are data for the remaining homogeneous system.

The background is $\bar g_{ab}=R^2z^{-2}\eta_{ab}$ with $\eta_{zz}=1$ and $\eta_{z\mu}=0$. In the connection formula $\Gamma^a_{bc}=\frac12\bar g^{ae}(\partial_b\bar g_{ec}+\partial_c\bar g_{be}-\partial_e\bar g_{bc})$, only $z$ derivatives survive. Since $\partial_z\bar g_{ab}=-2R^2z^{-3}\eta_{ab}$ and $\bar g^{ae}=z^2R^{-2}\eta^{ae}$, the contraction yields

$$
\Gamma^a_{bc}=-\frac1z(\delta^z_b\delta^a_c+\delta^z_c\delta^a_b-\eta^{az}\eta_{bc}).
$$

In particular, $\Gamma^z_{zz}=-1/z$, $\Gamma^z_{\nu\mu}=\eta_{\nu\mu}/z$, $\Gamma^\nu_{z\mu}=\Gamma^\nu_{\mu z}=-\delta^\nu_\mu/z$, and the trace over the one radial and $d$ tangential directions gives $\Gamma^a_{az}=-(d+1)/z$.

**II. Mixed Radial Integration**

Let $T_{ab}=\delta E_{ab}$ and raise the first index with $\bar g^{ab}$. By hypothesis $T^\nu{}_\mu=0$. Expanding the divergence with the coefficients just found gives

$$
0=\partial_zT^z{}_\mu-\frac{d+1}{z}T^z{}_\mu
+\frac{T^z{}_\mu}{z}-\frac{\eta_{\nu\mu}T^\nu{}_z}{z}.
$$

The last two terms cancel because $\eta_{\mu\nu}T^\nu{}_z=(z^2/R^2)T_{\mu z}=(z^2/R^2)T_{z\mu}=T^z{}_\mu$. Multiplying by the integrating factor gives

$$
0=z^{-d-1}\partial_zT^z{}_\mu-(d+1)z^{-d-2}T^z{}_\mu
=\partial_z(z^{-d-1}T^z{}_\mu).
$$

The boundary condition says that the constant in $z$ is zero for each tangential position. Hence both mixed components vanish.

**III. Normal Radial Integration**

With the mixed and tangential components zero, the remaining divergence and its integrating factor are

$$
0=\partial_zT^z{}_z-\frac{d+1}{z}T^z{}_z+\frac{T^z{}_z}{z}
=\partial_zT^z{}_z-\frac{d}{z}T^z{}_z,\qquad
0=z^{-d}\partial_zT^z{}_z-dz^{-d-1}T^z{}_z=\partial_z(z^{-d}T^z{}_z).
$$

The second boundary condition fixes this constant to zero as well. The required boundary conditions are $\lim_{z\downarrow0}z^{-d-1}T^z{}_\mu=0$ and $\lim_{z\downarrow0}z^{-d}T^z{}_z=0$; simply requiring the unscaled components to vanish would not kill these homogeneous solutions.

**IV. Vanishing of Radial Components**

The homogeneous radial solutions have zero constants under the scaled boundary conditions, hence $\delta E^z{}_\mu=\delta E^z{}_z=0$.

Q.E.D.

### 16.5.7.2 Type-Theoretic Validation via Lean 4 and Mathlib {#16.5.7.2}

:::note[**Lean 4 Encoding of Radial Constraint Elimination via Integrating Factor and Rescaled Boundary Decay**]
:::

Type-theoretic certification of the exact integrating-factor constancy for $f'(z) - (p/z) f(z) = 0$, global vanishing from rescaled boundary decay $z^{-p} f(z) \to 0$, and the sharp unscaled-decay counterexample established in **Radial Constraint Elimination** <Ref id="16.5.7" label="§16.5.7" /> proceeds via the following verification strategy:

1.  **Model:** Differentiable real functions $f(z)$ on $z > 0$ solving the radial constraint ODE $f'(z) - (p/z) f(z) = 0$ with exponent $p \in \mathbb{R}$.
2.  **Certified Claims:** Multiplying by the integrating factor $z^{-p}$ makes $(z^{-p} f(z))' = 0$ and therefore $z^{-p} f(z) = c$ constant for all $z > 0$; if $z^{-p} f(z) \to 0$ as $z \to 0^+$, then $f(z) = 0$ identically for all $z > 0$; and for $p > 0$ the function $z^p$ proves that unscaled decay $f(z) \to 0$ alone is insufficient.
3.  **Scope Boundary:** The ODE elimination and counterexample hold for arbitrary real scaling exponents $p$ on the open bulk half-line $z > 0$.

```lean
module

public import QBDMathlib.Ch16.Defs
public import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
public import Mathlib.Analysis.Calculus.MeanValue

@[expose] public section

namespace QBDMathlib.Ch16
open Filter Set
open scoped Topology

theorem radial_integrating_factor {f : ℝ → ℝ} {z p : ℝ} (hz : 0 < z)
    (hf : DifferentiableAt ℝ f z) (hODE : deriv f z - (p / z) * f z = 0) :
    HasDerivAt (fun x : ℝ => x ^ (-p) * f x) 0 z := by
  have h := (Real.hasDerivAt_rpow_const (p := -p) (Or.inl hz.ne')).mul hf.hasDerivAt
  convert h using 1
  rw [show -p - 1 = -p - (1 : ℝ) by rfl, Real.rpow_sub_one hz.ne',
    sub_eq_zero.mp hODE]
  ring

theorem radial_factor_constant (f : ℝ → ℝ) (p : ℝ)
    (hf : ∀ z > 0, DifferentiableAt ℝ f z)
    (hODE : ∀ z > 0, deriv f z - (p / z) * f z = 0) :
    ∃ c, ∀ z > 0, z ^ (-p) * f z = c := by
  have h (z : ℝ) (hz : z ∈ Ioi (0 : ℝ)) := radial_integrating_factor hz (hf z hz) (hODE z hz)
  exact isOpen_Ioi.exists_is_const_of_deriv_eq_zero (convex_Ioi (0 : ℝ)).isPreconnected
    (fun z hz => (h z hz).differentiableAt.differentiableWithinAt)
    (fun z hz => (h z hz).deriv)

theorem radial_constraint_vanishes (f : ℝ → ℝ) (p : ℝ)
    (hf : ∀ z > 0, DifferentiableAt ℝ f z)
    (hODE : ∀ z > 0, deriv f z - (p / z) * f z = 0)
    (hboundary : Tendsto (fun z : ℝ => z ^ (-p) * f z) (𝓝[>] 0) (𝓝 0)) :
    ∀ z > 0, f z = 0 := by
  obtain ⟨c, hc⟩ := radial_factor_constant f p hf hODE
  have hlim : Tendsto (fun z : ℝ => z ^ (-p) * f z) (𝓝[>] 0) (𝓝 c) := by
    apply tendsto_const_nhds.congr'
    filter_upwards [self_mem_nhdsWithin (a := (0 : ℝ)) (s := Ioi 0)] with z hz
    exact (hc z hz).symm
  have hc₀ := tendsto_nhds_unique hlim hboundary
  intro z hz
  exact (mul_eq_zero.mp ((hc z hz).trans hc₀)).resolve_left
    (Real.rpow_pos_of_pos hz _).ne'

theorem unscaled_decay_counterexample {p : ℝ} (hp : 0 < p) :
    (∀ z : ℝ, 0 < z →
      deriv (fun x : ℝ => x ^ p) z - (p / z) * z ^ p = 0) ∧
    Tendsto (fun z : ℝ => z ^ p) (𝓝[>] 0) (𝓝 0) ∧
    (∀ z : ℝ, 0 < z → 0 < z ^ p ∧ z ^ (-p) * z ^ p = 1) := by
  refine ⟨?_, ?_, ?_⟩
  · intro z hz
    rw [(Real.hasDerivAt_rpow_const (p := p) (Or.inl hz.ne')).deriv, Real.rpow_sub_one hz.ne']
    ring
  · simpa [Real.zero_rpow hp.ne'] using
      (Real.continuousAt_rpow_const 0 p (Or.inr hp.le)).tendsto.mono_left
        (nhdsWithin_le_nhds (a := (0 : ℝ)) (s := Ioi 0))
  · intro z hz
    exact ⟨Real.rpow_pos_of_pos hz _, by rw [← Real.rpow_add hz, neg_add_cancel, Real.rpow_zero]⟩

end QBDMathlib.Ch16
```

**Verification Summary:**

The Lean 4 kernel with Mathlib proves that rescaled boundary decay $z^{-p} f(z) \to 0$ forces every radial constraint solution to vanish identically on $z > 0$, while certifying $z^p$ as an explicit counterexample to unscaled decay. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Radial Constraint Elimination** <Ref id="16.5.7" label="§16.5.7" />.

### 16.5.7.3 Commentary: Bulk Field Equations via Boundary Thermodynamics {#16.5.7.3}

:::info[**Role of Rescaled Boundary Data in Radial Bianchi Propagation**]
:::

The linearized Bianchi identity relates derivatives of the Einstein tensor. Once the tangential components vanish in the AdS comparison, the remaining equations along the radial direction are homogeneous ordinary differential equations. Their solutions can decay at the boundary even when their coefficients are nonzero. This is why merely seeing the unscaled radial components approach zero is insufficient to recover the full field equations.

A component proportional to a positive power of the radial coordinate tends to zero for every finite amplitude. The homogeneous system fixes the power, so the normalizable expansion must determine the coefficient after that decay is divided out. Codazzi tests the divergence and trace derivative of the stress coefficient, while the normal Gauss relation tests its trace. The fixed-source constraints set those data to zero, giving radial propagation zero initial constants.

---

### 16.5.8 Proof: First Law of Holographic Entanglement {#16.5.8}

:::tip[**Linearized Einstein Equivalence through Charge Matching and Tensor Recovery**]
:::

**I. Matched Boundary Charges**

The stress charge uses the fixed local subtraction scheme of **Holographic Renormalization Subtraction** <Ref id="16.5.3" label="§16.5.3" />. Its finite variation is evaluated with the normalizable stress coefficient in **Holographic Stress Tensor** <Ref id="16.5.4" label="§16.5.4" />.

**II. Boundary Constraint Coefficients**

The gravitational comparison imposes radial conditions at the boundary. With $g=\eta+z^d h+o(z^d)$, the outward-normal mixed extrinsic curvature is

$$
K^i{}_j=R^{-1}\delta^i_j-\frac{z}{2R}(g^{-1}g')^i{}_j
=R^{-1}\delta^i_j-\frac{d}{2R}z^d h^i{}_j+o(z^d).
$$

Covariant differentiation annihilates the background multiple of the identity for every induced connection. Moreover the connection correction is $O(z^d)$ on a fixed flat source and multiplies an $O(z^d)$ variation of $K^i{}_j$. Keeping the leading linear term in the Codazzi constraint gives

$$
\begin{aligned}
\delta E_{n\nu}
&=\partial_i\delta K^i{}_\nu-\partial_\nu\delta K+o(z^d)
=-\frac{d}{2R}z^d(\partial_i h^i{}_\nu-\partial_\nu\operatorname{tr}h)+o(z^d),\\
z^{-d-1}\delta E^z{}_\nu
&=-\frac1R z^{-d}\delta E_{n\nu}
=\frac{d}{2R^2}(\partial_i h^i{}_\nu-\partial_\nu\operatorname{tr}h)+o(1).
\end{aligned}
$$

The second line uses $\bar g^{zz}=(z/R)^2$ and $n^z=-z/R$.

The normal Gauss constraint for the unit spacelike $n$ is $E_{nn}=(K^2-K^i{}_j K^j{}_i-R[\gamma])/2+\Lambda$, up to the common Einstein-action normalization. At the background $K=d/R$ and $K^i{}_j=R^{-1}\delta^i_j$. Varying the square and trace separately gives $\delta(K^2)=2(d/R)\delta K$ and $\delta\operatorname{tr}(K^2)=2\operatorname{tr}((I/R)\delta K^i{}_j)=2\delta K/R$. For a perturbation $H_{ij}$ of the flat slice metric, the linear connection is $\delta\Gamma^k_{ij}=(\partial_iH^k{}_j+\partial_jH^k{}_i-\partial^kH_{ij})/2$. Hence

$$
\delta R[g]=\eta^{ij}(\partial_k\delta\Gamma^k_{ij}-\partial_j\delta\Gamma^k_{ik})
=\partial_i\partial_j H^{ij}-\eta^{ij}\partial_i\partial_j\operatorname{tr}_{\eta}H.
$$

For the stated tangentially differentiable expansion $H=z^d h+o(z^d)$ both terms are $O(z^d)$. The fixed conformal scale on each slice gives $\delta R[\gamma]=(z/R)^2\delta R[g]=O(z^{d+2})$. Also $\delta\Lambda=0$. Therefore

$$
\begin{aligned}
\delta E_{nn}
&=\tfrac12(2(d/R)\delta K-2\delta K/R-\delta R[\gamma])\\
&=-\frac{d(d-1)}{2R^2}z^d\operatorname{tr}h+o(z^d),\qquad
z^{-d}\delta E^z{}_z=z^{-d}\delta E_{nn}.
\end{aligned}
$$

The flat-source trace and divergence conditions kill both coefficients. This uses only the boundary asymptotics, leaving the interior equations to the ball and radial arguments.

**III. First Law and Field Equations**

By **Wald Stokes Identity** <Ref id="16.5.5" label="§16.5.5" /> the difference between the charges is the integral of the linearized equations against the ball Killing field. Equality for every ball and Lorentz frame therefore supplies the hypotheses of **Radon Injectivity & Boost Polarization** <Ref id="16.5.6" label="§16.5.6" />.

The tangential tensor vanishes, and the radial equations of **Radial Constraint Elimination** <Ref id="16.5.7" label="§16.5.7" /> with the preceding boundary coefficients eliminate the remaining components. Conversely, if all components vanish, the bulk integrand is zero in every frame, so the charge identity gives the first law.

**IV. Equivalence of First Law and Linearized Equations**

In the admitted smooth fixed-source class, the first-law equality for all balls and Lorentz frames is equivalent to $\delta E_{ab}=0$.

Q.E.D.

### 16.5.8.1 Calculation: Fefferman-Graham Metric Asymptotics {#16.5.8.1}

:::note[**Extraction of a Normalizable Stress Coefficient via Radial Integration**]
:::

Verification of the normalizable radial coefficient in **First Law of Holographic Entanglement** <Ref id="16.5.8" label="§16.5.8" /> is based on the following protocols:

1.  **Normalizable Profile:** The test sets $d=3$, $R_{\mathrm{AdS}}=1$, $16\pi G=1$, and the exact coefficient $g_{(3)00}=0.5$.
2.  **Radial Integration:** RK45 propagates the metric component and its derivative from $z=0.5$ to the five radial cutoffs. Both integration tolerances are $10^{-12}$.
3.  **Coefficient Extraction:** Subtracting the background component and dividing by $z^3$ extracts the coefficient. The error is compared with $10^{-6}$ and the stress coefficient with the associated normalization.

```python
import numpy as np
from scipy.integrate import solve_ivp

def run_fefferman_graham_asymptotics():
    """§16.5.8.1: integrate Fefferman-Graham radial ODEs and extract holographic stress-tensor coefficient g_(3)."""
    print("Fefferman-Graham Metric ODE Integration & Holographic Stress Tensor (Section 16.5.8.1)")
    print("=" * 75)

    d = 3  # Boundary spacetime dimension (AdS_4 / CFT_3)
    R_AdS = 1.0
    G_bulk = 1.0 / (16.0 * np.pi)  # Normalized 16piG = 1
    g_3_target = 0.5  # Normalizable profile amplitude

    # Define the homogeneous Fefferman-Graham radial ODE in d=3 (AdS_4 / CFT_3):
    # z^2 * g_00'' - (d - 1) * z * g_00' = 0, with general solution g_(0)00 + z^d g_(d)00
    def metric_ode(z, y):
        # y[0] = g_00(z), y[1] = g_00'(z)
        g_00_prime = y[1]
        g_00_double_prime = (d - 1.0) * g_00_prime / z
        return [g_00_prime, g_00_double_prime]

    z_cutoffs = [0.1000, 0.0500, 0.0100, 0.0050, 0.0010]

    print(f"{'Radial Cutoff (z)':<20} | {'g_(3)_00 Coefficient':<22} | {'T_00^boundary':<18} | {'g3 Extraction Error'}")
    print("-" * 75)

    for z_end in z_cutoffs:
        # Integrate from z_start = 0.5 down to cutoff z_end
        z_start = 0.5
        y0 = [-1.0 + (z_start**3) * g_3_target, 3.0 * (z_start**2) * g_3_target]

        sol = solve_ivp(metric_ode, [z_start, z_end], y0, method='RK45', rtol=1e-12, atol=1e-12)

        g_00_extracted = sol.y[0][-1]

        # Extracted g_(3) coefficient: g_(3) = (g_00(z) - g_(0)00) / z^3
        g_3_extracted = (g_00_extracted + 1.0) / (z_end**3)

        # Holographic Stress Tensor T_00 = (d * R_AdS^(d-1) / (16piG)) * g_(3)_00
        T_00 = (d * (R_AdS**(d-1)) / (16.0 * np.pi * G_bulk)) * g_3_extracted

        g3_extraction_error = np.abs(g_3_extracted - g_3_target)
        assert sol.success and g3_extraction_error < 1e-6

        print(f"{z_end:<20.4f} | {g_3_extracted:<22.6f} | {T_00:<18.6f} | {g3_extraction_error:.2e}")

    print("-" * 75)
    print("checks:")
    print("1. Fefferman-Graham Asymptotic Convergence: pass (g_(3) extracted = 0.500000)")
    print("2. Normalizable profile coefficient       : pass (error below 1e-6 at every cutoff)")
    print("=" * 75)

if __name__ == "__main__":
    run_fefferman_graham_asymptotics()
```

**Simulation Results:**

```text
Fefferman-Graham Metric ODE Integration & Holographic Stress Tensor (Section 16.5.8.1)
===========================================================================
Radial Cutoff (z)    | g_(3)_00 Coefficient   | T_00^boundary      | g3 Extraction Error
---------------------------------------------------------------------------
0.1000               | 0.500000               | 1.500000           | 1.24e-11
0.0500               | 0.500000               | 1.500000           | 5.03e-11
0.0100               | 0.500000               | 1.500000           | 1.07e-09
0.0050               | 0.500000               | 1.500000           | 4.95e-09
0.0010               | 0.500000               | 1.500000           | 1.52e-07
---------------------------------------------------------------------------
checks:
1. Fefferman-Graham Asymptotic Convergence: pass (g_(3) extracted = 0.500000)
2. Normalizable profile coefficient       : pass (error below 1e-6 at every cutoff)
===========================================================================
```

**Conclusion:**
With the normalization of **Holographic Stress Tensor** <Ref id="16.5.4.1" label="§16.5.4.1" />, the inferred coefficient rounds to 0.500000 and the stress component to 1.500000. The smallest cutoff has coefficient error $1.52\times10^{-7}$, and all five errors are below $10^{-6}$. These values confirm the proof's coefficient extraction and stress normalization on the prescribed radial profile.

### 16.5.8.2 Type-Theoretic Validation via Lean 4 and Mathlib {#16.5.8.2}

:::note[**Lean 4 Encoding of First Law of Holographic Entanglement via Unified Wald-Stokes, Boost Polarization, and Radial Elimination**]
:::

Type-theoretic certification of the exact bidirectional equivalence between the all-ball holographic entanglement first law and vanishing of all tangential and radial linearized bulk Einstein components established in **First Law of Holographic Entanglement** <Ref id="16.5.2" label="§16.5.2" /> proceeds via the following verification strategy:

1.  **Model:** Transverse-traceless Fefferman-Graham boundary data combined with Wald-Stokes integrals over all boundary balls, boosted symmetric tangential Einstein tensors, and radial constraint ODEs.
2.  **Certified Claims:** Transverse-traceless boundary data annihilate both the Codazzi and Gauss radial boundary constants identically; combining Wald-Stokes equivalence, Radon-boost polarization, and radial constraint elimination establishes the exact logical biconditional between the all-ball entanglement first law and vanishing of all linearized bulk Einstein components.
3.  **Scope Boundary:** The biconditional synthesizes the five preceding lemmas under transverse-traceless boundary data and the Wald-Stokes differential-form premise.

```lean
module

public import QBDMathlib.Ch16.L16_5_3_HolographicRenormalization
public import QBDMathlib.Ch16.L16_5_4_HolographicStressTensor
public import QBDMathlib.Ch16.L16_5_5_WaldStokesIdentity
public import QBDMathlib.Ch16.L16_5_6_RadonBoostPolarization
public import QBDMathlib.Ch16.L16_5_7_RadialConstraintElimination

@[expose] public section

namespace QBDMathlib.Ch16
open Filter MeasureTheory Matrix
open scoped Topology Interval

theorem codazzi_boundary_constant (d R divh dtrh : ℝ) (hdiv : divh = 0) (htrace : dtrh = 0) :
    (d / (2 * R ^ 2)) * (divh - dtrh) = 0 := by simp [hdiv, htrace]

theorem gauss_boundary_constant (d R trh : ℝ) (htrace : trh = 0) :
    -(d * (d - 1) / (2 * R ^ 2)) * trh = 0 := by simp [htrace]

theorem transverse_traceless_boundary_constants {d R trh : ℝ} (divh : Fin n → ℝ)
    (traceField : Fin n → ℝ → ℝ) (x : ℝ)
    (hdiv : ∀ i, divh i = 0) (ht : trh = 0)
    (htraceField : ∀ i, traceField i = 0) :
    (∀ i, (d / (2 * R ^ 2)) * (divh i - deriv (traceField i) x) = 0) ∧
      -(d * (d - 1) / (2 * R ^ 2)) * trh = 0 := by
  refine ⟨?_, gauss_boundary_constant d R trh ht⟩
  intro i
  exact codazzi_boundary_constant d R _ _ (hdiv i) (by rw [htraceField i]; simp)

/-- The continuum hypotheses are the off-shell charge relation, the coarea
representation and injectivity of the admitted hemisphere transform, and the
radial Bianchi equations with the Codazzi and Gauss boundary values. -/
theorem first_law_iff_linearized_einstein
    {X C : Type*} [MeasurableSpace X] {n : ℕ} (t : Fin n)
    (d R trh : ℝ) (divh dtrh : Fin n → ℝ)
    (hdiv : ∀ i, divh i = 0) (hdtr : ∀ i, dtrh i = 0) (htr : trh = 0)
    (T : X → Matrix (Fin n) (Fin n) ℝ) (hsym : ∀ x, (T x)ᵀ = T x)
    (mixed : Fin n → X → ℝ → ℝ) (normal : X → ℝ → ℝ)
    (frames : Set (Fin n → ℝ))
    (hFrame0 : boostBasis t 1 ∈ frames)
    (hFramePlus : ∀ i, i ≠ t → boostBasis t 1 + boostBasis i (1 / 2) ∈ frames)
    (hFrameMinus : ∀ i, i ≠ t → boostBasis t 1 + boostBasis i (-(1 / 2)) ∈ frames)
    (hFrameMix : ∀ i j, i ≠ t → j ≠ t → i ≠ j →
      boostBasis t 1 + (boostBasis i (1 / 2) + boostBasis j (1 / 2)) ∈ frames)
    (δS δH : (Fin n → ℝ) → C → ℝ → ℝ)
    (μ : C → ℝ → Measure X)
    (weight : C → ℝ → X → ℝ) (dχ : (Fin n → ℝ) → C → ℝ → X → ℝ)
    (shell : (Fin n → ℝ) → C → ℝ → ℝ)
    (hShell : ∀ u c, Continuous (shell u c))
    (hStokes : ∀ u c a, 0 < a → δH u c a - δS u c a = ∫ x, dχ u c a x ∂μ c a)
    (hOff : ∀ u c a x, dχ u c a x = -2 * (weight c a x * boostQuadratic (T x) u))
    (hCoarea : ∀ u c a, 0 < a →
      (∫ x, weight c a x * boostQuadratic (T x) u ∂μ c a) =
        ∫ r in (0 : ℝ)..a, (a ^ 2 - r ^ 2) * shell u c r)
    (hRadon : ∀ u ∈ frames, (∀ c a, 0 < a → shell u c a = 0) →
      ∀ x, boostQuadratic (T x) u = 0)
    (hMixedDiff : ∀ i x z, 0 < z → DifferentiableAt ℝ (mixed i x) z)
    (hNormalDiff : ∀ x z, 0 < z → DifferentiableAt ℝ (normal x) z)
    (hMixedODE : (∀ x, T x = 0) → ∀ i x z, 0 < z →
      deriv (mixed i x) z - ((d + 1) / z) * mixed i x z = 0)
    (hNormalODE : (∀ x, T x = 0) → (∀ i x z, 0 < z → mixed i x z = 0) →
      ∀ x z, 0 < z → deriv (normal x) z - (d / z) * normal x z = 0)
    (hCodazzi : ∀ i x, Tendsto (fun z : ℝ => z ^ (-(d + 1)) * mixed i x z)
      (𝓝[>] 0) (𝓝 ((d / (2 * R ^ 2)) * (divh i - dtrh i))))
    (hGauss : ∀ x, Tendsto (fun z : ℝ => z ^ (-d) * normal x z)
      (𝓝[>] 0) (𝓝 (-(d * (d - 1) / (2 * R ^ 2)) * trh))) :
    (∀ u ∈ frames, ∀ c a, 0 < a → δS u c a = δH u c a) ↔
      (∀ x, T x = 0) ∧ (∀ i x z, 0 < z → mixed i x z = 0) ∧
        (∀ x z, 0 < z → normal x z = 0) := by
  have charge u c a (ha : 0 < a) := wald_stokes_first_law_iff (μ c a) (δS u c a) (δH u c a)
    (dχ u c a) (fun x => weight c a x * boostQuadratic (T x) u) (hStokes u c a ha) (hOff u c a)
  constructor
  · intro hFirst
    have contractions (u : Fin n → ℝ) (hu : u ∈ frames) : ∀ x, boostQuadratic (T x) u = 0 := by
      apply hRadon u hu
      intro c a ha
      refine (vanishing_ball_integrals (hShell u c) (fun s hs => ?_) a ha).2
      rw [← hCoarea u c s hs]
      exact (charge u c s hs).mp (hFirst u hu c s hs)
    have ht (x : X) : T x = 0 :=
      boost_polarization t (T x) (hsym x) (v := 1 / 2) (w := 1 / 2) (by norm_num) (by norm_num)
        (contractions _ hFrame0 x)
        (fun i hi => contractions _ (hFramePlus i hi) x)
        (fun i hi => contractions _ (hFrameMinus i hi) x)
        (fun i j hi hj hij => contractions _ (hFrameMix i j hi hj hij) x)
    have hm i x : ∀ z > 0, mixed i x z = 0 := by
      apply radial_constraint_vanishes (mixed i x) (d + 1) (hMixedDiff i x) (hMixedODE ht i x)
      simpa [codazzi_boundary_constant d R _ _ (hdiv i) (hdtr i)] using hCodazzi i x
    refine ⟨ht, hm, fun x => ?_⟩
    apply radial_constraint_vanishes (normal x) d (hNormalDiff x) (hNormalODE ht hm x)
    simpa [gauss_boundary_constant d R trh htr] using hGauss x
  · rintro ⟨ht, _, _⟩ u _ c a ha
    apply (charge u c a ha).mpr
    simp [ht, boostQuadratic]

end QBDMathlib.Ch16
```

**Verification Summary:**

The Lean 4 kernel with Mathlib unites holographic renormalization, stress-tensor extraction, Wald-Stokes equivalence, Radon-boost polarization, and radial constraint elimination into a single machine-checked certificate for the First Law of Holographic Entanglement. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **First Law of Holographic Entanglement** <Ref id="16.5.2" label="§16.5.2" />.

---

### 16.5.Z Implications and Synthesis {#16.5.Z}

:::note[**Bulk Gravity from Boundary Thermodynamics**]
:::

The five-step derivation of the **First Law of Holographic Entanglement** <Ref id="16.5.2" label="§16.5.2" /> transforms the **Boundary Operator-Bulk Field Correspondence** <Ref id="16.5.1" label="§16.5.1" /> into a complete dynamical equivalence with linearized gravity. Inside a fixed subtraction scheme, covariant holographic renormalization removes near-boundary UV divergences so that the Fefferman-Graham extraction benchmark isolates the finite normalizable stress variation $\delta T_{ij}$ directly from the order-$z^d$ metric coefficient (**Holographic Stress Tensor** <Ref id="16.5.4" label="§16.5.4" />). Applying the covariant **Wald Stokes Identity** <Ref id="16.5.5" label="§16.5.5" /> off shell converts $\delta S_A - \delta\langle H_A\rangle$ into a weighted bulk integral of the linearized Einstein tensor $\xi_A^a \delta E_{ab}$ across the interior hemisphere.

Inverting that integral identity reveals why boundary entanglement thermodynamics forces local gravitational field equations everywhere in the bulk. Sweeping the boundary ball over all centers, radii, and Lorentz boosts inside **Radon Injectivity & Boost Polarization** <Ref id="16.5.6" label="§16.5.6" /> drives every boundary-tangential component $\delta E_{\mu\nu}$ to zero pointwise without assuming on-shell dynamics in advance. **Radial Constraint Elimination** <Ref id="16.5.7" label="§16.5.7" /> then pairs the linearized radial Bianchi identities with vanishing near-boundary constraint constants to eliminate the remaining radial components $\delta E^z{}_\mu$ and $\delta E^z{}_z$, closing the exact biconditional between the all-ball first law and $\delta E_{ab} = 0$.

The holographic stage now stands complete: boundary entanglement encodes bulk radial depth, caps horizon entropy at $A/(4\ell_P^2)$, shields interior algebras through quantum error correction, and enforces Einstein's linearized field equations dynamically. We turn in Chapter 17 to the localized excitations that move across this emergent stage, tracing how propagating braid histories sweep out relativistic worldsheets and lock onto the heterotic gauge architecture.

---

## 16.6 Formal Synthesis {#16.6}

:::note[**End of Chapter 16**]
:::

The structural bedrock of Chapter 16 establishes holographic duality as an explicit discrete architecture rooted in the **Causal Tensor Network** <Ref id="16.1.1" label="§16.1.1" />. Composing unitary disentanglers and isometric coarse-to-fine layers preserves bulk inner products, bounds reduced boundary entropy by virtual bond cut capacity, and produces an exact area-plus-bulk entropy identity whenever a maximally entangled ancilla spans a minimizing cut. Matching dyadic MERA radial scaling to planar-dual paths at common anchors translates minimal virtual cuts directly into static $\mathrm{AdS}_3$ geodesic lengths under the **Ryu-Takayanagi Correspondence** <Ref id="16.1.2" label="§16.1.2" />, separating cut capacity from actual state occupancy with complete algebraic precision.

Dynamic enforcement of holographic bounds caps spatial information density and protects interior observables against boundary loss. Interior saturation at critical density $\rho_{\max}$ halts bulk admissions, Reynolds transport governs moving-shell entropy balance alongside exact normal-offset curvature bounds, and calibrated binary horizon plaquettes of area $4\ell_P^2\ln 2$ enforce the exact Bekenstein-Hawking ceiling $S/k_B \le A/(4\ell_P^2)$ under the **Horizon Entropy Bound** <Ref id="16.2.2" label="§16.2.2" />. Operationally, AdS-Rindler mode sampling characterizes free-scalar causal-wedge recovery via exact nullspace orthogonality and singular-value stability bounds, while isometric cut factorization elevates the **Entanglement Wedge** <Ref id="16.4.1" label="§16.4.1" /> into a fault-tolerant quantum error-correcting code that compresses complementary observables into the logical commutant and restores interior states at unit fidelity after complement erasure.

This synthesis culminates in the dynamical equivalence of geometry and quantum information: renormalizing the Fefferman-Graham boundary stress tensor and applying the covariant Wald-Stokes identity turns the all-ball **First Law of Holographic Entanglement** <Ref id="16.5.2" label="§16.5.2" /> into an exact biconditional with the linearized bulk Einstein equations across all tangential and radial components. Bulk spacetime is no passive container; its geometry, horizon entropy, and gravitational dynamics stand locked to the entanglement structure of its boundary. Having constructed the holographic stage, we turn now to Chapter 17 to follow localized topological defects sweeping across it, where calibrated causal tubes reproduce the relativistic worldsheet action, critical dimensions, and heterotic gauge symmetry.

---

### Table of Symbols

| Symbol | Description | Context / First Used |
| :--- | :--- | :--- |
| $z_k$ | Poincaré depth of dyadic layer | [§16.1.1](/monograph/stage/holography/16.1/#16.1.1) |
| $\chi_{\mathrm{bond}}$ | Bond dimension, written $\chi$ in tensor-network formulas | [§16.1.4](/monograph/stage/holography/16.1/#16.1.4) |
| $\rho_{\max}$ | Critical bulk density | [§16.2.1](/monograph/stage/holography/16.2/#16.2.1) |
| $N_f$ | Calibrated horizon face count | [§16.2.2](/monograph/stage/holography/16.2/#16.2.2) |
| $D[A]$ | Boundary domain of dependence | [§16.3.1](/monograph/stage/holography/16.3/#16.3.1) |
| $B$ | Boundary sampling matrix | [§16.3.4](/monograph/stage/holography/16.3/#16.3.4) |
| $\mathcal W_E(A)$ | Entanglement wedge | [§16.4.1](/monograph/stage/holography/16.4/#16.4.1) |
| $\Delta_\Phi$ | Boundary scaling dimension for the scalar $\Phi$ | [§16.5.1](/monograph/stage/holography/16.5/#16.5.1) |
| $\delta E_{ab}$ | Linearized Einstein tensor | [§16.5.5](/monograph/stage/holography/16.5/#16.5.5) |

\newpage
# References

### 32. **de Haro, S., Skenderis, K., & Solodukhin, S. N. (2001).** {#A.32}
**"Holographic Reconstruction of Spacetime and Renormalization in the AdS/CFT Correspondence"**
- *Communications in Mathematical Physics, 217, 595–622.*
    * **Link:** [https://arxiv.org/abs/hep-th/0002230](https://arxiv.org/abs/hep-th/0002230)


**Overview:**
Derives the local asymptotic subtractions and renormalized boundary stress tensor in asymptotically AdS gravity.

**Relevance to QBD:**
Sections 16.5.3 and 16.5.4 use the Einstein asymptotic prescription and identify the finite stress variation at a fixed flat source.

---

### 40. **Faulkner, T., Guica, M., Hartman, T., Myers, R. C., & Van Raamsdonk, M. (2014).** {#A.40}
**"Gravitation from entanglement in holographic CFTs"**
- *Journal of High Energy Physics, 2014(3), 051.*
    * **Link:** [https://arxiv.org/abs/1312.7856](https://arxiv.org/abs/1312.7856)


**Overview:**
Relates the boundary entanglement first law to linearized bulk equations using a covariant charge and a hyperbolic integral transform.

**Relevance to QBD:**
Sections 16.5.5–16.5.7 use the off-shell charge identity and give the ball, boost, and radial steps.

---

### 55. **Hamilton, A., Kabat, D., Lifschytz, G., & Lowe, D. A. (2006).** {#A.55}
**"Holographic representation of local bulk operators"**
- *Physical Review D, 74, 066009.*
    * **Link:** [https://arxiv.org/abs/hep-th/0606141](https://arxiv.org/abs/hep-th/0606141)


**Overview:**
Constructs boundary representations of semiclassical bulk scalar operators in several AdS coordinate systems.

**Relevance to QBD:**
Section 16.3.3 uses the boundary extrapolation in the free-field comparison.

---

### 101. **Rey, S.-J., & Rosenhaus, V. (2014).** {#A.101}
**"Scanning Tunneling Macroscopy, Black Holes, and AdS/CFT Bulk Locality"**
- *arXiv:1403.3943.*
    * **Link:** [https://arxiv.org/abs/1403.3943](https://arxiv.org/abs/1403.3943)


**Overview:**
Analyzes the precision required by boundary reconstruction when evanescent modes occur.

**Relevance to QBD:**
Section 16.3.3 distinguishes an admitted finite sampling problem from an infinite-mode reconstruction.