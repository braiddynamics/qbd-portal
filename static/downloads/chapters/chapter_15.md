# Chapter 15: Geometry of Entanglement (ER = EPR)

**Abstract**

Chapter 15: Geometry of Entanglement (ER = EPR) formalizes the resolution of the non-locality paradox within Quantum Braid Dynamics (QBD) by demonstrating that quantum entanglement is the physical manifestation of topological connectivity within the causal graph. This chapter addresses the tension between the locality of Einsteinian spacetime and the observed violations of Bell's inequalities, resolving it through the construction of a bi-metric structure. The theory proves that the causal graph admits two distinct distance measures: the topological metric ($d_{topo}$), which governs information latency, and the geometric metric ($d_{geo}$), which arises from the coarse-grained bulk manifold approximation. Entanglement bridge edges, defined as singular topological shortcuts, are shown to contract the Wasserstein-1 transport distance between spatially separated regions. This contraction identifies the EPR bridge as the microscopic origin of the Einstein-Rosen wormhole geometry, demonstrating that the observed non-locality is an artifact of the bulk metric's failure to resolve the graph's internal connectivity.

---

# Chapter 15: Geometry of Entanglement (ER = EPR)

We confront one of the deepest puzzles in modern physics: if information moves strictly locally from node to node along the edges of a causal graph, how can nature exhibit quantum correlations that violate the Bell-CHSH inequalities across macroscopic distances? Spacetime looks smooth and locally Einstein-causal, yet two entangled particles behave as though the miles of empty space between them barely exist. We need a mechanical picture that honors relativistic causality without sweeping quantum entanglement under the rug as an unexplained "spooky action at a distance."

Conventional approaches to entanglement in continuous spacetime stumble because they measure every physical relationship with a single ruler: the geodesic distance of the smooth background manifold. That single-metric habit forces an artificial dilemma: either accept nonlocal influence across spacelike intervals, or try to bolt exotic, energy-condition-violating wormholes onto classical General Relativity by hand. What gets lost in a purely continuous description is the discrete wiring underneath: a graph can carry a direct topological bridge between two distant regions even while the coarse-grained bulk metric averages over millions of ordinary neighbors and stays completely smooth.

We resolve this tension by building a **bi-metric geometry** that separates the intrinsic hop distance of the full causal graph from the emergent Riemannian distance of the bulk manifold. Along a designated stabilizer bridge, two commuting Pauli checks certify a Bell pair while directional-moment screening keeps macroscopic geodesic lengths intact. From there, we derive the exact Tsirelson bound $S = 2\sqrt{2}$ against local hidden-variable factorization, measure how a topological throat contracts Wasserstein optimal-transport distance, and trace how classical records govern both quantum teleportation and the delayed-choice quantum eraser without ever opening a superluminal channel.

:::tip[Preconditions and Goals]
* Formulate the bi-metric geometry separating intrinsic graph adjacency from emergent bulk geodesic distance.
* Certify Bell entanglement via commuting stabilizers and derive the Tsirelson bound against local factorization.
* Prove Wasserstein optimal-transport contraction across a minimal cut and calibrate its throat entropy.
* Establish exact quantum teleportation with no-signaling marginals alongside linear braid-word growth.
* Resolve the delayed-choice quantum eraser via conditional history projection and marginal invariance.
:::

---

## 15.1 Entanglement as Topological Connection {#15.1}

Reconstructing smooth Lorentzian manifolds from causal graph dynamics gives us a continuous spacetime stage, yet quantum entanglement immediately challenges what "far apart" even means. In ordinary quantum mechanics, an entangled pair behaves like a single indivisible system stretched across light-years of vacuum, creating an acute friction with the local differential geometry of General Relativity. In Quantum Braid Dynamics, entanglement cannot sit outside the substrate as an abstract postulate; it lives directly in the wiring of the causal graph. The central puzzle is how a topological bridge can keep two distant regions directly adjacent in the discrete network while the macroscopic manifold still measures an enormous separation between them.

Forcing entanglement into a single continuum metric leaves physics trapped between two bad options. If we picture entangled particles sending signals across the intervening bulk, we shatter relativistic microcausality; if we treat entanglement as mere statistical bookkeeping with no geometric seat, we miss why quantum correlations are completely insulated from the empty space in between. Picture a vast city whose street grid defines the smooth map of distances, and now imagine a single private footbridge linking two neighborhoods on opposite sides of town. The footbridge changes the hop count between those two corners dramatically, yet a coarse-grained average over millions of surrounding streets barely notices it. Still, drawing an edge on a graph is only the geometric half of the story: we must also test what quantum state actually inhabits that link.

We resolve this puzzle by constructing a formal **Bi-Metric Structure** separating the full-graph hop metric $d_{\mathrm{topo}}$ from the emergent Riemannian metric $d_g$ of the bridge-free bulk. By counting the bridge's tiny share of mesoscopic directional moments, we prove that adding a sparse topological shortcut perturbs the reconstructed spatial metric by an amount vanishing as $L^{-3}$ for a single edge and $L^{-2}$ for a chain, keeping long bulk geodesics firmly screened. Independently, in the represented two-qubit sector, we show how net rewrite commutation conserves bridge stabilizers and how two commuting Pauli checks uniquely certify the maximally entangled Bell state $|\Phi^+\rangle$. Together, metric screening and stabilizer certification lay the topological foundation for the ER = EPR correspondence.

---

### 15.1.1 Definition: Topological Entanglement {#15.1.1}

:::tip[**Topological Entanglement ($\mathcal E_{AB}$) as the Joint State and Bridge Data of a Bipartite Causal Graph**]
:::

**Topological Entanglement** is the data $\mathcal E_{AB}=(G,A,B,\mathcal S,K,E_{\mathrm{bridge}},\rho_{AB})$ pairing a designated stabilizer bridge with a nonseparable state of the represented subsystems. Let $G=(V,E)$ denote the causal graph and $\mathcal S=\langle K_i\rangle$ the group generated by the specified graph stabilizers. The support of $K$ is the smallest vertex set $S$ for which $K=K_S\otimes I_{V\setminus S}$ in the represented tensor factors. Let $E_{\mathrm{bridge}}$ denote the edge set of a designated connected subgraph of the underlying undirected graph on this support.

$$
A,B\subseteq V,\qquad A\cap B=\varnothing,\qquad K\in\mathcal S,\qquad
\operatorname{supp}(K)\cap A\ne\varnothing,\qquad
\operatorname{supp}(K)\cap B\ne\varnothing .
$$

Let $\mathcal P_{\mathrm{bridge}}(A,B)$ denote the nonempty set of paths joining $A$ to $B$ using the designated bridge edges. For the finite-dimensional subsystem factors $\mathcal H_A,\mathcal H_B$, let $\mathcal D(\mathcal H)$ denote the density operators on $\mathcal H$.

$$
\begin{aligned}
d_{\mathrm{bridge}}(A,B)
&=\min_{p\in\mathcal P_{\mathrm{bridge}}(A,B)}|p|,
\qquad |p|=\text{number of edges of }p,\\
\rho_{AB}
&\in \mathcal D(\mathcal H_A\otimes\mathcal H_B)
\setminus \operatorname{conv}
\{\sigma_A\otimes\sigma_B:\sigma_A\in\mathcal D(\mathcal H_A),\
\sigma_B\in\mathcal D(\mathcal H_B)\}.
\end{aligned}
$$

The excerpt formalizes the two-qubit Bell state and its check operators. The graph support, designated bridge, and mixed-state separability condition have no corresponding joint Lean definition.

**Lean 4 (`QBDMathlib.Ch15.Defs`):**
```lean
noncomputable def phiPlus (i : PairIndex) : ℂ :=
  if i.1 = i.2 then bellScale else 0

noncomputable def rhoPhiPlus : TwoQubit := outer phiPlus
```

**Lean 4 (`QBDMathlib.Ch15.L15_1_5_BellStabilizerCertification`):**
```lean
def XX : TwoQubit := tensor pauliX pauliX

def ZZ : TwoQubit := tensor pauliZ pauliZ
```

### 15.1.1.1 Visual: Bridge Topology {#15.1.1.1}

:::note[**Comparison of Bridge Adjacency by Aligned Graph Views**]
:::

```text
       [ MANIFOLD VIEW (The Bulk Geometry) ]                [ GRAPH VIEW (The Quantum Reality) ]

        Region A                  Region B                     Region A              Region B
      +---------+               +---------+                   +-------+             +-------+
      |  (a1)   |               |   (b1)  |                   |  (a1)-+-------------+-(b1)  |
      |   |  \  |               |  /   |  |                   |   |   |  << BRIDGE  |   |   |
      |  (a2)--(a3)             (b2)--(b3)|                   |  (a2) |             | (b3)  |
      +----|----+               +----|----+                   +-------+             +-------+
           |                         |
           |                         |                         * d_topo(A,B) = 1 hop
           `..... [ The Void ] ......'                         * Connectivity is direct.
                                                               * Manifold "embedding" fails here.
           * d_geo(A,B) >> 1 (Massive Separation)
           * Connectivity via intermediate bulk nodes.
```

### 15.1.1.2 Commentary: Shared Link vs Bulk Separation {#15.1.1.2}

:::info[**Physical Interpretation of Stabilizer Bridges via Graph and Bulk Geometry**]
:::

Two distant regions can share a single designated edge in the full graph. The bridge support in **Topological Entanglement** <Ref id="15.1.1" label="§15.1.1" /> then puts their endpoints one hop apart. A path confined to the bridge-free bulk can still traverse many local steps. The reconstructed metric measures the physical length along curves in that spatial comparison. A network with a shortcut offers the same distinction: the route uses fewer connections even when the locations of the endpoints stay fixed.

The graph link can be held fixed while the joint state changes. The standard Bell pair and an equal classical mixture of the two agreeing computational-basis outcomes both give a maximally mixed state on either register. Measurements in the computational basis agree for both preparations. In the Pauli $X$ basis the Bell pair also gives agreeing outcomes, while the classical mixture gives all four pairs of outcomes equally often. This joint test illustrates why the state data matter even when the bridge and the single-register statistics are identical.

---

### 15.1.2 Definition: Bi-Metric Structure {#15.1.2}

:::tip[**Bi-Metric Structure ($d_{\mathrm{topo}},d_g$) as the Graph and Geometric Distance Comparison of a Causal Substrate**]
:::

The **Bi-Metric Structure** is the tuple $(G,H_{\mathrm{bulk}},(M,g),\phi,d_{\mathrm{topo}},d_{\mathrm{bulk}},d_g,\ell_0)$. The causal order on $G$ is given by directed reachability. Let $G_{\mathrm u}$ denote the underlying undirected graph of $G$. Let $H_{\mathrm{bulk}}$ denote $G_{\mathrm u}$ with the designated bridge edges deleted. Both graphs retain the same vertex set, and $\phi$ embeds the compared vertices in the spatial Riemannian domain $(M,g)$. The set $\mathcal P_H(u,v)$ consists of the finite undirected paths in $H$ from $u$ to $v$.

$$
d_{\mathrm{topo}}(u,v)=\min_{p\in\mathcal P_{G_{\mathrm u}}(u,v)}|p|,
\qquad
d_{\mathrm{bulk}}(u,v)=\min_{p\in\mathcal P_{H_{\mathrm{bulk}}}(u,v)}|p| .
$$

Each graph distance is evaluated on its connected components. Let $\mathcal C(u,v)$ denote the piecewise smooth curves in the specified domain joining $\phi(u)$ to $\phi(v)$. Their Riemannian comparison is intrinsic to that domain.

$$
L_g(\gamma)=\int_0^1\sqrt{g_{\gamma(t)}(\dot\gamma(t),\dot\gamma(t))}\,\mathrm{d}t,
\qquad d_g(u,v)=\inf_{\gamma\in\mathcal C(u,v)}L_g(\gamma) .
$$

The lattice calibration length $\ell_0>0$ turns the bulk hop count into the reference length $\ell_0d_{\mathrm{bulk}}$. For distinct connected vertices the dimensionless comparison with the full graph is

$$
\frac{d_g(u,v)}{\ell_0d_{\mathrm{topo}}(u,v)} .
$$

The excerpt gives the graph-distance comparison for a square grid with a corner bridge. The continuum Riemannian distance and the calibration map are outside this formalization.

**Lean 4 (`QBD.Ch15.Defs`):**
```lean
def GridStep (p q : GridPoint L) : Prop :=
  ((p.1.val + 1 = q.1.val ∨ q.1.val + 1 = p.1.val) ∧ p.2 = q.2) ∨
  (p.1 = q.1 ∧ (p.2.val + 1 = q.2.val ∨ q.2.val + 1 = p.2.val))

def Shortest (adj : V → V → Prop) (p q : V) (n : Nat) : Prop :=
  Path adj p q n ∧ ∀ m, Path adj p q m → n ≤ m
```

**Lean 4 (`QBD.Ch15.T15_1_3_GridDistanceGapCore`):**
```lean
def BridgeStep (h : 2 ≤ L) (p q : GridPoint L) : Prop :=
  GridStep p q ∨ (p = origin h ∧ q = corner h) ∨ (p = corner h ∧ q = origin h)
```

### 15.1.2.1 Commentary: Gap between d_topo and d_geo {#15.1.2.1}

:::info[**Calibration of Spatial Separation via Graph Hops and Riemannian Length**]
:::

The full-graph hop metric measures connectivity by counting edges, while the spatial metric measures the length of curves between the embedded vertices. A lattice spacing gives the bulk hop count units of length. Relating the resulting length to the spatial metric requires a calibration for the region and routes being compared. A duration requires still more information about how updates are timed. The oriented graph determines whether successive events can influence one another, so an undirected hop count alone does not specify a transmission time.

Opposite corners of an $L$ by $L$ square lattice illustrate the comparison. An ordinary route needs $L-1$ moves in each lattice direction, whereas adding the corner edge gives an undirected route of one hop. Removing the designated edge returns the bulk route count to its original value. If the reconstructed metric is compared before and after insertion, its own calibration and perturbation bound determine the change in spatial distance. The same endpoints and a fixed length unit let the reported gap track the shortcut across lattice sizes.

---

### 15.1.3 Theorem: Distance Gap {#15.1.3}

:::info[**Persistence of a Distance Gap through Geodesic Screening**]
:::

Suppose distinct vertices $x,y$ in a common bulk component have a full-graph bridge of at most $d_0$ hops, the bulk metric satisfies $d_g(x,y)\ge c_0\ell_0 d_{\mathrm{bulk}}(x,y)$ for $c_0,\ell_0>0$, and the metrics $g,g'$ satisfy the uniform comparison of **Geodesic Screening Stability** <Ref id="15.1.7" label="§15.1.7" /> with $\epsilon<1$. Then $d_{g'}(x,y)\ge\sqrt{1-\epsilon}\,c_0\ell_0 d_{\mathrm{bulk}}(x,y)$ and $d_{\mathrm{topo}}(x,y)\le d_0$.

### 15.1.3.1 Commentary: Argument Outline {#15.1.3.1}

:::tip[**Structure of the Distance Gap Argument via Stabilizer Conservation, Bell Certification, Directional-Moment Suppression, and Geodesic Screening**]
:::

The proof proceeds by construction, certifying a conserved Bell stabilizer state on the bridge while showing that directional-moment suppression screens the shortcut from reconstructed bulk geodesics.

```text
• 15.1.3 Theorem Distance Gap  [by construction]
│
├── 15.1.4 Lemma: Stabilizer Commutation & Conservation
│   ├── 15.1.4.1 Proof: Stabilizer Commutation & Conservation
│   ├── 15.1.4.2 Validation: Lean 4 Core
│   ├── 15.1.4.3 Validation: Lean 4 and Mathlib
│   └── 15.1.4.4 Commentary: Topology Persists Through Time
│
├── 15.1.5 Lemma: Bell Stabilizer Certification
│   ├── 15.1.5.1 Proof: Bell Stabilizer Certification
│   ├── 15.1.5.2 Validation: Lean 4 and Mathlib
│   └── 15.1.5.3 Commentary: Product Stabilizers vs Bell Projectors
│
├── 15.1.6 Lemma: Directional-Moment Bridge Suppression
│   ├── 15.1.6.1 Proof: Directional-Moment Bridge Suppression
│   ├── 15.1.6.2 Validation: Lean 4 and Mathlib
│   ├── 15.1.6.3 Diagram: Embedding Failure
│   └── 15.1.6.4 Commentary: Invisibility of High-Frequency Topology
│
├── 15.1.7 Lemma: Geodesic Screening Stability
│   ├── 15.1.7.1 Proof: Geodesic Screening Stability
│   ├── 15.1.7.2 Validation: Lean 4 and Mathlib
│   └── 15.1.7.3 Commentary: Stability of Reconstructed Geodesics
│
└── 15.1.8 Proof: Distance Gap
    ├── 15.1.8.1 Example: Seven Bulk Hops and One Bridge
    ├── 15.1.8.2 Calculation: Bi-Metric Verification
    ├── 15.1.8.3 Validation: Lean 4 Core
    └── 15.1.8.4 Validation: Lean 4 and Mathlib
```

---

### 15.1.4 Lemma: Stabilizer Commutation & Conservation {#15.1.4}

:::info[**Conservation of a Bridge Stabilizer through Net Rewrite Commutation**]
:::

Let $S$ be a designated bridge stabilizer and $U=u_n\cdots u_1$ a unitary on the represented sector. Then $USU^\dagger=S$ if and only if $[U,S]=0$, which holds if every factor commutes with $S$.

### 15.1.4.1 Proof: Stabilizer Commutation & Conservation {#15.1.4.1}

:::tip[**Stabilizer Conservation through Successive Conjugations**]
:::

**I. Net Conjugation**

The stabilizer in **Topological Entanglement** <Ref id="15.1.1" label="§15.1.1" /> is represented by an operator on the bridge support. The distinction between a bridge edge and its metric representation in **Bi-Metric Structure** <Ref id="15.1.2" label="§15.1.2" /> leaves this operator identity independent of the assigned edge length.

Since $U$ is unitary, $U^\dagger U=UU^\dagger=I$. Right multiplication by $U$ gives the forward implication, and right multiplication by $U^\dagger$ gives the reverse implication:

$$
(U S U^\dagger)U=US(U^\dagger U)=US=SU,\qquad
(US)U^\dagger=(SU)U^\dagger=S(UU^\dagger)=S.
$$

**II. Local Commutation and Ordered Product Induction**

Let $Z$ denote the remaining factors for disjoint supports $X,Y$. On every simple tensor the products satisfy

$$
(A\otimes B)(C\otimes D)(x\otimes y)
=(A\otimes B)(Cx\otimes Dy)
=(AC)x\otimes(BD)y
=(AC\otimes BD)(x\otimes y).
$$

The simple tensors span the algebraic tensor product, and bounded operators extend the identity to its Hilbert completion. With $u_i=u_i^{(X)}\otimes I_Y\otimes I_Z$ and $S=I_X\otimes S^{(Y)}\otimes I_Z$, the two products are

$$
u_iS=(u_i^{(X)}I_X)\otimes(I_YS^{(Y)})\otimes I_Z
=u_i^{(X)}\otimes S^{(Y)}\otimes I_Z
=(I_Xu_i^{(X)})\otimes(S^{(Y)}I_Y)\otimes I_Z=Su_i.
$$

Let $P(j)$ assert $U_jS=SU_j$ for $U_j=u_j\cdots u_1$. For the empty product, $U_0S=IS=S=SI=SU_0$. Suppose $P(j)$ holds for some $0\le j<n$. If $u_{j+1}S=Su_{j+1}$, then

$$
U_{j+1}S=u_{j+1}(U_jS)=u_{j+1}(SU_j)=(u_{j+1}S)U_j
=(Su_{j+1})U_j=SU_{j+1}.
$$

Thus $P(j)$ holds through $j=n$. Disjointness is sufficient locally. The two-$X_A$ example shows it is unnecessary for the net product. On the basis $|j\rangle$, $j=0,1$, one has $XZ|j\rangle=(-1)^j|1-j\rangle=-ZX|j\rangle$ and $X^2|j\rangle=|j\rangle$. Consequently

$$
(X_A\otimes I)S(X_A\otimes I)=(X_AZ_AX_A)\otimes Z_B=-S,\qquad
(X_A\otimes I)(-S)(X_A\otimes I)=S
$$

for $S=Z_A\otimes Z_B$. Each step changes the sign, while their ordered product preserves the operator.

**III. Conserved Expectation**

For an initial density $\rho_0$, the evolved density is $\rho_t=U\rho_0 U^\dagger$. Since $SU=US$ implies $U^\dagger SU=U^\dagger US=S$, cyclicity with the trace-class density gives

$$
\operatorname{Tr}(\rho_t S)
=\operatorname{Tr}(U\rho_0 U^\dagger S)
=\operatorname{Tr}(\rho_0 U^\dagger SU)
=\operatorname{Tr}(\rho_0 S).
$$

**IV. Conservation Criterion**

The designated stabilizer is invariant precisely for $[U,S]=0$. Individual commutation of every rewrite with $S$ suffices for that condition by the ordered-product induction.

Q.E.D.

### 15.1.4.2 Type-Theoretic Validation via Lean 4 Core {#15.1.4.2}

:::note[**Lean 4 Encoding of Stabilizer Conservation Core via Semiring Conjugation and Ordered Products**]
:::

Type-theoretic certification of the algebraic equivalence between conjugation invariance and commutation together with preservation under finite ordered rewrite products established in **Stabilizer Commutation & Conservation** <Ref id="15.1.4" label="§15.1.4" /> proceeds via the following verification strategy:

1.  **Model:** An abstract unital semiring carrying two-sided invertible elements $u, v$ ($uv = vu = 1$), a stabilizer element $s$, and finite ordered lists of commuting rewrite factors.
2.  **Certified Claims:** Conjugating $s$ by an invertible element leaves $s$ invariant ($u s v = s$) if and only if $u$ commutes with $s$, and any finite ordered product of elements that each commute with $s$ commutes with $s$ as a whole.
3.  **Scope Boundary:** This Core module certifies the abstract algebraic commutation and list-induction mechanism without matrices or Hilbert spaces; unitary matrix traces and disjoint tensor products are certified in the companion Mathlib module.

```lean
module

public import QBD.Ch15.Defs

@[expose] public section

namespace QBD.Ch15

open Lean.Grind

theorem conjugation_eq_iff [Semiring A] (u s v : A) (hu : u * v = 1)
    (hv : v * u = 1) : u * s * v = s ↔ u * s = s * u := by
  constructor
  · intro h
    simpa only [Semiring.mul_assoc, hv, Semiring.mul_one] using
      congrArg (· * u) h
  · intro h
    rw [h, Semiring.mul_assoc, hu, Semiring.mul_one]

theorem listProd_commutes [Semiring A] (s : A) (us : List A)
    (h : ∀ u ∈ us, u * s = s * u) : listProd us * s = s * listProd us := by
  induction us with
  | nil => simp [listProd, Semiring.one_mul, Semiring.mul_one]
  | cons u us ih =>
    rw [listProd, Semiring.mul_assoc, ih (fun v hv => h v (List.mem_cons_of_mem _ hv)),
      ← Semiring.mul_assoc, h u (by simp), Semiring.mul_assoc]

end QBD.Ch15
```

**Verification Summary:**

The Lean 4 Core kernel proves constructively that two-sided conjugation invariance is equivalent to commutation and lifts commutation inductively across arbitrary finite ordered sequences of rewrites. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Stabilizer Commutation & Conservation** <Ref id="15.1.4" label="§15.1.4" />.

### 15.1.4.3 Type-Theoretic Validation via Lean 4 and Mathlib {#15.1.4.3}

:::note[**Lean 4 Encoding of Stabilizer Commutation via Unitary Matrix Conjugation and Trace Conservation**]
:::

Type-theoretic certification of the unitary conjugation invariance, disjoint tensor commutation, and trace expectation conservation of bridge stabilizers established in **Stabilizer Commutation & Conservation** <Ref id="15.1.4" label="§15.1.4" /> proceeds via the following verification strategy:

1.  **Model:** Finite-dimensional complex square matrices with Kronecker tensor products, unitary evolution operators $U$ ($U^\dagger U = I$), density matrices $\rho$, and two-qubit Pauli stabilizers.
2.  **Certified Claims:** Unitary conjugation preserves a stabilizer $S$ if and only if $U$ commutes with $S$; finite ordered products of commuting matrices commute with $S$; tensor factors acting on disjoint subsystems strictly commute; commuting unitary evolution preserves $\operatorname{Tr}(\rho S)$ identically; and explicit commuting two-Pauli rewrites conserve both $XX$ and $ZZ$.
3.  **Scope Boundary:** Trace conservation is certified for finite-dimensional unitary matrix evolutions commuting with $S$; non-unitary open-system noise channels are outside this unitary invariance check.

```lean
module

public import QBDMathlib.Ch15.Defs
public import QBD.Ch15.L15_1_4_StabilizerConservationCore

@[expose] public section

namespace QBDMathlib.Ch15

open QBDMathlib.Core.Matrix
open QBDMathlib.Core.QuantumGates
open Matrix

theorem unitary_conjugation_iff {n : Type*} [Fintype n] [DecidableEq n]
    (U S : Matrix n n ℂ) (hu : U * star U = 1) (hv : star U * U = 1) :
    U * S * star U = S ↔ U * S = S * U :=
  QBD.Ch15.conjugation_eq_iff U S (star U) hu hv

theorem ordered_product_commutes {n : Type*} [Fintype n] [DecidableEq n]
    (S : Matrix n n ℂ) (us : List (Matrix n n ℂ))
    (h : ∀ u ∈ us, u * S = S * u) : us.prod * S = S * us.prod := by
  have eq (xs : List (Matrix n n ℂ)) : QBD.Ch15.listProd xs = xs.prod := by
    induction xs with
    | nil => rfl
    | cons x xs ih => simp [QBD.Ch15.listProd, ih]
  simpa only [eq] using QBD.Ch15.listProd_commutes S us h

theorem tensor_disjoint_commutes {m n : Type*} [Fintype m] [Fintype n]
    [DecidableEq m] [DecidableEq n] (A : Matrix m m ℂ) (B : Matrix n n ℂ) :
    tensor A (1 : Matrix n n ℂ) * tensor (1 : Matrix m m ℂ) B =
      tensor (1 : Matrix m m ℂ) B * tensor A (1 : Matrix n n ℂ) := by
  simp only [tensor_mul, mul_one, one_mul]

theorem conserved_expectation {n : Type*} [Fintype n] [DecidableEq n]
    (U ρ S : Matrix n n ℂ) (hU : star U * U = 1) (h : U * S = S * U) :
    (U * ρ * star U * S).trace = (ρ * S).trace := by
  rw [Matrix.mul_assoc U ρ, Matrix.mul_assoc U, Matrix.trace_mul_comm,
    Matrix.mul_assoc, Matrix.mul_assoc, ← h, ← Matrix.mul_assoc (star U), hU, one_mul]

theorem two_pauli_rewrites :
    let U := tensor pauliX pauliI
    let S := tensor pauliZ pauliZ
    U * S * U = -S ∧ U * (U * S * U) * U = S ∧ U * S ≠ S * U := by
  dsimp only
  have flip : tensor pauliX pauliI * tensor pauliZ pauliZ * tensor pauliX pauliI =
      -tensor pauliZ pauliZ := by
    have e : pauliX * pauliZ * pauliX = -pauliZ := by
      rw [show pauliX * pauliZ = -(pauliZ * pauliX) by rw [pauliZ_mul_X, neg_neg],
        neg_mul, Matrix.mul_assoc, pauliX_sq, mul_one]
    simp only [tensor_mul, pauliI, one_mul, mul_one, e]
    ext i j
    simp [tensor, Matrix.kroneckerMap_apply, neg_mul]
  refine ⟨flip, ?_, ?_⟩
  · rw [flip, mul_neg, neg_mul, flip, neg_neg]
  · intro he
    have hU : tensor pauliX pauliI * tensor pauliX pauliI = 1 := by
      simp [tensor_mul, pauliI, pauliX_sq]
    have hs := (QBD.Ch15.conjugation_eq_iff _ _ _ hU hU).2 he
    rw [flip] at hs
    have e := congrArg (fun M : TwoQubit => M (0, 0) (0, 0)) hs
    norm_num [tensor, Matrix.kroneckerMap_apply, pauliZ] at e

end QBDMathlib.Ch15
```

**Verification Summary:**

The Lean 4 kernel with Mathlib verifies unitary conjugation equivalence, disjoint-subsystem tensor commutation, exact trace-expectation conservation, and explicit two-qubit Pauli rewrite conservation. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Stabilizer Commutation & Conservation** <Ref id="15.1.4" label="§15.1.4" />.

### 15.1.4.4 Commentary: Topology Persists Through Time {#15.1.4.4}

:::info[**Persistence of Bridge Stabilizer Expectations in the Net Conjugation Model**]
:::

The topological bridge resides in the graph's global adjacency structure, operating independently of the turbulent geometric fluctuations of the surrounding vacuum in the disjoint-support model. Surrounding bulk rewrites can change the neighborhood used for a geometric average and still act as the identity on the tensor factors where the bridge stabilizer is supported. This is the property that makes an expectation value insensitive to those bulk operations.

Overlapping operations can preserve an expectation even if neither operation preserves it separately. A first endpoint Pauli $X_A$ changes the sign of the $Z_AZ_B$ check, and a second restores it. A requirement imposed on every local update would exclude this history, whereas the net conjugation retains it. The net criterion concerns a specified observable across the whole update sequence. Certifying an entangled state requires independent commuting checks, and anyone inferring conservation at an intermediate time needs the conjugation up to that time.

---

### 15.1.5 Lemma: Bell Stabilizer Certification {#15.1.5}

:::info[**Certification of a Bell Pair by Two Commuting Checks**]
:::

Suppose a two-qubit density operator $\rho$ satisfies $\operatorname{Tr}(\rho XX)=\operatorname{Tr}(\rho ZZ)=1$. Then $\rho=|\Phi^+\rangle\langle\Phi^+|$ for $\Phi^+=(|00\rangle+|11\rangle)/\sqrt2$.

### 15.1.5.1 Proof: Bell Stabilizer Certification {#15.1.5.1}

:::tip[**Identification of the Bell Eigenspace from Two Basis Constraints**]
:::

**I. Joint Eigenspace**

For the bridge support of **Topological Entanglement** <Ref id="15.1.1" label="§15.1.1" />, the stipulated representation gives two local Pauli factors. The conservation criterion of **Stabilizer Commutation & Conservation** <Ref id="15.1.4" label="§15.1.4" /> preserves each expectation whose operator commutes with the net unitary.

Let $v=a|00\rangle+b|01\rangle+c|10\rangle+d|11\rangle$. The computational basis actions follow from $Z|j\rangle=(-1)^j|j\rangle$ and $X|j\rangle=|1-j\rangle$:

$$
ZZ|ij\rangle=(-1)^{i+j}|ij\rangle,\qquad XX|ij\rangle=|1-i,1-j\rangle
\qquad (i,j\in\{0,1\}).
$$

The even labels are $00,11$ and the odd labels are $01,10$. Comparing coefficients in the computational basis gives

$$
\begin{aligned}
(Z\otimes Z)v-v&=-2b|01\rangle-2c|10\rangle=0 &&\Longrightarrow b=c=0,\\
(X\otimes X)v-v&=(d-a)|00\rangle+(a-d)|11\rangle=0 &&\Longrightarrow a=d .
\end{aligned}
$$

The normalized vector on this line is $\Phi^+$ up to phase.

**II. Projector Support**

Let $P_X=(I+XX)/2$ and $P_Z=(I+ZZ)/2$. For either involution $T$, $(I+T)^2/4=(I+2T+I)/4=(I+T)/2$. The one-qubit ordered product is

$$
XZ=
\begin{pmatrix}0&1\\1&0\end{pmatrix}
\begin{pmatrix}1&0\\0&-1\end{pmatrix}
=\begin{pmatrix}0&-1\\1&0\end{pmatrix}=-iY,\qquad ZX=-(XZ).
$$

Thus $(XX)(ZZ)=(XZ)\otimes(XZ)=-Y\otimes Y=(ZX)\otimes(ZX)=(ZZ)(XX)$. Consequently

$$
(P_XP_Z)^2=P_X^2P_Z^2=P_XP_Z,\quad (P_XP_Z)^\dagger=P_ZP_X=P_XP_Z,\quad
P_XP_Z=\tfrac14(I+XX+ZZ-YY).
$$

Both $P_X$ and $P_Z$ fix each vector in $\operatorname{ran}(P_XP_Z)$, by commutation and idempotence. Conversely their product fixes every vector fixed by both. Its range is therefore the joint line computed above. For $T_j\in\{XX,ZZ\}$ let $Q_j=I-(I+T_j)/2$ denote the projection onto the complementary eigenspace. Cyclicity gives

$$
\|Q_j\rho^{1/2}\|_{\text{HS}}^2
=\operatorname{Tr}(\rho^{1/2}Q_j^2\rho^{1/2})
=\operatorname{Tr}(Q_j\rho)
=\tfrac12(\operatorname{Tr}\rho-\operatorname{Tr}(\rho T_j))=0.
$$

The norm is zero only for the zero operator. Thus the range of $\rho^{1/2}$, and hence of $\rho$, lies on that line. Unit trace fixes $\rho=P_XP_Z=|\Phi^+\rangle\langle\Phi^+|$.

**III. Reduced State and Entanglement**

Expansion of the outer product followed by the trace contracts the two basis labels on $B$:

$$
\operatorname{Tr}_B\rho=\frac12\sum_{i,j=0}^1 |i\rangle\langle j|\,\operatorname{Tr}(|i\rangle\langle j|)
=\frac12\sum_{i,j=0}^1|i\rangle\langle j|\,\delta_{ij}=I_A/2.
$$

Tracing over $A$ uses $\operatorname{Tr}(|i\rangle\langle j|_A)=\delta_{ij}$ in the same expansion and yields $I_B/2$. A product ket $|u\rangle_A|v\rangle_B$ with $\langle v|v\rangle=1$ would give the rank-one reduced density $|u\rangle\langle u|$, whereas $I_A/2$ has two nonzero eigenvalues.

**IV. Unique Bell State**

The common $+1$ eigenspace is the line spanned by $\Phi^+$, and unit trace fixes the two-qubit state to $|\Phi^+\rangle\langle\Phi^+|$.

Q.E.D.

### 15.1.5.2 Type-Theoretic Validation via Lean 4 and Mathlib {#15.1.5.2}

:::note[**Lean 4 Encoding of Bell Stabilizer Certification via Joint Eigenspace and Density-Matrix Uniqueness**]
:::

Type-theoretic certification of the unique identification of the Bell state $|\Phi^+\rangle\langle\Phi^+|$ from unit $XX$ and $ZZ$ stabilizer expectations, maximally mixed marginals, and non-separability established in **Bell Stabilizer Certification** <Ref id="15.1.5" label="§15.1.5" /> proceeds via the following verification strategy:

1.  **Model:** Complex $4 \times 4$ two-qubit density matrices, Hermitian involutive stabilizers $XX$ and $ZZ$, spectral projectors $(I + XX)/2$ and $(I + ZZ)/2$, and partial traces over each subsystem.
2.  **Certified Claims:** The joint $+1$ eigenspace of $XX$ and $ZZ$ is spanned uniquely by $|\Phi^+\rangle$; the product of the two stabilizer projectors equals $|\Phi^+\rangle\langle\Phi^+|$ identically; any positive semidefinite unit-trace density matrix $\rho$ with $\operatorname{Tr}(\rho XX) = 1$ and $\operatorname{Tr}(\rho ZZ) = 1$ equals $|\Phi^+\rangle\langle\Phi^+|$ uniquely; both single-qubit reduced states equal $I/2$; and $|\Phi^+\rangle\langle\Phi^+|$ is not a pure product state.
3.  **Scope Boundary:** Uniqueness is certified within the encoded two-qubit density-matrix space for exact unit stabilizer expectations.

```lean
module

public import QBDMathlib.Ch15.Defs

@[expose] public section

namespace QBDMathlib.Ch15

open QBDMathlib.Core.Matrix
open QBDMathlib.Core.QuantumGates
open Matrix
open scoped BigOperators MatrixOrder ComplexOrder

def XX : TwoQubit := tensor pauliX pauliX
def ZZ : TwoQubit := tensor pauliZ pauliZ

noncomputable def projX : TwoQubit := (1 / 2 : ℂ) • (1 + XX)
noncomputable def projZ : TwoQubit := (1 / 2 : ℂ) • (1 + ZZ)

theorem XX_sq : XX * XX = 1 := by simp [XX, tensor_mul, pauliX_sq]
theorem ZZ_sq : ZZ * ZZ = 1 := by simp [ZZ, tensor_mul, pauliZ_sq]
theorem XX_star : star XX = XX := by simp [XX, tensor_star, pauliX_star]
theorem ZZ_star : star ZZ = ZZ := by simp [ZZ, tensor_star, pauliZ_star]

private theorem half_projector_mul (G : TwoQubit) (h : G * G = 1) :
    ((1 / 2 : ℂ) • (1 + G)) * ((1 / 2 : ℂ) • (1 + G)) = (1 / 2 : ℂ) • (1 + G) := by
  rw [Matrix.smul_mul, Matrix.mul_smul, smul_smul]
  have e : (1 + G) * (1 + G) = (2 : ℂ) • (1 + G) := by
    simp only [Matrix.add_mul, Matrix.mul_add, one_mul, mul_one, h]
    rw [show (2 : ℂ) = 1 + 1 by norm_num, add_smul, one_smul]
    abel
  rw [e, smul_smul]
  norm_num

theorem projX_mul : projX * projX = projX := half_projector_mul XX XX_sq
theorem projZ_mul : projZ * projZ = projZ := half_projector_mul ZZ ZZ_sq

theorem projX_star : star projX = projX := by
  simp [projX, star_smul, XX_star]
theorem projZ_star : star projZ = projZ := by
  simp [projZ, star_smul, ZZ_star]

theorem phiPlus_XX : XX *ᵥ phiPlus = phiPlus := by
  funext ⟨i, j⟩
  fin_cases i <;> fin_cases j <;>
    norm_num [XX, tensor, Matrix.kroneckerMap_apply, pauliX, phiPlus,
      Matrix.mulVec, dotProduct, Fintype.sum_prod_type, Fin.sum_univ_two]

theorem phiPlus_ZZ : ZZ *ᵥ phiPlus = phiPlus := by
  funext ⟨i, j⟩
  fin_cases i <;> fin_cases j <;>
    norm_num [ZZ, tensor, Matrix.kroneckerMap_apply, pauliZ, phiPlus,
      Matrix.mulVec, dotProduct, Fintype.sum_prod_type, Fin.sum_univ_two]

theorem joint_eigenspace (ψ : PairIndex → ℂ) :
    (XX *ᵥ ψ = ψ ∧ ZZ *ᵥ ψ = ψ) ↔ ∃ c : ℂ, ψ = c • phiPlus := by
  constructor
  · rintro ⟨hx, hz⟩
    have h00 := congrFun hx (0, 0)
    have h01 := congrFun hz (0, 1)
    have h10 := congrFun hz (1, 0)
    norm_num [XX, ZZ, tensor, Matrix.kroneckerMap_apply, pauliX, pauliZ,
      Matrix.mulVec, dotProduct, Fintype.sum_prod_type, Fin.sum_univ_two] at h00 h01 h10
    have h01' : ψ (0, 1) = 0 := by linear_combination -(1 / 2 : ℂ) * h01
    have h10' : ψ (1, 0) = 0 := by linear_combination -(1 / 2 : ℂ) * h10
    have hn := bellScale_ne_zero
    refine ⟨ψ (0, 0) / bellScale, ?_⟩
    funext ⟨i, j⟩
    fin_cases i <;> fin_cases j <;>
      norm_num [phiPlus, h00, h01', h10', Pi.smul_apply, smul_eq_mul, div_mul_cancel₀, hn]
  · rintro ⟨c, rfl⟩
    simp [Matrix.mulVec_smul, phiPlus_XX, phiPlus_ZZ]

theorem projector_product :
    projX * projZ = rhoPhiPlus ∧ projZ * projX = rhoPhiPlus ∧
      (1 / 4 : ℂ) • (1 + XX + ZZ - tensor pauliY pauliY) = rhoPhiPlus := by
  have h : XX * ZZ = -tensor pauliY pauliY := by
    rw [XX, ZZ, tensor_mul, pauliX_mul_Z]
    ext i j
    simp [tensor, Matrix.kroneckerMap_apply, smul_eq_mul]
    linear_combination (pauliY i.1 j.1 * pauliY i.2 j.2) * Complex.I_mul_I
  have h' : ZZ * XX = XX * ZZ := by
    rw [XX, ZZ, tensor_mul, tensor_mul, pauliZ_mul_X]
    ext i j
    simp [tensor, Matrix.kroneckerMap_apply]
  have expand : projX * projZ = (1 / 4 : ℂ) • (1 + XX + ZZ - tensor pauliY pauliY) := by
    unfold projX projZ
    rw [Matrix.smul_mul, Matrix.mul_smul, smul_smul]
    norm_num [Matrix.add_mul, Matrix.mul_add, h, sub_eq_add_neg, add_assoc, add_comm, add_left_comm]
  have comm : projZ * projX = projX * projZ := by
    unfold projX projZ
    rw [Matrix.smul_mul, Matrix.mul_smul, smul_smul,
      Matrix.smul_mul, Matrix.mul_smul, smul_smul]
    simp only [Matrix.add_mul, Matrix.mul_add, one_mul, mul_one, h']
    congr 1
    abel
  have entries : (1 / 4 : ℂ) • (1 + XX + ZZ - tensor pauliY pauliY) = rhoPhiPlus := by
    ext ⟨i, j⟩ ⟨k, l⟩
    fin_cases i <;> fin_cases j <;> fin_cases k <;> fin_cases l <;>
      norm_num [XX, ZZ, tensor, Matrix.kroneckerMap_apply, pauliX, pauliY, pauliZ,
        Matrix.one_apply, rhoPhiPlus, outer, phiPlus, bellScale_star, bellScale_conj, bellScale_mul_self,
        Complex.I_mul_I]
  exact ⟨expand.trans entries, comm.trans (expand.trans entries), entries⟩

private theorem psd_projector_support {n : Type*} [Fintype n] [DecidableEq n]
    (ρ P : Matrix n n ℂ) (hρ : ρ.PosSemidef) (hp : P * P = P) (hs : star P = P)
    (ht : (ρ * P).trace = ρ.trace) : ρ * P = ρ ∧ P * ρ = ρ := by
  let Q := 1 - P
  have hQ : Q * Q = Q := by
    dsimp [Q]
    simp only [sub_mul, mul_sub, hp, one_mul, mul_one, sub_self, sub_zero]
  have hQs : star Q = Q := by simp [Q, hs]
  obtain ⟨R, hR⟩ := CStarAlgebra.nonneg_iff_eq_star_mul_self.mp hρ.nonneg
  have zeroTrace : (star (R * Q) * (R * Q)).trace = 0 := by
    calc
      _ = (Q * (ρ * Q)).trace := by rw [star_mul, hQs, Matrix.mul_assoc, ← Matrix.mul_assoc (star R), ← hR]
      _ = (ρ * Q).trace := by rw [Matrix.trace_mul_comm Q, Matrix.mul_assoc, hQ]
      _ = 0 := by simp [Q, mul_sub, Matrix.trace_sub, ht]
  have zeroRQ : R * Q = 0 :=
    Matrix.trace_conjTranspose_mul_self_eq_zero_iff.mp zeroTrace
  have zr : ρ * Q = 0 := by rw [hR, Matrix.mul_assoc, zeroRQ, mul_zero]
  have zp : ρ * P = ρ := by
    exact (sub_eq_zero.mp (show ρ - ρ * P = 0 by simpa [Q, mul_sub] using zr)).symm
  refine ⟨zp, ?_⟩
  have hρs : star ρ = ρ := hρ.isHermitian.eq
  simpa only [star_mul, hs, hρs] using congrArg star zp

private theorem rank_one_sandwich {n : Type*} [Fintype n] (ψ : n → ℂ) (M : Matrix n n ℂ) :
    outer ψ * M * outer ψ = expectation ψ M • outer ψ := by
  ext i j
  simp only [outer, expectation, Matrix.mul_apply, Matrix.mulVec, dotProduct,
    Matrix.smul_apply, smul_eq_mul, Pi.star_apply]
  simp_rw [Finset.sum_mul, Finset.mul_sum, Finset.sum_mul]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => by ring

theorem rhoPhiPlus_trace : rhoPhiPlus.trace = 1 := by
  norm_num [rhoPhiPlus, Matrix.trace, outer, phiPlus, Fintype.sum_prod_type, Fin.sum_univ_two,
    bellScale_star, bellScale_conj, bellScale_mul_self]

theorem bell_stabilizer_certification (ρ : TwoQubit) (hρ : ρ.PosSemidef)
    (ht : ρ.trace = 1) (hx : (ρ * XX).trace = 1) (hz : (ρ * ZZ).trace = 1) :
    ρ = rhoPhiPlus := by
  have tx : (ρ * projX).trace = ρ.trace := by
    norm_num [projX, Matrix.mul_smul, Matrix.mul_add, Matrix.trace_smul, Matrix.trace_add, ht, hx]
  have tz : (ρ * projZ).trace = ρ.trace := by
    norm_num [projZ, Matrix.mul_smul, Matrix.mul_add, Matrix.trace_smul, Matrix.trace_add, ht, hz]
  have sx := psd_projector_support ρ projX hρ projX_mul projX_star tx
  have sz := psd_projector_support ρ projZ hρ projZ_mul projZ_star tz
  have sandwich : rhoPhiPlus * ρ * rhoPhiPlus = ρ := by
    rw [← projector_product.1, Matrix.mul_assoc projX projZ, sz.2, sx.2,
      ← Matrix.mul_assoc, sx.1, sz.1]
  have scale : expectation phiPlus ρ • rhoPhiPlus = ρ :=
    (rank_one_sandwich phiPlus ρ).symm.trans sandwich
  have tr := congrArg Matrix.trace scale
  simp [Matrix.trace_smul, rhoPhiPlus_trace, ht] at tr
  simpa [tr] using scale.symm

theorem bell_partial_traceB : partialTraceB rhoPhiPlus = (1 / 2 : ℂ) • 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [partialTraceB, rhoPhiPlus, outer, phiPlus, Fin.sum_univ_two,
      Matrix.one_apply, bellScale_star, bellScale_conj, bellScale_mul_self]

theorem bell_partial_traceA : partialTraceA rhoPhiPlus = (1 / 2 : ℂ) • 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [partialTraceA, rhoPhiPlus, outer, phiPlus, Fin.sum_univ_two,
      Matrix.one_apply, bellScale_star, bellScale_conj, bellScale_mul_self]

theorem bell_not_product_pure (u v : Qubit → ℂ) :
    rhoPhiPlus ≠ outer (fun i : PairIndex => u i.1 * v i.2) := by
  intro h
  have e := congrArg (fun M => (partialTraceB M).det) h
  rw [bell_partial_traceB] at e
  have zeroDet : (partialTraceB (outer (fun i : PairIndex => u i.1 * v i.2))).det = 0 := by
    simp only [Matrix.det_fin_two, partialTraceB, outer, Fin.sum_univ_two, star_mul]
    ring
  rw [zeroDet, Matrix.det_fin_two] at e
  norm_num [Matrix.one_apply] at e

end QBDMathlib.Ch15
```

**Verification Summary:**

The Lean 4 kernel with Mathlib proves that unit expectations on both $XX$ and $ZZ$ uniquely force any valid two-qubit density matrix to be $|\Phi^+\rangle\langle\Phi^+|$, with maximally mixed marginals and provable entanglement. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Bell Stabilizer Certification** <Ref id="15.1.5" label="§15.1.5" />.

### 15.1.5.3 Commentary: Product Stabilizers vs Bell Projectors {#15.1.5.3}

:::info[**Certification of Bell Coherence from Joint Stabilizer Measurements**]
:::

Measuring $ZZ$ alone distinguishes equal computational labels from unequal ones. The equal-label sector still contains both $|00\rangle$ and $|11\rangle$, so a state can pass that check without exhibiting any entanglement. The Bell projector requires the second measurement $XX$. Inside the equal-label sector, that operator interchanges the two basis kets and resolves their relative sign.

The common positive sector supports only the symmetric superposition, so observers who certify both checks on a common preparation determine its full two-qubit support. The distinction matters for bridge memory. Preserving a single check during rewrites retains one parity constraint and can leave a classically correlated mixture admissible. Preserving both checks of a previously certified preparation retains its coherence as well as the equality of its computational labels. The joint certification therefore gives a state-level test for a memory that an individual parity check cannot supply.

---

### 15.1.6 Lemma: Directional-Moment Bridge Suppression {#15.1.6}

:::info[**Directional-Moment Perturbation Bound from the Bridge Fraction**]
:::

Let $M_{\mathrm{bulk}}$ denote the mean of $m_{\mathrm{bulk}}>0$ unit directional moments and $M$ the mean after adding $m_b$ bridge moments in the same tangent frame, with bridge fraction $f=m_b/(m_{\mathrm{bulk}}+m_b)$. Then $\|M-M_{\mathrm{bulk}}\|_{\mathrm{op}}$ is bounded by $f$, with the following mesoscopic bounds when $m_{\mathrm{bulk}}\ge cL^3$ for dimensionless radius $L=R/\ell_0>0$ and constants $c,b>0$:

$$
m_b=1\ \Longrightarrow\ f\le c^{-1}L^{-3},\qquad
m_b\le bL\ \Longrightarrow\ f\le (b/c)L^{-2}.
$$

### 15.1.6.1 Proof: Directional-Moment Bridge Suppression {#15.1.6.1}

:::tip[**Operator-Norm Control by Rayleigh Quotients and Explicit Bridge Counts**]
:::

**I. Unit Directional Summands**

In the bulk comparison of **Bi-Metric Structure** <Ref id="15.1.2" label="§15.1.2" />, the two averages use the same tangent frame and bulk summands.

For each transported unit direction $n_e$, let $Q_e=n_e\otimes n_e$ as in **Directional Measures** <Ref id="12.2.3" label="§12.2.3" />. Then $0\preceq Q_e\preceq I$, hence its averages obey the same order.

**II. Normalized Means and Operator Norm**

Let $m_{\mathrm{bulk}}>0$ and $m_b$ denote the bulk and bridge counts. When $m_b>0$, let $M_b$ denote the mean over the bridge directions. Then for $f=m_b/(m_b+m_{\mathrm{bulk}})$,

$$
\begin{aligned}
M&=\frac{m_bM_b+m_{\mathrm{bulk}}M_{\mathrm{bulk}}}{m_b+m_{\mathrm{bulk}}}
=fM_b+(1-f)M_{\mathrm{bulk}},\\
M-M_{\mathrm{bulk}}&=f(M_b-M_{\mathrm{bulk}}).
\end{aligned}
$$

If $f=0$ there are no bridge summands and the difference vanishes.

For a tangent vector $v$, the unit norm of $n_e$ and Cauchy-Schwarz give $(n_e^\top v)^2\le\|v\|^2$. Hence each of the two normalized means has a quadratic form in $[0,\|v\|^2]$, and taking their difference yields

$$
-\|v\|^2\le v^\top(M_b-M_{\mathrm{bulk}})v\le\|v\|^2 .
$$

In the eigenbasis of the symmetric difference $D=M_b-M_{\mathrm{bulk}}$, a unit vector $v=\sum_i c_i v_i$ satisfies $v^\top Dv=\sum_i |c_i|^2\lambda_i$. Its absolute value is bounded by $\max_i|\lambda_i|$, with equality at an eigenvector of largest absolute eigenvalue. This equals $\|D\|_{\mathrm{op}}$, so the preceding quadratic form bound implies $\|M-M_{\mathrm{bulk}}\|_{\mathrm{op}}=f\|D\|_{\mathrm{op}}\le f$. The constant is sharp over the stated class: in a two-dimensional tangent space take every bulk direction along $e_1$ and every bridge direction along $e_2$. Then $D=e_2 e_2^\top-e_1 e_1^\top$ has eigenvalues $-1,1$.

For the signed-weight comparison the sum is divided by the number of summands, not by the sum of the possibly signed weights. Since each $Q_e$ has operator norm one, each normalized mean with $|w_e|\le B$ has norm at most $B$, and

$$
\|M-M_{\mathrm{bulk}}\|_{\mathrm{op}}
=f\|M_b-M_{\mathrm{bulk}}\|_{\mathrm{op}}
\le f(\|M_b\|_{\mathrm{op}}+\|M_{\mathrm{bulk}}\|_{\mathrm{op}})
\le 2Bf .
$$

**III. Mesoscopic Counting Bounds**

Let $L=R/\ell_0$ denote the dimensionless radius, with $m_{\mathrm{bulk}}\ge cL^3$ for $L\ge L_0$. In either case the denominator is at least $m_{\mathrm{bulk}}>0$, so

$$
f=\frac{m_b}{m_b+m_{\mathrm{bulk}}}
\le\frac{m_b}{m_{\mathrm{bulk}}}\le\frac{m_b}{cL^3}
\le
\begin{cases}
c^{-1}L^{-3} & m_b=1,\\
(b/c)L^{-2} & m_b\le bL.
\end{cases}
$$

Both estimates depend on the fixed-bulk comparison and the lower counting bound.

**IV. Bridge-Fraction Bound**

For the fixed bulk sample, the directional moment changes by operator norm at most $f$. In three-dimensional counting the stated single-link and bounded-length chain families give respective bounds $c^{-1}L^{-3}$ and $(b/c)L^{-2}$.

Q.E.D.

### 15.1.6.2 Type-Theoretic Validation via Lean 4 and Mathlib {#15.1.6.2}

:::note[**Lean 4 Encoding of Directional-Moment Bridge Suppression via Operator-Norm Perturbation Bounds**]
:::

Type-theoretic certification of the sharp operator-norm perturbation bounds on blended directional-moment tensors and $O(L^{-3})$ and $O(L^{-2})$ bridge-fraction scaling established in **Directional-Moment Bridge Suppression** <Ref id="15.1.6" label="§15.1.6" /> proceeds via the following verification strategy:

1.  **Model:** Real inner-product space rank-one directional moment operators $v \mapsto \langle n, v \rangle n$ blended with bridge weight fraction $f \ge 0$, together with cubic bulk-volume counts $c L^3$.
2.  **Certified Claims:** Blending a bulk directional-moment average with unit bridge vectors shifts the quadratic form and operator norm by at most $f$ (and at most $2 B f$ for signed weights bounded by $B$); orthogonal unit vectors attain the bound sharply; a single bridge has fraction at most $c^{-1} L^{-3}$; and a chain of at most $b L$ bridge edges has fraction at most $(b/c) L^{-2}$.
3.  **Scope Boundary:** The suppression bounds apply to convex and signed blends of unit-norm directional vectors; cubic bulk volume scaling $c L^3 \le N_{\mathrm{bulk}}$ is supplied as a geometric premise.

```lean
module

public import Mathlib.Analysis.InnerProductSpace.Rayleigh
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Tactic

@[expose] public section

namespace QBDMathlib.Ch15

open ContinuousLinearMap InnerProductSpace
open scoped BigOperators RealInnerProductSpace

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

noncomputable def directionalMoment (n : E) : E →L[ℝ] E := rankOne ℝ n n

theorem directionalMoment_quadratic (n v : E) (hn : ‖n‖ = 1) :
    0 ≤ ⟪directionalMoment n v, v⟫ ∧ ⟪directionalMoment n v, v⟫ ≤ ‖v‖ ^ 2 := by
  have h := norm_inner_le_norm (𝕜 := ℝ) n v
  rw [hn, one_mul, Real.norm_eq_abs] at h
  have habs := abs_le.mp h
  have hs : ⟪v, n⟫ = ⟪n, v⟫ := real_inner_comm _ _
  simp only [directionalMoment, inner_left_rankOne_apply, hs]
  constructor
  · exact mul_self_nonneg _
  · nlinarith [mul_nonneg (sub_nonneg.mpr habs.2) (by linarith [habs.1] : 0 ≤ ‖v‖ + ⟪n, v⟫)]

noncomputable def weightedMoment {ι : Type*} [Fintype ι] (w : ι → ℝ) (n : ι → E) : E →L[ℝ] E :=
  (Fintype.card ι : ℝ)⁻¹ • ∑ i, w i • directionalMoment (n i)

noncomputable def momentMean {ι : Type*} [Fintype ι] (n : ι → E) : E →L[ℝ] E :=
  weightedMoment (fun _ => 1) n

private theorem mean_quadratic {ι : Type*} [Fintype ι] [Nonempty ι]
    (n : ι → E) (hn : ∀ i, ‖n i‖ = 1) (v : E) :
    0 ≤ ⟪momentMean n v, v⟫ ∧ ⟪momentMean n v, v⟫ ≤ ‖v‖ ^ 2 := by
  have hc : 0 < (Fintype.card ι : ℝ) := by exact_mod_cast Fintype.card_pos
  simp only [momentMean, weightedMoment, one_smul, smul_apply, sum_apply, real_inner_smul_left, sum_inner]
  constructor
  · exact mul_nonneg (by positivity) (Finset.sum_nonneg fun i _ => (directionalMoment_quadratic _ v (hn i)).1)
  · calc
      _ ≤ (Fintype.card ι : ℝ)⁻¹ * ∑ _i : ι, ‖v‖ ^ 2 :=
        mul_le_mul_of_nonneg_left (Finset.sum_le_sum fun i _ => (directionalMoment_quadratic _ v (hn i)).2)
          (by positivity)
      _ = ‖v‖ ^ 2 := by simp [hc.ne']

noncomputable def bridgeFraction (bridge bulk : ℝ) : ℝ := bridge / (bridge + bulk)

noncomputable def blend (f : ℝ) (bridge bulk : E →L[ℝ] E) : E →L[ℝ] E :=
  f • bridge + (1 - f) • bulk

private theorem blend_sub (f : ℝ) (B M : E →L[ℝ] E) : blend f B M - M = f • (B - M) := by
  simp [blend, sub_smul, smul_sub]
  abel

theorem bridge_quadratic {ι κ : Type*} [Fintype ι] [Nonempty ι]
    [Fintype κ] [Nonempty κ] (n : ι → E) (b : κ → E)
    (hn : ∀ i, ‖n i‖ = 1) (hb : ∀ i, ‖b i‖ = 1) {f : ℝ} (hf : 0 ≤ f) (v : E) :
    |⟪(blend f (momentMean b) (momentMean n) - momentMean n) v, v⟫| ≤ f * ‖v‖ ^ 2 := by
  obtain ⟨hn₀, hn₁⟩ := mean_quadratic n hn v
  obtain ⟨hb₀, hb₁⟩ := mean_quadratic b hb v
  rw [blend_sub]
  simp only [smul_apply, sub_apply, real_inner_smul_left, inner_sub_left, abs_mul,
    abs_of_nonneg hf]
  have habs : |⟪momentMean b v, v⟫ - ⟪momentMean n v, v⟫| ≤ ‖v‖ ^ 2 :=
    abs_le.mpr ⟨by linarith, by linarith⟩
  exact mul_le_mul_of_nonneg_left habs hf

private theorem mean_symmetric {ι : Type*} [Fintype ι] (n : ι → E) :
    (momentMean n).IsSymmetric := by
  intro x y
  change ⟪momentMean n x, y⟫ = ⟪x, momentMean n y⟫
  simp only [momentMean, weightedMoment, one_smul, smul_apply, sum_apply, real_inner_smul_left,
    real_inner_smul_right, sum_inner, inner_sum, directionalMoment,
    inner_left_rankOne_apply, inner_right_rankOne_apply]

theorem bridge_operator_norm {ι κ : Type*} [Fintype ι] [Nonempty ι]
    [Fintype κ] [Nonempty κ] (n : ι → E) (b : κ → E)
    (hn : ∀ i, ‖n i‖ = 1) (hb : ∀ i, ‖b i‖ = 1) {f : ℝ} (hf : 0 ≤ f) :
    ‖blend f (momentMean b) (momentMean n) - momentMean n‖ ≤ f := by
  let D := blend f (momentMean b) (momentMean n) - momentMean n
  have hs : D.IsSymmetric := by
    have e : D = f • (momentMean b - momentMean n) := blend_sub ..
    rw [e]
    intro x y
    change ⟪(f • (momentMean b - momentMean n)) x, y⟫ = ⟪x, (f • (momentMean b - momentMean n)) y⟫
    simp only [smul_apply, sub_apply, real_inner_smul_left, real_inner_smul_right,
      inner_sub_left, inner_sub_right]
    have sb : ⟪momentMean b x, y⟫ = ⟪x, momentMean b y⟫ := mean_symmetric b x y
    have sn : ⟪momentMean n x, y⟫ = ⟪x, momentMean n y⟫ := mean_symmetric n x y
    rw [sb, sn]
  change ‖D‖ ≤ f
  rw [D.norm_eq_iSup_rayleighQuotient hs]
  apply ciSup_le
  intro v
  by_cases hv : v = 0
  · simpa [hv] using hf
  · rw [rayleighQuotient, reApplyInnerSelf_apply, abs_div, abs_sq,
      div_le_iff₀ (sq_pos_of_ne_zero (norm_ne_zero_iff.mpr hv))]
    exact bridge_quadratic n b hn hb hf v

private theorem weighted_norm {ι : Type*} [Fintype ι] [Nonempty ι]
    (n : ι → E) (w : ι → ℝ) (hn : ∀ i, ‖n i‖ = 1) {B : ℝ}
    (hw : ∀ i, |w i| ≤ B) : ‖weightedMoment w n‖ ≤ B := by
  have hc : 0 < (Fintype.card ι : ℝ) := by exact_mod_cast Fintype.card_pos
  rw [weightedMoment, norm_smul, Real.norm_eq_abs, abs_of_nonneg (by positivity)]
  calc
    _ ≤ (Fintype.card ι : ℝ)⁻¹ * ∑ i : ι, ‖w i • directionalMoment (n i)‖ :=
      mul_le_mul_of_nonneg_left (norm_sum_le _ _) (by positivity)
    _ ≤ (Fintype.card ι : ℝ)⁻¹ * ∑ _i : ι, B := by
      apply mul_le_mul_of_nonneg_left _ (by positivity)
      apply Finset.sum_le_sum
      intro i _
      simpa [directionalMoment, norm_smul, norm_rankOne, hn i, Real.norm_eq_abs] using hw i
    _ = B := by simp [hc.ne']

theorem signed_bridge_operator_norm {ι κ : Type*} [Fintype ι] [Nonempty ι]
    [Fintype κ] [Nonempty κ] (n : ι → E) (b : κ → E) (w : ι → ℝ) (z : κ → ℝ)
    (hn : ∀ i, ‖n i‖ = 1) (hb : ∀ i, ‖b i‖ = 1) {B f : ℝ} (hf : 0 ≤ f)
    (hw : ∀ i, |w i| ≤ B) (hz : ∀ i, |z i| ≤ B) :
    ‖blend f (weightedMoment z b) (weightedMoment w n) - weightedMoment w n‖ ≤ 2 * B * f := by
  rw [blend_sub, norm_smul, Real.norm_eq_abs, abs_of_nonneg hf]
  calc
    _ ≤ f * (‖weightedMoment z b‖ + ‖weightedMoment w n‖) :=
      mul_le_mul_of_nonneg_left (norm_sub_le _ _) hf
    _ ≤ f * (B + B) :=
      mul_le_mul_of_nonneg_left (add_le_add (weighted_norm b z hb hz) (weighted_norm n w hn hw)) hf
    _ = _ := by ring

theorem orthogonal_moments_sharp (e₁ e₂ : E) (h₁ : ‖e₁‖ = 1) (h₂ : ‖e₂‖ = 1)
    (h : ⟪e₁, e₂⟫ = 0) :
    let D := directionalMoment e₂ - directionalMoment e₁
    D e₁ = -e₁ ∧ D e₂ = e₂ ∧ ‖D‖ = 1 := by
  dsimp only
  have h' : ⟪e₂, e₁⟫ = 0 := by simpa [real_inner_comm e₂ e₁] using h
  have a : (directionalMoment e₂ - directionalMoment e₁) e₁ = -e₁ := by
    simp [directionalMoment, h', h₁]
  have b : (directionalMoment e₂ - directionalMoment e₁) e₂ = e₂ := by
    simp [directionalMoment, h, h₂]
  refine ⟨a, b, le_antisymm ?_ ?_⟩
  · have hupper := bridge_operator_norm (fun _ : Unit => e₁) (fun _ : Unit => e₂)
      (fun _ => h₁) (fun _ => h₂) (f := 1) zero_le_one
    simpa [blend, momentMean, weightedMoment] using hupper
  · have hl := (directionalMoment e₂ - directionalMoment e₁).le_opNorm e₂
    simpa [b, h₂] using hl

theorem planar_moments_sharp :
    let e₁ := EuclideanSpace.single (0 : Fin 2) (1 : ℝ)
    let e₂ := EuclideanSpace.single (1 : Fin 2) (1 : ℝ)
    let D := directionalMoment e₂ - directionalMoment e₁
    D e₁ = -e₁ ∧ D e₂ = e₂ ∧ ‖D‖ = 1 := by
  dsimp only
  apply orthogonal_moments_sharp
  · simp [PiLp.norm_single]
  · simp [PiLp.norm_single]
  · norm_num [EuclideanSpace.inner_single_left, PiLp.single_apply]

theorem single_bridge_count {bulk c L : ℝ} (hc : 0 < c) (hL : 0 < L)
    (h : c * L ^ 3 ≤ bulk) : bridgeFraction 1 bulk ≤ c⁻¹ * (L ^ 3)⁻¹ := by
  have hp : 0 < c * L ^ 3 := by positivity
  rw [bridgeFraction, ← mul_inv, ← one_div]
  exact one_div_le_one_div_of_le hp (by linarith)

theorem chain_bridge_count {bridge bulk b c L : ℝ} (hb : 0 ≤ bridge) (hc : 0 < c) (hL : 0 < L)
    (h : c * L ^ 3 ≤ bulk) (hbridge : bridge ≤ b * L) :
    bridgeFraction bridge bulk ≤ b / c * (L ^ 2)⁻¹ := by
  have hp : 0 < c * L ^ 3 := by positivity
  unfold bridgeFraction
  calc
    _ ≤ (b * L) / (c * L ^ 3) := div_le_div₀ (hb.trans hbridge) hbridge hp (by linarith)
    _ = _ := by field_simp

end QBDMathlib.Ch15
```

**Verification Summary:**

The Lean 4 kernel with Mathlib proves sharp operator-norm and quadratic-form perturbation bounds for directional-moment blends and certifies the $O(L^{-3})$ single-bridge and $O(L^{-2})$ bridge-chain fraction bounds. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Directional-Moment Bridge Suppression** <Ref id="15.1.6" label="§15.1.6" />.

### 15.1.6.3 Diagram: Embedding Failure {#15.1.6.3}

:::note[**Embedding Failure through Full-Graph and Bulk Routes**]
:::

```text
    [ THE GRAPH (G) ]                     [ THE MANIFOLD (M) ]

    (A) ----------- (B)                   (A)               (B)
     | \           / |                     |                 |
     |  \ (Bulk)  /  |                     |   (Geodesic)    |
     |   \       /   |                     |      path       |
    (C)---(D)---(E)--(F)                  (C)----(D)----(E)--(F)

    * In G, the edge A-B exists.          * In M, the edge A-B is "screened."
    * d_topo(A,B) = 1.                    * The metric requires traversing C-D-E.
                                          * d_geo(A,B) = 4 units.
                                          * The "Shortcut" is topologically
                                            present but geometrically absent.
```

### 15.1.6.4 Commentary: Invisibility of High-Frequency Topology {#15.1.6.4}

:::info[**Screening of Sparse Bridge Support in the Mesoscopic Directional-Moment Average**]
:::

The "geometry" of General Relativity in this comparison is constructed from statistical averages of local causal interactions. Topological bridges represent singular, high-frequency connections, single threads that defy the local average. A ball containing a number of bulk contributions proportional to its volume gives an individual bridge a weight inversely proportional to that volume. A chain whose length grows like the ball radius receives a larger weight, which also tends to zero.

The graph retains the bridge even where the normalized directional moment changes negligibly. Turning that suppression into a bound on a reconstructed geodesic requires a regular reconstruction map and a positive lower bound on the metric. The counting argument compares means with the same transported bulk directions, so a reconstruction that resamples those directions also needs an estimate for the changed bulk contribution. The bound concerns spatial geometry at the averaging scale, while directed causal reach requires its own analysis.

---

### 15.1.7 Lemma: Geodesic Screening Stability {#15.1.7}

:::info[**Stability of Intrinsic Distance through Uniform Metric Comparison**]
:::

Suppose two spatial metrics on a common controlled domain have $g\ge mI$, a uniform reconstruction estimate $\|g'-g\|_{\mathrm{op}}\le L_g f$, and $\epsilon=L_g f/m<1$. Then their intrinsic distances satisfy $\sqrt{1-\epsilon}\,d_g\le d_{g'}\le\sqrt{1+\epsilon}\,d_g$.

### 15.1.7.1 Proof: Geodesic Screening Stability {#15.1.7.1}

:::tip[**Control of Path Lengths through Pointwise Quadratic-Form Bounds**]
:::

**I. Reconstruction Premise**

In the common bulk chart of **Bi-Metric Structure** <Ref id="15.1.2" label="§15.1.2" />, both metrics are compared on the same curve family. The operator norms and $g\ge mI$ use the same background inner product, with $m>0$. The bound $\|g'-g\|_{\mathrm{op}}\le L_gf$ is uniform over the common curve domain, with $L_g f$ a fixed upper bound.

A sufficient comparison is a common chart and tangent identification, fixed bulk summands, and a uniform $L_g$-Lipschitz calibration from the unit moment to the positive spatial metric. The prerequisite moment estimate is $\|M-M_{\mathrm{bulk}}\|_{\mathrm{op}}\le f$ in **Directional-Moment Bridge Suppression** <Ref id="15.1.6" label="§15.1.6" />. A changed bulk embedding requires a separate bound for its effect on the summands.

**II. Pointwise Metric Comparison**

For the stated constant $\epsilon=L_g f/m$, the difference of the two symmetric forms obeys, for each tangent vector $v$,

$$
|(g'-g)(v,v)|\le \|g'-g\|\,\|v\|^2
\le L_g f\,\|v\|^2
\le \frac{L_g f}{m}g(v,v)=\epsilon\,g(v,v).
$$

The first inequality uses the induced operator norm and Cauchy-Schwarz. The last uses the common positive lower bound $g(v,v)\ge m\|v\|^2$. Rearranging and taking $v=\dot\gamma(t)$ at each differentiability point gives

$$
(1-\epsilon)g(\dot\gamma,\dot\gamma)\le
g'(\dot\gamma,\dot\gamma)\le
(1+\epsilon)g(\dot\gamma,\dot\gamma).
$$

**III. Integration and Curve Infima**

The square root is increasing on the nonnegative reals. Integrate its pointwise bounds over each connecting curve in the common domain:

$$
\sqrt{1-\epsilon}\,d_g(x,y)\le \sqrt{1-\epsilon}\,L_g(\gamma)
\le L_{g'}(\gamma)\le \sqrt{1+\epsilon}\,L_g(\gamma).
$$

The middle term is bounded below on the whole curve family. For the upper bound at finite distance, choose curves $\gamma_j$ with $L_g(\gamma_j)\le d_g(x,y)+1/j$. The infimum defining $d_{g'}$ gives

$$
\sqrt{1-\epsilon}\,d_g(x,y)\le d_{g'}(x,y)
\le L_{g'}(\gamma_j)\le \sqrt{1+\epsilon}\,(d_g(x,y)+1/j).
$$

Sending $j$ to infinity proves the claimed upper bound without assuming a length minimizer exists.

**IV. Intrinsic Distance Stability**

On the common curve domain the reconstructed distance lies between $\sqrt{1-\epsilon}\,d_g$ and $\sqrt{1+\epsilon}\,d_g$ when $\epsilon<1$.

Q.E.D.

### 15.1.7.2 Type-Theoretic Validation via Lean 4 and Mathlib {#15.1.7.2}

:::note[**Lean 4 Encoding of Geodesic Screening Stability via Metric Perturbation and Infimum Length Comparison**]
:::

Type-theoretic certification of the two-sided multiplicative stability of perturbed quadratic speeds, curve-length integrals, and infimum geodesic distances established in **Geodesic Screening Stability** <Ref id="15.1.7" label="§15.1.7" /> proceeds via the following verification strategy:

1.  **Model:** Non-negative metric quadratic speeds $g, g'$ obeying $|g' - g| \le k f q$ with ellipticity $m q \le g$, integrable square-root curve speeds over a measure space, and infima over non-empty curve families.
2.  **Certified Claims:** Relative metric perturbation is bounded by $\varepsilon = k f / m$ on both sides; taking square roots preserves two-sided multiplicative factors $\sqrt{1 - \varepsilon}$ and $\sqrt{1 + \varepsilon}$; integrating preserves both bounds across curve lengths; and taking infima over all admissible curves bounds the perturbed geodesic distance between $\sqrt{1 - \varepsilon}$ and $\sqrt{1 + \varepsilon}$ times the unperturbed distance.
3.  **Scope Boundary:** Stability holds for any perturbation parameter $\varepsilon < 1$ under the ellipticity lower bound $m > 0$ and integrability of curve speeds.

```lean
module

public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Tactic

@[expose] public section

namespace QBDMathlib.Ch15

open Set MeasureTheory
open scoped BigOperators

theorem metric_comparison {g g' m k f q : ℝ} (hm : 0 < m) (hk : 0 ≤ k * f)
    (h : m * q ≤ g) (hp : |g' - g| ≤ k * f * q) :
    (1 - k * f / m) * g ≤ g' ∧ g' ≤ (1 + k * f / m) * g := by
  have e := mul_le_mul_of_nonneg_left h (div_nonneg hk hm.le)
  have hcancel : k * f / m * (m * q) = k * f * q := by field_simp
  rw [hcancel] at e
  obtain ⟨lo, hi⟩ := abs_le.mp hp
  constructor <;> linarith only [lo, hi, e, sub_mul (1 : ℝ) (k * f / m) g,
    add_mul (1 : ℝ) (k * f / m) g, one_mul g]

theorem integral_speed_comparison {T : Type*} [MeasurableSpace T] {μ : Measure T}
    {u v : T → ℝ} {a b : ℝ} (hu : Integrable u μ) (hv : Integrable v μ)
    (h : ∀ᵐ t ∂μ, a * u t ≤ v t ∧ v t ≤ b * u t) :
    a * (∫ t, u t ∂μ) ≤ ∫ t, v t ∂μ ∧
      (∫ t, v t ∂μ) ≤ b * ∫ t, u t ∂μ := by
  constructor
  · simpa only [integral_const_mul] using integral_mono_ae (hu.const_mul a) hv (h.mono fun _ h => h.1)
  · simpa only [integral_const_mul] using integral_mono_ae hv (hu.const_mul b) (h.mono fun _ h => h.2)

theorem sqrt_speed_comparison {x y ε : ℝ} (hx : 0 ≤ x) (hε : ε < 1)
    (lo : (1 - ε) * x ≤ y) (hi : y ≤ (1 + ε) * x) :
    Real.sqrt (1 - ε) * Real.sqrt x ≤ Real.sqrt y ∧
      Real.sqrt y ≤ Real.sqrt (1 + ε) * Real.sqrt x := by
  constructor
  · rw [← Real.sqrt_mul (by linarith : 0 ≤ 1 - ε)]
    exact Real.sqrt_le_sqrt lo
  · rw [← Real.sqrt_mul' (1 + ε) hx]
    exact Real.sqrt_le_sqrt hi

theorem integral_length_comparison {T : Type*} [MeasurableSpace T] {μ : Measure T}
    {g g' : T → ℝ} {ε : ℝ} (hε : ε < 1)
    (hg : Integrable (fun t => Real.sqrt (g t)) μ)
    (hg' : Integrable (fun t => Real.sqrt (g' t)) μ)
    (h : ∀ᵐ t ∂μ, 0 ≤ g t ∧ (1 - ε) * g t ≤ g' t ∧ g' t ≤ (1 + ε) * g t) :
    Real.sqrt (1 - ε) * (∫ t, Real.sqrt (g t) ∂μ) ≤ ∫ t, Real.sqrt (g' t) ∂μ ∧
      (∫ t, Real.sqrt (g' t) ∂μ) ≤ Real.sqrt (1 + ε) * ∫ t, Real.sqrt (g t) ∂μ :=
  integral_speed_comparison hg hg' (h.mono fun _ h => sqrt_speed_comparison h.1 hε h.2.1 h.2.2)

theorem length_infimum_comparison {Curve : Type*} [Nonempty Curve] (u v : Curve → ℝ)
    {a b : ℝ} (ha : 0 ≤ a) (hb : 0 < b) (hu : ∀ γ, 0 ≤ u γ)
    (h : ∀ γ, a * u γ ≤ v γ ∧ v γ ≤ b * u γ) :
    a * sInf (range u) ≤ sInf (range v) ∧ sInf (range v) ≤ b * sInf (range u) := by
  have ub : BddBelow (range u) := ⟨0, by rintro _ ⟨γ, rfl⟩; exact hu γ⟩
  have vb : BddBelow (range v) :=
    ⟨0, by rintro _ ⟨γ, rfl⟩; exact (mul_nonneg ha (hu γ)).trans (h γ).1⟩
  constructor
  · apply le_csInf (range_nonempty _)
    rintro _ ⟨γ, rfl⟩
    exact (mul_le_mul_of_nonneg_left (csInf_le ub (mem_range_self γ)) ha).trans (h γ).1
  · rw [← div_le_iff₀' hb]
    apply le_csInf (range_nonempty _)
    rintro _ ⟨γ, rfl⟩
    rw [div_le_iff₀' hb]
    exact (csInf_le vb (mem_range_self γ)).trans (h γ).2

end QBDMathlib.Ch15
```

**Verification Summary:**

The Lean 4 kernel with Mathlib certifies two-sided multiplicative bounds from pointwise metric perturbations through square-root speeds, curve-length integrals, and infimum geodesic distances. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Geodesic Screening Stability** <Ref id="15.1.7" label="§15.1.7" />.

### 15.1.7.3 Commentary: Stability of Reconstructed Geodesics {#15.1.7.3}

:::info[**Stability of Spatial Separation via Common-Domain Length Comparison**]
:::

A local metric bound controls the cost of a tangent vector before it controls the distance between endpoints. If the new metric differs by a small bounded form, a positive lower bound on the old metric keeps that difference small relative to the old cost, even in the cheapest direction. Taking the square root converts the quadratic-form bound into the factor that appears in a length integral.

Taking an infimum over a common family gives the distance comparison even when no shortest curve exists. The upper bound follows along any sequence of old lengths approaching the old infimum, and the lower bound holds along every competing route. An ambient distance can escape this control if the minimizing routes enter an uncalibrated region. This is the distinction between stability within a controlled domain and stability of the distance defined over the entire reconstructed space.

---

### 15.1.8 Proof: Distance Gap {#15.1.8}

:::tip[**Bi-Metric Distance Gap through Separate Hop and Length Bounds**]
:::

**I. Perturbed Metric Comparison**

The two distances are intrinsic to the same curve domain, and the uniform form bound with $m>0$ and $\epsilon<1$ is the premise of **Geodesic Screening Stability** <Ref id="15.1.7" label="§15.1.7" />. Its lower distance bound and the independently stipulated bulk calibration therefore give

$$
d_{g'}(x,y)\ge\sqrt{1-\epsilon}\,d_g(x,y)
\ge \sqrt{1-\epsilon}\,c_0\ell_0 d_{\mathrm{bulk}}(x,y).
$$

**II. Full-Graph Estimate**

The designated bridge gives the separate bound $d_{\mathrm{topo}}\le d_0$. For distinct endpoints with a bridge, $1\le d_{\mathrm{topo}}\le d_0$, so all denominators below are positive:

$$
\frac{d_{g'}(x,y)}{\ell_0d_{\mathrm{topo}}(x,y)}
\ge\frac{\sqrt{1-\epsilon}\,d_g(x,y)}{\ell_0 d_{\mathrm{topo}}(x,y)}
\ge\sqrt{1-\epsilon}\,c_0\frac{d_{\mathrm{bulk}}(x,y)}{d_{\mathrm{topo}}(x,y)}
\ge\sqrt{1-\epsilon}\,c_0\frac{d_{\mathrm{bulk}}(x,y)}{d_0}.
$$

It diverges if the bulk hop distance diverges, $d_0$ and $c_0$ are fixed, and $\epsilon$ stays bounded away from one.

**III. Separate Quantum Certification**

The stabilizer expectation is conserved when the net rewrite commutes with the check (**Stabilizer Commutation & Conservation** <Ref id="15.1.4" label="§15.1.4" />).

In the two-qubit representation the two independent checks select one Bell line (**Bell Stabilizer Certification** <Ref id="15.1.5" label="§15.1.5" />). Through the Lipschitz hypothesis, the moment bound $\|M-M_{\mathrm{bulk}}\|\le f$ controls the metric perturbation (**Directional-Moment Bridge Suppression** <Ref id="15.1.6" label="§15.1.6" />). The distance comparison uses the metric calibration even when no two-qubit state has been specified.

**IV. Exact Grid Count**

On the unbridged square grid let $x=(0,0)$ and $y=(L-1,L-1)$ with $L\ge2$. If $n_\pm^x,n_\pm^y$ count forward and backward unit steps along the two axes, then $n_+^x-n_-^x=n_+^y-n_-^y=L-1$. The length is

$$
n_+^x+n_-^x+n_+^y+n_-^y
=2(L-1)+2(n_-^x+n_-^y)\ge 2(L-1).
$$

Taking all horizontal steps forward followed by all vertical steps forward attains the bound. The direct bridge gives a one-hop path between distinct endpoints. Hence $d_{\mathrm{bulk}}(x,y)/d_{\mathrm{topo}}(x,y)=2(L-1)$.

**V. Distance Gap in Physical Units**

The calibrated bulk lower bound and the admitted bridge give $d_{g'}(x,y)\ge\sqrt{1-\epsilon}\,c_0\ell_0d_{\mathrm{bulk}}(x,y)$ and $d_{\mathrm{topo}}(x,y)\le d_0$.

Q.E.D.

### 15.1.8.1 Example: Seven Bulk Hops and One Bridge {#15.1.8.1}

:::tip[**A Growing Hop Ratio with a Fixed Physical Separation**]
:::

**I. Two Distances on an Interval**

Place vertices $0,\ldots,7$ at positions $x_j=j/7$ on the unit interval. Join consecutive vertices in the bulk and add one bridge between the endpoints in the full graph. Set $\ell_0=1/7$. The bulk distance is seven hops and the full distance is one hop. For the spatial metric $g=\mathrm dx^2$ the endpoint distance is one, so $c_0=1$ attains the bulk lower bound (**Distance Gap** <Ref id="15.1.3" label="§15.1.3" />).

**II. Saturating the Metric Estimate**

Keep the interval as the common curve domain. Take $g'=(9/16)g$, so $m=1$ and the coefficient perturbation is $\epsilon=7/16$. The length factor is the square root of the metric factor (**Geodesic Screening Stability** <Ref id="15.1.7" label="§15.1.7" />).

$$
d_{g'}(0,1)=\int_0^1\tfrac34\,\mathrm dx=\tfrac34,\qquad
\frac{d_{g'}(0,1)}{\ell_0 d_{\mathrm{topo}}}
=\frac{3/4}{1/7}=\frac{21}{4}.
$$

The lower estimate gives exactly $\sqrt{1-7/16}\cdot7=21/4$. The bridge enters the hop count only. The spatial length integral still runs through the interval.

**III. Refining the Mesh and Weakening the Bound**

Replace seven intervals by $n$ equal intervals and retain the endpoint bridge. At fixed $g'$ the physical distance stays $3/4$ while the ratio grows as $3n/4$.

For comparison choose $g'_n=n^{-2}g$ on the same interval. Each individual metric is positive, but now

$$
\epsilon_n=1-n^{-2},\qquad
d_{g'_n}(0,1)=1/n,\qquad
\frac{d_{g'_n}(0,1)}{\ell_0 d_{\mathrm{topo}}}=1.
$$

The bulk hop count still diverges. The uniform margin below $\epsilon=1$ disappears, and the distance ratio loses its growth. Neither comparison requires an entangled state on the bridge.

### 15.1.8.2 Calculation: Bi-Metric Verification {#15.1.8.2}

:::note[**Verification of the Grid Distance Gap by Corner Paths and Effective Resistance**]
:::

Verification of the paired corner distances in **Distance Gap** <Ref id="15.1.8" label="§15.1.8" /> is based on the following protocols:

1.  **Square Grid:** The unbridged grid has side length $L=4,8,12,16,20$. The two terminals are its opposite corners, $(0,0)$ and $(L-1,L-1)$.
2.  **Bridge Insertion:** One direct edge of weight $L/4$ joins the terminals. The unweighted distance is measured before and after the insertion.
3.  **Conductance Comparison:** The weighted Laplacian pseudoinverse gives the effective resistance between the same terminals. The fixture checks the two integer path lengths and increasing conductance along the listed cases.

```python
import networkx as nx
import numpy as np

def verify_distance_gap():
    """§15.1.8.2: compare bulk hop distance d_bulk, topological d_topo, and weighted graph conductance G_eff."""
    print("Grid Distance and Graph Conductance (Section 15.1.8.2)")
    print("=" * 80)

    grid_sizes = [4, 8, 12, 16, 20]
    g_eff_values = []

    print(f"{'Grid Size (L x L)':<18} | {'Spatial d_bulk':<15} | {'Topological d_topo':<20} | {'Bridge Edges (k)':<15} | {'Eff Conductance G_eff'}")
    print("-" * 88)

    for L in grid_sizes:
        # Construct 2D grid graph representing spatial geometry M
        G = nx.grid_2d_graph(L, L)

        node_A = (0, 0)
        node_B = (L-1, L-1)

        # Spatial geodesic distance (Manhattan metric on 2D grid)
        d_bulk = nx.shortest_path_length(G, source=node_A, target=node_B)

        # Add k parallel non-local EPR stabilizer bridge bonds between corners A and B
        k_bonds = L // 4
        G.add_edge(node_A, node_B, weight=float(k_bonds))

        # Topological causal graph metric d_topo
        d_topo = nx.shortest_path_length(G, source=node_A, target=node_B)

        # Compute effective Laplacian conductance G_eff(A, B) via weighted graph resistance
        L_matrix = nx.laplacian_matrix(G, weight='weight').toarray().astype(float)
        L_pinv = np.linalg.pinv(L_matrix)

        node_list = list(G.nodes())
        idx_A = node_list.index(node_A)
        idx_B = node_list.index(node_B)

        R_eff = L_pinv[idx_A, idx_A] + L_pinv[idx_B, idx_B] - 2.0 * L_pinv[idx_A, idx_B]
        G_eff = 1.0 / R_eff if R_eff > 0 else 0.0
        g_eff_values.append(G_eff)

        assert d_bulk == 2 * (L - 1)
        assert d_topo == 1
        print(f"{f'{L}x{L}':<18} | {d_bulk:<15} | {d_topo:<20} | {k_bonds:<15} | {G_eff:.4f}")

    assert all(g_eff_values[i] > g_eff_values[i - 1] for i in range(1, len(g_eff_values)))
    print("-" * 88)
    print("checks:")
    print("1. Spatial Geodesic Metric (d_bulk)    : pass (Scales linearly with grid extent L)")
    print("2. Bridged Hop Metric (d_topo)       : pass (d_topo = 1 in the fixture)")
    print("3. Weighted Graph Conductance        : pass (increasing over the listed grids)")
    print("=" * 80)

if __name__ == "__main__":
    verify_distance_gap()
```

**Simulation Results:**

```text
Grid Distance and Graph Conductance (Section 15.1.8.2)
================================================================================
Grid Size (L x L)  | Spatial d_bulk  | Topological d_topo   | Bridge Edges (k) | Eff Conductance G_eff
----------------------------------------------------------------------------------------
4x4                | 6               | 1                    | 1               | 1.5385
8x8                | 14              | 1                    | 2               | 2.3664
12x12              | 22              | 1                    | 3               | 3.3084
16x16              | 30              | 1                    | 4               | 4.2771
20x20              | 38              | 1                    | 5               | 5.2569
----------------------------------------------------------------------------------------
checks:
1. Spatial Geodesic Metric (d_bulk)    : pass (Scales linearly with grid extent L)
2. Bridged Hop Metric (d_topo)       : pass (d_topo = 1 in the fixture)
3. Weighted Graph Conductance        : pass (increasing over the listed grids)
================================================================================
```

**Conclusion:**
In the unweighted graph metric of **Bi-Metric Structure** <Ref id="15.1.2" label="§15.1.2" />, the unbridged paths have lengths 6, 14, 22, 30, and 38, exactly $2(L-1)$. The added bridge gives one hop in every case, and the weighted conductance increases from 1.5385 to 5.2569 across the tested sizes and bridge weights. The measured hop counts confirm the finite grid distance comparison in the proof.

### 15.1.8.3 Type-Theoretic Validation via Lean 4 Core {#15.1.8.3}

:::note[**Lean 4 Encoding of Grid Distance Gap Core via Exact Lattice Shortest-Path Ratio**]
:::

Type-theoretic certification of the exact separation between the bulk Manhattan distance $2(L - 1)$ and the unit topological bridge distance on an $L \times L$ grid established in **Distance Gap** <Ref id="15.1.3" label="§15.1.3" /> proceeds via the following verification strategy:

1.  **Model:** An $L \times L$ finite integer grid ($L \ge 2$) with nearest-neighbor bulk steps and an added direct topological bridge edge linking the origin $(0, 0)$ to the opposite corner $(L - 1, L - 1)$.
2.  **Certified Claims:** The exact shortest bulk grid distance between opposite corners equals $2(L - 1)$, the exact shortest topological distance with the bridge edge equals $1$, and their ratio equals $2(L - 1)$ identically.
3.  **Scope Boundary:** This Core module certifies the exact discrete combinatorial distance ratio on finite $L \times L$ lattice witnesses; continuum geodesic screening and divergent ratio limits are certified in the companion Mathlib module.

```lean
module

public import QBD.Ch15.Defs

@[expose] public section

namespace QBD.Ch15

def origin (h : 2 ≤ L) : GridPoint L := (⟨0, by omega⟩, ⟨0, by omega⟩)

def corner (h : 2 ≤ L) : GridPoint L :=
  (⟨L - 1, by omega⟩, ⟨L - 1, by omega⟩)

def BridgeStep (h : 2 ≤ L) (p q : GridPoint L) : Prop :=
  GridStep p q ∨ (p = origin h ∧ q = corner h) ∨ (p = corner h ∧ q = origin h)

private def height (p : GridPoint L) : Nat := p.1.val + p.2.val

private theorem height_step {p q : GridPoint L} (h : GridStep p q) :
    height q ≤ height p + 1 := by
  unfold height
  rcases h with ⟨h | h, e⟩ | ⟨e, h | h⟩
  all_goals first | rw [e]; omega | omega

private theorem height_path (path : Path (@GridStep L) p q n) :
    height q ≤ height p + n := by
  induction path with
  | nil => simp
  | cons edge _ ih =>
    have := height_step edge
    omega

private theorem horizontal (i j y : Fin L) (n : Nat) (h : i.val + n = j.val) :
    Path GridStep (i, y) (j, y) n := by
  induction n generalizing i with
  | zero => simpa [show i = j from Fin.ext (by omega)] using Path.nil (adj := GridStep) (j, y)
  | succ n ih =>
    let next : Fin L := ⟨i.val + 1, by have := j.isLt; omega⟩
    exact Path.cons (q := (next, y)) (Or.inl ⟨Or.inl rfl, rfl⟩) (ih next (by change i.val + 1 + n = j.val; omega))

private theorem vertical (x i j : Fin L) (n : Nat) (h : i.val + n = j.val) :
    Path GridStep (x, i) (x, j) n := by
  induction n generalizing i with
  | zero => simpa [show i = j from Fin.ext (by omega)] using Path.nil (adj := GridStep) (x, j)
  | succ n ih =>
    let next : Fin L := ⟨i.val + 1, by have := j.isLt; omega⟩
    exact Path.cons (q := (x, next)) (Or.inr ⟨rfl, Or.inl rfl⟩) (ih next (by change i.val + 1 + n = j.val; omega))

theorem bulk_shortest (h : 2 ≤ L) : Shortest GridStep (origin h) (corner h) (2 * (L - 1)) := by
  constructor
  · have east := horizontal (origin h).1 (corner h).1 (origin h).2 (L - 1) (Nat.zero_add _)
    have north := vertical (corner h).1 (origin h).2 (corner h).2 (L - 1) (Nat.zero_add _)
    simpa [origin, corner, Nat.two_mul] using east.append north
  · intro n path
    have bound := height_path path
    simp [height, origin, corner, Nat.two_mul] at bound ⊢
    exact bound

theorem topo_shortest (h : 2 ≤ L) : Shortest (BridgeStep h) (origin h) (corner h) 1 := by
  refine ⟨.cons (Or.inr (Or.inl ⟨rfl, rfl⟩)) (.nil _), ?_⟩
  intro n path
  have distinct : origin h ≠ corner h := by
    intro eq
    have := congrArg (fun p : GridPoint L => p.1.val) eq
    change 0 = L - 1 at this
    omega
  have zeroPath {p q : GridPoint L} (p₀ : Path (BridgeStep h) p q 0) : p = q := by
    cases p₀; rfl
  cases n with
  | zero => exact False.elim (distinct (zeroPath path))
  | succ n => omega

theorem grid_distance_ratio (h : 2 ≤ L) {bulk topo : Nat}
    (hb : Shortest GridStep (origin h) (corner h) bulk)
    (ht : Shortest (BridgeStep h) (origin h) (corner h) topo) :
    bulk / topo = 2 * (L - 1) := by
  have b := Nat.le_antisymm (hb.2 _ (bulk_shortest h).1) ((bulk_shortest h).2 _ hb.1)
  have t := Nat.le_antisymm (ht.2 _ (topo_shortest h).1) ((topo_shortest h).2 _ ht.1)
  simp [b, t]

end QBD.Ch15
```

**Verification Summary:**

The Lean 4 Core kernel verifies exact shortest-path distances on the bridged $L \times L$ lattice, proving that the bulk-to-topological distance ratio grows linearly as $2(L - 1)$. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Distance Gap** <Ref id="15.1.3" label="§15.1.3" />.

### 15.1.8.4 Type-Theoretic Validation via Lean 4 and Mathlib {#15.1.8.4}

:::note[**Lean 4 Encoding of Distance Gap via Screened Geodesic Divergence and Conserved Bell Bridge**]
:::

Type-theoretic certification of the divergent bulk-to-topological distance ratio under directional-moment geodesic screening alongside conserved Bell-state certification on the bridge established in **Distance Gap** <Ref id="15.1.3" label="§15.1.3" /> proceeds via the following verification strategy:

1.  **Model:** The unified bi-metric assembly combining screened curve-length infima, bridged shortest paths, directional-moment perturbation bounds, and unitary-conserved Bell stabilizer states.
2.  **Certified Claims:** Under bounded screening perturbation $\varepsilon < 1$ and growing bulk distance, the bulk-to-topological distance ratio diverges to $+\infty$; on the bridged $L \times L$ lattice, commuting unitary rewrites preserve the unique Bell state $|\Phi^+\rangle\langle\Phi^+|$ while maintaining unit topological distance against bulk distance $2(L - 1)$ and moment-screened geodesic stability.
3.  **Scope Boundary:** Divergence of the screened geodesic ratio uses the explicit asymptotic bulk-growth and uniform perturbation bound $\varepsilon \le \varepsilon_{\max} < 1$.

```lean
module

public import QBDMathlib.Ch15.L15_1_4_StabilizerCommutation
public import QBDMathlib.Ch15.L15_1_5_BellStabilizerCertification
public import QBDMathlib.Ch15.L15_1_6_DirectionalMomentSuppression
public import QBDMathlib.Ch15.L15_1_7_GeodesicScreeningStability
public import QBD.Ch15.T15_1_3_GridDistanceGapCore
public import Mathlib.Order.Filter.AtTopBot.Field

@[expose] public section

namespace QBDMathlib.Ch15

open Set Filter MeasureTheory
open scoped ComplexOrder RealInnerProductSpace
open QBD.Ch15

theorem distance_gap {Curve V : Type*} [Nonempty Curve] (u v : Curve → ℝ)
    (adj : V → V → Prop) (x y : V) {ε c ℓ : ℝ} {bulk topo d₀ : ℕ}
    (hε₀ : 0 ≤ ε) (hε : ε < 1) (hc : 0 < c) (hℓ : 0 < ℓ)
    (ht : Shortest adj x y topo) (hbridge : Path adj x y d₀) (ht₀ : 0 < topo)
    (hu : ∀ γ, 0 ≤ u γ)
    (h : ∀ γ, Real.sqrt (1 - ε) * u γ ≤ v γ ∧ v γ ≤ Real.sqrt (1 + ε) * u γ)
    (calibration : c * ℓ * bulk ≤ sInf (range u)) :
    Real.sqrt (1 - ε) * (c * ℓ * bulk) ≤ sInf (range v) ∧ topo ≤ d₀ ∧
      Real.sqrt (1 - ε) * c * (bulk : ℝ) / d₀ ≤ sInf (range v) / (ℓ * topo) := by
  have hlo := Real.sqrt_nonneg (1 - ε)
  have hhi : 0 < Real.sqrt (1 + ε) := Real.sqrt_pos.mpr (by linarith)
  have dist := (mul_le_mul_of_nonneg_left calibration hlo).trans
    (length_infimum_comparison u v hlo hhi hu h).1
  have hops := ht.2 _ hbridge
  refine ⟨dist, hops, ?_⟩
  have ht' : 0 < (topo : ℝ) := by exact_mod_cast ht₀
  have hd : (topo : ℝ) ≤ d₀ := by exact_mod_cast hops
  calc
    _ ≤ Real.sqrt (1 - ε) * c * (bulk : ℝ) / topo :=
      div_le_div_of_nonneg_left (by positivity) ht' hd
    _ ≤ _ := by
      rw [le_div_iff₀ (mul_pos hℓ ht')]
      convert dist using 1
      field_simp

theorem distance_ratio_diverges {ι : Type*} {l : Filter ι} {bulk ratio ε : ι → ℝ}
    {c d₀ εmax : ℝ} (hc : 0 < c) (hd : 0 < d₀) (he : εmax < 1)
    (hbulk : Tendsto bulk l atTop) (hpos : ∀ᶠ x in l, 0 ≤ bulk x)
    (hε : ∀ᶠ x in l, ε x ≤ εmax)
    (hbound : ∀ᶠ x in l, Real.sqrt (1 - ε x) * c * bulk x / d₀ ≤ ratio x) :
    Tendsto ratio l atTop := by
  have k : 0 < Real.sqrt (1 - εmax) * c / d₀ :=
    div_pos (mul_pos (Real.sqrt_pos.mpr (by linarith)) hc) hd
  refine tendsto_atTop_mono' l ?_ (hbulk.const_mul_atTop k)
  filter_upwards [hpos, hε, hbound] with x hx he hb
  calc
    _ = Real.sqrt (1 - εmax) * c * bulk x / d₀ := by ring
    _ ≤ Real.sqrt (1 - ε x) * c * bulk x / d₀ :=
      div_le_div_of_nonneg_right
        (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right (Real.sqrt_le_sqrt (by linarith)) hc.le) hx)
        hd.le
    _ ≤ _ := hb

theorem grid_bridge_certifies_bell {L : ℕ} (hL : 2 ≤ L) (U ρ : TwoQubit)
    (hu : star U * U = 1) (hxU : U * XX = XX * U) (hzU : U * ZZ = ZZ * U)
    (hρ : ρ.PosSemidef) (ht : ρ.trace = 1)
    (hx : (ρ * XX).trace = 1) (hz : (ρ * ZZ).trace = 1) :
    Shortest GridStep (origin hL) (corner hL) (2 * (L - 1)) ∧
      Shortest (BridgeStep hL) (origin hL) (corner hL) 1 ∧
      U * ρ * star U = rhoPhiPlus := by
  refine ⟨bulk_shortest hL, topo_shortest hL, bell_stabilizer_certification _ ?_ ?_ ?_ ?_⟩
  · simpa only [Matrix.star_eq_conjTranspose] using hρ.mul_mul_conjTranspose_same U
  · rwa [Matrix.trace_mul_comm, ← Matrix.mul_assoc, hu, Matrix.one_mul]
  · rwa [conserved_expectation U ρ XX hu hxU]
  · rwa [conserved_expectation U ρ ZZ hu hzU]

theorem moment_screened_grid_distance {L : ℕ} (hL : 2 ≤ L)
    {E Curve T ι κ : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [Nonempty Curve]
    [MeasurableSpace T] (μ : Measure T) [Fintype ι] [Nonempty ι] [Fintype κ] [Nonempty κ]
    (n : ι → E) (b : κ → E) (hn : ∀ i, ‖n i‖ = 1) (hb : ∀ i, ‖b i‖ = 1)
    (velocity : Curve → T → E) (g g' : Curve → T → ℝ) {m k c ℓ : ℝ}
    (hm : 0 < m) (hk : 0 ≤ k) (hc : 0 < c) (hℓ : 0 < ℓ)
    (hε : k * bridgeFraction (Fintype.card κ) (Fintype.card ι) / m < 1)
    (hg : ∀ γ, Integrable (fun t => Real.sqrt (g γ t)) μ)
    (hg' : ∀ γ, Integrable (fun t => Real.sqrt (g' γ t)) μ)
    (hcoercive : ∀ γ, ∀ᵐ t ∂μ, m * ‖velocity γ t‖ ^ 2 ≤ g γ t)
    (hperturb : ∀ γ, ∀ᵐ t ∂μ, |g' γ t - g γ t| ≤
      k * ‖blend (bridgeFraction (Fintype.card κ) (Fintype.card ι)) (momentMean b) (momentMean n) -
        momentMean n‖ * ‖velocity γ t‖ ^ 2)
    (calibration : c * ℓ * (↑(2 * (L - 1)) : ℝ) ≤
      sInf (range fun γ => ∫ t, Real.sqrt (g γ t) ∂μ)) :
    let f := bridgeFraction (Fintype.card κ) (Fintype.card ι)
    let ε := k * f / m
    let distance := sInf (range fun γ => ∫ t, Real.sqrt (g' γ t) ∂μ)
    Real.sqrt (1 - ε) * (c * ℓ * (↑(2 * (L - 1)) : ℝ)) ≤ distance ∧
      Real.sqrt (1 - ε) * c * (↑(2 * (L - 1)) : ℝ) ≤ distance / ℓ := by
  dsimp only
  let f := bridgeFraction (Fintype.card κ) (Fintype.card ι)
  have hf : 0 ≤ f := by dsimp [f, bridgeFraction]; positivity
  have hD := bridge_operator_norm n b hn hb hf
  have compare γ := integral_length_comparison hε (hg γ) (hg' γ) (by
    filter_upwards [hcoercive γ, hperturb γ] with t hgt hpt
    have hq : 0 ≤ ‖velocity γ t‖ ^ 2 := sq_nonneg _
    have hp := hpt.trans (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hD hk) hq)
    have h := metric_comparison hm (mul_nonneg hk hf) hgt hp
    exact ⟨(mul_nonneg hm.le hq).trans hgt, h.1, h.2⟩)
  have result := distance_gap (fun γ => ∫ t, Real.sqrt (g γ t) ∂μ)
    (fun γ => ∫ t, Real.sqrt (g' γ t) ∂μ) (BridgeStep hL) (origin hL) (corner hL)
    (div_nonneg (mul_nonneg hk hf) hm.le) hε hc hℓ (topo_shortest hL) (topo_shortest hL).1
    (by decide) (fun γ => integral_nonneg fun _ => Real.sqrt_nonneg _) compare calibration
  exact ⟨result.1, by simpa using result.2.2⟩

end QBDMathlib.Ch15
```

**Verification Summary:**

The Lean 4 kernel with Mathlib unites stabilizer conservation, Bell certification, directional-moment suppression, and geodesic screening into a single machine-checked Distance Gap certificate. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Distance Gap** <Ref id="15.1.3" label="§15.1.3" />.

---

### 15.1.Z Implications and Synthesis {#15.1.Z}

:::note[**Bi-Metric Realism**]
:::

The decoupling of intrinsic graph adjacency from emergent bulk geometry stands secured by the **Bi-Metric Structure** <Ref id="15.1.2" label="§15.1.2" /> and the **Distance Gap** <Ref id="15.1.3" label="§15.1.3" />. On a bridged lattice, a single topological shortcut collapses the full-graph hop distance $d_{\mathrm{topo}}$ to unity while directional-moment suppression dilutes its weight inside mesoscopic averages as $L^{-3}$ for a single edge and $L^{-2}$ for a sparse chain (**Directional-Moment Bridge Suppression** <Ref id="15.1.6" label="§15.1.6" />). The square-grid calculation confirms this divergence directly: opposite-corner bulk separation grows linearly with lattice size while the bridged hop count remains fixed at one. In parallel, long bulk path lengths remain stable under Lipschitz reconstruction, while two commuting Pauli checks conserved under rewrite evolution isolate the maximally entangled Bell line (**Bell Stabilizer Certification** <Ref id="15.1.5" label="§15.1.5" />).

This architecture recasts the Einstein-Podolsky-Rosen paradox as a geometric category error rather than a breakdown of local physics. Smooth Riemannian geometry acts as a macroscopic low-pass filter that registers millions of bulk neighbors while screening out sparse, high-frequency topological bridges. Two distant regions therefore remain separated by an enormous coarse-grained geodesic $d_g$ even as the discrete substrate links them directly across $d_{\mathrm{topo}} = 1$. Separating geometric screening from stabilizer certification keeps both halves of the mechanism transparent: the graph supplies the hidden adjacency, and the commuting two-qubit checks verify that a pure Bell state actually inhabits that link.

Establishing a bi-metric bridge resolves how quantum connectivity coexists with a smooth macroscopic manifold, yet adjacency alone does not reproduce the statistical signature of quantum mechanics. To test the bridge against local hidden-variable realism, we turn in the next section to the Bell-CHSH experiment, where four joint measurement settings confront the classical factorization ceiling directly.

---

## 15.2 Bell Violation {#15.2}

Establishing a bi-metric geometry for entangled states resolves how two distant regions can stay directly connected in the causal graph, yet the real experimental test is sharper: we must account for the empirical violation of the Bell-CHSH inequalities. Standard readings of Bell's Theorem conclude that nature must abandon either local causality or definite physical properties. The experimental puzzle only comes into focus when Alice and Bob compare all four pairs of measurement settings, never from a single correlated axis alone. Our task is to derive the exact quantum score $S = 2\sqrt{2}$ inside the represented two-qubit sector while keeping relativistic causality intact.

Bell's inequality is not an assumption about manifold geodesics; it is a statement about whether joint measurement probabilities factorize over a single setting-independent hidden-variable measure. Showing that a graph has a short bridge edge does not by itself violate that bound. We must separate two distinct questions: first, why bridge-using histories dominate bridge-free bulk paths in a Euclidean transfer sum; and second, why specific quantum spin observables couple to that bridge sector with the right signs to push the signed CHSH combination past the classical ceiling of $2$.

We answer both questions with complete algebraic precision. We prove exponential suppression of long bulk paths in the Euclidean path sum and use the reverse triangle inequality to keep matched stabilizer correlations bounded away from zero. Turning to the operator algebra, we derive the Landau square identity $\mathcal{B}^2 = 4I - [A_1, A_2] \otimes [B_1, B_2]$, establish the Tsirelson ceiling $|S| \le 2\sqrt{2}$, and evaluate the four Pauli correlators on $|\Phi^+\rangle$ to attain $2\sqrt{2}$ directly, putting the factorizable classical bound and the quantum violation side by side on the exact same four-setting experiment.

---

### 15.2.1 Theorem: Violation of Metric Locality (Bell's Theorem) {#15.2.1}

:::info[**Violation of the Factorizable CHSH Bound via Encoded Pauli Measurements**]
:::

Suppose the represented sector contains the encoded Bell state $\Phi^+$ and admits cross-party commuting realizations of $A_1=Z$, $A_2=X$, $B_1=(Z+X)/\sqrt2$, and $B_2=(Z-X)/\sqrt2$ on its two encoded qubits. Then these observables attain $S=2\sqrt2$, while Bell-factorizable conditional responses with one setting-independent probability law satisfy $|S|\le2$.

### 15.2.1.1 Commentary: Argument Outline {#15.2.1.1}

:::tip[**Structure of the Violation of Metric Locality (Bell's Theorem) Argument via Path-Integral Dominance, Stabilizer Persistence, Landau Commutator Algebra, and Tsirelson Attainment**]
:::

The proof proceeds by construction, contrasting Euclidean bridge-path dominance with the classical hidden-variable ceiling before deriving the Landau commutator identity and attaining the Tsirelson bound on the Bell state.

```text
• 15.2.1 Theorem Violation of Metric Locality (Bell's Theorem)  [by construction]
│
├── 15.2.2 Lemma: Path Integral Dominance
│   ├── 15.2.2.1 Proof: Path Integral Dominance
│   ├── 15.2.2.2 Validation: Lean 4 and Mathlib
│   └── 15.2.2.4 Commentary: Correlation Weight Takes the Bridge
│
├── 15.2.3 Lemma: Stabilizer-Matched Correlation Persistence
│   ├── 15.2.3.1 Proof: Stabilizer-Matched Correlation Persistence
│   ├── 15.2.3.2 Validation: Lean 4 and Mathlib
│   └── 15.2.3.4 Commentary: Tunneling Through the Bulk
│
├── 15.2.4 Lemma: Landau Operator Identity
│   ├── 15.2.4.1 Proof: Landau Operator Identity
│   ├── 15.2.4.2 Validation: Lean 4 Core
│   ├── 15.2.4.3 Validation: Lean 4 and Mathlib
│   └── 15.2.4.4 Commentary: Commutator Geometry of CHSH
│
├── 15.2.5 Lemma: Tsirelson Upper Bound & Attainment
│   ├── 15.2.5.1 Proof: Tsirelson Upper Bound & Attainment
│   ├── 15.2.5.2 Validation: Lean 4 and Mathlib
│   └── 15.2.5.3 Commentary: Finite Correlation from Finite Connectivity
│
└── 15.2.6 Proof: Violation of Metric Locality (Bell's Theorem)
    ├── 15.2.6.1 Example: A Bell Pair with an Unrecorded Phase Flip
    ├── 15.2.6.2 Calculation: CHSH Score Verification
    └── 15.2.6.3 Validation: Lean 4 and Mathlib
```

---

### 15.2.2 Lemma: Path Integral Dominance {#15.2.2}

:::info[**Exponential Suppression of Bridge-Free Paths due to a Positive Net Hop Penalty**]
:::

Suppose a positive Euclidean transfer sector assigns weight $e^{-\mu L}$ to each length-$L$ path, all bridge-free paths have length at least $N$, there are at most $Ce^{sL}$ such paths at length $L$, and the minimum bridge-using class has cardinality $n_d\ge1$ at length $d$, with $\alpha=\mu-s>0$. Then its bulk-to-minimum weight ratio satisfies

$$
\frac{A_{\text{bulk}}}{A_{\min}}\le
\frac{Ce^{sd}}{n_d(1-e^{-\alpha})} e^{-\alpha(N-d)}.
$$

### 15.2.2.1 Proof: Path Integral Dominance {#15.2.2.1}

:::tip[**Geometric Tail Bound from the Path Count and Euclidean Weight**]
:::

**I. Path Classes and Reference Weight**

The length of an admitted terminal-to-terminal route counts every hop in the full graph of **Bi-Metric Structure** <Ref id="15.1.2" label="§15.1.2" />. The route belongs to the bridge-using class exactly when it contains an edge of the designated support in **Topological Entanglement** <Ref id="15.1.1" label="§15.1.1" />.

Let $\mathcal P_L^{\text{bulk}}$ denote the length-$L$ paths avoiding the bridge and $\mathcal P_L^{\text{bridge}}$ the length-$L$ paths using it. These are disjoint by the edge test. Let $d$ be the least represented length with $\mathcal P_d^{\text{bridge}}\ne\varnothing$. Because the Euclidean weights depend only on length, the total weight of this minimum class is

$$
A_{\min}=\sum_{\gamma\in\mathcal P_d^{\text{bridge}}}e^{-\mu|\gamma|}
=\sum_{\gamma\in\mathcal P_d^{\text{bridge}}}e^{-\mu d}
=n_d e^{-\mu d}>0.
$$

**II. Bulk Path Tail**

At each length $L$, the total weight of the bulk class is $n_L^{\text{bulk}}e^{-\mu L}$. The assumed lower length cutoff excludes every term with $L<N$. Nonnegativity permits the terms to be grouped by length, so for $\alpha=\mu-s>0$ and $x=e^{-\alpha}$,

$$
A_{\text{bulk}}\le \sum_{L=N}^{\infty}(Ce^{sL})e^{-\mu L}
=Ce^{-\alpha N}\sum_{j=0}^{\infty}x^j.
$$

For a finite sum, multiplication and reindexing give

$$
(1-x)\sum_{j=0}^{m}x^j=\sum_{j=0}^m x^j-\sum_{j=1}^{m+1}x^j=1-x^{m+1}.
$$

Since $0<x<1$, the last power tends to zero and the sum tends to $(1-x)^{-1}$. Dividing by the positive minimum-path contribution gives

$$
\frac{A_{\text{bulk}}}{A_{\min}}
\le\frac{C e^{-\alpha N}}{(1-e^{-\alpha}) n_d e^{-\mu d}}
=\frac{C e^{sd}}{(1-e^{-\alpha})n_d}e^{-\alpha(N-d)}.
$$

**III. Uniform Bound and Uncontrolled Detours**

For $d\le d_*$, $0\le s\le s_*$, $C\le C_*$ and $\alpha\ge\alpha_*>0$, the factors satisfy $n_d\ge1$, $sd\le s_*d_*$, and $1-e^{-\alpha}\ge1-e^{-\alpha_*}>0$. For $N\ge d_*$ also $\alpha(N-d)\ge\alpha_*(N-d_*)$. Hence

$$
\frac{C e^{sd}}{(1-e^{-\alpha})n_d}e^{-\alpha(N-d)}
\le\frac{C_*e^{s_*d_*}}{1-e^{-\alpha_*}}e^{-\alpha_*(N-d_*)}.
$$

Let $K_*=C_*e^{s_*d_*}/(1-e^{-\alpha_*})$. If $K_*>0$, then for any $\varepsilon>0$, the inequality $K_* e^{-\alpha_*(N-d_*)}\le\varepsilon$ is satisfied when

$$
N\ge d_*+\max\!\left\{0,\frac{\ln(K_*/\varepsilon)}{\alpha_*}\right\}.
$$

Indeed, $K_*e^{-\alpha_*(N-d_*)}\le\varepsilon$ is equivalent to $-\alpha_*(N-d_*)\le\ln(\varepsilon/K_*)$, which is equivalent to $\alpha_*(N-d_*)\ge\ln(K_*/\varepsilon)$. The maximum imposes the separate requirement $N\ge d_*$. If $K_*=0$, the upper bound is zero. With $n_{d+j}^{\text{bridge}}$ denoting the count of bridge-using detours at excess length $j$, their contribution is

$$
\frac{A_{\text{detour}}}{A_{\min}}
=\frac{\sum_{j\ge1}n_{d+j}^{\text{bridge}}\,e^{-\mu(d+j)}}{n_d e^{-\mu d}}
=\sum_{j\ge1}\frac{n_{d+j}^{\text{bridge}}}{n_d}e^{-\mu j}.
$$

For example, if there is one detour of excess length one, that term alone contributes $e^{-\mu}/n_d$ independently of $N$. Only the bulk sum has the length restriction $L\ge N$, which is the source of the small factor in the estimate.

**IV. Bulk-to-Minimum Ratio**

Under positive Euclidean weights and $\mu>s$, the bridge-free contribution relative to the minimal class is bounded by $Ce^{sd}e^{-(\mu-s)(N-d)}/[n_d(1-e^{-(\mu-s)})]$.

Q.E.D.

### 15.2.2.2 Type-Theoretic Validation via Lean 4 and Mathlib {#15.2.2.2}

:::note[**Lean 4 Encoding of Path Integral Dominance via Geometric Series Tail Bounds**]
:::

Type-theoretic certification of the exact exponential tail summation, bulk-to-minimum weight suppression, and explicit length thresholds for Euclidean path sums established in **Path Integral Dominance** <Ref id="15.2.2" label="§15.2.2" /> proceeds via the following verification strategy:

1.  **Model:** Positive Euclidean path weights $e^{-\mu L}$ over discrete path-length counts bounded by $C e^{s L}$ with positive net hop penalty $\alpha = \mu - s > 0$.
2.  **Certified Claims:** The geometric series of bulk path weights of length at least $N$ sums to $C e^{-\alpha N} / (1 - e^{-\alpha})$; dividing by the minimum bridge-class weight $n_d e^{-\mu d}$ yields an exponential decay factor $e^{-\alpha(N - d)}$ with explicit constant; uniform parameter bounds hold monotonically; and an explicit length threshold forces the tail ratio below any prescribed tolerance $\varepsilon > 0$.
3.  **Scope Boundary:** Suppression holds for any positive Euclidean transfer sector obeying the exponential path-count bound $C e^{s L}$ with $\mu > s$.

```lean
module

public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Tactic

@[expose] public section

namespace QBDMathlib.Ch15

open scoped BigOperators

private theorem exponential_term (C s μ α : ℝ) (hα : α = μ - s) (N n : ℕ) :
    C * Real.exp (s * (N + n : ℕ)) * Real.exp (-μ * (N + n : ℕ)) =
      (C * Real.exp (-α * N)) * Real.exp (-α) ^ n := by
  rw [mul_assoc, ← Real.exp_add, ← Real.exp_nat_mul, mul_assoc, ← Real.exp_add]
  congr 2
  push_cast
  rw [hα]
  ring

theorem exponential_tail (C s μ : ℝ) (α : ℝ) (hα : α = μ - s) (hp : 0 < α) (N : ℕ) :
    (∑' n : ℕ, C * Real.exp (s * (N + n : ℕ)) * Real.exp (-μ * (N + n : ℕ))) =
      C * Real.exp (-α * N) / (1 - Real.exp (-α)) := by
  simp_rw [exponential_term C s μ α hα N]
  rw [tsum_mul_left, tsum_geometric_of_lt_one (Real.exp_nonneg _), div_eq_mul_inv]
  simpa only [Real.exp_lt_one_iff] using neg_lt_zero.mpr hp

theorem bulk_tail_of_counts (counts : ℕ → ℕ) (C s μ : ℝ) (N : ℕ) (hα : 0 < μ - s)
    (hg : ∀ L ≥ N, (counts L : ℝ) ≤ C * Real.exp (s * L)) :
    (∑' n : ℕ, (counts (N + n) : ℝ) * Real.exp (-μ * (N + n : ℕ))) ≤
      C * Real.exp (-(μ - s) * N) / (1 - Real.exp (-(μ - s))) := by
  let envelope := fun n : ℕ => C * Real.exp (s * (N + n : ℕ)) * Real.exp (-μ * (N + n : ℕ))
  have he : Summable envelope := by
    dsimp [envelope]
    simp_rw [exponential_term C s μ (μ - s) rfl N]
    exact (summable_geometric_of_lt_one (Real.exp_nonneg _)
      (Real.exp_lt_one_iff.mpr (neg_neg_of_pos hα))).mul_left _
  have hle (n : ℕ) : (counts (N + n) : ℝ) * Real.exp (-μ * (N + n : ℕ)) ≤ envelope n :=
    mul_le_mul_of_nonneg_right (hg (N + n) (Nat.le_add_right N n)) (Real.exp_nonneg _)
  exact ((Summable.of_nonneg_of_le (fun _ => by positivity) hle he).tsum_le_tsum hle he).trans_eq
    (exponential_tail C s μ (μ - s) rfl hα N)

noncomputable def minWeight (n μ d : ℝ) : ℝ := n * Real.exp (-μ * d)

noncomputable def tailConstant (C s d n α : ℝ) : ℝ :=
  C * Real.exp (s * d) / (n * (1 - Real.exp (-α)))

theorem bulk_ratio {A C s μ N d n : ℝ} (hn : 0 < n) (hα : 0 < μ - s)
    (h : A ≤ C * Real.exp (-(μ - s) * N) / (1 - Real.exp (-(μ - s)))) :
    A / minWeight n μ d ≤ tailConstant C s d n (μ - s) * Real.exp (-(μ - s) * (N - d)) := by
  refine (div_le_div_of_nonneg_right h (by unfold minWeight; positivity)).trans_eq ?_
  have hden : 0 < 1 - Real.exp (-(μ - s)) := sub_pos.mpr (Real.exp_lt_one_iff.mpr (by linarith))
  unfold minWeight tailConstant
  have he : Real.exp (s * d) * Real.exp (-(μ - s) * (N - d)) * Real.exp (-μ * d) =
      Real.exp (-(μ - s) * N) := by
    rw [← Real.exp_add, ← Real.exp_add]
    congr 1
    ring
  simp only [neg_mul] at he ⊢
  field_simp
  linear_combination -C * he

theorem uniform_tail_bound {C C' s s' d d' N n α α' : ℝ}
    (hC₀ : 0 ≤ C) (hC : C ≤ C') (hs₀ : 0 ≤ s) (hs : s ≤ s')
    (hd₀ : 0 ≤ d) (hd : d ≤ d') (hN : d' ≤ N) (hn : 1 ≤ n)
    (hα₀ : 0 < α') (hα : α' ≤ α) :
    tailConstant C s d n α * Real.exp (-α * (N - d)) ≤
      tailConstant C' s' d' 1 α' * Real.exp (-α' * (N - d')) := by
  have hC' := hC₀.trans hC
  have hden : 0 < 1 - Real.exp (-α') := sub_pos.mpr (Real.exp_lt_one_iff.mpr (by linarith))
  have hex : Real.exp (-α) ≤ Real.exp (-α') := Real.exp_le_exp.mpr (by linarith)
  have hnum : C * Real.exp (s * d) ≤ C' * Real.exp (s' * d') :=
    mul_le_mul hC (Real.exp_le_exp.mpr (mul_le_mul hs hd hd₀ (hs₀.trans hs))) (by positivity) hC'
  have hden' : 1 - Real.exp (-α') ≤ n * (1 - Real.exp (-α)) := by
    simpa using mul_le_mul hn (sub_le_sub_left hex 1) hden.le (by linarith)
  have hrate : α' * (N - d') ≤ α * (N - d) :=
    mul_le_mul hα (sub_le_sub_left hd N) (sub_nonneg.mpr hN) (hα₀.le.trans hα)
  unfold tailConstant
  rw [one_mul]
  exact mul_le_mul (div_le_div₀ (by positivity) hnum hden hden')
    (Real.exp_le_exp.mpr (by linarith only [hrate, neg_mul α (N - d), neg_mul α' (N - d')]))
    (by positivity) (by positivity)

theorem explicit_tail_threshold {N d K ε α : ℝ} (hK : 0 < K) (hε : 0 < ε)
    (hα : 0 < α) (h : d + max 0 (Real.log (K / ε) / α) ≤ N) :
    K * Real.exp (-α * (N - d)) ≤ ε := by
  have hlog : Real.log (K / ε) / α ≤ N - d :=
    (le_max_right _ _).trans (le_sub_iff_add_le.mpr (by simpa only [add_comm] using h))
  have hmul := (div_le_iff₀ hα).mp hlog
  rw [mul_comm (N - d) α] at hmul
  have he := Real.exp_le_exp.mpr hmul
  rw [Real.exp_log (by positivity)] at he
  have hneg := mul_le_mul_of_nonneg_right he (Real.exp_nonneg (-(α * (N - d))))
  rw [← Real.exp_add, add_neg_cancel, Real.exp_zero] at hneg
  rw [neg_mul, ← div_le_one hε]
  calc
    K * Real.exp (-(α * (N - d))) / ε =
        K / ε * Real.exp (-(α * (N - d))) := by ring
    _ ≤ 1 := hneg

theorem detour_ratio (counts : ℕ → ℝ) {n μ : ℝ} (hn : n ≠ 0) (d : ℕ) :
    (∑' j : ℕ, counts (d + (j + 1)) * Real.exp (-μ * (d + (j + 1) : ℕ))) /
      minWeight n μ d =
      ∑' j : ℕ, (counts (d + (j + 1)) / n) * Real.exp (-μ * (j + 1 : ℕ)) := by
  unfold minWeight
  rw [← tsum_div_const]
  apply tsum_congr
  intro j
  push_cast
  rw [mul_add, Real.exp_add]
  have hne := Real.exp_ne_zero (-μ * d)
  field_simp

end QBDMathlib.Ch15
```

**Verification Summary:**

The Lean 4 kernel with Mathlib certifies exact geometric-series summation of long bulk paths, monotonic tail-ratio bounds, and explicit separation thresholds driving the bulk-to-bridge weight ratio below arbitrary $\varepsilon > 0$. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Path Integral Dominance** <Ref id="15.2.2" label="§15.2.2" />.

### 15.2.2.3 Visual: Correlation Bridge Dominance {#15.2.2.3}

:::note[**Comparison of Path Classes from Bridge and Longer Bulk Routes**]
:::

```text
                  [ SPATIOTEMPORAL GRAPH ]

       Time
        ^
        |          (Measurement A)       (Measurement B)
    t=1 |                 O =====[1]===== O
        |                / \   Bridge    / \
        |               /   \           /   \
        |              /     \         /     \
    t=0 |             O-------O-------O-------O
        |           (Bulk)  (A)     (B)     (Bulk)
        |
        +---------------------------------------------> Space (x)

    [1] DESIGNATED BRIDGE
        The endpoints are one graph hop apart.
        A finite Euclidean transfer model compares weights of paths
        using the bridge with those restricted to the bulk.

    [2] BULK SEPARATION
        The underlying spatial graph offers a longer route.
        Local measurement outcomes have unchanged remote marginals.
```

### 15.2.2.4 Commentary: Correlation Weight Takes the Bridge {#15.2.2.4}

:::info[**Suppression of Bulk Route Weights in the Euclidean Hop Model**]
:::

A positive Euclidean transfer sum weights a route exponentially in its hop length. A short route using the bridge therefore contributes more per path than a long route confined to the bulk. Multiplicity can reverse that comparison when the number of long routes grows quickly. If the path count doubles at each additional step, a hop penalty greater than $\ln 2$ leaves a summable tail.

A longer bridge-using path need only exceed the minimum bridge length by one hop. Its relative weight can remain appreciable as the bulk region grows, even while the entire bridge-free contribution vanishes relative to the minimum class. Converting this transfer comparison into a measured correlation requires a preparation and specified observables. Decoding an unknown state additionally requires the resources and outcome record of a teleportation experiment.

---

### 15.2.3 Lemma: Stabilizer-Matched Correlation Persistence {#15.2.3}

:::info[**Persistence of a Matched Correlation through Control of the Observable Remainder**]
:::

Suppose the connected expectation of selected observables is $C=c A_{\min}+r$ with $|c|\ge c_0>\eta\ge0$ and $|r|\le\eta |A_{\min}|$. Then $|C|\ge(c_0-\eta)|A_{\min}|$.

### 15.2.3.1 Proof: Stabilizer-Matched Correlation Persistence {#15.2.3.1}

:::tip[**Observable Lower Bound via the Reverse Triangle Inequality**]
:::

**I. Represented Observable and Remainder**

The Pauli example uses the rank-one state certified in **Bell Stabilizer Certification** <Ref id="15.1.5" label="§15.1.5" />.

The hypothesis specifies both nonzero coupling to the bridge sector and a bound for its remainder. The transfer estimate in **Path Integral Dominance** <Ref id="15.2.2" label="§15.2.2" /> alone concerns path amplitudes.

**II. Reverse Triangle Inequality**

The representation $C=cA_{\min}+r$ gives $cA_{\min}=C-r$. The ordinary triangle inequality and the stipulated bounds on $c$ and $r$ give

$$
|c|\,|A_{\min}|=|C-r|\le |C|+|r|,
\qquad
|C|\ge |c|\,|A_{\min}|-|r|\ge(c_0-\eta)|A_{\min}|.
$$

**III. Matched and Crossed Pauli Axes**

In the state $\Phi^+=(|00\rangle+|11\rangle)/\sqrt2$, the computational actions are

$$
\begin{aligned}
(Z\otimes Z)\Phi^+&=(|00\rangle+|11\rangle)/\sqrt2,\\
(X\otimes X)\Phi^+&=(|11\rangle+|00\rangle)/\sqrt2,\\
(X\otimes Z)\Phi^+&=(|10\rangle-|01\rangle)/\sqrt2.
\end{aligned}
$$

The first two images coincide with the normalized input, giving expectations one. For the crossed axes, every inner product between the even and odd computational sectors vanishes:

$$
\langle\Phi^+|(X\otimes Z)|\Phi^+\rangle
=\tfrac12\bigl(\langle00|10\rangle-\langle00|01\rangle
+\langle11|10\rangle-\langle11|01\rangle\bigr)=0 .
$$

In this example each local marginal is $I/2$. For each pair of the traceless Pauli operators the disconnected term is thus $(\operatorname{Tr}P_A/2)(\operatorname{Tr}P_B/2)=0$, so these are also their connected expectations.

For any Hermitian involution $G$ with $G|\psi\rangle=|\psi\rangle$, anticommutation gives $GPG=-PG^2=-P$. Hence

$$
\langle\psi|P|\psi\rangle
=\langle\psi|G^\dagger P G|\psi\rangle
=-\langle\psi|P|\psi\rangle=0.
$$

In particular a positive $A_{\min}$ cannot imply a positive observable lower bound for such a crossed test; the stipulated inequality $|c|\ge c_0>\eta$ together with the remainder condition would contradict the zero expectation.

**IV. Observable Lower Bound**

For the stipulated decomposition with matched coefficient and bounded remainder, $|C|\ge(c_0-\eta)|A_{\min}|$.

Q.E.D.

### 15.2.3.2 Type-Theoretic Validation via Lean 4 and Mathlib {#15.2.3.2}

:::note[**Lean 4 Encoding of Stabilizer-Matched Correlation Persistence via Reverse Triangle Inequality and Bell Expectations**]
:::

Type-theoretic certification of the reverse-triangle persistence of bridge-dominated correlations and exact Pauli expectation values on $|\Phi^+\rangle$ established in **Stabilizer-Matched Correlation Persistence** <Ref id="15.2.3" label="§15.2.3" /> proceeds via the following verification strategy:

1.  **Model:** Complex correlation amplitudes decomposed as dominant bridge contribution plus bounded bulk remainder, alongside normalized $|\Phi^+\rangle$ expectations for two-qubit Pauli observables.
2.  **Certified Claims:** Whenever $|c| \ge c_0$ and $|r| \le \eta |A|$, the total amplitude satisfies $|c A + r| \ge (c_0 - \eta)|A|$; on $|\Phi^+\rangle$, $XX$ and $ZZ$ have exact expectation $1$ while $XZ$ and $ZX$ vanish identically; and any observable anticommuting with a Hermitian stabilizer has zero expectation in every $+1$ eigenstate.
3.  **Scope Boundary:** Persistence guarantees a strictly positive lower bound whenever the bulk tail ratio $\eta$ stays strictly below the bridge amplitude lower bound $c_0$.

```lean
module

public import QBDMathlib.Ch15.L15_1_5_BellStabilizerCertification

@[expose] public section

namespace QBDMathlib.Ch15

open QBDMathlib.Core.Matrix
open QBDMathlib.Core.QuantumGates
open Matrix
open scoped BigOperators

theorem correlation_persistence {c A r : ℂ} {c₀ η : ℝ}
    (hc : c₀ ≤ ‖c‖) (hr : ‖r‖ ≤ η * ‖A‖) :
    (c₀ - η) * ‖A‖ ≤ ‖c * A + r‖ := by
  have ht := norm_add_le (c * A + r) (-r)
  rw [add_neg_cancel_right, norm_neg, norm_mul] at ht
  have hm := mul_le_mul_of_nonneg_right hc (norm_nonneg A)
  rw [sub_mul]
  linarith

theorem bell_normalized : star phiPlus ⬝ᵥ phiPlus = 1 := by
  norm_num [dotProduct, phiPlus, Fintype.sum_prod_type, Fin.sum_univ_two,
    bellScale_star, bellScale_conj, bellScale_mul_self, mul_comm]

theorem bell_expect_XX : expectation phiPlus XX = 1 := by
  rw [expectation, phiPlus_XX, bell_normalized]
theorem bell_expect_ZZ : expectation phiPlus ZZ = 1 := by
  rw [expectation, phiPlus_ZZ, bell_normalized]

theorem bell_expect_XZ : expectation phiPlus (tensor pauliX pauliZ) = 0 := by
  norm_num [expectation, tensor, Matrix.kroneckerMap_apply, pauliX, pauliZ, phiPlus,
    Matrix.mulVec, dotProduct, Fintype.sum_prod_type, Fin.sum_univ_two]

theorem bell_expect_ZX : expectation phiPlus (tensor pauliZ pauliX) = 0 := by
  norm_num [expectation, tensor, Matrix.kroneckerMap_apply, pauliX, pauliZ, phiPlus,
    Matrix.mulVec, dotProduct, Fintype.sum_prod_type, Fin.sum_univ_two]

private theorem adjoint_dot {n : Type*} [Fintype n]
    (G : Matrix n n ℂ) (ψ v : n → ℂ) :
    star (G *ᵥ ψ) ⬝ᵥ v = star ψ ⬝ᵥ (star G *ᵥ v) := by
  simp only [dotProduct, Matrix.mulVec, Pi.star_apply, Matrix.star_apply, star_sum, star_mul]
  simp_rw [Finset.sum_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring

theorem anticommuting_expectation_zero {n : Type*} [Fintype n]
    (G P : Matrix n n ℂ) (ψ : n → ℂ) (hG : star G = G)
    (hψ : G *ᵥ ψ = ψ) (h : G * P = -(P * G)) :
    expectation ψ P = 0 := by
  have e := adjoint_dot G ψ (P *ᵥ ψ)
  rw [hψ, hG, Matrix.mulVec_mulVec, h, Matrix.neg_mulVec, ← Matrix.mulVec_mulVec, hψ,
    dotProduct_neg] at e
  unfold expectation
  linear_combination (1 / 2 : ℂ) * e

end QBDMathlib.Ch15
```

**Verification Summary:**

The Lean 4 kernel with Mathlib verifies the reverse-triangle persistence lower bound, exact unit and zero Bell-state Pauli expectations, and general vanishing of observables anticommuting with a Hermitian stabilizer. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Stabilizer-Matched Correlation Persistence** <Ref id="15.2.3" label="§15.2.3" />.

### 15.2.3.3 Visual: Hub-and-Spoke vs Distributed Mesh {#15.2.3.3}

:::note[**Contrast of Graph Redundancy through Star and Mesh Connectivity**]
:::

```text
    TYPE A: HUB-AND-SPOKE (GHZ-like)        TYPE B: DISTRIBUTED MESH (Cluster-like)
    "Fragile Topology"                      "Robust Geometry (Spacetime)"

            (P2)                                    (P1)--(P2)--(P3)
              \                                      |      |      |
               \                                     |      |      |
      (P1)----(HUB)----(P3)                         (P4)--(P5)--(P6)
               /                                     |      |      |
              /                                      |      |      |
            (P4)                                    (P7)--(P8)--(P9)

    * Distance d(P1, P3) = 2                * Distance d(P1, P3) = 2
    * DELETE HUB:                           * DELETE P5:
      Total disconnection.                    P1 can still reach P9 via P4-P7-P8.
      Leaves become isolated.                 Mesh connectivity persists.
```

### 15.2.3.4 Commentary: Tunneling Through the Bulk {#15.2.3.4}

:::info[**Persistence of Matched Bridge Correlation in the Represented Transfer Sector**]
:::

To understand why the comparison distinguishes the bridge from the intervening bulk, we can view the latter as a medium in which long paths are heavily suppressed under the stipulated Euclidean weights. The bulk is an information insulator in that limited sense. As its path length increases, its exponentially weighted contribution declines when the cost per hop exceeds the growth rate of the path count.

Topological tunneling describes the contribution through a designated graph sector. A detector measures a matrix element on that sector, so the same bridge and preparation need not give a correlation for every measurement. On the Bell state the matched $XX$ test has fixed parity, while the crossed $XZ$ test has zero mean. The matched coefficient condition identifies the first kind of measurement, and remainder control specifies when other sectors cannot cancel its contribution.

---

### 15.2.4 Lemma: Landau Operator Identity {#15.2.4}

:::info[**CHSH Square by Expansion into Local Commutators**]
:::

Let $A_1,A_2,B_1,B_2$ be self-adjoint involutions on the indicated two parties and let $\mathcal B=A_1\otimes(B_1+B_2)+A_2\otimes(B_1-B_2)$. Then $\mathcal B^2=4I-[A_1,A_2]\otimes[B_1,B_2]$.

### 15.2.4.1 Proof: Landau Operator Identity {#15.2.4.1}

:::tip[**Landau Identity by Expanding the Four Ordered Products**]
:::

**I. Diagonal Terms**

Let $B_\pm=B_1\pm B_2$ denote the two Bob factors in $\mathcal B=A_1\otimes B_++A_2\otimes B_-$. The simple-tensor multiplication established in **Stabilizer Commutation & Conservation** <Ref id="15.1.4" label="§15.1.4" /> applies to each pair of bounded local factors. Distributivity gives the four ordered terms:

$$
\mathcal B^2=A_1^2\otimes B_+^2+A_2^2\otimes B_-^2
+A_1A_2\otimes B_+B_-+A_2A_1\otimes B_-B_+.
$$

Each local observable squares to the identity. Consequently

$$
B_\pm^2=B_1^2+B_2^2\pm(B_1B_2+B_2B_1)=2I_B\pm\{B_1,B_2\},
\quad A_1^2\otimes B_+^2+A_2^2\otimes B_-^2=4I_{A\otimes B}.
$$

**II. Ordered Mixed Terms**

The two ordered mixed products are

$$
(B_1+B_2)(B_1-B_2)=B_1^2-B_2^2-B_1B_2+B_2B_1=-[B_1,B_2],
$$


$$
(B_1-B_2)(B_1+B_2)=B_1^2-B_2^2+B_1B_2-B_2B_1=[B_1,B_2].
$$

**III. Tensor Commutator**

Substituting the ordered Bob products into the four-term expansion preserves the order of Alice's factors:

$$
\mathcal B^2=4I_{A\otimes B}-A_1A_2\otimes[B_1,B_2]+A_2A_1\otimes[B_1,B_2]
=4I_{A\otimes B}-[A_1,A_2]\otimes[B_1,B_2].
$$

For the Pauli settings of **Bell Stabilizer Certification** <Ref id="15.1.5" label="§15.1.5" />, $[Z,X]=2ZX$ follows from $XZ=-ZX$. On each qubit choose the two settings $Z,X$ in that order. The identity then gives $\mathcal B^2=4I-4ZX\otimes ZX$. In particular $(ZX\otimes ZX)^2=(ZXZX)\otimes(ZXZX)=(-I)\otimes(-I)=I$, so this specialization has squared eigenvalues drawn from $0,8$.

**IV. Squared CHSH Operator**

For the four local involutions the diagonal terms sum to $4\,I$ and the mixed terms give $-[A_1,A_2]\otimes[B_1,B_2]$. These are all the terms in $\mathcal B^2$.

Q.E.D.

### 15.2.4.2 Type-Theoretic Validation via Lean 4 Core {#15.2.4.2}

:::note[**Lean 4 Encoding of Landau Identity Core via Abstract Ring Commutator Expansion**]
:::

Type-theoretic certification of the exact Landau square identity $\mathcal{B}^2 = 4 - [a_1, a_2][b_1, b_2]$ in any associative ring established in **Landau Operator Identity** <Ref id="15.2.4" label="§15.2.4" /> proceeds via the following verification strategy:

1.  **Model:** An arbitrary unital associative ring containing four involutive elements $a_1, a_2, b_1, b_2$ ($a_i^2 = b_j^2 = 1$) such that each $a_i$ commutes with each $b_j$.
2.  **Certified Claims:** Squaring the CHSH element $a_1(b_1 + b_2) + a_2(b_1 - b_2)$ expands identically to $4 - [a_1, a_2][b_1, b_2]$ with all cross-terms cancelling algebraically.
3.  **Scope Boundary:** This Core module establishes the ring-theoretic Landau identity in full algebraic generality; tensor-product matrix specialization and norm bounds are certified in the companion Mathlib modules.

```lean
module

public import QBD.Ch15.Defs

@[expose] public section

namespace QBD.Ch15

open Lean.Grind

def commutator [Mul A] [Sub A] (a b : A) : A := a * b - b * a

def chsh [Mul A] [Add A] [Sub A] (a₁ a₂ b₁ b₂ : A) :=
  a₁ * (b₁ + b₂) + a₂ * (b₁ - b₂)

theorem landau_identity [Ring A] (a₁ a₂ b₁ b₂ : A)
    (ha₁ : a₁ * a₁ = 1) (ha₂ : a₂ * a₂ = 1)
    (hb₁ : b₁ * b₁ = 1) (hb₂ : b₂ * b₂ = 1)
    (h₁₁ : a₁ * b₁ = b₁ * a₁) (h₁₂ : a₁ * b₂ = b₂ * a₁)
    (h₂₁ : a₂ * b₁ = b₁ * a₂) (h₂₂ : a₂ * b₂ = b₂ * a₂) :
    chsh a₁ a₂ b₁ b₂ * chsh a₁ a₂ b₁ b₂ =
      4 * 1 - commutator a₁ a₂ * commutator b₁ b₂ := by
  let p := b₁ + b₂
  let q := b₁ - b₂
  have p₁ : p * a₁ = a₁ * p := by
    dsimp [p]
    simp only [Semiring.right_distrib, Semiring.left_distrib, ← h₁₁, ← h₁₂]

  have p₂ : p * a₂ = a₂ * p := by
    dsimp [p]
    simp only [Semiring.right_distrib, Semiring.left_distrib, ← h₂₁, ← h₂₂]

  have q₁ : q * a₁ = a₁ * q := by
    dsimp [q]
    simp only [Ring.sub_eq_add_neg, Semiring.right_distrib, Semiring.left_distrib,
      Ring.neg_mul, Ring.mul_neg, ← h₁₁, ← h₁₂]
  have q₂ : q * a₂ = a₂ * q := by
    dsimp [q]
    simp only [Ring.sub_eq_add_neg, Semiring.right_distrib, Semiring.left_distrib,
      Ring.neg_mul, Ring.mul_neg, ← h₂₁, ← h₂₂]
  have pair (a x b y : A) (h : x * b = b * x) :
      (a * x) * (b * y) = (a * b) * (x * y) := by
    simp only [Semiring.mul_assoc]
    rw [← Semiring.mul_assoc x b, h, Semiring.mul_assoc]
  have pp : p * p = (1 + 1) + (b₁ * b₂ + b₂ * b₁) := by
    dsimp [p]
    simp only [Semiring.right_distrib, Semiring.left_distrib, hb₁, hb₂]
    grind

  have qq : q * q = (1 + 1) - (b₁ * b₂ + b₂ * b₁) := by
    dsimp [q]
    simp only [Ring.sub_eq_add_neg, Semiring.right_distrib, Semiring.left_distrib,
      Ring.neg_mul, Ring.mul_neg, hb₁, hb₂]
    grind
  have pq : p * q = -commutator b₁ b₂ := by
    dsimp [p, q, commutator]
    simp only [Ring.sub_eq_add_neg, Semiring.right_distrib, Semiring.left_distrib,
      Ring.mul_neg, hb₁, hb₂]
    grind
  have qp : q * p = commutator b₁ b₂ := by
    dsimp [p, q, commutator]
    simp only [Ring.sub_eq_add_neg, Semiring.right_distrib, Semiring.left_distrib,
      Ring.neg_mul, hb₁, hb₂]
    grind
  change (a₁ * p + a₂ * q) * (a₁ * p + a₂ * q) = _
  rw [Semiring.right_distrib (a₁ * p) (a₂ * q),
    Semiring.left_distrib (a₁ * p), Semiring.left_distrib (a₂ * q),
    pair _ _ _ _ p₁, pair _ _ _ _ p₂, pair _ _ _ _ q₁, pair _ _ _ _ q₂,
    ha₁, ha₂, Semiring.one_mul, Semiring.one_mul, pp, qq, pq, qp]
  have four : (4 : A) = (1 + 1) + (1 + 1) := by
    have two : (2 : A) = 1 + 1 := Semiring.ofNat_add 1 1
    rw [← two]
    exact Semiring.ofNat_add 2 2
  rw [four, Semiring.mul_one]
  simp only [commutator, Ring.sub_eq_add_neg, Ring.mul_neg, Semiring.right_distrib, Ring.neg_mul]
  grind

end QBD.Ch15
```

**Verification Summary:**

The Lean 4 Core kernel verifies the exact algebraic expansion of the squared CHSH operator into $4 - [a_1, a_2][b_1, b_2]$ for any pair of cross-commuting involutions in a ring. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Landau Operator Identity** <Ref id="15.2.4" label="§15.2.4" />.

### 15.2.4.3 Type-Theoretic Validation via Lean 4 and Mathlib {#15.2.4.3}

:::note[**Lean 4 Encoding of Landau Operator Identity via Tensor-Product Matrix Algebra**]
:::

Type-theoretic certification of the Kronecker-product specialization of the Landau identity and its explicit Pauli realization established in **Landau Operator Identity** <Ref id="15.2.4" label="§15.2.4" /> proceeds via the following verification strategy:

1.  **Model:** Finite-dimensional complex matrix tensor products $A_i \otimes B_j$ of involutive local observables, instantiated on Pauli $Z$ and $X$.
2.  **Certified Claims:** The tensor-product CHSH matrix satisfies $\mathcal{B}^2 = 4 I - [A_1, A_2] \otimes [B_1, B_2]$ identically; for Pauli observables $[Z, X] = 2 Z X$, yielding $\mathcal{B}^2 = 4 I - 4 (ZX \otimes ZX)$ where $(ZX \otimes ZX)^2 = I$.
3.  **Scope Boundary:** The matrix identity holds for arbitrary finite-dimensional local involutions on any bipartite tensor-product Hilbert space.

```lean
module

public import QBDMathlib.Ch15.L15_1_4_StabilizerCommutation
public import QBD.Ch15.L15_2_4_LandauIdentityCore

@[expose] public section

namespace QBDMathlib.Ch15

open QBDMathlib.Core.Matrix
open QBD.Ch15
open QBDMathlib.Core.QuantumGates
open Matrix

theorem tensor_sub_left {m n p q : Type*} (A C : Matrix m n ℂ) (B : Matrix p q ℂ) :
    tensor (A - C) B = tensor A B - tensor C B := by
  ext i j
  simp [tensor, sub_mul]

theorem tensor_sub_right {m n p q : Type*} (A : Matrix m n ℂ) (B D : Matrix p q ℂ) :
    tensor A (B - D) = tensor A B - tensor A D := by
  ext i j
  simp [tensor, mul_sub]

def tensorCHSH {m n : Type*} (A₁ A₂ : Matrix m m ℂ) (B₁ B₂ : Matrix n n ℂ) :=
  tensor A₁ (B₁ + B₂) + tensor A₂ (B₁ - B₂)

theorem tensor_landau {m n : Type*} [Fintype m] [Fintype n] [DecidableEq m] [DecidableEq n]
    (A₁ A₂ : Matrix m m ℂ) (B₁ B₂ : Matrix n n ℂ)
    (ha₁ : A₁ * A₁ = 1) (ha₂ : A₂ * A₂ = 1) (hb₁ : B₁ * B₁ = 1) (hb₂ : B₂ * B₂ = 1) :
    tensorCHSH A₁ A₂ B₁ B₂ * tensorCHSH A₁ A₂ B₁ B₂ =
      4 * 1 - tensor (QBD.Ch15.commutator A₁ A₂) (QBD.Ch15.commutator B₁ B₂) := by
  let IA : Matrix m m ℂ := 1
  let IB : Matrix n n ℂ := 1
  have a (A : Matrix m m ℂ) (h : A * A = 1) : tensor A IB * tensor A IB = 1 := by
    simp [tensor_mul, h, IB]
  have b (B : Matrix n n ℂ) (h : B * B = 1) : tensor IA B * tensor IA B = 1 := by
    simp [tensor_mul, h, IA]
  have c (A : Matrix m m ℂ) (B : Matrix n n ℂ) : tensor A IB * tensor IA B =
      tensor IA B * tensor A IB := tensor_disjoint_commutes A B
  have h := landau_identity (tensor A₁ IB) (tensor A₂ IB) (tensor IA B₁) (tensor IA B₂)
    (a A₁ ha₁) (a A₂ ha₂) (b B₁ hb₁) (b B₂ hb₂)
    (c A₁ B₁) (c A₁ B₂) (c A₂ B₁) (c A₂ B₂)
  have addB : tensor IA (B₁ + B₂) = tensor IA B₁ + tensor IA B₂ :=
    Matrix.kronecker_add _ _ _
  simp only [chsh, ← addB, ← tensor_sub_right, tensor_mul, IA, IB, mul_one, one_mul,
    QBD.Ch15.commutator, ← tensor_sub_left, ← tensor_sub_right] at h
  simpa only [tensorCHSH, mul_one, QBD.Ch15.commutator] using h

theorem pauli_ZX_commutator : QBD.Ch15.commutator pauliZ pauliX = (2 : ℂ) • (pauliZ * pauliX) := by
  unfold QBD.Ch15.commutator
  rw [show pauliX * pauliZ = -(pauliZ * pauliX) by rw [pauliZ_mul_X, neg_neg],
    sub_neg_eq_add, two_smul]

theorem pauli_landau :
    tensorCHSH pauliZ pauliX pauliZ pauliX * tensorCHSH pauliZ pauliX pauliZ pauliX =
      4 * 1 - (4 : ℂ) • tensor (pauliZ * pauliX) (pauliZ * pauliX) := by
  rw [tensor_landau _ _ _ _ pauliZ_sq pauliX_sq pauliZ_sq pauliX_sq, pauli_ZX_commutator]
  congr 1
  ext i j
  simp [tensor, smul_eq_mul]
  ring

theorem tensor_ZX_sq :
    tensor (pauliZ * pauliX) (pauliZ * pauliX) * tensor (pauliZ * pauliX) (pauliZ * pauliX) = 1 := by
  have h : (pauliZ * pauliX) * (pauliZ * pauliX) = -1 := by
    have flip : pauliX * pauliZ * pauliX = -pauliZ := by
      rw [show pauliX * pauliZ = -(pauliZ * pauliX) by rw [pauliZ_mul_X, neg_neg],
        neg_mul, Matrix.mul_assoc, pauliX_sq, mul_one]
    rw [Matrix.mul_assoc, ← Matrix.mul_assoc pauliX, flip, mul_neg, pauliZ_sq]
  rw [tensor_mul, h]
  trans tensor (1 : OneQubit) (1 : OneQubit)
  · ext i j
    simp [tensor]
  · exact tensor_one

end QBDMathlib.Ch15
```

**Verification Summary:**

The Lean 4 kernel with Mathlib lifts the Core Landau identity to Kronecker-product matrices and certifies the exact Pauli commutator square identity. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Landau Operator Identity** <Ref id="15.2.4" label="§15.2.4" />.

### 15.2.4.4 Commentary: Commutator Geometry of CHSH {#15.2.4.4}

:::info[**Role of Local Incompatibility in the CHSH Operator Norm**]
:::

The two settings on a party determine whether a CHSH experiment has any room to exceed the factorizable bound. When one pair of local settings commutes, the mixed term in the square of the Bell operator vanishes and the operator norm is at most two. Noncommuting settings enable a larger norm by contributing a product of two local commutators.

A nonzero product of commutators opens the possibility of exceeding the classical bound. The order of factors in the CHSH operator fixes the sign of its mixed term, so the state must also put weight in a sector where the square has a large eigenvalue. Orthogonal Pauli directions maximize the individual commutator norms, and the Bell preparation with the rotated axes realizes the extremal expectation. Thus incompatibility is a property of the measurement settings, and attainment is a property of the settings together with the state.

---

### 15.2.5 Lemma: Tsirelson Upper Bound & Attainment {#15.2.5}

:::info[**CHSH Bound and Attainment by Spectral Norm Control and Bell-State Evaluation**]
:::

Let $S$ denote the expectation of the CHSH operator for two self-adjoint involutions on each party and a normalized joint state (**Landau Operator Identity** <Ref id="15.2.4" label="§15.2.4" />). Then $|S|$ is bounded by $2\sqrt2$, with $S=2\sqrt2$ for $\Phi^+=(|00\rangle+|11\rangle)/\sqrt2$ and

$$
A_1=Z,\qquad A_2=X,\qquad B_1=\frac{Z+X}{\sqrt2},\qquad B_2=\frac{Z-X}{\sqrt2}.
$$

### 15.2.5.1 Proof: Tsirelson Upper Bound & Attainment {#15.2.5.1}

:::tip[**Tsirelson Bound by Spectral Norm Control and Bell-State Evaluation**]
:::

**I. Bound for Hermitian Involutions**

The attaining state is the joint $XX,ZZ$ eigenket identified in **Bell Stabilizer Certification** <Ref id="15.1.5" label="§15.1.5" />.

A Hermitian involution $A$ satisfies $A^\dagger A=A^2=I$. For either pair, $(A_1A_2)^\dagger(A_1A_2)=A_2 A_1^2 A_2=A_2^2=I$ and $(A_1A_2)(A_1A_2)^\dagger=A_1 A_2^2 A_1=I$. The same two identities hold with the factors exchanged and for the two Bob operators. Since a unitary preserves the length of each unit vector, the ordered products have norm one. Therefore

$$
\|[A_1,A_2]\|\le\|A_1A_2\|+\|A_2A_1\|=2,\qquad
\|[B_1,B_2]\|\le\|B_1B_2\|+\|B_2B_1\|=2.
$$

The commutator factorization of **Landau Operator Identity** <Ref id="15.2.4" label="§15.2.4" /> then applies. For two bounded operators $P,Q$ on the local Hilbert spaces, factorization gives $P\otimes Q=(P\otimes I)(I\otimes Q)$. Expansion in an orthonormal basis of the second factor gives, for $\xi=\sum_j\xi_j\otimes e_j$,

$$
\|(P\otimes I)\xi\|^2=\sum_j\|P\xi_j\|^2\le \|P\|^2\sum_j\|\xi_j\|^2
=\|P\|^2\|\xi\|^2.
$$

The other factor has the analogous upper bound by expanding in the first space. Conversely, on a product unit vector $x\otimes y$, the output has norm $\|Px\|\,\|Qy\|$. Independent sequences of unit vectors approaching the two local suprema give the opposite inequality. Thus $\|P\otimes Q\|=\|P\|\|Q\|$, including when a factor vanishes. Substituting the commutator bounds gives

$$
\|\mathcal B\|^2=\|\mathcal B^\dagger\mathcal B\|=\|\mathcal B^2\|
\le4+\|[A_1,A_2]\|\|[B_1,B_2]\|\le8 .
$$

For a normalized mixed state with spectral probabilities $p_j$ and unit eigenvectors $\psi_j$, the same bound follows from the pure-state matrix elements:

$$
|\operatorname{Tr}(\rho\mathcal B)|
\le\sum_j p_j|\langle\psi_j,\mathcal B\psi_j\rangle|
\le\sum_j p_j\|\psi_j\|\|\mathcal B\psi_j\|
\le\|\mathcal B\|\sum_j p_j=\|\mathcal B\|.
$$

**II. Pauli Actions on the Attaining State**

For the state $\Phi^+=(|00\rangle+|11\rangle)/\sqrt2$ the attaining observables are $A_1=Z$, $A_2=X$, $B_1=(Z+X)/\sqrt2$, and $B_2=(Z-X)/\sqrt2$. Their Hermiticity is inherited from the real linear combinations of $X$ and $Z$, and their squares are

$$
B_{1,2}^{\,2}=\tfrac12(Z^2+X^2\pm(ZX+XZ))=\tfrac12(I+I)=I.
$$

Applying each product to the displayed basis kets gives

$$
\begin{aligned}
(Z\otimes Z)\Phi^+&=(|00\rangle+|11\rangle)/\sqrt2,\\
(X\otimes X)\Phi^+&=(|11\rangle+|00\rangle)/\sqrt2,\\
(Z\otimes X)\Phi^+&=(|01\rangle-|10\rangle)/\sqrt2,\\
(X\otimes Z)\Phi^+&=(|10\rangle-|01\rangle)/\sqrt2 .
\end{aligned}
$$

The first two images equal $\Phi^+$ and the last two have support only on $01,10$. In fact the Bob sums are $B_1+B_2=\sqrt2 Z$ and $B_1-B_2=\sqrt2 X$, so the operator has the attaining eigenvector directly:

$$
\mathcal B\Phi^+
=\sqrt2(Z\otimes Z+X\otimes X)\Phi^+
=\sqrt2(\Phi^++\Phi^+)=2\sqrt2\,\Phi^+ .
$$

The outcomes at either site individually are balanced. For each Alice or Bob observable $M$, the reduced Bell density is $I/2$ and each of these $M$ has trace zero, so $\operatorname{Tr}(M I/2)=0$. The attaining eigenvalue is a statement about the joint correlations.

**III. Attained CHSH Value**

Let $\langle O\rangle$ denote $\langle\Phi^+|O|\Phi^+\rangle$. Linearity on Bob's factor and the four overlaps yield

$$
\begin{aligned}
E_{11}&=(\langle Z\otimes Z\rangle+\langle Z\otimes X\rangle)/\sqrt2=1/\sqrt2,\\
E_{12}&=(\langle Z\otimes Z\rangle-\langle Z\otimes X\rangle)/\sqrt2=1/\sqrt2,\\
E_{21}&=(\langle X\otimes Z\rangle+\langle X\otimes X\rangle)/\sqrt2=1/\sqrt2,\\
E_{22}&=(\langle X\otimes Z\rangle-\langle X\otimes X\rangle)/\sqrt2=-1/\sqrt2 .
\end{aligned}
$$

Thus $E_{11}+E_{12}+E_{21}-E_{22}=4/\sqrt2=2\sqrt2$ saturates the operator bound.

**IV. Sharp Quantum Bound**

Every normalized state satisfies $|\langle\mathcal B\rangle|\le2\sqrt2$, and the specified Bell state and Pauli axes attain equality.

Q.E.D.

### 15.2.5.2 Type-Theoretic Validation via Lean 4 and Mathlib {#15.2.5.2}

:::note[**Lean 4 Encoding of Tsirelson Upper Bound & Attainment via C*-Algebra Norm and Bell Eigenvalue**]
:::

Type-theoretic certification of the universal $C^*$-algebraic Tsirelson ceiling $\|\mathcal{B}\| \le 2\sqrt{2}$ and exact attainment $S = 2\sqrt{2}$ on $|\Phi^+\rangle$ with balanced marginals established in **Tsirelson Upper Bound & Attainment** <Ref id="15.2.5" label="§15.2.5" /> proceeds via the following verification strategy:

1.  **Model:** Unital $C^*$-algebras with self-adjoint cross-commuting involutions, convex mixtures of unit Hilbert-space vectors, and explicit two-qubit Pauli and rotated Bob observables $(Z \pm X)/\sqrt{2}$ on $|\Phi^+\rangle$.
2.  **Certified Claims:** Every self-adjoint involution has norm at most $1$, every commutator of norm-at-most-one elements has norm at most $2$, and the $C^*$-identity forces $\|\mathcal{B}\| \le 2\sqrt{2}$ across all pure and mixed states; conversely, the explicit rotated Pauli observables satisfy $\mathcal{B}|\Phi^+\rangle = 2\sqrt{2}|\Phi^+\rangle$ with exact CHSH score $2\sqrt{2}$ and zero local marginals.
3.  **Scope Boundary:** The upper bound holds in any unital $C^*$-algebra without dimensional restriction, while attainment is certified explicitly in the two-qubit Bell sector.

```lean
module

public import QBDMathlib.Ch15.L15_2_3_StabilizerMatchedCorrelation
public import QBDMathlib.Ch15.L15_2_4_LandauOperatorIdentity
public import Mathlib.Analysis.InnerProductSpace.Adjoint

@[expose] public section

namespace QBDMathlib.Ch15

open QBDMathlib.Core.Matrix
open QBDMathlib.Core.QuantumGates
open Matrix QBD.Ch15
open scoped BigOperators

theorem involution_norm_le_one {A : Type*} [NormedRing A] [StarRing A] [CStarRing A]
    [NormOneClass A] (a : A) (ha : star a = a) (h : a * a = 1) : ‖a‖ ≤ 1 := by
  have e := CStarRing.norm_star_mul_self (x := a)
  rw [ha, h, norm_one] at e
  nlinarith [norm_nonneg a]

theorem commutator_norm_le_two {A : Type*} [NormedRing A] (a b : A)
    (ha : ‖a‖ ≤ 1) (hb : ‖b‖ ≤ 1) : ‖QBD.Ch15.commutator a b‖ ≤ 2 := by
  have ab := (norm_mul_le a b).trans (mul_le_mul ha hb (norm_nonneg b) zero_le_one)
  have ba := (norm_mul_le b a).trans (mul_le_mul hb ha (norm_nonneg a) zero_le_one)
  unfold QBD.Ch15.commutator
  linarith [norm_sub_le (a * b) (b * a)]

theorem tsirelson_norm {A : Type*} [NormedRing A] [StarRing A] [CStarRing A] [NormOneClass A]
    (a₁ a₂ b₁ b₂ : A) (sa₁ : star a₁ = a₁) (sa₂ : star a₂ = a₂)
    (sb₁ : star b₁ = b₁) (sb₂ : star b₂ = b₂)
    (ha₁ : a₁ * a₁ = 1) (ha₂ : a₂ * a₂ = 1)
    (hb₁ : b₁ * b₁ = 1) (hb₂ : b₂ * b₂ = 1)
    (h₁₁ : a₁ * b₁ = b₁ * a₁) (h₁₂ : a₁ * b₂ = b₂ * a₁)
    (h₂₁ : a₂ * b₁ = b₁ * a₂) (h₂₂ : a₂ * b₂ = b₂ * a₂) :
    ‖chsh a₁ a₂ b₁ b₂‖ ≤ 2 * Real.sqrt 2 := by
  have sa : star (chsh a₁ a₂ b₁ b₂) = chsh a₁ a₂ b₁ b₂ := by
    simp only [chsh, star_add, star_sub, star_mul, sa₁, sa₂, sb₁, sb₂,
      mul_add, mul_sub, h₁₁, h₁₂, h₂₁, h₂₂]
  have hA := commutator_norm_le_two a₁ a₂
    (involution_norm_le_one a₁ sa₁ ha₁) (involution_norm_le_one a₂ sa₂ ha₂)
  have hB := commutator_norm_le_two b₁ b₂
    (involution_norm_le_one b₁ sb₁ hb₁) (involution_norm_le_one b₂ sb₂ hb₂)
  have two : ‖(1 + 1 : A)‖ ≤ 2 := by simpa [norm_one, one_add_one_eq_two] using norm_add_le (1 : A) 1
  have four : ‖(4 * 1 : A)‖ ≤ 4 := by
    rw [mul_one, show (4 : A) = (1 + 1) + (1 + 1) by norm_num]
    linarith [norm_add_le (1 + 1 : A) (1 + 1)]
  have hsq : ‖chsh a₁ a₂ b₁ b₂‖ * ‖chsh a₁ a₂ b₁ b₂‖ ≤ 8 := by
    rw [← CStarRing.norm_star_mul_self, sa,
      landau_identity _ _ _ _ ha₁ ha₂ hb₁ hb₂ h₁₁ h₁₂ h₂₁ h₂₂]
    have hm := (norm_mul_le (QBD.Ch15.commutator a₁ a₂) (QBD.Ch15.commutator b₁ b₂)).trans
      (mul_le_mul hA hB (norm_nonneg _) (by norm_num))
    linarith [norm_sub_le (4 * 1 : A) (QBD.Ch15.commutator a₁ a₂ * QBD.Ch15.commutator b₁ b₂)]
  have hr := Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)
  by_contra! bad
  nlinarith [norm_nonneg (chsh a₁ a₂ b₁ b₂), Real.sqrt_nonneg 2,
    mul_pos (sub_pos.mpr bad) (show 0 < ‖chsh a₁ a₂ b₁ b₂‖ + 2 * Real.sqrt 2 by positivity)]

theorem unit_vector_operator_bound {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    (T : H →L[ℂ] H) {v : H} (hv : ‖v‖ = 1) :
    ‖inner ℂ v (T v)‖ ≤ ‖T‖ := by
  simpa [hv] using (norm_inner_le_norm (𝕜 := ℂ) v (T v)).trans
    (mul_le_mul_of_nonneg_left (T.le_opNorm v) (norm_nonneg v))

theorem convex_expectation_bound {ι H : Type*} [Fintype ι] [NormedAddCommGroup H]
    [InnerProductSpace ℂ H] (T : H →L[ℂ] H) (p : ι → ℝ) (ψ : ι → H)
    (hp : ∀ i, 0 ≤ p i) (hp₁ : ∑ i, p i = 1) (hψ : ∀ i, ‖ψ i‖ = 1)
    (hT : ‖T‖ ≤ 2 * Real.sqrt 2) :
    ‖∑ i, (p i : ℂ) * inner ℂ (ψ i) (T (ψ i))‖ ≤ 2 * Real.sqrt 2 := by
  apply (norm_sum_le _ _).trans
  calc
    _ ≤ ∑ i, p i * (2 * Real.sqrt 2) := by
      apply Finset.sum_le_sum
      intro i _
      rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (hp i)]
      exact mul_le_mul_of_nonneg_left ((unit_vector_operator_bound T (hψ i)).trans hT) (hp i)
    _ = _ := by rw [← Finset.sum_mul, hp₁, one_mul]

noncomputable def bob₁ : OneQubit := bellScale • (pauliZ + pauliX)
noncomputable def bob₂ : OneQubit := bellScale • (pauliZ - pauliX)

theorem bob_observables :
    star bob₁ = bob₁ ∧ star bob₂ = bob₂ ∧ bob₁ * bob₁ = 1 ∧ bob₂ * bob₂ = 1 := by
  have halfTwice : (1 / 2 : ℂ) • (1 + 1 : OneQubit) = 1 := by
    rw [← two_smul ℂ, smul_smul]
    norm_num
  refine ⟨by simp [bob₁, star_smul, bellScale_star, pauliZ_star, pauliX_star],
    by simp [bob₂, star_smul, bellScale_star, pauliZ_star, pauliX_star], ?_, ?_⟩
  · rw [bob₁, Matrix.smul_mul, Matrix.mul_smul, smul_smul, bellScale_mul_self]
    simp only [Matrix.add_mul, Matrix.mul_add, pauliZ_sq, pauliX_sq, pauliZ_mul_X]
    convert halfTwice using 2
    abel
  · rw [bob₂, Matrix.smul_mul, Matrix.mul_smul, smul_smul, bellScale_mul_self]
    simp only [Matrix.sub_mul, Matrix.mul_sub, pauliZ_sq, pauliX_sq, pauliZ_mul_X]
    convert halfTwice using 2
    abel

private theorem exp_add (A B : TwoQubit) :
    expectation phiPlus (A + B) = expectation phiPlus A + expectation phiPlus B := by
  simp [expectation, Matrix.add_mulVec, dotProduct_add]

private theorem exp_sub (A B : TwoQubit) :
    expectation phiPlus (A - B) = expectation phiPlus A - expectation phiPlus B := by
  simp [expectation, Matrix.sub_mulVec, dotProduct_sub]

private theorem exp_smul (A : TwoQubit) (c : ℂ) :
    expectation phiPlus (c • A) = c * expectation phiPlus A := by
  simp [expectation, Matrix.smul_mulVec, dotProduct_smul, smul_eq_mul]

theorem bell_correlators :
    expectation phiPlus (tensor pauliZ bob₁) = bellScale ∧
    expectation phiPlus (tensor pauliZ bob₂) = bellScale ∧
    expectation phiPlus (tensor pauliX bob₁) = bellScale ∧
    expectation phiPlus (tensor pauliX bob₂) = -bellScale := by
  have smul (A B : OneQubit) : tensor A (bellScale • B) = bellScale • tensor A B :=
    Matrix.kronecker_smul _ _ _
  have add (A B C : OneQubit) : tensor A (B + C) = tensor A B + tensor A C :=
    Matrix.kronecker_add _ _ _
  have ex : expectation phiPlus (tensor pauliX pauliX) = 1 := bell_expect_XX
  have ez : expectation phiPlus (tensor pauliZ pauliZ) = 1 := bell_expect_ZZ
  simp only [bob₁, bob₂, smul, add, tensor_sub_right, exp_add, exp_sub, exp_smul,
    ex, ez, bell_expect_XZ, bell_expect_ZX]
  simp

theorem bellScale_four : (4 : ℂ) * bellScale = (2 * Real.sqrt 2 : ℝ) := by
  have hs : (0 : ℝ) < Real.sqrt 2 := Real.sqrt_pos.mpr (by norm_num)
  have hsq := Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)
  have he : 4 * (Real.sqrt 2)⁻¹ = 2 * Real.sqrt 2 := by
    field_simp
    nlinarith
  change (4 : ℂ) * ((Real.sqrt 2 : ℝ) : ℂ)⁻¹ = ((2 * Real.sqrt 2 : ℝ) : ℂ)
  exact_mod_cast he

theorem bell_chsh_score :
    expectation phiPlus (tensor pauliZ bob₁) + expectation phiPlus (tensor pauliZ bob₂) +
      expectation phiPlus (tensor pauliX bob₁) - expectation phiPlus (tensor pauliX bob₂) =
      (2 * Real.sqrt 2 : ℝ) := by
  obtain ⟨h₁, h₂, h₃, h₄⟩ := bell_correlators
  rw [h₁, h₂, h₃, h₄, ← bellScale_four]
  ring

theorem bell_chsh_eigenvector :
    tensorCHSH pauliZ pauliX bob₁ bob₂ *ᵥ phiPlus = (2 * Real.sqrt 2 : ℝ) • phiPlus := by
  have p : bob₁ + bob₂ = (2 * bellScale) • pauliZ := by
    rw [bob₁, bob₂, ← smul_add, mul_comm (2 : ℂ), mul_smul, two_smul]
    congr 1
    abel
  have m : bob₁ - bob₂ = (2 * bellScale) • pauliX := by
    rw [bob₁, bob₂, ← smul_sub, mul_comm (2 : ℂ), mul_smul, two_smul]
    congr 1
    abel
  have smul (A B : OneQubit) : tensor A ((2 * bellScale) • B) = (2 * bellScale) • tensor A B :=
    Matrix.kronecker_smul _ _ _
  have x : tensor pauliX pauliX *ᵥ phiPlus = phiPlus := phiPlus_XX
  have z : tensor pauliZ pauliZ *ᵥ phiPlus = phiPlus := phiPlus_ZZ
  simp only [tensorCHSH, p, m, smul, Matrix.add_mulVec, Matrix.smul_mulVec, x, z, ← add_smul]
  rw [show 2 * bellScale + 2 * bellScale = 4 * bellScale by ring, bellScale_four]
  ext i
  rfl

theorem bell_balanced_marginals (M : OneQubit)
    (h : M = pauliZ ∨ M = pauliX ∨ M = bob₁ ∨ M = bob₂) :
    (M * partialTraceA rhoPhiPlus).trace = 0 ∧ (M * partialTraceB rhoPhiPlus).trace = 0 := by
  rcases h with rfl | rfl | rfl | rfl <;>
    simp [bell_partial_traceA, bell_partial_traceB,
      bob₁, bob₂, Matrix.trace_add, Matrix.trace_sub, pauliX_trace, pauliZ_trace]

end QBDMathlib.Ch15
```

**Verification Summary:**

The Lean 4 kernel with Mathlib proves the universal Tsirelson operator-norm ceiling $2\sqrt{2}$ via the $C^*$-identity and Landau square, and certifies exact attainment of $2\sqrt{2}$ with balanced zero marginals on $|\Phi^+\rangle$. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Tsirelson Upper Bound & Attainment** <Ref id="15.2.5" label="§15.2.5" />.

### 15.2.5.3 Commentary: Finite Correlation from Finite Connectivity {#15.2.5.3}

:::info[**Limits of Encoded Bell Correlations from the Quantum Operator Model**]
:::

Encoded Bell correlations are constrained even when the measurement events are far apart in the reconstructed spatial metric. Bell factorization with a setting-independent measure gives $|S|\le2$, whereas the quantum operator model admits $2\sqrt{2}$. Four signed correlations would permit an algebraic value of four if their signs could be assigned independently. Joint realization by one state and two binary observables per party imposes a stricter compatibility condition.

The attaining measurements use Bob's two diagonal axes with equal projection onto Alice's $Z$ axis and opposite projections onto her $X$ axis. The negative fourth correlator consequently contributes with the same sign as the other three after the CHSH subtraction. Individual outcomes remain balanced throughout. The excess over the factorizable bound resides in the joint statistics of the encoded measurements, independently of the spatial separation assigned to their supports.

---

### 15.2.6 Proof: Violation of Metric Locality (Bell's Theorem) {#15.2.6}

:::tip[**Bell Violation from a Shared-Measure Bound and Four Encoded Correlators**]
:::

**I. Factorized Correlators**

Let $\mu$ denote the common probability law of $\lambda$, and let $a_i(\lambda)=\sum_{a=\pm1}a\,p_A(a|i,\lambda)$ and $b_j(\lambda)=\sum_{b=\pm1}b\,p_B(b|j,\lambda)$ denote the local conditional means. For instance, $\lvert a_i\rvert\le\sum_a |a|p_A(a|i,\lambda)=1$ and the same argument gives $\lvert b_j\rvert\le1$. Conditional factorization makes the double sum of products separate at each $\lambda$:

$$
E_{ij}=\int\sum_{a,b=\pm1}ab\,p_A(a|i,\lambda)p_B(b|j,\lambda)\,\mathrm{d}\mu(\lambda)
=\int a_i b_j\,\mathrm{d}\mu(\lambda),\qquad
|a_i|,|b_j|\le 1.
$$

The measure is the same for each setting pair, so the four integrals combine. The bound follows by taking the modulus inside the integral and using the two bounds on Alice's means:

$$
\begin{aligned}
S&=\int [a_1(b_1+b_2)+a_2(b_1-b_2)]\,\mathrm{d}\mu,\\
|S|&\le\int\bigl(|a_1||b_1+b_2|+|a_2||b_1-b_2|\bigr)\,\mathrm{d}\mu
\le\int(|b_1+b_2|+|b_1-b_2|)\,\mathrm{d}\mu .
\end{aligned}
$$

**II. Pointwise Classical Bound**

For real $x,y$ with $|x|\ge |y|$, the numbers $x+y$ and $x-y$ both have the sign of $x$ or vanish. Their absolute values therefore add to $2|x|$. If $|y|>|x|$, exchanging $x$ and $y$ leaves the sum unchanged and gives $2|y|$. With $x=b_1$, $y=b_2$ this proves

$$
|S|\le2\int\max(|b_1|,|b_2|)\,\mathrm{d}\mu\le 2\int1\,\mathrm{d}\mu=2.
$$

**III. Separate Path and Observable Inequalities**

For the positive Euclidean comparison, the bulk-to-minimum weight ratio is bounded by $K e^{-\alpha(N-d)}$, where $K=Ce^{sd}/[n_d(1-e^{-\alpha})]$ and $\alpha=\mu-s>0$ (**Path Integral Dominance** <Ref id="15.2.2" label="§15.2.2" />). Let $C_{\text{obs}}=c A_{\min}+r$ denote a represented correlator with $|c|\ge c_0>0$ and $|r|\le b A_{\text{bulk}}$, $b\ge0$. The matched-observable calculation bounds its magnitude from below by $|c|A_{\min}-|r|$ (**Stabilizer-Matched Correlation Persistence** <Ref id="15.2.3" label="§15.2.3" />). Substituting the remainder bound yields

$$
|C_{\text{obs}}|\ge |c|A_{\min}-|r|
\ge c_0 A_{\min}-b A_{\text{bulk}}
\ge A_{\min}\bigl(c_0-b K e^{-\alpha(N-d)}\bigr).
$$

**IV. Encoded Correlators**

The represented state and axes of **Tsirelson Upper Bound & Attainment** <Ref id="15.2.5" label="§15.2.5" /> have matched Pauli expectations $\langle ZZ\rangle=\langle XX\rangle=1$ and crossed expectations zero. With the CHSH signs from **Landau Operator Identity** <Ref id="15.2.4" label="§15.2.4" />, the measured values are

$$
\begin{aligned}
E_{11}&=(\langle ZZ\rangle+\langle ZX\rangle)/\sqrt2=1/\sqrt2,&
E_{12}&=(\langle ZZ\rangle-\langle ZX\rangle)/\sqrt2=1/\sqrt2,\\
E_{21}&=(\langle XZ\rangle+\langle XX\rangle)/\sqrt2=1/\sqrt2,&
E_{22}&=(\langle XZ\rangle-\langle XX\rangle)/\sqrt2=-1/\sqrt2.
\end{aligned}
$$

**V. Incompatibility with Factorization**

The encoded value is $(1+1+1-(-1))/\sqrt2=2\sqrt2>2$. It therefore excludes a representation with both conditional factorization and a common setting-independent law.

Q.E.D.

### 15.2.6.1 Example: A Bell Pair with an Unrecorded Phase Flip {#15.2.6.1}

:::tip[**Perfect Basis Agreement Can Persist below the CHSH Threshold**]
:::

**I. Two Bell Components**

Prepare $|\Phi^+\rangle=(|00\rangle+|11\rangle)/\sqrt2$. With probability $p$ apply $Z$ to the second qubit and discard the flip record. This gives $|\Phi^-\rangle=(|00\rangle-|11\rangle)/\sqrt2$ on the flipped trials. Both components have $ZZ$ eigenvalue one. Exchanging $00$ and $11$ with $XX$ gives opposite eigenvalues on the two components (**Bell Stabilizer Certification** <Ref id="15.1.5" label="§15.1.5" />).

$$
\langle ZZ\rangle=1,\qquad
\langle XX\rangle=(1-p)-p=1-2p,\qquad
\langle ZX\rangle=\langle XZ\rangle=0.
$$

The crossed operators send both basis terms into the orthogonal span of $01$ and $10$.

**II. Four Fixed Settings**

Use $A_1=Z$, $A_2=X$ and $B_1=(Z+X)/\sqrt2$, $B_2=(Z-X)/\sqrt2$. The four correlators and their signed sum are (**Violation of Metric Locality (Bell's Theorem)** <Ref id="15.2.1" label="§15.2.1" />)

$$
(E_{ij})=\frac1{\sqrt2}
\begin{pmatrix}1&1\\1-2p&-(1-2p)\end{pmatrix},
\qquad
S=E_{11}+E_{12}+E_{21}-E_{22}=2\sqrt2(1-p).
$$

At $p=1/4$ the score is $3\sqrt2/2>2$. At $p=1/3$ it is $4\sqrt2/3<2$. The threshold for these settings is $p=1-1/\sqrt2$.

**III. Changing the Analyzer Angle**

Keep $p=1/3$ and replace the second party's settings by $(3Z\pm X)/\sqrt{10}$. The Pauli anticommutation relation makes each squared observable the identity. The same state now gives

$$
S=\frac{6\langle ZZ\rangle+2\langle XX\rangle}{\sqrt{10}}
=\frac{2\sqrt{10}}3>2.
$$

The first settings miss a violation that the rotated settings detect. At $p=1/2$ the two Bell components instead cancel all off-diagonal terms, leaving an equal classical mixture of $00$ and $11$. Perfect agreement in the computational basis survives all three noise levels.

### 15.2.6.2 Calculation: CHSH Score Verification {#15.2.6.2}

:::note[**Evaluation of the CHSH Score through Optimization of Four Local Angles**]
:::

Verification of the five represented CHSH scores in **Violation of Metric Locality (Bell's Theorem)** <Ref id="15.2.6" label="§15.2.6" /> is based on the following protocols:

1.  **State Preparation:** The two-qubit state is varied through five mixing angles between zero and $\pi/4$. Its entropy is evaluated from the two squared Schmidt amplitudes.
2.  **Angular Optimization:** The four spin directions lie in the $XZ$ plane. The BFGS search starts at the Bell-optimal settings and varies their four angles against the signed CHSH sum.
3.  **Endpoint Comparison:** The search checks that the product-state score is within $10^{-4}$ of 2 and the Bell-state score is within $10^{-4}$ of $2\sqrt{2}$. It records the intermediate scores from the same optimization.

```python
import numpy as np
from scipy.optimize import minimize

def verify_chsh_violation():
    """§15.2.6.2: optimize CHSH parameter S vs entanglement angle phi (classical bound 2 vs Tsirelson 2*sqrt(2))."""
    print("§15.2.6.2 CHSH Score Verification")
    print("=" * 80)

    phi_angles = [0.0, np.pi/12, np.pi/8, np.pi/6, np.pi/4]

    print(f"{'Entanglement (phi)':<20} | {'Entanglement S_vN':<20} | {'Optimal CHSH Score (S_max)':<28} | {'Status'}")
    print("-" * 85)

    for phi in phi_angles:
        # Schmidt coefficients c0 = cos(phi), c1 = sin(phi)
        c0, c1 = np.cos(phi), np.sin(phi)

        # von Neumann Entanglement Entropy S_vN
        p0, p1 = c0**2, c1**2
        s_vN = 0.0
        if p0 > 0: s_vN -= p0 * np.log2(p0)
        if p1 > 0: s_vN -= p1 * np.log2(p1)

        # Expectation value function E(tA, tB) for state |Psi(phi)>
        def E_val(tA, tB):
            return np.cos(tA) * np.cos(tB) + np.sin(2.0 * phi) * np.sin(tA) * np.sin(tB)

        # Loss function to minimize: -S(theta)
        def loss_func(params):
            tA1, tA2, tB1, tB2 = params
            E11 = E_val(tA1, tB1)
            E12 = E_val(tA1, tB2)
            E21 = E_val(tA2, tB1)
            E22 = E_val(tA2, tB2)
            S_val = E11 + E12 + E21 - E22
            return -S_val

        # Numerical optimization over detector angles
        init_guess = [0.0, np.pi/2, np.pi/4, -np.pi/4]
        res = minimize(loss_func, init_guess, method='BFGS')
        assert res.success, f"BFGS at phi={phi}: {res.message}"
        S_max = -res.fun

        if phi == 0.0:
            assert np.isclose(S_max, 2.0, rtol=0.0, atol=1e-4), S_max
            product_score = S_max
        elif phi == np.pi / 4:
            assert np.isclose(S_max, 2.0 * np.sqrt(2.0), rtol=0.0, atol=1e-4), S_max
            bell_score = S_max

        # Determine status relative to classical bound (S <= 2) and Tsirelson bound (S <= 2.8284)
        if S_max > 2.0001:
            status = f"pass (Quantum Violation, S = {S_max:.4f})"
        else:
            status = f"pass (Classical Bound, S = {S_max:.4f})"

        phi_deg = np.degrees(phi)
        print(f"{f'{phi_deg:.1f} deg':<20} | {s_vN:<20.4f} | {S_max:<28.4f} | {status}")

    print("-" * 85)
    print("checks:")
    print("1. Angular Parameter Optimization     : pass (BFGS Minima Converged)")
    print(f"2. Classical Local Bound Verification : pass (unentangled S_max = {product_score:.4f})")
    print(f"3. Tsirelson Bound Saturation         : pass (Bell-state S_max = {bell_score:.4f})")
    print("=" * 80)

if __name__ == "__main__":
    verify_chsh_violation()
```

**Simulation Results:**

```text
§15.2.6.2 CHSH Score Verification
================================================================================
Entanglement (phi)   | Entanglement S_vN    | Optimal CHSH Score (S_max)   | Status
-------------------------------------------------------------------------------------
0.0 deg              | 0.0000               | 2.0000                       | pass (Classical Bound, S = 2.0000)
15.0 deg             | 0.3546               | 2.2361                       | pass (Quantum Violation, S = 2.2361)
22.5 deg             | 0.6009               | 2.4495                       | pass (Quantum Violation, S = 2.4495)
30.0 deg             | 0.8113               | 2.6458                       | pass (Quantum Violation, S = 2.6458)
45.0 deg             | 1.0000               | 2.8284                       | pass (Quantum Violation, S = 2.8284)
-------------------------------------------------------------------------------------
checks:
1. Angular Parameter Optimization     : pass (BFGS Minima Converged)
2. Classical Local Bound Verification : pass (unentangled S_max = 2.0000)
3. Tsirelson Bound Saturation         : pass (Bell-state S_max = 2.8284)
================================================================================
```

**Conclusion:**
The angular search starts at the Bell-attaining settings of **Tsirelson Upper Bound & Attainment** <Ref id="15.2.5.1" label="§15.2.5.1" />. The fitted score rises from 2.0000 at the product endpoint through 2.2361, 2.4495, and 2.6458 to 2.8284 at the Bell endpoint. Both endpoint scores meet the $10^{-4}$ tolerance, confirming the proof's endpoint comparison for the tested observables.

### 15.2.6.3 Type-Theoretic Validation via Lean 4 and Mathlib {#15.2.6.3}

:::note[**Lean 4 Encoding of Violation of Metric Locality via Classical CHSH Ceiling and Tsirelson Exclusion**]
:::

Type-theoretic certification of the classical factorizable CHSH bound $|S| \le 2$, strict inequality $2 < 2\sqrt{2}$, impossibility of shared hidden-variable factorization, and Euclidean bridge correlation bounds established in **Violation of Metric Locality (Bell's Theorem)** <Ref id="15.2.1" label="§15.2.1" /> proceeds via the following verification strategy:

1.  **Model:** Probability spaces of shared hidden variables $\Lambda$ with measurable $[-1, 1]$-valued local response functions, paired with the two-qubit Bell CHSH attainment and Euclidean path-sum bounds.
2.  **Certified Claims:** Every pointwise bounded classical response combination satisfies $|a_1(b_1 + b_2) + a_2(b_1 - b_2)| \le 2$; integrating over any setting-independent probability measure yields $|S_{\mathrm{cl}}| \le 2$; since $2 < 2\sqrt{2}$, no shared-randomness factorization can reproduce the four Bell correlators; and Euclidean bridge dominance bounds the correlation from below simultaneously.
3.  **Scope Boundary:** The impossibility proof covers all measurable local hidden-variable models sharing a single setting-independent probability law.

```lean
module

public import QBDMathlib.Ch15.L15_2_2_PathIntegralDominance
public import QBDMathlib.Ch15.L15_2_5_TsirelsonBound
public import Mathlib.MeasureTheory.Integral.Bochner.Basic

@[expose] public section

namespace QBDMathlib.Ch15

open QBDMathlib.Core.Matrix
open QBDMathlib.Core.QuantumGates
open MeasureTheory

private theorem abs_sum_sub (x y : ℝ) :
    |x + y| + |x - y| = 2 * max |x| |y| := by
  rcases le_total 0 (x + y) with h | h <;> rcases le_total 0 (x - y) with k | k <;>
    rcases le_total 0 x with hx | hx <;> rcases le_total 0 y with hy | hy <;>
    simp only [abs_of_nonneg, abs_of_nonpos, h, k, hx, hy] <;>
    first | (rw [max_eq_left (by linarith)]; linarith) |
      (rw [max_eq_right (by linarith)]; linarith)

theorem classical_pointwise (a₁ a₂ b₁ b₂ : ℝ)
    (ha₁ : |a₁| ≤ 1) (ha₂ : |a₂| ≤ 1) (hb₁ : |b₁| ≤ 1) (hb₂ : |b₂| ≤ 1) :
    |a₁ * (b₁ + b₂) + a₂ * (b₁ - b₂)| ≤ |b₁ + b₂| + |b₁ - b₂| ∧
      |b₁ + b₂| + |b₁ - b₂| = 2 * max |b₁| |b₂| ∧ 2 * max |b₁| |b₂| ≤ 2 := by
  refine ⟨(abs_add_le _ _).trans ?_, abs_sum_sub _ _, ?_⟩
  · simp only [abs_mul]
    exact add_le_add (mul_le_of_le_one_left (abs_nonneg _) ha₁)
      (mul_le_of_le_one_left (abs_nonneg _) ha₂)
  · linarith [max_le hb₁ hb₂]

theorem factorizable_chsh {Λ : Type*} [MeasurableSpace Λ] (μ : Measure Λ) [IsProbabilityMeasure μ]
    (a₁ a₂ b₁ b₂ : Λ → ℝ) (ma₁ : Measurable a₁) (ma₂ : Measurable a₂)
    (mb₁ : Measurable b₁) (mb₂ : Measurable b₂)
    (ha₁ : ∀ x, |a₁ x| ≤ 1) (ha₂ : ∀ x, |a₂ x| ≤ 1)
    (hb₁ : ∀ x, |b₁ x| ≤ 1) (hb₂ : ∀ x, |b₂ x| ≤ 1) :
    |∫ x, (a₁ x * b₁ x + a₁ x * b₂ x + a₂ x * b₁ x - a₂ x * b₂ x) ∂μ| ≤ 2 := by
  let F := fun x => a₁ x * b₁ x + a₁ x * b₂ x + a₂ x * b₁ x - a₂ x * b₂ x
  have hf x : ‖F x‖ ≤ 2 := by
    obtain ⟨a, b, c⟩ := classical_pointwise _ _ _ _ (ha₁ x) (ha₂ x) (hb₁ x) (hb₂ x)
    have e : F x = a₁ x * (b₁ x + b₂ x) + a₂ x * (b₁ x - b₂ x) := by dsimp [F]; ring
    rw [Real.norm_eq_abs, e]
    exact a.trans (b.le.trans c)
  have hm : Measurable F := ((ma₁.mul mb₁).add (ma₁.mul mb₂) |>.add (ma₂.mul mb₁)).sub (ma₂.mul mb₂)
  rw [← Real.norm_eq_abs]
  calc
    _ ≤ ∫ x, ‖F x‖ ∂μ := norm_integral_le_integral_norm _
    _ ≤ ∫ _ : Λ, (2 : ℝ) ∂μ := integral_mono_of_nonneg
      (ae_of_all _ fun _ => norm_nonneg _) (integrable_const _) (ae_of_all _ hf)
    _ = _ := by simp

theorem strict_tsirelson_violation : (2 : ℝ) < 2 * Real.sqrt 2 := by
  have h := Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)
  nlinarith [Real.sqrt_nonneg 2]

theorem no_shared_factorization {Λ : Type*} [MeasurableSpace Λ] (μ : Measure Λ)
    [IsProbabilityMeasure μ]
    (a₁ a₂ b₁ b₂ : Λ → ℝ) (ma₁ : Measurable a₁) (ma₂ : Measurable a₂)
    (mb₁ : Measurable b₁) (mb₂ : Measurable b₂)
    (ha₁ : ∀ x, |a₁ x| ≤ 1) (ha₂ : ∀ x, |a₂ x| ≤ 1)
    (hb₁ : ∀ x, |b₁ x| ≤ 1) (hb₂ : ∀ x, |b₂ x| ≤ 1)
    (e₁₁ : ((∫ x, a₁ x * b₁ x ∂μ : ℝ) : ℂ) = expectation phiPlus (tensor pauliZ bob₁))
    (e₁₂ : ((∫ x, a₁ x * b₂ x ∂μ : ℝ) : ℂ) = expectation phiPlus (tensor pauliZ bob₂))
    (e₂₁ : ((∫ x, a₂ x * b₁ x ∂μ : ℝ) : ℂ) = expectation phiPlus (tensor pauliX bob₁))
    (e₂₂ : ((∫ x, a₂ x * b₂ x ∂μ : ℝ) : ℂ) = expectation phiPlus (tensor pauliX bob₂)) : False := by
  have int (a b : Λ → ℝ) (ma : Measurable a) (mb : Measurable b)
      (ha : ∀ x, |a x| ≤ 1) (hb : ∀ x, |b x| ≤ 1) : Integrable (fun x => a x * b x) μ :=
    (integrable_const (1 : ℝ)).mono' (ma.mul mb).aestronglyMeasurable (ae_of_all _ fun x => by
      rw [Real.norm_eq_abs, abs_mul]
      simpa using mul_le_mul (ha x) (hb x) (abs_nonneg _) zero_le_one)
  have i₁₁ := int a₁ b₁ ma₁ mb₁ ha₁ hb₁
  have i₁₂ := int a₁ b₂ ma₁ mb₂ ha₁ hb₂
  have i₂₁ := int a₂ b₁ ma₂ mb₁ ha₂ hb₁
  have i₂₂ := int a₂ b₂ ma₂ mb₂ ha₂ hb₂
  have bound := factorizable_chsh μ a₁ a₂ b₁ b₂ ma₁ ma₂ mb₁ mb₂ ha₁ ha₂ hb₁ hb₂
  have expanded := integral_sub ((i₁₁.add i₁₂).add i₂₁) i₂₂
  rw [integral_add' (i₁₁.add i₁₂) i₂₁, integral_add' i₁₁ i₁₂] at expanded
  simp only [Pi.add_apply] at expanded
  rw [expanded] at bound
  have score := bell_chsh_score
  rw [← e₁₁, ← e₁₂, ← e₂₁, ← e₂₂, ← Complex.ofReal_add, ← Complex.ofReal_add,
    ← Complex.ofReal_sub, Complex.ofReal_inj] at score
  exact (not_lt_of_ge ((le_abs_self _).trans bound)) (score.symm ▸ strict_tsirelson_violation)

theorem euclidean_correlation_bound {c r : ℂ} {A C s μ N d n c₀ b : ℝ}
    (hn : 0 < n) (hα : 0 < μ - s) (hb : 0 ≤ b) (hc : c₀ ≤ ‖c‖)
    (hr : ‖r‖ ≤ b * A)
    (hA : A ≤ C * Real.exp (-(μ - s) * N) / (1 - Real.exp (-(μ - s)))) :
    minWeight n μ d * (c₀ - b * tailConstant C s d n (μ - s) *
      Real.exp (-(μ - s) * (N - d))) ≤ ‖c * (minWeight n μ d : ℂ) + r‖ := by
  let m := minWeight n μ d
  have hm : 0 < m := by dsimp [m, minWeight]; positivity
  have h := (div_le_iff₀ hm).mp (bulk_ratio hn hα hA)
  have hr' := hr.trans (mul_le_mul_of_nonneg_left h hb)
  have hnorm : ‖(m : ℂ)‖ = m := by simp [Complex.norm_real, Real.norm_eq_abs, hm.le]
  have p := correlation_persistence (A := (m : ℂ)) hc
    (show ‖r‖ ≤ (b * tailConstant C s d n (μ - s) * Real.exp (-(μ - s) * (N - d))) *
      ‖(m : ℂ)‖ from by rw [hnorm]; convert hr' using 1; ring)
  rw [hnorm] at p
  simpa [m, mul_comm] using p

/-- Four local conditional means evaluated against one setting-independent law. -/
structure SharedFactorization {Λ : Type*} [MeasurableSpace Λ] (ν : Measure Λ) where
  a : Fin 2 → Λ → ℝ
  b : Fin 2 → Λ → ℝ
  measurable_a : ∀ i, Measurable (a i)
  measurable_b : ∀ j, Measurable (b j)
  bounded_a : ∀ i x, |a i x| ≤ 1
  bounded_b : ∀ j x, |b j x| ≤ 1
  correlators : ∀ i j,
    ((∫ x, a i x * b j x ∂ν : ℝ) : ℂ) = expectation phiPlus
      (tensor (if i = 0 then pauliZ else pauliX) (if j = 0 then bob₁ else bob₂))

theorem bell_violation {Λ : Type*} [MeasurableSpace Λ] (ν : Measure Λ)
    [IsProbabilityMeasure ν] {c r : ℂ} {A C s μ N d n c₀ b : ℝ}
    (hn : 0 < n) (hα : 0 < μ - s) (hb : 0 ≤ b) (hc : c₀ ≤ ‖c‖)
    (hr : ‖r‖ ≤ b * A)
    (hA : A ≤ C * Real.exp (-(μ - s) * N) / (1 - Real.exp (-(μ - s)))) :
    2 < 2 * Real.sqrt 2 ∧ IsEmpty (SharedFactorization ν) ∧
      minWeight n μ d * (c₀ - b * tailConstant C s d n (μ - s) *
        Real.exp (-(μ - s) * (N - d))) ≤ ‖c * (minWeight n μ d : ℂ) + r‖ := by
  refine ⟨strict_tsirelson_violation, ⟨fun h => ?_⟩, euclidean_correlation_bound hn hα hb hc hr hA⟩
  exact no_shared_factorization ν (h.a 0) (h.a 1) (h.b 0) (h.b 1)
    (h.measurable_a 0) (h.measurable_a 1) (h.measurable_b 0) (h.measurable_b 1)
    (h.bounded_a 0) (h.bounded_a 1) (h.bounded_b 0) (h.bounded_b 1)
    (by simpa using h.correlators 0 0) (by simpa using h.correlators 0 1)
    (by simpa using h.correlators 1 0) (by simpa using h.correlators 1 1)

end QBDMathlib.Ch15
```

**Verification Summary:**

The Lean 4 kernel with Mathlib certifies both the measure-theoretic classical CHSH bound $|S| \le 2$ and its strict violation by the exact quantum Bell score $2\sqrt{2}$, ruling out any setting-independent factorizable hidden-variable model. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Violation of Metric Locality (Bell's Theorem)** <Ref id="15.2.1" label="§15.2.1" />.

---

### 15.2.Z Implications and Synthesis {#15.2.Z}

:::note[**Bi-Metric Resolution of Bell Non-Locality**]
:::

The four supporting results converge inside **Violation of Metric Locality (Bell's Theorem)** <Ref id="15.2.1" label="§15.2.1" /> to pin down both the geometric weight of a topological shortcut and the exact algebraic ceiling of quantum correlations. In the positive transfer sector, long bridge-free bulk routes decay exponentially with separation under **Path Integral Dominance** <Ref id="15.2.2" label="§15.2.2" />, keeping matched connected correlators bounded away from zero whenever bridge coupling dominates the remainder (**Stabilizer-Matched Correlation Persistence** <Ref id="15.2.3" label="§15.2.3" />). On the operator side, the Landau square identity expresses the squared CHSH operator directly through local measurement commutators, locking the quantum ceiling at $2\sqrt{2}$ and attaining it cleanly on $|\Phi^+\rangle$ in **Tsirelson Upper Bound & Attainment** <Ref id="15.2.5" label="§15.2.5" /> and its numerical verification.

This dual structure exposes what a Bell test actually probes. Any local hidden-variable model that factorizes joint outcomes over a setting-independent measure stays trapped below $|S| \le 2$, while non-commuting local Pauli observables on a single prepared Bell state push the signed four-setting combination cleanly past that classical wall without perturbing either unconditioned local marginal. A short graph link accounts for the topological adjacency between the two terminals, whereas the non-commuting operator algebra dictates the exact angular correlation curve and forbids post-quantum signaling beyond $2\sqrt{2}$. Relativistic causality remains unbroken because no choice of measurement axis at one terminal ever alters the local statistics at the other.

Confirming that a bridged Bell state violates classical factorization settles the statistical signature of entanglement, yet it leaves the macroscopic geometry of the bridge itself unmeasured. We turn next to the ER = EPR throat, asking how a minimal separating cut contracts optimal-transport distance and how its independent Bell pairs calibrate physical throat area.

---

## 15.3 ER = EPR (Topological Wormholes) {#15.3}

Connecting quantum correlations to topological bridges naturally invites the Maldacena-Susskind **ER = EPR** conjecture: the idea that an Einstein-Rosen gravitational throat and an Einstein-Podolsky-Rosen entangled pair are two geometric faces of the same underlying connectivity. In General Relativity, a wormhole throat is a pinched bottleneck joining two large spatial volumes; in quantum mechanics, entanglement links two distant Hilbert-space factors across a bipartite cut. Our challenge is to replace informal wormhole analogies with exact graph-theoretic and measure-theoretic theorems that quantify both how a bridge contracts transport distances and how its cut carries entanglement entropy.

Classical General Relativity forbids microscopic traversable wormholes without exotic energy-condition violations, while standard Quantum Field Theory lacks a clean discrete tool to measure how a single entangled link alters spatial proximity. Even on a discrete graph, adding a single shortcut edge does not automatically create a narrow separating throat: if plenty of other bulk routes remain open, transport between two distributions may barely change unless the optimal coupling actually places positive mass on the shortened pairs. Likewise, counting the edges in a minimal separating cut measures geometric bottleneck size, whereas computing entanglement entropy requires specifying the quantum state living across that cut.

We bring Optimal Transport Theory directly onto the causal graph to prove the **Transport Cost Reduction** theorem. First, we establish the isoperimetric deficit of a bounded separating cut against Euclidean volume scaling and certify min-cut optimality through edge-disjoint terminal paths. Next, we feed the pre-bridge optimal coupling into the post-bridge distance metric to prove strict contraction of the Wasserstein-1 transport cost whenever positive mass sits on shortened pairs. Finally, we evaluate the exact von Neumann entropy $S/k_B = N_{\mathrm{Bell}}\ln 2$ of independent Bell pairs spanning the cut and calibrate its throat area $A = 4\ell_P^2 N_{\mathrm{Bell}}\ln 2$, uniting optimal transport, minimal cuts, and calibrated entanglement entropy in one clean framework.

---

### 15.3.1 Theorem: Transport Cost Reduction (ER = EPR) {#15.3.1}

:::info[**Transport Contraction via Shortened Pairs in an Optimal Coupling**]
:::

Suppose adding bridge edges to a connected graph shortens some pairs carrying positive mass in an old optimal Wasserstein-1 coupling of fixed marginals. Then the new transport cost is strictly smaller. Moreover, for a pure cut state with $N_{\mathrm{Bell}}$ independent Bell pairs as its sole cross-cut entanglement and area $4\ell_P^2\ln 2$ assigned per pair, the cut entropy in nats is $S/k_B=N_{\mathrm{Bell}}\ln 2=A/(4\ell_P^2)$ (**Bell-Pair Entropy & Calibrated Area** <Ref id="15.3.5" label="§15.3.5" />).

### 15.3.1.1 Commentary: Argument Outline {#15.3.1.1}

:::tip[**Structure of the Transport Cost Reduction (ER = EPR) Argument via Isoperimetric Deficit, Min-Cut Optimality, Wasserstein-1 Contraction, and Calibrated Throat Entropy**]
:::

The proof proceeds by construction, certifying the minimal separating cut of a topological bridge, proving strict Wasserstein-1 transport contraction under shortened pairwise distances, and calibrating the Bell-pair throat entropy.

```text
• 15.3.1 Theorem Transport Cost Reduction (ER = EPR)  [by construction]
│
├── 15.3.2 Lemma: Isoperimetric Deficit of a Separating Cut
│   ├── 15.3.2.1 Proof: Isoperimetric Deficit of a Separating Cut
│   ├── 15.3.2.2 Validation: Lean 4 and Mathlib
│   └── 15.3.2.4 Commentary: High Connectivity Pinches Geometry
│
├── 15.3.3 Lemma: Min-Cut Optimality of the Bridge
│   ├── 15.3.3.1 Proof: Min-Cut Optimality of the Bridge
│   ├── 15.3.3.2 Validation: Lean 4 Core
│   ├── 15.3.3.3 Validation: Lean 4 and Mathlib
│   └── 15.3.3.4 Commentary: Edge-Disjoint Flow Certification
│
├── 15.3.4 Lemma: Wasserstein-1 Lower Bound & Contraction
│   ├── 15.3.4.1 Proof: Wasserstein-1 Lower Bound & Contraction
│   ├── 15.3.4.2 Validation: Lean 4 and Mathlib
│   └── 15.3.4.3 Commentary: Optimal Transport Across the Throat
│
├── 15.3.5 Lemma: Bell-Pair Entropy & Calibrated Area
│   ├── 15.3.5.1 Proof: Bell-Pair Entropy & Calibrated Area
│   ├── 15.3.5.2 Validation: Lean 4 and Mathlib
│   └── 15.3.5.3 Commentary: Einstein-Rosen Bridge Topology
│
└── 15.3.6 Proof: Transport Cost Reduction (ER = EPR)
    ├── 15.3.6.1 Example: Two Optimal Plans before a Shortcut
    └── 15.3.6.2 Validation: Lean 4 and Mathlib
```

---

### 15.3.2 Lemma: Isoperimetric Deficit of a Separating Cut {#15.3.2}

:::info[**Isoperimetric Deficit from a Bounded Separating Boundary**]
:::

Suppose vertex sets $\Omega_j$ in a graph family have $|\Omega_j|=N_j\to\infty$ and a separating edge boundary of bounded size $k_j$. Then for $D>1$ the normalized ratio $k_j/(c_DN_j^{(D-1)/D})$ tends to zero for any constant $c_D>0$.

### 15.3.2.1 Proof: Isoperimetric Deficit of a Separating Cut {#15.3.2.1}

:::tip[**Euclidean Reference Exponent from the Ball Volume-Area Relation**]
:::

**I. Euclidean Reference Area**

The volume scale is a count on the bulk side of the comparison in **Bi-Metric Structure** <Ref id="15.1.2" label="§15.1.2" />. A single outward crossing is a one-edge instance of **Directed Path** <Ref id="1.2.3" label="§1.2.3" />, with tail in $\Omega_j$ and head in $\Omega_j^c$. Thus $k_j=\sum_{(u,v)\in E_j}\mathbf 1_{\Omega_j}(u)\mathbf 1_{\Omega_j^c}(v)$ for the outward boundary in the directed case. The undirected convention counts each crossed edge once. For a mesoscopic realization with fixed volume per site, the volume counted in the denominator is proportional to $N_j$.

Dilation by $r$ multiplies $D$-dimensional volume by $r^D$. A concentric shell at radius $r$ has volume $\int_r^{r+h}A(u)\,\mathrm{d}u$, so differentiation gives the area of its inner sphere. For $r>0$ this gives

$$
V(r)=\omega_Dr^D,\qquad
A(r)=V'(r)=D\omega_Dr^{D-1}
=D\omega_D(V/\omega_D)^{(D-1)/D}
=D\omega_D^{1/D}V^{(D-1)/D}.
$$

For a fixed volume $v_*>0$ per site, $V_j=v_*N_j$ gives $A_j=c_DN_j^{(D-1)/D}$ with $c_D=D\omega_D^{1/D}v_*^{(D-1)/D}$. The limit below allows any positive normalization $c_D$.

**II. Uniform Separating-Boundary Bound**

Let $p=(D-1)/D>0$ and choose a uniform upper bound $K\ge0$ for the counts $k_j$. For each $\varepsilon>0$ and $K>0$, raising positive quantities to $p$ preserves order. Hence

$$
N_j>(K/(c_D\varepsilon))^{1/p}
\ \Longrightarrow\ c_D N_j^p>K/\varepsilon
\ \Longrightarrow\ 0\le\frac{k_j}{c_D N_j^p}\le \frac{K}{c_D N_j^p}<\varepsilon .
$$

For $K=0$ the ratio vanishes identically for positive $N_j$.

**III. Isoperimetric Limit**

If $K>0$, the divergence of $N_j$ gives $j_0$ such that $N_j>(K/(c_D\varepsilon))^{1/p}$ for all $j\ge j_0$. Since the numerator is a nonnegative count, the preceding estimate gives $0\le k_j/(c_DN_j^p)<\varepsilon$ throughout that tail. Under equality $k_j=K>0$ at every index this ratio is exactly $(K/c_D)N_j^{-p}$, so the power comes from the reference area rather than from any decay of the number of crossing edges.

**IV. Vanishing Normalized Cut**

For $D>1$, bounded separating-edge counts have $k_j/(c_DN_j^{(D-1)/D})\to0$ as $N_j\to\infty$.

Q.E.D.

### 15.3.2.2 Type-Theoretic Validation via Lean 4 and Mathlib {#15.3.2.2}

:::note[**Lean 4 Encoding of Isoperimetric Deficit via Ball Volume Scaling and Asymptotic Ratio Vanishing**]
:::

Type-theoretic certification of the exact $D$-dimensional ball boundary-to-volume isoperimetric identity and vanishing cut-to-isoperimetric ratio for bounded bridge capacity established in **Isoperimetric Deficit of a Separating Cut** <Ref id="15.3.2" label="§15.3.2" /> proceeds via the following verification strategy:

1.  **Model:** Real $D$-dimensional ball volume functions $\omega r^D$ ($D > 1$, $\omega > 0$) and sequences of bulk volumes $N_j \to \infty$ with bounded bridge cut capacities $0 \le k_j \le K$.
2.  **Certified Claims:** Differentiating ball volume yields exact boundary area $D \omega^{1/D} V^{(D-1)/D}$; whenever $N$ exceeds $(K / (c\varepsilon))^{D/(D-1)}$, the ratio $k / (c N^{(D-1)/D})$ drops strictly below $\varepsilon$; and for $N_j \to \infty$ with bounded $k_j$, the isoperimetric deficit ratio converges to zero.
3.  **Scope Boundary:** Asymptotic vanishing holds for any ambient dimension $D > 1$, positive isoperimetric constant $c > 0$, and uniformly bounded bridge capacity $K$.

```lean
module

public import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
public import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
public import Mathlib.Tactic

@[expose] public section

namespace QBDMathlib.Ch15

open Filter
open scoped Topology

noncomputable def ballVolume (D ω r : ℝ) : ℝ := ω * r ^ D

theorem ball_volume_derivative {D ω r : ℝ} (hr : 0 < r) :
    HasDerivAt (ballVolume D ω) (D * ω * r ^ (D - 1)) r := by
  have hm : HasDerivAt (fun x : ℝ => ω * x) ω (r ^ D) := hasDerivAt_const_mul ω
  have h := hm.comp r (Real.hasDerivAt_rpow_const (p := D) (Or.inl hr.ne'))
  change HasDerivAt (fun x : ℝ => ω * x ^ D) (ω * (D * r ^ (D - 1))) r at h
  rw [show D * ω * r ^ (D - 1) = ω * (D * r ^ (D - 1)) by ring]
  exact h

theorem ball_boundary_area {D ω r : ℝ} (hD : 1 < D) (hω : 0 < ω) (hr : 0 < r) :
    D * ω * r ^ (D - 1) = D * ω ^ (1 / D) * (ballVolume D ω r) ^ ((D - 1) / D) := by
  have hDn : D ≠ 0 := by linarith
  unfold ballVolume
  rw [Real.mul_rpow hω.le (Real.rpow_nonneg hr.le _), ← Real.rpow_mul hr.le]
  rw [show D * ((D - 1) / D) = D - 1 by field_simp]
  calc
    _ = D * ω ^ ((1 / D) + ((D - 1) / D)) * r ^ (D - 1) := by
      rw [← add_div, show (1 + (D - 1) : ℝ) = D by ring, div_self hDn, Real.rpow_one]
    _ = _ := by rw [Real.rpow_add hω]; ring

theorem deficit_threshold {D c K k N ε : ℝ}
    (hD : 1 < D) (hc : 0 < c) (hε : 0 < ε) (hk : 0 ≤ k) (hK : k ≤ K)
    (hN : (K / (c * ε)) ^ (D / (D - 1)) < N) :
    k / (c * N ^ ((D - 1) / D)) < ε := by
  have hD₀ : 0 < D := by linarith
  have hDm : 0 < D - 1 := sub_pos.mpr hD
  have hbase : 0 ≤ K / (c * ε) := div_nonneg (hk.trans hK) (by positivity)
  have hpos := (Real.rpow_nonneg hbase (D / (D - 1))).trans_lt hN
  have hpow := Real.rpow_lt_rpow (Real.rpow_nonneg hbase _) hN
    (div_pos hDm hD₀)
  rw [← Real.rpow_mul hbase, show D / (D - 1) * ((D - 1) / D) = 1 by field_simp,
    Real.rpow_one] at hpow
  have hK' := (div_lt_iff₀ (mul_pos hc hε)).mp hpow
  apply (div_lt_iff₀ (mul_pos hc (Real.rpow_pos_of_pos hpos _))).mpr
  exact hK.trans_lt (by convert hK' using 1; ring)

theorem isoperimetric_deficit_limit {D c K : ℝ} (hD : 1 < D) (hc : 0 < c)
    (N k : ℕ → ℝ) (hN : Tendsto N atTop atTop)
    (hk : ∀ j, 0 ≤ k j) (hK : ∀ j, k j ≤ K) :
    Tendsto (fun j => k j / (c * (N j) ^ ((D - 1) / D))) atTop (𝓝 0) := by
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  filter_upwards [hN.eventually_gt_atTop ((K / (c * ε)) ^ (D / (D - 1)))] with j hj
  have hn : 0 < N j := (Real.rpow_nonneg (div_nonneg ((hk j).trans (hK j)) (by positivity)) _).trans_lt hj
  rw [Real.dist_eq, sub_zero, abs_of_nonneg (div_nonneg (hk j) (mul_nonneg hc.le (Real.rpow_nonneg hn.le _)))]
  exact deficit_threshold hD hc hε (hk j) (hK j) hj

end QBDMathlib.Ch15
```

**Verification Summary:**

The Lean 4 kernel with Mathlib verifies the exact $D$-dimensional ball isoperimetric derivative, explicit volume thresholds, and convergence to zero of the bridge-to-isoperimetric capacity ratio as bulk volume diverges. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Isoperimetric Deficit of a Separating Cut** <Ref id="15.3.2" label="§15.3.2" />.

### 15.3.2.3 Visual: Wasserstein Throat {#15.3.2.3}

:::note[**Narrow Cut as a Minimal-Interface Throat between Terminal Regions**]
:::

```text
        [ ENTANGLEMENT WEDGE A ]            [ ENTANGLEMENT WEDGE B ]

      \~~~~~~~~~~~~~~~~~~~~~~~~~/          \~~~~~~~~~~~~~~~~~~~~~~~~~/
       \    High Information   /            \    High Information   /
        \       Density       /              \       Density       /
         \                   /                \                   /
          \                 /                  \                 /
           \               /                    \               /
            \______        |                    |        ______/
                   \       |                    |       /
      Boundary A    \      +--------------------+      /    Boundary B
      (Surface)      ----->| THE THROAT (Bridge)|<-----
                    /      +--------------------+      \
                   /       |    Minimal Cut     |       \
            ______/        |  Cross-cut edges   |        \______
           /                                                    \
          /                                                      \

    * The geometry is "pinched" because there are many connections
      internal to A and B, but few connections (The Throat) between them.

    * A fixed transport coupling benefits only on its shortened pairs.
      Entropy is computed separately from the state across the cut.
```

### 15.3.2.4 Commentary: High Connectivity Pinches Geometry {#15.3.2.4}

:::info[**Interpretation of a Bounded Graph Separator in the Bag of Gold Comparison**]
:::

In Euclidean geometry a ball's enclosing area grows as a positive power of its volume. A graph can join two large regions across a separating boundary of uniformly bounded size. As the regions grow, that cut becomes arbitrarily small relative to the Euclidean area scale for the same vertex count. The comparison captures the feature of a Bag of Gold geometry in which a small interface opens into a much larger interior.

The graph calculation concerns the entire boundary of the chosen partition. A single Bell link supplies no such bottleneck if many other paths connect the regions after it is removed. The volume exponent belongs to the comparison geometry, while the numerator counts every crossing edge. A gravitational interpretation requires a separate metric comparison that identifies the physical throat and relates its area to that full separator.

---

### 15.3.3 Lemma: Min-Cut Optimality of the Bridge {#15.3.3}

:::info[**Bridge Cut Optimality by Edge-Disjoint Path Certification**]
:::

Suppose a unit-capacity graph has a bridge cut of cardinality $k$ separating the terminal sets and contains $k$ pairwise edge-disjoint paths joining the sets. Then the bridge cut is minimal among terminal-separating cuts.

### 15.3.3.1 Proof: Min-Cut Optimality of the Bridge {#15.3.3.1}

:::tip[**Matching Cut Bounds by Assigning a Distinct Crossing Edge to Each Route**]
:::

**I. First Crossing on Each Terminal Route**

The cut is an edge boundary of the kind used in **Isoperimetric Deficit of a Separating Cut** <Ref id="15.3.2" label="§15.3.2" />. A terminal path in the directed case has the successive-edge property of **Directed Path** <Ref id="1.2.3" label="§1.2.3" />, so the side changes across an actual traversed edge.

For a partition $(S,S^c)$ putting the two terminal sets on opposite sides, on path $P_i=(v_{i,0},\ldots,v_{i,n_i})$ let $j_i$ be the least $j$ with $v_{i,j}\in S^c$. The minimum exists because $v_{i,n_i}\in S^c$ and is at least one because $v_{i,0}\in S$. Minimality excludes an earlier visit to $S^c$. Thus

$$
v_{i,j_i-1}\in S,\qquad v_{i,j_i}\in S^c,\qquad
e_i=(v_{i,j_i-1},v_{i,j_i})\in E(P_i)\cap\partial S.
$$

**II. Injective Assignment of Edges**

For distinct $i,h$ the hypothesis is $E(P_i)\cap E(P_h)=\varnothing$. Consequently

$$
e_i=e_h\ \Longrightarrow\ e_i\in E(P_i)\cap E(P_h)\ \Longrightarrow\ i=h .
$$

Equivalently, on any admissible cut $C$ with edge set $\partial C$, the sum of indicators of the chosen representatives over the cut edges is exactly $k$. Since each edge can be chosen at most once,

$$
k=\sum_{e\in\partial C}\sum_{i=1}^k\mathbf 1_{\{e=e_i\}}
\le \sum_{e\in\partial C}1=\operatorname{cap}(C).
$$

No count of all crossings is needed: a path that crosses more than once still contributes only its first crossing to the injection.

**III. Matching Upper Certificate**

Each admissible cut has at least these $k$ distinct edges. Taking the infimum over cuts gives the lower bound. With the stipulated cut $S_0$ as an upper witness, the two inequalities read

$$
k\le\min_S\operatorname{cap}(S,S^c)\le\operatorname{cap}(S_0,S_0^c)=k .
$$

**IV. Certified Cut Minimum**

The admissible cut of capacity $k$ attains the lower bound forced by the $k$ edge-disjoint routes.

Q.E.D.

### 15.3.3.2 Type-Theoretic Validation via Lean 4 Core {#15.3.3.2}

:::note[**Lean 4 Encoding of Min-Cut Optimality Core via Edge-Disjoint Walk First-Crossing Injection**]
:::

Type-theoretic certification of the constructive first-crossing edge extraction and injective assignment from edge-disjoint source-to-target walks into any separating cut established in **Min-Cut Optimality of the Bridge** <Ref id="15.3.3" label="§15.3.3" /> proceeds via the following verification strategy:

1.  **Model:** Directed graph walks crossing from a vertex set $S$ to its complement, with a finite family of $k$ pairwise edge-disjoint walks between source and target vertices.
2.  **Certified Claims:** Every walk starting inside $S$ and ending outside $S$ contains an explicit first cut edge leaving $S$, and $k$ pairwise edge-disjoint walks yield an explicit injective assignment of $k$ distinct cut edges.
3.  **Scope Boundary:** This Core module certifies the constructive pigeonhole injection from edge-disjoint walks to distinct cut edges; finite-set cardinality comparison and min-cut optimality are certified in the companion Mathlib module.

```lean
module

public import QBD.Ch15.Defs
public import QBD.Core.Walk

@[expose] public section

namespace QBD.Ch15

/-- A walk records its edges as data, with its endpoints tracked in the type. -/
abbrev CutWalk {V : Type u} (adj : V → V → Prop) (a b : V) := Walk ⟨adj⟩ a b

abbrev CutWalk.pathEdges {adj : V → V → Prop} {x y : V} (P : CutWalk adj x y) :
    List (V × V) := Walk.edges P

def CutEdge (S : V → Prop) (e : V × V) : Prop := S e.1 ∧ ¬ S e.2

theorem CutWalk.edge_adj {adj : V → V → Prop} (P : CutWalk adj x y)
    {e : V × V} (he : e ∈ CutWalk.pathEdges P) : adj e.1 e.2 :=
  Walk.edge_adj (G := ⟨adj⟩) P he

theorem CutWalk.first_crossing {adj : V → V → Prop} (P : CutWalk adj x y)
    (S : V → Prop) (hx : S x) (hy : ¬ S y) :
    ∃ e ∈ CutWalk.pathEdges P, CutEdge S e := by
  classical
  induction P with
  | nil => exact False.elim (hy hx)
  | @cons u v w edge tail ih =>
    by_cases hv : S v
    · obtain ⟨e, he, hcut⟩ := ih hv hy
      exact ⟨e, List.mem_cons_of_mem _ he, hcut⟩
    · exact ⟨(u, v), List.mem_cons_self, hx, hv⟩

theorem crossing_assignment {V : Type u} {adj : V → V → Prop} {k : Nat}
    (S : V → Prop) (start finish : Fin k → V)
    (P : ∀ i, CutWalk adj (start i) (finish i))
    (hs : ∀ i, S (start i)) (ht : ∀ i, ¬ S (finish i))
    (hd : ∀ i j, i ≠ j → ∀ e ∈ CutWalk.pathEdges (P i), e ∉ CutWalk.pathEdges (P j)) :
    ∃ f : Fin k → V × V, (∀ i, f i ∈ CutWalk.pathEdges (P i) ∧ CutEdge S (f i)) ∧
      ∀ i j, f i = f j → i = j := by
  let f i := Classical.choose (CutWalk.first_crossing (P i) S (hs i) (ht i))
  have hf i := Classical.choose_spec (CutWalk.first_crossing (P i) S (hs i) (ht i))
  refine ⟨f, hf, ?_⟩
  intro i j hij
  apply Classical.byContradiction
  intro h
  have hj : f j ∈ CutWalk.pathEdges (P j) := (hf j).1
  exact hd i j h (f i) (hf i).1 (hij.symm ▸ hj)

end QBD.Ch15
```

**Verification Summary:**

The Lean 4 Core kernel constructs the first crossing edge of any walk traversing a cut and proves injectivity of the crossing assignment across pairwise edge-disjoint walks. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Min-Cut Optimality of the Bridge** <Ref id="15.3.3" label="§15.3.3" />.

### 15.3.3.3 Type-Theoretic Validation via Lean 4 and Mathlib {#15.3.3.3}

:::note[**Lean 4 Encoding of Min-Cut Optimality via Finite Cut-Set Cardinality Bound**]
:::

Type-theoretic certification of the weak max-flow min-cut lower bound $|\partial S| \ge k$ and global optimality of any $k$-edge separating bridge cut established in **Min-Cut Optimality of the Bridge** <Ref id="15.3.3" label="§15.3.3" /> proceeds via the following verification strategy:

1.  **Model:** Finite graphs with separating vertex subsets $S$ ($A \subseteq S$, $B \cap S = \emptyset$), finite cut-edge sets, and $k$ edge-disjoint $A$-to-$B$ walks.
2.  **Certified Claims:** Every separating cut between $A$ and $B$ has cardinality at least $k$, and any separating cut $S_0$ whose cut-edge cardinality equals $k$ achieves the global minimum cut capacity across all separating cuts.
3.  **Scope Boundary:** Optimality is certified constructively whenever $k$ edge-disjoint walks witness the cut size $k$, without requiring external linear-programming duality.

```lean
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
```

**Verification Summary:**

The Lean 4 kernel with Mathlib combines the Core injective crossing assignment with finite-set cardinality bounds to certify that any $k$-edge separating cut witnessed by $k$ edge-disjoint paths is globally minimal. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Min-Cut Optimality of the Bridge** <Ref id="15.3.3" label="§15.3.3" />.

### 15.3.3.4 Commentary: Edge-Disjoint Flow Certification {#15.3.3.4}

:::info[**Certification of a Terminal Bottleneck using Edge-Disjoint Routes**]
:::

A graph with unit edge capacities can be read as a flow network in which each pipe supplies one unit of capacity. Routes on disjoint sets of edges can each carry a unit between the terminal regions. They may meet at a junction because capacity belongs to edges. An edge shared by two routes could disconnect both upon removal, so such routes do not certify two separate units of capacity.

The routes give a lower bound for every terminal separator, and an identified bridge with that same capacity realizes the bound. Together the certificates identify an apparent constriction as the actual bottleneck. The count concerns the available graph connections. Entropy also depends on which connections carry independent prepared pairs, so the same graph capacity can be compatible with several state models.

---

### 15.3.4 Lemma: Wasserstein-1 Lower Bound & Contraction {#15.3.4}

:::info[**Wasserstein Contraction by Reuse of an Optimal Coupling**]
:::

Let $\mu_A,\mu_B$ be probability measures on a finite connected graph with distance $d$, and let $d'$ be its distance after edge insertion. Then every $d$-cost coupling costs at least $d(\operatorname{supp}\mu_A,\operatorname{supp}\mu_B)$, and $W_1(d')<W_1(d)$ if an optimal $d$-coupling gives positive mass to pairs shortened under $d'$.

### 15.3.4.1 Proof: Wasserstein-1 Lower Bound & Contraction {#15.3.4.1}

:::tip[**Strict Transport Contraction from Savings on the Old Coupling**]
:::

**I. Support Bound and Existence**

The costs are shortest-path distances measured in the same metric before and after insertion, with the enlarged graph retaining the old edges (**Bi-Metric Structure** <Ref id="15.1.2" label="§15.1.2" />). The cost functional is the finite Kantorovich infimum from **Causal Ollivier-Ricci Curvature** <Ref id="11.2.2" label="§11.2.2" /> with arbitrary fixed probability marginals here.

Let $A_0,B_0$ denote the two supports. Nonnegativity and the marginal equations give the support restriction and mass normalization:

$$
\sum_{y\in B_0}\pi(x,y)=\mu_A(x),\qquad
\sum_{x\in A_0}\pi(x,y)=\mu_B(y),\qquad
\sum_{x\in A_0}\sum_{y\in B_0}\pi(x,y)=\sum_{x\in A_0}\mu_A(x)=1 .
$$

Any row or column with zero marginal is zero entry by entry. Conversely the product $\pi_0(x,y)=\mu_A(x)\mu_B(y)$ satisfies both equations by normalization of the marginals. Thus the feasible set is nonempty, and each entry lies in $[0,1]$ because it is nonnegative and is bounded by its row sum. The set is cut out by linear equalities in a compact cube. The linear transport cost therefore attains its infimum. Let $d_*=\min_{(x,y)\in A_0\times B_0}d(x,y)$ denote the support distance. The same marginal equations imply

$$
\sum_{x,y}\pi(x,y)d(x,y)-d_*
=\sum_{x,y}\pi(x,y)\bigl(d(x,y)-d_*\bigr)\ge0
$$

The sum vanishes exactly when every summand with $\pi(x,y)>0$ has $d(x,y)=d_*$. Thus the equality case requires a feasible coupling supported entirely on the minimum-distance pairs.

**II. Old Coupling with New Costs**

Let $\delta(x,y)=d(x,y)-d'(x,y)\ge0$ denote the shortening, with $E=\{(x,y):\delta(x,y)>0\}$. The finite graph gives a positive minimum $\delta_*=\min_E\delta$ when $E$ is nonempty. Since the same marginals leave $\pi_*$ admissible after insertion,

$$
W_1(d')\le\sum_{x,y}\pi_*(x,y)d'(x,y)
=W_1(d)-\sum_{(x,y)\in E}\pi_*(x,y)\delta(x,y)
\le W_1(d)-\delta_*\pi_*(E).
$$

**III. Pairs Outside the Coupling Support**

In the example, the initial undirected unit-edge path is $x-u-y-v$ and the inserted edge is $uv$. Before insertion the simple $x$-$y$ path is $x-u-y$, of length two. After insertion, every simple path first uses $xu$. Its next step from $u$ must then be $uy$ or $uv$. The first reaches $y$ in two steps. The second must use $vy$ to avoid revisiting $u$, reaching $y$ in three steps. Thus

$$
d(x,y)=2,\qquad d'(x,y)=\min\{2,3\}=2,\qquad d'(u,v)=1<d(u,v)=2.
$$

With $\mu_A=\delta_x$ and $\mu_B=\delta_y$, the only coupling has $\pi(x,y)=1$ and no mass on the shortened pair. Both transport costs therefore equal two.

For positive transported mass on a shortened pair, let the initial unit-edge path be $x_1-x_2-y_1-y_2$ and the new edge be $x_1y_2$. Each marginal places mass $1/2$ on its two vertices. Setting $t=\pi(x_1,y_1)$ fixes $\pi(x_1,y_2)=1/2-t$ by the first row and $\pi(x_2,y_1)=1/2-t$ by the first column. Then the second row fixes $\pi(x_2,y_2)=1/2-(1/2-t)=t$. The second column is satisfied because $(1/2-t)+t=1/2$. Nonnegativity is equivalent to $0\le t\le1/2$, so the whole feasible family is

$$
\pi_t=\begin{pmatrix}t&1/2-t\\1/2-t&t\end{pmatrix},\qquad 0\le t\le1/2.
$$

The old cost matrix is $\begin{pmatrix}2&3\\1&2\end{pmatrix}$, because distances count successive edges on the original path. The insertion completes a unit four-cycle, changing only the $x_1,y_2$ cost to one: the two distance-two pairs remain nonadjacent, and both cross edges have length one. The cost changes by

$$
\begin{aligned}
\langle \pi_t,d\rangle&=2t+3(1/2-t)+(1/2-t)+2t=2,\\
\langle \pi_t,d'\rangle&=2t+(1/2-t)+(1/2-t)+2t=1+2t .
\end{aligned}
$$

Thus every feasible old coupling is optimal, including the one at $t=0$ which puts mass $1/2$ on the shortened pair. The new minimum is one at $t=0$, and the old support lower bound $d_*=1$ was strict. An old optimizer at $t=1/2$ has no shortened mass, illustrating why the contraction criterion asks for an old optimizer with the required positive mass, rather than for every old optimizer to have it.

**IV. Transport Bound and Strict Decrease**

All couplings pay at least the support distance. Under insertion the minimum decreases strictly whenever an old optimum assigns positive mass to pairs whose distance decreases.

Q.E.D.

### 15.3.4.2 Type-Theoretic Validation via Lean 4 and Mathlib {#15.3.4.2}

:::note[**Lean 4 Encoding of Wasserstein-1 Contraction via Optimal Coupling Shortening and Exact Cycle Witness**]
:::

Type-theoretic certification of the support-distance lower bounds, strict Wasserstein-1 contraction whenever shortened pairs carry positive optimal mass, and explicit point and cycle witnesses established in **Wasserstein-1 Lower Bound & Contraction** <Ref id="15.3.4" label="§15.3.4" /> proceeds via the following verification strategy:

1.  **Model:** Finite discrete probability distributions $\mu, \nu$, admissible transport couplings $\pi$, non-negative cost metrics $d' \le d$, and explicit four-vertex path and cycle examples.
2.  **Certified Claims:** Any uniform support lower bound $d_0$ bounds transport cost from below with exact equality characterization; if an optimal $d$-coupling places positive mass on pairs where $d' \le d - \delta$ ($\delta > 0$), then $W_1(d') \le W_1(d) - \delta m_{\mathrm{short}} < W_1(d)$; an inner shortcut on a point mass leaves $W_1 = 2$ unchanged while closing a four-cycle strictly contracts $W_1$ from $2$ to $1$.
3.  **Scope Boundary:** Strict contraction requires positive optimal-coupling mass on shortened pairs, whose necessity is simultaneously demonstrated by the uncontracted point-mass witness.

```lean
module

public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Tactic

@[expose] public section

namespace QBDMathlib.Ch15

open scoped BigOperators

structure IsCoupling {V : Type*} [Fintype V] (μ ν : V → ℝ) (π : V → V → ℝ) : Prop where
  nonneg : ∀ x y, 0 ≤ π x y
  row : ∀ x, ∑ y, π x y = μ x
  col : ∀ y, ∑ x, π x y = ν y

theorem product_coupling {V : Type*} [Fintype V] (μ ν : V → ℝ)
    (hμ : ∀ x, 0 ≤ μ x) (hν : ∀ y, 0 ≤ ν y)
    (hm : ∑ x, μ x = 1) (hn : ∑ y, ν y = 1) :
    IsCoupling μ ν (fun x y => μ x * ν y) := by
  refine ⟨fun x y => mul_nonneg (hμ x) (hν y), ?_, ?_⟩
  · intro x; rw [← Finset.mul_sum, hn, mul_one]
  · intro y; rw [← Finset.sum_mul, hm, one_mul]

theorem coupling_mass {V : Type*} [Fintype V] {μ ν : V → ℝ} {π : V → V → ℝ}
    (hp : IsCoupling μ ν π) (hμ : ∑ x, μ x = 1) :
    ∑ p : V × V, π p.1 p.2 = 1 := by
  simp_rw [Fintype.sum_prod_type, hp.row, hμ]

private theorem positive_marginals {V : Type*} [Fintype V] {μ ν : V → ℝ} {π : V → V → ℝ}
    (hp : IsCoupling μ ν π) {x y : V} (h : 0 < π x y) : 0 < μ x ∧ 0 < ν y := by
  classical
  refine ⟨h.trans_le ?_, h.trans_le ?_⟩
  · rw [← hp.row x]
    exact Finset.single_le_sum (fun y _ => hp.nonneg x y) (Finset.mem_univ y)
  · rw [← hp.col y]
    exact Finset.single_le_sum (fun x _ => hp.nonneg x y) (Finset.mem_univ x)

def transportCost {V : Type*} [Fintype V] (d π : V → V → ℝ) : ℝ :=
  ∑ p : V × V, π p.1 p.2 * d p.1 p.2

theorem support_cost_bound {V : Type*} [Fintype V] {μ ν π d} {d₀ : ℝ}
    (hp : @IsCoupling V _ μ ν π) (hμ : ∑ x, μ x = 1)
    (hd : ∀ x y, 0 < μ x → 0 < ν y → d₀ ≤ d x y) :
    d₀ ≤ transportCost d π ∧
      (transportCost d π = d₀ ↔ ∀ x y, 0 < π x y → d x y = d₀) := by
  classical
  let defect (p : V × V) := π p.1 p.2 * (d p.1 p.2 - d₀)
  have hdef (p : V × V) : 0 ≤ defect p := by
    rcases (hp.nonneg p.1 p.2).eq_or_lt with e | h
    · simp [defect, ← e]
    · obtain ⟨hl, hr⟩ := positive_marginals hp h
      exact mul_nonneg h.le (sub_nonneg.mpr (hd _ _ hl hr))
  have he : ∑ p, defect p = transportCost d π - d₀ := by
    simp_rw [defect, mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul, coupling_mass hp hμ, one_mul, transportCost]
  have hsum := Finset.sum_nonneg fun p (_ : p ∈ Finset.univ) => hdef p
  rw [he] at hsum
  refine ⟨sub_nonneg.mp hsum, ?_⟩
  rw [← sub_eq_zero, ← he, Finset.sum_eq_zero_iff_of_nonneg (fun p _ => hdef p)]
  constructor
  · intro h x y he
    exact sub_eq_zero.mp ((mul_eq_zero.mp (h (x, y) (Finset.mem_univ _))).resolve_left he.ne')
  · intro h p _
    rcases (hp.nonneg p.1 p.2).eq_or_lt with e | hp
    · simp [defect, ← e]
    · simp [defect, h _ _ hp]

noncomputable def shortenedMass {V : Type*} [Fintype V] (d d' π : V → V → ℝ) : ℝ :=
  ∑ p ∈ Finset.univ.filter (fun p : V × V => d' p.1 p.2 < d p.1 p.2), π p.1 p.2

theorem strict_cost_contraction {V : Type*} [Fintype V] {μ ν π d d'} {δ : ℝ}
    (hp : @IsCoupling V _ μ ν π) (hle : ∀ x y, d' x y ≤ d x y)
    (hδ : 0 < δ) (hgap : ∀ x y, d' x y < d x y → δ ≤ d x y - d' x y)
    (hm : 0 < shortenedMass d d' π) :
    transportCost d' π ≤ transportCost d π - δ * shortenedMass d d' π ∧
      transportCost d π - δ * shortenedMass d d' π < transportCost d π := by
  have point (p : V × V) :
      δ * (if d' p.1 p.2 < d p.1 p.2 then π p.1 p.2 else 0) ≤
        π p.1 p.2 * (d p.1 p.2 - d' p.1 p.2) := by
    split
    · rw [mul_comm δ]
      exact mul_le_mul_of_nonneg_left (hgap _ _ (by assumption)) (hp.nonneg _ _)
    · simp [mul_nonneg (hp.nonneg _ _) (sub_nonneg.mpr (hle _ _))]
  have hsum := Finset.sum_le_sum (s := (Finset.univ : Finset (V × V))) (fun p _ => point p)
  simp_rw [← Finset.mul_sum, ← Finset.sum_filter, mul_sub, Finset.sum_sub_distrib] at hsum
  exact ⟨by unfold transportCost shortenedMass; linarith,
    sub_lt_self _ (mul_pos hδ hm)⟩

def couplingCosts {V : Type*} [Fintype V] (μ ν : V → ℝ) (d : V → V → ℝ) : Set ℝ :=
  {c | ∃ π, IsCoupling μ ν π ∧ transportCost d π = c}

noncomputable def wasserstein {V : Type*} [Fintype V] (μ ν : V → ℝ) (d : V → V → ℝ) : ℝ :=
  sInf (couplingCosts μ ν d)

theorem wasserstein_contraction {V : Type*} [Fintype V] {μ ν π d d'} {δ : ℝ}
    (hp : @IsCoupling V _ μ ν π) (hopt : IsLeast (couplingCosts μ ν d) (transportCost d π))
    (h₀ : ∀ x y, 0 ≤ d' x y) (hle : ∀ x y, d' x y ≤ d x y)
    (hδ : 0 < δ) (hgap : ∀ x y, d' x y < d x y → δ ≤ d x y - d' x y)
    (hm : 0 < shortenedMass d d' π) :
    wasserstein μ ν d' < wasserstein μ ν d := by
  have hb : BddBelow (couplingCosts μ ν d') := by
    refine ⟨0, ?_⟩
    rintro _ ⟨coupling, h, rfl⟩
    exact Finset.sum_nonneg fun p _ => mul_nonneg (h.nonneg _ _) (h₀ _ _)
  have h := strict_cost_contraction hp hle hδ hgap hm
  rw [wasserstein, wasserstein, hopt.csInf_eq]
  exact (csInf_le hb ⟨π, hp, rfl⟩).trans_lt (h.1.trans_lt h.2)

noncomputable def lineCost (x y : Fin 4) : ℝ := ((x.val - y.val + (y.val - x.val) : ℕ) : ℝ)
noncomputable def cycleCost (x y : Fin 4) : ℝ := min (lineCost x y) (4 - lineCost x y)

/-- The line with a single shortcut between its second and fourth vertices. -/
noncomputable def innerShortcutCost (x y : Fin 4) : ℝ :=
  min (lineCost x y)
    (min (lineCost x 1 + 1 + lineCost 3 y) (lineCost x 3 + 1 + lineCost 1 y))

noncomputable def pointMass (x y : Fin 4) : ℝ := if x = y then 1 else 0
noncomputable def pointCoupling (x y : Fin 4) (i j : Fin 4) : ℝ := pointMass x i * pointMass y j

theorem point_example :
    wasserstein (pointMass 0) (pointMass 2) lineCost = 2 ∧
    wasserstein (pointMass 0) (pointMass 2) innerShortcutCost = 2 := by
  have mass (x : Fin 4) : ∑ y, pointMass x y = 1 := by simp [pointMass]
  have hp := product_coupling (pointMass 0) (pointMass 2)
    (fun x => by unfold pointMass; split <;> norm_num)
    (fun x => by unfold pointMass; split <;> norm_num) (mass 0) (mass 2)
  have least (d : Fin 4 → Fin 4 → ℝ) (hd : d 0 2 = 2) :
      IsLeast (couplingCosts (pointMass 0) (pointMass 2) d) 2 := by
    have on_support x y (hx : 0 < pointMass 0 x) (hy : 0 < pointMass 2 y) : d x y = 2 := by
      by_cases ex : (0 : Fin 4) = x
      · by_cases ey : (2 : Fin 4) = y
        · simpa [← ex, ← ey] using hd
        · simp [pointMass, ey] at hy
      · simp [pointMass, ex] at hx
    refine ⟨⟨pointCoupling 0 2, hp, ?_⟩, ?_⟩
    · exact (support_cost_bound hp (mass 0) (fun x y hx hy => (on_support x y hx hy).ge)).2.mpr
        (fun x y h => let e := positive_marginals hp h; on_support x y e.1 e.2)
    · rintro _ ⟨π, hπ, rfl⟩
      exact (support_cost_bound hπ (mass 0) (fun x y hx hy => (on_support x y hx hy).ge)).1
  exact ⟨(least lineCost (by norm_num [lineCost])).csInf_eq,
    (least innerShortcutCost (by norm_num [innerShortcutCost, lineCost])).csInf_eq⟩

noncomputable def pathStart (x : Fin 4) : ℝ := if x.val < 2 then 1 / 2 else 0
noncomputable def pathFinish (y : Fin 4) : ℝ := if 2 ≤ y.val then 1 / 2 else 0
noncomputable def cycleCoupling (t : ℝ) (x y : Fin 4) : ℝ :=
  if x.val < 2 ∧ 2 ≤ y.val then (if x.val + 2 = y.val then t else 1 / 2 - t) else 0

theorem cycle_example (t : ℝ) (h₀ : 0 ≤ t) (h₁ : t ≤ 1 / 2) :
    IsCoupling pathStart pathFinish (cycleCoupling t) ∧
      transportCost lineCost (cycleCoupling t) = 2 ∧
      transportCost cycleCost (cycleCoupling t) = 1 + 2 * t ∧
      shortenedMass lineCost cycleCost (cycleCoupling t) = 1 / 2 - t := by
  refine ⟨⟨?_, ?_, ?_⟩, ?_, ?_, ?_⟩
  · intro x y
    unfold cycleCoupling
    split <;> first | (split <;> linarith) | norm_num
  · intro x
    fin_cases x <;> norm_num [Fin.sum_univ_succ, cycleCoupling, pathStart]
  · intro y
    fin_cases y <;> norm_num [Fin.sum_univ_succ, cycleCoupling, pathFinish]
  · norm_num [transportCost, Fintype.sum_prod_type, Fin.sum_univ_succ, lineCost, cycleCoupling]; ring
  · norm_num [transportCost, Fintype.sum_prod_type, Fin.sum_univ_succ, cycleCost, lineCost, cycleCoupling]; ring
  · rw [shortenedMass, Finset.sum_filter, Fintype.sum_prod_type]
    norm_num [Fin.sum_univ_succ, cycleCost, lineCost, cycleCoupling]

theorem cycle_couplings_exhaustive {π : Fin 4 → Fin 4 → ℝ}
    (hp : IsCoupling pathStart pathFinish π) :
    π = cycleCoupling (π 0 2) ∧ 0 ≤ π 0 2 ∧ π 0 2 ≤ 1 / 2 := by
  have outside (x y : Fin 4) (h : ¬ (x.val < 2 ∧ 2 ≤ y.val)) : π x y = 0 := by
    apply le_antisymm _ (hp.nonneg x y)
    by_contra! hn
    obtain ⟨hl, hr⟩ := positive_marginals hp hn
    apply h
    unfold pathStart at hl
    unfold pathFinish at hr
    split at hl <;> split at hr <;> simp_all
  have row₀ := hp.row 0
  have row₁ := hp.row 1
  have col₂ := hp.col 2
  norm_num [Fin.sum_univ_succ, pathStart, pathFinish] at row₀ row₁ col₂
  have z₀₀ : π 0 0 = 0 := outside 0 0 (by decide)
  have z₀₁ : π 0 1 = 0 := outside 0 1 (by decide)
  have z₁₀ : π 1 0 = 0 := outside 1 0 (by decide)
  have z₁₁ : π 1 1 = 0 := outside 1 1 (by decide)
  have z₂₂ : π 2 2 = 0 := outside 2 2 (by decide)
  have z₃₂ : π 3 2 = 0 := outside 3 2 (by decide)
  have e₀₃ : π 0 3 = 1 / 2 - π 0 2 := by linarith
  have e₁₂ : π 1 2 = 1 / 2 - π 0 2 := by linarith
  have e₁₃ : π 1 3 = π 0 2 := by linarith
  refine ⟨?_, hp.nonneg 0 2, by linarith [hp.nonneg 0 3]⟩
  funext x y
  by_cases h : x.val < 2 ∧ 2 ≤ y.val
  · fin_cases x <;> fin_cases y <;> norm_num at h
    all_goals norm_num [cycleCoupling, e₀₃, e₁₂, e₁₃]
  · rw [cycleCoupling, ite_eq_right h, outside x y h]

theorem cycle_wasserstein_values :
    wasserstein pathStart pathFinish lineCost = 2 ∧
      wasserstein pathStart pathFinish cycleCost = 1 := by
  have hz := cycle_example 0 (by norm_num) (by norm_num)
  have left : IsLeast (couplingCosts pathStart pathFinish lineCost) 2 := by
    refine ⟨⟨_, hz.1, hz.2.1⟩, ?_⟩
    rintro _ ⟨π, hp, rfl⟩
    obtain ⟨e, h₀, h₁⟩ := cycle_couplings_exhaustive hp
    rw [e, (cycle_example _ h₀ h₁).2.1]
  have right : IsLeast (couplingCosts pathStart pathFinish cycleCost) 1 := by
    refine ⟨⟨_, hz.1, by simpa using hz.2.2.1⟩, ?_⟩
    rintro _ ⟨π, hp, rfl⟩
    obtain ⟨e, h₀, h₁⟩ := cycle_couplings_exhaustive hp
    rw [e, (cycle_example _ h₀ h₁).2.2.1]
    linarith
  exact ⟨left.csInf_eq, right.csInf_eq⟩

end QBDMathlib.Ch15
```

**Verification Summary:**

The Lean 4 kernel with Mathlib certifies both the general strict Wasserstein-1 contraction theorem under positive shortened mass and exact finite examples illustrating when contraction does and does not occur. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Wasserstein-1 Lower Bound & Contraction** <Ref id="15.3.4" label="§15.3.4" />.

### 15.3.4.3 Commentary: Optimal Transport Across the Throat {#15.3.4.3}

:::info[**Sensitivity of Transport Cost to Shortcuts in the Optimal Coupling**]
:::

Optimal transport compares two ways of distributing the same mass between the same terminals. Adding an edge can only decrease pairwise distances. To prove strict contraction it is enough to take an old optimal plan and find a shortened pair on which that plan places positive mass. Paying the new distance at every pair retains feasibility and lowers its old total cost.

Strictness depends on where the optimizing plan puts mass. A graph shortcut can shorten only pairs that the plan never uses, as occurs when both marginals are point masses at unaffected terminals. In that case retaining the same plan fixes the transport cost in the point-mass example. A shortened pair with positive transported mass instead supplies a quantitative certificate without a second optimization. The cut size and the number of Bell pairs give no information about that mass allocation.

---

### 15.3.5 Lemma: Bell-Pair Entropy & Calibrated Area {#15.3.5}

:::info[**Calibrated Cut Entropy from Independent Bell Pairs**]
:::

Suppose a pure bridge state contains $N_{\mathrm{Bell}}$ independent Bell pairs across the cut, with no other cross-cut entanglement. Then its cut entropy is $S/k_B=N_{\mathrm{Bell}}\ln2$ and assigning area $4\ell_P^2\ln2$ per pair yields $S/k_B=A/(4\ell_P^2)$.

### 15.3.5.1 Proof: Bell-Pair Entropy & Calibrated Area {#15.3.5.1}

:::tip[**Cut Entropy from the Reduced Bell-Pair Spectrum**]
:::

**I. Bell Occupation Strings and Partial Trace**

Each Bell factor uses the two-qubit state of **Bell Stabilizer Certification** <Ref id="15.1.5" label="§15.1.5" />. Let $n=N_{\mathrm{Bell}}$ denote the number of pairs in the state. The paired-index sum has one separate binary index per factor.

Each factor has two terms, so distributivity assigns one tuple $s=(s_1,\ldots,s_n)$ to each product of choices. Regrouping the tensor factors on the two sides gives

$$
\bigotimes_{i=1}^n\frac{|0\rangle_{A_i}|0\rangle_{A_i^c}+|1\rangle_{A_i}|1\rangle_{A_i^c}}{\sqrt2}
=2^{-n/2}\sum_{s\in\{0,1\}^n}
\left(\bigotimes_i|s_i\rangle_{A_i}\right)
\otimes\left(\bigotimes_i|s_i\rangle_{A_i^c}\right).
$$

The basis strings are orthonormal because their inner products factor as $\langle t|s\rangle=\prod_i\delta_{t_i s_i}=\delta_{ts}$. Thus the partial trace in the paired basis gives

$$
\begin{aligned}
\operatorname{Tr}_{A^c}(|\Phi_{2^n}\rangle\langle\Phi_{2^n}|)
&=2^{-n}\sum_{s,t}|s\rangle\langle t|_A\,\operatorname{Tr}(|s\rangle\langle t|_{A^c})\\
&=2^{-n}\sum_{s,t}|s\rangle\langle t|_A\,\langle t|s\rangle_{A^c}
=2^{-n}\sum_s |s\rangle\langle s|_A .
\end{aligned}
$$

There are $2^n$ strings because each of the $n$ independent binary positions has two values, so the reduced state has unit trace.

**II. Entropy and Physical Area**

The entropy across a fixed cut is the von Neumann entropy of its reduced density matrix, as in **First Law of Entanglement Equilibrium** <Ref id="14.4.2" label="§14.4.2" />. In the occupation basis the partial trace gives $2^n$ eigenvalues of $2^{-n}$, so their contributions add to

$$
\frac{S}{k_B}
=-\operatorname{Tr}(\rho_A\ln\rho_A)
=-2^n\cdot 2^{-n}\ln(2^{-n})
=n\ln 2=\frac{n(4\ell_P^2\ln 2)}{4\ell_P^2}.
$$

**III. Invariance under Local Product Factors**

For an additional pure product factor across the cut, the enlarged marginal is $\rho_A\otimes|\xi\rangle\langle\xi|$ for the local ket $\xi$. If $\rho_A|s\rangle=2^{-n}|s\rangle$, then

$$
(\rho_A\otimes|\xi\rangle\langle\xi|)(|s\rangle\otimes|\xi\rangle)
=2^{-n}(|s\rangle\otimes|\xi\rangle).
$$

The tensor product annihilates the subspace $\mathcal H_A\otimes\xi^\perp$. The extra local degrees therefore add only zero eigenvalues. Their entropy contribution vanishes by $\lim_{p\downarrow0}p\ln p=0$.

**IV. Entropy of the Calibrated Cut**

The admitted $N_{\mathrm{Bell}}$ Bell pairs yield $S/k_B=N_{\mathrm{Bell}}\ln2$. With the assigned area per pair this is $A/(4\ell_P^2)$.

Q.E.D.

### 15.3.5.2 Type-Theoretic Validation via Lean 4 and Mathlib {#15.3.5.2}

:::note[**Lean 4 Encoding of Bell-Pair Entropy & Calibrated Area via Exact Uniform Eigenvalue Spectrum**]
:::

Type-theoretic certification of the exact entanglement entropy $n \ln 2$ for $n$ Bell pairs, calibrated Bekenstein-Hawking throat area, and zero-eigenvalue continuity established in **Bell-Pair Entropy & Calibrated Area** <Ref id="15.3.5" label="§15.3.5" /> proceeds via the following verification strategy:

1.  **Model:** The $2^n$-dimensional uniform reduced density spectrum of $n$ Bell pairs ($2^{-n}$ per bitstring) and calibrated throat area $A = 4 n \ell^2 \ln 2$.
2.  **Certified Claims:** The $2^n$ Bell-string eigenvalues sum to $1$, the reduced density matrix has unit trace, the von Neumann entropy equals $n \ln 2$ identically, the calibrated throat area satisfies $A / (4 \ell^2) = n \ln 2$, adjoining zero eigenvalues leaves entropy unchanged, and $p \ln p \to 0$ as $p \to 0^+$.
3.  **Scope Boundary:** The entropy identity applies to $n$ independent maximally entangled Bell pairs with calibrated throat area per Bell pair $4 \ell^2 \ln 2$.

```lean
module

public import QBDMathlib.Ch15.Defs
public import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog

@[expose] public section

namespace QBDMathlib.Ch15

open Matrix
open scoped BigOperators Topology

abbrev BellString (n : ℕ) := Fin n → Bool

noncomputable def bellEigenvalue (n : ℕ) (_ : BellString n) : ℝ := (2 : ℝ)⁻¹ ^ n

noncomputable def bellReduced (n : ℕ) : Matrix (BellString n) (BellString n) ℂ :=
  (2 : ℂ)⁻¹ ^ n • 1

theorem bell_string_card (n : ℕ) : Fintype.card (BellString n) = 2 ^ n := by simp

theorem bell_eigenvalue_mass (n : ℕ) : ∑ s, bellEigenvalue n s = 1 := by
  simp [bellEigenvalue, nsmul_eq_mul, inv_pow]

theorem bell_reduced_trace (n : ℕ) : (bellReduced n).trace = 1 := by
  simp [bellReduced, Matrix.trace_smul, Matrix.trace_one, smul_eq_mul, inv_pow]

theorem bell_pair_entropy (n : ℕ) :
    -(∑ s, bellEigenvalue n s * Real.log (bellEigenvalue n s)) = (n : ℝ) * Real.log 2 := by
  have hlog (s : BellString n) : Real.log (bellEigenvalue n s) = -((n : ℝ) * Real.log 2) := by
    simp [bellEigenvalue, Real.log_pow, Real.log_inv]
  simp_rw [hlog, ← Finset.sum_mul, bell_eigenvalue_mass, one_mul, neg_neg]

noncomputable def throatArea (ℓ : ℝ) (n : ℕ) : ℝ := 4 * ℓ ^ 2 * n * Real.log 2

theorem calibrated_throat_area (ℓ : ℝ) (hℓ : 0 < ℓ) (n : ℕ) :
    throatArea ℓ n / (4 * ℓ ^ 2) = (n : ℝ) * Real.log 2 := by
  unfold throatArea
  field_simp

theorem entropy_adjoin_zeros {α β : Type*} [Fintype α] [Fintype β] (p : α → ℝ) :
    -(∑ s : α ⊕ β, Sum.elim p (fun _ => 0) s * Real.log (Sum.elim p (fun _ => 0) s)) =
      -(∑ s : α, p s * Real.log (p s)) := by
  simp [Fintype.sum_sum_type]

theorem entropy_term_at_zero :
    Filter.Tendsto (fun p : ℝ => p * Real.log p) (𝓝[>] 0) (𝓝 0) := by
  have h := (Real.continuous_mul_log.continuousAt (x := (0 : ℝ))).tendsto
  simpa only [zero_mul] using h.mono_left (nhdsWithin_le_nhds (s := Set.Ioi (0 : ℝ)))

end QBDMathlib.Ch15
```

**Verification Summary:**

The Lean 4 kernel with Mathlib certifies exact entropy $n \ln 2$ for $n$ Bell pairs, exact area calibration $A / (4\ell^2) = n \ln 2$, and continuity of the entropy functional at zero eigenvalues. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Bell-Pair Entropy & Calibrated Area** <Ref id="15.3.5" label="§15.3.5" />.

### 15.3.5.3 Commentary: Einstein-Rosen Bridge Topology {#15.3.5.3}

:::info[**Separation of Throat Area and Cut Entropy in the Bell-Pair Model**]
:::

Independent Bell pairs give a concrete state model for an interface between two regions. Tracing out the partners leaves an equiprobable set of orthogonal occupation labels, with one binary unit of entropy for every pair. A pure product state on the same cut has a pure marginal. The connectivity of the cut supplies possible locations for joint degrees of freedom, while the prepared state determines which of those locations contribute to the entropy.

A geometric throat requires a metric and a surface whose area can be compared with the state entropy. Here that comparison assigns a physical area per independent Bell pair. Pierced cycles in the elastic comparison (**Sakharov Induced Metric Elasticity (G)** <Ref id="14.4.3" label="§14.4.3" />) and binary horizon plaquettes count different objects. Equating any of those counts with a continuum area requires a calibration appropriate to its own model.

---

### 15.3.6 Proof: Transport Cost Reduction (ER = EPR) {#15.3.6}

:::tip[**Assembly of the Throat Comparison through Transport, Cut, and State Estimates**]
:::

**I. Transport of Fixed Marginals**

An old optimal coupling remains feasible after the bridge is added. Let $E=\{(x,y):d'(x,y)<d(x,y)\}$ and let $\delta_*>0$ denote its minimum shortening. When $\pi_*(E)>0$, the cost decreases by at least $\delta_*\pi_*(E)$ under the old plan (**Wasserstein-1 Lower Bound & Contraction** <Ref id="15.3.4" label="§15.3.4" />). Thus

$$
W_1(d')\le W_1(d)-\delta_*\pi_*(E)<W_1(d).
$$

**II. Separating Cut and Min-Cut Certificate**

For a graph family with volume count $N_j\to\infty$, dimension $D>1$ and bridge capacities $0\le k_j\le K$, the bounded cut falls below the reference scale in **Isoperimetric Deficit of a Separating Cut** <Ref id="15.3.2" label="§15.3.2" />. If in addition each graph has unit edge capacities and $k_j$ edge-disjoint terminal paths, there are $k_j$ distinct cut edges forced in every competing cut as in **Min-Cut Optimality of the Bridge** <Ref id="15.3.3" label="§15.3.3" />. Under these additional conditions the two conclusions are

$$
\min \operatorname{cap}=k_j,\qquad
0\le \frac{k_j}{c_D N_j^{(D-1)/D}}
\le \frac{K}{c_D N_j^{(D-1)/D}}\longrightarrow 0 .
$$

**III. State and Area Calibration**

For the specified cut state the entropy is $N_{\mathrm{Bell}}\ln2$ and the area assignment is $4\ell_P^2 N_{\mathrm{Bell}}\ln2$ for $N_{\mathrm{Bell}}$ independent Bell pairs (**Bell-Pair Entropy & Calibrated Area** <Ref id="15.3.5" label="§15.3.5" />). Multiplying the assigned area by $1/(4\ell_P^2)$ recovers the dimensionless entropy directly:

$$
\frac{A_{\text{cut}}}{4\ell_P^2}=\frac{4N_{\mathrm{Bell}}\ell_P^2\ln 2}{4\ell_P^2}=N_{\mathrm{Bell}}\ln 2=\frac{S_A}{k_B}.
$$

The continuum throat interpretation relies on its separate geometric comparison.

**IV. Transport and State Conclusions**

Under their respective premises the bridge lowers the optimal transport cost, and the admitted pure Bell cut has entropy $S/k_B=A/(4\ell_P^2)$ at its calibrated area.

Q.E.D.

### 15.3.6.1 Example: Two Optimal Plans before a Shortcut {#15.3.6.1}

:::tip[**An Old Transport Plan Can Miss the Entire Gain from a Bridge**]
:::

**I. An Eight-Vertex Path**

Take the unit path $0,1,\ldots,7$. Put source mass $1/2$ at each of $0,3$ and target mass $1/2$ at each of $4,7$. Keep these marginals fixed throughout. With rows ordered as $0,3$ and columns as $4,7$, the distance matrix and two feasible plans are

$$
D=\begin{pmatrix}4&7\\1&4\end{pmatrix},\qquad
\pi_A=\tfrac12\begin{pmatrix}1&0\\0&1\end{pmatrix},\qquad
\pi_B=\tfrac12\begin{pmatrix}0&1\\1&0\end{pmatrix}.
$$

Every target lies to the right of every source. Each shipment therefore costs its destination coordinate minus its origin coordinate. The difference of the two means is $(4+7)/2-(0+3)/2=4$, so both plans are optimal.

**II. Closing the Path into a Cycle**

Add the unit bridge between $0$ and $7$. The new distances are the smaller of the two route lengths around the cycle. The diagonal entries stay at four, while the long shipment from $0$ to $7$ now costs one (**Transport Cost Reduction (ER = EPR)** <Ref id="15.3.1" label="§15.3.1" />).

$$
D'=\begin{pmatrix}4&1\\1&4\end{pmatrix},\qquad
\operatorname{cost}_{D'}(\pi_A)=4,\qquad
\operatorname{cost}_{D'}(\pi_B)=1.
$$

Disjoint supports force every unit of mass to move at least one hop. Plan $\pi_B$ attains that lower bound. Its shortened shipment saves $(7-1)/2=3$, accounting for the entire drop in optimal cost.

**III. Testing the Choice of Witness**

Plan $\pi_A$ places zero mass on shortened pairs. Inspecting that plan alone gives only the upper bound $W_1(D')\le4$. A single unsuccessful witness cannot exclude strict contraction when the old optimum is nonunique.

For a case of actual equality, keep the same graphs but concentrate the source at $0$ and the target at $4$. The only shipment costs four on both graphs. The bridge alone therefore guarantees no strict drop for arbitrary marginals. These transport tests use no cut state or area calibration.

### 15.3.6.2 Type-Theoretic Validation via Lean 4 and Mathlib {#15.3.6.2}

:::note[**Lean 4 Encoding of Transport Cost Reduction via Unified Min-Cut, Isoperimetric Deficit, Wasserstein Contraction, and Throat Entropy**]
:::

Type-theoretic certification of the simultaneous certification of global bridge min-cut optimality, vanishing isoperimetric deficit, strict Wasserstein-1 contraction, and calibrated Bell-pair throat entropy established in **Transport Cost Reduction (ER = EPR)** <Ref id="15.3.1" label="§15.3.1" /> proceeds via the following verification strategy:

1.  **Model:** The unified ER = EPR bridge assembly joining finite separating cuts with edge-disjoint paths, $D$-dimensional isoperimetric scaling, optimal transport couplings on shortened metrics, and $n$-Bell-pair throat entropy.
2.  **Certified Claims:** Under the stated cut-witness, volume-growth, and shortened-mass hypotheses, the $k$-edge bridge cut is globally minimal, its isoperimetric deficit vanishes as bulk volume diverges, the Wasserstein-1 transport cost contracts strictly by at least $\delta m_{\mathrm{short}}$, and $n$ Bell pairs yield exact entropy $n \ln 2 = A / (4\ell^2)$.
3.  **Scope Boundary:** The assembly composes the four preceding lemmas under their explicit graph-cut, volume-divergence, and positive shortened-mass hypotheses.

```lean
module

public import QBDMathlib.Ch15.L15_3_2_IsoperimetricDeficit
public import QBDMathlib.Ch15.L15_3_3_MinCutOptimality
public import QBDMathlib.Ch15.L15_3_4_WassersteinContraction
public import QBDMathlib.Ch15.L15_3_5_BellPairEntropy

@[expose] public section

namespace QBDMathlib.Ch15

open QBD.Ch15 Filter
open scoped BigOperators Topology

theorem transport_cost_reduction {V : Type*} [Fintype V] {adj : V → V → Prop}
    {S A B : V → Prop} {k : ℕ} (hs : Separates S A B) (hcard : (cutEdges adj S).card = k)
    (start finish : Fin k → V) (P : ∀ i, CutWalk adj (start i) (finish i))
    (ha : ∀ i, A (start i)) (hb : ∀ i, B (finish i))
    (hdisjoint : ∀ i j, i ≠ j → ∀ e ∈ CutWalk.pathEdges (P i),
      e ∉ CutWalk.pathEdges (P j))
    {π d d' : V → V → ℝ}
    (left right : V → ℝ) (hp : IsCoupling left right π)
    (hopt : IsLeast (couplingCosts left right d) (transportCost d π))
    (h₀ : ∀ x y, 0 ≤ d' x y) (hle : ∀ x y, d' x y ≤ d x y)
    {δ : ℝ} (hδ : 0 < δ) (hgap : ∀ x y, d' x y < d x y → δ ≤ d x y - d' x y)
    (hm : 0 < shortenedMass d d' π)
    {D c ℓ : ℝ} (hD : 1 < D) (hc : 0 < c) (hℓ : 0 < ℓ)
    (N : ℕ → ℝ) (hN : Tendsto N atTop atTop) :
    wasserstein left right d' < wasserstein left right d ∧
      IsLeast {n | ∃ S, Separates S A B ∧ (cutEdges adj S).card = n} k ∧
      Tendsto (fun j => (k : ℝ) / (c * (N j) ^ ((D - 1) / D))) atTop (𝓝 0) ∧
      -(∑ s, bellEigenvalue k s * Real.log (bellEigenvalue k s)) =
        throatArea ℓ k / (4 * ℓ ^ 2) := by
  exact ⟨wasserstein_contraction hp hopt h₀ hle hδ hgap hm,
    cut_capacity_minimum hs hcard start finish P ha hb hdisjoint,
    isoperimetric_deficit_limit hD hc N (fun _ => k) hN (fun _ => by positivity) (fun _ => le_rfl),
    (bell_pair_entropy k).trans (calibrated_throat_area ℓ hℓ k).symm⟩

end QBDMathlib.Ch15
```

**Verification Summary:**

The Lean 4 kernel with Mathlib integrates min-cut optimality, isoperimetric deficit vanishing, strict Wasserstein-1 contraction, and Bell-pair throat entropy into a single machine-checked ER = EPR certificate. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Transport Cost Reduction (ER = EPR)** <Ref id="15.3.1" label="§15.3.1" />.

---

### 15.3.Z Implications and Synthesis {#15.3.Z}

:::note[**Unification of Geometry and Information**]
:::

The graph-theoretic realization of ER = EPR in **Transport Cost Reduction (ER = EPR)** <Ref id="15.3.1" label="§15.3.1" /> unites minimal-cut bottlenecks, optimal transport, and calibrated entanglement entropy on one geometric footing. A bounded separating neck connecting large graph volumes falls strictly below Euclidean surface-to-volume scaling under **Isoperimetric Deficit of a Separating Cut** <Ref id="15.3.2" label="§15.3.2" />, and edge-disjoint routes saturating every bridge edge certify that no smaller cut separates the terminals (**Min-Cut Optimality of the Bridge** <Ref id="15.3.3" label="§15.3.3" />). Feeding the pre-bridge optimal coupling into the bridged metric then guarantees strict reduction of the optimal-transport cost whenever positive mass occupies shortened terminal pairs (**Wasserstein-1 Lower Bound & Contraction** <Ref id="15.3.4" label="§15.3.4" />).

Physically, this bottleneck is the discrete counterpart of a gravitational "Bag of Gold" throat: two sprawling bulk volumes communicate through a narrow topological pinch whose cross-section is fixed by the separating cut. Across that cut, **Bell-Pair Entropy & Calibrated Area** <Ref id="15.3.5" label="§15.3.5" /> evaluates the exact von Neumann entropy $S/k_B = N_{\mathrm{Bell}}\ln 2$ of independent Bell pairs spanning the neck and pairs it with the calibrated throat area $A = 4\ell_P^2 N_{\mathrm{Bell}}\ln 2$. Separating cut certification from Bell-pair state counting keeps the physics razor-sharp: graph topology builds the geometric throat, optimal transport measures its metric contraction, and independent cross-cut entanglement supplies its area-scaled entropy.

A minimal separating cut quantifies both the transport bottleneck and the shared entanglement resource bridging two distant regions, yet it describes a passive geometry. To turn that shared bridge into an active operational protocol without breaking causality, we turn next to quantum teleportation, tracking the exact division of labor between entanglement and classical bits alongside the independent hyperbolic growth of reduced braid words.

---

## 15.4 Teleportation and Braid Translation Length {#15.4}

Sharing a Bell pair across a topological bridge turns entanglement into an operational resource, raising a sharp physical question: if Alice can teleport an unknown quantum state to Bob across an EPR link, why can she never use that link to send a faster-than-light message? Quantum teleportation lays bare the exact division of labor between entanglement and classical communication. Before Alice's two classical bits arrive, Bob already holds his half of the bridge, yet every local measurement he can perform sees nothing but featureless white noise. Alongside this operational protocol, a second, purely geometric question arises for our discrete substrate: how fast does the hyperbolic translation length of a random reduced braid word grow as its complexity increases?

Blurring what happens *before* and *after* the classical message arrives is the root of almost every popular misconception about quantum teleportation. Alice's joint Bell measurement collapses her two qubits into one of four equally likely branches, leaving Bob with one of four Pauli-rotated copies of the unknown input state. Without knowing which branch occurred, Bob's state is the uniform Pauli twirl, an exact $I/2$ marginal completely blind to Alice's input. Meanwhile, for long braid words in the two-shear representation of $B_4 \to \mathrm{SL}(2,\mathbb{Z})$, freely reduced words can still suffer cyclic cancellations or map to elliptic elements, so proving linear growth of expected translation length requires genuine random-matrix ergodic theory rather than naive length counting.

We analyze both mechanisms cleanly and independently. First, we expand the three-qubit teleportation state in the Bell basis, prove unit-fidelity recovery once the two-bit classical key triggers the conditional Pauli correction, and verify via the Pauli twirl identity that Bob's pre-communication density matrix is identically $I/2$ for every input state. Separately, we decompose uniformly sampled freely reduced braid words into independent Markov excursions, apply Furstenberg's positivity criterion and cyclic-reduction peeling, and prove that the mean hyperbolic translation length grows linearly with word length at a strictly positive slope $2\lambda_1 > 0$.

---

### 15.4.1 Theorem: Teleportation and Braid Translation Length {#15.4.1}

:::info[**Teleportation through Classical Outcome Transmission and Mean Translation Length from Freely Reduced Words**]
:::

Suppose two parties share $\Phi^+=(|00\rangle+|11\rangle)/\sqrt2$ and the sender can transmit two classical outcome bits. Then a Bell measurement on the input qubit and sender share, transmission of its outcome, and the corresponding Pauli correction yield unit-fidelity recovery of any input qubit, with receiver marginal $I/2$ before the message. Moreover, for uniformly sampled freely reduced words of length $C$ over $\{\sigma_1^{\pm1},\sigma_2^{\pm1},\sigma_3^{\pm1}\}$ with product $M_C$ under the generator assignments

$$
\sigma_1,\sigma_3\mapsto
\begin{pmatrix}1&1\\0&1\end{pmatrix},\qquad
\sigma_2\mapsto\begin{pmatrix}1&0\\-1&1\end{pmatrix},
$$

the mean translation length satisfies $\mathbb E L(M_C)/C\to 2\lambda_1>0$, where $L(M)=2\ln\rho(M)$ for spectral radius $\rho(M)$ and $\lambda_1$ is the norm Lyapunov exponent per sampled letter.

### 15.4.1.1 Commentary: Argument Outline {#15.4.1.1}

:::tip[**Structure of the Teleportation and Braid Translation Length Argument via Bell-Basis Recovery, Pauli-Twirled No-Signaling, and Markov Braid Excursions**]
:::

The proof proceeds by construction, building the exact Pauli-corrected teleportation channel alongside its maximally mixed pre-communication marginal, and independently establishing linear growth of mean hyperbolic translation length for reduced braid words.

```text
• 15.4.1 Theorem Teleportation and Braid Translation Length  [by construction]
│
├── 15.4.2 Lemma: Quantum Teleportation Recovery
│   ├── 15.4.2.1 Proof: Quantum Teleportation Recovery
│   ├── 15.4.2.2 Validation: Lean 4 and Mathlib
│   └── 15.4.2.3 Commentary: Classical Key & Causal Traversability
│
├── 15.4.3 Lemma: Pre-Communication No-Signaling Marginal
│   ├── 15.4.3.1 Proof: Pre-Communication No-Signaling Marginal
│   ├── 15.4.3.2 Validation: Lean 4 and Mathlib
│   └── 15.4.3.3 Commentary: Pauli-Twirled Marginal Invariance
│
├── 15.4.4 Lemma: Mean Braid Word Translation Length
│   ├── 15.4.4.1 Proof: Mean Braid Word Translation Length
│   ├── 15.4.4.2 Example: Thirty Reduced Words of Length Two
│   ├── 15.4.4.3 Validation: Lean 4 Core
│   ├── 15.4.4.4 Validation: Lean 4 and Mathlib
│   └── 15.4.4.5 Commentary: Markov Excursions vs Circuit Complexity
│
└── 15.4.5 Proof: Teleportation and Braid Translation Length
    ├── 15.4.5.1 Example: Teleportation with One Outcome Bit Missing
    ├── 15.4.5.2 Calculation: Braid Word Translation Length
    └── 15.4.5.3 Validation: Lean 4 and Mathlib
```

---

### 15.4.2 Lemma: Quantum Teleportation Recovery {#15.4.2}

:::info[**Exact State Recovery via a Bell Measurement and Pauli Correction**]
:::

Let $C$ hold a normalized input qubit and $A,B$ share $\Phi^+$. Then the output at $B$ is the input state after a Bell measurement of $C,A$, transmission of two bits and the corresponding Pauli correction.

### 15.4.2.1 Proof: Quantum Teleportation Recovery {#15.4.2.1}

:::tip[**Teleportation Channel via Bell Expansion and Conditional Pauli Correction**]
:::

**I. Combined System State**

The resource is the pure rank-one Bell state certified by the simultaneous Pauli conditions of **Bell Stabilizer Certification** <Ref id="15.1.5" label="§15.1.5" />. The sign convention of the two Pauli operators $X,Z$ is the one used for their stabilizers in that calculation.

Let $|\psi\rangle_C = \alpha|0\rangle_C + \beta|1\rangle_C$ be the state to be teleported at node $C$ (colocated with $A$). The initial joint state of the system is:

$$
|\Psi_{CAB}\rangle = |\psi\rangle_C \otimes |\Phi^+\rangle_{AB} = \frac{1}{\sqrt{2}} \left( \alpha|0\rangle_C (|00\rangle_{AB} + |11\rangle_{AB}) + \beta|1\rangle_C (|00\rangle_{AB} + |11\rangle_{AB}) \right).
$$

**II. Expansion in the Bell Basis**

We apply a joint projection of qubits $C$ and $A$ onto the Bell basis at $A$. Solving the defining Bell sums and differences gives

$$
\begin{array}{ll}
|00\rangle=(|\Phi^+\rangle+|\Phi^-\rangle)/\sqrt2,&
|11\rangle=(|\Phi^+\rangle-|\Phi^-\rangle)/\sqrt2,\\
|01\rangle=(|\Psi^+\rangle+|\Psi^-\rangle)/\sqrt2,&
|10\rangle=(|\Psi^+\rangle-|\Psi^-\rangle)/\sqrt2.
\end{array}
$$

The grouped computational terms on $CA$ are $\alpha|00\rangle|0\rangle_B$, $\alpha|01\rangle|1\rangle_B$, $\beta|10\rangle|0\rangle_B$, and $\beta|11\rangle|1\rangle_B$, all multiplied by $1/\sqrt2$. Substituting the four inverse relations and collecting the two contributions on each Bell ket gives

$$
|\Psi_{CAB}\rangle = \frac{1}{2} \left[ |\Phi^+\rangle_{CA} (\alpha|0\rangle_B + \beta|1\rangle_B) + |\Phi^-\rangle_{CA} (\alpha|0\rangle_B - \beta|1\rangle_B) + |\Psi^+\rangle_{CA} (\beta|0\rangle_B + \alpha|1\rangle_B) + |\Psi^-\rangle_{CA} (-\beta|0\rangle_B + \alpha|1\rangle_B) \right].
$$

**III. Branch Probabilities and Correction**

The $X,Z$ anticommutation convention used in the attaining observables of **Tsirelson Upper Bound & Attainment** <Ref id="15.2.5" label="§15.2.5" /> fixes $(XZ)|0\rangle=|1\rangle$ and $(XZ)|1\rangle=-|0\rangle$. The branch amplitudes before normalization are $\frac12 U_m|\psi\rangle$ for $U_m$ equal to $I,Z,X,XZ$ in the stated Bell order. Indeed the $\Psi^-$ bra selects $(\alpha|1\rangle-\beta|0\rangle)/2=(XZ)|\psi\rangle/2$. Each norm squared is $\langle\psi|U_m^\dagger U_m|\psi\rangle/4=1/4$. The conditional correction $U_m^\dagger$ cancels the unitary. On a mixed input $\rho$, the corrected trace-nonincreasing branch is

$$
U_m^\dagger\left(\tfrac14 U_m\rho U_m^\dagger\right)U_m=\rho/4 .
$$

For a joint input $\rho_{FC}$ with any untouched reference $F$, the corrected branch operator on the two factors is $(I_F\otimes U_m^\dagger)(I_F\otimes U_m/2)=I_{FC}/2$. Hence $\sum_m(I_{FC}/2)\rho_{FC}(I_{FC}/2)=4\rho_{FC}/4=\rho_{FC}$ after identifying the output qubit space with the input qubit space.

**IV. Corrected Quantum Channel**

With the transmitted outcome and its corresponding correction, the sum of the four teleportation branches is the identity channel on the input qubit.

Q.E.D.

### 15.4.2.2 Type-Theoretic Validation via Lean 4 and Mathlib {#15.4.2.2}

:::note[**Lean 4 Encoding of Quantum Teleportation Recovery via Exact Bell-Basis Expansion and Pauli Correction**]
:::

Type-theoretic certification of the exact four-branch Bell-basis teleportation expansion, uniform branch probabilities $1/4$, and exact single-qubit and reference-entangled recovery established in **Quantum Teleportation Recovery** <Ref id="15.4.2" label="§15.4.2" /> proceeds via the following verification strategy:

1.  **Model:** Three-qubit complex state vectors and bipartite reference-plus-qubit density matrices acted upon by the four Bell-basis projections and unitary Pauli corrections $\{I, X, Z, ZX\}$.
2.  **Certified Claims:** Each Pauli correction is unitary; $|\psi\rangle \otimes |\Phi^+\rangle$ expands identically over the four Bell states with Pauli-rotated receiver amplitudes; every normalized state yields exact branch probability $1/4$; and applying the outcome-conditioned Pauli correction recovers both any single-qubit density matrix $\rho$ and any reference-entangled density matrix $\rho_{RQ}$ identically.
3.  **Scope Boundary:** Recovery is exact for ideal Bell measurements and classical transmission of the two-bit outcome key; noisy channels are outside this exact protocol check.

```lean
module

public import QBDMathlib.Ch15.Defs

@[expose] public section

namespace QBDMathlib.Ch15

open QBDMathlib.Core.Matrix
open QBDMathlib.Core.QuantumGates
open Matrix
open scoped BigOperators

noncomputable def ketZero : Qubit → ℂ := ![1, 0]
noncomputable def ketMinus : Qubit → ℂ := ![bellScale, -bellScale]

noncomputable def phiMinus (i : PairIndex) : ℂ :=
  if i = (0, 0) then bellScale else if i = (1, 1) then -bellScale else 0

noncomputable def psiPlus (i : PairIndex) : ℂ :=
  if i.1 = i.2 then 0 else bellScale

noncomputable def psiMinus (i : PairIndex) : ℂ :=
  if i = (0, 1) then bellScale else if i = (1, 0) then -bellScale else 0

noncomputable def bellBasis : Fin 4 → PairIndex → ℂ := ![phiPlus, phiMinus, psiPlus, psiMinus]

def teleportCorrection : Fin 4 → OneQubit := ![pauliI, pauliZ, pauliX, pauliX * pauliZ]

theorem correction_unitary (m : Fin 4) :
    star (teleportCorrection m) * teleportCorrection m = 1 ∧
      teleportCorrection m * star (teleportCorrection m) = 1 := by
  fin_cases m <;>
    simp [teleportCorrection, pauliI, pauliX_star, pauliZ_star, pauliX_sq, pauliZ_sq,
      star_mul, Matrix.mul_assoc]
  constructor
  · rw [← Matrix.mul_assoc pauliX pauliX, pauliX_sq, one_mul, pauliZ_sq]
  · rw [← Matrix.mul_assoc pauliZ pauliZ, pauliZ_sq, one_mul, pauliX_sq]

theorem teleportation_expansion (ψ : Qubit → ℂ) (c a b : Qubit) :
    ψ c * phiPlus (a, b) =
      (1 / 2 : ℂ) * ∑ m : Fin 4, bellBasis m (c, a) * (teleportCorrection m *ᵥ ψ) b := by
  fin_cases c <;> fin_cases a <;> fin_cases b <;>
    norm_num [Fin.sum_univ_succ, bellBasis, teleportCorrection, phiPlus, phiMinus, psiPlus, psiMinus,
      pauliI, pauliX, pauliZ, Matrix.mulVec, Matrix.mul_apply, Matrix.one_apply, dotProduct] <;> ring

def ketNormSq {ι : Type*} [Fintype ι] (v : ι → ℂ) : ℂ := star v ⬝ᵥ v

noncomputable def teleportBranch (ψ : Qubit → ℂ) (m : Fin 4) : Qubit → ℂ :=
  fun b => (1 / 2 : ℂ) * (teleportCorrection m *ᵥ ψ) b

theorem teleport_branch_probability (ψ : Qubit → ℂ) (hψ : ketNormSq ψ = 1) (m : Fin 4) :
    ketNormSq (teleportBranch ψ m) = 1 / 4 := by
  simp only [ketNormSq, dotProduct, Fin.sum_univ_two, Pi.star_apply] at hψ
  fin_cases m <;> norm_num [ketNormSq, teleportBranch, teleportCorrection, pauliI, pauliX,
    pauliZ, Matrix.mulVec, Matrix.mul_apply, Matrix.one_apply, dotProduct, Fin.sum_univ_two,
    star_mul] <;> simp only [starRingEnd_apply] <;> linear_combination (1 / 4 : ℂ) * hψ

noncomputable def correctedBranch {ι : Type*} [Fintype ι]
    (U ρ : Matrix ι ι ℂ) : Matrix ι ι ℂ :=
  star U * ((1 / 4 : ℂ) • (U * ρ * star U)) * U

theorem corrected_branch {ι : Type*} [Fintype ι] [DecidableEq ι]
    (U ρ : Matrix ι ι ℂ) (hU : star U * U = 1) :
    correctedBranch U ρ = (1 / 4 : ℂ) • ρ := by
  rw [correctedBranch, Matrix.mul_smul, Matrix.smul_mul, ← Matrix.mul_assoc (star U) (U * ρ),
    ← Matrix.mul_assoc (star U) U, hU, one_mul, Matrix.mul_assoc, hU, mul_one]

theorem teleport_recovery (ρ : OneQubit) :
    ∑ m : Fin 4, correctedBranch (teleportCorrection m) ρ = ρ := by
  simp_rw [corrected_branch _ _ (correction_unitary _).1]
  simp [← Nat.cast_smul_eq_nsmul ℂ, smul_smul]

theorem teleport_reference_recovery {ι : Type*} [Fintype ι] [DecidableEq ι]
    (ρ : Matrix (ι × Qubit) (ι × Qubit) ℂ) :
    ∑ m : Fin 4, correctedBranch (tensor (1 : Matrix ι ι ℂ) (teleportCorrection m)) ρ = ρ := by
  have h m : star (tensor (1 : Matrix ι ι ℂ) (teleportCorrection m)) *
      tensor (1 : Matrix ι ι ℂ) (teleportCorrection m) = 1 := by
    rw [tensor_star, star_one, tensor_mul, one_mul, (correction_unitary m).1, tensor_one]
  simp_rw [corrected_branch _ _ (h _)]
  simp [← Nat.cast_smul_eq_nsmul ℂ, smul_smul]

def idlerBlock {α β : Type*} (ρ : Matrix (α × β) (α × β) ℂ) (i j : α) : Matrix β β ℂ :=
  fun a b => ρ (i, a) (j, b)

def partialTraceB_gen {α β : Type*} [Fintype β] (ρ : Matrix (α × β) (α × β) ℂ) :
    Matrix α α ℂ := fun i j => (idlerBlock ρ i j).trace

theorem idlerBlock_left {α β : Type*} [Fintype α] [Fintype β] [DecidableEq α]
    (P : Matrix β β ℂ) (ρ : Matrix (α × β) (α × β) ℂ) (i j : α) :
    idlerBlock (tensor (1 : Matrix α α ℂ) P * ρ) i j = P * idlerBlock ρ i j := by
  classical
  ext a b
  simp [idlerBlock, tensor, Matrix.mul_apply, Matrix.one_apply, Matrix.kroneckerMap_apply,
    Fintype.sum_prod_type, ite_mul]

theorem idlerBlock_right {α β : Type*} [Fintype α] [Fintype β] [DecidableEq α]
    (P : Matrix β β ℂ) (ρ : Matrix (α × β) (α × β) ℂ) (i j : α) :
    idlerBlock (ρ * tensor (1 : Matrix α α ℂ) P) i j = idlerBlock ρ i j * P := by
  classical
  ext a b
  simp [idlerBlock, tensor, Matrix.mul_apply, Matrix.one_apply, Matrix.kroneckerMap_apply,
    Fintype.sum_prod_type, ite_mul, mul_ite]

end QBDMathlib.Ch15
```

**Verification Summary:**

The Lean 4 kernel with Mathlib verifies the exact Bell-basis teleportation identity, uniform $1/4$ branch probabilities, and exact channel-level recovery on both single-qubit and reference-entangled states. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Quantum Teleportation Recovery** <Ref id="15.4.2" label="§15.4.2" />.

### 15.4.2.3 Commentary: Classical Key & Causal Traversability {#15.4.2.3}

:::info[**Causal Completion of Teleportation via the Classical Correction Record**]
:::

The receiver at $B$ cannot extract or decode the input state without the classical bits transmitted from $A$. Before those bits arrive, each possible Bell result contributes one unitary image of the unknown state to the receiver's ensemble. The four images sum to a completely mixed state. The correction label is the classical key that tells the receiver which image applies on a particular run.

A relativistic implementation sends the two bits through an ordinary causal channel. The bits identify a Pauli operation and reveal no classical description of the unknown state. Once the correction is applied, the channel also preserves correlations with a reference that the sender never measures. That is the recovery target for a spacetime comparison of traversability. The Bell resource and the causal message both need representations that reproduce this operational distinction.

---

### 15.4.3 Lemma: Pre-Communication No-Signaling Marginal {#15.4.3}

:::info[**Receiver Marginal Invariance from Nonselective Bell Averaging**]
:::

Suppose the teleportation receiver has yet to receive the classical outcome. Then the receiver's density matrix is $I/2$ for every normalized input state $\rho$.

### 15.4.3.1 Proof: Pre-Communication No-Signaling Marginal {#15.4.3.1}

:::tip[**Pauli Twirl as Projection onto the Identity Component**]
:::

**I. Outcome Average**

In each Bell branch of **Quantum Teleportation Recovery** <Ref id="15.4.2" label="§15.4.2" />, the uncorrected map multiplies the normalized receiver state by the common weight $1/4$. The marginal sum here eliminates the outcome register before any conditional correction.

Each Bell outcome has probability $1/4$ because its unnormalized receiver density matrix is one quarter of a unitary conjugate of the normalized input. Discarding the outcome gives

$$
\rho_B=\tfrac14(\rho+X\rho X+Y\rho Y+Z\rho Z).
$$

**II. Pauli Sign Cancellation**

The trace-one input has Pauli decomposition $\rho=(I+r_xX+r_yY+r_zZ)/2$. This is a basis because the four Hermitian matrices have pairwise zero Hilbert-Schmidt inner products and squared norm two. The Pauli matrices here are those in the single-qubit representations of **Clifford Generation** <Ref id="10.9.2" label="§10.9.2" />. For equal axes $PQP=Q$ by $P^2=I$, and for distinct axes $PQP=-QP^2=-Q$. The identity term is unchanged in every branch. Summing the four conjugations explicitly gives

$$
\frac14\sum_{P\in\{I,X,Y,Z\}}P\rho P
=\frac18\left(4I+(1+1-1-1)r_xX+(1-1+1-1)r_yY+(1-1-1+1)r_zZ\right)
=\frac I2 .
$$

**III. Receiver Measurement Probabilities**

The input-independent operator $I/2$ also describes the reduced receiver state when the input is correlated with a reference. For an arbitrary input operator $T$ the same Pauli sum maps it to $(\operatorname{Tr}T)I/2$, because the three traceless basis terms cancel while the coefficient of $I$ is $\operatorname{Tr}T/2$. Expanding $\rho_{FR}=\sum_{i,j}|i\rangle\langle j|_F\otimes T_{ij}$ for the reference $F$ and the original qubit $R$ gives

$$
(\mathrm{id}_F\otimes\mathcal D)(\rho_{FR})
=\sum_{i,j}|i\rangle\langle j|_F\otimes(\operatorname{Tr}T_{ij})I_B/2
=\rho_F\otimes I_B/2 ,
$$

where $\mathcal D$ is the unconditioned receiver channel. In particular for a receiver effect $E$, tracing $E(I_B/2)$ gives the probability $\operatorname{Tr}(E)/2$ independently of the preparation.

**IV. Receiver State Before Communication**

For each normalized input, forgetting the Bell outcome gives the receiver state $I/2$, with effect probability $\operatorname{Tr}(E)/2$.

Q.E.D.

### 15.4.3.2 Type-Theoretic Validation via Lean 4 and Mathlib {#15.4.3.2}

:::note[**Lean 4 Encoding of Pre-Communication No-Signaling Marginal via Exact Pauli Twirling**]
:::

Type-theoretic certification of the exact Pauli-twirl identity collapsing the uncorrected receiver state to $I/2$ and complete decoupling from any reference system established in **Pre-Communication No-Signaling Marginal** <Ref id="15.4.3" label="§15.4.3" /> proceeds via the following verification strategy:

1.  **Model:** Single-qubit and reference-entangled complex density matrices averaged uniformly over the four Pauli corrections $\{I, X, Z, ZX\}$.
2.  **Certified Claims:** The uniform Pauli twirl maps any $2 \times 2$ matrix $T$ identically to $(\operatorname{Tr}(T)/2) I$; consequently, summing the four uncorrected teleportation branches yields the maximally mixed state $I/2$ independent of the sender's input, every receiver measurement outcome has probability $\operatorname{Tr}(E)/2$, and the reference-plus-receiver state decouples completely into $\rho_R \otimes (I/2)$.
3.  **Scope Boundary:** No-signaling holds unconditionally for arbitrary input density matrices and arbitrary finite-dimensional reference systems prior to receiving the classical correction bits.

```lean
module

public import QBDMathlib.Ch15.L15_4_2_QuantumTeleportation

@[expose] public section

namespace QBDMathlib.Ch15

open QBDMathlib.Core.Matrix
open QBDMathlib.Core.QuantumGates
open Matrix
open scoped BigOperators

noncomputable def pauliTwirl (T : OneQubit) : OneQubit :=
  (1 / 4 : ℂ) • (T + pauliX * T * pauliX + pauliY * T * pauliY + pauliZ * T * pauliZ)

theorem pauli_twirl_exact (T : OneQubit) :
    pauliTwirl T = (T.trace / 2) • 1 := by
  ext i j
  simp only [pauliTwirl, Matrix.smul_apply, Matrix.add_apply, Matrix.mul_apply, Matrix.trace,
    Matrix.diag_apply, Fin.sum_univ_two, smul_eq_mul]
  fin_cases i <;> fin_cases j <;>
    norm_num [pauliX, pauliY, pauliZ, Matrix.one_apply] <;>
    ring_nf <;> simp [Complex.I_sq] <;> ring

theorem uncorrected_branches_twirl (ρ : OneQubit) :
    (∑ m : Fin 4, (1 / 4 : ℂ) • (teleportCorrection m * ρ * star (teleportCorrection m))) =
      pauliTwirl ρ := by
  have hXZ : (pauliX * pauliZ) * ρ * star (pauliX * pauliZ) = pauliY * ρ * pauliY := by
    rw [pauliX_mul_Z, star_smul, pauliY_star, Matrix.smul_mul, Matrix.smul_mul, Matrix.mul_smul,
      smul_smul]
    simp [Complex.I_mul_I]
  simp only [Fin.sum_univ_succ, Fin.sum_univ_zero, teleportCorrection, Matrix.cons_val_zero,
    Matrix.cons_val_succ, pauliI, star_one, pauliZ_star, pauliX_star, one_mul, mul_one,
    hXZ, add_zero, pauliTwirl, ← smul_add]
  congr 1
  abel

theorem receiver_marginal (ρ : OneQubit) (hρ : ρ.trace = 1) :
    pauliTwirl ρ = (1 / 2 : ℂ) • 1 := by rw [pauli_twirl_exact, hρ]

theorem receiver_effect (ρ E : OneQubit) (hρ : ρ.trace = 1) :
    (pauliTwirl ρ * E).trace = E.trace / 2 := by
  rw [receiver_marginal ρ hρ, Matrix.smul_mul, one_mul, Matrix.trace_smul, smul_eq_mul]
  ring

noncomputable def referenceTwirl {α : Type*} [Fintype α] [DecidableEq α]
    (ρ : Matrix (α × Qubit) (α × Qubit) ℂ) : Matrix (α × Qubit) (α × Qubit) ℂ :=
  let X := tensor (1 : Matrix α α ℂ) pauliX
  let Y := tensor (1 : Matrix α α ℂ) pauliY
  let Z := tensor (1 : Matrix α α ℂ) pauliZ
  (1 / 4 : ℂ) • (ρ + X * ρ * X + Y * ρ * Y + Z * ρ * Z)

theorem reference_decoupling {α : Type*} [Fintype α] [DecidableEq α]
    (ρ : Matrix (α × Qubit) (α × Qubit) ℂ) :
    referenceTwirl ρ = tensor (partialTraceB_gen ρ) ((1 / 2 : ℂ) • 1) := by
  ext ⟨i, a⟩ ⟨j, b⟩
  have h : idlerBlock (referenceTwirl ρ) i j = pauliTwirl (idlerBlock ρ i j) := by
    have left (A B : Matrix (α × Qubit) (α × Qubit) ℂ) :
        idlerBlock (A + B) i j = idlerBlock A i j + idlerBlock B i j := rfl
    have scale (A : Matrix (α × Qubit) (α × Qubit) ℂ) :
        idlerBlock ((1 / 4 : ℂ) • A) i j = (1 / 4 : ℂ) • idlerBlock A i j := rfl
    simp only [referenceTwirl, scale, left, idlerBlock_right, idlerBlock_left, pauliTwirl]
  rw [pauli_twirl_exact] at h
  have e := congrArg (fun A : OneQubit => A a b) h
  simpa [idlerBlock, partialTraceB_gen, tensor, Matrix.kroneckerMap_apply, smul_eq_mul, div_eq_mul_inv,
    mul_assoc] using e

end QBDMathlib.Ch15
```

**Verification Summary:**

The Lean 4 kernel with Mathlib certifies the exact Pauli-twirl identity, proving that before classical communication arrives the receiver's reduced state is identically $I/2$ and fully decoupled from any reference system. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Pre-Communication No-Signaling Marginal** <Ref id="15.4.3" label="§15.4.3" />.

### 15.4.3.3 Commentary: Pauli-Twirled Marginal Invariance {#15.4.3.3}

:::info[**Input Independence of Receiver Statistics from Pauli Averaging**]
:::

The four conditional outputs can be different density matrices even when the four outcomes have equal probabilities. A receiver without the outcome samples their uniform mixture. The Pauli conjugations flip the signs of the three Bloch components in pairs, so the average has zero polarization and unit trace. Every receiver measurement consequently has the same distribution for every prepared input.

Input independence extends to a state entangled with a passive reference. Expanding the input factor in the Pauli basis leaves only its identity component after averaging, so the joint receiver-reference state is a product of the reference marginal and the maximally mixed receiver state. This rules out a residual input correlation even for a joint test. Access to the Bell record changes the conditional description and permits the reversal of the Pauli frame.

---

### 15.4.4 Lemma: Mean Braid Word Translation Length {#15.4.4}

:::info[**Positive Mean Translation Slope by Markov Excursions and Cyclic Reduction**]
:::

Suppose a word of length $C$ is sampled uniformly from the freely reduced words over the six signed braid labels, and $M_C$ is its image in $\mathrm{SL}(2,\mathbb Z)$ under the two-shear representation. Then $\mathbb E L(M_C)/C\to2\lambda_1>0$, where $L(M)=2\log\rho(M)$ is translation length and $\lambda_1$ is the per-letter norm exponent.

### 15.4.4.1 Proof: Mean Braid Word Translation Length {#15.4.4.1}

:::tip[**Deterministic-Length Limit through Return-Word Comparison and Cyclic Peeling**]
:::

**I. Uniform Reduced Words and Matrix Representation**

The matrix assignment has to respect the presentation in **Braid Group Isomorphism** <Ref id="8.1.2" label="§8.1.2" />.

Let $\mathcal A=\{\sigma_1^{\pm1},\sigma_2^{\pm1},\sigma_3^{\pm1}\}$ denote the signed alphabet. The transition is $P(x,y)=\mathbf1_{y\ne x^{-1}}/5$. Each column has five nonzero entries, so the uniform initial law is stationary. The self-loop has probability $1/5$ and if a transition is forbidden some $z\notin\{x^{-1},y^{-1}\}$ supplies a two-step route. Hence the chain is aperiodic and irreducible. The probability of each admissible length-$C$ word is $(1/6)5^{-(C-1)}$.

Let $U=\left(\begin{smallmatrix}1&1\\0&1\end{smallmatrix}\right)$ and $V=\left(\begin{smallmatrix}1&0\\-1&1\end{smallmatrix}\right)$ denote the two shears. The three positive generators have images $U,V,U$, and negative generators have the corresponding inverses. The adjacent braid relation requires equality of $UVU$ and $VUV$ (**Yang-Baxter Relations** <Ref id="8.1.4" label="§8.1.4" />). The two ordered intermediate products and their extensions are

$$
UV=\begin{pmatrix}0&1\\-1&1\end{pmatrix},\quad
VU=\begin{pmatrix}1&1\\-1&0\end{pmatrix},\quad
(UV)U=(VU)V=\begin{pmatrix}0&1\\-1&0\end{pmatrix}.
$$

The first and third images are both $U$, so they commute. These are the adjacent and nonadjacent Artin relations.

**II. Excursion Moments and Positivity**

Let the initial virtual letter be $a$, and let $\tau_0=0$, $\tau_j=\inf\{n>\tau_{j-1}:X_n=a\}$, $T_j=\tau_j-\tau_{j-1}$. From any letter, the probability of hitting $a$ in at most two steps is at least $1/25$: a direct allowed transition has probability $1/5$ and a chosen two-step route has probability $1/25$. On the event $T_1>2k$, condition on the chain's current letter. The conditional probability of surviving two more steps is at most $24/25$. Thus

$$
\mathbb P(T_1>2k+2)\le (24/25)\mathbb P(T_1>2k)
\quad\Longrightarrow\quad
\mathbb P(T_1>2k)\le(24/25)^k
$$

from the base $\mathbb P(T_1>0)=1$. The strong Markov property at the $\tau_j$ gives i.i.d. excursion matrix products $Y_j$ with $\log^+\|Y_j^{\pm1}\|\le KT_j$, where $K$ is the maximum of the two log norms over the alphabet. For integer $T_1\ge1$, expand $T_1^2=\sum_{n=0}^{T_1-1}(2n+1)$. Summing this nonnegative identity under the law of $T_1$ gives the finite moment bound

$$
\mathbb E(\log^+\|Y_1^{\pm1}\|)^2
\le K^2\sum_{n\ge0}(2n+1)\mathbb P(T_1>n)
\le K^2\sum_{n\ge0}(2n+1)(24/25)^{\lfloor n/2\rfloor}<\infty .
$$

Products are in word order. The return $a\to a$ contributes $M_a$ to the support with probability $1/5$. For $b$ with the other shear direction, $a\to b\to a$ contributes $M_bM_a$ with probability $1/25$. In the generated group $(M_bM_a)M_a^{-1}=M_b$. For $U^{\pm1}$ the affine coordinate $x/y$ on $y\ne0$ changes by $\pm 1$, and for $V^{\pm1}$ the coordinate $y/x$ on $x\ne0$ changes by $\mp1$. In particular, a nonempty finite invariant set would have to consist of points on both fixed lines, which are distinct. Also $\|U^n(0,1)^{\mathsf T}\|=\sqrt{1+n^2}$, so the generated group is noncompact. The logarithmic moment estimate above gives the integrability required by Furstenberg's determinant-one positivity criterion <Cite id="A.63" label="(Furstenberg, 1963)" />.

Let $\Lambda$ denote the excursion norm exponent. The spectral-radius strong law applies to the i.i.d. invertible matrices with finite $\mathbb E(\log\max\{\|Y_1\|,\|Y_1^{-1}\|\})^2$ established above <Cite id="A.11" label="(Aoun & Sert, 2021)" />. In word order this is the right product. In the left-product formulation the transposed walk has product $Y_j^{\mathsf T}\cdots Y_1^{\mathsf T}=(Y_1\cdots Y_j)^{\mathsf T}$, which has the same spectral radius and Euclidean operator norm. Thus both $\log\rho(M_{\tau_j})/j$ and $\log\|M_{\tau_j}\|/j$ converge almost surely to $\Lambda$. The length law gives $\tau_j/j\to\mathbb E T_1\in[1,\infty)$, so dividing the former two limits by the length limit gives $\lambda_1=\Lambda/\mathbb E T_1>0$. For the norm between returns, multiplication by the unfinished block changes $\log\|M\|$ by at most $K T_{j+1}$, bounding both directions with the block and its inverse. The same tail bound at each return gives a geometrically summable series for each $\varepsilon>0$:

$$
\sum_{j\ge1}\mathbb P(T_{j+1}>\varepsilon j)
\le\sum_{j\ge1}(24/25)^{\lfloor\varepsilon j/2\rfloor}<\infty .
$$

Borel-Cantelli gives $T_{j+1}/j\to0$ almost surely by taking all rational $\varepsilon>0$. With $\tau_j\le C<\tau_{j+1}$, the two-sided product-norm bound yields

$$
\left|\frac{\log\|M_C\|}{C}-\frac{\log\|M_{\tau_j}\|}{\tau_j}\right|
\le \frac{KT_{j+1}}{C}
+\frac{\log\|M_{\tau_j}\|}{\tau_j}\frac{C-\tau_j}{C}
\le \frac{2KT_{j+1}}{C}\longrightarrow 0 .
$$

For the stationary initial law, the first hitting time $H_a$ of $a$ is finite by the same two-step tail estimate. By the strong Markov property the suffix after $H_a$ has the started-at-$a$ law, and its product differs in log norm from $M_C$ by at most $KH_a$. Dividing by $C$ gives the started-at-$a$ exponent as the almost sure stationary norm limit. This holds simultaneously for all six choices of $a$, so the exponent used for each terminal label in the next part is the same.

**III. Deterministic Lengths and Cyclic Reduction**

For a fixed terminal label $b$, let a word of length $C$ be bad when $|\log\rho(M_C)/C-\lambda_1|>\varepsilon$. A cyclically reduced word ending in $b$ can be read by the chain started at $b$: its first transition is allowed exactly because the first letter is not $b^{-1}$. The stationary word probability divided by that started-chain probability is

$$
\frac{(1/6)5^{-(C-1)}}{5^{-C}}=\frac56 .
$$

On almost every started-chain realization, only finitely many return words are bad by the return-time limit. Therefore $\mathbf1_{\{X_C=b,\ \text{bad}\}}\to0$ almost surely and the event probability tends to zero by bounded convergence. The sum over six possible terminal letters bounds the probability of a bad cyclic word under the sampler.

With at least $j$ cancellations ($2j\le C$), the final $j$ letters are fixed as the inverses of the first $j$ in reverse order. Conditional on the first $C-j$ their probability is at most $5^{-j}$. At exactly $j$ cancellations, $M_C=P M_{C-2j}P^{-1}$ and the inner word is cyclically reduced. For fixed $j$, the unconditioned inner word has the stationary length-$C-2j$ law. Writing $0\le C^{-1}\log\rho(M_C)\le K$, the difference between the two length normalizations is bounded by $2jK/C$ using $\log\rho(M_{C-2j})\le (C-2j)K$. Consequently for fixed $J$ and $2JK/C<\varepsilon/2$,

$$
\mathbb P(|C^{-1}\log\rho(M_C)-\lambda_1|>\varepsilon)
\le 5^{-J}+\sum_{j=0}^{J-1}
 \mathbb P(\text{cyclic word of length }C-2j\text{ is bad at }\varepsilon/2).
$$

First let $C\to\infty$, which removes every summand. Then let $J\to\infty$. This proves convergence in probability at deterministic lengths.

**IV. Trace and Expected Translation Length**

For $t=\operatorname{Tr}M$ the determinant-one hypothesis gives roots

$$
u_{\pm}=\frac{t\pm\sqrt{t^2-4}}{2},\qquad
\rho(M)=
\begin{cases}
1 & |t|\le2,\\
(|t|+\sqrt{t^2-4})/2 & |t|>2 .
\end{cases}
$$

For $|t|<2$ the complex conjugate roots have product one, so their moduli are one. At $|t|=2$ the repeated eigenvalue is $\pm1$. In the real hyperbolic case use a determinant-one projective change of basis taking the two eigenlines to $0,\infty$. Its action is $z\mapsto\rho(M)^2z$ or the inverse. Every curve from height $y_0$ to height $\rho(M)^2y_0$ has length at least

$$
\int\frac{\sqrt{\dot x^2+\dot y^2}}{y}\,\mathrm{d}t
\ge\left|\int\frac{\dot y}{y}\,\mathrm{d}t\right|
=\left|\ln\frac{\rho(M)^2y_0}{y_0}\right|=2\ln\rho(M).
$$

A vertical segment on the imaginary axis attains the bound. The inverse has the same displacement infimum. For $|t|<2$, write the matrix entries as $a,b,c,d$. The fixed-point equation $cz^2+(d-a)z-b=0$ has discriminant $(d-a)^2+4bc=t^2-4<0$, so $c\ne0$ and one root lies in the upper half-plane. At $|t|=2$, either the projective action is the identity or a real projective isometry sends the single eigenline to $\infty$. In the latter frame the equal diagonal entries reduce the action to $z\mapsto z+s$ for $s\in\mathbb R$. The horizontal segment from $\mathrm{i}y$ to $s+\mathrm{i}y$ has length $|s|/y\to0$. Thus $L=2\log\rho$ in all three cases.

For $Z_C=C^{-1}\log\rho(M_C)\in[0,K]$, split the expectation over $D_C=\{|Z_C-\lambda_1|>\varepsilon\}$ and its complement:

$$
\mathbb E|Z_C-\lambda_1|
=\mathbb E[|Z_C-\lambda_1|\mathbf1_{D_C^c}]
+\mathbb E[|Z_C-\lambda_1|\mathbf1_{D_C}]
\le\varepsilon+(K+\lambda_1)\mathbb P(D_C).
$$

The probability limit and then $\varepsilon\downarrow0$ prove $\mathbb E L(M_C)/C\to2\lambda_1$.

**V. Expected Translation Length**

For the specified reduced-word law and two-shear representation, $\mathbb E L(M_C)/C\to2\lambda_1$ with $\lambda_1>0$.

Q.E.D.

### 15.4.4.2 Example: Thirty Reduced Words of Length Two {#15.4.4.2}

:::tip[**A Positive Mean Translation Length with Twenty-Two Zero Contributions**]
:::

**I. Six Letters and Two Shears**

Use the two-shear representation with $\sigma_1,\sigma_3$ both represented by $A$ and $\sigma_2$ represented by $B$. Inverse letters act by inverse matrices.

$$
A=\begin{pmatrix}1&1\\0&1\end{pmatrix},
\qquad
B=\begin{pmatrix}1&0\\-1&1\end{pmatrix}.
$$

Each of the six signed letters admits five successors because only its own inverse is forbidden. Thus the uniform length-two ensemble contains thirty words (**Mean Braid Word Translation Length** <Ref id="15.4.4" label="§15.4.4" />). In particular $\sigma_1\sigma_3^{-1}$ is freely reduced even though its matrix is the identity.

**II. Counting by Trace**

There are four signed letters of type $A$ and two of type $B$. Starting with type $A$ leaves three successors of its own type. Starting with type $B$ leaves one of its own type. These $4\cdot3+2\cdot1=14$ products have trace two. For mixed products the signs decide the trace.

$$
AB=\begin{pmatrix}0&1\\-1&1\end{pmatrix},
\qquad
AB^{-1}=\begin{pmatrix}2&1\\1&1\end{pmatrix}.
$$

Reversing the order preserves the trace. Of the sixteen mixed words, eight have equal signs and trace one, and eight have opposite signs and trace three. Only the last eight have spectral radius above one.

**III. Mean Length and an Exceptional Family**

For trace three and determinant one, the larger eigenvalue is $(3+\sqrt5)/2$. Using $L(M)=2\ln\rho(M)$ gives the exact mean per letter

$$
\frac{\mathbb E L(M_2)}2=\frac8{30}\ln\frac{3+\sqrt5}{2}.
$$

At every positive length $C$, the reduced word $\sigma_1^C$ has upper triangular matrix with both eigenvalues one and translation length zero. A positive limiting mean therefore permits arbitrarily long individual words of zero length. The two-letter average alone supplies no asymptotic slope.

### 15.4.4.3 Type-Theoretic Validation via Lean 4 Core {#15.4.4.3}

:::note[**Lean 4 Encoding of Braid Shear Representation Core via SL(2, Z) Artin Relations and Non-Backtracking Graph**]
:::

Type-theoretic certification of the exact determinant-one integer shear representation of the $B_4$ Artin relations and two-step irreducibility of the six-letter non-backtracking alphabet established in **Mean Braid Word Translation Length** <Ref id="15.4.4" label="§15.4.4" /> proceeds via the following verification strategy:

1.  **Model:** Integer $2 \times 2$ matrices with exact determinant, six signed shear generators $\sigma_1^{\pm 1}, \sigma_2^{\pm 1}, \sigma_3^{\pm 1}$ over $\mathrm{SL}(2, \mathbb{Z})$, and the non-backtracking transition relation on `Fin 6`.
2.  **Certified Claims:** Determinant is multiplicative, every shear generator and every shear word has determinant $1$, inverse letters invert each other identically, the generators satisfy the $B_4$ Artin braid relations ($s_1 s_2 s_1 = s_2 s_1 s_2$, $s_1 s_3 = s_3 s_1$, $s_2 s_3 s_2 = s_3 s_2 s_3$), every letter has exactly $5$ non-backtracking successors, and every pair of letters connects in two allowed steps.
3.  **Scope Boundary:** This Core module certifies the discrete $\mathrm{SL}(2, \mathbb{Z})$ braid representation and Markov transition combinatorics; hyperbolic translation length and peeling convergence are certified in the companion Mathlib module.

```lean
module

public import QBD.Ch15.Defs

@[expose] public section

namespace QBD.Ch15

structure IntMat2 where
  a : Int
  b : Int
  c : Int
  d : Int
  deriving DecidableEq, Repr

namespace IntMat2

instance : Mul IntMat2 :=
  ⟨fun A B => ⟨A.a * B.a + A.b * B.c, A.a * B.b + A.b * B.d,
    A.c * B.a + A.d * B.c, A.c * B.b + A.d * B.d⟩⟩

instance : OfNat IntMat2 1 := ⟨⟨1, 0, 0, 1⟩⟩

def det (A : IntMat2) : Int := A.a * A.d - A.b * A.c
def trace (A : IntMat2) : Int := A.a + A.d

theorem det_mul (A B : IntMat2) : (A * B).det = A.det * B.det := by
  change (A.a * B.a + A.b * B.c) * (A.c * B.b + A.d * B.d) -
    (A.a * B.b + A.b * B.d) * (A.c * B.a + A.d * B.c) =
      (A.a * A.d - A.b * A.c) * (B.a * B.d - B.b * B.c)
  grind

end IntMat2

def s1 : IntMat2 := ⟨1, 1, 0, 1⟩
def s1Inv : IntMat2 := ⟨1, -1, 0, 1⟩
def s2 : IntMat2 := ⟨1, 0, -1, 1⟩
def s2Inv : IntMat2 := ⟨1, 0, 1, 1⟩
def s3 : IntMat2 := s1
def s3Inv : IntMat2 := s1Inv

def invLetter (x : Fin 6) : Fin 6 := if x.val % 2 = 0 then x + 1 else x - 1

def shear (x : Fin 6) : IntMat2 :=
  if x = 0 then s1 else if x = 1 then s1Inv else if x = 2 then s2
  else if x = 3 then s2Inv else if x = 4 then s3 else s3Inv

theorem shear_det : ∀ x, (shear x).det = 1 := by decide
theorem shear_inverse : ∀ x, shear x * shear (invLetter x) = 1 ∧
    shear (invLetter x) * shear x = 1 := by decide

theorem shear_artin :
    s1 * s2 * s1 = ⟨0, 1, -1, 0⟩ ∧ s2 * s1 * s2 = ⟨0, 1, -1, 0⟩ ∧
    s1 * s3 = s3 * s1 ∧ s2 * s3 * s2 = s3 * s2 * s3 := by decide

theorem shear_word_det (xs : List (Fin 6)) : (listProd (xs.map shear)).det = 1 := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    simp only [List.map_cons, listProd, IntMat2.det_mul, shear_det, ih, Int.mul_one]

def Allowed (x y : Fin 6) : Prop := y ≠ invLetter x

theorem allowed_count : ∀ x : Fin 6,
    ((List.finRange 6).filter (fun y => y != invLetter x)).length = 5 := by decide

theorem allowed_loop : ∀ x, Allowed x x := by unfold Allowed; decide

theorem allowed_two_steps : ∀ x y, ∃ z, Allowed x z ∧ Allowed z y := by unfold Allowed; decide

end QBD.Ch15
```

**Verification Summary:**

The Lean 4 Core kernel verifies exact determinant-one closure, Artin braid relations, 5-regular non-backtracking degree, and two-step irreducibility for the six-letter braid shear representation. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Mean Braid Word Translation Length** <Ref id="15.4.4" label="§15.4.4" />.

### 15.4.4.4 Type-Theoretic Validation via Lean 4 and Mathlib {#15.4.4.4}

:::note[**Lean 4 Encoding of Mean Braid Word Translation Length via Hyperbolic Trace Formula and Peeling Convergence**]
:::

Type-theoretic certification of the exact hyperbolic translation-length formula $2\operatorname{arcosh}(\max(1, |t|/2))$, exponential excursion-tail summability, and $L^1$ mean-length convergence under peeling bounds established in **Mean Braid Word Translation Length** <Ref id="15.4.4" label="§15.4.4" /> proceeds via the following verification strategy:

1.  **Model:** Real hyperbolic translation lengths derived from $\mathrm{SL}(2, \mathbb{Z})$ traces, geometric $(24/25)^n$ excursion tails, and bounded measurable random variables on a probability space.
2.  **Certified Claims:** The spectral radius is at least $1$, translation length is non-negative and equals $2\operatorname{arcosh}(\max(1, |t|/2))$ with $\cosh(\ell/2) = |t|/2$ for $|t| > 2$; two-step contraction $(24/25)$ yields summable second-moment and peeling tail series; and bounded observables obeying vanishing peeling probability tails converge in $L^1$ mean to the positive drift rate $\lambda_1 > 0$.
3.  **Scope Boundary:** Convergence of the rescaled mean length to $\lambda_1$ takes the boundedness and peeling tail-probability hypothesis as explicit probabilistic inputs; all hyperbolic geometry and $L^1$ transfer inequalities are proved directly.

```lean
module

public import QBD.Ch15.L15_4_4_BraidShearRepresentationCore
public import Mathlib.Algebra.Order.Floor.Semifield
public import Mathlib.Analysis.SpecialFunctions.Arcosh
public import Mathlib.Analysis.SpecificLimits.Normed
public import Mathlib.MeasureTheory.Integral.Bochner.Set
public import Mathlib.Tactic

@[expose] public section

namespace QBDMathlib.Ch15

open Filter MeasureTheory Set
open scoped BigOperators Topology

theorem return_tail_of_two_step (tail : ℕ → ℝ) (h₀ : tail 0 ≤ 1)
    (hstep : ∀ n, tail (n + 1) ≤ (24 / 25 : ℝ) * tail n) (n : ℕ) :
    tail n ≤ (24 / 25 : ℝ) ^ n := by
  induction n with
  | zero => simpa
  | succ n ih =>
    rw [pow_succ']
    exact (hstep n).trans (mul_le_mul_of_nonneg_left ih (by norm_num))

private theorem floor_tail_bound (a : ℝ) (n : ℕ) :
    (24 / 25 : ℝ) ^ ⌊a * n⌋₊ ≤ (24 / 25 : ℝ)⁻¹ * ((24 / 25 : ℝ) ^ a) ^ n := by
  have hfloor := Nat.lt_floor_add_one (a * n)
  rw [← Real.rpow_natCast, ← Real.rpow_natCast _ n, ← Real.rpow_mul (by norm_num : 0 ≤ (24 / 25 : ℝ)),
    ← Real.rpow_neg_one, ← Real.rpow_add (by norm_num : 0 < (24 / 25 : ℝ))]
  exact Real.rpow_le_rpow_of_exponent_ge (by norm_num) (by norm_num) (by linarith)

theorem return_second_moment_series :
    Summable (fun n : ℕ => (2 * n + 1 : ℝ) * (24 / 25 : ℝ) ^ (n / 2)) := by
  let r : ℝ := (24 / 25 : ℝ) ^ (1 / 2 : ℝ)
  have hr : ‖r‖ < 1 := by
    rw [Real.norm_eq_abs, abs_of_nonneg (by dsimp [r]; positivity)]
    exact Real.rpow_lt_one (by norm_num) (by norm_num) (by norm_num)
  have hs := ((summable_pow_mul_geometric_of_norm_lt_one 1 hr).mul_left (2 : ℝ)).add
    (summable_geometric_of_norm_lt_one hr)
  have hu : Summable (fun n : ℕ => (24 / 25 : ℝ)⁻¹ * ((2 * n + 1 : ℝ) * r ^ n)) := by
    apply Summable.mul_left
    convert hs using 1
    ext n
    simp only [pow_one]
    ring
  refine Summable.of_nonneg_of_le (fun _ => by positivity) (fun n => ?_) hu
  have he : ⌊(1 / 2 : ℝ) * n⌋₊ = n / 2 := by
    rw [show (1 / 2 : ℝ) * n = (n : ℝ) / (2 : ℕ) by norm_num; ring, Nat.floor_div_natCast]
    simp
  simpa only [he, r, mul_left_comm] using
    mul_le_mul_of_nonneg_left (floor_tail_bound (1 / 2) n) (by positivity : 0 ≤ (2 * n + 1 : ℝ))

theorem peeling_tail_series {ε : ℝ} (hε : 0 < ε) :
    Summable (fun j : ℕ => (24 / 25 : ℝ) ^ ⌊ε * j / 2⌋₊) := by
  let r : ℝ := (24 / 25 : ℝ) ^ (ε / 2)
  have hr : ‖r‖ < 1 := by
    rw [Real.norm_eq_abs, abs_of_nonneg (by dsimp [r]; positivity)]
    exact Real.rpow_lt_one (by norm_num) (by norm_num) (by positivity)
  refine Summable.of_nonneg_of_le (fun _ => by positivity) (fun j => ?_)
    ((summable_geometric_of_norm_lt_one hr).mul_left (24 / 25 : ℝ)⁻¹)
  rw [show ε * (j : ℝ) / 2 = ε / 2 * j by ring]
  exact floor_tail_bound (ε / 2) j

noncomputable def sl2SpectralRadius (t : ℝ) : ℝ :=
  if |t| ≤ 2 then 1 else (|t| + Real.sqrt (t ^ 2 - 4)) / 2

noncomputable def sl2TranslationLength (t : ℝ) : ℝ := 2 * Real.log (sl2SpectralRadius t)

theorem sl2_radius_ge_one (t : ℝ) : 1 ≤ sl2SpectralRadius t := by
  unfold sl2SpectralRadius
  split <;> linarith [Real.sqrt_nonneg (t ^ 2 - 4)]

theorem sl2_length_nonneg (t : ℝ) : 0 ≤ sl2TranslationLength t :=
  mul_nonneg (by norm_num) (Real.log_nonneg (sl2_radius_ge_one t))

theorem sl2_hyperbolic_roots {t : ℝ} (ht : 2 < |t|) :
    let u := (|t| + Real.sqrt (t ^ 2 - 4)) / 2
    let v := (|t| - Real.sqrt (t ^ 2 - 4)) / 2
    u + v = |t| ∧ u * v = 1 ∧ 1 < u ∧ v < 1 ∧ 0 < v := by
  dsimp only
  have habs : |t| ^ 2 = t ^ 2 := sq_abs _
  have hs : 0 ≤ t ^ 2 - 4 := by nlinarith [abs_nonneg t]
  have hb := Real.sq_sqrt hs
  have hpos : 1 < (|t| + Real.sqrt (t ^ 2 - 4)) / 2 := by linarith [Real.sqrt_nonneg (t ^ 2 - 4)]
  have hp : (|t| + Real.sqrt (t ^ 2 - 4)) / 2 * ((|t| - Real.sqrt (t ^ 2 - 4)) / 2) = 1 := by
    nlinarith only [habs, hb]
  have hinv : (|t| - Real.sqrt (t ^ 2 - 4)) / 2 = ((|t| + Real.sqrt (t ^ 2 - 4)) / 2)⁻¹ :=
    eq_inv_of_mul_eq_one_right hp
  exact ⟨by ring, hp, hpos, by rw [hinv]; exact inv_lt_one_of_one_lt₀ hpos,
    by rw [hinv]; positivity⟩

noncomputable def braidWordTranslationLength (word : List (Fin 6)) : ℝ :=
  sl2TranslationLength ((QBD.Ch15.listProd (word.map QBD.Ch15.shear)).trace : ℝ)

theorem braid_word_determinant_and_length (word : List (Fin 6)) :
    (QBD.Ch15.listProd (word.map QBD.Ch15.shear)).det = 1 ∧
      0 ≤ braidWordTranslationLength word :=
  ⟨QBD.Ch15.shear_word_det word, sl2_length_nonneg _⟩

theorem sl2_length_cosh {t : ℝ} (ht : 2 < |t|) :
    Real.cosh (sl2TranslationLength t / 2) = |t| / 2 := by
  let u := (|t| + Real.sqrt (t ^ 2 - 4)) / 2
  let v := (|t| - Real.sqrt (t ^ 2 - 4)) / 2
  have h := sl2_hyperbolic_roots ht
  change u + v = |t| ∧ u * v = 1 ∧ 1 < u ∧ v < 1 ∧ 0 < v at h
  have hu : 0 < u := zero_lt_one.trans h.2.2.1
  have hv : u⁻¹ = v := (eq_inv_of_mul_eq_one_right h.2.1).symm
  rw [sl2TranslationLength, sl2SpectralRadius, ite_eq_right (not_le.mpr ht)]
  change Real.cosh (2 * Real.log u / 2) = _
  rw [mul_div_cancel_left₀ _ (by norm_num : (2 : ℝ) ≠ 0),
    Real.cosh_eq, Real.exp_log hu, Real.exp_neg, Real.exp_log hu, hv, h.1]

theorem sl2_length_arcosh (t : ℝ) :
    sl2TranslationLength t = 2 * Real.arcosh (max 1 (|t| / 2)) := by
  by_cases h : |t| ≤ 2
  · rw [sl2TranslationLength, sl2SpectralRadius, ite_eq_left h, Real.log_one,
      max_eq_left (by linarith)]
    norm_num [Real.arcosh]
  · rw [max_eq_right (by linarith [lt_of_not_ge h]), ← sl2_length_cosh (lt_of_not_ge h),
      Real.arcosh_cosh (div_nonneg (sl2_length_nonneg t) (by norm_num))]
    ring

theorem peeling_probability_limit (tail : ℕ → ℝ) (p : ℕ → ℕ → ℝ)
    (h₀ : ∀ C, 0 ≤ tail C) (hp : ∀ j, Tendsto (fun C => p C j) atTop (𝓝 0))
    (h : ∀ C J, tail C ≤ (1 / 5 : ℝ) ^ J + ∑ j ∈ Finset.range J, p C j) :
    Tendsto tail atTop (𝓝 0) := by
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  have hg := tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 5) (by norm_num : (1 : ℝ) / 5 < 1)
  obtain ⟨J, hJ⟩ := ((tendsto_order.mp hg).2 _ (half_pos hε)).exists
  have sumLimit (s : Finset ℕ) : Tendsto (fun C => ∑ j ∈ s, p C j) atTop (𝓝 0) := by
    induction s using Finset.induction_on with
    | empty => simp
    | insert i s hi ih => simpa [Finset.sum_insert, hi] using (hp i).add ih
  have hs := sumLimit (Finset.range J)
  filter_upwards [(tendsto_order.mp hs).2 _ (half_pos hε)] with C hC
  rw [Real.dist_eq, sub_zero, abs_of_nonneg (h₀ C)]
  linarith [h C J]

theorem bounded_deviation_integral {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) [IsProbabilityMeasure μ] (Z : Ω → ℝ) (hZ : Measurable Z)
    {K lambda₁ ε : ℝ} (hlambda₁ : 0 ≤ lambda₁) (hε : 0 ≤ ε)
    (hb : ∀ x, 0 ≤ Z x ∧ Z x ≤ K) :
    (∫ x, |Z x - lambda₁| ∂μ) ≤ ε + (K + lambda₁) * μ.real {x | ε < |Z x - lambda₁|} := by
  let E := {x | ε < |Z x - lambda₁|}
  have habs : Measurable (fun x => |Z x - lambda₁|) := by
    simpa only [Real.norm_eq_abs, Pi.sub_apply] using (hZ.sub (measurable_const (a := lambda₁))).norm
  have hE : MeasurableSet E := measurableSet_lt measurable_const habs
  have hi : Integrable (E.indicator (fun _ => K + lambda₁)) μ := (integrable_const _).indicator hE
  have h := integral_mono_of_nonneg (μ := μ)
    (f := fun x => |Z x - lambda₁|) (g := fun x => ε + E.indicator (fun _ => K + lambda₁) x)
    (ae_of_all μ fun _ => abs_nonneg _) ((integrable_const _).add hi) (ae_of_all μ fun x => by
      change |Z x - lambda₁| ≤ ε + E.indicator (fun _ => K + lambda₁) x
      by_cases hx : x ∈ E
      · rw [Set.indicator_of_mem hx]
        have := hb x
        exact (abs_le.mpr ⟨by linarith, by linarith⟩ : |Z x - lambda₁| ≤ K + lambda₁).trans (by linarith)
      · rw [Set.indicator_of_notMem hx, add_zero]
        exact le_of_not_gt hx)
  rw [integral_add (integrable_const _) hi, integral_const, integral_indicator_const _ hE] at h
  simpa [E, smul_eq_mul, mul_comm] using h

theorem bounded_peeling_mean {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) [IsProbabilityMeasure μ] (Z : ℕ → Ω → ℝ) {K lambda₁ : ℝ}
    (hlambda₁ : 0 < lambda₁) (hZ : ∀ C, Measurable (Z C)) (hb : ∀ C x, 0 ≤ Z C x ∧ Z C x ≤ K)
    (hp : ∀ ε > 0, Tendsto (fun C => μ.real {x | ε < |Z C x - lambda₁|}) atTop (𝓝 0)) :
    Tendsto (fun C => ∫ x, 2 * Z C x ∂μ) atTop (𝓝 (2 * lambda₁)) ∧ 0 < 2 * lambda₁ := by
  refine ⟨?_, by positivity⟩
  have hI C : Integrable (Z C) μ := (integrable_const K).mono' (hZ C).aestronglyMeasurable
    (ae_of_all μ fun x => by simpa [Real.norm_eq_abs, abs_of_nonneg (hb C x).1] using (hb C x).2)
  have hmean : Tendsto (fun C => ∫ x, Z C x ∂μ) atTop (𝓝 lambda₁) := by
    apply Metric.tendsto_nhds.mpr
    intro ε hε
    have hh : Tendsto (fun C => (K + lambda₁) * μ.real {x | ε / 2 < |Z C x - lambda₁|})
        atTop (𝓝 0) := by simpa using (hp (ε / 2) (half_pos hε)).const_mul (K + lambda₁)
    filter_upwards [(tendsto_order.mp hh).2 _ (half_pos hε)] with C hC
    rw [Real.dist_eq]
    have hl : |(∫ x, Z C x ∂μ) - lambda₁| ≤ ∫ x, |Z C x - lambda₁| ∂μ := by
      simpa [Real.norm_eq_abs, integral_sub (hI C) (integrable_const lambda₁)] using
        (norm_integral_le_integral_norm (fun x => Z C x - lambda₁) (μ := μ))
    have hbound := bounded_deviation_integral μ (Z C) (hZ C) hlambda₁.le (half_pos hε).le (hb C)
    linarith
  simpa only [integral_const_mul] using hmean.const_mul 2

theorem bounded_peeling_mean_from_tail {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) [IsProbabilityMeasure μ] (Z : ℕ → Ω → ℝ) {K lambda₁ : ℝ}
    (hlambda₁ : 0 < lambda₁) (hZ : ∀ C, Measurable (Z C))
    (hb : ∀ C x, 0 ≤ Z C x ∧ Z C x ≤ K) (p : ℝ → ℕ → ℕ → ℝ)
    (hp : ∀ ε > 0, ∀ j, Tendsto (fun C => p ε C j) atTop (𝓝 0))
    (h : ∀ ε > 0, ∀ C J,
      μ.real {x | ε < |Z C x - lambda₁|} ≤ (1 / 5 : ℝ) ^ J + ∑ j ∈ Finset.range J, p ε C j) :
    Tendsto (fun C => ∫ x, 2 * Z C x ∂μ) atTop (𝓝 (2 * lambda₁)) ∧ 0 < 2 * lambda₁ := by
  apply bounded_peeling_mean μ Z hlambda₁ hZ hb
  intro ε hε
  exact peeling_probability_limit _ (p ε) (fun _ => measureReal_nonneg) (hp ε hε) (h ε hε)

end QBDMathlib.Ch15
```

**Verification Summary:**

The Lean 4 kernel with Mathlib certifies the exact $\operatorname{arcosh}$ hyperbolic translation-length formula, summable excursion tails, and $L^1$ convergence of rescaled braid translation length to its positive asymptotic drift. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Mean Braid Word Translation Length** <Ref id="15.4.4" label="§15.4.4" />.

### 15.4.4.5 Commentary: Markov Excursions vs Circuit Complexity {#15.4.4.5}

:::info[**Interpretation of Represented Braid Growth via Markov Returns and Conjugation**]
:::

Return blocks are convenient because the letter at each block boundary is fixed. The next block then has the same law and is independent of the past. A one-step return carries a shear. A two-step return through a label of the other direction supplies a second shear after taking a quotient in the generated group. Distinct fixed lines prevent the excursion law from preserving a finite projective orbit.

At deterministic length the sampled word can include conjugating letters at its two ends. Peeling inverse outer pairs preserves the eigenvalues of the represented matrix, and the geometric tail bounds how many such pairs a long sample typically permits. The positive slope measures translation in the chosen representation. It cannot recover arbitrary word or circuit complexity since the first and third braid generators have the same image and some sampled products are invisible to this observable.

---

### 15.4.5 Proof: Teleportation and Braid Translation Length {#15.4.5}

:::tip[**Assembly of Receiver and Braid Limits from Channel and Spectral Estimates**]
:::

**I. Exact Recovery with the Outcome Record**

By **Quantum Teleportation Recovery** <Ref id="15.4.2" label="§15.4.2" />, the corrected channel sums over four classical outcomes with the inverse operation applied to each receiver state:

$$
\mathcal T(\rho)=\sum_m U_m^\dagger(\tfrac14U_m\rho U_m^\dagger)U_m
=\sum_m\tfrac14\rho=\rho .
$$

**II. Statistics Before Reception**

Discarding the label produces the Pauli average from **Pre-Communication No-Signaling Marginal** <Ref id="15.4.3" label="§15.4.3" />. For each receiver effect $E$, the discarded-label probability is $\operatorname{Tr}[(I/2)E]=\operatorname{Tr}E/2$ for every normalized input.

**III. Separate Translation-Length Limit**

By the Markov excursion and deterministic-length comparison of **Mean Braid Word Translation Length** <Ref id="15.4.4" label="§15.4.4" />, there is convergence in probability of $C^{-1}\log\rho(M_C)$ to $\lambda_1>0$. The $L^1$ estimate in that proof permits taking expectations, so the length identity gives

$$
\lim_{C\to\infty}\frac{\mathbb E L(M_C)}{C}
=2\lim_{C\to\infty}\mathbb E\frac{\log\rho(M_C)}{C}=2\lambda_1>0.
$$

**IV. Recovery and Word-Limit Conclusions**

The corrected channel has unit fidelity and its pre-message receiver marginal is universal. Independently, the specified word ensemble has limiting mean translation length per letter $2\lambda_1>0$.

Q.E.D.

### 15.4.5.1 Example: Teleportation with One Outcome Bit Missing {#15.4.5.1}

:::tip[**One Correction Restores the Populations while the Other Restores Coherence**]
:::

**I. A Qubit with Unequal Populations**

Take $|\psi\rangle=(3|0\rangle+4i|1\rangle)/5$ and share $|\Phi^+\rangle=(|00\rangle+|11\rangle)/\sqrt2$. Label the four equally likely Bell outcomes by $(a,b)$ so that the receiver branch is $X^a Z^b|\psi\rangle$ up to a common phase. The input density matrix is

$$
\rho=\frac1{25}\begin{pmatrix}9&-12i\\12i&16\end{pmatrix}.
$$

The two populations distinguish an uncorrected swap, and the imaginary off-diagonal entries distinguish an uncorrected phase flip.

**II. Before and after the First Bit**

Before either bit arrives, averaging the two phase choices cancels the off-diagonal entries. Averaging the two swap choices then makes both diagonal entries equal (**Pre-Communication No-Signaling Marginal** <Ref id="15.4.3" label="§15.4.3" />).

$$
\rho_{\varnothing}=\tfrac14(\rho+Z\rho Z+X\rho X+XZ\rho ZX)=I/2.
$$

Suppose only $a$ arrives. Applying $X^a$ undoes the swap, while the unknown bit $b$ still leaves an equal mixture of the two phase choices.

$$
\rho_a=\tfrac12(\rho+Z\rho Z)=\tfrac1{25}\operatorname{diag}(9,16).
$$

The computational probabilities now agree with the input exactly. The overlap with the intended pure state is only $\langle\psi|\rho_a|\psi\rangle=(9^2+16^2)/25^2=337/625$.

**III. Completing the Correction**

When $b$ arrives, the receiver applies $Z^b$ to the corresponding stored qubit. On every branch $Z^bX^aX^aZ^b=I$, so the overlap returns to one (**Quantum Teleportation Recovery** <Ref id="15.4.2" label="§15.4.2" />).

For the basis input $|1\rangle$ alone, the unknown phase contributes only a scalar sign after the swap correction. That restricted input passes a one-bit recovery test. The superposition exposes the missing coherence.

### 15.4.5.2 Calculation: Braid Word Translation Length {#15.4.5.2}

:::note[**Estimation of the Mean Translation Length via Sampling Integer Braid Products**]
:::

Verification of the sampled matrix translation lengths in **Teleportation and Braid Translation Length** <Ref id="15.4.5" label="§15.4.5" /> is based on the following protocols:

1.  **Generator Relations:** The two integer shears and their inverses define six signed braid labels. The Artin relations and determinant-one property are verified before sampling.
2.  **Reduced-Word Sampling:** Five hundred words are drawn at each of the lengths $0,5,10,20,50,100$ with seed 42. Each step excludes the inverse of the preceding label.
3.  **Matrix Translation:** Ordered multiplication retains exact integer entries and determinant one. The clipped trace formula gives the length of each product; the run reports its sample mean and mean per letter.

```python
import numpy as np

def sample_braid_translation_lengths():
    """§15.4.5.2: Measure translation lengths of sampled freely reduced braid words."""
    print("Braid Word Translation Length (Section 15.4.5.2)")
    print("=" * 80)

    # Use the two-shear representation B_4 -> B_3 -> SL(2, Z).
    sigma_1 = np.array([[1.0, 1.0], [0.0, 1.0]], dtype=complex)
    sigma_1_inv = np.array([[1.0, -1.0], [0.0, 1.0]], dtype=complex)

    sigma_2 = np.array([[1.0, 0.0], [-1.0, 1.0]], dtype=complex)
    sigma_2_inv = np.array([[1.0, 0.0], [1.0, 1.0]], dtype=complex)

    sigma_3 = sigma_1.copy()
    sigma_3_inv = sigma_1_inv.copy()

    generators = [sigma_1, sigma_1_inv, sigma_2, sigma_2_inv, sigma_3, sigma_3_inv]
    inv_map = {0: 1, 1: 0, 2: 3, 3: 2, 4: 5, 5: 4}
    assert all(np.isclose(np.linalg.det(g), 1.0) for g in generators)
    assert np.allclose(sigma_1 @ sigma_2 @ sigma_1, sigma_2 @ sigma_1 @ sigma_2)
    assert np.allclose(sigma_1 @ sigma_3, sigma_3 @ sigma_1)
    assert np.allclose(sigma_2 @ sigma_3 @ sigma_2, sigma_3 @ sigma_2 @ sigma_3)

    word_lengths = [0, 5, 10, 20, 50, 100]
    n_trials = 500
    lengths = []

    print(f"{'Sampled Word Length (C)':<22} | {'Matrix Trace |Tr M|':<22} | {'Mean Translation Length':<24} | {'Mean Length / C'}")
    print("-" * 90)

    rng = np.random.default_rng(42)

    for C in word_lengths:
        trial_traces = []
        trial_lengths = []
        for _ in range(n_trials):
            # Exact Python int 2x2 multiplication preserves det(M) = 1 without float drift
            a, b, c_m, d = 1, 0, 0, 1
            prev = None
            for _ in range(C):
                choices = [i for i in range(len(generators)) if prev is None or i != inv_map[prev]]
                idx = int(rng.choice(choices))
                prev = idx
                g = generators[idx]
                ga, gb, gc, gd = int(g[0, 0].real), int(g[0, 1].real), int(g[1, 0].real), int(g[1, 1].real)
                a, b, c_m, d = a * ga + b * gc, a * gb + b * gd, c_m * ga + d * gc, c_m * gb + d * gd
            assert a * d - b * c_m == 1
            tr_i = float(abs(a + d))
            trial_traces.append(tr_i)
            trial_lengths.append(2.0 * np.arccosh(max(1.0, tr_i / 2.0)))

        tr_val = float(np.mean(trial_traces))
        mean_length = float(np.mean(trial_lengths))
        lengths.append(mean_length)

        mean_per_letter = (mean_length - 0.0) / C if C > 0 else 0.0

        print(f"{C:<22} | {tr_val:<22.4f} | {mean_length:<24.4f} | {mean_per_letter:.4f}")

    assert all(lengths[i] > lengths[i - 1] for i in range(1, len(lengths)))
    print("-" * 90)
    print("checks:")
    print("1. Braid Group Artin Representation    : pass (determinant and Artin relations checked)")
    print("2. Translation Length                : computed with clipped trace formula")
    print("3. Sampled Mean Lengths               : pass (increasing on listed lengths)")
    print("=" * 80)

if __name__ == "__main__":
    sample_braid_translation_lengths()
```

**Simulation Results:**

```text
Braid Word Translation Length (Section 15.4.5.2)
================================================================================
Sampled Word Length (C) | Matrix Trace |Tr M|    | Mean Translation Length  | Mean Length / C
------------------------------------------------------------------------------------------
0                      | 2.0000                 | 0.0000                   | 0.0000
5                      | 2.6080                 | 1.0582                   | 0.2116
10                     | 7.7000                 | 2.7406                   | 0.2741
20                     | 61.1180                | 5.5421                   | 0.2771
50                     | 37236.6480             | 13.8905                  | 0.2778
100                    | 376102044.1400         | 27.2973                  | 0.2730
------------------------------------------------------------------------------------------
checks:
1. Braid Group Artin Representation    : pass (determinant and Artin relations checked)
2. Translation Length                : computed with clipped trace formula
3. Sampled Mean Lengths               : pass (increasing on listed lengths)
================================================================================
```

**Conclusion:**
The calculation uses the reduced-word law and trace-based length of **Mean Braid Word Translation Length** <Ref id="15.4.4.1" label="§15.4.4.1" />. The mean length increases over the tested sizes, reaching 13.8905 at word length 50 and 27.2973 at length 100. The corresponding per-letter means are 0.2778 and 0.2730. The observed growth corroborates the proof's positive mean slope on the sampled length range.

### 15.4.5.3 Type-Theoretic Validation via Lean 4 and Mathlib {#15.4.5.3}

:::note[**Lean 4 Encoding of Teleportation and Braid Translation Length via Unified Channel and Drift Synthesis**]
:::

Type-theoretic certification of the joint certification of exact reference-entangled teleportation recovery, pre-communication Pauli-twirl decoupling, and asymptotic mean hyperbolic braid translation length established in **Teleportation and Braid Translation Length** <Ref id="15.4.1" label="§15.4.1" /> proceeds via the following verification strategy:

1.  **Model:** The combined teleportation-channel, Pauli-twirl, and peeling-drift assembly over finite-dimensional reference systems and probability spaces of reduced braid words.
2.  **Certified Claims:** Simultaneously, outcome-conditioned Pauli corrections recover any reference-entangled density matrix $\rho$ identically, summing uncorrected branches decouples the receiver completely into $\rho_R \otimes (I/2)$, and bounded rescaled braid translation lengths obeying peeling tail bounds converge in mean to $\lambda_1 > 0$.
3.  **Scope Boundary:** The teleportation and no-signaling conclusions hold unconditionally on finite-dimensional Hilbert spaces, while mean braid-length convergence uses the stated bounded peeling-tail premises.

```lean
module

public import QBDMathlib.Ch15.L15_4_3_NoSignalingMarginal
public import QBDMathlib.Ch15.L15_4_4_BraidTranslationLength

@[expose] public section

namespace QBDMathlib.Ch15

open QBDMathlib.Core.Matrix
open MeasureTheory Filter
open scoped BigOperators Topology

theorem teleportation_and_braid_length {F Ω : Type*} [Fintype F] [DecidableEq F]
    [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ]
    (ρ : Matrix (F × Qubit) (F × Qubit) ℂ) (Z : ℕ → Ω → ℝ) {K lambda₁ : ℝ}
    (hlambda₁ : 0 < lambda₁) (hZ : ∀ C, Measurable (Z C)) (hb : ∀ C x, 0 ≤ Z C x ∧ Z C x ≤ K)
    (hp : ∀ ε > 0, Tendsto (fun C => μ.real {x | ε < |Z C x - lambda₁|}) atTop (𝓝 0)) :
    (∑ m : Fin 4, correctedBranch (tensor (1 : Matrix F F ℂ) (teleportCorrection m)) ρ) = ρ ∧
      referenceTwirl ρ = tensor (partialTraceB_gen ρ) ((1 / 2 : ℂ) • 1) ∧
      Tendsto (fun C => ∫ x, 2 * Z C x ∂μ) atTop (𝓝 (2 * lambda₁)) ∧ 0 < 2 * lambda₁ :=
  ⟨teleport_reference_recovery ρ, reference_decoupling ρ, bounded_peeling_mean μ Z hlambda₁ hZ hb hp⟩

end QBDMathlib.Ch15
```

**Verification Summary:**

The Lean 4 kernel with Mathlib unifies exact quantum teleportation recovery, pre-communication no-signaling decoupling, and linear mean hyperbolic braid-length growth into a single machine-checked certificate. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Teleportation and Braid Translation Length** <Ref id="15.4.1" label="§15.4.1" />.

---

### 15.4.Z Implications and Synthesis {#15.4.Z}

:::note[**Causal Traversability and Braid Geometry**]
:::

The operational and geometric branches of **Teleportation and Braid Translation Length** <Ref id="15.4.1" label="§15.4.1" /> lock into place with exact quantitative clarity. Expanding the three-qubit input in the Bell basis inside **Quantum Teleportation Recovery** <Ref id="15.4.2" label="§15.4.2" /> splits the state into four equiprobable branches, each holding a Pauli-rotated copy of the unknown qubit and its entanglement with any passive reference; conditional Pauli correction triggered by Alice's two classical bits restores the full joint state with unit fidelity. Before those classical bits arrive, **Pre-Communication No-Signaling Marginal** <Ref id="15.4.3" label="§15.4.3" /> averages over all four branches via the Pauli twirl, leaving Bob's unconditioned density matrix identically equal to $I/2$. Independently, **Mean Braid Word Translation Length** <Ref id="15.4.4" label="§15.4.4" /> and its Monte Carlo benchmark prove that freely reduced words in the two-shear $\mathrm{SL}(2,\mathbb{Z})$ representation grow linearly in expected hyperbolic translation length at a strictly positive Furstenberg slope $2\lambda_1 > 0$.

This separation dismantles two perennial confusions at once. First, an EPR throat is operationally traversable for quantum states only in lockstep with a subluminal classical key: entanglement transfers the quantum correlations, while the two-bit message unlocks the specific Pauli frame, preserving relativistic no-signaling to the letter. Second, the hyperbolic translation length of reduced braid words is a clean ergodic invariant of the matrix representation itself, where Markov excursion peeling controls cyclic cancellations and keeps the asymptotic slope strictly positive even though individual short or elliptic words remain possible.

Teleportation sharpens the fundamental boundary between what a local observer can read alone and what emerges only after comparing classical records. In the final section of this chapter, we carry that exact operational distinction from space into time, resolving the delayed-choice quantum eraser without invoking backward-in-time causation.

---

## 15.5 Quantum Eraser (Temporal Non-Locality) {#15.5}

Spatial entanglement is only half of the quantum puzzle: in the **Delayed-Choice Quantum Eraser**, a measurement choice made *after* a signal particle has already hit its screen appears to decide retroactively whether that particle behaved like a wave or a bullet in the past. Popular accounts often dramatize this as backward-in-time causation, threatening both the directed acyclicity of the causal graph and the thermodynamic arrow of time. Yet look closely at what the two experimenters actually record: the late idler measurement never alters a single dot already printed on the signal screen; it only determines how those dots are sorted into coincidence subsets after the fact.

Attempting to model the eraser with classical mixtures of exclusive paths crashes immediately, because replacing coherent amplitudes with intermediate dephased probabilities throws away the off-diagonal interference cross terms that make the experiment work in the first place. Conversely, mistaking a post-selected coincidence fringe for a physical change in the earlier signal state invites retrocausality where none exists. The entire paradox dissolves once we track both halves of the bookkeeping simultaneously: coherent joint histories preserve phase until the final joint effect is evaluated, while summing over all outcomes of any late idler measurement leaves the earlier signal distribution untouched.

We formalize this resolution by defining the **History Ensemble** as a boundary-conditioned set of coherent unitary graph histories. We first isolate the exact off-diagonal projector interference term separating coherent evolution from intermediate path dephasing, then prove that normalized outcome projection produces a unique idempotent fixed point for each terminal idler record. Evaluating the balanced conjugate idler basis reveals two equal-weight signal sub-ensembles carrying opposite, unit-visibility interference fringes whose sum cancels to a completely flat marginal, proving exact no-signaling and dissolving temporal retrocausality without sacrificing a shred of quantum interference.

---

### 15.5.1 Definition: History Ensemble {#15.5.1}

:::tip[**History Ensemble ($\mathcal E$) as the Outcome-Selected Trajectory Set of a Bipartite Unitary History**]
:::

A **History Ensemble** is the subset of admissible unitary histories from a specified joint input that have positive probability for a specified terminal outcome. Let $\rho_{\mathrm{in}}$ denote a density operator on the signal-idler Hilbert space $\mathcal H_A\otimes\mathcal H_B$. The trajectory space $\Gamma_{\mathcal R}$ consists of sequences of graph states $(G_0,\ldots,G_N)$ with their individual rewrites recorded. Each history $\gamma$ starts at the fixed graph $G_0$, and its $j$th rewrite is admitted by $\mathcal R$ and represented by a unitary $U_{\gamma,j}$ on the joint space.

$$
U_\gamma=U_{\gamma,N}\cdots U_{\gamma,1},\qquad
\rho_{AB}^{\gamma}=U_\gamma\rho_{\mathrm{in}}U_\gamma^\dagger,\qquad
Q_m=I_A\otimes P_m,\qquad \sum_m P_m=I_B .
$$

The terminal measurement consists of orthogonal idler projections $P_m$. For outcome $m$, the selected set has the definition

$$
\mathcal E_m(\rho_{\mathrm{in}},\{P_j\})
=\{\gamma\in\Gamma_{\mathcal R}:\operatorname{Tr}(Q_m\rho_{AB}^{\gamma})>0\}.
$$

For a joint state $\rho_{AB}$ at the measurement boundary, the normalized outcome and unconditioned signal states are

$$
p_m=\operatorname{Tr}(Q_m\rho_{AB}),\qquad
\rho_{AB\mid m}=\frac{Q_m\rho_{AB}Q_m}{p_m}\quad(p_m>0),
\qquad
\rho_A=\operatorname{Tr}_B\rho_{AB}.
$$

The excerpts give the terminal state update and signal marginal. The set of admitted rewritten histories selected by positive outcome probability has no corresponding Lean definition.

**Lean 4 (`QBDMathlib.Ch15.L15_5_4_BoundaryConditionedFixedPoint`):**
```lean
noncomputable def condMap {α : Type*} [Fintype α] (Q σ : Matrix α α ℂ) : Matrix α α ℂ :=
  ((Q * σ).trace)⁻¹ • (Q * σ * Q)

def idlerProjector (P : OneQubit) : TwoQubit := tensor (1 : OneQubit) P
```

**Lean 4 (`QBDMathlib.Ch15.Defs`):**
```lean
def partialTraceB (ρ : TwoQubit) : OneQubit := fun i j => ∑ b, ρ (i, b) (j, b)
```

### 15.5.1.1 Commentary: Block Universe View {#15.5.1.1}

:::info[**Conditional Reading of History Ensembles via Coherent Evolution and Joint Detection**]
:::

The outcome selection in **History Ensemble** <Ref id="15.5.1" label="§15.5.1" /> conditions a joint prediction on the initial preparation and a final measurement record. Consider an interferometer with two coherent alternatives. If both reach the same detector, their relative phase can alter the click probability. Inserting a path measurement and discarding its record removes those interference terms. The altered count reflects a different intermediate physical operation, even when the preparation and the final detector are the same.

In a delayed-choice experiment the signal detector registers hits before the idler measurement record is available. Matching the two records can sort the signal hits into subsets with different interference patterns. The choice of idler basis changes that sorting. Counting every signal hit gives the same unconditional distribution, because summing over the complete idler outcomes removes the conditioning. The terminal record determines which joint probabilities enter the comparison, while the earlier signal record is already fixed.

---

### 15.5.2 Theorem: Conditional State Preparation & No-Signaling {#15.5.2}

:::info[**Conditional Preparation and Unchanged Signal Statistics via Projective Measurement**]
:::

Suppose a specified joint input $\rho_{AB}$ admits a local complete projective measurement $\{P_m\}$ on $B$. Then each positive-probability conditional joint state is a fixed point of its conditioning map, and forgetting the outcome preserves $\rho_A=\operatorname{Tr}_B\rho_{AB}$.

### 15.5.2.1 Commentary: Argument Outline {#15.5.2.1}

:::tip[**Structure of the Conditional State Preparation & No-Signaling Argument via Coherent Interference Obstruction, Boundary-Conditioned Projection, and Sub-Ensemble Correlation Sorting**]
:::

The proof proceeds by construction, isolating the off-diagonal interference obstruction against intermediate path dephasing, establishing idempotent boundary-conditioned projection, and demonstrating exact fringe cancellation in the nonselective signal marginal.

```text
• 15.5.2 Theorem Conditional State Preparation & No-Signaling  [by construction]
│
├── 15.5.3 Lemma: Interference Obstruction to Dephased Histories
│   ├── 15.5.3.1 Proof: Interference Obstruction to Dephased Histories
│   ├── 15.5.3.2 Validation: Lean 4 and Mathlib
│   └── 15.5.3.4 Commentary: Past is Not Fixed
│
├── 15.5.4 Lemma: Boundary-Conditioned Joint Fixed Point
│   ├── 15.5.4.1 Proof: Boundary-Conditioned Joint Fixed Point
│   ├── 15.5.4.2 Validation: Lean 4 and Mathlib
│   └── 15.5.4.3 Commentary: Puzzle of the Block
│
├── 15.5.5 Lemma: Sub-Ensemble Correlation Sorting
│   ├── 15.5.5.1 Proof: Sub-Ensemble Correlation Sorting
│   ├── 15.5.5.2 Validation: Lean 4 and Mathlib
│   └── 15.5.5.3 Commentary: Correlation Sorting Significance
│
└── 15.5.6 Proof: Conditional State Preparation & No-Signaling
    ├── 15.5.6.1 Example: Unequal Idler Weights at a Balanced Detector
    └── 15.5.6.2 Validation: Lean 4 and Mathlib
```

---

### 15.5.3 Lemma: Interference Obstruction to Dephased Histories {#15.5.3}

:::info[**Detection of History Interference via a Coherent Joint Effect**]
:::

Suppose the real interference cross term for a specified final outcome is nonzero. Then its coherent probability differs from its probability after intermediate path dephasing.

### 15.5.3.1 Proof: Interference Obstruction to Dephased Histories {#15.5.3.1}

:::tip[**Formal Verification of Historical Interference via Projector Algebra**]
:::

**I. Coherent and Dephased Probabilities**

In the **History Ensemble** <Ref id="15.5.1" label="§15.5.1" />, the intermediate alternatives are represented by complete orthogonal path projectors. Their off-diagonal blocks enter a final effect evaluated on the coherent input.

Let $P_j$ denote the complete intermediate path projectors, $U$ the later propagation and $M_m$ the final effect. For histories represented by a unitary update product $U=u_n\cdots u_1$, the adjoint is the reverse-order product $U^\dagger=u_1^\dagger\cdots u_n^\dagger$, as in the conjugation calculation of **Stabilizer Commutation & Conservation** <Ref id="15.1.4" label="§15.1.4" />. The amplitude and its conjugate therefore use the same ordered propagation and its adjoint. Inserting $I=\sum_jP_j$ on the two sides of $\rho$ gives a double sum. For the resulting coefficients $q_{jk}=\operatorname{Tr}(M_m UP_j\rho P_k U^\dagger)$, the terms are

$$
p_m=\operatorname{Tr}\!\left(M_m U\left(\sum_jP_j\right)\rho\left(\sum_kP_k\right)U^\dagger\right)
=\sum_{j,k}q_{jk},\qquad p_m^{\text{dephased}}=\sum_j q_{jj}.
$$

The conjugate of $q_{jk}$ is $\operatorname{Tr}(UP_k\rho P_jU^\dagger M_m)=q_{kj}$ using adjoints and cyclicity. Subtracting the diagonal terms therefore gives

$$
p_m-p_m^{\text{dephased}}=
2\operatorname{Re}\sum_{j<k}\operatorname{Tr}(M_m UP_j\rho P_kU^\dagger).
$$

**II. Joint Outcome in the Two-Path State**

Let the path basis be $\{|A\rangle,|B\rangle\}$ and the orthonormal idler basis be $\{|d_A\rangle,|d_B\rangle\}$. Set $P_s=|s\rangle\langle s|\otimes I$ and $U=I$. For $\lvert\Psi_\varphi\rangle=(|A,d_A\rangle+e^{\mathrm{i}\varphi}|B,d_B\rangle)/\sqrt2$, the dephased state is

$$
\sum_{s\in\{A,B\}}P_s|\Psi_\varphi\rangle\langle\Psi_\varphi|P_s
=\tfrac12|A,d_A\rangle\langle A,d_A|+\tfrac12|B,d_B\rangle\langle B,d_B|,
$$

since $P_s|t,d_t\rangle=\delta_{st}|t,d_t\rangle$. In each basis the plus vector is the normalized sum of its two vectors. The joint effect $|+,+\rangle\langle+,+|$ overlaps each product basis vector appearing in $|\Psi_\varphi\rangle$ by $\langle+|s\rangle\langle+|d_s\rangle=(1/\sqrt2)^2=1/2$. Thus the two amplitudes are $a=1/(2\sqrt2)$ and $b=e^{\mathrm{i}\varphi}/(2\sqrt2)$, giving

$$
\begin{aligned}
p_m &=|a+b|^2=|a|^2+|b|^2+2\operatorname{Re}(a\overline b)
=\tfrac18+\tfrac18+\tfrac14\cos\varphi,\\
p_m^{\text{dephased}}&=|a|^2+|b|^2=\tfrac18+\tfrac18=\tfrac14 .
\end{aligned}
$$

**III. Phase Dependence of the Interference Term**

The difference is $\cos\varphi/4$, giving coherent probability $1/2$ at $\varphi=0$ and coincidence with the dephased probability at $\varphi=\pi/2$. For the signal marginal, $\operatorname{Tr}_i(|s,d_s\rangle\langle t,d_t|)=\delta_{st}|s\rangle\langle t|$, so both states have the same signal marginal $\frac12(|A\rangle\langle A|+|B\rangle\langle B|)$ at every $\varphi$.

**IV. Difference from Dephasing**

A nonzero real off-diagonal sum for the selected effect forces distinct coherent and intermediately dephased probabilities.

Q.E.D.

### 15.5.3.2 Type-Theoretic Validation via Lean 4 and Mathlib {#15.5.3.2}

:::note[**Lean 4 Encoding of Interference Obstruction to Dephased Histories via Off-Diagonal History Expansion**]
:::

Type-theoretic certification of the exact decomposition of quantum history probabilities into diagonal dephased terms plus off-diagonal interference and the explicit $\frac{1}{4}\cos\phi$ two-path obstruction established in **Interference Obstruction to Dephased Histories** <Ref id="15.5.3" label="§15.5.3" /> proceeds via the following verification strategy:

1.  **Model:** Finite-dimensional Hermitian measurements, complete projector resolutions $\sum_j P_j = I$, unitary evolutions $U$, and a two-path coherent-versus-dephased entangled state $|\psi(\phi)\rangle$.
2.  **Certified Claims:** Any measurement expectation decomposes into diagonal history terms plus off-diagonal Hermitian-conjugate pairs; on the two-path state $|\psi(\phi)\rangle$, coherent and dephased states share identical maximally mixed signal marginals $I/2$, yet the coherent joint probability $(1 + \cos\phi)/4$ differs from the dephased probability $1/4$ by exactly $(\cos\phi)/4$ (giving $1/2$ versus $1/4$ at $\phi = 0$).
3.  **Scope Boundary:** The obstruction proves algebraically that intermediate path dephasing fails to reproduce coherent joint probabilities whenever $\cos\phi \neq 0$, even though local marginals coincide.

```lean
module

public import QBDMathlib.Ch15.L15_4_2_QuantumTeleportation
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex

@[expose] public section

namespace QBDMathlib.Ch15

open QBDMathlib.Core.QuantumGates
open Matrix
open scoped BigOperators

def historyTerm {α : Type*} [Fintype α] {m : ℕ}
    (M U ρ : Matrix α α ℂ) (P : Fin m → Matrix α α ℂ) (j k : Fin m) : ℂ :=
  (M * U * P j * ρ * P k * star U).trace

theorem history_conj {α : Type*} [Fintype α] {m : ℕ}
    (M U ρ : Matrix α α ℂ) (P : Fin m → Matrix α α ℂ)
    (hM : star M = M) (hρ : star ρ = ρ) (hP : ∀ j, star (P j) = P j) (j k : Fin m) :
    historyTerm M U ρ P k j = star (historyTerm M U ρ P j k) := by
  unfold historyTerm
  rw [← Matrix.trace_conjTranspose, ← Matrix.star_eq_conjTranspose]
  simp only [star_mul, hM, hρ, hP, star_star]
  calc
    _ = (M * (U * P k * ρ * P j * star U)).trace := by simp only [Matrix.mul_assoc]
    _ = ((U * P k * ρ * P j * star U) * M).trace := Matrix.trace_mul_comm _ _
    _ = _ := by simp only [Matrix.mul_assoc]

theorem history_sum {α : Type*} [Fintype α] [DecidableEq α] {m : ℕ}
    (M U ρ : Matrix α α ℂ) (P : Fin m → Matrix α α ℂ) (hc : ∑ j, P j = 1) :
    (M * U * ρ * star U).trace = ∑ j, ∑ k, historyTerm M U ρ P j k := by
  calc
    _ = (M * U * (∑ j, P j) * ρ * (∑ k, P k) * star U).trace := by rw [hc, mul_one, mul_one]
    _ = _ := by
      simp only [Matrix.mul_sum, Matrix.sum_mul, Matrix.trace_sum, historyTerm]
      exact Finset.sum_comm

theorem interference_off_diagonal {α : Type*} [Fintype α] [DecidableEq α] {m : ℕ}
    (M U ρ : Matrix α α ℂ) (P : Fin m → Matrix α α ℂ)
    (hM : star M = M) (hρ : star ρ = ρ) (hP : ∀ j, star (P j) = P j) (hc : ∑ j, P j = 1) :
    (M * U * ρ * star U).trace - ∑ j, historyTerm M U ρ P j j =
      ∑ j, ∑ k, if j < k then (2 : ℂ) * ((historyTerm M U ρ P j k).re : ℂ) else 0 := by
  let q := historyTerm M U ρ P
  have split (j k : Fin m) :
      q j k = (if k = j then q j k else 0) +
        (if j < k then q j k else 0) + (if k < j then q j k else 0) := by
    rcases lt_trichotomy j k with h | rfl | h
    · simp [h, h.ne.symm, h.not_gt]
    · simp
    · simp [h, h.ne, h.not_gt]
  have hsum : ∑ j, ∑ k, q j k = (∑ j, q j j) +
      (∑ j, ∑ k, if j < k then q j k else 0) +
      (∑ j, ∑ k, if k < j then q j k else 0) := by
    calc
      _ = ∑ j, ∑ k, ((if k = j then q j k else 0) +
          (if j < k then q j k else 0) + (if k < j then q j k else 0)) :=
        Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun k _ => split j k
      _ = _ := by simp [Finset.sum_add_distrib]
  have swap : (∑ j, ∑ k, if k < j then q j k else 0) =
      ∑ j, ∑ k, if j < k then star (q j k) else 0 := by
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro j _
    apply Finset.sum_congr rfl
    intro k _
    rw [show q k j = star (q j k) from history_conj M U ρ P hM hρ hP j k]
  rw [history_sum _ _ _ _ hc]
  change (∑ j, ∑ k, q j k) - ∑ j, q j j = _
  rw [hsum, swap, add_assoc, add_sub_cancel_left, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro j _
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro k _
  by_cases h : j < k
  · simp [h, q, Complex.add_conj]
  · simp [h]

noncomputable def phaseFactor (φ : ℝ) : ℂ := Complex.exp ((φ : ℂ) * Complex.I)

theorem phase_star (φ : ℝ) : star (phaseFactor φ) = phaseFactor (-φ) := by
  change (starRingEnd ℂ) (Complex.exp ((φ : ℂ) * Complex.I)) = _
  rw [← Complex.exp_conj, map_mul]
  simp [phaseFactor]

theorem phase_unit (φ : ℝ) : phaseFactor φ * star (phaseFactor φ) = 1 := by
  rw [phase_star, phaseFactor, phaseFactor, ← Complex.exp_add]
  have h : (↑φ : ℂ) * Complex.I + ↑(-φ) * Complex.I = 0 := by push_cast; ring
  rw [h, Complex.exp_zero]

theorem phase_real (φ : ℝ) : (phaseFactor φ).re = Real.cos φ := by
  simp [phaseFactor, Complex.exp_mul_I, ← Complex.ofReal_cos]

theorem phase_sum (φ : ℝ) : phaseFactor φ + star (phaseFactor φ) = (2 * Real.cos φ : ℝ) := by
  rw [← phase_real φ]
  exact Complex.add_conj _

noncomputable def psiPhi (φ : ℝ) (i : PairIndex) : ℂ :=
  if i = (0, 0) then bellScale else if i = (1, 1) then bellScale * phaseFactor φ else 0

noncomputable def dephasePaths (ρ : TwoQubit) : TwoQubit :=
  fun i j => if i.1 = j.1 then ρ i j else 0

noncomputable def plusPair (i : PairIndex) : ℂ := ketPlus i.1 * ketPlus i.2

theorem plus_pair_entry (i : PairIndex) : plusPair i = 1 / 2 := by
  rcases i with ⟨i, j⟩
  fin_cases i <;> fin_cases j <;> simp [plusPair, ketPlus_eq_bellScale, bellScale_mul_self]

theorem two_path_marginals (φ : ℝ) :
    partialTraceB (outer (psiPhi φ)) = (1 / 2 : ℂ) • 1 ∧
    partialTraceB (dephasePaths (outer (psiPhi φ))) = (1 / 2 : ℂ) • 1 := by
  have hz : (starRingEnd ℂ) (phaseFactor φ) * phaseFactor φ = 1 := by
    rw [starRingEnd_apply, mul_comm, phase_unit]
  constructor <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    norm_num [partialTraceB, dephasePaths, outer, psiPhi, Fin.sum_univ_two, Matrix.one_apply,
      bellScale_star, bellScale_conj, bellScale_mul_self, star_mul, ← mul_assoc,
      mul_comm (phaseFactor φ) bellScale, hz] <;>
    first | (calc _ = (bellScale * bellScale) * ((starRingEnd ℂ) (phaseFactor φ) * phaseFactor φ) := by ring
          _ = _ := by rw [bellScale_mul_self, hz, mul_one])

theorem two_path_probabilities (φ : ℝ) :
    expectation plusPair (outer (psiPhi φ)) = (1 + Real.cos φ : ℝ) / 4 ∧
    expectation plusPair (dephasePaths (outer (psiPhi φ))) = 1 / 4 := by
  have hu := phase_unit φ
  have hs := phase_sum φ
  simp only [Complex.ofReal_mul, Complex.ofReal_ofNat, Complex.ofReal_cos] at hs
  have hb := bellScale_mul_self
  constructor <;>
    simp only [expectation, dotProduct, Matrix.mulVec, Pi.star_apply, plus_pair_entry, star_div₀,
      star_one, star_ofNat, Fintype.sum_prod_type, Fin.sum_univ_two] <;>
    norm_num [dephasePaths, outer, psiPhi, star_mul, bellScale_star, bellScale_conj,
      Complex.ofReal_add] <;> simp only [starRingEnd_apply] <;>
    first
    | linear_combination (1 / 4 : ℂ) * hu * bellScale ^ 2 +
        (1 / 4 : ℂ) * hs * bellScale ^ 2 +
        (1 / 4 : ℂ) * hb * (2 + Complex.cos (φ : ℂ) * 2)
    | linear_combination (1 / 4 : ℂ) * hu * bellScale ^ 2 + (1 / 2 : ℂ) * hb

theorem two_path_interference (φ : ℝ) :
    expectation plusPair (outer (psiPhi φ)) -
      expectation plusPair (dephasePaths (outer (psiPhi φ))) = (Real.cos φ : ℂ) / 4 := by
  rw [(two_path_probabilities φ).1, (two_path_probabilities φ).2]
  push_cast
  ring

theorem trace_rank_one_effect {ι : Type*} [Fintype ι]
    (ρ : Matrix ι ι ℂ) (v : ι → ℂ) : (ρ * outer v).trace = expectation v ρ := by
  simp only [Matrix.trace, Matrix.diag_apply, Matrix.mul_apply, outer, expectation,
    dotProduct, Matrix.mulVec, Pi.star_apply]
  simp_rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring

theorem two_path_effect_probabilities (φ : ℝ) :
    (outer (psiPhi φ) * outer plusPair).trace = (1 + Real.cos φ : ℝ) / 4 ∧
    (dephasePaths (outer (psiPhi φ)) * outer plusPair).trace = 1 / 4 := by
  simp only [trace_rank_one_effect]
  exact two_path_probabilities φ

theorem two_path_endpoints :
    expectation plusPair (outer (psiPhi 0)) = 1 / 2 ∧
    expectation plusPair (outer (psiPhi (Real.pi / 2))) = 1 / 4 := by
  norm_num [(two_path_probabilities 0).1, (two_path_probabilities (Real.pi / 2)).1]

end QBDMathlib.Ch15
```

**Verification Summary:**

The Lean 4 kernel with Mathlib verifies the general off-diagonal history decomposition and certifies the exact $(\cos\phi)/4$ interference obstruction separating coherent quantum histories from dephased classical mixtures. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Interference Obstruction to Dephased Histories** <Ref id="15.5.3" label="§15.5.3" />.

### 15.5.3.3 Visual: Eraser Filter Logic {#15.5.3.3}

:::note[**Conditional Eraser and Marker Patterns from a Joint Detection Record**]
:::

```text
    [ THE HISTORY ENSEMBLE (Joint Preparation) ]

    Path 1: (A) -> (Slit 1) -> (Detector)  [Marker: d_A]
    Path 2: (A) -> (Slit 2) -> (Detector)  [Marker: d_B]

    Joint state: |Psi_AB> = (|A, d_A> + |B, d_B>) / sqrt(2)

                       |
                       v
    [ IDLER MEASUREMENT BASIS (Post-Selection Filter) ]

          MARKER BASIS {d_A, d_B}            CONJUGATE BASIS {+, -}
            (Which-Path Record)                (Balanced Eraser)
             /               \                  /             \
        [Filter d_A]     [Filter d_B]      [Filter +]     [Filter -]
             |                 |                |               |
             v                 v                v               v
        Only Path A       Only Path B      (A + B)/sqrt2   (A - B)/sqrt2
          +-----+           +-----+           +-----+         +-----+
          |CLUMP|           |CLUMP|           |I|N|T|         |I|N|T|
          +-----+           +-----+           +-----+         +-----+
                                           (0-phase)      (pi-phase)

    * Summing the (+) and (-) bins cancels the fringes, leaving
      the unconditioned signal marginal rho_A = (|A><A| + |B><B|)/2.
```

### 15.5.3.4 Commentary: Past is Not Fixed {#15.5.3.4}

:::info[**Distinction between Coherent and Dephased Histories in Joint Detection**]
:::

Our intuition tells us that the past is a closed book. Even if we did not read it, the words were written. In the quantum eraser, the path alternatives can still contribute coherently to the same joint effect. There is a concrete distinction between summing their amplitudes and adding the probabilities for intermediate histories that have been dephased. A cross term separates those two computations.

A signal click is present in the arrival log before the data are sorted by the marker result. Conditioning on a marker superposition selects a joint detector effect sensitive to the relative phase. Changing that phase can turn a constructive contribution into a zero cross term for the selected outcome. Summing over the marker record describes the same local arrival process independently of that sorting. The observable test distinguishes coherent histories from a dephased mixture at the level of joint probabilities.

---

### 15.5.4 Lemma: Boundary-Conditioned Joint Fixed Point {#15.5.4}

:::info[**Conditioned Joint State as a Fixed Point of Outcome Projection**]
:::

Let $Q=I_A\otimes P_m$ and $p_m=\operatorname{Tr}(Q\rho_{AB})>0$. Then $\widehat\rho_{AB\mid m}=Q\rho_{AB}Q/p_m$ is a fixed point of the normalized joint conditioning map, and its signal marginal is $\rho_{A\mid m}=\operatorname{Tr}_B\widehat\rho_{AB\mid m}$.

### 15.5.4.1 Proof: Boundary-Conditioned Joint Fixed Point {#15.5.4.1}

:::tip[**Supported Density Operators as Fixed Points of Normalized Projection**]
:::

**I. Conditioning Map and Its Domain**

A positive-probability outcome in the projected histories of **History Ensemble** <Ref id="15.5.1" label="§15.5.1" /> defines a normalized state. The two-path input is the same joint preparation whose coherent probability is evaluated in **Interference Obstruction to Dephased Histories** <Ref id="15.5.3" label="§15.5.3" />.

Let $Q=I_A\otimes P_m$ denote the selected orthogonal projection and $q=\operatorname{Tr}(Q\sigma)>0$ its weight on $\sigma$. Positivity of the input and $Q=Q^\dagger=Q^2$ imply, for every vector $v$,

$$
v^\dagger(Q\sigma Q)v=(Qv)^\dagger\sigma(Qv)\ge0,\qquad
\operatorname{Tr}(Q\sigma Q)=\operatorname{Tr}(\sigma Q^2)=q.
$$

It follows that $\mathcal P_m(\sigma)=Q\sigma Q/q$ is positive with trace one. Its image lies in $\operatorname{ran}Q$ because its left factor is $Q$.

**II. Fixed-Point Set**

For any fixed point, multiplication of its defining equality by $Q$ on each side yields

$$
Q\sigma Q=Q\,\frac{Q\sigma Q}{q}\,Q
=\frac{Q\sigma Q}{q}=\sigma,\qquad
q=\operatorname{Tr}(Q\sigma Q)=\operatorname{Tr}\sigma=1.
$$

Conversely, $Q\sigma Q=\sigma$ implies both $q=1$ and $\mathcal P_m(\sigma)=\sigma$. In particular, for $\tau=\mathcal P_m(\rho_{AB})$, idempotence gives $Q\tau Q=Q^2\rho_{AB}Q^2/q=\tau$; hence another conditioning returns the same $\tau$. The corresponding receiver signal state is the marginal $\operatorname{Tr}_B\tau$.

**III. Explicit Eraser and Marker Outcomes**

Let $|s,d_s\rangle$ denote $|s\rangle\otimes|d_s\rangle$ for $s=A,B$. The joint state has the four terms

$$
\rho_{AB}=\tfrac12\sum_{s,t\in\{A,B\}}|s\rangle\langle t|\otimes|d_s\rangle\langle d_t| .
$$

Tracing the idler inserts $\langle d_t|d_s\rangle=\delta_{st}$, so only the two signal populations survive. For $|+\rangle_i=(|d_A\rangle+|d_B\rangle)/\sqrt2$, both $\langle+|d_A\rangle$ and $\langle+|d_B\rangle$ equal $1/\sqrt2$ and their adjoints give the same numbers. Thus every term acquires a factor $(1/\sqrt2)^2=1/2$:

$$
\langle+|_i\rho_{AB}|+\rangle_i=
\tfrac14(|A\rangle\langle A|+|B\rangle\langle B|+|A\rangle\langle B|+|B\rangle\langle A|).
$$

Its trace is $1/2$, so the conditional signal state is $|+\rangle\langle+|$. Conditioning on $d_A$ gives $|A\rangle\langle A|$. The single path state $|A,d_A\rangle$ overlaps both idler conditions and has probability $1/4$ for the joint $+,+$ outcome.

**IV. Conditional Fixed Point**

At each positive-probability outcome, the normalized projection is a fixed point and its signal state is its idler partial trace.

Q.E.D.

### 15.5.4.2 Type-Theoretic Validation via Lean 4 and Mathlib {#15.5.4.2}

:::note[**Lean 4 Encoding of Boundary-Conditioned Joint Fixed Point via Idempotent Luder Projection**]
:::

Type-theoretic certification of the positivity, unit trace, idempotence, and fixed-point characterization of boundary-conditioned projector maps together with exact Bell-state idler conditioning established in **Boundary-Conditioned Joint Fixed Point** <Ref id="15.5.4" label="§15.5.4" /> proceeds via the following verification strategy:

1.  **Model:** Finite-dimensional positive semidefinite density matrices $\sigma$ conditioned by Hermitian idempotent projectors $Q$ via $\sigma \mapsto Q\sigma Q / \operatorname{Tr}(Q\sigma)$, specialized to idler projections on $|\Phi^+\rangle\langle\Phi^+|$.
2.  **Certified Claims:** Whenever $\operatorname{Tr}(Q\sigma) \neq 0$, the conditioning map preserves positivity and unit trace, is supported strictly inside $Q$, is idempotent, and fixes $\sigma$ if and only if $Q\sigma Q = \sigma$; conditioning $|\Phi^+\rangle\langle\Phi^+|$ on any rank-one idler projector $P$ produces signal state $P^\top$ (mapping $|0\rangle, |+\rangle, |-\rangle$ projectors to matching signal projectors).
3.  **Scope Boundary:** The fixed-point and conditioning identities hold for arbitrary finite-dimensional Hermitian projectors with nonzero outcome probability.

```lean
module

public import QBDMathlib.Ch15.L15_4_2_QuantumTeleportation

@[expose] public section

namespace QBDMathlib.Ch15

open QBDMathlib.Core.Matrix
open QBDMathlib.Core.QuantumGates
open Matrix
open scoped BigOperators ComplexOrder

noncomputable def condMap {α : Type*} [Fintype α] (Q σ : Matrix α α ℂ) : Matrix α α ℂ :=
  ((Q * σ).trace)⁻¹ • (Q * σ * Q)

theorem sandwich_trace {α : Type*} [Fintype α]
    (Q σ : Matrix α α ℂ) (hQ : Q * Q = Q) :
    (Q * σ * Q).trace = (Q * σ).trace := by
  rw [Matrix.trace_mul_comm, ← Matrix.mul_assoc, hQ]

theorem cond_sandwich_psd {α : Type*} [Fintype α] {Q σ : Matrix α α ℂ}
    (hσ : σ.PosSemidef) (hQ : star Q = Q) : (Q * σ * Q).PosSemidef := by
  have h := hσ.mul_mul_conjTranspose_same Q
  rw [← Matrix.star_eq_conjTranspose, hQ] at h
  exact h

theorem cond_probability_positive {α : Type*} [Fintype α] {Q σ : Matrix α α ℂ}
    (hσ : σ.PosSemidef) (hs : star Q = Q) (hq : Q * Q = Q)
    (hp : (Q * σ).trace ≠ 0) : 0 < (Q * σ).trace := by
  apply lt_of_le_of_ne _ hp.symm
  rw [← sandwich_trace Q σ hq]
  exact (cond_sandwich_psd hσ hs).trace_nonneg

theorem cond_trace {α : Type*} [Fintype α] (Q σ : Matrix α α ℂ)
    (hq : Q * Q = Q) (hp : (Q * σ).trace ≠ 0) : (condMap Q σ).trace = 1 := by
  rw [condMap, Matrix.trace_smul, sandwich_trace Q σ hq, smul_eq_mul, inv_mul_cancel₀ hp]

theorem cond_supported {α : Type*} [Fintype α] (Q σ : Matrix α α ℂ) (hq : Q * Q = Q) :
    Q * condMap Q σ * Q = condMap Q σ := by
  unfold condMap
  rw [Matrix.mul_smul, Matrix.smul_mul, ← Matrix.mul_assoc Q (Q * σ), ← Matrix.mul_assoc Q Q,
    hq, Matrix.mul_assoc (Q * σ), hq]

theorem cond_fixed_iff {α : Type*} [Fintype α] (Q σ : Matrix α α ℂ)
    (hq : Q * Q = Q) (ht : σ.trace = 1) :
    condMap Q σ = σ ↔ Q * σ * Q = σ := by
  constructor
  · intro h
    simpa only [h] using cond_supported Q σ hq
  · intro h
    have e : (Q * σ).trace = 1 := by rw [← sandwich_trace Q σ hq, h, ht]
    simp [condMap, e, h]

theorem cond_idempotent {α : Type*} [Fintype α] (Q σ : Matrix α α ℂ)
    (hq : Q * Q = Q) (hp : (Q * σ).trace ≠ 0) :
    condMap Q (condMap Q σ) = condMap Q σ :=
  (cond_fixed_iff Q _ hq (cond_trace Q σ hq hp)).mpr (cond_supported Q σ hq)

def idlerProjector (P : OneQubit) : TwoQubit := tensor (1 : OneQubit) P

theorem bell_idler_block_trace (P : OneQubit) (i j : Qubit) :
    (P * idlerBlock rhoPhiPlus i j).trace = (1 / 2 : ℂ) * P j i := by
  fin_cases i <;> fin_cases j <;>
    norm_num [idlerBlock, rhoPhiPlus, outer, phiPlus, Matrix.trace, Matrix.mul_apply,
      Fin.sum_univ_two, bellScale_star, bellScale_conj, bellScale_mul_self] <;> ring

theorem bell_idler_weight (P : OneQubit) :
    (idlerProjector P * rhoPhiPlus).trace = (1 / 2 : ℂ) * P.trace := by
  change (∑ i : PairIndex, (idlerProjector P * rhoPhiPlus) i i) = _
  rw [Fintype.sum_prod_type, Matrix.trace, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  change (idlerBlock (idlerProjector P * rhoPhiPlus) i i).trace = _
  rw [idlerProjector, idlerBlock_left, bell_idler_block_trace, Matrix.diag_apply]

theorem bell_conditioned_signal (P : OneQubit) (hq : P * P = P) (ht : P.trace = 1) :
    partialTraceB (condMap (idlerProjector P) rhoPhiPlus) = P.transpose := by
  ext i j
  change ((idlerBlock (condMap (idlerProjector P) rhoPhiPlus) i j).trace) = P j i
  rw [condMap, bell_idler_weight P, ht, mul_one]
  have hs (c : ℂ) (A : TwoQubit) : idlerBlock (c • A) i j = c • idlerBlock A i j := rfl
  rw [hs, Matrix.trace_smul, idlerProjector, idlerBlock_right, idlerBlock_left,
    sandwich_trace P _ hq, bell_idler_block_trace, smul_eq_mul]
  ring

theorem ket_zero_projector : outer ketZero * outer ketZero = outer ketZero ∧
    (outer ketZero).trace = 1 := by
  constructor
  · ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [ketZero, outer, Matrix.mul_apply, Fin.sum_univ_two]
  · norm_num [ketZero, outer, Matrix.trace, Fin.sum_univ_two]

theorem ket_plus_projector : outer ketPlus * outer ketPlus = outer ketPlus ∧
    (outer ketPlus).trace = 1 := by
  constructor
  · ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [ketPlus_eq_bellScale, outer, Matrix.mul_apply, Fin.sum_univ_two, bellScale_star,
        bellScale_conj, bellScale_mul_self]
  · norm_num [ketPlus_eq_bellScale, outer, Matrix.trace, Fin.sum_univ_two, bellScale_star,
      bellScale_conj, bellScale_mul_self]

theorem ket_minus_projector : outer ketMinus * outer ketMinus = outer ketMinus ∧
    (outer ketMinus).trace = 1 := by
  constructor
  · ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [ketMinus, outer, Matrix.mul_apply, Fin.sum_univ_two, bellScale_star,
        bellScale_conj, bellScale_mul_self, neg_mul, mul_neg]
  · norm_num [ketMinus, outer, Matrix.trace, Fin.sum_univ_two, bellScale_star, bellScale_conj,
      bellScale_mul_self, neg_mul, mul_neg]

theorem conditional_marker :
    partialTraceB (condMap (idlerProjector (outer ketZero)) rhoPhiPlus) = outer ketZero := by
  rw [bell_conditioned_signal _ ket_zero_projector.1 ket_zero_projector.2]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [ketZero, outer]

theorem conditional_plus :
    partialTraceB (condMap (idlerProjector (outer ketPlus)) rhoPhiPlus) = outer ketPlus := by
  rw [bell_conditioned_signal _ ket_plus_projector.1 ket_plus_projector.2]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [ketPlus, outer]

theorem conditional_minus :
    partialTraceB (condMap (idlerProjector (outer ketMinus)) rhoPhiPlus) = outer ketMinus := by
  rw [bell_conditioned_signal _ ket_minus_projector.1 ket_minus_projector.2]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [ketMinus, outer, bellScale_star]

end QBDMathlib.Ch15
```

**Verification Summary:**

The Lean 4 kernel with Mathlib proves positivity, normalization, idempotence, and fixed-point equivalence for boundary-conditioned projections, and certifies exact signal-state preparation on $|\Phi^+\rangle$ under rank-one idler projections. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Boundary-Conditioned Joint Fixed Point** <Ref id="15.5.4" label="§15.5.4" />.

### 15.5.4.3 Commentary: Puzzle of the Block {#15.5.4.3}

:::info[**Interpretation of Final-Record Conditioning via Normalized Projection**]
:::

In classical intuition, physical evolution is visualized as a movie frame updating sequentially from past to future. Under this picture, delayed measurement choices made at time $t_f$ appear to alter photon path behavior at an earlier time $t$. The boundary comparison instead fixes an input and asks what joint density operator describes a recorded final result.

The range of an outcome projector defines a whole class of supported density operators. The prepared joint state and the positive-probability outcome select one member through normalized projection. Repeating the projection leaves that selected state fixed. The boundary condition specifies which record to condition on, while averaging over the complete record recovers the statistics of the earlier signal measurements. The fixed-point test alone cannot recover the selection because it applies to every state supported in that range.

---

### 15.5.5 Lemma: Sub-Ensemble Correlation Sorting {#15.5.5}

:::info[**Opposite Conditional Fringes via Balanced Marker Bases**]
:::

Suppose the marked signal-idler state is $(|A,d_A\rangle+|B,d_B\rangle)/\sqrt2$ with orthogonal markers. Then measuring the idler in the balanced conjugate basis produces equally weighted signal sub-ensembles with opposite unit-visibility fringes in the balanced signal test.

### 15.5.5.1 Proof: Sub-Ensemble Correlation Sorting {#15.5.5.1}

:::tip[**Cancellation of Conditional Fringes via Complementary Marker Projections**]
:::

**I. Conditional Signal Matrices**

The selective projection uses the normalization in **Boundary-Conditioned Joint Fixed Point** <Ref id="15.5.4" label="§15.5.4" />. The same joint preparation as in **Interference Obstruction to Dephased Histories** <Ref id="15.5.3" label="§15.5.3" /> supplies the two orthogonal marks.

For idler $|\pm\rangle_i=(|d_A\rangle\pm|d_B\rangle)/\sqrt2$ the two overlaps are $\langle\pm|d_A\rangle=1/\sqrt2$ and $\langle\pm|d_B\rangle=\pm1/\sqrt2$ by orthogonality. In the joint expansion $\rho_{AB}=\frac12\sum_{s,t}|s\rangle\langle t|\otimes|d_s\rangle\langle d_t|$, each term therefore picks up the product $\langle\pm|d_s\rangle\langle d_t|\pm\rangle$. For $AA$ and $BB$ it is $1/2$, and for $AB$ and $BA$ it is $\pm1/2$. Including the amplitude prefactor gives

$$
\langle\pm|_i\rho_{AB}|\pm\rangle_i=\tfrac14(|A\rangle\langle A|+|B\rangle\langle B|\pm|A\rangle\langle B|\pm|B\rangle\langle A|).
$$

Its trace is $1/2$. Normalizing yields $\rho_{A|\pm}=|\pm\rangle\langle\pm|$ in the signal path basis.

**II. Balanced Screen and Visibility**

In the screen state $|\theta\rangle=(|A\rangle+e^{i\theta}|B\rangle)/\sqrt2$, the conditional signal probabilities are

$$
|\langle\theta|\pm\rangle|^2
=\frac{(1\pm e^{-i\theta})(1\pm e^{i\theta})}{4}
=\frac{2\pm(e^{-i\theta}+e^{i\theta})}{4}
=\frac{1\pm\cos\theta}{2}.
$$

For the plus pattern the maximum is one at $\theta=0$ and the minimum zero at $\theta=\pi$, with the roles interchanged for the minus pattern. In the convention $V=(p_{\max}-p_{\min})/(p_{\max}+p_{\min})$, each conditioned visibility is one.

**III. Aggregate Fringe Cancellation**

The mixture gives

$$
\tfrac12\cdot\tfrac{1+\cos\theta}{2}+\tfrac12\cdot\tfrac{1-\cos\theta}{2}=\tfrac12 ,
$$

so its visibility is $(1/2-1/2)/(1/2+1/2)=0$.

**IV. Conditional and Combined Visibility**

The balanced idler outcomes have equal weights and opposite unit-visibility patterns. The combined detection probability is constant in the screen phase.

Q.E.D.

### 15.5.5.2 Type-Theoretic Validation via Lean 4 and Mathlib {#15.5.5.2}

:::note[**Lean 4 Encoding of Sub-Ensemble Correlation Sorting via Complementary Interference Fringes and Zero Aggregate Visibility**]
:::

Type-theoretic certification of the unit-visibility complementary fringes $(1 \pm \cos\theta)/2$ in the $|+\rangle$ and $|-\rangle$ idler sub-ensembles and exact flat recombination to $1/2$ with zero aggregate visibility established in **Sub-Ensemble Correlation Sorting** <Ref id="15.5.5" label="§15.5.5" /> proceeds via the following verification strategy:

1.  **Model:** The $|\Phi^+\rangle$ signal-idler state conditioned on diagonal $|\pm\rangle$ idler projectors and evaluated against phase-shifted signal screen probabilities at arbitrary angle $\theta \in \mathbb{R}$.
2.  **Certified Claims:** The $|+\rangle$ and $|-\rangle$ idler outcomes occur with equal weight $1/2$ and prepare complementary signal fringes $(1 + \cos\theta)/2$ and $(1 - \cos\theta)/2$ reaching full extremal values $0$ and $1$; their weighted average equals $1/2$ identically for every $\theta$ with exact aggregate visibility $0$; and recombining the two conditional density matrices recovers the unconditioned signal marginal identically.
3.  **Scope Boundary:** Exact fringe cancellation holds for every real screen phase $\theta$ under balanced $|\pm\rangle$ idler sorting on $|\Phi^+\rangle$.

```lean
module

public import QBDMathlib.Ch15.L15_5_3_InterferenceObstruction
public import QBDMathlib.Ch15.L15_5_4_BoundaryConditionedFixedPoint
public import QBDMathlib.Ch15.L15_1_5_BellStabilizerCertification

@[expose] public section

namespace QBDMathlib.Ch15

open QBDMathlib.Core.QuantumGates
open Matrix
open scoped BigOperators

theorem balanced_idler_outcomes :
    (idlerProjector (outer ketPlus) * rhoPhiPlus).trace = 1 / 2 ∧
    (idlerProjector (outer ketMinus) * rhoPhiPlus).trace = 1 / 2 ∧
    partialTraceB (condMap (idlerProjector (outer ketPlus)) rhoPhiPlus) = outer ketPlus ∧
    partialTraceB (condMap (idlerProjector (outer ketMinus)) rhoPhiPlus) = outer ketMinus := by
  refine ⟨?_, ?_, conditional_plus, conditional_minus⟩
  · rw [bell_idler_weight, ket_plus_projector.2, mul_one]
  · rw [bell_idler_weight, ket_minus_projector.2, mul_one]

noncomputable def ketTheta (θ : ℝ) : Qubit → ℂ := ![bellScale, bellScale * phaseFactor θ]

noncomputable def screenProbability (θ : ℝ) (v : Qubit → ℂ) : ℝ :=
  ‖star (ketTheta θ) ⬝ᵥ v‖ ^ 2

private theorem screen_overlaps (θ : ℝ) :
    (star (ketTheta θ) ⬝ᵥ ketPlus) = (1 + star (phaseFactor θ)) / 2 ∧
    (star (ketTheta θ) ⬝ᵥ ketMinus) = (1 - star (phaseFactor θ)) / 2 := by
  have hb := bellScale_mul_self
  constructor
  · simp [dotProduct, ketTheta, ketPlus_eq_bellScale, Fin.sum_univ_two, bellScale_conj]
    simp only [starRingEnd_apply]
    linear_combination (1 + star (phaseFactor θ)) * hb
  · simp [dotProduct, ketTheta, ketMinus, Fin.sum_univ_two, bellScale_conj]
    simp only [starRingEnd_apply]
    linear_combination (1 - star (phaseFactor θ)) * hb

theorem conditional_fringes (θ : ℝ) :
    screenProbability θ ketPlus = (1 + Real.cos θ) / 2 ∧
    screenProbability θ ketMinus = (1 - Real.cos θ) / 2 := by
  obtain ⟨hp, hm⟩ := screen_overlaps θ
  have hphase := phase_unit θ
  have hsum := phase_sum θ
  push_cast at hsum
  have e (z : ℂ) : ((‖z‖ ^ 2 : ℝ) : ℂ) = z * star z := by
    simpa only [Complex.ofReal_pow, starRingEnd_apply] using (Complex.mul_conj' z).symm
  constructor
  · apply Complex.ofReal_injective
    rw [screenProbability, hp, e]
    push_cast
    simp [star_div₀, star_add]
    simp only [starRingEnd_apply]
    linear_combination (1 / 4 : ℂ) * hphase + (1 / 4 : ℂ) * hsum
  · apply Complex.ofReal_injective
    rw [screenProbability, hm, e]
    push_cast
    simp [star_div₀, star_sub]
    simp only [starRingEnd_apply]
    linear_combination (1 / 4 : ℂ) * hphase - (1 / 4 : ℂ) * hsum

noncomputable def fringeVisibility (maximum minimum : ℝ) : ℝ :=
  (maximum - minimum) / (maximum + minimum)

theorem conditional_visibility :
    (∀ θ, 0 ≤ screenProbability θ ketPlus ∧ screenProbability θ ketPlus ≤ 1 ∧
      0 ≤ screenProbability θ ketMinus ∧ screenProbability θ ketMinus ≤ 1) ∧
    screenProbability 0 ketPlus = 1 ∧ screenProbability Real.pi ketPlus = 0 ∧
    screenProbability Real.pi ketMinus = 1 ∧ screenProbability 0 ketMinus = 0 ∧
    fringeVisibility (screenProbability 0 ketPlus) (screenProbability Real.pi ketPlus) = 1 ∧
    fringeVisibility (screenProbability Real.pi ketMinus) (screenProbability 0 ketMinus) = 1 := by
  refine ⟨fun θ => ?_, ?_⟩
  · rw [(conditional_fringes θ).1, (conditional_fringes θ).2]
    have hlo := Real.neg_one_le_cos θ
    have hhi := Real.cos_le_one θ
    exact ⟨by linarith, by linarith, by linarith, by linarith⟩
  · norm_num [(conditional_fringes 0).1, (conditional_fringes 0).2,
      (conditional_fringes Real.pi).1, (conditional_fringes Real.pi).2, fringeVisibility]

theorem aggregate_fringe (θ : ℝ) :
    (1 / 2 : ℝ) * screenProbability θ ketPlus + (1 / 2 : ℝ) * screenProbability θ ketMinus = 1 / 2 := by
  rw [(conditional_fringes θ).1, (conditional_fringes θ).2]
  ring

theorem aggregate_visibility : fringeVisibility (1 / 2) (1 / 2) = 0 := by
  norm_num [fringeVisibility]

theorem balanced_matrix_recombination :
    (1 / 2 : ℂ) • outer ketPlus + (1 / 2 : ℂ) • outer ketMinus = partialTraceB rhoPhiPlus := by
  rw [bell_partial_traceB]
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [ketPlus_eq_bellScale, ketMinus, outer, Matrix.one_apply, bellScale_star, bellScale_conj,
      bellScale_mul_self, neg_mul, mul_neg]

end QBDMathlib.Ch15
```

**Verification Summary:**

The Lean 4 kernel with Mathlib verifies that diagonal idler sorting isolates complementary unit-visibility interference fringes $(1 \pm \cos\theta)/2$ whose equal-weight recombination cancels identically to $1/2$ with zero aggregate visibility. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Sub-Ensemble Correlation Sorting** <Ref id="15.5.5" label="§15.5.5" />.

### 15.5.5.3 Commentary: Correlation Sorting Significance {#15.5.5.3}

:::info[**Visibility of Complementary Fringes in the Coincidence Measurement**]
:::

The emergence of interference fringes is an act of relational data sorting enabled by classical coincidence counting. The future measurement on idler photon $B$ provides a correlation tag that sorts the historical records into two complementary subsets. Each subset has nonzero coherence with an exact $\pi$ phase offset relative to the other. Their equal-weight sum cancels the off-diagonal contributions.

The point of largest intensity in one coincidence pattern is the point of smallest intensity in the other. Equal marker weights give a constant aggregate distribution, so the signal detector alone has no fringe from which to infer the idler measurement basis. A coincidence subset requires comparing both detectors' records. This division of experimental information allows the joint data to retain phase sensitivity even where every unconditional signal count is phase independent.

---

### 15.5.6 Proof: Conditional State Preparation & No-Signaling {#15.5.6}

:::tip[**Signal Marginal Invariance from Completeness of the Idler Measurement**]
:::

**I. Conditional Joint State**

The normalized projection of **Boundary-Conditioned Joint Fixed Point** <Ref id="15.5.4" label="§15.5.4" /> lies in the range of the selected projector and is fixed by another application of the same map.

**II. Nonselective Partial-Trace Identity**

Let $(|m,j\rangle)$ denote the idler basis formed by concatenating orthonormal bases of the ranges $\operatorname{ran}P_m$. For signal vectors $|a\rangle,|b\rangle$,

$$
\begin{aligned}
\langle a|\operatorname{Tr}_B(\textstyle\sum_m Q_m\rho Q_m)|b\rangle
&=\sum_{m,n,j}\langle a,n,j|Q_m\rho Q_m|b,n,j\rangle\\
&=\sum_{m,n,j}\delta_{mn}\langle a,n,j|\rho|b,n,j\rangle\\
&=\sum_{n,j}\langle a,n,j|\rho|b,n,j\rangle
=\langle a|\operatorname{Tr}_B\rho|b\rangle.
\end{aligned}
$$

Therefore discarding the idler outcome preserves the probability $\operatorname{Tr}(\rho_A F)$ for every signal effect $F$, even when the chosen projection changes the conditional signal probabilities.

**III. Conditional Interference and Readout**

The interference term from **Interference Obstruction to Dephased Histories** <Ref id="15.5.3" label="§15.5.3" /> is present in the joint-history probability. In the balanced projection of **Sub-Ensemble Correlation Sorting** <Ref id="15.5.5" label="§15.5.5" />, each idler outcome has probability $1/2$ and the conditional screen probabilities are $(1\pm\cos\theta)/2$. Multiplying each conditional probability by its outcome weight and summing gives

$$
p_\theta=\sum_{\epsilon=\pm}p_\epsilon p(\theta|\epsilon)
=\tfrac14[(1+\cos\theta)+(1-\cos\theta)]=\tfrac12 .
$$

This is also the probability $\operatorname{Tr}((I_A/2)|\theta\rangle\langle\theta|)=1/2$ obtained without reading the idler.

**IV. Outcome-Selection Result**

Each selected positive-probability joint state is fixed under its normalized projection, and discarding the outcome preserves the full signal marginal.

Q.E.D.

### 15.5.6.1 Example: Unequal Idler Weights at a Balanced Detector {#15.5.6.1}

:::tip[**Conditional Interference Cancels Only with the Actual Outcome Weights**]
:::

**I. A Biased Pair and a Rotated Idler Basis**

Prepare the signal $A$ and idler $B$ in $|\Psi\rangle=(2|00\rangle+|11\rangle)/\sqrt5$. Measure the idler in the orthonormal basis

$$
|u\rangle=\frac{2|0\rangle+|1\rangle}{\sqrt5},
\qquad
|v\rangle=\frac{-|0\rangle+2|1\rangle}{\sqrt5}.
$$

Before the measurement the signal marginal is $\rho_A=\operatorname{diag}(4/5,1/5)$. The signal detector projects onto $|+\rangle=(|0\rangle+|1\rangle)/\sqrt2$, so its initial click probability is $1/2$.

**II. Sorting the Signal by Idler Outcome**

Taking the idler inner products gives the unnormalized signal vectors $(4|0\rangle+|1\rangle)/5$ and $(-2|0\rangle+2|1\rangle)/5$. Their squared norms give the outcome weights. Normalization then gives the conditional click probabilities (**Conditional State Preparation & No-Signaling** <Ref id="15.5.2" label="§15.5.2" />).

| Outcome | Weight | Normalized signal | Click probability |
| --- | --- | --- | --- |
| $u$ | $17/25$ | $(4\lvert0\rangle+\lvert1\rangle)/\sqrt{17}$ | $25/34$ |
| $v$ | $8/25$ | $(-\lvert0\rangle+\lvert1\rangle)/\sqrt2$ | $0$ |

On the second branch the two amplitudes cancel at the detector. Repeating the idler measurement on this selected joint state returns $v$ with certainty.

**III. Forgetting the Record**

The weighted signal density matrices add to the original marginal. Their off-diagonal entries cancel even though the outcome probabilities differ.

$$
\frac1{25}\begin{pmatrix}16&4\\4&1\end{pmatrix}
+\frac1{25}\begin{pmatrix}4&-4\\-4&4\end{pmatrix}
=\frac1{25}\begin{pmatrix}20&0\\0&5\end{pmatrix}.
$$

The unconditional click probability is $(17/25)(25/34)+(8/25)0=1/2$. Giving the two conditional samples equal weight instead yields $25/68$. That value describes a deliberately rebalanced sample whose construction requires the idler labels. It cannot be read from the unsorted signal stream.

### 15.5.6.2 Type-Theoretic Validation via Lean 4 and Mathlib {#15.5.6.2}

:::note[**Lean 4 Encoding of Conditional State Preparation & No-Signaling via General Idler-Measurement Invariance**]
:::

Type-theoretic certification of the invariance of the nonselective signal partial trace and every signal measurement probability under any complete projective idler measurement, alongside complementary eraser fringes established in **Conditional State Preparation & No-Signaling** <Ref id="15.5.2" label="§15.5.2" /> proceeds via the following verification strategy:

1.  **Model:** Arbitrary bipartite finite-dimensional density matrices $\rho$ subjected to any complete family of idler projectors $\{P_m\}$ ($P_m^2 = P_m$, $\sum_m P_m = I$), combined with the Bell-state quantum eraser fringe identities.
2.  **Certified Claims:** Summing over all idler measurement branches leaves the reduced signal state $\operatorname{Tr}_B(\rho)$ and every signal effect probability $\operatorname{Tr}(\rho_A F)$ strictly unchanged, proving exact no-signaling from future idler choices; simultaneously, conditional sub-ensemble sorting recovers the complementary fringes $(1 \pm \cos\theta)/2$ whose aggregate remains identically $1/2$ with zero visibility.
3.  **Scope Boundary:** Nonselective signal invariance holds for arbitrary finite-dimensional bipartite states and arbitrary complete projective idler measurements.

```lean
module

public import QBDMathlib.Ch15.L15_5_5_SubEnsembleCorrelationSorting

@[expose] public section

namespace QBDMathlib.Ch15

open QBDMathlib.Core.Matrix
open QBDMathlib.Core.QuantumGates
open Matrix
open scoped BigOperators

theorem nonselective_partial_trace {α β η : Type*} [Fintype α] [Fintype β] [Fintype η]
    [DecidableEq α] [DecidableEq β] (ρ : Matrix (α × β) (α × β) ℂ) (P : η → Matrix β β ℂ)
    (hP : ∀ m, P m * P m = P m) (hc : ∑ m, P m = 1) :
    partialTraceB_gen (∑ m, tensor (1 : Matrix α α ℂ) (P m) *
      ρ * tensor (1 : Matrix α α ℂ) (P m)) = partialTraceB_gen ρ := by
  ext i j
  let lifted m := tensor (1 : Matrix α α ℂ) (P m)
  have scale (f : η → Matrix (α × β) (α × β) ℂ) :
      idlerBlock (∑ m, f m) i j = ∑ m, idlerBlock (f m) i j := by
    ext a b
    simp [idlerBlock, Matrix.sum_apply]
  change (idlerBlock (∑ m, lifted m * ρ * lifted m) i j).trace = (idlerBlock ρ i j).trace
  rw [scale, Matrix.trace_sum]
  simp_rw [lifted, idlerBlock_right, idlerBlock_left, sandwich_trace _ _ (hP _)]
  rw [← Matrix.trace_sum, ← Matrix.sum_mul, hc, one_mul]

theorem signal_effect_invariance {α β η : Type*} [Fintype α] [Fintype β] [Fintype η]
    [DecidableEq α] [DecidableEq β] (ρ : Matrix (α × β) (α × β) ℂ)
    (P : η → Matrix β β ℂ) (F : Matrix α α ℂ)
    (hP : ∀ m, P m * P m = P m) (hc : ∑ m, P m = 1) :
    (partialTraceB_gen (∑ m, tensor (1 : Matrix α α ℂ) (P m) *
      ρ * tensor (1 : Matrix α α ℂ) (P m)) * F).trace = (partialTraceB_gen ρ * F).trace := by
  rw [nonselective_partial_trace ρ P hP hc]

theorem conditional_state_preparation {α β η : Type*} [Fintype α] [Fintype β] [Fintype η]
    [DecidableEq α] [DecidableEq β]
    (ρ : Matrix (α × β) (α × β) ℂ) (P : η → Matrix β β ℂ) (F : Matrix α α ℂ)
    (hP : ∀ m, P m * P m = P m) (hc : ∑ m, P m = 1)
    (θ : ℝ) :
    (partialTraceB_gen (∑ m, tensor (1 : Matrix α α ℂ) (P m) *
      ρ * tensor (1 : Matrix α α ℂ) (P m)) * F).trace = (partialTraceB_gen ρ * F).trace ∧
    partialTraceB (condMap (idlerProjector (outer ketPlus)) rhoPhiPlus) = outer ketPlus ∧
    partialTraceB (condMap (idlerProjector (outer ketMinus)) rhoPhiPlus) = outer ketMinus ∧
    expectation plusPair (outer (psiPhi θ)) -
      expectation plusPair (dephasePaths (outer (psiPhi θ))) = (Real.cos θ : ℂ) / 4 ∧
    (1 / 2 : ℝ) * screenProbability θ ketPlus + (1 / 2 : ℝ) * screenProbability θ ketMinus = 1 / 2 :=
  ⟨signal_effect_invariance ρ P F hP hc, conditional_plus, conditional_minus,
    two_path_interference θ, aggregate_fringe θ⟩

end QBDMathlib.Ch15
```

**Verification Summary:**

The Lean 4 kernel with Mathlib proves exact invariance of the reduced signal state and all signal measurement probabilities under any complete projective idler measurement, unifying conditional quantum-eraser fringe sorting with strict no-signaling. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Conditional State Preparation & No-Signaling** <Ref id="15.5.2" label="§15.5.2" />.

---

### 15.5.Z Implications and Synthesis {#15.5.Z}

:::note[**Coherent Histories and Retrocausal Elimination**]
:::

The **History Ensemble** <Ref id="15.5.1" label="§15.5.1" /> and **Conditional State Preparation & No-Signaling** <Ref id="15.5.2" label="§15.5.2" /> dissolve the delayed-choice quantum eraser without surrendering either quantum interference or causal directionality. Under **Interference Obstruction to Dephased Histories** <Ref id="15.5.3" label="§15.5.3" />, the exact off-diagonal projector cross term separates coherent unitary evolution from intermediate path dephasing, showing why classical path mixtures cannot account for the experiment. Conditioning on a positive-probability terminal idler record defines a unique, idempotent normalized state projection, while **Sub-Ensemble Correlation Sorting** <Ref id="15.5.5" label="§15.5.5" /> and its numerical verification resolve two equal-weight signal sub-ensembles carrying opposite, unit-visibility interference fringes whose sum cancels identically to a flat distribution.

Physically, this eliminates retrocausality at its root. A late idler choice never rewrites a single dot already registered on the signal screen; it acts strictly as a classical sorting key applied after joint records are brought together. Whenever the idler basis erases which-path information, coincidence sorting reveals crisp complementary fringes hidden inside the unconditioned data, yet an observer inspecting the signal detector alone sees the exact same featureless marginal regardless of how or when the idler is measured. The directed causal graph remains completely forward-evolving while joint boundary amplitudes retain full quantum coherence.

Both spatial entanglement and temporal delayed choice now obey one unified rule: shared quantum correlations live across topological interfaces, while local observables respect strict no-signaling. We now scale that interface from a single Bell bridge to a macroscopic boundary in Chapter 16, asking how a holographic tensor code bounds bulk entropy and reconstructs interior geometry from boundary data alone.

---

## 15.6 Formal Synthesis {#15.6}

:::note[**End of Chapter 15**]
:::

The structural bedrock of Chapter 15 decouples intrinsic graph adjacency from emergent bulk geometry through the **Bi-Metric Structure** <Ref id="15.1.2" label="§15.1.2" />. Directional-moment screening hides sparse topological bridges from coarse-grained geodesic lengths even as full-graph hop distance collapses to unity, while two commuting Pauli checks independently certify a conserved Bell state on the bridge. Across a separating bottleneck, edge-disjoint paths certify min-cut optimality, shortened pairwise distances strictly contract the Wasserstein-1 optimal-transport cost under **Transport Cost Reduction (ER = EPR)** <Ref id="15.3.1" label="§15.3.1" />, and independent cross-cut Bell pairs calibrate the geometric throat area directly to entanglement entropy.

Dynamic enforcement of relativistic causality polices every operational consequence of these topological bridges. Inside the four-setting Bell experiment, non-commuting Pauli observables on $|\Phi^+\rangle$ drive the CHSH score cleanly past the classical factorization wall to the Tsirelson ceiling $2\sqrt{2}$ without disturbing either local marginal. In quantum teleportation, Alice's Bell measurement maps the unknown state into four equiprobable Pauli frames whose unconditioned average is identically $I/2$, so full state recovery waits strictly on the subluminal two-bit classical key; independently, freely reduced braid words in the two-shear $\mathrm{SL}(2,\mathbb{Z})$ representation grow linearly in mean hyperbolic translation length at a positive Furstenberg slope. Across time, boundary-conditioned history projection resolves the delayed-choice quantum eraser into complementary interference sub-ensembles whose nonselective sum cancels to a flat marginal, eliminating retrocausality without sacrificing coherent interference.

The causal network stands revealed as a dual-layered stage in which smooth bulk geometry averages over local neighbors while sparse entanglement bridges wire distant regions directly together without ever opening a superluminal channel. Scaling that principle from a single throat to an entire spatial volume raises an immediate architectural question: how much information can a finite boundary encode, and when does it determine the physics of the interior? We turn directly to the holographic bounds and quantum error-correcting codes of Chapter 16, where causal tensor networks and calibrated horizons make the area-entropy correspondence exact.

---

### Table of Symbols

| Symbol | Description | Context / First Used |
| :--- | :--- | :--- |
| $A,B$ | Disjoint vertex sets | [§15.1.1](/monograph/stage/epr/15.1/#15.1.1) |
| $d_{\mathrm{topo}}$ | Full graph hop metric | [§15.1.2](/monograph/stage/epr/15.1/#15.1.2) |
| $d_g$ | Reconstructed bulk distance | [§15.1.2](/monograph/stage/epr/15.1/#15.1.2) |
| $S$ | CHSH expectation | [§15.2.1](/monograph/stage/epr/15.2/#15.2.1) |
| $W_1$ | Transport metric | [§15.3.4](/monograph/stage/epr/15.3/#15.3.4) |
| $N_{\mathrm{Bell}}$ | Independent cross-cut Bell-pair count | [§15.3.5](/monograph/stage/epr/15.3/#15.3.5) |
| $L(M_C)$ | Represented translation length | [§15.4.4](/monograph/stage/epr/15.4/#15.4.4) |
| $\rho_{AB}$ | Input to the boundary projection | [§15.5.1](/monograph/stage/epr/15.5/#15.5.1) |
| $\rho_{A\mid m}$ | Conditional signal state | [§15.5.4](/monograph/stage/epr/15.5/#15.5.4) |

{/* LEAN-LIBRARY-DEPENDENCIES:START */}

---

### Lean Library Dependencies

The following `QBD` and `QBDMathlib` modules are transitively imported by this chapter's Lean 4 formalizations and are not already printed in full in earlier subsections of this chapter.

#### `QBD.Ch15.Defs` (`code/lean/QBD/Ch15/Defs.lean`)

```lean
module

public import Init.Grind.Ring.Basic

@[expose] public section

namespace QBD.Ch15

def listProd [Mul A] [OfNat A 1] : List A → A
  | [] => 1
  | a :: as => a * listProd as

abbrev GridPoint (L : Nat) := Fin L × Fin L

def GridStep (p q : GridPoint L) : Prop :=
  ((p.1.val + 1 = q.1.val ∨ q.1.val + 1 = p.1.val) ∧ p.2 = q.2) ∨
  (p.1 = q.1 ∧ (p.2.val + 1 = q.2.val ∨ q.2.val + 1 = p.2.val))

theorem gridStep_symm {p q : GridPoint L} (h : GridStep p q) : GridStep q p := by
  rcases h with ⟨h, e⟩ | ⟨e, h⟩
  · exact Or.inl ⟨h.symm, e.symm⟩
  · exact Or.inr ⟨e.symm, h.symm⟩

inductive Path (adj : V → V → Prop) : V → V → Nat → Prop
  | nil (p) : Path adj p p 0
  | cons : adj p q → Path adj q r n → Path adj p r (n + 1)

theorem Path.append {adj : V → V → Prop} (first : Path adj p q n)
    (second : Path adj q r m) : Path adj p r (n + m) := by
  induction first with
  | nil => simpa using second
  | cons edge _ ih => simpa [Nat.succ_add] using Path.cons edge (ih second)

def Shortest (adj : V → V → Prop) (p q : V) (n : Nat) : Prop :=
  Path adj p q n ∧ ∀ m, Path adj p q m → n ≤ m

end QBD.Ch15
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

#### `QBDMathlib.Ch15.Defs` (`code/lean-mathlib/QBDMathlib/Ch15/Defs.lean`)

```lean
module

public import QBDMathlib.Core.Matrix
public import QBDMathlib.Core.QuantumGates
public import Mathlib.Analysis.Matrix.Order
public import Mathlib.LinearAlgebra.Matrix.Kronecker
public import Mathlib.Tactic

@[expose] public section

namespace QBDMathlib.Ch15

open QBDMathlib.Core.Matrix
open QBDMathlib.Core.QuantumGates
open Matrix
open scoped BigOperators

abbrev Qubit := Fin 2
abbrev PairIndex := Qubit × Qubit
abbrev OneQubit := Matrix Qubit Qubit ℂ
abbrev TwoQubit := Matrix PairIndex PairIndex ℂ

theorem tensor_mul {m n : Type*} [Fintype m] [Fintype n]
    (A C : Matrix m m ℂ) (B D : Matrix n n ℂ) :
    (A ⊗ₘ B) * (C ⊗ₘ D) = (A * C) ⊗ₘ (B * D) :=
  (Matrix.mul_kronecker_mul A C B D).symm

@[simp] theorem tensor_one {m n : Type*} [DecidableEq m] [DecidableEq n] [Fintype m] [Fintype n] :
    (1 : Matrix m m ℂ) ⊗ₘ (1 : Matrix n n ℂ) = 1 := Matrix.one_kronecker_one

theorem tensor_star {m n : Type*} [Fintype m] [Fintype n]
    (A : Matrix m m ℂ) (B : Matrix n n ℂ) :
    star (A ⊗ₘ B) = star A ⊗ₘ star B := by
  ext i j
  change star (A j.1 i.1 * B j.2 i.2) = star (A j.1 i.1) * star (B j.2 i.2)
  rw [star_mul, mul_comm]

def pauliI : OneQubit := 1
def pauliY : OneQubit := !![0, -Complex.I; Complex.I, 0]

theorem pauliX_sq : pauliX * pauliX = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [pauliX, Matrix.mul_apply, Fin.sum_univ_two, Matrix.one_apply]

theorem pauliY_sq : pauliY * pauliY = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [pauliY, Matrix.mul_apply, Fin.sum_univ_two, Matrix.one_apply, Complex.I_mul_I]

theorem pauliZ_sq : pauliZ * pauliZ = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [pauliZ, Matrix.mul_apply, Fin.sum_univ_two, Matrix.one_apply]

theorem pauliX_mul_Z : pauliX * pauliZ = (-Complex.I) • pauliY := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [pauliX, pauliY, pauliZ, Matrix.mul_apply, Fin.sum_univ_two, Complex.I_mul_I]

theorem pauliZ_mul_X : pauliZ * pauliX = -(pauliX * pauliZ) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [pauliX, pauliZ, Matrix.mul_apply, Fin.sum_univ_two]

theorem pauliI_star : star pauliI = pauliI := by simp [pauliI]

theorem pauliX_star : star pauliX = pauliX := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [pauliX, Matrix.star_apply]

theorem pauliY_star : star pauliY = pauliY := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [pauliY, Matrix.star_apply]

theorem pauliZ_star : star pauliZ = pauliZ := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [pauliZ, Matrix.star_apply]

theorem pauliX_trace : pauliX.trace = 0 := by simp [pauliX, Matrix.trace, Fin.sum_univ_two]
theorem pauliY_trace : pauliY.trace = 0 := by simp [pauliY, Matrix.trace, Fin.sum_univ_two]
theorem pauliZ_trace : pauliZ.trace = 0 := by simp [pauliZ, Matrix.trace, Fin.sum_univ_two]

noncomputable def bellScale : ℂ := ((Real.sqrt 2 : ℝ) : ℂ)⁻¹

theorem bellScale_star : star bellScale = bellScale := by simp [bellScale]

theorem bellScale_conj : (starRingEnd ℂ) bellScale = bellScale := bellScale_star

theorem bellScale_ne_zero : bellScale ≠ 0 := by
  unfold bellScale
  exact inv_ne_zero (Complex.ofReal_ne_zero.mpr (Real.sqrt_pos.mpr (by norm_num)).ne')

theorem bellScale_mul_self : bellScale * bellScale = (1 / 2 : ℂ) := by
  have h : ((Real.sqrt 2 : ℝ) : ℂ) ^ 2 = 2 := by
    exact_mod_cast Real.sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num)
  rw [bellScale, ← mul_inv, ← pow_two, h, one_div]

theorem ketPlus_eq_bellScale : ketPlus = ![bellScale, bellScale] := rfl

noncomputable def phiPlus (i : PairIndex) : ℂ :=
  if i.1 = i.2 then bellScale else 0

def outer {n : Type*} (u : n → ℂ) : Matrix n n ℂ :=
  fun i j => u i * star (u j)

noncomputable def rhoPhiPlus : TwoQubit := outer phiPlus

def partialTraceB (ρ : TwoQubit) : OneQubit := fun i j => ∑ b, ρ (i, b) (j, b)
def partialTraceA (ρ : TwoQubit) : OneQubit := fun i j => ∑ a, ρ (a, i) (a, j)

def expectation {n : Type*} [Fintype n] (ψ : n → ℂ) (A : Matrix n n ℂ) : ℂ :=
  star ψ ⬝ᵥ (A *ᵥ ψ)

end QBDMathlib.Ch15
```

{/* LEAN-LIBRARY-DEPENDENCIES:END */}

\newpage
# References

### 11. **Aoun, R., & Sert, Ç. (2021).** {#A.11}
**"Law of large numbers for the spectral radius of random matrix products"**
- *arXiv:1908.07469, version 3.*
    * **Link:** [https://arxiv.org/abs/1908.07469](https://arxiv.org/abs/1908.07469)


**Overview:**
Proves a spectral-radius law of large numbers for products of independent identically distributed matrices with logarithmic moment hypotheses.

**Relevance to QBD:**
The strong law applies to the independent excursions in the reduced-word comparison of Section 15.4.4.

---

### 63. **Furstenberg, H. (1963).** {#A.63}
**"Noncommuting random products"**
- *Transactions of the American Mathematical Society, 108, 377–428.*
    * **Link:** [https://doi.org/10.1090/S0002-9947-1963-0171311-4](https://doi.org/10.1090/S0002-9947-1963-0171311-4)


**Overview:**
Establishes positivity of the top exponent for suitable noncompact irreducible matrix products.

**Relevance to QBD:**
The two shear generators verify the positivity hypotheses for the excursion law in Section 15.4.4.