# Chapter 17: Boundary Prediction & Recovery (Decoding)

**Abstract**

Chapter 17 establishes the non-perturbative geometric convergence of localized topological braid defects into emergent relativistic strings within the QBD framework. This synchronization addresses the structural pathology of the dimensional and dynamical mismatch between discrete, relational network updates and continuous, one-dimensional extended filaments. The trajectory of a propagating braid is formalized as a three-dimensional causal tube or topological cobordism that maps in the continuum limit to a smooth two-dimensional worldsheet embedded within a four-dimensional Lorentzian manifold. By analyzing the computational and thermodynamic cost of sequential graph updates, the minimization of informational action is proven to be isomorphic to the minimization of worldsheet area under the Nambu-Goto action. This formulation derives the string tension from the fundamental energy cost per active edge rewrite. Localized flux confinement constraints force the topological charge to collimate into narrow channels, reproducing the linear potential of quantum chromodynamics. Furthermore, compactification of the dual energy storage mechanisms maps momentum and winding modes onto reciprocal target geometries, revealing that string theory emerges as the definitive low-energy effective field theory of discrete graph processing networks.

---

# Chapter 17: Boundary Prediction & Recovery (Decoding)

After an accepted graph update fires, what can a boundary observer actually predict and recover? Take one marked triangle on a finite network, place a single relay qubit entangled with an external reference at the interior node, and fix a boundary region across a cut. Each deletion reduces the minimum enabled cut by one lane. After a tick with several possible outcomes, the mean cut can shrink even as the entropy of the region grows. How can a smaller enabled cut accompany greater regional entropy?

That apparent paradox comes from treating four distinct quantities as interchangeable: accepted graph transition probabilities, relative quantum phases between branches, installed bond capacity and observed von Neumann entropy. A classical transition table fixes basis-state populations without selecting a unique quantum channel or fixing cross-branch coherence. A realized deletion removes one crossing Bell pair and moves the relay qubit. The uncertainty over which graph label results contributes to the entropy before conditioning on any outcome.

We resolve these distinctions across three finite-dimensional stages: prediction, recovery and stability. First, we lift accepted graph transitions to isometric quantum channels with history records, classify exactly when transition data force output populations and grouped evolutions, and derive conservation for central observables with predictable rates under a fixed Hamiltonian. A separate example exhibits incompatible central offsets on overlapping cuts. Next, we build the marked-triangle separator and protected relay encoder to track how a moving cut transfers logical access between complementary boundary regions. Finally, we bound decoded trace-norm error under code leakage and compute the exact first-tick entropy balance, separating fine tag entropy, crossing-pair drops and logical relay shifts without assuming a continuum limit.

:::tip[Preconditions and Goals]
* Characterize isometric quantum lifts of finite graph transition tables with explicit history records.
* Determine when transition tables force future fine and grouped populations across all compatible channels.
* Derive conservation under predictable central rates and construct incompatible offsets on two cuts.
* Track how a moving enabled separator transfers reference-entangled relay recovery across complementary regions.
* Establish decoded trace-norm error bounds under leakage and separate first-tick entropy shifts.
:::

---

## 17.1 Quantum Records of Graph Updates {#17.1}

A discrete graph update rule gives a finite row-stochastic table $P$ mapping legal input snapshots to accepted successor snapshots. To track quantum data riding on the network, we must lift that classical table to an isometric map $W$ acting on snapshots, protected data $D$ and a history register $H$. When two distinct input snapshots can reach the same successor, their branches meet in the output space. What exact conditions on the branch operators $B_{yg}$ guarantee that $W$ is an isometry reproducing every transition probability $P_{gy}$ independently of the quantum data state?

Treating history records as an informal bookkeeping device hides two sharp distinctions. First, making history vectors pairwise orthogonal across distinct input-event pairs is sufficient for isometry, yet it is not necessary whenever opposite amplitudes cancel across two shared successors. Second, who holds the history register changes what an observer can see: a readable branch flag lets a decoder invert a known branch unitary. Discarding a record that distinguishes logical basis states can erase their relative phase without changing any basis transition probability.

We characterize compatibility directly on a declared finite input layer by reducing isometry to summed input Gram blocks and transition calibration to diagonal successor effects. Because expectations on all data rays determine a Hermitian operator uniquely, exact calibration forces each diagonal effect to be proportional to the data identity. Every finite row-stochastic table then admits a concrete compatible lift with orthogonal event records and identity data action, while a separate spectator factor supplies no physical embedding of a braid on its own.

---

### 17.1.1 Definition: Graph Update Records {#17.1.1}

:::tip[**Graph Update Records via Successor Maps and History Vectors**]
:::

**Graph update records** are history registers attached to the accepted events of a finite graph update. Let $G$ index the legal input snapshots and $Y$ the successor labels. A snapshot $g$ assigns each edge a nonnegative integer height or marks it inactive. Its accepted set $\Xi_g$ may depend on the entire snapshot. Each $\xi\in\Xi_g$ has a successor $y(g,\xi)$, a complex amplitude $a_{g\xi}$ and a linear action

$$
A_{g\xi}:D\longrightarrow D\otimes H
$$

on the protected data space $D$ with history space $H$. An action may attach a history vector to transformed data or entangle the two factors. Events with the same successor contribute coherently to one branch. The branch maps and assembled update are

$$
\begin{aligned}
B_{yg}&=\sum_{\substack{\xi\in\Xi_g\\ y(g,\xi)=y}}a_{g\xi} A_{g\xi},\\
W(\lvert g\rangle\otimes\lvert\psi\rangle)
&=\sum_{y\in Y}\lvert y\rangle\otimes B_{yg}\lvert\psi\rangle .
\end{aligned}
$$

The holder specifies whether the observer retains $H$ or the environment holds it. In the latter case the observer sees $\operatorname{Tr}_H(W\rho W^\dagger)$ on the successor and data registers.

Let $P$ be a row-stochastic table with entries $P_{gy}\ge 0$ and $\sum_y P_{gy}=1$. Compatibility means that $W$ is isometric on the legal input space and that every unit data vector gives the prescribed successor probability,

$$
W^\dagger W=I,\qquad
\lVert B_{yg}\lvert\psi\rangle\rVert^2=P_{gy}
\quad(\lVert\psi\rVert=1).
$$

The input effect for reading $y$ is $W^\dagger(\lvert y\rangle\langle y\rvert\otimes I_{D\otimes H})W$.

**Lean 4 (`QBDMathlib.Ch17.BranchCompatibilityDefs`):**

```lean
structure Table (G Y : Type*) [Fintype Y] where
  p : G → Y → ℝ
  nonneg : ∀ g y, 0 ≤ p g y
  row : ∀ g, ∑ y, p g y = 1

inductive Holder where
  | retained
  | environment

structure Layer (G Y Edge Ξ : Type*) where
  height : G → Edge → Option ℕ
  accepted : G → Finset Ξ
  next : G → Ξ → Y

structure Events (G Y Edge Ξ D H : Type*) extends Layer G Y Edge Ξ where
  holder : Holder
  amp : G → Ξ → ℂ
  action : G → Ξ → Matrix (D × H) D ℂ

abbrev Branches (G Y D H : Type*) := Y → G → Matrix (D × H) D ℂ

def Events.branches [DecidableEq Y] (e : Events G Y Edge Ξ D H) : Branches G Y D H :=
  fun y g => ∑ ξ ∈ e.accepted g, if e.next g ξ = y then e.amp g ξ • e.action g ξ else 0

def assembled (B : Branches G Y D H) : Matrix (Y × D × H) (G × D) ℂ :=
  fun out x => B out.1 x.1 out.2 x.2

def inputBlock (M : Op (G × D)) (g' g : G) : Op D :=
  M.submatrix (Prod.mk g') (Prod.mk g)

def successorProjection [DecidableEq Y] [DecidableEq D] [DecidableEq H] (y : Y) :
    Op (Y × D × H) := diagonal fun out => if out.1 = y then 1 else 0

def effect [DecidableEq Y] [DecidableEq D] [DecidableEq H]
    (B : Branches G Y D H) (y : Y) : Op (G × D) :=
  (assembled B)ᴴ * successorProjection y * assembled B

def probability [DecidableEq D] (B : Branches G Y D H) (g : G) (y : Y)
    (ψ : EuclideanSpace ℂ D) : ℝ := ‖(B y g).toEuclideanLin ψ‖ ^ 2

def Compatible [DecidableEq G] [DecidableEq D] (P : Table G Y) (B : Branches G Y D H) :=
  (assembled B)ᴴ * assembled B = 1 ∧
  ∀ g y ψ, ‖ψ‖ = 1 → probability B g y ψ = P.p g y

def forgetHistory (M : Op (Y × D × H)) : Op (Y × D) :=
  fun a b => ∑ h, M (a.1,a.2,h) (b.1,b.2,h)
```

### 17.1.1.1 Commentary: Scope of Graph Update Records {#17.1.1.1}

:::info[**Physical Meaning of Graph Update Records through Successor Maps and History Vectors**]
:::

Graph update records separate a finite row-stochastic transition table $P$ on legal input snapshots $G$ from the coherent isometric dilation $W$ that implements it on a protected data space $D$ and a history register $H$. All accepted events $\xi \in \Xi_g$ leading to the same successor $y$ are summed coherently into one branch map $B_{yg}$ before assembling $W$, allowing quantum interference among distinct microscopic paths that share an endpoint.

Compatibility imposes two simultaneous physical constraints on this assembly: $W$ must act isometrically across the entire legal input layer, and every unit data state $\psi \in D$ must reproduce the prescribed probability $P_{gy}$ without biasing the graph transition. Naming the holder of $H$ keeps explicit whether an observer has access to the full coherent history record or only to the reduced state $\operatorname{Tr}_H(W \rho W^\dagger)$ left when the environment retains $H$.

---

### 17.1.2 Theorem: Compatible Isometric Lift {#17.1.2}

:::info[**Compatibility of a Graph Update via Summed Gram Blocks and Individual Successor Weights**]
:::

Let $G$ be the declared finite layer of legal input snapshots, $Y$ a finite successor set, $P=(P_{gy})$ a row-stochastic table and $B_{yg}:D\to D\otimes H$ linear branches on finite-dimensional complex data and history spaces, with all accepted contributions to the same successor summed coherently before assembly (**Graph Update Records** <Ref id="17.1.1" label="§17.1.1" />),

$$
W:\mathbb C^G\otimes D\longrightarrow\mathbb C^Y\otimes D\otimes H,\qquad
W(\lvert g\rangle\otimes\psi)=\sum_{y\in Y}\lvert y\rangle\otimes B_{yg}\psi .
$$

Then $W$ is an isometry on this layer with $\lVert B_{yg}\psi\rVert^2=P_{gy}$ for every $g,y$ and every unit vector $\psi\in D$ if and only if both identities hold,

$$
\begin{aligned}
\sum_{y\in Y}B_{yg'}^\dagger B_{yg}&=\delta_{g'g}I_D
&& (g',g\in G),\\
B_{yg}^\dagger B_{yg}&=P_{gy}I_D
&& (g\in G,\ y\in Y).
\end{aligned}
$$

Moreover, every such table admits a compatible lift with a sufficiently large history space, formal successor events and identity action on the data.

### 17.1.2.1 Commentary: Argument Outline {#17.1.2.1}

:::tip[**Structure of the Compatible Isometric Lift Argument via Gram and Effect Identities**]
:::

The proof proceeds by construction, characterizing isometry and transition calibration through summed Gram blocks and unit-vector expectations before realizing any prescribed row-stochastic table with orthogonal event records.

```text
• 17.1.2 Theorem Compatible Isometric Lift  [by construction]
│
├── 17.1.3 Lemma: Input Gram Blocks
│   ├── 17.1.3.1 Proof: Input Gram Blocks
│   ├── 17.1.3.2 Validation: Lean 4 and Mathlib
│   └── 17.1.3.3 Commentary: Interference between Histories
│
├── 17.1.4 Lemma: Successor Effect
│   ├── 17.1.4.1 Proof: Successor Effect
│   ├── 17.1.4.2 Validation: Lean 4 and Mathlib
│   └── 17.1.4.3 Commentary: Data Dependence of a Transition
│
├── 17.1.5 Lemma: Hermitian Determination
│   ├── 17.1.5.1 Proof: Hermitian Determination
│   ├── 17.1.5.2 Validation: Lean 4 and Mathlib
│   └── 17.1.5.3 Commentary: Scope of the Ray Test
│
└── 17.1.6 Proof: Compatible Isometric Lift
    ├── 17.1.6.1 Example: Cancellation across Shared Successors
    └── 17.1.6.2 Validation: Lean 4 and Mathlib
```

---

### 17.1.3 Lemma: Input Gram Blocks {#17.1.3}

:::info[**Isometry of the Assembled Update from Summed Gram Blocks**]
:::

Let $G$ be any set of input labels, $Y$ a finite successor set and $D,H$ finite-dimensional complex Hilbert spaces, with arbitrary linear branches $B_{yg}:D\to D\otimes H$ assembled into the matrix $W$ by

$$
W(\lvert g\rangle\otimes\lvert\psi\rangle)
=\sum_{y\in Y}\lvert y\rangle\otimes B_{yg}\lvert\psi\rangle .
$$

Then the isometry identity $W^\dagger W=I$ holds if and only if the input Gram blocks satisfy

$$
\sum_{y\in Y}B_{yg'}^\dagger B_{yg}=\delta_{g'g}I_D
\qquad(g',g\in G).
$$

### 17.1.3.1 Proof: Input Gram Blocks {#17.1.3.1}

:::tip[**Gram Test by Contraction of the Output Indices**]
:::

**I. Entries of an Input Gram Block**

Fix input labels $g',g$ and let $[M]_{g'g}$ denote the block with entries $M_{(g',i),(g,j)}$ in an orthonormal data basis. The output coordinates specify a successor $y$, a data index $a$ and a history index $h$ (**Graph Update Records** <Ref id="17.1.1" label="§17.1.1" />). The assembly rule gives $W_{(y,a,h),(g,j)}=(B_{yg})_{(a,h),j}$. Hence

$$
\begin{aligned}
([W^\dagger W]_{g'g})_{ij}
&=\sum_{y,a,h}\overline{W_{(y,a,h),(g',i)}}\,W_{(y,a,h),(g,j)}\\
&=\sum_{y\in Y}\sum_{a,h}
\overline{(B_{yg'})_{(a,h),i}}\,(B_{yg})_{(a,h),j}\\
&=\sum_{y\in Y}(B_{yg'}^\dagger B_{yg})_{ij}.
\end{aligned}
$$

Only a successor common to both columns can contribute. The three sums are finite, and $g',g$ remain fixed.

**II. Necessary Diagonal and Mixed Blocks**

The isometry condition on the legal inputs is $W^\dagger W=I$ (**Graph Update Records** <Ref id="17.1.1" label="§17.1.1" />). Under this condition the block calculation yields

$$
\begin{aligned}
\left(\sum_y B_{yg'}^\dagger B_{yg}\right)_{ij}
&=I_{(g',i),(g,j)}=\delta_{g'g}\delta_{ij},\\
\sum_y B_{yg'}^\dagger B_{yg}
&=\begin{cases}
I_D & g'=g,\\
0 & g'\ne g .
\end{cases}
\end{aligned}
$$

**III. Sufficiency of the Block Identities**

Conversely, assume the stated branch sums for every input pair. For arbitrary row and column indices the calculation in part I gives

$$
(W^\dagger W)_{(g',i),(g,j)}
=(\delta_{g'g}I_D)_{ij}
=\delta_{g'g}\delta_{ij}
=I_{(g',i),(g,j)} .
$$

Equality of all entries establishes $W^\dagger W=I$.

Q.E.D.

### 17.1.3.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.1.3.2}

:::note[**Lean 4 Encoding of Input Gram Blocks via Successor-Summed Block Products**]
:::

Type-theoretic certification of the input-block Gram decomposition and isometric equivalence established in **Input Gram Blocks** <Ref id="17.1.3" label="§17.1.3" /> proceeds via the following verification strategy:

1.  **Model:** The finite graph-update branch family $B_{yg}:D\to D\otimes H$, assembled linear operator $W$, and input-labeled matrix blocks from **Graph Update Records** <Ref id="17.1.1" label="§17.1.1" />.
2.  **Certified Claims:** The certified lemma proves that the $(g',g)$ input block of $W^\dagger W$ equals $\sum_{y\in Y} B_{yg'}^\dagger B_{yg}$ and that the global isometry identity $W^\dagger W = I$ holds if and only if these summed branch Gram blocks equal $\delta_{g'g} I_D$ for all input snapshots $g', g \in G$.
3.  **Scope Boundary:** The block-decomposition theorem requires finite successor, data, and history index types $Y$, $D$, and $H$ without assuming finiteness or decidable equality on the legal input index type $G$; the equivalence with the global isometry identity adds decidable equality on $G$ and $D$. Neither theorem invokes a transition table $P$, successor probabilities, or event-level amplitudes from the graph-update record model, which enter in later steps. Infinite-dimensional Hilbert spaces, continuous spectra, and successor-specific probability checks lie outside this finite-matrix certificate.

```lean
module

public import QBDMathlib.Ch17.BranchCompatibilityDefs

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix
open scoped InnerProductSpace ComplexOrder
noncomputable section

variable {G Y D H : Type*} [Fintype Y] [Fintype D] [Fintype H]

theorem input_gram_blocks (B : Branches G Y D H) (g' g : G) :
    inputBlock ((assembled B)ᴴ * assembled B) g' g = ∑ y, (B y g')ᴴ * B y g := by
  ext i j
  simp only [inputBlock, submatrix_apply, Matrix.sum_apply, Matrix.mul_apply,
    Fintype.sum_prod_type, conjTranspose_apply, assembled]

theorem assembled_isometry_iff [DecidableEq G] [DecidableEq D] (B : Branches G Y D H) :
    (assembled B)ᴴ * assembled B = 1 ↔ GramLaw B := by
  have δ (g' g : G) : inputBlock (1 : Op (G × D)) g' g =
      if g' = g then 1 else 0 := by
    ext i j
    by_cases h : g' = g <;> simp [inputBlock, Matrix.one_apply, h]
  constructor
  · intro hw g' g
    rw [← input_gram_blocks, hw, δ]
  · intro hb
    ext ⟨g',i⟩ ⟨g,j⟩
    exact congrArg (fun M : Op D => M i j)
      ((input_gram_blocks B g' g).trans ((hb g' g).trans (δ g' g).symm))

end
end QBDMathlib.Ch17
```

**Verification Summary:**

The input-block Gram operator of the assembled update splits directly into a sum of branch Gram products over all shared successors, so global isometry reduces to an exact blockwise cancellation condition across input pairs. This equivalence governs total probability conservation and orthogonality of input histories without yet constraining individual successor probabilities. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Input Gram Blocks** <Ref id="17.1.3" label="§17.1.3" />.

### 17.1.3.3 Commentary: Interference between Histories {#17.1.3.3}

:::info[**Cancellation across Successors without Pairwise Orthogonal Records**]
:::

Isometry of the assembled update $W$ reduces to the block condition $\sum_{y \in Y} B_{yg'}^\dagger B_{yg} = \delta_{g'g} I_D$ across all input pairs $g', g \in G$. Because the sum runs over every successor $y \in Y$, preserving inner products between distinct inputs requires only that their total overlap across all outgoing branches vanish, rather than forcing each individual branch product $B_{yg'}^\dagger B_{yg}$ to vanish on its own.

Physically, distinct input snapshots can therefore transition into shared successors with nonorthogonal history records, provided their branch overlaps cancel across the different successors. For branches satisfying $B_{yg}^\dagger B_{yg}=P_{gy}I_D$ on the full protected data space, attaching mutually orthogonal records to the pairs $(g, y)$ suffices to enforce isometry. The cancellation condition also permits a different realization. Two inputs can have equal overlaps in magnitude at two shared successors, with opposite signs that cancel only when both successors enter the comparison.

---

### 17.1.4 Lemma: Successor Effect {#17.1.4}

:::info[**Successor Weights as Quadratic Forms on Input Blocks**]
:::

For any family of linear branches $B_{yg}:D\to D\otimes H$ on finite-dimensional complex spaces, indexed by arbitrary inputs $g\in G$ and finitely many successors $y\in Y$, let $W$ have blocks $W_{yg}=B_{yg}$ and define

$$
\Pi_y=\lvert y\rangle\langle y\rvert\otimes I_{D\otimes H},
\qquad E_y=W^\dagger\Pi_y W .
$$

Then for all $g',g\in G$ and $\psi\in D$ the compressed successor operator satisfies

$$
[E_y]_{g'g}=B_{yg'}^\dagger B_{yg},\qquad
\langle [E_y]_{gg}\psi,\psi\rangle=\lVert B_{yg}\psi\rVert^2.
$$

### 17.1.4.1 Proof: Successor Effect {#17.1.4.1}

:::tip[**Individual Effects by Selection of a Single Successor**]
:::

**I. Projection onto the Chosen Successor**

The successor readout projects the label register and leaves the data and history factors unchanged (**Graph Update Records** <Ref id="17.1.1" label="§17.1.1" />). Its $(t,s)$ block is $\delta_{ty}\delta_{sy}I_{D\otimes H}$. Thus

$$
[\Pi_y W]_{tg}=\sum_{s\in Y}\delta_{ty}\delta_{sy} B_{sg}
=\delta_{ty}B_{yg}.
$$

**II. Compression to an Input Pair**

The input Gram calculation contracts equal output labels (**Input Gram Blocks** <Ref id="17.1.3" label="§17.1.3" />). Inserting the projected column on the right yields

$$
\begin{aligned}
[E_y]_{g'g}
&=\sum_{t\in Y}B_{tg'}^\dagger[\Pi_y W]_{tg}\\
&=\sum_{t\in Y}\delta_{ty}B_{tg'}^\dagger B_{yg}
=B_{yg'}^\dagger B_{yg}.
\end{aligned}
$$

In particular $[E_y]_{gg}=B_{yg}^\dagger B_{yg}$.

**III. Weight of an Arbitrary Data Vector**

With the inner product conjugate-linear in the first argument, the adjoint identity yields

$$
\begin{aligned}
\langle [E_y]_{gg}\psi,\psi\rangle
&=\langle B_{yg}^\dagger B_{yg}\psi,\psi\rangle\\
&=\langle B_{yg}\psi,B_{yg}\psi\rangle
=\lVert B_{yg}\psi\rVert^2 .
\end{aligned}
$$

This nonnegative weight is defined for every $\psi$, including zero. When $W$ is isometric and $\lVert\psi\rVert=1$, the diagonal Gram identity gives

$$
\sum_{y\in Y}\lVert B_{yg}\psi\rVert^2
=\left\langle\left(\sum_y B_{yg}^\dagger B_{yg}\right)\psi,\psi\right\rangle
=\langle\psi,\psi\rangle=1 .
$$

In that setting the weights are the successor probabilities.

Q.E.D.

### 17.1.4.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.1.4.2}

:::note[**Lean 4 Encoding of Successor Effect via Projected Block Compression**]
:::

Type-theoretic certification of the compressed successor effect and Born-rule expectation identity established in **Successor Effect** <Ref id="17.1.4" label="§17.1.4" /> proceeds via the following verification strategy:

1.  **Model:** The branch maps $B_{yg}$, assembled operator $W$, diagonal successor projection $\lvert y\rangle\langle y\rvert\otimes I_{D\otimes H}$, compressed input effect $W^\dagger(\lvert y\rangle\langle y\rvert\otimes I_{D\otimes H})W$, and squared-norm branch probability $\lVert B_{yg}\lvert\psi\rangle\rVert^2$ from **Graph Update Records** <Ref id="17.1.1" label="§17.1.1" />.
2.  **Certified Claims:** The certified lemma establishes that the $(g',g)$ input block of the successor effect equals $B_{yg'}^\dagger B_{yg}$, specializes the diagonal block at $g'=g$ to $B_{yg}^\dagger B_{yg}$, proves that the complex inner product $\langle (B_{yg}^\dagger B_{yg})\psi, \psi\rangle$ equals $\lVert B_{yg}\psi\rVert^2$ for every data vector $\psi$, and equates this expectation with the diagonal successor-effect expectation.
3.  **Scope Boundary:** The block-compression and effect-expectation exports require finite index types and decidable equality on $Y$, $D$, and $H$, with an arbitrary input snapshot type $G$; the direct branch Born-rule identity drops both finiteness and decidable equality on $Y$. None of the exported theorems requires $W$ to be isometric, restricts $\psi$ to unit vectors, or introduces a stochastic table $P$. Determining an operator from its expectations on unit rays and verifying table compatibility lie outside this certificate.

```lean
module

public import QBDMathlib.Ch17.BranchCompatibilityDefs

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix
open scoped InnerProductSpace ComplexOrder
noncomputable section

variable {G Y D H : Type*} [Fintype Y] [Fintype D] [Fintype H]
  [DecidableEq Y] [DecidableEq D] [DecidableEq H]

theorem effect_block (B : Branches G Y D H) (y : Y) (g' g : G) :
    inputBlock (effect B y) g' g = (B y g')ᴴ * B y g := by
  ext i j
  rw [inputBlock, submatrix_apply, effect, Matrix.mul_apply, Fintype.sum_prod_type]
  simp only [successorProjection, Matrix.mul_diagonal]
  rw [Finset.sum_eq_single y]
  · simp [assembled, Matrix.mul_apply]
  · intro t _ ht
    simp [ht]
  · simp

theorem successor_effect (B : Branches G Y D H) (y : Y) (g : G) :
    inputBlock (effect B y) g g = (B y g)ᴴ * B y g :=
  effect_block B y g g

omit [DecidableEq Y] [Fintype Y] in
theorem branch_born (B : Branches G Y D H) (g : G) (y : Y) (ψ : EuclideanSpace ℂ D) :
    ⟪((B y g)ᴴ * B y g).toEuclideanLin ψ, ψ⟫_ℂ = (probability B g y ψ : ℂ) := by
  have he : ((B y g)ᴴ * B y g).toEuclideanLin =
      (B y g)ᴴ.toEuclideanLin ∘ₗ (B y g).toEuclideanLin :=
    Matrix.toLpLin_mul 2 2 2 _ _
  rw [he, LinearMap.comp_apply, Matrix.toEuclideanLin_conjTranspose_eq_adjoint,
    LinearMap.adjoint_inner_left, inner_self_eq_norm_sq_to_K, probability, Complex.ofReal_pow]
  rfl

theorem effect_probability (B : Branches G Y D H) (g : G) (y : Y)
    (ψ : EuclideanSpace ℂ D) :
    ⟪(inputBlock (effect B y) g g).toEuclideanLin ψ, ψ⟫_ℂ =
      (probability B g y ψ : ℂ) := by
  rw [successor_effect, branch_born]

end
end QBDMathlib.Ch17
```

**Verification Summary:**

Compressing the successor projection through the assembled update isolates the single-successor Gram operator $B_{yg}^\dagger B_{yg}$ on each diagonal input block, whose expectation on any data vector reproduces the squared-norm transition probability. The identity holds for arbitrary branch families and unnormalized data vectors without assuming global isometry or a prescribed transition table. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Successor Effect** <Ref id="17.1.4" label="§17.1.4" />.

### 17.1.4.3 Commentary: Data Dependence of a Transition {#17.1.4.3}

:::info[**Successor Probabilities as Expectations on Protected Inputs**]
:::

Pulling the successor projection $\Pi_y = \lvert y\rangle\langle y\rvert \otimes I_{D \otimes H}$ back through the update $W$ yields the input effect $E_y = W^\dagger \Pi_y W$, whose diagonal input block $[E_y]_{gg} = B_{yg}^\dagger B_{yg}$ acts directly on the protected data space $D$ while off-diagonal blocks $[E_y]_{g'g} = B_{yg'}^\dagger B_{yg}$ capture cross-input overlaps. For any unit vector $\psi \in D$, the quadratic expectation $\langle [E_y]_{gg}\psi, \psi\rangle$ equals the exact branch probability $\lVert B_{yg}\psi\rVert^2$ for transitioning from snapshot $g$ to successor $y$.

Expressing transition probabilities as expectations of a Hermitian operator on $D$ clarifies how an update can accidentally measure or couple to protected quantum data. A nonscalar diagonal block gives different probabilities on data states in different eigenspaces, so repeated graph observations can reveal information about the data. A scalar block with the wrong coefficient fails a different test. It gives every data state the same probability, but that probability disagrees with the prescribed entry $P_{gy}$.

---

### 17.1.5 Lemma: Hermitian Determination {#17.1.5}

:::info[**Uniqueness of a Hermitian Operator from Unit-Vector Expectations**]
:::

Suppose $A$ and $B$ are Hermitian operators on a finite-dimensional complex Hilbert space $D$ and their real expectations agree on unit vectors,

$$
\operatorname{Re}\langle Ax,x\rangle=\operatorname{Re}\langle Bx,x\rangle
\qquad(x\in D,\ \lVert x\rVert=1).
$$

Then $A$ is equal to $B$.

### 17.1.5.1 Proof: Hermitian Determination {#17.1.5.1}

:::tip[**Extension by Homogeneity and Complex Polarization**]
:::

**I. Reality of the Unit-Vector Tests**

Graph update compatibility tests every unit data vector (**Graph Update Records** <Ref id="17.1.1" label="§17.1.1" />). The successor weight is an expectation of the Hermitian block $B_{yg}^\dagger B_{yg}$ (**Successor Effect** <Ref id="17.1.4" label="§17.1.4" />). For the general Hermitian pair, take the inner product conjugate-linear in its first argument. Let $C=A-B$ and define $q(x)=\langle Cx,x\rangle$. Since $C^\dagger=C$,

$$
\overline{q(x)}=\langle x,Cx\rangle
=\langle C^\dagger x,x\rangle=q(x).
$$

Thus $q(x)$ is real, and for each unit vector the hypothesis gives

$$
q(x)=\operatorname{Re}q(x)
=\operatorname{Re}\langle Ax,x\rangle-\operatorname{Re}\langle Bx,x\rangle=0 .
$$

**II. Extension to All Data Vectors**

Linearity gives $C\,0=0$, so $q(0)=0$. For $x\ne0$ let $r=\lVert x\rVert$ and $u=x/r$, so $r>0$ and $\lVert u\rVert=1$. Scaling both arguments yields

$$
q(x)=\langle C(ru),ru\rangle
=\overline r\,r\langle Cu,u\rangle=r^2 q(u)=0 .
$$

**III. Recovery of the Complex Mixed Term**

For arbitrary $x,y\in D$ let $z=\langle Cx,y\rangle$. Hermiticity gives $\langle Cy,x\rangle=\langle y,Cx\rangle=\overline z$. For $a\in\mathbb C$, expansion in the two arguments yields

$$
\begin{aligned}
q(x+ay)
&=\langle Cx+a\,C y,x+ay\rangle\\
&=q(x)+a z+\overline a\,\overline z+|a|^2 q(y).
\end{aligned}
$$

Subtracting the tests with $a=1,-1$ and then those with $a=\mathrm{i},-\mathrm{i}$ gives

$$
\begin{aligned}
0&=q(x+y)-q(x-y)=2(z+\overline z)=4\operatorname{Re}z,\\
0&=q(x+\mathrm{i}y)-q(x-\mathrm{i}y)
=2\mathrm{i}(z-\overline z)=-4\operatorname{Im}z .
\end{aligned}
$$

Thus $\langle Cx,y\rangle=0$ for every pair $x,y$.

**IV. Vanishing of the Operator Difference**

Taking $y=Cx$ yields $\lVert Cx\rVert^2=\langle Cx,Cx\rangle=0$ for every $x$. Hence $Cx=0$ throughout $D$, so $A=B$.

Q.E.D.

### 17.1.5.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.1.5.2}

:::note[**Lean 4 Encoding of Hermitian Determination via Complex Polarization**]
:::

Type-theoretic certification of the operator equality from unit-ray expectations established in **Hermitian Determination** <Ref id="17.1.5" label="§17.1.5" /> proceeds via the following verification strategy:

1.  **Model:** Complex square matrices on a finite data index type $D$ acting as linear operators on the complex Euclidean space $\mathbb C^D$, following the operator conventions of **Graph Update Records** <Ref id="17.1.1" label="§17.1.1" />.
2.  **Certified Claims:** The certified lemma proves that two Hermitian matrices on $\mathbb C^D$ are equal whenever the real parts of their complex inner-product expectations $\langle Ax, x\rangle$ and $\langle Bx, x\rangle$ agree on every unit vector $x\in\mathbb C^D$, passing from unit rays to all vectors by homogeneity and then to full matrix equality by complex polarization.
3.  **Scope Boundary:** The exported theorem requires only a finite index type $D$ with decidable equality and two Hermitian operators $A$ and $B$ on $\mathbb C^D$. The result depends on working over the complex field $\mathbb C$ (where polarization recovers any linear operator from its diagonal quadratic form) and assumes agreement across all unit vectors rather than only computational basis vectors. Non-Hermitian operators, real Hilbert spaces, and infinite-dimensional bounded operators lie outside this certificate.

```lean
module

public import QBDMathlib.Ch17.BranchCompatibilityDefs

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix
open scoped InnerProductSpace ComplexOrder
noncomputable section

variable {D : Type*} [Fintype D] [DecidableEq D]

private theorem ray_extension (A B : Op D)
    (h : ∀ x : EuclideanSpace ℂ D, ‖x‖ = 1 →
      ⟪A.toEuclideanLin x, x⟫_ℂ = ⟪B.toEuclideanLin x, x⟫_ℂ)
    (x : EuclideanSpace ℂ D) : ⟪A.toEuclideanLin x, x⟫_ℂ = ⟪B.toEuclideanLin x, x⟫_ℂ := by
  by_cases hx : x = 0
  · simp [hx]
  have hn := h _ (NormedSpace.norm_normalize hx)
  have hs : (‖x‖ : ℂ) • NormedSpace.normalize x = x := by
    rw [Complex.coe_smul, NormedSpace.norm_smul_normalize]
  conv_lhs => rw [← hs, map_smul, inner_smul_left, inner_smul_right, hn]
  conv_rhs => rw [← hs, map_smul, inner_smul_left, inner_smul_right]

theorem hermitian_determination {A B : Op D} (ha : A.IsHermitian) (hb : B.IsHermitian)
    (h : ∀ x : EuclideanSpace ℂ D, ‖x‖ = 1 →
      (⟪A.toEuclideanLin x, x⟫_ℂ).re = (⟪B.toEuclideanLin x, x⟫_ℂ).re) :
    A = B := by
  have realPart (M : Op D) (hm : M.IsHermitian) (x : EuclideanSpace ℂ D) :
      (⟪M.toEuclideanLin x, x⟫_ℂ).im = 0 := by
    have hs := Matrix.isSymmetric_toEuclideanLin_iff.mpr hm
    rw [hs x x]
    exact hs.im_inner_self_apply x
  have eq := ray_extension A B (fun x hx =>
    Complex.ext (h x hx) ((realPart A ha x).trans (realPart B hb x).symm))
  apply Matrix.toEuclideanLin.injective
  apply LinearMap.ext
  intro y
  apply ext_inner_right ℂ
  intro x
  rw [inner_map_polarization, inner_map_polarization B.toEuclideanLin]
  simp only [eq]

end
end QBDMathlib.Ch17
```

**Verification Summary:**

Two Hermitian operators on a finite-dimensional complex space coincide whenever their expectation values agree on every normalized state vector. The determination fails if tested only on computational basis vectors or over the real field without symmetry, and it does not address unbounded operators. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Hermitian Determination** <Ref id="17.1.5" label="§17.1.5" />.

### 17.1.5.3 Commentary: Scope of the Ray Test {#17.1.5.3}

:::info[**Information Lost by Testing Only Basis Inputs**]
:::

A Hermitian operator on a finite-dimensional complex Hilbert space is uniquely determined once its real expectation values are known on every unit vector $x \in D$. Testing only the vectors of one fixed orthonormal basis determines the diagonal matrix entries of $A - B$ while leaving every off-diagonal entry completely invisible, so two distinct Hermitian operators can match identically on all basis preparations yet produce different expectations on coherent superpositions.

In calibrating a graph update, requiring $\lVert B_{yg}\psi\rVert^2 = P_{gy}$ across all unit data rays $\psi \in D$ is therefore strictly stronger than checking basis states alone. An off-diagonal coupling can remain hidden on every basis input. Superpositions of two basis vectors with relative phases zero and $\pi/2$ test its real and imaginary parts separately. A single choice of phase can miss a coupling that the other choice reveals.

---

### 17.1.6 Proof: Compatible Isometric Lift {#17.1.6}

:::tip[**Isometry and Calibration from Gram Blocks and Unit-Vector Expectations**]
:::

**I. Isometry on the Declared Layer**

For any $g',g\in G$, orthogonality of the successor basis contracts the two successor sums to one (**Input Gram Blocks** <Ref id="17.1.3" label="§17.1.3" />),

$$
\begin{aligned}
[W^\dagger W]_{g'g}
&=\sum_{y',y}\langle y'\mid y\rangle B_{y'g'}^\dagger B_{yg}\\
&=\sum_y B_{yg'}^\dagger B_{yg}.
\end{aligned}
$$

The identity on $\mathbb C^G\otimes D$ has blocks $\delta_{g'g}I_D$. Equality of all these blocks is equivalent to $W^\dagger W=I$. In particular, for distinct inputs only the sum of the overlaps at shared successors must vanish.

**II. Necessity of the Individual Weights**

Assume compatibility. Part I establishes the summed Gram law. For a fixed successor $y$, let $\Pi_y=\lvert y\rangle\langle y\rvert\otimes I_{D\otimes H}$ and $E_y=W^\dagger\Pi_yW$. Projection onto this single successor yields the input blocks and their quadratic weights (**Successor Effect** <Ref id="17.1.4" label="§17.1.4" />),

$$
[E_y]_{g'g}=B_{yg'}^\dagger B_{yg},\qquad
\langle [E_y]_{gg}\psi,\psi\rangle=\lVert B_{yg}\psi\rVert^2 .
$$

For every unit $\psi$ the prescribed probability implies

$$
\operatorname{Re}\langle [E_y]_{gg}\psi,\psi\rangle
=P_{gy}=P_{gy}\lVert\psi\rVert^2
=\operatorname{Re}\langle P_{gy}I_D\psi,\psi\rangle .
$$

The first operator is positive semidefinite since it is $B_{yg}^\dagger B_{yg}$, and the second is Hermitian since $P_{gy}$ is real. Equality on all unit vectors therefore establishes $B_{yg}^\dagger B_{yg}=P_{gy}I_D$ (**Hermitian Determination** <Ref id="17.1.5" label="§17.1.5" />).

**III. Sufficiency and the One-Dimensional Case**

Conversely, assume both identities. The Gram law implies isometry by part I, and for each unit data vector the individual weight law yields

$$
\lVert\Pi_y W(\lvert g\rangle\otimes\psi)\rVert^2
=\lVert B_{yg}\psi\rVert^2
=\langle P_{gy}I_D\psi,\psi\rangle
=P_{gy}.
$$

This establishes compatibility. Summing the weight law over $y$ recovers the diagonal Gram blocks since $\sum_y P_{gy}=1$. The off-diagonal blocks still require the tests in part I.

For $D=\mathbb C$, let $b_{yg}=B_{yg}1\in H$. The two laws reduce to

$$
\sum_y b_{yg'}^\dagger b_{yg}=\delta_{g'g},\qquad
[E_y]_{gg}=b_{yg}^\dagger b_{yg}=P_{gy}.
$$

The matrix with columns $b_{yg}$ at fixed $y$ has Gram matrix $E_y$, so $E_y\succeq0$ and $\sum_y E_y=I_G$. For a channel $\Phi$ from the input labels to the successors, define $F_y$ by $(F_y)_{ji}=[\Phi(\lvert i\rangle\langle j\rvert)]_{yy}$. Expansion in matrix units yields

$$
[\Phi(\rho)]_{yy}
=\sum_{i,j}\rho_{ij}[\Phi(\lvert i\rangle\langle j\rvert)]_{yy}
=\sum_{i,j}\rho_{ij}(F_y)_{ji}
=\operatorname{Tr}(\rho F_y).
$$

For $\rho=\lvert g\rangle\langle g\rvert$ the trace is $(F_y)_{gg}$, so calibration fixes the diagonal. For $\Phi(\rho)=\operatorname{Tr}_H(W\rho W^\dagger)$ the same matrix unit yields $(F_y)_{ji}=b_{yj}^\dagger b_{yi}=(E_y)_{ji}$.

**IV. Orthogonal Records for Accepted Events**

Let $\Xi_{gy}=\{\xi\in\Xi_g:y(g,\xi)=y\}$. The coherent branch sum retains every pair of accepted preimages (**Graph Update Records** <Ref id="17.1.1" label="§17.1.1" />),

$$
B_{yg'}^\dagger B_{yg}
=\sum_{\xi'\in\Xi_{g'y}}\sum_{\xi\in\Xi_{gy}}
\overline{a_{g'\xi'}}a_{g\xi}\,A_{g'\xi'}^\dagger A_{g\xi}.
$$

For a sufficient construction assume $\sum_{\xi\in\Xi_g}|a_{g\xi}|^2=1$ for each $g$. Choose orthonormal records $\lvert g,\xi\rangle_H$ and impose the additional spectator action $A_{g\xi}\psi=\psi\otimes\lvert g,\xi\rangle_H$. Then

$$
\begin{aligned}
A_{g'\xi'}^\dagger A_{g\xi}
&=\langle g',\xi'\mid g,\xi\rangle I_D
=\delta_{g'g}\delta_{\xi'\xi}I_D,\\
B_{yg'}^\dagger B_{yg}
&=\delta_{g'g}\left(\sum_{\xi\in\Xi_{gy}}|a_{g\xi}|^2\right)I_D .
\end{aligned}
$$

Let $p_{gy}$ denote the sum in parentheses. The successor sets partition $\Xi_g$, so

$$
\sum_y p_{gy}
=\sum_y\sum_{\xi\in\Xi_{gy}}|a_{g\xi}|^2
=\sum_{\xi\in\Xi_g}|a_{g\xi}|^2=1.
$$

The construction satisfies both laws for its induced table $p$. It realizes the prescribed weights when $p_{gy}=P_{gy}$ for every pair. For a fixed snapshot independent of the data, the spectator action preserves any joint state of the data and an untouched reference. Indeed, up to reordering factors,

$$
W(\lvert g\rangle\otimes\psi)
=\left(\sum_{\xi\in\Xi_g}a_{g\xi}\lvert y(g,\xi)\rangle\otimes\lvert g,\xi\rangle_H\right)\otimes\psi .
$$

The parenthesized vector has squared norm $\sum_\xi |a_{g\xi}|^2=1$ and is independent of $\psi$. Tensoring the data identity with the reference identity therefore leaves every joint matrix entry unchanged. Compatibility alone fixes the successor probabilities and permits actions that change the data.

**V. Realization of a Prescribed Table**

For the table alone, take one formal event $\xi=y$ per successor at every $g$, including zero entries, with $a_{gy}=\sqrt{P_{gy}}$. Nonnegativity and row normalization yield

$$
p_{gy}=|\sqrt{P_{gy}}|^2=P_{gy},\qquad
\sum_y|a_{gy}|^2=\sum_y P_{gy}=1 .
$$

Part IV establishes existence for the table. For a given graph, the accepted events remain those of its declared layer. The holder designation leaves both operator identities unchanged. An observer who lacks $H$ receives the reduced output only after the operation $\rho\mapsto\operatorname{Tr}_H(W\rho W^\dagger)$.

Q.E.D.

### 17.1.6.1 Example: Cancellation across Shared Successors {#17.1.6.1}

:::tip[**Hadamard Cancellation and Phase Recovery with Accessible Records**]
:::

**I. Two Shared Successors**

For an illustrative layer take $G=Y=\{0,1\}$ and $P_{gy}=1/2$ throughout. These rows are assumed for the example. Let $J\psi=\psi\otimes\lvert h\rangle$ for one common unit history vector, so $J^\dagger J=I_D$. In successor-row and input-column order take

$$
(B_{yg})_{y,g}=\frac1{\sqrt2}
\begin{pmatrix}J&J\\ J&-J\end{pmatrix}.
$$

Here $D$ is the data space, $H$ holds the history and $B_{yg}$ is the branch from input $g$ to successor $y$. The assembled map $W$ stacks these branches in the successor basis.

Every weight is $J^\dagger J/2=I_D/2$, and both diagonal Gram sums are $I_D/2+I_D/2=I_D$. For the distinct inputs,

$$
B_{00}^\dagger B_{01}=\tfrac12 I_D,\qquad
B_{10}^\dagger B_{11}=-\tfrac12 I_D,\qquad
\sum_y B_{y0}^\dagger B_{y1}=0 .
$$

The opposite block is the adjoint of this zero sum. Both compatibility laws hold (**Compatible Isometric Lift** <Ref id="17.1.2" label="§17.1.2" />) although the histories coincide at each collision. For $\lvert+\rangle=(\lvert0\rangle+\lvert1\rangle)/\sqrt2$ the two amplitudes interfere,

$$
W(\lvert+\rangle\otimes\psi)
=\tfrac12\bigl[(1+1)\lvert0\rangle+(1-1)\lvert1\rangle\bigr]\otimes J\psi
=\lvert0\rangle\otimes J\psi .
$$

**II. Access to a Recorded Successor**

First test the sign in the lower right block. Replacing $-J$ by $J$ leaves every basis weight unchanged but makes the two columns identical. The input $(\lvert0\rangle-\lvert1\rangle)/\sqrt2$ then maps to zero. The weight test alone misses the failure of isometry.

Restore the minus sign and append a copy of the successor in orthogonal history states, replacing $J$ in row $y$ by $J_y\psi=\psi\otimes\lvert y\rangle_H$. Since $J_y^\dagger J_y=I_D$, all the products in part I are unchanged. For input $g=0$ and fixed unit data, the successor and history jointly occupy

$$
\lvert\Omega\rangle=\frac{\lvert0,0\rangle+\lvert1,1\rangle}{\sqrt2}.
$$

An observer holding both registers can subtract the successor from the record modulo two. The map $\lvert y,k\rangle\mapsto\lvert y,k\mathbin{\oplus}y\rangle$ sends $\lvert\Omega\rangle$ to $\lvert+\rangle\otimes\lvert0\rangle$. A test for $\lvert+\rangle$ then succeeds with certainty. An observer restricted to the successor and data must trace out the record (**Graph Update Records** <Ref id="17.1.1" label="§17.1.1" />). Suppressing the unchanged data factor,

$$
\operatorname{Tr}_H\lvert\Omega\rangle\langle\Omega\rvert
=\tfrac12\sum_{y,y'}\langle y'\mid y\rangle\lvert y\rangle\langle y'\rvert
=I_2/2,\qquad
\langle+\rvert(I_2/2)\lvert+\rangle=\tfrac12 .
$$

Both observers read the same probabilities $(1/2,1/2)$ in the successor basis.

**III. Common and Locally Correctable Data Actions**

Fix $g=0$ independently of a data qubit and a finite reference $F$ inaccessible to the decoder. Use the logical phase $T=\operatorname{diag}(1,\mathrm e^{\mathrm i\pi/4})$ as a control (**T-Gate** <Ref id="10.8.2" label="§10.8.2" />). The gate is an illustrative data action. The spectator construction supplies no physical embedding of a braid.

Keep the Hadamard coefficients of part I and replace $J$ throughout by the same data-to-history isometry in each trial. Its adjoint product remains $I_D$, so the graph probabilities remain fixed. The successor factors out as $\lvert+\rangle$ for the chosen graph input. Write an arbitrary pure reference and data state as $\lvert\Psi\rangle=\sum_{j=0}^1\lvert f_j\rangle_F\otimes\lvert j\rangle_D$, with $\sum_j\lVert f_j\rVert^2=1$. For a common action $J\psi=T\psi\otimes\lvert h\rangle$, application of $I_F\otimes T^\dagger$ restores $\lvert\Psi\rangle$ even if the history is unavailable.

For two equally weighted events per successor let $Z=\operatorname{diag}(1,-1)$ and take

$$
J\psi=\frac1{\sqrt2}\sum_{k=0}^1 Z^kT\psi\otimes\lvert k\rangle_H,\qquad
J^\dagger J=\tfrac12\sum_k T^\dagger Z^{2k}T=I_D .
$$

The observer with the local flag $k$ can distinguish the two corrections. A coherent correction controlled by $H$ yields

$$
\begin{aligned}
&\frac1{\sqrt2}\sum_{k=0}^1
(I_F\otimes T^\dagger Z^k Z^k T)\lvert\Psi\rangle\otimes\lvert k\rangle_H\\
&\qquad=\lvert\Psi\rangle\otimes\lvert+\rangle_H .
\end{aligned}
$$

Thus the corrected record is independent of the data. The successor alone carries no information about $k$. If $H$ is discarded first, a data operator $X$ undergoes

$$
X\longmapsto\tfrac12(T X T^\dagger+Z T X T^\dagger Z).
$$

In the data basis $(T X T^\dagger)_{01}=\mathrm e^{-\mathrm i\pi/4}X_{01}$ and $(Z T X T^\dagger Z)_{01}=-\mathrm e^{-\mathrm i\pi/4}X_{01}$. The diagonal entries are unchanged and both off-diagonal entries cancel. Thus the two inputs $\lvert\pm\rangle=(\lvert0\rangle\pm\lvert1\rangle)/\sqrt2$ yield the same $I_2/2$ for the observer without the flag.

**IV. A Logical Label in the Environment**

For a direct test of leakage let $J\lvert j\rangle=\mathrm e^{\mathrm i j\pi/4}\lvert j\rangle_D\otimes\lvert j\rangle_H$. The two images are orthonormal, so the same Gram and weight tests still pass. With $H$ traced out, the joint output on $F,D$ is

$$
\begin{aligned}
&\sum_{i,j=0}^1 \mathrm e^{\mathrm i(i-j)\pi/4}
\langle j\mid i\rangle_H\,
\lvert f_i\rangle\langle f_j\rvert\otimes\lvert i\rangle\langle j\rvert\\
&\qquad=\sum_{j=0}^1\lvert f_j\rangle\langle f_j\rvert\otimes\lvert j\rangle\langle j\rvert .
\end{aligned}
$$

For $\lvert f_j\rangle=\lvert j\rangle/\sqrt2$ the initial Bell state becomes the separable mixture $(\lvert00\rangle\langle00\rvert+\lvert11\rangle\langle11\rvert)/2$. A channel on the accessible registers acts separately on the two product terms and cannot restore entanglement with $F$.

The same failure is visible without a reference. The two orthogonal data inputs $\lvert+\rangle$ and $\lvert-\rangle$ leave identical accessible states after the record is lost. Any decoder must give the same output on both. In contrast, when the record is accessible, the controlled subtraction $\lvert j,k\rangle\mapsto\lvert j,k\oplus j\rangle$ clears it and $T^\dagger$ removes the remaining phase. The graph calibration is identical in both trials.

### 17.1.6.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.1.6.2}

:::note[**Lean 4 Encoding of Compatible Isometric Lift via Gram and Effect Criteria**]
:::

Type-theoretic certification of the algebraic compatibility criterion and explicit spectator lift established in **Compatible Isometric Lift** <Ref id="17.1.2" label="§17.1.2" /> proceeds via the following verification strategy:

1.  **Model:** The row-stochastic table $P$, graph-update event layers, branch families $B_{yg}$, compatibility predicate, and fine-label channel and effect interfaces from **Graph Update Records** <Ref id="17.1.1" label="§17.1.1" />.
2.  **Certified Claims:** The certified theorem proves that compatibility of a branch family (and of any coherent event sum) with a stochastic table $P$ is equivalent to the combined Gram law $\sum_y B_{yg'}^\dagger B_{yg} = \delta_{g'g} I_D$ and scalar weight law $B_{yg}^\dagger B_{yg} = P_{gy} I_D$. It further constructs a spectator record lift for any normalized event amplitudes and for any stochastic table $P$, and establishes the one-dimensional data specialization linking fine-label effects to positivity, completeness, channel calibration, and trace-form output populations.
3.  **Scope Boundary:** The main equivalence requires finite index types $Y$, $D$, and $H$ with decidable equality on $G$, $Y$, $D$, and $H$; the spectator and table-lift constructions additionally require finiteness of $G$ (and finite decidable event indices $\Xi$ for general event layers), while the fine-label effect properties specialize to a one-dimensional data space $D = \mathbf{1}$. Both holder settings (retained or environment) are packaged in the event structure without altering the isometric lift criterion, and tracing out the history register is not analyzed in this module. Continuous-time evolution, infinite graph spaces, and dynamical optimality of the spectator record lie outside this certificate.

```lean
module

public import QBDMathlib.Ch17.L17_1_3_InputGramBlocks
public import QBDMathlib.Ch17.L17_1_4_SuccessorEffect
public import QBDMathlib.Ch17.L17_1_5_HermitianDetermination

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix
open scoped InnerProductSpace ComplexOrder
noncomputable section

variable {G Y D H : Type*} [Fintype Y] [Fintype D] [Fintype H]
  [DecidableEq G] [DecidableEq Y] [DecidableEq D] [DecidableEq H]

private theorem scalar_ray (p : ℝ) (ψ : EuclideanSpace ℂ D) (hψ : ‖ψ‖ = 1) :
    ⟪((p : ℂ) • (1 : Op D)).toEuclideanLin ψ, ψ⟫_ℂ = (p : ℂ) := by
  have hi : (1 : Op D).toEuclideanLin = LinearMap.id := Matrix.toLpLin_one 2
  rw [map_smul, hi, LinearMap.smul_apply, LinearMap.id_apply, inner_smul_left,
    inner_self_eq_norm_sq_to_K, hψ]
  simp

theorem compatible_isometric_lift (P : Table G Y) (B : Branches G Y D H) :
    Compatible P B ↔ GramLaw B ∧ WeightLaw P B := by
  rw [Compatible, assembled_isometry_iff]
  apply and_congr_right
  intro _
  constructor
  · intro hp g y
    have hh : ((P.p g y : ℂ) • (1 : Op D)).IsHermitian := by
      simp [Matrix.IsHermitian]
    rw [← successor_effect]
    apply hermitian_determination _ hh
    · intro ψ hψ
      rw [effect_probability, hp g y ψ hψ, scalar_ray _ _ hψ]
    · rw [successor_effect]
      exact (posSemidef_conjTranspose_mul_self _).isHermitian
  · intro hw g y ψ hψ
    apply Complex.ofReal_injective
    rw [← effect_probability, successor_effect, hw g y, scalar_ray _ _ hψ]

/-- Apply the criterion to the coherent sum over all accepted preimages. -/
theorem event_compatibility {Edge Ξ : Type*} (P : Table G Y) (e : Events G Y Edge Ξ D H) :
    Compatible P e.branches ↔ GramLaw e.branches ∧ WeightLaw P e.branches :=
  compatible_isometric_lift P _

section Records

variable {Edge Ξ : Type*} [Fintype Ξ] [DecidableEq Ξ]
  (L : Layer G Y Edge Ξ) (a : G → Ξ → ℂ)

def eventMass (g : G) (y : Y) :=
  ∑ ξ ∈ L.accepted g, if L.next g ξ = y then Complex.normSq (a g ξ) else 0

def eventTable (hn : ∀ g, ∑ ξ ∈ L.accepted g, Complex.normSq (a g ξ) = 1) : Table G Y where
  p := eventMass L a
  nonneg g y := Finset.sum_nonneg fun ξ _ => by split <;> simp [Complex.normSq_nonneg]
  row g := by
    unfold eventMass
    rw [Finset.sum_comm]
    simpa using hn g

/-- Each accepted event copies its input and event labels to the record.
The data matrix is the identity independently of the probabilities. -/
def spectator (loc : Holder) : Events G Y Edge Ξ D (G × Ξ) where
  toLayer := L
  holder := loc
  amp := a
  action g ξ := fun out j => if out.2 = (g,ξ) then (1 : Op D) out.1 j else 0

omit [Fintype Y] [Fintype D] [Fintype Ξ] in
theorem spectator_entry (loc : Holder) (y : Y) (g t : G) (i j : D) (ξ : Ξ) :
    (spectator L a loc).branches y g (i,t,ξ) j =
      if t = g ∧ ξ ∈ L.accepted g ∧ L.next g ξ = y ∧ i = j then a g ξ else 0 := by
  unfold Events.branches
  rw [Matrix.sum_apply]
  have hs : (spectator (D := D) L a loc).accepted g = L.accepted g := rfl
  rw [hs]
  have eval (p : Prop) [Decidable p] (M N : Matrix (D × G × Ξ) D ℂ) :
      (if p then M else N) (i,t,ξ) j = if p then M (i,t,ξ) j else N (i,t,ξ) j := by
    split <;> rfl
  simp only [eval, Matrix.smul_apply, Matrix.zero_apply, smul_eq_mul]
  by_cases hx : ξ ∈ L.accepted g
  · rw [Finset.sum_eq_single_of_mem ξ hx]
    · by_cases hy : L.next g ξ = y <;> by_cases ht : t = g <;> by_cases hi : i = j <;>
        simp [spectator, ht, hy, hi, hx, Matrix.one_apply]
    · intro η _ hη
      split <;> simp [spectator, Ne.symm hη]
  · simp only [hx, false_and, and_false, ite_false]
    apply Finset.sum_eq_zero
    intro η hη
    have he : ξ ≠ η := by rintro rfl; exact hx hη
    split <;> simp [spectator, he]

variable [Fintype G]

omit [Fintype Y] in
theorem spectator_gram (loc : Holder) (y : Y) (g' g : G) :
    ((spectator (D := D) L a loc).branches y g')ᴴ *
      (spectator (D := D) L a loc).branches y g =
      if g' = g then (eventMass L a g y : ℂ) • (1 : Op D) else 0 := by
  ext i j
  rw [Matrix.mul_apply, Fintype.sum_prod_type]
  simp only [Fintype.sum_prod_type, conjTranspose_apply, spectator_entry]
  by_cases h : g' = g
  · subst g'
    rw [ite_eq_left rfl, Matrix.smul_apply, smul_eq_mul, Matrix.one_apply]
    rw [Finset.sum_eq_single i]
    · rw [Finset.sum_eq_single g]
      · by_cases he : i = j
        · subst j
          simp only [eventMass, Complex.ofReal_sum, ite_true, mul_one]
          refine (Finset.sum_subset (Finset.subset_univ (L.accepted g)) ?_).symm.trans ?_
          · intro ξ _ hn
            simp [hn]
          · apply Finset.sum_congr rfl
            intro ξ hξ
            by_cases hy : L.next g ξ = y <;>
              simp [hξ, hy, Complex.normSq_eq_conj_mul_self]
        · simp [he]
      · intro t _ ht
        simp [ht]
      · simp
    · intro k _ hk
      simp [hk]
    · simp
  · rw [ite_eq_right h, Matrix.zero_apply]
    apply Finset.sum_eq_zero
    intro k _
    apply Finset.sum_eq_zero
    intro t _
    by_cases he : t = g'
    · subst t; simp [h]
    · simp [he]

theorem spectator_compatible (loc : Holder)
    (hn : ∀ g, ∑ ξ ∈ L.accepted g, Complex.normSq (a g ξ) = 1) :
    Compatible (eventTable L a hn) (spectator (D := D) L a loc).branches := by
  rw [compatible_isometric_lift]
  constructor
  · intro g' g
    simp_rw [spectator_gram]
    by_cases he : g' = g
    · have hr : ∑ y, eventMass L a g y = 1 := (eventTable L a hn).row g
      simp [he, ← Finset.sum_smul, hr]
    · simp [he]
  · intro g y
    rw [spectator_gram, ite_eq_left rfl]
    rfl

end Records

/-- A table-only realization. Each successor is a formal event, including
zero-amplitude slots. This does not impose new events on a given graph. -/
def tableEvents {Edge : Type*} (P : Table G Y) (height : G → Edge → Option ℕ)
    (loc : Holder) : Events G Y Edge Y D (G × Y) :=
  spectator ⟨height, fun _ => Finset.univ, fun _ y => y⟩
    (fun g y => (Real.sqrt (P.p g y) : ℂ)) loc

theorem table_lift [Fintype G] {Edge : Type*} (P : Table G Y)
    (height : G → Edge → Option ℕ) (loc : Holder) :
    Compatible P (tableEvents (D := D) P height loc).branches := by
  let L : Layer G Y Edge Y := ⟨height, fun _ => Finset.univ, fun _ y => y⟩
  let a : G → Y → ℂ := fun g y => Real.sqrt (P.p g y)
  have ha (g : G) (y : Y) : Complex.normSq (a g y) = P.p g y := by
    simp [a, Complex.normSq_ofReal, Real.mul_self_sqrt (P.nonneg g y)]
  have hn (g : G) : ∑ y ∈ L.accepted g, Complex.normSq (a g y) = 1 := by
    simp [L, ha, P.row]
  have he (g : G) (y : Y) : (eventTable L a hn).p g y = P.p g y := by
    change eventMass L a g y = _
    simp [eventMass, L, ha]
  obtain ⟨hw, hp⟩ := spectator_compatible (D := D) L a loc hn
  exact ⟨hw, fun g y ψ hψ => (hp g y ψ hψ).trans (he g y)⟩

section Fine

/- Effects on the fine input labels when D has one basis vector. -/
omit [DecidableEq G] in
theorem fine_effect_iff (P : Table G Y) (B : Branches G Y Unit H) :
    WeightLaw P B ↔ ∀ g y, fineEffect B y g g = (P.p g y : ℂ) := by
  have he (g : G) (y : Y) : fineEffect B y g g = ((B y g)ᴴ * B y g) () () :=
    congrArg (fun M : Op Unit => M () ()) (successor_effect B y g)
  constructor
  · intro hw g y
    rw [he, hw]
    simp
  · intro hd g y
    ext ⟨⟩ ⟨⟩
    rw [← he, hd]
    simp

variable [Fintype G]

omit [DecidableEq Y] in
theorem channel_calibration_iff (P : Table G Y) (Φ : Channel G Y) :
    Calibrated P Φ ↔ ∀ g y, channelEffect Φ y g g = (P.p g y : ℂ) := Iff.rfl

omit [DecidableEq Y] in
theorem channel_population (Φ : Channel G Y) (ρ : Op G) (y : Y) :
    Φ.map ρ y y = (ρ * channelEffect Φ y).trace := by
  have expand : ρ = ∑ i, ∑ j, ρ i j • (Matrix.single i j 1 : Op G) := by
    ext a b
    simp [Matrix.sum_apply, Matrix.single_apply, ite_and]
  conv_lhs => rw [expand]
  simp only [map_sum, map_smul, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul,
    Matrix.trace, diag_apply, Matrix.mul_apply, channelEffect]

omit [DecidableEq G] [Fintype G] in
theorem fine_effect_positive (B : Branches G Y Unit H) (y : Y) :
    (fineEffect B y).PosSemidef := by
  let C : Matrix (Unit × H) G ℂ := fun i g => B y g i ()
  have he : fineEffect B y = Cᴴ * C := by
    ext i j
    exact congrArg (fun M : Op Unit => M () ()) (effect_block B y i j)
  rw [he]
  exact posSemidef_conjTranspose_mul_self _

omit [Fintype G] in
theorem fine_effect_complete (B : Branches G Y Unit H) (h : GramLaw B) :
    ∑ y, fineEffect B y = 1 := by
  ext i j
  rw [Matrix.sum_apply]
  have he (y : Y) : fineEffect B y i j = ((B y i)ᴴ * B y j) () () :=
    congrArg (fun M : Op Unit => M () ()) (effect_block B y i j)
  simp_rw [he]
  rw [← Matrix.sum_apply, h i j]
  by_cases hij : i = j
  · subst j; simp
  · simp [hij]

end Fine

end
end QBDMathlib.Ch17
```

**Verification Summary:**

A graph-update branch family forms a compatible isometric lift of a stochastic transition table if and only if its successor-summed Gram blocks give the identity on the input space and each diagonal successor block is the prescribed scalar multiple of the data identity, and every finite stochastic table admits at least one such lift via a spectator history record. This characterization certifies existence and algebraic equivalence for a single update step without selecting a minimal history register or analyzing observer decoherence after discarding the history. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Compatible Isometric Lift** <Ref id="17.1.2" label="§17.1.2" />.

---

### 17.1.Z Implications and Synthesis {#17.1.Z}

:::note[**Compatible Isometric Lift and Its Scope**]
:::

On a declared finite input layer, an isometric lift reproduces a row-stochastic transition table $P$ on every data state if and only if its summed input Gram blocks satisfy $\sum_y B_{yg'}^\dagger B_{yg} = \delta_{g'g} I_D$ and each individual successor effect satisfies $B_{yg}^\dagger B_{yg} = P_{gy} I_D$ (**Compatible Isometric Lift** <Ref id="17.1.2" label="§17.1.2" />). Expectations over all data rays determine each compressed Hermitian effect completely, so data-independent transition probabilities force every diagonal effect to be a scalar multiple of the identity (**Hermitian Determination** <Ref id="17.1.5" label="§17.1.5" />).

Every finite stochastic table admits at least one compatible lift by assigning orthogonal history vectors to input-event pairs and acting as the identity on the data space. Pairwise orthogonality of records is not necessary, however: in the Hadamard cancellation example, the overlap contributions from two shared successors cancel so that the summed Gram block still vanishes (**Input Gram Blocks** <Ref id="17.1.3" label="§17.1.3" />).

Protection of logical data entangled with an external reference depends on who holds the record register and how the branches act. A common data unitary or a branch unitary paired with a locally readable flag preserves full reference entanglement, whereas tracing out a record that distinguishes logical states removes relative phase even though every basis transition probability stays unchanged. A spectator factor alone carries no physical braid embedding and does not fix which compatible lift nature selects.

Exhibiting one compatible lift leaves open how much different lifts can disagree when calibrated to the same table $P$. Given only the accepted transition probabilities on basis snapshots, when do all compatible quantum channels predict the exact same output populations on every input density?

---

## 17.10 Formal Synthesis {#17.10}

:::note[**End of Chapter 17**]
:::

Chapter 17 separates what accepted graph transition probabilities determine by themselves from what requires additional coherent, algebraic or geometric prescriptions. Lifting a finite row-stochastic table to an isometric channel with history records fixes summed input Gram blocks and scalar successor effects without selecting a unique microscopic lift or forcing pairwise record orthogonality (**Compatible Isometric Lift** <Ref id="17.1.2" label="§17.1.2" />). All calibrated channels agree on every input's fine output populations if and only if distinct rows share at most one positive column (**Population Determinacy** <Ref id="17.2.2" label="§17.2.2" />). For memoryless iteration, grouped prediction instead requires each pair of rows to share outputs in at most one group and the grouped row sums to agree within every input group. Passing from diagonal populations to a full accessible subalgebra shows that local predictability of a central observable's initial autonomous rate forces exact conservation across all times.

Two distinct finite encoders then isolate incompatible cut offsets from moving-cut transfer, leakage stability and entropy balance. A standalone four-site flagged isometry achieves complementary recovery across two overlapping cuts whose central entropy offsets fail to commute, showing that complementary recovery alone does not force a common sector basis (**Noncommuting Central Offsets** <Ref id="17.5.2" label="§17.5.2" />). Independently, on the marked triangle with enabled separator capacities and a protected relay qubit, the visible graph label predicts the expected change in the minimum. Under protected re-encoding and reversible transport, deletion and restoration transfer access to the relay. The decoded error bound includes the projected discrepancy and a leakage penalty of square-root order in general. Exact recovery on the code with all outputs in the represented algebra makes the penalty linear. The first-tick entropy balance separates tag uncertainty, the loss of crossing pairs and a conditional entropy shift that depends on the retained anchors (**First-Tick Entropy Balance** <Ref id="17.9.2" label="§17.9.2" />).

A region can gain entropy as the mean cut shrinks because the new label uncertainty can exceed the entropy lost with a crossing pair. The two-tick model supplies no continuum refinement family, subtraction scheme or all-frame first law. We turn in Chapter 18 to the String Limit construction as a separate comparison with microscopic causal-graph dynamics, tracking how localized braid histories map onto relativistic worldsheet actions without identifying a worldsheet excitation with the continuum metric perturbations of Chapter 16 unless an explicit matching theorem is established.

---

### Table of Symbols

| Symbol | Description | Context / First Used |
| :--- | :--- | :--- |
| $\Xi_g$ | Accepted event set for legal input snapshot $g$ | [§17.1.1](/monograph/stage/decoding/17.1/#17.1.1) |
| $B_{yg}$ | Branch operator mapping protected data to data-plus-history for input $g$ and successor $y$ | [§17.1.1](/monograph/stage/decoding/17.1/#17.1.1) |
| $S_{ij}$ | Shared positive-probability output support $S_i \cap S_j$ of distinct fine inputs $i, j$ | [§17.2.1](/monograph/stage/decoding/17.2/#17.2.1) |
| $\bar P$ | Grouped stochastic transition table satisfying $P\Pi = \Pi\bar P$ | [§17.3.1](/monograph/stage/decoding/17.3/#17.3.1) |
| $\mathcal M$ | Unital finite-dimensional complex matrix $\ast$-subalgebra of accessible logical observables | [§17.4.1](/monograph/stage/decoding/17.4/#17.4.1) |
| $K_b$ | Central entropy offset operator $\sum_s H(\mu_{bs}) P_{bs}$ for cut $b \in \{0, 1\}$ | [§17.5.1](/monograph/stage/decoding/17.5/#17.5.1) |
| $h_2(p)$ | Binary Shannon entropy $H(p, 1-p)$ in nats | [§17.5.1](/monograph/stage/decoding/17.5/#17.5.1) |
| $q_{\mathrm{del}}$ | Total triangle deletion probability, written $q$ locally | [§17.6.1](/monograph/stage/decoding/17.6/#17.6.1) |
| $c_{\mathrm{closed}}$ | Binary triangle closure indicator, written $c$ locally | [§17.6.1](/monograph/stage/decoding/17.6/#17.6.1) |
| $k_{XY}$ | Separation indicator for boundary sites $X$ and $Y$, written $k$ locally | [§17.6.1](/monograph/stage/decoding/17.6/#17.6.1) |
| $N_T$ | Minimum enabled geometric lane count $k + 1 + c$ for boundary region $T$ | [§17.6.1](/monograph/stage/decoding/17.6/#17.6.1) |
| $\gamma_{\mathrm{lane}}$ | Proposed geometric area per enabled lane | [§17.6.1](/monograph/stage/decoding/17.6/#17.6.1) |
| $Q_U$ | Protected relay qubit routed to $Y_3$ or $W_2$, written $Q$ locally | [§17.7.1](/monograph/stage/decoding/17.7/#17.7.1) |
| $P_{\mathrm{code}}$ | Output code image projector $VV^\dagger$ extended by reference identity | [§17.8.1](/monograph/stage/decoding/17.8/#17.8.1) |
| $e_{\mathrm{dec}}$ | Full trace-norm decoded error $\lVert \mathcal D(\sigma) - \mathcal D(\sigma_0)\rVert_1$ | [§17.8.1](/monograph/stage/decoding/17.8/#17.8.1) |
| $S_Q$ | von Neumann entropy $S(\rho_{Q_U})$ of the relay qubit after tracing the reference | [§17.9.1](/monograph/stage/decoding/17.9/#17.9.1) |
| $L_{\mathrm{bit}}$ | One-bit entropy scale $\ln 2$ in nats, written $L$ locally | [§17.9.1](/monograph/stage/decoding/17.9/#17.9.1) |
| $J_{\mathrm{tag}}$ | Fine graph-tag entropy $h_2(q) + q\ln 3$ at tick one, written $J$ locally | [§17.9.1](/monograph/stage/decoding/17.9/#17.9.1) |
| $\eta_T$ | Region side sign ($-1$ on the $Y$ side, $+1$ on the $W$ side) | [§17.9.1](/monograph/stage/decoding/17.9/#17.9.1) |

{/* LEAN-LIBRARY-DEPENDENCIES:START */}

---

### Lean Library Dependencies

The following `QBD` and `QBDMathlib` modules are transitively imported by this chapter's Lean 4 formalizations and are not already printed in full in earlier subsections of this chapter.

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

#### `QBDMathlib.Ch17.BranchCompatibilityDefs` (`code/lean-mathlib/QBDMathlib/Ch17/BranchCompatibilityDefs.lean`)

```lean
module

public import QBDMathlib.Core.Matrix
public import Mathlib.Analysis.Matrix.PosDef
public import Mathlib.Analysis.InnerProductSpace.LinearMap
public import Mathlib.Analysis.Normed.Module.Normalize

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix
open scoped InnerProductSpace ComplexOrder
noncomputable section

structure Table (G Y : Type*) [Fintype Y] where
  p : G → Y → ℝ
  nonneg : ∀ g y, 0 ≤ p g y
  row : ∀ g, ∑ y, p g y = 1

inductive Holder where
  | retained
  | environment

/-- G indexes just the legal snapshots in this layer. None means inactive.
The accepted event set may depend on the entire snapshot. -/
structure Layer (G Y Edge Ξ : Type*) where
  height : G → Edge → Option ℕ
  accepted : G → Finset Ξ
  next : G → Ξ → Y

/-- General coherent event data. The history factor may be entangled with D. -/
structure Events (G Y Edge Ξ D H : Type*) extends Layer G Y Edge Ξ where
  holder : Holder
  amp : G → Ξ → ℂ
  action : G → Ξ → Matrix (D × H) D ℂ

abbrev Branches (G Y D H : Type*) := Y → G → Matrix (D × H) D ℂ

variable {G Y Edge Ξ D H : Type*}

def Events.branches [DecidableEq Y] (e : Events G Y Edge Ξ D H) : Branches G Y D H :=
  fun y g => ∑ ξ ∈ e.accepted g, if e.next g ξ = y then e.amp g ξ • e.action g ξ else 0

def assembled (B : Branches G Y D H) : Matrix (Y × D × H) (G × D) ℂ :=
  fun out x => B out.1 x.1 out.2 x.2

def inputBlock (M : Op (G × D)) (g' g : G) : Op D :=
  M.submatrix (Prod.mk g') (Prod.mk g)

def successorProjection [DecidableEq Y] [DecidableEq D] [DecidableEq H] (y : Y) :
    Op (Y × D × H) := diagonal fun out => if out.1 = y then 1 else 0

variable [Fintype Y] [Fintype D] [Fintype H]

def effect [DecidableEq Y] [DecidableEq D] [DecidableEq H]
    (B : Branches G Y D H) (y : Y) : Op (G × D) :=
  (assembled B)ᴴ * successorProjection y * assembled B

def probability [DecidableEq D] (B : Branches G Y D H) (g : G) (y : Y)
    (ψ : EuclideanSpace ℂ D) : ℝ := ‖(B y g).toEuclideanLin ψ‖ ^ 2

def Compatible [DecidableEq G] [DecidableEq D] (P : Table G Y) (B : Branches G Y D H) :=
  (assembled B)ᴴ * assembled B = 1 ∧
  ∀ g y ψ, ‖ψ‖ = 1 → probability B g y ψ = P.p g y

def GramLaw [DecidableEq G] [DecidableEq D] (B : Branches G Y D H) :=
  ∀ g' g, (∑ y, (B y g')ᴴ * B y g) = if g' = g then 1 else 0

def WeightLaw [DecidableEq D] (P : Table G Y) (B : Branches G Y D H) :=
  ∀ g y, (B y g)ᴴ * B y g = (P.p g y : ℂ) • (1 : Op D)

/-- The external observer retains Y and D but loses the history register. -/
def forgetHistory (M : Op (Y × D × H)) : Op (Y × D) :=
  fun a b => ∑ h, M (a.1,a.2,h) (b.1,b.2,h)

/-- Fine-label channel interface for §17.2. Complete positivity is tested on
all finite matrix amplifications. No fixed dilation or record is required. -/
def amplify (Φ : Op G →ₗ[ℂ] Op Y) (n : ℕ)
    (M : Op (Fin n × G)) : Op (Fin n × Y) :=
  fun a b => Φ (M.submatrix (Prod.mk a.1) (Prod.mk b.1)) a.2 b.2

structure Channel (G Y : Type*) [Fintype G] [Fintype Y] where
  map : Op G →ₗ[ℂ] Op Y
  cp : ∀ n (M : Op (Fin n × G)), M.PosSemidef → (amplify map n M).PosSemidef
  tp : ∀ M, (map M).trace = M.trace

variable [Fintype G] [DecidableEq G]

def channelEffect (Φ : Channel G Y) (y : Y) : Op G :=
  fun i j => Φ.map (Matrix.single j i 1) y y

def Calibrated (P : Table G Y) (Φ : Channel G Y) :=
  ∀ g y, Φ.map (Matrix.single g g 1) y y = (P.p g y : ℂ)

def fineEffect [DecidableEq Y] [DecidableEq H] (B : Branches G Y Unit H) (y : Y) :
    Op G := (effect B y).submatrix (fun g => (g,())) (fun g => (g,()))

end
end QBDMathlib.Ch17
```

#### `QBDMathlib.Ch17.PopulationDefs` (`code/lean-mathlib/QBDMathlib/Ch17/PopulationDefs.lean`)

```lean
module

public import QBDMathlib.Ch17.T17_1_2_CompatibleIsometricLift

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix
open scoped ComplexOrder
noncomputable section

variable {G Y : Type*} [Fintype G] [Fintype Y] [DecidableEq G]

def IsDensity (ρ : Op G) : Prop := ρ.PosSemidef ∧ ρ.trace = 1

def PopulationDetermined (P : Table G Y) : Prop :=
  ∀ Φ Ψ : Channel G Y, Calibrated P Φ → Calibrated P Ψ →
    ∀ ρ : Op G, IsDensity ρ → ∀ y, Φ.map ρ y y = Ψ.map ρ y y

def Shared (P : Table G Y) (i j : G) (y : Y) : Prop :=
  0 < P.p i y ∧ 0 < P.p j y

def SingleOverlap (P : Table G Y) : Prop :=
  ∀ i j, i ≠ j → ∀ y w, Shared P i j y → Shared P i j w → y = w

structure IsMeasurement (P : Table G Y) (E : Y → Op G) : Prop where
  positive : ∀ y, (E y).PosSemidef
  complete : ∑ y, E y = 1
  calibrated : ∀ i y, E y i i = (P.p i y : ℂ)

def populationDiagonal (P : Table G Y) (y : Y) : Op G :=
  diagonal fun i => (P.p i y : ℂ)

omit [Fintype G] in
theorem diagonal_measurement (P : Table G Y) : IsMeasurement P (populationDiagonal P) where
  positive y := PosSemidef.diagonal fun i => Complex.zero_le_real.mpr (P.nonneg i y)
  complete := by
    ext i j
    by_cases h : i = j
    · subst j
      simp [Matrix.sum_apply, populationDiagonal, ← Complex.ofReal_sum, P.row]
    · simp [Matrix.sum_apply, populationDiagonal, h]
  calibrated i y := by simp [populationDiagonal]

end
end QBDMathlib.Ch17
```

#### `QBDMathlib.Ch17.GroupedPopulationDefs` (`code/lean-mathlib/QBDMathlib/Ch17/GroupedPopulationDefs.lean`)

```lean
module

public import QBDMathlib.Ch17.T17_2_2_PopulationDeterminacy

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix
open scoped ComplexOrder
noncomputable section

variable {G B : Type*} [Fintype G] [Fintype B] [DecidableEq G] [DecidableEq B]

def groupMass (g : G → B) (ρ : Op G) (b : B) : ℂ :=
  ∑ y with g y = b, ρ y y

def groupRow (P : Table G G) (g : G → B) (i : G) (b : B) : ℝ :=
  ∑ y with g y = b, P.p i y

def GroupOverlap (P : Table G G) (g : G → B) : Prop :=
  ∀ i j, i ≠ j → ∀ y w, Shared P i j y → Shared P i j w → g y = g w

def EqualGroupRows (P : Table G G) (g : G → B) : Prop :=
  ∀ i j, g i = g j → groupRow P g i = groupRow P g j

def aggregation (g : G → B) : Matrix G B ℝ :=
  Matrix.of fun i b => if g i = b then 1 else 0

def groupKernel (Q : Table B B) : Matrix B B ℂ :=
  Matrix.of fun a b => (Q.p a b : ℂ)

abbrev TestedStep (P : Table G G) := {Φ : Channel G G // Calibrated P Φ}

def evolve {P : Table G G} (xs : List (TestedStep P)) (ρ : Op G) : Op G :=
  xs.foldl (fun σ Φ => Φ.val.map σ) ρ

def GroupPrediction (P : Table G G) (g : G → B) : Prop :=
  ∃ Q : Table B B, ∀ xs : List (TestedStep P), ∀ ρ, IsDensity ρ →
    groupMass g (evolve xs ρ) = groupMass g ρ ᵥ* (groupKernel Q ^ xs.length)

def GroupAgreement (P : Table G G) (g : G → B) : Prop :=
  ∀ Φ Ψ : Channel G G, Calibrated P Φ → Calibrated P Ψ →
    ∀ ρ σ, IsDensity ρ → IsDensity σ → groupMass g ρ = groupMass g σ →
      groupMass g (Φ.map ρ) = groupMass g (Ψ.map σ)

end
end QBDMathlib.Ch17
```

#### `QBDMathlib.Ch17.AccessibleRateDefs` (`code/lean-mathlib/QBDMathlib/Ch17/AccessibleRateDefs.lean`)

```lean
module

public import QBDMathlib.Ch17.PopulationDefs
public import Mathlib.Analysis.SpecialFunctions.Exponential
public import Mathlib.Analysis.CStarAlgebra.Matrix
public import Mathlib.Analysis.Calculus.Deriv.Star
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.Analysis.Calculus.Deriv.Mul
public import Mathlib.Analysis.Calculus.Deriv.Comp

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix NormedSpace
open scoped Matrix.Norms.L2Operator ComplexOrder InnerProductSpace
noncomputable section

variable {D : Type*} [Fintype D] [DecidableEq D]

def RayState (ρ : Op D) : Prop :=
  ∃ x : D → ℂ, ρ = vecMulVec x (star x) ∧ ρ.trace = 1

def AgreeOn (S : Set (Op D)) (ρ σ : Op D) : Prop :=
  ∀ B ∈ S, (ρ * B).trace = (σ * B).trace

def Predicts (P : Op D → Prop) (S : Set (Op D)) (f : Op D → ℂ) : Prop :=
  ∀ ρ σ, P ρ → P σ → AgreeOn S ρ σ → f ρ = f σ

def evolution (H : Op D) (t : ℝ) := exp (t • ((-Complex.I) • H))

def evolved (H K : Op D) (t : ℝ) := (evolution H t)ᴴ * K * evolution H t

def rate (H K : Op D) := Complex.I • (H * K - K * H)

def initialMean (H K ρ : Op D) :=
  deriv (fun t : ℝ => (ρ * evolved H K t).trace) 0

omit [DecidableEq D] in
theorem ray_density {ρ : Op D} (h : RayState ρ) : IsDensity ρ := by
  obtain ⟨x, rfl, ht⟩ := h
  exact ⟨posSemidef_vecMulVec_self_star _, ht⟩

end
end QBDMathlib.Ch17
```

#### `QBDMathlib.Core.Entropy` (`code/lean-mathlib/QBDMathlib/Core/Entropy.lean`)

```lean
module

public import Mathlib.Analysis.SpecialFunctions.Log.Base

@[expose] public section

namespace QBDMathlib

noncomputable section

variable {X Y : Type*} [Fintype X] [Fintype Y]

/-- A finite outcome law with real probabilities. -/
structure FiniteLaw (Ω : Type*) [Fintype Ω] where
  weight : Ω → ℝ
  nonneg : ∀ x, 0 ≤ weight x
  total : ∑ x, weight x = 1

/-- Total real mass of a finite weight function. -/
def mass (p : X → ℝ) : ℝ := ∑ x, p x

/-- Natural-logarithm Shannon entropy on a finite type. -/
def shannonEntropy (p : X → ℝ) : ℝ :=
  ∑ x, -(p x * Real.log (p x))

/-- Shannon entropy as the negation of the positive-log product sum. -/
theorem shannonEntropy_eq_neg_sum (p : X → ℝ) :
    shannonEntropy p = -∑ x, p x * Real.log (p x) := by
  simp [shannonEntropy]

/-- Finite Kullback-Leibler divergence (natural logarithm). -/
def finiteKL (p q : X → ℝ) : ℝ :=
  ∑ x, p x * Real.log (p x / q x)

private theorem neg_mul_log_mul (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    -(a * b * Real.log (a * b)) =
      b * (-(a * Real.log a)) + a * (-(b * Real.log b)) := by
  rcases ha.eq_or_lt with zero | pos
  · simp [← zero]
  rcases hb.eq_or_lt with zero | positive
  · simp [← zero]
  rw [Real.log_mul pos.ne' positive.ne']
  ring

/-- Chain rule for the Shannon entropy of a joint finite law factored by a kernel. -/
theorem trajectory_entropy_chain_rule (p : FiniteLaw X) (K : X → FiniteLaw Y) :
    shannonEntropy (fun xy : X × Y => p.weight xy.1 * (K xy.1).weight xy.2) =
      shannonEntropy p.weight + ∑ x, p.weight x * shannonEntropy (K x).weight := by
  unfold shannonEntropy
  rw [Fintype.sum_prod_type]
  calc
    _ = ∑ x, (-(p.weight x * Real.log (p.weight x)) +
        p.weight x * ∑ y, -((K x).weight y * Real.log ((K x).weight y))) := by
      apply Finset.sum_congr rfl
      intro x _
      simp_rw [neg_mul_log_mul _ _ (p.nonneg x) ((K x).nonneg _), Finset.sum_add_distrib,
        ← Finset.mul_sum, ← Finset.sum_mul, (K x).total, one_mul]
    _ = _ := Finset.sum_add_distrib

/-- Monotonicity of finite joint Shannon entropy under kernel extension. -/
theorem trajectory_entropy_monotone (p : FiniteLaw X) (K : X → FiniteLaw Y) :
    shannonEntropy p.weight ≤
      shannonEntropy (fun xy : X × Y => p.weight xy.1 * (K xy.1).weight xy.2) := by
  rw [trajectory_entropy_chain_rule]
  apply le_add_of_nonneg_right
  apply Finset.sum_nonneg
  intro x _
  apply mul_nonneg (p.nonneg x)
  apply Finset.sum_nonneg
  intro y _
  have leOne : (K x).weight y ≤ 1 := by
    rw [← (K x).total]
    exact Finset.single_le_sum (fun z _ => (K x).nonneg z) (Finset.mem_univ y)
  exact neg_nonneg.mpr (mul_nonpos_of_nonneg_of_nonpos ((K x).nonneg y)
    (Real.log_nonpos ((K x).nonneg y) leOne))

private theorem relative_term_lower {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b)
    (support : 0 < a → 0 < b) : a - b ≤ a * Real.log (a / b) := by
  rcases ha.eq_or_lt with zero | pos
  · simpa [← zero] using (neg_nonpos.mpr hb)
  have bp := support pos
  have logBound := mul_le_mul_of_nonneg_left
    (Real.log_le_sub_one_of_pos (div_pos bp pos)) ha
  rw [Real.log_div bp.ne' pos.ne'] at logBound
  rw [Real.log_div pos.ne' bp.ne']
  have clear : a * (b / a - 1) = b - a := by field_simp
  rw [clear] at logBound
  linarith

/-- Log-sum inequality with the support condition for finite real KL. -/
theorem finite_log_sum (a b : X → ℝ) (ha : ∀ x, 0 ≤ a x) (hb : ∀ x, 0 ≤ b x)
    (support : ∀ x, 0 < a x → 0 < b x) :
    mass a * Real.log (mass a / mass b) ≤ finiteKL a b := by
  classical
  by_cases zero : mass a = 0
  · have zeroAt (x : X) : a x = 0 := by
      have bound : a x ≤ mass a := Finset.single_le_sum (fun y _ => ha y) (Finset.mem_univ x)
      linarith [ha x]
    simp [zero, finiteKL, zeroAt]
  have ap : 0 < mass a := lt_of_le_of_ne (Finset.sum_nonneg (fun x _ => ha x)) (Ne.symm zero)
  have bp : 0 < mass b := by
    by_contra! notPos
    have allZero : ∀ x, a x = 0 := by
      intro x
      have bound : b x ≤ mass b := Finset.single_le_sum (fun y _ => hb y) (Finset.mem_univ x)
      by_contra ne
      have := support x (lt_of_le_of_ne (ha x) (Ne.symm ne))
      linarith
    exact zero (by simp [mass, allZero])
  let ratio := mass a / mass b
  have ratioPos : 0 < ratio := div_pos ap bp
  have expand (x : X) :
      a x * Real.log (a x / (b x * ratio)) =
        a x * Real.log (a x / b x) - a x * Real.log ratio := by
    rcases (ha x).eq_or_lt with h | h
    · simp [← h]
    rw [show a x / (b x * ratio) = (a x / b x) / ratio by ring,
      Real.log_div (div_pos h (support x h)).ne' ratioPos.ne']
    ring
  have sumBound := Finset.sum_le_sum (s := (Finset.univ : Finset X)) (fun x _ =>
    relative_term_lower (ha x) (mul_nonneg (hb x) ratioPos.le)
      (fun positive => mul_pos (support x positive) ratioPos))
  simp_rw [expand, Finset.sum_sub_distrib, ← Finset.sum_mul] at sumBound
  change mass a - mass b * ratio ≤ finiteKL a b - mass a * Real.log ratio at sumBound
  have cancel : mass b * ratio = mass a := by dsimp [ratio]; field_simp
  rw [cancel, sub_self] at sumBound
  exact sub_nonneg.mp sumBound

end

end QBDMathlib
```

#### `QBDMathlib.Ch16.Defs` (`code/lean-mathlib/QBDMathlib/Ch16/Defs.lean`)

```lean
module

public import QBDMathlib.Core.Entropy
public import QBDMathlib.Core.Matrix
public import Mathlib.Analysis.Matrix.Order
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.LinearAlgebra.Matrix.Kronecker
public import Mathlib.Tactic

@[expose] public section

namespace QBDMathlib.Ch16

open Matrix
open scoped BigOperators

def partialTrace {A B : Type*} [Fintype B] (ρ : Matrix (A × B) (A × B) ℂ) :
    Matrix A A ℂ := fun i j => ∑ b, ρ (i, b) (j, b)

def matrixInner {ι : Type*} [Fintype ι] (v w : ι → ℂ) : ℂ :=
  star v ⬝ᵥ w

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

end QBDMathlib.Ch16
```

#### `QBDMathlib.Ch16.L16_1_3_IsometricEncoding` (`code/lean-mathlib/QBDMathlib/Ch16/L16_1_3_IsometricEncoding.lean`)

```lean
module

public import QBDMathlib.Ch16.Defs

@[expose] public section

namespace QBDMathlib.Ch16
open QBDMathlib.Core.Matrix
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

#### `QBDMathlib.Ch16.L16_1_5_CodeModelEntropy` (`code/lean-mathlib/QBDMathlib/Ch16/L16_1_5_CodeModelEntropy.lean`)

```lean
module

public import QBDMathlib.Ch16.L16_1_3_IsometricEncoding
public import Mathlib.Analysis.Matrix.Spectrum
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Basic

@[expose] public section

namespace QBDMathlib.Ch16
open QBDMathlib.Core.Matrix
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
    simpa [U, diagonalValues, Matrix.star_eq_conjTranspose, Matrix.mul_assoc,
      Function.comp_def] using hL.spectral_theorem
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
  simp only [shannonEntropy_eq_neg_sum, Fintype.sum_prod_type, Finset.sum_const, Finset.card_univ,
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
  simp only [shannonEntropy_eq_neg_sum, Finset.sum, Function.comp_apply, reOfReal]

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
    Function.comp_apply, Complex.ofReal_re, shannonEntropy_eq_neg_sum, Finset.sum]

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

#### `QBDMathlib.Ch16.CutSectorDefs` (`code/lean-mathlib/QBDMathlib/Ch16/CutSectorDefs.lean`)

```lean
module

public import QBDMathlib.Ch16.L16_1_5_CodeModelEntropy
public import QBDMathlib.Core.Matrix
public import Mathlib.Analysis.Matrix.PosDef
public import Mathlib.LinearAlgebra.Matrix.Rank

@[expose] public section

namespace QBDMathlib.Ch16.Cut
open Matrix
open scoped Kronecker
noncomputable section

open scoped ComplexOrder
variable {S A B : Type*} [Fintype S] [DecidableEq S] [Fintype A] [Fintype B]

/-- Bases for both ancillary factors are Schmidt bases. Local changes of
basis are absorbed into W and V. Zero Schmidt slots are allowed. -/
structure Code (S A B : Type*) [Fintype A] [Fintype B] where
  l : S → ℕ
  r : S → ℕ
  d : S → ℕ
  μ : ∀ s, Fin (d s) → ℝ
  nonneg : ∀ s k, 0 ≤ μ s k
  norm : ∀ s, ∑ k, μ s k = 1
  W : ∀ s, Matrix A (Fin (l s) × Fin (d s)) ℂ
  V : ∀ s, Matrix B (Fin (r s) × Fin (d s)) ℂ
  left : ∀ s, (W s)ᴴ * W s = 1
  right : ∀ s, (V s)ᴴ * V s = 1
  leftOrth : ∀ s t, s ≠ t → (W s)ᴴ * W t = 0
  rightOrth : ∀ s t, s ≠ t → (V s)ᴴ * V t = 0

variable (c : Code S A B)
abbrev L (s : S) := Fin (c.l s)
abbrev R (s : S) := Fin (c.r s)
abbrev D (s : S) := Fin (c.d s)
abbrev Logical := Σ s, L c s × R c s
def leftRange (s : S) := c.W s * (c.W s)ᴴ
def rightRange (s : S) := c.V s * (c.V s)ᴴ
def amp (s : S) (k : D c s) : ℂ := Real.sqrt (c.μ s k)
def ancilla (s : S) : Op (D c s) := diagonal fun k => (c.μ s k : ℂ)

def encoder : Matrix (A × B) (Logical c) ℂ :=
  fun ab x => ∑ k, amp c x.1 k * c.W x.1 ab.1 (x.2.1,k) * c.V x.1 ab.2 (x.2.2,k)

def retained (ρ : Op (Logical c)) : Op A :=
  partialTrace (encoder c * ρ * (encoder c)ᴴ)

def marginal (ρ : Op (Logical c)) (s : S) : Op (L c s) :=
  ∑ j : R c s, ρ.submatrix (fun i => ⟨s,i,j⟩) (fun i => ⟨s,i,j⟩)

def mass (ρ : Op (Logical c)) (s : S) := (marginal c ρ s).trace.re

def normalized (ρ : Op (Logical c)) (s : S) (_ : 0 < mass c ρ s) :=
  (mass c ρ s : ℂ)⁻¹ • marginal c ρ s

def dataEntropy (ρ : Op (Logical c)) (s : S) :=
  if h : 0 < mass c ρ s then vonNeumannEntropy (normalized c ρ s h) else 0

def sectorProjection (s : S) : Op (Logical c) :=
  diagonal fun x => if x.1 = s then 1 else 0

def offset : Op (Logical c) :=
  ∑ s, (shannonEntropy (c.μ s) : ℂ) • sectorProjection c s

end
end QBDMathlib.Ch16.Cut
```

#### `QBDMathlib.Ch16.L16_7_3_EncoderIsometry` (`code/lean-mathlib/QBDMathlib/Ch16/L16_7_3_EncoderIsometry.lean`)

```lean
module

public import QBDMathlib.Ch16.CutSectorDefs

@[expose] public section

namespace QBDMathlib.Ch16.Cut
open Matrix
open scoped Kronecker
noncomputable section

open scoped ComplexOrder
variable {S A B : Type*} [Fintype S] [DecidableEq S] [Fintype A] [Fintype B]
variable (c : Code S A B)

omit [Fintype S] [DecidableEq S] in
theorem amplitude_sq (s : S) (k : D c s) :
    star (amp c s k) * amp c s k = (c.μ s k : ℂ) := by
  simp [amp, ← Complex.ofReal_mul, Real.mul_self_sqrt (c.nonneg s k)]

omit [Fintype S] [DecidableEq S] in
theorem contract {I J K M : Type*} [Fintype I] [Fintype J]
    (U : Matrix A K ℂ) (V : Matrix A M ℂ) (i : I → K) (j : J → M)
    (u : I → ℂ) (v : J → ℂ) :
    (∑ a, star (∑ k, u k * U a (i k)) * (∑ l, v l * V a (j l))) =
    ∑ k, ∑ l, star (u k) * v l * (Uᴴ * V) (i k) (j l) := by
  simp only [star_sum, Finset.sum_mul]
  simp only [Finset.mul_sum, Matrix.mul_apply, conjTranspose_apply]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro k _
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro l _
  apply Finset.sum_congr rfl
  intro a _
  rw [star_mul]
  ring

omit [Fintype S] in
theorem encoder_isometry : (encoder c)ᴴ * encoder c = 1 := by
  ext ⟨s,i,j⟩ ⟨t,m,n⟩
  rw [Matrix.mul_apply, Fintype.sum_prod_type_right]
  simp only [conjTranspose_apply, encoder]
  have reorder (s : S) (i : L c s) (j : R c s) (a : A) (b : B) (k : D c s) :
      amp c s k * c.W s a (i,k) * c.V s b (j,k) =
      (amp c s k * c.V s b (j,k)) * c.W s a (i,k) := by ring
  simp_rw [reorder]
  by_cases h : s = t
  · subst t
    have step (b : B) :
        (∑ a, star (∑ k, amp c s k * c.V s b (j,k) * c.W s a (i,k)) *
          (∑ k, amp c s k * c.V s b (n,k) * c.W s a (m,k))) =
        ∑ k, if i = m then (c.μ s k : ℂ) * (star (c.V s b (j,k)) * c.V s b (n,k)) else 0 := by
      rw [contract (c.W s) (c.W s) (fun k => (i,k)) (fun k => (m,k))
        (fun k => amp c s k * c.V s b (j,k)) (fun k => amp c s k * c.V s b (n,k)), c.left]
      apply Finset.sum_congr rfl
      intro k _
      by_cases e : i = m
      · subst m
        simp [Matrix.one_apply, star_mul]
        rw [← amplitude_sq c s k]
        simp only [starRingEnd_apply]
        ring
      · simp [e]
    simp_rw [step]
    rw [Finset.sum_comm]
    have hv (k : D c s) : (∑ b, star (c.V s b (j,k)) * c.V s b (n,k)) =
        if j = n then 1 else 0 := by
      have eq := congrArg (fun T => T (j,k) (n,k)) (c.right s)
      simpa [Matrix.mul_apply, Matrix.one_apply] using eq
    have hn : ∑ k, (c.μ s k : ℂ) = 1 := by rw [← Complex.ofReal_sum, c.norm, Complex.ofReal_one]
    by_cases e : i = m
    · simp only [ite_eq_left e, ← Finset.mul_sum, hv]
      by_cases f : j = n
      · subst m; subst n; simp [hn]
      · simp [f]
    · simp [e]
  · have hz (b : B) := contract (c.W s) (c.W t) (fun k => (i,k)) (fun k => (m,k))
        (fun k => amp c s k * c.V s b (j,k)) (fun k => amp c t k * c.V t b (n,k))
    simp_rw [hz, c.leftOrth s t h]
    simp [h]

end
end QBDMathlib.Ch16.Cut
```

#### `QBDMathlib.Ch16.L16_7_4_SectorErasure` (`code/lean-mathlib/QBDMathlib/Ch16/L16_7_4_SectorErasure.lean`)

```lean
module

public import QBDMathlib.Ch16.L16_7_3_EncoderIsometry

@[expose] public section

namespace QBDMathlib.Ch16.Cut
open QBDMathlib.Core.Matrix
open Matrix
open scoped Kronecker
noncomputable section

open scoped ComplexOrder
variable {S A B : Type*} [Fintype S] [DecidableEq S] [Fintype A] [Fintype B]
variable (c : Code S A B)

/-- Retained entry of the encoded matrix unit |x⟩⟨y|. -/
def unitEntry (a b : A) (x y : Logical c) : ℂ :=
  ∑ z, star (encoder c (b,z) y) * encoder c (a,z) x

omit [Fintype S] [DecidableEq S] in
theorem cross_erasure (a b : A) (x y : Logical c) (h : x.1 ≠ y.1) :
    unitEntry c a b x y = 0 := by
  unfold unitEntry encoder
  rw [contract (c.V y.1) (c.V x.1) (fun k => (y.2.2,k)) (fun k => (x.2.2,k))
    (fun k => amp c y.1 k * c.W y.1 b (y.2.1,k))
    (fun k => amp c x.1 k * c.W x.1 a (x.2.1,k)), c.rightOrth _ _ h.symm]
  simp

omit [Fintype S] [DecidableEq S] in
private theorem same (a b : A) (s : S) (i m : L c s) (j n : R c s) :
    unitEntry c a b ⟨s,i,j⟩ ⟨s,m,n⟩ =
    if j = n then ∑ k, c.W s a (i,k) * (c.μ s k : ℂ) * star (c.W s b (m,k)) else 0 := by
  unfold unitEntry encoder
  rw [contract (c.V s) (c.V s) (fun k => (n,k)) (fun k => (j,k))
    (fun k => amp c s k * c.W s b (m,k))
    (fun k => amp c s k * c.W s a (i,k)), c.right]
  by_cases h : j = n
  · subst j
    rw [ite_eq_left rfl]
    apply Finset.sum_congr rfl
    intro k _
    simp [Matrix.one_apply, star_mul]
    rw [← amplitude_sq c s k]
    simp only [starRingEnd_apply]
    ring
  · simp [h, Ne.symm h]

omit [DecidableEq S] in
theorem retained_entries (ρ : Op (Logical c)) (a b : A) :
    retained c ρ a b = ∑ y, ∑ x, ρ x y * unitEntry c a b x y := by
  simp only [retained, partialTrace, Matrix.mul_apply, conjTranspose_apply, Finset.sum_mul,
    unitEntry, Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro y _
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro x _
  apply Finset.sum_congr rfl
  intro z _
  ring

omit [DecidableEq S] in
theorem block_reduction (ρ : Op (Logical c)) :
    retained c ρ = ∑ s, c.W s * (marginal c ρ s ⊗ₘ ancilla c s) * (c.W s)ᴴ := by
  classical
  ext a b
  rw [retained_entries, Fintype.sum_sigma, Matrix.sum_apply]
  apply Finset.sum_congr rfl
  intro s _
  have row (m : L c s) (n : R c s) :
      (∑ x, ρ x ⟨s,m,n⟩ * unitEntry c a b x ⟨s,m,n⟩) =
      ∑ i, ∑ k, ρ ⟨s,i,n⟩ ⟨s,m,n⟩ *
        (c.W s a (i,k) * (c.μ s k : ℂ) * star (c.W s b (m,k))) := by
    rw [Fintype.sum_sigma, Finset.sum_eq_single s]
    · simp [Fintype.sum_prod_type, same, Finset.mul_sum]
    · intro t _ ht
      exact Finset.sum_eq_zero fun x _ => by rw [cross_erasure c a b _ _ ht, mul_zero]
    · simp
  rw [Fintype.sum_prod_type]
  simp_rw [row]
  simp only [Matrix.mul_apply, Fintype.sum_prod_type, kroneckerMap_apply, ancilla,
    diagonal_apply, conjTranspose_apply, Finset.sum_mul]
  simp only [mul_ite, ite_mul, mul_zero, zero_mul, Finset.sum_ite_eq', Finset.mem_univ,
    ite_true]
  apply Finset.sum_congr rfl
  intro m _
  rw [Finset.sum_comm]
  conv_rhs => rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  rw [Finset.sum_comm]
  simp only [marginal, Matrix.sum_apply, submatrix_apply, Finset.sum_mul, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro k _
  apply Finset.sum_congr rfl
  intro n _
  ring

end
end QBDMathlib.Ch16.Cut
```

#### `QBDMathlib.Ch16.L16_7_5_BlockSpectrum` (`code/lean-mathlib/QBDMathlib/Ch16/L16_7_5_BlockSpectrum.lean`)

```lean
module

public import QBDMathlib.Ch16.L16_7_4_SectorErasure

@[expose] public section

namespace QBDMathlib.Ch16.Cut
open QBDMathlib.Core.Matrix
open Matrix
open scoped Kronecker
noncomputable section

open scoped ComplexOrder
variable {S A B : Type*} [Fintype S] [DecidableEq S] [Fintype A] [Fintype B]
variable (c : Code S A B)

omit [Fintype S] [DecidableEq S] in
theorem marginal_psd {ρ : Op (Logical c)} (h : ρ.PosSemidef) (s : S) :
    (marginal c ρ s).PosSemidef :=
  posSemidef_sum _ fun j _ => h.submatrix (fun i => ⟨s,i,j⟩)

variable {ρ : Op (Logical c)}

omit [Fintype S] [DecidableEq S] in
theorem trace_mass (h : ρ.PosSemidef) (s : S) :
    (marginal c ρ s).trace = (mass c ρ s : ℂ) := by
  have ht := (marginal_psd c h s).isHermitian.trace_eq_sum_eigenvalues
  unfold mass
  rw [ht]
  simp [Complex.re_sum]

omit [Fintype S] [DecidableEq S] in
theorem mass_nonneg (h : ρ.PosSemidef) (s : S) : 0 ≤ mass c ρ s := by
  have hp := (marginal_psd c h s).trace_nonneg
  rw [trace_mass c h s] at hp
  exact_mod_cast hp

/-- The zero branch is just a zero matrix for uniform indexing. -/
def base (ρ : Op (Logical c)) (s : S) : Op (L c s) :=
  if hp : 0 < mass c ρ s then normalized c ρ s hp else 0

omit [Fintype S] [DecidableEq S] in
theorem base_psd (h : ρ.PosSemidef) (s : S) : (base c ρ s).PosSemidef := by
  unfold base
  split
  · rename_i hp
    unfold normalized
    exact (marginal_psd c h s).smul (inv_nonneg.mpr (by exact_mod_cast hp.le))
  · exact PosSemidef.zero

omit [Fintype S] [DecidableEq S] in
theorem rescale (h : ρ.PosSemidef) (s : S) :
    (mass c ρ s : ℂ) • base c ρ s = marginal c ρ s := by
  rcases (mass_nonneg c h s).eq_or_lt with hz | hp
  · have hm := (marginal_psd c h s).trace_eq_zero_iff.mp (by rw [trace_mass c h, ← hz]; simp)
    rw [← hz, Complex.ofReal_zero, zero_smul, hm]
  · simp only [base, dite_eq_left hp, normalized, smul_smul]
    rw [mul_inv_cancel₀ (by exact_mod_cast hp.ne'), one_smul]

def logicalWeights (h : ρ.PosSemidef) (s : S) := (base_psd c h s).isHermitian.eigenvalues
def U (h : ρ.PosSemidef) (s : S) : Op (L c s) :=
  (base_psd c h s).isHermitian.eigenvectorUnitary
def modes (h : ρ.PosSemidef) (s : S) := c.W s * (U c h s ⊗ₘ (1 : Op (D c s)))
def weights (h : ρ.PosSemidef) (s : S) (x : L c s × D c s) :=
  logicalWeights c h s x.1 * c.μ s x.2

omit [Fintype S] [DecidableEq S] in
theorem logical_sum (h : ρ.PosSemidef) (s : S) (hp : 0 < mass c ρ s) :
    ∑ i, logicalWeights c h s i = 1 := by
  have ht := (base_psd c h s).isHermitian.trace_eq_sum_eigenvalues
  have hb : (base c ρ s).trace = 1 := by
    simp only [base, dite_eq_left hp, normalized, trace_smul, trace_mass c h, smul_eq_mul]
    exact inv_mul_cancel₀ (by exact_mod_cast hp.ne')
  rw [hb] at ht
  apply Complex.ofReal_injective
  rw [Complex.ofReal_sum, Complex.ofReal_one]
  exact ht.symm

omit [Fintype S] [DecidableEq S] in
theorem modes_iso (h : ρ.PosSemidef) (s : S) :
    (modes c h s)ᴴ * modes c h s = 1 := by
  have hu : (U c h s)ᴴ * U c h s = 1 :=
    Unitary.coe_star_mul_self (base_psd c h s).isHermitian.eigenvectorUnitary
  exact matrix_isometry_mul _ _ (c.left s) (matrix_isometry_tensor _ _ hu (by simp))

omit [Fintype S] [DecidableEq S] in
theorem modes_orth (h : ρ.PosSemidef) (s t : S) (hne : s ≠ t) :
    (modes c h s)ᴴ * modes c h t = 0 := by
  unfold modes
  rw [conjTranspose_mul, Matrix.mul_assoc, ← Matrix.mul_assoc (c.W s)ᴴ, c.leftOrth _ _ hne,
    Matrix.zero_mul, Matrix.mul_zero]

omit [Fintype S] [DecidableEq S] in
theorem block_diagonal (h : ρ.PosSemidef) (s : S) :
    c.W s * (base c ρ s ⊗ₘ ancilla c s) * (c.W s)ᴴ =
    modes c h s * diagonal (fun x => (weights c h s x : ℂ)) * (modes c h s)ᴴ := by
  let Δ := diagonal (fun i => (logicalWeights c h s i : ℂ))
  have hb : base c ρ s = U c h s * Δ * (U c h s)ᴴ := by
    simpa [U, Δ, logicalWeights, Matrix.star_eq_conjTranspose, Matrix.mul_assoc, Function.comp_def]
      using (base_psd c h s).isHermitian.spectral_theorem
  have hd : Δ ⊗ₘ ancilla c s = diagonal (fun x => (weights c h s x : ℂ)) := by
    unfold Δ ancilla weights tensor
    rw [diagonal_kronecker_diagonal]
    simp
  let Z := U c h s ⊗ₘ (1 : Op (D c s))
  have eq : Z * (Δ ⊗ₘ ancilla c s) * Zᴴ = base c ρ s ⊗ₘ ancilla c s := by
    unfold Z
    rw [tensor_adjoint, ← mul_kronecker_mul, ← mul_kronecker_mul, ← hb]
    simp
  rw [← hd, ← eq, modes, conjTranspose_mul]
  simp only [Z, Matrix.mul_assoc]

omit [Fintype S] [DecidableEq S] in
theorem iso_card {I : Type*} [Fintype I] [DecidableEq I] (W : Matrix A I ℂ)
    (hw : Wᴴ * W = 1) : Fintype.card I ≤ Fintype.card A := by
  have he := (Matrix.rank_mul_le_right Wᴴ W).trans W.rank_le_card_height
  rwa [hw, Matrix.rank_one] at he

/- Spectrum of the normalized summand of block_reduction. -/
omit [Fintype S] [DecidableEq S] in
private theorem summand_spectrum [DecidableEq A] (h : ρ.PosSemidef) (s : S) (hp : 0 < mass c ρ s) :
    (c.W s * (normalized c ρ s hp ⊗ₘ ancilla c s) * (c.W s)ᴴ).charpoly =
      Polynomial.X ^ (Fintype.card A - Fintype.card (L c s × D c s)) *
        ∏ x, (Polynomial.X - Polynomial.C (weights c h s x : ℂ)) := by
  have hb := block_diagonal c h s
  rw [show base c ρ s = normalized c ρ s hp by simp [base, hp]] at hb
  rw [hb]
  exact isometric_diagonal_spectrum _ (modes_iso c h s) _ (iso_card _ (modes_iso c h s))

omit [DecidableEq S] in
theorem retained_sector (ρ : Op (Logical c)) (s : S) :
    leftRange c s * retained c ρ * leftRange c s =
      c.W s * (marginal c ρ s ⊗ₘ ancilla c s) * (c.W s)ᴴ := by
  classical
  rw [block_reduction, Matrix.mul_sum, Matrix.sum_mul, Finset.sum_eq_single s]
  · have h1 : leftRange c s * c.W s = c.W s := by
      rw [leftRange, Matrix.mul_assoc, c.left, Matrix.mul_one]
    have h2 : (c.W s)ᴴ * leftRange c s = (c.W s)ᴴ := by
      rw [leftRange, ← Matrix.mul_assoc, c.left, Matrix.one_mul]
    rw [← Matrix.mul_assoc, ← Matrix.mul_assoc, h1, Matrix.mul_assoc _ (c.W s)ᴴ, h2]
  · intro t _ ht
    have hz : leftRange c s * c.W t = 0 := by
      rw [leftRange, Matrix.mul_assoc, c.leftOrth _ _ (Ne.symm ht), Matrix.mul_zero]
    rw [← Matrix.mul_assoc, ← Matrix.mul_assoc, hz]
    simp
  · simp

omit [DecidableEq S] in
theorem block_spectrum [DecidableEq A] (h : ρ.PosSemidef) (s : S) (hp : 0 < mass c ρ s) :
    ((mass c ρ s : ℂ)⁻¹ • (leftRange c s * retained c ρ * leftRange c s)).charpoly =
      Polynomial.X ^ (Fintype.card A - Fintype.card (L c s × D c s)) *
        ∏ x, (Polynomial.X - Polynomial.C (weights c h s x : ℂ)) := by
  rw [retained_sector, ← Matrix.smul_mul, ← Matrix.mul_smul, ← smul_kronecker]
  exact summand_spectrum c h s hp

end
end QBDMathlib.Ch16.Cut
```

#### `QBDMathlib.Ch16.L16_7_6_ProductEntropy` (`code/lean-mathlib/QBDMathlib/Ch16/L16_7_6_ProductEntropy.lean`)

```lean
module

public import QBDMathlib.Ch16.CutSectorDefs

@[expose] public section

namespace QBDMathlib.Ch16.Cut
open Matrix
open scoped Kronecker
noncomputable section

open scoped ComplexOrder
variable {S A B : Type*} [Fintype S] [DecidableEq S] [Fintype A] [Fintype B]
variable (c : Code S A B)

omit [Fintype S] [DecidableEq S] [Fintype A] [Fintype B] in
theorem log_product (x y : ℝ) :
    x * y * Real.log (x * y) = y * (x * Real.log x) + x * (y * Real.log y) := by
  by_cases hx : x = 0
  · simp [hx]
  by_cases hy : y = 0
  · simp [hy]
  rw [Real.log_mul hx hy]
  ring

omit [Fintype S] [DecidableEq S] in
theorem product_entropy (p : A → ℝ) (q : B → ℝ)
    (hp : ∑ i, p i = 1) (hq : ∑ j, q j = 1) :
    shannonEntropy (fun x : A × B => p x.1 * q x.2) =
    shannonEntropy p + shannonEntropy q := by
  simp only [shannonEntropy_eq_neg_sum, Fintype.sum_prod_type, log_product, Finset.sum_add_distrib,
    ← Finset.sum_mul, ← Finset.mul_sum, hp, hq, one_mul, neg_add]

end
end QBDMathlib.Ch16.Cut
```

#### `QBDMathlib.Ch16.L16_7_7_OrthogonalMixture` (`code/lean-mathlib/QBDMathlib/Ch16/L16_7_7_OrthogonalMixture.lean`)

```lean
module

public import QBDMathlib.Ch16.L16_7_5_BlockSpectrum
public import QBDMathlib.Ch16.L16_7_6_ProductEntropy

@[expose] public section

namespace QBDMathlib.Ch16.Cut
open Matrix
open scoped Kronecker
noncomputable section

open scoped ComplexOrder
variable {S A B : Type*} [Fintype S] [DecidableEq S] [Fintype A] [Fintype B]
variable (c : Code S A B)

omit [Fintype S] [DecidableEq S] in
private theorem diagonal_entropy [DecidableEq A] {J : Type*} [Fintype J] [DecidableEq J]
    (W : Matrix A J ℂ) (hw : Wᴴ * W = 1) (q : J → ℝ) :
    vonNeumannEntropy (W * diagonal (fun j => (q j : ℂ)) * Wᴴ) = shannonEntropy q := by
  rw [vonNeumannEntropy, isometric_diagonal_spectrum W hw _ (iso_card W hw)]
  have hprod : (∏ i, (Polynomial.X - Polynomial.C (q i : ℂ))) ≠ 0 := by
    simp [Finset.prod_ne_zero_iff, Polynomial.X_sub_C_ne_zero]
  rw [Polynomial.roots_mul (mul_ne_zero (pow_ne_zero _ Polynomial.X_ne_zero) hprod),
    Polynomial.roots_pow, Polynomial.roots_X, Polynomial.roots_prod _ Finset.univ hprod]
  simp only [Polynomial.roots_X_sub_C, Multiset.bind_singleton, Multiset.map_add,
    Multiset.map_nsmul, Multiset.sum_add, Multiset.sum_nsmul, Multiset.map_singleton,
    Multiset.sum_singleton, Complex.zero_re, zero_mul, smul_zero, zero_add, Multiset.map_map,
    Function.comp_apply, Complex.ofReal_re, shannonEntropy_eq_neg_sum, Finset.sum]

variable {I : S → Type*} [∀ s, Fintype (I s)] [∀ s, DecidableEq (I s)]

theorem orthogonal_mixture [DecidableEq A]
    (W : ∀ s, Matrix A (I s) ℂ) (hw : ∀ s, (W s)ᴴ * W s = 1)
    (ho : ∀ s t, s ≠ t → (W s)ᴴ * W t = 0)
    (p : S → ℝ) (q : ∀ s, I s → ℝ) (hp : ∀ s, 0 ≤ p s)
    (hq : ∀ s, 0 < p s → ∑ i, q s i = 1) :
    vonNeumannEntropy (∑ s, (p s : ℂ) •
      (W s * diagonal (fun i => (q s i : ℂ)) * (W s)ᴴ)) =
    shannonEntropy p + ∑ s, p s * shannonEntropy (q s) := by
  let Z : Matrix A (Sigma I) ℂ := fun a x => W x.1 a x.2
  have hz : Zᴴ * Z = 1 := by
    ext ⟨s,i⟩ ⟨t,j⟩
    change ((W s)ᴴ * W t) i j = _
    by_cases h : s = t
    · subst t
      rw [hw]
      simp [Matrix.one_apply]
    · rw [ho _ _ h]
      simp [h]
  let r : Sigma I → ℝ := fun x => p x.1 * q x.1 x.2
  have eq : (∑ s, (p s : ℂ) • (W s * diagonal (fun i => (q s i : ℂ)) * (W s)ᴴ)) =
      Z * diagonal (fun x => (r x : ℂ)) * Zᴴ := by
    ext a b
    rw [Matrix.sum_apply, Matrix.mul_apply, Fintype.sum_sigma]
    apply Finset.sum_congr rfl
    intro s _
    rw [Matrix.smul_apply, smul_eq_mul, Matrix.mul_apply, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    rw [Matrix.mul_diagonal, Matrix.mul_diagonal]
    rw [conjTranspose_apply, conjTranspose_apply]
    simp only [r, Z, Complex.ofReal_mul]
    ring
  rw [eq, diagonal_entropy Z hz, shannonEntropy_eq_neg_sum, Fintype.sum_sigma]
  have row (s : S) : (∑ i, r ⟨s,i⟩ * Real.log (r ⟨s,i⟩)) =
      p s * Real.log (p s) + p s * ∑ i, q s i * Real.log (q s i) := by
    rcases (hp s).eq_or_lt with he | he
    · simp [r, ← he]
    simp only [r, log_product, Finset.sum_add_distrib, ← Finset.sum_mul, ← Finset.mul_sum,
      hq s he, one_mul]
  simp only [row, Finset.sum_add_distrib, shannonEntropy_eq_neg_sum, mul_neg, Finset.sum_neg_distrib,
    neg_add]

end
end QBDMathlib.Ch16.Cut
```

#### `QBDMathlib.Ch16.T16_7_2_RecordedSectorEntropy` (`code/lean-mathlib/QBDMathlib/Ch16/T16_7_2_RecordedSectorEntropy.lean`)

```lean
module

public import QBDMathlib.Ch16.L16_7_7_OrthogonalMixture

@[expose] public section

namespace QBDMathlib.Ch16.Cut
open QBDMathlib.Core.Matrix
open Matrix
open scoped Kronecker
noncomputable section

open scoped ComplexOrder
variable {S A B : Type*} [Fintype S] [DecidableEq S] [Fintype A] [Fintype B]
variable (c : Code S A B)

variable {ρ : Op (Logical c)}

omit [DecidableEq S] in
theorem mass_sum (ht : ρ.trace = 1) : ∑ s, mass c ρ s = 1 := by
  have eq : ∑ s, (marginal c ρ s).trace = ρ.trace := by
    simp only [Matrix.trace, diag_apply, marginal, Matrix.sum_apply, submatrix_apply,
      Fintype.sum_sigma, Fintype.sum_prod_type]
  rw [← Complex.one_re, ← ht, ← eq, Complex.re_sum]
  rfl

theorem offset_trace (ρ : Op (Logical c)) :
    (ρ * offset c).trace.re = ∑ s, mass c ρ s * shannonEntropy (c.μ s) := by
  have eq : offset c = diagonal (fun x : Logical c => (shannonEntropy (c.μ x.1) : ℂ)) := by
    ext x y
    by_cases h : x = y
    · subst y
      simp [offset, sectorProjection, Matrix.sum_apply]
    · simp [offset, sectorProjection, Matrix.sum_apply, h]
  rw [eq, Matrix.trace, Fintype.sum_sigma, Complex.re_sum]
  apply Finset.sum_congr rfl
  intro s _
  simp [mass, marginal, Matrix.trace, diag_apply, Fintype.sum_prod_type, Matrix.mul_diagonal,
    Matrix.sum_apply, Complex.re_sum, Finset.sum_mul]

theorem recorded_sector_entropy [DecidableEq A] (hρ : ρ.PosSemidef ∧ ρ.trace = 1) :
    vonNeumannEntropy (retained c ρ) = shannonEntropy (mass c ρ) +
      (∑ s, mass c ρ s * dataEntropy c ρ s) + (ρ * offset c).trace.re := by
  have h := hρ.1
  have hq (s : S) (hp : 0 < mass c ρ s) : ∑ x, weights c h s x = 1 := by
    simp only [weights, Fintype.sum_prod_type, ← Finset.mul_sum, c.norm, mul_one,
      logical_sum c h s hp]
  have eq := orthogonal_mixture (modes c h) (modes_iso c h) (modes_orth c h)
    (mass c ρ) (weights c h) (mass_nonneg c h) hq
  have block (s : S) :
      c.W s * (marginal c ρ s ⊗ₘ ancilla c s) * (c.W s)ᴴ =
      (mass c ρ s : ℂ) •
        (modes c h s * diagonal (fun x => (weights c h s x : ℂ)) * (modes c h s)ᴴ) := by
    rw [← block_diagonal c h, ← Matrix.smul_mul, ← Matrix.mul_smul,
      ← smul_kronecker, rescale c h]
  rw [block_reduction, Finset.sum_congr rfl (fun s _ => block s), eq, offset_trace, add_assoc,
    ← Finset.sum_add_distrib]
  congr 1
  apply Finset.sum_congr rfl
  intro s _
  rcases (mass_nonneg c h s).eq_or_lt with he | hp
  · rw [← he]; simp
  have he : dataEntropy c ρ s = shannonEntropy (logicalWeights c h s) := by
    have hb := vonNeumannEntropy_eq_shannon (base_psd c h s).isHermitian
    change vonNeumannEntropy (base c ρ s) = shannonEntropy (logicalWeights c h s) at hb
    rw [← hb]
    simp [dataEntropy, base, hp]
  rw [he, ← mul_add, ← product_entropy _ _ (logical_sum c h s hp) (c.norm s)]
  rfl

theorem flat_bell [DecidableEq A] [Unique S] (hρ : ρ.PosSemidef ∧ ρ.trace = 1)
    (flat : ∀ k, c.μ default k = (c.d default : ℝ)⁻¹) :
    vonNeumannEntropy (retained c ρ) =
    vonNeumannEntropy (marginal c ρ default) + Real.log (c.d default) := by
  have hm := mass_sum c hρ.2
  rw [Fintype.sum_unique] at hm
  have ha : shannonEntropy (c.μ default) = Real.log (c.d default) := by
    have e : ∀ k, Real.log (c.μ default k) = -Real.log (c.d default) :=
      fun k => by rw [flat, Real.log_inv]
    simp only [shannonEntropy_eq_neg_sum, e, ← Finset.sum_mul, c.norm, one_mul, neg_neg]
  rw [recorded_sector_entropy c hρ, offset_trace, Fintype.sum_unique, Fintype.sum_unique, ha]
  simp [shannonEntropy_eq_neg_sum, hm, dataEntropy, normalized]

end
end QBDMathlib.Ch16.Cut
```

#### `QBDMathlib.Ch16.SectorRecoveryDefs` (`code/lean-mathlib/QBDMathlib/Ch16/SectorRecoveryDefs.lean`)

```lean
module

public import QBDMathlib.Ch16.L16_7_4_SectorErasure

@[expose] public section

namespace QBDMathlib.Ch16.Cut
open QBDMathlib.Core.Matrix
open Matrix
open scoped Kronecker ComplexOrder
noncomputable section

variable {S A B : Type*} [Fintype S] [Fintype A] [Fintype B] (c : Code S A B)

abbrev Data := Σ s, L c s
def compress (X : Op A) (s : S) := (c.W s)ᴴ * X * c.W s
def strip (X : Op A) (s : S) := partialTrace (compress c X s)
def success (s : S) (k : D c s) : Matrix (L c s) A ℂ :=
  ((c.W s)ᴴ).submatrix (fun i => (i,k)) id
def imageP := ∑ s, leftRange c s
variable [DecidableEq A]
def reject := (1 : Op A) - imageP c

variable [DecidableEq S]
/-- The fallback is a basis state of the direct sum, selected once per decoder. -/
def flagVec (p : Data c) (s : S) (i : L c s) : ℂ := if (⟨s,i⟩ : Data c) = p then 1 else 0
def fallback (p : Data c) (s : S) : Op (L c s) := vecMulVec (flagVec c p s) (star (flagVec c p s))
def failure (p : Data c) (s : S) (a : A) : Matrix (L c s) A ℂ :=
  fun i b => flagVec c p s i * reject c a b

def decode (p : Data c) (s : S) : Op A →ₗ[ℂ] Op (L c s) where
  toFun X := (∑ k, success c s k * X * (success c s k)ᴴ) +
    ∑ a, failure c p s a * X * (failure c p s a)ᴴ
  map_add' X Y := by simp only [Matrix.mul_add, Matrix.add_mul, Finset.sum_add_distrib]; abel
  map_smul' z X := by simp [Matrix.mul_smul, Matrix.smul_mul, Finset.smul_sum, smul_add]

def liftRef {F I J : Type*} (Φ : Op I →ₗ[ℂ] Op J) (X : Op (F × I)) : Op (F × J) :=
  fun x y => Φ (X.submatrix (Prod.mk x.1) (Prod.mk y.1)) x.2 y.2

abbrev exchange : Code S B A where
  l := c.r
  r := c.l
  d := c.d
  μ := c.μ
  nonneg := c.nonneg
  norm := c.norm
  W := c.V
  V := c.W
  left := c.right
  right := c.left
  leftOrth := c.rightOrth
  rightOrth := c.leftOrth

def flipLogical : Logical (exchange c) ≃ Logical c where
  toFun x := ⟨x.1,x.2.swap⟩
  invFun x := ⟨x.1,x.2.swap⟩
  left_inv _ := rfl
  right_inv _ := rfl

def observable (X : ∀ s, Op (L c s)) : Op (Logical c) :=
  blockDiagonal' fun s => X s ⊗ₘ (1 : Op (R c s))
def leftAlg : Set (Op (Logical c)) := Set.range (observable c)
def flipOp (X : Op (Logical c)) := X.submatrix (flipLogical c) (flipLogical c)
def rightAlg : Set (Op (Logical c)) := {X | flipOp c X ∈ leftAlg (exchange c)}
def commutant {I : Type*} [Fintype I] (M : Set (Op I)) : Set (Op I) :=
  {Y | ∀ X ∈ M, X * Y = Y * X}

end
end QBDMathlib.Ch16.Cut
```

#### `QBDMathlib.Ch16.L16_8_3_Compression` (`code/lean-mathlib/QBDMathlib/Ch16/L16_8_3_Compression.lean`)

```lean
module

public import QBDMathlib.Ch16.SectorRecoveryDefs

@[expose] public section

namespace QBDMathlib.Ch16.Cut
open QBDMathlib.Core.Matrix
open Matrix
open scoped Kronecker ComplexOrder
noncomputable section

variable {S A B : Type*} [Fintype S] [Fintype A] [Fintype B] (c : Code S A B)

theorem compress_retained (ρ : Op (Logical c)) (s : S) :
    compress c (retained c ρ) s = marginal c ρ s ⊗ₘ ancilla c s := by
  classical
  rw [compress, block_reduction, Matrix.mul_sum, Matrix.sum_mul, Finset.sum_eq_single s]
  · simp only [← Matrix.mul_assoc, c.left, Matrix.one_mul]
    rw [Matrix.mul_assoc, c.left, Matrix.mul_one]
  · intro t _ h
    simp [← Matrix.mul_assoc, c.leftOrth s t (Ne.symm h)]
  · simp

variable {F : Type*} [Fintype F] [DecidableEq F]
/-- Keep f,g independent. This includes off-diagonal reference coherences. -/
theorem reference_reduction (ρ : Op (F × Logical c)) (f g : F) (a b : A) :
    (∑ z, (((1 : Op F) ⊗ₘ encoder c) * ρ * ((1 : Op F) ⊗ₘ encoder c)ᴴ)
      (f,a,z) (g,b,z)) =
    (∑ s, c.W s * (marginal c (ρ.submatrix (Prod.mk f) (Prod.mk g)) s ⊗ₘ ancilla c s)
      * (c.W s)ᴴ) a b := by
  rw [← block_reduction]
  simp [retained, partialTrace, Matrix.mul_apply, Fintype.sum_prod_type, Matrix.one_apply,
    kroneckerMap_apply, ite_mul]
  apply Finset.sum_congr rfl
  intro z _
  rw [Finset.sum_eq_single g]
  · simp
  · intro x _ hx
    simp [Ne.symm hx]
  · simp

end
end QBDMathlib.Ch16.Cut
```

#### `QBDMathlib.Ch16.L16_8_4_AncillaTrace` (`code/lean-mathlib/QBDMathlib/Ch16/L16_8_4_AncillaTrace.lean`)

```lean
module

public import QBDMathlib.Ch16.L16_8_3_Compression

@[expose] public section

namespace QBDMathlib.Ch16.Cut
open Matrix
open scoped Kronecker ComplexOrder
noncomputable section

variable {S A B : Type*} [Fintype S] [Fintype A] [Fintype B] (c : Code S A B)

theorem strip_retained (ρ : Op (Logical c)) (s : S) :
    strip c (retained c ρ) s = marginal c ρ s := by
  rw [strip, compress_retained]
  ext i j
  simp [partialTrace, kroneckerMap_apply, ancilla, ← Finset.mul_sum, ← Complex.ofReal_sum, c.norm]

omit [Fintype S] in
theorem success_map (X : Op A) (s : S) :
    (∑ k, success c s k * X * (success c s k)ᴴ) = strip c X s := by
  ext i j
  simp [strip, partialTrace, compress, success, Matrix.sum_apply, Matrix.mul_apply]

end
end QBDMathlib.Ch16.Cut
```

#### `QBDMathlib.Ch16.L16_8_5_SuccessEffect` (`code/lean-mathlib/QBDMathlib/Ch16/L16_8_5_SuccessEffect.lean`)

```lean
module

public import QBDMathlib.Ch16.L16_8_4_AncillaTrace

@[expose] public section

namespace QBDMathlib.Ch16.Cut
open Matrix
open scoped Kronecker ComplexOrder
noncomputable section

variable {S A B : Type*} [Fintype S] [Fintype A] [Fintype B] (c : Code S A B)

theorem success_effect :
    (∑ s, ∑ k, (success c s k)ᴴ * success c s k) = imageP c := by
  apply Finset.sum_congr rfl
  intro s _
  ext a b
  simp [success, leftRange, Matrix.sum_apply, Matrix.mul_apply, Fintype.sum_prod_type]
  rw [Finset.sum_comm]

theorem image_action (s : S) : imageP c * c.W s = c.W s := by
  classical
  rw [imageP, Matrix.sum_mul, Finset.sum_eq_single s]
  · simp [leftRange, Matrix.mul_assoc, c.left]
  · intro t _ ht
    simp [leftRange, Matrix.mul_assoc, c.leftOrth t s ht]
  · simp

theorem image_idem : imageP c * imageP c = imageP c := by
  conv_lhs => rhs; unfold imageP
  rw [Matrix.mul_sum]
  simp only [leftRange, ← Matrix.mul_assoc, image_action]
  rfl

variable [DecidableEq A]
theorem reject_hermitian : (reject c)ᴴ = reject c := by
  simp [reject, imageP, leftRange, Matrix.conjTranspose_sum]

theorem reject_idem : reject c * reject c = reject c := by
  simp [reject, Matrix.sub_mul, Matrix.mul_sub, image_idem]

theorem reject_retained (ρ : Op (Logical c)) : reject c * retained c ρ = 0 := by
  rw [block_reduction, Matrix.mul_sum]
  apply Finset.sum_eq_zero
  intro s _
  have h : reject c * c.W s = 0 := by simp [reject, Matrix.sub_mul, image_action]
  simp [← Matrix.mul_assoc, h]

end
end QBDMathlib.Ch16.Cut
```

#### `QBDMathlib.Ch16.L16_8_6_Replacement` (`code/lean-mathlib/QBDMathlib/Ch16/L16_8_6_Replacement.lean`)

```lean
module

public import QBDMathlib.Ch16.L16_8_5_SuccessEffect

@[expose] public section

namespace QBDMathlib.Ch16.Cut
open QBDMathlib.Core.Matrix
open Matrix
open scoped Kronecker ComplexOrder
noncomputable section

variable {S A B : Type*} [Fintype S] [Fintype A] [Fintype B] (c : Code S A B)

variable [DecidableEq S] [DecidableEq A] (p : Data c)

omit [DecidableEq A] [Fintype S] in
theorem fallback_positive (s : S) : (fallback c p s).PosSemidef :=
  posSemidef_vecMulVec_self_star _

omit [DecidableEq A] in
theorem fallback_trace : (∑ s, (fallback c p s).trace) = 1 := by
  change (∑ s, ∑ i, flagVec c p s i * star (flagVec c p s i)) = 1
  rw [← Fintype.sum_sigma (fun x : Data c => flagVec c p x.1 x.2 * star (flagVec c p x.1 x.2))]
  rw [Finset.sum_eq_single p]
  · simp [flagVec]
  · intro x _ hx
    simp [flagVec, hx]
  · simp

theorem failure_effect :
    (∑ s, ∑ a, (failure c p s a)ᴴ * failure c p s a) = reject c := by
  ext b d
  have e : (reject c)ᴴ * reject c = reject c := by rw [reject_hermitian, reject_idem]
  conv_rhs => rw [← e]
  simp only [Matrix.sum_apply, Matrix.mul_apply, conjTranspose_apply, failure]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro a _
  have h := fallback_trace c p
  change (∑ s, ∑ i, flagVec c p s i * star (flagVec c p s i)) = 1 at h
  rw [← one_mul (star (reject c a b) * reject c a d), ← h]
  simp only [Finset.sum_mul, star_mul]
  exact Finset.sum_congr rfl fun s _ => Finset.sum_congr rfl fun i _ => by ring

theorem replacement_map (X : Op A) (s : S) :
    (∑ a, failure c p s a * X * (failure c p s a)ᴴ) =
      (reject c * X).trace • fallback c p s := by
  have h : (reject c * X * (reject c)ᴴ).trace = (reject c * X).trace := by
    rw [trace_mul_cycle, reject_hermitian, reject_idem]
  rw [← h]
  ext i j
  simp only [Matrix.sum_apply, Matrix.mul_apply, failure, conjTranspose_apply,
    Matrix.smul_apply, smul_eq_mul, fallback, vecMulVec_apply, Pi.star_apply,
    trace, diag_apply, Finset.sum_mul, star_mul]
  exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ =>
    Finset.sum_congr rfl fun d _ => by ring

theorem decode_formula (X : Op A) (s : S) :
    decode c p s X = strip c X s + (reject c * X).trace • fallback c p s := by
  simp only [decode, LinearMap.coe_mk, AddHom.coe_mk, success_map, replacement_map]

theorem decode_image (ρ : Op (Logical c)) (s : S) :
    decode c p s (retained c ρ) = marginal c ρ s := by
  rw [decode_formula, strip_retained, reject_retained, trace_zero, zero_smul, add_zero]

theorem decode_tp (X : Op A) : (∑ s, (decode c p s X).trace) = X.trace := by
  have h : imageP c + reject c = 1 := by unfold reject; abel
  calc
    _ = ((imageP c + reject c) * X).trace := by
      rw [← success_effect, ← failure_effect c p]
      simp only [decode, LinearMap.coe_mk, AddHom.coe_mk, Matrix.add_mul, Matrix.sum_mul,
        trace_add, trace_sum, Finset.sum_add_distrib]
      congr 1
      · exact Finset.sum_congr rfl fun s _ => Finset.sum_congr rfl fun k _ =>
          trace_mul_cycle _ _ _
      · exact Finset.sum_congr rfl fun s _ => Finset.sum_congr rfl fun a _ =>
          trace_mul_cycle _ _ _
    _ = _ := by rw [h, Matrix.one_mul]

omit [Fintype S] [DecidableEq S] [DecidableEq A] in
theorem sandwich_entry {F I : Type*} [Fintype F] [DecidableEq F]
    (K : Matrix I A ℂ) (X : Op (F × A)) (f g : F) (i j : I) :
    (K * X.submatrix (Prod.mk f) (Prod.mk g) * Kᴴ) i j =
      (((1 : Op F) ⊗ₘ K) * X * ((1 : Op F) ⊗ₘ K)ᴴ) (f,i) (g,j) := by
  simp [Matrix.mul_apply, Fintype.sum_prod_type, Matrix.one_apply, kroneckerMap_apply, ite_mul]
  rw [Finset.sum_eq_single g]
  · simp
  · intro x _ hx
    simp [Ne.symm hx]
  · simp

theorem decode_cp {F : Type*} [Fintype F] (X : Op (F × A)) (h : X.PosSemidef) (s : S) :
    (liftRef (decode c p s) X).PosSemidef := by
  classical
  let T := fun K : Matrix (L c s) A ℂ => ((1 : Op F) ⊗ₘ K) * X * ((1 : Op F) ⊗ₘ K)ᴴ
  have e : liftRef (decode c p s) X =
      (∑ k, T (success c s k)) + ∑ a, T (failure c p s a) := by
    ext ⟨f,i⟩ ⟨g,j⟩
    simp only [liftRef, decode, LinearMap.coe_mk, AddHom.coe_mk, Matrix.add_apply,
      Matrix.sum_apply, sandwich_entry, T]
  rw [e]
  exact (posSemidef_sum _ fun k _ => h.mul_mul_conjTranspose_same _).add
    (posSemidef_sum _ fun a _ => h.mul_mul_conjTranspose_same _)

end
end QBDMathlib.Ch16.Cut
```

#### `QBDMathlib.Ch16.L16_8_7_MutualCommutants` (`code/lean-mathlib/QBDMathlib/Ch16/L16_8_7_MutualCommutants.lean`)

```lean
module

public import QBDMathlib.Ch16.SectorRecoveryDefs

@[expose] public section

namespace QBDMathlib.Ch16.Cut
open Matrix
open scoped Kronecker ComplexOrder
noncomputable section

variable {S A B : Type*} [Fintype S] [Fintype A] [Fintype B] (c : Code S A B)

variable [DecidableEq S]

theorem obs_row (X : ∀ s, Op (L c s)) (Y : Op (Logical c)) (s : S)
    (i : L c s) (j : R c s) (y : Logical c) :
    (observable c X * Y) ⟨s,i,j⟩ y = ∑ k, X s i k * Y ⟨s,k,j⟩ y := by
  rw [Matrix.mul_apply, Fintype.sum_sigma, Finset.sum_eq_single s]
  · simp [observable, Fintype.sum_prod_type, blockDiagonal'_apply_eq, kroneckerMap_apply,
      Matrix.one_apply, mul_ite, ite_mul]
  · intro t _ ht
    exact Finset.sum_eq_zero fun z _ => by
      rw [observable, blockDiagonal'_apply_ne _ _ _ (Ne.symm ht), zero_mul]
  · simp

theorem obs_col (X : ∀ s, Op (L c s)) (Y : Op (Logical c)) (s : S)
    (i : L c s) (j : R c s) (y : Logical c) :
    (Y * observable c X) y ⟨s,i,j⟩ = ∑ k, Y y ⟨s,k,j⟩ * X s k i := by
  rw [Matrix.mul_apply, Fintype.sum_sigma, Finset.sum_eq_single s]
  · simp [observable, Fintype.sum_prod_type, blockDiagonal'_apply_eq, kroneckerMap_apply,
      Matrix.one_apply, mul_ite]
  · intro t _ ht
    exact Finset.sum_eq_zero fun z _ => by
      rw [observable, blockDiagonal'_apply_ne _ _ _ ht, mul_zero]
  · simp

omit [Fintype S] in
theorem central_mem (s : S) : sectorProjection c s ∈ leftAlg c := by
  refine ⟨fun t => if t = s then 1 else 0, ?_⟩
  ext ⟨t,i,j⟩ ⟨u,k,l⟩
  by_cases h : t = u
  · subst u
    by_cases ht : t = s <;> simp [observable, blockDiagonal'_apply_eq, sectorProjection,
      diagonal_apply, kroneckerMap_apply, Matrix.one_apply, ht, mul_ite, ite_and]
    split_ifs <;> rfl
  · rw [observable, blockDiagonal'_apply_ne _ _ _ h]
    simp [sectorProjection, h]

theorem cross_zero {Y : Op (Logical c)} (h : Y ∈ commutant (leftAlg c))
    (x y : Logical c) (hne : x.1 ≠ y.1) : Y x y = 0 := by
  have e := congrArg (fun M : Op (Logical c) => M x y) (h _ (central_mem c x.1))
  simpa [sectorProjection, diagonal_mul, mul_diagonal, Ne.symm hne] using e

theorem commutes {Y : Op (Logical c)} (h : Y ∈ rightAlg c) :
    Y ∈ commutant (leftAlg c) := by
  obtain ⟨Z,hZ⟩ := h
  rintro _ ⟨X,rfl⟩
  have val (s t : S) (i : L c s) (j : R c s) (k : L c t) (l : R c t) :
      Y ⟨s,i,j⟩ ⟨t,k,l⟩ = observable (exchange c) Z ⟨s,j,i⟩ ⟨t,l,k⟩ :=
    congrArg (fun M : Op (Logical (exchange c)) => M ⟨s,j,i⟩ ⟨t,l,k⟩) hZ.symm
  ext ⟨s,i,j⟩ ⟨t,k,l⟩
  rw [obs_row, obs_col]
  simp_rw [val, observable]
  by_cases e : s = t
  · subst t
    simp [blockDiagonal'_apply_eq, kroneckerMap_apply, Matrix.one_apply, mul_ite, mul_comm]
  · simp [blockDiagonal'_apply_ne _ _ _ e]

theorem left_commutant : commutant (leftAlg c) = rightAlg c := by
  classical
  apply Set.Subset.antisymm _ (fun _ => commutes c)
  intro Y h
  let Z : ∀ s, Op (R c s) := fun s =>
    if hL : Nonempty (L c s) then
      Y.submatrix (fun j => ⟨s,Classical.choice hL,j⟩) (fun j => ⟨s,Classical.choice hL,j⟩)
    else 0
  refine ⟨Z, ?_⟩
  ext ⟨s,j,i⟩ ⟨t,l,k⟩
  change observable (exchange c) Z _ _ = Y ⟨s,i,j⟩ ⟨t,k,l⟩
  by_cases e : s = t
  · subst t
    have hL : Nonempty (L c s) := ⟨i⟩
    let a := Classical.choice hL
    let X : ∀ u, Op (L c u) := fun u => if hu : s = u then
      single (hu ▸ a) (hu ▸ i) 1 else 0
    have hx : X s = single a i 1 := by simp [X]
    have eq := congrArg (fun M : Op (Logical c) => M ⟨s,a,j⟩ ⟨s,k,l⟩)
      (h _ ⟨X,rfl⟩)
    change (observable c X * Y) ⟨s,a,j⟩ ⟨s,k,l⟩ = (Y * observable c X) ⟨s,a,j⟩ ⟨s,k,l⟩ at eq
    rw [obs_row, obs_col, hx] at eq
    simp [Matrix.single_apply, ite_mul, mul_ite, ite_and] at eq
    simpa [observable, blockDiagonal'_apply_eq, kroneckerMap_apply, Matrix.one_apply,
      Z, hL, mul_ite, a] using eq.symm
  · rw [observable, blockDiagonal'_apply_ne _ _ _ e, cross_zero c h _ _ e]

omit [DecidableEq S] in
theorem flip_mul (X Y : Op (Logical c)) :
    flipOp c (X * Y) = flipOp c X * flipOp c Y :=
  (submatrix_mul_equiv X Y (flipLogical c) (flipLogical c) (flipLogical c)).symm

theorem right_commutant : commutant (rightAlg c) = leftAlg c := by
  ext Y
  constructor
  · intro h
    change flipOp c Y ∈ rightAlg (exchange c)
    rw [← left_commutant]
    intro Z hz
    have e := congrArg (flipOp c) (h (flipOp (exchange c) Z) hz)
    rw [flip_mul, flip_mul] at e
    exact e
  · intro h X hx
    exact (commutes c hx Y h).symm

end
end QBDMathlib.Ch16.Cut
```

#### `QBDMathlib.Ch16.T16_8_2_SectorwiseComplementaryRecovery` (`code/lean-mathlib/QBDMathlib/Ch16/T16_8_2_SectorwiseComplementaryRecovery.lean`)

```lean
module

public import QBDMathlib.Ch16.L16_8_6_Replacement
public import QBDMathlib.Ch16.L16_8_7_MutualCommutants

@[expose] public section

namespace QBDMathlib.Ch16.Cut
open QBDMathlib.Core.Matrix
open Matrix
open scoped Kronecker ComplexOrder
noncomputable section

variable {S A B : Type*} [Fintype S] [Fintype A] [Fintype B] (c : Code S A B)

omit [Fintype S] in
theorem encoder_exchange :
    encoder (exchange c) = (encoder c).submatrix Prod.swap (flipLogical c) := by
  ext ⟨b,a⟩ ⟨s,j,i⟩
  simp [encoder, flipLogical, exchange, amp, mul_right_comm]

theorem exchange_joint (X : Op (Logical c)) :
    encoder (exchange c) * flipOp c X * (encoder (exchange c))ᴴ =
      (encoder c * X * (encoder c)ᴴ).submatrix Prod.swap Prod.swap := by
  rw [encoder_exchange, flipOp, submatrix_mul_equiv, Matrix.conjTranspose_submatrix,
    submatrix_mul_equiv]

theorem density_inhabited (X : Op (Logical c)) (h : X.trace = 1) :
    Nonempty (Logical c) := by
  by_contra! hn
  simp [trace] at h

variable {F : Type*} [Fintype F] [DecidableEq F]
def joint (ρ : Op (F × Logical c)) :=
  ((1 : Op F) ⊗ₘ encoder c) * ρ * ((1 : Op F) ⊗ₘ encoder c)ᴴ

def sideA (ρ : Op (F × Logical c)) : Op (F × A) :=
  fun x y => ∑ b, joint c ρ (x.1,x.2,b) (y.1,y.2,b)
def sideB (ρ : Op (F × Logical c)) : Op (F × B) :=
  fun x y => ∑ a, joint c ρ (x.1,a,x.2) (y.1,a,y.2)

theorem left_slice (ρ : Op (F × Logical c)) (f g : F) :
    (sideA c ρ).submatrix (Prod.mk f) (Prod.mk g) =
      retained c (ρ.submatrix (Prod.mk f) (Prod.mk g)) := by
  rw [block_reduction]
  ext a b
  exact reference_reduction c ρ f g a b

theorem right_slice (ρ : Op (F × Logical c)) (f g : F) :
    (sideB c ρ).submatrix (Prod.mk f) (Prod.mk g) =
      retained (exchange c) (flipOp c (ρ.submatrix (Prod.mk f) (Prod.mk g))) := by
  rw [retained, exchange_joint]
  ext b d
  exact Finset.sum_congr rfl fun a _ => (sandwich_entry (encoder c) ρ f g (a,b) (a,d)).symm

variable [DecidableEq S] [DecidableEq A] [DecidableEq B]

/-- Both maps are fixed before the reference and input are supplied.
Their channel laws are decode_cp and decode_tp. -/
theorem sectorwiseComplementaryRecovery (p : Data c) (q : Data (exchange c))
    (ρ : Op (F × Logical c)) (s : S) (f g : F) :
    ((liftRef (decode c p s) (sideA c ρ)).submatrix (Prod.mk f) (Prod.mk g),
     (liftRef (decode (exchange c) q s) (sideB c ρ)).submatrix (Prod.mk f) (Prod.mk g)) =
    (marginal c (ρ.submatrix (Prod.mk f) (Prod.mk g)) s,
     marginal (exchange c) (flipOp c (ρ.submatrix (Prod.mk f) (Prod.mk g))) s) := by
  change (decode c p s ((sideA c ρ).submatrix (Prod.mk f) (Prod.mk g)),
    decode (exchange c) q s ((sideB c ρ).submatrix (Prod.mk f) (Prod.mk g))) = _
  rw [left_slice, right_slice, decode_image, decode_image]

omit [Fintype S] [DecidableEq S] [DecidableEq A] [DecidableEq B] in
theorem replacement_points (x : Logical c) : Nonempty (Data c × Data (exchange c)) :=
  ⟨⟨⟨x.1,x.2.1⟩,⟨x.1,x.2.2⟩⟩⟩

omit [DecidableEq A] [DecidableEq B] in
theorem restriction_pairing (ρ : Op (Logical c)) (X : ∀ s, Op (L c s)) :
    (observable c X * ρ).trace = ∑ s, (X s * marginal c ρ s).trace := by
  rw [trace, Fintype.sum_sigma]
  apply Finset.sum_congr rfl
  intro s _
  rw [Fintype.sum_prod_type, trace]
  apply Finset.sum_congr rfl
  intro i _
  simp only [diag_apply, obs_row, marginal, Matrix.mul_sum, Matrix.sum_apply]
  rfl

end
end QBDMathlib.Ch16.Cut
```

#### `QBDMathlib.Ch17.OffsetWitnessDefs` (`code/lean-mathlib/QBDMathlib/Ch17/OffsetWitnessDefs.lean`)

```lean
module

public import QBDMathlib.Ch16.T16_7_2_RecordedSectorEntropy
public import QBDMathlib.Ch16.T16_8_2_SectorwiseComplementaryRecovery

@[expose] public section

namespace QBDMathlib.Ch17.Offset
open Matrix QBDMathlib.Ch16 QBDMathlib.Ch16.Cut
open scoped ComplexOrder
noncomputable section

abbrev Bit := Bool
abbrev Leg := Bit × Bit
abbrev Raw := Bit × Bit
abbrev Half := Raw × Raw
abbrev Quad := Half × Half
abbrev Site := Bit × Raw
abbrev Side := Site × Site
abbrev World := Side × Side

def turn {α : Type} (x : (α × α) × (α × α)) :=
  ((x.2.1,x.1.2),(x.1.1,x.2.2))

def order {α : Type} (b : Bool) : ((α × α) × (α × α)) ≃ ((α × α) × (α × α)) :=
  if b then ⟨turn, turn, fun _ => rfl, fun _ => rfl⟩ else Equiv.refl _

def r : ℂ := Real.sqrt (1/2)
def sign (s : Bit) : ℂ := if s then -1 else 1
def basis (b : Bool) : Op Bit := if b then
  fun i j => if i then sign j * r else r else 1

def δ {α : Type} [DecidableEq α] (x y : α) : ℂ := if x = y then 1 else 0

/-- Ordered as XY | ZW. The leg equations are internal for zero and crossing for one. -/
def raw : Matrix Quad Bit ℂ := fun ⟨⟨⟨x,a⟩,⟨y,b⟩⟩,⟨⟨z,c⟩,⟨w,d⟩⟩⟩ s =>
  if y = (x ^^ s) ∧ z = y ∧ w = x ∧
    (if s then a = c ∧ b = d else a = b ∧ c = d) then r / 2 else 0

def Slots : Bool → Bit → Type
  | false, false => Bit
  | false, true => Bit × Leg
  | true, _ => Leg

instance slotsFin (b s : Bool) : Fintype (Slots b s) := by
  cases b <;> cases s <;> simp [Slots] <;> infer_instance

instance slotsEq (b s : Bool) : DecidableEq (Slots b s) := by
  cases b <;> cases s <;> simp [Slots] <;> infer_instance

def pt (t : Bit) (l : Leg) : Half := ((t,l.1),(t,l.2))
def flipLeg (d : Bool) (l : Leg) := if d then l.swap else l

/-- d=true denotes the second side. Across ZY | XW the leg order reverses. -/
def mode (d : Bool) : (b s : Bool) → Matrix Half (Slots b s) ℂ
  | false, false => fun x t => r * (δ x (pt t (false,false)) + δ x (pt t (true,true)))
  | false, true => fun x k => δ x ((k.1 ^^ d,k.2.1),(!(k.1 ^^ d),k.2.2))
  | true, s => fun x l => r * (δ x (pt false (flipLeg d l)) +
      sign s * δ x (pt true (flipLeg d l).swap))

theorem rr : r * r = 1 / 2 := by
  rw [r, ← Complex.ofReal_mul, Real.mul_self_sqrt (by norm_num)]
  norm_num

@[simp] theorem star_r : star r = r := by simp [r]

theorem unitBasis (b : Bool) : (basis b)ᴴ * basis b = 1 := by
  cases b
  · simp [basis]
  ext i j
  simp only [Matrix.mul_apply, conjTranspose_apply]
  cases i <;> cases j <;>
    simp [basis, sign, rr]
  simp only [starRingEnd_apply, star_r, rr]
  ring

theorem basisStar (b : Bool) : (basis b)ᴴ = basis b := by
  ext i j
  rw [conjTranspose_apply]
  cases b <;> cases i <;> cases j <;> simp [basis, sign]

theorem basisMul (b f : Bool) : basis f * basis b = basis (b ^^ f) := by
  cases f
  · simp [basis]
  cases b
  · change basis true * 1 = basis true
    simp
  have h := unitBasis true
  rw [basisStar] at h
  exact h

end
end QBDMathlib.Ch17.Offset
```

#### `QBDMathlib.Ch17.MarkedNetworkDefs` (`code/lean-mathlib/QBDMathlib/Ch17/MarkedNetworkDefs.lean`)

```lean
module

public import QBDMathlib.Ch17.T17_1_2_CompatibleIsometricLift
public import Mathlib.Algebra.BigOperators.Option

@[expose] public section

namespace QBDMathlib.Ch17.Marked
open Matrix
noncomputable section

abbrev Slot := Fin 3
/-- None is C, some e is P_e. Tick zero embeds as C. -/
abbrev Input := Option Slot
/-- The right summand is C_e, distinct from the old C. -/
abbrev Label := Input ⊕ Slot
abbrev History := Fin 3 × Input

def closed : Label → Bool
  | .inl (some _) => false
  | _ => true

def height : Label → Slot → Option ℕ
  | .inl g, e => if g = some e then none else some 0
  | .inr j, e => some (if j = e then 1 else 0)

def firstHistory : Input → History
  | none => (1, none)
  | some e => (0, some e)

def secondHistory : Label → History
  | .inl none => (2, none)
  | .inl (some e) => (1, some e)
  | .inr e => (2, some e)

def visible (loc : Holder) (g : Label) (h : History) : Label × History :=
  (g, match loc with
      | .retained => h
      | .environment => (0, none))

inductive Region where
  | XY | YZ | ZW | WX
  deriving DecidableEq

def k : Region → ℕ
  | .XY | .ZW => 0
  | .YZ | .WX => 1

def lanes (r : Region) (g : Label) := k r + 1 + (closed g).toNat

def a (q : ℝ) := 1 - q
def b (q : ℝ) := q / 3

def weight (q : ℝ) : Input → Label → ℝ
  | none, .inl j => if j = none then a q else b q
  | some e, .inr j => if e = j then 1 else 0
  | _, _ => 0

def joint (q : ℝ) (g : Input) (y : Label) :=
  weight q none (.inl g) * weight q g y

end
end QBDMathlib.Ch17.Marked
```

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

#### `QBD.Ch02.FiniteModels` (`code/lean/QBD/Ch02/FiniteModels.lean`)

```lean
module

public import QBD.Ch02.Defs

@[expose] public section

namespace QBD.Ch02

variable {n : Nat} {V : Type}

/-- The finite raw universe permits loops and reciprocal edges for independence tests. -/
abbrev FinTimestampedGraph (n : Nat) := TimestampedGraph (Fin n)

def graphFrom (edges : List (Edge (Fin n) × Nat)) : FinTimestampedGraph n :=
  TimestampedGraph.ofOptionalHeights fun e => (edges.find? (fun row => decide (row.1 = e))).map Prod.snd

abbrev insertFiniteChord (G : FinTimestampedGraph n) (chord : Edge (Fin n)) (height : Nat) :=
  Ch01.addRecordedEdge chord height G

abbrev creationHeight (G : FinTimestampedGraph n) (source : Fin n) := Ch01.newCreationHeight G source

abbrev FinSimpleCycle (G : FinTimestampedGraph n) := IsSimpleCycle G.edges

instance [DecidableEq V] (v w u : V) : Decidable (ThreeDistinct v w u) := by
  unfold ThreeDistinct
  infer_instance

abbrev FinitePUC (G : FinTimestampedGraph n) := IsCompliant2Path G.toDiGraph.Adj

instance (G : FinTimestampedGraph n) (v w u : Fin n) : Decidable (FinitePUC G v w u) := by
  unfold FinitePUC IsCompliant2Path UniqueTwoPathSupport TimestampedGraph.toDiGraph
  infer_instance

-- Every simple two-path passes the same PUC test.
def AllSimple2PathsCompliant (G : FinTimestampedGraph n) : Prop :=
  ∀ v w u, ThreeDistinct v w u → G.edges (v, w) → G.edges (w, u) → FinitePUC G v w u

-- Axiom 1 combines irreflexivity and asymmetry on active edges.
abbrev SatisfiesAxiom1 (G : FinTimestampedGraph n) := DirectedCausalLink G.toDiGraph.Adj

-- The static diagnostic allows only triangles among cycles of length at least two.
def SatisfiesStaticAxiom2 (G : FinTimestampedGraph n) : Prop :=
  (∀ cycle, FinSimpleCycle G cycle → 2 ≤ cycle.length → cycle.length = 3) ∧
    AllSimple2PathsCompliant G

-- Constructive accretion starts without multivertex cycles and forbids newly created long cycles.
inductive SatisfiesConstructiveAxiom2 : FinTimestampedGraph n → Prop where
  | base {G} (noCycle : ∀ c, FinSimpleCycle G c → 2 ≤ c.length → False)
      (puc : AllSimple2PathsCompliant G) : SatisfiesConstructiveAxiom2 G
  | accrete {G} (old : SatisfiesConstructiveAxiom2 G) (v w u : Fin n)
      (distinct : ThreeDistinct v w u) (puc : FinitePUC G v w u)
      (fresh : ¬ G.edges (u, v))
      (noNewLong : ∀ c, FinSimpleCycle (insertFiniteChord G (u, v) (creationHeight G u)) c →
        (u, v) ∈ cycleEdges c → 4 ≤ c.length → False) :
      SatisfiesConstructiveAxiom2 (insertFiniteChord G (u, v) (creationHeight G u))

abbrev FinMediatedPath (G : FinTimestampedGraph n) := IsMediatedPath G.toRel
abbrev FinMediated (G : FinTimestampedGraph n) := Mediated G.toRel
abbrev SatisfiesAxiom3 (G : FinTimestampedGraph n) := AcyclicEffectiveCausality G.toRel

-- Enumerate distinct vertex lists up to a finite length bound.
def vertexLists (n : Nat) : Nat → List (List (Fin n))
  | 0 => [[]]
  | bound + 1 => [] :: (List.finRange n).flatMap (fun v =>
      ((vertexLists n bound).filter (fun rest => decide (v ∉ rest))).map (v :: ·))

-- Completeness of bounded vertex lists.
/-- Each distinct vertex list occurs in the enumeration at every bound at least its length. -/
theorem mem_vertexLists {bound : Nat} {path : List (Fin n)} (len : path.length ≤ bound)
    (distinct : path.Nodup) :
    path ∈ vertexLists n bound := by
  induction bound generalizing path with
  | zero =>
    have empty := List.length_eq_zero_iff.mp (Nat.eq_zero_of_le_zero len)
    simp [empty, vertexLists]
  | succ bound ih =>
    cases path with
    | nil => simp [vertexLists]
    | cons v rest =>
      obtain ⟨fresh, tailDistinct⟩ := List.nodup_cons.mp distinct
      exact List.mem_cons_of_mem _ (List.mem_flatMap.mpr ⟨v, List.mem_finRange v,
        List.mem_map.mpr ⟨rest, List.mem_filter.mpr
          ⟨ih (by simpa using len) tailDistinct, decide_eq_true fresh⟩, rfl⟩⟩)

/-- Every simple cycle is among the vertex lists of length at most the support size. -/
theorem certify_cycles {G : FinTimestampedGraph n} {P : List (Fin n) → Prop}
    [DecidablePred P]
    (check : (vertexLists n n).all (fun c => decide (FinSimpleCycle G c → P c)) = true) :
    ∀ c, FinSimpleCycle G c → P c :=
  fun c simple => of_decide_eq_true
    (List.all_eq_true.mp check c (mem_vertexLists (nodup_fin_length simple.2.1) simple.2.1)) simple

instance (G : FinTimestampedGraph n) (a b : Fin n) (p : List (Edge (Fin n))) :
    Decidable (FinMediatedPath G a b p) := by
  unfold FinMediatedPath IsMediatedPath IsEdgePathMonotone
  change Decidable (2 ≤ p.length ∧ DirectedEdgePath G.edges a b p ∧
    p.Pairwise (fun e next => G.height e < G.height next) ∧ IsSimple a p)
  infer_instance

/-- Enumerate simple directed witnesses by their bounded lists of destinations. -/
def decideSimplePaths {E : Edge (Fin n) → Prop} (a b : Fin n) (P : List (Edge (Fin n)) → Prop)
    [DecidablePred P] (directed : ∀ p, P p → DirectedEdgePath E a b p)
    (simple : ∀ p, P p → IsSimple a p) : Decidable (∃ path, P path) :=
  decidable_of_iff
    (∃ destinations ∈ vertexLists n (n - 1), P (edgesFrom a destinations))
    ⟨fun ⟨ds, _, witness⟩ => ⟨edgesFrom a ds, witness⟩, fun ⟨path, witness⟩ => by
      have distinct := simple path witness
      have bound := nodup_fin_length (xs := a :: path.map Prod.snd) distinct
      have short : (path.map Prod.snd).length ≤ n - 1 := by
        simp only [List.length_cons] at bound
        omega
      exact ⟨path.map Prod.snd, mem_vertexLists short (List.nodup_cons.mp distinct).2,
        (directed path witness).edgesFrom_rebuild.symm ▸ witness⟩⟩

instance (G : FinTimestampedGraph n) (a b : Fin n) : Decidable (FinMediated G a b) :=
  decideSimplePaths a b (FinMediatedPath G a b) (fun _ witness => witness.2.1)
    (fun _ witness => witness.2.2.2)

-- The constructive long-cycle invariant.
/-- The base excludes all multivertex cycles. At a step, a long cycle would
either use the newly inserted chord or already be a long cycle in the previous graph. -/
theorem accretion_no_long_cycle {G : FinTimestampedGraph n} (built : SatisfiesConstructiveAxiom2 G) :
    ∀ c, FinSimpleCycle G c → 4 ≤ c.length → False := by
  induction built with
  | base noCycle _ =>
    exact fun c active length => noCycle c active (Nat.le_trans (by decide) length)
  | @accrete G old v w u distinct puc fresh noNewLong ih =>
    intro c active length
    by_cases throughChord : (u, v) ∈ cycleEdges c
    · exact noNewLong c active throughChord length
    · apply ih c ⟨active.1, active.2.1, ?_⟩ length
      intro e member
      have different : e ≠ (u, v) := fun eq => throughChord (eq ▸ member)
      have present := active.2.2 e member
      simpa [TimestampedGraph.edges, insertFiniteChord, Ch01.addRecordedEdge, updateAt, different] using present

-- Uniform-height snapshots have no mediated arrows.
/-- A path with two or more edges cannot start with a strict comparison of equal heights. -/
theorem uniform_no_mediated {G : FinTimestampedGraph n} {height : Nat}
    (uniform : ∀ a b, G.edges (a, b) → G.height (a, b) = height) :
    ∀ a b, ¬ FinMediated G a b := by
  rintro a b ⟨path, length, directed, monotone, _⟩
  rcases path with _ | ⟨first, _ | ⟨second, rest⟩⟩
  · simp at length
  · simp at length
  · have compare := (List.pairwise_cons.mp monotone).1 second (by simp)
    change G.height (first.1, first.2) < G.height (second.1, second.2) at compare
    rw [uniform first.1 first.2 directed.1, uniform second.1 second.2 directed.2.2.1] at compare
    exact Nat.lt_irrefl _ compare

theorem axiom3_of_empty {G : FinTimestampedGraph n} (empty : ∀ a b, ¬ FinMediated G a b) :
    SatisfiesAxiom3 G := by
  intro a loop
  obtain ⟨z, arrow⟩ := Reachable.first loop
  exact empty a z arrow

-- A single nonreflexive arrow is acyclic.
/-- The one-edge case cannot be diagonal and a second edge cannot follow the first. -/
theorem axiom3_of_single_arrow {G : FinTimestampedGraph n} {source target : Fin n}
    (distinct : source ≠ target)
    (only : ∀ a b, FinMediated G a b → a = source ∧ b = target) : SatisfiesAxiom3 G := by
  intro a loop
  cases loop with
  | single step =>
    obtain ⟨start, finish⟩ := only _ _ step
    exact distinct (start.symm.trans finish)
  | tail initial last =>
    obtain ⟨_, finish⟩ := only _ _ last
    obtain ⟨z, first⟩ := initial.first
    obtain ⟨start, _⟩ := only _ z first
    exact distinct (start.symm.trans finish)

end QBD.Ch02
```

#### `QBD.Ch02.L2_6_2_EffectiveInfluence` (`code/lean/QBD/Ch02/L2_6_2_EffectiveInfluence.lean`)

```lean
module

public import QBD.Ch02.FiniteModels

@[expose] public section

namespace QBD.Ch02

variable {n : Nat} {V : Type}

theorem directed_split {E : Edge V → Prop} {a b : V} {p q : List (Edge V)}
    (path : DirectedEdgePath E a b (p ++ q)) :
    ∃ mid, DirectedEdgePath E a mid p ∧ DirectedEdgePath E mid b q := by
  induction p generalizing a with
  | nil => exact ⟨a, rfl, path⟩
  | cons e rest ih =>
    obtain ⟨mid, left, right⟩ := ih path.2.2
    exact ⟨mid, ⟨path.1, path.2.1, left⟩, right⟩

-- Membership and the endpoint of a directed walk.
/-- The final vertex occurs in the vertex list, including in the targets if there is an edge. -/
private theorem finish_mem {E : Edge V → Prop} {a b : V} {p : List (Edge V)}
    (path : DirectedEdgePath E a b p) : b ∈ a :: p.map Prod.snd := by
  induction p generalizing a with
  | nil => exact List.mem_cons.mpr (Or.inl path.symm)
  | cons e rest ih => exact List.mem_cons_of_mem _ (ih path.2.2)

-- The endpoint is an edge target in a nonempty directed walk.
/-- The last vertex of a nonempty walk belongs to the list of edge targets. -/
private theorem finish_mem_targets {E : Edge V → Prop} {a b : V} {p : List (Edge V)}
    (path : DirectedEdgePath E a b p) (nonempty : p ≠ []) : b ∈ p.map Prod.snd := by
  cases p with
  | nil => exact False.elim (nonempty rfl)
  | cons e rest => exact finish_mem path.2.2

-- Irreflexivity of effective influence.
/-- The targets of a nonempty simple path cannot contain its starting vertex. -/
theorem mediated_irreflexive (G : FinTimestampedGraph n) : ∀ u, ¬ FinMediated G u u := by
  rintro u ⟨path, length, directed, _, simple⟩
  exact (List.nodup_cons.mp simple).1
    (finish_mem_targets directed (List.length_pos_iff.mp (by omega)))

-- Interior splits of mediated witnesses.
/-- Any decomposition into positive-length pieces yields simple increasing subpaths,
with a strictly increasing comparison between the terminal and initial edges at the join. -/
theorem mediated_interior_split {G : FinTimestampedGraph n} {a b : Fin n}
    {left right : List (Edge (Fin n))} (leftNonempty : left ≠ []) (rightNonempty : right ≠ [])
    (witness : FinMediatedPath G a b (left ++ right)) :
    ∃ mid last first, DirectedEdgePath G.edges a mid left ∧ DirectedEdgePath G.edges mid b right ∧
      IsSimple a left ∧ IsSimple mid right ∧
      IsEdgePathMonotone G.height left ∧ IsEdgePathMonotone G.height right ∧
      left.getLast? = some last ∧ right.head? = some first ∧ G.height last < G.height first := by
  obtain ⟨_, directed, monotone, simple⟩ := witness
  obtain ⟨mid, leftPath, rightPath⟩ := directed_split directed
  have allDistinct : ((a :: left.map Prod.snd) ++ right.map Prod.snd).Nodup := by
    simpa [IsSimple] using simple
  obtain ⟨leftSimple, rightTargets, disjoint⟩ := List.nodup_append.mp allDistinct
  have rightSimple : IsSimple mid right := List.nodup_cons.mpr
    ⟨fun overlap => disjoint mid (List.mem_cons_of_mem _ (finish_mem_targets leftPath leftNonempty))
      mid overlap rfl, rightTargets⟩
  obtain ⟨leftMono, rightMono, across⟩ := List.pairwise_append.mp monotone
  let last := left.getLast leftNonempty
  let first := right.head rightNonempty
  exact ⟨mid, last, first, leftPath, rightPath, leftSimple, rightSimple, leftMono, rightMono,
    List.getLast?_eq_some_getLast leftNonempty, List.head?_eq_some_head rightNonempty,
    across last (List.getLast_mem _) first (List.head_mem _)⟩

-- Splitting at an arbitrary interior edge count.
/-- Taking and dropping any positive number of edges less than the witness length
gives the two nonempty simple increasing subpaths and the strict join comparison. -/
theorem mediated_split_at {G : FinTimestampedGraph n} {a b : Fin n} {p : List (Edge (Fin n))}
    (witness : FinMediatedPath G a b p) {j : Nat} (positive : 0 < j) (inside : j < p.length) :
    let left := p.take j
    let right := p.drop j
    ∃ mid last first, left ≠ [] ∧ right ≠ [] ∧
      DirectedEdgePath G.edges a mid left ∧ DirectedEdgePath G.edges mid b right ∧
      IsSimple a left ∧ IsSimple mid right ∧
      IsEdgePathMonotone G.height left ∧ IsEdgePathMonotone G.height right ∧
      left.getLast? = some last ∧ right.head? = some first ∧ G.height last < G.height first := by
  have left : p.take j ≠ [] := List.length_pos_iff.mp (by
    rw [List.length_take]
    omega)
  have right : p.drop j ≠ [] := List.length_pos_iff.mp (by
    rw [List.length_drop]
    omega)
  have splitWitness : FinMediatedPath G a b (p.take j ++ p.drop j) := by
    rw [List.take_append_drop]
    exact witness
  obtain ⟨mid, last, first, properties⟩ := mediated_interior_split left right splitWitness
  exact ⟨mid, last, first, left, right, properties⟩

private theorem height_le_last {H : Edge V → Nat} {path : List (Edge V)} {last : Edge V}
    (mono : IsEdgePathMonotone H path) (ending : path.getLast? = some last) :
    ∀ e ∈ path, H e ≤ H last := by
  obtain ⟨pre, rfl⟩ := List.getLast?_eq_some_iff.mp ending
  intro e member
  rcases List.mem_append.mp member with inside | lastOnly
  · exact Nat.le_of_lt ((List.pairwise_append.mp mono).2.2 e inside last (by simp))
  · simpa using (show H e ≤ H last from (List.mem_singleton.mp lastOnly).symm ▸ Nat.le_refl _)

-- Monotonicity bounds every edge below by the initial height.
/-- The initial height is a lower bound for every later edge's height. -/
private theorem first_height_le {H : Edge V → Nat} {path : List (Edge V)} {first : Edge V}
    (mono : IsEdgePathMonotone H path) (starting : path.head? = some first) :
    ∀ e ∈ path, H first ≤ H e := by
  cases path with
  | nil => simp at starting
  | cons e rest =>
    have eq : e = first := by simpa using starting
    subst e
    exact List.forall_mem_cons.mpr ⟨Nat.le_refl _, fun next member =>
      Nat.le_of_lt ((List.pairwise_cons.mp mono).1 next member)⟩

-- Strict concatenation at a simple join.
/-- Positive-length simple increasing paths join to a mediated witness when their
only common vertex is the join and the heights strictly increase across it. -/
theorem mediated_strict_join {G : FinTimestampedGraph n} {a mid b : Fin n}
    {left right : List (Edge (Fin n))} {last first : Edge (Fin n)}
    (leftPath : DirectedEdgePath G.edges a mid left) (rightPath : DirectedEdgePath G.edges mid b right)
    (leftSimple : IsSimple a left) (rightSimple : IsSimple mid right)
    (leftMono : IsEdgePathMonotone G.height left) (rightMono : IsEdgePathMonotone G.height right)
    (common : ∀ z, z ∈ a :: left.map Prod.snd → z ∈ mid :: right.map Prod.snd → z = mid)
    (ending : left.getLast? = some last) (starting : right.head? = some first)
    (increases : G.height last < G.height first) :
    FinMediatedPath G a b (left ++ right) := by
  have leftLength := List.length_pos_iff.mpr (List.ne_nil_of_mem (List.mem_of_getLast? ending))
  have rightLength := List.length_pos_iff.mpr (List.ne_nil_of_mem (List.mem_of_head? starting))
  refine ⟨by simp only [List.length_append]; omega, DirectedEdgePath.append leftPath rightPath, ?_, ?_⟩
  · exact List.pairwise_append.mpr ⟨leftMono, rightMono, fun e he f hf =>
      Nat.lt_of_le_of_lt (height_le_last leftMono ending e he)
        (Nat.lt_of_lt_of_le increases (first_height_le rightMono starting f hf))⟩
  · have combined : ((a :: left.map Prod.snd) ++ right.map Prod.snd).Nodup :=
      List.nodup_append.mpr ⟨leftSimple, (List.nodup_cons.mp rightSimple).2, fun z hz y hy eq => by
        subst y
        have join := common z hz (List.mem_cons_of_mem _ hy)
        exact (List.nodup_cons.mp rightSimple).1 (join ▸ hy)⟩
    simpa [IsSimple] using combined

end QBD.Ch02

#print axioms QBD.Ch02.mediated_irreflexive
#print axioms QBD.Ch02.mediated_interior_split
#print axioms QBD.Ch02.mediated_split_at
#print axioms QBD.Ch02.mediated_strict_join
```

#### `QBD.Ch02.L2_6_7_LeastConstructiveCountermodel` (`code/lean/QBD/Ch02/L2_6_7_LeastConstructiveCountermodel.lean`)

```lean
module

public import QBD.Ch02.L2_6_2_EffectiveInfluence

@[expose] public section

namespace QBD.Ch02

variable {n : Nat} {V : Type}

-- The three directed edges of one triangle.
def TriangleEdge (a b c : V) (e : Edge V) : Prop :=
  e = (a, b) ∨ e = (b, c) ∨ e = (c, a)

-- A directed triangle has all three cyclic edges active.
def Triangle (G : FinTimestampedGraph n) (a b c : Fin n) : Prop :=
  G.edges (a, b) ∧ G.edges (b, c) ∧ G.edges (c, a)

-- Mediation restricted to a specified set of edges keeps the original heights.
def MediatedOn (G : FinTimestampedGraph n) (allowed : Edge (Fin n) → Prop) (a b : Fin n) : Prop :=
  ∃ p, FinMediatedPath G a b p ∧ ∀ e ∈ p, allowed e

-- A simple suffix beginning at a visited vertex.
/-- Dropping a prefix to a visited vertex leaves a simple path to the original endpoint. -/
private theorem simple_suffix {E : Edge V → Prop} {a b v : V} {p : List (Edge V)}
    (directed : DirectedEdgePath E a b p) (simple : IsSimple a p)
    (visited : v ∈ a :: p.map Prod.snd) :
    ∃ suffix, DirectedEdgePath E v b suffix ∧ IsSimple v suffix := by
  induction p generalizing a with
  | nil =>
    have eq : v = a := by simpa using visited
    exact ⟨[], eq.trans directed, by simp [IsSimple]⟩
  | cons e rest ih =>
    rcases List.mem_cons.mp visited with rfl | later
    · exact ⟨e :: rest, directed, simple⟩
    · exact ih directed.2.2 (List.nodup_cons.mp simple).2 later

-- Loop erasure for the spatial return walk.
/-- Erase the tail first, then either retain the initial edge or erase through
the next visit to the initial vertex. Endpoints stay fixed. -/
private theorem simple_walk {E : Edge V → Prop} {a b : V} {p : List (Edge V)}
    (directed : DirectedEdgePath E a b p) :
    ∃ simple, DirectedEdgePath E a b simple ∧ IsSimple a simple := by
  classical
  induction p generalizing a with
  | nil => exact ⟨[], directed, by simp [IsSimple]⟩
  | cons e rest ih =>
    obtain ⟨tail, connects, noRepeat⟩ := ih directed.2.2
    by_cases repeated : a ∈ e.2 :: tail.map Prod.snd
    · exact simple_suffix connects noRepeat repeated
    · exact ⟨e :: tail, ⟨directed.1, directed.2.1, connects⟩,
        List.nodup_cons.mpr ⟨repeated, noRepeat⟩⟩

-- A closed spatial walk supplies a simple cycle through each of its edges.
/-- Rotate the closed walk around a chosen edge, erase loops in its return walk,
and then prepend that edge to the simple return path. -/
private theorem cycle_through_edge {G : FinTimestampedGraph n} (ax : SatisfiesAxiom1 G)
    {a : Fin n} {p : List (Edge (Fin n))} (walk : DirectedEdgePath G.edges a a p)
    {e : Edge (Fin n)} (member : e ∈ p) :
    ∃ c, FinSimpleCycle G c ∧ 2 ≤ c.length ∧ e ∈ cycleEdges c := by
  obtain ⟨pre, tail, rfl⟩ := List.append_of_mem member
  obtain ⟨mid, before, present, source, after⟩ := directed_split walk
  have returnWalk : DirectedEdgePath G.edges e.2 e.1 (tail ++ pre) :=
    DirectedEdgePath.append after (source.symm ▸ before)
  obtain ⟨path, returns, simple⟩ := simple_walk returnWalk
  have nonempty : path ≠ [] := by
    intro empty
    subst path
    exact (ax _ _ present).1 returns.symm
  obtain ⟨endEdge, endpoint⟩ : ∃ endEdge, path.getLast? = some endEdge :=
    ⟨path.getLast nonempty, List.getLast?_eq_some_getLast nonempty⟩
  obtain ⟨rest, rfl⟩ := List.getLast?_eq_some_iff.mp endpoint
  obtain ⟨_, _, ending⟩ := directed_split returns
  have lastTarget : endEdge.2 = e.1 := ending.2.2
  let c := e.1 :: e.2 :: rest.map Prod.snd
  have cSimple : c.Nodup := by
    have rotated : ((e.2 :: rest.map Prod.snd) ++ [e.1]).Nodup := by
      simpa [IsSimple, lastTarget] using simple
    obtain ⟨front, _, disjoint⟩ := List.nodup_append.mp rotated
    exact List.nodup_cons.mpr ⟨fun he => disjoint e.1 he e.1 (by simp) rfl, front⟩
  have rebuild := DirectedEdgePath.edgesFrom_rebuild returns
  have edgeList : cycleEdges c = e :: (rest ++ [endEdge]) := by
    simp only [List.map_append, List.map_cons, List.map_nil, lastTarget] at rebuild
    change (e.1, e.2) :: edgesFrom e.2 (rest.map Prod.snd ++ [e.1]) = _
    rw [rebuild]
  have edgesPresent {start finish : Fin n} {q : List (Edge (Fin n))}
      (directed : DirectedEdgePath G.edges start finish q) : ∀ f ∈ q, G.edges f := by
    induction q generalizing start with
    | nil => simp
    | cons f rest ih => exact List.forall_mem_cons.mpr ⟨directed.1, ih directed.2.2⟩
  refine ⟨c, ⟨by simp [c], cSimple, ?_⟩, by simp [c], ?_⟩
  · rw [edgeList]
    exact List.forall_mem_cons.mpr ⟨present, edgesPresent returns⟩
  · rw [edgeList]
    simp

-- Axiom 1 excludes a two-vertex spatial cycle.
/-- Any simple cycle with at least two vertices therefore has at least three vertices. -/
private theorem cycle_length_ge_three {G : FinTimestampedGraph n} (ax : SatisfiesAxiom1 G)
    {c : List (Fin n)} (simple : FinSimpleCycle G c) (length : 2 ≤ c.length) :
    3 ≤ c.length := by
  rcases c with _ | ⟨a, _ | ⟨b, _ | ⟨d, rest⟩⟩⟩
  · simp at length
  · simp at length
  · have ab : G.edges (a, b) := simple.2.2 _ (by simp [cycleEdges, edgesFrom])
    have ba : G.edges (b, a) := simple.2.2 _ (by simp [cycleEdges, edgesFrom])
    exact False.elim ((ax _ _ ab).2 ba)
  · simp

-- A simple three-cycle presents a directed triangle.
/-- Every edge of a three-vertex simple cycle is one of its three cyclic edges. -/
private theorem triangle_of_cycle {G : FinTimestampedGraph n} {c : List (Fin n)}
    (simple : FinSimpleCycle G c) (length : c.length = 3) :
    ∃ a b d, Triangle G a b d ∧ ∀ e ∈ cycleEdges c, TriangleEdge a b d e := by
  rcases c with _ | ⟨a, _ | ⟨b, _ | ⟨d, _ | ⟨z, rest⟩⟩⟩⟩
  · simp at length
  · simp at length
  · simp at length
  · refine ⟨a, b, d, ⟨simple.2.2 _ (by simp [cycleEdges, edgesFrom]),
      simple.2.2 _ (by simp [cycleEdges, edgesFrom]),
      simple.2.2 _ (by simp [cycleEdges, edgesFrom])⟩, ?_⟩
    simp [TriangleEdge, cycleEdges, edgesFrom]
  · simp at length

-- Expanding a mediated chain retains all the individual witnesses.
/-- A nonempty closure chain expands to a nonempty spatial walk. Any restriction
containing all walk edges retains the same chain of mediated witnesses. -/
private theorem expand_chain {G : FinTimestampedGraph n} {a b : Fin n}
    (chain : Reachable (FinMediated G) a b) :
    ∃ p, p ≠ [] ∧ DirectedEdgePath G.edges a b p ∧
      ∀ allowed, (∀ e ∈ p, allowed e) → Reachable (MediatedOn G allowed) a b := by
  induction chain with
  | single step =>
    obtain ⟨p, witness⟩ := step
    have length := witness.1
    exact ⟨p, List.length_pos_iff.mp (by omega), witness.2.1,
      fun allowed includeAll => .single ⟨p, witness, includeAll⟩⟩
  | tail _ last ih =>
    obtain ⟨p, nonempty, directed, remaining⟩ := ih
    obtain ⟨q, witness⟩ := last
    exact ⟨p ++ q, by simp [nonempty], directed.append witness.2.1,
      fun allowed includeAll => .tail
        (remaining allowed (fun e he => includeAll e (List.mem_append_left q he)))
        ⟨q, witness, fun e he => includeAll e (List.mem_append_right p he)⟩⟩

-- Triangle vertices are distinct under Axiom 1.
/-- Distinctness follows from the presence of all three cyclic directed edges. -/
private theorem triangle_distinct {G : FinTimestampedGraph n} {a b c : Fin n}
    (ax : SatisfiesAxiom1 G) (triangle : Triangle G a b c) : ThreeDistinct a b c :=
  ⟨(ax _ _ triangle.1).1, (ax _ _ triangle.2.2).1.symm, (ax _ _ triangle.2.1).1⟩

-- The orientation on any pair of triangle vertices is forced.
/-- Axiom 1 rules out the reverse of every triangle edge as well as each loop. -/
private theorem edge_inside_triangle {G : FinTimestampedGraph n} {a b c x y : Fin n}
    (ax : SatisfiesAxiom1 G) (triangle : Triangle G a b c)
    (hx : x ∈ [a, b, c]) (hy : y ∈ [a, b, c]) (edge : G.edges (x, y)) :
    TriangleEdge a b c (x, y) := by
  have noBA := (ax _ _ triangle.1).2
  have noCB := (ax _ _ triangle.2.1).2
  have noAC := (ax _ _ triangle.2.2).2
  have ne := (ax _ _ edge).1
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hx hy
  rcases hx with rfl | rfl | rfl <;> rcases hy with rfl | rfl | rfl <;>
    simp_all [TriangleEdge]

-- Re-index a triangle from any chosen cyclic edge.
/-- A cyclic rotation preserves all three edge memberships and fixes the chosen edge as first. -/
private theorem rotate_triangle {G : FinTimestampedGraph n} {a b c x y : Fin n}
    (triangle : Triangle G a b c) (chosen : TriangleEdge a b c (x, y)) :
    ∃ z, Triangle G x y z ∧ ∀ e, TriangleEdge a b c e ↔ TriangleEdge x y z e := by
  rcases chosen with eq | eq | eq <;> obtain ⟨rfl, rfl⟩ := Prod.mk.inj eq
  · exact ⟨c, triangle, fun _ => Iff.rfl⟩
  · exact ⟨a, ⟨triangle.2.1, triangle.2.2, triangle.1⟩, fun e => by
      simp only [TriangleEdge]; exact or_comm.trans or_assoc⟩
  · exact ⟨b, ⟨triangle.2.2, triangle.1, triangle.2.1⟩, fun e => by
      simp only [TriangleEdge]; exact or_assoc.symm.trans or_comm⟩

-- Two triangles with a common oriented edge have identical third vertices under PUC.
/-- The return two-path across the shared edge must have the same middle vertex. -/
private theorem shared_triangle_identical {G : FinTimestampedGraph n}
    {a b c x y z : Fin n} (ax : SatisfiesAxiom1 G) (puc : AllSimple2PathsCompliant G)
    (first : Triangle G a b c) (second : Triangle G x y z)
    {edge : Edge (Fin n)} (inFirst : TriangleEdge a b c edge) (inSecond : TriangleEdge x y z edge) :
    ∀ e, TriangleEdge x y z e → TriangleEdge a b c e := by
  obtain ⟨u, v⟩ := edge
  obtain ⟨m, rotatedFirst, eqFirst⟩ := rotate_triangle first inFirst
  obtain ⟨k, rotatedSecond, eqSecond⟩ := rotate_triangle second inSecond
  obtain ⟨uv, um, vm⟩ := triangle_distinct ax rotatedFirst
  have compliant := puc v m u ⟨vm, uv.symm, um.symm⟩ rotatedFirst.2.1 rotatedFirst.2.2
  have same := compliant.2.2.2 k ⟨rotatedSecond.2.1, rotatedSecond.2.2⟩
  subst k
  exact fun e he => (eqFirst e).mpr ((eqSecond e).mp he)

-- On at most four vertices, two triangle vertex sets share an unordered pair.
/-- There is room for at most one vertex outside a fixed triangle, so another
triangle shares two vertices. Axiom 1 then fixes the same orientation in both. -/
private theorem triangles_share_edge {G : FinTimestampedGraph n} (size : n ≤ 4)
    (ax : SatisfiesAxiom1 G) {a b c x y z : Fin n} (first : Triangle G a b c)
    (second : Triangle G x y z) :
    ∃ e, TriangleEdge a b c e ∧ TriangleEdge x y z e := by
  obtain ⟨ab, ac, bc⟩ := triangle_distinct ax first
  obtain ⟨xy, xz, yz⟩ := triangle_distinct ax second
  have oneOutside (s t : Fin n) (hs : s ∉ [a, b, c]) (ht : t ∉ [a, b, c])
      (ne : s ≠ t) : False := by
    have distinct : ([s, t, a, b, c] : List (Fin n)).Nodup := by
      simp [hs, ht, ne, ab, ac, bc]
    have bound := nodup_fin_length distinct
    simp at bound
    omega
  by_cases hx : x ∈ [a, b, c]
  · by_cases hy : y ∈ [a, b, c]
    · exact ⟨(x, y), edge_inside_triangle ax first hx hy second.1, Or.inl rfl⟩
    · have hz : z ∈ [a, b, c] := Decidable.byContradiction (fun hz => oneOutside y z hy hz yz)
      exact ⟨(z, x), edge_inside_triangle ax first hz hx second.2.2, Or.inr (Or.inr rfl)⟩
  · have hy : y ∈ [a, b, c] := Decidable.byContradiction (fun hy => oneOutside x y hx hy xy)
    have hz : z ∈ [a, b, c] := Decidable.byContradiction (fun hz => oneOutside x z hx hz xz)
    exact ⟨(y, z), edge_inside_triangle ax first hy hz second.2.1, Or.inr (Or.inl rfl)⟩

-- Complete classification of mediated arrows restricted to a triangle.
/-- A simple mediated path inside a triangle has exactly two edges, so each
candidate arrow is determined by its start and the corresponding height comparison. -/
private theorem triangle_mediated_cases {G : FinTimestampedGraph n} {a b c x y : Fin n}
    (distinct : ThreeDistinct a b c) (arrow : MediatedOn G (TriangleEdge a b c) x y) :
    (x = a ∧ y = c ∧ G.height (a, b) < G.height (b, c)) ∨
    (x = b ∧ y = a ∧ G.height (b, c) < G.height (c, a)) ∨
    (x = c ∧ y = b ∧ G.height (c, a) < G.height (a, b)) := by
  obtain ⟨p, ⟨length, directed, mono, simple⟩, restricted⟩ := arrow
  have supported (e : Edge (Fin n)) (member : e ∈ p) :
      e.1 ∈ [a, b, c] ∧ e.2 ∈ [a, b, c] := by
    rcases restricted e member with rfl | rfl | rfl <;> simp
  rcases p with _ | ⟨e, _ | ⟨f, rest⟩⟩
  · simp at length
  · simp at length
  have contained : (x :: (e :: f :: rest).map Prod.snd) ⊆ [a, b, c] := by
    intro v member
    rcases List.mem_cons.mp member with rfl | target
    · exact directed.2.1 ▸ (supported e (by simp)).1
    · obtain ⟨edge, he, rfl⟩ := List.mem_map.mp target
      exact (supported edge he).2
  have bound := simple.length_le_of_subset contained
  have empty : rest = [] := List.length_eq_zero_iff.mp (by
    change (x :: (e :: f :: rest).map Prod.snd).length ≤ [a, b, c].length at bound
    simp only [List.length_cons, List.length_map, List.length_nil] at bound
    omega)
  subst rest
  obtain ⟨_, source, _, join, finish⟩ := directed
  change f.2 = y at finish
  have compare := (List.pairwise_cons.mp mono).1 f (by simp)
  have first := restricted e (by simp)
  have second := restricted f (by simp)
  obtain ⟨ab, ac, bc⟩ := distinct
  rcases first with rfl | rfl | rfl <;> rcases second with rfl | rfl | rfl <;> simp_all

-- Two consecutive arrows on distinct vertices have acyclic closure.
/-- Assign ranks zero, one, and two along the two allowed directed steps. -/
private theorem two_arrows_acyclic {R : Fin n → Fin n → Prop} {s m t : Fin n}
    (distinct : ThreeDistinct s m t)
    (included : ∀ {a b}, R a b → (a = s ∧ b = m) ∨ (a = m ∧ b = t)) :
    ∀ x, ¬ Reachable R x x := by
  let rank (v : Fin n) : Nat := if v = s then 0 else if v = m then 1 else 2
  have up {a b} (edge : R a b) : rank a < rank b := by
    obtain ⟨sm, st, mt⟩ := distinct
    rcases included edge with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · simp [rank, sm.symm]
    · simp [rank, sm.symm, st.symm, mt.symm]
  exact fun x loop => Nat.lt_irrefl _ (StrictCausalMonotonicity.onReachable (h := rank) (fun _ _ step => up step) loop)

-- A triangle's mediated closure is acyclic for all heights.
/-- The three possible comparisons cannot all hold around a triangle. The two
remaining arrows form at most a directed chain, which has acyclic closure. -/
theorem triangle_mediated_acyclic (G : FinTimestampedGraph n) (a b c : Fin n)
    (distinct : ThreeDistinct a b c) : ∀ x, ¬ Reachable (MediatedOn G (TriangleEdge a b c)) x x := by
  obtain ⟨ab, ac, bc⟩ := distinct
  by_cases first : G.height (a, b) < G.height (b, c)
  · by_cases second : G.height (b, c) < G.height (c, a)
    · apply two_arrows_acyclic (s := b) (m := a) (t := c) ⟨ab.symm, bc, ac⟩
      intro x y arrow
      rcases triangle_mediated_cases ⟨ab, ac, bc⟩ arrow with p | q | r
      · exact Or.inr ⟨p.1, p.2.1⟩
      · exact Or.inl ⟨q.1, q.2.1⟩
      · exact False.elim (Nat.lt_irrefl _ (Nat.lt_trans first (Nat.lt_trans second r.2.2)))
    · apply two_arrows_acyclic (s := a) (m := c) (t := b) ⟨ac, ab, bc.symm⟩
      intro x y arrow
      rcases triangle_mediated_cases ⟨ab, ac, bc⟩ arrow with p | q | r
      · exact Or.inl ⟨p.1, p.2.1⟩
      · exact False.elim (second q.2.2)
      · exact Or.inr ⟨r.1, r.2.1⟩
  · apply two_arrows_acyclic (s := c) (m := b) (t := a) ⟨bc.symm, ac.symm, ab.symm⟩
    intro x y arrow
    rcases triangle_mediated_cases ⟨ab, ac, bc⟩ arrow with p | q | r
    · exact False.elim (first p.2.2)
    · exact Or.inr ⟨q.1, q.2.1⟩
    · exact Or.inl ⟨r.1, r.2.1⟩

-- Localization of a closed mediated chain to the unique directed triangle.
/-- Every edge of the expanded walk is on a simple cycle. If each such cycle is
a triangle and all triangles have the same edges, the whole chain lives there. -/
private theorem acyclic_of_unique_triangle {G : FinTimestampedGraph n} (ax : SatisfiesAxiom1 G)
    (onlyTriangles : ∀ c, FinSimpleCycle G c → 2 ≤ c.length → c.length = 3)
    (unique : ∀ {a b c x y z}, Triangle G a b c → Triangle G x y z →
      ∀ e, TriangleEdge x y z e → TriangleEdge a b c e) :
    ∀ u, ¬ Reachable (FinMediated G) u u := by
  intro u loop
  obtain ⟨p, nonempty, directed, keep⟩ := expand_chain loop
  have onTriangle (e : Edge (Fin n)) (member : e ∈ p) :
      ∃ a b c, Triangle G a b c ∧ TriangleEdge a b c e := by
    obtain ⟨cycle, simple, length, through⟩ := cycle_through_edge ax directed member
    obtain ⟨a, b, c, triangle, edges⟩ := triangle_of_cycle simple (onlyTriangles _ simple length)
    exact ⟨a, b, c, triangle, edges e through⟩
  obtain ⟨e, member⟩ := List.exists_mem_of_ne_nil _ nonempty
  obtain ⟨a, b, c, triangle, _⟩ := onTriangle e member
  apply triangle_mediated_acyclic G a b c (triangle_distinct ax triangle) u
  apply keep
  intro f hf
  obtain ⟨x, y, z, another, inside⟩ := onTriangle f hf
  exact unique triangle another f inside

-- Lower bound for the constructive countermodel.
/-- On at most three vertices every possible spatial cycle is a triangle.
Its vertices exhaust the graph, and Axiom 1 fixes the orientation of all its edges. -/
theorem three_vertex_axiom1_acyclic {G : FinTimestampedGraph n} (size : n ≤ 3)
    (ax : SatisfiesAxiom1 G) : SatisfiesAxiom3 G := by
  apply acyclic_of_unique_triangle ax
  · intro c active length
    have lower := cycle_length_ge_three ax active length
    have upper := nodup_fin_length active.2.1
    omega
  · intro a b c x y z triangle other edge inside
    obtain ⟨ab, ac, bc⟩ := triangle_distinct ax triangle
    have covers (v : Fin n) : v ∈ [a, b, c] := by
      by_cases present : v ∈ [a, b, c]
      · exact present
      · have tooMany : ([v, a, b, c] : List (Fin n)).Nodup := by simp [present, ab, ac, bc]
        have bound := nodup_fin_length tooMany
        simp at bound
        omega
    rcases inside with rfl | rfl | rfl
    · exact edge_inside_triangle ax triangle (covers x) (covers y) other.1
    · exact edge_inside_triangle ax triangle (covers y) (covers z) other.2.1
    · exact edge_inside_triangle ax triangle (covers z) (covers x) other.2.2

-- Lower bound for the static countermodel.
/-- On at most four vertices static PUC forces any two directed triangles
sharing an edge to coincide, leaving every closed mediated walk inside one triangle. -/
theorem four_vertex_static_acyclic {G : FinTimestampedGraph n} (size : n ≤ 4)
    (ax : SatisfiesAxiom1 G) (static : SatisfiesStaticAxiom2 G) : SatisfiesAxiom3 G := by
  apply acyclic_of_unique_triangle ax static.1
  intro a b c x y z first second
  obtain ⟨e, inFirst, inSecond⟩ := triangles_share_edge size ax first second
  exact shared_triangle_identical ax static.2 first second inFirst inSecond

-- The four-vertex base uses labels A, B, C, D in that order.
def constructiveBase : FinTimestampedGraph 4 := graphFrom [((2, 0), 1), ((0, 1), 2), ((1, 3), 4)]

-- Add B to C at the constructor height three.
def constructiveFirst : FinTimestampedGraph 4 := insertFiniteChord constructiveBase (1, 2) 3

-- Add D to A at the constructor height five.
def constructiveCountermodel : FinTimestampedGraph 4 := insertFiniteChord constructiveFirst (3, 0) 5

-- Allow reduction through the finite lists in the cycle certificates.
set_option maxRecDepth 4096

-- Exact two-step constructive history on four vertices.
/-- Both specified support paths pass PUC in their own snapshot, and the two
constructor heights are three and five. No step adds a long simple cycle. -/
theorem constructive_four_accretion : SatisfiesConstructiveAxiom2 constructiveCountermodel := by
  have base : SatisfiesConstructiveAxiom2 constructiveBase := by
    refine .base (certify_cycles (by decide)) ?_
    unfold AllSimple2PathsCompliant
    decide
  have afterFirst : SatisfiesConstructiveAxiom2 constructiveFirst := by
    change SatisfiesConstructiveAxiom2 (insertFiniteChord constructiveBase (1, 2)
      (creationHeight constructiveBase 1))
    exact .accrete base 2 0 1 (by decide) (by decide) (by decide) (certify_cycles (by decide))
  change SatisfiesConstructiveAxiom2 (insertFiniteChord constructiveFirst (3, 0)
    (creationHeight constructiveFirst 3))
  exact .accrete afterFirst 0 1 3 (by decide) (by decide) (by decide) (certify_cycles (by decide))

-- Four-vertex constructive attainment.
/-- Three increasing two-edge witnesses give A to C, C to B, and B to A. -/
theorem constructive_four_countermodel :
    SatisfiesAxiom1 constructiveCountermodel ∧ SatisfiesConstructiveAxiom2 constructiveCountermodel ∧
    FinMediated constructiveCountermodel 0 2 ∧ FinMediated constructiveCountermodel 2 1 ∧
    FinMediated constructiveCountermodel 1 0 ∧ Reachable (FinMediated constructiveCountermodel) 0 0 := by
  have ac : FinMediated constructiveCountermodel 0 2 := ⟨[(0, 1), (1, 2)], by decide⟩
  have cb : FinMediated constructiveCountermodel 2 1 := ⟨[(2, 0), (0, 1)], by decide⟩
  have ba : FinMediated constructiveCountermodel 1 0 := ⟨[(1, 3), (3, 0)], by decide⟩
  refine ⟨?_, constructive_four_accretion, ac, cb, ba, .prepend ac (.prepend cb (.single ba))⟩
  unfold SatisfiesAxiom1 DirectedCausalLink TimestampedGraph.toDiGraph
  decide

/-- Axiom 1 alone rules out smaller examples, and the four-vertex accretion attains the bound. -/
theorem least_constructive_countermodel :
    (∀ {n} (G : FinTimestampedGraph n), n < 4 → SatisfiesAxiom1 G → SatisfiesAxiom3 G) ∧
    (∃ G : FinTimestampedGraph 4, SatisfiesAxiom1 G ∧ SatisfiesConstructiveAxiom2 G ∧
      ¬ SatisfiesAxiom3 G) := by
  refine ⟨fun G size ax => three_vertex_axiom1_acyclic (G := G) (by omega) ax, ?_⟩
  obtain ⟨ax, constructed, _, _, _, diagonal⟩ := constructive_four_countermodel
  exact ⟨constructiveCountermodel, ax, constructed, fun acyclic => acyclic 0 diagonal⟩

end QBD.Ch02

#print axioms QBD.Ch02.triangle_mediated_acyclic
#print axioms QBD.Ch02.three_vertex_axiom1_acyclic
#print axioms QBD.Ch02.four_vertex_static_acyclic
#print axioms QBD.Ch02.constructive_four_countermodel
#print axioms QBD.Ch02.least_constructive_countermodel
```

#### `QBD.Ch01.L1_3_5_FiniteInformationSubstrate` (`code/lean/QBD/Ch01/L1_3_5_FiniteInformationSubstrate.lean`)

```lean
module

public import QBD.Ch01.Defs

@[expose] public section

namespace QBD.Ch01

-- Ordered endpoint pairs of simple two-paths through a given middle vertex.
def simpleTwoPathsThrough {N : Nat} (G : FinDiGraph N) (w : Fin N) : List (Fin N × Fin N) :=
  ((inNeighbors G w).flatMap (fun v => (outNeighbors G w).map (fun u => (v, u)))).filter
    (fun (v, u) => decide (v ≠ w ∧ w ≠ u ∧ v ≠ u))

-- Count simple directed two-paths by their unique middle vertex.
def simpleTwoPathCount {N : Nat} (G : FinDiGraph N) : Nat :=
  finSum (fun w => (simpleTwoPathsThrough G w).length)

-- Project every simple two-path to its ordered return chord and deduplicate the result.
def candidateChords {N : Nat} (G : FinDiGraph N) : List (Fin N × Fin N) :=
  ((List.finRange N).flatMap (fun w => (simpleTwoPathsThrough G w).map Prod.swap)).eraseDups

-- Count the distinct ordered return chords supported by the graph's simple two-paths.
def candidateChordCount {N : Nat} (G : FinDiGraph N) : Nat := (candidateChords G).length

-- Keep exactly the simple two-paths that start at the least vertex and close into a directed cycle.
def canonicalTrianglesThrough {N : Nat} (G : FinDiGraph N) (w : Fin N) : List (Fin N × Fin N) :=
  (simpleTwoPathsThrough G w).filter (fun (v, u) => decide (v < w ∧ v < u) && G (u, v))

-- Count each directed triangle by the middle vertex of its least-start rotation.
def directedTriangleCount {N : Nat} (G : FinDiGraph N) : Nat :=
  finSum (fun w => (canonicalTrianglesThrough G w).length)

-- Pointwise bounds survive summation over a finite list.
/-- Adding the pointwise inequality at each list element bounds the sum. -/
private theorem sum_map_le {α : Type} {f g : α → Nat} (bound : ∀ x, f x ≤ g x) (xs : List α) :
    (xs.map f).sum ≤ (xs.map g).sum := by
  induction xs with
  | nil => exact Nat.le_refl _
  | cons x xs ih => exact Nat.add_le_add (bound x) ih

-- Summing a constant once per list element multiplies it by the length.
/-- Induction adds one copy of the constant for each element. -/
private theorem sum_map_const {α : Type} (xs : List α) (c : Nat) :
    (xs.map (fun _ => c)).sum = xs.length * c := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.succ_mul, Nat.add_comm]

-- The endpoint list contains exactly the simple two-paths through its middle vertex.
/-- Membership requires the two directed edges and all three pairwise distinctness conditions. -/
theorem simple_two_path_membership {N : Nat} (G : FinDiGraph N) (v w u : Fin N) :
    (v, u) ∈ simpleTwoPathsThrough G w ↔
      G (v, w) = true ∧ G (w, u) = true ∧ v ≠ w ∧ w ≠ u ∧ v ≠ u := by
  simp only [simpleTwoPathsThrough, List.mem_filter, List.mem_flatMap, List.mem_map,
    inNeighbors, outNeighbors, List.mem_finRange, true_and, Prod.mk.injEq, decide_eq_true_eq]
  constructor
  · rintro ⟨⟨source, incoming, target, outgoing, rfl, rfl⟩, distinct⟩
    exact ⟨incoming, outgoing, distinct⟩
  · rintro ⟨incoming, outgoing, distinct⟩
    exact ⟨⟨v, incoming, u, outgoing, rfl, rfl⟩, distinct⟩

-- Pairing distinct entries from two lists enumerates each ordered pair once.
/-- Each row is duplicate-free by distinct right entries, and different rows have different left entries. -/
private theorem paired_neighbors_nodup {α : Type} {xs ys : List α}
    (left : xs.Nodup) (right : ys.Nodup) :
    (xs.flatMap (fun x => ys.map (fun y => (x, y)))).Nodup := by
  induction xs with
  | nil => exact List.nodup_nil
  | cons x xs ih =>
    obtain ⟨fresh, rest⟩ := List.nodup_cons.1 left
    rw [List.flatMap_cons, List.nodup_append]
    refine ⟨?_, ih rest, ?_⟩
    · exact List.Pairwise.map (fun y => (x, y)) (fun _ _ different eq => different (congrArg Prod.snd eq)) right
    · intro first inRow second inRest equal
      subst second
      obtain ⟨y, _, firstPair⟩ := List.mem_map.1 inRow
      obtain ⟨z, inOtherRow, inOtherMap⟩ := List.mem_flatMap.1 inRest
      obtain ⟨q, _, otherPair⟩ := List.mem_map.1 inOtherMap
      have same : x = z := congrArg Prod.fst (firstPair.trans otherPair.symm)
      exact fresh (same.symm ▸ inOtherRow)

-- Each simple two-path is counted once in its middle-vertex list.
/-- Filtering the duplicate-free list of incoming and outgoing neighbor pairs preserves distinctness. -/
theorem simple_two_path_nodup {N : Nat} (G : FinDiGraph N) (w : Fin N) :
    (simpleTwoPathsThrough G w).Nodup := by
  unfold simpleTwoPathsThrough
  exact (paired_neighbors_nodup ((List.nodup_finRange N).filter _) ((List.nodup_finRange N).filter _)).filter _

-- Deduplication preserves distinct entries and never increases length.
/-- Retain the head and remove all its copies from the tail before continuing. -/
private theorem eraseDups_distinct_and_shorter {α : Type} [BEq α] [LawfulBEq α] (xs : List α) :
    xs.eraseDups.Nodup ∧ xs.eraseDups.length ≤ xs.length := by
  induction size : xs.length using Nat.strongRecOn generalizing xs with
  | ind n ih =>
    rw [← size]
    cases xs with
    | nil => exact ⟨List.nodup_nil, Nat.le_refl _⟩
    | cons x tail =>
      let remaining := tail.filter (fun y => !y == x)
      have lengthBound : remaining.length ≤ tail.length := List.length_filter_le _ _
      have decreases : remaining.length < n := size ▸ Nat.lt_succ_of_le lengthBound
      obtain ⟨distinct, shorter⟩ := ih remaining.length decreases remaining rfl
      rw [List.eraseDups_cons, List.nodup_cons]
      refine ⟨⟨?_, distinct⟩, Nat.succ_le_succ (Nat.le_trans shorter lengthBound)⟩
      intro member
      have kept := (List.mem_filter.1 (List.mem_eraseDups.1 member)).2
      simp at kept

-- The candidate list contains every supported ordered return chord exactly once.
/-- Projection sends `(v, w, u)` to `(u, v)` and deduplication retains its membership. -/
theorem candidate_chords_spec {N : Nat} (G : FinDiGraph N) :
    (candidateChords G).Nodup ∧ ∀ u v, (u, v) ∈ candidateChords G ↔
      ∃ w, (v, u) ∈ simpleTwoPathsThrough G w := by
  refine ⟨(eraseDups_distinct_and_shorter _).1, ?_⟩
  intro u v
  simp only [candidateChords, List.mem_eraseDups, List.mem_flatMap, List.mem_finRange,
    true_and, List.mem_map]
  constructor
  · rintro ⟨w, ⟨v', u'⟩, path, equal⟩
    obtain ⟨rfl, rfl⟩ := Prod.mk.injEq .. |>.mp equal
    exact ⟨w, path⟩
  · rintro ⟨w, path⟩
    exact ⟨w, (v, u), path, rfl⟩

-- The number of distinct supported chords is bounded by the simple two-path count.
/-- The projection produces one list entry per path, and deduplication can only reduce its length. -/
theorem candidate_chord_count_le_two_paths {N : Nat} (G : FinDiGraph N) :
    candidateChordCount G ≤ simpleTwoPathCount G := by
  unfold candidateChordCount candidateChords simpleTwoPathCount finSum
  refine Nat.le_trans (eraseDups_distinct_and_shorter _).2 ?_
  rw [List.length_flatMap]
  simp only [List.length_map]
  exact Nat.le_refl _

-- The triangle list at a middle vertex contains exactly the canonical directed cycles through it.
/-- Closing the path supplies the third edge. The strictly least start selects one rotation
    per cycle, and each selected path occurs once in its middle-vertex list. -/
theorem canonical_triangles_spec {N : Nat} (G : FinDiGraph N) (w : Fin N) :
    (canonicalTrianglesThrough G w).Nodup ∧ ∀ v u, (v, u) ∈ canonicalTrianglesThrough G w ↔
      G (v, w) = true ∧ G (w, u) = true ∧ G (u, v) = true ∧ v < w ∧ v < u ∧ w ≠ u := by
  refine ⟨(simple_two_path_nodup G w).filter _, ?_⟩
  intro v u
  simp only [canonicalTrianglesThrough, List.mem_filter, simple_two_path_membership,
    Bool.and_eq_true, decide_eq_true_eq]
  constructor
  · rintro ⟨⟨first, second, _, middleNe, _⟩, ⟨least, closes⟩⟩
    exact ⟨first, second, closes, least.1, least.2, middleNe⟩
  · rintro ⟨first, second, closes, beforeMiddle, beforeLast, middleNe⟩
    exact ⟨⟨first, second, fun eq => (Nat.ne_of_lt beforeMiddle) (congrArg Fin.val eq),
      middleNe, fun eq => (Nat.ne_of_lt beforeLast) (congrArg Fin.val eq)⟩,
      ⟨⟨beforeMiddle, beforeLast⟩, closes⟩⟩

-- The number of canonical directed triangles is bounded by the simple two-path count.
/-- At each middle vertex, the triangle list is a filter of the simple two-path list. -/
theorem directed_triangle_count_le_two_paths {N : Nat} (G : FinDiGraph N) :
    directedTriangleCount G ≤ simpleTwoPathCount G :=
  sum_map_le (fun _ => List.length_filter_le _ _) _

-- Count the full neighbor-pair list for one middle vertex.
/-- Each incoming neighbor gives a row with exactly one pair per outgoing neighbor. -/
private theorem two_path_count_at_le_degree_product {N : Nat} (G : FinDiGraph N) (w : Fin N) :
    (simpleTwoPathsThrough G w).length ≤ d_in G w * d_out G w := by
  unfold simpleTwoPathsThrough
  refine Nat.le_trans (List.length_filter_le _ _) ?_
  rw [List.length_flatMap]
  simpa only [List.length_map, d_in, d_out, sum_map_const] using
    (Nat.le_refl ((inNeighbors G w).length * (outNeighbors G w).length))

-- Count simple two-paths by the degree product and the uniform degree bound.
/-- Each middle vertex contributes at most its incoming times outgoing degree, which is at most `Δ²`. -/
theorem two_path_count_bound {N : Nat} (G : FinDiGraph N) (Δ : Nat)
    (degreeBound : ∀ w, d_in G w ≤ Δ ∧ d_out G w ≤ Δ) :
    simpleTwoPathCount G ≤ finSum (fun w => d_in G w * d_out G w) ∧
      finSum (fun w => d_in G w * d_out G w) ≤ N * Δ ^ 2 := by
  refine ⟨sum_map_le (two_path_count_at_le_degree_product G) _, ?_⟩
  have pointwise (w : Fin N) : d_in G w * d_out G w ≤ Δ ^ 2 := by
    rw [Nat.pow_succ, Nat.pow_one]
    exact Nat.mul_le_mul (degreeBound w).1 (degreeBound w).2
  have total := sum_map_le pointwise (List.finRange N)
  simpa only [finSum, sum_map_const, List.length_finRange] using total

-- The snapshot exponent is bounded by three times the uniform path-count bound.
/-- At most one return chord and at most one triangle per supporting path yield `A + 2C ≤ 3NΔ²`. -/
theorem trial_exponent_bound {N : Nat} (G : FinDiGraph N) (Δ A C : Nat)
    (degreeBound : ∀ w, d_in G w ≤ Δ ∧ d_out G w ≤ Δ)
    (additions : A ≤ simpleTwoPathCount G) (deletions : C ≤ simpleTwoPathCount G) :
    A + 2 * C ≤ 3 * Δ ^ 2 * N := by
  obtain ⟨paths, products⟩ := two_path_count_bound G Δ degreeBound
  have count := Nat.le_trans paths products
  rw [Nat.mul_assoc, Nat.mul_comm (Δ ^ 2) N]
  omega

-- The concrete graph-derived trial exponent requires only the uniform degree bound.
/-- Distinct supported return chords and canonical directed triangles are both bounded by
    the same simple two-path count, so the snapshot exponent bound applies directly. -/
theorem graph_trial_exponent_bound {N : Nat} (G : FinDiGraph N) (Δ : Nat)
    (degreeBound : ∀ w, d_in G w ≤ Δ ∧ d_out G w ≤ Δ) :
    candidateChordCount G + 2 * directedTriangleCount G ≤ 3 * Δ ^ 2 * N :=
  trial_exponent_bound G Δ (candidateChordCount G) (directedTriangleCount G) degreeBound
    (candidate_chord_count_le_two_paths G) (directed_triangle_count_le_two_paths G)

-- Sum the quantities at ticks `0` through `T - 1`.
def tickSum (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | T + 1 => tickSum f T + f T

-- The product of all deletion-trial outcome counts.
def deletionOutcomeProduct {C : Nat} (d : Fin C → Nat) : Nat := (List.ofFn d).prod

-- Support of the list of realized trial outcomes in a frozen snapshot.
/-- Each deletion trial contributes at most `4 = 2 ^ 2` possible outcomes. The binary
    addition outcomes contribute a factor of `2 ^ A` to the Cartesian product size. -/
theorem support_product_bound (A : Nat) {C : Nat} (d : Fin C → Nat) (bound : ∀ j, d j ≤ 4) :
    2 ^ A * deletionOutcomeProduct d ≤ 2 ^ (A + 2 * C) := by
  have productBound : ∀ {n : Nat} (f : Fin n → Nat), (∀ j, f j ≤ 4) →
      deletionOutcomeProduct f ≤ 2 ^ (2 * n) := by
    intro n
    induction n with
    | zero => intro f _; simp [deletionOutcomeProduct]
    | succ n ih =>
      intro f bounded
      have rest := ih (fun j => f j.succ) (fun j => bounded j.succ)
      change (List.ofFn f).prod ≤ 2 ^ (2 * (n + 1))
      rw [List.ofFn_succ, List.prod_cons, Nat.mul_succ, Nat.pow_add, Nat.mul_comm (2 ^ (2 * n))]
      exact Nat.mul_le_mul (bounded 0) rest
  rw [Nat.pow_add]
  exact Nat.mul_le_mul_left _ (productBound d bound)

-- Linear vertex growth gives the time-dependent bound on the snapshot exponent.
/-- Substitute the bound `N ≤ a + b * t` into the snapshot counting inequality. -/
theorem trial_exponent_linear_growth {N : Nat} (G : FinDiGraph N) (Δ A C a b t : Nat)
    (degreeBound : ∀ w, d_in G w ≤ Δ ∧ d_out G w ≤ Δ)
    (additions : A ≤ simpleTwoPathCount G) (deletions : C ≤ simpleTwoPathCount G)
    (growth : N ≤ a + b * t) : A + 2 * C ≤ 3 * Δ ^ 2 * (a + b * t) :=
  Nat.le_trans (trial_exponent_bound G Δ A C degreeBound additions deletions)
    (Nat.mul_le_mul_left _ growth)

-- A pointwise comparison remains valid after summation over a horizon.
/-- The new tick at each induction step contributes its pointwise inequality. -/
private theorem tickSum_mono {f g : Nat → Nat} {T : Nat} (bound : ∀ t, t < T → f t ≤ g t) :
    tickSum f T ≤ tickSum g T := by
  induction T with
  | zero => exact Nat.le_refl _
  | succ T ih =>
    exact Nat.add_le_add (ih (fun t ht => bound t (Nat.lt_trans ht (Nat.lt_succ_self T))))
      (bound T (Nat.lt_succ_self T))

-- A constant factor can be taken out of a tick sum.
/-- Distributivity gives the factorization at every successor horizon. -/
private theorem tickSum_mul (c : Nat) (f : Nat → Nat) (T : Nat) :
    tickSum (fun t => c * f t) T = c * tickSum f T := by
  induction T with
  | zero => simp [tickSum]
  | succ T ih => simp only [tickSum, ih, Nat.mul_add]

-- Sum an affine bound by counting the constant term and summing the tick indices.
/-- Induction gives `a * T` for the constant term and `b` times the sum of tick indices. -/
private theorem tickSum_affine (a b T : Nat) :
    tickSum (fun t => a + b * t) T = a * T + b * tickSum id T := by
  induction T with
  | zero => simp [tickSum]
  | succ T ih =>
    simp only [tickSum, ih, id, Nat.mul_succ a T, Nat.mul_add]
    ac_rfl

-- Exact twice-triangular sum of the tick indices.
/-- Doubling the sum of tick indices below `T` gives the product `T * (T - 1)`. -/
theorem twice_tick_index_sum (T : Nat) : 2 * tickSum id T = T * (T - 1) := by
  induction T with
  | zero => rfl
  | succ T ih =>
    rw [tickSum, Nat.mul_add, ih]
    cases T with
    | zero => rfl
    | succ k =>
      simp only [id, Nat.succ_sub_one]
      rw [Nat.succ_mul (k + 1) (k + 1), Nat.mul_succ (k + 1) k]
      omega

-- Exact doubled horizon sum of the affine exponent bound.
/-- Factor out the degree coefficient and apply the twice-triangular identity to the linear term. -/
theorem twice_quadratic_horizon_sum (Δ a b T : Nat) :
    2 * tickSum (fun t => 3 * Δ ^ 2 * (a + b * t)) T =
      3 * Δ ^ 2 * (2 * a * T + b * T * (T - 1)) := by
  rw [tickSum_mul, tickSum_affine]
  calc
    _ = 3 * Δ ^ 2 * (2 * a * T + b * (2 * tickSum id T)) := by
      rw [Nat.mul_left_comm 2, Nat.mul_add]
      congr 1 <;> ac_rfl
    _ = _ := by rw [twice_tick_index_sum, Nat.mul_assoc b]

-- The sum of trial exponents is bounded by the quadratic horizon expression.
/-- Substitute the per-tick affine bounds and replace the index sum by its exact closed form.
    The numerator of the division by two is even by the doubled index-sum identity. -/
theorem trial_exponent_horizon_bound (A C : Nat → Nat) (Δ a b T : Nat)
    (pointwise : ∀ t, t < T → A t + 2 * C t ≤ 3 * Δ ^ 2 * (a + b * t)) :
    tickSum (fun t => A t + 2 * C t) T ≤
      3 * Δ ^ 2 * (a * T + b * T * (T - 1) / 2) := by
  refine Nat.le_trans (tickSum_mono pointwise) ?_
  rw [tickSum_mul, tickSum_affine, Nat.mul_assoc b, ← twice_tick_index_sum]
  have exactDivision : b * (2 * tickSum id T) / 2 = b * tickSum id T := by
    rw [Nat.mul_comm 2, ← Nat.mul_assoc, Nat.mul_div_cancel _ (by decide : 0 < 2)]
  rw [exactDivision]
  exact Nat.le_refl _

-- Apply the horizon bound to a family of snapshots with uniformly bounded degrees.
/-- The graph hypotheses at each tick give the pointwise trial bounds consumed by the horizon sum. -/
theorem substrate_horizon_bound (N A C : Nat → Nat) (G : (t : Nat) → FinDiGraph (N t)) (Δ a b T : Nat)
    (degreeBound : ∀ t, t < T → ∀ w, d_in (G t) w ≤ Δ ∧ d_out (G t) w ≤ Δ)
    (additions : ∀ t, t < T → A t ≤ simpleTwoPathCount (G t))
    (deletions : ∀ t, t < T → C t ≤ simpleTwoPathCount (G t))
    (growth : ∀ t, t < T → N t ≤ a + b * t) :
    tickSum (fun t => A t + 2 * C t) T ≤ 3 * Δ ^ 2 * (a * T + b * T * (T - 1) / 2) :=
  trial_exponent_horizon_bound A C Δ a b T (fun t ht =>
    trial_exponent_linear_growth (G t) Δ (A t) (C t) a b t
      (degreeBound t ht) (additions t ht) (deletions t ht) (growth t ht))

/-- The quadratic horizon bound with both trial counts derived from each input graph. -/
theorem graph_trial_exponent_horizon_bound (N : Nat → Nat) (G : (t : Nat) → FinDiGraph (N t))
    (Δ a b T : Nat) (degreeBound : ∀ t, t < T → ∀ w, d_in (G t) w ≤ Δ ∧ d_out (G t) w ≤ Δ)
    (growth : ∀ t, t < T → N t ≤ a + b * t) :
    tickSum (fun t => candidateChordCount (G t) + 2 * directedTriangleCount (G t)) T ≤
      3 * Δ ^ 2 * (a * T + b * T * (T - 1) / 2) :=
  trial_exponent_horizon_bound (fun t => candidateChordCount (G t))
    (fun t => directedTriangleCount (G t)) Δ a b T fun t within =>
      Nat.le_trans (graph_trial_exponent_bound (G t) Δ (degreeBound t within))
        (Nat.mul_le_mul_left _ (growth t within))

end QBD.Ch01

#print axioms QBD.Ch01.support_product_bound
#print axioms QBD.Ch01.substrate_horizon_bound
#print axioms QBD.Ch01.graph_trial_exponent_horizon_bound
```

#### `QBD.Ch01.L1_5_5_RelationalVertexEmergence` (`code/lean/QBD/Ch01/L1_5_5_RelationalVertexEmergence.lean`)

```lean
module

public import QBD.Ch01.Defs

@[expose] public section

namespace QBD.Ch01

-- The ambient vertex set in its canonical order, including isolated vertices.
def ambientVertices {N : Nat} (_G : FinDiGraph N) : List (Fin N) := List.finRange N

-- All snapshots of a run, including the input and final snapshots.
def vacuumTrace {N : Nat} (G : FinDiGraph N) : List (VacuumTask N) → List (FinDiGraph N)
  | [] => [G]
  | task :: rest => G :: vacuumTrace (task.result G) rest

-- Every task in a sequence is checked against its own input snapshot.
def LegalVacuumSequence {N : Nat} (G : FinDiGraph N) : List (VacuumTask N) → Prop
  | [] => True
  | task :: rest => task.Legal G ∧ LegalVacuumSequence (task.result G) rest

-- Positive total degree is exactly edge incidence.
/-- A vertex is active precisely when it is the source or target of some present directed edge. -/
theorem active_vertex_iff_incident {N : Nat} (G : FinDiGraph N) (x : Fin N) :
    V_act G x ↔ ∃ y, G (y, x) = true ∨ G (x, y) = true := by
  have incoming : 0 < d_in G x ↔ ∃ y, G (y, x) = true := by
    simp only [d_in, inNeighbors, ← List.countP_eq_length_filter,
      List.countP_pos_iff, List.mem_finRange, true_and]
  have outgoing : 0 < d_out G x ↔ ∃ y, G (x, y) = true := by
    simp only [d_out, outNeighbors, ← List.countP_eq_length_filter,
      List.countP_pos_iff, List.mem_finRange, true_and]
  constructor
  · intro active
    have positive : 0 < d_in G x ∨ 0 < d_out G x := by
      change 0 < d_in G x + d_out G x at active
      omega
    rcases positive with input | output
    · obtain ⟨y, edge⟩ := incoming.1 input
      exact ⟨y, Or.inl edge⟩
    · obtain ⟨y, edge⟩ := outgoing.1 output
      exact ⟨y, Or.inr edge⟩
  · rintro ⟨y, edge | edge⟩
    · have positive := incoming.2 ⟨y, edge⟩
      change 0 < d_in G x + d_out G x
      omega
    · have positive := outgoing.2 ⟨y, edge⟩
      change 0 < d_in G x + d_out G x
      omega

-- A one-coordinate update replaces exactly one contribution to a duplicate-free count.
/-- The updated count plus the old bit equals the old count plus the new bit when the key
    occurs. With the key absent, the old and new contributions are both zero. -/
private theorem countP_updateAt {α : Type} [DecidableEq α] (f : α → Bool) (key : α) (value : Bool)
    (xs : List α) (distinct : xs.Nodup) :
    xs.countP (updateAt f key value) + (if key ∈ xs then (f key).toNat else 0) =
      xs.countP f + (if key ∈ xs then value.toNat else 0) := by
  induction xs with
  | nil => simp
  | cons x tail ih =>
    obtain ⟨fresh, rest⟩ := List.nodup_cons.1 distinct
    by_cases here : x = key
    · subst x
      have unchanged : tail.countP (updateAt f key value) = tail.countP f := by
        apply List.countP_congr
        intro y member
        have different : y ≠ key := fun equal => fresh (equal ▸ member)
        simp [updateAt, different]
      rw [List.countP_cons, List.countP_cons, unchanged]
      simp only [List.mem_cons, true_or]
      cases f key <;> cases value <;> simp [updateAt, Bool.toNat, Nat.add_comm, Nat.add_left_comm]
    · have unchanged : updateAt f key value x = f x := by simp [updateAt, here]
      rw [List.countP_cons, List.countP_cons, unchanged]
      simp only [List.mem_cons, Ne.symm here, false_or]
      have counts := ih rest
      omega

-- Outgoing degree changes only in the row of the edited edge's source.
/-- Apply the one-coordinate count identity to the source row. All other rows are unchanged. -/
private theorem out_degree_update {N : Nat} (G : FinDiGraph N) (u v x : Fin N) (value : Bool) :
    d_out (updateAt G (u, v) value) x + (if x = u then (G (u, v)).toNat else 0) =
      d_out G x + (if x = u then value.toNat else 0) := by
  by_cases source : x = u
  · subst x
    have counts := countP_updateAt (fun y => G (u, y)) v value (List.finRange N) (List.nodup_finRange N)
    unfold updateAt at counts
    simpa [d_out, outNeighbors, ← List.countP_eq_length_filter, updateAt] using counts
  · simp [d_out, outNeighbors, updateAt, source]

-- Incoming degree changes only in the column of the edited edge's target.
/-- Apply the one-coordinate count identity to the target column. All other columns are unchanged. -/
private theorem in_degree_update {N : Nat} (G : FinDiGraph N) (u v x : Fin N) (value : Bool) :
    d_in (updateAt G (u, v) value) x + (if x = v then (G (u, v)).toNat else 0) =
      d_in G x + (if x = v then value.toNat else 0) := by
  by_cases target : x = v
  · subst x
    have counts := countP_updateAt (fun y => G (y, v)) u value (List.finRange N) (List.nodup_finRange N)
    unfold updateAt at counts
    simpa [d_in, inNeighbors, ← List.countP_eq_length_filter, updateAt] using counts
  · simp [d_in, inNeighbors, updateAt, target]

-- The outgoing degree change from inserting an absent pair.
/-- Only the source gains an outgoing edge. -/
theorem add_out_degree {N : Nat} (G : FinDiGraph N) (u v x : Fin N) (absent : G (u, v) = false) :
    d_out (addAdjacency u v G) x = d_out G x + (if x = u then 1 else 0) := by
  simpa [addAdjacency, absent, Bool.toNat] using out_degree_update G u v x true

-- The incoming degree change from inserting an absent pair.
/-- Only the target gains an incoming edge. -/
theorem add_in_degree {N : Nat} (G : FinDiGraph N) (u v x : Fin N) (absent : G (u, v) = false) :
    d_in (addAdjacency u v G) x = d_in G x + (if x = v then 1 else 0) := by
  simpa [addAdjacency, absent, Bool.toNat] using in_degree_update G u v x true

-- The total incidence change from inserting an absent pair.
/-- Sum the outgoing and incoming changes to add one contribution at each endpoint. -/
theorem add_total_degree {N : Nat} (G : FinDiGraph N) (u v x : Fin N) (absent : G (u, v) = false) :
    d_tot (addAdjacency u v G) x = d_tot G x + (if x = u then 1 else 0) + (if x = v then 1 else 0) := by
  unfold d_tot
  rw [add_out_degree G u v x absent, add_in_degree G u v x absent]
  ac_rfl

-- Addition activates both endpoints and retains all previously active vertices.
/-- The degree increments make each endpoint active and leave all other degrees unchanged. -/
theorem add_active_vertices {N : Nat} (G : FinDiGraph N) (u v x : Fin N) (absent : G (u, v) = false) :
    V_act (addAdjacency u v G) x ↔ V_act G x ∨ x = u ∨ x = v := by
  unfold V_act
  rw [add_total_degree G u v x absent]
  by_cases source : x = u <;> by_cases target : x = v <;> simp [source, target] <;> omega

-- The outgoing degree change from deleting a present pair.
/-- The source loses one outgoing incidence. The additive form avoids truncated subtraction. -/
theorem del_out_degree {N : Nat} (G : FinDiGraph N) (u v x : Fin N) (present : G (u, v) = true) :
    d_out (delAdjacency u v G) x + (if x = u then 1 else 0) = d_out G x := by
  simpa [delAdjacency, present, Bool.toNat] using out_degree_update G u v x false

-- The incoming degree change from deleting a present pair.
/-- The target loses one incoming incidence. The additive form records the exact loss. -/
theorem del_in_degree {N : Nat} (G : FinDiGraph N) (u v x : Fin N) (present : G (u, v) = true) :
    d_in (delAdjacency u v G) x + (if x = v then 1 else 0) = d_in G x := by
  simpa [delAdjacency, present, Bool.toNat] using in_degree_update G u v x false

-- The total incidence change from deleting a present pair.
/-- Add the incoming and outgoing losses to the new degree to recover the old degree. -/
theorem del_total_degree {N : Nat} (G : FinDiGraph N) (u v x : Fin N) (present : G (u, v) = true) :
    d_tot (delAdjacency u v G) x + (if x = u then 1 else 0) + (if x = v then 1 else 0) = d_tot G x := by
  have output := del_out_degree G u v x present
  have input := del_in_degree G u v x present
  unfold d_tot
  omega

-- Deletion removes an endpoint from the active set exactly at old degree one.
/-- Distinct endpoints lose one incidence each, and every other total degree is unchanged. -/
theorem del_active_vertices {N : Nat} (G : FinDiGraph N) (u v x : Fin N)
    (distinct : u ≠ v) (present : G (u, v) = true) :
    V_act (delAdjacency u v G) x ↔ V_act G x ∧ ¬ ((x = u ∨ x = v) ∧ d_tot G x = 1) := by
  have oneLoss {old new : Nat} (loss : new + 1 = old) : 0 < new ↔ 0 < old ∧ old ≠ 1 := by
    constructor
    · intro positive
      exact ⟨by omega, fun one => by omega⟩
    · intro ⟨_, notOne⟩
      exact Nat.pos_of_ne_zero (fun zero => notOne (by omega))
  have balance := del_total_degree G u v x present
  unfold V_act
  by_cases source : x = u
  · have target : x ≠ v := fun equal => distinct (source.symm.trans equal)
    rw [ite_eq_left source, ite_eq_right target, Nat.add_zero] at balance
    simp only [show x = u ∨ x = v from Or.inl source, true_and]
    exact oneLoss balance
  · by_cases target : x = v
    · rw [ite_eq_right source, ite_eq_left target, Nat.add_zero] at balance
      simp only [show x = u ∨ x = v from Or.inr target, true_and]
      exact oneLoss balance
    · simp only [ite_eq_right source, ite_eq_right target, Nat.add_zero] at balance
      simp [source, target, balance]

-- Legal primitive tasks preserve irreflexivity and asymmetry.
/-- The diagonal is untouched. Insertion checks the reverse edge, and deletion only removes an edge. -/
theorem vacuum_task_preserves_causality {N : Nat} (G : FinDiGraph N) (task : VacuumTask N)
    (causal : CausalAdjacency G) (legal : task.Legal G) : CausalAdjacency (task.result G) := by
  have diagonalUnchanged (u v x : Fin N) (different : u ≠ v) (value : Bool) :
      updateAt G (u, v) value (x, x) = false := by
    have other : (x, x) ≠ (u, v) := by
      intro equal
      obtain ⟨source, target⟩ := Prod.mk.injEq .. |>.mp equal
      exact different (source.symm.trans target)
    simp [updateAt, other, causal.1 x]
  cases task with
  | add u v =>
    obtain ⟨different, _, reverseAbsent⟩ := legal
    refine ⟨fun x => diagonalUnchanged u v x different true, ?_⟩
    intro x y present
    change updateAt G (u, v) true (x, y) = true at present
    change updateAt G (u, v) true (y, x) = false
    by_cases edited : (x, y) = (u, v)
    · obtain ⟨rfl, rfl⟩ := Prod.mk.injEq .. |>.mp edited
      simp [updateAt, Ne.symm different, reverseAbsent]
    · have wasPresent : G (x, y) = true := by simpa [updateAt, edited] using present
      have reverseUnedited : (y, x) ≠ (u, v) := by
        intro equal
        obtain ⟨rfl, rfl⟩ := Prod.mk.injEq .. |>.mp equal
        rw [reverseAbsent] at wasPresent
        contradiction
      simp [updateAt, reverseUnedited, causal.2 x y wasPresent]
  | del u v =>
    obtain ⟨different, _⟩ := legal
    refine ⟨fun x => diagonalUnchanged u v x different false, ?_⟩
    intro x y present
    change updateAt G (u, v) false (x, y) = true at present
    change updateAt G (u, v) false (y, x) = false
    have wasPresent : G (x, y) = true := by
      unfold updateAt at present
      split at present
      · contradiction
      · exact present
    unfold updateAt
    split
    · rfl
    · exact causal.2 x y wasPresent

-- Ambient vertices and incidence throughout any finite primitive sequence.
/-- Every snapshot stays on the same `Fin N`. Its ambient enumeration is unchanged,
    and its active vertices are precisely the endpoints of its present edges. -/
theorem ambient_vertex_set_invariant {N : Nat} (G : FinDiGraph N) (tasks : List (VacuumTask N)) :
    ∀ S ∈ vacuumTrace G tasks,
      ambientVertices S = ambientVertices G ∧ (ambientVertices S).length = N ∧
      (∀ x, V_act S x ↔ ∃ y, S (y, x) = true ∨ S (x, y) = true) := by
  intro S _
  exact ⟨rfl, List.length_finRange, active_vertex_iff_incident S⟩

-- Causal adjacency holds at every step of a finite legal sequence.
/-- Induction checks each legal edit against its input and propagates the causal adjacency conditions. -/
theorem vacuum_trace_preserves_causality {N : Nat} (G : FinDiGraph N) (tasks : List (VacuumTask N))
    (causal : CausalAdjacency G) (legal : LegalVacuumSequence G tasks) :
    ∀ S ∈ vacuumTrace G tasks, CausalAdjacency S := by
  induction tasks generalizing G with
  | nil =>
    intro S member
    have same : S = G := by simpa [vacuumTrace] using member
    exact same.symm ▸ causal
  | cons task rest ih =>
    intro S member
    rcases List.mem_cons.1 member with same | later
    · exact same.symm ▸ causal
    · exact ih (task.result G) (vacuum_task_preserves_causality G task causal legal.1) legal.2 S later

/-- The vertex type belongs to the graph state, and can vary between initial states. -/
structure DynamicCausalGraph where
  V : Type u
  decEq : DecidableEq V
  edges : Edge V → Bool

/-- Each primitive is indexed by the state whose vertices it edits. -/
inductive DynamicEdit (G : DynamicCausalGraph.{u}) where
  | add (source target : G.V)
  | del (source target : G.V)

def DynamicEdit.endpoints {G : DynamicCausalGraph.{u}} : DynamicEdit G → Edge G.V
  | .add u v | .del u v => (u, v)

def DynamicEdit.apply {G : DynamicCausalGraph.{u}} (edit : DynamicEdit G) : DynamicCausalGraph.{u} :=
  letI := G.decEq
  { G with edges := updateAt G.edges edit.endpoints (match edit with | .add .. => true | .del .. => false) }

def DynamicCausalGraph.Incident (G : DynamicCausalGraph.{u}) (x : G.V) : Prop :=
  ∃ y, G.edges (y, x) = true ∨ G.edges (x, y) = true

/-- A primitive leaves incidence unchanged away from its two endpoints. -/
theorem dynamic_edit_preserves_carrier {G : DynamicCausalGraph.{u}} (edit : DynamicEdit G) :
    edit.apply.V = G.V ∧ ∀ x : G.V, x ≠ edit.endpoints.1 → x ≠ edit.endpoints.2 →
      (edit.apply.Incident x ↔ G.Incident x) := by
  refine ⟨rfl, ?_⟩
  intro x notSource notTarget
  have incoming (y : G.V) : (y, x) ≠ edit.endpoints :=
    fun equal => notTarget (congrArg Prod.snd equal)
  have outgoing (y : G.V) : (x, y) ≠ edit.endpoints :=
    fun equal => notSource (congrArg Prod.fst equal)
  simp [DynamicCausalGraph.Incident, DynamicEdit.apply, updateAt, incoming, outgoing]

/-- Each subsequent primitive edits the graph resulting from its predecessor. -/
inductive DynamicTrace : DynamicCausalGraph.{u} → Type (u + 1) where
  | nil (G) : DynamicTrace G
  | cons {G} (edit : DynamicEdit G) (rest : DynamicTrace edit.apply) : DynamicTrace G

def DynamicTrace.resultEdges {G : DynamicCausalGraph.{u}} : DynamicTrace G → Edge G.V → Bool
  | .nil G => G.edges
  | .cons _ rest => rest.resultEdges

def DynamicTrace.apply {G : DynamicCausalGraph.{u}} (trace : DynamicTrace G) : DynamicCausalGraph.{u} :=
  { G with edges := trace.resultEdges }

def DynamicTrace.Touches {G : DynamicCausalGraph.{u}} : DynamicTrace G → G.V → Prop
  | .nil _, _ => False
  | .cons edit rest, x => x = edit.endpoints.1 ∨ x = edit.endpoints.2 ∨ rest.Touches x

/-- Incidence can change over a finite trace only at a vertex touched by some edit. -/
theorem dynamic_trace_preserves_carrier {G : DynamicCausalGraph.{u}} (trace : DynamicTrace G) :
    trace.apply.V = G.V ∧ ∀ x : G.V, ¬ trace.Touches x →
      (trace.apply.Incident x ↔ G.Incident x) := by
  refine ⟨rfl, ?_⟩
  induction trace with
  | nil => intro x _; rfl
  | cons edit rest ih =>
    intro x untouched
    change ¬ (x = edit.endpoints.1 ∨ x = edit.endpoints.2 ∨ rest.Touches x) at untouched
    exact (ih x (fun touched => untouched (Or.inr (Or.inr touched)))).trans
      ((dynamic_edit_preserves_carrier edit).2 x
        (fun equal => untouched (Or.inl equal)) (fun equal => untouched (Or.inr (Or.inl equal))))

end QBD.Ch01

#print axioms QBD.Ch01.ambient_vertex_set_invariant
#print axioms QBD.Ch01.vacuum_trace_preserves_causality
#print axioms QBD.Ch01.dynamic_edit_preserves_carrier
#print axioms QBD.Ch01.dynamic_trace_preserves_carrier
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

#### `QBD.Ch04.Defs` (`code/lean/QBD/Ch04/Defs.lean`)

```lean
module

public import QBD.Ch01.L1_3_5_FiniteInformationSubstrate
public import QBD.Ch01.L1_5_5_RelationalVertexEmergence
public import QBD.Ch02.Defs
public import QBD.Ch03.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

universe u

/-- §4.1.1. Snapshot morphisms are typed directed edge lists. -/
abbrev CausHom {V : Type u} (G : RelTimestampedGraph V) (a b : V) :=
  {p : List (Edge V) // DirectedEdgePath G.edges a b p}

def causId {V : Type u} (G : RelTimestampedGraph V) (a : V) : CausHom G a a := ⟨[], rfl⟩

def causComp {V : Type u} {G : RelTimestampedGraph V} {a b c : V}
    (p : CausHom G a b) (q : CausHom G b c) : CausHom G a c :=
  ⟨p.val ++ q.val, p.property.append q.property⟩

/-- §4.1.2. Historical objects are predicates on immutable creation occurrences. -/
abbrev History (N : Nat) := CreationOccurrence N → Prop

def HistoricalInclusion {α : Type u} (A B : α → Prop) : Prop := ∀ e, A e → B e

def historyInclude {α : Type u} {A B : α → Prop} (h : HistoricalInclusion A B)
    (x : Subtype A) : Subtype B := ⟨x.val, h x.val x.property⟩

def historySupport {N : Nat} (A : History N) (e : Edge (Fin N)) : Prop :=
  ∃ w, A w ∧ w.edge = e

/-- §4.2.8. Eligible morphisms encode mediated influence. -/
abbrev EffectiveHom {V : Type u} (G : RelTimestampedGraph V) (a b : V) :=
  {p : CausHom G a b // IsMediatedPath G a b p.val}

/-- §4.3.1. An annotated graph has a global three-bit diagnostic at each ordered triple. -/
abbrev Graph (V : Type) := Edge V → Bool
abbrev Field (V : Type) := (V × V × V) → Fin 3 → Bool

def add {V : Type} (a b : Field V) : Field V :=
  fun p i => xor (a p i) (b p i)

def observe {V : Type} (E : Graph V) : Field V :=
  fun p i => match i.val with
    | 0 => xor (E (p.1, p.2.1)) (E (p.2.1, p.2.2))
    | 1 => xor (E (p.2.1, p.2.2)) (E (p.2.2, p.1))
    | _ => xor (E (p.2.2, p.1)) (E (p.1, p.2.1))

def edgeDifference {V : Type} (E F : Graph V) : Graph V :=
  fun e => xor (E e) (F e)

def transport {V : Type} (E F : Graph V) (b : Field V) : Field V :=
  add b (add (observe E) (observe F))

/-- §4.3.2. The awareness lift transports diagnostics along the graph change. -/
def lift {V A B : Type} (E F : Graph V) (k : A → B)
    (x : A × Field V) : B × Field V :=
  (k x.1, transport E F x.2)

/-- §4.3.3. Context extraction is projection to the base. -/
def extract {A S : Type} (x : A × S) : A := x.1

/-- §4.3.4. The meta-check copies the same diagnostic field. -/
def duplicate {A S : Type} (x : A × S) : (A × S) × S := (x, x.2)

abbrev BitVector (n : Nat) := Fin n → Bool
def zeroVec (n : Nat) : BitVector n := fun _ => false
def xorVec {n : Nat} (a b : BitVector n) : BitVector n := fun i => xor (a i) (b i)
def shiftOp {n : Nat} (offset x : BitVector n) : BitVector n := xorVec x offset
def IsAffineShift {n : Nat} (k : BitVector n → BitVector n) (offset : BitVector n) : Prop :=
  k (zeroVec n) = offset ∧ ∀ x y, k (xorVec x y) = xorVec (k x) y

/-- §4.5.3. Addition candidates are absent return chords with PUC and AEC checks. -/
def AdditionMode {N : Nat} (G : TimestampedGraph (Fin N)) (v w u : Fin N) : Prop :=
  GeometricConstructibility G.toDiGraph v w u ∧
    Ch02.ThreeDistinct v w u ∧ ¬ G.edges (u, v) ∧
    AcyclicEffectiveCausality ((addRecordedEdge (u, v) (newCreationHeight G u) G).toRel)

/-- §4.5.4. Deletion candidates are old directed triangles. -/
def DeletionMode {N : Nat} (G : TimestampedGraph (Fin N)) (v w u : Fin N) : Prop :=
  Ch02.ThreeDistinct v w u ∧ G.toDiGraph.ThreeCycle v w u

def vertexStress {N : Nat} (G : TimestampedGraph (Fin N)) (v : Fin N) : Nat :=
  finSum fun middle => ((canonicalTrianglesThrough G.E middle).filter
    (fun (first, last) => decide (v = first ∨ v = middle ∨ v = last))).length

def additionStress {N : Nat} (G : TimestampedGraph (Fin N)) (v w u : Fin N) : Nat :=
  vertexStress G v + vertexStress G w + vertexStress G u

def deletionStress {N : Nat} (G : TimestampedGraph (Fin N)) (v w u : Fin N) : Nat :=
  additionStress G v w u - 1

/-- §4.5.1. The discrete scan yields candidates with data for weighting the frozen proposals. -/
structure UniversalConstructor {N : Nat} (G : TimestampedGraph (Fin N)) where
  additions : (Fin N × Fin N × Fin N) → Prop
  deletions : (Fin N × Fin N × Fin N) → Prop
  additions_spec : ∀ v w u, additions (v, w, u) ↔ AdditionMode G v w u
  deletions_spec : ∀ v w u, deletions (v, w, u) ↔ DeletionMode G v w u

def scanConstructor {N : Nat} (G : TimestampedGraph (Fin N)) : UniversalConstructor G where
  additions p := AdditionMode G p.1 p.2.1 p.2.2
  deletions p := DeletionMode G p.1 p.2.1 p.2.2
  additions_spec _ _ _ := Iff.rfl
  deletions_spec _ _ _ := Iff.rfl

def IsLegalAdditionSet {V : Type u} (E A : Edge V → Prop) : Prop := ∀ e, A e → ¬ E e
def IsLegalDeletionSet {V : Type u} (E D : Edge V → Prop) : Prop := ∀ e, D e → E e

def merge_edge {V : Type u} (E : Edge V → Prop) (e : Edge V) : Edge V → Prop :=
  fun x => E x ∨ x = e

/-- §4.6.1. Reciprocal winners cancel before frozen deletions are applied. -/
def retainedAdditions {V : Type u} (A : Edge V → Prop) (e : Edge V) : Prop :=
  A e ∧ ¬ A (e.2, e.1)

def evolutionEdges {V : Type u} (E A D : Edge V → Prop) (e : Edge V) : Prop :=
  (E e ∨ A e) ∧ ¬ D e

noncomputable def evolutionOperator {N : Nat} (G : TimestampedGraph (Fin N))
    (A D : Edge (Fin N) → Prop) : TimestampedGraph (Fin N) := by
  classical
  exact ⟨fun e => decide (evolutionEdges G.edges (retainedAdditions A) D e),
    fun e => if retainedAdditions A e then newCreationHeight G e.1
      else if G.edges e ∧ ¬ D e then G.H e else 0⟩

/-- Apply the realization to the substrate, appending a record for each retained birth. -/
noncomputable def evolveSubstrate {N : Nat} (G : CausalGraphSubstrate N)
    (A D : Edge (Fin N) → Prop) : CausalGraphSubstrate N := by
  classical
  let new := (List.finRange N).flatMap fun u =>
    (List.finRange N).filterMap fun v =>
      if retainedAdditions A (u, v) then
        some (CreationOccurrence.mk (u, v) (G.tick + 1) (newCreationHeight G.snapshot u))
      else none
  exact ⟨G.tick + 1, evolutionOperator G.snapshot A D,
    fun e => if retainedAdditions A e then G.tick + 1 else G.activeBirth e,
    G.ledger ++ new⟩

end QBD.Ch04
```

#### `QBD.Ch04.FrozenTick` (`code/lean/QBD/Ch04/FrozenTick.lean`)

```lean
module

public import QBD.Ch04.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

variable {N : Nat}

/-- The ordered support triple of an admitted return chord. -/
abbrev AdditionSite (G : TimestampedGraph (Fin N)) :=
  {p : Fin N × Fin N × Fin N // AdditionMode G p.1 p.2.1 p.2.2}

/-- Each old directed triangle is listed once, starting at its least vertex. -/
abbrev TriangleSite (G : TimestampedGraph (Fin N)) :=
  {p : Fin N × Fin N × Fin N // DeletionMode G p.1 p.2.1 p.2.2 ∧ p.1 < p.2.1 ∧ p.1 < p.2.2}

abbrev FrozenTickOutcome (G : TimestampedGraph (Fin N)) :=
  (AdditionSite G → Bool) × (TriangleSite G → Option (Fin 3))

def triangleCoordinate (p : Fin N × Fin N × Fin N) (j : Fin 3) : Edge (Fin N) :=
  match j.val with
  | 0 => (p.1, p.2.1)
  | 1 => (p.2.1, p.2.2)
  | _ => (p.2.2, p.1)

def frozenAdditions (G : TimestampedGraph (Fin N)) (ξ : FrozenTickOutcome G)
    (e : Edge (Fin N)) : Prop :=
  ∃ a : AdditionSite G, ξ.1 a = true ∧ (a.val.2.2, a.val.1) = e

def frozenDeletions (G : TimestampedGraph (Fin N)) (ξ : FrozenTickOutcome G)
    (e : Edge (Fin N)) : Prop :=
  ∃ (c : TriangleSite G) (j : Fin 3), ξ.2 c = some j ∧ triangleCoordinate c.val j = e

noncomputable def realizeFrozenTick (G : TimestampedGraph (Fin N)) (ξ : FrozenTickOutcome G) :
    TimestampedGraph (Fin N) :=
  evolutionOperator G (frozenAdditions G ξ) (frozenDeletions G ξ)

theorem frozen_additions_absent (G : TimestampedGraph (Fin N)) (ξ : FrozenTickOutcome G) :
    IsLegalAdditionSet G.edges (frozenAdditions G ξ) := by
  rintro e ⟨site, _, rfl⟩
  exact site.property.2.2.1

theorem triangle_coordinate_present (G : TimestampedGraph (Fin N)) (site : TriangleSite G) (j : Fin 3) :
    G.edges (triangleCoordinate site.val j) := by
  have edges := site.property.1.2
  obtain ⟨j, hj⟩ := j
  match j with
  | 0 => exact edges.1.2.2.2.1
  | 1 => exact edges.1.2.2.2.2
  | 2 => exact edges.2
  | n + 3 => omega

theorem frozen_deletions_present (G : TimestampedGraph (Fin N)) (ξ : FrozenTickOutcome G) :
    IsLegalDeletionSet G.edges (frozenDeletions G ξ) := by
  rintro e ⟨site, j, _, rfl⟩
  exact triangle_coordinate_present G site j

end QBD.Ch04

#print axioms QBD.Ch04.frozen_additions_absent
#print axioms QBD.Ch04.triangle_coordinate_present
#print axioms QBD.Ch04.frozen_deletions_present
```

#### `QBD.Ch04.L4_6_6_ExactUnpumpedQuiescence` (`code/lean/QBD/Ch04/L4_6_6_ExactUnpumpedQuiescence.lean`)

```lean
module

public import QBD.Ch04.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

theorem evolution_edges_fixed_iff {V : Type} {E A D : Edge V → Prop}
    (addLegal : IsLegalAdditionSet E A) (delLegal : IsLegalDeletionSet E D) :
    (∀ e, evolutionEdges E A D e ↔ E e) ↔ ((∀ e, ¬ A e) ∧ (∀ e, ¬ D e)) := by
  constructor
  · intro fixed
    refine ⟨?_, ?_⟩
    · intro e selected
      have absent := addLegal e selected
      have notDeleted : ¬ D e := fun removed => absent (delLegal e removed)
      exact absent ((fixed e).mp ⟨Or.inr selected, notDeleted⟩)
    · intro e removed
      exact ((fixed e).mpr (delLegal e removed)).2 removed
  · intro ⟨noAdd, noDelete⟩ e
    simp [evolutionEdges, noAdd e, noDelete e]

/-- The support of the tick records which outcomes have positive weight. -/
theorem exact_unpumped_quiescence {V Ω C : Type} {E eligible : Edge V → Prop}
    (supported : Ω → Prop) (selected deleted : Ω → Edge V → Prop)
    (addLegal : ∀ ω, IsLegalAdditionSet E (selected ω))
    (delLegal : ∀ ω, IsLegalDeletionSet E (deleted ω))
    (supportNonempty : ∃ ω, supported ω)
    (trigger : ∀ _c : C, ∃ ω e, supported ω ∧ deleted ω e)
    (triangleFree : (∀ _c : C, False) → ∀ ω, supported ω →
      (∀ e, selected ω e ↔ retainedAdditions eligible e) ∧ (∀ e, ¬ deleted ω e)) :
    (∀ ω, supported ω → ∀ e, evolutionEdges E (selected ω) (deleted ω) e ↔ E e) ↔
      ((∀ _c : C, False) ∧ ∀ e, eligible e → eligible (e.2, e.1)) := by
  classical
  constructor
  · intro fixed
    have noTriangles (c : C) : False := by
      obtain ⟨ω, e, support, removal⟩ := trigger c
      exact ((evolution_edges_fixed_iff (addLegal ω) (delLegal ω)).mp (fixed ω support)).2 e removal
    obtain ⟨ω, support⟩ := supportNonempty
    refine ⟨noTriangles, fun e candidate => ?_⟩
    by_cases reverse : eligible (e.2, e.1)
    · exact reverse
    · exact False.elim (((evolution_edges_fixed_iff (addLegal ω) (delLegal ω)).mp
        (fixed ω support)).1 e ((triangleFree noTriangles ω support).1 e |>.mpr ⟨candidate, reverse⟩))
  · intro ⟨noTriangles, reciprocal⟩ ω support
    have ⟨filters, noDelete⟩ := triangleFree noTriangles ω support
    apply (evolution_edges_fixed_iff (addLegal ω) (delLegal ω)).mpr
    exact ⟨fun e selectedEdge => let h := (filters e).mp selectedEdge
      h.2 (reciprocal e h.1), noDelete⟩

end QBD.Ch04

#print axioms QBD.Ch04.evolution_edges_fixed_iff
#print axioms QBD.Ch04.exact_unpumped_quiescence
```

#### `QBD.Ch04.L4_6_8_CommonHeightShiftEquivariance` (`code/lean/QBD/Ch04/L4_6_8_CommonHeightShiftEquivariance.lean`)

```lean
module

public import QBD.Ch04.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

def CommonHeightShift {N : Nat} (G G' : TimestampedGraph (Fin N)) (c : Int) : Prop :=
  G.E = G'.E ∧ ∀ e, G.edges e → (G'.H e : Int) = (G.H e : Int) + c

theorem active_comparisons_shift {N : Nat} {G G' : TimestampedGraph (Fin N)} {c : Int}
    (shift : CommonHeightShift G G' c) {e f : Edge (Fin N)} (he : G.edges e) (hf : G.edges f) :
    G'.H e < G'.H f ↔ G.H e < G.H f := by
  have first := shift.2 e he
  have second := shift.2 f hf
  omega

private theorem incoming_maximum_attained {N : Nat} (G : TimestampedGraph (Fin N)) (u : Fin N)
    (nonempty : ∃ x, G.edges (x, u)) :
    ∃ x, G.edges (x, u) ∧ G.incomingMaximum u = G.H (x, u) := by
  rcases (G.incomingMaximum_spec u).2 with zero | attained
  · obtain ⟨x, hx⟩ := nonempty
    have bound := (G.incomingMaximum_spec u).1 x hx
    change G.H (x, u) ≤ G.incomingMaximum u at bound
    exact ⟨x, hx, by omega⟩
  · exact attained

theorem new_height_shift {N : Nat} {G G' : TimestampedGraph (Fin N)} {c : Int}
    (shift : CommonHeightShift G G' c) (u : Fin N) (incoming : ∃ x, G.edges (x, u)) :
    (newCreationHeight G' u : Int) = (newCreationHeight G u : Int) + c := by
  obtain ⟨x, hx, maxX⟩ := incoming_maximum_attained G u incoming
  have same (y : Fin N) : G'.edges (y, u) ↔ G.edges (y, u) := by
    change G'.E (y, u) = true ↔ G.E (y, u) = true
    rw [shift.1]
  obtain ⟨y, hy, maxY⟩ := incoming_maximum_attained G' u
    (let ⟨z, hz⟩ := incoming; ⟨z, (same z).2 hz⟩)
  have lower := (G'.incomingMaximum_spec u).1 x ((same x).2 hx)
  have upper := (G.incomingMaximum_spec u).1 y ((same y).1 hy)
  change G'.H (x, u) ≤ G'.incomingMaximum u at lower
  change G.H (y, u) ≤ G.incomingMaximum u at upper
  have sx := shift.2 (x, u) hx
  have sy := shift.2 (y, u) ((same y).1 hy)
  unfold newCreationHeight
  omega

theorem evolution_height_shift {N : Nat} {G G' : TimestampedGraph (Fin N)} {c : Int}
    (shift : CommonHeightShift G G' c) (A D : Edge (Fin N) → Prop)
    (incoming : ∀ e, retainedAdditions A e → ∃ x, G.edges (x, e.1)) :
    CommonHeightShift (evolutionOperator G A D) (evolutionOperator G' A D) c := by
  classical
  have same : G.edges = G'.edges := congrArg (fun p => fun e => p e = true) shift.1
  constructor
  · unfold evolutionOperator
    simp only [same]
  · intro e active
    change decide (evolutionEdges G.edges (retainedAdditions A) D e) = true at active
    have present := of_decide_eq_true active
    by_cases added : retainedAdditions A e
    · simpa [evolutionOperator, added] using new_height_shift shift e.1 (incoming e added)
    · have old : G.edges e ∧ ¬ D e := ⟨present.1.resolve_right added, present.2⟩
      have old' : G'.edges e ∧ ¬ D e :=
        ⟨(congrFun same e).mp old.1, old.2⟩
      simpa only [evolutionOperator, ite_eq_right added, ite_eq_left old,
        ite_eq_left old'] using shift.2 e old.1

def normalizeActiveHeights {N : Nat} (G : TimestampedGraph (Fin N)) (minHeight : Nat) :
    TimestampedGraph (Fin N) :=
  ⟨G.E, fun e => if G.E e then G.H e - minHeight else 0⟩

theorem bounded_shift_representative {N : Nat} (G : TimestampedGraph (Fin N)) (minHeight span : Nat)
    (within : ∀ e, G.edges e → minHeight ≤ G.H e ∧ G.H e ≤ minHeight + span) :
    CommonHeightShift G (normalizeActiveHeights G minHeight) (-(minHeight : Int)) ∧
    ∀ e, (normalizeActiveHeights G minHeight).edges e →
      (normalizeActiveHeights G minHeight).H e ≤ span := by
  have height (e : Edge (Fin N)) (active : G.edges e) :
      (normalizeActiveHeights G minHeight).H e = G.H e - minHeight := by
    unfold normalizeActiveHeights
    exact ite_eq_left active
  refine ⟨⟨rfl, fun e active => ?_⟩, fun e active => ?_⟩
  · rw [height e active]
    have lower := (within e active).1
    omega
  · rw [height e active]
    have upper := (within e active).2
    omega

end QBD.Ch04

#print axioms QBD.Ch04.active_comparisons_shift
#print axioms QBD.Ch04.new_height_shift
#print axioms QBD.Ch04.evolution_height_shift
#print axioms QBD.Ch04.bounded_shift_representative
```

#### `QBDMathlib.Ch04.Defs` (`code/lean-mathlib/QBDMathlib/Ch04/Defs.lean`)

```lean
module

public import QBD.Ch04.Defs
public import QBDMathlib.Core.Entropy
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.LinearAlgebra.Matrix.Notation

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04
open scoped Matrix

namespace QBDMathlib.Ch04

noncomputable section

/-- §4.4. Dimensionless reference coordinates for the constitutive model. -/
def informationModulus : ℝ := Real.log 2
def BernoulliReference : ℝ := 1 / 2
def channelEnergy : ℝ := informationModulus / 3
def geometricSelfEnergy : ℝ := (1 / 2 : ℝ) ^ 6
def catalysisCoefficient : ℝ := Real.exp 1 - 1
def frictionCoefficient : ℝ := 1 / Real.sqrt (2 * Real.pi)

/-- §4.5. Thermodynamic and operational weights. -/
def freeEnergy (temperature energy entropy : ℝ) : ℝ := energy - temperature * entropy
def thermoAcceptance (temperature energy entropy : ℝ) : ℝ :=
  min 1 (Real.exp (-(freeEnergy temperature energy entropy) / temperature))

def additionTension (friction stress : ℝ) : ℝ := Real.exp (-friction * stress)
def deletionTension (friction catalysis stress : ℝ) : ℝ :=
  (1 + catalysis * stress) * additionTension friction stress

def additionProbability (friction stress : ℝ) : ℝ := additionTension friction stress
def deletionProbability (friction catalysis stress : ℝ) : ℝ :=
  min 1 ((1 / 2) * deletionTension friction catalysis stress)

def weightedAddition {N : ℕ} (G : TimestampedGraph (Fin N)) (friction : ℝ)
    (v w u : Fin N) : ℝ := additionProbability friction (additionStress G v w u)

def weightedDeletion {N : ℕ} (G : TimestampedGraph (Fin N)) (friction catalysis : ℝ)
    (v w u : Fin N) : ℝ := deletionProbability friction catalysis (deletionStress G v w u)

def triangleDeletionWeight (q : ℝ) : Option (Fin 3) → ℝ
  | none => 1 - q
  | some _ => q / 3

def pushWeight {Ω X : Type*} [Fintype Ω] [DecidableEq X] (realize : Ω → X) (w : Ω → ℝ)
    (x : X) : ℝ := ∑ ω, if realize ω = x then w ω else 0

def rowStep {X Y : Type*} [Fintype X] (p : X → ℝ) (K : X → Y → ℝ) (y : Y) : ℝ :=
  ∑ x, p x * K x y

/-- §4.7. Survival and conditioning for a finite killed transition. -/
def conditioned {X : Type*} [Fintype X] (p : X → ℝ) (x : X) : ℝ := p x / mass p

def QuasiStationary {X : Type*} [Fintype X] (Q : Matrix X X ℝ) (p : FiniteLaw X) : Prop :=
  0 < mass (p.weight ᵥ* Q) ∧ conditioned (p.weight ᵥ* Q) = p.weight

def totalVariation {X : Type*} [Fintype X] (p q : X → ℝ) : ℝ :=
  (∑ x, |p x - q x|) / 2

end

end QBDMathlib.Ch04
```

#### `QBDMathlib.Ch04.L4_4_2_InformationModulus` (`code/lean-mathlib/QBDMathlib/Ch04/L4_4_2_InformationModulus.lean`)

```lean
module

public import QBDMathlib.Ch04.Defs
public import Mathlib.Analysis.SpecialFunctions.BinaryEntropy

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

open scoped BigOperators

theorem bit_nat_modulus {X : Type*} [Fintype X] (p : X → ℝ) :
    informationModulus * (∑ x, -(p x * Real.logb 2 (p x))) = shannonEntropy p := by
  unfold informationModulus shannonEntropy
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro x _
  rw [Real.logb]
  field_simp [Real.log_ne_zero_of_pos_of_ne_one (by norm_num : 0 < (2 : ℝ)) (by norm_num)]

theorem permutation_invariance_uniquely_determines_prior (p : FiniteLaw Bool)
    (symmetric : p.weight false = p.weight true) :
    p.weight false = BernoulliReference ∧ p.weight true = BernoulliReference := by
  have total := p.total
  rw [Fintype.sum_bool] at total
  unfold BernoulliReference
  constructor <;> linarith

theorem binary_maxent_unique (p : ℝ) :
    Real.binEntropy p ≤ informationModulus ∧
      (Real.binEntropy p = informationModulus ↔ p = BernoulliReference) := by
  refine ⟨Real.binEntropy_le_log_two, ?_⟩
  simpa [informationModulus, BernoulliReference, one_div] using Real.binEntropy_eq_log_two (p := p)

theorem zero_energy_temperature_cancels {T : ℝ} (positive : 0 < T) (entropy : ℝ) :
    thermoAcceptance T 0 entropy = min 1 (Real.exp entropy) := by
  unfold thermoAcceptance freeEnergy
  congr 2
  field_simp; ring

theorem degenerate_gibbs_weights (energy beta beta' : ℝ) :
    Real.exp (-beta * energy) + Real.exp (-beta * energy) =
      2 * Real.exp (-beta * energy) ∧
    Real.exp (-beta * energy) / Real.exp (-beta * energy) =
      Real.exp (-beta' * energy) / Real.exp (-beta' * energy) := by
  constructor
  · ring
  · simp [Real.exp_ne_zero]

noncomputable def uniformFiniteLaw (X : Type*) [Fintype X] [Nonempty X] : FiniteLaw X where
  weight := fun _ => (Fintype.card X : ℝ)⁻¹
  nonneg := fun _ => by positivity
  total := by
    have card : (Fintype.card X : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
    simp [Finset.sum_const, card]

private theorem degenerate_gibbs_weight {X : Type*} [Fintype X] [Nonempty X]
    (energy beta : ℝ) :
    Real.exp (-beta * energy) / (∑ _ : X, Real.exp (-beta * energy)) =
      (Fintype.card X : ℝ)⁻¹ := by
  have card : (Fintype.card X : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
  field_simp [card, Real.exp_ne_zero]

noncomputable def degenerateGibbsLaw (X : Type*) [Fintype X] [Nonempty X] (energy beta : ℝ) :
    FiniteLaw X where
  weight := fun _ => Real.exp (-beta * energy) / ∑ _ : X, Real.exp (-beta * energy)
  nonneg := fun _ => by
    rw [degenerate_gibbs_weight (X := X)]
    positivity
  total := by
    simp only [degenerate_gibbs_weight (X := X)]
    exact (uniformFiniteLaw X).total

theorem degenerate_gibbs_law_uniform (X : Type*) [Fintype X] [Nonempty X] (energy beta : ℝ) :
    degenerateGibbsLaw X energy beta = uniformFiniteLaw X := by
  have ext (p q : FiniteLaw X) (weights : p.weight = q.weight) : p = q := by
    cases p
    cases q
    cases weights
    rfl
  exact ext _ _ (funext fun _ => degenerate_gibbs_weight energy beta)

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.bit_nat_modulus
#print axioms QBDMathlib.Ch04.permutation_invariance_uniquely_determines_prior
#print axioms QBDMathlib.Ch04.binary_maxent_unique
#print axioms QBDMathlib.Ch04.zero_energy_temperature_cancels
#print axioms QBDMathlib.Ch04.degenerate_gibbs_law_uniform
```

#### `QBDMathlib.Ch04.L4_5_6_AdditionProbability` (`code/lean-mathlib/QBDMathlib/Ch04/L4_5_6_AdditionProbability.lean`)

```lean
module

public import QBDMathlib.Ch04.L4_4_2_InformationModulus

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

theorem barrierless_addition {T E S : ℝ} (temperature : 0 < T)
    (barrierless : freeEnergy T E S ≤ 0) : thermoAcceptance T E S = 1 := by
  apply min_eq_left
  rw [← Real.exp_zero]
  exact Real.exp_le_exp.mpr (div_nonneg (neg_nonneg.mpr barrierless) temperature.le)

theorem addition_baseline {T : ℝ} (temperature : 0 < T) :
    thermoAcceptance T 0 informationModulus = 1 := by
  rw [zero_energy_temperature_cancels temperature, informationModulus, Real.exp_log (by norm_num)]
  norm_num

theorem addition_probability_bounds {μ s : ℝ} (mu : 0 ≤ μ) (stress : 0 ≤ s) :
    0 < additionProbability μ s ∧ additionProbability μ s ≤ 1 :=
  ⟨Real.exp_pos _, by
    unfold additionProbability additionTension
    rw [← Real.exp_zero]
    exact Real.exp_le_exp.mpr (by nlinarith)⟩

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.barrierless_addition
#print axioms QBDMathlib.Ch04.addition_baseline
#print axioms QBDMathlib.Ch04.addition_probability_bounds
```

#### `QBD.Ch04.L4_4_3_ClosurePathCounts` (`code/lean/QBD/Ch04/L4_4_3_ClosurePathCounts.lean`)

```lean
module

public import QBD.Ch04.Defs

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

def openTriad : FinDiGraph 3 := fun e => decide (e = (0, 1) ∨ e = (1, 2))

def closedTriad : FinDiGraph 3 := fun e => openTriad e || decide (e = (2, 0))

/-- A simple nontrivial path on three vertices has either one or two edges. -/
def triadPathCount (G : FinDiGraph 3) : Nat :=
  finSum (d_out G) + simpleTwoPathCount G

theorem closure_path_counts : triadPathCount openTriad = 3 ∧ triadPathCount closedTriad = 6 := by
  decide

end QBD.Ch04

#print axioms QBD.Ch04.closure_path_counts
```

#### `QBD.Ch04.L4_5_7_IsolatedCycleStress` (`code/lean/QBD/Ch04/L4_5_7_IsolatedCycleStress.lean`)

```lean
module

public import QBD.Ch04.L4_4_3_ClosurePathCounts

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03

namespace QBD.Ch04

def isolatedTriangle : TimestampedGraph (Fin 3) := ⟨closedTriad, fun _ => 0⟩

theorem canonical_triad_vertex_participation (v : Fin 3) :
    vertexStress isolatedTriangle v = 1 := by
  have all : ∀ u : Fin 3, vertexStress isolatedTriangle u = 1 := by decide
  exact all v

theorem isolated_3cycle_self_stress_eq_two :
    deletionStress isolatedTriangle 0 1 2 = 2 := by decide

end QBD.Ch04

#print axioms QBD.Ch04.canonical_triad_vertex_participation
#print axioms QBD.Ch04.isolated_3cycle_self_stress_eq_two
```

#### `QBDMathlib.Ch04.L4_5_7_DeletionProbability` (`code/lean-mathlib/QBDMathlib/Ch04/L4_5_7_DeletionProbability.lean`)

```lean
module

public import QBDMathlib.Ch04.L4_4_2_InformationModulus
public import QBD.Ch04.L4_5_7_IsolatedCycleStress
public import Mathlib.Algebra.BigOperators.Option

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

theorem deletion_baseline {T : ℝ} (temperature : 0 < T) :
    thermoAcceptance T 0 (-informationModulus) = 1 / 2 := by
  rw [zero_energy_temperature_cancels temperature, informationModulus, Real.exp_neg,
    Real.exp_log (by norm_num)]
  norm_num

theorem deletion_probability_bounds {μ catalyst s : ℝ} (cat : 0 ≤ catalyst) (stress : 0 ≤ s) :
    0 < deletionProbability μ catalyst s ∧ deletionProbability μ catalyst s ≤ 1 := by
  unfold deletionProbability deletionTension additionTension
  have product := mul_nonneg cat stress
  exact ⟨lt_min (by norm_num) (by positivity), min_le_left _ _⟩

theorem deletion_to_addition_ratio (μ catalyst s : ℝ) :
    deletionProbability μ catalyst s / additionProbability μ s =
      min (Real.exp (μ * s)) ((1 + catalyst * s) / 2) := by
  unfold deletionProbability deletionTension additionProbability additionTension
  rw [← min_div_div_right (Real.exp_pos _).le]
  congr 1
  · rw [one_div, ← Real.exp_neg]
    congr 1
    ring
  · field_simp [Real.exp_ne_zero]

theorem triangle_deletion_law (q : ℝ) (q₀ : 0 ≤ q) (q₁ : q ≤ 1) :
    (∀ x, 0 ≤ triangleDeletionWeight q x) ∧ ∑ x, triangleDeletionWeight q x = 1 := by
  constructor
  · intro x
    cases x <;> simp [triangleDeletionWeight] <;> linarith
  · rw [Fintype.sum_option]
    simp [triangleDeletionWeight]
    ring

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.deletion_baseline
#print axioms QBDMathlib.Ch04.deletion_probability_bounds
#print axioms QBDMathlib.Ch04.deletion_to_addition_ratio
#print axioms QBDMathlib.Ch04.triangle_deletion_law
```

#### `QBDMathlib.Ch04.L4_6_3_EuclideanTransitionMeasure` (`code/lean-mathlib/QBDMathlib/Ch04/L4_6_3_EuclideanTransitionMeasure.lean`)

```lean
module

public import QBDMathlib.Ch04.Defs
public import Mathlib.Data.Fintype.Pi

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

noncomputable section

variable {I Ω X : Type*} [Fintype I] [Fintype Ω] [Fintype X]

/-- Independent local trials on a dependent product of finite outcome spaces. -/
def independentLaw [DecidableEq I] {O : I → Type*} [∀ i, Fintype (O i)]
    (localLaw : ∀ i, FiniteLaw (O i)) :
    FiniteLaw (∀ i, O i) := by
  classical
  exact ⟨fun ω => ∏ i, (localLaw i).weight (ω i),
    fun ω => Finset.prod_nonneg (fun i _ => (localLaw i).nonneg (ω i)),
    by rw [← Fintype.prod_sum]; simp only [(localLaw _).total, Finset.prod_const_one]⟩

theorem independent_event_mass {O : I → Type*} [∀ i, Fintype (O i)]
    [DecidableEq I] (localLaw : ∀ i, FiniteLaw (O i)) (allowed : ∀ i, O i → Prop)
    [∀ i, DecidablePred (allowed i)] :
    (∑ ω : ∀ i, O i, if ∀ i, allowed i (ω i) then (independentLaw localLaw).weight ω else 0) =
      ∏ i, ∑ o, if allowed i o then (localLaw i).weight o else 0 := by
  classical
  rw [Fintype.prod_sum]
  apply Finset.sum_congr rfl
  intro ω _
  by_cases all : ∀ i, allowed i (ω i)
  · simp [all, independentLaw]
  · obtain ⟨i, hi⟩ := not_forall.mp all
    have zero : (∏ j, if allowed j (ω j) then (localLaw j).weight (ω j) else 0) = 0 :=
      Finset.prod_eq_zero (Finset.mem_univ i) (by simp [hi])
    rw [ite_eq_right all, zero]

theorem pushforward_normalized [DecidableEq X] (realize : Ω → X) (law : FiniteLaw Ω) :
    ∑ x, pushWeight realize law.weight x = 1 := by
  unfold pushWeight
  rw [Finset.sum_comm]
  simpa using law.total

omit [Fintype X] in
theorem pushforward_nonnegative [DecidableEq X] (realize : Ω → X) (law : FiniteLaw Ω) (x : X) :
    0 ≤ pushWeight realize law.weight x :=
  Finset.sum_nonneg fun ω _ => by
    split
    · exact law.nonneg ω
    · exact le_rfl

theorem euclidean_action_additive [DecidableEq I] {O : I → Type*} [∀ i, Fintype (O i)]
    (localLaw : ∀ i, FiniteLaw (O i)) (ω : ∀ i, O i)
    (positive : ∀ i, 0 < (localLaw i).weight (ω i)) :
    -Real.log ((independentLaw localLaw).weight ω) =
      ∑ i, -Real.log ((localLaw i).weight (ω i)) := by
  change -Real.log (∏ i, (localLaw i).weight (ω i)) = _
  rw [Real.log_prod (fun i _ => (positive i).ne'), Finset.sum_neg_distrib]

omit [Fintype X] in
/-- A fiber has mass one exactly when every positive-weight outcome belongs to it. -/
theorem pushforward_eq_one_iff [DecidableEq X] (realize : Ω → X) (law : FiniteLaw Ω) (x : X) :
    pushWeight realize law.weight x = 1 ↔ ∀ ω, 0 < law.weight ω → realize ω = x := by
  let outside := fun ω => if realize ω = x then 0 else law.weight ω
  have nonneg (ω : Ω) : 0 ≤ outside ω := by
    dsimp [outside]
    split <;> first | exact le_rfl | exact law.nonneg ω
  have splitMass : pushWeight realize law.weight x + ∑ ω, outside ω = 1 := by
    unfold pushWeight
    rw [← Finset.sum_add_distrib, ← law.total]
    apply Finset.sum_congr rfl
    intro ω _
    by_cases h : realize ω = x <;> simp [outside, h]
  constructor
  · intro massOne ω positive
    by_contra notEqual
    have bound := Finset.single_le_sum (fun a _ => nonneg a) (Finset.mem_univ ω)
    rw [show outside ω = law.weight ω by simp [outside, notEqual]] at bound
    linarith
  · intro fixed
    have allZero (ω : Ω) : outside ω = 0 := by
      by_cases pos : 0 < law.weight ω
      · simp [outside, fixed ω pos]
      · simp [outside, (le_antisymm (le_of_not_gt pos) (law.nonneg ω))]
    simpa [allZero] using splitMass

end

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.independentLaw
#print axioms QBDMathlib.Ch04.pushforward_normalized
#print axioms QBDMathlib.Ch04.pushforward_nonnegative
#print axioms QBDMathlib.Ch04.euclidean_action_additive
#print axioms QBDMathlib.Ch04.pushforward_eq_one_iff
```

#### `QBDMathlib.Ch04.FrozenTickKernel` (`code/lean-mathlib/QBDMathlib/Ch04/FrozenTickKernel.lean`)

```lean
module

public import QBDMathlib.Ch04.L4_5_6_AdditionProbability
public import QBDMathlib.Ch04.L4_5_7_DeletionProbability
public import QBDMathlib.Ch04.L4_6_3_EuclideanTransitionMeasure
public import QBD.Ch04.FrozenTick
public import QBD.Ch04.L4_6_6_ExactUnpumpedQuiescence
public import QBD.Ch04.L4_6_8_CommonHeightShiftEquivariance

@[expose] public section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch03 QBD.Ch04

namespace QBDMathlib.Ch04

noncomputable section

variable {N : ℕ}

instance additionSiteFintype (G : TimestampedGraph (Fin N)) : Fintype (AdditionSite G) :=
  Fintype.ofFinite _

instance triangleSiteFintype (G : TimestampedGraph (Fin N)) : Fintype (TriangleSite G) :=
  Fintype.ofFinite _

instance additionSiteDecidableEq (G : TimestampedGraph (Fin N)) : DecidableEq (AdditionSite G) :=
  Classical.decEq _

instance triangleSiteDecidableEq (G : TimestampedGraph (Fin N)) : DecidableEq (TriangleSite G) :=
  Classical.decEq _

def additionTrial (p : ℝ) (p₀ : 0 ≤ p) (p₁ : p ≤ 1) : FiniteLaw Bool :=
  ⟨fun b => if b then p else 1 - p, fun b => by cases b <;> simp [p₀, p₁],
    by rw [Fintype.sum_bool]; simp⟩

def deletionTrial (q : ℝ) (q₀ : 0 ≤ q) (q₁ : q ≤ 1) : FiniteLaw (Option (Fin 3)) :=
  ⟨triangleDeletionWeight q, (triangle_deletion_law q q₀ q₁).1, (triangle_deletion_law q q₀ q₁).2⟩

/-- The return chord proposed by a frozen addition site. -/
def additionSiteEdge {G : TimestampedGraph (Fin N)} (a : AdditionSite G) : Edge (Fin N) :=
  (a.val.2.2, a.val.1)

def frozenAdditionTrial (G : TimestampedGraph (Fin N)) (μ : ℝ) (mu : 0 ≤ μ)
    (a : AdditionSite G) : FiniteLaw Bool :=
    let p := weightedAddition G μ a.val.1 a.val.2.1 a.val.2.2
    have bound : 0 < p ∧ p ≤ 1 := addition_probability_bounds mu (by positivity)
    additionTrial p bound.1.le bound.2

def frozenDeletionTrial (G : TimestampedGraph (Fin N)) (μ catalyst : ℝ) (cat : 0 ≤ catalyst)
    (c : TriangleSite G) : FiniteLaw (Option (Fin 3)) :=
    let q := weightedDeletion G μ catalyst c.val.1 c.val.2.1 c.val.2.2
    have bound : 0 < q ∧ q ≤ 1 := deletion_probability_bounds cat (by positivity)
    deletionTrial q bound.1.le bound.2

def frozenAdditionLaw (G : TimestampedGraph (Fin N)) (μ : ℝ) (mu : 0 ≤ μ) :
    FiniteLaw (AdditionSite G → Bool) :=
  independentLaw (frozenAdditionTrial G μ mu)

def frozenDeletionLaw (G : TimestampedGraph (Fin N)) (μ catalyst : ℝ) (cat : 0 ≤ catalyst) :
    FiniteLaw (TriangleSite G → Option (Fin 3)) :=
  independentLaw (frozenDeletionTrial G μ catalyst cat)

theorem frozen_addition_trial_weight (G : TimestampedGraph (Fin N)) (μ : ℝ) (mu : 0 ≤ μ)
    (a : AdditionSite G) (b : Bool) :
    (frozenAdditionTrial G μ mu a).weight b =
      if b then weightedAddition G μ a.val.1 a.val.2.1 a.val.2.2
      else 1 - weightedAddition G μ a.val.1 a.val.2.1 a.val.2.2 := rfl

theorem frozen_deletion_trial_weight (G : TimestampedGraph (Fin N)) (μ catalyst : ℝ) (cat : 0 ≤ catalyst)
    (c : TriangleSite G) (j : Option (Fin 3)) :
    (frozenDeletionTrial G μ catalyst cat c).weight j =
      triangleDeletionWeight (weightedDeletion G μ catalyst c.val.1 c.val.2.1 c.val.2.2) j := rfl

/-- Pre-tick proposals are sampled independently, including the one-edge choice of each triangle. -/
def frozenTickLaw (G : TimestampedGraph (Fin N)) (μ catalyst : ℝ) (mu : 0 ≤ μ) (cat : 0 ≤ catalyst) :
    FiniteLaw (FrozenTickOutcome G) := by
  let a := frozenAdditionLaw G μ mu
  let d := frozenDeletionLaw G μ catalyst cat
  exact ⟨fun ξ => a.weight ξ.1 * d.weight ξ.2,
    fun ξ => mul_nonneg (a.nonneg ξ.1) (d.nonneg ξ.2), by
      rw [Fintype.sum_prod_type]
      simp_rw [← Finset.mul_sum, d.total, mul_one]
      exact a.total⟩

abbrev FrozenSuccessor (G : TimestampedGraph (Fin N)) := Set.range (realizeFrozenTick G)

instance frozenSuccessorFintype (G : TimestampedGraph (Fin N)) : Fintype (FrozenSuccessor G) :=
  (Set.finite_range (realizeFrozenTick G)).fintype

/-- The row kernel is the normalized pushforward on realized successors. -/
def frozenTickKernel (G : TimestampedGraph (Fin N)) (μ catalyst : ℝ) (mu : 0 ≤ μ) (cat : 0 ≤ catalyst) :
    FiniteLaw (FrozenSuccessor G) := by
  classical
  let f := fun ξ => (⟨realizeFrozenTick G ξ, ⟨ξ, rfl⟩⟩ : FrozenSuccessor G)
  let law := frozenTickLaw G μ catalyst mu cat
  exact ⟨pushWeight f law.weight, pushforward_nonnegative f law, pushforward_normalized f law⟩

theorem frozen_tick_kernel_normalized (G : TimestampedGraph (Fin N)) (μ catalyst : ℝ)
    (mu : 0 ≤ μ) (cat : 0 ≤ catalyst) : ∑ g, (frozenTickKernel G μ catalyst mu cat).weight g = 1 :=
  (frozenTickKernel G μ catalyst mu cat).total

theorem finite_kernel_quiescent {V Ω C : Type} [Fintype Ω]
    (law : FiniteLaw Ω) (E eligible : Edge V → Prop) (selected deleted : Ω → Edge V → Prop)
    (addLegal : ∀ ω, IsLegalAdditionSet E (selected ω))
    (delLegal : ∀ ω, IsLegalDeletionSet E (deleted ω))
    (trigger : C → ∃ ω e, 0 < law.weight ω ∧ deleted ω e)
    (triangleFree : (C → False) → ∀ ω, 0 < law.weight ω →
      (∀ e, selected ω e ↔ retainedAdditions eligible e) ∧ (∀ e, ¬ deleted ω e)) :
    @pushWeight _ _ _ (Classical.decEq _) (fun ω => evolutionEdges E (selected ω) (deleted ω))
      law.weight E = 1 ↔ ((C → False) ∧ ∀ e, eligible e → eligible (e.2, e.1)) := by
  classical
  have supported : ∃ ω, 0 < law.weight ω := by
    by_contra! none
    have allZero (ω : Ω) : law.weight ω = 0 := le_antisymm (none ω) (law.nonneg ω)
    have total := law.total
    simp [allZero] at total
  rw [pushforward_eq_one_iff]
  have equal (ω : Ω) :
      evolutionEdges E (selected ω) (deleted ω) = E ↔
        ∀ e, evolutionEdges E (selected ω) (deleted ω) e ↔ E e :=
    ⟨fun eq e => Iff.of_eq (congrFun eq e), fun iff => funext fun e => propext (iff e)⟩
  simp_rw [equal]
  exact exact_unpumped_quiescence (fun ω => 0 < law.weight ω) selected deleted
    addLegal delLegal supported trigger triangleFree

theorem frozen_site_trial_weights_positive (G : TimestampedGraph (Fin N)) (μ catalyst : ℝ)
    (mu : 0 ≤ μ) (cat : 0 ≤ catalyst) :
    (∀ a : AdditionSite G, 0 < (frozenAdditionTrial G μ mu a).weight true) ∧
    (∀ (c : TriangleSite G) (j : Fin 3), 0 < (frozenDeletionTrial G μ catalyst cat c).weight (some j)) := by
  constructor
  · intro a
    rw [frozen_addition_trial_weight]
    exact (addition_probability_bounds mu (by positivity)).1
  · intro c j
    rw [frozen_deletion_trial_weight]
    exact div_pos (deletion_probability_bounds cat (by positivity)).1 (by norm_num)

private theorem vertex_stress_eq_zero_of_no_triangle_sites (G : TimestampedGraph (Fin N))
    (none : TriangleSite G → False) (v : Fin N) : vertexStress G v = 0 := by
  have empty (w : Fin N) : canonicalTrianglesThrough G.E w = [] := by
    apply List.eq_nil_iff_forall_not_mem.mpr
    rintro ⟨a, b⟩ h
    obtain ⟨aw, wb, ba, leastW, leastB, wbNe⟩ :=
      ((canonical_triangles_spec G.E w).2 a b).mp h
    exact none ⟨(a, w, b), ⟨⟨leastW.ne, leastB.ne, wbNe⟩,
      ⟨⟨leastW.ne, wbNe, leastB.ne, aw, wb⟩, ba⟩⟩, leastW, leastB⟩
  simp [vertexStress, empty, finSum]

private theorem all_addition_sites_fire_of_no_triangle_sites (G : TimestampedGraph (Fin N))
    (μ catalyst : ℝ) (mu : 0 ≤ μ) (cat : 0 ≤ catalyst) (none : TriangleSite G → False)
    (ξ : FrozenTickOutcome G) (positive : 0 < (frozenTickLaw G μ catalyst mu cat).weight ξ)
    (a : AdditionSite G) : ξ.1 a = true := by
  cases bit : ξ.1 a
  · have p : weightedAddition G μ a.val.1 a.val.2.1 a.val.2.2 = 1 := by
      simp [weightedAddition, additionProbability, additionTension, additionStress,
        vertex_stress_eq_zero_of_no_triangle_sites G none]
    have zero : (frozenAdditionLaw G μ mu).weight ξ.1 = 0 := by
      change (∏ a', (frozenAdditionTrial G μ mu a').weight (ξ.1 a')) = 0
      exact Finset.prod_eq_zero (Finset.mem_univ a) (by simp [bit, frozen_addition_trial_weight, p])
    change 0 < (frozenAdditionLaw G μ mu).weight ξ.1 *
      (frozenDeletionLaw G μ catalyst cat).weight ξ.2 at positive
    simp [zero] at positive
  · rfl

theorem frozen_tick_kernel_quiescent (G : TimestampedGraph (Fin N)) (_causal : CausalAdjacency G.E)
    (μ catalyst : ℝ) (mu : 0 ≤ μ) (cat : 0 ≤ catalyst) :
    (∀ ξ : FrozenTickOutcome G, 0 < (frozenTickLaw G μ catalyst mu cat).weight ξ →
      (realizeFrozenTick G ξ).E = G.E) ↔
      (IsEmpty (TriangleSite G) ∧
        ∀ a : AdditionSite G, ∃ a' : AdditionSite G, additionSiteEdge a' = (additionSiteEdge a).swap) := by
  classical
  let eligible : Edge (Fin N) → Prop := fun e => ∃ a : AdditionSite G, additionSiteEdge a = e
  let selected := fun ξ => retainedAdditions (frozenAdditions G ξ)
  let deleted := frozenDeletions G
  let law := frozenTickLaw G μ catalyst mu cat
  have addLegal (ξ : FrozenTickOutcome G) : IsLegalAdditionSet G.edges (selected ξ) :=
    fun e h => frozen_additions_absent G ξ e h.1
  have trigger (c : TriangleSite G) : ∃ ξ e, 0 < law.weight ξ ∧ deleted ξ e := by
    let ξ : FrozenTickOutcome G := (fun _ => true, fun _ => some 0)
    refine ⟨ξ, triangleCoordinate c.val 0, ?_, ⟨c, 0, rfl, rfl⟩⟩
    obtain ⟨addPos, delPos⟩ := frozen_site_trial_weights_positive G μ catalyst mu cat
    change 0 < (∏ a, (frozenAdditionTrial G μ mu a).weight true) *
      (∏ c, (frozenDeletionTrial G μ catalyst cat c).weight (some 0))
    exact mul_pos (Finset.prod_pos (fun a _ => addPos a)) (Finset.prod_pos (fun c _ => delPos c 0))
  have triangleFree (none : TriangleSite G → False) (ξ : FrozenTickOutcome G)
      (positive : 0 < law.weight ξ) :
      (∀ e, selected ξ e ↔ retainedAdditions eligible e) ∧ (∀ e, ¬ deleted ξ e) := by
    have adds (e : Edge (Fin N)) : frozenAdditions G ξ e ↔ eligible e :=
      ⟨fun ⟨a, _, eq⟩ => ⟨a, eq⟩, fun ⟨a, eq⟩ =>
        ⟨a, all_addition_sites_fire_of_no_triangle_sites G μ catalyst mu cat none ξ positive a, eq⟩⟩
    exact ⟨fun e => and_congr (adds e) (not_congr (adds e.swap)), fun _ ⟨c, _⟩ => none c⟩
  let evolve := fun ξ => evolutionEdges G.edges (selected ξ) (deleted ξ)
  have support := @pushforward_eq_one_iff _ _ _ (Classical.decEq _) evolve law G.edges
  have fixed := support.symm.trans (finite_kernel_quiescent law G.edges eligible selected deleted addLegal
    (frozen_deletions_present G) trigger triangleFree)
  have same (ξ : FrozenTickOutcome G) :
      (realizeFrozenTick G ξ).E = G.E ↔ evolve ξ = G.edges := by
    have bit (e : Edge (Fin N)) : (realizeFrozenTick G ξ).edges e ↔ evolve ξ e := by
      let P := evolve ξ e
      change @decide P (Classical.propDecidable P) = true ↔ P
      exact ⟨@of_decide_eq_true P (Classical.propDecidable P),
        @decide_eq_true P (Classical.propDecidable P)⟩
    constructor
    · intro eq
      funext e
      apply propext
      exact (bit e).symm.trans (Iff.of_eq (congrArg (· = true) (congrFun eq e)))
    · intro eq
      funext e
      exact Bool.eq_iff_iff.mpr ((bit e).trans (Iff.of_eq (congrFun eq e)))
  simp_rw [same]
  refine fixed.trans ⟨?_, ?_⟩
  · rintro ⟨noSites, reciprocal⟩
    exact ⟨⟨noSites⟩, fun a => reciprocal (additionSiteEdge a) ⟨a, rfl⟩⟩
  · rintro ⟨noSites, reciprocal⟩
    refine ⟨noSites.false, ?_⟩
    intro e he
    obtain ⟨a, ha⟩ := he
    change ∃ a' : AdditionSite G, additionSiteEdge a' = e.swap
    rw [← ha]
    exact reciprocal a

theorem shift_class_kernel_eq {Ω X : Type*} [Fintype Ω] [DecidableEq X]
    (law : FiniteLaw Ω) {G G' : TimestampedGraph (Fin N)} {c : Int}
    (shift : CommonHeightShift G G' c) (selected deleted : Ω → Edge (Fin N) → Prop)
    (incoming : ∀ ω e, retainedAdditions (selected ω) e → ∃ x, G.edges (x, e.1))
    (classOf : TimestampedGraph (Fin N) → X)
    (respects : ∀ G₁ G₂, CommonHeightShift G₁ G₂ c → classOf G₁ = classOf G₂) :
    pushWeight (fun ω => classOf (evolutionOperator G (selected ω) (deleted ω))) law.weight =
      pushWeight (fun ω => classOf (evolutionOperator G' (selected ω) (deleted ω))) law.weight := by
  congr 1
  funext ω
  exact respects _ _ (evolution_height_shift shift _ _ (incoming ω))

end

end QBDMathlib.Ch04

#print axioms QBDMathlib.Ch04.frozen_site_trial_weights_positive
#print axioms QBDMathlib.Ch04.frozenTickKernel
#print axioms QBDMathlib.Ch04.frozen_tick_kernel_normalized
#print axioms QBDMathlib.Ch04.finite_kernel_quiescent
#print axioms QBDMathlib.Ch04.frozen_tick_kernel_quiescent
```

#### `QBDMathlib.Ch17.RelayDefs` (`code/lean-mathlib/QBDMathlib/Ch17/RelayDefs.lean`)

```lean
module

public import QBDMathlib.Ch16.T16_8_2_SectorwiseComplementaryRecovery
public import QBDMathlib.Ch17.L17_6_9_ClosedPullback
public import QBDMathlib.Ch17.L17_6_5_EnabledMinimum
public import QBDMathlib.Ch17.L17_6_6_RecordCost

@[expose] public section
namespace QBDMathlib.Ch17.Relay
open Matrix Marked QBDMathlib.Ch16.Cut
open scoped Kronecker
noncomputable section

abbrev Bit := Fin 2
abbrev Pair := Bit × Bit
abbrev Anchors := Pair × Pair
abbrev Payload := Anchors × Bit
abbrev Tag := Label × History
abbrev O (b : Bool) := Fin (if b then 2 else 1)
instance (b : Bool) : Nonempty (O b) := by cases b <;> exact ⟨0⟩
instance : Subsingleton (O false) := inferInstanceAs (Subsingleton (Fin 1))
instance : Subsingleton (O (!true)) := inferInstanceAs (Subsingleton (Fin 1))
def pad (b : Bool) (i : O b) : Bit := ⟨i.val, by cases b <;> exact Nat.lt_of_lt_of_le i.isLt (by decide)⟩
def splitBit : (b : Bool) → Bit ≃ O b × O (!b)
  | true => ⟨fun i => (i,0), Prod.fst, fun _ => rfl, fun ⟨_,j⟩ => by
      have : j = 0 := Subsingleton.elim _ _
      subst j; rfl⟩
  | false => ⟨fun i => (0,i), Prod.snd, fun _ => rfl, fun ⟨j,_⟩ => by
      have : j = 0 := Subsingleton.elim _ _
      subst j; rfl⟩

/-- XY|ZW or ZY|XW, oriented towards Y. -/
def order (b : Bool) : Anchors ≃ Anchors :=
  if b then ⟨fun d => ((d.2.1,d.1.2),d.1.1,d.2.2),
    fun d => ((d.2.1,d.1.2),d.1.1,d.2.2), fun _ => rfl, fun _ => rfl⟩ else Equiv.refl _

abbrev Y (b : Bool) := Tag × Pair × Bit × Bit × Bit × Bit × O (!b)
instance (b : Bool) : DecidableEq (Y b) := Classical.typeDecidableEq _
abbrev W (b : Bool) := Tag × Pair × Bit × Bit × O b
abbrev Boundary := Y false × W false
abbrev KL (b c : Bool) := Bit × O c × O b
abbrev DL (c : Bool) := Pair × O c
def num (c : Bool) := Fintype.card (DL c)
def rankBell (b c : Bool) := Fintype.card (KL b c)
def dl (c : Bool) : Fin (num c) ≃ DL c := (Fintype.equivFin _).symm
def kl (b c : Bool) : Fin (rankBell b c) ≃ KL b c := (Fintype.equivFin _).symm
def scale (n : ℕ) : ℂ := Real.sqrt ((n : ℝ)⁻¹)

def yPort (b c : Bool) (s : Tag) (d : DL c) (k : KL b c) (i : O (!b)) : Y b :=
  (s,d.1,k.1,pad c k.2.1,pad c d.2,(splitBit b).symm (k.2.2,i),i)
def wPort (b c : Bool) (s : Tag) (d : DL (!c)) (k : KL b c) : W b :=
  (s,d.1,k.1,if c then pad c k.2.1 else pad (!c) d.2,k.2.2)

def ket {A : Type} [DecidableEq A] (x y : A) : ℂ := if x = y then 1 else 0

def left (b : Bool) (s : Tag) (c : Bool) :
    Matrix (Y b) (Fin (num c) × Fin (rankBell b c)) ℂ :=
  fun y x => ∑ i : O (!b), scale (Fintype.card (O (!b))) *
    ket y (yPort b c s (dl c x.1) (kl b c x.2) i)

def right (b : Bool) (s : Tag) (c : Bool) :
    Matrix (W b) (Fin (num (!c)) × Fin (rankBell b c)) ℂ :=
  fun w x => ket w (wPort b c s (dl (!c) x.1) (kl b c x.2))

def crossing (r : Region) := decide (k r = 1)
def onY : Region → Bool
  | .XY | .YZ => true
  | _ => false
def holds (r : Region) (g : Label) := decide (onY r = closed g)
end
end QBDMathlib.Ch17.Relay
```

#### `QBDMathlib.Ch17.DecodedErrorDefs` (`code/lean-mathlib/QBDMathlib/Ch17/DecodedErrorDefs.lean`)

```lean
module
public import QBDMathlib.Core.Matrix
public import Mathlib.Analysis.CStarAlgebra.Matrix
public import Mathlib.Analysis.CStarAlgebra.Unitary.Span
public import Mathlib.Analysis.Matrix.Order
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Abel

@[expose] public section
noncomputable section
namespace QBDMathlib.Ch17.Decoded
open Matrix
open scoped ComplexOrder MatrixOrder

variable {H K L : Type} [Fintype H] [Fintype K] [Fintype L]
  [DecidableEq H] [DecidableEq K] [DecidableEq L]

def tr (X : Op H) := X.trace.re

def State (X : Op H) : Prop := X.PosSemidef ∧ X.trace = 1

structure Projection (P : Op H) : Prop where
  herm : Pᴴ = P
  idem : P * P = P

def cut (P X : Op H) := P * X * P
def leak (P X : Op H) := 1 - tr (cut P X)
def gentle (e : ℝ) := Real.sqrt (4*e - 3*e^2)

/-- Full Schatten one norm on the Hermitian domain used here. -/
def tn (X : Op H) : ℝ := by
  classical
  exact if h : X.IsHermitian then ∑ i, |h.eigenvalues i| else 0

structure PTP (D : Op H →ₗ[ℂ] Op K) : Prop where
  pos : ∀ X, X.PosSemidef → (D X).PosSemidef
  tp : ∀ X, (D X).trace = X.trace

def delta (D : Op H →ₗ[ℂ] Op K) (P X Y : Op H) :=
  tn (D (cut P X) - D Y)

omit [DecidableEq H] in
lemma cut_pos {P X : Op H} (p : Projection P) (x : X.PosSemidef) :
    (cut P X).PosSemidef := by
  simpa [cut, p.herm] using x.mul_mul_conjTranspose_same P

omit [DecidableEq H] in
lemma cut_trace {P : Op H} (p : Projection P) (X : Op H) :
    (cut P X).trace = (P * X).trace := by
  unfold cut
  rw [trace_mul_comm, ← Matrix.mul_assoc, p.idem]

lemma complement {P : Op H} (p : Projection P) : Projection (1-P) := by
  constructor
  · simp [p.herm]
  · rw [Matrix.sub_mul, Matrix.mul_sub P, one_mul, mul_one, p.idem, sub_self, sub_zero]

lemma escaped_trace {P X : Op H} (p : Projection P) (x : State X) :
    tr (cut (1-P) X) = leak P X := by
  simp [leak, tr, cut_trace p, cut_trace (complement p), Matrix.sub_mul, x.2]

omit [DecidableEq H] in
lemma tr_pos {X : Op H} (x : X.PosSemidef) : 0 ≤ tr X :=
  (Complex.nonneg_iff.mp x.trace_nonneg).1

lemma leakage {P X : Op H} (p : Projection P) (x : State X) :
    leak P X ∈ Set.Icc (0:ℝ) 1 :=
  ⟨escaped_trace p x ▸ tr_pos (cut_pos (complement p) x.1),
   sub_le_self _ (tr_pos (cut_pos p x.1))⟩

end QBDMathlib.Ch17.Decoded
```

#### `QBDMathlib.Ch17.RelayEntropyDefs` (`code/lean-mathlib/QBDMathlib/Ch17/RelayEntropyDefs.lean`)

```lean
module

public import QBDMathlib.Ch17.T17_7_2_SectorwiseTransferOfLogicalAccess
public import QBDMathlib.Ch17.T17_6_2_PredictableMovingMinimum
public import QBDMathlib.Ch16.T16_7_2_RecordedSectorEntropy

@[expose] public section
namespace QBDMathlib.Ch17.Relay.Entropy
open Matrix Marked QBDMathlib.Ch16 QBDMathlib.Ch16.Cut
open scoped Kronecker ComplexOrder
noncomputable section
set_option maxHeartbeats 1200000

def bitCost := Real.log 2
def binary (q : ℝ) := -(q * Real.log q + (1-q) * Real.log (1-q))
def J (q : ℝ) := binary q + q * Real.log 3
def eta (r : Region) : ℝ := if onY r then -1 else 1
def fine (q : ℝ) (h : Label → History) (s : Tag) :=
  if s.2 = h s.1 then weight q none s.1 else 0
def blank (_ : Label) : History := (0,none)
def record (loc : Holder) (y : Label) := (Relay.tag loc false y).2

def forget {F I : Type} [Fintype F] (X : Op (F × I)) : Op I :=
  ∑ f, X.submatrix (Prod.mk f) (Prod.mk f)

def pin {I : Type} [DecidableEq I] (i : I) (X : Op Payload) : Op (I × Payload) :=
  fun u v => if u.1 = i ∧ v.1 = i then X u.2 v.2 else 0

def initial (X : Op Payload) : State := pin (.inl none, (0,none)) X
def tick {q : ℝ} (h₀ : 0 ≤ q) (h₁ : q ≤ 1) (loc : Holder) (X : Op Payload) :=
  layer h₀ h₁ loc false (pin none X)

def regional (r : Region) (X : State) :=
  let b := crossing r
  if onY r then vonNeumannEntropy (retained (code b) (pack b X))
  else vonNeumannEntropy (retained (exchange (code b)) (flipOp (code b) (pack b X)))

def change {q : ℝ} (h₀ : 0 ≤ q) (h₁ : q ≤ 1) (loc : Holder) (r : Region)
    (X : Op Payload) := regional r (tick h₀ h₁ loc X) - regional r (initial X)

def dataS (r : Region) (X : Op Payload) (c : Bool) :=
  if onY r then vonNeumannEntropy (yData (crossing r) c X)
  else vonNeumannEntropy (wData (crossing r) c X)

def conditional (r : Region) (X : Op Payload) :=
  dataS r X (onY r) - dataS r X (!onY r)

end
end QBDMathlib.Ch17.Relay.Entropy
```

#### `QBDMathlib.Ch17.RelayEntropyProduct` (`code/lean-mathlib/QBDMathlib/Ch17/RelayEntropyProduct.lean`)

```lean
module

public import QBDMathlib.Ch17.RelayEntropyDefs

@[expose] public section
namespace QBDMathlib.Ch17.Relay.Entropy
open QBDMathlib.Core.Matrix
open Matrix Marked QBDMathlib.Ch16 QBDMathlib.Ch16.Cut
open scoped Kronecker ComplexOrder
noncomputable section
set_option maxHeartbeats 1200000

variable {I K : Type} [Fintype I] [Fintype K]

theorem trace_perm (e : K ≃ I) (X : Op I) : (X.submatrix e e).trace = X.trace :=
  Equiv.sum_comp e (fun i => X i i)

variable [DecidableEq I] [DecidableEq K]

theorem entropy_perm (e : K ≃ I) (X : Op I) :
    vonNeumannEntropy (X.submatrix e e) = vonNeumannEntropy X := by
  have he : (X.submatrix e e).charpoly = X.charpoly := Matrix.charpoly_reindex e.symm X
  rw [vonNeumannEntropy,vonNeumannEntropy,he]

theorem diagonal_S (V : Op I) (hv : Vᴴ * V = 1) (p : I → ℝ) (hp : ∑ i, p i = 1) :
    vonNeumannEntropy (V * diagonal (fun i => (p i : ℂ)) * Vᴴ) = shannonEntropy p := by
  have h := orthogonal_mixture (I := fun _ : Unit => I) (fun _ => V) (fun _ => hv)
    (by intro s t hn; exact (hn (Subsingleton.elim _ _)).elim)
    (fun _ => 1) (fun _ => p) (by simp) (fun _ _ => hp)
  simpa [shannonEntropy] using h

theorem eig_sum {X : Op I} (hx : X.IsHermitian) (ht : X.trace = 1) :
    ∑ i, hx.eigenvalues i = 1 := by
  apply Complex.ofReal_injective
  rw [Complex.ofReal_sum, Complex.ofReal_one, ← ht]
  exact hx.trace_eq_sum_eigenvalues.symm

theorem additive {X : Op I} {Y : Op K} (hx : X.IsHermitian) (hy : Y.IsHermitian)
    (tx : X.trace = 1) (ty : Y.trace = 1) :
    vonNeumannEntropy (X ⊗ₘ Y) = vonNeumannEntropy X + vonNeumannEntropy Y := by
  let A : Op I := hx.eigenvectorUnitary
  let B : Op K := hy.eigenvectorUnitary
  let p (i : I × K) := hx.eigenvalues i.1 * hy.eigenvalues i.2
  have ax : X = A * diagonal (fun i => (hx.eigenvalues i : ℂ)) * Aᴴ := by
    simpa [A,Matrix.star_eq_conjTranspose,Matrix.mul_assoc,Function.comp_def] using hx.spectral_theorem
  have ay : Y = B * diagonal (fun i => (hy.eigenvalues i : ℂ)) * Bᴴ := by
    simpa [B,Matrix.star_eq_conjTranspose,Matrix.mul_assoc,Function.comp_def] using hy.spectral_theorem
  have h : X ⊗ₘ Y = (A ⊗ₘ B) * diagonal (fun i => (p i : ℂ)) * (A ⊗ₘ B)ᴴ := by
    have hd : diagonal (fun i => (p i : ℂ)) =
        diagonal (fun i => (hx.eigenvalues i : ℂ)) ⊗ₘ diagonal (fun i => (hy.eigenvalues i : ℂ)) := by
      unfold tensor
      rw [diagonal_kronecker_diagonal]
      simp [p]
    rw [hd,tensor_adjoint,← mul_kronecker_mul,← mul_kronecker_mul,← ax,← ay]
  have hp : ∑ i, p i = 1 := by
    simp only [p,Fintype.sum_prod_type,← Finset.mul_sum,eig_sum hy ty,mul_one,eig_sum hx tx]
  rw [h,diagonal_S _ (matrix_isometry_tensor A B
    (Unitary.coe_star_mul_self hx.eigenvectorUnitary)
    (Unitary.coe_star_mul_self hy.eigenvectorUnitary)) p hp,
    vonNeumannEntropy_eq_shannon hx,vonNeumannEntropy_eq_shannon hy]
  exact product_entropy _ _ (eig_sum hx tx) (eig_sum hy ty)

end
end QBDMathlib.Ch17.Relay.Entropy
```

#### `QBDMathlib.Ch17.RelayEntropyRegional` (`code/lean-mathlib/QBDMathlib/Ch17/RelayEntropyRegional.lean`)

```lean
module

public import QBDMathlib.Ch17.L17_9_4_History
public import QBDMathlib.Ch17.L17_9_5_Ancillary
public import QBDMathlib.Ch17.RelayEntropyProduct

@[expose] public section
namespace QBDMathlib.Ch17.Relay.Entropy
open Matrix Marked QBDMathlib.Ch16 QBDMathlib.Ch16.Cut
open scoped Kronecker ComplexOrder
noncomputable section
set_option maxHeartbeats 1200000

theorem evaluate {A B : Type} [Fintype A] [Fintype B] [DecidableEq A]
    (c : Code Tag A B) {ρ : Op (Logical c)} (hz : ρ.PosSemidef ∧ ρ.trace = 1)
    (p : Tag → ℝ) (d : Bool → ℝ) (r : Region)
    (ha : ∀ s, shannonEntropy (c.μ s) = (lanes r s.1 : ℝ)*bitCost)
    (hd : ∀ s, ∃ N : Op (L c s), marginal c ρ s = (p s : ℂ) • N ∧
      N.trace = 1 ∧ vonNeumannEntropy N = d (closed s.1)) :
    vonNeumannEntropy (retained c ρ) = shannonEntropy p +
      (∑ s, p s * d (closed s.1)) + ∑ s, p s * ((lanes r s.1 : ℝ)*bitCost) := by
  have hm : Ch16.Cut.mass c ρ = p := by
    funext s
    obtain ⟨N,e,t,_⟩ := hd s
    simp [Ch16.Cut.mass,e,t]
  rw [recorded_sector_entropy c hz,offset_trace,hm]
  simp_rw [ha]
  congr 2
  apply Finset.sum_congr rfl
  intro s _
  have hn := mass_nonneg c hz.1 s
  rw [hm] at hn
  rcases hn.eq_or_lt with he|he
  · simp [← he]
  obtain ⟨N,e,t,u⟩ := hd s
  have hp : 0 < Ch16.Cut.mass c ρ s := by rwa [hm]
  rw [dataEntropy,dite_eq_left hp,normalized,hm,e,smul_smul,
    inv_mul_cancel₀ (by exact_mod_cast he.ne'),one_smul,u]

theorem y_trace (b c : Bool) (X : Op Payload) : (yData b c X).trace = X.trace := by
  rw [← trace_perm (parts b c).symm X]
  simp only [Matrix.trace,diag_apply,yData,Fintype.sum_prod_type,submatrix_apply]

theorem w_trace (b c : Bool) (X : Op Payload) : (wData b c X).trace = X.trace := by
  rw [← trace_perm (parts b c).symm X]
  simp only [Matrix.trace,diag_apply,wData,submatrix_apply]
  conv_rhs => rw [Fintype.sum_prod_type]
  rw [Finset.sum_comm]

theorem regional_eval (r : Region) {X : Op Payload} (ht : X.trace = 1)
    {Z : State} (hz : Z.PosSemidef) {p : ℝ} {h : Label → History}
    (hb : ∀ s, block Z s = (fine p h s : ℂ) • X) :
    regional r Z = J p + ((1-p)*dataS r X true + p*dataS r X false) +
      ∑ s, fine p h s * ((lanes r s.1 : ℝ)*bitCost) := by
  let b := crossing r
  have hp : (pack b Z).PosSemidef ∧ (pack b Z).trace = 1 :=
    ⟨hz.submatrix _,(trace_perm _ _).trans (state_trace ht hb)⟩
  rw [← average p h (dataS r X),← fine_entropy p h]
  unfold regional
  dsimp only
  split
  · rename_i hy
    apply evaluate (code b) hp _ _ r (flat r)
    intro s
    let c := closed s.1
    refine ⟨(yData b c X).submatrix (dl c) (dl c),?_,?_,?_⟩
    · ext i j
      rw [y_slice,hb]
      erw [Matrix.smul_apply,submatrix_apply]
      simp [yData,Finset.mul_sum,c]
    · exact (trace_perm _ _).trans ((y_trace _ _ _).trans ht)
    · erw [entropy_perm]
      simp [dataS,hy,b,c]
  · rename_i hy
    have hw : (flipOp (code b) (pack b Z)).PosSemidef ∧
        (flipOp (code b) (pack b Z)).trace = 1 :=
      ⟨hp.1.submatrix _,(trace_perm _ _).trans hp.2⟩
    apply evaluate (exchange (code b)) hw _ _ r (flat r)
    intro s
    let c := closed s.1
    refine ⟨(wData b c X).submatrix (dl (!c)) (dl (!c)),?_,?_,?_⟩
    · ext i j
      rw [w_slice,hb]
      erw [Matrix.smul_apply,submatrix_apply]
      simp [wData,Finset.mul_sum,c]
    · exact (trace_perm _ _).trans ((w_trace _ _ _).trans ht)
    · erw [entropy_perm]
      simp [dataS,hy,b,c]

end
end QBDMathlib.Ch17.Relay.Entropy
```

{/* LEAN-LIBRARY-DEPENDENCIES:END */}

---

## 17.2 Population Prediction from Transition Data {#17.2}

A finite row-stochastic table $P$ fixes the output probabilities of every basis snapshot, yet many distinct completely positive trace-preserving channels can share the same basis calibration. Hand one of those calibrated channels a coherent superposition of two input snapshots instead of a classical mixture. Can two channels that agree on every basis transition probability still predict different output populations on that coherent input? Exactly which structural property of the table $P$ forces every compatible channel to obey the classical rule $\operatorname{diag}(\Phi(\rho)) = \operatorname{diag}(\rho)P$ on every input density?

Intuition from classical Markov chains fails here because diagonal entries of a positive operator do not automatically kill its off-diagonal coherences. Pulling each output basis projection back through the adjoint channel produces a positive measurement whose diagonals match the columns of $P$. When two distinct input rows share at most one positive output column, completeness of the measurement traps any possible off-diagonal coherence in a single effect and forces it to vanish. Whenever two rows share two or more positive columns, opposite perturbations on that pair of effects can cancel in the sum while staying positive and preserving every basis probability.

We establish a sharp necessary and sufficient criterion for single-tick population determinacy with no microscopic uniqueness assumption beyond the calibrated table itself. All calibrated channels agree on the output populations for every input density if and only if distinct rows of $P$ share at most one positive column. A nine-state relative-height example shows further that calibration only to the two-step table can leave more freedom. Two rows of $P^2$ can share two positive columns even when every pair of rows of $P$ shares at most one.

---

### 17.2.1 Definition: Transition Support {#17.2.1}

:::tip[**Transition Support via Shared Outputs of Input Pairs**]
:::

The **transition support** of a fine input $i$ is the set of outputs with strictly positive probability in its row of a finite stochastic table $P$. Each fine label indexes one orthonormal basis vector. Write $S_{ij}$ for the shared outputs of distinct inputs $i,j$. The single-overlap condition bounds their number

$$
S_i=\{y\in Y:P_{iy}>0\},\qquad
S_{ij}=S_i\cap S_j,\qquad |S_{ij}|\le 1\quad(i\ne j).
$$

The calibration tests specify the complete table. A compatible channel $\Phi$ from input to output matrices is complex linear, completely positive and trace preserving, with

$$
\langle y\rvert\Phi(\lvert i\rangle\langle i\rvert)\lvert y\rangle=P_{iy}
\quad\text{for every }i,y .
$$

Complete positivity requires $\mathrm{id}_n\otimes\Phi$ to preserve positivity for every finite $n$. No particular dilation or history register is fixed. The output effects $E_y=\Phi^\ast(\lvert y\rangle\langle y\rvert)$ form a calibrated measurement,

$$
E_y\ge 0,\qquad \sum_y E_y=I,\qquad
\langle i\rvert E_y\lvert i\rangle=P_{iy}.
$$

Population determinacy means that any two calibrated channels $\Phi,\Psi$ give the same output populations for the same input density operator, including inputs with off-diagonal coherences,

$$
\langle y\rvert\Phi(\rho)\lvert y\rangle
=\langle y\rvert\Psi(\rho)\lvert y\rangle
\quad\text{for all }y,\quad \rho\ge 0,\quad \operatorname{Tr}\rho=1.
$$

**Lean 4 (`QBDMathlib.Ch17.BranchCompatibilityDefs`):**

```lean
def amplify (Φ : Op G →ₗ[ℂ] Op Y) (n : ℕ)
    (M : Op (Fin n × G)) : Op (Fin n × Y) :=
  fun a b => Φ (M.submatrix (Prod.mk a.1) (Prod.mk b.1)) a.2 b.2

structure Channel (G Y : Type*) [Fintype G] [Fintype Y] where
  map : Op G →ₗ[ℂ] Op Y
  cp : ∀ n (M : Op (Fin n × G)), M.PosSemidef → (amplify map n M).PosSemidef
  tp : ∀ M, (map M).trace = M.trace

def channelEffect (Φ : Channel G Y) (y : Y) : Op G :=
  fun i j => Φ.map (Matrix.single j i 1) y y

def Calibrated (P : Table G Y) (Φ : Channel G Y) :=
  ∀ g y, Φ.map (Matrix.single g g 1) y y = (P.p g y : ℂ)
```

**Lean 4 (`QBDMathlib.Ch17.PopulationDefs`):**

```lean
def IsDensity (ρ : Op G) : Prop := ρ.PosSemidef ∧ ρ.trace = 1

def PopulationDetermined (P : Table G Y) : Prop :=
  ∀ Φ Ψ : Channel G Y, Calibrated P Φ → Calibrated P Ψ →
    ∀ ρ : Op G, IsDensity ρ → ∀ y, Φ.map ρ y y = Ψ.map ρ y y

def Shared (P : Table G Y) (i j : G) (y : Y) : Prop :=
  0 < P.p i y ∧ 0 < P.p j y

def SingleOverlap (P : Table G Y) : Prop :=
  ∀ i j, i ≠ j → ∀ y w, Shared P i j y → Shared P i j w → y = w

structure IsMeasurement (P : Table G Y) (E : Y → Op G) : Prop where
  positive : ∀ y, (E y).PosSemidef
  complete : ∑ y, E y = 1
  calibrated : ∀ i y, E y i i = (P.p i y : ℂ)

def populationDiagonal (P : Table G Y) (y : Y) : Op G :=
  diagonal fun i => (P.p i y : ℂ)
```

### 17.2.1.1 Commentary: Scope of Transition Support {#17.2.1.1}

:::info[**Physical Meaning of Transition Support through Shared Outputs of Input Pairs**]
:::

Transition support isolates the minimal combinatorial data of a stochastic table $P$ that governs whether classical basis calibration determines quantum output populations. Calibration fixes only the basis-to-basis probabilities $\langle y\rvert \Phi(\lvert i\rangle\langle i\rvert)\lvert y\rangle = P_{iy}$ across all completely positive trace-preserving channels $\Phi$, without fixing a specific dilation, environment, or history register. Population determinacy asks whether those basis tests alone force every calibrated channel to agree on the output diagonal for arbitrary input densities, including inputs carrying off-diagonal coherences between distinct fine labels.

The pairwise support intersection $S_{ij} = S_i \cap S_j$ identifies the exact set of outputs where paths from distinct inputs $i$ and $j$ can meet and interfere. Bounding its size by $|S_{ij}| \le 1$ separates tables whose basis statistics lock down all output populations from tables that leave room for hidden quantum interference between calibrated realizations.

---

### 17.2.2 Theorem: Population Determinacy {#17.2.2}

:::info[**Population Determinacy via Pairwise Support Intersections**]
:::

Let $P$ be a finite row-stochastic table from $G$ to $Y$, with one orthonormal basis vector per label, and let calibration require $[\Phi(\lvert i\rangle\langle i\rvert)]_{yy}=P_{iy}$ for every input-output pair $i,y$ of a completely positive trace-preserving channel $\Phi$ (**Transition Support** <Ref id="17.2.1" label="§17.2.1" />).

Then all calibrated channels have identical output diagonals on every input density if and only if

$$
|\{y:P_{iy}P_{jy}>0\}|\le1\qquad(i\ne j).
$$

In particular, under this condition the population row of every complex input operator satisfies $\operatorname{diag}(\Phi(\rho))=\operatorname{diag}(\rho)P$.

### 17.2.2.1 Commentary: Argument Outline {#17.2.2.1}

:::tip[**Structure of the Population Determinacy Argument via Positive Effects and Shared Support**]
:::

The proof proceeds by construction, using positive effect completeness to rule out coherent cross-terms under pairwise single-overlap supports and building paired calibrated channels to prove that any larger overlap breaks determinacy.

```text
• 17.2.2 Theorem Population Determinacy  [by construction]
│
├── 17.2.2.2 Diagram: Shared-Column Test
│
├── 17.2.3 Lemma: Output Measurement
│   ├── 17.2.3.1 Proof: Output Measurement
│   ├── 17.2.3.2 Validation: Lean 4 and Mathlib
│   └── 17.2.3.3 Commentary: Information in a Transition Table
│
├── 17.2.4 Lemma: Vanishing Off-Diagonal Entry
│   ├── 17.2.4.1 Proof: Vanishing Off-Diagonal Entry
│   ├── 17.2.4.2 Validation: Lean 4 and Mathlib
│   └── 17.2.4.3 Commentary: Support of a Positive Effect
│
├── 17.2.5 Lemma: Single Shared Output
│   ├── 17.2.5.1 Proof: Single Shared Output
│   ├── 17.2.5.2 Validation: Lean 4 and Mathlib
│   └── 17.2.5.3 Commentary: Cancellation at a Single Output
│
├── 17.2.6 Lemma: Paired Effect Perturbation
│   ├── 17.2.6.1 Proof: Paired Effect Perturbation
│   ├── 17.2.6.2 Validation: Lean 4 and Mathlib
│   └── 17.2.6.3 Commentary: Freedom at Two Shared Outputs
│
├── 17.2.7 Lemma: Channel Realization
│   ├── 17.2.7.1 Proof: Channel Realization
│   ├── 17.2.7.2 Validation: Lean 4 and Mathlib
│   └── 17.2.7.3 Commentary: Physical Realization of the Effects
│
├── 17.2.8 Lemma: Perturbation Detection
│   ├── 17.2.8.1 Proof: Perturbation Detection
│   ├── 17.2.8.2 Validation: Lean 4 and Mathlib
│   └── 17.2.8.3 Commentary: Coherent Input as a Witness
│
└── 17.2.9 Proof: Population Determinacy
    ├── 17.2.9.1 Example: One Tick and Two Ticks
    └── 17.2.9.2 Validation: Lean 4 and Mathlib
```

### 17.2.2.2 Diagram: Shared-Column Test {#17.2.2.2}

:::note[**Off-Diagonal Freedom through Support Overlap in a Calibrated Measurement**]
:::

```text
  AT MOST ONE SHARED OUTPUT  -->  OUTPUT POPULATIONS FIXED

    Inputs              Outputs

                        (y1)   from i only
                      /
     (i) ------------+
                      \
                        (y*)   only shared output (no partner to cancel)
                      /
     (j) ------------+
                      \
                        (y2)   from j only

    No loop between i and j  -->  no interference freedom


  TWO SHARED OUTPUTS  -->  COHERENT AMBIGUITY

    Inputs              Outputs

     (i) ---------- (y1)   <-- weight shifts UP  (+)
          \        /
           \      /        shared loop lets opposite shifts cancel
            \    /         while basis-state columns stay unchanged
              \/
              /\
            /    \
           /      \
          /        \
     (j) ---------- (y2)   <-- weight shifts DOWN (-)

    Shared loop between i and j  -->  different calibrated channels disagree
```

---

### 17.2.3 Lemma: Output Measurement {#17.2.3}

:::info[**Calibrated Measurement from the Pullback of Output Projections**]
:::

Let $\Phi$ be a complex-linear, completely positive, trace-preserving map between the matrix spaces on finite label sets $G$ and $Y$, calibrated to a stochastic table $P$ by $[\Phi(\lvert i\rangle\langle i\rvert)]_{yy}=P_{iy}$. Then the output effects $E_y=\Phi^\ast(\lvert y\rangle\langle y\rvert)$ form a calibrated measurement,

$$
E_y\succeq0,\qquad \sum_{y\in Y}E_y=I_G,\qquad (E_y)_{ii}=P_{iy}.
$$

### 17.2.3.1 Proof: Output Measurement {#17.2.3.1}

:::tip[**Positivity by Compression of the Amplified Channel to One Output**]
:::

**I. Matrix Entries of the Pullback**

The effect for output $y$ is the pullback of its basis projection (**Transition Support** <Ref id="17.2.1" label="§17.2.1" />). Let $U_{ij}=\lvert i\rangle\langle j\rvert$ denote the input matrix units. The trace pairing yields

$$
(E_y)_{ij}
=\operatorname{Tr}(U_{ji}E_y)
=\operatorname{Tr}\bigl(\Phi(U_{ji})\lvert y\rangle\langle y\rvert\bigr)
=[\Phi(U_{ji})]_{yy}.
$$

**II. Positivity at the Input Dimension**

Take a reference copy of the input space and let $\lvert\Omega\rangle=\sum_{i\in G}\lvert i\rangle\otimes\lvert i\rangle$. The outer product $\lvert\Omega\rangle\langle\Omega\rvert$ is positive semidefinite since its quadratic form at $\lvert v\rangle$ is $|\langle\Omega\mid v\rangle|^2$. Complete positivity supplies the amplification at dimension $\lvert G\rvert$ (**Transition Support** <Ref id="17.2.1" label="§17.2.1" />). At this single size it yields

$$
C=(\mathrm{id}_{|G|}\otimes\Phi)(\lvert\Omega\rangle\langle\Omega\rvert)
=\sum_{i,j}U_{ij}\otimes\Phi(U_{ij})\succeq0 .
$$

Let $V_y\lvert i\rangle=\lvert i\rangle\otimes\lvert y\rangle$. The compression $C_y=V_y^\dagger C V_y$ is positive semidefinite and has entries

$$
(C_y)_{ij}=\langle i,y\rvert C\lvert j,y\rangle
=[\Phi(U_{ij})]_{yy}=(E_y)_{ji}.
$$

Thus $E_y=C_y^\top=\overline{C_y}$ since $C_y$ is Hermitian. For any column $\boldsymbol v$,

$$
\boldsymbol v^\dagger E_y\boldsymbol v
=\overline{(\overline{\boldsymbol v})^\dagger C_y\overline{\boldsymbol v}}\ge0,
$$

because the conjugated scalar is real and nonnegative.

**III. Completeness and the Prescribed Diagonal**

Trace preservation on the matrix units yields

$$
\left(\sum_y E_y\right)_{ij}
=\sum_y[\Phi(U_{ji})]_{yy}
=\operatorname{Tr}\Phi(U_{ji})
=\operatorname{Tr}U_{ji}=\delta_{ij}.
$$

This establishes completeness. Calibration on $U_{ii}$ now fixes $(E_y)_{ii}=[\Phi(U_{ii})]_{yy}=P_{iy}$, completing the three measurement conditions.

Q.E.D.

### 17.2.3.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.2.3.2}

:::note[**Lean 4 Encoding of Output Measurement via Amplified Choi Positivity**]
:::

Type-theoretic certification of the channel-induced calibrated measurement established in **Output Measurement** <Ref id="17.2.3" label="§17.2.3" /> proceeds via the following verification strategy:

1.  **Model:** The finite stochastic table $P$, completely positive trace-preserving channel $\Phi$, pullback output effects $E_y$ with entries $(E_y)_{ij} = \langle y\rvert\Phi(\lvert j\rangle\langle i\rvert)\lvert y\rangle$, calibration predicate, and calibrated-measurement structure from **Transition Support** <Ref id="17.2.1" label="§17.2.1" />.
2.  **Certified Claims:** The certified lemma proves that every output effect $E_y$ of a channel $\Phi$ is positive semidefinite (by compressing the amplified image of an unnormalized maximally entangled projector), that the effects sum to the identity $\sum_y E_y = I$ (from trace preservation), and that any channel calibrated to $P$ yields a calibrated measurement on $G$.
3.  **Scope Boundary:** All three exported theorems require finite input and output index types $G$ and $Y$ with decidable equality on $G$, without requiring decidable equality on $Y$ or any dilation or Kraus representation. The channel positivity proof invokes complete positivity at amplification size $\lvert G\rvert$ rather than mere positivity, while trace preservation enters only in completeness. Converse realization of a measurement as a channel and off-diagonal constraints from the support of $P$ lie outside this certificate.

```lean
module

public import QBDMathlib.Ch17.PopulationDefs

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix
open scoped ComplexOrder
noncomputable section

variable {G Y : Type*} [Fintype G] [Fintype Y] [DecidableEq G]

/-- Compress the amplified image of the unnormalized entangled projector. -/
theorem channel_effect_positive (Φ : Channel G Y) (y : Y) :
    (channelEffect Φ y).PosSemidef := by
  let e := Fintype.equivFin G
  let v : Fin (Fintype.card G) × G → ℂ := fun a => if a.2 = e.symm a.1 then 1 else 0
  have h := (Φ.cp _ _ (posSemidef_vecMulVec_self_star v)).transpose.submatrix
    (fun i => (e i, y))
  convert h using 1
  ext i j
  change Φ.map (Matrix.single j i 1) y y =
    Φ.map ((vecMulVec v (star v)).submatrix (Prod.mk (e j)) (Prod.mk (e i))) y y
  apply congrArg (fun A => Φ.map A y y)
  ext a b
  simp [vecMulVec, v, Matrix.single_apply, ite_and]
  grind

theorem channel_effect_complete (Φ : Channel G Y) :
    ∑ y, channelEffect Φ y = 1 := by
  ext i j
  rw [Matrix.sum_apply]
  change (Φ.map (Matrix.single j i 1)).trace = _
  rw [Φ.tp]
  by_cases h : j = i
  · subst j
    simp
  · simp [h, Ne.symm h]

theorem channel_measurement {P : Table G Y} {Φ : Channel G Y} (h : Calibrated P Φ) :
    IsMeasurement P (channelEffect Φ) :=
  ⟨channel_effect_positive Φ, channel_effect_complete Φ, h⟩

end
end QBDMathlib.Ch17
```

**Verification Summary:**

Pulling back the output basis projections through any calibrated quantum channel produces a positive operator-valued measurement whose diagonal entries match the transition table. The proof relies on complete positivity at the input dimension rather than fixing a Stinespring dilation, and it does not constrain off-diagonal effect entries. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Output Measurement** <Ref id="17.2.3" label="§17.2.3" />.

### 17.2.3.3 Commentary: Information in a Transition Table {#17.2.3.3}

:::info[**Diagonal Entries Fixed by Basis Preparations**]
:::

Passing to the Heisenberg adjoint turns any channel $\Phi$ calibrated to $P$ into a positive operator-valued measurement $E_y = \Phi^\ast(\lvert y\rangle\langle y\rvert)$ on the input space, satisfying positivity $E_y \succeq 0$ and completeness $\sum_{y \in Y} E_y = I_G$. Calibrating $\Phi$ on every fine basis input $\lvert i\rangle\langle i\rvert$ fixes the exact diagonal entries $(E_y)_{ii} = P_{iy}$ of each output effect, so the classical transition table determines the entire diagonal of the measurement family.

A basis transition table gives no direct measurement of the off-diagonal entries $(E_y)_{ij}$ connecting distinct inputs $i \neq j$. Those off-diagonal matrix elements govern how input coherences $\rho_{ij}$ shift the output probability $\operatorname{Tr}(\rho E_y)$ on non-diagonal states. Whether basis calibration locks down all quantum output populations therefore reduces to whether positivity and completeness force every off-diagonal entry of $E_y$ to vanish or leave room for nonzero coherent couplings across distinct fine labels on coherent inputs.

---

### 17.2.4 Lemma: Vanishing Off-Diagonal Entry {#17.2.4}

:::info[**Vanishing Off-Diagonal Entries from a Zero Diagonal Entry under Positivity**]
:::

For any positive semidefinite matrix $A\in\mathbb C^{G\times G}$ on a finite index set $G$, suppose $i,j\in G$ satisfy $A_{ii}=0$ or $A_{jj}=0$. Then the entry $A_{ij}$ is zero.

### 17.2.4.1 Proof: Vanishing Off-Diagonal Entry {#17.2.4.1}

:::tip[**Off-Diagonal Bound by Testing Two Basis Directions**]
:::

**I. A Zero Diagonal and the Mixed Terms**

For a channel calibrated to $P$, each output effect $E_y$ is positive semidefinite with $(E_y)_{kk}=P_{ky}$ (**Output Measurement** <Ref id="17.2.3" label="§17.2.3" />). An absent transition therefore yields a zero diagonal entry.

Let $\lvert k\rangle$ denote the orthonormal basis vector indexed by $k\in G$ (**Transition Support** <Ref id="17.2.1" label="§17.2.1" />). Fix $k$ with $A_{kk}=0$ and any $\ell\in G$. For $z=A_{\ell k}$, Hermitian symmetry yields $A_{k\ell}=\overline z$. For every real $t\ge 0$, positivity yields

$$
\begin{aligned}
0&\le
(\langle\ell\rvert-tz\langle k\rvert)A
(\lvert\ell\rangle-t\overline z\lvert k\rangle)\\
&=A_{\ell\ell}-t\overline z A_{\ell k}
-tz A_{k\ell}+t^2|z|^2 A_{kk}\\
&=A_{\ell\ell}-2t|z|^2 .
\end{aligned}
$$

**II. Vanishing of the Column**

If $z\ne 0$, then $A_{\ell\ell}\ge 0$ allows the choice $t=(A_{\ell\ell}+1)/(2|z|^2)$. Substitution yields the contradiction

$$
0\le A_{\ell\ell}-2\frac{A_{\ell\ell}+1}{2|z|^2}|z|^2=-1 .
$$

Thus $A_{\ell k}=0$ for every $\ell$, or equivalently $A\lvert k\rangle=0$.

**III. The Two Diagonal Alternatives**

For $A_{jj}=0$, the column with $k=j$ yields $A_{ij}=0$ directly. For $A_{ii}=0$, the column with $k=i$ yields $A_{ji}=0$, so Hermitian symmetry yields

$$
A_{ij}=\overline{A_{ji}}=\overline{0}=0 .
$$

Q.E.D.

### 17.2.4.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.2.4.2}

:::note[**Lean 4 Encoding of Vanishing Off-Diagonal Entry via Positive Semidefinite Kernel**]
:::

Type-theoretic certification of the zero-diagonal off-diagonal annihilation rule established in **Vanishing Off-Diagonal Entry** <Ref id="17.2.4" label="§17.2.4" /> proceeds via the following verification strategy:

1.  **Model:** Finite-dimensional positive semidefinite complex matrices $A$ on an index type $G$, following the operator conventions of **Transition Support** <Ref id="17.2.1" label="§17.2.1" />.
2.  **Certified Claims:** The certified lemma proves that if $A$ is positive semidefinite and either diagonal entry $A_{ii}$ or $A_{jj}$ vanishes, then the matrix entry $A_{ij}$ vanishes as well, using the nullspace characterization of zero quadratic forms together with Hermitian symmetry.
3.  **Scope Boundary:** The exported theorem requires only a finite index type $G$ and positive semidefiniteness of $A$, omitting decidable equality on $G$ and making no reference to transition tables, channels, or output labels $Y$. It applies solely to exact zeros on the diagonal and does not quantify off-diagonal magnitudes when both diagonal entries are strictly positive (such as Cauchy-Schwarz bounds). Infinite-dimensional positive operators lie outside this certificate.

```lean
module

public import QBDMathlib.Ch17.PopulationDefs

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix
open scoped ComplexOrder
noncomputable section

variable {G Y : Type*} [Fintype G] [Fintype Y] [DecidableEq G]

omit [DecidableEq G] in
theorem zero_diagonal_entry {A : Op G} (h : A.PosSemidef) {i j : G}
    (hz : A i i = 0 ∨ A j j = 0) : A i j = 0 := by
  classical
  have col (k l : G) (hk : A k k = 0) : A l k = 0 := by
    have hzero : A *ᵥ Pi.single k (1 : ℂ) = 0 :=
      h.dotProduct_mulVec_zero_iff.mp (by simp [hk])
    simpa using congrFun hzero l
  rcases hz with hi | hj
  · rw [← h.isHermitian.apply, col i j hi, star_zero]
  · exact col j i hj

end
end QBDMathlib.Ch17
```

**Verification Summary:**

Whenever a positive semidefinite operator has a zero diagonal entry in a given basis, its entire corresponding row and column must vanish. The certified claim gives an exact zero criterion without bounding off-diagonal magnitudes when both diagonal entries are strictly positive. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Vanishing Off-Diagonal Entry** <Ref id="17.2.4" label="§17.2.4" />.

### 17.2.4.3 Commentary: Support of a Positive Effect {#17.2.4.3}

:::info[**Restriction of Coherent Couplings by Zero Transition Probabilities**]
:::

Positivity of a Hermitian matrix $A \succeq 0$ imposes a strict structural veto on its off-diagonal entries: if either diagonal entry $A_{ii}$ or $A_{jj}$ is zero, then the coupling $A_{ij}$ must vanish as well. A nonzero off-diagonal entry paired with a zero diagonal would create a negative eigenvalue in the two-by-two principal submatrix supported on $\{i, j\}$, immediately violating positive semidefiniteness.

Applied to a calibrated output effect $E_y$, this spectral bound translates classical zero transition probabilities directly into a ban on quantum interference. Whenever an output $y$ cannot be reached from input $i$ or cannot be reached from input $j$, no calibrated channel can place a nonzero coherence term $(E_y)_{ij}$ inside $E_y$. Coherent coupling between inputs $i$ and $j$ can therefore arise only at outputs belonging strictly to their shared transition support $S_i \cap S_j$.

---

### 17.2.5 Lemma: Single Shared Output {#17.2.5}

:::info[**Diagonal Effects from Completeness and Single Overlap**]
:::

Suppose $P$ is a finite stochastic table with $|S_i\cap S_j|\le1$ for distinct inputs, where $S_i=\{y:P_{iy}>0\}$, and $\Phi$ is a channel calibrated to $P$. Then the output diagonal for every complex input operator $\rho$ satisfies

$$
[\Phi(\rho)]_{yy}=\sum_{i\in G}\rho_{ii}P_{iy}\qquad(y\in Y).
$$

### 17.2.5.1 Proof: Single Shared Output {#17.2.5.1}

:::tip[**Support Restriction and Cancellation by Completeness**]
:::

**I. Restriction to Shared Outputs**

The output effects form a positive measurement with sum $I_G$ and diagonal entries $(E_y)_{ii}=P_{iy}$ (**Output Measurement** <Ref id="17.2.3" label="§17.2.3" />). Consider any measurement with these properties. Fix $i\ne j$ and let $S_{ij}=S_i\cap S_j$ denote their shared outputs (**Transition Support** <Ref id="17.2.1" label="§17.2.1" />). If $y\notin S_{ij}$, nonnegativity of the table entries implies

$$
P_{iy}=0\quad\text{or}\quad P_{jy}=0 .
$$

A zero at either diagonal position of a positive semidefinite matrix forces the corresponding mixed entry to vanish (**Vanishing Off-Diagonal Entry** <Ref id="17.2.4" label="§17.2.4" />). Hence $(E_y)_{ij}=0$ for every $y\notin S_{ij}$.

**II. Empty and Singleton Intersections**

If $S_{ij}=\varnothing$, the preceding argument covers all outputs. If $S_{ij}=\{w\}$, completeness fixes the only remaining entry,

$$
0=(I_G)_{ij}=\sum_y(E_y)_{ij}
=(E_w)_{ij}+\sum_{y\ne w}(E_y)_{ij}=(E_w)_{ij}.
$$

These cases exhaust the allowed intersections. Since $i,j$ were arbitrary distinct inputs, every calibrated measurement has $E_y=D_y$, where $D_y=\operatorname{diag}(P_{\cdot y})$.

**III. Evaluation on Arbitrary Operators**

Expanding $\rho=\sum_{i,j}\rho_{ij}U_{ij}$ in matrix units and applying the pullback entry formula yields

$$
\begin{aligned}
[\Phi(\rho)]_{yy}
&=\sum_{i,j}\rho_{ij}[\Phi(U_{ij})]_{yy}
=\sum_{i,j}\rho_{ij}(E_y)_{ji}\\
&=\sum_{i,j}\rho_{ij}\delta_{ji}P_{iy}
=\sum_i\rho_{ii}P_{iy}.
\end{aligned}
$$

The expansion uses complex linearity for all $\rho$, including operators with off-diagonal entries.

Q.E.D.

### 17.2.5.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.2.5.2}

:::note[**Lean 4 Encoding of Single Shared Output via Completeness Elimination**]
:::

Type-theoretic certification of the diagonal effect rigidity and classical output populations established in **Single Shared Output** <Ref id="17.2.5" label="§17.2.5" /> proceeds via the following verification strategy:

1.  **Model:** The finite stochastic table $P$, shared-output support predicate, single-overlap condition $\lvert S_{ij}\rvert \le 1$, calibrated measurement $E_y$, diagonal population operator, and calibrated channel $\Phi$ from **Transition Support** <Ref id="17.2.1" label="§17.2.1" />.
2.  **Certified Claims:** The certified lemma proves that an effect entry $(E_y)_{ij}$ vanishes whenever $y$ is not shared by $i$ and $j$, that under single overlap every calibrated measurement equals the diagonal table operator $\operatorname{diag}(P_{\cdot y})$, and that for any calibrated channel $\Phi$ and arbitrary operator $\rho$ the output population $\langle y\rvert\Phi(\rho)\lvert y\rangle$ equals the classical mixture $\sum_i \rho_{ii} P_{iy}$.
3.  **Scope Boundary:** All three exported theorems require finite index types $G$ and $Y$ with decidable equality on $G$, without requiring decidable equality on $Y$. Notably, the forced-population identity holds for any complex matrix $\rho$ on $G$ without assuming $\rho$ is positive semidefinite or unit-trace. Necessity of the single-overlap condition and behavior when two inputs share two or more outputs lie outside this certificate.

```lean
module

public import QBDMathlib.Ch17.L17_2_3_ChannelMeasurement
public import QBDMathlib.Ch17.L17_2_4_ZeroDiagonal

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix
open scoped ComplexOrder
noncomputable section

variable {G Y : Type*} [Fintype G] [Fintype Y] [DecidableEq G]

theorem entry_zero_of_not_shared {P : Table G Y} {E : Y → Op G}
    (h : IsMeasurement P E) {i j : G} {y : Y} (hn : ¬ Shared P i j y) :
    E y i j = 0 := by
  apply zero_diagonal_entry (h.positive y)
  rw [h.calibrated, h.calibrated]
  by_cases hi : 0 < P.p i y
  · exact Or.inr (by rw [le_antisymm (le_of_not_gt fun hj => hn ⟨hi, hj⟩)
      (P.nonneg j y), Complex.ofReal_zero])
  · exact Or.inl (by rw [le_antisymm (le_of_not_gt hi) (P.nonneg i y), Complex.ofReal_zero])

theorem single_overlap_diagonal {P : Table G Y} {E : Y → Op G}
    (h : IsMeasurement P E) (hs : SingleOverlap P) (y : Y) :
    E y = populationDiagonal P y := by
  classical
  ext i j
  by_cases hij : i = j
  · subst j
    simp [populationDiagonal, h.calibrated]
  rw [populationDiagonal, diagonal_apply_ne _ hij]
  by_cases hy : Shared P i j y
  · have hc := congrArg (fun A : Op G => A i j) h.complete
    simp [Matrix.sum_apply, hij] at hc
    rw [Finset.sum_eq_single y (fun w _ hw =>
      entry_zero_of_not_shared h (fun hp => hw (hs i j hij w y hp hy)))
      (by simp)] at hc
    exact hc
  · exact entry_zero_of_not_shared h hy

theorem forced_population {P : Table G Y} {Φ : Channel G Y}
    (h : Calibrated P Φ) (hs : SingleOverlap P) (ρ : Op G) (y : Y) :
    Φ.map ρ y y = ∑ i, ρ i i * (P.p i y : ℂ) := by
  rw [channel_population, single_overlap_diagonal (channel_measurement h) hs]
  simp [trace, populationDiagonal]

end
end QBDMathlib.Ch17
```

**Verification Summary:**

When distinct inputs share at most one positive-probability output, completeness forces every off-diagonal effect entry to vanish, so every calibrated channel reproduces the classical population sum regardless of input coherences. The certificate establishes sufficiency of single overlap for one step without addressing channels whose transition tables violate that bound. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Single Shared Output** <Ref id="17.2.5" label="§17.2.5" />.

### 17.2.5.3 Commentary: Cancellation at a Single Output {#17.2.5.3}

:::info[**Absence of a Free Interference Term with One Shared Successor**]
:::

Under the single-overlap bound $|S_i \cap S_j| \le 1$, any pair of distinct fine inputs $i$ and $j$ shares at most one output $y$ where both diagonal entries $P_{iy}$ and $P_{jy}$ are strictly positive. Positivity already forces $(E_z)_{ij} = 0$ at every other output $z \neq y$. Because completeness requires the sum $\sum_{z \in Y} (E_z)_{ij}$ to equal the zero off-diagonal entry of the identity $I_G$, the lone potentially nonzero term $(E_y)_{ij}$ has no second output to cancel against and must vanish itself.

Every output effect $E_y$ is therefore forced to be strictly diagonal in the fine input basis for every channel calibrated to $P$. As a result, off-diagonal input coherences $\rho_{ij}$ drop out of every output probability automatically, and $[\Phi(\rho)]_{yy} = \sum_i \rho_{ii} P_{iy}$ holds identically on arbitrary quantum states without assuming any external dephasing mechanism, environmental record, or intermediate history measurement between input and output.

---

### 17.2.6 Lemma: Paired Effect Perturbation {#17.2.6}

:::info[**Calibrated Effects by Opposite Off-Diagonal Perturbations**]
:::

Assume distinct inputs $i,j$ of a row-stochastic table $P$ share distinct outputs $y,w$ in a finite output set $Y$, and let

$$
D_z=\operatorname{diag}(P_{\cdot z}),\qquad
X_{ij}=\lvert i\rangle\langle j\rvert+\lvert j\rangle\langle i\rvert .
$$

Then there exists a real $t>0$ for which the family

$$
E_z(t)=D_z+t(\delta_{zy}-\delta_{zw})X_{ij}\qquad(z\in Y)
$$

is a positive measurement with sum $I_G$ and diagonal entries $(E_z(t))_{kk}=P_{kz}$.

### 17.2.6.1 Proof: Paired Effect Perturbation {#17.2.6.1}

:::tip[**Positivity of the Perturbed Pair by Rank-One Decomposition**]
:::

**I. A Common Positive Scale**

Membership of both outputs in $S_i\cap S_j$ means that all four selected table entries are positive (**Transition Support** <Ref id="17.2.1" label="§17.2.1" />). Define

$$
m=\min\{P_{iy},P_{jy},P_{iw},P_{jw}\},\qquad t=m/2 .
$$

For $z\in\{y,w\}$ this yields $0<t\le m\le P_{iz}$ and $t\le P_{jz}$. The same scale is therefore available in both effects.

**II. Positivity for Each Sign**

Let $s=1$ for $z=y$ and $s=-1$ for $z=w$. With $U_{kk}=\lvert k\rangle\langle k\rvert$ and $\lvert v_s\rangle=\lvert i\rangle+s\lvert j\rangle$, expansion yields

$$
\begin{aligned}
\lvert v_s\rangle\langle v_s\rvert
&=U_{ii}+U_{jj}+sX_{ij},\\
E_z(t)&=D_z+s t X_{ij}\\
&=\bigl[D_z-t(U_{ii}+U_{jj})\bigr]+t\lvert v_s\rangle\langle v_s\rvert .
\end{aligned}
$$

The diagonal term has entries $P_{iz}-t,P_{jz}-t$ at $i,j$ and $P_{kz}$ elsewhere, all nonnegative. The second term has quadratic form $t|\langle v_s\mid v\rangle|^2\ge0$ on every finitely supported $\lvert v\rangle$. Thus both modified effects are positive semidefinite. All other effects equal the nonnegative diagonal matrices $D_z$.

**III. Completeness and Calibration**

The singleton case forces the only available mixed entry to vanish (**Single Shared Output** <Ref id="17.2.5" label="§17.2.5" />). With two outputs, opposite signs allow both entries to survive the same completeness test. The two terms cancel exactly, and the row sums supply the diagonal identity,

$$
\begin{aligned}
\sum_{z\in Y}E_z(t)
&=\sum_z D_z+t(1-1)X_{ij}\\
&=\operatorname{diag}_k\left(\sum_z P_{kz}\right)=I_G .
\end{aligned}
$$

Since $i\ne j$, $(X_{ij})_{kk}=\delta_{ki}\delta_{kj}+\delta_{kj}\delta_{ki}=0$ for every $k$. Thus the diagonal entries remain $P_{kz}$, while $(E_y(t))_{ij}=t$ and $(E_w(t))_{ij}=-t$ are nonzero.

Q.E.D.

### 17.2.6.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.2.6.2}

:::note[**Lean 4 Encoding of Paired Effect Perturbation via Rank-One Decomposition**]
:::

Type-theoretic certification of the opposite off-diagonal measurement perturbation established in **Paired Effect Perturbation** <Ref id="17.2.6" label="§17.2.6" /> proceeds via the following verification strategy:

1.  **Model:** The finite stochastic table $P$, shared-output support predicate, diagonal population operator, and calibrated-measurement structure from **Transition Support** <Ref id="17.2.1" label="§17.2.1" />, augmented by the symmetric exchange operator $\lvert i\rangle\langle j\rvert + \lvert j\rangle\langle i\rvert$ and the paired perturbation $E_z(t)$ adding $+t$ at $y$ and $-t$ at $w$.
2.  **Certified Claims:** The certified lemma proves that whenever distinct inputs $i\ne j$ share two distinct positive-probability outputs $y\ne w$, there exists a strictly positive real scale $t > 0$ (explicitly half the minimum of the four shared entries) such that the perturbed family $E_z(t)$ remains positive semidefinite, sums to the identity, and preserves all diagonal calibration entries $P_{kz}$.
3.  **Scope Boundary:** The exported theorem requires a finite output type $Y$ and decidable equality on both $G$ and $Y$, without requiring finiteness of $G$. The construction fixes a real symmetric perturbation amplitude $t = m/2$ rather than characterizing the full complex convex set of valid perturbations, and it constructs only the measurement family without yet realizing it as a quantum channel. Detecting the perturbation with a coherent input state lies outside this certificate.

```lean
module

public import QBDMathlib.Ch17.PopulationDefs

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix
open scoped ComplexOrder
noncomputable section

variable {G Y : Type*} [Fintype G] [Fintype Y] [DecidableEq G]

def exchange (i j : G) : Op G :=
  Matrix.single i j 1 + Matrix.single j i 1

def perturbed (P : Table G Y) (i j : G) [DecidableEq Y] (y w : Y) (t : ℝ)
    (z : Y) : Op G :=
  populationDiagonal P z +
    (if z = y then (t : ℂ) • exchange i j else 0) -
    (if z = w then (t : ℂ) • exchange i j else 0)

omit [Fintype G] in
private theorem modified_positive (P : Table G Y) {i j : G} (hij : i ≠ j)
    (z : Y) {t : ℝ} (ht : 0 ≤ t) (hi : t ≤ P.p i z) (hj : t ≤ P.p j z)
    (s : ℂ) (hs : s = 1 ∨ s = -1) :
    (populationDiagonal P z + (t : ℂ) • (s • exchange i j)).PosSemidef := by
  -- Reserve t from both diagonal entries for the rank-one term t |i ± j⟩⟨i ± j|.
  let d : G → ℝ := fun k => P.p k z - if k = i ∨ k = j then t else 0
  have hd : ∀ k, 0 ≤ d k := by
    intro k
    apply sub_nonneg.mpr
    split
    · next h => rcases h with rfl | rfl <;> assumption
    · exact P.nonneg k z
  let v : G → ℂ := fun k => if k = i then 1 else if k = j then s else 0
  have hp : (diagonal (fun k => (d k : ℂ))).PosSemidef :=
    PosSemidef.diagonal fun k => Complex.zero_le_real.mpr (hd k)
  have hr := (posSemidef_vecMulVec_self_star v).smul (Complex.zero_le_real.mpr ht)
  convert hp.add hr using 1
  ext a b
  have casesIJ (k : G) : k = i ∨ k = j ∨ (k ≠ i ∧ k ≠ j) := by tauto
  rcases casesIJ a with rfl | rfl | ⟨ai, aj⟩ <;>
    rcases casesIJ b with rfl | rfl | ⟨bi, bj⟩ <;>
    rcases hs with rfl | rfl <;>
    simp_all [populationDiagonal, diagonal_apply, exchange, Matrix.single_apply,
      vecMulVec, v, d, Ne.symm hij] <;> grind

variable [DecidableEq Y]

omit [Fintype G] in
theorem opposite_perturbations {P : Table G Y} {i j : G} {y w : Y}
    (hij : i ≠ j) (hyw : y ≠ w) (hy : Shared P i j y) (hw : Shared P i j w) :
    ∃ t : ℝ, 0 < t ∧ IsMeasurement P (perturbed P i j y w t) := by
  let m := min (min (P.p i y) (P.p j y)) (min (P.p i w) (P.p j w))
  have hm : 0 < m := lt_min (lt_min hy.1 hy.2) (lt_min hw.1 hw.2)
  let t := m / 2
  have ht : 0 < t := half_pos hm
  have bounds := le_min_iff.mp (show t ≤ m from half_le_self hm.le)
  obtain ⟨hiy, hjy⟩ := le_min_iff.mp bounds.1
  obtain ⟨hiw, hjw⟩ := le_min_iff.mp bounds.2
  refine ⟨t, ht, ?_, ?_, ?_⟩
  · intro z
    by_cases hz : z = y
    · subst z
      simpa [perturbed, hyw] using modified_positive P hij y ht.le hiy hjy 1 (.inl rfl)
    by_cases h : z = w
    · subst z
      simpa [perturbed, hz, sub_eq_add_neg] using
        modified_positive P hij w ht.le hiw hjw (-1) (.inr rfl)
    simpa [perturbed, hz, h] using (diagonal_measurement P).positive z
  · simp [perturbed, Finset.sum_sub_distrib, Finset.sum_add_distrib,
      (diagonal_measurement P).complete]
  · intro k z
    have he : exchange i j k k = 0 := by
      simp [exchange, Matrix.single_apply]
      grind
    simp [perturbed, apply_ite (fun A : Op G => A k k), he, populationDiagonal]

end
end QBDMathlib.Ch17
```

**Verification Summary:**

Whenever two distinct inputs share two distinct positive-probability outputs, adding and subtracting a sufficiently small symmetric off-diagonal coupling on those two effects preserves positivity, completeness, and all basis calibration probabilities. The construction exhibits one explicit real perturbation at half the minimum shared weight rather than parameterizing all valid complex perturbations or building the corresponding channel. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Paired Effect Perturbation** <Ref id="17.2.6" label="§17.2.6" />.

### 17.2.6.3 Commentary: Freedom at Two Shared Outputs {#17.2.6.3}

:::info[**Preservation of Basis Probabilities under Opposite Perturbations**]
:::

When two distinct fine inputs $i$ and $j$ share at least two distinct outputs $y$ and $w$ with strictly positive transition probabilities, completeness no longer pins the off-diagonal entries to zero. Adding the symmetric perturbation $+t X_{ij}$ to $D_y$ and the opposite perturbation $-t X_{ij}$ to $D_w$ leaves the completeness sum $\sum_z E_z(t) = I_G$ completely unchanged because the two off-diagonal shifts cancel pairwise, while every diagonal entry $(E_z(t))_{kk} = P_{kz}$ stays fixed for all real $t$.

Strict positivity of the four diagonal weights $P_{iy}, P_{jy}, P_{iw}, P_{jw}$ guarantees a strictly positive determinant margin inside both two-by-two blocks on $\{i, j\}$, so for sufficiently small $t > 0$ both perturbed operators remain positive semidefinite. Sharing two outputs therefore opens a continuous one-parameter family of distinct calibrated measurements that remain completely indistinguishable under every classical basis preparation on the fine input space while diverging on superpositions.

---

### 17.2.7 Lemma: Channel Realization {#17.2.7}

:::info[**Diagonal Output Channel from a Calibrated Measurement**]
:::

Let $P$ be a finite stochastic table and let $E_y\succeq0$ satisfy $\sum_y E_y=I_G$ and $(E_y)_{ii}=P_{iy}$ for all inputs $i$ and outputs $y$. Then the linear map

$$
\Phi_E(M)=\sum_y\operatorname{Tr}(M E_y)\lvert y\rangle\langle y\rvert
$$

is a completely positive trace-preserving channel calibrated to $P$ with output effects exactly $E_y$.

### 17.2.7.1 Proof: Channel Realization {#17.2.7.1}

:::tip[**Complete Positivity through Positive Compression of Amplified Blocks**]
:::

**I. Blocks of the Amplified Map**

The trace is complex linear in $M$, so the displayed formula defines a complex-linear map. Complete positivity tests the map with an arbitrary finite reference (**Transition Support** <Ref id="17.2.1" label="§17.2.1" />). Fix such a reference $F$ and let $M\succeq0$ act on $F\otimes\mathbb C^G$ with reference blocks $M_{ab}$. For output labels $u,v$,

$$
\begin{aligned}
[(\mathrm{id}_F\otimes\Phi_E)(M)]_{(a,u),(b,v)}
&=[\Phi_E(M_{ab})]_{uv}\\
&=\delta_{uv}\operatorname{Tr}(M_{ab}E_u).
\end{aligned}
$$

Ordering coordinates by output first therefore yields a direct sum of reference matrices $C_y$ with $(C_y)_{ab}=\operatorname{Tr}(M_{ab}E_y)$.

**II. Positivity of the Reference Matrices**

For each $y$, positivity yields a spectral decomposition $E_y=\sum_k\lambda_k\lvert v_k\rangle\langle v_k\rvert$ with $\lambda_k\ge0$. Let $V_k$ denote the map $\lvert a\rangle\mapsto\lvert a\rangle\otimes\lvert v_k\rangle$ for this output. Then

$$
\begin{aligned}
(C_y)_{ab}
&=\sum_k\lambda_k\operatorname{Tr}(M_{ab}\lvert v_k\rangle\langle v_k\rvert)\\
&=\sum_k\lambda_k\langle v_k\rvert M_{ab}\lvert v_k\rangle
=\sum_k\lambda_k(V_k^\dagger M V_k)_{ab}.
\end{aligned}
$$

For every reference vector $\lvert r\rangle$,

$$
\langle r\rvert C_y\lvert r\rangle
=\sum_k\lambda_k\langle r\rvert V_k^\dagger M V_k\lvert r\rangle\ge0 .
$$

The direct sum is positive for every finite $F$, establishing complete positivity.

**III. Trace Preservation**

For any input operator $M$, completeness yields

$$
\operatorname{Tr}\Phi_E(M)
=\sum_y\operatorname{Tr}(M E_y)
=\operatorname{Tr}\left(M\sum_y E_y\right)
=\operatorname{Tr}M .
$$

**IV. Recovery of the Prescribed Effects**

The $(i,j)$ entry of the output effect is obtained from the reversed matrix unit $U_{ji}$ (**Output Measurement** <Ref id="17.2.3" label="§17.2.3" />). Substitution yields

$$
\begin{aligned}
[\Phi_E^\ast(\lvert y\rangle\langle y\rvert)]_{ij}
&=[\Phi_E(U_{ji})]_{yy}
=\operatorname{Tr}(U_{ji}E_y)\\
&=\sum_k\delta_{kj}(E_y)_{ik}=(E_y)_{ij}.
\end{aligned}
$$

All effect entries agree. Taking $j=i$ yields $[\Phi_E(U_{ii})]_{yy}=(E_y)_{ii}=P_{iy}$, which establishes calibration.

Q.E.D.

### 17.2.7.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.2.7.2}

:::note[**Lean 4 Encoding of Channel Realization via Measure-and-Prepare Schur Positivity**]
:::

Type-theoretic certification of the measure-and-prepare channel realization established in **Channel Realization** <Ref id="17.2.7" label="§17.2.7" /> proceeds via the following verification strategy:

1.  **Model:** The finite stochastic table $P$, completely positive trace-preserving channel structure, channel pullback effects, calibration predicate, and calibrated-measurement structure from **Transition Support** <Ref id="17.2.1" label="§17.2.1" />.
2.  **Certified Claims:** The certified lemma defines the linear measure-and-prepare map $M \mapsto \operatorname{diag}_y(\operatorname{Tr}(M E_y))$, proves complete positivity for all finite amplifications via Hadamard-product positivity and selector compression, proves trace preservation from $\sum_y E_y = I$, packages the map as a quantum channel whose pullback effects recover $E$ identically, and concludes that every calibrated measurement is realized by a calibrated channel.
3.  **Scope Boundary:** The channel construction and realization theorem require finite index types $G$ and $Y$ with decidable equality on both $G$ and $Y$ (while the bare linear map omits finiteness of $Y$). The realized channel outputs only diagonal matrices in the $Y$ basis and does not classify non-entanglement-breaking channels or isometric dilations sharing the same effects. Infinite-dimensional instruments and multi-step composition lie outside this certificate.

```lean
module

public import QBDMathlib.Ch17.PopulationDefs
public import Mathlib.Analysis.Matrix.Order

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix
open scoped ComplexOrder
noncomputable section

variable {G Y : Type*} [Fintype G] [Fintype Y] [DecidableEq G]

variable [DecidableEq Y]

def measurePrepare (E : Y → Op G) : Op G →ₗ[ℂ] Op Y where
  toFun M := diagonal fun y => (M * E y).trace
  map_add' A B := by
    ext i j
    by_cases h : i = j <;> simp [add_mul, h]
  map_smul' c A := by
    ext i j
    simp [diagonal_apply]

theorem measure_prepare_cp {E : Y → Op G} (h : ∀ y, (E y).PosSemidef)
    (n : ℕ) (M : Op (Fin n × G)) (hm : M.PosSemidef) :
    (amplify (measurePrepare E) n M).PosSemidef := by
  -- The Schur product weights each input block by the transposed effect.
  -- Compress by the output selector to sum its entries, giving trace(M_ab E_y).
  let B (y : Y) : Matrix (Fin n × G) (Fin n × Y) ℂ :=
    fun a b => if a.1 = b.1 ∧ b.2 = y then 1 else 0
  let A (y : Y) := M.hadamard ((E y)ᵀ.submatrix Prod.snd Prod.snd)
  have hp (y : Y) : (A y).PosSemidef :=
    hm.hadamard ((h y).transpose.submatrix Prod.snd)
  suffices he : amplify (measurePrepare E) n M = ∑ y, (B y)ᴴ * A y * B y by
    rw [he]
    exact posSemidef_sum _ fun y _ => (hp y).conjTranspose_mul_mul_same _
  ext ⟨a,u⟩ ⟨b,v⟩
  rw [Matrix.sum_apply]
  have term (y : Y) : ((B y)ᴴ * A y * B y) (a,u) (b,v) =
      if v = y then if u = y then
        ((M.submatrix (Prod.mk a) (Prod.mk b)) * E y).trace else 0 else 0 := by
    simp only [Matrix.mul_apply, Matrix.conjTranspose_apply]
    by_cases hv : v = y <;> by_cases hu : u = y <;>
      simp [Matrix.mul_apply, Fintype.sum_prod_type, B, A, hadamard_apply, hv, hu, trace]
    rw [Finset.sum_comm]
  simp_rw [term]
  simp [amplify, measurePrepare, diagonal_apply]
  split <;> simp_all

theorem measure_prepare_tp {E : Y → Op G} (h : ∑ y, E y = 1)
    (M : Op G) : (measurePrepare E M).trace = M.trace := by
  change (diagonal fun y => (M * E y).trace).trace = _
  rw [trace_diagonal, ← trace_sum, ← Matrix.mul_sum, h, Matrix.mul_one]

def measurementChannel {P : Table G Y} {E : Y → Op G} (h : IsMeasurement P E) :
    Channel G Y where
  map := measurePrepare E
  cp := measure_prepare_cp h.positive
  tp := measure_prepare_tp h.complete

theorem measurement_effect {P : Table G Y} {E : Y → Op G} (h : IsMeasurement P E) :
    channelEffect (measurementChannel h) = E := by
  funext y
  ext i j
  simp [channelEffect, measurementChannel, measurePrepare, trace_single_mul]

theorem realize_measurement {P : Table G Y} {E : Y → Op G} (h : IsMeasurement P E) :
    ∃ Φ : Channel G Y, Calibrated P Φ ∧ channelEffect Φ = E := by
  refine ⟨measurementChannel h, ?_, measurement_effect h⟩
  intro i y
  change channelEffect (measurementChannel h) y i i = _
  rw [measurement_effect, h.calibrated]

end
end QBDMathlib.Ch17
```

**Verification Summary:**

Every finite calibrated measurement can be realized by an explicit measure-and-prepare quantum channel that is completely positive, trace preserving, and recovers the exact effect family on pullback. The construction outputs only classical diagonal states in the output basis and does not describe coherent channels with the same output statistics. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Channel Realization** <Ref id="17.2.7" label="§17.2.7" />.

### 17.2.7.3 Commentary: Physical Realization of the Effects {#17.2.7.3}

:::info[**From a Positive Measurement to a Channel with the Same Table**]
:::

A measurement followed by preparation of a basis state already realizes every admissible family of output effects. The channel $\Phi_E(M) = \sum_y \operatorname{Tr}(M E_y)\lvert y\rangle\langle y\rvert$ writes only the outcome label into the output register. Its output is always diagonal, even when its outcome probabilities depend on the relative phase of the input. A classical output record can thus carry evidence of interference in the preparation.

Because every calibrated measurement lifts to a legitimate physical quantum channel without extra structural constraints, any nonuniqueness among the effects $E_y$ immediately yields distinct calibrated channels on the same label spaces. Freedom in the off-diagonal blocks of $E_y$ therefore reflects a real physical ambiguity among channels compatible with the same transition table, rather than an artifact of working with abstract dual measurement operators in the Heisenberg picture.

---

### 17.2.8 Lemma: Perturbation Detection {#17.2.8}

:::info[**Expectation Shift due to Interference on an Equal Superposition**]
:::

For any finite stochastic table $P$, distinct inputs $i,j$, distinct outputs $y,w$ and real $t$, let

$$
\begin{aligned}
\lvert+\rangle&=\frac{\lvert i\rangle+\lvert j\rangle}{\sqrt2},
\qquad \rho_{ij}=\lvert+\rangle\langle+\rvert,\\
D_z&=\operatorname{diag}(P_{\cdot z}),\qquad
X_{ij}=\lvert i\rangle\langle j\rvert+\lvert j\rangle\langle i\rvert,\\
E_z(t)&=D_z+t(\delta_{zy}-\delta_{zw})X_{ij}.
\end{aligned}
$$

Then the expectation on the density operator $\rho_{ij}$ satisfies

$$
\operatorname{Tr}(\rho_{ij}E_y(t))
=\operatorname{Tr}(\rho_{ij}D_y)+t .
$$

### 17.2.8.1 Proof: Perturbation Detection {#17.2.8.1}

:::tip[**Shift by Evaluation of the Exchange Operator on a Symmetric Unit Vector**]
:::

**I. Normalization of the Positive Superposition**

The two input basis vectors are orthogonal (**Transition Support** <Ref id="17.2.1" label="§17.2.1" />). Since $i\ne j$,

$$
\langle+\mid+\rangle
=\tfrac12(1+\delta_{ij}+\delta_{ji}+1)=1.
$$

Thus $\operatorname{Tr}\rho_{ij}=\langle+\mid+\rangle=1$ and $\langle v\rvert\rho_{ij}\lvert v\rangle=|\langle+\mid v\rangle|^2\ge0$ for every $\lvert v\rangle$.

**II. Exchange and Diagonal Expectations**

The exchange interchanges the two selected basis vectors (**Paired Effect Perturbation** <Ref id="17.2.6" label="§17.2.6" />). Acting on their sum yields

$$
X_{ij}\lvert+\rangle
=\frac{\lvert i\rangle\langle j\mid j\rangle+
\lvert j\rangle\langle i\mid i\rangle}{\sqrt2}
=\lvert+\rangle .
$$

The corresponding traces are

$$
\begin{aligned}
\operatorname{Tr}(\rho_{ij}X_{ij})
&=\langle+\rvert X_{ij}\lvert+\rangle=1,\\
\operatorname{Tr}(\rho_{ij}D_y)
&=\langle+\rvert D_y\lvert+\rangle=\tfrac12(P_{iy}+P_{jy}).
\end{aligned}
$$

**III. Shift at the Selected Output**

Since $y\ne w$, the coefficient at $z=y$ is $t(1-0)=t$. For every real $t$, linearity yields

$$
\begin{aligned}
\operatorname{Tr}(\rho_{ij}E_y(t))
&=\operatorname{Tr}(\rho_{ij}D_y)+t\operatorname{Tr}(\rho_{ij}X_{ij})\\
&=\tfrac12(P_{iy}+P_{jy})+t .
\end{aligned}
$$

The trace calculation requires no positivity of $E_y(t)$. When both outputs are shared, half the minimum of the four selected probabilities is a feasible $t>0$ (**Paired Effect Perturbation** <Ref id="17.2.6" label="§17.2.6" />). For that choice the expectation increases by a strictly positive amount.

Q.E.D.

### 17.2.8.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.2.8.2}

:::note[**Lean 4 Encoding of Perturbation Detection via Equal-Superposition Witness**]
:::

Type-theoretic certification of the coherent superposition witness established in **Perturbation Detection** <Ref id="17.2.8" label="§17.2.8" /> proceeds via the following verification strategy:

1.  **Model:** The finite stochastic table $P$, density-operator predicate, and diagonal population operator from **Transition Support** <Ref id="17.2.1" label="§17.2.1" />, the symmetric exchange and paired-perturbation operators from **Paired Effect Perturbation** <Ref id="17.2.6" label="§17.2.6" />, and the rank-one equal-superposition state $\rho_{ij} = \frac{1}{2}(\lvert i\rangle + \lvert j\rangle)(\langle i\rvert + \langle j\rvert)$.
2.  **Certified Claims:** The certified lemma proves that for distinct inputs $i\ne j$ the equal-superposition operator $\rho_{ij}$ is a valid density matrix (positive semidefinite with unit trace), that its trace against the symmetric exchange operator equals $1$, and that its trace against the $y$-th perturbed effect shifts the diagonal expectation by exactly $+t$.
3.  **Scope Boundary:** The density and exchange-trace theorems require a finite index type $G$ with decidable equality (the operator definition omits finiteness of $G$); the superposition-shift identity additionally requires a finite output type $Y$ with decidable equality on $Y$ and distinct outputs $y\ne w$, without assuming $t > 0$ or positivity of the perturbed effect. Realizing the shift through calibrated channels and assembling the full equivalence lie outside this certificate.

```lean
module

public import QBDMathlib.Ch17.L17_2_6_OppositePerturbations

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix
open scoped ComplexOrder
noncomputable section

variable {G Y : Type*} [Fintype G] [Fintype Y] [DecidableEq G]

def equalPair (i j : G) : Op G :=
  let v : G → ℂ := fun k => (if k = i then 1 else 0) + (if k = j then 1 else 0)
  (2 : ℂ)⁻¹ • vecMulVec v (star v)

theorem equal_pair_density {i j : G} (hij : i ≠ j) : IsDensity (equalPair i j) := by
  constructor
  · have h : (0 : ℂ) ≤ (2 : ℂ)⁻¹ := by simp
    exact (posSemidef_vecMulVec_self_star _).smul h
  · simp [equalPair, trace, vecMulVec, mul_add, Finset.sum_add_distrib,
      hij, Ne.symm hij]
    norm_num

theorem equal_pair_exchange {i j : G} (hij : i ≠ j) :
    (equalPair i j * exchange i j).trace = 1 := by
  rw [trace_mul_comm, exchange, add_mul, trace_add, trace_single_mul, trace_single_mul]
  norm_num [equalPair, vecMulVec, hij, Ne.symm hij]

theorem superposition_shift [DecidableEq Y] (P : Table G Y) {i j : G} {y w : Y}
    (hij : i ≠ j) (hyw : y ≠ w) (t : ℝ) :
    (equalPair i j * perturbed P i j y w t y).trace =
      (equalPair i j * populationDiagonal P y).trace + (t : ℂ) := by
  simp [perturbed, hyw, mul_add, equal_pair_exchange hij]

end
end QBDMathlib.Ch17
```

**Verification Summary:**

The equal coherent superposition of two distinct basis states is a valid density operator whose outcome probability under a paired effect perturbation shifts linearly by the perturbation strength $t$. The certified identities evaluate the algebraic trace shift on one chosen rank-one state without optimizing distinguishability over all density matrices or invoking channel realization. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Perturbation Detection** <Ref id="17.2.8" label="§17.2.8" />.

### 17.2.8.3 Commentary: Coherent Input as a Witness {#17.2.8.3}

:::info[**Separation of Channels That Agree on Basis Preparations**]
:::

Preparing the equal coherent superposition $\lvert +\rangle = (\lvert i\rangle + \lvert j\rangle)/\sqrt{2}$ exposes the hidden off-diagonal perturbation $t X_{ij}$ directly in the observable output statistics. On the pure density operator $\rho_{ij} = \lvert +\rangle\langle +\rvert$, the off-diagonal entries equal one half and pair directly with $X_{ij}$, so the perturbed effect $E_y(t)$ shifts the probability of output $y$ by exactly $+t$ relative to the diagonal reference $D_y$ while shifting output $w$ by $-t$.

Every classical basis preparation $\lvert k\rangle\langle k\rvert$ is completely blind to $t$ because it samples only the unchanged diagonal entries $P_{kz}$ of the calibrated effects. A coherent superposition across the two inputs $i$ and $j$ is therefore the concrete operational witness that separates distinct calibrated channels agreeing on the entire classical transition table whenever two distinct outputs lie in their shared support, proving that basis calibration alone fails to fix quantum output populations uniquely.

---

### 17.2.9 Proof: Population Determinacy {#17.2.9}

:::tip[**Population Prediction from Effect Completeness and Paired Perturbations**]
:::

**I. Support of a Coherent Contribution**

For a calibrated channel let $E_y=\Phi^\ast(\lvert y\rangle\langle y\rvert)$. Complete positivity, trace preservation and calibration imply $E_y\succeq0$, $\sum_yE_y=I$ and $(E_y)_{ii}=P_{iy}$ (**Output Measurement** <Ref id="17.2.3" label="§17.2.3" />). Fix $i\ne j$. Outside $S_{ij}$ one of the two diagonal entries vanishes, so positivity implies $(E_y)_{ij}=0$ (**Vanishing Off-Diagonal Entry** <Ref id="17.2.4" label="§17.2.4" />). Completeness now yields

$$
\sum_{y\in S_{ij}}(E_y)_{ij}=\sum_y(E_y)_{ij}=I_{ij}=0 .
$$

**II. Sufficiency of Single Overlap**

An empty intersection leaves no entry to determine. For a singleton the sole remaining entry equals the zero sum. Applying this argument to every pair fixes $E_y=\operatorname{diag}(P_{\cdot y})$ and hence the output for any operator (**Single Shared Output** <Ref id="17.2.5" label="§17.2.5" />),

$$
[\Phi(\rho)]_{yy}=\operatorname{Tr}(\rho E_y)
=\sum_{i,j}\rho_{ij}(E_y)_{ji}=\sum_i\rho_{ii}P_{iy}.
$$

**III. Necessity by Two Calibrated Channels**

Suppose distinct $y,w$ belong to $S_{ij}$. Let $D_z=\operatorname{diag}(P_{\cdot z})$ and $X_{ij}=\lvert i\rangle\langle j\rvert+\lvert j\rangle\langle i\rvert$. Choose

$$
t=\tfrac12\min\{\sqrt{P_{iy}P_{jy}},\sqrt{P_{iw}P_{jw}}\}>0,\qquad
E_z=D_z+t(\delta_{zy}-\delta_{zw})X_{ij}.
$$

For $z=y,w$ the changed principal block has positive diagonal and determinant $P_{iz}P_{jz}-t^2\ge 3P_{iz}P_{jz}/4$. All other coordinates remain diagonal and the perturbations cancel in the sum, establishing a second calibrated measurement (**Paired Effect Perturbation** <Ref id="17.2.6" label="§17.2.6" />).

For either family $A=D,E$, the map $\Phi_A(\rho)=\sum_z\operatorname{Tr}(\rho A_z)\lvert z\rangle\langle z\rvert$ is a calibrated channel (**Channel Realization** <Ref id="17.2.7" label="§17.2.7" />). The unit vector $\lvert+\rangle=(\lvert i\rangle+\lvert j\rangle)/\sqrt2$ detects the change (**Perturbation Detection** <Ref id="17.2.8" label="§17.2.8" />),

$$
\langle+\rvert E_y\lvert+\rangle
=\tfrac12(P_{iy}+P_{jy}+t+t)
=\langle+\rvert D_y\lvert+\rangle+t .
$$

The two channels disagree on the same pure input, proving necessity.

Q.E.D.

### 17.2.9.1 Example: One Tick and Two Ticks {#17.2.9.1}

:::tip[**One-Step and Two-Step Support on a Relative-Height Triangle**]
:::

**I. A Closed Nine-State Table**

Assume an isolated directed triangle with cyclic edge indices modulo three, heights modulo common shifts and $0<q<1$. A full triangle stays with probability $a=1-q$ or deletes each edge with probability $b=q/3$. A path missing $i$ restores it deterministically at $h_{i+2}+1$. Let $T_j$ have heights $0,1,2$ starting at edge $j$ in cyclic order. Deleting $i$ leaves the signed difference $h_{i+2}-h_{i+1}$ equal to $1$ for $i=j,j+2$ and $-2$ for $i=j+1$. Denote these paths by $A_i,B_i$, respectively.

With $h_{i+1}=0$ as shift origin, restoration yields $(2,0,1)$ or $(-1,0,-2)$ in order starting at $i$. Subtracting the minimum yields $(2,0,1)$ or $(1,2,0)$. Thus

$$
S(T_j)=\{T_j,A_j,A_{j+2},B_{j+1}\},\quad
A_i\to T_{i+1},\qquad B_i\to T_{i+2}.
$$

Write $P$ for the one-tick table and $S$ for its row support. The sequence $T_0\to A_0\to T_1\to A_1\to T_2\to A_2\to T_0$ reaches all three triangles. Their deletions also reach all three $B$ labels. Distinct triangle rows share just one $A$ label and path rows are deterministic. A complete fine calibration therefore forces one-step populations (**Population Determinacy** <Ref id="17.2.2" label="§17.2.2" />).

**II. Calibration after Two Steps**

Set $q=1/2$, so $a=1/2$ and $b=1/6$. The rows of $T_0,T_1$ share only $A_0$ at one tick. After two ticks both can also reach $T_1$. The following entries of $P^2$ sum the probabilities of the corresponding paths.

| Input | Output $A_0$ | Output $T_1$ |
| --- | --- | --- |
| $T_0$ | $ab=1/12$ | $b=1/6$ |
| $T_1$ | $ab=1/12$ | $a^2+2b=7/12$ |

The $A_0$ entries require retention followed by deletion. From $T_0$ the route to $T_1$ passes through $A_0$. From $T_1$ the three routes are two retentions, restoration through $A_0$ and restoration through $B_2$.

**III. Two Calibrations with Different Predictions**

Start with diagonal effects for $P^2$. In the $T_0,T_1$ block add $1/24$ to both off-diagonal entries of the $A_0$ effect and subtract it from both off-diagonal entries of the $T_1$ effect. The changes cancel in the sum. The two block determinants are $(1/12)^2-(1/24)^2$ and $(1/6)(7/12)-(1/24)^2$, both positive (**Paired Effect Perturbation** <Ref id="17.2.6" label="§17.2.6" />).

For the equal superposition of $T_0,T_1$ the two-step calibration alone now permits

$$
\Pr(A_0)=\tfrac12(\tfrac1{12}+\tfrac1{12})+\tfrac1{24}=\tfrac18 .
$$

Two separately calibrated memoryless steps instead force the diagonal prediction $1/12$. All fine basis tests of $P^2$ agree.

**IV. Losing Fine Resolution**

Merging the distinct exits $B_1,B_2$ into a common sink adds a second shared output beside $A_0$ already at one step. Fine input resolution also matters. If a two-dimensional label is tested only on $\lvert0\rangle$, a constant output zero and a computational basis measurement agree there but assign probabilities zero and one to output one on $\lvert1\rangle$.

### 17.2.9.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.2.9.2}

:::note[**Lean 4 Encoding of Population Determinacy via Support Overlap Dichotomy**]
:::

Type-theoretic certification of the exact equivalence between population determinacy and single support overlap established in **Population Determinacy** <Ref id="17.2.2" label="§17.2.2" /> proceeds via the following verification strategy:

1.  **Model:** The finite stochastic table $P$, calibrated channels, density operators, population-determinacy predicate, and single-overlap condition from **Transition Support** <Ref id="17.2.1" label="§17.2.1" />, combined with the diagonal rigidity, paired perturbation, measure-and-prepare realization, and equal-superposition witness of the preceding lemmas.
2.  **Certified Claims:** The certified theorem first constructs an explicit separating witness whenever distinct inputs $i\ne j$ share two distinct positive-probability outputs $y\ne w$ (producing two calibrated channels that disagree on the $y$-population of the equal superposition $\rho_{ij}$) and then establishes the full biconditional that a transition table $P$ is population determined if and only if it satisfies the single-overlap condition.
3.  **Scope Boundary:** Both exported theorems require finite index types $G$ and $Y$ with decidable equality on $G$ (decidable equality on $Y$ is supplied classically inside the proof). The equivalence concerns only single-step output populations on the fine basis $Y$ across all calibrated channels without fixing a dilation, and does not characterize output coherences, coarse-grained output groups, or multi-step iteration. Infinite state spaces and approximate calibration errors lie outside this certificate.

```lean
module

public import QBDMathlib.Ch17.L17_2_5_SingleOverlap
public import QBDMathlib.Ch17.L17_2_7_MeasurePrepare
public import QBDMathlib.Ch17.L17_2_8_Superposition

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix
open scoped ComplexOrder
noncomputable section

variable {G Y : Type*} [Fintype G] [Fintype Y] [DecidableEq G]

theorem two_shared_witness {P : Table G Y} {i j : G} {y w : Y}
    (hij : i ≠ j) (hyw : y ≠ w) (hy : Shared P i j y) (hw : Shared P i j w) :
    ∃ Φ Ψ : Channel G Y, Calibrated P Φ ∧ Calibrated P Ψ ∧
      IsDensity (equalPair i j) ∧ Φ.map (equalPair i j) y y ≠ Ψ.map (equalPair i j) y y := by
  classical
  obtain ⟨t, ht, h⟩ := opposite_perturbations hij hyw hy hw
  obtain ⟨Φ, hΦ, eΦ⟩ := realize_measurement h
  obtain ⟨Ψ, hΨ, eΨ⟩ := realize_measurement (diagonal_measurement P)
  refine ⟨Φ, Ψ, hΦ, hΨ, equal_pair_density hij, ?_⟩
  rw [channel_population, channel_population, eΦ, eΨ, superposition_shift P hij hyw]
  simp [ht.ne']

theorem population_determinacy (P : Table G Y) :
    PopulationDetermined P ↔ SingleOverlap P := by
  constructor
  · intro h i j hij y w hy hw
    by_contra hyw
    obtain ⟨Φ, Ψ, hΦ, hΨ, hρ, hn⟩ := two_shared_witness hij hyw hy hw
    exact hn (h Φ Ψ hΦ hΨ _ hρ y)
  · intro hs Φ Ψ hΦ hΨ ρ _ y
    rw [forced_population hΦ hs, forced_population hΨ hs]

end
end QBDMathlib.Ch17
```

**Verification Summary:**

A finite stochastic transition table uniquely determines output populations for every input density operator across all calibrated quantum channels if and only if no two distinct inputs share more than one positive-probability output. This dichotomy applies to fine-grained single-step populations without governing output coherences or repeated grouped evolution. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Population Determinacy** <Ref id="17.2.2" label="§17.2.2" />.

---

### 17.2.Z Implications and Synthesis {#17.2.Z}

:::note[**Population Determinacy and Its Scope**]
:::

All completely positive trace-preserving channels calibrated to a finite stochastic table $P$ produce identical output populations on every input density if and only if every pair of distinct rows shares at most one strictly positive column (**Population Determinacy** <Ref id="17.2.2" label="§17.2.2" />). Whenever that support condition holds, every pulled-back output effect is strictly diagonal (**Single Shared Output** <Ref id="17.2.5" label="§17.2.5" />), and the output diagonals obey the linear law $\operatorname{diag}(\Phi(\rho)) = \operatorname{diag}(\rho)P$ for every input state.

When two distinct rows share at least two positive columns, sufficiently small opposite off-diagonal perturbations on the corresponding diagonal effects preserve positivity, completeness and every basis-state calibration (**Paired Effect Perturbation** <Ref id="17.2.6" label="§17.2.6" />). Realizing those perturbed effects as a calibrated channel produces two valid channels with identical basis probabilities whose output populations disagree on the equal superposition of the two selected inputs (**Perturbation Detection** <Ref id="17.2.8" label="§17.2.8" />).

The nine-state relative-height example illustrates the sharp boundary of this one-tick criterion. Two successive channels each calibrated to a determinate table $P$ propagate populations by $P^2$. A channel calibrated only to $P^2$ need not admit that factorization. The example gives two shared columns in $P^2$, allowing interference under this weaker calibration. In addition, **Population Determinacy** <Ref id="17.2.2" label="§17.2.2" /> assumes one orthonormal basis vector per fine label; testing a single preparation inside a multidimensional sector is not enough to fix the block effects.

Single-tick determinacy controls fine basis populations across one step. What survives when an observer groups fine snapshots into coarse macro-labels and repeats memoryless calibrated channels across many ticks?

---

## 17.3 Grouped and Repeated Predictions {#17.3}

A boundary observer rarely resolves every microscopic snapshot label; instead, measurements group fine labels into coarse classes through a partition map $g: G \to B$ and aggregation matrix $\Pi$. Suppose the microscopic channels applied at each tick are memoryless and calibrated to the fine stochastic table $P$. When do all such channels propagate the grouped input weights $m(\rho) = \operatorname{diag}(\rho)\Pi$ by a single coarse stochastic law $m(\rho)\bar P^n$ at every tick $n \ge 0$?

Coarse-graining changes the problem in two opposite directions at once. Merging two fine output states that belonged to the same shared overlap can actually eliminate coherent ambiguity if both land in the same output group, so grouped determinacy is weaker on outputs than fine determinacy. At the same time, predicting the next grouped distribution from grouped input weights alone requires every fine state inside an input group to send the same total probability into each output group, or else changing weights within one input group shifts the coarse prediction.

We prove exact necessary and sufficient conditions for multi-tick grouped population closure under memoryless fine calibration. All calibrated channel sequences follow a common coarse Markov law $\bar P^n$ if and only if distinct fine rows have all their shared positive columns inside at most one output group and $P\Pi = \Pi\bar P$ holds with equal group sums across each input fiber. Comparing a fixed initial memory clock with uniform calibration across all memory states shows how memory correlations and intermediate measurements sit outside the memoryless rule.

---

### 17.3.1 Definition: Grouped Populations {#17.3.1}

:::tip[**Grouped Populations via Input and Output Partitions**]
:::

**Grouped populations** are the sums of fine basis probabilities over the fibers of a label map $g:G\to B$. The same map groups inputs and outputs of a stochastic table $P$ on $G$. With row vectors for populations, define the aggregation matrix $\Pi$, grouped state weights $m$ and grouped output rows $R$ by

$$
\Pi_{ib}=\mathbf 1_{\{g(i)=b\}},\qquad
m_b(\rho)=\sum_{i:g(i)=b}\rho_{ii},\qquad
R_{ib}=(P\Pi)_{ib}=\sum_{y:g(y)=b}P_{iy}.
$$

Calibration fixes every fine entry $P_{iy}$. A grouped output test alone fixes only $R_{ib}$. Two distinct tests on the fine table concern shared outputs of different inputs and equality of grouped rows within an input group,

$$
\begin{aligned}
i\ne j &\ \Longrightarrow\ |g(S_i\cap S_j)|\le 1,\\
g(i)=g(j)&\ \Longrightarrow\ R_{i\cdot}=R_{j\cdot}.
\end{aligned}
$$

A candidate grouped transition table $\bar P$ is stochastic on $B$. The factorization condition is $P\Pi=\Pi\bar P$. Only rows indexed by $g(G)$ enter this condition. Unused labels may carry self-loops.

One-step agreement means that $m(\rho)=m(\sigma)$ implies $m(\Phi(\rho))=m(\Psi(\sigma))$ for every pair of densities and every pair of channels calibrated to $P$. Grouped prediction requires one $\bar P$ for all initial densities and all finite sequences of memoryless steps,

$$
m\bigl((\Phi_n\circ\cdots\circ\Phi_1)(\rho)\bigr)
=m(\rho)\bar P^{\,n}.
$$

Each step may use a different calibrated channel. The prediction uses only the initial grouped weights and inserts no intermediate measurements.

**Lean 4 (`QBDMathlib.Ch17.GroupedPopulationDefs`):**

```lean
def groupMass (g : G → B) (ρ : Op G) (b : B) : ℂ :=
  ∑ y with g y = b, ρ y y

def groupRow (P : Table G G) (g : G → B) (i : G) (b : B) : ℝ :=
  ∑ y with g y = b, P.p i y

def GroupOverlap (P : Table G G) (g : G → B) : Prop :=
  ∀ i j, i ≠ j → ∀ y w, Shared P i j y → Shared P i j w → g y = g w

def EqualGroupRows (P : Table G G) (g : G → B) : Prop :=
  ∀ i j, g i = g j → groupRow P g i = groupRow P g j

def aggregation (g : G → B) : Matrix G B ℝ :=
  Matrix.of fun i b => if g i = b then 1 else 0

def groupKernel (Q : Table B B) : Matrix B B ℂ :=
  Matrix.of fun a b => (Q.p a b : ℂ)

abbrev TestedStep (P : Table G G) := {Φ : Channel G G // Calibrated P Φ}

def evolve {P : Table G G} (xs : List (TestedStep P)) (ρ : Op G) : Op G :=
  xs.foldl (fun σ Φ => Φ.val.map σ) ρ

def GroupPrediction (P : Table G G) (g : G → B) : Prop :=
  ∃ Q : Table B B, ∀ xs : List (TestedStep P), ∀ ρ, IsDensity ρ →
    groupMass g (evolve xs ρ) = groupMass g ρ ᵥ* (groupKernel Q ^ xs.length)

def GroupAgreement (P : Table G G) (g : G → B) : Prop :=
  ∀ Φ Ψ : Channel G G, Calibrated P Φ → Calibrated P Ψ →
    ∀ ρ σ, IsDensity ρ → IsDensity σ → groupMass g ρ = groupMass g σ →
      groupMass g (Φ.map ρ) = groupMass g (Ψ.map σ)
```

### 17.3.1.1 Commentary: Scope of Grouped Populations {#17.3.1.1}

:::info[**Physical Meaning of Grouped Populations through Input and Output Partitions**]
:::

Grouped populations test when a coarse-grained label partition $g: G \to B$ admits autonomous Markov prediction across quantum channels whose calibration remains fixed at the fine level $P_{iy}$. Calibration still constrains every fine basis transition on $G$, whereas the observer tracks only the summed group weights $m_b(\rho) = \sum_{i: g(i) = b} \rho_{ii}$ across arbitrary finite sequences of memoryless calibrated steps without inserting intermediate measurements or resetting coherences between ticks.

Coarse-graining in a quantum setting splits multi-step predictability into two independent structural questions. First, the overlap bound $|g(S_i \cap S_j)| \le 1$ governs whether off-diagonal input coherences can shift probability across different output groups. Second, equality of the grouped rows $R_{i\cdot} = R_{j\cdot}$ within each fiber of $g$ governs whether fine-grained population details inside an input group leak into subsequent coarse distributions across repeated memoryless update steps.

---

### 17.3.2 Theorem: Grouped Population Closure {#17.3.2}

:::info[**Grouped Prediction through Shared Outputs and Equal Group Sums**]
:::

Let $P$ be a stochastic table on finite fine labels $G$, $g:G\to B$ any map to finite groups, $S_i=\{y:P_{iy}>0\}$, $\Pi_{ib}=\mathbf1_{\{g(i)=b\}}$ and $m(\rho)=\operatorname{diag}(\rho)\Pi$ (**Grouped Populations** <Ref id="17.3.1" label="§17.3.1" />).

Then there exists a stochastic $\bar P$ on $B$ such that every input density and every finite sequence of memoryless channels calibrated to all fine entries of $P$ satisfy

$$
m((\Phi_n\circ\cdots\circ\Phi_1)(\rho))=m(\rho)\bar P^n\qquad(n\ge0)
$$

if and only if $|g(S_i\cap S_j)|\le1$ for $i\ne j$ and $P\Pi$ has equal rows within each fiber of $g$.

Moreover, the admissible grouped tables are precisely the stochastic solutions of $P\Pi=\Pi\bar P$ when the overlap condition holds.

### 17.3.2.1 Commentary: Argument Outline {#17.3.2.1}

:::tip[**Structure of the Grouped Population Closure Argument via Support and Row Sums**]
:::

The proof proceeds by construction, deriving grouped single-overlap and fiber-constant row-sum conditions from one-step determinacy before assembling the coarse transition matrix and iterating grouped effects across arbitrary memoryless steps.

```text
• 17.3.2 Theorem Grouped Population Closure  [by construction]
│
├── 17.3.3 Lemma: Grouped Diagonality
│   ├── 17.3.3.1 Proof: Grouped Diagonality
│   ├── 17.3.3.2 Validation: Lean 4 and Mathlib
│   └── 17.3.3.3 Commentary: Cancellation after Grouping
│
├── 17.3.4 Lemma: Grouped Ambiguity
│   ├── 17.3.4.1 Proof: Grouped Ambiguity
│   ├── 17.3.4.2 Validation: Lean 4 and Mathlib
│   └── 17.3.4.3 Commentary: Ambiguity across Output Groups
│
├── 17.3.5 Lemma: Necessary Group Sums
│   ├── 17.3.5.1 Proof: Necessary Group Sums
│   ├── 17.3.5.2 Validation: Lean 4 and Mathlib
│   └── 17.3.5.3 Commentary: Distinguishability within a Group
│
├── 17.3.6 Lemma: Grouped Factorization
│   ├── 17.3.6.1 Proof: Grouped Factorization
│   ├── 17.3.6.2 Validation: Lean 4 and Mathlib
│   └── 17.3.6.3 Commentary: Sufficiency of Grouped Data
│
├── 17.3.7 Lemma: Repeated Pullback
│   ├── 17.3.7.1 Proof: Repeated Pullback
│   ├── 17.3.7.2 Validation: Lean 4 and Mathlib
│   └── 17.3.7.3 Commentary: Repeated Use of a Grouped Table
│
└── 17.3.8 Proof: Grouped Population Closure
    ├── 17.3.8.1 Example: Memory Calibration and Repetition
    └── 17.3.8.2 Validation: Lean 4 and Mathlib
```

---

### 17.3.3 Lemma: Grouped Diagonality {#17.3.3}

:::info[**Diagonal Group Effect from Concentration of Shared Outputs in One Fiber**]
:::

Let $P$ be a stochastic table on a finite set $G$, let $g:G\to B$ be any label map and suppose the outputs shared by each pair of distinct inputs lie in at most one group,

$$
|g(S_i\cap S_j)|\le 1\quad(i\ne j),\qquad S_i=\{y:P_{iy}>0\}.
$$

Then for every channel $\Phi$ calibrated to $P$ and every complex input operator $\rho$, the grouped output satisfies

$$
m_b(\Phi(\rho))=\sum_{i\in G}\rho_{ii}R_{ib},
\qquad R_{ib}=\sum_{y:g(y)=b}P_{iy}\quad(b\in B).
$$

### 17.3.3.1 Proof: Grouped Diagonality {#17.3.3.1}

:::tip[**Removal of Mixed Entries by Summation over a Fiber**]
:::

**I. Support of a Mixed Entry**

The output effects of a calibrated channel form a positive measurement with $\sum_y E_y=I_G$ and $(E_y)_{ii}=P_{iy}$ (**Output Measurement** <Ref id="17.2.3" label="§17.2.3" />). Consider any measurement with these properties. Fix $i\ne j$. If $y\notin S_i\cap S_j$, nonnegativity of $P$ implies $P_{iy}=0$ or $P_{jy}=0$. A zero at either diagonal position forces $(E_y)_{ij}=0$ by positivity (**Vanishing Off-Diagonal Entry** <Ref id="17.2.4" label="§17.2.4" />).

**II. Sum over One Output Group**

For $b\in B$ let $F_b=\sum_{y:g(y)=b}E_y$. If the fiber contains no shared output for $i,j$, every summand in $(F_b)_{ij}$ vanishes. Otherwise choose a shared output $w$ with $g(w)=b$. The overlap hypothesis forces every shared output into this same fiber. Thus the complementary sum vanishes and

$$
\begin{aligned}
(F_b)_{ij}
&=\sum_y(E_y)_{ij}-\sum_{y:g(y)\ne b}(E_y)_{ij}\\
&=(I_G)_{ij}-0=0 .
\end{aligned}
$$

Several shared outputs may contribute individually to the first sum. Completeness cancels their combined contribution. On the diagonal the grouped row is the sum of the fine probabilities in the fiber (**Grouped Populations** <Ref id="17.3.1" label="§17.3.1" />). Hence

$$
(F_b)_{ii}=\sum_{y:g(y)=b}P_{iy}=R_{ib},
\qquad F_b=\operatorname{diag}_{i\in G}(R_{ib}).
$$

**III. Evaluation on an Arbitrary Operator**

For the channel effects, the trace pairing identifies $[\Phi(\rho)]_{yy}$ with $\operatorname{Tr}(\rho E_y)$. Summing over the fiber and expanding the trace yields

$$
\begin{aligned}
m_b(\Phi(\rho))
&=\sum_{y:g(y)=b}\operatorname{Tr}(\rho E_y)
=\operatorname{Tr}(\rho F_b)\\
&=\sum_{i,j}\rho_{ij}(F_b)_{ji}
=\sum_{i,j}\rho_{ij}\delta_{ji}R_{ib}
=\sum_i\rho_{ii}R_{ib}.
\end{aligned}
$$

The trace expansion holds for every complex $\rho$, including operators with nonzero mixed entries.

Q.E.D.

### 17.3.3.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.3.3.2}

:::note[**Lean 4 Encoding of Grouped Diagonality via Fiber-Summed Effect Cancellation**]
:::

Type-theoretic certification of the grouped-effect diagonality and classical one-step grouped populations established in **Grouped Diagonality** <Ref id="17.3.3" label="§17.3.3" /> proceeds via the following verification strategy:

1.  **Model:** The finite stochastic table $P$ on $G$, label map $g:G\to B$, grouped output rows $R_{ib} = \sum_{y:g(y)=b} P_{iy}$, grouped state weights $m_b(\rho)$, single-group overlap bound $\lvert g(S_i\cap S_j)\rvert \le 1$, calibrated measurements, and calibrated channels from **Grouped Populations** <Ref id="17.3.1" label="§17.3.1" />.
2.  **Certified Claims:** The certified lemma proves that under the grouped overlap bound the fiber-summed measurement effect $\sum_{y:g(y)=b} E_y$ is diagonal with entries $R_{ib}$, and consequently that for any calibrated channel $\Phi$ and any operator $\rho$ on $G$ the grouped output weight $m_b(\Phi(\rho))$ equals $\sum_i \rho_{ii} R_{ib}$.
3.  **Scope Boundary:** Both exported theorems require a finite fine index type $G$ and decidable equality on both $G$ and $B$, without requiring finiteness of $B$ or surjectivity of $g$. The grouped-mass identity holds for any complex matrix $\rho$ on $G$ (not restricted to density operators) and does not yet assume equal grouped rows within each input group. Reducing $\sum_i \rho_{ii} R_{ib}$ to a function of $m(\rho)$ alone and multi-step iteration lie outside this certificate.

```lean
module

public import QBDMathlib.Ch17.GroupedPopulationDefs

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix
open scoped ComplexOrder
noncomputable section

variable {G B : Type*} [Fintype G] [Fintype B] [DecidableEq G] [DecidableEq B]

omit [Fintype B] in
theorem group_cancellation {P : Table G G} {g : G → B} {E : G → Op G}
    (h : IsMeasurement P E) (hs : GroupOverlap P g) (b : B) :
    (∑ y with g y = b, E y) = diagonal fun i => (groupRow P g i b : ℂ) := by
  ext i j
  rw [Matrix.sum_apply]
  by_cases hij : i = j
  · subst j
    simp [groupRow, h.calibrated]
  rw [diagonal_apply_ne _ hij]
  by_cases hx : ∃ y, g y = b ∧ Shared P i j y
  · obtain ⟨y, hy, hp⟩ := hx
    have hc := congrArg (fun A : Op G => A i j) h.complete
    simp [Matrix.sum_apply, hij] at hc
    rw [Finset.sum_filter]
    refine Eq.trans (Finset.sum_congr rfl ?_) hc
    intro w _
    split
    · rfl
    · exact (entry_zero_of_not_shared h (fun hw => by
        exact ‹g w ≠ b› ((hs i j hij w y hw hp).trans hy))).symm
  · exact Finset.sum_eq_zero fun w hw => entry_zero_of_not_shared h
      (fun hp => hx ⟨w, (Finset.mem_filter.mp hw).2, hp⟩)

omit [Fintype B] in
theorem forced_group_mass {P : Table G G} {g : G → B} {Φ : Channel G G}
    (h : Calibrated P Φ) (hs : GroupOverlap P g) (ρ : Op G) (b : B) :
    groupMass g (Φ.map ρ) b = ∑ i, ρ i i * (groupRow P g i b : ℂ) := by
  unfold groupMass
  simp_rw [channel_population]
  rw [← Matrix.trace_sum, ← Finset.mul_sum, group_cancellation (channel_measurement h) hs]
  simp [trace]

end
end QBDMathlib.Ch17
```

**Verification Summary:**

When distinct fine inputs share positive-probability outputs only within a single output group, summing the pullback effects over each group fiber cancels every off-diagonal interference term and leaves a diagonal operator weighted by the grouped row sums. This guarantees that one-step grouped output populations depend only on the fine input diagonal, though they may still depend on how probability mass is distributed inside each input group. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Grouped Diagonality** <Ref id="17.3.3" label="§17.3.3" />.

### 17.3.3.3 Commentary: Cancellation after Grouping {#17.3.3.3}

:::info[**Loss of Fine Output Ambiguity within a Single Shared Group**]
:::

Even when two distinct fine inputs $i$ and $j$ share multiple fine outputs so that individual fine populations can remain sensitive to input coherence, coarse-graining can erase that sensitivity completely if all shared outputs fall inside a single group. Under the bound $|g(S_i \cap S_j)| \le 1$, every output group $b$ outside that lone shared group has vanishing off-diagonal coupling between $i$ and $j$ in its summed group effect $F_b = \sum_{y: g(y)=b} E_y$. Completeness across all groups then forces the remaining group effect to have zero $(i, j)$ entry as well.

Interference between the two inputs can redistribute probability among fine labels in that group without changing the total mass assigned to the group as a whole. Because that internal redistribution cancels completely upon summing over each group fiber, every grouped output weight satisfies $m_b(\Phi(\rho)) = \sum_i \rho_{ii} R_{ib}$ identically for all calibrated channels and all coherent input states.

---

### 17.3.4 Lemma: Grouped Ambiguity {#17.3.4}

:::info[**Grouped Ambiguity from Shared Outputs in Two Groups**]
:::

Suppose $P$ is a stochastic table on a finite set $G$, $g:G\to B$ is any label map and distinct inputs $i,j$ share outputs $y,w$ with $g(y)\ne g(w)$, so $P_{iy},P_{jy},P_{iw},P_{jw}>0$. Then there exist channels $\Phi,\Psi$ calibrated to $P$ whose grouped outputs differ on the same density operator,

$$
\lvert+\rangle=\frac{\lvert i\rangle+\lvert j\rangle}{\sqrt2},
\quad \rho_{ij}=\lvert+\rangle\langle+\rvert,
\qquad m_{g(y)}(\Phi(\rho_{ij}))\ne m_{g(y)}(\Psi(\rho_{ij})).
$$

### 17.3.4.1 Proof: Grouped Ambiguity {#17.3.4.1}

:::tip[**Distinguishing Two Channels by One Equal Superposition**]
:::

**I. Two Measurements with Identical Fine Calibration**

Let $D_z=\operatorname{diag}_k(P_{kz})$. The entries are nonnegative and $\sum_zD_z=\operatorname{diag}_k(\sum_zP_{kz})=I_G$. Since $g(y)\ne g(w)$ implies $y\ne w$, the two shared outputs admit opposite perturbations at a common positive scale (**Paired Effect Perturbation** <Ref id="17.2.6" label="§17.2.6" />). Explicitly, set

$$
\begin{aligned}
t&=\tfrac12\min\{P_{iy},P_{jy},P_{iw},P_{jw}\}>0,\\
X_{ij}&=\lvert i\rangle\langle j\rvert+\lvert j\rangle\langle i\rvert,\\
E_z&=D_z+t(\delta_{zy}-\delta_{zw})X_{ij}.
\end{aligned}
$$

The effects $E_z$ are positive, sum to $I_G$ and retain the diagonals of $D_z$. Both measurements admit calibrated channel realizations (**Channel Realization** <Ref id="17.2.7" label="§17.2.7" />). Choose $\Phi$ for $E$ and $\Psi$ for $D$, so that for every operator $\rho$,

$$
[\Phi(\rho)]_{zz}-[\Psi(\rho)]_{zz}
=\operatorname{Tr}\bigl(\rho(E_z-D_z)\bigr).
$$

**II. The Surviving Perturbation**

The equal superposition defines a density operator with $\operatorname{Tr}(\rho_{ij}X_{ij})=1$ (**Perturbation Detection** <Ref id="17.2.8" label="§17.2.8" />). The fiber of $g(y)$ contains $y$ and excludes $w$. Consequently

$$
\begin{aligned}
m_{g(y)}(\Phi(\rho_{ij}))-m_{g(y)}(\Psi(\rho_{ij}))
&=\sum_{z:g(z)=g(y)}\operatorname{Tr}\bigl(\rho_{ij}(E_z-D_z)\bigr)\\
&=t\sum_{z:g(z)=g(y)}(\delta_{zy}-\delta_{zw})\\
&=t(1-0)>0 .
\end{aligned}
$$

**III. Consequence for One-Step Agreement**

One-step agreement requires equal grouped outputs whenever the two input densities have equal grouped weights (**Grouped Populations** <Ref id="17.3.1" label="§17.3.1" />). Here both channels receive $\rho_{ij}$ itself, so the input weights coincide. The strict difference at $g(y)$ rules out agreement. Thus agreement forces all outputs shared by any distinct input pair to have the same label.

Q.E.D.

### 17.3.4.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.3.4.2}

:::note[**Lean 4 Encoding of Grouped Ambiguity via Cross-Group Perturbation Witness**]
:::

Type-theoretic certification of the cross-group output ambiguity and necessity of grouped overlap established in **Grouped Ambiguity** <Ref id="17.3.4" label="§17.3.4" /> proceeds via the following verification strategy:

1.  **Model:** The finite stochastic table $P$ on $G$, label map $g:G\to B$, grouped state weights $m_b$, one-step grouped agreement predicate, and grouped overlap condition from **Grouped Populations** <Ref id="17.3.1" label="§17.3.1" />, paired with the opposite-perturbation measurement, measure-and-prepare realization, and equal-superposition density from **Population Determinacy** <Ref id="17.2.2" label="§17.2.2" />.
2.  **Certified Claims:** The certified lemma proves that whenever distinct inputs $i\ne j$ share two positive-probability outputs $y, w$ landing in distinct groups $g(y)\ne g(w)$, there exist two calibrated channels $\Phi,\Psi$ whose grouped output masses at $g(y)$ disagree on the equal superposition $\rho_{ij}$; contrapositively, one-step grouped agreement forces the grouped overlap condition.
3.  **Scope Boundary:** Both exported theorems require a finite fine index type $G$ and decidable equality on $G$ and $B$, omitting finiteness of $B$ and surjectivity of $g$. The separating witness uses two calibrated channels evaluated on the same coherent input density $\rho_{ij}$ and does not address failures of equal grouped rows within an input group. Multi-step prediction and grouped matrix factorization lie outside this certificate.

```lean
module

public import QBDMathlib.Ch17.GroupedPopulationDefs

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix
open scoped ComplexOrder
noncomputable section

variable {G B : Type*} [Fintype G] [Fintype B] [DecidableEq G] [DecidableEq B]

omit [Fintype B] in
theorem group_perturbation {P : Table G G} {g : G → B} {i j y w : G}
    (hij : i ≠ j) (hd : g y ≠ g w) (hy : Shared P i j y) (hw : Shared P i j w) :
    ∃ Φ Ψ : Channel G G, Calibrated P Φ ∧ Calibrated P Ψ ∧
      IsDensity (equalPair i j) ∧
      groupMass g (Φ.map (equalPair i j)) (g y) ≠
        groupMass g (Ψ.map (equalPair i j)) (g y) := by
  have hyw : y ≠ w := fun e => hd (congrArg g e)
  obtain ⟨t, ht, h⟩ := opposite_perturbations hij hyw hy hw
  obtain ⟨Φ, hΦ, eΦ⟩ := realize_measurement h
  obtain ⟨Ψ, hΨ, eΨ⟩ := realize_measurement (diagonal_measurement P)
  refine ⟨Φ, Ψ, hΦ, hΨ, equal_pair_density hij, ?_⟩
  rw [← sub_ne_zero, groupMass, groupMass, ← Finset.sum_sub_distrib]
  rw [Finset.sum_eq_single y]
  · rw [channel_population, channel_population, eΦ, eΨ, superposition_shift P hij hyw]
    simp [ht.ne']
  · intro z hz hzy
    have hzw : z ≠ w := fun e => hd ((Finset.mem_filter.mp hz).2.symm.trans (congrArg g e))
    rw [channel_population, channel_population, eΦ, eΨ]
    simp [perturbed, hzy, hzw]
  · simp

omit [Fintype B] in
theorem agreement_overlap {P : Table G G} {g : G → B} (h : GroupAgreement P g) :
    GroupOverlap P g := by
  intro i j hij y w hy hw
  by_contra hd
  obtain ⟨Φ, Ψ, hΦ, hΨ, hρ, hn⟩ := group_perturbation hij hd hy hw
  exact hn (congrFun (h Φ Ψ hΦ hΨ _ _ hρ hρ rfl) (g y))

end
end QBDMathlib.Ch17
```

**Verification Summary:**

If two distinct fine inputs share positive-probability outputs belonging to different output groups, an opposite off-diagonal perturbation separates two calibrated channels on the grouped mass of an equal superposition. Consequently, one-step grouped agreement requires every pair of distinct inputs to share outputs in at most one output group, though this overlap condition alone does not equalize grouped transition rows within an input group. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Grouped Ambiguity** <Ref id="17.3.4" label="§17.3.4" />.

### 17.3.4.3 Commentary: Ambiguity across Output Groups {#17.3.4.3}

:::info[**Detectable Changes in Grouped Probabilities at Fixed Fine Data**]
:::

When distinct fine inputs $i$ and $j$ share two outputs $y$ and $w$ mapped to different coarse groups $g(y) \neq g(w)$, summing within output groups no longer cancels opposite off-diagonal perturbations placed on $E_y$ and $E_w$. For sufficiently small positive $t$, adding $+t X_{ij}$ to $E_y$ and $-t X_{ij}$ to $E_w$ preserves every fine basis transition probability $P_{kz}$ and maintains completeness across $Y$, while allowing a coherent input to transfer probability between the groups.

Testing both calibrated channels on the coherent superposition $\rho_{ij} = \lvert +\rangle\langle +\rvert$ therefore produces strictly different grouped probabilities $m_{g(y)}$ despite complete agreement on every entry of the fine transition table. Merging those two groups hides this particular transfer. For the fine input populations to determine every grouped output probability, the new partition must pass the same test for every pair of distinct inputs. Even the original pair may share a third output outside the merged group.

---

### 17.3.5 Lemma: Necessary Group Sums {#17.3.5}

:::info[**Equality of Grouped Rows from Agreement on Each Input Fiber**]
:::

Assume one-step agreement for a stochastic table $P$ on a finite set $G$ and an arbitrary map $g:G\to B$, so that any two channels calibrated to $P$ send densities with equal grouped weights to outputs with equal grouped weights. Then the grouped rows satisfy

$$
g(i)=g(j)\quad\Longrightarrow\quad
\sum_{y:g(y)=b}P_{iy}=\sum_{y:g(y)=b}P_{jy}
\qquad(b\in B).
$$

### 17.3.5.1 Proof: Necessary Group Sums {#17.3.5.1}

:::tip[**Basis Projections Tested through a Common Channel**]
:::

**I. Grouped Weights of Basis States**

For $k\in G$ put $\rho_k=\lvert k\rangle\langle k\rvert$. Its quadratic form at $\lvert v\rangle$ is $|\langle k\mid v\rangle|^2\ge0$ and its trace is $\sum_x\delta_{xk}=1$. Thus each $\rho_k$ is a density operator. Grouped weights sum the diagonal entries over each fiber (**Grouped Populations** <Ref id="17.3.1" label="§17.3.1" />), so

$$
m_b(\rho_k)=\sum_{x:g(x)=b}\delta_{xk}
=\mathbf 1_{\{g(k)=b\}} .
$$

If $g(i)=g(j)$, the indicators agree for every $b$, hence $m(\rho_i)=m(\rho_j)$.

**II. A Common Calibrated Channel**

The diagonal effects $D_y=\operatorname{diag}_k(P_{ky})$ are positive by nonnegativity of $P$, with

$$
\sum_y D_y=\operatorname{diag}_k\left(\sum_yP_{ky}\right)=I_G.
$$

These effects define a calibrated channel $\Phi$ with $[\Phi(\rho)]_{yy}=\operatorname{Tr}(\rho D_y)$ (**Channel Realization** <Ref id="17.2.7" label="§17.2.7" />). For each basis state the grouped output is therefore

$$
\begin{aligned}
m_b(\Phi(\rho_k))
&=\sum_{y:g(y)=b}\operatorname{Tr}(\rho_kD_y)\\
&=\sum_{y:g(y)=b}\langle k\rvert D_y\lvert k\rangle
=\sum_{y:g(y)=b}P_{ky}=R_{kb}.
\end{aligned}
$$

**III. Comparison within an Input Fiber**

Apply agreement with the same channel in both slots and the two densities $\rho_i,\rho_j$ from the first step. For every $b\in B$ this yields

$$
R_{ib}=m_b(\Phi(\rho_i))=m_b(\Phi(\rho_j))=R_{jb}.
$$

Equality in every coordinate identifies the grouped rows for all inputs in the same fiber.

Q.E.D.

### 17.3.5.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.3.5.2}

:::note[**Lean 4 Encoding of Necessary Group Sums via Basis-State Indistinguishability**]
:::

Type-theoretic certification of the equal-grouped-rows condition from one-step grouped agreement established in **Necessary Group Sums** <Ref id="17.3.5" label="§17.3.5" /> proceeds via the following verification strategy:

1.  **Model:** The finite stochastic table $P$ on $G$, label map $g:G\to B$, grouped state weights $m_b$, grouped output rows $R_{ib}$, one-step grouped agreement predicate, and equal-grouped-rows condition from **Grouped Populations** <Ref id="17.3.1" label="§17.3.1" />, together with computational basis projectors $\lvert i\rangle\langle i\rvert$.
2.  **Certified Claims:** The certified lemma evaluates the grouped mass of each basis projector $\lvert i\rangle\langle i\rvert$ as the indicator $\mathbf{1}_{\{g(i)=b\}}$, verifies that every basis projector is a valid density operator, and proves that one-step grouped agreement forces $R_{i\cdot} = R_{j\cdot}$ whenever $g(i) = g(j)$ by applying a single calibrated diagonal channel to $\lvert i\rangle\langle i\rvert$ and $\lvert j\rangle\langle j\rvert$.
3.  **Scope Boundary:** The basis-mass and row-equality exports require a finite index type $G$ and decidable equality on $G$ and $B$ without requiring finiteness of $B$ or surjectivity of $g$, while the basis-density export requires only finite decidable $G$. The proof uses only classical diagonal basis preparations and a single calibrated channel, leaving coherent superpositions and cross-channel ambiguity to **Grouped Ambiguity** <Ref id="17.3.4" label="§17.3.4" />. Constructing the factorized grouped kernel $\bar P$ lies outside this certificate.

```lean
module

public import QBDMathlib.Ch17.GroupedPopulationDefs

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix
open scoped ComplexOrder
noncomputable section

variable {G B : Type*} [Fintype G] [Fintype B] [DecidableEq G] [DecidableEq B]

omit [Fintype B] in
theorem basis_group_mass (g : G → B) (i : G) (b : B) :
    groupMass g (Matrix.single i i 1) b = if g i = b then 1 else 0 := by
  simp [groupMass, Matrix.single_apply, eq_comm (a := i)]

theorem basis_is_density (i : G) : IsDensity (Matrix.single i i 1) := by
  constructor
  · have he : (Matrix.single i i 1 : Op G) =
        diagonal (fun j => if i = j then (1 : ℂ) else 0) := by
      ext j k
      by_cases e : j = k
      · subst k
        simp [Matrix.single_apply]
      · simp [diagonal_apply_ne _ e, Matrix.single_apply]
        grind
    rw [he]
    apply PosSemidef.diagonal
    intro j
    by_cases e : i = j <;> simp [e]
  · simp [trace]

omit [Fintype B] in
theorem agreement_rows {P : Table G G} {g : G → B} (h : GroupAgreement P g) :
    EqualGroupRows P g := by
  obtain ⟨Φ, hΦ, _⟩ := realize_measurement (diagonal_measurement P)
  intro i j he
  have hm := h Φ Φ hΦ hΦ _ _ (basis_is_density i) (basis_is_density j)
    (by funext b; rw [basis_group_mass, basis_group_mass, he])
  funext b
  apply Complex.ofReal_injective
  unfold Calibrated at hΦ
  simpa [groupMass, groupRow, hΦ] using congrFun hm b

end
end QBDMathlib.Ch17
```

**Verification Summary:**

Two computational basis states in the same input group have identical initial grouped weights, so one-step grouped agreement forces their grouped output row sums to match. This test uses only classical basis preparations and does not constrain off-diagonal coherences or construct the coarse-grained transition table. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Necessary Group Sums** <Ref id="17.3.5" label="§17.3.5" />.

### 17.3.5.3 Commentary: Distinguishability within a Group {#17.3.5.3}

:::info[**Equal Grouped Inputs as a Test of Row Sums**]
:::

One-step agreement requires any two input density operators carrying identical grouped weights to yield identical grouped output weights after any calibrated channel acts. Two distinct fine basis states $\lvert i\rangle\langle i\rvert$ and $\lvert j\rangle\langle j\rvert$ belonging to the same input fiber $g(i) = g(j)$ both place probability one on that single coarse group and zero on every other group, so they are completely indistinguishable at the coarse input level.

Applying any calibrated channel to those two basis preparations produces their grouped transition rows $R_{i\cdot}$ and $R_{j\cdot}$ directly as the output group distributions. One-step agreement therefore forces $R_{ib} = R_{jb}$ for every output group $b$. Even for purely classical incoherent inputs, unequal grouped row sums inside an input fiber expose hidden fine-state distinctions at the next step and block closed coarse Markov prediction.

---

### 17.3.6 Lemma: Grouped Factorization {#17.3.6}

:::info[**Stochastic Factorization through the Aggregation Matrix**]
:::

Let $g:G\to B$ be a surjection between finite sets and let $P$ be a stochastic table on $G$ with equal grouped rows within each input fiber,

$$
g(i)=g(j)\quad\Longrightarrow\quad R_{ib}=R_{jb}\quad(b\in B),
\qquad R_{ib}=\sum_{y:g(y)=b}P_{iy}.
$$

Then there exists a stochastic table $\bar P$ on $B$ satisfying

$$
P\Pi=\Pi\bar P,\qquad \Pi_{ib}=\mathbf 1_{\{g(i)=b\}} .
$$

### 17.3.6.1 Proof: Grouped Factorization {#17.3.6.1}

:::tip[**Entrywise Intertwining by Selection of Group Representatives**]
:::

**I. Normalization of the Grouped Rows**

Each $R_{ib}$ is a sum of nonnegative probabilities over an output fiber (**Grouped Populations** <Ref id="17.3.1" label="§17.3.1" />). Each fine output $y$ contributes to exactly one group, so for every $i$,

$$
\begin{aligned}
\sum_{b\in B}R_{ib}
&=\sum_{b\in B}\sum_{y\in G}P_{iy}\mathbf 1_{\{g(y)=b\}}\\
&=\sum_{y\in G}P_{iy}\sum_{b\in B}\mathbf 1_{\{g(y)=b\}}
=\sum_{y\in G}P_{iy}=1 .
\end{aligned}
$$

**II. Choice of a Row for Each Group**

One-step agreement implies equality of grouped rows within each input fiber (**Necessary Group Sums** <Ref id="17.3.5" label="§17.3.5" />). Here that row equality is assumed directly. Surjectivity enters precisely in choosing $r(a)\in G$ with $g(r(a))=a$ for every $a\in B$. Define

$$
\bar P_{ab}=R_{r(a)b}.
$$

Each selected row is stochastic by part I. If $g(k)=a$, then $g(k)=g(r(a))$ and the row hypothesis yields $R_{kb}=R_{r(a)b}$ for every $b$. Thus the choice of representative leaves the row unchanged.

**III. Entrywise Factorization**

For any candidate table $Q$ on $B$, the two matrix products have entries

$$
\begin{aligned}
(P\Pi)_{ib}
&=\sum_{y\in G}P_{iy}\mathbf 1_{\{g(y)=b\}}=R_{ib},\\
(\Pi Q)_{ib}
&=\sum_{a\in B}\mathbf 1_{\{g(i)=a\}}Q_{ab}=Q_{g(i)b}.
\end{aligned}
$$

Hence intertwining is equivalent to $R_{ib}=Q_{g(i)b}$ for every $i,b$. Taking $a=g(i)$ in the representative construction yields $R_{ib}=R_{r(g(i))b}=\bar P_{g(i)b}$, proving $P\Pi=\Pi\bar P$.

**IV. Unused Labels**

For a map that misses labels, the construction extends separately by choosing representatives only on $g(G)$ and setting $\bar P_{ab}=\delta_{ab}$ for $a\notin g(G)$. Each added row has a single unit entry. The product $\Pi\bar P$ selects only rows indexed by $g(i)$, so the added rows preserve the factorization.

**V. Action on Grouped Weights**

Suppose in addition that distinct inputs share outputs in at most one group. For any factor $\bar P$ satisfying the matrix identity, a channel $\Phi$ calibrated to $P$ has grouped output $\sum_i\rho_{ii}R_{ib}$ at $b$ for every complex operator $\rho$ (**Grouped Diagonality** <Ref id="17.3.3" label="§17.3.3" />). Substituting the entrywise identity and collecting the input fibers yields

$$
\begin{aligned}
m_b(\Phi(\rho))
&=\sum_i\rho_{ii}\bar P_{g(i)b}\\
&=\sum_{a\in B}\left(\sum_{i:g(i)=a}\rho_{ii}\right)\bar P_{ab}\\
&=\sum_{a\in B}m_a(\rho)\bar P_{ab}
=[m(\rho)\bar P]_b .
\end{aligned}
$$

This action uses only the factorization and the overlap condition for the calibrated channel. It requires no choice of representatives.

Q.E.D.

### 17.3.6.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.3.6.2}

:::note[**Lean 4 Encoding of Grouped Factorization via Aggregation Intertwining**]
:::

Type-theoretic certification of the stochastic grouped factorization and one-step grouped pullback established in **Grouped Factorization** <Ref id="17.3.6" label="§17.3.6" /> proceeds via the following verification strategy:

1.  **Model:** The finite stochastic table $P$ on $G$, label map $g:G\to B$, aggregation matrix $\Pi$, grouped output rows $R_{ib}$, candidate grouped stochastic table $\bar P$ with complex kernel matrix, and grouped overlap and equal-row predicates from **Grouped Populations** <Ref id="17.3.1" label="§17.3.1" />.
2.  **Certified Claims:** The certified lemma proves that every grouped row sums to $1$, characterizes the matrix intertwining relation $P\Pi = \Pi\bar P$ entrywise as $R_{ib} = \bar P_{g(i),b}$, constructs a stochastic grouped table $\bar P$ satisfying $P\Pi = \Pi\bar P$ from equal grouped rows whenever $g$ is surjective, and proves that under grouped overlap and intertwining every calibrated channel satisfies the one-step pullback $m(\Phi(\rho)) = m(\rho)\bar P$ for all operators $\rho$.
3.  **Scope Boundary:** The row-normalization, intertwining, and factorization theorems require finite index types $G$ and $B$ with decidable equality on $B$ (omitting decidable equality on $G$); the one-step pullback adds decidable equality on $G$ and applies to arbitrary complex matrices $\rho$ without requiring density-operator hypotheses. The factorization construction here assumes surjectivity of $g$ to select a preimage representative for each group label; extending $\bar P$ to unused labels via self-loops is handled separately outside this module. Multi-step composition lies outside this certificate.

```lean
module

public import QBDMathlib.Ch17.L17_3_3_GroupCancellation

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix
open scoped ComplexOrder
noncomputable section

variable {G B : Type*} [Fintype G] [Fintype B] [DecidableEq G] [DecidableEq B]

omit [DecidableEq G] in
theorem group_row_normalized (P : Table G G) (g : G → B) (i : G) :
    ∑ b, groupRow P g i b = 1 := by
  simp only [groupRow, Finset.sum_filter]
  rw [Finset.sum_comm]
  simp [P.row]

omit [DecidableEq G] in
theorem group_intertwining (P : Table G G) (g : G → B) (Q : Table B B) :
    Matrix.of P.p * aggregation g = aggregation g * Matrix.of Q.p ↔
      ∀ i b, groupRow P g i b = Q.p (g i) b := by
  rw [← Matrix.ext_iff]
  simp [Matrix.mul_apply, aggregation, groupRow, Finset.sum_filter]

omit [DecidableEq G] in
theorem group_factor {P : Table G G} {g : G → B} (hg : Function.Surjective g)
    (hr : EqualGroupRows P g) :
    ∃ Q : Table B B, Matrix.of P.p * aggregation g = aggregation g * Matrix.of Q.p := by
  choose r h using hg
  let Q : Table B B := {
    p := fun a => groupRow P g (r a)
    nonneg := fun _ _ => Finset.sum_nonneg fun y _ => P.nonneg _ y
    row := fun _ => group_row_normalized P g _ }
  exact ⟨Q, (group_intertwining P g Q).2 fun i b =>
    congrFun (hr i (r (g i)) (h _).symm) b⟩

theorem grouped_pullback {P : Table G G} {g : G → B} {Q : Table B B}
    (hs : GroupOverlap P g)
    (he : Matrix.of P.p * aggregation g = aggregation g * Matrix.of Q.p)
    {Φ : Channel G G} (h : Calibrated P Φ) (ρ : Op G) :
    groupMass g (Φ.map ρ) = groupMass g ρ ᵥ* groupKernel Q := by
  funext b
  rw [forced_group_mass h hs]
  simp only [(group_intertwining P g Q).1 he, vecMul, dotProduct, groupKernel,
    Matrix.of_apply, groupMass, Finset.sum_filter, Finset.sum_mul]
  conv_rhs => rw [Finset.sum_comm]
  simp

end
end QBDMathlib.Ch17
```

**Verification Summary:**

Equal grouped rows for a surjective partition yield a stochastic coarse-grained transition table $\bar P$ satisfying $P\Pi = \Pi\bar P$, which together with the grouped overlap bound turns any calibrated channel into right multiplication by $\bar P$ on grouped weights. The factorization step certified here assumes every group label is attained by at least one fine state and covers only a single update step. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Grouped Factorization** <Ref id="17.3.6" label="§17.3.6" />.

### 17.3.6.3 Commentary: Sufficiency of Grouped Data {#17.3.6.3}

:::info[**Prediction without Access to the Input Distribution inside a Group**]
:::

When every fine input $i$ in a fiber $g^{-1}(a)$ of a surjection $g: G \to B$ shares the exact same grouped transition row $R_{i\cdot}$, the fine stochastic table factors cleanly through the aggregation matrix as $P\Pi = \Pi\bar P$ for a well-defined stochastic matrix $\bar P$ on the coarse label set $B$. Each entry $\bar P_{ab}$ is simply the common grouped probability for any representative fine state $i$ inside group $a$ to transition into output group $b$.

Physically, this matrix factorization is the classical lumpability condition that turns coarse group weights into sufficient statistics for one-step prediction. Once $P\Pi = \Pi\bar P$ holds and cross-group coherence ambiguities are ruled out, predicting the next coarse distribution requires zero access to how probability mass is distributed among the fine labels inside each input group, because every fine representative acts identically at the coarse level.

---

### 17.3.7 Lemma: Repeated Pullback {#17.3.7}

:::info[**Grouped Weights through Iteration of the Coarse Transition Law**]
:::

Suppose $g:G\to B$ is a map between finite sets, $P$ is a stochastic table on $G$, and every channel $\Phi$ calibrated to $P$ satisfies the same law for a fixed $M\in\mathbb C^{B\times B}$,

$$
m_b(\rho)=\sum_{i:g(i)=b}\rho_{ii},\qquad
m(\Phi(\rho))=m(\rho)M
\quad(\rho\in\mathbb C^{G\times G}).
$$

Then for every list of $n\ge 0$ such channels, which may vary from step to step, and every input operator $\rho$, the final row of grouped weights is

$$
m\bigl((\Phi_n\circ\cdots\circ\Phi_1)(\rho)\bigr)=m(\rho)M^n,
$$

with the empty composition equal to the identity map.

### 17.3.7.1 Proof: Repeated Pullback {#17.3.7.1}

:::tip[**Induction on Step Lists by Right Multiplication**]
:::

**I. Order of the Two Matrix Factors**

The grouped weights form a row indexed by $B$ (**Grouped Populations** <Ref id="17.3.1" label="§17.3.1" />). Suppose operator maps $F,H$ satisfy $m(F(\sigma))=m(\sigma)M$ and $m(H(\sigma))=m(\sigma)N$ for every operator $\sigma$, with $N\in\mathbb C^{B\times B}$. Applying $H$ after $F$ and exchanging the finite sums yields, for $b\in B$,

$$
\begin{aligned}
m_b(H(F(\rho)))
&=\sum_{a\in B}m_a(F(\rho))N_{ab}\\
&=\sum_{a\in B}\left(\sum_{c\in B}m_c(\rho)M_{ca}\right)N_{ab}\\
&=\sum_{c\in B}m_c(\rho)\left(\sum_{a\in B}M_{ca}N_{ab}\right)
=[m(\rho)(MN)]_b .
\end{aligned}
$$

**II. Evolution of the Empty List**

Let $F_s$ denote the operator map obtained by applying the calibrated channels in a list $s$ from left to right (**Grouped Populations** <Ref id="17.3.1" label="§17.3.1" />). For each $n\ge 0$ the induction assertion is $m(F_s(\rho))=m(\rho)M^n$ for every list of length $n$ and every operator $\rho$. The empty list leaves its input unchanged, so

$$
m(F_{[\,]}(\rho))=m(\rho)=m(\rho)I_B=m(\rho)M^0 .
$$

**III. Prepending a Tested Step**

Assume the assertion for all lists of length $n$. Every list $s'$ of length $n+1$ has a first step $\Phi$ and a tail $s$ of length $n$. The induction hypothesis applies to the operator $\Phi(\rho)$, and the one-step hypothesis applies to $\rho$. With $F=\Phi$, $H=F_s$ and $N=M^n$, the ordered product yields

$$
\begin{aligned}
m(F_{s'}(\rho))
&=m(F_s(\Phi(\rho)))\\
&=m(\Phi(\rho))M^n=(m(\rho)M)M^n\\
&=m(\rho)(M M^n)=m(\rho)M^{n+1}.
\end{aligned}
$$

**IV. Chronological Composition**

Induction covers every finite list. Since $F_{[\Phi_1,\ldots,\Phi_n]}=\Phi_n\circ\cdots\circ\Phi_1$, the grouped evolution for arbitrary $\rho$ is

$$
\boxed{m\bigl((\Phi_n\circ\cdots\circ\Phi_1)(\rho)\bigr)=m(\rho)M^n
\qquad(n\ge 0)} .
$$

Q.E.D.

### 17.3.7.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.3.7.2}

:::note[**Lean 4 Encoding of Repeated Pullback via Inductive Semigroup Action**]
:::

Type-theoretic certification of the multi-step grouped composition and iterated evolution established in **Repeated Pullback** <Ref id="17.3.7" label="§17.3.7" /> proceeds via the following verification strategy:

1.  **Model:** The finite label map $g:G\to B$, grouped state weights $m_b(\rho)$, complex grouped transition matrices $M, N$ on $B$, calibrated step subtype, and sequential evolution fold over finite step lists from **Grouped Populations** <Ref id="17.3.1" label="§17.3.1" />.
2.  **Certified Claims:** The certified lemma proves that composing two operator maps whose grouped weights transform by right multiplication by $M$ and $N$ transforms grouped weights by $M N$, and by induction on finite lists of calibrated steps proves that sequential evolution transforms grouped weights by $m(\rho) M^n$ where $n$ is the number of steps.
3.  **Scope Boundary:** The two-step composition theorem requires finite index types $G$ and $B$ with decidable equality on $B$ (omitting decidable equality on $G$) and applies to arbitrary operator maps and complex matrices $M, N$ without stochasticity or positivity; the iterated theorem adds decidable equality on $G$ and uses a fixed matrix $M$ shared across all calibrated steps in the list, without assuming $\rho$ is a density operator. Establishing the one-step pullback from calibration and support conditions lies outside this certificate.

```lean
module

public import QBDMathlib.Ch17.GroupedPopulationDefs

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix
open scoped ComplexOrder
noncomputable section

variable {G B : Type*} [Fintype G] [Fintype B] [DecidableEq G] [DecidableEq B]

omit [DecidableEq G] in
theorem group_composition {g : G → B} {F H : Op G → Op G}
    {M N : Matrix B B ℂ}
    (hf : ∀ ρ, groupMass g (F ρ) = groupMass g ρ ᵥ* M)
    (hh : ∀ ρ, groupMass g (H ρ) = groupMass g ρ ᵥ* N) (ρ : Op G) :
    groupMass g (H (F ρ)) = groupMass g ρ ᵥ* (M * N) := by
  rw [hh, hf, vecMul_vecMul]

theorem group_iteration {P : Table G G} {g : G → B} {M : Matrix B B ℂ}
    (h : ∀ Φ : TestedStep P, ∀ ρ, groupMass g (Φ.val.map ρ) = groupMass g ρ ᵥ* M)
    (xs : List (TestedStep P)) (ρ : Op G) :
    groupMass g (evolve xs ρ) = groupMass g ρ ᵥ* (M ^ xs.length) := by
  induction xs generalizing ρ with
  | nil => simp [evolve]
  | cons Φ xs ih =>
    rw [List.length_cons, pow_succ']
    exact group_composition (h Φ) ih ρ

end
end QBDMathlib.Ch17
```

**Verification Summary:**

Once every calibrated step acts on grouped weights by right multiplication by the same matrix $M$, any finite sequence of possibly distinct calibrated channels acts by $M^n$ without inserting intermediate measurements. The certificate is purely algebraic on finite step sequences and assumes the one-step grouped pullback as an input rather than deriving it from fine-grained transition data. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Repeated Pullback** <Ref id="17.3.7" label="§17.3.7" />.

### 17.3.7.3 Commentary: Repeated Use of a Grouped Table {#17.3.7.3}

:::info[**Role of Memory Calibration in Successive Predictions**]
:::

Because the single-step update law $m(\Phi(\rho)) = m(\rho) M$ holds for every complex input operator $\rho$ and every calibrated channel $\Phi$, coherences created during one step can persist in the state without affecting the grouped probabilities at the next step. Composing an arbitrary finite sequence $\Phi_n \circ \cdots \circ \Phi_1$ of calibrated channels therefore multiplies the initial grouped probability row by $M^n$ directly, even when the physical channel varies from tick to tick and no intermediate measurements dephase the state between steps.

This multi-step closure relies critically on each step acting as a fresh memoryless channel calibrated independently to $P$. A persistent environment can retain earlier history records and feed them back into later updates. If this prevents a description by successive calibrated channels on the given input space, the one-step law alone no longer guarantees the matrix-power prediction $m(\rho) M^n$.

---

### 17.3.8 Proof: Grouped Population Closure {#17.3.8}

:::tip[**One-Step Necessity and Iteration via Grouped Effects**]
:::

**I. Necessity on the First Step**

A common prediction at $n=1$ implies equal grouped outputs for equal grouped inputs. If $i,j$ share positive columns $y,w$ in different groups, opposite perturbations of size $t>0$ at these columns change the probability of $g(y)$ on $(\lvert i\rangle+\lvert j\rangle)/\sqrt2$ by $t$. The compensating term lies in $g(w)$, contradicting agreement (**Grouped Ambiguity** <Ref id="17.3.4" label="§17.3.4" />).

For $\rho_i=\lvert i\rangle\langle i\rvert$ the prediction requires

$$
R_{ib}=\sum_{y:g(y)=b}P_{iy}
=m_b(\Phi(\rho_i))=\bar P_{g(i)b}.
$$

Thus inputs in one fiber have identical group sums (**Necessary Group Sums** <Ref id="17.3.5" label="§17.3.5" />), and any predicting table satisfies the factorization.

**II. Construction on All Groups**

For each occupied group $a$ choose $i_a$ with $g(i_a)=a$ and put $\bar P_{ab}=R_{i_a b}$. Equality of the rows makes this independent of the choice. The output fibers partition $G$, so $\sum_b R_{i_a b}=\sum_yP_{i_a y}=1$. For an unused group take $\bar P_{ab}=\delta_{ab}$. This stochastic extension satisfies $P\Pi=\Pi\bar P$ (**Grouped Factorization** <Ref id="17.3.6" label="§17.3.6" />). Only occupied rows are fixed.

**III. Propagation without Intermediate Measurement**

For fixed $i\ne j$, positivity restricts the possible off-diagonal contributions to shared columns. All lie in at most one group, where they sum to zero by completeness. Grouped diagonality therefore yields (**Grouped Diagonality** <Ref id="17.3.3" label="§17.3.3" />)

$$
m_b(\Phi(\rho))=\sum_i\rho_{ii}R_{ib}
=\sum_a\left(\sum_{i:g(i)=a}\rho_{ii}\right)\bar P_{ab}.
$$

This holds on arbitrary operators. With $\rho_0=\rho$ and $\rho_{j+1}=\Phi_{j+1}(\rho_j)$, the empty sequence has weights $m(\rho)\bar P^0$. The induction step follows from successive applications of the same grouped law (**Repeated Pullback** <Ref id="17.3.7" label="§17.3.7" />)

$$
m(\rho_{j+1})=m(\rho_j)\bar P
=m(\rho)\bar P^j\bar P=m(\rho)\bar P^{j+1}.
$$

No unused group receives mass from an occupied row. This proves the asserted closure for every stochastic extension.

Q.E.D.

### 17.3.8.1 Example: Memory Calibration and Repetition {#17.3.8.1}

:::tip[**Repeated Calibration with a Hidden Clock and a Retained Memory**]
:::

**I. Fine and Grouped Tests**

Label the three closed triangles $T_j$ by cyclic shifts of the height triple $(0,1,2)$. Use indices modulo three. From $T_j$ retain the triangle with probability $a=1-q$ or take one of $A_j,A_{j+2},B_{j+1}$ with probability $b=q/3$ each. The paths $A_i,B_i$ lack edge $i$ and restore to $T_{i+1},T_{i+2}$ respectively. Group the triangles as $C$ and the two paths missing $i$ as $P_i$. In order $C,P_0,P_1,P_2$ the grouped table is

$$
\bar P=\begin{pmatrix}a&b&b&b\\1&0&0&0\\1&0&0&0\\1&0&0&0\end{pmatrix}.
$$

**II. The Cost of Grouping before Calibration**

Take $q=1/2$, so $a=1/2$ and $b=1/6$. Every triangle has the first grouped row and each path returns to a triangle. Distinct fine rows share at most one column, so the grouped law iterates (**Grouped Population Closure** <Ref id="17.3.2" label="§17.3.2" />). Let $P$ be the fine table and $\Pi$ sum columns within each output group. If calibration specifies only $R=P\Pi$ on fine basis inputs, the shared columns to test are those of $R$ itself (**Population Determinacy** <Ref id="17.2.2" label="§17.2.2" />). Two triangle inputs now share the center and every leaf. Add opposite off-diagonal terms of magnitude $t=\min(a,b)/2$ at the center and one leaf. They cancel in the sum and preserve the calibrated diagonals. The affected blocks are

$$
E_C=\begin{pmatrix}1/2&1/12\\1/12&1/2\end{pmatrix},
\qquad E_{P_0}=\begin{pmatrix}1/6&-1/12\\-1/12&1/6\end{pmatrix}.
$$

Their smallest eigenvalues are $5/12$ and $1/12$. The equal superposition gives center probability $7/12$ instead of $1/2$. Preparing one representative per output group realizes these tests on the fine space.

**III. A Fixed Initial Memory**

Start a memory bit $m$ at zero and apply the reversible rule $(i,m)\mapsto(i\oplus m,1-m)$ to a binary input $i$. The first test gives the identity table. Reusing the memory gives

$$
(0,0)\to(0,1)\to(1,0),\qquad
(1,0)\to(1,1)\to(0,0).
$$

The squared identity predicts the original bit in both cases. Testing the first step with $m=1$ exposes the flip immediately.

**IV. Uniform Calibration and a Measured History**

Return to the triangle table and allow a two-state memory. Require the fine probabilities for every initial memory vector. For the pair $T_0,T_1$ the only shared output is $A_0$. The diagonal memory blocks of its effect are both $I_2/6$ (**Hermitian Determination** <Ref id="17.1.5" label="§17.1.5" />). Every other output has a zero diagonal block on at least one of the two inputs. For example the $B_1$ effect compresses on unit memory vectors to a positive matrix satisfying

$$
0\le\det\begin{pmatrix}1/6&z\\\overline z&0\end{pmatrix}=-|z|^2.
$$

Thus only $A_0$ can carry an off-diagonal block for this pair. Completeness forces that last block to vanish too. The same single-overlap test applies to the remaining fine rows, so even correlations with the memory leave the grouped recursion intact.

Starting in $C$, an actual intermediate projective measurement of the group gives $\Pr(P_0,C)=(1/6)\cdot1=1/6$ and $\Pr(C,C)=(1/2)^2=1/4$. Adding all three restoration routes gives final center mass $1/4+3/6=3/4$. The joint probabilities refer to this measured history.

### 17.3.8.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.3.8.2}

:::note[**Lean 4 Encoding of Grouped Population Closure via Overlap and Factorization**]
:::

Type-theoretic certification of the multi-step grouped closure equivalence established in **Grouped Population Closure** <Ref id="17.3.2" label="§17.3.2" /> proceeds via the following verification strategy:

1.  **Model:** The finite stochastic table $P$ on $G$, label map $g:G\to B$, aggregation matrix $\Pi$, grouped overlap condition, equal-grouped-rows condition, one-step grouped agreement, and multi-step grouped prediction over finite sequences of calibrated channels from **Grouped Populations** <Ref id="17.3.1" label="§17.3.1" />.
2.  **Certified Claims:** The certified theorem derives one-step grouped agreement from multi-step grouped prediction, constructs multi-step grouped prediction from grouped overlap together with either a factorized stochastic table $P\Pi = \Pi\bar P$ or equal grouped rows under a surjective label map, and establishes the full biconditional equating multi-step grouped prediction both to grouped overlap plus equal grouped rows and to grouped overlap plus the existence of an intertwining stochastic table $\bar P$.
3.  **Scope Boundary:** All five exported theorems require finite index types $G$ and $B$ with decidable equality on both $G$ and $B$. The main biconditionals in this module assume surjectivity of $g:G\to B$; a companion arbitrary-label extension in `QBDMathlib.Ch17.GroupedPopulationExtension` drops surjectivity by assigning self-loops to unused labels in $B$, certifying the same two biconditionals for every map $g:G\to B$ using only standard axioms. Memoryful multi-step correlations between channels, continuous-time semigroups, and approximate lumpability lie outside this certificate.

```lean
module

public import QBDMathlib.Ch17.L17_3_4_GroupPerturbation
public import QBDMathlib.Ch17.L17_3_5_GroupRows
public import QBDMathlib.Ch17.L17_3_6_GroupFactor
public import QBDMathlib.Ch17.L17_3_7_GroupComposition

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix
open scoped ComplexOrder
noncomputable section

variable {G B : Type*} [Fintype G] [Fintype B] [DecidableEq G] [DecidableEq B]

theorem prediction_agreement {P : Table G G} {g : G → B} (h : GroupPrediction P g) :
    GroupAgreement P g := by
  obtain ⟨Q, hQ⟩ := h
  intro Φ Ψ hΦ hΨ ρ σ hρ hσ he
  have h₁ := hQ [⟨Φ, hΦ⟩] ρ hρ
  have h₂ := hQ [⟨Ψ, hΨ⟩] σ hσ
  rw [he] at h₁
  exact h₁.trans h₂.symm

theorem prediction_of_factor {P : Table G G} {g : G → B} {Q : Table B B}
    (hs : GroupOverlap P g)
    (he : Matrix.of P.p * aggregation g = aggregation g * Matrix.of Q.p) :
    GroupPrediction P g :=
  ⟨Q, fun xs ρ _ => group_iteration (fun Φ => grouped_pullback hs he Φ.property) xs ρ⟩

theorem prediction_of_rows {P : Table G G} {g : G → B} (hg : Function.Surjective g)
    (hs : GroupOverlap P g) (hr : EqualGroupRows P g) : GroupPrediction P g := by
  obtain ⟨_, he⟩ := group_factor hg hr
  exact prediction_of_factor hs he

theorem grouped_population_closure (P : Table G G) {g : G → B}
    (hg : Function.Surjective g) :
    GroupPrediction P g ↔ GroupOverlap P g ∧ EqualGroupRows P g := by
  constructor
  · intro h
    have ha := prediction_agreement h
    exact ⟨agreement_overlap ha, agreement_rows ha⟩
  · exact fun ⟨hs, hr⟩ => prediction_of_rows hg hs hr

theorem grouped_population_matrix (P : Table G G) {g : G → B}
    (hg : Function.Surjective g) :
    GroupPrediction P g ↔ GroupOverlap P g ∧
      ∃ Q : Table B B, Matrix.of P.p * aggregation g = aggregation g * Matrix.of Q.p := by
  constructor
  · intro h
    obtain ⟨hs, hr⟩ := (grouped_population_closure P hg).1 h
    exact ⟨hs, group_factor hg hr⟩
  · exact fun ⟨hs, _, he⟩ => prediction_of_factor hs he

end
end QBDMathlib.Ch17
```

**Verification Summary:**

Finite sequences of arbitrary calibrated channels admit closed multi-step grouped population prediction by powers of a single coarse-grained stochastic table if and only if distinct fine inputs share outputs in at most one output group and fine inputs in the same group have identical grouped row sums. The embedded module certifies this equivalence for surjective partitions while the companion extension removes surjectivity via self-loops on unused labels, and neither addresses correlated memory across steps or approximate closure. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Grouped Population Closure** <Ref id="17.3.2" label="§17.3.2" />.

---

### 17.3.Z Implications and Synthesis {#17.3.Z}

:::note[**Grouped Population Closure and Its Scope**]
:::

Every finite sequence of memoryless channels calibrated to all fine entries of $P$ propagates grouped weights by a common coarse law $m(\rho)\bar P^n$ if and only if distinct rows have all shared positive columns inside at most one output group and $P\Pi$ is constant on every fiber of the grouping map (**Grouped Population Closure** <Ref id="17.3.2" label="§17.3.2" />). Under the grouped single-overlap condition, each pulled-back grouped effect is strictly diagonal (**Grouped Diagonality** <Ref id="17.3.3" label="§17.3.3" />).

Both conditions carry sharp operational failures when relaxed. Two shared positive columns landing in different output groups admit a fine-calibrated perturbation that shifts a grouped output probability on a coherent superposition (**Grouped Ambiguity** <Ref id="17.3.4" label="§17.3.4" />). Unequal group sums inside one input fiber let two fine basis states with the same grouped input weight produce different grouped outputs (**Necessary Group Sums** <Ref id="17.3.5" label="§17.3.5" />). If calibration fixes only the grouped outputs for each fine input, the overlap test applies to the rows of $P\Pi$ instead. In the coarse evolution law, rows of $\bar P$ for unused input groups may be chosen freely subject to stochasticity.

The memory comparison separates memoryless reuse from correlated dynamics. A fixed initial memory clock can match a one-step table while violating multi-tick closure through hidden state correlation, whereas uniform calibration over every memory state lifts the positivity argument to diagonal blocks $P_{xy}I$. Bare composition gives final populations. The example specifies intermediate Lüders measurements to define joint histories.

Population closure determines only diagonal weights in a chosen basis, which is far weaker than predicting the evolution of arbitrary observables in an accessible algebra. When a boundary region accesses a full finite subalgebra $\mathcal M$ under continuous unitary evolution, what happens if the initial rate of a central observable is completely determined by the restricted state on $\mathcal M$?

---

## 17.4 Accessible Rates and Conservation {#17.4}

Complementary recovery gives a retained boundary region access to a finite unital $\ast$-subalgebra $\mathcal M$ whose center contains the sector projections and the diagonal entropy offset $K$. Now let the logical system evolve continuously under a fixed time-independent Hermitian Hamiltonian $H$ with unitary flow $U_t = \exp(-\mathrm i t H)$. Suppose an observer restricted to $\mathcal M$ can predict the initial rate of change of $\operatorname{Tr}(\rho U_t^\dagger K U_t)$ from the restricted state on $\mathcal M$ alone for every input density $\rho$. Can such a central observable still change in time, or does local predictability of its initial rate force $K$ to be strictly conserved?

Predicting a rate from a subalgebra imposes a tight algebraic constraint because two different global states can share the exact same expectation values on every operator in $\mathcal M$. If the instantaneous rate operator $\mathrm i[H,K]$ had any component outside $\mathcal M$, two states with identical restrictions to $\mathcal M$ could disagree on its expectation and break predictability. Yet $K$ lies in the center of $\mathcal M$, and a commutator with a central element is automatically trace-orthogonal to every element of $\mathcal M$.

We prove that those two requirements force conservation of the chosen offset. In particular, any central Hermitian observable $K$ whose initial mean rate is fixed by the restriction to $\mathcal M$ satisfies $[H,K] = 0$ and remains constant for all times. Even agreement along each pure-state orbit generated by $K$ suffices for conservation, while an explicit counterexample shows how relaxing predictability lets states with equal restrictions produce unequal rates. The same membership lemma also governs a discrete single-step channel test $\Phi^*(K) \in \mathcal M$ without conflating discrete steps, state-family derivatives and autonomous Hamiltonian rates.

---

### 17.4.1 Definition: Accessible Rate {#17.4.1}

:::tip[**Accessible Rate via Restrictions to an Observable Algebra**]
:::

An **accessible rate** is an initial mean derivative determined by the input state's restriction to a specified collection of observables. For a fixed encoder, let $\mathcal M$ be a unital complex matrix $\ast$-subalgebra on the finite logical space. Two density operators agree on $\mathcal M$ when

$$
\rho\sim_{\mathcal M}\sigma
\quad\Longleftrightarrow\quad
\operatorname{Tr}(\rho B)=\operatorname{Tr}(\sigma B)
\quad\text{for every }B\in\mathcal M .
$$

Let $K$ be a fixed Hermitian offset and $H$ a time-independent Hermitian generator. Define the evolution, the commutator observable and the initial mean derivative by

$$
\begin{aligned}
U_t&=\exp(-\mathrm{i}tH),& K(t)&=U_t^\dagger K U_t,\\
R_{H,K}&=\mathrm{i}(HK-KH),&
r_{H,K}(\rho)&=\left.\frac{\mathrm{d}}{\mathrm{d}t}
\operatorname{Tr}(\rho K(t))\right|_{t=0}.
\end{aligned}
$$

Accessibility on a state class $\mathcal C$ means

$$
\rho,\sigma\in\mathcal C,\quad \rho\sim_{\mathcal M}\sigma
\quad\Longrightarrow\quad r_{H,K}(\rho)=r_{H,K}(\sigma).
$$

The full test uses all densities. The pure-state test uses only rank-one projectors of trace one and can use any specified set of observables in place of $\mathcal M$. A central offset belongs to $\mathcal M$ and commutes with every element of it. The commutation condition alone also makes sense for an offset outside the algebra.

**Lean 4 (`QBDMathlib.Ch17.AccessibleRateDefs`):**

```lean
def RayState (ρ : Op D) : Prop :=
  ∃ x : D → ℂ, ρ = vecMulVec x (star x) ∧ ρ.trace = 1

def AgreeOn (S : Set (Op D)) (ρ σ : Op D) : Prop :=
  ∀ B ∈ S, (ρ * B).trace = (σ * B).trace

def Predicts (P : Op D → Prop) (S : Set (Op D)) (f : Op D → ℂ) : Prop :=
  ∀ ρ σ, P ρ → P σ → AgreeOn S ρ σ → f ρ = f σ

def evolution (H : Op D) (t : ℝ) := exp (t • ((-Complex.I) • H))

def evolved (H K : Op D) (t : ℝ) := (evolution H t)ᴴ * K * evolution H t

def rate (H K : Op D) := Complex.I • (H * K - K * H)

def initialMean (H K ρ : Op D) :=
  deriv (fun t : ℝ => (ρ * evolved H K t).trace) 0
```

### 17.4.1.1 Commentary: Scope of Accessible Rate {#17.4.1.1}

:::info[**Physical Meaning of Accessible Rate through Restrictions to an Observable Algebra**]
:::

An accessible rate asks whether the instantaneous drift $r_{H,K}(\rho)$ of a fixed Hermitian offset $K$ under a time-independent Hamiltonian $H$ can be predicted solely from the state's restriction to an observable algebra $\mathcal M$. Holding the encoder, the algebra $\mathcal M$, and the generator $H$ fixed, two input densities $\rho$ and $\sigma$ are indistinguishable to the observer whenever they assign the same expectation to every $B \in \mathcal M$. Accessibility demands that indistinguishable inputs yield the same initial time derivative of $\langle K(t)\rangle$.

This criterion isolates a sharp structural constraint when $K$ lies in the center of $\mathcal M$, as with a sector-indexed entropy offset. Unlike a discrete update that can change a central label predictably through an external record, continuous unitary evolution generated by a fixed $H$ ties the predictability of a central offset's rate directly to whether that offset can change at all.

---

### 17.4.2 Theorem: Predictable Central Rate {#17.4.2}

:::info[**Conservation of a Central Offset from Its Initial Mean Rate**]
:::

Let $\mathcal M$ be a unital complex matrix $\ast$-subalgebra on a finite logical space with fixed encoder, $K$ a Hermitian element of its center and $H$ a time-independent Hermitian generator with $U_t=\exp(-\mathrm i tH)$ (**Accessible Rate** <Ref id="17.4.1" label="§17.4.1" />).

Then if the initial derivative of $\operatorname{Tr}(\rho U_t^\dagger K U_t)$ agrees for every pair of densities agreeing on $\mathcal M$, the offset is conserved,

$$
[H,K]=0,\qquad U_t^\dagger K U_t=K\quad(t\in\mathbb R).
$$

Moreover, equality of the initial rates on each pure-state orbit generated by $K$ alone is sufficient for this conclusion.

### 17.4.2.1 Commentary: Argument Outline {#17.4.2.1}

:::tip[**Structure of the Predictable Central Rate Argument via Commutant Invariance and Centrality**]
:::

The proof proceeds by exclusion, identifying the initial mean derivative with the commutator rate observable, forcing its membership in the observable algebra from pure-state orbit agreement, and eliminating every nonzero component by trace orthogonality to establish conservation.

```text
• 17.4.2 Theorem Predictable Central Rate  [by exclusion]
│
├── 17.4.3 Lemma: Observable Membership
│   ├── 17.4.3.1 Proof: Observable Membership
│   ├── 17.4.3.2 Validation: Lean 4 and Mathlib
│   └── 17.4.3.3 Commentary: Information in Restricted States
│
├── 17.4.4 Lemma: Initial Mean Rate
│   ├── 17.4.4.1 Proof: Initial Mean Rate
│   ├── 17.4.4.2 Validation: Lean 4 and Mathlib
│   └── 17.4.4.3 Commentary: Instantaneous Rate
│
├── 17.4.5 Lemma: Trace Orthogonality
│   ├── 17.4.5.1 Proof: Trace Orthogonality
│   ├── 17.4.5.2 Validation: Lean 4 and Mathlib
│   └── 17.4.5.3 Commentary: Centrality and Rate Prediction
│
├── 17.4.6 Lemma: Conservation
│   ├── 17.4.6.1 Proof: Conservation
│   ├── 17.4.6.2 Validation: Lean 4 and Mathlib
│   └── 17.4.6.3 Commentary: From Commutation to Conservation
│
└── 17.4.7 Proof: Predictable Central Rate
    ├── 17.4.7.1 Example: Equal Restrictions with Unequal Rates
    └── 17.4.7.2 Validation: Lean 4 and Mathlib
```

---

### 17.4.3 Lemma: Observable Membership {#17.4.3}

:::info[**Membership of a Hermitian Observable from Pure-State Tests**]
:::

Let $\mathcal M$ be a unital complex $\ast$-subalgebra of matrices on a finite-dimensional complex Hilbert space and let $A=A^\dagger$ satisfy, for every pair of pure states $\rho,\sigma$,

$$
\left[\operatorname{Tr}(\rho B)=\operatorname{Tr}(\sigma B)
\quad\text{for all } B\in\mathcal M\right]
\ \Longrightarrow\
\operatorname{Tr}(\rho A)=\operatorname{Tr}(\sigma A).
$$

Then $A$ is an element of $\mathcal M$.

### 17.4.3.1 Proof: Observable Membership {#17.4.3.1}

:::tip[**Unitary Invariance and a Projection Defined by Trace Duality**]
:::

**I. Pure States along a Unitary Orbit**

First suppose the same implication holds with any fixed test set $S$ in place of $\mathcal M$ (**Accessible Rate** <Ref id="17.4.1" label="§17.4.1" />). For a unit vector $x$, put $\rho=xx^\dagger$. Any matrix $U$ satisfying $U^\dagger U\rho=\rho$ preserves purity under conjugation, since

$$
U\rho U^\dagger=(Ux)(Ux)^\dagger,\qquad
\operatorname{Tr}(U\rho U^\dagger)
=\operatorname{Tr}(U^\dagger U\rho)=\operatorname{Tr}(\rho)=1 .
$$

Now take $U$ unitary and commuting with every $B\in S$. Then $U^\dagger U=I$ ensures this condition, and for $B\in S$ cyclicity yields

$$
\begin{aligned}
\operatorname{Tr}(U\rho U^\dagger B)
&=\operatorname{Tr}(\rho U^\dagger B U)\\
&=\operatorname{Tr}(\rho U^\dagger U B)
=\operatorname{Tr}(\rho B).
\end{aligned}
$$

The prediction hypothesis therefore yields

$$
x^\dagger U^\dagger A Ux
=\operatorname{Tr}(U\rho U^\dagger A)
=\operatorname{Tr}(\rho A)=x^\dagger Ax .
$$

Here $A^\dagger=A$ implies $(U^\dagger A U)^\dagger=U^\dagger A U$. The two Hermitian matrices have equal real expectations on every unit vector, so $U^\dagger A U=A$ (**Hermitian Determination** <Ref id="17.1.5" label="§17.1.5" />).

**II. Hermitian Operators Commuting with the Tests**

Let $T=T^\dagger$ commute with $S$. In an orthonormal eigenbasis of $T$, the entries of $TB=BT$ satisfy $(\lambda_j-\lambda_k)B_{jk}=0$ for every $B\in S$. Thus $B_{jk}$ can be nonzero only between equal eigenvalues. For real $t$, let $U_t$ be diagonal in this basis with entries $e^{-\mathrm{i}t\lambda_j}$. These entries have modulus one, and

$$
(U_tB-BU_t)_{jk}
=(e^{-\mathrm{i}t\lambda_j}-e^{-\mathrm{i}t\lambda_k})B_{jk}=0 .
$$

Part I implies $U_t^\dagger A U_t=A$ for all $t$. Differentiating each scalar identity at zero yields

$$
e^{\mathrm{i}t(\lambda_j-\lambda_k)}A_{jk}=A_{jk}
\quad\Longrightarrow\quad
\mathrm{i}(\lambda_j-\lambda_k)A_{jk}=0 .
$$

Hence $(TA-AT)_{jk}=0$ for all $j,k$. This conclusion holds for arbitrary $S$.

**III. Passage to the Full Commutant**

Now set $S=\mathcal M$ and let $T$ be any matrix in the commutant $\mathcal M'$, the set of matrices commuting with all of $\mathcal M$. For $B\in\mathcal M$, closure under adjoints implies $B^\dagger\in\mathcal M$, so

$$
TB^\dagger=B^\dagger T
\quad\Longrightarrow\quad BT^\dagger=T^\dagger B .
$$

Consequently $T^\dagger\in\mathcal M'$. The two matrices $X=(T+T^\dagger)/2$ and $Y=(T-T^\dagger)/(2\mathrm{i})$ are Hermitian and belong to $\mathcal M'$. Part II yields

$$
TA=(X+\mathrm{i}Y)A=AX+\mathrm{i}AY=AT .
$$

**IV. Trace Projection onto the Algebra**

For $Z\in\mathcal M$ consider the linear functional $C\mapsto\operatorname{Tr}(CZ)$ on $\mathcal M$. If it vanishes, the choice $C=Z^\dagger$ yields

$$
0=\operatorname{Tr}(Z^\dagger Z)=\sum_{j,k}|Z_{jk}|^2 ,
$$

so $Z=0$. The map from $\mathcal M$ to its complex dual is injective and the two finite dimensions agree. Thus every matrix $W$ determines a unique $P(W)\in\mathcal M$ by

$$
\operatorname{Tr}(C P(W))=\operatorname{Tr}(CW)
\qquad(C\in\mathcal M).
$$

Linearity of the right side and uniqueness imply linearity of $P$. The same uniqueness yields $P(W)=W$ on $\mathcal M$, in particular $P(I)=I$. For $B,C\in\mathcal M$, closure under multiplication implies $CB\in\mathcal M$, hence

$$
\operatorname{Tr}(C P(BW))
=\operatorname{Tr}((CB)W)
=\operatorname{Tr}((CB)P(W))
=\operatorname{Tr}(C B P(W)).
$$

Since $B P(W)\in\mathcal M$, uniqueness yields $P(BW)=B P(W)$.

**V. Recovery from the Columns of the Projection**

For standard basis columns $e_j,e_k$ define the linear operator $L_{kj}x=P(xe_j^\dagger)e_k$. For every $B\in\mathcal M$,

$$
L_{kj}(Bx)=P((Bx)e_j^\dagger)e_k=B P(xe_j^\dagger)e_k=B L_{kj}x .
$$

Thus $L_{kj}\in\mathcal M'$ and part III implies $L_{kj}A=A L_{kj}$. In each column $k$ this reads

$$
P((Ax)e_j^\dagger)e_k=L_{kj}(Ax)=A L_{kj}x=A P(xe_j^\dagger)e_k .
$$

The matrices agree in every column. Taking $x=e_j$ and summing over $j$ yields

$$
P(A)=\sum_j P(Ae_je_j^\dagger)
=A\sum_j P(e_je_j^\dagger)=A P(I)=A .
$$

The range of $P$ lies in $\mathcal M$, so $A\in\mathcal M$.

**VI. Application to a Discrete Pullback**

Suppose a map $\Phi$ and a matrix $K$ satisfy $\operatorname{Tr}(\Phi(\rho)K)=\operatorname{Tr}(\rho A)$ for every operator $\rho$, with $A$ Hermitian. If the left side is determined by the restriction of densities to $\mathcal M$, then it is determined on pure states, since $xx^\dagger$ has quadratic form $|x^\dagger v|^2$ at $v$ and trace one for unit $x$. The identity transfers the pure-state test to $A$, hence $A\in\mathcal M$. Conversely, for $A\in\mathcal M$ and densities agreeing on $\mathcal M$,

$$
\operatorname{Tr}(\Phi(\rho)K)=\operatorname{Tr}(\rho A)
=\operatorname{Tr}(\sigma A)=\operatorname{Tr}(\Phi(\sigma)K).
$$

Thus membership is equivalent to prediction on all densities under the stated pullback identity.

Q.E.D.

### 17.4.3.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.4.3.2}

:::note[**Lean 4 Encoding of Observable Membership via Finite Bicommutation**]
:::

Type-theoretic certification of the algebra-membership criterion $A \in \mathcal M$ from pure-state predictability established in **Observable Membership** <Ref id="17.4.3" label="§17.4.3" /> proceeds via the following verification strategy:

1.  **Model:** The finite-dimensional operator space, rank-one pure states, state agreement, and predictability predicate from **Accessible Rate** <Ref id="17.4.1" label="§17.4.1" />, paired with a unital complex matrix $\ast$-subalgebra $\mathcal M$ and the unitary exponential evolution from **Conservation** <Ref id="17.4.6" label="§17.4.6" />.
2.  **Certified Claims:** The certified lemma establishes that a Hermitian operator $A$ whose expectation value is predicted on pure states by restriction to $\mathcal M$ must belong to $\mathcal M$, proved via finite-dimensional bicommutation, unitary conjugation of pure states, unitary orbit invariance, commutation with every Hermitian operator in the commutant, and a discrete pullback equivalence for general density operators.
3.  **Scope Boundary:** The exported theorems take a finite index type $D$ with decidable equality (dropped only for the pure-state conjugation helper), a unital $\ast$-subalgebra $\mathcal M$ (or arbitrary set $S$ for the commutant-invariance helpers), and a Hermitian operator $A$. The bicommutation step relies on finite dimensionality via trace duality; infinite-dimensional von Neumann algebras, unbounded observables, and continuous-time rate identities lie outside this finite-matrix certificate.

```lean
module

public import QBDMathlib.Ch17.L17_4_6_ExponentialConservation

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix NormedSpace
open scoped Matrix.Norms.L2Operator ComplexOrder InnerProductSpace
noncomputable section

variable {D : Type*} [Fintype D] [DecidableEq D]

variable {M : StarSubalgebra ℂ (Op D)} {A : Op D}

private theorem dual_retract {V W : Type*} [AddCommGroup V] [Module ℂ V]
    [AddCommGroup W] [Module ℂ W] [FiniteDimensional ℂ W]
    (i : W →ₗ[ℂ] V) (f : V →ₗ[ℂ] Module.Dual ℂ W) (hi : Function.Injective (f.comp i)) :
    ∃ q : V →ₗ[ℂ] W, (∀ x, f (i (q x)) = f x) ∧ ∀ y, q (i y) = y := by
  let E := LinearEquiv.ofInjectiveOfFinrankEq (f.comp i) hi Subspace.dual_finrank_eq.symm
  exact ⟨E.symm.toLinearMap.comp f, fun x => E.apply_symm_apply (f x), E.symm_apply_apply⟩

set_option maxHeartbeats 600000 in
/-- Trace duality gives a projection intertwining all left multiplications from M. -/
private theorem trace_projection (M : StarSubalgebra ℂ (Op D)) :
    ∃ P : Op D →ₗ[ℂ] Op D, (∀ X, P X ∈ M) ∧ P 1 = 1 ∧
      ∀ B ∈ M, ∀ X, P (B * X) = B * P X := by
  let F : Op D →ₗ[ℂ] Module.Dual ℂ M.toSubalgebra.toSubmodule :=
    { toFun := fun X =>
        { toFun := fun B => ((B : Op D) * X).trace
          map_add' := by intros; simp [add_mul]
          map_smul' := by intros; simp }
      map_add' := by intros; apply LinearMap.ext; intro; simp [mul_add]
      map_smul' := by intros; apply LinearMap.ext; intro; simp }
  let G := F.comp M.toSubalgebra.toSubmodule.subtype
  have hi : Function.Injective G := by
    apply (injective_iff_map_eq_zero G).2
    intro X h
    apply Subtype.ext
    apply trace_conjTranspose_mul_self_eq_zero_iff.mp
    exact DFunLike.congr_fun h ⟨(X : Op D)ᴴ, star_mem (s := M) X.property⟩
  obtain ⟨q, hq, hqi⟩ := dual_retract M.toSubalgebra.toSubmodule.subtype F hi
  let P := M.toSubalgebra.toSubmodule.subtype.comp q
  have hp (X : Op D) (B : M.toSubalgebra.toSubmodule) : ((B : Op D) * P X).trace =
      ((B : Op D) * X).trace := DFunLike.congr_fun (hq X) B
  refine ⟨P, fun X => (q X).property, ?_, ?_⟩
  · exact congrArg (fun x : M.toSubalgebra.toSubmodule => (x : Op D)) (hqi ⟨1,M.one_mem⟩)
  intro B hB X
  suffices he : q (B * X) = ⟨B * P X, M.mul_mem hB (q X).property⟩ from
    congrArg Subtype.val he
  apply hi
  apply LinearMap.ext
  intro C
  change ((C : Op D) * P (B * X)).trace = ((C : Op D) * (B * P X)).trace
  rw [hp, ← Matrix.mul_assoc, ← Matrix.mul_assoc]
  exact (hp X ⟨(C : Op D) * B, M.mul_mem C.property hB⟩).symm

/-- Column blocks of the projection lie in the commutant. -/
theorem finite_bicommutation
    (h : ∀ T : Op D, (∀ B ∈ M, Commute B T) → Commute A T) : A ∈ M := by
  obtain ⟨P, hm, ho, hp⟩ := trace_projection M
  let e (j : D) : D → ℂ := Pi.single j (1 : ℂ)
  have col (j : D) (x : D → ℂ) : P (A * vecMulVec x (e j)) = A * P (vecMulVec x (e j)) := by
    ext i k
    let L : (D → ℂ) →ₗ[ℂ] (D → ℂ) :=
      { toFun := fun y r => P (vecMulVec y (e j)) r k
        map_add' := by intros; simp [add_vecMulVec]; rfl
        map_smul' := by intros; simp [smul_vecMulVec]; rfl }
    have hc := h L.toMatrix' (by
      intro B hB
      apply Matrix.toLin'.injective
      apply LinearMap.ext
      intro y
      rw [toLin'_apply, toLin'_apply, ← mulVec_mulVec, ← mulVec_mulVec,
        LinearMap.toMatrix'_mulVec, LinearMap.toMatrix'_mulVec]
      change B *ᵥ (fun r => P (vecMulVec y (e j)) r k) =
        fun r => P (vecMulVec (B *ᵥ y) (e j)) r k
      rw [← mul_vecMulVec, hp B hB]
      rfl)
    have hx := congrArg (fun T : Op D => T *ᵥ x) hc.eq
    change (A * L.toMatrix') *ᵥ x = (L.toMatrix' * A) *ᵥ x at hx
    rw [← mulVec_mulVec, ← mulVec_mulVec, LinearMap.toMatrix'_mulVec,
      LinearMap.toMatrix'_mulVec] at hx
    rw [mul_vecMulVec]
    exact congrFun hx.symm i
  have he : ∑ j, vecMulVec (e j) (e j) = 1 := by
    ext i k
    simp [Matrix.sum_apply, vecMulVec_apply, e, Pi.single_apply, Matrix.one_apply]
  have ha := show P (A * 1) = A * P 1 by
    rw [← he, Finset.mul_sum, map_sum, map_sum, Finset.mul_sum]
    exact Finset.sum_congr rfl fun j _ => col j _
  rw [ho, mul_one] at ha
  exact ha ▸ hm A

omit [DecidableEq D] in
theorem ray_conjugate {ρ U : Op D} (h : RayState ρ) (hu : Uᴴ * U * ρ = ρ) :
    RayState (U * ρ * Uᴴ) := by
  obtain ⟨x, rfl, ht⟩ := h
  refine ⟨U *ᵥ x, ?_, ?_⟩
  · rw [mul_vecMulVec, vecMulVec_mul, star_mulVec]
  · rw [trace_mul_cycle, hu, ht]

theorem orbit_invariance (ha : A.IsHermitian) {U : Op D}
    (p : ∀ ρ, RayState ρ → (U * ρ * Uᴴ * A).trace = (ρ * A).trace) :
    Uᴴ * A * U = A := by
  have tr (ρ B : Op D) :
      (U * ρ * Uᴴ * B).trace = (ρ * (Uᴴ * B * U)).trace := by
    simp only [Matrix.mul_assoc]
    rw [trace_mul_comm U]
    simp only [Matrix.mul_assoc]
  have hcon : (Uᴴ * A * U).IsHermitian := by
    rw [IsHermitian, conjTranspose_mul, conjTranspose_mul, conjTranspose_conjTranspose,
      ha.eq, Matrix.mul_assoc]
  apply hermitian_determination hcon ha
  intro x hx
  let ρ := vecMulVec x.ofLp (star x.ofLp)
  have hr : RayState ρ := by
    refine ⟨_, rfl, ?_⟩
    unfold ρ
    rw [trace_vecMulVec, ← EuclideanSpace.inner_eq_star_dotProduct,
      inner_self_eq_norm_sq_to_K, hx]
    simp
  have eq := p ρ hr
  rw [tr] at eq
  have val (B : Op D) (hb : B.IsHermitian) :
      ⟪B.toEuclideanLin x, x⟫_ℂ = (ρ * B).trace := by
    rw [Matrix.isSymmetric_toEuclideanLin_iff.mpr hb x x,
      EuclideanSpace.inner_eq_star_dotProduct, trace_mul_comm ρ, mul_vecMulVec, trace_vecMulVec]
    rfl
  rw [val _ hcon, val _ ha, eq]

theorem ray_invariance {S : Set (Op D)} (ha : A.IsHermitian)
    (p : Predicts RayState S (fun ρ => (ρ * A).trace))
    {U : Op D} (hu : U ∈ unitary _) (hc : ∀ B ∈ S, Commute U B) :
    Uᴴ * A * U = A := by
  have u : Uᴴ * U = 1 := hu.1
  have tr (ρ B : Op D) :
      (U * ρ * Uᴴ * B).trace = (ρ * (Uᴴ * B * U)).trace := by
    simp only [Matrix.mul_assoc]
    rw [trace_mul_comm U]
    simp only [Matrix.mul_assoc]
  apply orbit_invariance ha
  intro ρ hr
  exact p _ _ (ray_conjugate hr (U := U) (by rw [u, one_mul])) hr (by
    intro B hB
    rw [tr, Matrix.mul_assoc Uᴴ, ← (hc B hB).eq, ← Matrix.mul_assoc Uᴴ, u, one_mul])

theorem predicts_commutes {S : Set (Op D)} (ha : A.IsHermitian)
    (p : Predicts RayState S (fun ρ => (ρ * A).trace))
    {T : Op D} (ht : T.IsHermitian) (hc : ∀ B ∈ S, Commute T B) :
    Commute T A := by
  have he : evolved T A = fun _ => A := funext fun t =>
    ray_invariance ha p (evolution_unitary ht t) (fun B hb => commutes_evolution (hc B hb) t)
  have d := evolved_derivative ht A
  rw [he] at d
  exact rate_zero_iff.mp (d.unique (hasDerivAt_const _ _))

theorem pure_restriction (ha : A.IsHermitian)
    (p : Predicts RayState (M : Set (Op D)) (fun ρ => (ρ * A).trace)) : A ∈ M := by
  apply finite_bicommutation
  intro T h
  have hs (B : Op D) (hb : B ∈ M) : Commute B Tᴴ := by
    have e := congrArg Matrix.conjTranspose (h Bᴴ (star_mem (s := M) hb)).eq
    rw [conjTranspose_mul, conjTranspose_mul, conjTranspose_conjTranspose] at e
    exact e.symm
  have hr := predicts_commutes ha p (T := T + Tᴴ)
    (by simp [IsHermitian, add_comm]) (fun B hb => ((h B hb).add_right (hs B hb)).symm)
  have hi := predicts_commutes ha p (T := Complex.I • (T - Tᴴ))
    (by simp [IsHermitian, ← smul_neg])
    (fun B hb => (((h B hb).sub_right (hs B hb)).smul_right _).symm)
  have hd : Commute (T - Tᴴ) A := by
    have eq := hi.eq
    rw [Matrix.smul_mul, Matrix.mul_smul] at eq
    exact smul_right_injective _ Complex.I_ne_zero eq
  have eq := (hr.add_left hd).eq
  rw [show T + Tᴴ + (T - Tᴴ) = (2 : ℂ) • T by rw [two_smul]; abel,
    Matrix.smul_mul, Matrix.mul_smul] at eq
  exact (smul_right_injective _ (by norm_num : (2 : ℂ) ≠ 0) eq).symm

theorem discrete_pullback {Φ : Op D → Op D} {K : Op D}
    (ha : A.IsHermitian) (adj : ∀ ρ, (Φ ρ * K).trace = (ρ * A).trace) :
    Predicts IsDensity (M : Set (Op D)) (fun ρ => (Φ ρ * K).trace) ↔ A ∈ M := by
  constructor
  · intro p
    apply pure_restriction ha
    intro ρ σ hρ hσ h
    dsimp only
    rw [← adj, ← adj]
    exact p ρ σ (ray_density hρ) (ray_density hσ) h
  · intro hA ρ σ _ _ h
    dsimp only
    rw [adj, adj]
    exact h A hA

end
end QBDMathlib.Ch17
```

**Verification Summary:**

Any Hermitian observable whose expectation value on pure states is fixed by the state's restriction to an observable $\ast$-algebra must already belong to that algebra. This membership criterion is established only for finite-dimensional matrix $\ast$-subalgebras and Hermitian target observables. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Observable Membership** <Ref id="17.4.3" label="§17.4.3" />.

### 17.4.3.3 Commentary: Information in Restricted States {#17.4.3.3}

:::info[**Observable Membership Tested by Changes Invisible to the Accessible Algebra**]
:::

Two pure states $\rho$ and $\sigma$ that share every expectation value across a unital $\ast$-subalgebra $\mathcal M$ are completely indistinguishable to any observer restricted to measurements in $\mathcal M$, even though they may differ by unitary operations in the commutant $\mathcal M'$ or by relative phases across orthogonal sectors. If a Hermitian operator $A$ assigns the exact same expectation value to every such indistinguishable pair, then $A$ is completely blind to every state change invisible to $\mathcal M$.

Forcing $A$ to lie inside $\mathcal M$ turns an operational indistinguishability test on pure states into a sharp algebraic membership criterion. No hidden observable lying outside $\mathcal M$ can be reconstructed consistently from $\mathcal M$-expectations alone, so any physical drift rate that is predictable from restricted states on the accessible algebra must itself belong to $\mathcal M$ as an internal observable of that algebra.

---

### 17.4.4 Lemma: Initial Mean Rate {#17.4.4}

:::info[**Initial Derivative of a Conjugated Observable as a Commutator**]
:::

Let $H$ be a Hermitian matrix on a finite-dimensional complex space and let $K,\rho$ be arbitrary matrices on the same space. Then for $U_t=\exp(-\mathrm{i}tH)$ the initial mean derivative is

$$
\left.\frac{\mathrm d}{\mathrm dt}
\operatorname{Tr}(\rho U_t^\dagger K U_t)\right|_{t=0}
=\operatorname{Tr}(\rho R_{H,K}),\qquad
R_{H,K}=\mathrm{i}(HK-KH).
$$

### 17.4.4.1 Proof: Initial Mean Rate {#17.4.4.1}

:::tip[**Differentiation of Unitary Conjugation by the Product Rule**]
:::

**I. Derivatives of the Unitary Factors**

The evolution acts on the right of $K$ by $U_t$ and on the left by $U_t^\dagger$ (**Accessible Rate** <Ref id="17.4.1" label="§17.4.1" />). For real $t$, taking adjoints term by term in the absolutely convergent series and using $H^\dagger=H$ yields

$$
U_t=\sum_{n=0}^\infty\frac{(-\mathrm{i}t)^n}{n!}H^n,
\qquad U_t^\dagger=\sum_{n=0}^\infty\frac{(\mathrm{i}t)^n}{n!}H^n
=\exp(\mathrm{i}tH)=U_t^{-1}.
$$

The last identity follows because the two exponents commute and sum to zero. The constant and linear terms of the power series yield

$$
U_0=U_0^\dagger=I,\qquad U'_0=-\mathrm{i}H,\qquad
\left.\frac{\mathrm d}{\mathrm dt}U_t^\dagger\right|_{t=0}=\mathrm{i}H .
$$

**II. Product Rule and Trace**

With $K(t)=U_t^\dagger K U_t$ and $K$ fixed, the product rule yields

$$
\begin{aligned}
K'(0)
&=(U'_0)^\dagger K U_0+U_0^\dagger K U'_0\\
&=(\mathrm{i}H)KI+IK(-\mathrm{i}H)
=\mathrm{i}(HK-KH)=R_{H,K}.
\end{aligned}
$$

The mean is a finite sum of entries with constant coefficients $\rho_{jk}$. Thus

$$
\begin{aligned}
r_{H,K}(\rho)
&=\left.\frac{\mathrm d}{\mathrm dt}\sum_{j,k}\rho_{jk}K(t)_{kj}\right|_{t=0}\\
&=\sum_{j,k}\rho_{jk}K'(0)_{kj}
=\operatorname{Tr}(\rho R_{H,K}).
\end{aligned}
$$

**III. Hermiticity and Vanishing of the Rate**

The derivative calculation allows arbitrary $K$ and $\rho$. For the Hermitian offset in the accessibility test (**Accessible Rate** <Ref id="17.4.1" label="§17.4.1" />), the additional hypothesis $K^\dagger=K$ yields

$$
R_{H,K}^\dagger
=-\mathrm{i}(K^\dagger H^\dagger-H^\dagger K^\dagger)
=-\mathrm{i}(KH-HK)=R_{H,K}.
$$

Independently of either Hermiticity assumption, multiplication by $\mathrm{i}$ is invertible, so

$$
R_{H,K}=0\quad\Longleftrightarrow\quad HK-KH=0
\quad\Longleftrightarrow\quad HK=KH .
$$

Q.E.D.

### 17.4.4.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.4.4.2}

:::note[**Lean 4 Encoding of Initial Mean Rate via Operator Exponential Differentiation**]
:::

Type-theoretic certification of the initial derivative formula $r_{H,K}(\rho) = \operatorname{Tr}(\rho R_{H,K})$ established in **Initial Mean Rate** <Ref id="17.4.4" label="§17.4.4" /> proceeds via the following verification strategy:

1.  **Model:** The unitary evolution $U_t = \exp(-\mathrm{i}tH)$, Heisenberg-evolved operator $K(t) = U_t^\dagger K U_t$, commutator observable $R_{H,K} = \mathrm{i}(HK - KH)$, and initial mean derivative $r_{H,K}(\rho)$ from **Accessible Rate** <Ref id="17.4.1" label="§17.4.1" /> on finite complex matrices.
2.  **Certified Claims:** The certified lemma establishes that $U_t$ is unitary for all real $t$, that $K(t)$ has derivative $R_{H,K}$ at $t = 0$, and that $r_{H,K}(\rho) = \operatorname{Tr}(\rho R_{H,K})$ for every matrix $\rho$, together with the vanishing characterization $R_{H,K} = 0 \iff HK = KH$ and Hermiticity of $R_{H,K}$ when $H$ and $K$ are Hermitian.
3.  **Scope Boundary:** The exported theorems require a finite index type $D$ with decidable equality for the exponential and derivative results, while the algebraic vanishing and Hermiticity identities drop decidable equality. The initial derivative theorem requires Hermiticity of $H$ but imposes no Hermiticity or positivity restriction on $K$ or $\rho$. Time-dependent Hamiltonians, higher-order derivatives, and infinite-dimensional generators lie outside this finite-matrix certificate.

```lean
module

public import QBDMathlib.Ch17.AccessibleRateDefs

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix NormedSpace
open scoped Matrix.Norms.L2Operator ComplexOrder InnerProductSpace
noncomputable section

variable {D : Type*} [Fintype D] [DecidableEq D]

variable {H K : Op D}

theorem evolution_unitary (h : H.IsHermitian) (t : ℝ) : evolution H t ∈ unitary _ := by
  let : NormedAlgebra ℚ (Op D) := .restrictScalars ℚ ℝ _
  apply exp_mem_unitary_of_mem_skewAdjoint
  rw [skewAdjoint.mem_iff, star_smul, star_smul, Matrix.star_eq_conjTranspose, h.eq]
  simp

theorem evolved_derivative (h : H.IsHermitian) (K : Op D) :
    HasDerivAt (evolved H K) (rate H K) 0 := by
  have d : HasDerivAt (evolution H) ((-Complex.I) • H) 0 := by
    unfold evolution
    simpa only [zero_smul, exp_zero, one_mul] using! hasDerivAt_exp_smul_const ((-Complex.I) • H) (0 : ℝ)
  have e : evolution H 0 = 1 := by simp [evolution]
  have p := (d.star.mul_const K).mul d
  rw [e, star_one, one_mul, mul_one, star_smul, Matrix.star_eq_conjTranspose, h.eq] at p
  simpa [rate, smul_sub, Matrix.smul_mul, Matrix.mul_smul, sub_eq_add_neg] using! p

theorem initial_derivative (h : H.IsHermitian) (K ρ : Op D) :
    initialMean H K ρ = (ρ * rate H K).trace := by
  let L := ((traceLinearMap D ℂ ℂ).restrictScalars ℝ).toContinuousLinearMap
  exact (L.hasFDerivAt.comp_hasDerivAt 0
    ((evolved_derivative h K).const_mul ρ)).deriv

omit [DecidableEq D] in
theorem rate_zero_iff : rate H K = 0 ↔ Commute H K := by
  simp [rate, smul_eq_zero, sub_eq_zero, Commute, SemiconjBy]

omit [DecidableEq D] in
theorem rate_hermitian (h : H.IsHermitian) (k : K.IsHermitian) : (rate H K).IsHermitian := by
  rw [IsHermitian, rate, conjTranspose_smul, conjTranspose_sub, conjTranspose_mul,
    conjTranspose_mul, h.eq, k.eq]
  simp [← smul_neg]

end
end QBDMathlib.Ch17
```

**Verification Summary:**

Differentiating the Heisenberg expectation value at the initial time yields the exact trace pairing of the input matrix with the commutator observable $\mathrm{i}(HK - KH)$. The formula applies only to time-independent finite-dimensional Hermitian generators evaluated at $t = 0$. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Initial Mean Rate** <Ref id="17.4.4" label="§17.4.4" />.

### 17.4.4.3 Commentary: Instantaneous Rate {#17.4.4.3}

:::info[**Scope of the Hamiltonian Derivative at the Initial Time**]
:::

Differentiating $\operatorname{Tr}(\rho U_t^\dagger K U_t)$ at the initial instant $t = 0$ replaces the full nonlinear unitary trajectory $K(t)$ with the single linear expectation $\operatorname{Tr}(\rho R_{H,K})$ of the commutator operator $R_{H,K} = \mathrm i(HK - KH)$. Because this identity holds for arbitrary finite matrices $\rho$ and $K$ without any commutativity or purity assumption, the initial drift of any Hermitian offset under a time-independent generator $H$ is encoded completely in one fixed Hermitian observable.

Focusing on the instantaneous derivative at $t = 0$ is what brings static algebraic membership tests directly to bear on continuous quantum dynamics. Predicting the initial slope of $\langle K(t)\rangle$ solely from restricted expectations on $\mathcal M$ requires no finite-time integration or trajectory tracking; it immediately translates into testing whether the commutator observable $R_{H,K}$ belongs to the accessible algebra $\mathcal M$, reducing a dynamical predictability question directly to a single static operator membership condition.

---

### 17.4.5 Lemma: Trace Orthogonality {#17.4.5}

:::info[**Vanishing Rate from Commutation of Its Adjoint with the Offset**]
:::

For any complex square matrices $H,K$ of the same finite size, let $R=\mathrm{i}(HK-KH)$. If $KR^\dagger=R^\dagger K$, then $R$ is zero.

### 17.4.5.1 Proof: Trace Orthogonality {#17.4.5.1}

:::tip[**Vanishing Sum of Squared Entries by Cyclic Trace Cancellation**]
:::

**I. Orthogonality against a Test Matrix**

The commutator formula for the rate is algebraic (**Initial Mean Rate** <Ref id="17.4.4" label="§17.4.4" />). Let $B$ be any matrix of the same size satisfying $KB^\dagger=B^\dagger K$. Moving the final factor $K$ to the front in the first trace yields

$$
\begin{aligned}
\operatorname{Tr}(B^\dagger R)
&=\mathrm{i}\bigl(\operatorname{Tr}(B^\dagger HK)
-\operatorname{Tr}(B^\dagger KH)\bigr)\\
&=\mathrm{i}\bigl(\operatorname{Tr}(KB^\dagger H)
-\operatorname{Tr}(B^\dagger KH)\bigr)\\
&=\mathrm{i}\operatorname{Tr}\bigl((KB^\dagger-B^\dagger K)H\bigr)=0 .
\end{aligned}
$$

**II. Adjoint Closure of the Accessible Tests**

If $K$ commutes with every element of a $\ast$-subalgebra $\mathcal M$, then $B\in\mathcal M$ implies $B^\dagger\in\mathcal M$ (**Accessible Rate** <Ref id="17.4.1" label="§17.4.1" />). Thus the required commutation holds for the adjoint of each test matrix even when $K$ lies outside $\mathcal M$.

In this setting, membership of the rate in the algebra supplies the hypothesis for testing against the rate itself,

$$
R\in\mathcal M\quad\Longrightarrow\quad R^\dagger\in\mathcal M
\quad\Longrightarrow\quad KR^\dagger=R^\dagger K .
$$

**III. The Rate as Its Own Test Matrix**

The hypothesis $KR^\dagger=R^\dagger K$ permits $B=R$ directly. Expanding the diagonal of the product yields

$$
\begin{aligned}
0=\operatorname{Tr}(R^\dagger R)
&=\sum_j\sum_k(R^\dagger)_{jk}R_{kj}\\
&=\sum_{j,k}\overline{R_{kj}}R_{kj}
=\sum_{j,k}|R_{kj}|^2 .
\end{aligned}
$$

Every summand is real and nonnegative. Each squared modulus must therefore vanish, so every entry of $R$ is zero. This argument requires no Hermiticity assumption.

Q.E.D.

### 17.4.5.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.4.5.2}

:::note[**Lean 4 Encoding of Trace Orthogonality via Trace Cyclicity**]
:::

Type-theoretic certification of the Hilbert-Schmidt orthogonality identity $\operatorname{Tr}(B^\dagger R_{H,K}) = 0$ established in **Trace Orthogonality** <Ref id="17.4.5" label="§17.4.5" /> proceeds via the following verification strategy:

1.  **Model:** The commutator rate observable $R_{H,K} = \mathrm{i}(HK - KH)$ from **Accessible Rate** <Ref id="17.4.1" label="§17.4.1" /> on the finite-dimensional matrix algebra over $\mathbb C$.
2.  **Certified Claims:** The certified lemma establishes that $\operatorname{Tr}(B^\dagger R_{H,K}) = 0$ whenever $K$ commutes with $B^\dagger$, and deduces by positivity of the Hilbert-Schmidt inner product that $R_{H,K} = 0$ whenever $K$ commutes with $R_{H,K}^\dagger$.
3.  **Scope Boundary:** Both exported theorems require only a finite index type $D$ without decidable equality, and neither imposes Hermiticity on $H$, $K$, or $B$. The vanishing corollary uses faithfulness of the finite-dimensional Hilbert-Schmidt trace form; trace-class operators on infinite-dimensional Hilbert spaces and non-central offsets lie outside this certificate.

```lean
module

public import QBDMathlib.Ch17.AccessibleRateDefs

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix NormedSpace
open scoped Matrix.Norms.L2Operator ComplexOrder InnerProductSpace
noncomputable section

variable {D : Type*} [Fintype D] [DecidableEq D]

omit [DecidableEq D] in
theorem trace_orthogonality {K B : Op D} (H : Op D) (h : Commute K Bᴴ) :
    (Bᴴ * rate H K).trace = 0 := by
  rw [rate, Matrix.mul_smul, trace_smul, Matrix.mul_sub, trace_sub,
    ← Matrix.mul_assoc, trace_mul_cycle, h.eq, Matrix.mul_assoc, sub_self, smul_zero]

omit [DecidableEq D] in
theorem rate_vanishes {H K : Op D} (h : Commute K (rate H K)ᴴ) : rate H K = 0 :=
  trace_conjTranspose_mul_self_eq_zero_iff.mp (trace_orthogonality H h)

end
end QBDMathlib.Ch17
```

**Verification Summary:**

Every commutator rate observable is orthogonal in the Hilbert-Schmidt trace inner product to any operator whose adjoint commutes with the offset $K$, forcing the rate to vanish if its own adjoint commutes with $K$. The proof is purely finite-dimensional and does not establish whether $R_{H,K}$ actually belongs to the commuting set. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Trace Orthogonality** <Ref id="17.4.5" label="§17.4.5" />.

### 17.4.5.3 Commentary: Centrality and Rate Prediction {#17.4.5.3}

:::info[**Orthogonality of the Rate to All Accessible Observables**]
:::

When a central offset $K$ has an accessible initial rate $R = \mathrm i(HK - KH)$, membership in the accessible algebra $\mathcal M$ forces $R$ and its adjoint $R^\dagger$ to commute with $K$. Yet any commutator of the form $R = \mathrm i(HK - KH)$ whose adjoint commutes with $K$ is automatically orthogonal to itself under the Hilbert-Schmidt inner product, because cyclicity of the finite-dimensional trace collapses $\operatorname{Tr}(R^\dagger R)$ directly to zero and forces $R = 0$.

Physically, this trace orthogonality expresses a fundamental geometric obstruction for central observables evolving under unitary flow. A central operator commutes with every observable inside $\mathcal M$, whereas a nonzero Heisenberg rate $\mathrm i[H, K]$ must couple distinct eigenspaces of $K$ and therefore cannot commute with $K$. Demanding that the rate be readable inside $\mathcal M$ makes those two structural conditions mutually incompatible and leaves zero as the only surviving value for the commutator observable itself.

---

### 17.4.6 Lemma: Conservation {#17.4.6}

:::info[**Conservation through Commutation with the Generator**]
:::

Suppose $H$ is Hermitian on a finite-dimensional complex Hilbert space and $K$ is any operator on that space satisfying $HK=KH$. Then $K$ is conserved for every real time,

$$
U_t^\dagger K U_t=K,\qquad U_t=\exp(-\mathrm{i}tH)
\quad(t\in\mathbb R).
$$

### 17.4.6.1 Proof: Conservation {#17.4.6.1}

:::tip[**Passage from Powers of the Generator to the Unitary Exponential**]
:::

**I. Commutation with Powers of the Generator**

For any matrices $H,B$ satisfying $HB=BH$, the identity $H^nB=BH^n$ holds for every integer $n\ge0$. At $n=0$ both products equal $B$. If the identity holds at $n$, then

$$
H^{n+1}B=H(H^nB)=H(BH^n)=(HB)H^n
=(BH)H^n=BH^{n+1}.
$$

Induction establishes the identity for all powers.

**II. Passage to the Exponential**

For the evolution $U_t=\exp(-\mathrm{i}tH)$ (**Accessible Rate** <Ref id="17.4.1" label="§17.4.1" />), let $S_N(t)$ denote the exponential series through degree $N$. At each real $t$,

$$
\begin{aligned}
S_N(t)B
&=\sum_{n=0}^N\frac{(-\mathrm{i}t)^n}{n!}H^n B\\
&=\sum_{n=0}^N\frac{(-\mathrm{i}t)^n}{n!}B H^n
=B S_N(t).
\end{aligned}
$$

In the operator norm the series of norms is bounded by $\sum_{n\ge0}(|t|\lVert H\rVert)^n/n!=e^{|t|\lVert H\rVert}$. Thus $S_N(t)$ converges to $U_t$. Multiplication on either side by $B$ enlarges the norm of the error by at most a factor $\lVert B\rVert$, so the limit satisfies $U_tB=BU_t$ for arbitrary $H$ commuting with $B$.

**III. Cancellation of the Unitary Factors**

Taking $B=K$ yields $KU_t=U_tK$. Hermiticity of $H$ ensures $U_t^\dagger=U_t^{-1}$ (**Initial Mean Rate** <Ref id="17.4.4" label="§17.4.4" />). Therefore

$$
U_t^\dagger K U_t
=U_t^\dagger(K U_t)
=U_t^\dagger(U_t K)
=(U_t^\dagger U_t)K=IK=K .
$$

The calculation holds at every real time and requires no Hermiticity of $K$.

Q.E.D.

### 17.4.6.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.4.6.2}

:::note[**Lean 4 Encoding of Conservation via Commuting Matrix Exponentials**]
:::

Type-theoretic certification of the time-independence identity $K(t) = K$ established in **Conservation** <Ref id="17.4.6" label="§17.4.6" /> proceeds via the following verification strategy:

1.  **Model:** The matrix exponential evolution $U_t = \exp(-\mathrm{i}tH)$ and Heisenberg-evolved observable $K(t) = U_t^\dagger K U_t$ from **Accessible Rate** <Ref id="17.4.1" label="§17.4.1" />, together with unitarity of $U_t$ from **Initial Mean Rate** <Ref id="17.4.4" label="§17.4.4" />.
2.  **Certified Claims:** The certified lemma establishes that any operator commuting with $H$ commutes with $U_t$ for every real $t$, and consequently that $K(t) = K$ for all real $t$ whenever $H$ is Hermitian and commutes with $K$.
3.  **Scope Boundary:** Both exported theorems take a finite index type $D$ with decidable equality and arbitrary real time $t$. Commutation with the exponential requires no Hermiticity assumption on $H$ or $B$, while Heisenberg conservation requires Hermiticity of $H$ (for unitarity of $U_t$) and no Hermiticity hypothesis on $K$. Time-dependent generators and non-unitary open-system dynamics lie outside this certificate.

```lean
module

public import QBDMathlib.Ch17.L17_4_4_InitialDerivative

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix NormedSpace
open scoped Matrix.Norms.L2Operator ComplexOrder InnerProductSpace
noncomputable section

variable {D : Type*} [Fintype D] [DecidableEq D]

theorem commutes_evolution {H B : Op D} (h : Commute H B) (t : ℝ) :
    Commute (evolution H t) B :=
  ((h.smul_left (-Complex.I)).smul_left t).exp_left

theorem exponential_conservation {H K : Op D} (h : H.IsHermitian)
    (c : Commute H K) (t : ℝ) : evolved H K t = K := by
  have u : (evolution H t)ᴴ * evolution H t = 1 := (evolution_unitary h t).1
  rw [evolved, Matrix.mul_assoc, ← (commutes_evolution c t).eq, ← Matrix.mul_assoc, u, one_mul]

end
end QBDMathlib.Ch17
```

**Verification Summary:**

When a finite-dimensional observable commutes with a time-independent Hermitian generator, it commutes with the entire unitary flow and remains identically constant at all times. Conservation here assumes exact commutation with a closed unitary generator and does not cover dissipative or time-dependent evolution. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Conservation** <Ref id="17.4.6" label="§17.4.6" />.

### 17.4.6.3 Commentary: From Commutation to Conservation {#17.4.6.3}

:::info[**Time Independence under the Specified Hamiltonian Flow**]
:::

A stationary expectation in one preparation gives little information about conservation. An energy eigenstate acquires only an overall phase under a time-independent Hamiltonian, so every observable has constant expectation in that state. A superposition of energy eigenstates can reveal motion of the same observable through the changing relative phase between its components.

For a central offset $K$ in a fixed accessible algebra, predictability of the initial mean rate requires agreement for every pair of preparations that agree on the algebra. Under the fixed Hamiltonian flow this forces the rate operator itself to vanish. The resulting commutation of $H$ with $K$ preserves every eigenspace of the offset. Every preparation therefore retains its full distribution of offset values at all times, even as the state evolves within an eigenspace.

---

### 17.4.7 Proof: Predictable Central Rate {#17.4.7}

:::tip[**Conservation via Observable Membership and Trace Orthogonality**]
:::

**I. The Rate Observable**

For $R=\mathrm i(HK-KH)$, Hermiticity of $H,K$ implies $R^\dagger=R$. The derivatives of the two exponentials at zero yield (**Initial Mean Rate** <Ref id="17.4.4" label="§17.4.4" />)

$$
r_{H,K}(\rho)=\operatorname{Tr}[\rho((\mathrm i H)K+K(-\mathrm i H))]
=\operatorname{Tr}(\rho R).
$$

**II. Membership from Pure Inputs**

The assumed agreement includes pure states. For any unitary $V\in\mathcal M'$ and unit vector $x$, the vectors $x,Vx$ have equal expectations on $\mathcal M$ since $V^\dagger B V=B$ there. Hence $\langle x\rvert(V^\dagger R V-R)\lvert x\rangle=0$. Scaling extends this to all vectors. For $A=V^\dagger R V-R$, the differences of the quadratic forms at $x+y,x-y$ and at $x+\mathrm i y,x-\mathrm i y$ are respectively $4\operatorname{Re}(x^\dagger A y)$ and $-4\operatorname{Im}(x^\dagger A y)$. Both vanish, so $RV=VR$.

The unitaries span the commutant and finite-dimensional bicommutation yields $R\in\mathcal M''=\mathcal M$ (**Observable Membership** <Ref id="17.4.3" label="§17.4.3" />). Centrality implies $KR^\dagger=R^\dagger K$.

**III. The Weaker Orbit Test**

Alternatively, suppose only that the rates agree between each pure state and its conjugates by $V_s=\exp(-\mathrm i sK)$. The same polarization applied to $V_s^\dagger R V_s-R$ yields $V_s^\dagger R V_s=R$ for every $s$. Differentiation at zero yields $\mathrm i(KR-RK)=0$. This suffices for the same commutation with $R^\dagger$. Each observable commuting with $K$ is constant on these orbits.

**IV. Vanishing and Conservation**

Cyclicity turns the squared Hilbert-Schmidt norm into a trace against that commutator (**Trace Orthogonality** <Ref id="17.4.5" label="§17.4.5" />),

$$
\operatorname{Tr}(R^\dagger R)
=\mathrm i\operatorname{Tr}(R^\dagger H K-R^\dagger K H)
=\mathrm i\operatorname{Tr}((K R^\dagger-R^\dagger K)H)=0 .
$$

The sum of squared entry moduli vanishes, so $R=0$ and $HK=KH$. Every power of $H$ commutes with $K$, hence so does $U_t$ (**Conservation** <Ref id="17.4.6" label="§17.4.6" />). Thus $U_t^\dagger K U_t=U_t^\dagger U_t K=K$ for all real times.

Q.E.D.

### 17.4.7.1 Example: Equal Restrictions with Unequal Rates {#17.4.7.1}

:::tip[**Opposite Rates from Two Equal Diagonal Restrictions**]
:::

**I. A Hidden Coherence**

Take the diagonal qubit algebra, $K=\operatorname{diag}(0,L)$ with $L=\ln2$ and $H=X$ the Pauli flip. The vectors $\lvert y_\pm\rangle=(\lvert0\rangle\pm\mathrm i\lvert1\rangle)/\sqrt2$ both assign $(a+b)/2$ to $\operatorname{diag}(a,b)$. The two preparations differ only in the sign of the imaginary coherence. Their common initial mean is $L/2$. Write $U_t=e^{-\mathrm i t X}$ for the autonomous evolution.

**II. Opposite Initial Rates**

The rate observable is (**Initial Mean Rate** <Ref id="17.4.4" label="§17.4.4" />)

$$
\mathrm i(XK-KX)=L\begin{pmatrix}0&\mathrm i\\-\mathrm i&0\end{pmatrix},
\qquad R_{X,K}\lvert y_\pm\rangle=\mp L\lvert y_\pm\rangle .
$$

The rates are $-L$ and $L$, respectively. A direct time evolution gives the same result. Since $X^2=I$, the amplitude on $\lvert1\rangle$ is $\mathrm i(\pm\cos t-\sin t)/\sqrt2$. Multiplying its squared modulus by $L$ gives

$$
\langle K\rangle_\pm(t)=\tfrac L2(1\mp\sin 2t).
$$

At $t=\pi/4$ the two means are zero and $L$. The identical diagonal restrictions therefore fail to predict either the initial rate or this later mean.

**III. A Predictable Exchange**

Keep the same generator and sample at $t=\pi/2$. Both means return to $L/2$. For an arbitrary input the pullback now belongs to the diagonal algebra (**Observable Membership** <Ref id="17.4.3" label="§17.4.3" />).

$$
U_{\pi/2}=-\mathrm iX,\qquad X K X=\operatorname{diag}(L,0)=LI-K.
$$

This step exchanges the sectors and sends any initial mean $m$ to $L-m$. Predictability at this single time does not imply predictability of the derivative.

**IV. Other Derivatives**

For the preparation $\rho(p)=\operatorname{diag}(1-p,p)$ the mean is $pL$ with derivative $L$ in $p$. For a varying observable $K_t$ the product rule instead yields

$$
\left.\frac{\mathrm d}{\mathrm dt}\operatorname{Tr}(\rho U_t^\dagger K_t U_t)\right|_0
=\operatorname{Tr}(\rho R_{H,K_0})+\operatorname{Tr}(\rho\dot K_0).
$$

Even with $H=0$, choosing $K_t=K+tI$ yields rate one. Conservation under the initial-rate test requires a fixed observable and autonomous evolution (**Predictable Central Rate** <Ref id="17.4.2" label="§17.4.2" />).

### 17.4.7.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.4.7.2}

:::note[**Lean 4 Encoding of Predictable Central Rate via Bicommutation and Trace Orthogonality**]
:::

Type-theoretic certification of the conservation theorem $K(t) = K$ for central offsets with accessible initial rates established in **Predictable Central Rate** <Ref id="17.4.2" label="§17.4.2" /> proceeds via the following verification strategy:

1.  **Model:** The accessible-rate framework from **Accessible Rate** <Ref id="17.4.1" label="§17.4.1" />, combining the algebra-membership, initial-derivative, trace-orthogonality, and exponential-invariance results of the supporting lemmas.
2.  **Certified Claims:** The certified theorem establishes that if $H$ and $K$ are Hermitian, $K$ commutes with every element of $\mathcal M$, and the initial mean rate $r_{H,K}$ is predicted on density operators by restriction to $\mathcal M$, then $K(t) = K$ for all real $t$; it also proves algebra membership of $R_{H,K}$ from pure-state predictability, a set-based pure-state variant without assuming $\mathcal M$ is an algebra, and a unitary-orbit variant comparing only pure states along the flow generated by $K$.
3.  **Scope Boundary:** All four exported theorems require a finite index type $D$ with decidable equality and Hermitian $H$ and $K$. Notably, the main density-operator theorem does not require $K \in \mathcal M$ (only that $K$ commutes with every element of $\mathcal M$), and the pure-state and orbit variants weaken the observable algebra to an arbitrary commuting set $S$ or to invariance under $K$-generated unitary orbits. Non-commuting offsets, approximate predictability, and infinite-dimensional algebras lie outside this certificate.

```lean
module

public import QBDMathlib.Ch17.L17_4_3_PureRestriction
public import QBDMathlib.Ch17.L17_4_5_TraceOrthogonality

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix NormedSpace
open scoped Matrix.Norms.L2Operator ComplexOrder InnerProductSpace
noncomputable section

variable {D : Type*} [Fintype D] [DecidableEq D]

variable {H K : Op D}

theorem rate_membership {M : StarSubalgebra ℂ (Op D)}
    (h : H.IsHermitian) (k : K.IsHermitian)
    (p : Predicts RayState (M : Set (Op D)) (initialMean H K)) :
    rate H K ∈ M := by
  apply pure_restriction (rate_hermitian h k)
  intro ρ σ hρ hσ a
  simp only [← initial_derivative h]
  exact p ρ σ hρ hσ a

theorem predictable_central_rate {M : StarSubalgebra ℂ (Op D)}
    (h : H.IsHermitian) (k : K.IsHermitian)
    (c : ∀ B ∈ M, Commute K B)
    (p : Predicts IsDensity (M : Set (Op D)) (initialMean H K)) :
    ∀ t, evolved H K t = K := by
  have hm := rate_membership (M := M) h k
    (fun ρ σ hr hs => p ρ σ (ray_density hr) (ray_density hs))
  exact exponential_conservation h
    (rate_zero_iff.mp (rate_vanishes (c _ (star_mem (s := M) hm))))

theorem predictable_pure_rate {S : Set (Op D)}
    (h : H.IsHermitian) (k : K.IsHermitian)
    (c : ∀ B ∈ S, Commute K B)
    (p : Predicts RayState S (initialMean H K)) :
    ∀ t, evolved H K t = K := by
  have hc : Commute K (rate H K) := by
    apply predicts_commutes (rate_hermitian h k) _ k c
    intro ρ σ hρ hσ a
    simp only [← initial_derivative h]
    exact p ρ σ hρ hσ a
  apply exponential_conservation h
  apply rate_zero_iff.mp
  apply rate_vanishes
  rwa [(rate_hermitian h k).eq]

/-- Only pairs along K's own unitary orbits need be compared. -/
theorem orbit_rate_conservation (h : H.IsHermitian) (k : K.IsHermitian)
    (p : ∀ (t : ℝ) ρ, RayState ρ →
      initialMean H K (evolution K t * ρ * (evolution K t)ᴴ) = initialMean H K ρ) :
    ∀ t, evolved H K t = K := by
  have he : evolved K (rate H K) = fun _ => rate H K := by
    funext t
    apply orbit_invariance (rate_hermitian h k)
    intro ρ hr
    rw [← initial_derivative h, ← initial_derivative h]
    exact p t ρ hr
  have d := evolved_derivative k (rate H K)
  rw [he] at d
  apply exponential_conservation h
  apply rate_zero_iff.mp
  apply rate_vanishes
  rw [(rate_hermitian h k).eq]
  exact rate_zero_iff.mp (d.unique (hasDerivAt_const _ _))

end
end QBDMathlib.Ch17
```

**Verification Summary:**

Whenever a Hermitian offset commutes with an accessible observable algebra and its initial mean rate is predictable from restrictions to that algebra, that rate vanishes and the offset is conserved for all time under the unitary flow. Commutation with the accessible algebra alone does not imply conservation without the predictability hypothesis, and the result applies to exact predictability under time-independent finite-dimensional Hermitian generators. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Predictable Central Rate** <Ref id="17.4.2" label="§17.4.2" />.

---

### 17.4.Z Implications and Synthesis {#17.4.Z}

:::note[**Predictable Central Rate and Its Scope**]
:::

For any finite unital matrix $\ast$-subalgebra $\mathcal M$ and any Hermitian operator $K$ in its center, predictability of the initial mean rate of $K$ from the restriction to $\mathcal M$ forces $[H,K] = 0$ and exact conservation $U_t^\dagger K U_t = K$ for all real times (**Predictable Central Rate** <Ref id="17.4.2" label="§17.4.2" />). Agreement on all pure states sharing a restriction forces the instantaneous rate operator $\mathrm i[H,K]$ to belong to $\mathcal M$ (**Observable Membership** <Ref id="17.4.3" label="§17.4.3" />).

Because $K$ commutes with every element of $\mathcal M$, the commutator $\mathrm i[H,K]$ is trace-orthogonal to the entire subalgebra $\mathcal M$ (**Trace Orthogonality** <Ref id="17.4.5" label="§17.4.5" />). An operator that both belongs to $\mathcal M$ and is orthogonal to $\mathcal M$ must vanish identically, yielding global invariance under $\exp(-\mathrm i t H)$ (**Conservation** <Ref id="17.4.6" label="§17.4.6" />). Testing pure-state orbits generated by $K$ alone is already enough to force conservation, since every observable commuting with $K$ stays constant along those orbits.

The scope of this no-go result stays strictly tied to continuous autonomous evolution of a fixed central observable. In the worked counterexample, two logical states with identical restrictions to $\mathcal M$ produce opposite nonzero rates for $K$ once the predictability hypothesis is dropped. By contrast, a discrete sector swap, a derivative along a one-parameter family of preparations, or a time-varying observable obeys different hypotheses; in a discrete channel, membership asks only whether $\Phi^*(K)$ lies in $\mathcal M$, not whether $K$ is conserved.

This conservation test concerns a single accessible algebra on one cut. When a single encoder supports complementary recovery across two overlapping cuts simultaneously, must their central entropy offsets commute and share one joint basis?

---

## 17.5 Incompatible Entropy Offsets {#17.5}

Across any single recorded cut, the ancillary entropy offset $K_A$ sits in the center of the recoverable algebra $\mathcal M_A$ and acts diagonally in the sector basis. Suppose now that one finite-dimensional isometric encoder supports complementary recovery across two overlapping cuts, $A = XY$ against $ZW$ and $B = ZY$ against $XW$, on the same physical system. Each cut defines its own accessible algebra and its own central entropy offset $K_0$ and $K_1$. Must those two central offsets commute and admit a single common sector basis on the logical space?

Expecting all cut offsets to commute confuses centrality inside each individual algebra with global commutativity across incompatible algebras. A single logical qubit admits two distinct maximal abelian subalgebras, one diagonal in the computational basis and one diagonal in the Hadamard basis, that share no nontrivial common eigenbasis. If one physical encoder can coherently flag two branches whose sector structures align with those two bases on the two cuts, each side of either cut can still recover its own diagonal reference blocks while the two central offsets fail to commute.

We settle this existence question by constructing an explicit four-site flagged isometry $E_p$ parameterized by a branch weight $0 < p < 1$. Both cuts admit exact complementary recovery of their respective maximal abelian logical algebras, yet their central entropy offsets carry Pauli terms along $Z_{\mathrm{log}}$ and $X_{\mathrm{log}}$ whose commutator equals $2p(1-p)(\ln 2)^2 \mathrm i Y_{\mathrm{log}} \ne 0$. This is a standalone finite-dimensional existence result, independent of the marked-triangle lift and carrying no calibrated spacetime metric.

---

### 17.5.1 Definition: Two Cuts of One Encoder {#17.5.1}

:::tip[**Two Cuts of One Encoder via Computational and Conjugate Sectors**]
:::

The **two cuts of one encoder** are the partitions $XY\mid ZW$ and $ZY\mid XW$ of a four-site encoding of one logical qubit. The retained regions are $A=XY$ and $B=YZ$, with $Z$ ordered first on the second cut. Each eight-dimensional site carries a flag, a tag and a leg, each a qubit.

Let $\lvert\Phi\rangle=(\lvert00\rangle+\lvert11\rangle)/\sqrt 2$ be a Bell pair. For a computational bit $s$, the unflagged encoder $U$ assigns the tags in $X,Y,Z,W$ order and pairs the legs according to $s$,

$$
\begin{aligned}
U\lvert s\rangle
&=\frac{1}{\sqrt 2}\sum_{x=0}^1
\lvert x,x\oplus s,x\oplus s,x\rangle_{\mathrm{tag}}\otimes\lvert\lambda_s\rangle,\\
\lvert\lambda_0\rangle&=\lvert\Phi\rangle_{XY}\otimes\lvert\Phi\rangle_{ZW},\\
\lvert\lambda_1\rangle&=\lvert\Phi\rangle_{XZ}\otimes\lvert\Phi\rangle_{YW}.
\end{aligned}
$$

Here $\oplus$ denotes addition modulo two. Let $R$ exchange sites $X,Z$ and let $\mathrm{Had}\lvert s\rangle=(\lvert0\rangle+(-1)^s\lvert1\rangle)/\sqrt 2$. For $0\le p\le 1$ the physical encoder adds the two branches coherently, placing the same flag at all four sites,

$$
E_p=\sqrt p\,\lvert0000\rangle_{\mathrm{flag}}\otimes U
+\sqrt{1-p}\,\lvert1111\rangle_{\mathrm{flag}}\otimes R U\,\mathrm{Had}.
$$

Write $C_0=I$, $C_1=\mathrm{Had}$ and $P_{bs}=C_b\lvert s\rangle\langle s\rvert C_b^\dagger$. Cut $b=0$ uses the computational sectors and cut $b=1$ the conjugate sectors. Its logical algebra and offset are

$$
\mathcal M_b=\left\{\sum_s v_sP_{bs}:v_s\in\mathbb C\right\},
\qquad K_b=\sum_s H(\mu_{bs})P_{bs},
$$

where $\mu_{bs}$ is the Schmidt probability vector of $E_p C_b\lvert s\rangle$ across cut $b$, including the flag. Write $h_2(p)=H(p,1-p)$ for the binary entropy in nats.

**Lean 4 (`QBDMathlib.Ch17.OffsetWitnessDefs`):**

```lean
abbrev Bit := Bool
abbrev Leg := Bit × Bit
abbrev Raw := Bit × Bit
abbrev Half := Raw × Raw
abbrev Quad := Half × Half
abbrev Site := Bit × Raw
abbrev Side := Site × Site
abbrev World := Side × Side

def turn {α : Type} (x : (α × α) × (α × α)) :=
  ((x.2.1,x.1.2),(x.1.1,x.2.2))

def order {α : Type} (b : Bool) : ((α × α) × (α × α)) ≃ ((α × α) × (α × α)) :=
  if b then ⟨turn, turn, fun _ => rfl, fun _ => rfl⟩ else Equiv.refl _

def r : ℂ := Real.sqrt (1/2)
def sign (s : Bit) : ℂ := if s then -1 else 1
def basis (b : Bool) : Op Bit := if b then
  fun i j => if i then sign j * r else r else 1

def raw : Matrix Quad Bit ℂ := fun ⟨⟨⟨x,a⟩,⟨y,b⟩⟩,⟨⟨z,c⟩,⟨w,d⟩⟩⟩ s =>
  if y = (x ^^ s) ∧ z = y ∧ w = x ∧
    (if s then a = c ∧ b = d else a = b ∧ c = d) then r / 2 else 0
```

**Lean 4 (`QBDMathlib.Ch17.L17_5_7_FlaggedIsometry`):**

```lean
def mark (f : Bool) (x : Half) : Side := ((f,x.1),(f,x.2))
def drop (x : Side) : Half := (x.1.2,x.2.2)
def flags (x : Side) := (x.1.1,x.2.1)

def prob (p : ℝ) (f : Bool) := if f then 1-p else p

structure Weight where
  val : ℝ
  lo : 0 ≤ val
  hi : val ≤ 1

def coordinates (p : Weight) (b : Bool) : Matrix World Bit ℂ :=
  (encoder (model p b)).submatrix (Equiv.refl World) (label p b)

def physical (p : Weight) := coordinates p false
```

**Lean 4 (`QBDMathlib.Ch17.L17_5_8_SpectralExchange`):**

```lean
def erase (q : World) : Quad := (drop q.1, drop q.2)
def hasFlag (q : World) (f : Bool) : Prop :=
  flags q.1 = (f,f) ∧ flags q.2 = (f,f)

def branch (p : Weight) (f : Bool) : Matrix World Bit ℂ :=
  fun q s => if hasFlag q f then (Real.sqrt (prob p.val f) : ℂ) *
    (raw * basis f) (order f (erase q)) s else 0
```

**Lean 4 (`QBDMathlib.Ch17.L17_5_10_FirstOffset`):**

```lean
def binary (p : ℝ) := shannonEntropy (prob p)

def observableIn (b : Bool) (v : Bit → ℂ) : Op Bit :=
  basis b * diagonal v * (basis b)ᴴ

def K (p : Weight) (b : Bool) : Op Bit :=
  observableIn b (fun s => (shannonEntropy ((model p b).μ s) : ℂ))

def algebra (b : Bool) := Set.range (observableIn b)
```

### 17.5.1.1 Commentary: Scope of Two Cuts of One Encoder {#17.5.1.1}

:::info[**Physical Meaning of Two Cuts of One Encoder through Computational and Conjugate Sectors**]
:::

Examining two cuts of one encoder tests whether the central entropy offsets assigned to different boundary regions of a single fixed quantum code must commute. Here one logical qubit is mapped into four eight-dimensional sites, each carrying a flag qubit, a tag qubit, and a leg qubit, and the same physical state is sliced across two incompatible bipartitions: $XY \mid ZW$ for cut $b = 0$ and $ZY \mid XW$ for cut $b = 1$.

The three qubits per site play distinct physical roles. The global flag separates two coherent branches with weights $p$ and $1 - p$. In the unflagged encoder, the tags give the computational parity on the first cut and participate with the legs in the conjugate measurement on the second. The legs supply Bell pairs whose crossing count on the first cut depends on the computational sector. Keeping the encoder $E_p$ completely fixed while varying only the cut isolates noncommuting area-like offsets for $0 < p < 1$ as a genuine geometric feature of overlapping regions rather than an artifact of changing the code.

---

### 17.5.2 Theorem: Noncommuting Central Offsets {#17.5.2}

:::info[**Noncommuting Central Offsets from One Flagged Qubit Encoder**]
:::

Let $U$ encode a qubit on four sites with tags $(x,x\oplus s,x\oplus s,x)$ uniform coherently over the bit $x$ and Bell legs paired as $XY,ZW$ for $s=0$ and $XZ,YW$ for $s=1$, let $R$ swap $X,Z$ and let $0<p<1$ (**Two Cuts of One Encoder** <Ref id="17.5.1" label="§17.5.1" />).

Then the single isometry

$$
E_p=\sqrt p\,\lvert0000\rangle\otimes U+
\sqrt{1-p}\,\lvert1111\rangle\otimes R U\,\mathrm{Had}
$$

on four eight-dimensional sites admits complementary recovery of the computational diagonal algebra on $XY\mid ZW$ and the Hadamard diagonal algebra on $ZY\mid XW$, with both sides returning the unnormalized diagonal reference blocks in the corresponding basis (**Sectorwise Complementary Recovery** <Ref id="16.8.2" label="§16.8.2" />).

Moreover, the ancillary entropy offsets $K_0,K_1$ in nats (**Recorded-Sector Entropy** <Ref id="16.7.2" label="§16.7.2" />) are central in their respective algebras and satisfy

$$
[K_0,K_1]=2p(1-p)(\ln2)^2\,\mathrm i Y_{\mathrm{log}}\ne0
$$

for the logical Pauli matrix $Y_{\mathrm{log}}$ and bracket $[A,B]=AB-BA$.

### 17.5.2.1 Commentary: Argument Outline {#17.5.2.1}

:::tip[**Structure of the Noncommuting Central Offsets Argument via Cut Spectra and Logical Operators**]
:::

The proof proceeds by construction, combining two flagged cut encodings into one four-site isometry whose complementary reductions yield central Pauli-type entropy offsets on distinct cuts with a nonzero commutator.

```text
• 17.5.2 Theorem Noncommuting Central Offsets  [by construction]
│
├── 17.5.2.2 Diagram: Alternative Logical Bases
│
├── 17.5.3 Lemma: Computational Sector Separation
│   ├── 17.5.3.1 Proof: Computational Sector Separation
│   ├── 17.5.3.2 Validation: Lean 4 and Mathlib
│   └── 17.5.3.3 Commentary: Readability on Cut A
│
├── 17.5.4 Lemma: Computational Ranks
│   ├── 17.5.4.1 Proof: Computational Ranks
│   ├── 17.5.4.2 Validation: Lean 4 and Mathlib
│   └── 17.5.4.3 Commentary: Unequal Ranks on Cut A
│
├── 17.5.5 Lemma: Conjugate Sector Separation
│   ├── 17.5.5.1 Proof: Conjugate Sector Separation
│   ├── 17.5.5.2 Validation: Lean 4 and Mathlib
│   └── 17.5.5.3 Commentary: Readability on Cut B
│
├── 17.5.6 Lemma: Conjugate Ranks
│   ├── 17.5.6.1 Proof: Conjugate Ranks
│   ├── 17.5.6.2 Validation: Lean 4 and Mathlib
│   └── 17.5.6.3 Commentary: Equal Ranks on Cut B
│
├── 17.5.7 Lemma: Flagged Isometry
│   ├── 17.5.7.1 Proof: Flagged Isometry
│   ├── 17.5.7.2 Validation: Lean 4 and Mathlib
│   └── 17.5.7.3 Commentary: Common Encoding across Cuts
│
├── 17.5.8 Lemma: Spectral Exchange
│   ├── 17.5.8.1 Proof: Spectral Exchange
│   ├── 17.5.8.2 Validation: Lean 4 and Mathlib
│   └── 17.5.8.3 Commentary: Effect of the Branch Rotation
│
├── 17.5.9 Lemma: Diagonal Reference Recovery
│   ├── 17.5.9.1 Proof: Diagonal Reference Recovery
│   ├── 17.5.9.2 Validation: Lean 4 and Mathlib
│   └── 17.5.9.3 Commentary: Scope of Sector Recovery
│
├── 17.5.10 Lemma: First Cut Offset
│   ├── 17.5.10.1 Proof: First Cut Offset
│   ├── 17.5.10.2 Validation: Lean 4 and Mathlib
│   └── 17.5.10.3 Commentary: Computational Contribution
│
├── 17.5.11 Lemma: Second Cut Offset
│   ├── 17.5.11.1 Proof: Second Cut Offset
│   ├── 17.5.11.2 Validation: Lean 4 and Mathlib
│   └── 17.5.11.3 Commentary: Conjugate Contribution
│
└── 17.5.12 Proof: Noncommuting Central Offsets
    ├── 17.5.12.1 Example: Scalar Offsets at Endpoint Weights
    └── 17.5.12.2 Validation: Lean 4 and Mathlib
```

### 17.5.2.2 Diagram: Alternative Logical Bases {#17.5.2.2}

:::note[**Incompatible Sector Bases via Overlapping Four-Site Cuts**]
:::

```text
  CUT A: XY | ZW  (computational basis: 0 vs 1)

     Sector 0 (rank 2)              Sector 1 (rank 8)

      [X]=========[Y]                [X]         [Y]
                                      |           |
     - - - CUT A - - -              - + - CUT A - + -   <-- 2 Bell pairs
                                      |           |         cross Cut A
      [Z]=========[W]                [Z]         [W]
      (0 pairs cross)                (2 pairs cross)

     Other branch has equal ranks (4, 4)  -->  Z-basis offset (K0)


  CUT B: ZY | XW  (Hadamard basis: + vs -; swap X <-> Z)

     Sector + (rank 2)              Sector - (rank 8)

      [Z]=========[Y]                [Z]         [Y]
                                      |           |
     - - - CUT B - - -              - + - CUT B - + -   <-- 2 Bell pairs
                                      |           |         cross Cut B
      [X]=========[W]                [X]         [W]
      (0 pairs cross)                (2 pairs cross)

     Other branch has equal ranks (4, 4)  -->  X-basis offset (K1)


  ONE ENCODER, TWO INCOMPATIBLE BASES:
    Cut A offset (Z-basis)  vs.  Cut B offset (X-basis)  -->  noncommuting
```

---

### 17.5.3 Lemma: Computational Sector Separation {#17.5.3}

:::info[**Orthogonal Computational Sectors on Cut A from Local Tag Parity**]
:::

Let $U$ be the unflagged encoder with tags $(x,x\oplus s,x\oplus s,x)$ and leg pairs $XY,ZW$ for $s=0$ or $XZ,YW$ for $s=1$. Then on each side of $XY\mid ZW$ the local supports of $U\lvert0\rangle$ and $U\lvert1\rangle$ are orthogonal, with respective tag parities zero and one.

### 17.5.3.1 Proof: Computational Sector Separation {#17.5.3.1}

:::tip[**Local Gram Identities from the Two Tag Parities**]
:::

**I. Parities on the Two Sides**

Write $\lvert tu;a,c\rangle$ for a two-site basis vector with tags $t,u$ and legs $a,c$ in site order. Number the sides $d=0,1$ in the order $XY,ZW$ (**Two Cuts of One Encoder** <Ref id="17.5.1" label="§17.5.1" />). The tag parities are

$$
x\oplus(x\oplus s)=s,\qquad (x\oplus s)\oplus x=s .
$$

Thus the local vectors in either sector are supported on basis vectors of that parity.

**II. Columns for Internal and Crossing Pairs**

Put $r=1/\sqrt2$ and $\bar t=t\oplus1$ for a bit $t$. The internal Bell pairs in sector zero have equal leg bits in each term, with common amplitude $r$ (**Two Cuts of One Encoder** <Ref id="17.5.1" label="§17.5.1" />). For either side the local column with tag bit $x$ is

$$
u_{d,0,x}=r\sum_{a=0}^1\lvert xx;a,a\rangle .
$$

In sector one the two crossing pairs copy the legs of $X,Y$ to $Z,W$, respectively. For $k=(x,a,c)$ the local column is

$$
u_{d,1,k}=\lvert t\bar t;a,c\rangle,\qquad t=x\oplus d .
$$

**III. Local Gram Entries**

The equal-tag columns have inner products

$$
\langle u_{d,0,x},u_{d,0,x'}\rangle
=r^2\delta_{xx'}\sum_{a,a'=0}^1\delta_{aa'}^2
=2r^2\delta_{xx'}=\delta_{xx'} .
$$

The unequal-tag columns have inner product $\delta_{xx'}\delta_{aa'}\delta_{cc'}$ since $x\mapsto x\oplus d$ is bijective. Every mixed inner product contains the tag factor $\delta_{xt}\delta_{x\bar t}=0$. Hence each family is orthonormal and their spans separate the two computational sectors on both sides.

Q.E.D.

### 17.5.3.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.5.3.2}

:::note[**Lean 4 Encoding of Computational Sector Separation via Parity-Disjoint Half-Space Supports**]
:::

Type-theoretic certification of the orthogonality and isometry of computational-sector mode frames on each side of cut $A$ established in **Computational Sector Separation** <Ref id="17.5.3" label="§17.5.3" /> proceeds via the following verification strategy:

1.  **Model:** The concrete four-site unflagged register and half-space computational mode matrices from **Two Cuts of One Encoder** <Ref id="17.5.1" label="§17.5.1" />, indexed by side $d$ and computational sector $s \in \{0, 1\}$.
2.  **Certified Claims:** The certified lemma establishes Kronecker-delta contraction identities for single basis points and Bell pairs, proves that the two computational sector frames on each side have mutually orthogonal ranges ($W_{d,0,0}^\dagger W_{d,0,1} = 0$), and proves that each computational sector frame is an exact isometry ($W_{d,0,s}^\dagger W_{d,0,s} = I$).
3.  **Scope Boundary:** All exported theorems are specialized to the concrete finite qubit register (`Half`) with Boolean side and sector indices $d, s$, requiring no extra typeclass parameters beyond the concrete finite instances. The certificate covers only the computational ($b = 0$) half-space frames of the unflagged encoder $U$; conjugate-basis modes, Schmidt ranks, and flagged branch superpositions lie outside this module.

```lean
module

public import QBDMathlib.Ch17.OffsetWitnessDefs

@[expose] public section

namespace QBDMathlib.Ch17.Offset
open Matrix QBDMathlib.Ch16 QBDMathlib.Ch16.Cut
open scoped ComplexOrder
noncomputable section

theorem pick (a : Half) (f : Half → ℂ) :
    ∑ x, δ x a * f x = f a := by simp [δ, ite_mul]

theorem starDelta (x y : Half) : star (δ x y) = δ x y := by simp [δ]


theorem dotPair (a b : Half) (z : ℂ) (f : Half → ℂ) :
    (∑ x, star (r * (δ x a + z * δ x b)) * f x) =
      r * (f a + star z * f b) := by
  simp only [star_mul, star_add, starDelta, star_r, mul_comm _ r, mul_comm _ (star z),
    mul_assoc, add_mul, ← Finset.mul_sum, Finset.sum_add_distrib, pick]

theorem dotBell (d : Bool) (i : Slots false false) (f : Half → ℂ) :
    (∑ x, star (mode d false false x i) * f x) =
      r * (f (pt i (false,false)) + f (pt i (true,true))) := by
  simpa only [star_one, one_mul, mode] using
    dotPair (pt i (false,false)) (pt i (true,true)) 1 f

theorem paritySupports (d : Bool) :
    (mode d false false)ᴴ * mode d false true = 0 := by
  ext i j
  simp only [Matrix.mul_apply, conjTranspose_apply]
  rw [dotBell]
  cases h : (j.1 ^^ d) <;> simp [mode, δ, pt, h] <;> grind

theorem compIso (d s : Bool) :
    (mode d false s)ᴴ * mode d false s = 1 := by
  ext i j
  simp only [Matrix.mul_apply, Matrix.one_apply, conjTranspose_apply]
  cases s
  · rw [dotBell]
    by_cases h : i = j <;> simp [mode, δ, pt, h, mul_add, rr] <;> split_ifs <;> grind
  · simp only [mode, starDelta]
    rw [pick]
    obtain ⟨a,b,c⟩ := i
    obtain ⟨x,y,z⟩ := j
    cases d <;> simp [δ, and_assoc, and_left_comm] <;> split_ifs <;> grind

end
end QBDMathlib.Ch17.Offset
```

**Verification Summary:**

On either side of the first cut, the computational sectors $s = 0$ and $s = 1$ occupy mutually orthogonal subspaces spanned by orthonormal half-space mode frames. This verification addresses only the unflagged computational frames prior to Schmidt assembly or branch flagging. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Computational Sector Separation** <Ref id="17.5.3" label="§17.5.3" />.

### 17.5.3.3 Commentary: Readability on Cut A {#17.5.3.3}

:::info[**Local Access to the Computational Sector on Either Side**]
:::

Under the unflagged encoder $U$, the four tag qubits take the coherent pattern $(x, x \oplus s, x \oplus s, x)$ uniformly over $x \in \{0, 1\}$. On the retained pair $XY$ the modulo-two sum of the two local tags equals $x \oplus (x \oplus s) = s$, and on the complementary pair $ZW$ the tag sum likewise equals $(x \oplus s) \oplus x = s$. Each side of $XY \mid ZW$ therefore carries a locally readable parity bit that identifies the computational sector $s$ unambiguously without needing access to the opposite side.

Because tag parity zero and tag parity one span mutually orthogonal subspaces on both $XY$ and $ZW$, the local supports of $U\lvert 0\rangle$ and $U\lvert 1\rangle$ are strictly orthogonal on each side of cut $A$. This places the computational basis directly inside the recorded cut-sector framework, making the sector label readable locally on either side while preserving global quantum coherence between $s = 0$ and $s = 1$ in the full four-site state.

---

### 17.5.4 Lemma: Computational Ranks {#17.5.4}

:::info[**Flat Spectra of Ranks Two and Eight from Computational Sector Pairings**]
:::

Let $n_{0s}$ denote the Schmidt rank of the unflagged state $U\lvert s\rangle$ on $XY\mid ZW$ for a computational bit $s$. Then the nonzero squared Schmidt coefficients are all $1/n_{0s}$ with multiplicities

$$
n_{00}=2,\qquad n_{01}=8 .
$$

### 17.5.4.1 Proof: Computational Ranks {#17.5.4.1}

:::tip[**Schmidt Expansion by Internal and Crossing Bell Pairs**]
:::

**I. Two Internal Bell Pairs**

The expansion uses the orthonormal local columns $u_{d,s,k}$ with side index $d=0,1$ (**Computational Sector Separation** <Ref id="17.5.3" label="§17.5.3" />). Each tag term has amplitude $r=1/\sqrt2$, and each Bell pair contributes another factor $r$ to every allowed basis amplitude (**Two Cuts of One Encoder** <Ref id="17.5.1" label="§17.5.1" />). For $s=0$, the two leg bits $a,c$ vary independently across the cut. Thus

$$
\begin{aligned}
U\lvert0\rangle
&=r^3\sum_{x,a,c}\lvert xx;a,a\rangle\otimes\lvert xx;c,c\rangle\\
&=r\sum_x\left(r\sum_a\lvert xx;a,a\rangle\right)
\otimes\left(r\sum_c\lvert xx;c,c\rangle\right)\\
&=r\sum_x u_{0,0,x}\otimes u_{1,0,x}.
\end{aligned}
$$

Only the two values of $x$ label terms after the internal sums.

**II. Two Crossing Bell Pairs**

For $s=1$, both leg bits must agree across the cut. The right tags reverse the left tags, so

$$
\begin{aligned}
U\lvert1\rangle
&=r^3\sum_{x,a,c}\lvert x\bar x;a,c\rangle
\otimes\lvert\bar x x;a,c\rangle\\
&=\frac{r}{2}\sum_{k=(x,a,c)}u_{0,1,k}\otimes u_{1,1,k}.
\end{aligned}
$$

All $2\cdot2\cdot2=8$ triples label distinct columns on each side.

**III. Multiplicities of the Reduced Eigenvalues**

For fixed $s$ let $\alpha_s$ be the common amplitude in its expansion. Tracing out the second side yields

$$
\begin{aligned}
\sum_{k,l}|\alpha_s|^2 u_{0,s,k}u_{0,s,l}^\dagger
\langle u_{1,s,l},u_{1,s,k}\rangle
&=|\alpha_s|^2\sum_k u_{0,s,k}u_{0,s,k}^\dagger .
\end{aligned}
$$

The sum is a projection with one dimension per column. Exchanging sides yields the same count. Since $r^2=1/2$ and $(r/2)^2=1/8$, the two spectra have two entries of $1/2$ and eight entries of $1/8$, respectively, with zeros on the remaining directions.

Q.E.D.

### 17.5.4.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.5.4.2}

:::note[**Lean 4 Encoding of Computational Ranks via Flat Schmidt Expansions**]
:::

Type-theoretic certification of the flat Schmidt expansions of ranks two and eight across cut $A$ established in **Computational Ranks** <Ref id="17.5.4" label="§17.5.4" /> proceeds via the following verification strategy:

1.  **Model:** The unflagged four-site encoder $U$ from **Two Cuts of One Encoder** <Ref id="17.5.1" label="§17.5.1" /> paired with the orthonormal half-space frames from **Computational Sector Separation** <Ref id="17.5.3" label="§17.5.3" />, defining the per-sector slot counts and uniform Schmidt amplitudes $1/\sqrt{r_{b,s}}$.
2.  **Certified Claims:** The certified lemma establishes the exact slot cardinalities ($2$ and $8$ on cut $A$, and $4$ on cut $B$), evaluates the uniform amplitude constants ($1/\sqrt 2$, $1/\sqrt 8$, and $1/2$), and proves that each computational column $U\lvert s\rangle$ equals the equal-weight Schmidt sum over its $2$ or $8$ orthonormal product terms.
3.  **Scope Boundary:** The exported definitions and theorems operate on the concrete finite four-site register (`Quad`) and Boolean cut and sector labels. While the rank counts and uniform amplitudes are computed for both cuts, the Schmidt expansion identity here covers only the computational cut ($b = 0$); the conjugate expansion and partial-trace characteristic polynomials are deferred to **Conjugate Ranks** <Ref id="17.5.6" label="§17.5.6" />.

```lean
module

public import QBDMathlib.Ch17.L17_5_3_ParitySupports

@[expose] public section

namespace QBDMathlib.Ch17.Offset
open Matrix QBDMathlib.Ch16 QBDMathlib.Ch16.Cut
open scoped ComplexOrder
noncomputable section

def rankN (b s : Bool) := Fintype.card (Slots b s)

theorem slotCount (b s : Bool) :
    rankN b s = if b then 4 else if s then 8 else 2 := by
  cases b <;> cases s <;> simp [rankN, Slots, Leg, Bit, Fintype.card_prod]

def term (b s : Bool) (q : Quad) (k : Slots b s) :=
  mode false b s q.1 k * mode true b s q.2 k

def flat (b s : Bool) : ℂ := Real.sqrt (1 / (rankN b s : ℝ))

theorem flatValue (b s : Bool) :
    flat b s = if b then 1/2 else if s then r/2 else r := by
  cases b <;> cases s <;> norm_num [flat, slotCount, r, Real.sqrt_div]
  field_simp
  ring_nf
  have e : Real.sqrt 8 = Real.sqrt 2 * 2 := by
    rw [show (8:ℝ) = 2 * 2^2 by norm_num, Real.sqrt_mul (by norm_num),
      Real.sqrt_sq (by norm_num)]
  simp [e]

theorem bellEntry (x y a b t : Bit) :
    mode false false false ((x,a),(y,b)) t =
      if x = t ∧ y = t ∧ a = b then r else 0 := by
  cases a <;> cases b <;> simp [mode, δ, pt, mul_ite]

theorem collapse (b s : Bool) (i : Slots b s) (f : Slots b s → ℂ)
    (h : ∀ j, j ≠ i → f j = 0) : ∑ k, f k = f i :=
  Finset.sum_eq_single_of_mem i (Finset.mem_univ _) (fun j _ => h j)

theorem computationalRanks (s : Bool) (q : Quad) :
    raw q s = ∑ k, flat false s * term false s q k := by
  obtain ⟨⟨⟨x,a⟩,⟨y,b⟩⟩,⟨⟨z,c⟩,⟨w,d⟩⟩⟩ := q
  cases s
  · rw [collapse false false x]
    · simp only [term, show mode true false false = mode false false false from rfl,
        bellEntry, flatValue, raw]
      simp only [Bool.false_eq_true, ↓reduceIte, Bool.xor_false]
      split_ifs <;> first | grind | rw [rr]; ring
    · intro j h
      change Bit at j
      simp [term, mode, δ, pt]
      grind
  · rw [collapse false true (x,a,b)]
    · simp [raw, term, mode, δ, flatValue, mul_ite]
      split_ifs <;> grind
    · rintro ⟨t,l,m⟩ h
      simp [term, mode, δ, mul_ite]
      grind

end
end QBDMathlib.Ch17.Offset
```

**Verification Summary:**

Across cut $A$, the unflagged computational codewords decompose into uniform Schmidt sums of rank $2$ for $s = 0$ and rank $8$ for $s = 1$. The certificate establishes the explicit bipartite expansion for the unflagged computational basis and does not yet evaluate the reduced-state characteristic polynomials or entropy values. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Computational Ranks** <Ref id="17.5.4" label="§17.5.4" />.

### 17.5.4.3 Commentary: Unequal Ranks on Cut A {#17.5.4.3}

:::info[**Entropy Contrast between Two Flat Sector Spectra**]
:::

Across the partition $XY \mid ZW$, the two computational basis states carry sharply different amounts of cross-cut entanglement. For $s = 0$, the Bell pairs link $X$ with $Y$ and $Z$ with $W$ internally on each side, so only the uniform tag superposition over $x \in \{0, 1\}$ crosses the cut, producing a flat Schmidt spectrum of rank two and entropy $\ln 2$. For $s = 1$, both Bell pairs bridge $XY \mid ZW$ alongside the tag bit, multiplying the flat Schmidt rank to eight and raising the entropy to $3\ln 2$.

That rank contrast is physically crucial because an entropy offset that takes the same value in every sector reduces to a scalar multiple of the identity. The two-versus-eight gap between $s = 0$ and $s = 1$ gives the unflagged encoder a fixed, non-scalar entropy offset diagonal in the computational basis on cut $A$. Its expectation changes with the sector weights even though the encoder stays fixed.

---

### 17.5.5 Lemma: Conjugate Sector Separation {#17.5.5}

:::info[**Conjugate Sectors as Opposite Local Eigenspaces**]
:::

Let $U$ be the unflagged encoder and $C_1=\mathrm{Had}$ the logical Hadamard matrix. Then on each side of $ZY\mid XW$ the local support of $UC_1\lvert s\rangle$ is contained in the $(-1)^s$ eigenspace of the involution

$$
J\lvert tu;a,c\rangle=\lvert\bar t\bar u;c,a\rangle,
\qquad \bar t=t\oplus1 ,
$$

where $t,u$ are the tags and $a,c$ the legs in site order.

### 17.5.5.1 Proof: Conjugate Sector Separation {#17.5.5.1}

:::tip[**Conjugate Sector Test by Simultaneous Tag Complement and Leg Exchange**]
:::

**I. Action on the Encoded Terms**

The local notation lists both tags before the two legs (**Computational Sector Separation** <Ref id="17.5.3" label="§17.5.3" />). Applying $J$ twice restores both tags and both legs. As an involutive permutation of an orthonormal basis, $J$ is unitary and self-adjoint.

For computational input $h$, the tags on $ZY,XW$ are equal within each side, with respective values $x\oplus h,x$ (**Two Cuts of One Encoder** <Ref id="17.5.1" label="§17.5.1" />). The leg matching for $h=0$ sends the ordered pair $(Z,Y)$ to $(W,X)$, while for $h=1$ it sends $(Z,Y)$ to $(X,W)$. Thus reversing the legs on either side exchanges the matchings. Complementing that side's tags changes the relative bit from $h$ to $1-h$. On the first side $x$ stays fixed, and on the second it changes to $\bar x$. All terms have the same amplitude, so either local action maps $U\lvert h\rangle$ to $U\lvert1-h\rangle$.

**II. Signs in the Hadamard Basis**

Write $J_d$ for $J$ acting on side $d$ alone and $\epsilon_s=(-1)^s$. With $r=1/\sqrt2$,

$$
\begin{aligned}
J_d UC_1\lvert s\rangle
&=r\bigl(U\lvert1\rangle+\epsilon_s U\lvert0\rangle\bigr)\\
&=\epsilon_s r\bigl(U\lvert0\rangle+\epsilon_s U\lvert1\rangle\bigr)
=\epsilon_s UC_1\lvert s\rangle .
\end{aligned}
$$

Contracting with any bra on the opposite side leaves the same eigenvalue equation for the local vector.

**III. Gram Entries of the Local Eigenvectors**

Let $\tau(a,c)=(c,a)$ and write $\ell=(a,c)$. On the equal-tag subspace define, for $d=0,1$,

$$
v_{d,s,\ell}=r\bigl(\lvert00;\tau^d\ell\rangle+
\epsilon_s\lvert11;\tau^{d+1}\ell\rangle\bigr).
$$

The involution interchanges the two basis vectors since $\tau^2=I$, so $Jv_{d,s,\ell}=\epsilon_s v_{d,s,\ell}$. The two tag strings are orthogonal and both leg permutations are bijective. Hence

$$
\begin{aligned}
\langle v_{d,s,\ell},v_{d,t,m}\rangle
&=r^2\bigl(\delta_{\ell m}+\epsilon_s\epsilon_t\delta_{\ell m}\bigr)
=\delta_{st}\delta_{\ell m}.
\end{aligned}
$$

The eight vectors span the equal-tag subspace of dimension $2\cdot4$. Its two orthogonal families therefore separate the conjugate sectors on each side.

Q.E.D.

### 17.5.5.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.5.5.2}

:::note[**Lean 4 Encoding of Conjugate Sector Separation via Local Half-Space Involutions**]
:::

Type-theoretic certification of the local involution eigenspace separation and frame orthonormality across cut $B$ established in **Conjugate Sector Separation** <Ref id="17.5.5" label="§17.5.5" /> proceeds via the following verification strategy:

1.  **Model:** The half-space basis register (`Half`) and conjugate ($b = 1$) mode frames from **Two Cuts of One Encoder** <Ref id="17.5.1" label="§17.5.1" />, equipped with a local involution flipping both site tags and exchanging the two leg bits.
2.  **Certified Claims:** The certified lemma establishes that the local half-space transformation is an involution, proves that every conjugate mode vector is an eigenvector of that involution with eigenvalue $(-1)^s$, and computes the full Gram matrix across conjugate sectors to confirm both per-sector orthonormality and cross-sector orthogonality.
3.  **Scope Boundary:** All exported declarations are concrete over the finite half-space register (`Half`) and Boolean side and sector indices, with the Gram-matrix indicator using classical decidability. The certificate validates only the conjugate ($b = 1$) half-space mode frames of the unflagged encoder; the four-site conjugate Schmidt expansion and spectral polynomials are established in **Conjugate Ranks** <Ref id="17.5.6" label="§17.5.6" />.

```lean
module

public import QBDMathlib.Ch17.L17_5_4_ComputationalRanks

@[expose] public section

namespace QBDMathlib.Ch17.Offset
open Matrix QBDMathlib.Ch16 QBDMathlib.Ch16.Cut
open scoped ComplexOrder
noncomputable section

def invol (x : Half) : Half := ((!x.1.1,x.2.2),(!x.2.1,x.1.2))

theorem involSquare : Function.Involutive invol := by
  intro x
  simp [invol]

theorem localInvolution (d s : Bool) (x : Half) (l : Slots true s) :
    mode d true s (invol x) l = sign s * mode d true s x l := by
  have e (t : Bit) (k : Leg) : δ (invol x) (pt t k) = δ x (pt (!t) k.swap) := by
    have h : invol x = pt t k ↔ x = pt (!t) k.swap :=
      involSquare.eq_iff
    simp only [δ, h]
  cases s <;> simp [mode, e, sign, add_comm]
  ring

open scoped Classical in
theorem conjGram (d s t : Bool) (i : Slots true s) (j : Slots true t) :
    ((mode d true s)ᴴ * mode d true t) i j =
      if s = t ∧ (i : Leg) = (j : Leg) then 1 else 0 := by
  simp only [Matrix.mul_apply, conjTranspose_apply]
  simp only [mode]
  rw [dotPair]
  have h (a b : Leg) : flipLeg d a = flipLeg d b ↔ a = b := by
    cases d <;> simp [flipLeg]
  have e (u v : Bit) (a b : Leg) : pt u a = pt v b ↔ u = v ∧ a = b := by
    simp [pt, Prod.ext_iff, and_assoc, and_left_comm]
  cases s <;> cases t <;> by_cases he : (i : Leg) = (j : Leg) <;>
    simp [δ, e, sign, he, mul_add, rr] <;> first | ring1 | grind

end
end QBDMathlib.Ch17.Offset
```

**Verification Summary:**

On either side of cut $B$, the two conjugate sectors lie in opposite $\pm 1$ eigenspaces of a local half-space involution, separating their ranges, while the direct Gram calculation certifies within-sector orthonormality as well as cross-sector orthogonality. This module certifies only the local half-space frames and does not yet verify the full four-site conjugate state expansion. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Conjugate Sector Separation** <Ref id="17.5.5" label="§17.5.5" />.

### 17.5.5.3 Commentary: Readability on Cut B {#17.5.5.3}

:::info[**Local Involutions as Detectors of the Conjugate Sector**]
:::

Rotating the logical input by the Hadamard matrix $C_1 = \mathrm{Had}$ and slicing the same unflagged state across the conjugate cut $ZY \mid XW$ replaces tag-parity detection with a local symmetry operator. The involution $J\lvert tu; a, c\rangle = \lvert \bar t \bar u; c, a\rangle$ flips both local tag qubits and exchanges the two local leg qubits on whichever pair of sites is retained. Each conjugate basis state $U C_1 \lvert s\rangle$ lies entirely inside the $(-1)^s$ eigenspace of $J$ on both $ZY$ and $XW$.

The two conjugate sectors therefore occupy mutually orthogonal local subspaces on both sides of cut $B$, even though they are coherent superpositions of the computational sectors that separated cut $A$. Local readability of a sector label thus depends directly on the chosen cut: the very same unflagged encoder supports recorded cut sectors in two mutually unbiased logical bases across its two bipartitions.

---

### 17.5.6 Lemma: Conjugate Ranks {#17.5.6}

:::info[**Four Equal Schmidt Probabilities from Orthogonal Conjugate Sector Terms**]
:::

Let $U$ be the unflagged encoder and $C_1=\mathrm{Had}$. Then for either bit $s$ the state $UC_1\lvert s\rangle$ on $ZY\mid XW$ has a flat Schmidt spectrum of rank four, with each nonzero probability equal to $1/4$.

### 17.5.6.1 Proof: Conjugate Ranks {#17.5.6.1}

:::tip[**Schmidt Decomposition by Matching Tag Patterns to Local Eigenvectors**]
:::

**I. Tag and Leg Constraints**

Write $t,u$ for the common tags on $ZY,XW$ respectively and $\tau$ for the swap of a leg pair. The computational bit is $h=t\oplus u$ since $u=x$ and $t=x\oplus h$ (**Two Cuts of One Encoder** <Ref id="17.5.1" label="§17.5.1" />). For a left leg pair $k$, the right pair is $\tau k$ at $h=0$ and $k$ at $h=1$ (**Conjugate Sector Separation** <Ref id="17.5.5" label="§17.5.5" />). Each allowed term has amplitude $r^3$ before the Hadamard coefficient $r\epsilon_s^h$, where $r=1/\sqrt2$ and $\epsilon_s=(-1)^s$. In cut order this yields

$$
UC_1\lvert s\rangle
=\frac14\sum_{t,u,k}\epsilon_s^{t\oplus u}
\lvert tt;k\rangle\otimes\lvert uu;\tau^{1+t+u}k\rangle .
$$

**II. Factorization of the Four Tag Patterns**

For fixed $t$ substitute $k=\tau^t\ell$, a bijection. Then $\tau^{1+t+u}k=\tau^{1+u}\ell$ and $\epsilon_s^{t\oplus u}=\epsilon_s^t\epsilon_s^u$. Summing the two tags independently includes the four pairs $(0,0),(0,1),(1,0),(1,1)$ once each,

$$
\begin{aligned}
UC_1\lvert s\rangle
&=\frac14\sum_\ell
\left(\sum_t\epsilon_s^t\lvert tt;\tau^t\ell\rangle\right)
\otimes\left(\sum_u\epsilon_s^u\lvert uu;\tau^{1+u}\ell\rangle\right)\\
&=\frac{1}{4r^2}\sum_\ell v_{0,s,\ell}\otimes v_{1,s,\ell}
=\frac12\sum_\ell v_{0,s,\ell}\otimes v_{1,s,\ell}.
\end{aligned}
$$

**III. Spectrum on Either Side**

For orthonormal column families $w_i,z_i$ on two sides of dimension $D$, consider $\psi=\sum_{i=1}^n\sqrt{q_i}\,w_i\otimes z_i$ with $q_i\ge0$. Contraction of the second index yields

$$
\sum_{i,j}\sqrt{q_iq_j}\,w_iw_j^\dagger\langle z_j,z_i\rangle
=\sum_i q_i w_iw_i^\dagger .
$$

This matrix acts by $q_i$ on $w_i$ and by zero on the orthogonal complement. Its characteristic polynomial is $\lambda^{D-n}\prod_i(\lambda-q_i)$, also valid with the two sides exchanged. The local Gram entries are those of orthonormal columns (**Conjugate Sector Separation** <Ref id="17.5.5" label="§17.5.5" />). Here $D=16$ and $\ell$ ranges over four bit pairs, so the polynomial is $\lambda^{12}(\lambda-1/4)^4$. Thus $n_{1s}=4$ for both conjugate sectors.

Q.E.D.

### 17.5.6.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.5.6.2}

:::note[**Lean 4 Encoding of Conjugate Ranks via Unified Schmidt Characteristic Polynomials**]
:::

Type-theoretic certification of the rank-four flat conjugate spectra and unified partial-trace characteristic polynomials established in **Conjugate Ranks** <Ref id="17.5.6" label="§17.5.6" /> proceeds via the following verification strategy:

1.  **Model:** The unflagged four-site encoder $U$ rotated by $\mathrm{Had}$ and site permutation $R$ from **Two Cuts of One Encoder** <Ref id="17.5.1" label="§17.5.1" />, combining the computational and conjugate half-space frames from **Conjugate Sector Separation** <Ref id="17.5.5" label="§17.5.5" />.
2.  **Certified Claims:** The certified lemma unifies frame isometry and cross-sector orthogonality across both cuts, proves the equal-weight rank-four Schmidt expansion of $R U \mathrm{Had}\lvert s\rangle$ across cut $B$ and its unified form across both cuts, establishes a general characteristic-polynomial formula for pure-state partial traces with orthonormal Schmidt frames, and specializes it to verify the exact flat reduced spectra of ranks $2$, $8$, and $4$ on both sides of each cut.
3.  **Scope Boundary:** The general Schmidt-spectrum theorem is polymorphic over finite types $A, I$ with decidable equality, isometric frames $W, V$, and non-negative weights $q$, whereas the remaining exports specialize to the concrete unflagged register (`Half`, `Quad`) and Boolean cut/side/sector indices. Branch flags, mixed-weight combinations $E_p$, and von Neumann entropy formulas lie outside this unflagged certificate.

```lean
module

public import QBDMathlib.Ch17.L17_5_5_LocalInvolution

@[expose] public section

namespace QBDMathlib.Ch17.Offset
open Matrix QBDMathlib.Ch16 QBDMathlib.Ch16.Cut
open scoped ComplexOrder
noncomputable section

theorem modeIso (d b s : Bool) : (mode d b s)ᴴ * mode d b s = 1 := by
  cases b
  · exact compIso d s
  ext i j
  rw [conjGram, Matrix.one_apply]
  simp

theorem modeOrth (d b s t : Bool) (h : s ≠ t) :
    (mode d b s)ᴴ * mode d b t = 0 := by
  cases b
  · cases s <;> cases t <;> try contradiction
    · exact paritySupports d
    simpa using congrArg Matrix.conjTranspose (paritySupports d)
  ext i j
  rw [conjGram]
  simp [h]

set_option maxHeartbeats 1500000 in
theorem conjugateRanks (s : Bool) (q : Quad) :
    (raw * basis true) (turn q) s = ∑ k, flat true s * term true s q k := by
  obtain ⟨⟨⟨x,a⟩,⟨y,b⟩⟩,⟨⟨z,c⟩,⟨w,d⟩⟩⟩ := q
  rw [Matrix.mul_apply, Fintype.sum_bool, collapse true s (flipLeg x (a,b))]
  · cases x <;> cases z <;> cases s <;>
      simp [turn, raw, basis, term, mode, pt, δ, flatValue, sign, flipLeg,
        ite_mul, mul_ite, div_mul_eq_mul_div, rr] <;>
      split_ifs <;> grind
  · rintro ⟨u,v⟩ h
    cases x <;> simp [term, mode, δ, pt, flipLeg, mul_ite, ite_mul] at * <;> grind

theorem expansion (b s : Bool) (q : Quad) :
    (raw * basis b) (order b q) s = ∑ k, flat b s * term b s q k := by
  cases b
  · change (raw * (1 : Op Bit)) q s = _
    rw [Matrix.mul_one]
    exact computationalRanks s q
  exact conjugateRanks s q

/-- Characteristic polynomial of a pure-state partial trace, including the null space. -/
theorem schmidtSpectrum {A I : Type} [Fintype A] [DecidableEq A] [Fintype I] [DecidableEq I]
    (W V : Matrix A I ℂ) (hw : Wᴴ * W = 1) (hv : Vᴴ * V = 1)
    (q : I → ℝ) (hq : ∀ i, 0 ≤ q i) (ψ : A → A → ℂ)
    (he : ∀ a b, ψ a b = ∑ i, (Real.sqrt (q i) : ℂ) * W a i * V b i) :
    (Matrix.of fun a b => ∑ z, star (ψ b z) * ψ a z).charpoly =
      Polynomial.X ^ (Fintype.card A - Fintype.card I) *
        ∏ i, (Polynomial.X - Polynomial.C (q i : ℂ)) := by
  rw [← isometric_diagonal_spectrum W hw (fun i => (q i : ℂ)) (iso_card _ hw)]
  congr 1
  ext a b
  simp only [Matrix.of_apply, he]
  rw [contract V V (fun i => i) (fun i => i) (fun i => (Real.sqrt (q i) : ℂ) * W b i)
    (fun i => (Real.sqrt (q i) : ℂ) * W a i), hv, Matrix.mul_apply]
  apply Finset.sum_congr rfl
  intro i _
  simp [Matrix.one_apply, star_mul]
  have h : (Real.sqrt (q i) : ℂ) * (Real.sqrt (q i) : ℂ) = q i := by
    rw [← Complex.ofReal_mul, Real.mul_self_sqrt (hq i)]
  conv_rhs => rw [← h]
  ring

def rawSide (d b s : Bool) (a z : Half) :=
  (raw * basis b) (order b (if d then (z,a) else (a,z))) s

theorem flatSpectrum (d b s : Bool) :
    (Matrix.of fun a c => ∑ z, star (rawSide d b s c z) * rawSide d b s a z).charpoly =
      Polynomial.X ^ (Fintype.card Half - rankN b s) *
        ∏ _i : Slots b s, (Polynomial.X - Polynomial.C ((1 / (rankN b s : ℝ) : ℝ) : ℂ)) := by
  apply schmidtSpectrum (mode d b s) (mode (!d) b s) (modeIso _ _ _) (modeIso _ _ _)
    (fun _ => 1 / (rankN b s : ℝ)) (fun _ => by positivity)
  intro a z
  unfold rawSide
  rw [expansion]
  apply Finset.sum_congr rfl
  intro i _
  cases d <;> simp [term, flat] <;> ring

end
end QBDMathlib.Ch17.Offset
```

**Verification Summary:**

Across cut $B$, both conjugate sectors of the unflagged encoder have uniform Schmidt spectra of rank $4$, matching the exact characteristic polynomials of their reduced density matrices on either side. This result describes only the unflagged encoder before combining the two weighted branches with site flags. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Conjugate Ranks** <Ref id="17.5.6" label="§17.5.6" />.

### 17.5.6.3 Commentary: Equal Ranks on Cut B {#17.5.6.3}

:::info[**Equal Entropies despite Distinguishable Conjugate Sectors**]
:::

Although the local involution $J$ distinguishes $U C_1 \lvert 0\rangle$ from $U C_1 \lvert 1\rangle$ cleanly on both sides of $ZY \mid XW$, both conjugate sectors produce the exact same flat Schmidt spectrum of rank four, with four equal probabilities of $1/4$ and identical cross-cut entropy $2\ln 2$. Across cut $B$, the unflagged encoder $U$ therefore yields a purely scalar entropy offset proportional to the logical identity, which commutes trivially with every logical operator on the qubit.

This flat-rank tie demonstrates that locally distinguishable sectors in a conjugate basis do not by themselves generate a noncommuting entropy offset across the cut. Obtaining a nontrivial operator aligned with the conjugate basis on cut $B$ requires combining $U$ with a second branch that transfers the unequal two-versus-eight rank contrast onto the partition $ZY \mid XW$ without destroying local sector orthogonality.

---

### 17.5.7 Lemma: Flagged Isometry {#17.5.7}

:::info[**Normalization of the Coherent Encoder from Orthogonal Flags**]
:::

Let $U$ be the unflagged qubit encoder, $R$ the exchange of sites $X,Z$ and $0\le p\le1$. Then the coherent map

$$
E_p=\sqrt p\,\lvert0000\rangle_{\mathrm{flag}}\otimes U
+\sqrt{1-p}\,\lvert1111\rangle_{\mathrm{flag}}\otimes R U\,\mathrm{Had}
$$

is an isometry from the logical qubit to the four physical sites.

### 17.5.7.1 Proof: Flagged Isometry {#17.5.7.1}

:::tip[**Sector Gram Identity through Orthogonal Flag Inclusions**]
:::

**I. Orthonormal Columns with Flags**

Put $q_0=p$, $q_1=1-p$. Write $w_{d,b,s,k}$ for the unflagged local columns on side $d$ of cut $b$, with $k$ ranging over the $n_{bs}$ terms of sector $s$. For $b=0$ these are the computational columns (**Computational Sector Separation** <Ref id="17.5.3" label="§17.5.3" />). For $b=1$ they are the conjugate eigenvectors (**Conjugate Sector Separation** <Ref id="17.5.5" label="§17.5.5" />). Each family is orthonormal and opposite sectors are orthogonal on either side.

Let $J_f$ insert flag $f$ at both sites on a side. For basis vectors $a,c$ of the unflagged side,

$$
\langle J_f a,J_g c\rangle=\delta_{fg}\langle a,c\rangle,
\qquad J_f^\dagger J_g=\delta_{fg}I .
$$

For a fixed cut define the flagged columns

$$
W_{d,b,s;f,k}=J_f w_{d,b\oplus f,s,k}.
$$

Their inner products vanish for different flags. For equal flags the unflagged Gram entries vanish for different sectors and reduce to $\delta_{kl}$ within a sector. These columns supply the two local frames of a recorded cut with one-dimensional logical factors on both sides (**Recorded Cut Sectors** <Ref id="16.7.1" label="§16.7.1" />).

**II. Normalized Weights in Each Sector**

The computational multiplicities are $n_{00}=2,n_{01}=8$ (**Computational Ranks** <Ref id="17.5.4" label="§17.5.4" />) and the conjugate multiplicities are $n_{10}=n_{11}=4$ (**Conjugate Ranks** <Ref id="17.5.6" label="§17.5.6" />). Assign weight $\mu_{bs}(f,k)=q_f/n_{b\oplus f,s}$ to each column pair. Both numerators are nonnegative and

$$
\sum_{f,k}\mu_{bs}(f,k)
=\sum_{f=0}^1 n_{b\oplus f,s}\frac{q_f}{n_{b\oplus f,s}}
=p+(1-p)=1 .
$$

This normalization includes the cases in which a whole branch has zero weight.

**III. Inner Products of the Encoded Bits**

In cut A order, the unflagged first branch uses the computational expansion. The exchange $R$ places the conjugate expansion in that same order for the second branch. Thus

$$
E_p\lvert s\rangle=\sum_{f,k}\sqrt{\mu_{0s}(f,k)}
\,W_{0,0,s;f,k}\otimes W_{1,0,s;f,k}.
$$

Writing $i=(f,k)$ and $j=(g,l)$, the Gram entries are

$$
\begin{aligned}
\langle s\rvert E_p^\dagger E_p\lvert t\rangle
&=\sum_{i,j}\sqrt{\mu_{0s}(i)\mu_{0t}(j)}
\prod_{d=0}^1\langle W_{d,0,s;i},W_{d,0,t;j}\rangle\\
&=\begin{cases}
0 & s\ne t,\\
\sum_i\mu_{0s}(i)=1 & s=t .
\end{cases}
\end{aligned}
$$

Hence $E_p^\dagger E_p=I$ throughout the closed interval.

Q.E.D.

### 17.5.7.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.5.7.2}

:::note[**Lean 4 Encoding of Flagged Isometry via Orthogonal Flag Inclusions**]
:::

Type-theoretic certification of the isometric identity $E_p^\dagger E_p = I$ for the flagged two-branch encoder established in **Flagged Isometry** <Ref id="17.5.7" label="§17.5.7" /> proceeds via the following verification strategy:

1.  **Model:** The flagged four-site register (`Side`, `World`), branch weight structure with $0 \le p \le 1$, and cut-indexed recorded-sector code from **Two Cuts of One Encoder** <Ref id="17.5.1" label="§17.5.1" />, lifting the unflagged mode frames from **Conjugate Ranks** <Ref id="17.5.6" label="§17.5.6" /> via orthogonal flag inclusions.
2.  **Certified Claims:** The certified lemma establishes orthogonality of the flag-inclusion isometries, derives the full Gram matrix of the flagged half-space frames across branches and sectors, verifies normalization and non-negativity of the weighted branch spectrum, assembles a valid cut-sector code with singleton logical legs for each cut $b$, and certifies that the physical encoder satisfies $E_p^\dagger E_p = I$.
3.  **Scope Boundary:** All exported theorems are parameterized by a real weight $p \in [0, 1]$ packaged in the unit-interval structure (`Weight`) over the concrete flagged four-site register (`Side`, `World`). The assembled code supplies both left- and right-side isometry and cross-sector orthogonality fields, while the physical isometry theorem specializes to the $b = 0$ coordinate representation and invokes only the retained-side orthogonality of the assembled encoder; identification of the two cut representations as rotations of one physical isometry is deferred to **Spectral Exchange** <Ref id="17.5.8" label="§17.5.8" />.

```lean
module

public import QBDMathlib.Ch17.L17_5_6_ConjugateRanks

@[expose] public section

namespace QBDMathlib.Ch17.Offset
open Matrix QBDMathlib.Ch16 QBDMathlib.Ch16.Cut
open scoped ComplexOrder
noncomputable section

def mark (f : Bool) (x : Half) : Side := ((f,x.1),(f,x.2))
def drop (x : Side) : Half := (x.1.2,x.2.2)
def flags (x : Side) := (x.1.1,x.2.1)
def incl (f : Bool) : Matrix Side Half ℂ := fun a x => δ a (mark f x)

theorem inclGram (f g : Bool) : (incl f)ᴴ * incl g = if f = g then 1 else 0 := by
  ext i j
  simp only [Matrix.mul_apply, conjTranspose_apply]
  rw [Finset.sum_eq_single (mark f i)]
  · obtain ⟨x,y⟩ := i
    obtain ⟨u,v⟩ := j
    by_cases h : f = g <;> simp [incl, δ, mark, h, Matrix.one_apply]
  · intro a _ ha
    simp [incl, δ, ha]
  · simp

abbrev Index (b s : Bool) := Σ f : Bool, Slots (b ^^ f) s
def frame (d b s : Bool) : Matrix Side (Index b s) ℂ :=
  fun a k => (incl k.1 * mode d (b ^^ k.1) s) a k.2

open scoped Classical in
theorem frameGram (d b s t : Bool) (i : Index b s) (j : Index b t) :
    ((frame d b s)ᴴ * frame d b t) i j =
      if s = t ∧ HEq i j then 1 else 0 := by
  classical
  obtain ⟨f,i⟩ := i
  obtain ⟨g,j⟩ := j
  change ((incl f * mode d (b ^^ f) s)ᴴ * (incl g * mode d (b ^^ g) t)) i j = _
  rw [conjTranspose_mul, Matrix.mul_assoc, ← Matrix.mul_assoc (incl f)ᴴ, inclGram]
  by_cases h : f = g
  · subst g
    rw [ite_eq_left rfl, Matrix.one_mul]
    by_cases e : s = t
    · subst t
      rw [modeIso, Matrix.one_apply]
      simp
    rw [modeOrth _ _ _ _ e]
    simp [e]
  rw [ite_eq_right h, Matrix.zero_mul, Matrix.mul_zero]
  by_cases e : s = t
  · subst t
    simp [h]
  simp [e]

def prob (p : ℝ) (f : Bool) := if f then 1-p else p
def spectrum (p : ℝ) (b s : Bool) (i : Index b s) :=
  prob p i.1 / rankN (b ^^ i.1) s

theorem spectrumNorm (p : ℝ) (b s : Bool) : ∑ i, spectrum p b s i = 1 := by
  rw [Fintype.sum_sigma]
  simp only [spectrum, Finset.sum_const, Finset.card_univ, nsmul_eq_mul,
    show ∀ b s, Fintype.card (Slots b s) = rankN b s from fun _ _ => rfl]
  simp only [Fintype.sum_bool, prob, slotCount]
  cases b <;> cases s <;> norm_num [Slots, Leg, Bit] <;> ring

structure Weight where
  val : ℝ
  lo : 0 ≤ val
  hi : val ≤ 1

theorem probNN (p : Weight) (f : Bool) : 0 ≤ prob p.val f := by
  cases f
  · exact p.lo
  exact sub_nonneg.mpr p.hi

def idx (b s : Bool) := (Fintype.equivFin (Index b s)).symm
def col (d b s : Bool) : Matrix Side (Fin 1 × Fin (Fintype.card (Index b s))) ℂ :=
  fun a i => frame d b s a (idx b s i.2)


theorem colIso (d b s : Bool) : (col d b s)ᴴ * col d b s = 1 := by
  ext ⟨i,k⟩ ⟨j,l⟩
  change ((frame d b s)ᴴ * frame d b s) (idx b s k) (idx b s l) = _
  rw [frameGram, Matrix.one_apply]
  simp [Subsingleton.elim i j]

theorem colOrth (d b s t : Bool) (h : s ≠ t) : (col d b s)ᴴ * col d b t = 0 := by
  ext i j
  change ((frame d b s)ᴴ * frame d b t) (idx b s i.2) (idx b t j.2) = _
  rw [frameGram]
  simp [h]

def model (p : Weight) (b : Bool) : Code Bit Side Side where
  l _ := 1
  r _ := 1
  d s := Fintype.card (Index b s)
  μ s i := spectrum p.val b s (idx b s i)
  nonneg s i := div_nonneg (probNN p _) (by positivity)
  norm s := (idx b s).sum_comp (spectrum p.val b s) |>.trans (spectrumNorm _ _ _)
  W := col false b
  V := col true b
  left := colIso false b
  right := colIso true b
  leftOrth := colOrth false b
  rightOrth := colOrth true b

def label (p : Weight) (b : Bool) : Bit ≃ Logical (model p b) where
  toFun s := ⟨s,(0 : Fin 1),(0 : Fin 1)⟩
  invFun x := x.1
  left_inv _ := rfl
  right_inv := by
    rintro ⟨s,i,j⟩
    change Fin 1 at i j
    simp [Subsingleton.elim i 0, Subsingleton.elim j 0]

def coordinates (p : Weight) (b : Bool) : Matrix World Bit ℂ :=
  (encoder (model p b)).submatrix (Equiv.refl World) (label p b)

def physical (p : Weight) := coordinates p false

theorem flaggedIsometry (p : Weight) : (physical p)ᴴ * physical p = 1 := by
  rw [physical, coordinates, conjTranspose_submatrix, submatrix_mul_equiv,
    encoder_isometry]
  ext i j
  simp [Matrix.one_apply]

end
end QBDMathlib.Ch17.Offset
```

**Verification Summary:**

Attaching orthogonal four-site branch flags to the two unflagged encodings yields a valid recorded-sector code on each cut whose physical coordinate map $E_p$ is an exact isometry for every $p \in [0, 1]$. This step verifies isometry of the assembled physical map but does not yet equate the two cut models up to site permutation and Hadamard basis change. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Flagged Isometry** <Ref id="17.5.7" label="§17.5.7" />.

### 17.5.7.3 Commentary: Common Encoding across Cuts {#17.5.7.3}

:::info[**Role of Orthogonal Flags in Combining Two Encoding Branches**]
:::

Coherently superposing the unflagged encoder $U$ with the site-swapped, Hadamard-rotated branch $R U \mathrm{Had}$ via global flag states $\lvert 0000\rangle_{\mathrm{flag}}$ and $\lvert 1111\rangle_{\mathrm{flag}}$ yields a single exact isometry $E_p$ for every weight $0 \le p \le 1$. Because the orthogonal flag vectors $\lvert 0000\rangle$ and $\lvert 1111\rangle$ eliminate all cross-branch inner products while $p + (1 - p) = 1$ normalizes the sum, $E_p$ preserves all logical inner products and relative phases without distorting either branch.

The two orthogonal four-site strings encode the branch labels. Their coherent superposition with the corresponding payloads forms a single joint state. Any one site can read the branch label from its flag, but that flag alone reveals no relative phase between the branches. On either cut, tracing out the opposite pair removes the interference terms because that pair also carries orthogonal flags. The same encoder therefore supports both local sector decompositions.

---

### 17.5.8 Lemma: Spectral Exchange {#17.5.8}

:::info[**Exchange of Flat Sector Spectra through Branch Rotation**]
:::

Let $0\le p\le1$, let $E_p$ be the coherent flagged encoder and set $C_0=I$, $C_1=\mathrm{Had}$, $n_{00}=2$, $n_{01}=8$ and $n_{10}=n_{11}=4$. Then on either side of cut $b$ the reduced spectrum of $E_p C_b\lvert s\rangle$ is the following list padded with zeros to dimension $64$,

$$
\mu_{bs}=
\left(
\underbrace{\frac{p}{n_{bs}},\ldots,\frac{p}{n_{bs}}}_{n_{bs}},
\underbrace{\frac{1-p}{n_{1-b,s}},\ldots,\frac{1-p}{n_{1-b,s}}}_{n_{1-b,s}}
\right).
$$

### 17.5.8.1 Proof: Spectral Exchange {#17.5.8.1}

:::tip[**Branch Rotation by Site Exchange and Logical Hadamard**]
:::

**I. Composition of the Two Changes of Order**

Let $R^b$ put the sites in cut order, exchanging $X,Z$ when $b=1$ (**Two Cuts of One Encoder** <Ref id="17.5.1" label="§17.5.1" />). The exchange leaves the uniform flag string $\lvert f f f f\rangle$ unchanged. Since $R^2=I$ and

$$
C_1^2=\frac12
\begin{pmatrix}1&1\\1&-1\end{pmatrix}
\begin{pmatrix}1&1\\1&-1\end{pmatrix}=I ,
$$

the branch with flag $f$ uses $R^bR^f=R^{b\oplus f}$ and $C_f C_b=C_{b\oplus f}$. With $q_0=p,q_1=1-p$ this yields

$$
R^b E_p C_b\lvert s\rangle
=\sum_f\sqrt{q_f}\,\lvert f f f f\rangle_{\mathrm{flag}}
\otimes R^{b\oplus f}U C_{b\oplus f}\lvert s\rangle .
$$

**II. Schmidt Coefficients in Cut Coordinates**

Put $a=b\oplus f$. For $a=0$ the common amplitude is $1/\sqrt{n_{0s}}$ (**Computational Ranks** <Ref id="17.5.4" label="§17.5.4" />). For $a=1$ it is $1/\sqrt{n_{1s}}=1/2$ (**Conjugate Ranks** <Ref id="17.5.6" label="§17.5.6" />). Inserting the two local flags on each side yields the orthonormal columns $W_{d,b,s;f,k}$ (**Flagged Isometry** <Ref id="17.5.7" label="§17.5.7" />). Hence

$$
R^b E_p C_b\lvert s\rangle
=\sum_f\sum_{k=1}^{n_{b\oplus f,s}}
\sqrt{\frac{q_f}{n_{b\oplus f,s}}}\,
W_{0,b,s;f,k}\otimes W_{1,b,s;f,k},
$$

where the inner index enumerates the unflagged terms. For $b=0$ the two flags use cuts A and B in that order. For $b=1$ the order reverses.

**III. Eigenvalues Including the Endpoints**

Tracing out the other side sets the two flag indices and the two column indices equal. The remaining operator on side $d$ is

$$
\sum_{f,k}\frac{q_f}{n_{b\oplus f,s}}\,
W_{d,b,s;f,k}W_{d,b,s;f,k}^\dagger .
$$

Each side has dimension $8^2=64$. The displayed columns account for $n_{bs}+n_{1-b,s}$ eigenvalues with their multiplicities, and the orthogonal complement contributes only zeros. For $0<p<1$ every listed weight is positive. At $p=0$ only the $n_{1-b,s}$ terms of flag one survive, and at $p=1$ only the $n_{bs}$ terms of flag zero survive.

Q.E.D.

### 17.5.8.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.5.8.2}

:::note[**Lean 4 Encoding of Spectral Exchange via Branch-Flagged Basis Rotation**]
:::

Type-theoretic certification of the coherent branch decomposition and cut-rotation identity for $E_p$ established in **Spectral Exchange** <Ref id="17.5.8" label="§17.5.8" /> proceeds via the following verification strategy:

1.  **Model:** The flagged four-site register (`Side`, `World`), site-permutation equivalence, coherent branch matrices, and cut-indexed recorded-sector codes from **Two Cuts of One Encoder** <Ref id="17.5.1" label="§17.5.1" /> and **Flagged Isometry** <Ref id="17.5.7" label="§17.5.7" />.
2.  **Certified Claims:** The certified lemma establishes the flag-conditioned frame values and factored Schmidt amplitudes, proves that $E_p$ equals the coherent sum of the two flagged branches, verifies that the second-cut code coordinates coincide with $E_p \mathrm{Had}$ composed with the site swap $R$, derives the exact partial-trace characteristic polynomial of every sector on either side of either cut, and proves strict positivity of all Schmidt weights for $0 < p < 1$.
3.  **Scope Boundary:** The exported theorems are parameterized by a unit-interval weight $p \in [0, 1]$ (`Weight`) and Boolean cut, side, branch, and sector labels over the concrete four-site flagged register (`World`), with strict positivity of the spectrum additionally requiring $0 < p < 1$. Recovery channels, logical algebras, and entropy-offset operators are certified in the subsequent modules rather than here.

```lean
module

public import QBDMathlib.Ch17.L17_5_7_FlaggedIsometry

@[expose] public section

namespace QBDMathlib.Ch17.Offset
open Matrix QBDMathlib.Ch16 QBDMathlib.Ch16.Cut
open scoped ComplexOrder
noncomputable section

def erase (q : World) : Quad := (drop q.1, drop q.2)
def hasFlag (q : World) (f : Bool) : Prop :=
  flags q.1 = (f,f) ∧ flags q.2 = (f,f)
instance (q : World) (f : Bool) : Decidable (hasFlag q f) := by unfold hasFlag; infer_instance

def branch (p : Weight) (f : Bool) : Matrix World Bit ℂ :=
  fun q s => if hasFlag q f then (Real.sqrt (prob p.val f) : ℂ) *
    (raw * basis f) (order f (erase q)) s else 0

theorem frameValue (d b s f : Bool) (k : Slots (b ^^ f) s) (a : Side) :
    frame d b s a ⟨f,k⟩ = if flags a = (f,f) then mode d (b ^^ f) s (drop a) k else 0 := by
  unfold frame
  rw [Matrix.mul_apply, Finset.sum_eq_single (drop a)]
  · obtain ⟨⟨u,x⟩,⟨v,y⟩⟩ := a
    simp [incl, δ, mark, flags, drop, ite_mul]
  · intro x _ hx
    have h : a ≠ mark f x := by
      rintro rfl
      exact hx rfl
    simp [incl, δ, h]
  · simp

theorem ampSplit (p : Weight) (b s f : Bool) (k : Slots (b ^^ f) s) :
    (Real.sqrt (spectrum p.val b s ⟨f,k⟩) : ℂ) =
      (Real.sqrt (prob p.val f) : ℂ) * flat (b ^^ f) s := by
  unfold spectrum flat
  rw [Real.sqrt_div (probNN p f), Real.sqrt_div zero_le_one, Real.sqrt_one]
  simp only [ Complex.ofReal_mul, Complex.ofReal_inv, div_eq_mul_inv, one_mul]

theorem shifted (b : Bool) (q : World) :
    erase (order b q) = order b (erase q) := by cases b <;> rfl

theorem hasShift (b f : Bool) (q : World) :
    hasFlag (order b q) f ↔ hasFlag q f := by
  cases b
  · rfl
  change hasFlag (turn q) f ↔ _
  simp [hasFlag, turn, flags, and_assoc, and_left_comm]

theorem branchExpansion (p : Weight) (b s f : Bool) (q : World) :
    (branch p f * basis b) (order b q) s =
      ∑ k : Slots (b ^^ f) s, (Real.sqrt (spectrum p.val b s ⟨f,k⟩) : ℂ) *
        frame false b s q.1 ⟨f,k⟩ * frame true b s q.2 ⟨f,k⟩ := by
  rw [Matrix.mul_apply]
  simp only [branch, hasShift, shifted, frameValue, ampSplit]
  by_cases h : hasFlag q f
  · simp only [ite_eq_left h, ite_eq_left h.1, ite_eq_left h.2, mul_assoc, ← Finset.mul_sum]
    rw [← Matrix.mul_apply, Matrix.mul_assoc, basisMul]
    have he : order f (order b (erase q)) = order (b ^^ f) (erase q) := by
      cases b <;> cases f <;> rfl
    rw [he, expansion]
    simp only [term, erase, ← Finset.mul_sum]
  · rw [hasFlag] at h
    simp only [hasFlag, ite_eq_right h]
    by_cases e : flags q.1 = (f,f)
    · simp [mt (And.intro e) h]
    simp [e]

theorem fromBranches (p : Weight) (b : Bool) :
    coordinates p b = ((branch p true + branch p false) * basis b).submatrix
      (order b) (Equiv.refl Bit) := by
  ext q s
  rw [Matrix.add_mul, submatrix_apply, Matrix.add_apply, Equiv.refl_apply,
    branchExpansion, branchExpansion]
  let g : Index b s → ℂ := fun i => (Real.sqrt (spectrum p.val b s i) : ℂ) *
    frame false b s q.1 i * frame true b s q.2 i
  change (∑ k, g (idx b s k)) = _
  rw [(idx b s).sum_comp g, Fintype.sum_sigma, Fintype.sum_bool]

theorem coherent (p : Weight) : physical p = branch p true + branch p false := by
  rw [physical, fromBranches]
  change (((branch p true + branch p false) * (1 : Op Bit)).submatrix (Equiv.refl World) (Equiv.refl Bit)) = _
  rw [Matrix.mul_one]
  rfl

theorem spectralExchange (p : Weight) (b : Bool) :
    coordinates p b = (physical p * basis b).submatrix (order b) (Equiv.refl Bit) := by
  rw [coherent, fromBranches]

def sector (p : Weight) (d b s : Bool) (a z : Side) :=
  (physical p * basis b) (order b (if d then (z,a) else (a,z))) s

theorem flaggedSpectrum (p : Weight) (d b s : Bool) :
    (Matrix.of fun a c => ∑ z, star (sector p d b s c z) * sector p d b s a z).charpoly =
      Polynomial.X ^ (Fintype.card Side - Fintype.card (Index b s)) *
        ∏ i, (Polynomial.X - Polynomial.C (spectrum p.val b s i : ℂ)) := by
  have iso (u : Bool) : (frame u b s)ᴴ * frame u b s = 1 := by
    ext i j
    rw [frameGram, Matrix.one_apply]
    simp
  apply schmidtSpectrum (frame d b s) (frame (!d) b s) (iso _) (iso _)
    (spectrum p.val b s) (fun _ => div_nonneg (probNN p _) (by positivity))
  intro a z
  let q := if d then (z,a) else (a,z)
  change ((physical p * basis b).submatrix (order b) (Equiv.refl Bit)) q s = _
  rw [← spectralExchange]
  let g : Index b s → ℂ := fun i => (Real.sqrt (spectrum p.val b s i) : ℂ) *
    frame false b s q.1 i * frame true b s q.2 i
  change (∑ k, g (idx b s k)) = _
  rw [(idx b s).sum_comp g]
  apply Finset.sum_congr rfl
  intro i _
  cases d <;> simp [g,q]
  ring

theorem spectrumPositive (p : Weight) (lo : 0 < p.val) (hi : p.val < 1)
    (b s : Bool) (i : Index b s) : 0 < spectrum p.val b s i := by
  apply div_pos
  · unfold prob
    split
    · exact sub_pos.mpr hi
    exact lo
  rw [slotCount]
  split_ifs <;> norm_num

end
end QBDMathlib.Ch17.Offset
```

**Verification Summary:**

One physical isometry $E_p$ realizes both cut-sector codes simultaneously: applying the Hadamard basis change and site swap $R$ exchanges the roles of the two branches and swaps the rank-$(2, 8)$ and rank-$(4, 4)$ contributions across the two cuts. This identity certifies the exact bipartite spectra of $E_p$ across both cuts without yet constructing the recovery channels or computing the resulting entropy offsets. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Spectral Exchange** <Ref id="17.5.8" label="§17.5.8" />.

### 17.5.8.3 Commentary: Effect of the Branch Rotation {#17.5.8.3}

:::info[**Exchange of Sector Spectra inside a Single Encoding**]
:::

Exchanging sites $X$ and $Z$ via $R$ maps cut $XY \mid ZW$ directly onto cut $ZY \mid XW$, while precomposing with the logical Hadamard gate exchanges the computational basis with the conjugate basis. Inside the flagged encoder $E_p$, the two orthogonal flag branches therefore trade their spectral roles whenever the observer switches from cut $b = 0$ to cut $b = 1$: the $p$-branch contributes a flat block of length $n_{bs}$ with weights $p / n_{bs}$, and the $(1 - p)$-branch contributes a flat block of length $n_{1-b,s}$ with weights $(1 - p) / n_{1-b,s}$.

Because the orthogonal flags prevent the two branches from interfering on either side of the cut, the full reduced spectrum $\mu_{bs}$ is simply the disjoint concatenation of those two flat blocks padded with zeros. For interior weights, both cuts inherit the unequal sector entropies of the computational branch, weighted by $p$ on cut $A$ and by $1 - p$ on cut $B$. At an endpoint the zero-weight block drops out of the support entirely.

---

### 17.5.9 Lemma: Diagonal Reference Recovery {#17.5.9}

:::info[**Recovery of Diagonal Reference Blocks by Local Sector Measurements**]
:::

Let $0\le p\le1$, let $F$ be any finite reference and write an arbitrary joint operator in the sector coordinates of cut $b$ as $\rho=\sum_{s,t}\rho_{st}\otimes\lvert s\rangle\langle t\rvert$. Then either side of the encoding by $E_p C_b$ admits a completely positive trace-preserving decoder whose action with the reference is

$$
\rho\longmapsto\bigoplus_{s=0}^1\rho_{ss},
\qquad (\rho_{ss})_{fg}=\rho_{(f,s),(g,s)}\quad(f,g\in F).
$$

### 17.5.9.1 Proof: Diagonal Reference Recovery {#17.5.9.1}

:::tip[**Sector Measurement Completion via Local Range Projections**]
:::

**I. Reference Blocks after Tracing Out One Side**

Fix the cut and choose either side $d$. Write $W_{s,i}$ for its flagged columns and $V_{s,i}$ for the opposite columns, with the same paired index $i$ and weight $\mu_{bs}(i)$ (**Spectral Exchange** <Ref id="17.5.8" label="§17.5.8" />). The columns on each side are orthonormal across sectors and indices (**Flagged Isometry** <Ref id="17.5.7" label="§17.5.7" />). In the partial trace of the encoded operator, the coefficient of $W_{s,i}W_{t,j}^\dagger$ in reference entry $(f,g)$ is

$$
\rho_{(f,s),(g,t)}\sqrt{\mu_{bs}(i)\mu_{bt}(j)}
\langle V_{t,j},V_{s,i}\rangle .
$$

The inner product vanishes unless $s=t$ and $i=j$, when it equals one. The surviving joint operator is

$$
X_d=\sum_s\rho_{ss}\otimes D_s,\qquad
D_s=\sum_i\mu_{bs}(i)W_{s,i}W_{s,i}^\dagger .
$$

**II. Completion on the Whole Physical Side**

Let $Q_s=\sum_i W_{s,i}W_{s,i}^\dagger$. These are orthogonal projections with $Q_0Q_1=0$. The logical factors on both sides have dimension one, so compression and ancillary trace yield the scalar $\operatorname{Tr}(Q_s Y)$ on a local input $Y$ (**Sector Decoder** <Ref id="16.8.1" label="§16.8.1" />). Assign the complementary projection $J=I-Q_0-Q_1$ to sector zero (**Decoder Completion** <Ref id="16.8.6" label="§16.8.6" />). The two effects and output entries are

$$
M_0=Q_0+J,\qquad M_1=Q_1,\qquad
\mathcal D_s(Y)=\operatorname{Tr}(M_sY).
$$

The projections $M_s$ sum to $I$, so $\sum_s\mathcal D_s(Y)=\operatorname{Tr}Y$. For an orthonormal basis $\{a_j\}$ of the range of $M_s$ and any positive joint input $Y_F$,

$$
(\mathrm{id}_F\otimes\mathcal D_s)(Y_F)
=\sum_j(I_F\otimes a_j^\dagger)Y_F(I_F\otimes a_j)\succeq0 .
$$

Each summand is positive by evaluation on vectors $v\otimes a_j$. Thus the direct sum is completely positive and trace preserving.

**III. Recovery in Every Reference Entry**

Since $J W_{t,i}=0$ and $Q_s W_{t,i}=\delta_{st}W_{t,i}$, normalization yields

$$
\mathcal D_s(D_t)
=\sum_i\mu_{bt}(i)W_{t,i}^\dagger M_s W_{t,i}
=\delta_{st}\sum_i\mu_{bt}(i)=\delta_{st}.
$$

Consequently

$$
[(\mathrm{id}_F\otimes\mathcal D_s)(X_d)]_{fg}
=\sum_t(\rho_{tt})_{fg}\delta_{st}
=\rho_{(f,s),(g,s)} .
$$

This recovers every reference entry within each diagonal sector block on $XY,ZW,ZY$ or $XW$ in its cut basis. The partial trace has removed the blocks with $s\ne t$.

Q.E.D.

### 17.5.9.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.5.9.2}

:::note[**Lean 4 Encoding of Diagonal Reference Recovery via Singleton-Leg Complementary Decoders**]
:::

Type-theoretic certification of the exact diagonal reference-block recovery on both sides of each cut established in **Diagonal Reference Recovery** <Ref id="17.5.9" label="§17.5.9" /> proceeds via the following verification strategy:

1.  **Model:** The cut-indexed recorded-sector codes from **Flagged Isometry** <Ref id="17.5.7" label="§17.5.7" /> and **Spectral Exchange** <Ref id="17.5.8" label="§17.5.8" />, equipped with singleton logical legs (`Fin 1`), fixed fallback points on each side, and the sectorwise complementary recovery channels from Chapter 16.
2.  **Certified Claims:** The certified lemma establishes that for any joint operator $\rho$ on a reference system $F$ and the cut-basis logical space, the complementary decoders on the retained and erased sides both recover the exact diagonal sector-reference entry $\rho_{(f,s),(g,s)}$, and verifies that the recovery instrument on each side of each cut is trace-preserving and completely positive.
3.  **Scope Boundary:** The recovery theorem is parameterized by $p \in [0, 1]$ (`Weight`), cut $b$, and an arbitrary finite reference type $F$ with decidable equality; complete positivity requires only finiteness of $F$, and trace preservation requires no reference type. Because both logical legs have dimension one, the recovery certificate covers diagonal sector-reference blocks in each cut's basis and does not recover off-diagonal coherences between distinct sectors.

```lean
module

public import QBDMathlib.Ch17.L17_5_8_SpectralExchange

@[expose] public section

namespace QBDMathlib.Ch17.Offset
open Matrix QBDMathlib.Ch16 QBDMathlib.Ch16.Cut
open scoped ComplexOrder
noncomputable section

variable (p : Weight) (b : Bool)

def pointA : Data (model p b) := ⟨false,(0 : Fin 1)⟩
def pointB : Data (exchange (model p b)) := ⟨false,(0 : Fin 1)⟩

/-- Both logical legs are singletons. The input is in cut basis coordinates. -/
theorem referenceRecovery {F : Type*} [Fintype F] [DecidableEq F]
    (ρ : Op (F × Logical (model p b))) (s : Bool) (f g : F) :
    let c := model p b
    let a : L c s := (0 : Fin 1)
    let j : R c s := (0 : Fin 1)
    let u := ρ (f,label p b s) (g,label p b s)
    (liftRef (decode c (pointA p b) s) (sideA c ρ) (f,a) (g,a),
     liftRef (decode (exchange c) (pointB p b) s) (sideB c ρ) (f,j) (g,j)) = (u,u) := by
  have h := sectorwiseComplementaryRecovery (model p b) (pointA p b) (pointB p b) ρ s f g
  have z := congrArg (fun v => (v.1 (0 : Fin 1) (0 : Fin 1), v.2 (0 : Fin 1) (0 : Fin 1))) h
  refine z.trans ?_
  let _ : Unique (R (model p b) s) := inferInstanceAs (Unique (Fin 1))
  let _ : Unique (R (exchange (model p b)) s) := inferInstanceAs (Unique (Fin 1))
  unfold marginal
  rw [Fintype.sum_unique, Fintype.sum_unique]
  rfl

def both (d : Bool) := if d then exchange (model p b) else model p b

def fallbackPoint (d : Bool) : Data (both p b d) := by
  cases d
  · exact pointA p b
  exact pointB p b

theorem channelTP (d : Bool) (X : Op Side) :
    ∑ s, (decode (both p b d) (fallbackPoint p b d) s X).trace = X.trace :=
  decode_tp _ _ _

theorem channelCP (d : Bool) {F : Type*} [Fintype F] (X : Op (F × Side))
    (h : X.PosSemidef) (s : Bool) :
    (liftRef (decode (both p b d) (fallbackPoint p b d) s) X).PosSemidef :=
  decode_cp _ _ _ h _

end
end QBDMathlib.Ch17.Offset
```

**Verification Summary:**

On either side of cut $A$ or cut $B$, a trace-preserving, completely positive sector decoder recovers the exact diagonal reference-sector matrix entries of any joint logical-reference operator. Because the sector legs are one-dimensional, recovery is restricted to the diagonal sector blocks of each cut's algebra rather than full coherent qubit recovery. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Diagonal Reference Recovery** <Ref id="17.5.9" label="§17.5.9" />.

### 17.5.9.3 Commentary: Scope of Sector Recovery {#17.5.9.3}

:::info[**Diagonal Reference Blocks Accessible on Each Side of Each Cut**]
:::

Because both flag branches keep the sector subspaces of cut $b$ mutually orthogonal on each side of the bipartition, either side of $E_p C_b$ admits a fixed completely positive trace-preserving decoder that recovers the diagonal reference blocks $\bigoplus_s \rho_{ss}$ for any finite external reference $F$. Each side can therefore reconstruct the abelian sector algebra $\mathcal M_b$ together with the full conditional reference state for every occupied sector. The label is classical, while each reference block can retain coherence in the reference basis.

What remains inaccessible on cut $b$ are the off-diagonal blocks $\rho_{01}$ and $\rho_{10}$ connecting distinct sectors of that cut, since the opposite side holds a redundant copy of the sector record. Yet switching from cut $A$ to cut $B$ changes which logical basis is diagonalized, so the two cuts recover incompatible abelian subalgebras of the same logical qubit while each satisfies exact complementary recovery on its own algebra.

---

### 17.5.10 Lemma: First Cut Offset {#17.5.10}

:::info[**Computational Offset from the Logical Pauli Z Projectors**]
:::

Let $0\le p\le1$ and let $K_0$ be the entropy offset of the flagged encoder on $XY\mid ZW$ in the computational sectors. Then in nats the offset is

$$
K_0=\bigl(h_2(p)+2\ln 2\bigr)I-p\ln 2\,Z,
\qquad Z=\begin{pmatrix}1&0\\0&-1\end{pmatrix}.
$$

### 17.5.10.1 Proof: First Cut Offset {#17.5.10.1}

:::tip[**Computational Offset by Entropy Summation over Uniform Flag Blocks**]
:::

**I. Entropy of a Uniform Branch**

A branch of mass $x$ spread over $n$ equal entries contributes, for $x>0$,

$$
-n\frac{x}{n}\ln\frac{x}{n}
=-x\ln x+x\ln n .
$$

At $x=0$ both sides vanish under the convention $0\ln0=0$. The two flag blocks have masses $p,1-p$ and sizes $n_{bs},n_{1-b,s}$ (**Spectral Exchange** <Ref id="17.5.8" label="§17.5.8" />). Their combined entropy in either cut is therefore

$$
H(\mu_{bs})=h_2(p)+p\ln n_{bs}+(1-p)\ln n_{1-b,s}.
$$

**II. Entropy Contribution of the Sector Weights**

For a logical density $\rho$ write $\pi_s=(C_b^\dagger\rho C_b)_{ss}$. The diagonal reference blocks reduce to these masses for a trivial reference (**Diagonal Reference Recovery** <Ref id="17.5.9" label="§17.5.9" />). Each logical factor within a sector is one-dimensional. Its normalized state has sole eigenvalue one when the mass is positive, and a zero block contributes zero entropy. The local eigenvalues on either side are $\pi_s\mu_{bs}(i)$ on the orthogonal sector ranges. Splitting the logarithm on positive terms and omitting zero terms yields

$$
\begin{aligned}
S_{\mathrm{side}}
&=-\sum_{s,i}\pi_s\mu_{bs}(i)\ln(\pi_s\mu_{bs}(i))\\
&=-\sum_s\pi_s\ln\pi_s\sum_i\mu_{bs}(i)
+\sum_s\pi_s H(\mu_{bs})\\
&=H(\pi)+\operatorname{Tr}(\rho K_b).
\end{aligned}
$$

Indeed $K_b=C_b\operatorname{diag}_s(H(\mu_{bs}))C_b^\dagger$ (**Two Cuts of One Encoder** <Ref id="17.5.1" label="§17.5.1" />), and cyclicity of trace yields, even for arbitrary input operators,

$$
\operatorname{Tr}(\rho K_b)
=\operatorname{Tr}\bigl(C_b^\dagger\rho C_b\operatorname{diag}_s(H(\mu_{bs}))\bigr)
=\sum_s(C_b^\dagger\rho C_b)_{ss}H(\mu_{bs}).
$$

**III. Diagonal Algebra in Sector Coordinates**

For any matrix $T$ put $\widetilde T=C_b^\dagger T C_b$. Unitarity inserts $C_b C_b^\dagger=I$ between factors, so $\widetilde{T V}=\widetilde T\,\widetilde V$. In these coordinates $\mathcal M_b$ consists of all diagonal matrices. Commutation with each $\operatorname{diag}(v)$ requires

$$
(v_t-v_s)\widetilde T_{st}=0\quad\text{for all }v .
$$

For $s\ne t$ the choice $v_t=1,v_s=0$ forces $\widetilde T_{st}=0$. Conversely diagonal matrices commute with each other. Thus the commutant equals $\mathcal M_b$ and the diagonal sector entropies place $K_b$ in its center.

**IV. Two Computational Entropies**

On cut A the flag-zero multiplicities are two and eight (**Computational Ranks** <Ref id="17.5.4" label="§17.5.4" />). Flag one contributes four terms in either sector (**Conjugate Ranks** <Ref id="17.5.6" label="§17.5.6" />). Writing $L=\log2$ and $c=h_2(p)+2L$ yields

$$
\begin{aligned}
H(\mu_{00})&=h_2(p)+pL+(1-p)2L=c-pL,\\
H(\mu_{01})&=h_2(p)+3pL+(1-p)2L=c+pL .
\end{aligned}
$$

**V. Sign of the Computational Coefficient**

Since $C_0=I$, the projectors $P_{00},P_{01}$ select the first and second coordinates. Their sum is $I$ and their difference is $Z$. Hence

$$
\begin{aligned}
K_0&=(c-pL)P_{00}+(c+pL)P_{01}\\
&=c(P_{00}+P_{01})-pL(P_{00}-P_{01})
=cI-pL Z .
\end{aligned}
$$

The lower entropy at positive $p$ belongs to the $+1$ eigenspace of $Z$. At $p=0$ the coefficient vanishes.

Q.E.D.

### 17.5.10.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.5.10.2}

:::note[**Lean 4 Encoding of First Cut Offset via Conditional Sector Entropies**]
:::

Type-theoretic certification of the maximal commutative algebra, entropy identity, and Pauli-$Z$ formula for $K_0$ established in **First Cut Offset** <Ref id="17.5.10" label="§17.5.10" /> proceeds via the following verification strategy:

1.  **Model:** The cut-indexed algebras $\mathcal M_b$, entropy-offset operators $K_b$, binary entropy $h_2(p)$, and recorded-sector codes from **Two Cuts of One Encoder** <Ref id="17.5.1" label="§17.5.1" /> and **Diagonal Reference Recovery** <Ref id="17.5.9" label="§17.5.9" />.
2.  **Certified Claims:** The certified lemma evaluates the exact conditional Shannon entropy of each sector's Schmidt spectrum, proves that each cut algebra $\mathcal M_b$ equals its own commutant so that $K_b$ is central in $\mathcal M_b$, verifies vanishing of the singleton-leg data entropy and the exact von Neumann entropy formula $S(\rho_A) = H(\text{mass}) + \operatorname{Re}\operatorname{Tr}(\rho K_b)$, and establishes the closed form $K_0 = (h_2(p) + 2\ln 2)I - (p\ln 2)Z$.
3.  **Scope Boundary:** The exported theorems are parameterized by $p \in [0, 1]$ (`Weight`) and Boolean cut/side/sector indices, with the singleton-entropy helper accepting any cut-sector code whose left legs have dimension one and any positive semidefinite $\rho$, and the von Neumann entropy identities requiring positive semidefinite unit-trace $\rho$. While centrality and the entropy formula are certified for both cuts $b \in \{0, 1\}$, the explicit Pauli expansion here covers only cut $A$ ($b = 0$); the conjugate Pauli-$X$ form of $K_1$ is established in **Second Cut Offset** <Ref id="17.5.11" label="§17.5.11" />.

```lean
module

public import QBDMathlib.Ch17.L17_5_9_ReferenceRecovery

@[expose] public section

namespace QBDMathlib.Ch17.Offset
open Matrix QBDMathlib.Ch16 QBDMathlib.Ch16.Cut
open scoped ComplexOrder
noncomputable section

def binary (p : ℝ) := shannonEntropy (prob p)
def tilt (p : ℝ) (b : Bool) := if b then 1-p else p

theorem rowLog (x n : ℝ) (hn : 0 < n) :
    n * (x/n * Real.log (x/n)) = x * Real.log x - x * Real.log n := by
  by_cases hx : x = 0
  · simp [hx]
  rw [Real.log_div hx hn.ne']
  field_simp

theorem conditional (p : Weight) (b s : Bool) :
    shannonEntropy ((model p b).μ s) =
      binary p.val + 2 * Real.log 2 -
        (if s then -1 else 1) * tilt p.val b * Real.log 2 := by
  let g := spectrum p.val b s
  rw [shannonEntropy_eq_neg_sum]
  change -(∑ k, g (idx b s k) * Real.log (g (idx b s k))) = _
  rw [(idx b s).sum_comp (fun i => g i * Real.log (g i)), Fintype.sum_sigma]
  have hp (f : Bool) : 0 < (rankN (b ^^ f) s : ℝ) := by
    rw [slotCount]; split_ifs <;> norm_num
  simp only [g, spectrum, Finset.sum_const, Finset.card_univ, nsmul_eq_mul,
    show ∀ b s, Fintype.card (Slots b s) = rankN b s from fun _ _ => rfl]
  simp only [rowLog _ _ (hp _)]
  simp only [binary, shannonEntropy_eq_neg_sum, Fintype.sum_bool, slotCount]
  have h4 : Real.log 4 = 2 * Real.log 2 := by
    rw [show (4:ℝ) = 2^2 by norm_num, Real.log_pow]; norm_num
  have h8 : Real.log 8 = 3 * Real.log 2 := by
    rw [show (8:ℝ) = 2^3 by norm_num, Real.log_pow]; norm_num
  cases b <;> cases s <;> norm_num [prob, tilt, h4, h8] <;> ring

def observableIn (b : Bool) (v : Bit → ℂ) : Op Bit :=
  basis b * diagonal v * (basis b)ᴴ

def K (p : Weight) (b : Bool) : Op Bit :=
  observableIn b (fun s => (shannonEntropy ((model p b).μ s) : ℂ))

def algebra (b : Bool) := Set.range (observableIn b)


theorem rotateMul (b : Bool) (A B : Op Bit) :
    ((basis b)ᴴ * A * basis b) * ((basis b)ᴴ * B * basis b) =
      (basis b)ᴴ * (A * B) * basis b := by
  have u : basis b * (basis b)ᴴ = 1 := by
    have e := unitBasis b
    rw [basisStar] at e
    rw [basisStar,e]
  simp only [Matrix.mul_assoc]
  rw [← Matrix.mul_assoc (basis b), u, Matrix.one_mul]

theorem readObservable (b : Bool) (v : Bit → ℂ) :
    (basis b)ᴴ * observableIn b v * basis b = diagonal v := by
  rw [observableIn, Matrix.mul_assoc _ _ (basis b), Matrix.mul_assoc, unitBasis, Matrix.mul_one,
    ← Matrix.mul_assoc, unitBasis, Matrix.one_mul]

theorem maximal (b : Bool) : commutant (algebra b) = algebra b := by
  have u : basis b * (basis b)ᴴ = 1 := by
    have e := unitBasis b
    rw [basisStar] at e
    rw [basisStar,e]
  have back (A : Op Bit) :
      basis b * ((basis b)ᴴ * A * basis b) * (basis b)ᴴ = A := by
    rw [Matrix.mul_assoc _ _ (basis b)ᴴ, Matrix.mul_assoc _ _ (basis b)ᴴ,
      u, Matrix.mul_one, ← Matrix.mul_assoc, u, Matrix.one_mul]
  ext A
  constructor
  · intro h
    let M := (basis b)ᴴ * A * basis b
    have e : diagonal (fun i => M i i) = M := by
      ext i j
      by_cases hij : i = j
      · subst j; simp
      let v : Bit → ℂ := fun k => if k = i then 1 else 0
      have g : diagonal v * M = M * diagonal v := by
        unfold M
        rw [← readObservable b v, rotateMul, rotateMul, h _ ⟨v,rfl⟩]
      have a := congrArg (fun X : Op Bit => X i j) g
      simp [v, Ne.symm hij] at a
      simp [hij,a]
    refine ⟨fun i => M i i, ?_⟩
    rw [observableIn,e]
    exact back _
  rintro ⟨v,rfl⟩ _ ⟨w,rfl⟩
  have e (v w : Bit → ℂ) : observableIn b v * observableIn b w = observableIn b (v*w) := by
    simp only [observableIn, Matrix.mul_assoc]
    rw [← Matrix.mul_assoc (basis b)ᴴ, unitBasis, Matrix.one_mul,
      ← Matrix.mul_assoc (diagonal v), diagonal_mul_diagonal]
    rfl
  rw [e,e,mul_comm]

theorem central (p : Weight) (b : Bool) :
    K p b ∈ algebra b ∩ commutant (algebra b) := by
  rw [maximal]
  exact ⟨⟨_,rfl⟩,⟨_,rfl⟩⟩

def Zlog : Op Bit := diagonal sign
def Xlog : Op Bit := fun i j => if i = j then 0 else 1
def centerTerm (p : Weight) : ℂ := ↑(binary p.val + 2 * Real.log 2)
def gap (p : Weight) (b : Bool) : ℂ := ↑(tilt p.val b * Real.log 2)


theorem singletonEntropy (c : Code Bit Side Side) (h : ∀ s, c.l s = 1)
    (ρ : Op (Logical c)) (hp : ρ.PosSemidef) (s : Bit) :
    dataEntropy c ρ s = 0 := by
  unfold dataEntropy
  split
  · rename_i hm
    let _ : Unique (L c s) := by unfold L; rw [h]; infer_instance
    have e := logical_sum c hp s hm
    rw [Fintype.sum_unique] at e
    have a := vonNeumannEntropy_eq_shannon (base_psd c hp s).isHermitian
    change vonNeumannEntropy (base c ρ s) = shannonEntropy (logicalWeights c hp s) at a
    rw [show base c ρ s = normalized c ρ s hm by simp [base, hm]] at a
    rw [a]
    simp [shannonEntropy_eq_neg_sum, e]
  rfl

theorem offsetCoordinates (p : Weight) (b : Bool) :
    basis b * (offset (model p b)).submatrix (label p b) (label p b) * (basis b)ᴴ =
      K p b := by
  unfold K observableIn
  congr 2
  ext i j
  by_cases h : i = j
  · subst j
    cases i <;> simp [offset, sectorProjection, label]
  simp [offset, sectorProjection, label, h]

theorem physicalEntropy (p : Weight) (b d : Bool)
    (ρ : Op (Logical (both p b d))) (h : ρ.PosSemidef ∧ ρ.trace = 1) :
    vonNeumannEntropy (retained (both p b d) ρ) =
      shannonEntropy (Ch16.Cut.mass (both p b d) ρ) + (ρ * offset (both p b d)).trace.re := by
  have e : ∀ s, (both p b d).l s = 1 := by cases d <;> intro s <;> rfl
  rw [recorded_sector_entropy _ h]
  simp [singletonEntropy _ e ρ h.1]

theorem firstOffset (p : Weight) :
    K p false = centerTerm p • (1 : Op Bit) - gap p false • Zlog := by
  ext i j
  cases i <;> cases j <;>
    simp [K, observableIn, basis, conditional, centerTerm, gap, Zlog, sign]

theorem expectation (p : Weight) (b : Bool) (ρ : Op (Logical (model p b))) :
    (basis b * ρ.submatrix (label p b) (label p b) * (basis b)ᴴ * K p b).trace =
      (ρ * offset (model p b)).trace := by
  rw [← offsetCoordinates, Matrix.mul_assoc, ← Matrix.mul_assoc (basis b)ᴴ,
    ← Matrix.mul_assoc (basis b)ᴴ, unitBasis, Matrix.one_mul,
    ← Matrix.mul_assoc, trace_mul_cycle,
    ← Matrix.mul_assoc (basis b)ᴴ, unitBasis, Matrix.one_mul, submatrix_mul_equiv]
  exact (label p b).sum_comp (fun i => (ρ * offset (model p b)) i i)

theorem entropyIdentity (p : Weight) (b : Bool) (ρ : Op (Logical (model p b)))
    (h : ρ.PosSemidef ∧ ρ.trace = 1) :
    vonNeumannEntropy (retained (model p b) ρ) =
      shannonEntropy (Ch16.Cut.mass (model p b) ρ) +
        (basis b * ρ.submatrix (label p b) (label p b) * (basis b)ᴴ * K p b).trace.re := by
  rw [expectation]
  exact physicalEntropy p b false ρ h

end
end QBDMathlib.Ch17.Offset
```

**Verification Summary:**

The retained von Neumann entropy on each cut splits into the classical Shannon entropy of the sector probabilities plus the expectation value of a central offset $K_b$, and on cut $A$ that offset equals $(h_2(p) + 2\ln 2)I - (p\ln 2)Z$. This module evaluates the explicit Pauli form only for the first cut and does not yet compare $K_0$ against $K_1$. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **First Cut Offset** <Ref id="17.5.10" label="§17.5.10" />.

### 17.5.10.3 Commentary: Computational Contribution {#17.5.10.3}

:::info[**Dependence of the First Offset on the Computational Weight**]
:::

Evaluating the Shannon entropy of $\mu_{0s}$ on cut $XY \mid ZW$ separates the first entropy offset $K_0$ into a state-independent scalar part $h_2(p) + 2\ln 2$ and a sector-dependent operator term $-p\ln 2\, Z$. The scalar term combines the binary entropy $h_2(p)$ of the flag distribution with the average flat-rank entropy across the two computational sectors, while the Pauli-$Z$ term captures the exact entropy contrast between rank two and rank eight weighted by the branch probability $p$.

Only the $p$-weighted branch contributes to the non-scalar part of $K_0$, because the $(1 - p)$-weighted branch supplies rank four uniformly to both computational sectors on cut $A$. Tuning $p$ to zero collapses $K_0$ to a trivial scalar multiple of the identity, whereas any strictly positive $p$ fixes a nontrivial central entropy offset pointing along the logical $Z$ axis on cut $A$.

---

### 17.5.11 Lemma: Second Cut Offset {#17.5.11}

:::info[**Conjugate Offset from the Logical Pauli X Projectors**]
:::

Let $0\le p\le1$ and let $K_1$ be the entropy offset of the flagged encoder on $ZY\mid XW$ in the conjugate sectors. Then in computational coordinates the offset in nats is

$$
K_1=\bigl(h_2(p)+2\ln 2\bigr)I-(1-p)\ln 2\,X,
\qquad X=\begin{pmatrix}0&1\\1&0\end{pmatrix}.
$$

### 17.5.11.1 Proof: Second Cut Offset {#17.5.11.1}

:::tip[**Conjugate Offset by Exchange of Branch Multiplicities in the Hadamard Basis**]
:::

**I. Conditional Entropies after Exchange**

On cut B the branch of mass $p$ has four equal weights in both sectors, while the branch of mass $1-p$ has two in sector zero and eight in sector one (**Spectral Exchange** <Ref id="17.5.8" label="§17.5.8" />). A uniform block of mass $x$ and size $n$ contributes $-x\ln x+x\ln n$, including zero mass by continuity (**First Cut Offset** <Ref id="17.5.10" label="§17.5.10" />). With $L=\ln 2$ and $c=h_2(p)+2L$ the sums become

$$
\begin{aligned}
H(\mu_{10})&=h_2(p)+2pL+(1-p)L=c-(1-p)L,\\
H(\mu_{11})&=h_2(p)+2pL+3(1-p)L=c+(1-p)L .
\end{aligned}
$$

**II. Projectors in Computational Coordinates**

The columns of $C_1$ are $(1,1)^\top/\sqrt2$ and $(1,-1)^\top/\sqrt2$ in sector order (**Two Cuts of One Encoder** <Ref id="17.5.1" label="§17.5.1" />). Their outer products are

$$
P_{10}=\frac12\begin{pmatrix}1&1\\1&1\end{pmatrix},
\qquad
P_{11}=\frac12\begin{pmatrix}1&-1\\-1&1\end{pmatrix}.
$$

Addition cancels the off-diagonal entries, so $P_{10}+P_{11}=I$. Subtraction cancels the diagonal entries and leaves one in both off-diagonal positions, so $P_{10}-P_{11}=X$.

**III. Sign of the Conjugate Coefficient**

The sector with the smaller entropy for $p<1$ is the symmetric column, whose $X$ eigenvalue is $+1$. Substitution yields

$$
\begin{aligned}
K_1
&=\bigl(c-(1-p)L\bigr)P_{10}+\bigl(c+(1-p)L\bigr)P_{11}\\
&=c(P_{10}+P_{11})-(1-p)L(P_{10}-P_{11})\\
&=cI-(1-p)L X .
\end{aligned}
$$

The coefficient is $-\log2$ at $p=0$ and vanishes at $p=1$.

Q.E.D.

### 17.5.11.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.5.11.2}

:::note[**Lean 4 Encoding of Second Cut Offset via Hadamard-Basis Matrix Conjugation**]
:::

Type-theoretic certification of the Pauli-$X$ decomposition of $K_1$ established in **Second Cut Offset** <Ref id="17.5.11" label="§17.5.11" /> proceeds via the following verification strategy:

1.  **Model:** The conjugate-basis offset operator $K_1$, Hadamard rotation $\mathrm{Had}$, and conditional sector entropies from **Two Cuts of One Encoder** <Ref id="17.5.1" label="§17.5.1" /> and **First Cut Offset** <Ref id="17.5.10" label="§17.5.10" />.
2.  **Certified Claims:** The certified lemma establishes the exact matrix identity $K_1 = (h_2(p) + 2\ln 2)I - ((1 - p)\ln 2)X$ in the computational logical basis.
3.  **Scope Boundary:** The single exported theorem takes a unit-interval weight $p \in [0, 1]$ (`Weight`) over the concrete qubit matrix algebra and reuses the conditional sector entropy formula from **First Cut Offset** <Ref id="17.5.10" label="§17.5.10" />. Computation of the commutator $[K_0, K_1]$ and strict non-commutation for $0 < p < 1$ lie outside this module.

```lean
module

public import QBDMathlib.Ch17.L17_5_10_FirstOffset

@[expose] public section

namespace QBDMathlib.Ch17.Offset
open Matrix QBDMathlib.Ch16 QBDMathlib.Ch16.Cut
open scoped ComplexOrder
noncomputable section

theorem secondOffset (p : Weight) :
    K p true = centerTerm p • (1 : Op Bit) - gap p true • Xlog := by
  have e : r^2 = 1/2 := by rw [sq, rr]
  ext i j
  rw [K, observableIn, basisStar, Matrix.mul_apply, Fintype.sum_bool,
    Matrix.mul_diagonal, Matrix.mul_diagonal]
  cases i <;> cases j <;>
    simp [basis, conditional, centerTerm, gap, Xlog, sign] <;>
    ring_nf <;> rw [e] <;> ring

end
end QBDMathlib.Ch17.Offset
```

**Verification Summary:**

Rotating the diagonal conjugate-sector entropy offset back into the computational logical basis produces the exact Pauli-$X$ expression $(h_2(p) + 2\ln 2)I - ((1 - p)\ln 2)X$. The identity establishes the explicit operator form of $K_1$ alone without evaluating its commutator with $K_0$. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Second Cut Offset** <Ref id="17.5.11" label="§17.5.11" />.

### 17.5.11.3 Commentary: Conjugate Contribution {#17.5.11.3}

:::info[**Dependence of the Second Offset on the Complementary Weight**]
:::

On the conjugate cut $ZY \mid XW$, the two branch weights swap their physical roles completely: the $(1 - p)$-weighted branch supplies the unequal ranks two and eight in the Hadamard basis, generating the non-scalar operator term $-(1 - p)\ln 2\, X$ in computational coordinates, while the $p$-weighted branch contributes equal rank four to both conjugate sectors and enters only the scalar shift $h_2(p) + 2\ln 2$.

Comparing the two cut offsets explains why the open interval $0 < p < 1$ is strictly essential for noncommutativity. At either endpoint $p = 0$ or $p = 1$, one of the two offsets collapses to a scalar multiple of the identity and commutes trivially with the other. For every interior weight $0 < p < 1$, both $p\ln 2$ and $(1 - p)\ln 2$ remain strictly nonzero simultaneously, forcing the central offsets $K_0$ and $K_1$ of the two cuts to fail to commute along the logical Pauli $Y$ direction.

---

### 17.5.12 Proof: Noncommuting Central Offsets {#17.5.12}

:::tip[**Pauli Commutator from the Two Flagged Cut Spectra**]
:::

**I. Local Sector Tests**

On $XY\mid ZW$ the parity on either pair of tags is $x\oplus(x\oplus s)=s$, so both sides separate the computational sectors (**Computational Sector Separation** <Ref id="17.5.3" label="§17.5.3" />). The tag sum supplies two equal Schmidt weights. For $s=0$ the Bell pairs are internal, whereas for $s=1$ both cross. The flat ranks are therefore $n_{00}=2$ and $n_{01}=2\cdot2^2=8$ (**Computational Ranks** <Ref id="17.5.4" label="§17.5.4" />).

On $ZY\mid XW$ the local involution flipping both tags and interchanging the two legs has eigenvalue $(-1)^s$ on the support of $U\,\mathrm{Had}\lvert s\rangle$ on either side (**Conjugate Sector Separation** <Ref id="17.5.5" label="§17.5.5" />). Opposite eigenspaces are orthogonal. Each sector has four weights $1/4$, so $n_{10}=n_{11}=4$ (**Conjugate Ranks** <Ref id="17.5.6" label="§17.5.6" />).

**II. The Coherent Flag and the Local Reductions**

The flags are orthogonal and the two branch maps are isometries (**Flagged Isometry** <Ref id="17.5.7" label="§17.5.7" />). Thus $E_p^\dagger E_p=pI+(1-p)I=I$. For $C_0=I,C_1=\mathrm{Had}$ the exchanged branch uses $\mathrm{Had}\,C_b=C_{1-b}$ and swaps the cuts. Tracing either side kills the cross-flag terms. The retained flag keeps the two spectra in orthogonal blocks (**Spectral Exchange** <Ref id="17.5.8" label="§17.5.8" />),

$$
\mu_{bs}=\left(\left(\frac p{n_{bs}}\right)^{[n_{bs}]},
\left(\frac{1-p}{n_{1-b,s}}\right)^{[n_{1-b,s}]}\right),
$$

where brackets indicate repetition and ambient zeros are suppressed. Each branch separates the same $s$ in its corresponding basis. The flag thus preserves orthogonal records on both sides.

**III. Recovery and the Entropy Offset**

Each logical sector is one-dimensional on both sides. The finite Schmidt bases in the orthogonal local supports supply the sector isometries, using only the occupied Schmidt slots. For a joint operator expanded in the $C_b$ basis as $\sum_{s,t}\rho_{st}\otimes\lvert s\rangle\langle t\rvert$, erasure removes $s\ne t$. The sector decoder on either side traces the normalized ancillary marginal (**Diagonal Reference Recovery** <Ref id="17.5.9" label="§17.5.9" />),

$$
\rho_{ss}\longmapsto\rho_{ss}\sum_j\mu_{bs,j}
=\rho_{ss}(p+1-p)=\rho_{ss}.
$$

For a logical density with probabilities $r_s=\operatorname{Tr}\rho_{ss}$, tracing any reference first leaves local entropy $H(r)+\sum_s r_s H(\mu_{bs})$. The physical flag contributes once inside each ancillary entropy,

$$
\begin{aligned}
H(\mu_{bs})
&=-p\ln(p/n_{bs})-(1-p)\ln((1-p)/n_{1-b,s})\\
&=h_2(p)+p\ln n_{bs}+(1-p)\ln n_{1-b,s}.
\end{aligned}
$$

**IV. Centrality and the Bracket**

Let $L=\ln2$ and $a=h_2(p)+2L$. For cut zero, the logarithmic ranks $L,3L$ against $\ln4=2L$ yield entries $a-pL,a+pL$, hence $K_0=aI-pL Z$ (**First Cut Offset** <Ref id="17.5.10" label="§17.5.10" />). For cut one the exchanged weights yield $a-(1-p)L,a+(1-p)L$ in the Hadamard basis. Since $\mathrm{Had}\,Z\,\mathrm{Had}=X$, this yields $K_1=aI-(1-p)L X$ (**Second Cut Offset** <Ref id="17.5.11" label="§17.5.11" />).

Each offset is diagonal in its own abelian algebra. In common logical coordinates,

$$
\begin{aligned}
[K_0,K_1]&=p(1-p)L^2(ZX-XZ)\\
&=p(1-p)L^2\left[
\begin{pmatrix}0&1\\-1&0\end{pmatrix}-
\begin{pmatrix}0&-1\\1&0\end{pmatrix}\right]
=2p(1-p)L^2\,\mathrm i Y_{\mathrm{log}} .
\end{aligned}
$$

The upper right entry is strictly positive throughout the open interval.

Q.E.D.

### 17.5.12.1 Example: Scalar Offsets at Endpoint Weights {#17.5.12.1}

:::tip[**Scalar Endpoints and the Common Generator at Interior Weights**]
:::

**I. Dependence on the Flag Weight**

Take the two qubit cuts with computational and Hadamard sectors. Let $Z=\operatorname{diag}(1,-1)$, let $X$ exchange the two basis vectors and use $[Z,X]=2\mathrm iY_{\mathrm{log}}$. The first flag branch has weight $p$ and the other has weight $1-p$. With $L=\ln2$ and binary entropy $h_2(p)=-p\ln p-(1-p)\ln(1-p)$ in nats, the offsets are (**Noncommuting Central Offsets** <Ref id="17.5.2" label="§17.5.2" />)

$$
a=h_2(p)+2L,\qquad K_0=aI-pL\,Z,\qquad K_1=aI-(1-p)L\,X.
$$

**II. An Interior Weight**

Take $p=1/3$. The scalar terms commute with both matrices, leaving the product of the two Pauli coefficients in the bracket.

$$
[K_0,K_1]=\frac{2L^2}{9}[Z,X]
=\frac{4L^2}{9}\begin{pmatrix}0&1\\-1&0\end{pmatrix}.
$$

The upper right entry is strictly positive. Each offset is central in its own algebra, yet the two offsets fail to commute.

**III. Removing a Flag Branch**

At either endpoint $h_2(p)=0$. The two offset formulas extend to zero weights by $0\ln0=0$,

$$
(K_0,K_1)=
\begin{cases}
(2LI,\,2LI-LX)&p=0,\\
(2LI-LZ,\,2LI)&p=1 .
\end{cases}
$$

The bracket vanishes in each case. The underlying sector projections remain incompatible since $[(I+Z)/2,(I+X)/2]=\mathrm iY_{\mathrm{log}}/2$.

**IV. One Autonomous Generator**

For $0<p<1$ suppose the same fixed Hermitian $H$ has predictable initial rates on each respective algebra. Conservation implies $[H,K_0]=[H,K_1]=0$ (**Predictable Central Rate** <Ref id="17.4.2" label="§17.4.2" />). Dividing by the nonzero coefficients forces commutation with $Z$ and $X$. The first forces $H=\operatorname{diag}(u,v)$, and the second requires

$$
HX-XH=\begin{pmatrix}0&u-v\\v-u&0\end{pmatrix}=0 .
$$

Thus $u=v$ and the generator is scalar. At $p=0$ the nonscalar choice $H=X$ commutes with both offsets. At $p=1$ the choice $H=Z$ does the same. In each case the scalar offset imposes no restriction on the generator.

### 17.5.12.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.5.12.2}

:::note[**Lean 4 Encoding of Noncommuting Central Offsets via Two-Cut Pauli Commutator**]
:::

Type-theoretic certification of the existence of a single physical isometry with non-commuting central entropy offsets across two cuts established in **Noncommuting Central Offsets** <Ref id="17.5.2" label="§17.5.2" /> proceeds via the following verification strategy:

1.  **Model:** The two-cut four-site flagged encoder $E_p$, maximal commutative cut algebras $\mathcal M_0, \mathcal M_1$, and central offset operators $K_0, K_1$ from **Two Cuts of One Encoder** <Ref id="17.5.1" label="§17.5.1" />, combining the preceding flagged-isometry, recovery, and Pauli-offset lemmas through **Second Cut Offset** <Ref id="17.5.11" label="§17.5.11" />.
2.  **Certified Claims:** The certified theorem computes the exact commutator $[K_0, K_1] = 2p(1-p)(\ln 2)^2 (\mathrm{i}Y)$, proves that $[K_0, K_1] \ne 0$ for every $0 < p < 1$, evaluates the rational coefficient at $p = 1/3$, verifies that $K_b$ collapses to a scalar multiple of the identity when its tilt vanishes ($K_0$ at $p = 0$ and $K_1$ at $p = 1$, so the pair commutes at both endpoints), and bundles physical isometry, cut-basis equivalence, diagonal reference recovery on both sides of each cut, centrality of both offsets, and non-commutation into a single existential theorem.
3.  **Scope Boundary:** The commutator formula and endpoint specialization hold for every $p \in [0, 1]$ (`Weight`), whereas strict non-vanishing and the bundled main theorem additionally require $0 < p < 1$; the bundled recovery clause quantifies over any finite reference type $F$ in `Type` with decidable equality. Higher-dimensional logical spaces, non-singleton sector legs, and continuous-time dynamical constraints lie outside this finite witness certificate.

```lean
module

public import QBDMathlib.Ch17.L17_5_11_SecondOffset

@[expose] public section

namespace QBDMathlib.Ch17.Offset
open Matrix QBDMathlib.Ch16 QBDMathlib.Ch16.Cut
open scoped ComplexOrder
noncomputable section

def iY : Op Bit := fun i j => if i = j then 0 else sign i
def coeff (p : ℝ) : ℝ := 2*p*(1-p)*Real.log 2 ^ 2

theorem bracket (p : Weight) :
    K p false * K p true - K p true * K p false = (coeff p.val : ℂ) • iY := by
  rw [firstOffset, secondOffset]
  ext i j
  rw [Matrix.sub_apply, Matrix.mul_apply, Matrix.mul_apply]
  cases i <;> cases j <;>
    simp [iY, Xlog, Zlog, sign, gap, tilt, coeff] <;> ring

theorem interior (p : Weight) (lo : 0 < p.val) (hi : p.val < 1) :
    K p false * K p true - K p true * K p false ≠ 0 := by
  rw [bracket]
  have h : 0 < coeff p.val := by
    have := Real.log_pos (show (1 : ℝ) < 2 by norm_num)
    have := sub_pos.mpr hi
    unfold coeff
    positivity
  intro e
  have z := congrArg (fun M : Op Bit => M false true) e
  simp [iY, sign, h.ne'] at z

theorem third : coeff (1/3) = 4/9 * Real.log 2 ^ 2 := by unfold coeff; ring

theorem endpoint (p : Weight) (b : Bool) (h : tilt p.val b = 0) :
    K p b = centerTerm p • (1 : Op Bit) := by
  cases b
  · rw [firstOffset]; simp [gap,h]
  rw [secondOffset]; simp [gap,h]

/-- One physical isometry, expressed in the two cut bases. Each model has
singleton data legs, so the two decoded entries are the same reference block.
Channel laws are independent of the logical input. -/
theorem noncommutingCentralOffsets (p : Weight) (lo : 0 < p.val) (hi : p.val < 1) :
    ∃ E : Matrix World Bit ℂ, Eᴴ * E = 1 ∧
      (∀ b, coordinates p b = (E * basis b).submatrix (order b) (Equiv.refl Bit)) ∧
      (∀ b (F : Type) [Fintype F] [DecidableEq F] (ρ : Op (F × Logical (model p b)))
          (s : Bit) (f g : F),
        let c := model p b
        let a : L c s := (0 : Fin 1)
        let j : R c s := (0 : Fin 1)
        let u := ρ (f,label p b s) (g,label p b s)
        (liftRef (decode c (pointA p b) s) (sideA c ρ) (f,a) (g,a),
         liftRef (decode (exchange c) (pointB p b) s) (sideB c ρ) (f,j) (g,j)) = (u,u)) ∧
      (∀ b, K p b ∈ algebra b ∩ commutant (algebra b)) ∧
      (∀ b, basis b * (offset (model p b)).submatrix (label p b) (label p b) * (basis b)ᴴ =
        K p b) ∧
      K p false * K p true - K p true * K p false = (coeff p.val : ℂ) • iY ∧
      K p false * K p true - K p true * K p false ≠ 0 :=
  ⟨physical p, flaggedIsometry p, spectralExchange p, fun b _ _ _ => referenceRecovery p b,
    central p, offsetCoordinates p, bracket p, interior p lo hi⟩

end
end QBDMathlib.Ch17.Offset
```

**Verification Summary:**

For every interior weight $0 < p < 1$, a single four-site physical isometry simultaneously realizes two cut-sector codes whose central entropy offsets fail to commute, with exact commutator $2p(1-p)(\ln 2)^2 (\mathrm{i}Y)$. At the endpoints $p = 0$ and $p = 1$, only $K_0$ or $K_1$ respectively collapses to a scalar multiple of the identity (so the pair commutes in each case), and the construction certifies a single-qubit finite witness rather than a general classification of multi-cut codes. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Noncommuting Central Offsets** <Ref id="17.5.2" label="§17.5.2" />.

---

### 17.5.Z Implications and Synthesis {#17.5.Z}

:::note[**Noncommuting Central Offsets and Its Scope**]
:::

For every interior branch weight $0 < p < 1$, the single four-site flagged isometry $E_p$ admits exact complementary recovery of the computational diagonal algebra across $XY\mid ZW$ and the Hadamard diagonal algebra across $ZY\mid XW$, while its two central entropy offsets satisfy $[K_0,K_1] = 2p(1-p)(\ln 2)^2 \mathrm i Y_{\mathrm{log}} \ne 0$ (**Noncommuting Central Offsets** <Ref id="17.5.2" label="§17.5.2" />). On each cut, sector-support measurements recover the unnormalized diagonal reference blocks on both sides without requiring a single joint sector basis (**Diagonal Reference Recovery** <Ref id="17.5.9" label="§17.5.9" />).

Counting the physical flag entropy $h_2(p)$ once inside each cut yields $K_0 = (h_2(p) + 2\ln 2)I - p\ln 2\, Z_{\mathrm{log}}$ on the computational cut (**First Cut Offset** <Ref id="17.5.10" label="§17.5.10" />). On the conjugate cut, the rotated branch exchanges the sector spectra to give $K_1 = (h_2(p) + 2\ln 2)I - (1-p)\ln 2\, X_{\mathrm{log}}$ (**Second Cut Offset** <Ref id="17.5.11" label="§17.5.11" />). At $p = 1/3$ the commutator coefficient equals $4(\ln 2)^2/9$, whereas at either endpoint $p = 0$ or $p = 1$ one offset collapses to a scalar multiple of the identity even though the underlying central projectors remain incompatible. On this logical qubit, any autonomous Hamiltonian whose rate is locally predictable for both nondegenerate offsets must commute with both $Z_{\mathrm{log}}$ and $X_{\mathrm{log}}$ and therefore be scalar.

This construction is a standalone existence example on four eight-dimensional sites and stands completely separate from the marked-triangle graph lift. The nonzero commutator demonstrates that complementary recovery across overlapping cuts does not force a common diagonal sector basis, yet it supplies no calibrated geometric metric and no continuum area operator.

Leaving this incompatible-basis example behind, the remaining sections return to a single shared graph-tag architecture on a marked network. When a discrete deletion or restoration toggles the enabled capacities of a marked triangle, which bundle does the minimizing cut cross, and what does the visible closure label predict about the next change in cost?

---

## 17.6 Enabled Separators on a Marked Network {#17.6}

We return to the isolated marked triangle with initial height-zero label $C$. Both sides of the cut can read the graph tag. Assign enabled binary capacities $(1, 1 + 2c, 2)$ to the bundles $XY$, $YU$ and $UW$, where $c \in \{0,1\}$ tracks whether the marked triangle is closed or broken by a gap. An accepted update retains the closed triangle with probability $1 - q$, deletes one of the three slots with probability $q/3$ each, and restores any gap deterministically on the next tick. How does the minimum enabled separator count $N_T$ shift across a tick, and can a boundary observer predict its expected change from the visible graph tag alone?

Separating enabled capacities from fixed installed capacities is essential here. Every candidate separator pays the same installed record cost $\ln 84$ for the graph and history tags, so fixed installed capacities cannot switch which bundle is cheaper. By contrast, when the triangle breaks from $c = 1$ to $c = 0$, the enabled capacity on $YU$ drops from three lanes to one while $UW$ stays fixed at two, forcing the unique minimizing bundle to switch from $UW$ to $YU$.

We compute the exact minimum enabled separator count $N_T = k + 1 + c$ for every marked region $T \in \{XY, YZ, ZW, WX\}$ under both history placements. Pulling the successor count back through the protected orthogonal-record lift shows that the one-step change operator equals $-q\Pi_C + \Pi_P$ on the two legal input layers and lies in the center of each side's visible block algebra. This moving minimum is a conditional network assignment on enabled capacities; by itself it says nothing about which side receives unknown quantum data.

---

### 17.6.1 Definition: Marked Network {#17.6.1}

:::tip[**Marked Network via Binary Closure and Enabled Lanes**]
:::

A **marked network** is a binary lane network controlled by an isolated directed triangle with marked slots $e\in\{0,1,2\}$ for the edges $e\to e+1$ modulo three. The initial label $C$ has all heights zero. A gap $P_e$ lacks slot $e$. The addition rule restores that slot at height one, giving a distinct closed label $C_e$. The other heights remain zero.

Let $q=q_{\mathrm{del}}\in[0,1]$ denote the total deletion probability. The first tick starts at $C$ and the second admits $C$ and the three gaps. The only allowed transitions have weights

$$
P_{C,C}=1-q,\qquad P_{C,P_e}=q/3,\qquad P_{P_e,C_e}=1.
$$

The graph register has seven labels. A history register pairs a three-valued marker with a slot or the empty symbol $\varnothing$. The initial history is $(0,\varnothing)$. On reachable outputs the two history maps are

$$
\begin{aligned}
r_1(C)&=(1,\varnothing),& r_1(P_e)&=(0,e),\\
r_2(C)&=(2,\varnothing),& r_2(P_e)&=(1,e),& r_2(C_e)&=(2,e).
\end{aligned}
$$

The $Y,W$ ports carry the graph label and the four-valued history component. The $X,Z$ ports carry the three-valued component. The graph label remains visible. The history is either retained with it or held by the environment with a blank visible history. The protected lift attaches orthogonal transition records and leaves the data unchanged,

$$
W(\lvert g\rangle\otimes\lvert\psi\rangle)
=\sum_y\sqrt{P_{gy}}\,\lvert y\rangle\otimes\lvert\psi\rangle\otimes\lvert g,y\rangle .
$$

For $T\in\{XY,YZ,ZW,WX\}$ let $k=k_{XY}(T)$ indicate separation of $X$ and $Y$, and let $c=c_{\mathrm{closed}}(g)$ indicate closure of graph $g$. Let $\Pi_C$ and $\Pi_P$ project onto the intact and gap inputs, respectively, with the identity on data. The enabled lane capacities and the count assigned to $T$ are

$$
(n_{XY},n_{YU},n_{UW})=(1,1+2c,2),\qquad N_T(g)=k+1+c.
$$

The geometric minimum is the least number of enabled lanes whose removal disconnects $T$ from its complement, with $U$ free to lie on either side. Identifying this minimum with $N_T$ requires the separator argument. The proposed area is $\gamma_{\mathrm{lane}}N_T$ for $\gamma_{\mathrm{lane}}>0$. Installed graph and history capacity is counted separately.

**Lean 4 (`QBDMathlib.Ch17.MarkedNetworkDefs`):**

```lean
abbrev Slot := Fin 3

abbrev Input := Option Slot

abbrev Label := Input ⊕ Slot
abbrev History := Fin 3 × Input

def closed : Label → Bool
  | .inl (some _) => false
  | _ => true

def height : Label → Slot → Option ℕ
  | .inl g, e => if g = some e then none else some 0
  | .inr j, e => some (if j = e then 1 else 0)

def firstHistory : Input → History
  | none => (1, none)
  | some e => (0, some e)

def secondHistory : Label → History
  | .inl none => (2, none)
  | .inl (some e) => (1, some e)
  | .inr e => (2, some e)

def visible (loc : Holder) (g : Label) (h : History) : Label × History :=
  (g, match loc with
      | .retained => h
      | .environment => (0, none))

inductive Region where
  | XY | YZ | ZW | WX
  deriving DecidableEq

def k : Region → ℕ
  | .XY | .ZW => 0
  | .YZ | .WX => 1

def lanes (r : Region) (g : Label) := k r + 1 + (closed g).toNat

def a (q : ℝ) := 1 - q
def b (q : ℝ) := q / 3

def weight (q : ℝ) : Input → Label → ℝ
  | none, .inl j => if j = none then a q else b q
  | some e, .inr j => if e = j then 1 else 0
  | _, _ => 0

def joint (q : ℝ) (g : Input) (y : Label) :=
  weight q none (.inl g) * weight q g y
```

**Lean 4 (`QBDMathlib.Ch17.L17_6_4_Separator`):**

```lean
inductive Node where
  | X | Y | Z | W | U

def side (r : Region) (relay : Bool) : Node → Bool
  | X => decide (k r = 0)
  | Y => true
  | Z => decide (k r = 1)
  | W => false
  | U => relay

structure Removal (n : ℕ) where
  xy : Bool
  yu : Finset (Fin n)
  uw : Finset (Fin 2)

def cost (s : Removal n) := s.xy.toNat + s.yu.card + s.uw.card

inductive Link (s : Removal n) : Node → Node → Prop where
  | xy : s.xy = false → Link s X Y
  | yu : s.yu ≠ Finset.univ → Link s Y U
  | uw : s.uw ≠ Finset.univ → Link s U W

def Adj (s : Removal n) (x y : Node) := Link s x y ∨ Link s y x

def Separates (r : Region) (s : Removal n) :=
  ∀ x y, x ≠ U → y ≠ U → Relation.ReflTransGen (Adj s) x y →
    side r false x = side r false y
```

**Lean 4 (`QBDMathlib.Ch17.L17_6_5_EnabledMinimum`):**

```lean
def enabled (g : Label) := 1 + 2 * (closed g).toNat
```

**Lean 4 (`QBDMathlib.Ch17.L17_6_6_RecordCost`):**

```lean
def installedRecords (r : Region) (_relay : Bool) (_loc : Holder) : ℝ :=
  let x := decide (k r = 0)
  let z := decide (k r = 1)
  Real.log ((Fintype.card Label : ℝ) * (if x ≠ z then Fintype.card (Fin 3) else 1) *
    Fintype.card Input)
```

**Lean 4 (`QBDMathlib.Ch17.L17_6_9_ClosedPullback`):**

```lean
def lift (loc : Holder) :=
  tableEvents (D := D) (kernel h₀ h₁) (fun g => height (.inl g)) loc

def sector (c : Bool) : Op (Input × D) :=
  diagonal fun x => if closed (.inl x.1) = c then 1 else 0
```

### 17.6.1.1 Commentary: Scope of Marked Network {#17.6.1.1}

:::info[**Physical Meaning of Marked Network through Binary Closure and Enabled Lanes**]
:::

A marked network pairs a minimal discrete graph dynamics with a five-node lane architecture to test whether a moving minimal separator can remain predictable under quantum updates. An isolated directed triangle with three marked slots evolves through seven graph labels (intact $C$, three single-slot gaps $P_e$, and three height-one restorations $C_e$), while the protected data space $D$ rides through unchanged under orthogonal transition records $\lvert g, y\rangle$ regardless of whether the observer or the environment holds the history register.

The definition separates two distinct physical ledgers. The binary closure bit $c_{\mathrm{closed}}(g)$ controls only the number of enabled lanes $1 + 2c$ on the $YU$ bundle, which sets the geometric minimum $N_T(g)$ and the proposed area $\gamma_{\mathrm{lane}} N_T$. Installed graph and history register capacities are counted separately and stay fixed, keeping state-dependent changes in enabled routing distinct from hardware capacity.

---

### 17.6.2 Theorem: Predictable Moving Minimum {#17.6.2}

:::info[**Predictability of the Enabled Minimum from the Closure Record**]
:::

Let an isolated marked triangle start at the intact height-zero label $C$, retain it with probability $1-q$, delete each slot $e$ with probability $q/3$ to form $P_e$, and restore each gap deterministically to $C_e$, with $0\le q\le1$ and an orthogonal transition record acting identically on the data (**Marked Network** <Ref id="17.6.1" label="§17.6.1" />).

Then on the first input layer $\{C\}$ and the second $\{C,P_0,P_1,P_2\}$, for either history placement and each $T\in\{XY,YZ,ZW,WX\}$, the minimum enabled separator count for capacities $(1,1+2c,2)$ on $XY,YU,UW$ satisfies

$$
N_T=k+1+c,\qquad W^\dagger N_T^{\mathrm{out}}W-N_T^{\mathrm{in}}
=-q\Pi_C+\Pi_P ,
$$

where $k$ indicates separation of $X,Y$, $c$ indicates closure, and $\Pi_C,\Pi_P$ project onto the intact and gap inputs with data identities.

Moreover, this difference belongs to the center of each side's logical block algebra with the visible graph tag.

### 17.6.2.1 Commentary: Argument Outline {#17.6.2.1}

:::tip[**Structure of the Predictable Moving Minimum Argument via Bundle Counts and Accepted Transitions**]
:::

The proof proceeds by construction, comparing the two relay placements and pulling the resulting minimum back through the protected update to express its expected change in terms of the visible graph label.

```text
• 17.6.2 Theorem Predictable Moving Minimum  [by construction]
│
├── 17.6.2.2 Diagram: Two Enabled Cuts
│
├── 17.6.3 Lemma: Transported Cycle Indicator
│   ├── 17.6.3.1 Proof: Transported Cycle Indicator
│   ├── 17.6.3.2 Validation: Lean 4 and Mathlib
│   └── 17.6.3.3 Commentary: Identity of the Marked Cycle
│
├── 17.6.4 Lemma: Necessary Bundle Removal
│   ├── 17.6.4.1 Proof: Necessary Bundle Removal
│   ├── 17.6.4.2 Validation: Lean 4 and Mathlib
│   └── 17.6.4.3 Commentary: Cost of Parallel Lanes
│
├── 17.6.5 Lemma: Unique Minimum
│   ├── 17.6.5.1 Proof: Unique Minimum
│   ├── 17.6.5.2 Validation: Lean 4 and Mathlib
│   └── 17.6.5.3 Commentary: Change of the Minimizing Cut
│
├── 17.6.6 Lemma: Equal Record Cost
│   ├── 17.6.6.1 Proof: Equal Record Cost
│   ├── 17.6.6.2 Validation: Lean 4 and Mathlib
│   └── 17.6.6.3 Commentary: Accounting for the Record
│
├── 17.6.7 Lemma: Triangle Transition Row
│   ├── 17.6.7.1 Proof: Triangle Transition Row
│   ├── 17.6.7.2 Validation: Lean 4 and Mathlib
│   └── 17.6.7.3 Commentary: Symmetry of Deletion Outcomes
│
├── 17.6.8 Lemma: Gap Restoration
│   ├── 17.6.8.1 Proof: Gap Restoration
│   ├── 17.6.8.2 Validation: Lean 4 and Mathlib
│   └── 17.6.8.3 Commentary: Duration of a Gap
│
├── 17.6.9 Lemma: Closure Effect
│   ├── 17.6.9.1 Proof: Closure Effect
│   ├── 17.6.9.2 Validation: Lean 4 and Mathlib
│   └── 17.6.9.3 Commentary: Prediction of Closure
│
└── 17.6.10 Proof: Predictable Moving Minimum
    ├── 17.6.10.1 Example: Retention and Deletion Limits
    └── 17.6.10.2 Validation: Lean 4 and Mathlib
```

### 17.6.2.2 Diagram: Two Enabled Cuts {#17.6.2.2}

:::note[**Separator Change through Triangle Closure**]
:::

```text
  GAP STATE: open triangle -> 1 lane on YU -> min cut groups U with W

         (1)                      [X]
        /   \                      | 1 lane (shared: adds k to both cuts)
       ^     v                     |       :
      /       \                  +-+-+     :     +---+           +---+
     /         \      ===>       |   |     :     |   +-----------+   |
   (0) . . . . (2)               | Y +-----:-----+ U |           | W |
      gap edge                   |   |     :     |   +-----------+   |
                                 +---+ 1   :     +---+  2 lanes  +---+
                                      lane :                      [Z]
                                        MIN CUT (k + 1 < k + 2)


  CLOSED STATE: closed triangle -> 3 lanes on YU -> min cut groups U with Y

         (1)                      [X]
        /   \                      | 1 lane (shared: adds k to both cuts)
       ^     v                     |                       :
      /       \                  +-+-+           +---+     :     +---+
     /         \      ===>       |   +-----------+   +-----:-----+   |
   (0) <------ (2)               | Y +-----------+ U |     :     | W |
     closed 3-cycle              |   +-----------+   +-----:-----+   |
                                 +---+  3 lanes  +---+  2  :     +---+
                                                      lanes:      [Z]
                                                        MIN CUT (k + 2 < k + 3)


  FIXED BOUNDARY T:  Y=1, W=0, Z isolated;  k=0 (XY,ZW),  k=1 (YZ,WX)

  SEPARATE INSTALLED REGISTERS (outside enabled minimum N_T):
    [Y] ===== graph (7) x slot (4) ===== [W]  \__ cross every cut -> log 84
    [X] ========= marker (3) =========== [Z]  /   same for both cuts & holders
```

---

### 17.6.3 Lemma: Transported Cycle Indicator {#17.6.3}

:::info[**Invariance of the Closure Bit by Joint Relabeling of Edges and Marks**]
:::

Let $E:V\times V\to\{0,1\}$ be an edge indicator, $m:\mathbb Z/3\mathbb Z\to V$ a marking and $f:V\to W$ a bijection. Then the indicator $\chi(E,m)=\prod_{i=0}^2 E(m(i),m(i+1))$, with indices modulo three, is invariant under simultaneous transport of edges and marks,

$$
\chi(E^f,f\circ m)=\chi(E,m),
\qquad E^f(u,v)=E(f^{-1}(u),f^{-1}(v)).
$$

### 17.6.3.1 Proof: Transported Cycle Indicator {#17.6.3.1}

:::tip[**Closure Test by Edge Transport and Evaluation on the Seven Labels**]
:::

**I. Transport of a Marked Slot**

For each $i$, substitution of the transported endpoints yields

$$
\begin{aligned}
E^f((f\circ m)(i),(f\circ m)(i+1))
&=E(f^{-1}(f(m(i))),f^{-1}(f(m(i+1))))\\
&=E(m(i),m(i+1)).
\end{aligned}
$$

Multiplication over all three slots proves the transport identity. It requires neither a finite vertex set nor distinct marks.

**II. The Concrete Triangle Test**

For the identity marking on $\{0,1,2\}$, the three directed edges $0\to1$, $1\to2$, $2\to0$ form the specified three-cycle when all are present (**3-Cycle** <Ref id="1.2.8" label="§1.2.8" />). In a snapshot $g$, write $a_i(g)$ for the indicator that slot $i$ has an assigned height (**Marked Network** <Ref id="17.6.1" label="§17.6.1" />). The active relation is

$$
E_g(i,j)=\mathbf 1_{\{j=i+1\}}a_i(g),\qquad
\chi(E_g,\mathrm{id})=a_0(g)a_1(g)a_2(g).
$$

**III. Values on the Seven Labels**

At $C$ all three heights are zero. At $C_e$ the height at $e$ is one and the other two are zero. Both assignments have three present slots. At $P_e$ precisely the factor $a_e$ vanishes. Hence

$$
\chi(E_g,\mathrm{id})=
\begin{cases}
1 & g=C\ \text{or}\ g=C_e,\\
0 & g=P_e
\end{cases}
=c_{\mathrm{closed}}(g).
$$

The transport identity preserves these values when the marks move with the vertices.

Q.E.D.

### 17.6.3.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.6.3.2}

:::note[**Lean 4 Encoding of Transported Cycle Indicator via Bijection Invariance**]
:::

Type-theoretic certification of the relabeling invariance of the directed three-cycle indicator established in **Transported Cycle Indicator** <Ref id="17.6.3" label="§17.6.3" /> proceeds via the following verification strategy:

1.  **Model:** The three-slot directed triangle, seven graph labels (`Label`), height map, and closure bit $c_{\mathrm{closed}}(g)$ from **Marked Network** <Ref id="17.6.1" label="§17.6.1" />, paired with a Boolean cycle predicate on marked three-vertex subgraphs.
2.  **Certified Claims:** The certified lemma establishes that transporting both a directed edge relation $E$ and a three-slot marking $m$ along any vertex bijection $f : V \simeq W$ preserves the directed three-cycle bit identically, and proves that on the seven marked-network labels the active-edge cycle indicator equals $c_{\mathrm{closed}}(g)$.
3.  **Scope Boundary:** The transport theorem is polymorphic over arbitrary vertex types $V$ and $W$ (requiring neither finiteness nor decidable equality on vertices), any bijection $f : V \simeq W$, any Boolean edge relation $E$, and any three-slot marking $m$; the snapshot-bit identity specializes to the seven concrete graph labels (`Label`). Non-bijective graph maps, longer cycles, and stochastic transition rules lie outside this certificate.

```lean
module

public import QBDMathlib.Ch17.MarkedNetworkDefs

@[expose] public section

namespace QBDMathlib.Ch17.Marked
open Matrix
noncomputable section

def cycleBit {V : Type*} (E : V → V → Bool) (m : Slot → V) :=
  decide (∀ i, E (m i) (m (i+1)) = true)

theorem transported {V W : Type*} (f : V ≃ W) (E : V → V → Bool) (m : Slot → V) :
    cycleBit (fun x y => E (f.symm x) (f.symm y)) (f ∘ m) = cycleBit E m := by
  simp [cycleBit]

def active (g : Label) (x y : Slot) := decide (y = x+1) && (height g x).isSome

theorem snapshot_bit (g : Label) : cycleBit (active g) id = closed g := by
  rcases g with (_ | e) | e
  · decide
  · fin_cases e <;> decide
  · fin_cases e <;> decide

end
end QBDMathlib.Ch17.Marked
```

**Verification Summary:**

The Boolean indicator for whether the marked three-cycle is closed is invariant under arbitrary vertex relabelings and coincides with the closure bit $c_{\mathrm{closed}}(g)$ on all seven network labels. The certificate verifies only the static combinatorial indicator on marked three-cycles and does not address transition probabilities or separator costs. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Transported Cycle Indicator** <Ref id="17.6.3" label="§17.6.3" />.

### 17.6.3.3 Commentary: Identity of the Marked Cycle {#17.6.3.3}

:::info[**Transport of the Mark with the Relabeled Graph**]
:::

Tracking a specific directed three-cycle across vertex relabelings requires transporting both the edge indicator $E$ and the slot marking $m: \mathbb Z/3\mathbb Z \to V$ simultaneously along any vertex bijection $f: V \to W$. Because $E^f$ pulls endpoints back through $f^{-1}$ while $f \circ m$ pushes the marked vertices forward, every factor $E^f((f \circ m)(i), (f \circ m)(i+1))$ reduces identically to $E(m(i), m(i+1))$, leaving the cycle indicator $\chi(E, m)$ strictly invariant without requiring finiteness of the ambient vertex set.

Physically, this transport invariance ensures that the closure bit controlling the enabled lane capacity depends only on the intrinsic presence of the three tracked slots rather than on arbitrary vertex names or ambient numbering conventions. On the seven network snapshots, $\chi$ cleanly separates the closed labels $C$ and $C_e$ (both equal to one despite differing in edge height) from the three gap labels $P_e$ (all equal to zero) under every relabeling.

---

### 17.6.4 Lemma: Necessary Bundle Removal {#17.6.4}

:::info[**Separation by Removal of Complete Lane Bundles and Crossing Boundary Links**]
:::

Let $T\in\{XY,YZ,ZW,WX\}$, let $k$ indicate separation of $X,Y$ by this boundary partition and let the capacities on $XY,YU,UW$ be $1,n,2$ with $n\in\mathbb N_0$. Then a removal of $x,y,u$ lanes from these respective bundles separates $T$ from its complement if and only if

$$
x\ge k\qquad\text{and}\qquad(y=n\ \text{or}\ u=2).
$$

### 17.6.4.1 Proof: Necessary Bundle Removal {#17.6.4.1}

:::tip[**Necessary Removals from Side Equality along Surviving Paths**]
:::

**I. Paths That Every Separator Must Break**

Orient the two sides by assigning $Y$ the value one and $W$ zero. The four boundary regions all separate these vertices. The indicator $k=k_{XY}(T)$ equals zero for $XY,ZW$ and one for $YZ,WX$ (**Marked Network** <Ref id="17.6.1" label="§17.6.1" />). Thus the side values on $(X,Y,Z,W)$ are $(1-k,1,k,0)$.

If $k=1$ and $x=0$, the surviving $XY$ lane joins opposite boundary sides. Hence $x\ge1$ in that case, and $x\ge0$ always. If $y<n$ and $u<2$, a surviving lane in each relay bundle produces the path $Y,U,W$ between opposite sides. Since the counts cannot exceed their capacities, the two path obstructions imply

$$
x\ge k,\qquad (y=n\ \text{or}\ u=2).
$$

**II. A Sufficient Condition on Surviving Links**

The relay $U$ is free to lie on either side (**Marked Network** <Ref id="17.6.1" label="§17.6.1" />). Extend the boundary values to a side function $\sigma$ by choosing a value for $U$. Suppose every surviving link has equal side values at its endpoints. This equality holds in both traversal directions. For a surviving path $v_0,\ldots,v_m$, the identity $\sigma(v_j)=\sigma(v_0)$ holds at $j=0$. If it holds at $j<m$, the next link yields

$$
\sigma(v_{j+1})=\sigma(v_j)=\sigma(v_0).
$$

Induction reaches $v_m$, including the case $m=0$. For boundary endpoints the assigned values are independent of the choice at $U$. Thus no surviving path connects opposite boundary sides.

**III. Assignment after a Whole Bundle Is Removed**

Assume the displayed count conditions. A surviving $XY$ lane implies $x=0$, hence $k=0$ and $\sigma(X)=\sigma(Y)$. If $y=n$, assigning $\sigma(U)=0$ places every surviving $UW$ link on the side of $W$. This includes $n=0$, when $YU$ is empty from the start. If $u=2$, assigning $\sigma(U)=1$ places every surviving $YU$ link on the side of $Y$. When both bundles are absent either assignment works. These exhaust the links, so the sufficient condition proves separation.

Q.E.D.

### 17.6.4.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.6.4.2}

:::note[**Lean 4 Encoding of Necessary Bundle Removal via Reachability Coloring**]
:::

Type-theoretic certification of the necessary and sufficient bundle-removal conditions for separating boundary regions established in **Necessary Bundle Removal** <Ref id="17.6.4" label="§17.6.4" /> proceeds via the following verification strategy:

1.  **Model:** The five-node network ($X, Y, Z, W, U$), four boundary regions $T \in \{XY, YZ, ZW, WX\}$, indicator $k_{XY}(T)$, lane-removal structure (`Removal n`), and undirected reachability separation predicate from **Marked Network** <Ref id="17.6.1" label="§17.6.1" />.
2.  **Certified Claims:** The certified lemma proves that any separating lane removal must sever the entire $YU$ bundle or the entire $UW$ bundle, must remove the $XY$ lane whenever $k_{XY}(T) = 1$, and conversely that any removal admitting a relay assignment $U \mapsto t$ under which every surviving link connects same-side nodes separates $T$ from its complement.
3.  **Scope Boundary:** All three exported theorems are parameterized by an arbitrary natural number $n$ for the $YU$ bundle capacity, a boundary region $r$, and a removal configuration (`Removal n`) with fixed capacities $1$ on $XY$ and $2$ on $UW$. Minimum-cost optimization and closure-dependent capacity assignment are established in **Unique Minimum** <Ref id="17.6.5" label="§17.6.5" /> rather than here.

```lean
module

public import QBDMathlib.Ch17.MarkedNetworkDefs

@[expose] public section

namespace QBDMathlib.Ch17.Marked
open Matrix
noncomputable section

inductive Node where
  | X | Y | Z | W | U
open Node

/-- Y's side is true. Complementary cuts give the same partition. -/
def side (r : Region) (relay : Bool) : Node → Bool
  | X => decide (k r = 0)
  | Y => true
  | Z => decide (k r = 1)
  | W => false
  | U => relay

structure Removal (n : ℕ) where
  xy : Bool
  yu : Finset (Fin n)
  uw : Finset (Fin 2)

variable {n : ℕ}

def cost (s : Removal n) := s.xy.toNat + s.yu.card + s.uw.card

inductive Link (s : Removal n) : Node → Node → Prop where
  | xy : s.xy = false → Link s X Y
  | yu : s.yu ≠ Finset.univ → Link s Y U
  | uw : s.uw ≠ Finset.univ → Link s U W

def Adj (s : Removal n) (x y : Node) := Link s x y ∨ Link s y x

def Separates (r : Region) (s : Removal n) :=
  ∀ x y, x ≠ U → y ≠ U → Relation.ReflTransGen (Adj s) x y →
    side r false x = side r false y

theorem whole {r : Region} {s : Removal n} (h : Separates r s) :
    s.yu = Finset.univ ∨ s.uw = Finset.univ := by
  by_contra! bad
  have p : Relation.ReflTransGen (Adj s) Y W :=
    .tail (.single (.inl (.yu bad.1))) (.inl (.uw bad.2))
  exact Bool.noConfusion (h Y W (by intro e; cases e) (by intro e; cases e) p)

theorem compulsory {r : Region} {s : Removal n} (h : Separates r s) :
    k r ≤ s.xy.toNat := by
  cases he : s.xy
  · have eq := h X Y (by intro e; cases e) (by intro e; cases e) (.single (.inl (.xy he)))
    cases r <;> simp [side, k] at *
  · cases r <;> decide

theorem coloring {r : Region} {s : Removal n} (t : Bool)
    (hc : ∀ x y, Link s x y → side r t x = side r t y) : Separates r s := by
  have same (x : Node) (hx : x ≠ U) : side r false x = side r t x := by
    cases x <;> first | rfl | contradiction
  intro x y hx hy p
  rw [same x hx, same y hy]
  clear hx hy
  induction p with
  | refl => rfl
  | tail _ e ih => exact ih.trans (e.elim (hc _ _) (fun b => (hc _ _ b).symm))

end
end QBDMathlib.Ch17.Marked
```

**Verification Summary:**

Because a single surviving parallel lane preserves connectivity between endpoints, any valid boundary separator must cut either all $YU$ lanes or all $UW$ lanes, plus the $XY$ lane whenever $X$ and $Y$ lie on opposite sides. The result characterizes feasible separators without evaluating their minimum cost or tying bundle capacities to triangle closure. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Necessary Bundle Removal** <Ref id="17.6.4" label="§17.6.4" />.

### 17.6.4.3 Commentary: Cost of Parallel Lanes {#17.6.4.3}

:::info[**Persistence of a Connection while One Lane Remains**]
:::

Parallel lanes connecting the same pair of vertices act redundantly for graph connectivity: as long as at least one lane survives in $YU$ and at least one lane survives in $UW$, the path $Y, U, W$ continues to connect opposite sides of every allowed boundary partition $T$. Partially thinning either relay bundle therefore achieves no separation at all; every valid separator must cut all $n$ lanes of $YU$ or both lanes of $UW$, alongside the $XY$ lane whenever $k = 1$.

Conversely, severing an entire relay bundle immediately removes the path obstruction because the interior relay $U$ is free to join whichever side remains connected to it. The direct $XY$ connection still requires a separate check. If $X$ and $Y$ lie on opposite sides, leaving that single lane intact defeats separation regardless of how many relay lanes are removed. If they lie on the same side, it can remain in service.

---

### 17.6.5 Lemma: Unique Minimum {#17.6.5}

:::info[**Least Separator Cost by Comparison of Relay Placements**]
:::

For any $T\in\{XY,YZ,ZW,WX\}$, let $k=k_{XY}(T)$ indicate whether $X$ and $Y$ lie on opposite sides and let $C_T(n)$ denote the least number of lanes whose removal separates $T$ from its complement in the network with capacities $(n_{XY},n_{YU},n_{UW})=(1,n,2)$, $n\in\mathbb N_0$. Then the minimum is

$$
C_T(n)=k+\min(n,2),\qquad
C_T(1+2c)=N_T(g)=k+1+c,\quad c=c_{\mathrm{closed}}(g)\in\{0,1\},
$$

where the cut placing $U$ with $W$ costs strictly less than the cut placing $U$ with $Y$ for $c=0$, the inequality reverses for $c=1$, and both cuts attain the minimum at the rival capacity $n=2$.

### 17.6.5.1 Proof: Unique Minimum {#17.6.5.1}

:::tip[**Attainment of the Bundle Lower Bound by Construction of Both Cuts**]
:::

**I. Lower Bound for Every Separator**

Each allowed $T$ separates $Y$ from $W$, and $k=0$ for $XY,ZW$ while $k=1$ for $YZ,WX$ (**Marked Network** <Ref id="17.6.1" label="§17.6.1" />). Let $x,y,u$ denote the numbers of removed lanes on $XY,YU,UW$, respectively. Every separator removes at least $k$ lanes on $XY$ and all lanes of at least one of $YU,UW$ (**Necessary Bundle Removal** <Ref id="17.6.4" label="§17.6.4" />). Thus $x\ge k$ and either $y=n$ or $u=2$. Nonnegativity of the remaining counts yields

$$
\begin{aligned}
y=n&\ \Longrightarrow\ x+y+u=x+n+u\ge k+n\ge k+\min(n,2),\\
u=2&\ \Longrightarrow\ x+y+u=x+y+2\ge k+2\ge k+\min(n,2).
\end{aligned}
$$

**II. Attainment by the Two Relay Placements**

A removal separates the boundary if a choice of side for $U$ leaves every surviving link with both endpoints on the same side (**Necessary Bundle Removal** <Ref id="17.6.4" label="§17.6.4" />). Both cuts remove the $XY$ lane exactly when $k=1$, so any surviving $XY$ link stays on one side.

The cut placing $U$ with $W$ removes all $n$ lanes of $YU$ and retains both lanes of $UW$. The cut placing $U$ with $Y$ retains all $n$ lanes of $YU$ and removes both lanes of $UW$. In each case every surviving relay link joins vertices on the same side. The respective removal counts and costs are

$$
\begin{aligned}
U\text{ with }W &: \quad (x,y,u)=(k,n,0),\qquad k+n+0=k+n,\\
U\text{ with }Y &: \quad (x,y,u)=(k,0,2),\qquad k+0+2=k+2 .
\end{aligned}
$$

The first cut attains the lower bound for $n\le 2$, including $n=0$, and the second attains it for $n\ge 2$. Hence

$$
C_T(n)=\min(k+n,k+2)=k+\min(n,2).
$$

**III. Enabled Capacities and the Rival Tie**

For each graph label $g$, the enabled capacity is $n=1+2c$ with $c=c_{\mathrm{closed}}(g)$ (**Marked Network** <Ref id="17.6.1" label="§17.6.1" />). Substitution into the two costs yields

$$
\begin{aligned}
c=0 &: \quad n=1,\qquad k+1<k+2,\qquad C_T(1)=k+1,\\
c=1 &: \quad n=3,\qquad k+2<k+3,\qquad C_T(3)=k+2 .
\end{aligned}
$$

Thus $C_T(1+2c)=k+1+c=N_T(g)$. The strict comparison selects the $W$ side for a gap and the $Y$ side for a closed graph. This uniqueness concerns the two relay placements only. At the rival capacity $n=2$ both placements attain the minimum,

$$
k+n=k+2=C_T(2).
$$

Q.E.D.

### 17.6.5.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.6.5.2}

:::note[**Lean 4 Encoding of Unique Minimum via Capacity Comparison**]
:::

Type-theoretic certification of the minimum separator cost $N_T(g) = k_{XY}(T) + 1 + c_{\mathrm{closed}}(g)$ and strict switching of the minimizing cut established in **Unique Minimum** <Ref id="17.6.5" label="§17.6.5" /> proceeds via the following verification strategy:

1.  **Model:** The enabled $YU$ capacity $n_{YU}(g) = 1 + 2c_{\mathrm{closed}}(g)$, lane-count formula $N_T(g)$, and separation predicate from **Marked Network** <Ref id="17.6.1" label="§17.6.1" /> and **Necessary Bundle Removal** <Ref id="17.6.4" label="§17.6.4" />.
2.  **Certified Claims:** The certified lemma constructs the two candidate cuts (placing relay $U$ on either side), proves both are separating with costs $k_{XY}(T) + n$ and $k_{XY}(T) + 2$, proves that $k_{XY}(T) + \min(n, 2)$ is the exact least separator cost, specializes to $n = 1 + 2c_{\mathrm{closed}}(g)$ to identify the minimum with $N_T(g)$, proves strict inequality between the two candidates for every graph label $g$, and proves an exact tie when $n = 2$.
3.  **Scope Boundary:** The general candidate, cost, and minimum theorems hold for every natural number $n$ and boundary region $r$; the enabled-minimum and strict-switch theorems specialize to the seven concrete graph labels (`Label`), and the tie theorem fixes $n = 2$. Installed record overhead and transition dynamics lie outside this combinatorial optimization certificate.

```lean
module

public import QBDMathlib.Ch17.L17_6_4_Separator

@[expose] public section

namespace QBDMathlib.Ch17.Marked
open Matrix
noncomputable section

def candidate (n : ℕ) (r : Region) (t : Bool) : Removal n :=
  ⟨decide (k r = 1), if t then ∅ else Finset.univ, if t then Finset.univ else ∅⟩

theorem feasible (n : ℕ) (r : Region) (t : Bool) : Separates r (candidate n r t) := by
  apply coloring t
  intro x y e
  cases e with
  | xy h => cases r <;> simp [candidate, side, k] at *
  | yu h => cases t <;> simp [candidate, side] at *
  | uw h => cases t <;> simp [candidate, side] at *

theorem price (n : ℕ) (r : Region) (t : Bool) :
    cost (candidate n r t) = k r + (if t then 2 else n) := by
  cases t <;> cases r <;> simp [cost, candidate, k]

theorem minimum (n : ℕ) (r : Region) :
    IsLeast (cost '' {s : Removal n | Separates r s}) (k r + min n 2) := by
  constructor
  · by_cases h : n ≤ 2
    · exact ⟨_, feasible n r false, by simp [price, min_eq_left h]⟩
    · exact ⟨_, feasible n r true, by simp [price, min_eq_right (le_of_not_ge h)]⟩
  · rintro _ ⟨s, hs, rfl⟩
    change Separates r s at hs
    have := compulsory hs
    unfold cost
    rcases whole hs with h | h <;> rw [h, Finset.card_univ, Fintype.card_fin] <;> omega

def enabled (g : Label) := 1 + 2 * (closed g).toNat

theorem enabled_minimum (r : Region) (g : Label) :
    IsLeast (cost '' {s : Removal (enabled g) | Separates r s}) (lanes r g) := by
  have h := minimum (enabled g) r
  unfold enabled at *
  unfold lanes
  revert h
  cases closed g <;> exact id

theorem strict_switch (r : Region) (g : Label) :
    cost (candidate (enabled g) r (closed g)) <
      cost (candidate (enabled g) r (!(closed g))) := by
  rw [price, price]
  unfold enabled
  cases closed g <;> simp

theorem rival_tie (r : Region) : cost (candidate 2 r false) = cost (candidate 2 r true) := by
  simp [price]

end
end QBDMathlib.Ch17.Marked
```

**Verification Summary:**

For every boundary region and graph label, the least separator cost equals $N_T(g) = k_{XY}(T) + 1 + c_{\mathrm{closed}}(g)$, and closing or opening the triangle strictly switches which of the two rival relay cuts is cheaper. The certificate is purely combinatorial on the five-node lane network and does not include the constant record-register overhead or dynamical transition probabilities. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Unique Minimum** <Ref id="17.6.5" label="§17.6.5" />.

### 17.6.5.3 Commentary: Change of the Minimizing Cut {#17.6.5.3}

:::info[**Reversal of the Cheaper Bundle upon Triangle Closure**]
:::

Closing the marked triangle enables two additional lanes between $Y$ and the relay $U$, yet the minimum cost of separating the same boundary region rises by only one lane. With a gap in the triangle, cutting the single enabled lane on $YU$ breaks the path from $Y$ to $W$. After closure, cutting that same bundle costs three lanes. The two lanes on $UW$ now offer the cheaper way to break the path.

The boundary region fixes which terminals lie on each side of the cut. It leaves the interior relay free to belong to either side. The minimizing partition groups $U$ with $W$ during a gap and with $Y$ after closure. In this sense the cut moves across the relay even though the boundary stays fixed. The installed graph and history registers contribute the same crossing cost in both placements, so the increase in the proposed area comes entirely from the change in the minimum number of enabled lanes crossed.

---

### 17.6.6 Lemma: Equal Record Cost {#17.6.6}

:::info[**Constant Installed Capacity from the Graph and History Registers**]
:::

Let $T\in\{XY,YZ,ZW,WX\}$ and take either relay placement and either history holder in the marked network. Then the crossing cost of the installed graph and history registers in natural logarithmic units is $\ln 84$.

### 17.6.6.1 Proof: Equal Record Cost {#17.6.6.1}

:::tip[**Record Cost by Counting Factors across Each Boundary Partition**]
:::

**I. Which Record Ports Cross**

With $Y$ on side one and $W$ on side zero, the boundary values of $X,Z$ are $1-k,k$ respectively (**Necessary Bundle Removal** <Ref id="17.6.4" label="§17.6.4" />). For $k=0$ the pair is $(1,0)$ and for $k=1$ it is $(0,1)$. Thus both $XZ$ and $YW$ cross every partition, regardless of the relay side.

**II. Dimensions of the Crossing Factors**

The graph label and the slot or empty symbol use the $Y,W$ ports, and the three-valued marker uses $X,Z$ (**Marked Network** <Ref id="17.6.1" label="§17.6.1" />). The graph register distinguishes one intact label, three gaps and three restorations. The slot register has three choices plus the empty symbol. The installed dimensions are therefore

$$
d_{\mathrm{graph}}=1+3+3=7,\qquad
d_{\mathrm{slot}}=3+1=4,\qquad
d_{\mathrm{marker}}=3 .
$$

**III. Cost for Either History Holder**

With retained history the marker and slot are visible. With environmental history the visible history is blank, but the same two factors are installed (**Marked Network** <Ref id="17.6.1" label="§17.6.1" />). Counting the joint basis choices across the two crossing port pairs yields

$$
\ln\bigl((d_{\mathrm{graph}}d_{\mathrm{slot}})d_{\mathrm{marker}}\bigr)
=\ln((7\cdot4)\cdot3)=\ln 84 .
$$

This common term is independent of which enabled lanes the separator removes.

Q.E.D.

### 17.6.6.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.6.6.2}

:::note[**Lean 4 Encoding of Equal Record Cost via Constant Register Dimension**]
:::

Type-theoretic certification of the constant installed-record cost $\ln 84$ across all boundary regions, relay placements, and history holders established in **Equal Record Cost** <Ref id="17.6.6" label="§17.6.6" /> proceeds via the following verification strategy:

1.  **Model:** The seven-state graph register (`Label`), four-valued input/slot component (`Input`), three-valued history marker (`Fin 3`), boundary regions, and history-holder indicator from **Marked Network** <Ref id="17.6.1" label="§17.6.1" />.
2.  **Certified Claims:** The certified lemma proves that the logarithmic dimension of the installed graph and history registers crossing any boundary cut equals $\ln 84$ identically, regardless of the region $r$, the relay placement $t$, or whether history is retained or held by the environment.
3.  **Scope Boundary:** The single exported theorem quantifies over all four boundary regions $r$, both Boolean relay assignments $t$, and both holder locations (`Holder`); the relay and holder parameters appear in the signature without changing the constant value $7 \times 3 \times 4 = 84$. State-dependent Shannon entropy of the record distribution and enabled-lane capacities lie outside this fixed-dimension certificate.

```lean
module

public import QBDMathlib.Ch17.MarkedNetworkDefs

@[expose] public section

namespace QBDMathlib.Ch17.Marked
open Matrix
noncomputable section

/-- XZ and YW each cross all four partitions, independently of U. -/
def installedRecords (r : Region) (_relay : Bool) (_loc : Holder) : ℝ :=
  let x := decide (k r = 0)
  let z := decide (k r = 1)
  Real.log ((Fintype.card Label : ℝ) * (if x ≠ z then Fintype.card (Fin 3) else 1) *
    Fintype.card Input)

theorem record_cost (r : Region) (t : Bool) (loc : Holder) :
    installedRecords r t loc = Real.log 84 := by
  cases r <;> norm_num [installedRecords, k, Label, Input, Slot, Fintype.card_option]

end
end QBDMathlib.Ch17.Marked
```

**Verification Summary:**

Because the $XZ$ and $YW$ register pairs cross every boundary partition regardless of relay placement or history holder, the installed record capacity contributes the same constant $\ln 84$ to every competing separator. This identity accounts only for the fixed installed register dimension and does not evaluate state-dependent record entropies. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Equal Record Cost** <Ref id="17.6.6" label="§17.6.6" />.

### 17.6.6.3 Commentary: Accounting for the Record {#17.6.6.3}

:::info[**Common Record Cost in the Comparison of Separators**]
:::

Across all four boundary regions $T \in \{XY, YZ, ZW, WX\}$, the port pairs $YW$ and $XZ$ always straddle opposite sides of the cut, regardless of which side holds the interior relay $U$. Because $YW$ carries the seven-state graph register together with the four-valued slot component and $XZ$ carries the three-valued marker, the installed record registers contribute the exact same logarithmic crossing capacity $\ln(7 \cdot 4 \cdot 3) = \ln 84$ to every competing separator.

This crossing cost counts installed register dimensions. When the observer retains the history, the visible ports carry the marker and slot values. When the environment holds the history, those same ports display a blank even though the graph label remains visible. The cost therefore decides neither who can read the history register nor how much uncertainty its contents carry. It adds the same amount to both candidate cuts.

---

### 17.6.7 Lemma: Triangle Transition Row {#17.6.7}

:::info[**Four Outcomes from Retention or Deletion on the Intact Triangle**]
:::

Let $\mu,\lambda\ge0$ be the friction and catalysis parameters of the frozen tick on the isolated height-zero directed triangle $C$. Then its transition row is

$$
P_{C,C}=1-q,\qquad P_{C,P_e}=\frac q3\quad(e=0,1,2),
\qquad q=\min\left\{1,\tfrac12(1+2\lambda)e^{-2\mu}\right\},
$$

with all other entries zero.

### 17.6.7.1 Proof: Triangle Transition Row {#17.6.7.1}

:::tip[**Transition Row by Enumeration of Frozen Sites and Uniform Edge Selection**]
:::

**I. Exhaustion of the Frozen Sites**

A candidate addition needs a directed two-path whose return edge is absent (**Addition Mode** <Ref id="4.5.3" label="§4.5.3" />). Each vertex has just one successor. The complete list of two-paths and their return edges is

$$
\begin{array}{c|c}
0\to1\to2 & 2\to0\\
1\to2\to0 & 0\to1\\
2\to0\to1 & 1\to2
\end{array}
$$

Every return edge is present. These three paths close to rotations of a single directed triangle. Selecting its least vertex as the first leaves only $(0,1,2)$, and the reverse orientation lacks its edges. Thus there is one deletion trial and no addition trial.

**II. Stress and Trigger Probability**

Each vertex belongs to the one triangle. Deletion stress subtracts one from the sum of the three incidence counts and clips below at zero (**Catalytic Tension Factor** <Ref id="4.5.2" label="§4.5.2" />). Hence

$$
s_{\mathrm{del}}=\max(0,1+1+1-1)=2 .
$$

The base deletion probability is $1/2$ (**Deletion Probability** <Ref id="4.5.7" label="§4.5.7" />). Multiplication by the deletion tension and clipping at one yield

$$
q=\min\left\{1,\tfrac12(1+\lambda s_{\mathrm{del}})
e^{-\mu s_{\mathrm{del}}}\right\}
=\min\left\{1,\tfrac12(1+2\lambda)e^{-2\mu}\right\}.
$$

For $\lambda\ge0$ the unclipped expression is positive for every real $\mu$, so $0<q\le1$. The frozen law here uses $\mu\ge0$.

**III. Realized Snapshots**

The deletion trial either leaves the cycle intact or selects one of its three edges uniformly upon triggering (**Deletion Mode** <Ref id="4.5.4" label="§4.5.4" />). The empty product of addition probabilities is one. With $\varnothing$ for no deletion, the complete selection law is

$$
\begin{array}{c|c|c|c}
\text{selection}&\text{removed edge}&\text{successor}&\text{weight}\\ \hline
\varnothing&\text{none}&C&1-q\\
0&0\to1&P_0&q/3\\
1&1\to2&P_1&q/3\\
2&2\to0&P_2&q/3
\end{array}
$$

Every surviving edge keeps height zero. The sites were fixed before deletion, so no new gap is filled during this tick. The four weights sum to $(1-q)+3(q/3)=1$, including the case $q=1$ when the intact outcome has zero mass.

Q.E.D.

### 17.6.7.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.6.7.2}

:::note[**Lean 4 Encoding of Triangle Transition Row via Frozen-Tick Outcome Exhaustion**]
:::

Type-theoretic certification of the intact-triangle transition row $P_{C,C} = 1 - q$ and $P_{C,P_e} = q/3$ established in **Triangle Transition Row** <Ref id="17.6.7" label="§17.6.7" /> proceeds via the following verification strategy:

1.  **Model:** The three-slot directed triangle embedded as a timestamped graph on `Slot` from **Marked Network** <Ref id="17.6.1" label="§17.6.1" /> and **Transported Cycle Indicator** <Ref id="17.6.3" label="§17.6.3" />, coupled to the Chapter 4 frozen-tick kernel and deletion-stress law.
2.  **Certified Claims:** The certified lemma establishes that the intact triangle has a unique deletion site with deletion stress $2$ and no addition sites, proves that every frozen-tick outcome is uniquely determined by its choice in `Input`, verifies that the frozen-tick law reproduces the symmetric weights $1 - q$ and $q/3$ for $q = q_{\mathrm{del}}(\mu, l, 2)$, and proves that realizing each outcome yields the exact graph $C$ or $P_e$ with deleted edge $e$.
3.  **Scope Boundary:** The transition-weight theorem is parameterized by non-negative real rate parameters $\mu, l \ge 0$, while the site-classification, exhaustion, and graph-realization theorems are concrete on the three-vertex intact triangle (`graph none`). Restoration from gap graphs $P_e$ and two-tick joint weights are established in **Gap Restoration** <Ref id="17.6.8" label="§17.6.8" /> rather than here.

```lean
module

public import QBDMathlib.Ch17.L17_6_3_MarkedCycle
public import QBDMathlib.Ch04.FrozenTickKernel
public import QBD.Ch02.L2_6_7_LeastConstructiveCountermodel

@[expose] public section

namespace QBDMathlib.Ch17.Marked
open Matrix
noncomputable section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch04 QBDMathlib.Ch04

def graph (g : Input) : TimestampedGraph Slot :=
  ⟨fun e => active (.inl g) e.1 e.2, fun _ => 0⟩

def edge (e : Slot) : Edge Slot := (e, e+1)

def triangle : TriangleSite (graph none) :=
  ⟨(0,1,2), by unfold DeletionMode DiGraph.ThreeCycle DiGraph.TwoPath; decide⟩

set_option maxHeartbeats 2000000 in
theorem only_triangle (c : TriangleSite (graph none)) : c = triangle := by
  have h : ∀ x y z : Slot, DeletionMode (graph none) x y z → x < y → x < z →
      (x,y,z) = ((0,1,2) : Slot × Slot × Slot) := by
    unfold DeletionMode DiGraph.ThreeCycle DiGraph.TwoPath
    decide
  exact Subtype.ext (h _ _ _ c.property.1 c.property.2.1 c.property.2.2)

theorem no_addition (a' : AdditionSite (graph none)) : False := by
  have h : ∀ x y z : Slot, (graph none).toDiGraph.TwoPath x y z → (graph none).edges (z,x) := by
    unfold DiGraph.TwoPath
    decide
  exact a'.property.2.2.1 (h _ _ _ a'.property.1.1)

def acceptedQ (μ l : ℝ) := deletionProbability μ l 2

theorem stress_two : deletionStress (graph none) 0 1 2 = 2 := by decide

def selection (j : Input) : FrozenTickOutcome (graph none) := (fun _ => false, fun _ => j)

theorem exhaustive (ξ : FrozenTickOutcome (graph none)) : ξ = selection (ξ.2 triangle) := by
  apply Prod.ext
  · funext x; exact (no_addition x).elim
  · funext x; rw [only_triangle x]; rfl

theorem triangle_row {μ l : ℝ} (hm : 0 ≤ μ) (hl : 0 ≤ l) (j : Input) :
    (frozenTickLaw (graph none) μ l hm hl).weight (selection j) =
      weight (acceptedQ μ l) none (.inl j) := by
  let : IsEmpty (AdditionSite (graph none)) := ⟨no_addition⟩
  let : Unique (TriangleSite (graph none)) := ⟨⟨triangle⟩, only_triangle⟩
  change (∏ x, (frozenAdditionTrial (graph none) μ hm x).weight false) *
    (∏ c, (frozenDeletionTrial (graph none) μ l hl c).weight j) = _
  rw [Fintype.prod_empty, one_mul, Fintype.prod_unique, frozen_deletion_trial_weight]
  change triangleDeletionWeight (weightedDeletion (graph none) μ l 0 1 2) j = _
  rw [weightedDeletion, stress_two]
  cases j <;> simp [weight, triangleDeletionWeight, acceptedQ, a, b]

theorem purge (j : Input) (e : Edge Slot) :
    frozenDeletions (graph none) (selection j) e ↔ ∃ i, j = some i ∧ edge i = e := by
  have coord (i : Slot) : triangleCoordinate triangle.val i = edge i := by fin_cases i <;> rfl
  constructor
  · rintro ⟨c,i,h,p⟩
    rw [only_triangle c, coord] at p
    exact ⟨i,h,p⟩
  · rintro ⟨i,h,p⟩
    exact ⟨triangle,i,h,(coord i).trans p⟩

theorem realized_input (j : Input) :
    realizeFrozenTick (graph none) (selection j) = graph j := by
  have empty (e : Edge Slot) : ¬ retainedAdditions (frozenAdditions (graph none) (selection j)) e :=
    fun h => no_addition h.1.choose
  unfold realizeFrozenTick evolutionOperator
  change TimestampedGraph.mk _ _ = TimestampedGraph.mk _ _
  rw [TimestampedGraph.mk.injEq]
  constructor
  · funext e
    simp only [evolutionEdges, empty, or_false, purge]
    apply Bool.eq_iff_iff.mpr
    rw [decide_eq_true_iff]
    rcases e with ⟨x,y⟩
    simp [graph, active, height, TimestampedGraph.edges, edge]
    grind
  · funext e
    simp only [empty, ↓reduceIte]; split <;> rfl

end
end QBDMathlib.Ch17.Marked
```

**Verification Summary:**

Starting from the intact three-vertex triangle, the frozen-tick law admits no additions and exactly one deletion site of stress $2$, producing the exact transition row $1 - q$ on retention and $q/3$ on each of the three single-edge gaps. This module certifies only the first-row transitions out of $C$ and does not yet verify deterministic restoration from the gap states. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Triangle Transition Row** <Ref id="17.6.7" label="§17.6.7" />.

### 17.6.7.3 Commentary: Symmetry of Deletion Outcomes {#17.6.7.3}

:::info[**Distribution of Total Deletion Mass among the Three Gaps**]
:::

On the isolated height-zero triangle $C$, every directed two-path already has its return edge present, so no open addition site exists and the frozen tick executes a single deletion trial with deletion stress two. The catalysis parameter $\lambda$ and friction parameter $\mu$ enter only through the total deletion probability $q = \min\{1, \frac{1}{2}(1 + 2\lambda)e^{-2\mu}\}$, leaving probability $1 - q$ for the triangle to remain intact at $C$ with all three edges present.

When deletion triggers, the three slots of the directed triangle are completely equivalent under cyclic rotation, so the selection rule distributes the total deletion mass $q$ uniformly as $q / 3$ across the three gap labels $P_0, P_1, P_2$. Even though the microscopic update branches into three distinct gaps, every gap carries identical closure status $c = 0$, allowing all three outcomes to contribute identically to the enabled separator count.

---

### 17.6.8 Lemma: Gap Restoration {#17.6.8}

:::info[**Certain Restoration from the Unique Missing Return Edge**]
:::

Suppose the isolated triangle starts at $C$ with all heights zero and evolves by frozen ticks with friction $\mu\ge0$ and catalysis $\lambda\ge0$. Then for each gap $P_e$ at tick one, the transition at tick two is $P_{P_e,C_e}=1$, with slot $e$ restored at height one and birth tick two.

### 17.6.8.1 Proof: Gap Restoration {#17.6.8.1}

:::tip[**Two-Tick Path Weights by Enumeration of Return Edges**]
:::

**I. The Unique Return in Each Gap**

The gap $P_e$ lacks $e\to e+1$ and retains the other two edges (**Marked Network** <Ref id="17.6.1" label="§17.6.1" />). The only vertex with both an incoming and an outgoing edge is $e+2$ modulo three. The possible paths and proposed additions are

$$
\begin{array}{c|c|c}
\text{gap}&\text{surviving path}&\text{return}\\ \hline
P_0&1\to2\to0&0\to1\\
P_1&2\to0\to1&1\to2\\
P_2&0\to1\to2&2\to0
\end{array}
$$

Each path has three distinct vertices, no direct edge from its start to its end and no alternative middle vertex. Its return is missing. There is no directed triangle available for deletion.

**II. Height and Admissibility of the Addition**

A new edge takes one plus the maximum incoming height at its source in the input snapshot (**Creation Timestamp** <Ref id="1.4.4" label="§1.4.4" />). The only edge entering $e$ has height zero. Thus the proposed height is $1+0=1$. The candidate must also preserve acyclic effective causality (**Addition Mode** <Ref id="4.5.3" label="§4.5.3" />). Effective influence requires a simple path of at least two edges with strictly increasing heights (**Axiom 3 Acyclic Effective Causality** <Ref id="2.7.1" label="§2.7.1" />). On three vertices only two-edge simple paths can qualify. The three consecutive height pairs after insertion are

$$
(0,0),\quad (0,1),\quad (1,0).
$$

Only $(0,1)$ increases, on $e+2\to e\to e+1$. The resulting single effective arrow $e+2\to e+1$ cannot form a cycle. Thus the unique proposed return is admissible.

**III. Weight and Birth of the Restored Edge**

The frozen gap contains no triangle, so all three incidence counts vanish. The addition probability is the friction factor at their sum (**Catalytic Tension Factor** <Ref id="4.5.2" label="§4.5.2" />),

$$
s_{\mathrm{add}}=0+0+0=0,\qquad
P_{P_e,C_e}=e^{-\mu s_{\mathrm{add}}}\cdot1=1 .
$$

The factor one is the empty deletion product. The sole successful proposal has no competing reverse proposal. Its insertion restores the intact edge set with heights $H_i=\mathbf1_{\{i=e\}}$. For a substrate at tick one the new occurrence receives birth tick $1+1=2$. The restored label $C_e$ differs from $C$ at the restored height.

**IV. The Second Split from an Intact First Output**

Write $a=1-q$ and $b=q/3$ for the intact and individual gap weights (**Triangle Transition Row** <Ref id="17.6.7" label="§17.6.7" />). If the first output was $C$, the same intact row applies again. If it was $P_e$, the unit restoration row applies. Multiplying along the paths yields

$$
\begin{aligned}
\Pr(C\to C\to C)&=a^2,\\
\Pr(C\to C\to P_e)&=ab,\\
\Pr(C\to P_e\to C_e)&=b\cdot1=b .
\end{aligned}
$$

These exhaust the seven second outputs since $a^2+3ab+3b=a(a+3b)+3b=1$. A gap first created at tick two remains open at that tick. The products are algebraic identities in $q$ and define probabilities throughout $0\le q\le1$, including zero-mass paths.

Q.E.D.

### 17.6.8.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.6.8.2}

:::note[**Lean 4 Encoding of Gap Restoration via Zero-Stress Forced Addition**]
:::

Type-theoretic certification of the deterministic gap restoration $P_{P_e, C_e} = 1$ at height one established in **Gap Restoration** <Ref id="17.6.8" label="§17.6.8" /> proceeds via the following verification strategy:

1.  **Model:** The three gap graphs $P_e$ and transition weights from **Marked Network** <Ref id="17.6.1" label="§17.6.1" /> and **Triangle Transition Row** <Ref id="17.6.7" label="§17.6.7" />, evaluated under the Chapter 4 frozen-tick addition law and substrate evolution.
2.  **Certified Claims:** The certified lemma proves that each gap $P_e$ has no deletion sites and a unique zero-stress addition site restoring edge $e$ with probability $1$, verifies that the restored edge receives creation height $1$ while restoring the full triangle edge set, proves the bounds $0 < q_{\mathrm{del}}(\mu, l, 2) \le 1$, evaluates the two-tick joint weights, and confirms that the restored edge's active birth tick equals $2$ when evolving from tick $1$.
3.  **Scope Boundary:** The restoration-weight theorems take non-negative real parameters $\mu, l \ge 0$ (the probability bounds require only $0 \le l$), the joint-weight identities hold for arbitrary real $q$, and the birth-time theorem applies to any three-vertex `CausalGraphSubstrate 3` at tick $1$, all specialized to the three gap graphs $P_e$. Protected isometric lifting and operator pullbacks lie outside this graph-dynamics module.

```lean
module

public import QBDMathlib.Ch17.L17_6_7_TriangleRow

@[expose] public section

namespace QBDMathlib.Ch17.Marked
open Matrix
noncomputable section

open QBD QBD.Ch01 QBD.Ch02 QBD.Ch04 QBDMathlib.Ch04
set_option maxHeartbeats 2500000

def returnSite (e : Slot) : AdditionSite (graph (some e)) :=
  ⟨(e+1,e+2,e), by
    refine ⟨?_, ?_, ?_, three_vertex_axiom1_acyclic (by decide) ?_⟩
    · unfold GeometricConstructibility DiGraph.TwoPath UniqueTwoPathSupport
      fin_cases e <;> decide
    · fin_cases e <;> decide
    · fin_cases e <;> decide
    · unfold SatisfiesAxiom1 DirectedCausalLink
      fin_cases e <;> decide⟩

theorem only_return (e : Slot) (x : AdditionSite (graph (some e))) : x = returnSite e := by
  have h : ∀ i v w u : Slot, (graph (some i)).toDiGraph.TwoPath v w u →
      (v,w,u) = (i+1,i+2,i) := by
    unfold DiGraph.TwoPath
    decide
  exact Subtype.ext (h e _ _ _ x.property.1.1)

theorem no_triangle (e : Slot) (x : TriangleSite (graph (some e))) : False := by
  have h : ∀ i v w u : Slot, ¬ DeletionMode (graph (some i)) v w u := by
    unfold DeletionMode DiGraph.ThreeCycle DiGraph.TwoPath
    decide
  exact h e _ _ _ x.property.1

def restore (e : Slot) : FrozenTickOutcome (graph (some e)) := (fun _ => true, fun _ => none)

theorem restoration {μ l : ℝ} (hm : 0 ≤ μ) (hl : 0 ≤ l) (e : Slot) :
    (frozenTickLaw (graph (some e)) μ l hm hl).weight (restore e) = 1 := by
  let : IsEmpty (TriangleSite (graph (some e))) := ⟨no_triangle e⟩
  let : Unique (AdditionSite (graph (some e))) := ⟨⟨returnSite e⟩, only_return e⟩
  change (∏ x, (frozenAdditionTrial (graph (some e)) μ hm x).weight true) *
    (∏ c, (frozenDeletionTrial (graph (some e)) μ l hl c).weight none) = _
  rw [Fintype.prod_unique, Fintype.prod_empty, mul_one, frozen_addition_trial_weight]
  have hz : additionStress (graph (some e)) (e+1) (e+2) e = 0 := by fin_cases e <;> decide
  change weightedAddition (graph (some e)) μ (e+1) (e+2) e = 1
  simp [weightedAddition, hz, additionProbability, additionTension]

theorem retained (e : Slot) (p : Edge Slot) :
    retainedAdditions (frozenAdditions (graph (some e)) (restore e)) p ↔ edge e = p := by
  have h (s : Edge Slot) : frozenAdditions (graph (some e)) (restore e) s ↔ edge e = s := by
    constructor
    · rintro ⟨x,_,hx⟩
      rw [only_return e x] at hx
      exact hx
    · exact fun hs => ⟨returnSite e,rfl,hs⟩
  rw [retainedAdditions, h, h]
  refine ⟨And.left, ?_⟩
  rintro rfl
  exact ⟨rfl, by fin_cases e <;> decide⟩

theorem born (e i : Slot) :
    (realizeFrozenTick (graph (some e)) (restore e)).H (edge i) =
      if e = i then 1 else 0 := by
  have he : edge e = edge i ↔ e = i := ⟨fun h => congrArg Prod.fst h, by rintro rfl; rfl⟩
  have ht : newCreationHeight (graph (some e)) i = 1 := by fin_cases e <;> fin_cases i <;> decide
  simp only [realizeFrozenTick, evolutionOperator, retained, he]
  split
  · exact ht
  · split <;> rfl

theorem restored_edges (e : Slot) :
    (realizeFrozenTick (graph (some e)) (restore e)).E = (graph none).E := by
  funext p
  have hd : ¬ frozenDeletions (graph (some e)) (restore e) p := fun h => no_triangle e h.choose
  simp only [realizeFrozenTick, evolutionOperator, evolutionEdges, retained, hd, not_false_eq_true,
    and_true]
  apply Bool.eq_iff_iff.mpr
  rw [decide_eq_true_iff]
  rcases p with ⟨i,j⟩
  simp [graph, active, height, TimestampedGraph.edges, edge]
  grind

theorem accepted_bounds (μ : ℝ) {l : ℝ} (hl : 0 ≤ l) :
    0 < acceptedQ μ l ∧ acceptedQ μ l ≤ 1 :=
  deletion_probability_bounds hl (by norm_num)

theorem restoration_row {μ l : ℝ} (hm : 0 ≤ μ) (hl : 0 ≤ l) (e : Slot) :
    (frozenTickLaw (graph (some e)) μ l hm hl).weight (restore e) =
      weight (acceptedQ μ l) (some e) (.inr e) := by
  simp [restoration, weight]

theorem joint_birth (q : ℝ) (e : Slot) : joint q (some e) (.inr e) = b q := by
  simp [joint, weight]

theorem second_split (q : ℝ) (j : Input) :
    joint q none (.inl j) = a q * (if j = none then a q else b q) := by
  simp [joint, weight]

theorem birth_time (S : CausalGraphSubstrate 3) (e : Slot)
    (ht : S.tick = 1) :
    (evolveSubstrate S (frozenAdditions (graph (some e)) (restore e))
      (frozenDeletions (graph (some e)) (restore e))).activeBirth (edge e) = 2 := by
  simp [evolveSubstrate, retained, ht]

end
end QBDMathlib.Ch17.Marked
```

**Verification Summary:**

Every single-edge gap $P_e$ has zero addition stress and restores its missing edge with probability $1$ on the next tick, recreating the triangle edge set with creation height $1$ and active birth tick $2$. This certification covers only the discrete graph-transition law on the three gap states and does not yet lift the transition table to a quantum channel or pullback operator. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Gap Restoration** <Ref id="17.6.8" label="§17.6.8" />.

### 17.6.8.3 Commentary: Duration of a Gap {#17.6.8.3}

:::info[**Dependence of Certain Restoration on the Height-One Input**]
:::

Deleting slot $e$ from the height-zero triangle $C$ at tick one leaves a single open directed two-path whose missing return edge is slot $e$. Because no closed three-cycle remains to trigger a competing deletion trial and the open two-path satisfies the addition rule unambiguously, the frozen tick at step two restores slot $e$ with certainty ($P_{P_e, C_e} = 1$), raising its height to one and stamping it with birth tick two while the other two edges remain at height zero.

The separator count rebounds to its closed value on the next tick, yet the graph does not return to the initial snapshot. The height-one edge in $C_e$ identifies the restored slot even though the closure bit agrees with that of $C$. The two-tick calculation leaves subsequent evolution of these restored graphs open.

---

### 17.6.9 Lemma: Closure Effect {#17.6.9}

:::info[**Closure Effect as a Weighted Sum of Intact and Gap Projections**]
:::

Let $0\le q\le1$ and let $W$ be the marked network lift with orthogonal records $\lvert g,y\rangle$ and identity action on an arbitrary finite-dimensional protected space $D$, with the history held by the observer or the environment. Then the pullback of the visible closure indicator $c(y)$ on the legal inputs $C,P_0,P_1,P_2$ is

$$
W^\dagger\bigl(\operatorname{diag}_y(c(y))\otimes I_D\otimes I_{\mathrm{hist}}\bigr)W
=(1-q)\Pi_C+\Pi_P ,
$$

where $\Pi_C$ and $\Pi_P$ project onto the intact input and the three gap inputs respectively, including their data factors.

### 17.6.9.1 Proof: Closure Effect {#17.6.9.1}

:::tip[**Closure Pullback via Contraction of Protected Transition Records**]
:::

**I. Branches for the Legal Inputs**

The intact row has weight $1-q$ at $C$ and $q/3$ at each $P_e$ (**Triangle Transition Row** <Ref id="17.6.7" label="§17.6.7" />). Each gap row has weight one at $C_e$ (**Gap Restoration** <Ref id="17.6.8" label="§17.6.8" />). Here the table parameter can be any $q\in[0,1]$ (**Marked Network** <Ref id="17.6.1" label="§17.6.1" />). All entries are nonnegative and the row sums are $(1-q)+3(q/3)=1$ and $1$, respectively.

For each output $y$ and data basis vector $\lvert i\rangle$ the branch from $g$ is

$$
B_{yg}\lvert i\rangle=\sqrt{P_{gy}}\,
\lvert i\rangle\otimes\lvert g,y\rangle .
$$

Thus each nonzero branch carries the original data with an orthogonal transition record.

**II. Entries of the Successor Effects**

The effect $E_y$ has input block $(g,h)$ equal to $B_{yg}^\dagger B_{yh}$ (**Successor Effect** <Ref id="17.1.4" label="§17.1.4" />). For input coordinates $(g,i),(h,j)$,

$$
\begin{aligned}
(E_y)_{(g,i),(h,j)}
&=\sqrt{P_{gy}}\sqrt{P_{hy}}\,
\langle i\mid j\rangle\langle g,y\mid h,y\rangle\\
&=\sqrt{P_{gy}}\sqrt{P_{hy}}\,\delta_{ij}\delta_{gh}
=\delta_{gh}\delta_{ij}P_{gy}.
\end{aligned}
$$

Summing over $y$ yields the identity on the legal inputs, so $W$ is isometric. Each diagonal input block is $P_{gy}I_D$, establishing calibration on every unit data vector.

**III. Pullback of a Visible Function**

The graph label stays visible for either history holder (**Marked Network** <Ref id="17.6.1" label="§17.6.1" />). A function of that label acts as the identity on the record, so for any complex function $f$ on the seven labels its pullback $F_f$ satisfies

$$
(F_f)_{(g,i),(h,j)}
=\sum_y f(y)(E_y)_{(g,i),(h,j)}
=\delta_{gh}\delta_{ij}\sum_y P_{gy}f(y).
$$

No step of this contraction depends on which holder has the record.

**IV. Evaluation of the Closure Indicator**

The intact and restored labels have closure bit one and the gaps have bit zero (**Transported Cycle Indicator** <Ref id="17.6.3" label="§17.6.3" />). The two row evaluations are

$$
\begin{aligned}
\sum_y P_{C,y}c(y)&=(1-q)\cdot1+\sum_{e=0}^2(q/3)\cdot0=1-q,\\
\sum_y P_{P_e,y}c(y)&=1\cdot c(C_e)=1 .
\end{aligned}
$$

The off-diagonal entries vanish and each data block is scalar. Hence $F_c=(1-q)\Pi_C+\Pi_P$ for both holders, including $q=0$ and $q=1$.

Q.E.D.

### 17.6.9.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.6.9.2}

:::note[**Lean 4 Encoding of Closure Effect via Protected Lift Pullback**]
:::

Type-theoretic certification of the closure pullback operator $(1 - q)\Pi_C + \Pi_P$ established in **Closure Effect** <Ref id="17.6.9" label="§17.6.9" /> proceeds via the following verification strategy:

1.  **Model:** The stochastic transition table $P$ for $q \in [0, 1]$, protected isometric lift $W$, closure-sector projectors $\Pi_C$ and $\Pi_P$, and history-holder indicator from **Marked Network** <Ref id="17.6.1" label="§17.6.1" /> on the finite input-data space $\mathrm{Input} \times D$.
2.  **Certified Claims:** The certified lemma verifies that the transition weights form a valid stochastic table and that the protected lift is compatible with it, derives the exact diagonal matrix entry of the pullback of any label function $f : \mathrm{Label} \to \mathbb C$, and evaluates the pullback of the closure indicator to $(1 - q)\Pi_C + \Pi_P$ for either history holder.
3.  **Scope Boundary:** The exported theorems take a real parameter $q \in [0, 1]$, an arbitrary finite data index type $D$ with decidable equality (the lift and sector definitions omit finiteness), and either history-holder location (`Holder`). The moving-minimum step operator, algebra centrality, and discrete predictability equivalence are established in **Predictable Moving Minimum** <Ref id="17.6.2" label="§17.6.2" /> rather than here.

```lean
module

public import QBDMathlib.Ch17.MarkedNetworkDefs

@[expose] public section

namespace QBDMathlib.Ch17.Marked
open Matrix
noncomputable section

variable {q : ℝ} (h₀ : 0 ≤ q) (h₁ : q ≤ 1)

def kernel {q : ℝ} (h₀ : 0 ≤ q) (h₁ : q ≤ 1) : Table Input Label where
  p := weight q
  nonneg g y := by
    cases g <;> cases y <;> simp [weight, a, b] <;> split <;> positivity
  row g := by
    cases g <;> simp [Fintype.sum_sum_type, Fintype.sum_option, weight, a, b, Slot]; ring

variable (D : Type*) [Fintype D] [DecidableEq D]

def lift (loc : Holder) :=
  tableEvents (D := D) (kernel h₀ h₁) (fun g => height (.inl g)) loc

theorem protected_lift (loc : Holder) :
    Compatible (kernel h₀ h₁) (lift h₀ h₁ D loc).branches :=
  table_lift _ _ _

def sector (c : Bool) : Op (Input × D) :=
  diagonal fun x => if closed (.inl x.1) = c then 1 else 0

def pull (loc : Holder) (f : Label → ℂ) : Op (Input × D) :=
  ∑ y, f y • effect (lift h₀ h₁ D loc).branches y

theorem pull_entry (loc : Holder) (f : Label → ℂ) (x z : Input × D) :
    pull h₀ h₁ D loc f x z =
      if x = z then ∑ y, f y * (weight q x.1 y : ℂ) else 0 := by
  rcases x with ⟨g,i⟩
  rcases z with ⟨t,j⟩
  rw [pull, Matrix.sum_apply]
  have entry (y : Label) :
      effect (lift h₀ h₁ D loc).branches y (g,i) (t,j) =
      (if g = t then (weight q t y : ℂ) • (1 : Op D) else 0 : Op D) i j := by
    change inputBlock (effect _ _) g t i j = _
    rw [effect_block]
    unfold lift tableEvents
    rw [spectator_gram]
    have hn : 0 ≤ weight q t y := (kernel h₀ h₁).nonneg t y
    simp [eventMass, Complex.normSq_ofReal, kernel, Real.mul_self_sqrt hn]
  simp only [Matrix.smul_apply, entry, smul_eq_mul]
  by_cases hg : g = t
  · subst t
    by_cases hi : i = j <;> simp [hi]
  · simp [hg]

def indicator (y : Label) : ℂ := if closed y then 1 else 0

theorem closed_pullback (loc : Holder) :
    pull h₀ h₁ D loc indicator = (1 - (q : ℂ)) • sector D true + sector D false := by
  ext x z
  rw [pull_entry]
  by_cases hx : x = z
  · subst z
    rcases x with ⟨g,i⟩
    cases g <;> simp [sector, indicator, Fintype.sum_sum_type, Fintype.sum_option,
      weight, closed, a, apply_ite Complex.ofReal]
  · simp [hx, sector]

end
end QBDMathlib.Ch17.Marked
```

**Verification Summary:**

Pulling the post-tick closure indicator back through the protected isometric lift produces the exact diagonal operator $(1 - q)\Pi_C + \Pi_P$ on the legal input space, independent of which side holds the history register. This identity evaluates only the one-step closure effect and does not yet compare it against the pre-tick separator count or verify membership in a boundary observable algebra. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Closure Effect** <Ref id="17.6.9" label="§17.6.9" />.

### 17.6.9.3 Commentary: Prediction of Closure {#17.6.9.3}

:::info[**Closure Probability on the Legal Input Space**]
:::

Pulling the visible output closure indicator $c(y)$ back through the protected lift $W$ yields the diagonal operator $(1 - q)\Pi_C + \Pi_P$ on the legal input layer $\{C, P_0, P_1, P_2\}$, acting trivially on the protected data space $D$. Because orthogonal transition records $\lvert g, y\rangle$ prevent cross-input interference in the pullback, the expectation of next-step closure is simply $1 - q$ on the intact input sector and $1$ on every gap input sector, regardless of whether the observer or the environment holds the history register.

This diagonal pullback is what makes the change in the enabled minimum $N_T$ directly predictable from the visible graph tag without disturbing protected data. Subtracting the input closure operator $\Pi_C$ produces $-q\Pi_C + \Pi_P$, an operator lying inside the center of each side's logical block algebra that predicts the expected change in the minimum lane count. Multiplication by the area per lane gives the expected area shift at the next tick.

---

### 17.6.10 Proof: Predictable Moving Minimum {#17.6.10}

:::tip[**Pullback of the Enabled Count through the Two Transition Layers**]
:::

**I. The Two Separator Costs**

The product of the three marked edge indicators is unchanged under simultaneous transport of the graph and marks (**Transported Cycle Indicator** <Ref id="17.6.3" label="§17.6.3" />). Thus $c$ tests the same triangle in either labeling. Every region separates $Y,W$. A separator must remove the $XY$ lane when $k=1$ and must break the serial path by removing a whole bundle (**Necessary Bundle Removal** <Ref id="17.6.4" label="§17.6.4" />). With $n=1+2c$ the two placements cost

$$
U\text{ with }W:\ k+n,\qquad U\text{ with }Y:\ k+2 .
$$

The minimum is unique since $n=1$ or $3$ (**Unique Minimum** <Ref id="17.6.5" label="§17.6.5" />). Substitution yields $k+1$ in a gap and $k+2$ on closure. Exactly one of the two seven-state graph hops crosses either cut. The installed record cost is $\ln7+\ln3+\ln4=\ln84$ for both placements and both history holders (**Equal Record Cost** <Ref id="17.6.6" label="§17.6.6" />). This common cost leaves the minimizing side unchanged.

**II. Transition Weights and the Protected Lift**

For nonnegative friction $\mu$ and catalysis $\lambda$, the frozen triangle row has total deletion probability $q=\min\{1,(1+2\lambda)\mathrm e^{-2\mu}/2\}$ and equal slot weights (**Triangle Transition Row** <Ref id="17.6.7" label="§17.6.7" />). The parameterized table also permits the limiting row $q=0$. Each first-tick gap has two surviving zero heights. Its return fills the missing slot at height one on tick two (**Gap Restoration** <Ref id="17.6.8" label="§17.6.8" />). Consequently $C,C_e$ are closed and $P_e$ is open.

For data vector $\psi$ the branch $\sqrt{P_{gy}}\psi\otimes\lvert g,y\rangle$ has adjoint product $\delta_{g'g}P_{gy}I$ between inputs $g',g$. Summing over $y$ yields $\delta_{g'g}I$ by row normalization, verifying the protected isometry (**Compatible Isometric Lift** <Ref id="17.1.2" label="§17.1.2" />). Tracing a record or retaining it leaves the expectation of the visible graph indicator unchanged.

**III. Pullback and Centrality**

Only retention contributes closure from $C$, whereas every gap restores. The pulled-back closure effect is therefore $(1-q)\Pi_C+\Pi_P$ (**Closure Effect** <Ref id="17.6.9" label="§17.6.9" />). On the admitted input layer $\Pi_C+\Pi_P=I$ and $c_{\mathrm{in}}=\Pi_C$, so

$$
\begin{aligned}
W^\dagger N_T^{\mathrm{out}}W-N_T^{\mathrm{in}}
&=(k+1)I+(1-q)\Pi_C+\Pi_P-[(k+1)I+\Pi_C]\\
&=-q\Pi_C+\Pi_P .
\end{aligned}
$$

Both sides read closure from their copies of the graph tag. Each projection is scalar on every tag block and belongs to both local algebras. Their displayed linear combination is therefore central on both sides, including the first layer where $\Pi_P=0$.

Q.E.D.

### 17.6.10.1 Example: Retention and Deletion Limits {#17.6.10.1}

:::tip[**Endpoint Weights and the Two Placements of the Relay**]
:::

**I. Enabled Cuts**

Start with a closed height-zero triangle $C$. Each tick from $C$ deletes one of three slots with total probability $q$ or retains the triangle. A gap $P_e$ lacks slot $e$ and restores to the distinct closed label $C_e$ with that slot at height one. Set $c=1$ on closed labels and $c=0$ on gaps.

The bundle $YU$ has $n=1+2c$ enabled lanes and $UW$ has two. Set $k=1$ if the cut separates $X,Y$ and zero otherwise. The paths display the two choices for the free vertex $U$. The vertical bar cuts a whole bundle. Site $Z$ has no geometric lane here. The separate $XY$ contribution is $k$ (**Marked Network** <Ref id="17.6.1" label="§17.6.1" />).

```text
U with W       Y  |-- n -- U --- 2 --- W
U with Y       Y --- n --- U -- 2 --|  W
```

For $XY,ZW$ the two costs are $(1,2)$ in a gap and $(3,2)$ on closure. For $YZ,WX$ they are $(2,3)$ and $(4,3)$. The gap chooses $U$ with $W$ and closure chooses $U$ with $Y$. Thus the minimum is $k+1+c$ (**Predictable Moving Minimum** <Ref id="17.6.2" label="§17.6.2" />).

**II. Eleven Path Weights**

Let $a=1-q,b=q/3$. Each line lists a transition on its input layer, its conditional probability and its mass from the seed (**Triangle Transition Row** <Ref id="17.6.7" label="§17.6.7" />).

| Tick | Transition | Conditional | Mass |
| --- | --- | --- | --- |
| 1 | $C\to C$ | $a$ | $a$ |
| 1 | $C\to P_0$ | $b$ | $b$ |
| 1 | $C\to P_1$ | $b$ | $b$ |
| 1 | $C\to P_2$ | $b$ | $b$ |
| 2 | $C\to C$ | $a$ | $a^2$ |
| 2 | $C\to P_0$ | $b$ | $ab$ |
| 2 | $C\to P_1$ | $b$ | $ab$ |
| 2 | $C\to P_2$ | $b$ | $ab$ |
| 2 | $P_0\to C_0$ | $1$ | $b$ |
| 2 | $P_1\to C_1$ | $1$ | $b$ |
| 2 | $P_2\to C_2$ | $1$ | $b$ |

The second-tick masses sum to $a^2+3ab+3b=a(a+3b)+3b=1$. Only gaps lower the minimum by one. At $q=1/2$ the gap masses after the first and second ticks are $3b=1/2$ and $3ab=1/4$. The expected counts are therefore

$$
\mathbb E N_T^{(0)}=k+2,\qquad
\mathbb E N_T^{(1)}=k+\tfrac32,\qquad
\mathbb E N_T^{(2)}=k+\tfrac74.
$$

**III. Endpoint Probabilities and a Tied Cut**

At $q=0$ both ticks retain $C$ and the count stays $k+2$. At $q=1$ the three gaps each have mass $1/3$ and restore to distinct closed labels of the same masses, so the counts are $k+2,k+1,k+2$.

Change only the enabled $YU$ capacity on closure from three to two. The closed costs now tie at $k+2$. The minimum count stays the same, but its value no longer determines the placement of $U$. Counting all installed lanes at capacities $(1,3,2)$ on $XY,YU,UW$ instead keeps $U$ with $Y$ even in a gap.

**IV. Two History Placements**

With distributed history the visible marker and slot at tick two are $(2,\varnothing),(1,e),(2,e)$ for $C,P_e,C_e$. With external history the visible history is blank. Both placements retain the fine graph. On the second input layer the four row supports are disjoint since the three return labels differ from every successor of $C$. Fine basis calibration alone therefore fixes the graph populations (**Population Determinacy** <Ref id="17.2.2" label="§17.2.2" />). The data-bearing calculation additionally uses the protected lift.

### 17.6.10.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.6.10.2}

:::note[**Lean 4 Encoding of Predictable Moving Minimum via Central Sector Pullback**]
:::

Type-theoretic certification of the central moving-minimum step operator $-q\Pi_C + \Pi_P$ and its discrete predictability criterion established in **Predictable Moving Minimum** <Ref id="17.6.2" label="§17.6.2" /> proceeds via the following verification strategy:

1.  **Model:** The marked network, enabled minimum count $N_T(g)$, protected lift, and closure pullback from **Marked Network** <Ref id="17.6.1" label="§17.6.1" />, paired with the discrete pullback test from **Observable Membership** <Ref id="17.4.3" label="§17.4.3" />.
2.  **Certified Claims:** The certified theorem proves that the one-step pullback of the minimum lane count $N_T$ minus its current value equals $-q\Pi_C + \Pi_P$ (reducing to $-qI$ on the intact seed block), verifies that this step operator lies in the center of any observable $\ast$-subalgebra $\mathcal M$ having access to the local copied closure tag and commuting with a remote copy, certifies the coarse square readout's trace identity and exact predictability equivalence for $\mathcal M$, and verifies centrality within the local-block algebra on any bipartite data factorization $L \times R$.
3.  **Scope Boundary:** The exported theorems are parameterized by $q \in [0, 1]$, an arbitrary finite data type $D$ with decidable equality (factored as finite decidable types $L \times R$ for the local-block center theorem), either history-holder location (`Holder`), any boundary region $r$, and a unital $\ast$-subalgebra $\mathcal M$. Notably, the centrality theorem requires only local tag access and commutation with a remote copy without fixing the within-sector data algebra. Continuous-time evolution, multi-tick histories beyond the two-tick table, and infinite-dimensional data spaces lie outside this finite-matrix certificate.

```lean
module

public import QBDMathlib.Ch17.L17_6_5_EnabledMinimum
public import QBDMathlib.Ch17.L17_6_6_RecordCost
public import QBDMathlib.Ch17.L17_6_9_ClosedPullback
public import QBDMathlib.Ch17.L17_4_3_PureRestriction

@[expose] public section

namespace QBDMathlib.Ch17.Marked
open Matrix
noncomputable section

variable {q : ℝ} (h₀ : 0 ≤ q) (h₁ : q ≤ 1)
variable (D : Type*) [Fintype D] [DecidableEq D]

def current (r : Region) : Op (Input × D) :=
  diagonal fun x => lanes r (.inl x.1)

theorem next_count (loc : Holder) (r : Region) :
    pull h₀ h₁ D loc (fun y => lanes r y) =
      ((k r : ℂ) + 1) • (1 : Op (Input × D)) + pull h₀ h₁ D loc indicator := by
  ext x z
  rw [pull_entry, Matrix.add_apply, pull_entry]
  by_cases h : x = z
  · subst z
    have hn : ∑ y, (weight q x.1 y : ℂ) = 1 := by
      exact_mod_cast (show ∑ y, weight q x.1 y = 1 from (kernel h₀ h₁).row x.1)
    have he (y : Label) : (lanes r y : ℂ) = (k r : ℂ) + 1 + indicator y := by
      unfold lanes indicator
      cases closed y <;> simp
    simp [he, add_mul, Finset.sum_add_distrib, ← Finset.mul_sum, hn]
  · simp [h]

theorem predictable_moving_minimum (loc : Holder) (r : Region) :
    pull h₀ h₁ D loc (fun y => lanes r y) - current D r =
      (-(q : ℂ)) • sector D true + sector D false := by
  rw [next_count, closed_pullback]
  have hc : current D r = ((k r : ℂ) + 1) • (1 : Op (Input × D)) + sector D true := by
    ext x z
    by_cases h : x = z
    · subst z
      unfold current lanes sector
      cases he : closed (.inl x.1) <;> simp [he]
    · simp [current, sector, h]
  rw [hc, sub_smul, one_smul, neg_smul]
  abel

/-- Both ports carry the graph tag. The history may be blank. -/
def readClosed (r : Region) (loc : Holder) (g : Input) :=
  let ports := visible loc (.inl g) (firstHistory g)
  match r with
  | .XY | .YZ => closed ports.1
  | .ZW | .WX => closed ports.1

def tag (r : Region) (loc : Holder) (c : Bool) : Op (Input × D) :=
  diagonal fun x => if readClosed r loc x.1 = c then 1 else 0

omit [Fintype D] in
theorem read_tag (r : Region) (loc : Holder) (c : Bool) :
    tag D r loc c = sector D c := by cases r <;> rfl

variable (M : StarSubalgebra ℂ (Op (Input × D)))

/-- Only local access to the copied bit and commutation with the opposite
copy are needed. No specification of the within-sector data algebra. -/
theorem central_step (loc : Holder) (r s : Region)
    (access : ∀ c, tag D r loc c ∈ M)
    (remote : ∀ c, ∀ B ∈ M, Commute (tag D s loc c) B) :
    let A := pull h₀ h₁ D loc (fun y => lanes r y) - current D r
    A ∈ M ∧ ∀ B ∈ M, Commute A B := by
  simp only [read_tag] at access remote
  rw [predictable_moving_minimum]
  exact ⟨M.add_mem (M.smul_mem (access true) _) (access false),
    fun B hb => ((remote true B hb).smul_left _).add_left (remote false B hb)⟩

/-- Read the output label, merge all intact labels, and prepare a fixed
data basis state. This gives a square readout for the §17.4 test. -/
def coarse : Label → Input
  | .inl g => g
  | .inr _ => none

def readout (loc : Holder) (d : D) (ρ : Op (Input × D)) :=
  ∑ y, (ρ * effect (lift h₀ h₁ D loc).branches y).trace •
    (Matrix.single (coarse y,d) (coarse y,d) 1 : Op (Input × D))

theorem trace_identity (loc : Holder) (d : D) (r : Region) (ρ : Op (Input × D)) :
    (readout h₀ h₁ D loc d ρ * current D r).trace =
    (ρ * pull h₀ h₁ D loc (fun y => lanes r y)).trace := by
  rw [readout, pull, Matrix.sum_mul, Matrix.mul_sum, Matrix.trace_sum, Matrix.trace_sum]
  apply Finset.sum_congr rfl
  intro y _
  have h : lanes r (.inl (coarse y)) = lanes r y := by cases y <;> rfl
  rw [Matrix.smul_mul, Matrix.mul_smul, Matrix.trace_smul, Matrix.trace_smul]
  simp [current, Matrix.trace, Matrix.mul_diagonal, Matrix.single_apply, h, mul_comm]

theorem discrete_test (loc : Holder) (d : D) (r : Region) :
    Predicts IsDensity (M : Set (Op (Input × D)))
      (fun ρ => (readout h₀ h₁ D loc d ρ * current D r).trace) ↔
        pull h₀ h₁ D loc (fun y => lanes r y) ∈ M := by
  apply discrete_pullback _ (trace_identity h₀ h₁ D loc d r)
  rw [next_count, closed_pullback]
  unfold Matrix.IsHermitian
  ext x z
  by_cases h : x = z
  · subst z
    simp [sector, apply_ite star]
  · simp [sector, h, Ne.symm h]

theorem seed_step (loc : Holder) (r : Region) :
    inputBlock (pull h₀ h₁ D loc (fun y => lanes r y) - current D r) none none =
      (-(q : ℂ)) • (1 : Op D) := by
  rw [predictable_moving_minimum]
  ext i j
  by_cases h : i = j <;> simp [inputBlock, sector, closed, h]

/-- Local data indices L and erased indices R are ordered for the chosen
cut. The same statement applies in either order and to either history port. -/
def localBlocks (L R : Type*) [DecidableEq R] (_r : Region) (loc : Holder)
    (B : Op (Input × L × R)) : Prop :=
  ∃ f : (Label × History) → Op L, ∀ g t i j u v,
    B (g,i,u) (t,j,v) = if g = t ∧ u = v then
      f (visible loc (.inl g) (firstHistory g)) i j else 0

theorem block_center (L R : Type*) [DecidableEq L] [DecidableEq R]
    [Fintype L] [Fintype R] (loc : Holder) (r : Region) :
    let A := pull h₀ h₁ (L × R) loc (fun y => lanes r y) - current (L × R) r
    localBlocks L R r loc A ∧ ∀ B, localBlocks L R r loc B → Commute A B := by
  rw [predictable_moving_minimum]
  constructor
  · refine ⟨fun l => (if closed l.1 then -(q : ℂ) else 1) • (1 : Op L), ?_⟩
    intro g t i j u v
    by_cases h : g = t
    · subst t
      by_cases hi : i = j <;> by_cases hu : u = v <;>
        cases hc : closed (.inl g) <;> simp [visible, sector, hc, hi, hu]
    · simp [sector, h]
  · rintro B ⟨f,hf⟩
    have hc (c : Bool) : Commute (sector (L × R) c) B := by
      unfold Commute SemiconjBy
      ext ⟨g,i,u⟩ ⟨t,j,v⟩
      rw [sector, Matrix.diagonal_mul, Matrix.mul_diagonal, hf]
      by_cases h : g = t <;> simp [h, mul_comm]
    exact ((hc true).smul_left _).add_left (hc false)

end
end QBDMathlib.Ch17.Marked
```

**Verification Summary:**

Under one discrete tick of the protected lift, the one-step change operator for the minimum enabled separator count equals $-q\Pi_C + \Pi_P$, whose expectation in any state is predictable from any boundary algebra accessing the local copied closure tag, while centrality in a general algebra additionally requires commutation with the remote copy. Unlike continuous-time Hamiltonian conservation, this discrete-step result holds for the finite two-tick transition channel and does not enforce conservation of the moving minimum. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Predictable Moving Minimum** <Ref id="17.6.2" label="§17.6.2" />.

---

### 17.6.Z Implications and Synthesis {#17.6.Z}

:::note[**Predictable Moving Minimum and Its Scope**]
:::

On the marked triangle with enabled capacities $(1, 1 + 2c, 2)$ across $XY$, $YU$ and $UW$, every separating removal must cut a whole $YU$ or $UW$ bundle, fixing the unique minimum enabled count at $N_T = k + 1 + c$ (**Unique Minimum** <Ref id="17.6.5" label="§17.6.5" />). Pulling the next-tick count back through the protected orthogonal-record lift gives the exact change operator $W^\dagger N_T^{\mathrm{out}} W - N_T^{\mathrm{in}} = -q\Pi_C + \Pi_P$ on both legal input layers and under either history placement, and places that difference in the center of each side's visible logical algebra (**Predictable Moving Minimum** <Ref id="17.6.2" label="§17.6.2" />).

The strict switch of the minimizing separator belongs solely to enabled capacities, not to fixed installed capacities. Because every candidate cut pays the same installed record cost $\ln 84$ (**Equal Record Cost** <Ref id="17.6.6" label="§17.6.6" />), the record contribution cancels in the comparison. Only toggling $c$ between one and zero shifts the unique cheaper bundle between $UW$ at closure and $YU$ in a gap, whereas assigning two lanes to $YU$ at closure would tie the two placements.

At the endpoints of the deletion probability range, some branches have zero mass. The remaining branches make the two-tick change particularly transparent. Retention holds the triangle closed at $q = 0$ with zero count change, whereas sure deletion at $q = 1$ drops the count by one on the first tick and deterministic gap restoration raises it back by one on the next (**Gap Restoration** <Ref id="17.6.8" label="§17.6.8" />). This marked-network model remains a conditional assignment; fine basis population determinacy applies separately when its own support tests hold.

A moving minimum counts enabled geometric lanes, yet lane counts alone do not determine which boundary region can decode an unknown quantum state sitting at the interior node $U$. When one reference-entangled relay qubit is placed at $U$ and routed according to the closure label, how does a deletion or restoration move logical access from one side of the cut to the other?

---

## 17.7 Logical Access across a Moving Cut {#17.7}

A moving separator shows which bundle is cheaper on the marked triangle, yet a lane count alone does not tell us where an unknown quantum state can be decoded. Place a single relay qubit $Q$ at the interior node $U$, entangled with an arbitrary external reference $F$, alongside permanent Bell pairs on $XY$ and $Y_1 W_1$. When the triangle is closed, the encoder routes $Q$ to $Y_3$ and places a Bell pair on $Y_2 W_2$; when a gap opens, it routes $Q$ to $W_2$ and leaves $Y_2$ and $Y_3$ blank. Using one fixed code on both cuts $XY\mid ZW$ and $ZY\mid XW$, how does an accepted deletion or restoration transfer recoverability of $Q$ and its reference correlations across the moving cut?

This transfer requires separating the graph transition rule from the physical routing prescription. The accepted graph rule supplies the transition probabilities $1 - q$, $q/3$ and $1$, yet it supplies no physical communication budget by itself. To move $Q$ reversibly across the cut without corrupting the reference entanglement, we stipulate reversible directional transport, copied visible graph tags on both sides, identity action on the payload and protected re-encoding, while tracking how the spare lane on the larger bundle accommodates the extra data port and how a serial graph record crosses either separator once.

We prove that one fixed encoder across the 84-block space permits recovery of the unnormalized reference-and-relay block on whichever side contains the active relay port, weighted by the exact transition probability of each realized branch. On the opposite side, two preparations with the same reference and anchor marginal give the same reduced block, even when their relay states differ. A realized deletion therefore transfers logical access cleanly from the $Y$ side to the $W$ side, deterministic restoration returns it to the $Y$ side, and retention leaves access unchanged.

---

### 17.7.1 Definition: Protected Relay {#17.7.1}

:::tip[**Protected Relay via Routing Ports and Sector Tags**]
:::

A **protected relay** is a fixed encoding of a graph and history tag, four anchor qubits and one routed qubit $Q_U$ at $U$. Write $Q=Q_U$ locally. The payload consists of the anchors in $X,Y,Z,W$ order and $Q$. It may be entangled with an arbitrary finite reference $F$. Both sides receive the same visible basis tag. An external history stays with the environment.

Each sector preserves the anchor data and includes permanent Bell pairs on dedicated $X,Y$ ports and on $Y_1,W_1$. Let $c$ denote closure. On a relay basis state $\lvert j\rangle$, the remaining ports receive the linear routing map

$$
\begin{aligned}
\mathcal R_1\lvert j\rangle
&=\lvert\Phi\rangle_{Y_2W_2}\otimes\lvert j\rangle_{Y_3},\\
\mathcal R_0\lvert j\rangle
&=\lvert0\rangle_{Y_2}\otimes\lvert j\rangle_{W_2}\otimes\lvert0\rangle_{Y_3}.
\end{aligned}
$$

The two cuts group the anchors as $XY\mid ZW$ or $ZY\mid XW$, oriented toward $Y$. Write $D_Y,D_W$ for their respective anchor pairs. The sector data spaces and the flat ancillary rank are

$$
L_c=D_Y\otimes\mathbb C^{2^c},\qquad
R_c=D_W\otimes\mathbb C^{2^{1-c}},\qquad
d_{k,c}=2^{1+c+k}.
$$

The factor of dimension two carries $Q$. The permanent $XY$ pair crosses only for $k=1$. For $k=0$ it lies wholly on the $Y$ side. The other permanent pair always crosses.

A region $T$ contains the relay port when $T$ contains $Y$ and $c=1$, or when $T$ contains $W$ and $c=0$.

The protected step acts identically on the payload in every branch, updates the visible tag and traces out the environmental record before re-encoding. Equal environmental records permit coherence between branches. The reference undergoes the identity map. This construction assumes reversible transport in the required directions and access to the fixed re-encoder.

**Lean 4 (`QBDMathlib.Ch17.RelayDefs`):**

```lean
abbrev Bit := Fin 2
abbrev Pair := Bit × Bit
abbrev Anchors := Pair × Pair
abbrev Payload := Anchors × Bit
abbrev Tag := Label × History
abbrev O (b : Bool) := Fin (if b then 2 else 1)

def pad (b : Bool) (i : O b) : Bit := ⟨i.val, by cases b <;> exact Nat.lt_of_lt_of_le i.isLt (by decide)⟩
def splitBit : (b : Bool) → Bit ≃ O b × O (!b)
  | true => ⟨fun i => (i,0), Prod.fst, fun _ => rfl, fun ⟨_,j⟩ => by
      have : j = 0 := Subsingleton.elim _ _
      subst j; rfl⟩
  | false => ⟨fun i => (0,i), Prod.snd, fun _ => rfl, fun ⟨j,_⟩ => by
      have : j = 0 := Subsingleton.elim _ _
      subst j; rfl⟩

def order (b : Bool) : Anchors ≃ Anchors :=
  if b then ⟨fun d => ((d.2.1,d.1.2),d.1.1,d.2.2),
    fun d => ((d.2.1,d.1.2),d.1.1,d.2.2), fun _ => rfl, fun _ => rfl⟩ else Equiv.refl _

abbrev Y (b : Bool) := Tag × Pair × Bit × Bit × Bit × Bit × O (!b)

abbrev W (b : Bool) := Tag × Pair × Bit × Bit × O b
abbrev Boundary := Y false × W false
abbrev KL (b c : Bool) := Bit × O c × O b
abbrev DL (c : Bool) := Pair × O c
def num (c : Bool) := Fintype.card (DL c)
def rankBell (b c : Bool) := Fintype.card (KL b c)
def dl (c : Bool) : Fin (num c) ≃ DL c := (Fintype.equivFin _).symm
def kl (b c : Bool) : Fin (rankBell b c) ≃ KL b c := (Fintype.equivFin _).symm
def scale (n : ℕ) : ℂ := Real.sqrt ((n : ℝ)⁻¹)

def yPort (b c : Bool) (s : Tag) (d : DL c) (k : KL b c) (i : O (!b)) : Y b :=
  (s,d.1,k.1,pad c k.2.1,pad c d.2,(splitBit b).symm (k.2.2,i),i)
def wPort (b c : Bool) (s : Tag) (d : DL (!c)) (k : KL b c) : W b :=
  (s,d.1,k.1,if c then pad c k.2.1 else pad (!c) d.2,k.2.2)

def ket {A : Type} [DecidableEq A] (x y : A) : ℂ := if x = y then 1 else 0

def left (b : Bool) (s : Tag) (c : Bool) :
    Matrix (Y b) (Fin (num c) × Fin (rankBell b c)) ℂ :=
  fun y x => ∑ i : O (!b), scale (Fintype.card (O (!b))) *
    ket y (yPort b c s (dl c x.1) (kl b c x.2) i)

def right (b : Bool) (s : Tag) (c : Bool) :
    Matrix (W b) (Fin (num (!c)) × Fin (rankBell b c)) ℂ :=
  fun w x => ket w (wPort b c s (dl (!c) x.1) (kl b c x.2))

def crossing (r : Region) := decide (k r = 1)
def onY : Region → Bool
  | .XY | .YZ => true
  | _ => false
def holds (r : Region) (g : Label) := decide (onY r = closed g)
```

**Lean 4 (`QBDMathlib.Ch17.L17_7_9_ProtectedBlock`):**

```lean
def predLabel : Label → Input
  | .inl _ => none
  | .inr e => some e

def history (second : Bool) (y : Label) : History :=
  if second then secondHistory y else firstHistory (match y with
    | .inl g => g
    | .inr _ => none)

def tag (loc : Holder) (second : Bool) (y : Label) :=
  visible loc y (history second y)

def env (loc : Holder) (second : Bool) (y : Label) : History :=
  match loc with
  | .environment => history second y
  | .retained => (0,none)

abbrev Source := Input × Payload
abbrev Target := Label × Payload × Input × Label

def path (y : Label) (p : Payload) : Target := (y,p,predLabel y,y)
def U := assembled (Marked.lift h₀ h₁ Payload loc).branches

def layer (second : Bool) (X : Op Source) : State :=
  let M := U h₀ h₁ loc * X * (U h₀ h₁ loc)ᴴ
  fun i j => if i.1 = tag loc second i.1.1 ∧ j.1 = tag loc second j.1.1 ∧
      env loc second i.1.1 = env loc second j.1.1 then
    M (path i.1.1 i.2) (path j.1.1 j.2) else 0
```

**Lean 4 (`QBDMathlib.Ch17.T17_7_2_SectorwiseTransferOfLogicalAccess`):**

```lean
def step {F : Type} {q : ℝ} (h₀ : 0 ≤ q) (h₁ : q ≤ 1) (loc : Holder)
    (second : Bool) (X : Op (F × Source)) : Op (F × Tag × Payload) :=
  fun i j => layer h₀ h₁ loc second (X.submatrix (Prod.mk i.1) (Prod.mk j.1)) i.2 j.2
```

### 17.7.1.1 Commentary: Scope of Protected Relay {#17.7.1.1}

:::info[**Physical Meaning of Protected Relay through Routing Ports and Sector Tags**]
:::

A protected relay turns the discrete closure bit of the marked network into a physical switch governing which boundary region receives a logical qubit $Q_U$. One fixed encoder copies the visible graph and history tag to both sides of $XY \mid ZW$ or $ZY \mid XW$, preserves all four anchor qubits, and installs permanent Bell pairs on $XY$ and $Y_1 W_1$, while the closure-controlled routing map $\mathcal R_c$ sends $Q_U$ to port $Y_3$ alongside an extra $Y_2 W_2$ Bell pair when closed ($c = 1$) and to port $W_2$ with blank $Y$ ports when open ($c = 0$).

Holding the encoder fixed while requiring reversible directional transport, identity payload action, and protected re-encoding separates the movement of logical access from any disturbance of the payload itself. Because the payload may be entangled with an arbitrary external reference $F$ and rides unchanged through every branch, changing the closure state tests pure geometric transfer of quantum access across a moving cut.

---

### 17.7.2 Theorem: Sectorwise Transfer of Logical Access {#17.7.2}

:::info[**Sectorwise Recovery of a Routed Qubit through a Moving Cut**]
:::

Let one fixed relay encoder on $XY\mid ZW$ and $ZY\mid XW$ copy the visible tag to each side, preserve four anchor qubits, install permanent Bell pairs on $XY$ and $Y_1W_1$, and route $Q$ to $Y_3$ with a Bell pair on $Y_2W_2$ at closure or to $W_2$ with $Y_2,Y_3$ blank in a gap (**Protected Relay** <Ref id="17.7.1" label="§17.7.1" />).

Assume reversible directional transport, protected re-encoding and identity payload action on the two marked transition layers with $0\le q\le1$ and either history placement (**Marked Network** <Ref id="17.6.1" label="§17.6.1" />).

Then for every finite reference $F$ and complex operator $X$ on the common source space

$$
F\otimes\mathbb C^{\{C,P_0,P_1,P_2\}}\otimes\mathcal H_{\mathrm{payload}},
$$

with a $C$-only input extended by zero on every gap row and column, the side containing the relay port recovers at each visible successor tag $s_y$ the unnormalized block

$$
\operatorname{read}_{s_y}(X_{\mathrm{out}})
=P_{g_y y}\operatorname{Tr}_{\mathrm{anchors}} X_{g_y,g_y},
\qquad g_C=g_{P_e}=C,\quad g_{C_e}=P_e,
$$

where $X_{\mathrm{out}}$ is the encoded output and the opposite physical block depends on the payload only through its reference and anchor marginal, so on realized branches deletion transfers access from the $Y$ side to the $W$ side, restoration reverses it and retention preserves it.

### 17.7.2.1 Commentary: Argument Outline {#17.7.2.1}

:::tip[**Structure of the Sectorwise Transfer of Logical Access Argument via Branch Isometries and Protected Data**]
:::

The proof proceeds by construction, combining a fixed encoder for both cuts with the protected update to identify which side recovers the relay qubit and its reference correlations on each realized branch.

```text
• 17.7.2 Theorem Sectorwise Transfer of Logical Access  [by construction]
│
├── 17.7.3 Lemma: Branch Isometry
│   ├── 17.7.3.1 Proof: Branch Isometry
│   ├── 17.7.3.2 Validation: Lean 4 and Mathlib
│   └── 17.7.3.3 Commentary: Preservation within a Branch
│
├── 17.7.4 Lemma: Tagged Isometry
│   ├── 17.7.4.1 Proof: Tagged Isometry
│   ├── 17.7.4.2 Validation: Lean 4 and Mathlib
│   └── 17.7.4.3 Commentary: Coherence across Tagged Branches
│
├── 17.7.5 Lemma: Port Capacity
│   ├── 17.7.5.1 Proof: Port Capacity
│   ├── 17.7.5.2 Validation: Lean 4 and Mathlib
│   └── 17.7.5.3 Commentary: Location of the Spare Lane
│
├── 17.7.6 Lemma: Single Record Crossing
│   ├── 17.7.6.1 Proof: Single Record Crossing
│   ├── 17.7.6.2 Validation: Lean 4 and Mathlib
│   └── 17.7.6.3 Commentary: Accounting for a Serial Record
│
├── 17.7.7 Lemma: Reference and Relay Recovery
│   ├── 17.7.7.1 Proof: Reference and Relay Recovery
│   ├── 17.7.7.2 Validation: Lean 4 and Mathlib
│   └── 17.7.7.3 Commentary: Access to an Entangled Relay
│
├── 17.7.8 Lemma: Complementary Independence
│   ├── 17.7.8.1 Proof: Complementary Independence
│   ├── 17.7.8.2 Validation: Lean 4 and Mathlib
│   └── 17.7.8.3 Commentary: Information on the Opposite Side
│
├── 17.7.9 Lemma: Transition Weights
│   ├── 17.7.9.1 Proof: Transition Weights
│   ├── 17.7.9.2 Validation: Lean 4 and Mathlib
│   └── 17.7.9.3 Commentary: Transition Mass and Logical Data
│
└── 17.7.10 Proof: Sectorwise Transfer of Logical Access
    ├── 17.7.10.1 Example: Access Probabilities across Successive Ticks
    └── 17.7.10.2 Validation: Lean 4 and Mathlib
```

---

### 17.7.3 Lemma: Branch Isometry {#17.7.3}

:::info[**Local Isometries from Branch Gram Identities at Fixed Closure**]
:::

Let $k,c\in\{0,1\}$ fix the cut and closure of the protected relay, and let $A_s,B_s$ be the local column matrices on the $Y,W$ sides for tag $s$, indexed by local data and the crossing Bell index. Then for either pair of tags $s,t$ at this closure the local Gram matrices satisfy

$$
A_s^\dagger A_t=\delta_{st}I,\qquad
B_s^\dagger B_t=\delta_{st}I .
$$

### 17.7.3.1 Proof: Branch Isometry {#17.7.3.1}

:::tip[**Recovery of Column Indices from the Routing Ports**]
:::

**I. Indices and Local Basis Vectors**

Write $O_0=\{0\}$ and $O_1=\{0,1\}$. For anchor pairs $a,b$ the local data are $\ell=(a,u)$ and $r=(b,v)$ with $u\in O_c$, $v\in O_{1-c}$. The active bit is the relay value, at $Y_3$ for $c=1$ and $W_2$ for $c=0$ (**Protected Relay** <Ref id="17.7.1" label="§17.7.1" />).

Let $h=(m,n,z)\in O_1\times O_c\times O_k$ label the crossing pairs. The permanent $XY$ pair is internal for $k=0$ and crosses for $k=1$ (**Protected Relay** <Ref id="17.7.1" label="§17.7.1" />). Its common bit is $z+i$ with $i\in O_{1-k}$, since exactly one of $z,i$ can vary. In port order the two local basis labels are

$$
\begin{aligned}
y_s(\ell,h,i)&=(s,a,m,n,u,z+i,i),\\
w_s(r,h)&=(s,b,m,n+v,z).
\end{aligned}
$$

Here $m$ labels $Y_1,W_1$. For $c=1$ the bit $n$ labels $Y_2,W_2$ and $v=0$. For $c=0$ the bit $n$ is zero and $W_2$ carries $v$.

**II. Gram Entries on the Y Side**

The last coordinate of $y_s$ recovers $i$, and subtraction from the preceding coordinate recovers $z$. The other coordinates record $s,a,m,n,u$ directly. Thus equality of two labels forces equality of all their arguments. Put $M=|O_{1-k}|=2^{1-k}$. The normalized column is

$$
A_s\lvert\ell,h\rangle=M^{-1/2}\sum_i\lvert y_s(\ell,h,i)\rangle .
$$

Consequently

$$
\begin{aligned}
(A_s^\dagger A_t)_{(\ell,h),(\ell',h')}
&=\frac1M\sum_{i,j}\langle y_s(\ell,h,i)\mid y_t(\ell',h',j)\rangle\\
&=\delta_{st}\delta_{\ell\ell'}\delta_{hh'}\frac1M\sum_{i,j}\delta_{ij}
=\delta_{st}\delta_{\ell\ell'}\delta_{hh'} .
\end{aligned}
$$

**III. Gram Entries on the W Side**

For fixed $c$ the coordinate $n+v$ determines both $n$ and $v$, since the inactive coordinate is zero. All remaining arguments of $w_s$ occur explicitly. The column $B_s\lvert r,h\rangle=\lvert w_s(r,h)\rangle$ therefore satisfies

$$
(B_s^\dagger B_t)_{(r,h),(r',h')}
=\langle w_s(r,h)\mid w_t(r',h')\rangle
=\delta_{st}\delta_{rr'}\delta_{hh'} .
$$

Thus each local matrix preserves inner products at fixed tag, and different tags within the closure class have orthogonal ranges.

Q.E.D.

### 17.7.3.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.7.3.2}

:::note[**Lean 4 Encoding of Branch Isometry via Port Injectivity and Gram Sums**]
:::

Type-theoretic certification of the branchwise inner-product preservation for the local relay encoders established in **Branch Isometry** <Ref id="17.7.3" label="§17.7.3" /> proceeds via the following verification strategy:

1.  **Model:** The protected relay port maps, padding embeddings, normalization scales, and local left and right branch matrices on $Y(b)$ and $W(b)$ from **Protected Relay** <Ref id="17.7.1" label="§17.7.1" />.
2.  **Certified Claims:** The certified module proves injectivity of the padding map and both port-assignment maps, establishes an abstract orthonormal-frame sum identity over finite nonempty index sets, and derives the exact Kronecker-delta Gram matrix identities for the left and right local encoders of **Branch Isometry** <Ref id="17.7.3" label="§17.7.3" />.
3.  **Scope Boundary:** The left and right Gram identities are quantified over the cut-crossing flag $b$, a shared closure flag $c$, visible tags $s$ and $t$, and finite per-side data-and-ancilla indices; the abstract frame lemma additionally takes finite and decidable index types with a nonempty summation fiber. Orthogonality between sectors carrying opposite closure values and assembly into a single joint encoder lie outside this module and are certified in **Tagged Isometry** <Ref id="17.7.4" label="§17.7.4" />.

```lean
module

public import QBDMathlib.Ch17.RelayDefs

@[expose] public section
namespace QBDMathlib.Ch17.Relay
open Matrix Marked QBDMathlib.Ch16.Cut
open scoped Kronecker
noncomputable section

theorem pad_inj (b : Bool) : Function.Injective (pad b) :=
  fun _ _ h => Fin.ext (congrArg (fun i : Bit => i.val) h)

theorem y_inj (b c : Bool) {s t : Tag} {d e : DL c} {k l : KL b c} {i j : O (!b)}
    (h : yPort b c s d k i = yPort b c t e l j) :
    s = t ∧ d = e ∧ k = l ∧ i = j := by
  simp only [yPort, Prod.mk.injEq, (pad_inj _).eq_iff, Equiv.apply_eq_iff_eq] at h
  rcases h with ⟨rfl,h₁,h₂,h₃,h₄,⟨h₅,_⟩,rfl⟩
  exact ⟨rfl,Prod.ext h₁ h₄,Prod.ext h₂ (Prod.ext h₃ h₅),rfl⟩

theorem w_inj (b c : Bool) {s t : Tag} {d e : DL (!c)} {k l : KL b c}
    (h : wPort b c s d k = wPort b c t e l) :
    s = t ∧ d = e ∧ k = l := by
  cases c <;> simp only [wPort, Prod.mk.injEq, Bool.false_eq_true, ite_false, ite_true,
    (pad_inj _).eq_iff] at h <;> rcases h with ⟨rfl,h₁,h₂,h₃,h₄⟩
  · exact ⟨rfl,Prod.ext h₁ h₃,Prod.ext h₂ (Prod.ext (Subsingleton.elim _ _) h₄)⟩
  · exact ⟨rfl,Prod.ext h₁ (Subsingleton.elim _ _),Prod.ext h₂ (Prod.ext h₃ h₄)⟩

theorem scale_sq (n : ℕ) : starRingEnd ℂ (scale n) * scale n = (n : ℂ)⁻¹ := by
  unfold scale
  rw [Complex.conj_ofReal, ← Complex.ofReal_mul, Real.mul_self_sqrt (by positivity)]
  simp

theorem frame {A I J T : Type} [Fintype A] [DecidableEq A] [DecidableEq I]
    [Fintype J] [Nonempty J] [DecidableEq T] (p : T → I → J → A)
    (hp : ∀ s t x y i j, p s x i = p t y j → s = t ∧ x = y ∧ i = j)
    (s t : T) (x y : I) :
    (∑ z, star (∑ i, scale (Fintype.card J) * ket z (p s x i)) *
      (∑ j, scale (Fintype.card J) * ket z (p t y j))) =
      if s = t ∧ x = y then 1 else 0 := by
  classical
  have he (i j : J) : p s x i = p t y j ↔ s = t ∧ x = y ∧ i = j :=
    ⟨hp _ _ _ _ _ _, by rintro ⟨rfl,rfl,rfl⟩; rfl⟩
  simp only [star_sum, Finset.sum_mul]
  rw [Finset.sum_comm]
  simp only [ket, mul_ite, mul_one, mul_zero, apply_ite star, star_zero, ite_mul,
    zero_mul, Finset.sum_ite_eq', Finset.mem_univ, ite_true, he]
  by_cases h : s = t ∧ x = y
  · rcases h with ⟨rfl,rfl⟩
    simp [scale_sq]
  · simp [← and_assoc,h]

theorem left_gram (b c : Bool) (s t : Tag) (x y : Fin (num c) × Fin (rankBell b c)) :
    ((left b s c)ᴴ * left b t c) x y = if s = t ∧ x = y then 1 else 0 := by
  rw [Matrix.mul_apply]
  refine frame (A := Y b) (J := O (!b)) (I := Fin (num c) × Fin (rankBell b c))
    (fun s x i => yPort b c s (dl c x.1) (kl b c x.2) i) ?_ s t x y
  intro u v a d i j h
  obtain ⟨h₁,h₂,h₃,h₄⟩ := y_inj b c h
  exact ⟨h₁,Prod.ext ((dl c).injective h₂) ((kl b c).injective h₃),h₄⟩

theorem right_gram (b c : Bool) (s t : Tag) (x y : Fin (num (!c)) × Fin (rankBell b c)) :
    ((right b s c)ᴴ * right b t c) x y = if s = t ∧ x = y then 1 else 0 := by
  have he : wPort b c s (dl (!c) x.1) (kl b c x.2) =
      wPort b c t (dl (!c) y.1) (kl b c y.2) ↔ s = t ∧ x = y := by
    refine ⟨fun h => ?_, by rintro ⟨rfl,rfl⟩; rfl⟩
    obtain ⟨h₁,h₂,h₃⟩ := w_inj b c h
    exact ⟨h₁,Prod.ext ((dl _).injective h₂) ((kl _ _).injective h₃)⟩
  simp [Matrix.mul_apply, right, ket, apply_ite star, (eq_comm.trans he)]
end
end QBDMathlib.Ch17.Relay
```

**Verification Summary:**

Every local left and right branch encoder maps distinct data and ancillary basis states to mutually orthogonal unit-norm vectors on its side of the cut, with equal tags reproducing the identity matrix and distinct tags at fixed closure yielding zero. This verification addresses only the two local branch factors at a fixed closure value before assembling the joint two-sided relay map across sectors. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Branch Isometry** <Ref id="17.7.3" label="§17.7.3" />.

### 17.7.3.3 Commentary: Preservation within a Branch {#17.7.3.3}

:::info[**Coherent Relay Inputs under a Fixed Routing Choice**]
:::

Within a fixed cut $k$ and closure class $c$, the local encoding matrices $A_s$ on the $Y$ side and $B_s$ on the $W$ side satisfy the exact Gram identities $A_s^\dagger A_t = \delta_{st} I$ and $B_s^\dagger B_t = \delta_{st} I$. Distinct tags $s \neq t$ sharing the same closure class therefore land in pairwise orthogonal subspaces on each side of the cut. Each map preserves inner products on the local data and crossing indices assigned to its side.

Within a fixed branch, the side receiving $Q$ has an isometric image of its own anchors, the relay qubit and the crossing Bell indices. This preserves the relative phases of relay superpositions. The full protected payload also includes the anchors on the opposite side. A unitary acting only on one of those remote anchors can change the joint state while leaving every local measurement on the relay side unchanged.

---

### 17.7.4 Lemma: Tagged Isometry {#17.7.4}

:::info[**Joint Tag and Payload Isometry from Orthogonal Encoding Ranges**]
:::

Let $V$ encode each basis tag $s$ on both sides, preserve the four anchor qubits and route the relay qubit according to the closure of $s$ with the prescribed Bell pairs. Then $V$ is an isometry on the full tag and payload space,

$$
V^\dagger V=I_{\mathrm{tag}}\otimes I_{\mathrm{payload}} .
$$

### 17.7.4.1 Proof: Tagged Isometry {#17.7.4.1}

:::tip[**Joint Gram Identity from Bell Index Matching and Tag Orthogonality**]
:::

**I. Two Cut Descriptions of One Encoding**

For fixed tag $s$ write $c$ for its closure and $V_s\lvert p\rangle=V(\lvert s\rangle\otimes\lvert p\rangle)$. In cut order the anchor coordinates are $XY,ZW$ at $k=0$ and $ZY,XW$ at $k=1$ (**Protected Relay** <Ref id="17.7.1" label="§17.7.1" />). This permutation and the assignment of the relay basis value $j$ to $(u,v)=(j,0)$ for $c=1$ or $(0,j)$ for $c=0$ identify each payload basis label $p$ bijectively with $(\ell,r)$.

The crossing index $h=(m,n,z)$ and the internal index $i$ determine the raw Bell bits $(m,n,z+i)$ (**Branch Isometry** <Ref id="17.7.3" label="§17.7.3" />). Conversely the last bit goes to $i$ for $k=0$ and to $z$ for $k=1$. Thus each term occurs exactly once. With $d=d_{k,c}=2^{1+c+k}$ and $M=2^{1-k}$, the $dM=2^{2+c}$ raw terms have amplitude $(dM)^{-1/2}$. Summing over $i$ inside the left column yields

$$
\begin{aligned}
V_s\lvert p\rangle
&=\frac1{\sqrt{dM}}\sum_{h,i}
\lvert y_s(\ell,h,i)\rangle\otimes\lvert w_s(r,h)\rangle\\
&=\frac1{\sqrt d}\sum_h A_s\lvert\ell,h\rangle\otimes B_s\lvert r,h\rangle .
\end{aligned}
$$

**II. Inner Products within One Branch**

Both local Gram matrices at tag $s$ are identities (**Branch Isometry** <Ref id="17.7.3" label="§17.7.3" />). For $p,p'$ with coordinates $(\ell,r),(\ell',r')$, contraction yields

$$
\begin{aligned}
\langle p\rvert V_s^\dagger V_s\lvert p'\rangle
&=\frac1d\sum_{h,h'}\delta_{\ell\ell'}\delta_{hh'}
\delta_{rr'}\delta_{hh'}\\
&=\delta_{\ell\ell'}\delta_{rr'}\left(\frac1d\sum_h 1\right)=\delta_{pp'} .
\end{aligned}
$$

This proves the branch identity $V_s^\dagger V_s=I_{\mathrm{payload}}$.

**III. Cross Terms between Closure Classes**

For $s\ne t$ each left basis vector carries $s$ or $t$ in its first coordinate, and so does each right basis vector. The inner products on both sides contain $\langle s\mid t\rangle=0$ even if the closure bits and the column counts differ. Thus $A_s^\dagger A_t=0$ and $B_s^\dagger B_t=0$. Every summand of the mixed branch product vanishes without identifying the two Bell index sets. Combining the two cases yields

$$
(V^\dagger V)_{(s,p),(t,p')}
=\langle p\rvert V_s^\dagger V_t\lvert p'\rangle
=\delta_{st}\delta_{pp'} .
$$

These are the identity entries on the joint space, so the encoding preserves arbitrary superpositions of tags and payloads.

Q.E.D.

### 17.7.4.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.7.4.2}

:::note[**Lean 4 Encoding of Tagged Isometry via Cut-Sector Factorization**]
:::

Type-theoretic certification of the global isometric identity for the tagged relay encoder established in **Tagged Isometry** <Ref id="17.7.4" label="§17.7.4" /> proceeds via the following verification strategy:

1.  **Model:** The protected relay port encoders from **Protected Relay** <Ref id="17.7.1" label="§17.7.1" />, packaged into a recorded cut-sector code over visible tags together with the explicit boundary-register routing map $V$ and cut regrouping equivalences.
2.  **Certified Claims:** The certified module establishes cross-tag orthogonality on both sides of the cut across arbitrary closure flags, constructs the flat-spectrum cut-sector code instance, proves that the assembled cut-sector encoder factors through the concrete routing map $V$ under register regrouping, and deduces both the global isometry $V^\dagger V = I$ and per-tag branch isometry for **Tagged Isometry** <Ref id="17.7.4" label="§17.7.4" />.
3.  **Scope Boundary:** Cross-tag orthogonality and the cut-sector factorization hold for both cut-crossing flags $b$, while the global isometry and branchwise Gram identity are proved on the concrete finite boundary register type and finite tag-payload alphabet via the uncrossed cut regrouping. Reference amplification, decoding on a chosen side of the cut, and dynamical layer weights lie outside this static encoding certificate.

```lean
module

public import QBDMathlib.Ch17.L17_7_3_BranchGram

@[expose] public section
namespace QBDMathlib.Ch17.Relay
open Matrix Marked QBDMathlib.Ch16.Cut
open scoped Kronecker
noncomputable section

theorem different (b c d : Bool) (s t : Tag) (h : s ≠ t) :
    (left b s c)ᴴ * left b t d = 0 ∧ (right b s c)ᴴ * right b t d = 0 := by
  constructor
  · ext x y
    rw [Matrix.mul_apply]
    apply Finset.sum_eq_zero
    intro z _
    by_cases hz : z.1 = s
    · have hn : ∀ a i j, z ≠ yPort b d t a i j :=
        fun _ _ _ e => h (hz.symm.trans (congrArg Prod.fst e))
      simp [left,ket,hn]
    · have hn : ∀ a i j, z ≠ yPort b c s a i j :=
        fun _ _ _ e => hz (congrArg Prod.fst e)
      simp [left,ket,hn]
  · ext x y
    rw [Matrix.mul_apply]
    apply Finset.sum_eq_zero
    intro z _
    by_cases hz : z.1 = s
    · have hn : ∀ a i, z ≠ wPort b d t a i :=
        fun _ _ e => h (hz.symm.trans (congrArg Prod.fst e))
      simp [right,ket,hn]
    · have hn : ∀ a i, z ≠ wPort b c s a i :=
        fun _ _ e => hz (congrArg Prod.fst e)
      simp [right,ket,hn]

def code (b : Bool) : Code Tag (Y b) (W b) where
  l s := num (closed s.1)
  r s := num (!closed s.1)
  d s := rankBell b (closed s.1)
  μ s _ := (rankBell b (closed s.1) : ℝ)⁻¹
  nonneg _ _ := by positivity
  norm s := by
    have hn : rankBell b (closed s.1) ≠ 0 := Fintype.card_ne_zero
    simp [hn]
  W s := left b s (closed s.1)
  V s := right b s (closed s.1)
  left s := by ext; simp [left_gram, Matrix.one_apply]
  right s := by ext; simp [right_gram, Matrix.one_apply]
  leftOrth s t h := (different b _ _ s t h).1
  rightOrth s t h := (different b _ _ s t h).2

def parts (b c : Bool) : Payload ≃ DL c × DL (!c) where
  toFun x := (((order b x.1).1,(splitBit c x.2).1),(order b x.1).2,(splitBit c x.2).2)
  invFun x := ((order b).symm (x.1.1,x.2.1),(splitBit c).symm (x.1.2,x.2.2))
  left_inv x := by simp
  right_inv x := by simp

def logical (b : Bool) : (Tag × Payload) ≃ Logical (code b) :=
  (Equiv.sigmaEquivProd Tag Payload).symm.trans (Equiv.sigmaCongrRight fun s =>
    (parts b (closed s.1)).trans (Equiv.prodCongr (dl _).symm (dl _).symm))

abbrev Raw := Tag × Tag × Anchors × Bit × Bit × Bit × Bit × Bit × Bit × Bit

instance rawDec : DecidableEq Raw := Classical.typeDecidableEq _

def regroup (b : Bool) : Raw ≃ Y b × W b where
  toFun
    | (s,t,d,x,y,u,v,q,w,z) =>
      ((s,(order b d).1,u,v,q,y,(splitBit b x).2),t,(order b d).2,w,z,(splitBit b x).1)
  invFun
    | ((s,l,u,v,q,y,i),t,r,w,z,j) => (s,t,(order b).symm (l,r),(splitBit b).symm (j,i),y,u,v,q,w,z)
  left_inv := by rintro ⟨s,t,d,x,y,u,v,q,w,z⟩; simp
  right_inv := by rintro ⟨⟨s,l,u,v,q,y,i⟩,t,r,w,z,j⟩; simp

abbrev Bell (c : Bool) := Bit × O c × Bit
def indices (b c : Bool) : (Fin (rankBell b c) × O (!b)) ≃ Bell c where
  toFun x := ((kl b c x.1).1,(kl b c x.1).2.1,(splitBit b).symm ((kl b c x.1).2.2,x.2))
  invFun x := ((kl b c).symm (x.1,x.2.1,(splitBit b x.2.2).1),(splitBit b x.2.2).2)
  left_inv := by intro x; simp
  right_inv := by intro x; simp

def route (s : Tag) (p : Payload) (c : Bool) (j : Bell c) : Raw :=
  (s,s,p.1,j.2.2,j.2.2,j.1,pad c j.2.1,pad c (splitBit c p.2).1,j.1,
    if c then pad c j.2.1 else pad (!c) (splitBit c p.2).2)

def V : Matrix Raw (Tag × Payload) ℂ :=
  fun z x => ∑ j : Bell (closed x.1.1), scale (Fintype.card (Bell (closed x.1.1))) *
    ket z (route x.1 x.2 (closed x.1.1) j)

theorem scale_mul (n m : ℕ) : scale n * scale m = scale (n*m) := by
  unfold scale
  rw [Nat.cast_mul, mul_inv, Real.sqrt_mul (by positivity), Complex.ofReal_mul]

theorem port_eq (b c : Bool) (s : Tag) (p : Payload) (j : Fin (rankBell b c)) (i : O (!b)) :
    regroup b (route s p c (indices b c (j,i))) =
    (yPort b c s (parts b c p).1 (kl b c j) i,
     wPort b c s (parts b c p).2 (kl b c j)) := by
  simp [regroup,route,indices,yPort,wPort,parts]

theorem pair_ket (b : Bool) (z v : Raw) :
    ket (regroup b z).1 (regroup b v).1 * ket (regroup b z).2 (regroup b v).2 =
      ket z v := by
  unfold ket
  by_cases h : z = v
  · subst v; simp
  have hn : regroup b z ≠ regroup b v := fun e => h ((regroup b).injective e)
  rw [Ne, Prod.ext_iff] at hn
  by_cases e : (regroup b z).1 = (regroup b v).1
  · simp [e,h,show (regroup b z).2 ≠ (regroup b v).2 from fun w => hn ⟨e,w⟩]
  · simp [e,h]

theorem factor (b : Bool) (z : Raw) (s : Tag) (p : Payload) :
    encoder (code b) (regroup b z) (logical b (s,p)) = V z (s,p) := by
  let c := closed s.1
  change (∑ j : Fin (rankBell b c), scale (rankBell b c) *
    left b s c (regroup b z).1 ((dl c).symm (parts b c p).1,j) *
    right b s c (regroup b z).2 ((dl (!c)).symm (parts b c p).2,j)) =
    ∑ j : Bell c, scale (Fintype.card (Bell c)) * ket z (route s p c j)
  rw [← Equiv.sum_comp (indices b c) (fun j => scale (Fintype.card (Bell c)) * ket z (route s p c j)),
    Fintype.sum_prod_type]
  simp only [left,right,Finset.mul_sum,Finset.sum_mul,Equiv.apply_symm_apply]
  apply Finset.sum_congr rfl
  intro j _
  apply Finset.sum_congr rfl
  intro i _
  have hc : Fintype.card (Bell c) = rankBell b c * Fintype.card (O (!b)) := by
    rw [← Fintype.card_congr (indices b c), Fintype.card_prod, Fintype.card_fin]
  rw [hc, ← scale_mul, ← pair_ket b z, port_eq]
  ring

theorem joint_isometry : Vᴴ * V = 1 := by
  ext x y
  have h := congrFun (congrFun (encoder_isometry (code false)) (logical false x)) (logical false y)
  rw [Matrix.mul_apply, ← Equiv.sum_comp (regroup false)] at h
  rcases x with ⟨s,p⟩
  rcases y with ⟨t,q⟩
  simpa only [Matrix.mul_apply,conjTranspose_apply,factor,Matrix.one_apply,
    Equiv.apply_eq_iff_eq] using h

theorem branch_gram (s : Tag) :
    (V.submatrix id (Prod.mk s))ᴴ * V.submatrix id (Prod.mk s) = 1 := by
  ext p q
  simpa [Matrix.mul_apply,Matrix.one_apply] using
    congrFun (congrFun joint_isometry (s,p)) (s,q)

end
end QBDMathlib.Ch17.Relay
```

**Verification Summary:**

The joint tagged relay encoder preserves inner products across all tag-payload sectors simultaneously, and each fixed-tag slice is itself an isometry on the payload space. This identity applies to the full two-sided encoding prior to partial trace over either boundary region. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Tagged Isometry** <Ref id="17.7.4" label="§17.7.4" />.

### 17.7.4.3 Commentary: Coherence across Tagged Branches {#17.7.4.3}

:::info[**Orthogonal Tags and the Joint Action on All Input Blocks**]
:::

Assembling all closed and gap tags into the single linear map $V$ produces a global isometry $V^\dagger V = I_{\mathrm{tag}} \otimes I_{\mathrm{payload}}$ across the entire tag and payload space. Even though closed tags route the relay qubit to the $Y$ side with an extra crossing Bell pair while gap tags route it to the $W$ side with blank $Y$ ports, copying each basis tag $s$ into orthogonal local registers on both sides prevents distinct routing branches from interfering in inner products.

This global isometry ensures that superpositions across closed and gap sectors enter the physical boundary space without losing relative phase information. The two sides can each read the routing tag, while a joint experiment can still test the relative phase between two routing branches. Tracing out either side removes that phase from the remaining region. Any loss of coherence from discarding an environmental history before re-encoding occurs separately from this regional reduction.

---

### 17.7.5 Lemma: Port Capacity {#17.7.5}

:::info[**Directional Lane Counts from Routing the Relay and Bell Pairs**]
:::

Let $c\in\{0,1\}$ be the closure bit of a marked graph and let $T\in\{XY,YZ,ZW,WX\}$. Then the protected relay routing uses the enabled capacities with the following transmission counts and places the relay on the strictly cheaper of the two cut sides,

$$
(N_{Y\to U},N_{U\to Y},N_{U\to W})=(1+c,c,2).
$$

### 17.7.5.1 Proof: Port Capacity {#17.7.5.1}

:::tip[**Identification of the Relay Side by Counting Directional Transmissions**]
:::

**I. Forward Transmissions for the Bell Pairs**

The $Y_1,W_1$ pair is permanent, and the $Y_2,W_2$ pair occurs exactly when $c=1$ (**Protected Relay** <Ref id="17.7.1" label="§17.7.1" />). Sending the $W$ half of each such pair from $Y$ through $U$ to $W$ uses $1+c$ transmissions on each forward segment. The permanent $XY$ pair uses its own lane and does not traverse $U$.

**II. Direction of the Remaining Transmission**

For a gap the relay qubit at $U$ goes to $W_2$, adding one $U\to W$ transmission. For a closed graph $W_2$ already receives a Bell half and the relay qubit goes to $Y_3$, adding one $U\to Y$ transmission. Thus

$$
\begin{aligned}
N_{Y\to U}+N_{U\to Y}&=(1+c)+c=1+2c,\\
N_{U\to W}&=(1+c)+(1-c)=2 .
\end{aligned}
$$

These are the enabled bundle sizes (**Marked Network** <Ref id="17.6.1" label="§17.6.1" />). The triples are $(1,0,2)$ and $(2,1,2)$ for $c=0,1$ respectively. The larger bundle has $\min(1+2c,2)+1$ lanes in either case. Its extra lane carries the relay. In the closed branch the required reverse count is one, so forward transmissions alone cannot implement this routing.

**III. Strict Comparison of Relay Placements**

Let $a=\mathbf1_{\{Y\in T\}}$. The relay belongs to $T$ precisely when $a=c$ (**Protected Relay** <Ref id="17.7.1" label="§17.7.1" />). Writing $H_T=\mathbf1_{\{a=c\}}$ for relay membership, the placement bit for the side of $Y$ is

$$
\mathbf1_{\{a=H_T\}}=
\begin{cases}
H_T=c & a=1,\\
1-H_T=1-(1-c)=c & a=0 .
\end{cases}
$$

Thus the relay and $Y$ have equal membership in $T$ for $c=1$ and opposite membership for $c=0$. The two placement costs with $k=k_{XY}(T)$ are $k+1+2c$ beside $W$ and $k+2$ beside $Y$ (**Unique Minimum** <Ref id="17.6.5" label="§17.6.5" />). Substitution yields

$$
\begin{aligned}
c=0 &: \quad U\text{ beside }W,\qquad k+1<k+2,\\
c=1 &: \quad U\text{ beside }Y,\qquad k+2<k+3 .
\end{aligned}
$$

The side receiving the relay is therefore the strict minimizer for each region.

Q.E.D.

### 17.7.5.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.7.5.2}

:::note[**Lean 4 Encoding of Port Capacity via Directional Transmission Counts**]
:::

Type-theoretic certification of the spare-lane accounting and minimal-cut alignment established in **Port Capacity** <Ref id="17.7.5" label="§17.7.5" /> proceeds via the following verification strategy:

1.  **Model:** The protected relay routing predicates and closure indicator from **Protected Relay** <Ref id="17.7.1" label="§17.7.1" />, paired with directional binary transmission counts along $Y \to U$, $U \to Y$, and $U \to W$ and the cut-cost candidates from the marked-transition model.
2.  **Certified Claims:** The certified module verifies that total $Y\leftrightarrow U$ traffic equals the enabled bundle capacity, that $U \to W$ carries two transmissions, that the larger bundle holds exactly one spare lane above the minimum capacity, that closure forces nonzero $U \to Y$ traffic, and that the region holding the relay strictly minimizes cut cost for **Port Capacity** <Ref id="17.7.5" label="§17.7.5" />.
3.  **Scope Boundary:** All statements are quantified over the finite set of graph labels $g$ and the four boundary regions $r$. The capacity and obstruction results are exact combinatorial identities on natural-number lane counts, while the strict cost inequality invokes the underlying switching inequality of the marked-cut cost function rather than modeling physical channel noise or gate depth.

```lean
module

public import QBDMathlib.Ch17.RelayDefs

@[expose] public section
namespace QBDMathlib.Ch17.Relay
open Matrix Marked QBDMathlib.Ch16.Cut
open scoped Kronecker
noncomputable section

/-- Counts of Y→U, U→Y and U→W binary transmissions per encoding. -/
def directions (g : Label) : ℕ × ℕ × ℕ :=
  let n := 1 + (closed g).toNat
  (n,(closed g).toNat,n + (!closed g).toNat)

theorem spare (g : Label) :
    (directions g).1 + (directions g).2.1 = enabled g ∧
    (directions g).2.2 = 2 ∧
    (if closed g then enabled g else 2) = min (enabled g) 2 + 1 := by
  unfold directions enabled
  cases closed g <;> decide

theorem forward_obstruction (g : Label) (h : closed g = true) :
    (directions g).2.1 ≠ 0 := by simp [directions,h]

theorem match_minimum (r : Region) (g : Label) :
    cost (candidate (enabled g) r (onY r == holds r g)) <
      cost (candidate (enabled g) r (!(onY r == holds r g))) := by
  have he : (onY r == holds r g) = closed g := by
    unfold holds
    cases onY r <;> cases closed g <;> decide
  rw [he]
  exact strict_switch r g
end
end QBDMathlib.Ch17.Relay
```

**Verification Summary:**

In every graph sector, the bundle on the side holding the relay carries one spare binary lane above the cut bottleneck, and closing the sector necessarily uses reverse $U \to Y$ transport while aligning the holder predicate with the strictly minimal candidate cut. These identities govern discrete lane counts and cut-cost comparisons rather than circuit synthesis or approximate transport. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Port Capacity** <Ref id="17.7.5" label="§17.7.5" />.

### 17.7.5.3 Commentary: Location of the Spare Lane {#17.7.5.3}

:::info[**Capacity Available to the Relay after the Cut Changes**]
:::

The directional transmission counts $(N_{Y\to U}, N_{U\to Y}, N_{U\to W}) = (1 + c, c, 2)$ align the physical routing of the relay qubit $Q$ directly with the enabled lane bottleneck of the marked network. When the triangle is closed ($c = 1$), the return lane from $U$ to $Y$ is active ($N_{U\to Y} = 1$) alongside two lanes from $Y$ to $U$, supplying the exact spare directional capacity needed to deliver $Q$ to port $Y_3$ while maintaining the crossing Bell pair on $Y_2 W_2$.

When a deletion opens a gap ($c = 0$), the return capacity $N_{U\to Y}$ drops to zero while the two $U \to W$ lanes stay active, and the prescribed routing sends $Q$ to port $W_2$ with $Y_2$ and $Y_3$ blank. In every closure state, the side holding the relay port is strictly the side to which the minimizing cut assigns $U$, tying logical access directly to the geometric location of the moving separator across all four allowed boundary regions.

---

### 17.7.6 Lemma: Single Record Crossing {#17.7.6}

:::info[**Single Crossing of the Serial Graph Record from Opposite Endpoint Assignments**]
:::

For any $T\in\{XY,YZ,ZW,WX\}$ and either placement of $U$, let $h$ count the segments of the serial graph record path $Y,U,W$ crossing the boundary. Then $h$ is one and the serial crossing cost including the installed history factors is

$$
\ln(7^h\cdot3\cdot4)=\ln 84
$$

for either history holder.

### 17.7.6.1 Proof: Single Record Crossing {#17.7.6.1}

:::tip[**Crossing Count from Side Indicators on Both Path Segments**]
:::

**I. Crossing Count by Region**

Write $a=\mathbf1_{\{Y\in T\}}$ and $u=\mathbf1_{\{U\in T\}}$. The membership of $W$ is $1-a$ (**Necessary Bundle Removal** <Ref id="17.6.4" label="§17.6.4" />). Hence

$$
h=\mathbf1_{\{a\ne u\}}+\mathbf1_{\{u\ne1-a\}} .
$$

The triples below list the membership values along $Y,U,W$. The crossing segment follows each triple.

$$
\begin{array}{c|cc|cc}
T & U\text{ with }Y &\text{crossing}& U\text{ with }W &\text{crossing}\\ \hline
XY&(1,1,0)&UW&(1,0,0)&YU\\
YZ&(1,1,0)&UW&(1,0,0)&YU\\
ZW&(0,0,1)&UW&(0,1,1)&YU\\
WX&(0,0,1)&UW&(0,1,1)&YU
\end{array}
$$

Each row has exactly one change of membership for either placement.

**II. Serial Cost with Installed History**

The graph label has seven values. The three-valued marker crosses on $XZ$ and the four-valued slot register crosses on $YW$ for every region (**Equal Record Cost** <Ref id="17.6.6" label="§17.6.6" />). Their installed dimensions persist for both holders. The serial graph record contributes one factor of seven per crossing, so the total logarithmic cost is

$$
\ln(7^h\cdot3\cdot4)=\ln(7\cdot3\cdot4)=\ln 84 .
$$

**III. Distributed Transmission Count**

Charging both graph transmissions separately contributes $2\ln 7$. With retained history the distributed charge includes both history factors, hence

$$
2\ln 7+\ln 3+\ln 4
=\ln 7+\ln(7\cdot3\cdot4)=\ln 7+\ln 84 .
$$

With external history the distributed transmission convention charges only the two graph transmissions, totaling $2\ln 7$. The serial calculation counts only the graph segment that changes sides and includes the installed history capacity in both cases.

Q.E.D.

### 17.7.6.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.7.6.2}

:::note[**Lean 4 Encoding of Single Record Crossing via Serial Hop Accounting**]
:::

Type-theoretic certification of the single-crossing record count and logarithmic cost identities established in **Single Record Crossing** <Ref id="17.7.6" label="§17.7.6" /> proceeds via the following verification strategy:

1.  **Model:** The region-side indicator from **Protected Relay** <Ref id="17.7.1" label="§17.7.1" />, paired with a serial hop counter across the two sides of a cut, the installed-record cost function, and the distributed transmission cost functional.
2.  **Certified Claims:** The certified module proves that serial placement of the record crosses the cut exactly once regardless of region or placement side, equates the resulting logarithmic cardinality cost with the installed-record cost, and evaluates the retained-holder distributed transmission cost as $\ln 7 + \ln 84$ for **Single Record Crossing** <Ref id="17.7.6" label="§17.7.6" />.
3.  **Scope Boundary:** The crossing and serial-cost theorems are quantified over the four finite boundary regions $r$, Boolean placement flags $t$, and record-holder modes, with cardinalities fixed to the concrete finite alphabets ($7$ labels, $3$ slots, $4$ inputs, $84$ tags). Multi-hop topologies, larger graph alphabets, and parallel broadcast protocols lie outside this finite accounting certificate.

```lean
module

public import QBDMathlib.Ch17.RelayDefs

@[expose] public section
namespace QBDMathlib.Ch17.Relay
open Matrix Marked QBDMathlib.Ch16.Cut
open scoped Kronecker
noncomputable section

def hops (r : Region) (withY : Bool) : ℕ :=
  let u := if withY then onY r else !onY r
  (decide (onY r ≠ u)).toNat + (decide (u ≠ !onY r)).toNat

theorem one_crossing (r : Region) (t : Bool) : hops r t = 1 := by
  cases r <;> cases t <;> decide

theorem serial_cost (r : Region) (t : Bool) (loc : Holder) :
    Real.log ((Fintype.card Label : ℝ) ^ hops r t * Fintype.card (Fin 3) *
      Fintype.card Input) = installedRecords r t loc := by
  rw [one_crossing,record_cost]
  norm_num [Label,Input,Slot,Fintype.card_option]

def transmissions (loc : Holder) : ℝ :=
  2 * Real.log (Fintype.card Label) + match loc with
    | .retained => Real.log 3 + Real.log 4
    | .environment => 0

theorem distributed_cost :
    transmissions .retained = Real.log 7 + Real.log 84 := by
  norm_num [transmissions,Label,Input,Slot,Fintype.card_option]
  rw [show (84 : ℝ) = 7 * (3 * 4) by norm_num, Real.log_mul (by norm_num) (by norm_num),
    Real.log_mul (by norm_num) (by norm_num)]
  ring
end
end QBDMathlib.Ch17.Relay
```

**Verification Summary:**

Placing the serial record on either side of the cut incurs exactly one crossing, matching the logarithmic installed-record cost and yielding the closed-form distributed cost $\ln 7 + \ln 84$ when the record is retained. This certificate is specific to the two-side cut partition and the fixed finite label and history alphabets of the relay model. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Single Record Crossing** <Ref id="17.7.6" label="§17.7.6" />.

### 17.7.6.3 Commentary: Accounting for a Serial Record {#17.7.6.3}

:::info[**Single Charge for the Graph Record at Either Separator**]
:::

Routing the seven-state graph label serially along the path $Y, U, W$ guarantees that exactly one segment ($h = 1$) crosses every allowed boundary partition $T \in \{XY, YZ, ZW, WX\}$, regardless of whether the interior relay $U$ is placed on the $Y$ side or on the $W$ side. Placing $U$ with $W$ forces the $YU$ segment to cross the boundary while $UW$ stays internal; placing $U$ with $Y$ makes $UW$ cross while $YU$ stays internal.

Combining this single serial crossing with the installed three-valued marker and four-valued slot registers yields the exact constant crossing cost $\ln(7 \cdot 3 \cdot 4) = \ln 84$ for both relay placements and either history holder. Counting both segments charges twice for a single passage across the cut. The segment that crosses changes when the relay moves, while the graph label remains readable on both sides. Access to the separate history still depends on which register the protected step makes visible.

---

### 17.7.7 Lemma: Reference and Relay Recovery {#17.7.7}

:::info[**Recovery of All Relay Reference Entries by Tracing the Anchors**]
:::

Let $F$ be any finite reference and $\rho$ any complex operator on $F$ together with the tag and payload registers of the protected relay. Then for either cut and every tag $s$, the sector decoder on the side holding $Q$ followed by the local anchor trace recovers the unnormalized reference and relay block with entries

$$
[\operatorname{read}_s(\rho)]_{(f,u),(g,v)}
=\sum_{\alpha}\rho_{(f,s,\alpha,u),(g,s,\alpha,v)}
\qquad(f,g\in F,\ u,v\in\{0,1\}),
$$

where $\alpha$ ranges over all four-anchor basis labels.

### 17.7.7.1 Proof: Reference and Relay Recovery {#17.7.7.1}

:::tip[**Sector Compression Followed by the Trace over the Holder's Anchors**]
:::

**I. Sector Coordinates for a Reference Entry**

There are $7\cdot3\cdot4=84$ tag coordinates (**Equal Record Cost** <Ref id="17.6.6" label="§17.6.6" />) and $2^4\cdot2=32$ payload coordinates. For fixed $s$ let $c$ be its closure. The two anchor pairs have dimension four, so the local data dimensions are $4\cdot2^c$ and $4\cdot2^{1-c}$. The crossing indices have sizes $2,2^c,2^k$ (**Branch Isometry** <Ref id="17.7.3" label="§17.7.3" />), so $d=2^{1+c+k}$.

Fix $f,g$ independently and write $X$ for the $(f,g)$ reference entry of the diagonal tag block $s$. In cut order let $a,b$ index the $Y,W$ anchor pairs. Regrouping the payload identifies $(a,b,u)$ with

$$
(\ell,r)=
\begin{cases}
((a,u),(b,0)) & c=1,\\
((a,0),(b,u)) & c=0 .
\end{cases}
$$

Here $X$ is an arbitrary complex matrix. The reference indices need not coincide.

**II. Compression on the Two Sides**

Each encoded column is the sum of paired local columns with amplitude $1/\sqrt d$ (**Tagged Isometry** <Ref id="17.7.4" label="§17.7.4" />). Tracing the $W$ side contracts its columns for tags $s,t$ with factor

$$
\langle r',h'\rvert B_t^\dagger B_s\lvert r,h\rangle
=\begin{cases}
0 & t\ne s,\\
\delta_{r'r}\delta_{h'h} & t=s .
\end{cases}
$$

Thus the $Y$ side retains the following data marginal and physical summand

$$
\begin{aligned}
(M_Y)_{\ell,\ell'}&=\sum_r X_{(\ell,r),(\ell',r)},\\
\frac1d\sum_{\ell,\ell',r,h}X_{(\ell,r),(\ell',r)}
A_s\lvert\ell,h\rangle\langle\ell',h\rvert A_s^\dagger
&=A_s(M_Y\otimes I_d/d)A_s^\dagger .
\end{aligned}
$$

On the $W$ side the contraction instead equates $\ell$ and the two Bell indices, yielding

$$
(M_W)_{r,r'}=\sum_\ell X_{(\ell,r),(\ell,r')},\qquad
B_s(M_W\otimes I_d/d)B_s^\dagger .
$$

The decoder compresses the selected range and traces its ancilla (**Sector Decoder** <Ref id="16.8.1" label="§16.8.1" />). For either local isometry $J=A_s,B_s$ and corresponding marginal $M$, the result is

$$
\operatorname{Tr}_{d}\bigl(J^\dagger J(M\otimes I_d/d)J^\dagger J\bigr)
=M\sum_{h=1}^d\frac1d=M .
$$

Other tag ranges compress to zero. The complement of all ranges annihilates the encoded input, so either decoder may use any fallback basis point (**Decoder Completion** <Ref id="16.8.6" label="§16.8.6" />).

**III. Trace on the Side Holding the Relay**

For $c=1$ the $Y$ side retains the relay, whereas for $c=0$ the $W$ side retains it. In the coordinates of part I the two possible extractions are

$$
\begin{aligned}
c=1:\quad\sum_a(M_Y)_{(a,u),(a,v)}
&=\sum_{a,b} X_{(a,b,u),(a,b,v)},\\
c=0:\quad\sum_b(M_W)_{(b,u),(b,v)}
&=\sum_{b,a} X_{(a,b,u),(a,b,v)} .
\end{aligned}
$$

The map from $\alpha$ to $(a,b)$ merely permutes the four anchors. Both sums therefore equal the stated entry for every $f,g,u,v$. No division by a sector mass occurs.

Q.E.D.

### 17.7.7.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.7.7.2}

:::note[**Lean 4 Encoding of Reference and Relay Recovery via Sectorwise Decoding**]
:::

Type-theoretic certification of the exact reference-and-relay recovery on the side containing the relay established in **Reference and Relay Recovery** <Ref id="17.7.7" label="§17.7.7" /> proceeds via the following verification strategy:

1.  **Model:** The protected relay cut-sector code from **Protected Relay** <Ref id="17.7.1" label="§17.7.1" /> and **Tagged Isometry** <Ref id="17.7.4" label="§17.7.4" />, coupled to an arbitrary finite reference system $F$ via sectorwise side decoders and anchor-trace extraction.
2.  **Certified Claims:** The certified module relates the cut-sector marginals on both sides to the $Y$-side and $W$-side payload slices, shows that tracing out the anchors from the side holding the relay recovers the relay reduced block, proves exact recovery of every reference-indexed relay block on any joint operator $\rho$, and verifies the exact data, Bell-rank, tag, and payload dimensions for **Reference and Relay Recovery** <Ref id="17.7.7" label="§17.7.7" />.
3.  **Scope Boundary:** The recovery theorem is quantified over an arbitrary finite reference type $F$ with decidable equality, cut-crossing flag $b$, valid complementary recovery data on both sides of the cut, arbitrary complex operator $\rho$ on $F \times \mathrm{Tag} \times \mathrm{Payload}$, visible tag $s$, and reference indices $f, g$; it requires neither positivity nor unit trace on $\rho$. Approximate recovery under channel noise and dynamical weighting across ticks lie outside this static decoding certificate.

```lean
module

public import QBDMathlib.Ch17.L17_7_4_JointEncoder

@[expose] public section
namespace QBDMathlib.Ch17.Relay
open Matrix Marked QBDMathlib.Ch16.Cut
open scoped Kronecker
noncomputable section

abbrev State := Op (Tag × Payload)
def block (X : State) (s : Tag) := X.submatrix (Prod.mk s) (Prod.mk s)
def fq (X : Op Payload) : Op Bit := fun u v => ∑ d, X (d,u) (d,v)
def pack (b : Bool) (X : State) := X.submatrix (logical b).symm (logical b).symm

def yData (b c : Bool) (X : Op Payload) : Op (DL c) :=
  fun i j => ∑ k, X ((parts b c).symm (i,k)) ((parts b c).symm (j,k))
def wData (b c : Bool) (X : Op Payload) : Op (DL (!c)) :=
  fun i j => ∑ k, X ((parts b c).symm (k,i)) ((parts b c).symm (k,j))

theorem y_slice (b : Bool) (X : State) (s : Tag) (i j : L (code b) s) :
    marginal (code b) (pack b X) s i j =
      yData b (closed s.1) (block X s) (dl _ i) (dl _ j) := by
  rw [marginal, Matrix.sum_apply, yData, ← Equiv.sum_comp (dl (!closed s.1))]
  rfl

theorem w_slice (b : Bool) (X : State) (s : Tag) (i j : R (code b) s) :
    marginal (exchange (code b)) (flipOp (code b) (pack b X)) s i j =
      wData b (closed s.1) (block X s) (dl _ i) (dl _ j) := by
  rw [marginal, Matrix.sum_apply, wData, ← Equiv.sum_comp (dl (closed s.1))]
  rfl

def extract (c : Bool) (M : Op (DL c)) (N : Op (DL (!c))) : Op Bit :=
  fun u v => if c then ∑ a, M (a,(splitBit c u).1) (a,(splitBit c v).1)
    else ∑ a, N (a,(splitBit c u).2) (a,(splitBit c v).2)

theorem trace_anchors (b c : Bool) (X : Op Payload) :
    extract c (yData b c X) (wData b c X) = fq X := by
  ext u v
  rw [fq, ← Equiv.sum_comp (order b).symm, Fintype.sum_prod_type]
  cases c <;> simp [extract,yData,wData,parts,splitBit,Fintype.sum_prod_type,O]
  ac_rfl

def unpack (c : Bool) (X : Op (Fin (num c))) :=
  X.submatrix (dl c).symm (dl c).symm

variable {F : Type} [Fintype F] [DecidableEq F]

def packRef (b : Bool) (ρ : Op (F × Tag × Payload)) :=
  ρ.submatrix (Prod.map id (logical b).symm) (Prod.map id (logical b).symm)

def read (b : Bool) (p : Data (code b)) (q : Data (exchange (code b)))
    (ρ : Op (F × Tag × Payload)) (s : Tag) (f g : F) :=
  let X := packRef b ρ
  extract (closed s.1)
    (unpack (closed s.1) ((liftRef (decode (code b) p s) (sideA (code b) X)).submatrix
      (Prod.mk f) (Prod.mk g)))
    (unpack (!closed s.1) ((liftRef (decode (exchange (code b)) q s) (sideB (code b) X)).submatrix
      (Prod.mk f) (Prod.mk g)))

theorem recovery (b : Bool) (p : Data (code b)) (q : Data (exchange (code b)))
    (ρ : Op (F × Tag × Payload)) (s : Tag) (f g : F) :
    read b p q ρ s f g = fq (block (ρ.submatrix (Prod.mk f) (Prod.mk g)) s) := by
  have h := sectorwiseComplementaryRecovery (code b) p q (packRef b ρ) s f g
  let X := ρ.submatrix (Prod.mk f) (Prod.mk g)
  have he : (packRef b ρ).submatrix (Prod.mk f) (Prod.mk g) = pack b X := rfl
  rw [he] at h
  unfold read
  dsimp only
  erw [(Prod.mk.inj h).1,(Prod.mk.inj h).2,← trace_anchors b (closed s.1)]
  congr 1
  · ext i j
    erw [unpack,submatrix_apply,y_slice,Equiv.apply_symm_apply,Equiv.apply_symm_apply]
  · ext i j
    erw [unpack,submatrix_apply,w_slice,Equiv.apply_symm_apply,Equiv.apply_symm_apply]

theorem dimensions (b c : Bool) : num c = (if c then 8 else 4) ∧
    rankBell b c = 2 ^ (b.toNat + 1 + c.toNat) := by
  cases b <;> cases c <;> norm_num [num,rankBell,DL,KL,O,Pair,Bit]

theorem sector_count : Fintype.card Tag = 84 ∧ Fintype.card Payload = 32 := by
  norm_num [Tag,Label,History,Input,Slot,Payload,Anchors,Pair,Bit,Fintype.card_option]
end
end QBDMathlib.Ch17.Relay
```

**Verification Summary:**

Decoding on the boundary side holding the relay and tracing out the anchors recovers the exact reference-entangled relay block in every visible sector, matching the sector dimensions $8$ or $4$, Bell rank $2^{b+1+c}$, $84$ tags, and $32$ payload basis states. This result certifies noiseless algebraic recovery on a static encoded state before introducing dynamical transition weights or perturbations. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Reference and Relay Recovery** <Ref id="17.7.7" label="§17.7.7" />.

### 17.7.7.3 Commentary: Access to an Entangled Relay {#17.7.7.3}

:::info[**Reference Correlations Recovered on the Side Containing the Relay**]
:::

Applying the sector decoder on the side holding the relay port and tracing out the local anchors recovers the exact unnormalized block $[\operatorname{read}_s(\rho)]_{(f,u),(g,v)} = \sum_\alpha \rho_{(f,s,\alpha,u),(g,s,\alpha,v)}$ for every tag $s$ and every pair of reference labels $f, g \in F$. Each entry of this joint marginal of $F$ and $Q$ sums over all four-anchor labels. The sum can vanish even when individual contributions are nonzero.

For example, let two orthogonal anchor states label an equal mixture of Bell states of $F$ and $Q$ that differ only in the relative sign between $\lvert 00\rangle$ and $\lvert 11\rangle$. Their off-diagonal contributions cancel in the anchor trace. Recovery preserves every correlation present in the resulting marginal. If the preparation instead uses a single Bell state, recovery preserves the entanglement between the relay and the reference. A subsequent measurement of $Q$ in the computational basis with the outcome discarded destroys that entanglement.

---

### 17.7.8 Lemma: Complementary Independence {#17.7.8}

:::info[**Opposite Sector Determined by the Joint Anchor Marginal**]
:::

Let $X,Z$ be arbitrary complex operators on the tag and payload registers and let $X_s,Z_s$ be their diagonal blocks at one fixed tag $s$. If the unnormalized joint four-anchor marginals satisfy $\operatorname{Tr}_Q X_s=\operatorname{Tr}_Q Z_s$, then the physical summands at $s$ on the side opposite the relay are equal before decoding for either cut.

### 17.7.8.1 Proof: Complementary Independence {#17.7.8.1}

:::tip[**Elimination of Relay Dependence by Partial Trace before Ancilla Insertion**]
:::

**I. Entries Specified by the Hypothesis**

Write $a,b$ for the two anchor pairs in cut order (**Protected Relay** <Ref id="17.7.1" label="§17.7.1" />). For $T=X_s$ or $Z_s$ put

$$
G_T((a,b),(a',b'))=
\sum_{u=0}^1 T_{(a,b,u),(a',b',u)} .
$$

The hypothesis is equality of these matrices for all four indices. It includes off-diagonal anchor entries and the full block mass. The change of cut permutes the same four anchors on both inputs.

**II. Marginal on the Side without the Relay**

The sector contractions sum over the data index of the discarded side (**Reference and Relay Recovery** <Ref id="17.7.7" label="§17.7.7" />). In a closed sector the $Y$ data contain $Q$, so the opposite marginal on $W$ has entries

$$
\begin{aligned}
(M_W(T))_{b,b'}
&=\sum_{a,u}T_{(a,b,u),(a,b',u)}
=\sum_a G_T((a,b),(a,b')) .
\end{aligned}
$$

In a gap the $W$ data contain $Q$, so the opposite marginal on $Y$ has entries

$$
(M_Y(T))_{a,a'}
=\sum_{b,u}T_{(a,b,u),(a',b,u)}
=\sum_b G_T((a,b),(a',b)).
$$

The singleton coordinates have been suppressed. In each case $G_{X_s}=G_{Z_s}$ implies equality of the indicated opposite marginals.

**III. Equality before Decoding**

For the chosen side let $J_s=B_s$ in a closed sector and $J_s=A_s$ in a gap. The frame and flat ancilla depend on the cut and sector alone (**Tagged Isometry** <Ref id="17.7.4" label="§17.7.4" />). Writing $M$ for the appropriate opposite marginal, the physical summands satisfy

$$
J_s\bigl(M(X_s)\otimes I_d/d\bigr)J_s^\dagger
=J_s\bigl(M(Z_s)\otimes I_d/d\bigr)J_s^\dagger ,
\qquad d=2^{1+c+k}.
$$

This equality concerns the specified tag summand. Other tag blocks are unrestricted.

Q.E.D.

### 17.7.8.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.7.8.2}

:::note[**Lean 4 Encoding of Complementary Independence via Anchor-Marginal Invariance**]
:::

Type-theoretic certification of the relay-state independence on the complementary side of the cut established in **Complementary Independence** <Ref id="17.7.8" label="§17.7.8" /> proceeds via the following verification strategy:

1.  **Model:** The protected relay cut-sector code from **Protected Relay** <Ref id="17.7.1" label="§17.7.1" /> and the side-marginal slices from **Reference and Relay Recovery** <Ref id="17.7.7" label="§17.7.7" />, equipped with the relay-trace map onto anchors and the pre-decoding physical sector summand.
2.  **Certified Claims:** The certified module proves that two payload operators with identical anchor marginals produce identical data marginals on the side opposite the relay, and lifts that invariance to equality of the physical pre-decoding sector summands on the complementary side for **Complementary Independence** <Ref id="17.7.8" label="§17.7.8" />.
3.  **Scope Boundary:** The invariance theorems are quantified over the cut-crossing flag $b$, arbitrary complex operators $X$ and $Z$ on the tag-payload space, and a fixed visible tag $s$, assuming equality of the anchor marginals on sector $s$. The certificate operates per sector on the physical block summand prior to decoding and does not address cross-sector interference or noisy channels.

```lean
module

public import QBDMathlib.Ch17.L17_7_7_HolderRecovery

@[expose] public section
namespace QBDMathlib.Ch17.Relay
open Matrix Marked QBDMathlib.Ch16.Cut
open scoped Kronecker
noncomputable section

def forget (X : Op Payload) : Op Anchors := fun i j => ∑ u, X (i,u) (j,u)

theorem no_copy (b c : Bool) (X Z : Op Payload) (h : forget X = forget Z) :
    if c then wData b c X = wData b c Z else yData b c X = yData b c Z := by
  have ht (i j : Anchors) : (∑ u, X (i,u) (j,u)) = ∑ u, Z (i,u) (j,u) :=
    congrFun (congrFun h i) j
  cases c
  · rw [ite_eq_right (by decide : ¬ false = true)]
    ext i j
    unfold yData
    conv_lhs => rw [Fintype.sum_prod_type]
    conv_rhs => rw [Fintype.sum_prod_type]
    apply Finset.sum_congr rfl
    intro a _
    exact ht ((order b).symm (i.1,a)) ((order b).symm (j.1,a))
  · rw [ite_eq_left rfl]
    ext i j
    unfold wData
    conv_lhs => rw [Fintype.sum_prod_type]
    conv_rhs => rw [Fintype.sum_prod_type]
    apply Finset.sum_congr rfl
    intro a _
    exact ht ((order b).symm (a,i.1)) ((order b).symm (a,j.1))

/-- Physical summand in block_reduction, before any decoding. -/
def piece {A B : Type} [Fintype A] [Fintype B] (C : Code Tag A B)
    (X : Op (Logical C)) (s : Tag) :=
  C.W s * (Matrix.kronecker (marginal C X s) (ancilla C s)) * (C.W s)ᴴ

theorem opposite (b : Bool) (X Z : State) (s : Tag)
    (h : forget (block X s) = forget (block Z s)) :
    if closed s.1 then
      piece (exchange (code b)) (flipOp (code b) (pack b X)) s =
      piece (exchange (code b)) (flipOp (code b) (pack b Z)) s
    else piece (code b) (pack b X) s = piece (code b) (pack b Z) s := by
  have hn := no_copy b (closed s.1) _ _ h
  split <;> rename_i hc
  · rw [ite_eq_left hc] at hn
    have e : marginal (exchange (code b)) (flipOp (code b) (pack b X)) s =
        marginal (exchange (code b)) (flipOp (code b) (pack b Z)) s := by
      ext i j
      rw [w_slice,w_slice,hn]
    unfold piece
    rw [e]
  · rw [ite_eq_right hc] at hn
    have e : marginal (code b) (pack b X) s = marginal (code b) (pack b Z) s := by
      ext i j
      rw [y_slice,y_slice,hn]
    unfold piece
    rw [e]
end
end QBDMathlib.Ch17.Relay
```

**Verification Summary:**

Whenever two sector states share the same anchor marginal after tracing out the relay qubit, the physical reduced-state summand on the side opposite the relay is identical. This independence is established sector-by-sector on the encoded boundary blocks without invoking any recovery map on the complementary side. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Complementary Independence** <Ref id="17.7.8" label="§17.7.8" />.

### 17.7.8.3 Commentary: Information on the Opposite Side {#17.7.8.3}

:::info[**Independence from the Relay State at Fixed Sector Data**]
:::

Whenever two input operators $X$ and $Z$ share the exact same four-anchor marginal $\operatorname{Tr}_Q X_s = \operatorname{Tr}_Q Z_s$ at a fixed tag $s$, their physical reduced blocks on the side opposite the relay are already strictly identical before any decoding channel acts. The equality concerns measurements on that region alone. If the anchor marginal changes with the preparation, a local measurement can instead pick up that change through the anchors available on the opposite side.

Holding the anchor marginal fixed isolates the question of independent access to the relay. Every measurement on the opposite region then gives the same statistics for both preparations, and further local processing cannot separate them. The region holding the relay port, by contrast, can test the relay state jointly with a reference when that reference is available.

---

### 17.7.9 Lemma: Transition Weights {#17.7.9}

:::info[**Protected Logical Block Weighted by the Transition Probability**]
:::

Let $0\le q\le1$, let $X$ be any complex operator on the legal graph inputs and payload, and let $\mathcal L$ be the protected logical update for either tick and either history holder. Then for every successor $y$ with visible tag $s_y$ the relay block before boundary encoding satisfies

$$
\operatorname{Tr}_{\mathrm{anchors}}[\mathcal L(X)]_{s_y,s_y}
=P_{g_y y}\operatorname{Tr}_{\mathrm{anchors}} X_{g_y,g_y},
\qquad
g_C=g_{P_e}=C,\quad g_{C_e}=P_e .
$$

### 17.7.9.1 Proof: Transition Weights {#17.7.9.1}

:::tip[**Successor Block by Selection of the Designated Row and Anchor Trace**]
:::

**I. Predecessors and Visible Tags**

The intact input sends weight $1-q$ to $C$ and $q/3$ to each $P_e$ (**Triangle Transition Row** <Ref id="17.6.7" label="§17.6.7" />). Each gap $P_e$ sends unit weight to $C_e$ (**Gap Restoration** <Ref id="17.6.8" label="§17.6.8" />). Thus $P_{gy}\ne0$ implies $g=g_y$. This implication holds even when a successor column vanishes at an endpoint.

Let $h_y$ be the tick history and $h_*=(0,\varnothing)$ the blank. The first tick uses $(1,\varnothing)$ for $C$ and $(0,e)$ for $P_e$. The second uses $(2,\varnothing),(1,e),(2,e)$ for $C,P_e,C_e$ respectively (**Marked Network** <Ref id="17.6.1" label="§17.6.1" />). The first history map extends to $C_e$ by the value for $C$ on that unreachable first output. The visible tag and environmental record are

$$
(s_y,\eta_y)=
\begin{cases}
((y,h_y),h_*) & \text{retained history},\\
((y,h_*),h_y) & \text{external history}.
\end{cases}
$$

**II. Support of the Ordered Transition Lift**

The protected lift acts identically on the payload and records the ordered transition (**Closure Effect** <Ref id="17.6.9" label="§17.6.9" />). For input $g$ and payload basis label $i$ it acts by

$$
U\lvert g,i\rangle=\sum_y\sqrt{P_{gy}}\,\lvert y,i,g,y\rangle .
$$

Every nonzero term has $g=g_y$ by part I. Thus the image lies in the span of the selected paths $\gamma(y,p)=(y,p,g_y,y)$, where $p$ ranges over payload labels. Writing $w_y=P_{g_y y}$ yields

$$
U_{\gamma(y,p),(g,i)}=\sqrt{w_y}\,\delta_{g,g_y}\delta_{ip}.
$$

When $w_y=0$ the selected row is zero. Keeping it in the index set covers both endpoints of the probability interval.

**III. Record Reassignment and Environmental Trace**

For the chosen tick and holder, the layer assigns the visible tag and environmental history from part I to each selected path while preserving the payload (**Protected Relay** <Ref id="17.7.1" label="§17.7.1" />). Define $J$ on the selected span by

$$
J\lvert\gamma(y,p)\rangle
=\lvert s_y,p\rangle\otimes\lvert\eta_y\rangle .
$$

The visible tag contains $y$ for either holder. Thus $s_y=s_z$ implies $y=z$, in which case $\eta_y=\eta_z$. The inner products of the assigned vectors are therefore

$$
\delta_{s_y,s_z}\delta_{pr}\delta_{\eta_y,\eta_z}
=\delta_{yz}\delta_{pr}
=\langle\gamma(y,p)\mid\gamma(z,r)\rangle .
$$

Hence $J$ is isometric on this span even when distinct successors share an environmental history. Tracing the assigned environmental factor on a matrix unit yields

$$
\begin{aligned}
&\operatorname{Tr}_{\mathrm{env}}\bigl(
J\lvert\gamma(y,p)\rangle\langle\gamma(z,r)\rvert J^\dagger\bigr)\\
&\quad=\lvert s_y,p\rangle\langle s_z,r\rvert
\sum_h\langle h\mid\eta_y\rangle\langle\eta_z\mid h\rangle\\
&\quad=\delta_{\eta_y,\eta_z}\lvert s_y,p\rangle\langle s_z,r\rvert .
\end{aligned}
$$

By linearity each entry of $U X U^\dagger$ on the selected paths contributes to the assigned visible tags with this history factor. Entries at unassigned tags vanish. Tracing the original ordered record directly would instead impose equality of the two transitions. For $z=y$ the assigned history factor is one, so the diagonal tag block has entries

$$
\begin{aligned}
[\mathcal L(X)]_{(s_y,p),(s_y,r)}
&=(U X U^\dagger)_{\gamma(y,p),\gamma(y,r)}\\
&=\sum_{g,i,h,j}\sqrt{w_y}\,\delta_{g,g_y}\delta_{ip}
 X_{(g,i),(h,j)}\overline{\sqrt{w_y}\,\delta_{h,g_y}\delta_{jr}}\\
&=w_y X_{(g_y,p),(g_y,r)} .
\end{aligned}
$$

The last step uses $w_y\ge0$. It does not require other tag blocks to vanish.

**IV. Weighted Relay Entries**

Writing the payload as an anchor label $\alpha$ and a relay bit, the anchor trace yields

$$
\begin{aligned}
\bigl(\operatorname{Tr}_{\mathrm{anchors}}[\mathcal L(X)]_{s_y,s_y}\bigr)_{uv}
&=\sum_\alpha w_y X_{(g_y,\alpha,u),(g_y,\alpha,v)}\\
&=w_y\bigl(\operatorname{Tr}_{\mathrm{anchors}} X_{g_y,g_y}\bigr)_{uv}.
\end{aligned}
$$

This is an identity at the logical layer, prior to coupling a reference or decoding a boundary region. It includes zero transition weights without conditioning on the output.

Q.E.D.

### 17.7.9.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.7.9.2}

:::note[**Lean 4 Encoding of Transition Weights via Protected Layer Projection**]
:::

Type-theoretic certification of the transition-weight scaling of protected relay blocks established in **Transition Weights** <Ref id="17.7.9" label="§17.7.9" /> proceeds via the following verification strategy:

1.  **Model:** The protected layer map, visible tag and environmental history selectors, and assembled lifted-event operator from **Protected Relay** <Ref id="17.7.1" label="§17.7.1" />.
2.  **Certified Claims:** The certified module proves uniqueness of the predecessor for every nonzero transition weight, computes the matrix rows of the lifted event operator on valid paths, and proves that both the payload block and its traced relay block scale by the exact real transition weight under the protected layer for **Transition Weights** <Ref id="17.7.9" label="§17.7.9" />.
3.  **Scope Boundary:** The scaling identities are quantified over real transition probability $q \in [0, 1]$, record-holder mode, first-or-second tick flag, arbitrary source operator $X$, and output graph label $y$. The module acts on the logical payload layer prior to tensoring with a reference system or applying the boundary encoder and decoders, which are combined in **Sectorwise Transfer of Logical Access** <Ref id="17.7.2" label="§17.7.2" />.

```lean
module

public import QBDMathlib.Ch17.L17_7_7_HolderRecovery

@[expose] public section
namespace QBDMathlib.Ch17.Relay
open Matrix Marked QBDMathlib.Ch16.Cut
open scoped Kronecker
noncomputable section

def predLabel : Label → Input
  | .inl _ => none
  | .inr e => some e

def history (second : Bool) (y : Label) : History :=
  if second then secondHistory y else firstHistory (match y with
    | .inl g => g
    | .inr _ => none)

def tag (loc : Holder) (second : Bool) (y : Label) :=
  visible loc y (history second y)

def env (loc : Holder) (second : Bool) (y : Label) : History :=
  match loc with
  | .environment => history second y
  | .retained => (0,none)

theorem predecessor (q : ℝ) (g : Input) (y : Label) (h : weight q g y ≠ 0) :
    predLabel y = g := by
  cases g <;> cases y <;> simp_all [weight,predLabel]

variable {q : ℝ} (h₀ : 0 ≤ q) (h₁ : q ≤ 1) (loc : Holder)
abbrev Source := Input × Payload
abbrev Target := Label × Payload × Input × Label

def path (y : Label) (p : Payload) : Target := (y,p,predLabel y,y)
def U := assembled (Marked.lift h₀ h₁ Payload loc).branches

theorem row (y : Label) (p : Payload) (x : Source) :
    U h₀ h₁ loc (path y p) x =
      if (predLabel y,p) = x then (Real.sqrt (weight q (predLabel y) y) : ℂ) else 0 := by
  rcases x with ⟨g,i⟩
  unfold U assembled Marked.lift tableEvents
  rw [spectator_entry]
  by_cases h : predLabel y = g
  · subst g; simp [path,kernel]
  · simp [path,h]

def layer (second : Bool) (X : Op Source) : State :=
  let M := U h₀ h₁ loc * X * (U h₀ h₁ loc)ᴴ
  fun i j => if i.1 = tag loc second i.1.1 ∧ j.1 = tag loc second j.1.1 ∧
      env loc second i.1.1 = env loc second j.1.1 then
    M (path i.1.1 i.2) (path j.1.1 j.2) else 0

theorem weighted (second : Bool) (X : Op Source) (y : Label) :
    block (layer h₀ h₁ loc second X) (tag loc second y) =
      (weight q (predLabel y) y : ℂ) • X.submatrix (Prod.mk (predLabel y)) (Prod.mk (predLabel y)) := by
  ext i j
  have ht : (tag loc second y).1 = y := rfl
  rw [block,submatrix_apply]
  simp only [submatrix_apply,layer,ht, true_and, ite_true,
    Matrix.mul_apply,conjTranspose_apply,row,ite_mul,mul_ite,zero_mul,mul_zero,
    Finset.sum_ite_eq,Finset.mem_univ,apply_ite star,star_zero,Matrix.smul_apply,smul_eq_mul]
  have hn : 0 ≤ weight q (predLabel y) y := (kernel h₀ h₁).nonneg _ _
  rw [← starRingEnd_apply, Complex.conj_ofReal, mul_right_comm, ← Complex.ofReal_mul,
    Real.mul_self_sqrt hn]

theorem protected_block (second : Bool) (X : Op Source) (y : Label) :
    fq (block (layer h₀ h₁ loc second X) (tag loc second y)) =
      (weight q (predLabel y) y : ℂ) •
        fq (X.submatrix (Prod.mk (predLabel y)) (Prod.mk (predLabel y))) := by
  rw [weighted]
  ext i j
  simp [fq,Finset.mul_sum]
end
end QBDMathlib.Ch17.Relay
```

**Verification Summary:**

Under the protected update layer, each realized visible sector inherits the payload and relay operators from its unique predecessor multiplied by the scalar transition weight. This calculation treats the logical layer alone, prior to coupling with an external reference or encoding into the boundary ports. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Transition Weights** <Ref id="17.7.9" label="§17.7.9" />.

### 17.7.9.3 Commentary: Transition Mass and Logical Data {#17.7.9.3}

:::info[**Weights of Reference Blocks under the Protected Update**]
:::

Because the protected logical update $\mathcal L$ acts identically on the payload in every branch and attaches orthogonal transition records, the anchor-traced relay block at each successor tag $s_y$ equals the designated ancestor block $\operatorname{Tr}_{\mathrm{anchors}} X_{g_y, g_y}$ multiplied solely by the scalar transition probability $P_{g_y y}$. Retention and deletion both pull from the intact seed $C$, while each restoration $C_e$ pulls deterministically from its corresponding gap $P_e$ with unit weight.

For a density input, the successor mass is $P_{g_y y}\operatorname{Tr} X_{g_y,g_y}$. It vanishes if either the designated ancestor has zero mass or the transition has zero probability. Only a positive mass permits conditioning on the successor, in which case the normalized relay state agrees with that of its ancestor. This weighted block describes the logical update before boundary encoding. When closure changes, the routing of the encoder and local recovery at the new relay port together give the receiving side access to that state.

---

### 17.7.10 Proof: Sectorwise Transfer of Logical Access {#17.7.10}

:::tip[**Reference Recovery via Tagged Branches and Protected Transport**]
:::

**I. A Single Encoder on Both Cuts**

For either closure bit, the routed basis columns preserve inner products. In a closed block the Bell norm contributes one and the $Y_3$ inner product contributes $\delta_{ij}$. In a gap the blank ports contribute one and $W_2$ contributes $\delta_{ij}$. The local columns for fixed closure are isometric and orthogonal across distinct visible tags (**Branch Isometry** <Ref id="17.7.3" label="§17.7.3" />). Distinct closure bits also have different graph tags. Summing over these orthogonal images yields the full tagged isometry (**Tagged Isometry** <Ref id="17.7.4" label="§17.7.4" />).

The two cuts merely regroup the same ports. The seven graph labels and the two history coordinates yield $7\cdot3\cdot4=84$ tag slots, each with $2^5=32$ payload columns. The permanent $Y_1W_1$ pair crosses once, the $XY$ pair crosses $k$ times and $Y_2W_2$ contributes a pair only at closure. The flat ancillary rank is therefore $2^{1+k+c}$. In a gap $W_2$ carries data.

**II. Location of the Recoverable Factor**

The three directional loads on $Y\to U,U\to Y,U\to W$ are $(1+c,c,2)$ (**Port Capacity** <Ref id="17.7.5" label="§17.7.5" />). The first two sum to $1+2c$. For $c=0$ the minimum cuts $YU$, placing $U$ with $W$. For $c=1$ it cuts $UW$, placing $U$ with $Y$. The serial graph record crosses once under either placement, so its cost with the history registers is $\ln(7\cdot3\cdot4)=\ln84$ (**Single Record Crossing** <Ref id="17.7.6" label="§17.7.6" />).

With $D_Y,D_W$ the local anchor pairs, the two data factors have dimensions $4\cdot2^c$ and $4\cdot2^{1-c}$. The side with the additional factor holds $Q$. Fixed complementary channels compress the orthogonal tag ranges and trace the ancillary factors (**Sectorwise Complementary Recovery** <Ref id="16.8.2" label="§16.8.2" />). For an encoded joint block with pre-encoding operator $Z$, tracing the remaining local anchors yields (**Reference and Relay Recovery** <Ref id="17.7.7" label="§17.7.7" />)

$$
[\operatorname{read}_s]_{(f,u),(g,v)}
=\sum_{\alpha} Z_{(f,s,\alpha,u),(g,s,\alpha,v)}
=[\operatorname{Tr}_{\mathrm{anchors}} Z_{ss}]_{(f,u),(g,v)} .
$$

Here $f,g$ index $F$, $u,v$ index $Q$ and $\alpha$ runs over all four anchors. The opposite reduction traces $Q$ first (**Complementary Independence** <Ref id="17.7.8" label="§17.7.8" />). In particular, replacing a product relay input $\lvert0\rangle$ by $\lvert1\rangle$ at fixed reference and anchors leaves that reduction unchanged. It cannot recover arbitrary relay states.

**III. Transport of the Same Reference Block**

Both ticks use the same four source labels. For a fixed $y$, all entries $P_{gy}$ with $g\ne g_y$ vanish. The designated $g_y$ therefore indexes the only possible contribution, which can itself vanish. Selecting the diagonal tag $s_y$ contracts the branch amplitude with its conjugate and the environmental vector with itself (**Transition Weights** <Ref id="17.7.9" label="§17.7.9" />),

$$
Z_{s_y s_y}=\sqrt{P_{g_y y}}\,X_{g_y,g_y}\sqrt{P_{g_y y}}
=P_{g_y y}X_{g_y,g_y}.
$$

The identity action on the payload keeps all reference entries. Substitution into the readout yields $P_{g_y y}\operatorname{Tr}_{\mathrm{anchors}}X_{g_y,g_y}$ even for a zero weight. At $q=0$ the deletion weight $q/3$ vanishes, and at $q=1$ the retention weight $1-q$ vanishes. For the first input supported on $C$, every $X_{P_e,P_e}=0$, so the $C_e$ readout is zero even though $P_{P_e,C_e}=1$. For a density the branch mass is $P_{g_y y}\operatorname{Tr}X_{g_y,g_y}$. Only a positive mass permits conditioning on the branch.

**IV. Access on Realized Branches**

For $C\to P_e$ the closure bit changes from one to zero, moving the same recoverable factor from $Y_3$ to $W_2$. For $P_e\to C_e$ the reverse change restores it to $Y_3$. Retention leaves it there. The two regions containing the active port share that port, while their disjoint complements lack a universal decoder for $Q$.

Q.E.D.

### 17.7.10.1 Example: Access Probabilities across Successive Ticks {#17.7.10.1}

:::tip[**Success Probabilities and a Reversible Two-Pass Schedule**]
:::

**I. Access by Region**

Start with the closed triangle $C$ and one routed qubit $Q$ at $U$. Retention has probability $1-q$ and deletion of each of three slots $e$ has probability $q/3$. Each gap $P_e$ restores deterministically to the closed label $C_e$. The closure bit $c$ is one for $C,C_e$ and zero for $P_e$. The cheaper side contains the relay port (**Predictable Moving Minimum** <Ref id="17.6.2" label="§17.6.2" />). The entry identifies the accessible relay port after reading the tag (**Sectorwise Transfer of Logical Access** <Ref id="17.7.2" label="§17.7.2" />). An entry of **none** denotes absence of that factor.

| Region | $C$ | $P_e$ | $C_e$ |
| --- | --- | --- | --- |
| $XY$ | $Y_3$ | none | $Y_3$ |
| $YZ$ | $Y_3$ | none | $Y_3$ |
| $ZW$ | none | $W_2$ | none |
| $WX$ | none | $W_2$ | none |

**II. A Flagged Recovery Probability**

From a normalized closed seed, the $Y$ side succeeds initially with mass one and after one step with mass $1-q$. After two steps, retention twice and the three restorations are disjoint (**Transition Weights** <Ref id="17.7.9" label="§17.7.9" />),

$$
p_Y^{(2)}=(1-q)^2+\sum_{e=0}^2(q/3)\cdot1
=1-2q+q^2+q=1-q+q^2 .
$$

The $W$ side has complementary masses $0,q,q(1-q)$. For $q=1/2$ the $Y$ side thus has success probabilities $1,1/2,3/4$. At $q=1$ the mass moves entirely to the $W$ side and then entirely back. These are flagged successes. Neither side alone recovers every unknown input on a mixture containing both holder classes.

**III. A Schedule with Additional Transport Permissions**

Assume clean scratch space, coherent access to the old and new controls, reversible links and repeated uses of $XY$. Leave the anchors and the $XY$ Bell pair fixed. Reverse the old encoding by returning the graph copy from $W$ through $U$ to $Y$, inverting the controlled routing at $U$ and recovering $Q$ there. Undo the returned Bell preparations and tag copies. Reversing the three directional loads costs $(1+c)+c+2=3+2c$ binary series transmissions (**Port Capacity** <Ref id="17.7.5" label="§17.7.5" />).

Let $c'$ be the updated closure bit. The forward pass requires $3+2c'$ binary series transmissions. Counting both passes gives

| Transition | Reverse | Forward | Total |
| --- | --- | --- | --- |
| Retention $(1,1)$ | 5 | 5 | 10 |
| Deletion $(1,0)$ | 5 | 3 | 8 |
| Restoration $(0,1)$ | 3 | 5 | 8 |

Every row also requires four seven-state graph hops. Distributed storage uses one three-state and one four-state history transmission per pass.

**IV. History Traffic and a Missing Reverse Link**

For distributed history the old marker and slot are functions of the graph and tick. Clear the slot locally at $Y$. Send the marker in two clean bits from $Y$ to $X$, subtract it modulo three from the old marker, return the bits and uncompute them. Apply the protected update, prepare the new slot and repeat the marker round trip with addition. Each trip carries two bits in each direction. The extra binary uses of $XY$ total

$$
2\ \text{trips}\times 2\ \text{directions}\times 2\ \text{bits}=8.
$$

For external history assume access to the twelve-state environmental memory at the source instead.

On restoration the new closure bit is one. The forward pass must send one qubit from $U$ to $Y$ in addition to the two transmissions in each of the directions $Y\to U$ and $U\to W$. A forward-only $Y\to U$ link cannot send the recovered qubit from $U$ to $Y_3$ on restoration. The graph transition specifies neither the reverse link nor the time required for this schedule.

### 17.7.10.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.7.10.2}

:::note[**Lean 4 Encoding of Sectorwise Transfer of Logical Access via Protected Step Decoding**]
:::

Type-theoretic certification of the sectorwise logical-access transfer established in **Sectorwise Transfer of Logical Access** <Ref id="17.7.2" label="§17.7.2" /> proceeds via the following verification strategy:

1.  **Model:** The protected relay step with an external finite reference system $F$ from **Protected Relay** <Ref id="17.7.1" label="§17.7.1" />, combining the cut-sector decoders and the weighted layer from **Transition Weights** <Ref id="17.7.9" label="§17.7.9" />.
2.  **Certified Claims:** The certified module proves that boundary decoding after a protected step recovers the reference-entangled relay block scaled by the transition weight $w(q, x, y)$ on every positive-weight transition, verifies the access-holder table and realized-transition flip rule, evaluates the three tick-level access masses $(1, 1 - q, 1 - q + q^2)$ and second-tick joint-weight composition, establishes terminal-reordered factorization and reference-amplified isometry, and confirms that the lifted event operator vanishes outside non-padded path rows for **Sectorwise Transfer of Logical Access** <Ref id="17.7.2" label="§17.7.2" />.
3.  **Scope Boundary:** The main transfer theorem is quantified over a finite reference type $F$ with decidable equality, $q \in [0, 1]$, record-holder mode, tick flag, boundary region $r$, valid complementary recovery data on both sides of the cut, arbitrary operator $X$ on $F \times \mathrm{Source}$, reference indices $f, g$, input $x$, and output label $y$ subject to strict positivity $0 < w(q, x, y)$; the companion module `QBDMathlib.Ch17.RelayReadout` extends the same unnormalized readout identity to all output labels without the positivity premise, yielding zero on impossible transitions. The certificate covers exact noiseless recovery on finite discrete registers; approximate decoding under physical perturbations is certified in **Decoded Error Bound** <Ref id="17.8.2" label="§17.8.2" />.

```lean
module

public import QBDMathlib.Ch17.L17_7_5_SpareLane
public import QBDMathlib.Ch17.L17_7_6_SerialRecord
public import QBDMathlib.Ch17.L17_7_8_OppositeErasure
public import QBDMathlib.Ch17.L17_7_9_ProtectedBlock

@[expose] public section
namespace QBDMathlib.Ch17.Relay
open Matrix Marked QBDMathlib.Ch16.Cut
open scoped Kronecker
noncomputable section

/-- Output of the protected logical step, prior to the fixed encoder. -/
def step {F : Type} {q : ℝ} (h₀ : 0 ≤ q) (h₁ : q ≤ 1) (loc : Holder)
    (second : Bool) (X : Op (F × Source)) : Op (F × Tag × Payload) :=
  fun i j => layer h₀ h₁ loc second (X.submatrix (Prod.mk i.1) (Prod.mk j.1)) i.2 j.2

theorem sectorwiseTransferOfLogicalAccess {F : Type} [Fintype F] [DecidableEq F]
    {q : ℝ} (h₀ : 0 ≤ q) (h₁ : q ≤ 1) (loc : Holder) (second : Bool)
    (r : Region) (p : Data (code (crossing r))) (t : Data (exchange (code (crossing r))))
    (X : Op (F × Source)) (f g : F) (x : Input) (y : Label) (event : 0 < weight q x y) :
    read (crossing r) p t (step h₀ h₁ loc second X) (tag loc second y) f g =
      (weight q x y : ℂ) • fq (X.submatrix (fun d => (f,x,d)) (fun d => (g,x,d))) := by
  rw [recovery]
  have h := protected_block h₀ h₁ loc second (X.submatrix (Prod.mk f) (Prod.mk g)) y
  rw [predecessor q x y event.ne'] at h
  exact h

theorem access_table (r : Region) (e : Slot) :
    (holds r (.inl none), holds r (.inl (some e)), holds r (.inr e)) =
      (onY r, !onY r, onY r) := by cases r <;> rfl

theorem realized (r : Region) (q : ℝ) (x : Input) (y : Label) (event : 0 < weight q x y) :
    holds r y = if y = .inl none then holds r (.inl x) else !holds r (.inl x) := by
  rw [← predecessor q x y event.ne']
  rcases y with (i|e)
  · cases i <;> cases r <;> rfl
  · cases r <;> rfl

def success (w : Label → ℝ) := ∑ y, if closed y then w y else 0

theorem success_masses (q : ℝ) :
    (success (fun y => if y = .inl none then 1 else 0), success (weight q none),
      success (fun y => Marked.joint q (predLabel y) y)) = (1,1-q,1-q+q^2) := by
  simp [success,Fintype.sum_sum_type,Fintype.sum_option,Marked.joint,predLabel,
    closed,weight,a,b]
  ring

theorem second_block (q : ℝ) (x : Input) (y : Label) (B : Op Bit) :
    (weight q x y : ℂ) • ((weight q none (.inl x) : ℂ) • B) =
      (Marked.joint q x y : ℂ) • B := by
  rw [smul_smul,Marked.joint,Complex.ofReal_mul,mul_comm]
/-- In Raw the history i registers are ordered X then Z even on invalid words. -/
def swapXZ : Raw ≃ Raw where
  toFun | ((g,i,j),(h,k,l),d) => ((g,k,j),(h,i,l),d)
  invFun | ((g,i,j),(h,k,l),d) => ((g,k,j),(h,i,l),d)
  left_inv _ := rfl
  right_inv _ := rfl

def terminals (b : Bool) : Raw ≃ Y b × W b :=
  (if b then swapXZ else Equiv.refl Raw).trans (regroup b)

theorem terminal_factor (b : Bool) (z : Raw) (s : Tag) (p : Payload) :
    encoder (code b) (terminals b z) (logical b (s,p)) = V z (s,p) := by
  cases b
  · exact factor false z s p
  · change encoder _ (regroup true (swapXZ z)) _ = _
    rw [factor]
    unfold V
    apply Finset.sum_congr rfl
    intro j _
    have e : swapXZ z = route s p (closed s.1) j ↔ z = route s p (closed s.1) j :=
      swapXZ.injective.eq_iff (a := z) (b := route s p (closed s.1) j)
    simp only [ket,e]

local instance logicalEq : DecidableEq (Tag × Payload) := inferInstance

theorem amplified (F : Type) [Fintype F] [DecidableEq F] :
    (((1 : Op F) ⊗ₖ V))ᴴ * ((1 : Op F) ⊗ₖ V) = 1 := by
  rw [conjTranspose_kronecker, ← mul_kronecker_mul, joint_isometry,
    conjTranspose_one, one_mul, one_kronecker_one]

/-- Removing padding from the §17.6 event register loses no amplitude. -/
theorem used_rows {q : ℝ} (h₀ : 0 ≤ q) (h₁ : q ≤ 1) (loc : Holder)
    (z : Target) (x : Source) (h : U h₀ h₁ loc z x ≠ 0) : z = path z.1 z.2.1 := by
  rcases z with ⟨y,p,t,w⟩
  rcases x with ⟨g,d⟩
  unfold U assembled Marked.lift tableEvents at h
  rw [spectator_entry] at h
  simp only [Finset.mem_univ,true_and,kernel] at h
  split at h
  · rename_i he
    obtain ⟨ht,hw,_⟩ := he
    subst g
    subst y
    have hn : weight q t w ≠ 0 := by
      intro hz
      simp [hz] at h
    simp [path,predecessor q t w hn]
  · contradiction

end
end QBDMathlib.Ch17.Relay
```

**Verification Summary:**

Across every realized transition, boundary decoding on the side holding the relay recovers the reference-entangled relay block weighted by the transition probability, with access moving across the cut whenever the closure state changes and total $Y$-side access mass evolving as $1$, $1 - q$, and $1 - q + q^2$. This result certifies ideal, noiseless recovery of unnormalized weighted blocks rather than perturbed channels. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Sectorwise Transfer of Logical Access** <Ref id="17.7.2" label="§17.7.2" />.

---

### 17.7.Z Implications and Synthesis {#17.7.Z}

:::note[**Sectorwise Transfer of Logical Access and Its Scope**]
:::

With one fixed tagged encoder on both cuts $XY\mid ZW$ and $ZY\mid XW$, the boundary region holding the active relay port recovers the exact unnormalized reference-and-relay block weighted by the branch transition probability (**Sectorwise Transfer of Logical Access** <Ref id="17.7.2" label="§17.7.2" />). Simultaneously, the complementary region sees no dependence on the unknown relay qubit once the anchors are fixed (**Complementary Independence** <Ref id="17.7.8" label="§17.7.8" />). Conditional on the stated reversible transport and protected re-encoding, a realized deletion moves recoverability of $Q$ from the $Y$ side to the $W$ side, gap restoration reverses that transfer, and retention preserves it.

Separating disjoint complementary recovery from shared access keeps the operational accounting exact. Across the four regions $XY, YZ, ZW, WX$, the $Y$-side regions $XY$ and $YZ$ share the holder at closure, giving successive $Y$-side success masses $1$, $1 - q$ and $1 - q + q^2$ across ticks zero, one and two, whereas disjoint complements $XY$ and $ZW$ never recover $Q$ simultaneously on any branch. Orthogonal tag ranges assemble the routing branches into a single global isometry (**Tagged Isometry** <Ref id="17.7.4" label="§17.7.4" />). Within each cut, the extra data port fits cleanly into the spare lane of the larger bundle (**Port Capacity** <Ref id="17.7.5" label="§17.7.5" />).

Flagged sectorwise success must be distinguished from unconditioned recovery. Because the visible graph tag is copied to both sides, an observer on $Y$ or $W$ knows on each realized branch whether the relay port arrived on that side; averaging over the flags gives success probabilities $1 - q$ on $Y$ and $q$ on $W$ at tick one. The explicit two-pass schedule uses additional control traffic. A strictly forward-only link from $Y$ to $U$ cannot return the relay to $Y_3$ on restoration.

Exact recovery assumes that the physical state stays completely inside the encoded subspace with flawless label dynamics. When noise leaks probability mass outside the code support or perturbs the conditional label weights, how tightly can we bound the resulting trace-norm error of the decoded reference-and-data state?

---

## 17.8 Recovery in the Presence of Leakage {#17.8}

A decoder can recover every state in its code exactly and still report the wrong logical state if noise changes the sector weights before decoding. In any noisy finite-dimensional setting, a physical state $\sigma$ can leak mass $\varepsilon = 1 - \operatorname{Tr}(P\sigma P)$ outside the code subspace while its projected piece $\tau = P\sigma P$ also differs from the ideal encoded target $\sigma_0$ by a projected discrepancy $\delta = \lVert\mathcal D(\tau) - \mathcal D(\sigma_0)\rVert_1$. How large can the full trace-norm decoded error $\lVert\mathcal D(\sigma) - \mathcal D(\sigma_0)\rVert_1$ become across all finite references, and when does the leakage penalty scale linearly in $\varepsilon$ instead of as a square root?

Confusing general channel stability with block-structured decoder stability leads to wrong error estimates. For an arbitrary positive trace-preserving channel $\mathcal D$, coherent cross-terms between the code subspace and its orthogonal complement can survive decoding, forcing a purification estimate whose leakage cost grows like $\sqrt{4\varepsilon - 3\varepsilon^2}$. By contrast, when $\mathcal D$ recovers a finite observable algebra $\mathcal A$ exactly on the code and maps every physical input into block-diagonal outputs in $\iota(\mathcal A)$, those cross-terms vanish identically and cannot interfere with the code block.

We prove both bounds on the same finite-dimensional footing, retaining an arbitrary reference $F$ throughout. Under positive trace-preserving decoding, the full decoded trace-norm error is at most $\min\{2, \sqrt{4\varepsilon - 3\varepsilon^2} + \delta\}$; under the exact block-recovery and all-input block-output hypotheses, the sharper linear bound $\min\{2, \varepsilon + \delta\}$ holds. With zero leakage, a Pauli flip can still give error $2$, or $2\,p$ when confined to a flagged branch of probability $p$. Decoded closeness alone leaves the entropy of discarded degrees of freedom undetermined.

---

### 17.8.1 Definition: Leakage and Decoding {#17.8.1}

:::tip[**Leakage and Decoding via Projection onto the Code**]
:::

**Leakage and decoding** are measured relative to an output code and a fixed map that includes erasure and recovery. Let $V$ be the encoding isometry, $P=P_{\mathrm{code}}=VV^\dagger$ its image projector, $\sigma$ the actual physical density and $\sigma_0$ the ideal density with $P\sigma_0P=\sigma_0$. All maps and projectors carry the identity on any reference $F$. The projected state and leakage are

$$
\tau=P\sigma P,\qquad \varepsilon=1-\operatorname{Tr}\tau .
$$

The projection retains its original mass, including when that mass is zero. For a positive trace-preserving linear map $\mathcal D$ on the joint system, define the projected discrepancy $\delta$ and the decoded error $e_{\mathrm{dec}}$ using the full trace norm,

$$
\begin{aligned}
\delta&=\lVert\mathcal D(\tau)-\mathcal D(\sigma_0)\rVert_1,\\
e_{\mathrm{dec}}&=\lVert\mathcal D(\sigma)-\mathcal D(\sigma_0)\rVert_1,\qquad
\lVert X\rVert_1=\operatorname{Tr}\sqrt{X^\dagger X}.
\end{aligned}
$$

The block hypothesis specifies a common observable algebra $\mathcal A$ with unital star representations $\pi$ on the logical space and $\iota$ on the decoded space. Every output $\mathcal D(X)$ lies in $\iota(\mathcal A)$. For $a\in\mathcal A$, the pullback $B_a$ and exact restriction to the code satisfy

$$
\begin{aligned}
\operatorname{Tr}(B_a X)&=\operatorname{Tr}(\iota(a)\mathcal D(X)),\\
\operatorname{Tr}(\iota(a)\mathcal D(V Y V^\dagger))&=\operatorname{Tr}(\pi(a)Y)
\end{aligned}
$$

for all physical $X$ and logical $Y$. Every unitary $u\in\mathcal A$ has $B_u^\dagger B_u\le I$ and $B_u B_u^\dagger\le I$. In the sector decoder the output algebra is block diagonal. The relay code includes both permanent Bell pairs and treats the gap qubit on $W_2$ as logical data.

**Lean 4 (`QBDMathlib.Ch17.DecodedErrorDefs`):**

```lean
def tr (X : Op H) := X.trace.re

def State (X : Op H) : Prop := X.PosSemidef ∧ X.trace = 1

structure Projection (P : Op H) : Prop where
  herm : Pᴴ = P
  idem : P * P = P

def cut (P X : Op H) := P * X * P
def leak (P X : Op H) := 1 - tr (cut P X)

def tn (X : Op H) : ℝ := by
  classical
  exact if h : X.IsHermitian then ∑ i, |h.eigenvalues i| else 0

structure PTP (D : Op H →ₗ[ℂ] Op K) : Prop where
  pos : ∀ X, X.PosSemidef → (D X).PosSemidef
  tp : ∀ X, (D X).trace = X.trace

def delta (D : Op H →ₗ[ℂ] Op K) (P X Y : Op H) :=
  tn (D (cut P X) - D Y)
```

**Lean 4 (`QBDMathlib.Ch17.L17_8_3_Compression`):**

```lean
structure Restriction {A : Type} [CStarAlgebra A]
    (D : Op H →ₗ[ℂ] Op K) (V : Matrix H L ℂ)
    (out : A →⋆ₐ[ℂ] Op K) (rep : A →⋆ₐ[ℂ] Op L)
    (pull : A →ₗ[ℂ] Op H) : Prop where
  adj : ∀ a X, (pull a * X).trace = (out a * D X).trace
  exactOn : ∀ a Y, (out a * D (V * Y * Vᴴ)).trace = (rep a * Y).trace
```

**Lean 4 (`QBDMathlib.Ch17.L17_8_5_CrossTerms`):**

```lean
structure Block {A : Type} [CStarAlgebra A]
    (D : Op H →ₗ[ℂ] Op K) (V : Matrix H L ℂ)
    (out : A →⋆ₐ[ℂ] Op K) (rep : A →⋆ₐ[ℂ] Op L)
    (pull : A →ₗ[ℂ] Op H) : Prop extends Restriction D V out rep pull where
  iso : Vᴴ * V = 1
  bound : ∀ u ∈ unitary A, (1-(pull u)ᴴ*pull u).PosSemidef ∧
    (1-pull u*(pull u)ᴴ).PosSemidef
  blocks : ∀ X, ∃ a, D X = out a
```

### 17.8.1.1 Commentary: Scope of Leakage and Decoding {#17.8.1.1}

:::info[**Physical Meaning of Leakage and Decoding through Projection onto the Code**]
:::

Leakage and decoding separate two distinct error mechanisms when an imperfect physical state $\sigma$ is compared against an ideal encoded target $\sigma_0 = P \sigma_0 P$ under a fixed erasure-and-recovery channel $\mathcal D$. Projecting onto the code image $P = V V^\dagger$ without renormalization produces the subnormalized operator $\tau = P \sigma P$, whose missing trace $\varepsilon = 1 - \operatorname{Tr}\tau$ measures population leaked outside the codespace, while $\delta = \lVert \mathcal D(\tau) - \mathcal D(\sigma_0)\rVert_1$ compares the decoded projection with the decoded target. This discrepancy includes the missing trace even when the normalized projected state agrees with the target.

Introducing the observable algebra $\mathcal A$ with unital $\ast$-representations $\pi$ and $\iota$ separates generic trace-preserving decoding from exact algebraic block recovery. Any positive trace-preserving decoder obeys a universal square-root leakage bound across all joint inputs, whereas exact recovery of $\mathcal A$ with outputs in the represented algebra and contractive unitary pullbacks $B_u$ eliminates code-to-complement interference and tightens the leakage penalty from order $\sqrt{\varepsilon}$ to linear order $\varepsilon$ on every physical density operator.

---

### 17.8.2 Theorem: Decoded Error Bound {#17.8.2}

:::info[**Decoded Trace-Norm Bounds via Projection and Exact Block Recovery**]
:::

Let $P$ be an orthogonal projection on a finite-dimensional physical space, $\sigma$ and $\sigma_0$ arbitrary input and target densities, and $\mathcal D$ a positive trace-preserving linear map on the joint system including any finite reference, with $\tau=P\sigma P$, $\varepsilon=1-\operatorname{Tr}\tau$ and $\delta=\lVert\mathcal D(\tau)-\mathcal D(\sigma_0)\rVert_1$ (**Leakage and Decoding** <Ref id="17.8.1" label="§17.8.1" />).

Then the full trace-norm error satisfies

$$
e_{\mathrm{dec}}=\lVert\mathcal D(\sigma)-\mathcal D(\sigma_0)\rVert_1
\le\min\{2,\sqrt{4\varepsilon-3\varepsilon^2}+\delta\}.
$$

Moreover, for unital star representations $\pi,\iota$ of a common finite-dimensional observable algebra $\mathcal A$, the sharper bound $e_{\mathrm{dec}}\le\min\{2,\varepsilon+\delta\}$ holds if $P$ projects onto the range of a linear map $V$ from the logical space, every output lies in $\iota(\mathcal A)$ and for every $a\in\mathcal A$ and logical operator $Y$,

$$
\operatorname{Tr}[\iota(a)\mathcal D(V Y V^\dagger)]
=\operatorname{Tr}[\pi(a)Y].
$$

### 17.8.2.1 Commentary: Argument Outline {#17.8.2.1}

:::tip[**Structure of the Decoded Error Bound Argument via Block Positivity and Trace Contraction**]
:::

The proof proceeds by partition, bounding the effect of projection by trace contraction and then using exact recovery on the code and the output range condition to eliminate interference between the code and its complement.

```text
• 17.8.2 Theorem Decoded Error Bound  [by partition]
│
├── 17.8.3 Lemma: Compressed Adjoint
│   ├── 17.8.3.1 Proof: Compressed Adjoint
│   ├── 17.8.3.2 Validation: Lean 4 and Mathlib
│   └── 17.8.3.3 Commentary: Logical Action of the Adjoint
│
├── 17.8.4 Lemma: Off-Diagonal Cancellation
│   ├── 17.8.4.1 Proof: Off-Diagonal Cancellation
│   ├── 17.8.4.2 Validation: Lean 4 and Mathlib
│   └── 17.8.4.3 Commentary: Rigidity of a Unitary Compression
│
├── 17.8.5 Lemma: Cross-Term Removal
│   ├── 17.8.5.1 Proof: Cross-Term Removal
│   ├── 17.8.5.2 Validation: Lean 4 and Mathlib
│   └── 17.8.5.3 Commentary: Loss of Cross Terms
│
├── 17.8.6 Lemma: Positive Decoded Difference
│   ├── 17.8.6.1 Proof: Positive Decoded Difference
│   ├── 17.8.6.2 Validation: Lean 4 and Mathlib
│   └── 17.8.6.3 Commentary: Origin of the Linear Bound
│
├── 17.8.7 Lemma: Purification Distance
│   ├── 17.8.7.1 Proof: Purification Distance
│   ├── 17.8.7.2 Validation: Lean 4 and Mathlib
│   └── 17.8.7.3 Commentary: Normalization after Projection
│
├── 17.8.8 Lemma: Distance Contraction
│   ├── 17.8.8.1 Proof: Distance Contraction
│   ├── 17.8.8.2 Validation: Lean 4 and Mathlib
│   └── 17.8.8.3 Commentary: Scope of Trace Contraction
│
└── 17.8.9 Proof: Decoded Error Bound
    ├── 17.8.9.1 Example: Rare Labels and Logical Errors
    └── 17.8.9.2 Validation: Lean 4 and Mathlib
```

---

### 17.8.3 Lemma: Compressed Adjoint {#17.8.3}

:::info[**Logical Compression from Exact Observable Recovery**]
:::

Let $V:L\to H$ be linear between finite-dimensional complex Hilbert spaces, let $\pi,\iota$ be unital $\ast$-representations of a unital $C^\ast$-algebra $\mathcal A$ on $L$ and a finite-dimensional decoded space $K$, and suppose the complex-linear maps $\mathcal D$ from physical to decoded operators and $a\mapsto B_a$ from $\mathcal A$ to physical operators satisfy

$$
\begin{aligned}
\operatorname{Tr}(B_a X)&=\operatorname{Tr}(\iota(a)\mathcal D(X)),\\
\operatorname{Tr}(\iota(a)\mathcal D(V Y V^\dagger))&=\operatorname{Tr}(\pi(a)Y)
\end{aligned}
\qquad(a\in\mathcal A,\ X\in\mathcal B(H),\ Y\in\mathcal B(L)).
$$

Then the compression is $V^\dagger B_a V=\pi(a)$ for every $a\in\mathcal A$.

### 17.8.3.1 Proof: Compressed Adjoint {#17.8.3.1}

:::tip[**Compression Identity by Trace Pairing with Encoded Matrix Units**]
:::

**I. Testing the Pullback on Encoded Operators**

Fix $a$ and an arbitrary logical operator $Y$. The pullback pairs $B_a$ with physical inputs by the trace (**Leakage and Decoding** <Ref id="17.8.1" label="§17.8.1" />). At $X=V Y V^\dagger$ this yields

$$
\operatorname{Tr}_H(B_a V Y V^\dagger)
=\operatorname{Tr}_K(\iota(a)\mathcal D(V Y V^\dagger)).
$$

The trace subscripts here specify the space over which the full trace is taken.

**II. Return to the Logical Space**

Write $M=B_a VY:L\to H$. Summing its entries against $V^\dagger$ and exchanging the two finite sums yields

$$
\begin{aligned}
\operatorname{Tr}_H(MV^\dagger)
&=\sum_{\alpha,i} M_{\alpha i}\overline{V_{\alpha i}}
=\sum_{i,\alpha}\overline{V_{\alpha i}}M_{\alpha i}\\
&=\operatorname{Tr}_L(V^\dagger M)
=\operatorname{Tr}_L(V^\dagger B_a VY).
\end{aligned}
$$

Exact restriction identifies the decoded trace in part I with $\operatorname{Tr}_L(\pi(a)Y)$ (**Leakage and Decoding** <Ref id="17.8.1" label="§17.8.1" />). Thus $Z=V^\dagger B_a V-\pi(a)$ satisfies $\operatorname{Tr}_L(ZY)=0$ for every $Y$.

**III. Entrywise Determination**

For logical basis indices $i,j$ take $Y=\lvert j\rangle\langle i\rvert$. Then

$$
0=\operatorname{Tr}_L(ZY)=\sum_{k,l}Z_{kl}\delta_{lj}\delta_{ik}=Z_{ij}.
$$

Every entry vanishes, proving $V^\dagger B_a V=\pi(a)$. The two trace identities suffice without any isometry or contraction assumption.

Q.E.D.

### 17.8.3.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.8.3.2}

:::note[**Lean 4 Encoding of Compressed Adjoint via Trace Duality**]
:::

Type-theoretic certification of the compressed pullback identity $V^\dagger B_a V = \pi(a)$ established in **Compressed Adjoint** <Ref id="17.8.3" label="§17.8.3" /> proceeds via the following verification strategy:

1.  **Model:** The finite-dimensional operator spaces, encoding matrix $V$, observable $C^*$-algebra $\mathcal A$ with unital star representations $\iota$ and $\pi$, and trace-dual pullback restriction structure from **Leakage and Decoding** <Ref id="17.8.1" label="§17.8.1" />.
2.  **Certified Claims:** The certified module defines the restriction predicate coupling trace duality of the pullback with exact Schrödinger-picture recovery on the code image, and proves the exact matrix compression identity $V^\dagger B_a V = \pi(a)$ for every observable $a \in \mathcal A$ in **Compressed Adjoint** <Ref id="17.8.3" label="§17.8.3" />.
3.  **Scope Boundary:** The exported theorem takes finite index types $H, K, L$ with decidable equality on $K$ and $L$ (decidable equality on $H$ is omitted), an arbitrary $C^*$-algebra $A$, and any linear maps and matrix $V$ satisfying the two trace-pairing axioms; it does not assume $V^\dagger V = I$, positivity, or trace preservation of the decoder. Contraction bounds, off-diagonal cancellation, and trace-norm error estimates lie outside this purely algebraic duality certificate.

```lean
module
public import QBDMathlib.Ch17.DecodedErrorDefs

@[expose] public section
noncomputable section
namespace QBDMathlib.Ch17.Decoded
open Matrix
open scoped ComplexOrder MatrixOrder

variable {H K L : Type} [Fintype H] [Fintype K] [Fintype L]
  [DecidableEq H] [DecidableEq K] [DecidableEq L]

/-- A is the observable algebra, e.g. Π l, Op (F × data l).
out is its block inclusion, rep acts on logical space with discarded multiplicities.
Exactness is tested in the Schrödinger picture on arbitrary logical operators. -/
structure Restriction {A : Type} [CStarAlgebra A]
    (D : Op H →ₗ[ℂ] Op K) (V : Matrix H L ℂ)
    (out : A →⋆ₐ[ℂ] Op K) (rep : A →⋆ₐ[ℂ] Op L)
    (pull : A →ₗ[ℂ] Op H) : Prop where
  adj : ∀ a X, (pull a * X).trace = (out a * D X).trace
  exactOn : ∀ a Y, (out a * D (V * Y * Vᴴ)).trace = (rep a * Y).trace

omit [DecidableEq H] in
theorem compression {A : Type} [CStarAlgebra A]
    {D : Op H →ₗ[ℂ] Op K} {V : Matrix H L ℂ}
    {out : A →⋆ₐ[ℂ] Op K} {rep : A →⋆ₐ[ℂ] Op L}
    {pull : A →ₗ[ℂ] Op H} (r : Restriction D V out rep pull) (a : A) :
    Vᴴ * pull a * V = rep a := by
  apply ext_iff_trace_mul_right.mpr
  intro Y
  rw [← r.exactOn, ← r.adj, ← Matrix.mul_assoc (pull a) _ Vᴴ, trace_mul_comm _ Vᴴ]
  simp only [Matrix.mul_assoc]

end QBDMathlib.Ch17.Decoded
```

**Verification Summary:**

Restricting the trace-dual pullback of any block observable to the code subspace via $V^\dagger (\cdot) V$ reproduces its exact logical representation $\pi(a)$. This identity captures only the code-subspace compression and does not constrain off-diagonal couplings between the code and its orthogonal complement. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Compressed Adjoint** <Ref id="17.8.3" label="§17.8.3" />.

### 17.8.3.3 Commentary: Logical Action of the Adjoint {#17.8.3.3}

:::info[**Observable Representation Restricted to the Code**]
:::

Pairing the Heisenberg duality relation $\operatorname{Tr}(B_a X) = \operatorname{Tr}(\iota(a)\mathcal D(X))$ with exact code recovery $\operatorname{Tr}(\iota(a)\mathcal D(V Y V^\dagger)) = \operatorname{Tr}(\pi(a) Y)$ across all logical operators $Y$ pins the compressed physical pullback $V^\dagger B_a V$ strictly to $\pi(a)$ for every algebra element $a \in \mathcal A$. Measuring a decoded observable $\iota(a)$ after the recovery channel acts therefore reproduces the exact logical observable $\pi(a)$ on every encoded input state.

Restricting the adjoint pullback to the code subspace determines only the in-code block $P B_a P$ of the physical operator, leaving its off-diagonal blocks connecting the code to its orthogonal complement still open at this stage. Exact representation on the code is thus the necessary first half of the rigidity argument; ruling out off-diagonal leakage couplings requires combining this compression identity with contractivity of the physical pullback $B_u$ on all unitary elements belonging to the observable algebra $\mathcal A$.

---

### 17.8.4 Lemma: Off-Diagonal Cancellation {#17.8.4}

:::info[**Reduction of the Code Subspace by a Contraction with Unitary Compression**]
:::

Let $V:L\to H$ be a finite-dimensional isometry and let $X$ on $H$ satisfy $X^\dagger X\le I_H$ and $XX^\dagger\le I_H$ with unitary compression $U=V^\dagger X V$. Then the range of $V$ is reducing for $X$,

$$
XP=PX,\qquad P=VV^\dagger .
$$

### 17.8.4.1 Proof: Off-Diagonal Cancellation {#17.8.4.1}

:::tip[**Vanishing Intertwining Defects by Norm Saturation for Both Adjoints**]
:::

**I. Origin of the Two Bounds**

In the decoder setting the two bounds are hypotheses on pullbacks of unitaries (**Leakage and Decoding** <Ref id="17.8.1" label="§17.8.1" />). The compression identity supplies the logical operator in that application (**Compressed Adjoint** <Ref id="17.8.3" label="§17.8.3" />). A separate way to obtain the bounds is an isometric dilation. Indeed, suppose $X=W^\dagger T W$ with $W^\dagger W=I_H$ and $T^\dagger T=I$ on the larger space. Put $Q=I-WW^\dagger$. Then $Q^\dagger=Q$ and $Q^2=I-2WW^\dagger+W(W^\dagger W)W^\dagger=Q$. Hence

$$
\begin{aligned}
(Q T W)^\dagger(Q T W)
&=W^\dagger T^\dagger(I-WW^\dagger)T W\\
&=W^\dagger T^\dagger T W-(W^\dagger T W)^\dagger(W^\dagger T W)
=I_H-X^\dagger X\succeq0 .
\end{aligned}
$$

If $T$ is unitary, the same calculation with $T^\dagger$ uses $TT^\dagger=I$ and yields $I_H-XX^\dagger\succeq0$. The following argument starts directly from the bounds.

**II. Intertwining from One Bound**

Set $E=XV-VU$. Taking the adjoint of the compression yields $V^\dagger X^\dagger V=U^\dagger$. Direct expansion yields

$$
\begin{aligned}
E^\dagger E
&=V^\dagger X^\dagger X V-(V^\dagger X^\dagger V)U
-U^\dagger(V^\dagger X V)+U^\dagger(V^\dagger V)U\\
&=V^\dagger X^\dagger X V-U^\dagger U-U^\dagger U+U^\dagger U\\
&=V^\dagger X^\dagger X V-I_L
=-V^\dagger(I_H-X^\dagger X)V .
\end{aligned}
$$

For every $v\in L$, the left quadratic form is $\lVert Ev\rVert^2\ge0$ and the right one is nonpositive. Thus $Ev=0$ for every $v$, so $XV=VU$. This step uses only $X^\dagger X\le I_H$ and $U^\dagger U=I_L$ in addition to the isometry and compression identities.

**III. Adjoint Intertwining and Reduction**

For $X^\dagger$ the required bound is $XX^\dagger\le I_H$, and its compression $U^\dagger$ satisfies $(U^\dagger)^\dagger U^\dagger=UU^\dagger=I_L$. Part II therefore yields

$$
X^\dagger V=VU^\dagger
\quad\Longrightarrow\quad V^\dagger X=UV^\dagger .
$$

Combining the two intertwining identities yields

$$
XP=(XV)V^\dagger=VU V^\dagger=V(V^\dagger X)=PX .
$$

Since $P^2=P$, both $PX(I-P)$ and $(I-P)XP$ vanish.

Q.E.D.

### 17.8.4.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.8.4.2}

:::note[**Lean 4 Encoding of Off-Diagonal Cancellation via Unitary Compression Rigidity**]
:::

Type-theoretic certification of the commutation with the code projector $P = V V^\dagger$ for contractions compressing to unitaries established in **Off-Diagonal Cancellation** <Ref id="17.8.4" label="§17.8.4" /> proceeds via the following verification strategy:

1.  **Model:** Finite-dimensional complex matrix algebras, isometric encodings $V$ with $V^\dagger V = I$, and positive-semidefinite contraction inequalities from **Leakage and Decoding** <Ref id="17.8.1" label="§17.8.1" />.
2.  **Certified Claims:** The certified module proves the one-sided intertwining identity $X V = V U$ from left contraction and left-isometric compression, deduces full commutation $X (V V^\dagger) = (V V^\dagger) X$ under two-sided contraction and unitary compression, and verifies both contraction inequalities for any isometric dilation $W^\dagger U W$ in **Off-Diagonal Cancellation** <Ref id="17.8.4" label="§17.8.4" />.
3.  **Scope Boundary:** All exported theorems are quantified over finite decidable index types $H$ and $L$, an isometry $V$, and concrete matrix operators $X$ and $U$. Intertwining requires only $I - X^\dagger X \ge 0$ and $U^\dagger U = I$, whereas full projector commutation invokes both $I - X^\dagger X \ge 0$ and $I - X X^\dagger \ge 0$ together with unitarity of $U$; extension from single unitaries to a $C^*$-algebra of block observables is carried out in **Cross-Term Removal** <Ref id="17.8.5" label="§17.8.5" />.

```lean
module
public import QBDMathlib.Ch17.DecodedErrorDefs

@[expose] public section
noncomputable section
namespace QBDMathlib.Ch17.Decoded
open Matrix
open scoped ComplexOrder MatrixOrder

variable {H K L : Type} [Fintype H] [Fintype K] [Fintype L]
  [DecidableEq H] [DecidableEq K] [DecidableEq L]

lemma intertwine (V : Matrix H L ℂ) (iso : Vᴴ * V = 1) (X : Op H)
    (bound : (1-Xᴴ*X).PosSemidef) (U : Op L) (u : Uᴴ * U = 1)
    (eq : Vᴴ * X * V = U) : X * V = V * U := by
  have adj := congrArg Matrix.conjTranspose eq
  simp only [conjTranspose_mul, conjTranspose_conjTranspose, ← Matrix.mul_assoc] at adj
  have z : (X*V - V*U)ᴴ * (X*V - V*U) = -(Vᴴ * (1-Xᴴ*X) * V) := by
    rw [conjTranspose_sub, conjTranspose_mul, conjTranspose_mul, Matrix.sub_mul,
      Matrix.mul_sub, Matrix.mul_sub,
      ← Matrix.mul_assoc (Vᴴ * Xᴴ) V U, adj, u,
      Matrix.mul_assoc Uᴴ Vᴴ, ← Matrix.mul_assoc Vᴴ X V, eq, u,
      Matrix.mul_assoc Uᴴ Vᴴ, ← Matrix.mul_assoc Vᴴ V U, iso, one_mul, u]
    simp only [Matrix.mul_sub, Matrix.sub_mul, Matrix.one_mul, iso, Matrix.mul_assoc]
    abel
  apply sub_eq_zero.mp
  apply trace_conjTranspose_mul_self_eq_zero_iff.mp
  apply le_antisymm
  · rw [z, trace_neg]
    exact neg_nonpos.mpr (bound.conjTranspose_mul_mul_same V).trace_nonneg
  · exact (posSemidef_conjTranspose_mul_self _).trace_nonneg

theorem rigidity (V : Matrix H L ℂ) (iso : Vᴴ * V = 1) (X : Op H)
    (b : (1-Xᴴ*X).PosSemidef) (c : (1-X*Xᴴ).PosSemidef)
    (U : Op L) (u : U ∈ unitary (Op L)) (eq : Vᴴ * X * V = U) :
    X * (V * Vᴴ) = (V * Vᴴ) * X := by
  have a := intertwine V iso X b U u.1 eq
  have adj := congrArg Matrix.conjTranspose eq
  simp only [conjTranspose_mul, conjTranspose_conjTranspose, ← Matrix.mul_assoc] at adj
  have d := congrArg Matrix.conjTranspose (intertwine V iso Xᴴ
    (by simpa using c) Uᴴ (by rw [conjTranspose_conjTranspose]; exact u.2) adj)
  simp only [conjTranspose_mul, conjTranspose_conjTranspose] at d
  rw [← Matrix.mul_assoc, a, Matrix.mul_assoc, Matrix.mul_assoc, d]

/-- One side of the Schwarz bound from the decoder's isometric dilation. -/
lemma dilation_bound (W : Matrix L H ℂ) (iso : Wᴴ * W = 1)
    (U : Op L) (u : Uᴴ * U = 1) :
    (1 - (Wᴴ * U * W)ᴴ * (Wᴴ * U * W)).PosSemidef := by
  let Q := 1 - W * Wᴴ
  have q : Projection Q := by
    apply complement
    exact ⟨by simp, by rw [Matrix.mul_assoc, ← Matrix.mul_assoc Wᴴ, iso, Matrix.one_mul]⟩
  have pos : Q.PosSemidef := by
    simpa only [q.herm, q.idem] using posSemidef_conjTranspose_mul_self Q
  have a := pos.conjTranspose_mul_mul_same (U * W)
  have b : (U * W)ᴴ * (U * W) = 1 := by
    rw [conjTranspose_mul, Matrix.mul_assoc, ← Matrix.mul_assoc Uᴴ, u, Matrix.one_mul, iso]
  unfold Q at a
  rw [Matrix.mul_sub, Matrix.mul_one, Matrix.sub_mul, b] at a
  simp only [conjTranspose_mul, conjTranspose_conjTranspose, Matrix.mul_assoc] at a ⊢
  exact a

lemma dilation_bounds (W : Matrix L H ℂ) (iso : Wᴴ * W = 1)
    (U : Op L) (u : U ∈ unitary (Op L)) :
    (1 - (Wᴴ * U * W)ᴴ * (Wᴴ * U * W)).PosSemidef ∧
    (1 - (Wᴴ * U * W) * (Wᴴ * U * W)ᴴ).PosSemidef := by
  refine ⟨dilation_bound W iso U u.1, ?_⟩
  have a := dilation_bound W iso Uᴴ (by rw [conjTranspose_conjTranspose]; exact u.2)
  simpa only [conjTranspose_mul, conjTranspose_conjTranspose, Matrix.mul_assoc] using a

end QBDMathlib.Ch17.Decoded
```

**Verification Summary:**

Any two-sided matrix contraction whose compression to an isometric subspace is unitary must leave that subspace and its orthogonal complement invariant, forcing all off-diagonal blocks relative to $V V^\dagger$ to vanish. This rigidity theorem governs individual matrix operators and does not itself verify that a given decoder's pullbacks satisfy the contraction inequalities. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Off-Diagonal Cancellation** <Ref id="17.8.4" label="§17.8.4" />.

### 17.8.4.3 Commentary: Rigidity of a Unitary Compression {#17.8.4.3}

:::info[**Saturation of the Contraction Bound on the Code**]
:::

When a physical contraction $X$ satisfying $X^\dagger X \le I_H$ and $X X^\dagger \le I_H$ compresses to an exact unitary operator $U = V^\dagger X V$ on the code image $P = V V^\dagger$, every unit vector inside the code already saturates the norm inequality $\lVert X v\rVert \le \lVert v\rVert$ within the code subspace itself. Because the in-code component already accounts for the full norm, zero norm budget remains for $X v$ to acquire any component in the orthogonal complement $(I - P)H$, forcing $(I - P) X P$ to vanish identically.

Applying the exact same norm-saturation argument to the adjoint contraction $X^\dagger$ forces the opposite off-diagonal block $P X (I - P) = 0$ as well, proving the commutation identity $X P = P X$. Physically, an operator that cannot amplify norms anywhere in the Hilbert space and acts unitarily on a subspace is rigidly forbidden from coupling that subspace to its orthogonal complement, making the code image an invariant reducing subspace.

---

### 17.8.5 Lemma: Cross-Term Removal {#17.8.5}

:::info[**Annihilation of Both Cross Terms by the Decoder**]
:::

Let $V:L\to H$ be an isometry, $P=VV^\dagger$, and let a linear decoder $\mathcal D$ between finite matrix spaces have range in $\iota(\mathcal A)$, where $\iota,\pi$ are unital $\ast$-representations of a unital $C^\ast$-algebra $\mathcal A$ on the decoded and logical spaces and the linear pullback $a\mapsto B_a$ satisfies

$$
\begin{aligned}
\operatorname{Tr}(B_a X)&=\operatorname{Tr}(\iota(a)\mathcal D(X)),\\
\operatorname{Tr}(\iota(a)\mathcal D(V Y V^\dagger))&=\operatorname{Tr}(\pi(a)Y)
\end{aligned}
$$

for every $a\in\mathcal A$ and all physical $X$ and logical $Y$, with $B_u^\dagger B_u\le I$ and $B_u B_u^\dagger\le I$ for every unitary $u\in\mathcal A$. Then the decoded cross terms are zero for every physical operator $X$,

$$
\mathcal D(PX(I-P))=\mathcal D((I-P)XP)=0 .
$$

### 17.8.5.1 Proof: Cross-Term Removal {#17.8.5.1}

:::tip[**Cross-Term Cancellation through Unitary Spanning and Trace Tests in the Output Algebra**]
:::

**I. Reduction for Unitary Observables**

For a unitary $u$ the trace identities imply $V^\dagger B_u V=\pi(u)$ (**Compressed Adjoint** <Ref id="17.8.3" label="§17.8.3" />). Preservation of products, adjoints and the unit yields

$$
\pi(u)^\dagger\pi(u)=\pi(u^\ast u)=I_L,\qquad
\pi(u)\pi(u)^\dagger=\pi(uu^\ast)=I_L .
$$

The two assumed bounds on $B_u$ and this unitary compression imply $B_u P=P B_u$ (**Off-Diagonal Cancellation** <Ref id="17.8.4" label="§17.8.4" />).

**II. Extension by Linearity**

For any self-adjoint $h\in\mathcal A$ put $t=\max(1,\lVert h\rVert)$ and $b=h/t$. Then $-1\le b\le1$. The positive square root $d=(1-b^2)^{1/2}$ commutes with $b$ by continuous functional calculus. Thus $v=b+\mathrm{i}d$ satisfies

$$
v^\ast v=vv^\ast=b^2+d^2=1,\qquad
h=\tfrac t2(v+v^\ast).
$$

Every $a$ is the sum of the self-adjoint part $(a+a^\ast)/2$ and $\mathrm{i}$ times the self-adjoint part $(a-a^\ast)/(2\mathrm{i})$. Applying the preceding decomposition to both expresses $a$ as a complex linear combination of unitaries. Linearity of the pullback therefore yields $B_aP=PB_a$ for every $a$.

**III. Testing the Decoded Commutator**

Put $Z=PX-XP$. For any $a$, trace duality, commutation and cyclicity yield

$$
\begin{aligned}
\operatorname{Tr}(\iota(a)\mathcal D(Z))
&=\operatorname{Tr}(B_a P X)-\operatorname{Tr}(B_a X P)\\
&=\operatorname{Tr}(P B_a X)-\operatorname{Tr}(P B_a X)=0 .
\end{aligned}
$$

The range hypothesis supplies $b_0\in\mathcal A$ with $\mathcal D(Z)=\iota(b_0)$. Taking $a=b_0^\ast$ tests against the adjoint of the output itself,

$$
0=\operatorname{Tr}(\mathcal D(Z)^\dagger\mathcal D(Z))
=\sum_{i,j}|\mathcal D(Z)_{ij}|^2 .
$$

Thus $\mathcal D(Z)=0$, or equivalently $\mathcal D(PX)=\mathcal D(XP)$ for every $X$.

**IV. The Two Orders of the Cross Term**

Write $Q=I-P$. Since $P^2=V(V^\dagger V)V^\dagger=P$, both $QP$ and $PQ$ vanish. Applying the preceding identity to $XQ$ and $QX$ separately yields

$$
\begin{aligned}
\mathcal D(P X Q)&=\mathcal D((XQ)P)=\mathcal D(X(QP))=0,\\
\mathcal D(Q X P)&=\mathcal D(P(QX))=\mathcal D((PQ)X)=0 .
\end{aligned}
$$

This last implication uses only the projection identity, linearity and the equality of the two decoded products.

Q.E.D.

### 17.8.5.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.8.5.2}

:::note[**Lean 4 Encoding of Cross-Term Removal via Unitary Span Commutation**]
:::

Type-theoretic certification of the vanishing of decoded cross terms between the code subspace and its complement established in **Cross-Term Removal** <Ref id="17.8.5" label="§17.8.5" /> proceeds via the following verification strategy:

1.  **Model:** The block-decoder structure from **Leakage and Decoding** <Ref id="17.8.1" label="§17.8.1" />, combining the restriction pairing from **Compressed Adjoint** <Ref id="17.8.3" label="§17.8.3" /> with isometric encoding, unitary pullback contraction, and block-range coverage.
2.  **Certified Claims:** The certified module extends projector commutation from unitaries to every observable in the $C^*$-algebra $\mathcal A$ via the unitary span, proves that the decoder commutes with left and right multiplication by $V V^\dagger$, and deduces that both off-diagonal cross terms $P X (I - P)$ and $(I - P) X P$ map to zero under the decoder for **Cross-Term Removal** <Ref id="17.8.5" label="§17.8.5" />.
3.  **Scope Boundary:** The algebra-wide commutation and sliding theorems take finite decidable index types $H, K, L$, a $C^*$-algebra $A$, and the full block-decoder predicate (including $V^\dagger V = I$, two-sided unitary contraction, and output-range inclusion for all inputs); the final off-diagonal cancellation lemma applies to any linear map $D$ into $\mathrm{Op}(K)$ (omitting finiteness and decidable equality on $K$) and any projection $P$ satisfying the sliding identity. Positivity and trace preservation of $D$ are not invoked here and enter in **Positive Decoded Difference** <Ref id="17.8.6" label="§17.8.6" />.

```lean
module
public import QBDMathlib.Ch17.L17_8_3_Compression
public import QBDMathlib.Ch17.L17_8_4_Rigidity

@[expose] public section
noncomputable section
namespace QBDMathlib.Ch17.Decoded
open Matrix
open scoped ComplexOrder MatrixOrder

variable {H K L : Type} [Fintype H] [Fintype K] [Fintype L]
  [DecidableEq H] [DecidableEq K] [DecidableEq L]

/-- The two inequalities are the unital Schwarz bounds on block unitaries.
The range condition includes the decoder's fallback branch. -/
structure Block {A : Type} [CStarAlgebra A]
    (D : Op H →ₗ[ℂ] Op K) (V : Matrix H L ℂ)
    (out : A →⋆ₐ[ℂ] Op K) (rep : A →⋆ₐ[ℂ] Op L)
    (pull : A →ₗ[ℂ] Op H) : Prop extends Restriction D V out rep pull where
  iso : Vᴴ * V = 1
  bound : ∀ u ∈ unitary A, (1-(pull u)ᴴ*pull u).PosSemidef ∧
    (1-pull u*(pull u)ᴴ).PosSemidef
  blocks : ∀ X, ∃ a, D X = out a

variable {A : Type} [CStarAlgebra A]
    {D : Op H →ₗ[ℂ] Op K} {V : Matrix H L ℂ}
    {out : A →⋆ₐ[ℂ] Op K} {rep : A →⋆ₐ[ℂ] Op L}
    {pull : A →ₗ[ℂ] Op H}

lemma reduces (r : Block D V out rep pull) (a : A) :
    pull a * (V * Vᴴ) = (V * Vᴴ) * pull a := by
  have ha : a ∈ Submodule.span ℂ (unitary A : Set A) := by
    rw [CStarAlgebra.span_unitary]; trivial
  induction ha using Submodule.span_induction with
  | mem u h =>
    apply rigidity V r.iso _ (r.bound u h).1 (r.bound u h).2 (rep u) _
      (compression r.toRestriction u)
    obtain ⟨hu,hv⟩ := (show u ∈ unitary A from h)
    exact ⟨by rw [← map_star, ← map_mul, hu, map_one],
      by rw [← map_star, ← map_mul, hv, map_one]⟩
  | zero => simp
  | add x y _ _ hx hy => rw [map_add, Matrix.add_mul, Matrix.mul_add, hx, hy]
  | smul c x _ hx => rw [map_smul, Matrix.smul_mul, Matrix.mul_smul, hx]

theorem crossTerms (r : Block D V out rep pull) (X : Op H) :
    D (V * Vᴴ * X) = D (X * (V * Vᴴ)) := by
  apply sub_eq_zero.mp
  rw [← map_sub]
  generalize hz : V * Vᴴ * X - X * (V * Vᴴ) = Z
  obtain ⟨a,ha⟩ := r.blocks Z
  apply trace_conjTranspose_mul_self_eq_zero_iff.mp
  calc
    _ = (out (star a) * D Z).trace := by rw [map_star, ha]; rfl
    _ = 0 := by
      rw [← r.adj, ← hz, Matrix.mul_sub, trace_sub, ← Matrix.mul_assoc,
        reduces r, Matrix.mul_assoc, trace_mul_comm (V * Vᴴ), Matrix.mul_assoc, sub_self]

omit [Fintype K] [DecidableEq K] in
lemma offDiagonal {P : Op H} (p : Projection P)
    (slide : ∀ Z, D (P * Z) = D (Z * P)) (X : Op H) :
    D (P * X * (1-P)) = 0 ∧ D ((1-P) * X * P) = 0 := by
  constructor
  · rw [Matrix.mul_sub, Matrix.mul_one, map_sub, ← slide (P*X),
      ← Matrix.mul_assoc, p.idem, sub_self]
  · rw [← slide, ← Matrix.mul_assoc, Matrix.mul_sub, mul_one, p.idem,
      sub_self, Matrix.zero_mul, map_zero]

end QBDMathlib.Ch17.Decoded
```

**Verification Summary:**

Because every observable in the block algebra is a complex linear combination of unitaries whose pullbacks commute with $V V^\dagger$, the decoder annihilates all off-diagonal coherence terms across the boundary of the code subspace. This certificate takes the block-decoder hypotheses as packaged inputs and does not derive contraction from positivity and trace preservation. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Cross-Term Removal** <Ref id="17.8.5" label="§17.8.5" />.

### 17.8.5.3 Commentary: Loss of Cross Terms {#17.8.5.3}

:::info[**Absence of Decoded Interference between the Code and Its Complement**]
:::

Every unitary element $u \in \mathcal A$ has a contractive pullback $B_u$ whose compression $V^\dagger B_u V = \pi(u)$ is unitary on the logical space, so contraction rigidity forces $B_u$ to commute with the code projector $P$. Unitary elements span the algebra, so every decoded observable has zero expectation against the physical cross terms after pullback. Since every decoded output lies in that algebra, vanishing against all its observables forces the decoded cross terms themselves to vanish, giving $\mathcal D(P X (I - P)) = \mathcal D((I - P) X P) = 0$ for every physical operator $X$.

The output range matters here. Agreement on a restricted set of observables alone can leave information in other output degrees of freedom. Under the block hypothesis even a coherent superposition of a code vector and a leaked vector gives the same decoded state as the mixture with the same weights on those two vectors.

---

### 17.8.6 Lemma: Positive Decoded Difference {#17.8.6}

:::info[**Decoded Remainder as a Positive Operator of Trace Equal to Leakage**]
:::

Let $P$ be an orthogonal projection, $\sigma$ a density operator and $\mathcal D$ a positive trace-preserving linear map on the given finite joint input space satisfying $\mathcal D(PZ)=\mathcal D(ZP)$ for every operator $Z$. Then the decoded difference is positive with trace equal to the leakage,

$$
\Delta=\mathcal D(\sigma)-\mathcal D(P\sigma P)\succeq0,
\qquad \operatorname{Tr}\Delta=1-\operatorname{Tr}(P\sigma P).
$$

### 17.8.6.1 Proof: Positive Decoded Difference {#17.8.6.1}

:::tip[**Escaped Trace by Expansion into Projection Blocks**]
:::

**I. Decomposition at the Code Boundary**

For an encoding isometry $V$, the code projection is $P=VV^\dagger$ (**Leakage and Decoding** <Ref id="17.8.1" label="§17.8.1" />). Indeed $(VV^\dagger)^\dagger=VV^\dagger$ and $(VV^\dagger)^2=V(V^\dagger V)V^\dagger=VV^\dagger$. The argument applies to any orthogonal projection. Set $Q=I-P$, so $Q^\dagger=Q$, $Q^2=Q$ and $PQ=QP=0$. Inserting $P+Q$ on both sides yields

$$
\sigma=P\sigma P+P\sigma Q+Q\sigma P+Q\sigma Q .
$$

**II. Positivity after Decoding**

The equality of decoded products is assumed here. The block hypotheses supply it for the observable decoder (**Cross-Term Removal** <Ref id="17.8.5" label="§17.8.5" />). Applied in the two orders it yields

$$
\mathcal D(P\sigma Q)=\mathcal D(\sigma QP)=0,\qquad
\mathcal D(Q\sigma P)=\mathcal D(PQ\sigma)=0 .
$$

By linearity, $\Delta=\mathcal D(Q\sigma Q)$. For each vector $v$,

$$
v^\dagger Q\sigma Qv=(Qv)^\dagger\sigma(Qv)\ge0 .
$$

Positivity of $\mathcal D$ on the joint space now implies $\Delta\succeq0$.

**III. Trace of the Remaining Block**

Trace preservation and cyclicity yield

$$
\begin{aligned}
\operatorname{Tr}\Delta
&=\operatorname{Tr}(Q\sigma Q)=\operatorname{Tr}(\sigma Q^2)\\
&=\operatorname{Tr}\sigma-\operatorname{Tr}(\sigma P)
=1-\operatorname{Tr}(P\sigma P)=\varepsilon ,
\end{aligned}
$$

where the last equality uses the original mass of the projection (**Leakage and Decoding** <Ref id="17.8.1" label="§17.8.1" />). Since every eigenvalue of $\Delta$ is nonnegative, its full trace norm is also $\varepsilon$.

Q.E.D.

### 17.8.6.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.8.6.2}

:::note[**Lean 4 Encoding of Positive Decoded Difference via Escaped-Component Positivity**]
:::

Type-theoretic certification of the positivity and exact leakage trace for the decoded difference $\mathcal D(\sigma) - \mathcal D(P \sigma P)$ established in **Positive Decoded Difference** <Ref id="17.8.6" label="§17.8.6" /> proceeds via the following verification strategy:

1.  **Model:** Hermitian idempotent projections, density states, leakage $\varepsilon = 1 - \operatorname{Tr}(P \sigma P)$, and positive trace-preserving linear maps from **Leakage and Decoding** <Ref id="17.8.1" label="§17.8.1" />.
2.  **Certified Claims:** The certified module verifies that $V V^\dagger$ is a projection for any isometry $V$, rewrites $\mathcal D(\sigma) - \mathcal D(P \sigma P)$ as $\mathcal D((I - P)\sigma(I - P))$ under the projector-sliding identity, and proves both positive semidefiniteness of the difference and equality of its real trace with the leakage $\varepsilon$ for **Positive Decoded Difference** <Ref id="17.8.6" label="§17.8.6" />.
3.  **Scope Boundary:** The image-projection lemma takes finite $H$ and $L$ with decidable equality on $L$ (omitting decidable equality on $H$); the main escape theorem takes finite $H$ and $K$ with decidable equality on $H$ (omitting decidable equality on $K$), a positive trace-preserving map $D$, a projection $P$, a density state $X$, and the sliding identity $D(P Z) = D(Z P)$ as a direct hypothesis. Complete positivity is not required, and combining this positive difference with a second reference state belongs to **Decoded Error Bound** <Ref id="17.8.2" label="§17.8.2" />.

```lean
module
public import QBDMathlib.Ch17.L17_8_5_CrossTerms

@[expose] public section
noncomputable section
namespace QBDMathlib.Ch17.Decoded
open Matrix
open scoped ComplexOrder MatrixOrder

variable {H K L : Type} [Fintype H] [Fintype K] [Fintype L]
  [DecidableEq H] [DecidableEq K] [DecidableEq L]

omit [DecidableEq H] in
lemma imageProjection (V : Matrix H L ℂ) (iso : Vᴴ * V = 1) :
    Projection (V * Vᴴ) :=
  ⟨by simp, by rw [Matrix.mul_assoc, ← Matrix.mul_assoc Vᴴ, iso, Matrix.one_mul]⟩

omit [DecidableEq K] in
theorem escape {D : Op H →ₗ[ℂ] Op K} (d : PTP D) {P X : Op H}
    (p : Projection P) (x : State X) (slide : ∀ Z, D (P * Z) = D (Z * P)) :
    (D X - D (cut P X)).PosSemidef ∧ tr (D X - D (cut P X)) = leak P X := by
  have a : D (cut P X) = D (P * X) := by
    rw [cut, ← slide, ← Matrix.mul_assoc, p.idem]
  have b : D X - D (cut P X) = D (cut (1-P) X) := by
    unfold cut at *
    rw [Matrix.mul_sub, mul_one, Matrix.sub_mul, Matrix.one_mul, Matrix.sub_mul,
      map_sub, map_sub, map_sub, a, ← slide X]
    abel
  rw [b]
  exact ⟨d.pos _ (cut_pos (complement p) x.1), by
    rw [tr, d.tp]; exact escaped_trace p x⟩

end QBDMathlib.Ch17.Decoded
```

**Verification Summary:**

When a positive trace-preserving decoder satisfies the sliding identity $\mathcal D(P Z) = \mathcal D(Z P)$ for all $Z$, subtracting the decoded projected state from the full decoded state leaves the decoded complement $\mathcal D((I - P)\sigma(I - P))$, which is positive semidefinite with trace equal to the leakage $\varepsilon$. This step assumes the sliding identity directly and does not evaluate the full trace norm against an ideal target state. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Positive Decoded Difference** <Ref id="17.8.6" label="§17.8.6" />.

### 17.8.6.3 Commentary: Origin of the Linear Bound {#17.8.6.3}

:::info[**Trace Defect as the Norm of a Positive Decoded Difference**]
:::

Once the decoder satisfies the commutation property $\mathcal D(P Z) = \mathcal D(Z P)$ for every input operator $Z$, both code-to-complement cross terms drop out identically, and the decoded difference $\Delta = \mathcal D(\sigma) - \mathcal D(P \sigma P)$ reduces directly to $\mathcal D((I - P)\sigma(I - P))$. Because the leaked block $(I - P)\sigma(I - P)$ is positive semidefinite for any physical density $\sigma$ and the decoder $\mathcal D$ preserves both positivity and trace, the difference $\Delta$ is itself positive semidefinite with trace equal to the exact leakage $1 - \operatorname{Tr}(P \sigma P) = \varepsilon$.

For any positive semidefinite operator, the full trace norm equals its ordinary trace. With cross terms removed, the distance between the decoded full and projected inputs is therefore exactly $\lVert\mathcal D(\sigma)-\mathcal D(\tau)\rVert_1=\varepsilon$. Comparing with the decoded target requires a further step. The triangle inequality adds the projected discrepancy $\delta$ to give the upper bound $e_{\mathrm{dec}}\le\varepsilon+\delta$. Without cross-term cancellation, the general projection estimate gives a worst-case bound of order $\sqrt{\varepsilon}$ at small leakage.

---

### 17.8.7 Lemma: Purification Distance {#17.8.7}

:::info[**Full Trace Norm of Pure-State Projection Error from the Retained Mass**]
:::

Let $\sigma=\lvert\psi\rangle\langle\psi\rvert$ be a pure state on a finite-dimensional complex Hilbert space, let $P$ be an orthogonal projection and put $\tau=P\sigma P$ and $\varepsilon=1-\operatorname{Tr}\tau$. Then the full trace norm of the difference is

$$
\lVert\sigma-\tau\rVert_1=\sqrt{4\varepsilon-3\varepsilon^2}.
$$

### 17.8.7.1 Proof: Purification Distance {#17.8.7.1}

:::tip[**Trace Norm by Diagonalization on the Span of Both Components**]
:::

**I. Orthogonal Components and Endpoint Cases**

Write $a=P\psi$ and $b=(I-P)\psi$. Then $\langle a,b\rangle=\langle\psi,P(I-P)\psi\rangle=0$ and $\psi=a+b$. The projected operator retains its original mass (**Leakage and Decoding** <Ref id="17.8.1" label="§17.8.1" />), so

$$
\tau=aa^\dagger,\qquad
\lVert a\rVert^2=\operatorname{Tr}\tau=1-\varepsilon,\qquad
\lVert b\rVert^2=1-\lVert a\rVert^2=\varepsilon .
$$

Both squared norms are nonnegative, hence $0\le\varepsilon\le1$. At $\varepsilon=0$ the vector $b$ vanishes and $\tau=\sigma$, so the norm is zero. At $\varepsilon=1$ the vector $a$ vanishes and $\tau=0$, so the norm is $\operatorname{Tr}\sigma=1$. These are the values of the claimed square root at the two endpoints.

**II. Matrix on the Two-Dimensional Support**

Suppose $0<\varepsilon<1$. Both components are nonzero and

$$
e_1=\frac{a}{\sqrt{1-\varepsilon}},\qquad
e_2=\frac{b}{\sqrt{\varepsilon}}
$$

form an orthonormal basis of their span. Expanding the rank-one products yields

$$
\begin{aligned}
D&=\sigma-\tau=(a+b)(a+b)^\dagger-aa^\dagger\\
&=ab^\dagger+ba^\dagger+bb^\dagger .
\end{aligned}
$$

Each term vanishes on the orthogonal complement. Substituting $a=\sqrt{1-\varepsilon}\,e_1$ and $b=\sqrt\varepsilon\,e_2$ yields the restriction

$$
D_2=\begin{pmatrix}
0&\sqrt{\varepsilon(1-\varepsilon)}\\
\sqrt{\varepsilon(1-\varepsilon)}&\varepsilon
\end{pmatrix}.
$$

**III. Opposite Signs and the Full Norm**

The characteristic polynomial and its roots are

$$
\begin{aligned}
\det(\lambda I-D_2)
&=\lambda(\lambda-\varepsilon)-\varepsilon(1-\varepsilon),\\
\lambda_\pm
&=\frac{\varepsilon\pm\sqrt{\varepsilon^2+4\varepsilon(1-\varepsilon)}}2
=\frac{\varepsilon\pm\sqrt{4\varepsilon-3\varepsilon^2}}2 .
\end{aligned}
$$

Their product is $-\varepsilon(1-\varepsilon)<0$, so $\lambda_-<0<\lambda_+$. The full trace norm is the trace of $\sqrt{D^\dagger D}$ (**Leakage and Decoding** <Ref id="17.8.1" label="§17.8.1" />). Since $D$ is Hermitian, each eigenvalue $\lambda$ contributes $\sqrt{\lambda^2}=|\lambda|$. In the interior the sum is $|\lambda_+|+|\lambda_-|=\lambda_+-\lambda_-$. Including the endpoint evaluations, the result is

$$
\boxed{\lVert\sigma-P\sigma P\rVert_1=\sqrt{4\varepsilon-3\varepsilon^2}
\qquad(0\le\varepsilon\le1)} .
$$

Q.E.D.

### 17.8.7.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.8.7.2}

:::note[**Lean 4 Encoding of Purification Distance via Cubic Spectral Identity**]
:::

Type-theoretic certification of the exact full trace-norm formula $\lVert X - P X P \rVert_1 = \sqrt{4\varepsilon - 3\varepsilon^2}$ for rank-one pure states established in **Purification Distance** <Ref id="17.8.7" label="§17.8.7" /> proceeds via the following verification strategy:

1.  **Model:** Hermitian full trace norm, projections, leakage $\varepsilon = 1 - \operatorname{Tr}(P X P)$, and the gentle-projection function $\sqrt{4\varepsilon - 3\varepsilon^2}$ from **Leakage and Decoding** <Ref id="17.8.1" label="§17.8.1" />.
2.  **Certified Claims:** The certified module verifies unitary invariance of the real trace, evaluates the full trace norm of any Hermitian matrix satisfying the cubic polynomial and trace-moment relations as $\sqrt{4\varepsilon - 3\varepsilon^2}$, proves the rank-one sandwich identity $X B X = \operatorname{Tr}(B X) X$, and deduces the exact full trace-norm projection distance $\lVert X - P X P \rVert_1 = \sqrt{4\varepsilon - 3\varepsilon^2}$ for every pure state $X = v v^\dagger$ in **Purification Distance** <Ref id="17.8.7" label="§17.8.7" />.
3.  **Scope Boundary:** The main pure-projection theorem and spectral-norm lemma take a finite decidable index type $H$, a projection $P$, and a pure density state $X = v v^\dagger$ (with the rank-one algebraic lemma omitting decidable equality on $H$). Equality is proved for pure states prior to partial trace or decoding without asserting a converse; extension to general mixed states as an upper bound is certified in **Distance Contraction** <Ref id="17.8.8" label="§17.8.8" />.

```lean
module
public import QBDMathlib.Ch17.DecodedErrorDefs

@[expose] public section
noncomputable section
namespace QBDMathlib.Ch17.Decoded
open Matrix
open scoped ComplexOrder MatrixOrder

variable {H K L : Type} [Fintype H] [Fintype K] [Fintype L]
  [DecidableEq H] [DecidableEq K] [DecidableEq L]

open Unitary

lemma tr_aut (U : unitary (Op H)) (X : Op H) :
    tr (conjStarAlgAut ℂ _ U X) = tr X := by
  rw [tr, conjStarAlgAut_apply, trace_mul_cycle, coe_star_mul_self, one_mul]; rfl

lemma spectral_norm {X : Op H} (h : X.IsHermitian) (e : ℝ)
    (he : 0 ≤ e) (le : e ≤ 1) (ht : tr X = e) (hs : tr (X*X) = 2*e-e^2)
    (hc : X*X*X = (e:ℂ) • (X*X) + ((e*(1-e):ℝ):ℂ) • X) :
    tn X = gentle e := by
  let U := star h.eigenvectorUnitary
  let φ := conjStarAlgAut ℂ _ U
  have diagX : φ X = diagonal (fun i => (h.eigenvalues i : ℂ)) :=
    h.conjStarAlgAut_star_eigenvectorUnitary
  have ht' : ∑ i, h.eigenvalues i = e := by
    rw [← tr_aut U] at ht
    change tr (φ X) = e at ht
    simpa [tr, diagX, trace_diagonal, Complex.re_sum] using ht
  have hs' : ∑ i, (h.eigenvalues i)^2 = 2*e-e^2 := by
    rw [← tr_aut U] at hs
    change tr (φ (X*X)) = _ at hs
    rw [map_mul, diagX, diagonal_mul_diagonal, tr, trace_diagonal, Complex.re_sum] at hs
    simpa [pow_two] using hs
  have eq (i : H) : h.eigenvalues i = 0 ∨
      (h.eigenvalues i)^2 - e*h.eigenvalues i - e*(1-e) = 0 := by
    have t := congrArg φ hc
    rw [map_add, map_smul, map_smul, map_mul, map_mul, diagX,
      diagonal_mul_diagonal, diagonal_mul_diagonal] at t
    have k := congrArg (fun M : Op H => (M i i).re) t
    simp at k
    apply mul_eq_zero.mp
    nlinarith
  rw [tn, dite_eq_left h]
  by_cases hz : e = 0
  · clear ht
    subst e
    have z (i : H) : h.eigenvalues i = 0 := by
      rcases eq i with a|a
      · exact a
      · nlinarith
    simp [z, gentle]
  have pos : 0 < 4*e-3*e^2 := by nlinarith [lt_of_le_of_ne he (Ne.symm hz), mul_le_mul_of_nonneg_left le he]
  have sq : gentle e ^ 2 = 4*e-3*e^2 := Real.sq_sqrt pos.le
  have gp : 0 < gentle e := Real.sqrt_pos.2 pos
  have term (i : H) : gentle e * |h.eigenvalues i| =
      2*(h.eigenvalues i)^2 - e*h.eigenvalues i := by
    rcases eq i with z|z
    · simp [z]
    have b : 2*(h.eigenvalues i)^2 - e*h.eigenvalues i =
        (h.eigenvalues i)^2 + e*(1-e) := by linarith
    have c : (gentle e * |h.eigenvalues i|)^2 =
        (2*(h.eigenvalues i)^2 - e*h.eigenvalues i)^2 := by
      rw [mul_pow, sq, sq_abs]
      linear_combination -4*(h.eigenvalues i)^2 * z
    nlinarith [mul_nonneg he (sub_nonneg.mpr le),
      mul_nonneg gp.le (abs_nonneg (h.eigenvalues i))]
  apply mul_left_cancel₀ gp.ne'
  rw [Finset.mul_sum]
  simp_rw [term]
  rw [Finset.sum_sub_distrib, ← Finset.mul_sum, ← Finset.mul_sum, ht', hs']
  nlinarith

omit [DecidableEq H] in
lemma pure_algebra {X : Op H}
    (pure : ∃ v, X = vecMulVec v (star v)) :
    ∀ B : Op H, X * B * X = (B * X).trace • X := by
  obtain ⟨v,rfl⟩ := pure
  intro B
  rw [Matrix.mul_assoc, mul_vecMulVec, vecMulVec_mul_vecMulVec,
      vecMulVec_smul, trace_vecMulVec, dotProduct_comm]

set_option maxHeartbeats 1000000 in
theorem pureProjection {X P : Op H} (p : Projection P) (x : State X)
    (pure : ∃ v, X = vecMulVec v (star v)) :
    tn (X - cut P X) = gentle (leak P X) := by
  let T := cut P X
  let r := T.trace
  let e := leak P X
  have realr : r = (tr T : ℂ) := by
    have hi := (Complex.nonneg_iff.mp (cut_pos p x.1).trace_nonneg).2
    exact Complex.ext rfl (by exact hi.symm)
  have er : (e:ℂ) = 1-r := by
    rw [realr]; simp [e, leak, T]
  have s := pure_algebra pure
  have xx : X*X = X := by simpa [x.2] using s 1
  have xp : X*P*X = r • X := by rw [s, ← cut_trace p]
  have xt : X*T = r • (X*P) := by
    change X*(P*X*P) = _
    rw [← Matrix.mul_assoc, ← Matrix.mul_assoc, xp, smul_mul]
  have tx : T*X = r • (P*X) := by
    change P*X*P*X = _
    rw [Matrix.mul_assoc P X, Matrix.mul_assoc P, xp, Matrix.mul_smul]
  have tt : T*T = r • T := by
    change T*(P*X*P) = _
    have tp : T*P = T := by unfold T cut; rw [Matrix.mul_assoc _ P, p.idem]
    rw [← Matrix.mul_assoc, ← Matrix.mul_assoc, tp, tx, smul_mul]; rfl
  have xtx : X*T*X = r^2 • X := by rw [xt, smul_mul, xp, smul_smul, sq]
  have txt : T*X*T = r^2 • T := by
    rw [tx, smul_mul, Matrix.mul_assoc, xt, Matrix.mul_smul, ← Matrix.mul_assoc, smul_smul, sq]; rfl
  have trxt : (X*T).trace = r^2 := by
    rw [xt, trace_smul, trace_mul_comm, ← cut_trace p, smul_eq_mul, sq]
  apply spectral_norm (x.1.isHermitian.sub (cut_pos p x.1).isHermitian)
    _ (leakage p x).1 (leakage p x).2
  · simp [tr, leak, x.2]
  · change tr ((X-T)*(X-T)) = 2*e-e^2
    rw [tr, Matrix.sub_mul, Matrix.mul_sub, Matrix.mul_sub, xx, tt,
      trace_sub, trace_sub, trace_sub, trace_smul, trxt, trace_mul_comm T, trxt,
      x.2, smul_eq_mul]
    change ((1 - r^2 - (r^2 - r*r) : ℂ)).re = _
    rw [realr]
    simp [e, leak, T, tr, pow_two]
    ring
  · change (X-T)*(X-T)*(X-T) = (e:ℂ) • ((X-T)*(X-T)) + ((e*(1-e):ℝ):ℂ) • (X-T)
    simp only [Matrix.sub_mul, Matrix.mul_sub, xx, tt, xtx, txt, smul_mul,
      Matrix.mul_assoc X T T, Matrix.mul_assoc T X X, Matrix.mul_smul,
      Complex.ofReal_mul, Complex.ofReal_sub, Complex.ofReal_one, er]
    ext i j
    simp only [Matrix.add_apply, Matrix.sub_apply, Matrix.smul_apply, smul_eq_mul]
    ring

end QBDMathlib.Ch17.Decoded
```

**Verification Summary:**

For any pure state $X$ and orthogonal projection $P$, the full trace norm $\lVert X - P X P \rVert_1$ between $X$ and its unnormalized projection $P X P$ equals $\sqrt{4\varepsilon - 3\varepsilon^2}$ exactly, where $\varepsilon = 1 - \operatorname{Tr}(P X P)$ is the leakage. This equality is proved for rank-one pure states without asserting a converse (mixed states supported in $P$ also attain equality at zero leakage), while the mixed-state extension yields an upper bound prior to or after decoding. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Purification Distance** <Ref id="17.8.7" label="§17.8.7" />.

### 17.8.7.3 Commentary: Normalization after Projection {#17.8.7.3}

:::info[**Trace Defect of the Unnormalized Projected State**]
:::

For a pure physical state $\sigma = \lvert\psi\rangle\langle\psi\rvert$ with leakage $\varepsilon = 1 - \lVert P\psi\rVert^2$, keeping the projected operator $\tau = P \sigma P$ unnormalized leaves a Hermitian difference $\sigma - \tau$ of rank at most two. Its support lies in the span of the projected and leaked components of the state vector. Its full trace norm is $\sqrt{4\varepsilon - 3\varepsilon^2}$. At small leakage this distance scales as $2\sqrt{\varepsilon}$, reflecting the coherence cross terms between $P\psi$ and $(I - P)\psi$, while at total leakage $\varepsilon = 1$ it reduces smoothly to the unit trace norm of $\sigma$ itself.

Retaining the original projected mass $\operatorname{Tr}\tau = 1 - \varepsilon$ avoids the division-by-zero singularity that arises when renormalizing $P \sigma P$ at complete leakage, keeping the error metric well-defined across the entire interval from zero to complete leakage. The identity channel realizes this distance exactly, so a uniform linear estimate cannot hold for all decoders. A particular decoder can suppress the coherence and give a smaller error.

---

### 17.8.8 Lemma: Distance Contraction {#17.8.8}

:::info[**Decoded Projection Bound for Mixed States from the Pure-State Estimate**]
:::

Let $\sigma$ be a density on a finite-dimensional joint space $H$, $P$ an orthogonal projection on $H$ and $\mathcal D$ a positive trace-preserving linear map from operators on $H$ to operators on a finite-dimensional output space. Then for $\tau=P\sigma P$ and $\varepsilon=1-\operatorname{Tr}\tau$ the decoded difference satisfies

$$
\lVert\mathcal D(\sigma)-\mathcal D(\tau)\rVert_1
\le\sqrt{4\varepsilon-3\varepsilon^2}.
$$

### 17.8.8.1 Proof: Distance Contraction {#17.8.8.1}

:::tip[**Projection Estimate through Purification and Two Trace-Norm Contractions**]
:::

**I. Contraction on Hermitian Operators**

The input space $H$ already includes any reference retained during decoding (**Leakage and Decoding** <Ref id="17.8.1" label="§17.8.1" />). Let $\Lambda$ be positive and trace preserving on its specified input space. For a Hermitian operator $A=\sum_j\lambda_j e_j e_j^\dagger$ in an orthonormal eigenbasis, put

$$
A_\pm=\sum_j\max(\pm\lambda_j,0)e_j e_j^\dagger .
$$

Then $A_\pm\succeq0$, $A=A_+-A_-$ and $\operatorname{Tr}A_++\operatorname{Tr}A_-=\sum_j|\lambda_j|=\lVert A\rVert_1$. For any positive $B,C$, an orthonormal eigenbasis $v_i$ of $B-C$ yields

$$
\begin{aligned}
\lVert B-C\rVert_1
&=\sum_i|v_i^\dagger Bv_i-v_i^\dagger Cv_i|\\
&\le\sum_i(v_i^\dagger Bv_i+v_i^\dagger Cv_i)
=\operatorname{Tr}B+\operatorname{Tr}C .
\end{aligned}
$$

The inequality uses nonnegativity of both quadratic forms. Taking $B=\Lambda(A_+)$ and $C=\Lambda(A_-)$ uses positivity, and trace preservation then yields

$$
\lVert\Lambda(A)\rVert_1
\le\operatorname{Tr}\Lambda(A_+)+\operatorname{Tr}\Lambda(A_-)
=\lVert A\rVert_1 .
$$

**II. Discarding an Auxiliary Factor**

For an auxiliary finite space $E$ with orthonormal basis $f_j$, let $J_j v=f_j\otimes v$ and $\mathcal T(Z)=\sum_j J_j^\dagger ZJ_j$. Each compression preserves positivity. The identity $\sum_j J_j J_j^\dagger=I_{E\otimes H}$ yields

$$
\operatorname{Tr}\mathcal T(Z)
=\sum_j\operatorname{Tr}(ZJ_j J_j^\dagger)=\operatorname{Tr}Z .
$$

The extended projection $\widehat P=I_E\otimes P$ is self-adjoint and squares to itself. Since $\widehat P J_j=J_jP$, taking adjoints and summing yields

$$
\mathcal T(\widehat P Z\widehat P)
=\sum_j P J_j^\dagger Z J_j P=P\mathcal T(Z)P .
$$

For $Z\succeq0$ the difference $A=Z-\widehat P Z\widehat P$ is Hermitian, and so is $\mathcal T(A)$ by the compression formula. Part I applied first to $\mathcal T$ and then to $\mathcal D$ yields

$$
\begin{aligned}
\lVert\mathcal D(\mathcal T(Z))-\mathcal D(P\mathcal T(Z)P)\rVert_1
&=\lVert\mathcal D(\mathcal T(A))\rVert_1\\
&\le\lVert\mathcal T(A)\rVert_1
\le\lVert Z-\widehat P Z\widehat P\rVert_1 .
\end{aligned}
$$

**III. Purification with the Same Leakage**

Write $\sigma=\sum_j p_j x_jx_j^\dagger$ in an orthonormal eigenbasis with $p_j\ge0$ and $\sum_jp_j=1$. Choose one auxiliary basis vector $f_j$ per eigenvector and put

$$
\Psi=\sum_j\sqrt{p_j}\,f_j\otimes x_j,\qquad Z=\Psi\Psi^\dagger .
$$

Since $J_j^\dagger\Psi=\sqrt{p_j}\,x_j$, the partial trace is $\mathcal T(Z)=\sum_j p_jx_jx_j^\dagger=\sigma$. Trace preservation implies $\operatorname{Tr}Z=1$, so $Z$ is pure. The projection identity in part II yields

$$
1-\operatorname{Tr}(\widehat P Z\widehat P)
=1-\operatorname{Tr}\mathcal T(\widehat P Z\widehat P)
=1-\operatorname{Tr}(P\sigma P)=\varepsilon .
$$

**IV. Bound after Decoding**

The pure-state formula applies to $Z$ and $\widehat P$ with this same leakage, including both endpoints (**Purification Distance** <Ref id="17.8.7" label="§17.8.7" />). Substitution in the contraction estimate yields

$$
\lVert\mathcal D(\sigma)-\mathcal D(P\sigma P)\rVert_1
\le\lVert Z-\widehat P Z\widehat P\rVert_1
=\sqrt{4\varepsilon-3\varepsilon^2}.
$$

The auxiliary factor is discarded before applying $\mathcal D$. Only positivity and trace preservation on the stated joint space enter the decoder step.

Q.E.D.

### 17.8.8.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.8.8.2}

:::note[**Lean 4 Encoding of Distance Contraction via Jordan Decomposition and Purification**]
:::

Type-theoretic certification of the trace-norm contraction under partial trace and positive trace-preserving decoding established in **Distance Contraction** <Ref id="17.8.8" label="§17.8.8" /> proceeds via the following verification strategy:

1.  **Model:** Hermitian trace norm, projections, and positive trace-preserving linear maps from **Leakage and Decoding** <Ref id="17.8.1" label="§17.8.1" />, paired with the rank-one projection distance from **Purification Distance** <Ref id="17.8.7" label="§17.8.7" /> and the finite-dimensional partial-trace map over an ancilla register $F$.
2.  **Certified Claims:** The certified module establishes the Hermitian Jordan decomposition into positive semidefinite parts, proves the triangle inequality and trace-norm contraction for every positive trace-preserving map, verifies that partial trace is positive trace-preserving and commutes with extended projections $I_F \otimes P$, and combines purification with contraction to bound $\lVert \mathcal D(X) - \mathcal D(P X P) \rVert_1 \le \sqrt{4\varepsilon - 3\varepsilon^2}$ for every mixed state $X$ in **Distance Contraction** <Ref id="17.8.8" label="§17.8.8" />.
3.  **Scope Boundary:** Trace-norm contraction and the general projection bound take finite decidable index types $H$ and $K$, any positive trace-preserving map $D$, a projection $P$, and a density state $X$; the joint discard-and-decode contraction takes a finite decidable ancilla type $F$ and any positive semidefinite matrix $Z$ without requiring unit trace. The certificate uses positivity rather than complete positivity and yields the square-root gentle-projection bound rather than the sharper linear bound available for block decoders.

```lean
module
public import QBDMathlib.Ch17.L17_8_7_PureProjection
public import Mathlib.Analysis.InnerProductSpace.Positive

@[expose] public section
noncomputable section
namespace QBDMathlib.Ch17.Decoded
open Matrix
open scoped ComplexOrder MatrixOrder

variable {H K L : Type} [Fintype H] [Fintype K] [Fintype L]
  [DecidableEq H] [DecidableEq K] [DecidableEq L]

open Unitary

lemma aut_pos (U : unitary (Op H)) {X : Op H} (x : X.PosSemidef) :
    (conjStarAlgAut ℂ _ U X).PosSemidef := by
  rw [conjStarAlgAut_apply]
  exact x.mul_mul_conjTranspose_same _

lemma tn_upper {X Y : Op H} (x : X.PosSemidef) (y : Y.PosSemidef) :
    tn (X-Y) ≤ tr X + tr Y := by
  have h := x.isHermitian.sub y.isHermitian
  let U := star h.eigenvectorUnitary
  let φ := conjStarAlgAut ℂ _ U
  have d : φ (X-Y) = diagonal (fun i => (h.eigenvalues i : ℂ)) :=
    h.conjStarAlgAut_star_eigenvectorUnitary
  rw [map_sub] at d
  rw [tn, dite_eq_left h, ← tr_aut U X, ← tr_aut U Y]
  change _ ≤ tr (φ X) + tr (φ Y)
  simp only [tr, Matrix.trace, diag_apply, Complex.re_sum, ← Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  intro i _
  have a : 0 ≤ (φ X i i).re := (Complex.nonneg_iff.mp (aut_pos U x).diag_nonneg).1
  have b : 0 ≤ (φ Y i i).re := (Complex.nonneg_iff.mp (aut_pos U y).diag_nonneg).1
  have z := congrArg (fun M : Op H => (M i i).re) d
  simp only [Matrix.sub_apply, Complex.sub_re, diagonal_apply_eq, Complex.ofReal_re] at z
  exact abs_le.mpr ⟨by linarith, by linarith⟩

lemma split_norm {X : Op H} (h : X.IsHermitian) :
    ∃ B C : Op H, B.PosSemidef ∧ C.PosSemidef ∧ X = B-C ∧ tn X = tr B + tr C := by
  let U := h.eigenvectorUnitary
  let φ := conjStarAlgAut ℂ _ U
  let B : Op H := diagonal fun i => (↑(max (h.eigenvalues i) 0) : ℂ)
  let C : Op H := diagonal fun i => (↑(max (-h.eigenvalues i) 0) : ℂ)
  refine ⟨φ B, φ C, aut_pos U (PosSemidef.diagonal fun i => Complex.zero_le_real.mpr
    (le_max_right _ _)), aut_pos U (PosSemidef.diagonal fun i => Complex.zero_le_real.mpr
    (le_max_right _ _)), ?_, ?_⟩
  · rw [← map_sub]
    apply h.spectral_theorem.trans
    apply congrArg φ
    ext i j
    by_cases hij : i = j
    · subst j
      simp [B, C, ← Complex.ofReal_sub, max_zero_sub_max_neg_zero_eq_self]
    · simp [B, C, hij]
  · rw [tn, dite_eq_left h, show φ = conjStarAlgAut ℂ _ U from rfl, tr_aut, tr_aut]
    simp only [tr, B, C, trace_diagonal, Complex.re_sum, Complex.ofReal_re,
      ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i _
    rcases le_total 0 (h.eigenvalues i) with a|a
    · rw [abs_of_nonneg a, max_eq_left a, max_eq_right (neg_nonpos.mpr a), add_zero]
    · rw [abs_of_nonpos a, max_eq_right a, max_eq_left (neg_nonneg.mpr a), zero_add]

lemma triangle {X Y : Op H} (x : X.IsHermitian) (y : Y.IsHermitian) :
    tn (X+Y) ≤ tn X + tn Y := by
  obtain ⟨B,C,b,c,h,k⟩ := split_norm x
  obtain ⟨E,F,e,f,i,j⟩ := split_norm y
  rw [k,j,h,i, show B-C+(E-F) = B+E-(C+F) by abel]
  apply (tn_upper (b.add e) (c.add f)).trans
  simp only [tr, trace_add, Complex.add_re]
  linarith

lemma contract {D : Op H →ₗ[ℂ] Op K} (d : PTP D) {X : Op H} (x : X.IsHermitian) :
    tn (D X) ≤ tn X := by
  obtain ⟨B,C,b,c,h,k⟩ := split_norm x
  rw [k,h,map_sub]
  simpa only [tr, d.tp] using tn_upper (d.pos _ b) (d.pos _ c)

open scoped Kronecker

def discard (F H : Type) [Fintype F] : Op (F × H) →ₗ[ℂ] Op H where
  toFun X := ∑ f : F, X.submatrix (Prod.mk f) (Prod.mk f)
  map_add' X Y := by ext; simp [Matrix.sum_apply, Finset.sum_add_distrib]
  map_smul' a X := by ext; simp [Matrix.sum_apply, Finset.mul_sum]

omit [DecidableEq H] in
lemma discard_ptp (F : Type) [Fintype F] : PTP (discard F H) where
  pos X h := by
    rw [← Matrix.nonneg_iff_posSemidef]
    exact Finset.sum_nonneg fun f _ =>
      Matrix.nonneg_iff_posSemidef.mpr (h.submatrix (Prod.mk f))
  tp X := by
    change (∑ f : F, X.submatrix (Prod.mk f) (Prod.mk f)).trace = X.trace
    rw [trace_sum]
    simp [Matrix.trace, Fintype.sum_prod_type]

omit [DecidableEq H] in
lemma extend_projection (F : Type) [Fintype F] [DecidableEq F] {P : Op H}
    (p : Projection P) : Projection ((1 : Op F) ⊗ₖ P) := by
  constructor
  · rw [conjTranspose_kronecker, conjTranspose_one, p.herm]
  · rw [← mul_kronecker_mul, one_mul, p.idem]

omit [DecidableEq H] in
lemma discard_cut {F : Type} [Fintype F] [DecidableEq F] (P : Op H) (X : Op (F × H)) :
    discard F H (cut ((1 : Op F) ⊗ₖ P) X) = cut P (discard F H X) := by
  change (∑ f : F, (cut _ X).submatrix (Prod.mk f) (Prod.mk f)) =
    P * (∑ f : F, X.submatrix (Prod.mk f) (Prod.mk f)) * P
  rw [Finset.mul_sum, Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro f _
  ext i j
  simp [cut, Matrix.mul_apply, Fintype.sum_prod_type, Matrix.one_apply, ite_mul,
    mul_ite, Finset.sum_ite_eq, Finset.sum_ite_eq']

theorem discardDecode {F : Type} [Fintype F] [DecidableEq F]
    {D : Op H →ₗ[ℂ] Op K} (d : PTP D) {P : Op H} (p : Projection P)
    {Z : Op (F × H)} (z : Z.PosSemidef) :
    tn (D (discard F H Z) - D (cut P (discard F H Z))) ≤
    tn (Z - cut ((1 : Op F) ⊗ₖ P) Z) := by
  have w := cut_pos (extend_projection F p) z
  have a := contract (discard_ptp F) (z.isHermitian.sub w.isHermitian)
  rw [map_sub, discard_cut] at a
  rw [← map_sub]
  exact (contract d (((discard_ptp F).pos _ z).isHermitian.sub
    (cut_pos p ((discard_ptp F).pos _ z)).isHermitian)).trans a

theorem generalProjection {D : Op H →ₗ[ℂ] Op K} (d : PTP D) {X P : Op H}
    (p : Projection P) (x : State X) :
    tn (D X - D (cut P X)) ≤ gentle (leak P X) := by
  obtain ⟨m,v,h⟩ := Matrix.posSemidef_iff_eq_sum_vecMulVec.mp x.1
  let w : Fin m × H → ℂ := fun i => v i.1 i.2
  let Z := vecMulVec w (star w)
  have z : Z.PosSemidef := posSemidef_vecMulVec_self_star w
  have a : discard (Fin m) H Z = X := by
    rw [h]
    rfl
  have b : State Z := ⟨z, by rw [← (discard_ptp (Fin m)).tp Z, a, x.2]⟩
  have c := discardDecode d p z
  rw [pureProjection (extend_projection _ p) b ⟨w,rfl⟩, a] at c
  unfold leak tr at c
  rw [← (discard_ptp (Fin m)).tp (cut _ Z), discard_cut, a] at c
  exact c

end QBDMathlib.Ch17.Decoded
```

**Verification Summary:**

Every positive trace-preserving map contracts the Hermitian trace norm, so purifying an arbitrary mixed state and discarding the purifying register transfers the pure-state bound $\sqrt{4\varepsilon - 3\varepsilon^2}$ to any decoded mixed state. This bound applies without any block-decoder structure and is therefore looser than the linear leakage bound when off-diagonal cross terms vanish. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Distance Contraction** <Ref id="17.8.8" label="§17.8.8" />.

### 17.8.8.3 Commentary: Scope of Trace Contraction {#17.8.8.3}

:::info[**Propagation of the Purification Bound through Discarding and Decoding**]
:::

Purifying an arbitrary mixed density $\sigma$ to a rank-one state $Z = \Psi\Psi^\dagger$ on an auxiliary register $E$ preserves the leakage $\varepsilon = 1 - \operatorname{Tr}(\widehat P Z \widehat P)$ under the extended projection $\widehat P = I_E \otimes P$, so the rank-one projection formula gives $\lVert Z - \widehat P Z \widehat P \rVert_1 = \sqrt{4\varepsilon - 3\varepsilon^2}$. Applying trace-norm contractivity twice, first to the partial trace $\mathcal T$ discarding $E$ (which intertwines $\widehat P$ with $P$) and then to any positive trace-preserving linear map $\mathcal D$, extends the pure-state estimate directly to $\lVert \mathcal D(\sigma) - \mathcal D(\tau)\rVert_1 \le \sqrt{4\varepsilon - 3\varepsilon^2}$ across every joint input density. Because discarding the purifying register and applying a recovery channel compose into positive trace-preserving contractions, this bound propagates automatically through discarding and decoding.

This universal projection estimate requires no algebraic recovery hypothesis and holds for every positive trace-preserving channel, including decoders that preserve coherence between the code and its complement. The two estimates bound the largest possible contribution from the projection step. At complete leakage both give one. At small leakage the linear estimate gives a tighter guarantee for decoders that remove the cross terms. Neither estimate determines how much of the projected discrepancy survives in the final error.

---

### 17.8.9 Proof: Decoded Error Bound {#17.8.9}

:::tip[**Comparison through the Subnormalized Projection and Removal of Cross Terms**]
:::

**I. A Common Intermediate Output**

Let $J=I-P$. Positivity implies $0\le\operatorname{Tr}(P\sigma)=\operatorname{Tr}\tau\le1$. For $A=\mathcal D(\tau)-\mathcal D(\sigma_0)$, trace preservation and unit target trace yield

$$
\operatorname{Tr}A=\operatorname{Tr}\tau-\operatorname{Tr}\sigma_0
=(1-\varepsilon)-1=-\varepsilon,\qquad
\varepsilon=|\operatorname{Tr}A|\le\lVert A\rVert_1=\delta .
$$

Both estimates allow any target density. The relay application specializes to a target supported on the code.

The triangle inequality through the unnormalized output yields

$$
e_{\mathrm{dec}}\le\lVert\mathcal D(\sigma)-\mathcal D(\tau)\rVert_1+\delta .
$$

Both endpoint outputs are densities, so their distance is also bounded by the sum of their traces, two.

**II. General Projection Estimate**

Purify $\sigma$ to a unit vector $\psi$ and extend $P$ by the purifying identity. The projected and rejected parts have squared norms $1-\varepsilon$ and $\varepsilon$. For interior leakage the difference of the pure projector and its compression in the normalized two-component basis is

$$
\begin{pmatrix}
0&\sqrt{\varepsilon(1-\varepsilon)}\\
\sqrt{\varepsilon(1-\varepsilon)}&\varepsilon
\end{pmatrix}.
$$

Its determinant is negative, so the absolute eigenvalues sum to their separation $\sqrt{\varepsilon^2+4\varepsilon(1-\varepsilon)}=\sqrt{4\varepsilon-3\varepsilon^2}$ (**Purification Distance** <Ref id="17.8.7" label="§17.8.7" />). At zero leakage the difference vanishes and at unit leakage it is the pure projector. Discarding the purification and applying the joint positive trace-preserving map contract the Hermitian difference (**Distance Contraction** <Ref id="17.8.8" label="§17.8.8" />). Substitution in part I establishes the general bound.

**III. Exact Compression and Unitary Pullbacks**

In the exact case, testing the pairing at the algebra unit and using unitality of both representations yields, for every logical $Y$,

$$
\operatorname{Tr}Y=\operatorname{Tr}\mathcal D(V Y V^\dagger)
=\operatorname{Tr}(V Y V^\dagger)=\operatorname{Tr}(V^\dagger V Y).
$$

Testing matrix units implies $V^\dagger V=I$. Thus $V$ is isometric and the orthogonal projection onto its range is $P=VV^\dagger$.

Define $B_a=\mathcal D^\ast(\iota(a))$ by trace duality. Exact restriction yields $\operatorname{Tr}[(V^\dagger B_a V-\pi(a))Y]=0$ for every $Y$. Testing matrix units implies $V^\dagger B_a V=\pi(a)$ (**Compressed Adjoint** <Ref id="17.8.3" label="§17.8.3" />).

For a positive observable $M$ and any unit vector $x$, let $\rho_x=\lvert x\rangle\langle x\rvert$. Positivity of the decoder implies

$$
\langle x\rvert\mathcal D^\ast(M)\lvert x\rangle
=\operatorname{Tr}(M\mathcal D(\rho_x))
=\operatorname{Tr}(M^{1/2}\mathcal D(\rho_x)M^{1/2})\ge0 .
$$

Thus the adjoint is positive. Testing the identity yields $\operatorname{Tr}(\mathcal D^\ast(I)X)=\operatorname{Tr}\mathcal D(X)=\operatorname{Tr}X$ for every $X$, hence $\mathcal D^\ast(I)=I$.

For a unitary $u$ decompose $\iota(u)=\sum_j\lambda_j Q_j$ into spectral projections. With $A_j=\mathcal D^\ast(Q_j)\succeq0$ and $Sx=\bigoplus_j A_j^{1/2}x$, direct multiplication yields

$$
\begin{aligned}
S^\dagger S&=\sum_j A_j^{1/2} A_j^{1/2}
=\sum_j A_j=\mathcal D^\ast(I)=I,\\
S^\dagger\left(\bigoplus_j\lambda_j I\right)S
&=\sum_j A_j^{1/2}(\lambda_j I)A_j^{1/2}
=\sum_j\lambda_j A_j=\mathcal D^\ast(\iota(u))=B_u .
\end{aligned}
$$

All $|\lambda_j|=1$, so both $B_u$ and its adjoint are contractions. Since $\pi(u)$ is unitary, compression saturates the norm on the code (**Off-Diagonal Cancellation** <Ref id="17.8.4" label="§17.8.4" />),

$$
\lVert J B_u Vx\rVert^2
=\lVert B_u Vx\rVert^2-\lVert\pi(u)x\rVert^2
\le\lVert x\rVert^2-\lVert x\rVert^2=0 .
$$

Applying the same argument to $u^\dagger$ eliminates the opposite block. Thus $B_uP=PB_u$, and linear span by unitaries extends commutation to every $B_a$.

**IV. The Linear Leakage Term**

For $Z=PXJ$, cyclicity yields $\operatorname{Tr}(\iota(a)\mathcal D(Z))=\operatorname{Tr}(J B_a P X)=0$. The same holds for $JXP$. Since each output lies in the represented algebra, its adjoint is an available test, forcing both outputs to vanish (**Cross-Term Removal** <Ref id="17.8.5" label="§17.8.5" />). This use of the range hypothesis includes off-code inputs.

Consequently $\mathcal D(PX)=\mathcal D(PXP)=\mathcal D(XP)$ for every $X$. Positivity and trace preservation now yield (**Positive Decoded Difference** <Ref id="17.8.6" label="§17.8.6" />)

$$
\begin{aligned}
\mathcal D(\sigma)-\mathcal D(\tau)&=\mathcal D(J\sigma J)\succeq0,\\
\lVert\mathcal D(\sigma)-\mathcal D(\tau)\rVert_1
&=\operatorname{Tr}(J\sigma J)=1-\operatorname{Tr}\tau=\varepsilon .
\end{aligned}
$$

Substitution in part I proves the sharper bound, including $\tau=0$. The relay sector channels have block output on every input and exact on-code restrictions (**Sectorwise Complementary Recovery** <Ref id="16.8.2" label="§16.8.2" />). Their projector includes both permanent pairs and the gap data on $W_2$. A different decoder requires its own range and exactness checks.

Q.E.D.

### 17.8.9.1 Example: Rare Labels and Logical Errors {#17.8.9.1}

:::tip[**Logical Errors at Zero Leakage and on Rare Tags**]
:::

**I. Error within the Image**

Let $P$ project onto the code, $\sigma_0$ be the ideal code state and $\sigma$ the actual state. Write $\tau=P\sigma P$ without renormalizing and $\varepsilon=1-\operatorname{Tr}\tau$. For a decoder $\mathcal D$, sum the singular values in each trace norm (**Leakage and Decoding** <Ref id="17.8.1" label="§17.8.1" />).

$$
\delta=\lVert\mathcal D(\tau)-\mathcal D(\sigma_0)\rVert_1,\qquad
e_{\mathrm{dec}}=\lVert\mathcal D(\sigma)-\mathcal D(\sigma_0)\rVert_1 .
$$

Take the identity code and decoder on a qubit. A Pauli flip sends the ideal $\lvert0\rangle$ to $\lvert1\rangle$. Here $\varepsilon=0$ and $\tau=\sigma$, but

$$
\mathcal D(\sigma)-\mathcal D(\sigma_0)=\operatorname{diag}(-1,1),
\qquad e_{\mathrm{dec}}=\delta=|-1|+|1|=2 .
$$

The projected discrepancy is essential even for exact decoding (**Decoded Error Bound** <Ref id="17.8.2" label="§17.8.2" />).

**II. Conditioning on a Rare Tag**

Let two decoded states agree on a common block of mass $1-p$ and have rare blocks $p\lvert0\rangle\langle0\rvert$ and $p\lvert1\rangle\langle1\rvert$ with $0<p\le1$. Their difference has eigenvalues $p,-p$ and zeros. Thus the full error is $p+p=2p$ while conditioning divides both rare blocks by $p$ and yields error two. For a tag seen once per hundred trials on average,

$$
p=1/100,\qquad e_{\mathrm{dec}}=0.02,\qquad
e_{\mathrm{dec}\mid\mathrm{rare}}=\frac{0.02}{0.01}=2 .
$$

At zero mass no conditional state is defined.

**III. Coherence across the Code Boundary**

For the identity map and the rank-one projection onto $\lvert0\rangle$, take $\psi=\sqrt{1-x}\lvert0\rangle+\sqrt{x}\lvert1\rangle$. Put $\sigma=\lvert\psi\rangle\langle\psi\rvert$ and $\sigma_0=P$. Then $\tau=(1-x)P$, so $\varepsilon=\delta=x$. The discarded terms form the matrix

$$
\sigma-\tau=
\begin{pmatrix}0&\sqrt{x(1-x)}\\ \sqrt{x(1-x)}&x\end{pmatrix}.
$$

Its determinant is $-x(1-x)$ and its trace is $x$. The eigenvalues straddle zero, so their separation gives the trace norm $f(x)=\sqrt{x^2+4x(1-x)}$ (**Purification Distance** <Ref id="17.8.7" label="§17.8.7" />). Replacing the upper left entry by $-x$ gives $\sigma-\sigma_0$ with eigenvalues $\pm\sqrt x$. At $x=1/2$,

$$
f(x)=\sqrt5/2,\qquad e_{\mathrm{dec}}=\sqrt2>1=\varepsilon+\delta .
$$

The identity map preserves the cross terms, violating the block-output hypothesis needed for the linear bound.

**IV. A Physical Leakage Ceiling**

For $0\le x\le e\le1$, completing the square yields

$$
f(x)^2=\tfrac43-3(x-\tfrac23)^2,\qquad
f(x)\le f(\min\{e,2/3\})\le2\sqrt e .
$$

The maximum lies at the allowed point nearest $2/3$, and $4x-3x^2\le4e$. In particular $f(1)=1$ is smaller than $f(2/3)=2/\sqrt3$. Entropy continuity for normalized physical states requires a separate physical comparison. The projected operator has trace $1-x$ and the decoder may discard physical distinctions.

### 17.8.9.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.8.9.2}

:::note[**Lean 4 Encoding of Decoded Error Bound via Block Positivity and Trace Contraction**]
:::

Type-theoretic certification of the general and block-decoder full trace-norm bounds established in **Decoded Error Bound** <Ref id="17.8.2" label="§17.8.2" /> proceeds via the following verification strategy:

1.  **Model:** The leakage $\varepsilon$, projected discrepancy $\delta$, positive trace-preserving decoder $\mathcal D$, and block-decoder structure from **Leakage and Decoding** <Ref id="17.8.1" label="§17.8.1" />, combining the preceding escape and contraction results from **Distance Contraction** <Ref id="17.8.8" label="§17.8.8" />.
2.  **Certified Claims:** The certified module proves the lower bound $\varepsilon \le \delta$, establishes the triangle-comparison template capped at $2$, derives the general positive trace-preserving bound $e_{\mathrm{dec}} \le \min(2, \sqrt{4\varepsilon - 3\varepsilon^2} + \delta)$, derives the sharper linear block-decoder bound $e_{\mathrm{dec}} \le \min(2, \varepsilon + \delta)$, and verifies the monotonicity ceiling at $2/3$ for **Decoded Error Bound** <Ref id="17.8.2" label="§17.8.2" />.
3.  **Scope Boundary:** The general bound takes finite decidable index types $H, K$, a positive trace-preserving map $D$, a projection $P$, and two density states $X, Y$; the linear block bound takes finite decidable $H, K, L$, a $C^*$-algebra $A$, a positive trace-preserving map $D$, the intermediate block bundle (packaging isometry, trace-adjoint pullback, exactness on the code, two-sided unitary contraction, and output-range coverage), and two density states $X, Y$, without requiring ideal-state code support ($P Y P = Y$). Companion modules `QBDMathlib.Ch17.DecoderContraction` and `QBDMathlib.Ch17.ExactDecoder` derive both unitary contraction (via the trace-pairing adjoint from joint positivity and trace preservation) and $V^\dagger V = I$ (from trace preservation and exactness on the unit observable), so the exact-decoder bound needs only the forward pairing, all-input block range, joint positive trace-preserving map, and two states, with neither an extra contraction premise nor ideal-state code support; `QBDMathlib.Ch17.RelayErrorBound` instantiates the linear bound on both sides of the protected relay with code-supported ideal states.

```lean
module
public import QBDMathlib.Ch17.L17_8_6_Escape
public import QBDMathlib.Ch17.L17_8_8_Discard

@[expose] public section
noncomputable section
namespace QBDMathlib.Ch17.Decoded
open Matrix
open scoped ComplexOrder MatrixOrder

variable {H K L : Type} [Fintype H] [Fintype K] [Fintype L]
  [DecidableEq H] [DecidableEq K] [DecidableEq L]

variable {D : Op H →ₗ[ℂ] Op K} {P X Y : Op H}

lemma trace_defect {Z : Op H} (z : Z.IsHermitian) : -tr Z ≤ tn Z := by
  obtain ⟨B,C,b,c,h,k⟩ := split_norm z
  rw [k,h,tr,trace_sub,Complex.sub_re]
  change -(tr B - tr C) ≤ _
  linarith [tr_pos b]

omit [DecidableEq H] in
lemma delta_ge (d : PTP D) (p : Projection P) (x : State X) (y : State Y) :
    leak P X ≤ delta D P X Y := by
  have h := trace_defect ((d.pos _ (cut_pos p x.1)).isHermitian.sub
    (d.pos _ y.1).isHermitian)
  rw [tr, trace_sub, d.tp, d.tp, y.2, Complex.sub_re, Complex.one_re, neg_sub] at h
  exact h

omit [DecidableEq H] in
lemma compare (d : PTP D) (p : Projection P) (x : State X) (y : State Y)
    (b : ℝ) (h : tn (D X - D (cut P X)) ≤ b) :
    tn (D X - D Y) ≤ min 2 (b + delta D P X Y) := by
  have a := d.pos _ x.1
  have c := d.pos _ y.1
  have t := d.pos _ (cut_pos p x.1)
  apply le_min
  · apply (tn_upper a c).trans
    norm_num [tr, d.tp, x.2, y.2]
  · have k := triangle (a.isHermitian.sub t.isHermitian) (t.isHermitian.sub c.isHermitian)
    rw [sub_add_sub_cancel] at k
    exact k.trans (add_le_add h le_rfl)

theorem decodedGeneral (d : PTP D) (p : Projection P) (x : State X) (y : State Y) :
    tn (D X - D Y) ≤ min 2 (gentle (leak P X) + delta D P X Y) :=
  compare d p x y _ (generalProjection d p x)

theorem decodedErrorBound {A : Type} [CStarAlgebra A]
    {V : Matrix H L ℂ} {out : A →⋆ₐ[ℂ] Op K} {rep : A →⋆ₐ[ℂ] Op L}
    {pull : A →ₗ[ℂ] Op H} (d : PTP D) (r : Block D V out rep pull)
    (x : State X) (y : State Y) :
    tn (D X - D Y) ≤ min 2 (leak (V*Vᴴ) X + delta D (V*Vᴴ) X Y) := by
  have p := imageProjection V r.iso
  apply compare d p x y
  obtain ⟨a,b⟩ := escape d p x (crossTerms r)
  have k := tn_upper a (show (0 : Op K).PosSemidef from PosSemidef.zero)
  rw [sub_zero, b, show tr (0 : Op K) = 0 by simp [tr], add_zero] at k
  exact k

lemma ceiling {e t : ℝ} (h : t ≤ e) :
    gentle t ≤ gentle (min e (2/3)) := by
  apply Real.sqrt_le_sqrt
  rcases le_total e (2/3) with a|a
  · rw [min_eq_left a]
    nlinarith [mul_nonneg (sub_nonneg.mpr h) (show 0 ≤ 4-3*(t+e) by linarith)]
  · rw [min_eq_right a]
    nlinarith [sq_nonneg (3*t-2)]

end QBDMathlib.Ch17.Decoded
```

**Verification Summary:**

For any positive trace-preserving decoder, the decoded full trace norm $\lVert \mathcal D(X) - \mathcal D(Y) \rVert_1$ between an actual state and a target state is bounded by $\min(2, \sqrt{4\varepsilon - 3\varepsilon^2} + \delta)$, and tightens to the linear bound $\min(2, \varepsilon + \delta)$ under the intermediate block certificate without requiring ideal-state code support. Deriving contraction and isometry directly from joint positivity, trace preservation, and exactness on the unit observable belongs to the companion exact-decoder certificate, and the concrete relay application to its companion module. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Decoded Error Bound** <Ref id="17.8.2" label="§17.8.2" />.

---

### 17.8.Z Implications and Synthesis {#17.8.Z}

:::note[**Decoded Error Bound and Its Scope**]
:::

For any finite reference and any positive trace-preserving decoder $\mathcal D$, projecting a noisy physical state $\sigma$ onto the code support $P$ with leakage $\varepsilon = 1 - \operatorname{Tr}(P\sigma P)$ and projected discrepancy $\delta = \lVert\mathcal D(\tau) - \mathcal D(\sigma_0)\rVert_1$ bounds the full trace-norm decoded error by $\min\{2, \sqrt{4\varepsilon - 3\varepsilon^2} + \delta\}$ (**Decoded Error Bound** <Ref id="17.8.2" label="§17.8.2" />). When $\mathcal D$ recovers a finite observable algebra exactly on the code and maps every input operator into the represented algebra, all cross-terms between the code and its complement vanish (**Cross-Term Removal** <Ref id="17.8.5" label="§17.8.5" />), sharpening the leakage term to the linear bound $\min\{2, \varepsilon + \delta\}$.

The two leakage regimes rest on distinct mathematical mechanisms. In the general setting without block-output structure, purifying the physical state and discarding the purifier bounds the projection shift by $\sqrt{4\varepsilon - 3\varepsilon^2}$ through trace-norm contraction (**Distance Contraction** <Ref id="17.8.8" label="§17.8.8" />). If only an upper bound $\varepsilon\le e$ is known, the projection shift is at most $2\sqrt{e}$. Under the block hypotheses, the decoded leakage difference $\mathcal D(\sigma) - \mathcal D(\tau)$ is positive semidefinite with trace $\varepsilon$ (**Positive Decoded Difference** <Ref id="17.8.6" label="§17.8.6" />), eliminating square-root amplification. Changing the decoder requires checking the all-input block-output condition anew.

The projected discrepancy $\delta$ includes the missing trace $\varepsilon$ and can also reflect changes of logical state or label weights. Zero leakage with an in-code Pauli flip still reaches trace-norm error $2$, and a conditional label error on a branch of mass $p$ can reach error $2\,p$, showing why $\delta$ must be tracked alongside $\varepsilon$. In the relay application, the code image includes the permanent $XY$ and $Y_1 W_1$ pairs while logical $Q$ on $W_2$ in a gap counts as data.

Bounding decoded logical closeness controls what an observer recovers from the code, yet it leaves the full physical regional entropy uncontrolled. Returning to the complete retained state on the marked triangle after one accepted tick, how do tag entropy, crossing-pair drops and relay data combine to determine the exact regional entropy change?

---

## 17.9 Entropy and Geometric Response {#17.9}

On the marked triangle, a realized deletion shrinks the minimum enabled separator by one lane. With deletion probability $q$ and proposed area per lane $\gamma_{\mathrm{lane}}$, the mean area change is $-\gamma_{\mathrm{lane}}q$. Yet what actually happens to the full physical von Neumann entropy $S(\rho_T)$ of each boundary region $T \in \{XY, YZ, ZW, WX\}$ after that first tick? Does regional entropy follow the shrinking separator downward, or can a smaller enabled cut accompany a strictly larger regional entropy?

The loss of a crossing Bell pair accounts for only part of the entropy response. First, the update branches from the closed seed $C$ into retention or one of three gaps, generating a fine classical tag entropy $J = h_2(q) + q\ln 3$ while the distributed history adds zero conditional entropy at tick one. Second, tracing the external reference $F$ leaves a conditional logical entropy shift $\eta_T q [S(X_{D_T Q}) - S(X_{D_T})]$ with $\eta_T=-1$ where $Q$ leaves and $\eta_T=+1$ where it arrives. Entanglement with a retained anchor can make the conditional entropy negative and reverse the sign of the shift.

We evaluate the exact first-tick regional entropy balance $\Delta_{\mathrm{tick}} S_T = J - q L + \eta_T q [S(X_{D_T Q}) - S(X_{D_T})]$ with $L = \ln 2$ under both history placements, reducing to $J - q L + \eta_T q S_Q$ when the relay is initially independent of the anchors. For a maximally mixed relay independent of the anchors, the $W$-side change equals $J$, while the $Y$-side response $h_2(q) + q\ln(3/4)$ is positive between zero and a unique interior crossing near $q \approx 0.925$ and negative above it. Comparing this exact discrete balance against the continuum requirements of the holographic first law marks clearly what a two-tick finite model does and does not supply.

---

### 17.9.1 Definition: First-Tick Preparation {#17.9.1}

:::tip[**First-Tick Preparation via Fine Records and Independent Relay Data**]
:::

The **first-tick preparation** is a closed seed $C$ with blank history and one common protected payload for all successor branches. Let $D$ denote the four anchors and $Q=Q_U$ the relay. A joint density $\rho_{FDQ}$ may correlate the anchors, relay and external reference $F$. The entropy calculation uses

$$
X=\operatorname{Tr}_F\rho_{FDQ},\qquad
\rho_{\mathrm{in}}=\lvert C,h_0\rangle\langle C,h_0\rvert\otimes X .
$$

Here $h_0=(0,\varnothing)$ is the blank history. The protected step leaves $X$ unchanged within each branch. With either history placement the visible graph distinguishes retention from each of the three gaps. The fine tag probabilities and their entropy in nats are

$$
p_C=1-q,\qquad p_{P_e}=q/3,\qquad
J=J_{\mathrm{tag}}=h_2(q)+q\ln 3 .
$$

The probabilities specify diagonal tag blocks $p_g X$. They impose no additional dephasing on the retained history. Let $L=L_{\mathrm{bit}}=\ln 2$. The flat crossing pairs contribute $(k+2)L$ initially and on retention, and $(k+1)L$ in a gap.

For a region $T$ let $D_T$ denote its two anchors. Define the side sign and the conditional relay entropy in the common payload by

$$
\eta_T=\begin{cases}
-1 & T\in\{XY,YZ\},\\
+1 & T\in\{ZW,WX\},
\end{cases}
\qquad
S(Q\mid D_T)_X=S(X_{D_TQ})-S(X_{D_T}).
$$

The independent specialization takes $\rho_{FDQ}$ to be a product of $\rho_D$ and $\rho_{FQ}$ in the indicated register order. Then $X=\rho_D\otimes\rho_Q$ with $\rho_Q=\operatorname{Tr}_F\rho_{FQ}$, and the conditional term reduces to $S_Q=S(\rho_Q)$. The relay may still be entangled with $F$.

Let $\sigma_T^{(0)}$ and $\sigma_T^{(1)}$ be the regional reductions after encoding the seed and the first output, respectively. The discrete entropy change is

$$
\Delta_{\mathrm{tick}} S_T=S(\sigma_T^{(1)})-S(\sigma_T^{(0)}).
$$

**Lean 4 (`QBDMathlib.Ch17.RelayEntropyDefs`):**

```lean
def bitCost := Real.log 2
def binary (q : ℝ) := -(q * Real.log q + (1-q) * Real.log (1-q))
def J (q : ℝ) := binary q + q * Real.log 3
def eta (r : Region) : ℝ := if onY r then -1 else 1
def fine (q : ℝ) (h : Label → History) (s : Tag) :=
  if s.2 = h s.1 then weight q none s.1 else 0
def blank (_ : Label) : History := (0,none)
def record (loc : Holder) (y : Label) := (Relay.tag loc false y).2

def forget {F I : Type} [Fintype F] (X : Op (F × I)) : Op I :=
  ∑ f, X.submatrix (Prod.mk f) (Prod.mk f)

def pin {I : Type} [DecidableEq I] (i : I) (X : Op Payload) : Op (I × Payload) :=
  fun u v => if u.1 = i ∧ v.1 = i then X u.2 v.2 else 0

def initial (X : Op Payload) : State := pin (.inl none, (0,none)) X
def tick {q : ℝ} (h₀ : 0 ≤ q) (h₁ : q ≤ 1) (loc : Holder) (X : Op Payload) :=
  layer h₀ h₁ loc false (pin none X)

def regional (r : Region) (X : State) :=
  let b := crossing r
  if onY r then vonNeumannEntropy (retained (code b) (pack b X))
  else vonNeumannEntropy (retained (exchange (code b)) (flipOp (code b) (pack b X)))

def change {q : ℝ} (h₀ : 0 ≤ q) (h₁ : q ≤ 1) (loc : Holder) (r : Region)
    (X : Op Payload) := regional r (tick h₀ h₁ loc X) - regional r (initial X)

def dataS (r : Region) (X : Op Payload) (c : Bool) :=
  if onY r then vonNeumannEntropy (yData (crossing r) c X)
  else vonNeumannEntropy (wData (crossing r) c X)

def conditional (r : Region) (X : Op Payload) :=
  dataS r X (onY r) - dataS r X (!onY r)
```

### 17.9.1.1 Commentary: Scope of First-Tick Preparation {#17.9.1.1}

:::info[**Physical Meaning of First-Tick Preparation through Fine Records and Independent Relay Data**]
:::

First-tick preparation fixes an initial closed seed $\lvert C, h_0\rangle$ with blank history and a common payload density $X = \operatorname{Tr}_F \rho_{FDQ}$ shared across every outgoing branch so that the discrete regional entropy shift $\Delta_{\mathrm{tick}} S_T$ separates cleanly by physical origin. The fine tag distribution $p_C = 1 - q$, $p_{P_e} = q / 3$ supplies the classical label entropy $J$, the flat crossing Bell pairs supply the geometric ancilla shift, and the conditional entropy $S(Q \mid D_T)_X = S(X_{D_T Q}) - S(X_{D_T})$ captures the logical payload transferred when a gap opens.

Correlations with the anchors can change the conditional entropy even for a classical mixture. If an anchor already records the basis value of a random relay bit, adding the bit supplies no further uncertainty. Under the independent preparation $\rho_{FDQ} = \rho_D \otimes \rho_{FQ}$, the conditional term reduces to $S(\rho_Q)$. The relay marginal can still be mixed, even maximally mixed when the relay forms a Bell pair with the external reference $F$.

---

### 17.9.2 Theorem: First-Tick Entropy Balance {#17.9.2}

:::info[**First-Tick Entropy Change from Fine Tags, Crossing Pairs and Relay Data**]
:::

Let the closed seed with blank history carry an arbitrary joint density $\rho_{FDQ}$ on a finite reference, four anchors and one relay qubit, with $X=\operatorname{Tr}_F\rho_{FDQ}$ common to every branch of the protected first tick, readable fine graph tags and flat crossing pairs under either history placement (**First-Tick Preparation** <Ref id="17.9.1" label="§17.9.1" />).

Then for $0\le q\le1$, $L=\ln2$, $J=h_2(q)+q\ln3$ and each region $T$ with retained anchors $D_T$, the regional entropy change in nats satisfies

$$
\begin{aligned}
\Delta_{\mathrm{tick}} S_T
&=J-qL+\eta_T q\bigl[S(X_{D_TQ})-S(X_{D_T})\bigr],\\
\eta_{XY}=\eta_{YZ}&=-1,\qquad \eta_{ZW}=\eta_{WX}=1 .
\end{aligned}
$$

In particular, for $\rho_{FDQ}=\rho_D\otimes\rho_{FQ}$ up to register order, the bracket is $S_Q=S(\operatorname{Tr}_F\rho_{FQ})$.

### 17.9.2.1 Commentary: Argument Outline {#17.9.2.1}

:::tip[**Structure of the First-Tick Entropy Balance Argument via Label and Conditional Entropies**]
:::

The proof proceeds by partition, separating the first-tick tag entropy from the sectorwise ancillary and conditional logical-data shifts across retained and erased regions to sum the exact regional entropy balance.

```text
• 17.9.2 Theorem First-Tick Entropy Balance  [by partition]
│
├── 17.9.3 Lemma: Fine Label Entropy
│   ├── 17.9.3.1 Proof: Fine Label Entropy
│   ├── 17.9.3.2 Validation: Lean 4 and Mathlib
│   └── 17.9.3.3 Commentary: Entropy of the First Outcome
│
├── 17.9.4 Lemma: Conditional History Entropy
│   ├── 17.9.4.1 Proof: Conditional History Entropy
│   ├── 17.9.4.2 Validation: Lean 4 and Mathlib
│   └── 17.9.4.3 Commentary: Redundancy of the First History
│
├── 17.9.5 Lemma: Ancillary Entropy Change
│   ├── 17.9.5.1 Proof: Ancillary Entropy Change
│   ├── 17.9.5.2 Validation: Lean 4 and Mathlib
│   └── 17.9.5.3 Commentary: Permanent and Conditional Pairs
│
├── 17.9.6 Lemma: Logical Entropy Change
│   ├── 17.9.6.1 Proof: Logical Entropy Change
│   ├── 17.9.6.2 Validation: Lean 4 and Mathlib
│   └── 17.9.6.3 Commentary: Sign of the Relay Contribution
│
└── 17.9.7 Proof: First-Tick Entropy Balance
    ├── 17.9.7.1 Example: Sign Change at Maximal Relay Entropy
    └── 17.9.7.2 Validation: Lean 4 and Mathlib
```

---

### 17.9.3 Lemma: Fine Label Entropy {#17.9.3}

:::info[**Fine Label Entropy as Binary Entropy Plus Conditional Gap Uncertainty**]
:::

Let $q\in\mathbb R$, let $h$ assign one history to each fine graph label, and set $p_C=1-q$, $p_{P_e}=q/3$, $p_{C_e}=0$ for $e=0,1,2$ and $w_{g,r}=p_g\mathbf1_{\{r=h(g)\}}$. Then the extended entropy $H(w)=-\sum_{g,r}\phi(w_{g,r})$, with $\phi(0)=0$ and $\phi(x)=x\ln|x|$ for $x\ne0$, satisfies

$$
H(w)=H(p)=h_2(q)+q\ln3,\qquad
h_2(q)=-\phi(q)-\phi(1-q).
$$

### 17.9.3.1 Proof: Fine Label Entropy {#17.9.3.1}

:::tip[**Label Entropy by Summation over Equal Gap Weights and Deterministic Histories**]
:::

**I. Weights by Closure Class**

The intact input has one retention outcome and three deletion outcomes (**Triangle Transition Row** <Ref id="17.6.7" label="§17.6.7" />). The restored labels $C_e$ require a preceding gap (**Gap Restoration** <Ref id="17.6.8" label="§17.6.8" />). For any function $f$ of the closure bit, summing first over the one assigned history per graph yields

$$
\begin{aligned}
\sum_{g,r}w_{g,r}f(c(g))
&=\sum_g p_g f(c(g))\\
&=(1-q)f(1)+\sum_{e=0}^2(q/3)f(0)
=(1-q)f(1)+qf(0).
\end{aligned}
$$

Taking $f=1$ yields total weight one for every real $q$. The weights are probabilities precisely for $0\le q\le1$.

**II. Contribution of the Three Gap Labels**

Since $\phi(0)=0$, the history sum at fixed $g$ contributes only $\phi(p_g)$, even when different graphs have the same history. Thus

$$
H(w)=-\sum_g\phi(p_g)=-\phi(1-q)-3\phi(q/3).
$$

For $q\ne0$ the real extension of the entropy summand uses $\ln|q|$ (**Product Entropy** <Ref id="16.7.6" label="§16.7.6" />). Consequently

$$
3\phi(q/3)=q\ln(|q|/3)
=q\ln|q|-q\ln3=\phi(q)-q\ln3 .
$$

**III. Endpoint Values and the Fine Entropy**

At $q=0$ the only nonzero weight is one, so $H(w)=0=h_2(0)$. At $q=1$ the retention term vanishes and the three gaps contribute $-3(1/3)\ln(1/3)=\ln3$. Substitution for the remaining values yields the same identity throughout,

$$
H(w)=H(p)=-\phi(1-q)-\phi(q)+q\ln3=h_2(q)+q\ln3 .
$$

On the probability interval the last term accounts for distinguishing the three gaps within the deletion outcome.

Q.E.D.

### 17.9.3.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.9.3.2}

:::note[**Lean 4 Encoding of Fine Label Entropy via Deterministic History Reduction**]
:::

Type-theoretic certification of the fine-tag Shannon entropy formula $J(q) = h_2(q) + q \ln 3$ established in **Fine Label Entropy** <Ref id="17.9.3" label="§17.9.3" /> proceeds via the following verification strategy:

1.  **Model:** The first-tick fine tag distribution, binary entropy $h_2(q)$, and fine entropy functional $J(q)$ from **First-Tick Preparation** <Ref id="17.9.1" label="§17.9.1" />.
2.  **Certified Claims:** The certified module proves that any closure-dependent observable averages to $(1 - q) f(\mathrm{true}) + q f(\mathrm{false})$ under the fine distribution, verifies normalization to $1$, shows that attaching any deterministic history map leaves Shannon entropy equal to the snapshot-weight entropy, and evaluates the fine entropy as $J(q)$ for **Fine Label Entropy** <Ref id="17.9.3" label="§17.9.3" />.
3.  **Scope Boundary:** All exported theorems are quantified over an arbitrary real parameter $q$ (with $0 \ln 0 = 0$ built into Shannon entropy) and an arbitrary deterministic function mapping graph labels to histories. Stochastic history assignments, multi-tick joint distributions, and quantum von Neumann entropies lie outside this classical single-tick certificate.

```lean
module

public import QBDMathlib.Ch17.RelayEntropyDefs

@[expose] public section
namespace QBDMathlib.Ch17.Relay.Entropy
open Matrix Marked QBDMathlib.Ch16 QBDMathlib.Ch16.Cut
open scoped Kronecker ComplexOrder
noncomputable section
set_option maxHeartbeats 1200000

theorem average (q : ℝ) (h : Label → History) (f : Bool → ℝ) :
    ∑ s, fine q h s * f (closed s.1) = (1-q)*f true + q*f false := by
  simp [fine,Fintype.sum_prod_type,ite_mul,Fintype.sum_sum_type,Fintype.sum_option,
    weight,closed,a,b,Slot]
  ring

theorem total (q : ℝ) (h : Label → History) : ∑ s, fine q h s = 1 := by
  simpa using average q h (fun _ => 1)

theorem history_eq (q : ℝ) (h : Label → History) :
    shannonEntropy (fine q h) = shannonEntropy (weight q none) := by
  simp [shannonEntropy,fine,Fintype.sum_prod_type,apply_ite Real.log,ite_mul]

theorem fine_entropy (q : ℝ) (h : Label → History) : shannonEntropy (fine q h) = J q := by
  rw [history_eq]
  by_cases e : q = 0
  · simp [e,shannonEntropy,Fintype.sum_sum_type,weight,a,b,J,binary]
  simp [shannonEntropy,Fintype.sum_sum_type,Fintype.sum_option,weight,a,b,J,binary,
    Slot,Real.log_div e (by norm_num : (3:ℝ) ≠ 0)]
  ring

end
end QBDMathlib.Ch17.Relay.Entropy
```

**Verification Summary:**

The algebraic fine-tag weights sum to unity, average any closure-dependent quantity with weights $1 - q$ and $q$, and satisfy the entropy formula $h_2(q) + q \ln 3$ independent of the deterministic history labeling, giving a probability distribution and its Shannon entropy for $0 \le q \le 1$. This identity applies only to the classical first-tick weights before combining with ancillary or payload entropies. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Fine Label Entropy** <Ref id="17.9.3" label="§17.9.3" />.

### 17.9.3.3 Commentary: Entropy of the First Outcome {#17.9.3.3}

:::info[**Separation of the Deletion Decision from the Choice of Gap**]
:::

Starting from the intact seed $C$, the first tick produces either retention at $C$ with probability $1 - q$ or one of three equally likely gaps $P_0, P_1, P_2$ each with probability $q / 3$. Grouping the three gap outcomes decomposes the fine label entropy cleanly into $H(p) = h_2(q) + q\ln 3$: the binary Shannon entropy $h_2(q)$ measures the uncertainty of whether a deletion occurs at all, and $q\ln 3$ measures the uniform three-way uncertainty of which slot is deleted, weighted by the deletion probability $q$.

Because the mapping $h$ assigns one deterministic history label to each fine graph snapshot, the joint weight $w_{g,r}$ shares the exact same nonzero entries as $p_g$. The classical label contribution $J = h_2(q) + q\ln 3$ therefore captures the complete fine-outcome uncertainty of the first tick without introducing any additional entropy term from the history register under either history placement choice.

---

### 17.9.4 Lemma: Conditional History Entropy {#17.9.4}

:::info[**Zero Conditional Entropy from Graph-Determined Visible History**]
:::

Let $0\le q\le1$ and let $G,R$ denote the visible graph and history read in the tag basis after the first tick from the intact seed with a common payload density $X$. Then for either history holder the classical conditional entropy is

$$
H(R\mid G)=H(G,R)-H(G)=0 .
$$

### 17.9.4.1 Proof: Conditional History Entropy {#17.9.4.1}

:::tip[**History Reduction by Contraction of Environmental Records at Fixed Graph Label**]
:::

**I. Preparation and History Assignment**

The common payload may be $X=\operatorname{Tr}_F\rho_{FDQ}$ for an arbitrary joint density (**First-Tick Preparation** <Ref id="17.9.1" label="§17.9.1" />). With $J_f v=\lvert f\rangle\otimes v$ for a reference basis, $X=\sum_f J_f^\dagger\rho_{FDQ}J_f$ is positive and

$$
\operatorname{Tr}X=\operatorname{Tr}\left(\rho_{FDQ}\sum_f J_f J_f^\dagger\right)
=\operatorname{Tr}\rho_{FDQ}=1 .
$$

Write $h_*=(0,\varnothing)$ for the blank. On possible first outputs the tick history is $h_1(C)=(1,\varnothing)$ and $h_1(P_e)=(0,e)$ (**Marked Network** <Ref id="17.6.1" label="§17.6.1" />). The visible history $h(g)$ and environmental history $\eta(g)$ are respectively $(h_1(g),h_*)$ for retained history and $(h_*,h_1(g))$ for external history. Values assigned to restored labels carry zero first-tick weight.

**II. Diagonal Blocks and Surviving Coherence**

Let $s_g=(g,h(g))$. The input is supported only at $C$, so all contributing paths start at the same graph. The selected paths carry the unchanged payload and the environmental trace tests equality of their assigned histories (**Transition Weights** <Ref id="17.7.9" label="§17.7.9" />). For any complex payload operator $X$ the output $Z$ therefore satisfies

$$
Z_{s_g,s_j}
=\sqrt{p_g}\sqrt{p_j}\,\langle\eta(j)\mid\eta(g)\rangle X,
\qquad Z_{s_g,s_g}=p_g X .
$$

Rows and columns at unassigned tags vanish. In particular $Z_{s,s}=w_sX$ with $w_{g,r}=p_g\mathbf1_{\{r=h(g)\}}$. At the seed only $(C,h_*)$ carries $X$. Retained history permits nonzero mixed blocks because every environmental history is blank. With external history the four possible first outputs have distinct environmental histories.

**III. Probabilities of the Tag Readout**

For each environmental value $e$ put $v_e=\sum_{g:\eta(g)=e}\sqrt{p_g}\lvert s_g\rangle$. The block formula yields

$$
Z=\sum_e v_e v_e^\dagger\otimes X,\qquad
\operatorname{Tr} Z=\sum_s w_s\operatorname{Tr}X=\operatorname{Tr}X .
$$

Each summand is positive for $X\succeq0$, and the trace identity uses the unit total weight (**Fine Label Entropy** <Ref id="17.9.3" label="§17.9.3" />). For a density the tag probabilities are therefore $\operatorname{Tr}Z_{s,s}=w_s$.

**IV. Conditional Entropy of the Readout**

For each $g$ with $p_g>0$, the conditional history probabilities are $w_{g,r}/p_g=\mathbf1_{\{r=h(g)\}}$. Their entropy is zero. Graphs with $p_g=0$ contribute zero without division. Equivalently, the deterministic assignment preserves the fine entropy (**Fine Label Entropy** <Ref id="17.9.3" label="§17.9.3" />), so

$$
H(G,R)-H(G)=H(w)-H(p)=0 .
$$

The difference of extended sums also vanishes for all real $q$. The conditional probability interpretation uses the probability interval and concerns the diagonal readout alone.

Q.E.D.

### 17.9.4.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.9.4.2}

:::note[**Lean 4 Encoding of Conditional History Entropy via First-Tick Block Structure**]
:::

Type-theoretic certification of the vanishing conditional history entropy and first-tick block-density preservation established in **Conditional History Entropy** <Ref id="17.9.4" label="§17.9.4" /> proceeds via the following verification strategy:

1.  **Model:** The initial seed state, first-tick protected layer output, fine tag weights, and reference-trace map from **First-Tick Preparation** <Ref id="17.9.1" label="§17.9.1" />, building on **Fine Label Entropy** <Ref id="17.9.3" label="§17.9.3" />.
2.  **Certified Claims:** The certified module proves that the conditional history entropy difference vanishes for either record-holder mode, verifies that diagonal masking, sector pinning, the first-tick layer, and reference partial trace preserve positive semidefiniteness (and unit trace where normalized), and computes the exact scalar-weighted tag blocks of both the initial state and the first-tick output for **Conditional History Entropy** <Ref id="17.9.4" label="§17.9.4" />.
3.  **Scope Boundary:** The zero conditional-entropy identity holds for any real $q$ and either record-holder mode; positive semidefiniteness of the first-tick state requires $q \in [0, 1]$ and positive semidefiniteness of the payload matrix, whereas the block formulas hold for arbitrary payload matrices and reference-trace density preservation holds for any finite reference type $F$ and finite system index type $I$. Subsequent ticks where multiple histories can share a graph snapshot lie outside this first-tick certificate.

```lean
module

public import QBDMathlib.Ch17.L17_9_3_FineEntropy

@[expose] public section
namespace QBDMathlib.Ch17.Relay.Entropy
open Matrix Marked QBDMathlib.Ch16 QBDMathlib.Ch16.Cut
open scoped Kronecker ComplexOrder
noncomputable section
set_option maxHeartbeats 1200000

theorem history_zero (q : ℝ) (loc : Holder) :
    shannonEntropy (fine q (record loc)) - shannonEntropy (weight q none) = 0 := by
  rw [history_eq,sub_self]

theorem mask {I : Type} [Fintype I] [DecidableEq I] {X : Op I} (hx : X.PosSemidef)
    (P : I → Prop) [DecidablePred P] :
    (show Op I from fun i j => if P i ∧ P j then X i j else 0).PosSemidef := by
  let D : Op I := diagonal fun i => if P i then 1 else 0
  convert hx.mul_mul_conjTranspose_same D using 1
  ext i j
  by_cases hi : P i <;> by_cases hj : P j <;>
    simp [D,Matrix.diagonal_mul,Matrix.mul_diagonal,hi,hj]

theorem pin_psd {I : Type} [Fintype I] [DecidableEq I] (i : I) {X : Op Payload}
    (hx : X.PosSemidef) : (pin i X).PosSemidef :=
  mask (hx.submatrix (Prod.snd : I × Payload → Payload)) (fun z => z.1 = i)

variable {q : ℝ} (h₀ : 0 ≤ q) (h₁ : q ≤ 1) (loc : Holder)

theorem tick_psd {X : Op Payload} (hx : X.PosSemidef) :
    (tick h₀ h₁ loc X).PosSemidef := by
  let M := U h₀ h₁ loc * pin none X * (U h₀ h₁ loc)ᴴ
  let f (i : Tag × Payload) := path i.1.1 i.2
  let P (e : History) (i : Tag × Payload) :=
    i.1 = Relay.tag loc false i.1.1 ∧ env loc false i.1.1 = e
  have hm : M.PosSemidef := (pin_psd none hx).mul_mul_conjTranspose_same _
  have eq : tick h₀ h₁ loc X = ∑ e : History, (show State from fun i j =>
      if P e i ∧ P e j then M (f i) (f j) else 0) := by
    ext i j
    rw [Matrix.sum_apply,Finset.sum_eq_single (env loc false i.1.1)]
    · simp only [tick,layer,P,f,M,and_true,eq_comm]
    · intro e _ he
      simp [P,Ne.symm he]
    · simp
  rw [eq]
  exact posSemidef_sum _ fun e _ => mask (hm.submatrix f) (P e)

theorem tick_block (X : Op Payload) (s : Tag) :
    block (tick h₀ h₁ loc X) s = (fine q (record loc) s : ℂ) • X := by
  rcases s with ⟨y,h⟩
  by_cases he : h = record loc y
  · subst h
    change block (layer h₀ h₁ loc false (pin none X)) (Relay.tag loc false y) = _
    rw [weighted]
    ext i j
    cases y <;> simp [fine,predLabel,pin,weight]
  · ext i j
    have hn : (y,h) ≠ Relay.tag loc false y := fun e => he (congrArg Prod.snd e)
    rw [block,submatrix_apply]
    simp [tick,layer,hn,fine,he]

theorem initial_block (X : Op Payload) (s : Tag) :
    block (initial X) s = (fine 0 blank s : ℂ) • X := by
  ext i j
  rcases s with ⟨(g|e),h⟩
  · cases g <;> simp [block,initial,pin,fine,blank,weight,a,b,apply_ite Complex.ofReal,ite_mul]
  · simp [block,initial,pin,fine,weight]

theorem forget_density {F I : Type} [Fintype F] [Fintype I] {X : Op (F × I)}
    (hx : X.PosSemidef ∧ X.trace = 1) :
    (forget X).PosSemidef ∧ (forget X).trace = 1 := by
  refine ⟨posSemidef_sum _ fun f _ => hx.1.submatrix _, ?_⟩
  rw [forget,trace_sum,← hx.2]
  simp only [Matrix.trace,Fintype.sum_prod_type,diag_apply,submatrix_apply]

theorem state_trace {X : Op Payload} (ht : X.trace = 1) {Z : State}
    {p : ℝ} {h : Label → History}
    (hb : ∀ s, block Z s = (fine p h s : ℂ) • X) : Z.trace = 1 := by
  have eq : Z.trace = ∑ s, (block Z s).trace := by
    simp only [Matrix.trace,Fintype.sum_prod_type,diag_apply,block,submatrix_apply]
  simp only [eq,hb,trace_smul,ht,smul_eq_mul,mul_one,← Complex.ofReal_sum,total,Complex.ofReal_one]

end
end QBDMathlib.Ch17.Relay.Entropy
```

**Verification Summary:**

At the first tick, the history register is uniquely determined by the fine graph snapshot, so the algebraic conditional entropy difference vanishes for any real $q$ (giving zero conditional Shannon entropy for $0 \le q \le 1$), while for $0 \le q \le 1$ the protected step preserves positive semidefiniteness (and yields a normalized density state when the payload is positive semidefinite with unit trace) with diagonal tag blocks equal to scalar multiples of the payload. This redundancy is specific to the first tick from a fixed blank-history seed and does not extend automatically to multi-tick histories. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Conditional History Entropy** <Ref id="17.9.4" label="§17.9.4" />.

### 17.9.4.3 Commentary: Redundancy of the First History {#17.9.4.3}

:::info[**History Determined by the Fine Snapshot at the First Tick**]
:::

After the first tick from the intact seed $C$, the visible graph snapshot $G$ determines the visible history register $R$ uniquely under either history placement. When the observer retains the history, retention at $C$ pairs exclusively with $(1, \varnothing)$ and each gap $P_e$ pairs exclusively with $(0, e)$; when the environment holds the history, every reachable snapshot pairs with the constant blank history $(0, \varnothing)$. In both placements the classical conditional Shannon entropy $H(R \mid G) = H(G, R) - H(G)$ vanishes identically.

Physically, this zero conditional entropy means the visible history carries no independent classical randomness beyond the fine graph tag at tick one. Moving the history register between the observer and the environment therefore leaves the first-tick entropy balance completely unchanged, even though it alters which microscopic records remain locally visible on the boundary ports after encoding.

---

### 17.9.5 Lemma: Ancillary Entropy Change {#17.9.5}

:::info[**Mean Ancillary Entropy Loss due to Removal of a Crossing Bell Pair**]
:::

Let $T\in\{XY,YZ,ZW,WX\}$, let $k$ indicate separation of $X,Y$, and let $w_s$ be the first-tick fine tag weights for either history holder at $0\le q\le1$. Then the mean change of the crossing ancilla entropy from the intact seed is

$$
\sum_s w_s H(\mu_{T,s})-(k+2)\ln2=-q\ln2 ,
$$

where $\mu_{T,s}$ is the ancillary probability vector at tag $s$ on the cut of $T$.

### 17.9.5.1 Proof: Ancillary Entropy Change {#17.9.5.1}

:::tip[**Mean Entropy Change by Closure Weighting of Flat Spectra**]
:::

**I. Entropy of a Single Sector**

The tagged encoding pairs orthonormal local columns with equal amplitude $1/\sqrt d$ (**Tagged Isometry** <Ref id="17.7.4" label="§17.7.4" />). The crossing rank for closure $c$ is $d=2^{1+c+k}$ (**Reference and Relay Recovery** <Ref id="17.7.7" label="§17.7.7" />). Contracting the opposite columns sets the two Bell indices equal, so the ancillary state has $d$ eigenvalues $1/d$. Its entropy in nats is

$$
H(\mu_{T,s})=-\sum_{i=1}^d\frac1d\ln\frac1d
=-d\frac1d(-\ln d)=(1+c+k)\ln2 .
$$

**II. Contributions on the Two Cuts**

The regions $XY,ZW$ have $k=0$ and $YZ,WX$ have $k=1$ (**Unique Minimum** <Ref id="17.6.5" label="§17.6.5" />). The intact seed and retention both have $c=1$, while each gap has $c=0$. With $L=\ln2$ the ranks and entropies are

$$
\begin{array}{c|cc|cc}
T & d_{\mathrm{closed}} & d_{\mathrm{gap}} & H_{\mathrm{closed}} & H_{\mathrm{gap}}\\ \hline
XY,ZW &4&2&2L&L\\
YZ,WX &8&4&3L&2L
\end{array}
$$

The retention weight is $1-q$ and the three gap weights total $q$ for either history assignment (**Fine Label Entropy** <Ref id="17.9.3" label="§17.9.3" />). Thus the two means are $(1-q)2L+qL=(2-q)L$ and $(1-q)3L+2qL=(3-q)L$, respectively.

**III. Subtraction of the Seed Contribution**

In both cases the change is

$$
\begin{aligned}
(1-q)(k+2)L+q(k+1)L-(k+2)L
&=q\bigl((k+1)-(k+2)\bigr)L\\
&=-qL .
\end{aligned}
$$

The enabled minimum has lane count $N_T(g)=k+1+c(g)$ (**Unique Minimum** <Ref id="17.6.5" label="§17.6.5" />). Weighting that count by any real factor $\gamma$ yields the parallel identity

$$
\sum_{s=(g,r)} w_s N_T(g)\gamma-(k+2)\gamma
=\bigl((1-q)(k+2)+q(k+1)-(k+2)\bigr)\gamma=-q\gamma .
$$

Both weighted identities hold algebraically for real $q$. The mean entropy interpretation uses $0\le q\le1$, and the proposed area uses $\gamma=\gamma_{\mathrm{lane}}>0$.

Q.E.D.

### 17.9.5.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.9.5.2}

:::note[**Lean 4 Encoding of Ancillary Entropy Change via Flat Bell-Rank Averaging**]
:::

Type-theoretic certification of the mean ancillary entropy shift $-q \ln 2$ established in **Ancillary Entropy Change** <Ref id="17.9.5" label="§17.9.5" /> proceeds via the following verification strategy:

1.  **Model:** The flat Bell-pair ancillary spectrum of the protected relay code, crossing-lane count, bit cost $L = \ln 2$, and fine first-tick weights from **First-Tick Preparation** <Ref id="17.9.1" label="§17.9.1" /> and **Fine Label Entropy** <Ref id="17.9.3" label="§17.9.3" />.
2.  **Certified Claims:** The certified module proves that each sector's ancillary Shannon entropy equals its crossing-lane count times $\ln 2$, evaluates the mean first-tick ancillary entropy change relative to the initial $(k + 2)\ln 2$ value as $-q \ln 2$, and establishes the corresponding linear area-weight change $-\gamma q$ for any real weight $\gamma$ in **Ancillary Entropy Change** <Ref id="17.9.5" label="§17.9.5" />.
3.  **Scope Boundary:** All exported theorems are quantified over arbitrary real $q$ (and arbitrary real $\gamma$ for the area-weight form), either record-holder mode, and all four finite boundary regions $r$. The calculation relies on the uniform Bell-rank spectrum $d_{k,c} = 2^{k+1+c}$ and first-tick closure probabilities; non-uniform entanglement spectra and multi-tick averages lie outside this certificate.

```lean
module

public import QBDMathlib.Ch17.L17_9_3_FineEntropy

@[expose] public section
namespace QBDMathlib.Ch17.Relay.Entropy
open Matrix Marked QBDMathlib.Ch16 QBDMathlib.Ch16.Cut
open scoped Kronecker ComplexOrder
noncomputable section
set_option maxHeartbeats 1200000

theorem flat (r : Region) (s : Tag) :
    shannonEntropy ((code (crossing r)).μ s) = (lanes r s.1 : ℝ) * bitCost := by
  let c := code (crossing r)
  have e (j : D c s) : Real.log (c.μ s j) = -Real.log (rankBell (crossing r) (closed s.1)) :=
    Real.log_inv _
  change shannonEntropy (c.μ s) = _
  have hk : (crossing r).toNat = k r := by cases r <;> rfl
  simp only [shannonEntropy_eq_neg_sum,e,← Finset.sum_mul,c.norm,one_mul,neg_neg,
    (dimensions (crossing r) (closed s.1)).2,hk,Nat.cast_pow,Real.log_pow,lanes,bitCost,
    Nat.cast_ofNat]

theorem ancillary (q : ℝ) (loc : Holder) (r : Region) :
    (∑ s, fine q (record loc) s * shannonEntropy ((code (crossing r)).μ s)) -
      ((k r : ℝ)+2)*bitCost = -q*bitCost := by
  simp_rw [flat]
  unfold lanes
  rw [average q _ (fun c => ((k r + 1 + c.toNat : ℕ) : ℝ)*bitCost)]
  simp
  ring

theorem area (q γ : ℝ) (loc : Holder) (r : Region) :
    (∑ s, fine q (record loc) s * ((lanes r s.1 : ℝ)*γ)) -
      ((k r : ℝ)+2)*γ = -γ*q := by
  unfold lanes
  rw [average q _ (fun c => ((k r + 1 + c.toNat : ℕ) : ℝ)*γ)]
  simp
  ring

end
end QBDMathlib.Ch17.Relay.Entropy
```

**Verification Summary:**

Because permanent crossing pairs cancel between the initial closed seed and the first-tick sectors, opening a gap with total probability $q$ removes one crossing Bell pair on average and lowers the mean ancillary entropy by exactly $q \ln 2$ for every boundary region. This cancellation depends on the flat Bell-pair spectrum of the relay code and does not include the logical payload contribution. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Ancillary Entropy Change** <Ref id="17.9.5" label="§17.9.5" />.

### 17.9.5.3 Commentary: Permanent and Conditional Pairs {#17.9.5.3}

:::info[**Cancellation of the Permanent Pair in the Mean Entropy Change**]
:::

On every allowed cut $T \in \{XY, YZ, ZW, WX\}$, the permanent Bell pairs crossing the boundary partition contribute $(k + 1)\ln 2$ equally to the initial closed seed, to the retained branch $C$, and to every gap branch $P_e$. Subtracting the initial crossing ancilla entropy $(k + 2)\ln 2$ from the first-tick weighted average $\sum_s w_s H(\mu_{T,s})$ cancels every permanent pair identically across all four regions, removing all dependence on the boundary separation indicator $k$.

Only the conditional $Y_2 W_2$ Bell pair, which crosses the cut at closure ($c = 1$) and disappears in a gap ($c = 0$), survives the subtraction between tick one and tick zero. Because a gap opens with total probability $q$, the mean ancillary entropy changes by exactly $-q\ln 2$, isolating the geometric cost of losing one crossing Bell pair per deletion event independently of which allowed boundary region $T$ is chosen for the cut.

---

### 17.9.6 Lemma: Logical Entropy Change {#17.9.6}

:::info[**Signed Regional Entropy Change from the Conditional Entropy of the Relay**]
:::

Let $X$ be the common density of the four anchors $D$ and relay $Q$ on the first tick, with $0\le q\le1$, and let $S_T(c)$ denote the entropy of the logical data in region $T$ at closure $c$. Then the weighted change from the intact seed satisfies

$$
(1-q)S_T(1)+qS_T(0)-S_T(1)
=\eta_T q\bigl[S(X_{D_T Q})-S(X_{D_T})\bigr],
\qquad
\eta_T=
\begin{cases}
-1 & T=XY,YZ,\\
+1 & T=ZW,WX .
\end{cases}
$$

### 17.9.6.1 Proof: Logical Entropy Change {#17.9.6.1}

:::tip[**Conditional Entropy by Comparing Anchor Marginals with and without the Relay**]
:::

**I. Two Marginals of the Common Payload**

The diagonal tag blocks have the same payload $X$ multiplied by the individual tag weights (**Conditional History Entropy** <Ref id="17.9.4" label="§17.9.4" />). Let $a$ index the anchor pair $D_T$ and $b$ the remaining pair, permuting the four anchor coordinates into this order. The sector contractions trace over the opposite data indices (**Reference and Relay Recovery** <Ref id="17.7.7" label="§17.7.7" />). With $u,v$ indexing the relay, the data with and without $Q$ therefore have entries

$$
\begin{aligned}
(X_{D_T Q})_{(a,u),(a',v)}
&=\sum_b X_{(a,b,u),(a',b,v)},\\
(X_{D_T})_{a,a'}
&=\sum_{b,u} X_{(a,b,u),(a',b,u)}
=\sum_u(X_{D_T Q})_{(a,u),(a',u)} .
\end{aligned}
$$

A singleton data factor on the side without $Q$ contributes just one index and leaves the spectrum unchanged. Both marginals are computed from the same $X$, even at zero branch weight.

**II. Direction of the Transfer**

The relay is on the $Y$ side when closed and the $W$ side in a gap (**Port Capacity** <Ref id="17.7.5" label="§17.7.5" />). Write $S_+=S(X_{D_T Q})$ and $S_-=S(X_{D_T})$ for the two entropies at fixed $T$. The $Y$ regions lose the relay upon deletion and the $W$ regions gain it,

$$
\begin{array}{c|cc|c}
T&S_T(1)&S_T(0)&S_T(0)-S_T(1)\\ \hline
XY,YZ&S_+&S_-&-(S_+-S_-)\\
ZW,WX&S_-&S_+&S_+-S_-
\end{array}
$$

The sign describes the direction of transfer. The conditional entropy $S_+-S_-$ itself may have either sign.

**III. Change under the First-Tick Weights**

Summing over the two closure classes assigns weights $1-q,q$ (**Fine Label Entropy** <Ref id="17.9.3" label="§17.9.3" />). Subtraction of the closed value yields

$$
\begin{aligned}
(1-q)S_T(1)+qS_T(0)-S_T(1)
&=q(S_T(0)-S_T(1))\\
&=\eta_T q(S_+-S_-)
=\eta_T q S(Q\mid D_T)_X .
\end{aligned}
$$

The rearrangement holds for arbitrary real $q$ and any common pair of scalar values, including the data expressions evaluated on an arbitrary payload operator. The entropy interpretation uses a density and probability weights.

**IV. Independent Preparation**

Suppose additionally that the anchors are independent of the reference and relay together (**First-Tick Preparation** <Ref id="17.9.1" label="§17.9.1" />). Tracing out $F$ in $\rho_D\otimes\rho_{FQ}$ yields $X=A\otimes R$ with $A=\rho_D$ and $R=\operatorname{Tr}_F\rho_{FQ}$. In part I the joint entry then factors as

$$
\sum_b A_{(a,b),(a',b)}R_{uv}=(A_T)_{aa'}R_{uv},
\qquad A_T=\operatorname{Tr}_{D_{T^c}} A .
$$

The same formula holds for arbitrary product operators. Summing over $u=v$ yields $A_T\operatorname{Tr}R=A_T$ for trace-one $R$. For densities, $A_T$ is positive as a sum of positive compressions and has trace $\sum_{a,b}A_{(a,b),(a,b)}=1$. The eigenvalues of $A_T\otimes R$ are the products of the two eigenvalue families in the tensor product eigenbasis. Entropy additivity for these probability weights (**Product Entropy** <Ref id="16.7.6" label="§16.7.6" />) yields

$$
S(Q\mid D_T)_X=S(A_T\otimes R)-S(A_T)
=S(A_T)+S(R)-S(A_T)=S(R).
$$

Thus the independent preparation yields the signed change $\eta_T q S_Q$ with $S_Q=S(R)$, allowing entanglement between $F$ and $Q$.

Q.E.D.

### 17.9.6.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.9.6.2}

:::note[**Lean 4 Encoding of Logical Entropy Change via Product-State Marginal Additivity**]
:::

Type-theoretic certification of the logical payload entropy shift $\eta_T q S(Q \mid D_T)_X$ and its product-state specialization $\eta_T q S(Q)$ established in **Logical Entropy Change** <Ref id="17.9.6" label="§17.9.6" /> proceeds via the following verification strategy:

1.  **Model:** The region-side sign $\eta_T$, regional data-entropy functional, conditional relay entropy, and anchor-relay tensor products from **First-Tick Preparation** <Ref id="17.9.1" label="§17.9.1" />.
2.  **Certified Claims:** The certified module proves that anchor reduction preserves density matrices, shows that the regional data marginal of a product state $A \otimes Q$ factors as $A_T \otimes Q$ on the relay side and reduces to $A_T$ on the opposite side, proves that the conditional entropy reduces to $S(Q)$ on independent product preparations, and establishes both the general conditional logical shift $\eta_T q S(Q \mid D_T)_X$ and the product specialization $\eta_T q S(Q)$ for **Logical Entropy Change** <Ref id="17.9.6" label="§17.9.6" />.
3.  **Scope Boundary:** The general common-payload shift identity holds for arbitrary real $q$, all four boundary regions $r$, and any complex payload matrix $X$ without requiring product form, positivity, or unit trace; the product-state reduction to $S(Q)$ requires density matrices $A$ on anchors and $Q$ on the relay qubit in product form $A \otimes Q$ (with the opposite-side reduction requiring only unit trace on $Q$). Correlated anchor-relay states retain the conditional entropy term rather than reducing to $S(Q)$.

```lean
module

public import QBDMathlib.Ch17.L17_9_4_History
public import QBDMathlib.Ch17.RelayEntropyProduct

@[expose] public section
namespace QBDMathlib.Ch17.Relay.Entropy
open QBDMathlib.Core.Matrix
open Matrix Marked QBDMathlib.Ch16 QBDMathlib.Ch16.Cut
open scoped Kronecker ComplexOrder
noncomputable section
set_option maxHeartbeats 1200000

def anchorOrder (b y : Bool) : Anchors ≃ Anchors :=
  (if y then Equiv.prodComm Pair Pair else Equiv.refl Anchors).trans (order b).symm

def localD (b y : Bool) (A : Op Anchors) :=
  forget (A.submatrix (anchorOrder b y) (anchorOrder b y))

def dropUnit : DL false ≃ Pair where
  toFun := Prod.fst
  invFun i := (i,0)
  left_inv := by rintro ⟨i,j⟩; simp [Subsingleton.elim j 0]
  right_inv _ := rfl

variable {A : Op Anchors} {Q : Op Bit}

theorem local_density (b y : Bool) (ha : IsDensity A) : IsDensity (localD b y A) := by
  exact forget_density ⟨ha.1.submatrix _,(trace_perm _ _).trans ha.2⟩

theorem y_joint (b : Bool) :
    yData b true (A ⊗ₘ Q) = localD b true A ⊗ₘ Q := by
  ext i j
  simp [yData,parts,splitBit,localD,forget,anchorOrder,Fintype.sum_prod_type,O,
    tensor,kroneckerMap_apply,add_mul]

theorem w_joint (b : Bool) :
    wData b false (A ⊗ₘ Q) = localD b false A ⊗ₘ Q := by
  ext i j
  simp [wData,parts,splitBit,localD,forget,anchorOrder,Fintype.sum_prod_type,O,
    tensor,kroneckerMap_apply,add_mul]

theorem y_alone (b : Bool) (ht : Q.trace = 1) :
    yData b false (A ⊗ₘ Q) = (localD b true A).submatrix dropUnit dropUnit := by
  ext i j
  simp [yData,parts,splitBit,localD,forget,anchorOrder,Fintype.sum_prod_type,O,
    tensor,kroneckerMap_apply,dropUnit,← Finset.mul_sum,
    show ∑ i : Fin 2, Q i i = 1 from ht]

theorem w_alone (b : Bool) (ht : Q.trace = 1) :
    wData b true (A ⊗ₘ Q) = (localD b false A).submatrix dropUnit dropUnit := by
  ext i j
  simp [wData,parts,splitBit,localD,forget,anchorOrder,Fintype.sum_prod_type,O,
    tensor,kroneckerMap_apply,dropUnit,← Finset.mul_sum,
    show ∑ i : Fin 2, Q i i = 1 from ht]

theorem independent (r : Region) (ha : IsDensity A) (hq : IsDensity Q) :
    conditional r (A ⊗ₘ Q) = vonNeumannEntropy Q := by
  have hd := local_density (crossing r) (onY r) ha
  unfold conditional dataS
  cases he : onY r <;> rw [he] at hd <;>
    simp only [ite_true,Bool.false_eq_true,ite_false]
  · change vonNeumannEntropy (wData _ false _) - vonNeumannEntropy (wData _ true _) = _
    rw [w_joint,w_alone _ hq.2,entropy_perm,
      additive hd.1.isHermitian hq.1.isHermitian hd.2 hq.2,add_sub_cancel_left]
  · change vonNeumannEntropy (yData _ true _) - vonNeumannEntropy (yData _ false _) = _
    rw [y_joint,y_alone _ hq.2,entropy_perm,
      additive hd.1.isHermitian hq.1.isHermitian hd.2 hq.2,add_sub_cancel_left]

theorem common (q : ℝ) (r : Region) (X : Op Payload) :
    (1-q)*dataS r X true + q*dataS r X false - dataS r X true =
    eta r * q * conditional r X := by
  unfold eta conditional
  cases onY r <;> simp <;> ring

theorem matter (q : ℝ) (r : Region) (ha : IsDensity A) (hq : IsDensity Q) :
    (1-q)*dataS r (A ⊗ₘ Q) true + q*dataS r (A ⊗ₘ Q) false - dataS r (A ⊗ₘ Q) true =
    eta r * q * vonNeumannEntropy Q := by
  rw [common,independent r ha hq]

end
end QBDMathlib.Ch17.Relay.Entropy
```

**Verification Summary:**

Moving the relay qubit across the cut with probability $q$ changes the mean logical data entropy by $\eta_T q S(Q \mid D_T)_X$, which simplifies to $\eta_T q S(Q)$ with opposite signs on the $Y$ and $W$ sides when the anchors and relay are prepared independently. This module treats only the logical data marginals and does not yet assemble the full regional von Neumann entropy with label and ancillary contributions. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **Logical Entropy Change** <Ref id="17.9.6" label="§17.9.6" />.

### 17.9.6.3 Commentary: Sign of the Relay Contribution {#17.9.6.3}

:::info[**Opposite Logical Entropy Shifts on the Two Sides of the Cut**]
:::

When a deletion occurs with probability $q$, the protected relay transfers the routed qubit $Q$ out of regions containing $Y$ ($XY$ and $YZ$, with $\eta_T = -1$) and into regions containing $W$ ($ZW$ and $WX$, with $\eta_T = +1$), while retention leaves $Q$ on the $Y$ side. Taking the weighted difference $(1 - q) S_T(1) + q S_T(0) - S_T(1)$ from the intact seed therefore multiplies the conditional entropy $S(X_{D_T Q}) - S(X_{D_T})$ by $-q$ on the $Y$ side and by $+q$ on the $W$ side.

The sign of the entropy change also depends on which anchors accompany the relay. For a Bell pair between $Q$ and an anchor in $T$, adding $Q$ completes a pure pair and lowers the logical entropy by $\ln 2$. Removing $Q$ leaves a mixed anchor and raises it by the same amount. Complementary regions gain and lose the same qubit, but their conditional entropies can differ, so their logical entropy changes need not cancel.

---

### 17.9.7 Proof: First-Tick Entropy Balance {#17.9.7}

:::tip[**Assembly of the Regional Entropy Step from the Two Holder Sectors**]
:::

**I. Tag Weights under Both History Placements**

The unchanged branch action commutes with tracing $F$. In a diagonal successor block the two amplitudes multiply to $p_g$ and the payload is $p_g X$. Retention has weight $1-q$ and each gap has weight $q/3$. The initial tag is certain, so the increase in label entropy is (**Fine Label Entropy** <Ref id="17.9.3" label="§17.9.3" />)

$$
-(1-q)\ln(1-q)-3(q/3)\ln(q/3)
=h_2(q)+q\ln3=J .
$$

The convention $0\ln0=0$ covers both endpoints. With distributed history the visible record is $(1,\varnothing)$ on retention and $(0,e)$ for gap $P_e$. With external history it is blank. In either case one record has conditional probability one at every occupied graph, hence $H(R\mid G)=\sum_{g:p_g>0}p_g(-\ln1)=0$ (**Conditional History Entropy** <Ref id="17.9.4" label="§17.9.4" />). This concerns tag probabilities and requires no extra measurement of the retained history.

**II. Ancillary and Logical Changes**

The regional entropy splits into label entropy, mean logical entropy and mean ancillary entropy because both sides record the sectors (**Recorded-Sector Entropy** <Ref id="16.7.2" label="§16.7.2" />). For separation indicator $k$, the crossing pairs have entropy $(k+2)L$ on closure and $(k+1)L$ in a gap (**Ancillary Entropy Change** <Ref id="17.9.5" label="§17.9.5" />). Their change is

$$
(1-q)(k+2)L+3(q/3)(k+1)L-(k+2)L=-qL .
$$

The relay is on the $Y$ side at closure and on the $W$ side in a gap (**Sectorwise Transfer of Logical Access** <Ref id="17.7.2" label="§17.7.2" />). Let $A=S(X_{D_T})$ and $B=S(X_{D_TQ})$. Subtracting the initial logical contribution on each side yields (**Logical Entropy Change** <Ref id="17.9.6" label="§17.9.6" />)

$$
\begin{aligned}
T=XY,YZ:\quad &(1-q)B+qA-B=-q(B-A),\\
T=ZW,WX:\quad &(1-q)A+qB-A=q(B-A).
\end{aligned}
$$

Thus $B-A$ is a conditional entropy for the actual retained anchors and may depend on the region.

**III. Balance and Independent Preparation**

Adding the three changes yields $J-qL+\eta_Tq(B-A)$. For the product preparation $X_{D_TQ}=\rho_{D_T}\otimes\rho_Q$. The product eigenvalues $\lambda_i\mu_j$ have normalized factors, so entropy additivity (**Product Entropy** <Ref id="16.7.6" label="§16.7.6" />) yields

$$
B-A=H(\lambda)+H(\mu)-H(\lambda)=S_Q .
$$

The enabled count changes in mean by $-q$ from the closed seed (**Predictable Moving Minimum** <Ref id="17.6.2" label="§17.6.2" />). With a proposed positive area per lane $\gamma_{\mathrm{lane}}$, the corresponding area step is $-\gamma_{\mathrm{lane}}q$. Multiplication by $L/\gamma_{\mathrm{lane}}$ yields $-qL$ from the loss of one crossing Bell pair on deletion. Other terms can coincide with it numerically. For $XY$ and an independent maximally mixed relay, the logical change is also $-qS_Q=-qL$ because the region loses the relay qubit.

Q.E.D.

### 17.9.7.1 Example: Sign Change at Maximal Relay Entropy {#17.9.7.1}

:::tip[**Sign Change through the Relay Entropy at Fixed Preparation**]
:::

**I. The Cost of a Missing Pair**

Start with the closed triangle and blank history. Retention has probability $1-q$, and each of three distinct gaps has probability $q/3$. Set $L=\ln2$ and $h_2(q)=-q\ln q-(1-q)\ln(1-q)$ with $0\ln0=0$. The visible tag contributes

$$
J=-(1-q)\ln(1-q)-3(q/3)\ln(q/3)=h_2(q)+q\ln3 .
$$

Each gap removes one crossing Bell pair of entropy $L$. The relay $Q$ leaves the $Y$ side and enters the $W$ side. With the anchors independent of the joint state of reference $F$ and relay $Q$, the changes in regional entropy are

$$
f_Y=J-qL-qS_Q,\qquad f_W=J-qL+qS_Q,\qquad S_Q=S(\rho_Q).
$$

**II. Pure and Maximally Mixed Relay Marginals**

For a pure relay $S_Q=0$, both sides have change $h_2(q)+q\ln(3/2)>0$ for $q>0$ (**First-Tick Entropy Balance** <Ref id="17.9.2" label="§17.9.2" />). If $FQ$ is a Bell pair then $\rho_Q=I_2/2$ and $S_Q=-2(1/2)\ln(1/2)=L$. The two changes become

$$
f_Y(q)=J-2qL=h_2(q)+q\ln(3/4),\qquad
f_W(q)=J-qL+qL=J .
$$

At $q=1$, $h_2(1)=0$, so the changes are $\ln(3/4)$ and $\ln3$. The enabled area decreases for either side whenever $q>0$ under the proposed calibration (**Predictable Moving Minimum** <Ref id="17.6.2" label="§17.6.2" />).

**III. A Unique Interior Crossing**

At $q=1/2$, $f_Y=\ln2+\tfrac12\ln(3/4)=\tfrac12\ln3>0$. Continuity and the negative value at one imply an interior zero. For $0<q<1$,

$$
\begin{aligned}
\frac{\mathrm d}{\mathrm dq}\frac{f_Y(q)}q
&=\frac{q\ln((1-q)/q)-h_2(q)}{q^2}\\
&=\frac{q\ln(1-q)-q\ln q+q\ln q+(1-q)\ln(1-q)}{q^2}\\
&=\frac{\ln(1-q)}{q^2}<0 .
\end{aligned}
$$

The zero is unique because division by positive $q$ preserves the sign. After 30 sign bisections of $[1/2,1]$ the bracket has width $2^{-31}$. Its endpoints and approximate residuals are

$$
\begin{aligned}
q_-&\approx0.9250994557514787,& f_Y(q_-)&\approx +5.09\times10^{-11},\\
q_+&\approx0.92509945621714,& f_Y(q_+)&\approx -1.25\times10^{-9}.
\end{aligned}
$$

The zero lies between $q_-$ and $q_+$, both of which round to $0.92509946$. A fixed update kernel selects one $q$. This comparison varies the kernel parameter.

**IV. A Different Preparation Derivative**

For a separate preparation mixing an empty patch and a path that closes deterministically with weights $1-p,p$, assume distinguishable output labels, pure data and offsets zero and $L$. Then the output entropy is $h_2(p)+pL$, with derivative

$$
\ln((1-p)/p)+\ln2=\ln(2(1-p)/p).
$$

It vanishes when $2-2p=p$, hence at $p=2/3$. This differentiates preparations at fixed dynamics. The relay balance subtracts two successive entropies at fixed preparation. An autonomous initial rate instead differentiates a fixed observable along a continuous unitary orbit (**Accessible Rate** <Ref id="17.4.1" label="§17.4.1" />).

### 17.9.7.2 Type-Theoretic Validation via Lean 4 and Mathlib {#17.9.7.2}

:::note[**Lean 4 Encoding of First-Tick Entropy Balance via Recorded-Sector Decomposition**]
:::

Type-theoretic certification of the regional first-tick entropy balance established in **First-Tick Entropy Balance** <Ref id="17.9.2" label="§17.9.2" /> proceeds via the following verification strategy:

1.  **Model:** The first-tick preparation, regional von Neumann entropy change $\Delta_{\mathrm{tick}} S_T$, and reference partial trace from **First-Tick Preparation** <Ref id="17.9.1" label="§17.9.1" />, assembling the fine-label, history, ancillary, and logical entropy components through **Logical Entropy Change** <Ref id="17.9.6" label="§17.9.6" />.
2.  **Certified Claims:** The certified module establishes the general correlated-payload balance $\Delta_{\mathrm{tick}} S_T = J(q) - q \ln 2 + \eta_T q S(Q \mid D_T)_X$, lifts it to arbitrary correlated joint densities on $F \times \mathrm{Payload}$ after tracing out the reference $F$, specializes to independent product preparations $A \otimes \operatorname{Tr}_F R$ where the conditional term equals $S(\operatorname{Tr}_F R)$, and proves that tracing out the reference commutes with both product preparation and the first-tick layer for **First-Tick Entropy Balance** <Ref id="17.9.2" label="§17.9.2" />.
3.  **Scope Boundary:** The balance theorems are quantified over $q \in [0, 1]$, either record-holder mode, all four finite boundary regions $r$, and an arbitrary finite reference type $F$; the correlated-reference theorem applies to any joint density on $F \times \mathrm{Payload}$, whereas the independent-preparation theorem requires product form between the anchors $A$ and the reference-relay density $R$ (permitting arbitrary entanglement between $F$ and $Q$). The companion module `QBDMathlib.Ch17.RelayEntropyCrossing` certifies that the maximal-relay response $J(x) - 2 x \ln 2$ has a unique zero crossing in $(0, 1)$, positive at $x = 1/2$ and negative at $x = 1$; multi-tick evolution and noisy decoding lie outside this exact first-tick certificate.

```lean
module

public import QBDMathlib.Ch17.L17_9_6_Matter
public import QBDMathlib.Ch17.RelayEntropyRegional
public import Mathlib.Analysis.Matrix.Order

@[expose] public section
namespace QBDMathlib.Ch17.Relay.Entropy
open QBDMathlib.Core.Matrix
open Matrix Marked QBDMathlib.Ch16 QBDMathlib.Ch16.Cut
open scoped Kronecker ComplexOrder
noncomputable section
set_option maxHeartbeats 1200000

variable {q : ℝ} (h₀ : 0 ≤ q) (h₁ : q ≤ 1) (loc : Holder) (r : Region)

theorem conditional_balance {X : Op Payload} (hx : IsDensity X) :
    change h₀ h₁ loc r X = J q - q*bitCost + eta r*q*conditional r X := by
  have hi := regional_eval (Z := initial X) (p := 0) (h := blank) r hx.2
    (pin_psd (I := Tag) (.inl none,(0,none)) hx.1) (initial_block X)
  have hj : J 0 = 0 := by simp [J,binary]
  have hz : ∑ s, fine 0 blank s * ((lanes r s.1 : ℝ)*bitCost) =
      ((k r : ℝ)+2)*bitCost := by
    unfold lanes
    rw [average 0 _ (fun c => ((k r + 1 + c.toNat : ℕ) : ℝ)*bitCost)]
    simp only [zero_mul,add_zero,sub_zero,one_mul,Bool.toNat_true,Nat.cast_add,Nat.cast_one]
    ring
  change regional r (initial X) = _ at hi
  rw [hz,hj] at hi
  have ha := ancillary q loc r
  simp_rw [flat] at ha
  rw [change,hi,regional_eval r hx.2 (tick_psd h₀ h₁ loc hx.1) (tick_block h₀ h₁ loc X)]
  linarith only [ha,common q r X]

variable {F : Type} [Fintype F]

theorem reference_balance {X : Op (F × Payload)} (hx : IsDensity X) :
    change h₀ h₁ loc r (forget X) =
      J q - q*bitCost + eta r*q*conditional r (forget X) :=
  conditional_balance h₀ h₁ loc r (forget_density hx)

theorem firstTickEntropyBalance {A : Op Anchors} {R : Op (F × Bit)}
    (ha : IsDensity A) (hr : IsDensity R) :
    change h₀ h₁ loc r (A ⊗ₘ forget R) =
      J q - q*bitCost + eta r*q*vonNeumannEntropy (forget R) := by
  have hq : IsDensity (forget R) := forget_density hr
  have hx : IsDensity (A ⊗ₘ forget R) := by
    refine ⟨ha.1.kronecker hq.1,?_⟩
    unfold tensor
    rw [trace_kronecker,ha.2,hq.2,one_mul]
  rw [conditional_balance h₀ h₁ loc r hx,independent r ha hq]

theorem trace_product (A : Op Anchors) (R : Op (F × Bit)) :
    forget (show Op (F × Payload) from fun i j =>
      A i.2.1 j.2.1 * R (i.1,i.2.2) (j.1,j.2.2)) = A ⊗ₘ forget R := by
  ext i j
  simp only [forget,Matrix.sum_apply,submatrix_apply,tensor,kroneckerMap_apply,Finset.mul_sum]
  rfl

/-- The reference can be traced before the protected step. -/
theorem forget_step (X : Op (F × Source)) :
    forget (step h₀ h₁ loc false X) = layer h₀ h₁ loc false (forget X) := by
  ext i j
  simp only [forget,Matrix.sum_apply,submatrix_apply,step,layer,Matrix.mul_sum,
    Matrix.sum_mul]
  split <;> simp

end
end QBDMathlib.Ch17.Relay.Entropy
```

**Verification Summary:**

Across the first tick, the regional von Neumann entropy changes by the exact sum of the fine-label entropy $J(q)$, the mean ancillary loss $-q \ln 2$, and the signed conditional relay term $\eta_T q S(Q \mid D_T)_X$, which simplifies to $\eta_T q S(\operatorname{Tr}_F R)$ when the anchors and reference-relay pair are prepared independently. This exact balance is restricted to the first tick from the blank-history closed seed under the noiseless protected relay encoder. The Lean 4 kernel accepts the closed proof terms using only standard axioms, certifying the logical claims of **First-Tick Entropy Balance** <Ref id="17.9.2" label="§17.9.2" />.

---

### 17.9.Z Implications and Synthesis {#17.9.Z}

:::note[**First-Tick Entropy Balance and Its Scope**]
:::

On the closed marked-triangle seed with readable fine tags, flat crossing pairs and a common protected payload $X = \operatorname{Tr}_F \rho_{FDQ}$, the exact first-tick regional entropy change is $\Delta_{\mathrm{tick}} S_T = J - qL + \eta_T q[S(X_{D_T Q}) - S(X_{D_T})]$ with $L = \ln 2$ and $J = h_2(q) + q\ln 3$, reducing to $J - qL + \eta_T q S_Q$ when the relay is independent of the anchors (**First-Tick Entropy Balance** <Ref id="17.9.2" label="§17.9.2" />). The fine tag distribution supplies the nonnegative label term $J$ while the distributed history adds zero conditional entropy at tick one (**Conditional History Entropy** <Ref id="17.9.4" label="§17.9.4" />).

This decomposition resolves the chapter's opening paradox directly. The mean crossing pair count falls by $q$, giving an ancillary entropy change of $-qL$ (**Ancillary Entropy Change** <Ref id="17.9.5" label="§17.9.5" />), matching the sign of the proposed mean area step $-\gamma_{\mathrm{lane}}q < 0$ for every $q > 0$. For a relay independent of the anchors, the logical shift adds $-q S_Q$ on the $Y$ side and $+q S_Q$ on the $W$ side (**Logical Entropy Change** <Ref id="17.9.6" label="§17.9.6" />). At $S_Q = 0$, the combined label and ancillary contribution $J - qL = h_2(q)+q\ln(3/2)$ stays strictly positive for every $q > 0$, so regional entropy rises even as the enabled separator shrinks. For a maximally mixed relay independent of the anchors, the $W$-side change equals $J$ while the $Y$-side response $h_2(q) + q\ln(3/4)$ crosses zero uniquely near $q \approx 0.92509946$, positive at $q = 1/2$ and negative at $q = 1$.

A fixed graph kernel supplies one parameter value $q$, so this crossing is a conditional parameter check rather than a continuum law, and discrete ticks, preparation-family derivatives and autonomous Hamiltonian rates sit on separate mathematical axes. Bridging this finite model to a continuum holographic first law would require an explicit refinement family, matched anchors and subtraction schemes, a boundary modular charge dictionary, vanishing derivative errors and all-frame ball coverage. A two-tick finite triangle supplies none of those continuum inputs.

With prediction, complementary transfer, leakage stability and exact first-tick entropy accounting complete, Chapter 17's finite holographic dynamics stand fully separated from continuum assumptions. What unified picture emerges when we assemble these finite-dimensional results and turn next to the microscopic worldsheet comparison of Chapter 18?

\newpage
# References

### 3. **Adams, A., DeWolfe, O., & Taylor, W. (2010).** {#A.3}
**"String universality in ten dimensions"**
- *Physical Review Letters, 105, 071601.*
    * **Link:** [https://arxiv.org/abs/1006.1352](https://arxiv.org/abs/1006.1352)


**Overview:**
Gives the ten-dimensional polynomial and analyzes the obstruction in theories with Abelian gauge factors.

**Relevance to QBD:**
Section 18.5.2 uses the paper's trace normalization and restricts the cancellation to the represented semisimple examples.

---

### 14. **Atiyah, M. F., Bott, R., & Shapiro, A. (1964).** {#A.14}
**"Clifford modules"**
- *Topology, 3, Supplement 1, 3–38.*
    * **Link:** [https://doi.org/10.1016/0040-9383(64)90003-5](https://doi.org/10.1016/0040-9383(64)90003-5)


**Overview:**
Classifies real Clifford modules and establishes the periodicity of their types.

**Relevance to QBD:**
Section 18.3.2 uses the algebra types and works out the resulting real module dimensions.

---

### 36. **Candelas, P., Horowitz, G. T., Strominger, A., & Witten, E. (1985).** {#A.36}
**"Vacuum configurations for superstrings"**
- *Nuclear Physics B, 258, 46–74.*
    * **Link:** [https://doi.org/10.1016/0550-3213(85)90602-9](https://doi.org/10.1016/0550-3213(85)90602-9)


**Overview:**
Relates compactification geometry and gauge data to the chiral four-dimensional spectrum.

**Relevance to QBD:**
Section 18.5.3 distinguishes decomposing the ten-dimensional adjoint from evaluating the chiral index of a compactification.

---

### 60. **Friedan, D., Martinec, E., & Shenker, S. (1986).** {#A.60}
**"Conformal invariance, supersymmetry and string theory"**
- *Nuclear Physics B, 271, 93–165.*
    * **Link:** [https://doi.org/10.1016/0550-3213(86)90356-1](https://doi.org/10.1016/0550-3213(86)90356-1)


**Overview:**
Constructs the covariant BRST quantization of the RNS superstring.

**Relevance to QBD:**
Section 18.3.5 uses the RNS ghost complex and its standard sector ordering.

---

### 75. **Green, M. B., & Schwarz, J. H. (1984).** {#A.75}
**"Anomaly cancellations in supersymmetric D=10 gauge theory and superstring theory"**
- *Physics Letters B, 149, 117–122.*
    * **Link:** [https://doi.org/10.1016/0370-2693(84)91565-X](https://doi.org/10.1016/0370-2693(84)91565-X)


**Overview:**
Introduces anomaly cancellation by a transforming two-form coupled to an eight-form.

**Relevance to QBD:**
Section 18.5.2 computes the descent variation in the calibrated trace convention.

---

### 77. **Gross, D. J., Harvey, J. A., Martinec, E., & Rohm, R. (1985).** {#A.77}
**"Heterotic string"**
- *Physical Review Letters, 54, 502–505.*
    * **Link:** [https://doi.org/10.1103/PhysRevLett.54.502](https://doi.org/10.1103/PhysRevLett.54.502)


**Overview:**
Introduces the heterotic construction from different left- and right-moving worldsheet sectors.

**Relevance to QBD:**
Section 18.4.8 specifies the corresponding chiral torus trace for the genus-one comparison.

---

### 126. **Mertens, T. G., Verschelde, H., & Zakharov, V. I. (2014).** {#A.126}
**"Near-Hagedorn Thermodynamics and Random Walks - Extensions and Examples"**
- *Journal of High Energy Physics, 2014(11), 107.*
    * **Link:** [https://arxiv.org/abs/1408.6999](https://arxiv.org/abs/1408.6999)


**Overview:**
Discusses the momentum and winding of the thermal scalar in perturbative string backgrounds.

**Relevance to QBD:**
Section 18.2.5 uses the flat heterotic thermal sector to distinguish its winding threshold from spatial T-duality.

---

### 165. **Serre, J.-P. (1973).** {#A.165}
**"A Course in Arithmetic"**
- *Springer, Graduate Texts in Mathematics, 7.*
    * **Link:** [https://doi.org/10.1007/978-1-4684-9884-4](https://doi.org/10.1007/978-1-4684-9884-4)


**Overview:**
Develops the arithmetic of quadratic lattices and the associated modular forms and theta series.

**Relevance to QBD:**
Sections 18.4.4–17.4.6 apply the low-rank theta-series and modular weight results to the stated lattice comparison.