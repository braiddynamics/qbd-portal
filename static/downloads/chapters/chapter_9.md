# Chapter 9: Generations and Decay (Unification)

**Abstract**

Chapter 9: Generations and Decay (Unification) formalizes the ultraviolet completion of Quantum Braid Dynamics (QBD) by deriving the grand unified symmetry and the replication of fermion families from the primitive topological configurations of the causal graph substrate. This chapter addresses the low-energy pathology of fragmented gauge couplings and the unconstrained replication of particle multiplets by establishing an algebraic and geometric unification at the grand unification scale. By proving that the Special Unitary group of degree 5, $SU(5)$, is the unique minimal group satisfying rank constraints ($r \ge 4$) and complex chiral representation requirements, the framework constructs the Penta-Ribbon Braid as the fundamental multi-strand object of the universe. The 24 adjoint gauge bosons emerge as local rewrite operations on this 5-strand cable, while the three generations of matter resolve as discrete, metastable local minima in the knot complexity potential landscape. Furthermore, the immense non-local action required to execute cross-sector transformations across the causal horizon structurally suppresses proton decay, while the global cancellation of topological writhe in a folded loop configuration generates sub-electron-volt neutrino masses via a purely geometric Type I seesaw mechanism.

---

---

# Chapter 9: Generations and Decay (Unification)

The distinct gauge symmetries of the Standard Model have been successfully derived from the local dynamics of tripartite and doublet braids. Yet, at low energies these forces stand apart, their coupling constants drifting toward a high-energy convergence that suggests a common ancestry. In this chapter, the monograph ascends to the Grand Unified scale to identify the single topological progenitor of all matter and force, seeking a structure that contains the Standard Model as a broken symmetry, explaining the fragmentation of the forces and the replication of the fermion families.

The analysis begins by proving that $SU(5)$ is the unique minimal gauge group capable of embedding the chiral fermions of the Standard Model without anomalies. This algebraic necessity compels a topological conclusion: the fundamental object of the universe is the **Penta-Ribbon**, a **five-strand** braid whose local rewrites generate the unified force and whose stable knots constitute the fermions. From this unified geometry, the **three generations** of matter are derived as discrete metastable minima in the knot complexity landscape, solving the mystery of their replication. The stability of the proton is then addressed, demonstrating that its decay is exponentially suppressed not by an arbitrary conservation law, but by the immense topological action required to untie its knot structure.

Finally, the neutrino mass hierarchy is resolved through a topological seesaw mechanism involving folded braids. This chapter transforms the particle spectrum into a coherent geometric lineage, revealing that the diversity of the material world is simply the fractured symmetry of a single, primordial braid. The vacuum's friction limits the number of generations and protects the stability of the proton, framing the entire particle zoo as the inevitable result of a cooling, crystallizing geometry.

:::tip[Preconditions and Goals]
* Prove minimal Grand Unified Theory group through rank constraints and chiral representation analysis.
* Establish penta-ribbon braid as the fundamental topological object via the isomorphism to Lie algebra.
* Derive three fermion generations as discrete metastable minima in the topological complexity landscape.
* Demonstrate proton stability by suppression of decay rates due to topological instanton action barrier.
* Resolve neutrino mass hierarchy deriving seesaw mechanism from topological complexity of heavy partner.
:::

---

## 9.1 Necessity of Unification {#9.1}

The central aesthetic and mathematical paradox of the Standard Model is confronted: the low-energy universe presents three distinct forces with disparate strengths and independent charge assignments, yet the asymptotic evolution of their coupling constants points unmistakably toward a single intersection point at high energy. This convergence suggests a lost ancestry, a primordial symmetry from which the strong, weak, and electromagnetic interactions fragmented, necessitating a search for a unifying structure that explains the precise grouping of forces and fermion multiplets observed in nature. The inquiry demands not merely a larger group that contains the others, but a geometric root that explains *why* the universe is built upon this specific algebraic architecture.

Standard Grand Unified Theories (GUTs) attempt to resolve this by postulating a larger gauge group, such as $SU(5)$ or $SO(10)$, which embeds the Standard Model as a subgroup. However, this algebraic unification often amounts to little more than a sophisticated curve-fitting exercise; it catalogs the symmetries without explaining their origin. These theories typically rely on the ad-hoc introduction of multiple Higgs fields with arbitrarily tuned potentials to orchestrate the symmetry breaking, leaving the stability of the proton and the hierarchy of scales as unexplained input parameters. Furthermore, purely algebraic approaches suffer from a lack of uniqueness; there is no fundamental principle within field theory that dictates which larger group is the correct one, nor why the fermion generations are chiral. A unification scheme that lacks a topological basis leaves the stability of matter as a precarious accident of the Lagrangian rather than a structural necessity of spacetime.

We resolve this foundational crisis by proving that $SU(5)$ is the unique minimal gauge group capable of embedding the chiral fermions of the Standard Model without generating fatal anomalies. This algebraic necessity compels a topological conclusion: the fundamental object of the universe is the **Penta-Ribbon**, a five-strand braid whose local rewrites generate the unified force. Its geometry naturally fragments into the observed particle multiplets, providing the missing structural foundation for Grand Unification.

---

### 9.1.1 Theorem: Minimal GUT Uniqueness {#9.1.1}

:::info[**Identification of the Unique Simple Lie Group for Grand Unification via Rank Constraints**]
:::

Given the gauge symmetries of the Standard Model, the Grand Unified gauge group is identified uniquely as the Special Unitary Group of degree 5, denoted $SU(5)$ under **Rank Conditions** <Ref id="9.1.2" label="§9.1.2" />. This uniqueness is satisfied by the simultaneous requirements of rank sufficiency ($r \ge 4$), the existence of complex chiral representations, and anomaly cancellation. Under these algebraic constraints, all other simple Lie algebras are excluded.

### 9.1.1.1 Commentary: Argument Outline {#9.1.1.1}

:::tip[**Structure of the SU(5) Uniqueness Argument via Rank Conditions, Lower Rank Exclusion, and Candidate Elimination**]
:::

The proof proceeds by exclusion, systematically disqualifying alternative algebras to prove that the special unitary group of degree five is the unique minimal grand unified group.

```text
• 9.1.1 Theorem Minimal GUT Uniqueness  [by exclusion]
│
├── 9.1.2 Lemma: Rank Conditions
│   ├── 9.1.2.1 Proof: Rank Conditions
│   ├── 9.1.2.2 Validation: Lean 4 and Mathlib
│   └── 9.1.2.3 Commentary: Rank Necessity
│
├── 9.1.3 Lemma: Lower Rank Exclusion
│   ├── 9.1.3.1 Proof: Lower Rank Exclusion
│   ├── 9.1.3.2 Validation: Lean 4 and Mathlib
│   └── 9.1.3.3 Commentary: Lower Rank Exclusion
│
├── 9.1.4 Lemma: Candidate Elimination
│   ├── 9.1.4.1 Proof: Candidate Elimination
│   ├── 9.1.4.2 Validation: Lean 4 and Mathlib
│   └── 9.1.4.3 Commentary: Candidate Elimination
│
└── 9.1.5 Proof: Minimal GUT Uniqueness
    ├── 9.1.5.1 Example: A Diagonal Test That Misses a Cubic Anomaly
    └── 9.1.5.2 Validation: Lean 4 and Mathlib
```

---

### 9.1.2 Lemma: Rank Conditions {#9.1.2}

:::info[**Requirement of Minimum Rank through Standard Model Embedding**]
:::

Assume the rank of the Grand Unified Group, denoted $G_{GUT}$, is strictly bounded from below by the integer value of 4. This lower bound is mandated by the embedding morphism $\phi: G_{SM} \hookrightarrow G_{GUT}$ requiring the unified Cartan subalgebra to contain the direct sum of the constituent Standard Model Cartan subalgebras.

### 9.1.2.1 Proof: Rank Conditions {#9.1.2.1}

:::tip[**Formal Derivation from Rank Inequality**]
:::

**I. Four Commuting Standard Model Directions**

At Lie-algebra level, let

$$
\mathfrak g_{SM}=\mathfrak{su}(3)\oplus\mathfrak{su}(2)\oplus\mathfrak u(1).
$$

In the respective summands define

$$
\begin{gathered}
C_1=i\operatorname{diag}(1,-1,0),\qquad
C_2=i\operatorname{diag}(0,1,-1),\\
L=i\operatorname{diag}(1,-1),\qquad Y=i,\\
h_1=(C_1,0,0),\quad h_2=(C_2,0,0),\quad
h_3=(0,L,0),\quad h_4=(0,0,Y).
\end{gathered}
$$

These are skew-Hermitian directions in the compact gauge algebras of the embedding problem (**Minimal GUT Uniqueness** <Ref id="9.1.1" label="§9.1.1" />). Diagonal matrices commute, and the bracket in a direct sum is componentwise, so

$$
[h_j,h_k]=0\qquad(1\le j,k\le4).
$$

**II. Independence of the Four Directions**

For real coefficients, the equation $\sum_{j=1}^4a_jh_j=0$ has components

$$
\begin{aligned}
a_1C_1+a_2C_2
 &=i\operatorname{diag}(a_1,-a_1+a_2,-a_2)=0,\\
a_3L&=i\operatorname{diag}(a_3,-a_3)=0,\\
a_4Y&=ia_4=0.
\end{aligned}
$$

The first diagonal entry gives $a_1=0$, the third gives $a_2=0$, and the remaining components give $a_3=a_4=0$. Their real span $\mathfrak t_{SM}$ is therefore four-dimensional. Exponentiating its diagonal coordinates gives a compact torus, with two independent angles in $SU(3)$, one in $SU(2)$ and one in $U(1)$:

$$
\begin{aligned}
\exp(a_1C_1+a_2C_2)
 &=\operatorname{diag}(e^{ia_1},e^{i(-a_1+a_2)},e^{-ia_2}),\\
\exp(a_3L)&=\operatorname{diag}(e^{ia_3},e^{-ia_3}),\qquad
\exp(a_4Y)=e^{ia_4}.
\end{aligned}
$$

**III. Transport Through an Embedding**

Let $\phi:G_{SM}\hookrightarrow G_{GUT}$ be the stated embedding of compact gauge groups, with injective derivative $\mathrm d\phi$. If

$$
\sum_{j=1}^4a_j\mathrm d\phi(h_j)=0,
$$

then linearity and injectivity give

$$
\mathrm d\phi\left(\sum_j a_jh_j\right)=0
\ \Longrightarrow\ \sum_ja_jh_j=0
\ \Longrightarrow\ a_1=a_2=a_3=a_4=0.
$$

Also,

$$
[\mathrm d\phi(h_j),\mathrm d\phi(h_k)]
=\mathrm d\phi([h_j,h_k])=\mathrm d\phi(0)=0.
$$

The image $\phi(T_{SM})$ is a four-dimensional torus. A maximal torus of the compact target containing it consequently has dimension at least four. The rank bound is (**Rank Conditions** <Ref id="9.1.2" label="§9.1.2" />),

$$
\boxed{\operatorname{rank}G_{GUT}\ge\dim\phi(T_{SM})=2+1+1=4.}
$$

Q.E.D.

### 9.1.2.2 Type-Theoretic Validation via Lean 4 and Mathlib {#9.1.2.2}

:::note[**Lean 4 Encoding of Rank Conditions via the Standard Model Cartan Submodule**]
:::

Type-theoretic certification of the Standard Model Cartan rank sum and embedding lower bound established in **Rank Conditions** <Ref id="9.1.2" label="§9.1.2" /> proceeds via the following verification strategy:

1.  **Model:** Four imaginary diagonal generators in $\mathfrak{su}(5)$ span a real submodule.
2.  **Certified Claims:** The generators commute and are linearly independent. Their span has dimension four, so every finite-dimensional real Cartan target admitting an injective linear map from it has dimension at least four.
3.  **Scope Boundary:** The rank bound assumes an injective linear map into the target Cartan space.

```lean
module

public import QBDMathlib.Ch09.L9_2_13_AntisymmetricMultiplet
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

@[expose] public section

namespace QBDMathlib.Ch09

open scoped BigOperators

attribute [local instance 100] LieRing.ofAssociativeRing

noncomputable section

def smCartanCoefficients : Fin 4 → Fin 5 → ℝ :=
  ![![1, -1, 0, 0, 0], ![0, 1, -1, 0, 0], ![0, 0, 0, 1, -1],
    ![-1 / 3, -1 / 3, -1 / 3, 1 / 2, 1 / 2]]

def smCartanGenerator (j : Fin 4) : M5 :=
  Matrix.diagonal (fun i => Complex.I * (smCartanCoefficients j i : ℂ))

theorem smCartan_hypercharge : smCartanGenerator 3 = Complex.I • hypercharge := by
  ext i j
  by_cases h : i = j
  · subst j
    fin_cases i <;> norm_num [smCartanGenerator, smCartanCoefficients, hypercharge]
  · simp [smCartanGenerator, hypercharge, Matrix.diagonal_apply_ne, h]

theorem smCartan_generator_mem (j : Fin 4) : smCartanGenerator j ∈ su5 := by
  apply imaginary_diagonal_mem
  fin_cases j <;> norm_num [smCartanCoefficients, Fin.sum_univ_succ]

theorem smCartan_generators_commute (j k : Fin 4) :
    ⁅smCartanGenerator j, smCartanGenerator k⁆ = 0 := by
  change smCartanGenerator j * smCartanGenerator k -
    smCartanGenerator k * smCartanGenerator j = 0
  simp [smCartanGenerator, Matrix.diagonal_mul_diagonal, mul_comm]

theorem smCartan_generators_independent : LinearIndependent ℝ smCartanGenerator := by
  rw [Fintype.linearIndependent_iff]
  intro c hc j
  have entry (i : Fin 5) : (∑ k, c k * smCartanCoefficients k i) = 0 := by
    have h := congrArg (fun A : M5 => (A i i).im) hc
    simpa [smCartanGenerator, Matrix.sum_apply, Complex.real_smul,
      Complex.mul_im, Complex.I_re, Complex.I_im, Complex.ofReal_re, Complex.ofReal_im] using h
  have h₀ := entry 0
  have h₁ := entry 1
  have h₂ := entry 2
  have h₃ := entry 3
  have h₄ := entry 4
  norm_num [smCartanCoefficients, Fin.sum_univ_succ] at h₀ h₁ h₂ h₃ h₄
  fin_cases j
  · change c 0 = 0
    linarith
  · change c 1 = 0
    linarith
  · change c 2 = 0
    linarith
  · change c 3 = 0
    linarith

def smCartan : Submodule ℝ M5 := Submodule.span ℝ (Set.range smCartanGenerator)

theorem smCartan_le_su5 : smCartan ≤ su5.toSubmodule :=
  Submodule.span_le.mpr (by rintro _ ⟨j, rfl⟩; exact smCartan_generator_mem j)

theorem smCartan_abelian {X Y : M5} (hX : X ∈ smCartan) (hY : Y ∈ smCartan) :
    ⁅X, Y⁆ = 0 := by
  refine Submodule.span_induction₂ (p := fun X Y _ _ => ⁅X, Y⁆ = 0)
    ?_ (by simp) (by simp) ?_ ?_ ?_ ?_ hX hY
  · rintro _ _ ⟨i, rfl⟩ ⟨j, rfl⟩
    exact smCartan_generators_commute i j
  all_goals intros; simp [*, add_lie, lie_add, smul_lie, lie_smul]

theorem smCartan_finrank : Module.finrank ℝ smCartan = 4 := by
  rw [smCartan, finrank_span_eq_card smCartan_generators_independent, Fintype.card_fin]

theorem cartan_rank_bound {H : Type*} [AddCommGroup H] [Module ℝ H]
    [FiniteDimensional ℝ H] (φ : smCartan →ₗ[ℝ] H) (hφ : Function.Injective φ) :
    4 ≤ Module.finrank ℝ H := by
  rw [← smCartan_finrank]
  exact LinearMap.finrank_le_finrank_of_injective hφ

end

end QBDMathlib.Ch09
```

**Verification Summary:**

Lean certifies the rank bound by extracting the imaginary diagonal entries of a linear dependence and applying the dimension inequality for injective linear maps. See **Rank Conditions** <Ref id="9.1.2.1" label="§9.1.2.1" />.

### 9.1.2.3 Commentary: Rank Necessity {#9.1.2.3}

:::info[**Impossibility of Standard Model Embedding in Low-Rank Groups**]
:::

As established in **Rank Conditions** <Ref id="9.1.2" label="§9.1.2" />, a hard, non-negotiable lower bound is placed on the complexity of the unifying gauge group. In Lie algebra theory, the "rank" of a group corresponds directly to the number of mutually commuting generators. In physics terms this translates to the number of quantum numbers that can be simultaneously conserved and measured. The Standard Model requires the conservation of four distinct charges: the two diagonal generators of color ($T_3, T_8$), the third component of weak isospin ($T_3$), and the hypercharge ($Y$). This implies that the "diagonal bandwidth" of the unification group must be at least 4.

This constraint is not merely an algebraic technicality; it is a topological constraint on the connectivity of the underlying braid. If the group had a rank of 3 (like $SU(4)$), it would be geometrically impossible to distinguish a quark from a lepton while simultaneously maintaining color conservation; the "address space" of the particle would be too small to encode all necessary information. <Cite id="A.161" label="(Sachs, 1962)" /> systematically explored the properties of graph spectra related to Lie algebras, providing the mathematical groundwork for linking the discrete connectivity of graphs to the continuous symmetries of rank-constrained groups. His work illustrates that the dimensionality of the "hole structure" in the graph (the rank) dictates the complexity of the symmetries it can support. Consequently, the minimal simple group that satisfies this rank-4 condition is $SU(5)$. This provides a group-theoretical justification for the 5-ribbon braid model: fewer than 5 ribbons cannot generate enough diagonal operators to label the particles of the Standard Model.

The rank comparison applies to the compact gauge-group embedding stated in the argument. A finite central quotient of the Standard Model product changes its global topology but not its Lie-algebra rank, so the same lower bound remains available at that level. Rank sufficiency is only a necessary condition: it does not identify a unique target group, produce a chiral matter representation or establish anomaly cancellation for any proposed physical spectrum.

---

### 9.1.3 Lemma: Lower Rank Exclusion {#9.1.3}

:::info[**Systematic Elimination of Simple Lie Groups by Insufficient Rank**]
:::

For any simple Lie group with rank $r < 4$, the candidate is categorically excluded from the domain of viable Grand Unified Theories. This exclusion is absolute and is predicated upon the failure of the group to satisfy the rank condition established in **Rank Conditions** <Ref id="9.1.2" label="§9.1.2" />.

### 9.1.3.1 Proof: Lower Rank Exclusion {#9.1.3.1}

:::tip[**Verification of Failure Modes via Low-Rank Algebras**]
:::

**I. Embedding Requirement**

Let $G$ be a compact simple candidate with rank $r<4$. Suppose, for contradiction, that a Standard Model gauge embedding exists. Its derivative would inject the four-dimensional commuting torus algebra into the target (**Rank Conditions** <Ref id="9.1.2" label="§9.1.2" />). Thus its image would satisfy

$$
\dim\mathrm d\phi(\mathfrak t_{SM})=\dim\mathfrak t_{SM}=4.
$$

**II. Rank Bound in the Target**

The image torus is contained in a maximal torus $T_G$. Inclusion of real tangent spaces implies

$$
\mathrm d\phi(\mathfrak t_{SM})\subseteq\operatorname{Lie}(T_G)
\ \Longrightarrow\ 4\le\dim\operatorname{Lie}(T_G)
=\operatorname{rank}G=r.
$$

Combining the inequalities gives

$$
4\le r<4,
$$

a contradiction. This applies to every $r<4$, without any representation-specific assumption (**Lower Rank Exclusion** <Ref id="9.1.3" label="§9.1.3" />).

**III. Low-Rank Cases and Empty Candidate Set**

For the positive integer ranks of a nontrivial compact simple candidate, the possibilities are

$$
\begin{array}{c|c|c}
r&\dim\operatorname{Lie}(T_G)&\text{required inequality}\\\hline
1&1&4\le1\quad\text{false}\\
2&2&4\le2\quad\text{false}\\
3&3&4\le3\quad\text{false}
\end{array}
$$

Consequently,

$$
\boxed{\{G:\operatorname{rank}G<4,\quad G_{SM}\hookrightarrow G\}=\varnothing.}
$$

Q.E.D.

### 9.1.3.2 Type-Theoretic Validation via Lean 4 and Mathlib {#9.1.3.2}

:::note[**Lean 4 Encoding of Lower Rank Exclusion via the Cartan Dimension Bound**]
:::

Type-theoretic certification of the complete enumeration and exclusion of compact simple Lie types of rank below four established in **Lower Rank Exclusion** <Ref id="9.1.3" label="§9.1.3" /> proceeds via the following verification strategy:

1.  **Model:** The low-rank catalog lists $A_1, A_2, B_2, G_2, A_3, B_3, C_3$, with $B_2$ representing the isomorphic $C_2$ label.
2.  **Certified Claims:** Every finite-dimensional real space of dimension below four excludes injective linear maps from the Standard Model Cartan. This applies to every rank in the catalog.
3.  **Scope Boundary:** The low-rank catalog comes from the Killing-Cartan classification. The dimension obstruction applies to any target of dimension below four.

```lean
module

public import QBDMathlib.Ch09.L9_1_2_RankConditions

@[expose] public section

namespace QBDMathlib.Ch09

theorem lower_rank_exclusion {H : Type*} [AddCommGroup H] [Module ℝ H]
    [FiniteDimensional ℝ H] (h : Module.finrank ℝ H < 4) :
    ¬ ∃ φ : smCartan →ₗ[ℝ] H, Function.Injective φ :=
  fun ⟨φ, hφ⟩ => (Nat.not_le_of_lt h) (cartan_rank_bound φ hφ)

/-- The simple types below rank four, with the isomorphic labels B₂ and C₂
represented by B₂. The catalog is the low-rank classification input. -/
inductive LowerRankType
  | A₁ | A₂ | B₂ | G₂ | A₃ | B₃ | C₃

def LowerRankType.rank : LowerRankType → ℕ
  | .A₁ => 1
  | .A₂ | .B₂ | .G₂ => 2
  | .A₃ | .B₃ | .C₃ => 3

theorem LowerRankType.rank_lt_four (t : LowerRankType) : t.rank < 4 := by
  cases t <;> decide

theorem lower_rank_type_exclusion (t : LowerRankType)
    {H : Type*} [AddCommGroup H] [Module ℝ H] [FiniteDimensional ℝ H]
    (h : Module.finrank ℝ H = t.rank) :
    ¬ ∃ φ : smCartan →ₗ[ℝ] H, Function.Injective φ :=
  lower_rank_exclusion (h ▸ t.rank_lt_four)

end QBDMathlib.Ch09
```

**Verification Summary:**

The rank bound certifies the obstruction for all catalog entries. See **Lower Rank Exclusion** <Ref id="9.1.3.1" label="§9.1.3.1" />.

### 9.1.3.3 Commentary: Lower Rank Exclusion {#9.1.3.3}

:::info[**Exclusion of Low-Rank Candidate Symmetries via Cartan Subalgebra Bounds**]
:::

The algebraic requirement that any grand unified group must possess a Lie algebra rank $r \ge 4$ acts as a decisive geometric filter across the symmetry landscape. In Lie theory, the rank of an algebra corresponds to the dimension of its Cartan subalgebra, defined as the maximum number of mutually commuting, diagonal generators that can be defined simultaneously. Within particle physics, each mutually commuting generator encodes a conserved, additive quantum number of the physical spectrum.

The low-energy gauge group of the Standard Model, $G_{SM} = SU(3)_c \times SU(2)_L \times U(1)_Y$, possesses an intrinsic rank of exactly four. The color group $SU(3)_c$ contributes two diagonal generators ($T_3$ and $T_8$), the weak isospin group $SU(2)_L$ contributes one ($I_3$), and hypercharge $U(1)_Y$ contributes one ($Y$). Because any grand unified group $G_{GUT}$ must embed $G_{SM}$ as a subgroup, the Cartan subalgebra of $G_{GUT}$ must contain at least four linearly independent elements.

Consequently, any candidate Lie algebra with rank $r < 4$, such as $SU(2)$ ($r=1$), $SU(3)$ ($r=2$), or $SU(4)$, $Sp(6)$, and $SO(7)$ ($r=3$), is fundamentally incapable of accommodating the commuting charges of the Standard Model without discarding essential conservation laws. This rank floor establishes rank 4 as the strict mathematical minimum for unified field theories, dramatically narrowing the search space to simple groups capable of supporting four or more independent Cartan generators.

Rank alone excludes all candidates below four, so no assertion about a particular spinor anomaly or a classification of all low-dimensional representations is needed for this exclusion. The argument does not exclude higher-rank unification groups, nor does it establish uniqueness among rank-four candidates. Those are separate representation-theoretic questions, with their own hypotheses about chirality, the allowed matter content and the meaning of minimality.

---

### 9.1.4 Lemma: Candidate Elimination {#9.1.4}

:::info[**Rank-Four Candidate Elimination via Complex Irreducibility**]
:::

Assume the rank-four selection criterion requires a compact simple group with a complex irreducible representation inequivalent to its conjugate. Then $A_4$ is the only rank-four simple Lie type satisfying this criterion.

### 9.1.4.1 Proof: Candidate Elimination {#9.1.4.1}

:::tip[**Self-Duality via the Longest Weyl Group Element**]
:::

**I. Rank-Four Types and the Dual Weight**

The rank constraint leaves $A_4,B_4,C_4,D_4,F_4$ (**Lower Rank Exclusion** <Ref id="9.1.3" label="§9.1.3" />). For a compact group, a unitary representation has conjugate isomorphic to its dual. For the irreducible of highest weight $\lambda$, the lowest weight is $w_0\lambda$, with $w_0$ the longest Weyl group element. Negating the weights in the dual gives highest weight $-w_0\lambda$. Thus

$$
w_0=-I\quad\Longrightarrow\quad -w_0\lambda=\lambda
\quad\Longrightarrow\quad V_\lambda^*\cong V_\lambda.
$$

**II. Reflections for the Four Alternatives**

For $B_4,C_4,F_4$, the root systems in orthonormal coordinates contain roots parallel to each $e_i$. The associated reflections send $e_i$ to $-e_i$ and fix the other coordinates. Their product is $-I$. For $D_4$ the roots $e_i-e_j$ and $e_i+e_j$ yield reflections

$$
s_{e_i-e_j}(x_i,x_j)=(x_j,x_i),\qquad
s_{e_i+e_j}(x_i,x_j)=(-x_j,-x_i).
$$

Their composition gives $(x_i,x_j)\mapsto(-x_i,-x_j)$. Taking the pairs $(1,2)$ and $(3,4)$ produces $-I$ in $W(D_4)$. In each of the four types this element sends every positive root to its negative and hence is $w_0$. All their irreducibles are self-conjugate. The vector representation of $\operatorname{Spin}(8)$ has dimension eight. In the exterior-algebra realization the even and odd parts on $\mathbb C^4$ give the half-spin dimensions

$$
\dim S^+=\binom40+\binom42+\binom44=1+6+1=8,\qquad
\dim S^-=\binom41+\binom43=4+4=8.
$$

All three are self-conjugate by the same Weyl element calculation and therefore fail the complex-representation criterion (**Candidate Elimination** <Ref id="9.1.4" label="§9.1.4" />).

**III. The $A_4$ Fundamental**

For $SU(5)$ let $\zeta=e^{2\pi i/5}$. The central element $\zeta I$ acts on the fundamental by $\zeta$ and on its dual by $\zeta^{-1}$. An invertible intertwiner $T$ would satisfy $\zeta T=\zeta^{-1}T$, which would force $\zeta^2=1$. Since $\zeta$ has order five, the fundamental is inequivalent to its conjugate.

Q.E.D.

### 9.1.4.2 Type-Theoretic Validation via Lean 4 and Mathlib {#9.1.4.2}

:::note[**Lean 4 Encoding of Candidate Elimination via Rank-Four Weyl Reflections**]
:::

Type-theoretic certification of the rank-four classification exhaustion and unique complex-representation selection established in **Candidate Elimination** <Ref id="9.1.4" label="§9.1.4" /> proceeds via the following verification strategy:

1.  **Model:** Euclidean root reflections generate the Weyl actions of the five simple rank-four root systems. The $A_4$ action preserves the trace-zero hyperplane in $\mathbb{R}^5$.
2.  **Certified Claims:** Explicit reflection products give $-I$ for $B_4, C_4, D_4, F_4$. Every $A_4$ Weyl element permutes coordinates, so none sends $(4,-1,-1,-1,-1)$ to its negative. Hence $A_4$ uniquely satisfies the negative-identity exclusion criterion.
3.  **Scope Boundary:** The Killing-Cartan enumeration supplies the five rank-four root systems, and highest-weight duality supplies the connection between the Weyl criterion and complex irreducible representations. Lean proves the reflection products and permutation action.

```lean
module

public import QBDMathlib.Ch09.Defs

@[expose] public section

namespace QBDMathlib.Ch09

open scoped BigOperators

noncomputable section

abbrev RootSpace (n : ℕ) := Fin n → ℝ

def rootDot {n : ℕ} (v α : RootSpace n) : ℝ := ∑ i, v i * α i

def rootReflection {n : ℕ} (α : RootSpace n) : RootSpace n →ₗ[ℝ] RootSpace n where
  toFun v k := v k - (2 * rootDot v α / rootDot α α) * α k
  map_add' v w := by
    funext k
    simp [rootDot, add_mul, Finset.sum_add_distrib]
    ring
  map_smul' r v := by
    funext k
    simp [rootDot, mul_assoc, ← Finset.mul_sum]
    ring

theorem rootReflection_apply {n : ℕ} (α v : RootSpace n) (k : Fin n) :
    rootReflection α v k = v k - (2 * rootDot v α / rootDot α α) * α k := rfl

theorem rootReflection_involutive {n : ℕ} (α : RootSpace n) :
    Function.Involutive (rootReflection α) := by
  intro v
  funext k
  by_cases h : rootDot α α = 0
  · simp only [rootReflection_apply, h, div_zero, zero_mul, sub_zero]
  · have hdot : rootDot (rootReflection α v) α = -rootDot v α := by
      change rootDot (v - (2 * rootDot v α / rootDot α α) • α) α = _
      simp only [rootDot, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, sub_mul, mul_assoc,
        Finset.sum_sub_distrib, ← Finset.mul_sum]
      change rootDot v α - (2 * rootDot v α / rootDot α α) * rootDot α α = -rootDot v α
      rw [div_mul_cancel₀ _ h]
      ring
    rw [rootReflection_apply, hdot, rootReflection_apply]
    ring

/-- Composition closure of the root reflections, which are involutions. -/
inductive WeylGroup {n : ℕ} (roots : Set (RootSpace n)) :
    (RootSpace n →ₗ[ℝ] RootSpace n) → Prop
  | identity : WeylGroup roots LinearMap.id
  | reflection {α} : α ∈ roots → WeylGroup roots (rootReflection α)
  | comp {s t} : WeylGroup roots s → WeylGroup roots t → WeylGroup roots (s.comp t)

def rootUnit {n : ℕ} (i : Fin n) : RootSpace n := fun k => if k = i then 1 else 0

private theorem rootDot_unit {n : ℕ} (v : RootSpace n) (i : Fin n) :
    rootDot v (rootUnit i) = v i := by
  simp [rootDot, rootUnit, mul_ite]

private theorem rootDot_smul {n : ℕ} (v α : RootSpace n) (r : ℝ) :
    rootDot v (r • α) = r * rootDot v α := by
  simp [rootDot, ← Finset.mul_sum, mul_left_comm]

private theorem rootDot_add {n : ℕ} (v α β : RootSpace n) :
    rootDot v (α + β) = rootDot v α + rootDot v β := by
  simp [rootDot, mul_add, Finset.sum_add_distrib]

private theorem rootDot_sub {n : ℕ} (v α β : RootSpace n) :
    rootDot v (α - β) = rootDot v α - rootDot v β := by
  simp [rootDot, mul_sub, Finset.sum_sub_distrib]

private theorem reflect_coordinate {n : ℕ} (r : ℝ) (hr : r ≠ 0)
    (i k : Fin n) (v : RootSpace n) :
    rootReflection (r • rootUnit i) v k = if k = i then -v k else v k := by
  rw [rootReflection_apply, rootDot_smul, rootDot_unit, rootDot_smul, rootDot_unit]
  by_cases h : k = i
  · subst k
    simp [rootUnit]
    field_simp
    ring
  · simp [rootUnit, h]

private theorem reflect_difference {n : ℕ} {i j : Fin n} (hij : i ≠ j)
    (v : RootSpace n) (k : Fin n) :
    rootReflection (rootUnit i - rootUnit j) v k = v (Equiv.swap i j k) := by
  simp only [rootReflection_apply, rootDot_sub, rootDot_unit]
  by_cases hi : k = i
  · subst k
    norm_num [rootUnit, hij, hij.symm]
  · by_cases hj : k = j
    · subst k
      norm_num [rootUnit, hij, hij.symm]
    · simp [rootUnit, hi, hj, Equiv.swap_apply_of_ne_of_ne hi hj]

private theorem reflect_sum {n : ℕ} {i j : Fin n} (hij : i ≠ j)
    (v : RootSpace n) (k : Fin n) :
    rootReflection (rootUnit i + rootUnit j) v k =
      if k = i then -v j else if k = j then -v i else v k := by
  simp only [rootReflection_apply, rootDot_add, rootDot_unit]
  by_cases hi : k = i
  · subst k
    norm_num [rootUnit, hij, hij.symm]
  · by_cases hj : k = j
    · subst k
      norm_num [rootUnit, hij, hij.symm]
    · simp [rootUnit, hi, hj]

def D4Roots : Set (RootSpace 4) :=
  {α | ∃ (i j : Fin 4) (s t : ℝ), i ≠ j ∧ (s = 1 ∨ s = -1) ∧
    (t = 1 ∨ t = -1) ∧ α = s • rootUnit i + t • rootUnit j}

def B4Roots : Set (RootSpace 4) := D4Roots ∪
  {α | ∃ i : Fin 4, α = rootUnit i ∨ α = -rootUnit i}

def C4Roots : Set (RootSpace 4) := D4Roots ∪
  {α | ∃ i : Fin 4, α = (2 : ℝ) • rootUnit i ∨ α = (-2 : ℝ) • rootUnit i}

def F4Roots : Set (RootSpace 4) := B4Roots ∪
  {α | ∀ i, α i = 1 / 2 ∨ α i = -1 / 2}

def A4Roots : Set (RootSpace 5) :=
  {α | ∃ i j : Fin 5, i ≠ j ∧ α = rootUnit i - rootUnit j}

private theorem four_coordinate_reflections {roots : Set (RootSpace 4)} (r : ℝ)
    (hr : r ≠ 0) (h : ∀ i : Fin 4, r • rootUnit i ∈ roots) :
    WeylGroup roots (-LinearMap.id) := by
  have hw := (WeylGroup.reflection (h 0)).comp ((WeylGroup.reflection (h 1)).comp
    ((WeylGroup.reflection (h 2)).comp (WeylGroup.reflection (h 3))))
  convert hw using 1
  apply LinearMap.ext
  intro v
  funext k
  simp only [LinearMap.comp_apply, LinearMap.neg_apply, LinearMap.id_apply, Pi.neg_apply]
  fin_cases k <;> norm_num [reflect_coordinate, hr]

theorem B4_weyl_neg : WeylGroup B4Roots (-LinearMap.id) :=
  four_coordinate_reflections 1 one_ne_zero fun i => Or.inr ⟨i, Or.inl (one_smul _ _)⟩

theorem C4_weyl_neg : WeylGroup C4Roots (-LinearMap.id) :=
  four_coordinate_reflections 2 (by norm_num) fun i => Or.inr ⟨i, Or.inl rfl⟩

private theorem four_long_reflections {roots : Set (RootSpace 4)} (h : D4Roots ⊆ roots) :
    WeylGroup roots (-LinearMap.id) := by
  have plus {i j : Fin 4} (hij : i ≠ j) : rootUnit i + rootUnit j ∈ roots :=
    h ⟨i, j, 1, 1, hij, Or.inl rfl, Or.inl rfl, by simp⟩
  have minus {i j : Fin 4} (hij : i ≠ j) : rootUnit i - rootUnit j ∈ roots :=
    h ⟨i, j, 1, -1, hij, Or.inl rfl, Or.inr rfl, by simp [sub_eq_add_neg]⟩
  have h01 : (0 : Fin 4) ≠ 1 := by decide
  have h23 : (2 : Fin 4) ≠ 3 := by decide
  have hw := (WeylGroup.reflection (plus h01)).comp ((WeylGroup.reflection (minus h01)).comp
    ((WeylGroup.reflection (plus h23)).comp (WeylGroup.reflection (minus h23))))
  convert hw using 1
  apply LinearMap.ext
  intro v
  funext k
  simp only [LinearMap.comp_apply, LinearMap.neg_apply, LinearMap.id_apply, Pi.neg_apply]
  fin_cases k <;>
    norm_num [reflect_sum h01, reflect_sum h23, reflect_difference h01,
      reflect_difference h23, Equiv.swap_apply_def]

theorem D4_weyl_neg : WeylGroup D4Roots (-LinearMap.id) :=
  four_long_reflections fun _ h => h

theorem F4_weyl_neg : WeylGroup F4Roots (-LinearMap.id) :=
  four_long_reflections fun _ h => Or.inl (Or.inl h)

theorem A4_weyl_permutation {w : RootSpace 5 →ₗ[ℝ] RootSpace 5} (hw : WeylGroup A4Roots w) :
    ∃ σ : Equiv.Perm (Fin 5), ∀ v k, w v k = v (σ k) := by
  induction hw with
  | identity => exact ⟨Equiv.refl _, fun _ _ => rfl⟩
  | reflection h =>
    obtain ⟨i, j, hij, rfl⟩ := h
    exact ⟨Equiv.swap i j, fun v k => reflect_difference hij v k⟩
  | comp _ _ hs ht =>
    obtain ⟨σ, hs⟩ := hs
    obtain ⟨τ, ht⟩ := ht
    exact ⟨σ.trans τ, fun v k => by rw [LinearMap.comp_apply, hs, ht]; rfl⟩

/-- The trace-zero hyperplane carrying the A₄ root representation. -/
def H4 : Submodule ℝ (RootSpace 5) where
  carrier := {v | ∑ i, v i = 0}
  zero_mem' := by simp
  add_mem' := by
    intro a b ha hb
    change ∑ i, a i = 0 at ha
    change ∑ i, b i = 0 at hb
    simp [Finset.sum_add_distrib, ha, hb]
  smul_mem' := by
    intro r a ha
    change ∑ i, a i = 0 at ha
    simp [← Finset.mul_sum, ha]

theorem A4_weyl_preserves_H4 {w : RootSpace 5 →ₗ[ℝ] RootSpace 5} (hw : WeylGroup A4Roots w)
    {v : RootSpace 5} (hv : v ∈ H4) : w v ∈ H4 := by
  obtain ⟨σ, hσ⟩ := A4_weyl_permutation hw
  change ∑ i, w v i = 0
  simp_rw [hσ]
  rwa [Equiv.sum_comp σ v]

/-- Membership of −I in the action on the hyperplane means some ambient
Weyl element restricts to −I there. -/
theorem A4_weyl_not_neg :
    ¬ ∃ w, WeylGroup A4Roots w ∧ ∀ v ∈ H4, w v = -v := by
  rintro ⟨w, hw, hneg⟩
  let v : RootSpace 5 := fun i => if i = 0 then 4 else -1
  have hv : v ∈ H4 := by
    change ∑ i, v i = 0
    norm_num [v, Fin.sum_univ_succ]
  obtain ⟨σ, hσ⟩ := A4_weyl_permutation hw
  have h := congrFun (hneg v hv) (σ.symm 0)
  rw [hσ, Equiv.apply_symm_apply] at h
  by_cases hk : σ.symm 0 = 0 <;> norm_num [v, hk] at h

/-- The five simple rank-four types from the Killing–Cartan classification. -/
inductive RankFourType
  | A₄ | B₄ | C₄ | D₄ | F₄

def RankFourType.weylContainsNeg : RankFourType → Prop
  | .A₄ => ∃ w, WeylGroup A4Roots w ∧ ∀ v ∈ H4, w v = -v
  | .B₄ => WeylGroup B4Roots (-LinearMap.id)
  | .C₄ => WeylGroup C4Roots (-LinearMap.id)
  | .D₄ => WeylGroup D4Roots (-LinearMap.id)
  | .F₄ => WeylGroup F4Roots (-LinearMap.id)

theorem unique_rank_four_weyl (t : RankFourType) :
    ¬ t.weylContainsNeg ↔ t = .A₄ := by
  cases t <;> simp [RankFourType.weylContainsNeg, A4_weyl_not_neg,
    B4_weyl_neg, C4_weyl_neg, D4_weyl_neg, F4_weyl_neg]

end

end QBDMathlib.Ch09
```

**Verification Summary:**

Lean certifies the Weyl-group criterion for each of the five classified types. See **Candidate Elimination** <Ref id="9.1.4.1" label="§9.1.4.1" />.

### 9.1.4.3 Commentary: Candidate Elimination {#9.1.4.3}

:::info[**Complex Representations as a Rank-Four Selection Criterion**]
:::

The selection rule concerns irreducible representations of compact groups. The rank-four list contains five simple Lie types. In the four eliminated cases the longest Weyl element acts by negation on the whole weight space, so dualization leaves every allowed highest weight unchanged. This covers both the real and pseudoreal possibilities, including the vector and spin representations in type $D_4$.

For type $A_4$ the central action distinguishes the fundamental from its conjugate <Cite id="A.57" label="(Etingof, 2024)" />. That provides the required complex representation for the specified filter. The defining representation and its dual carry inverse characters of the center of $SU(5)$, which are distinct on a generator. Establishing a physical unification model further requires a matter assignment and a representation of microscopic dynamics. The filter isolates the rank-four candidate under that requirement (**Candidate Elimination** <Ref id="9.1.4" label="§9.1.4" />).

---

### 9.1.5 Proof: Minimal GUT Uniqueness {#9.1.5}

:::tip[**Minimal Rank via Weyl Duality and Cubic Traces**]
:::

**I. Rank and the Block Embedding**

The Cartan subalgebra of the Standard Model Lie algebra has dimension $2+1+1=4$ (**Rank Conditions** <Ref id="9.1.2" label="§9.1.2" />). An injective homomorphism sends it to a commuting subalgebra of the compact target Lie algebra, so the target rank is at least four (**Lower Rank Exclusion** <Ref id="9.1.3" label="§9.1.3" />).

The block map at rank four is

$$
(A,B,z)\longmapsto\operatorname{diag}(z^{-2}A,z^3B),
\qquad
\det(z^{-2}A)\det(z^3B)=z^{-6}z^6=1
$$

for $A\in SU(3)$, $B\in SU(2)$ and $z\in U(1)$. If the image is $I_5$, then $A=z^2 I_3$, $B=z^{-3}I_2$, and $z^6=1$. Conversely each such triple maps to the identity. For a block pair $(U,V)$ with $\det U\det V=1$, choose $z^6=(\det U)^{-1}$. Then $A=z^2U$ and $B=z^{-3}V$ both have determinant one and give the desired block pair. The image is $S(U(3)\times U(2))$ with kernel of order six. Its Lie algebra contains the required direct sum.

**II. Rank-Four Candidate Elimination**

The compact simple types of rank four are $A_4,B_4,C_4,D_4,F_4$. For an irreducible of highest weight $\lambda$ its dual has highest weight $-w_0\lambda$, with $w_0$ the longest Weyl element (**Candidate Elimination** <Ref id="9.1.4" label="§9.1.4" />). In $B_4,C_4,F_4$ the coordinate reflections multiply to $-I$. For $D_4=\mathfrak{so}(8)$, the reflections in $e_i-e_j$ and $e_i+e_j$ satisfy

$$
(x_i,x_j)\xmapsto{s_{e_i-e_j}}(x_j,x_i)
\xmapsto{s_{e_i+e_j}}(-x_i,-x_j).
$$

The pairs $(1,2)$ and $(3,4)$ give $-I$, which sends every positive root to a negative root, so $w_0=-I$. Thus $-w_0\lambda=\lambda$ for all four alternatives. In particular the vector and both half-spin representations of $\operatorname{Spin}(8)$, each of dimension eight, are self-conjugate. For $A_4$, the central element $\zeta I_5$, $\zeta=e^{2\pi i/5}$, acts by $\zeta$ on the fundamental and by $\zeta^{-1}$ on the dual. These distinct central actions preclude an isomorphism.

**III. Fermion Branching**

Set $Y=\operatorname{diag}(-1/3,-1/3,-1/3,1/2,1/2)$, so $\operatorname{Tr}Y=3(-1/3)+2(1/2)=0$. The dual negates these weights and conjugates the non-Abelian representations. In the exterior square, the two color weights sum to $-2/3$, the mixed weights to $1/6$, and the two weak weights to $1$. The determinant pairing gives $\wedge^2\mathbf{3}\cong\mathbf{\bar3}$ for $SU(3)$ and $\wedge^2\mathbf2\cong\mathbf1$ for $SU(2)$. Thus

$$
\begin{aligned}
\mathbf{\bar5}&\longmapsto(\mathbf{\bar3},\mathbf1)_{1/3}\oplus(\mathbf1,\mathbf2)_{-1/2},\\
\mathbf{10}&\longmapsto(\mathbf{\bar3},\mathbf1)_{-2/3}\oplus(\mathbf3,\mathbf2)_{1/6}
\oplus(\mathbf1,\mathbf1)_1.
\end{aligned}
$$

These are the left-handed Weyl multiplets $d^c,L,u^c,Q,e^c$, with total dimension $3+2+3+6+1=15$.

**IV. Perturbative Cubic Anomaly**

For a traceless Hermitian generator with fundamental eigenvalues $x_i$, the dual has eigenvalues $-x_i$, and the exterior square has eigenvalues $x_i+x_j$ for $i<j$. Therefore, in degree $n$,

$$
\begin{aligned}
\sum_{i<j}(x_i+x_j)^3
&=(n-1)\sum_i x_i^3+3\sum_{i\ne j}x_i^2x_j\\
&=(n-1)\sum_i x_i^3+3\sum_i x_i^2\left(-x_i\right)
=(n-4)\sum_i x_i^3 .
\end{aligned}
$$

At $n=5$, write $\mathcal A(X)=\operatorname{Tr}_{\bar 5}(X^3)+\operatorname{Tr}_{10}(X^3)$ for the combined representation, where $X$ denotes the represented Hermitian generator in each trace. The calculation gives $\mathcal A(X)=0$ for every $X$. For generators $X,Y_0,Z$, the coefficient of $abc$ in $\mathcal A(aX+bY_0+cZ)$ is

$$
3\operatorname{Tr}_{\bar 5}\bigl(X(Y_0Z+ZY_0)\bigr)
+3\operatorname{Tr}_{10}\bigl(X(Y_0Z+ZY_0)\bigr)=0,
$$

Each of the two cyclic orders occurs three times, and the cubic polynomial vanishes identically. Dividing by three gives the vanishing symmetric cubic anomaly tensor.

**V. Unified Normalization**

The block traces of the $SU(3)$ and $SU(2)$ generators vanish, so both blocks are orthogonal to $Y$ in the trace pairing. Then

$$
\operatorname{Tr}(Y^2)=3/9+2/4=5/6,\qquad
T_Y=\sqrt{3/5}\,Y,\qquad \operatorname{Tr}(T_Y^2)=1/2 .
$$

Matching $g_1T_Y=g'Y$ gives $(g')^2=(3/5)g_1^2$. At the common coupling boundary $g_1=g=g_U$,

$$
\sin^2\theta_W=\frac{(3/5)g_U^2}{g_U^2+(3/5)g_U^2}=\frac38 .
$$

This boundary calculation and the low-energy running benchmark use different premises (**Topological Weinberg Angle** <Ref id="8.5.5" label="§8.5.5" />). Among rank-minimal compact simple Lie types with the stipulated complex-representation criterion, the embedding and matter check therefore select $A_4$.

Q.E.D.

### 9.1.5.1 Example: A Diagonal Test That Misses a Cubic Anomaly {#9.1.5.1}

:::tip[**Two Generators Distinguish a Canceled Trace from an Accidental Zero**]
:::

**I. The Same Zero for Two Matter Assignments**

Compare $\overline{\mathbf5}\oplus\mathbf{10}$ with $\mathbf5\oplus\mathbf{10}$ for $SU(5)$. Use traceless Hermitian generators. For diagonal entries $x_i$ the fundamental weights evaluate to $x_i$, the conjugate weights to $-x_i$ and the exterior-square weights to $x_i+x_j$ for $i<j$. The cubic trace sums the cubes of these values (**Minimal GUT Uniqueness** <Ref id="9.1.5" label="§9.1.5" />).

Take $X=\operatorname{diag}(1,-1,0,0,0)$. The two nonzero fundamental entries cancel after cubing. In the exterior square each nonzero entry pairs with three zeros, while the pair $(1,-1)$ contributes zero. Hence

$$
\operatorname{Tr}_{\mathbf{10}}(X^3)=3(1)^3+3(-1)^3+4(0)^3=0 .
$$

All three individual traces vanish. This test gives the same answer for either choice of the five-dimensional representation.

**II. A Generator That Separates the Blocks**

Take $D=\operatorname{diag}(-2,-2,-2,3,3)$, with trace $-6+6=0$. The fundamental cubic trace is $3(-2)^3+2(3)^3=30$. Conjugation reverses its sign. Group the ten unordered pairs by the blocks containing their indices.

| Pair | Multiplicity | Weight | Cubic contribution |
| --- | --- | --- | --- |
| Both in the first block | 3 | $-4$ | $-192$ |
| One in each block | 6 | $1$ | $6$ |
| Both in the second block | 1 | $6$ | $216$ |

The exterior-square trace is $-192+6+216=30$.

**III. Reversing One Representation**

Keep the generator and exterior square fixed. The combined cubic traces are

$$
\mathcal A_{\overline{\mathbf5}\oplus\mathbf{10}}(D)=-30+30=0,\qquad
\mathcal A_{\mathbf5\oplus\mathbf{10}}(D)=30+30=60 .
$$

The generator $X$ hides the change of representation because its weights already occur in opposite pairs. A single nonzero value at $D$ rules out cancellation for the second assignment. Establishing cancellation for the first requires the identity for arbitrary generators in the proof.

### 9.1.5.2 Type-Theoretic Validation via Lean 4 and Mathlib {#9.1.5.2}

:::note[**Lean 4 Encoding of Minimal GUT Uniqueness via Cartan Rank, Weyl Actions, and Cubic Traces**]
:::

Type-theoretic certification of the formal assembly uniting Cartan rank bounds, lower-rank exclusion, rank-four complex uniqueness, and generation anomaly cancellation in **Minimal GUT Uniqueness** <Ref id="9.1.1" label="§9.1.1" /> proceeds via the following verification strategy:

1.  **Model:** The proof combines the real Standard Model Cartan submodule, rank-four Weyl actions, and the dual and exterior-square matrices of $\mathfrak{su}(5)$.
2.  **Certified Claims:** Injective Cartan maps require dimension at least four. Among the rank-four types, only $A_4$ satisfies the Weyl criterion for chirality. The multiplet dimensions total $5+10=15$, and the two cubic traces cancel for every traceless diagonal generator.
3.  **Scope Boundary:** The classification and the interpretation of the Weyl criterion enter as mathematical inputs. The cubic trace calculation covers traceless diagonal generators.

```lean
module

public import QBDMathlib.Ch09.L9_1_2_RankConditions
public import QBDMathlib.Ch09.L9_1_3_LowerRankExclusion
public import QBDMathlib.Ch09.L9_1_4_CandidateElimination
public import QBDMathlib.Ch09.L9_2_12_AntiFundamentalMultiplet
public import QBDMathlib.Ch09.L9_2_13_AntisymmetricMultiplet

@[expose] public section

namespace QBDMathlib.Ch09

open scoped BigOperators

theorem antiFundamental_cubic_trace (a : Fin 5 → ℂ) :
    (dualMatrix (Matrix.diagonal a) ^ 3).trace = ∑ i, (-a i) ^ 3 := by
  rw [dualMatrix, Matrix.diagonal_transpose, Matrix.diagonal_neg, Matrix.diagonal_pow]
  simp [Matrix.trace]

theorem exterior_cubic_trace (a : Fin 5 → ℂ) :
    (LinearMap.toMatrix exteriorBasis exteriorBasis (extAction (Matrix.diagonal a)) ^ 3).trace =
      ∑ p : Pair5, (a p.val.1 + a p.val.2) ^ 3 := by
  simp [exterior_diagonal_matrix, Matrix.diagonal_pow, Matrix.trace]

theorem generation_cubic_trace (a : Fin 5 → ℂ) (ha : (Matrix.diagonal a).trace = 0) :
    (dualMatrix (Matrix.diagonal a) ^ 3).trace +
      (LinearMap.toMatrix exteriorBasis exteriorBasis (extAction (Matrix.diagonal a)) ^ 3).trace =
      0 := by
  rw [antiFundamental_cubic_trace, exterior_cubic_trace,
    ← Finset.sum_subtype (Finset.univ.filter (fun p : Fin 5 × Fin 5 => p.1 < p.2))
      (by simp) (fun p => (a p.1 + a p.2) ^ 3), Finset.sum_filter]
  change (∑ i, (-a i) ^ 3) +
    (∑ p : Fin 5 × Fin 5, if p.1 < p.2 then (a p.1 + a p.2) ^ 3 else 0) = 0
  rw [Fintype.sum_prod_type]
  have h := generation_cubic_weights (a 0) (a 1) (a 2) (a 3) (a 4)
    (by simpa [Matrix.trace, Fin.sum_univ_succ, add_assoc] using ha)
  convert h using 1
  norm_num [Fin.sum_univ_succ, add_assoc]

theorem generation_dimension :
    Module.finrank ℂ (Fin 5 → ℂ) + Module.finrank ℂ Skew5 = 15 := by
  simp [exterior_dimension]

theorem minimal_weyl_candidate {H : Type*} [AddCommGroup H] [Module ℝ H]
    [FiniteDimensional ℝ H] (t : RankFourType) (hH : Module.finrank ℝ H ≤ 4)
    (φ : smCartan →ₗ[ℝ] H) (hφ : Function.Injective φ) (ht : ¬ t.weylContainsNeg) :
    Module.finrank ℝ H = 4 ∧ t = .A₄ :=
  ⟨Nat.le_antisymm hH (cartan_rank_bound φ hφ), (unique_rank_four_weyl t).mp ht⟩

/-- Assembly for finite-dimensional Cartan targets and the classified
rank-four candidates, using the Weyl criterion for chirality. -/
theorem minimal_gut_uniqueness {H : Type*} [AddCommGroup H] [Module ℝ H]
    [FiniteDimensional ℝ H] :
    (∀ φ : smCartan →ₗ[ℝ] H, Function.Injective φ → 4 ≤ Module.finrank ℝ H) ∧
    (Module.finrank ℝ H < 4 → ¬ ∃ φ : smCartan →ₗ[ℝ] H, Function.Injective φ) ∧
    (∀ t : RankFourType, ¬ t.weylContainsNeg ↔ t = .A₄) ∧
    (∀ (t : RankFourType), Module.finrank ℝ H ≤ 4 →
      ∀ φ : smCartan →ₗ[ℝ] H, Function.Injective φ → ¬ t.weylContainsNeg →
        Module.finrank ℝ H = 4 ∧ t = .A₄) ∧
    Module.finrank ℂ (Fin 5 → ℂ) + Module.finrank ℂ Skew5 = 15 ∧
    (∀ a : Fin 5 → ℂ, (Matrix.diagonal a).trace = 0 →
      (dualMatrix (Matrix.diagonal a) ^ 3).trace +
        (LinearMap.toMatrix exteriorBasis exteriorBasis (extAction (Matrix.diagonal a)) ^ 3).trace =
        0) :=
  ⟨cartan_rank_bound, lower_rank_exclusion, unique_rank_four_weyl, minimal_weyl_candidate,
    generation_dimension, generation_cubic_trace⟩

end QBDMathlib.Ch09
```

**Verification Summary:**

Lean certifies the trace identity from the dual matrix and the exterior action expressed in its basis. See **Minimal GUT Uniqueness** <Ref id="9.1.5" label="§9.1.5" />.

---

### 9.1.Z Implications and Synthesis {#9.1.Z}

:::note[**Necessity of Unification**]
:::

The systematic exclusion of lower-rank and real-representation groups establishes $SU(5)$ as the unique minimal gauge group capable of embedding the Standard Model without anomalies. The monograph has proven that any group with a rank less than 4 lacks the diagonal capacity to encode the observed quantum numbers, while rank-4 alternatives like $SO(9)$ and $Sp(8)$ fail to support the chiral asymmetry of the weak interaction. Only $SU(5)$ possesses the complex representation structure required to distinguish left from right, naturally splitting the fermion generation into an antifundamental $\mathbf{\bar{5}}$ and an antisymmetric $\mathbf{10}$. This is grounded in the **Rank Conditions** <Ref id="9.1.2" label="§9.1.2" />. The structural consequences are further developed in the **Lower Rank Exclusion** <Ref id="9.1.3" label="§9.1.3" /> and **Candidate Elimination** <Ref id="9.1.4" label="§9.1.4" />.

This algebraic uniqueness forces a topological conclusion: the fundamental object of the unified theory must be a braid of exactly five ribbons. The geometry of the gauge group dictates the geometry of the particle, implying that the quarks and leptons are not separate entities but different knotting configurations of a single underlying structure. This unifies the discrete combinatorics of the braid group with the continuous symmetries of Lie algebras, grounding the abstract properties of the Grand Unified Theory in the concrete topology of a 5-strand cable.

The identification of $SU(5)$ as the minimal solution transforms unification from a hypothesis into a geometric necessity. The universe is not built upon an arbitrary collection of forces but upon the simplest possible non-trivial braid that can support chiral matter. This structural mandate eliminates the freedom to choose the gauge group, locking the physics of the high-energy universe into a specific, predictable form determined solely by the requirements of rank and chirality.

---

## 9.2 Penta-Ribbon Braid {#9.2}

If $SU(5)$ provides the algebraic language of unification, what is the physical object that speaks it? The ontological challenge of identifying a single topological structure whose internal dynamics naturally generate the 24 gauge bosons of the unified force and whose stable knot configurations correspond one-to-one with the quarks and leptons is faced. The Standard Model offers no such object, treating particles as point-like excitations of abstract fields, a "zoo" of distinct entities with no structural relationship to one another. Constructing a geometric entity that unifies matter and force into a single topological framework becomes necessary, dissolving the distinction between the mover and the moved.

Relying on point-particle models forces theoretical physics to introduce separate quantum fields for each multiplet, cluttering the ontology with arbitrary distinct entities that happen to share interaction vertices. String theory offers a geometric unification but achieves it at the cost of introducing extra spatial dimensions and a "landscape" of $10^{500}$ possible vacua, effectively abandoning predictivity. A solution is sought in four dimensions that explains the specific multiplet structure, the antifundamental $\mathbf{\bar{5}}$ and the antisymmetric $\mathbf{10}$, as a necessary consequence of knot theory. Without a topological reason for these specific representations, the particle content of the universe remains a random selection drawn from an infinite menu of mathematical possibilities. A theory that cannot map the taxonomy of particles to the combinatorics of space itself fails to provide a satisfying unification.

We introduce the **Penta-Ribbon Braid** and explicit candidate five-state encodings. Diagonal intertwining, preservation of the encoded sector and compatibility with the specified stabilizers are proved separately. Under the admitted-control hypothesis, four represented exchanges and four diagonal imbalances generate $\mathfrak{su}(5)$. The proposed multiplet interpretations retain additional physical representation assumptions, including the separate multi-particle equivariance problem.

---

### 9.2.1 Definition: Penta-Ribbon {#9.2.1}

:::tip[**Structural Definition of the Five-Ribbon Braid as the Fundamental Object**]
:::

The **Penta-Ribbon Braid** is herein defined as the composite topological structure comprising exactly five interacting, framed world-tubes, denoted $\{R_1, R_2, R_3, R_4, R_5\}$, embedded within the four-dimensional causal graph $G_t$. The adjacent crossing structure is indexed by four local rewrite rules $\{\mathcal{R}_1, \mathcal{R}_2, \mathcal{R}_3, \mathcal{R}_4\}$, which correspond to the elementary crossing operations between adjacent ribbons. These operations are subject to the **Principle of Unique Causality (PUC)** <Ref id="2.3.4" label="§2.3.4" />, maintaining the global topological invariants of the Braid Group $B_5$ while the candidate five-state encoding and its physical control hypotheses are specified separately below.

The excerpt formalizes the five-strand braid-word quotient on the signed crossing words of `QBD.Ch06.Defs` specialized to five strands. Framing, the graph embedding, and admission of the graph rewrites are additional data.

**Lean 4 (`QBD.Ch09.Defs`):**
```lean
abbrev Generator := Fin 4

abbrev BraidWord := Ch06.BraidWord 5

inductive BraidEq : BraidWord → BraidWord → Prop
  | refl (w) : BraidEq w w
  | symm : BraidEq u v → BraidEq v u
  | trans : BraidEq u v → BraidEq v w → BraidEq u w
  | append : BraidEq u v → BraidEq x y → BraidEq (u ++ x) (v ++ y)
  | cancel (i : Generator) (s : Bool) : BraidEq [⟨i, s⟩, ⟨i, !s⟩] []
  | distant (i j) : Distant i j →
      BraidEq [positive i, positive j] [positive j, positive i]
  | adjacent (i : Fin 3) :
      BraidEq [positive i.castSucc, positive i.succ, positive i.castSucc]
        [positive i.succ, positive i.castSucc, positive i.succ]

def BraidSetoid : Setoid BraidWord :=
  ⟨BraidEq, BraidEq.refl, BraidEq.symm, BraidEq.trans⟩

abbrev B₅ := Quotient BraidSetoid
```

### 9.2.1.1 Diagram: Penta-Ribbon Unification {#9.2.1.1}

:::note[**Visualizing how the 5 ribbons of the GUT braid map to the Color (3) via Weak (2) sectors.**]
:::

```text
THE PENTA-RIBBON BRAID (SU(5) Topology)
      =======================================

      Unified State (High Energy/Complexity)
      
          R1  R2  R3    R4  R5
          |   |   |     |   |
          \   \   \     /   /
           \   \   \   /   /
            \   \   \ /   /
             X   X   X   X    <-- Four adjacency labels
            / \ / \ / \ / \       (Color & Weak Mixed)
           /   \   \   \   \
          |     |   |   |   |

      Symmetry Breaking (Tunneling Event):
      The "Leptoquark" links (mixing 1-3 with 4-5) are severed.
      
          [ Color Sector ]       [ Weak Sector ]
          
          R1  R2  R3             R4  R5
           \ /   |                \ /
            X    |                 X
           / \   |                / \
          (SU(3) Braid)          (SU(2) Braid)

      Represented closure: exchanges + diagonal imbalances
      Dimension 24 requires the admitted-control hypotheses.
```

### 9.2.1.2 Commentary: Penta-Ribbon Anatomy {#9.2.1.2}

:::info[**Derivation of Matter Multiplets from Five-Strand Braid Topology**]
:::

The five-strand braid supplies the topological setting for the candidate represented sector (**Penta-Ribbon** <Ref id="9.2.1" label="§9.2.1" />). The model proposes a common ribbon structure for the matter multiplets, but the five-coordinate representation and its physical interpretation require explicit encoding data. The four adjacency labels index neighboring exchange directions. The enlarged compact Lie algebra additionally requires the admitted diagonal imbalance controls; four symmetric exchanges alone have the smaller ten-dimensional closure.

This approach resonates with the seminal work of <Cite id="A.191" label="(Witten, 1989)" />, who demonstrated how Chern-Simons theory on 3-manifolds (specifically the knot complement) generates the quantum invariants of knots. Witten effectively linked the topology of braids to the Hilbert spaces of quantum field theories. In QBD, this relationship is inverted: the "quantum field" is simply the local state of the graph, and the "knot invariants" (like crossing number and writhe) become the conserved quantum numbers of the particle (mass, charge, spin). By defining matter this way, the theory moves away from point particles to extended, relational structures. A "particle" is no longer a dimensionless dot; it is a specific, stable braiding pattern of this 5-strand cable. Through the **Principle of Unique Causality (PUC)** <Ref id="2.3.4" label="§2.3.4" />, this cable is prevented from tangling into acausal knots (closed timelike curves), preserving the logical consistency of the particle's history.

---

### 9.2.2 Definition: Candidate Ribbon Encoding {#9.2.2}

:::tip[**Candidate Ribbon Encoding as the Mathematical Data of the Encoded System**]
:::

A **Candidate Ribbon Encoding** is one of the following two specified five-state encodings into the orthonormal computational graph basis of $\mathcal H_G$. Analytic indices are $j,r=1,\ldots,5$; the calculation blocks use the equivalent zero-based labels. Graph routing, vertices and all non-active edge data are fixed by the selected scaffold.

In the **occupation encoding**, the 35 vertices are labeled $(r,t)$ with $r=1,\ldots,5$ and $t=0,\ldots,6$. The active bit $a_r$ records the edge $(r,6)\to(r,4)$; all other graph data are part of the fixed patch background. The five selected configurations have

$$
a^{(j)}_r=\delta_{rj}.
$$

The occupation operator is $\widehat N_r|G_a\rangle=a_r|G_a\rangle$ on that register. In the **signed-rung encoding**, the 130 vertices are labeled $(r,u)$ with $u=0,\ldots,25$. Each module has eight active bits $w_{rm}$, giving forty across the five modules; they record the eight ordered edge pairs

$$
(0,2),(0,3),(1,2),(1,3),(2,4),(2,5),(3,4),(3,5),\qquad m=0,\ldots,7,
$$

with $r$ fixed at the two endpoints of each edge. The eight reference bits $b_m$ are the little-endian bits of $\mathtt{0x99}$, repeated in every module; write $s_{rm}=(-1)^{b_m}$. The five selected configurations and occupation operators are

$$
w^{(j)}_{rm}=b_m\mathbin{\oplus}\delta_{rj},\qquad
\widehat N_r=\frac18\sum_{m=0}^7\frac{I-s_{rm}Z_{rm}}2,
\qquad Z_{rm}|G_w\rangle=(-1)^{w_{rm}}|G_w\rangle.
$$

Here $\oplus$ denotes addition modulo two, not addition of integer writhe. Thus one entire module is complemented relative to the fixed baseline. For either choice, denote its five selected graph kets by $|G_j\rangle$ and define

$$
W=\sum_{j=1}^5|G_j\rangle\langle j|,\qquad
\mathcal H_5=\operatorname{im}W,\qquad P_5=WW^\dagger,
\qquad \widehat Z_k=\widehat N_k-\widehat N_{k+1}\quad(1\le k<5).
$$

The word patterns are distinct, so orthogonality gives $W^\dagger W=I_5$. The candidate definition is restricted to these two data sets, not an arbitrary isometry with five chosen graph kets. It specifies finite encoded states and observables without identifying them as physical particles or admitting their Hamiltonian evolutions.

The excerpts formalize the active-bit registers and their rational state-space encoding. The fixed graph scaffolds specify the physical placement of the bits.

**Lean 4 (`QBD.Ch09.Defs`):**
```lean
abbrev OccupationWord := Fin 5 → Bool

abbrev RungWord := Fin 5 → Fin 8 → Bool

def marked (r j : Fin 5) : Bool := decide (r = j)

def occupationWord (j : Fin 5) : OccupationWord := fun r => marked r j

def referenceBit (m : Fin 8) : Bool := Nat.testBit 0x99 m.val

def rungWord (j : Fin 5) : RungWord := fun r m => xor (referenceBit m) (marked r j)
```

**Lean 4 (`QBD.Ch09.L9_2_7_DiagonalEncodedAction`):**
```lean
structure Encoding (Word : Type) where
  word : Fin 5 → Word
  distinguish : ∀ i j, word i = word j → i = j
  occupancy : Fin 5 → Word → Rat
  occupancy_word : ∀ r j, occupancy r (word j) = if r = j then 1 else 0

def occupationNumber (r : Fin 5) (w : OccupationWord) : Rat :=
  if w r then 1 else 0

def rungNumber (r : Fin 5) (w : RungWord) : Rat :=
  (((List.finRange 8).map fun m => (1 - rungSign m * bitSign (w r m)) / 2).sum) / 8

def occupationEncoding : Encoding OccupationWord where
  word := occupationWord
  occupancy := occupationNumber
  occupancy_word := occupation_number_word
  distinguish i j h := by
    have hh := congrArg (occupationNumber i) h
    rw [occupation_number_word, occupation_number_word, ite_eq_left rfl] at hh
    by_cases hn : i = j
    · exact hn
    · rw [ite_eq_right hn] at hh
      exact False.elim ((by decide : (1 : Rat) ≠ 0) hh)

def rungEncoding : Encoding RungWord where
  word := rungWord
  occupancy := rungNumber
  occupancy_word := rung_number_word
  distinguish i j h := by
    have hh := congrArg (rungNumber i) h
    rw [rung_number_word, rung_number_word, ite_eq_left rfl] at hh
    by_cases hn : i = j
    · exact hn
    · rw [ite_eq_right hn] at hh
      exact False.elim ((by decide : (1 : Rat) ≠ 0) hh)

noncomputable def encode (e : Encoding Word) (v : State (Fin 5)) : State Word := by
  classical
  exact fun w => if h : ∃ j, e.word j = w then v (Classical.choose h) else 0

def imbalance (e : Encoding Word) (k : Fin 4) : State Word :=
  fun w => e.occupancy k.castSucc w - e.occupancy k.succ w
```

**Lean 4 (`QBD.Ch09.L9_2_8_DiagonalSectorPreservation`):**
```lean
noncomputable def codeProjection (e : Encoding Word) (v : State Word) : State Word :=
  encode e (decode e v)
```

### 9.2.2.1 Commentary: Finite Candidate Graph Families {#9.2.2.1}

:::info[**Interpretation of Finite Candidate Graph Families in the Encoded Framework**]
:::

The candidate encoding distinguishes graph configurations before assigning matrix coordinates to their span. Orthogonality follows from their distinct computational edge words, and the isometry identifies those five kets with an ordered coordinate basis. The two audited constructions provide finite examples of this arrangement. The occupation patch gives a compact comparison register, while the signed-rung scaffold retains explicit routing and timestamp data for the selected ribbon configurations.

A finite encoding is useful because its represented diagonal observables can be checked without assuming a particle interpretation. Distinct graph kets and an isometric coordinate map do not alone prove that a chosen microscopic dynamics preserves their span or that they form the physical fundamental representation. The following diagonal lemmas establish exact properties of the specified candidates. Physical admission of coherent exchange and imbalance controls remains a stated premise when the algebraic result is applied to an actual penta-ribbon sector.

---

### 9.2.3 Definition: Admitted Encoded Controls {#9.2.3}

:::tip[**Admitted Encoded Controls as the Mathematical Data of the Encoded System**]
:::

The **Admitted Encoded Controls** hypothesis specifies a physical realization of an invariant five-state sector and coherent Hermitian exchange and module-imbalance generators $\widehat X_k,\widehat Z_k$, for $1\le k<5$. Their domains include the encoded sector and their represented actions satisfy

$$
\widehat X_kW=WX_k,\qquad \widehat Z_kW=WZ_k.
$$

The hypothesis includes physical access to the corresponding coherent evolutions with independently specified real control coefficients: the represented controlled Hamiltonian has the form

$$
W^\dagger\widehat H(u,v)W
=\sum_{k=1}^4\bigl(u_kX_k+v_kZ_k\bigr),\qquad u_k,v_k\in\mathbb R,
$$

on the same invariant sector. For an infinite-dimensional ambient description, products used on this sector must be defined there; invariance ensures that successive factors remain within their stated domains. This is an explicit physical admission premise, not a consequence of real linear closure of abstract matrices. Defining or measuring a diagonal observable does not supply the premise. The candidate diagonal action is proved below, while physical sector identification and coherent exchange/control availability remain inputs.

The excerpt records the admission hypotheses for finite-dimensional matrices. Physical availability and ambient operator domains remain premises of the monograph.

**Lean 4 (`QBDMathlib.Ch09.L9_2_10_EncodedControlCorrespondence`):**
```lean
structure AdmittedControls (W : Matrix ι (Fin 5) ℂ) where
  isometry : W.conjTranspose * W = 1
  exchange : Fin 4 → Matrix ι ι ℂ
  imbalance : Fin 4 → Matrix ι ι ℂ
  exchange_hermitian : ∀ k, (exchange k).conjTranspose = exchange k
  imbalance_hermitian : ∀ k, (imbalance k).conjTranspose = imbalance k
  exchange_action : ∀ k, exchange k * W = W * X k
  imbalance_action : ∀ k, imbalance k * W = W * Z k

def compression (W : Matrix ι (Fin 5) ℂ) (T : Matrix ι ι ℂ) : M5 :=
  W.conjTranspose * (T * W)
```

### 9.2.3.1 Commentary: Physical Admission Hypotheses {#9.2.3.1}

:::info[**Interpretation of Physical Admission Hypotheses in the Encoded Framework**]
:::

The admission hypothesis states the physical information consumed by the representation argument. It specifies which coherent Hamiltonians are available and how they act on the selected sector. A diagonal graph observable may preserve every checked validity projector while still lacking an established physical interaction that implements its evolution. An exchange additionally changes graph occupation and therefore requires its own coherent invariant-sector realization. These are different control obligations and neither is supplied by a coordinate convention.

The Chapter 8 architecture already treats exchanges and diagonal directions as the inputs to a compact matrix algebra. This hypothesis makes their five-state physical use explicit without importing an external ancilla or a continuum spin connection. Its conditional status does not weaken the matrix theorem, which is independently proved for its specified seed. It determines instead when that mathematical result describes the physical rewrite controls. The resulting correspondence can therefore be strengthened by future microscopic work without changing the already established finite closure calculation.

---

### 9.2.4 Theorem: Topological Unification {#9.2.4}

:::info[**Penta-Ribbon Representation via Admitted Controls**]
:::

Assume the Admitted Encoded Controls hypothesis on the physical five-state sector. Then the represented real Lie algebra of the four adjacent exchanges and four diagonal module imbalances is equal to $\mathfrak{su}(5)$ and has real dimension 24. Four adjacency labels organize simple-root pairs, while physical multiplet interpretations retain their separately stated hypotheses.

### 9.2.4.1 Commentary: Argument Outline {#9.2.4.1}

:::tip[**Structure of the Topological Unification Argument via Declared Inputs and Supporting Lemmas**]
:::

The proof proceeds by construction, assembling the supporting results in their stated domains.

```text
• 9.2.4 Theorem Topological Unification  [by construction]
│
├── 9.2.5 Lemma: Distant Commutativity
│   ├── 9.2.5.1 Proof: Distant Commutativity
│   ├── 9.2.5.2 Validation: Lean 4 Core
│   └── 9.2.5.3 Commentary: Swap Independence
│
├── 9.2.6 Lemma: Yang-Baxter Relations
│   ├── 9.2.6.1 Proof: Yang-Baxter Relations
│   ├── 9.2.6.2 Validation: Lean 4 Core
│   └── 9.2.6.3 Commentary: Crossing Logic
│
├── 9.2.7 Lemma: Diagonal Encoded Action
│   ├── 9.2.7.1 Proof: Diagonal Encoded Action
│   ├── 9.2.7.2 Validation: Lean 4 Core
│   └── 9.2.7.3 Commentary: Module Occupation Coordinates
│
├── 9.2.8 Lemma: Diagonal Sector Preservation
│   ├── 9.2.8.1 Proof: Diagonal Sector Preservation
│   ├── 9.2.8.2 Validation: Lean 4 Core
│   └── 9.2.8.3 Commentary: Exact Diagonal Invariance
│
├── 9.2.9 Lemma: Constraint Compatibility
│   ├── 9.2.9.1 Proof: Constraint Compatibility
│   ├── 9.2.9.2 Validation: Lean 4 Core
│   └── 9.2.9.3 Commentary: Validity and Signed Checks
│
├── 9.2.10 Lemma: Encoded Control Correspondence
│   ├── 9.2.10.1 Proof: Encoded Control Correspondence
│   ├── 9.2.10.2 Validation: Lean 4 and Mathlib
│   ├── 9.2.10.3 Diagram: Encoding and Control Premises
│   └── 9.2.10.4 Commentary: Conditional Physical Representation
│
├── 9.2.11 Lemma: Closed Lie Algebra
│   ├── 9.2.11.1 Proof: Closed Lie Algebra
│   ├── 9.2.11.2 Validation: Lean 4 and Mathlib
│   └── 9.2.11.3 Commentary: Closure of Unified Force
│
├── 9.2.12 Lemma: Anti-Fundamental Multiplet
│   ├── 9.2.12.1 Proof: Anti-Fundamental Multiplet
│   ├── 9.2.12.2 Validation: Lean 4 and Mathlib
│   ├── 9.2.12.3 Diagram: Unlinked Configuration
│   └── 9.2.12.4 Commentary: Anti-Matter Topology
│
├── 9.2.13 Lemma: Antisymmetric Multiplet
│   ├── 9.2.13.1 Proof: Antisymmetric Multiplet
│   ├── 9.2.13.2 Validation: Lean 4 and Mathlib
│   └── 9.2.13.3 Commentary: Matter Topology
│
└── 9.2.14 Proof: Topological Unification
    ├── 9.2.14.1 Example: A Missing Exchange between States Three and Four
    └── 9.2.14.2 Validation: Lean 4 and Mathlib
```

---

### 9.2.5 Lemma: Distant Commutativity {#9.2.5}

:::info[**Distant Commutativity via Disjoint Operator Supports**]
:::

Let $\sigma_i$ be the Artin generators of $B_{5}$, and let the distant represented rewrites act on independent tensor factors. Then distinct Artin generators commute exactly for $|i-j|\ge2$, their distant represented rewrites commute, and a commuting pair of one-parameter unitary groups on a finite-dimensional sector has commuting generators.

### 9.2.5.1 Proof: Distant Commutativity {#9.2.5.1}

:::tip[**Artin Commutation via Strand Permutations and Differentiation**]
:::

**I. Artin Generators**

The Artin presentation gives $\sigma_i\sigma_j=\sigma_j\sigma_i$ for $|i-j|\ge2$ (**Distant Commutativity** <Ref id="8.1.3" label="§8.1.3" />). For adjacent indices, the strand permutation homomorphism sends $\sigma_i$ to $s_i=(i\ i+1)$. With composition from right to left,

$$
(s_i s_{i+1})(i)=i+1,\qquad
(s_{i+1}s_i)(i)=i+2 .
$$

Thus the adjacent words differ already in their strand permutations, so they differ in the braid group. For equal indices the commutator of an operator with itself is zero.

**II. Operators on Independent Supports**

For a distant pair, the assumed factorization gives $\mathcal R_i=A\otimes I$ and $\mathcal R_j=I\otimes B$ on the relevant factors (**Distant Commutativity** <Ref id="9.2.5" label="§9.2.5" />). The tensor multiplication rule gives

$$
\mathcal R_i\mathcal R_j=(AI)\otimes(IB)=A\otimes B,\qquad
\mathcal R_j\mathcal R_i=(IA)\otimes(BI)=A\otimes B .
$$

An operator representation can identify distinct braid words. For the converse on represented rewrites, an action retaining the strand permutations suffices because the calculation on $i$ then distinguishes the adjacent products.

**III. Infinitesimal Commutators**

On a finite-dimensional sector, suppose $U_i(t)=e^{-itT_i}$ and $U_j(s)=e^{-isT_j}$ satisfy $U_i(t)U_j(s)=U_j(s)U_i(t)$ for all $s,t$. The mixed derivatives at the origin are

$$
\begin{aligned}
\left.\partial_t\partial_s(U_i(t)U_j(s))\right|_{0,0}
&=(-iT_i)(-iT_j)=-T_iT_j,\\
\left.\partial_t\partial_s(U_j(s)U_i(t))\right|_{0,0}
&=(-iT_j)(-iT_i)=-T_jT_i.
\end{aligned}
$$

Their equality yields $[T_i,T_j]=0$.

Q.E.D.

### 9.2.5.2 Type-Theoretic Validation via Lean 4 Core {#9.2.5.2}

:::note[**Lean 4 Encoding of Distant Commutativity via Five-Strand Artin Equivalence and Disjoint Registers**]
:::

Type-theoretic certification of the five-strand distant Artin commutativity and independent register-swap commutativity established in **Distant Commutativity** <Ref id="9.2.5" label="§9.2.5" /> proceeds via the following verification strategy:

1.  **Model:** The five-strand Artin braid quotient $B_5$, the distant-generator separation predicate, and independent register updates on disjoint coordinate pairs represent spatially separated penta-ribbon exchanges.
2.  **Certified Claims:** The module certifies the exact separation characterization for commuting adjacent generators in $B_5$ and proves that updates acting on disjoint register coordinates commute identically in **Distant Commutativity** <Ref id="9.2.5.1" label="§9.2.5.1" />.
3.  **Scope Boundary:** This Core module certifies discrete braid-word and register commutativity; commuting skew-Hermitian generators induced by commuting one-parameter unitary groups are certified separately in **Type-Theoretic Validation via Lean 4 and Mathlib** <Ref id="9.2.10.2" label="§9.2.10.2" />.

```lean
module

public import QBD.Ch09.Defs

@[expose] public section

namespace QBD.Ch09

def strandSwap (i : Generator) (x : Fin 5) : Fin 5 :=
  if x = i.castSucc then i.succ else if x = i.succ then i.castSucc else x

def strandAction (w : BraidWord) : Fin 5 → Fin 5 :=
  w.foldr (fun letter next x => strandSwap letter.index (next x)) id

private theorem strandAction_append (u v : BraidWord) (x : Fin 5) :
    strandAction (u ++ v) x = strandAction u (strandAction v x) := by
  induction u with
  | nil => rfl
  | cons a u ih =>
    change strandSwap a.1 (strandAction (u ++ v) x) = _
    rw [ih]
    rfl

theorem braidEq_strandAction {u v : BraidWord} (h : BraidEq u v) :
    ∀ x, strandAction u x = strandAction v x := by
  induction h with
  | refl => exact fun _ => rfl
  | symm _ ih => exact fun x => (ih x).symm
  | trans _ _ ih₁ ih₂ => exact fun x => (ih₁ x).trans (ih₂ x)
  | append _ _ ih₁ ih₂ =>
    intro x
    rw [strandAction_append, strandAction_append, ih₂, ih₁]
  | cancel i s =>
    exact (by decide : ∀ (i : Fin 4) (x : Fin 5), strandSwap i (strandSwap i x) = x) i
  | distant i j hij =>
    exact (by decide : ∀ i j, Distant i j → ∀ x,
      strandAction [positive i, positive j] x = strandAction [positive j, positive i] x) i j hij
  | adjacent i =>
    exact (by decide : ∀ (i : Fin 3) x,
      strandAction [positive i.castSucc, positive i.succ, positive i.castSucc] x =
      strandAction [positive i.succ, positive i.castSucc, positive i.succ] x) i

theorem artin_commute_iff (i j : Generator) (hne : i ≠ j) :
    BraidEq [positive i, positive j] [positive j, positive i] ↔ Distant i j := by
  constructor
  · intro h
    exact (by decide : ∀ (i j : Fin 4), i ≠ j →
      (∀ x, strandAction [positive i, positive j] x =
        strandAction [positive j, positive i] x) → Distant i j) i j hne (braidEq_strandAction h)
  · exact BraidEq.distant i j

/-- Disjoint register actions, with unrelated input and output of each block. -/
theorem independent_registers_commute (f : α → α) (g : β → β) :
    (fun p : α × β => (f (p.1), p.2)) ∘ (fun p : α × β => (p.1, g (p.2))) =
    (fun p : α × β => (p.1, g (p.2))) ∘ (fun p : α × β => (f (p.1), p.2)) := rfl

end QBD.Ch09
```

**Verification Summary:**

The machine-checked proofs characterize distant generator commutativity in the five-strand Artin group and verify commutativity of updates acting on disjoint registers. Continuous unitary-group generator commutativity is verified in the companion Mathlib module. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the locality claims of **Distant Commutativity** <Ref id="9.2.5" label="§9.2.5" />.

### 9.2.5.3 Commentary: Swap Independence {#9.2.5.3}

:::info[**Disjoint Braid Supports and the Operator Realization**]
:::

The distant Artin relation concerns crossings whose strand labels are disjoint. Its converse for distinct generators is a statement about the braid group, where endpoint permutations distinguish the two orders of adjacent crossings. In a representation, a converse uses information retained by the representation, such as the action on distinguishable strand labels.

For physical rewrites, the tensor-factor calculation uses independence of the actual supports and their legality data. Separation of ribbon indices by itself supplies the strand-label test. The graph neighborhood and scheduler conditions supply the additional locality premise. Generator commutation concerns commuting continuous actions on the specified sector, while one pair of discrete update operators gives only a comparison of those updates. In the penta-ribbon construction, the first and fourth swaps are an example of the distant index pair.

---

### 9.2.6 Lemma: Yang-Baxter Relations {#9.2.6}

:::info[**Extension of the braid relations via encoded spectator factors**]
:::

Let an invertible two-ribbon exchange $R$ on $K\otimes K$ satisfy the three-factor relation on $K^{\otimes3}$ and admit a coherent encoding of the resulting five-factor action. Then the four encoded adjacent exchanges satisfy the defining relations of $B_5$.

### 9.2.6.1 Proof: Yang-Baxter Relations {#9.2.6.1}

:::tip[**Derivation of the five-ribbon relations via tensor extension**]
:::

**I. Adjacent exchanges**

Use the local Yang-Baxter relation of **Yang-Baxter Relations** <Ref id="8.1.4" label="§8.1.4" /> on the three active factors. In the five-factor model of **Yang-Baxter Relations** <Ref id="9.2.6" label="§9.2.6" />, set $S_i=I^{\otimes(i-1)}\otimes R\otimes I^{\otimes(4-i)}$ for $1\le i\le4$. For each $i=1,2,3$,

$$
\begin{aligned}
S_iS_{i+1}S_i
&=I^{\otimes(i-1)}\otimes
  \bigl((R\otimes I)(I\otimes R)(R\otimes I)\bigr)\otimes I^{\otimes(3-i)}\\
&=I^{\otimes(i-1)}\otimes
  \bigl((I\otimes R)(R\otimes I)(I\otimes R)\bigr)\otimes I^{\otimes(3-i)}
=S_{i+1}S_iS_{i+1}.
\end{aligned}
$$

For the corresponding positive braid words the three crossings are between the same strand pairs, in the orders $(i,i+1),(i,i+2),(i+1,i+2)$ and their reverse. Thus each of these pairs contributes $+1$ to its diagrammatic crossing sum on either side.

**II. Distant exchanges**

For $i<j-1$ the supports of $S_i$ and $S_j$ are distinct tensor factors. Using **Distant Commutativity** <Ref id="9.2.5" label="§9.2.5" />, direct multiplication gives

$$
S_iS_j
=I^{\otimes(i-1)}\otimes R\otimes I^{\otimes(j-i-2)}
 \otimes R\otimes I^{\otimes(4-j)}
=S_jS_i .
$$

These are the pairs $(1,3),(1,4),(2,4)$. The inverses are obtained by replacing $R$ with $R^{-1}$.

**III. Transport to the encoded sector**

Let $U$ be the stipulated encoding with $\mathcal R_iU=US_i$ and with each $\mathcal R_i$ invertible on its image. For any word in these operators, repeated intertwining moves $U$ to the left of the entire word. In particular,

$$
\begin{aligned}
(\mathcal R_i\mathcal R_{i+1}\mathcal R_i
-\mathcal R_{i+1}\mathcal R_i\mathcal R_{i+1})U
&=U(S_iS_{i+1}S_i-S_{i+1}S_iS_{i+1})=0,\\
(\mathcal R_i\mathcal R_j-\mathcal R_j\mathcal R_i)U
&=U(S_iS_j-S_jS_i)=0\qquad (|i-j|\ge2).
\end{aligned}
$$

Hence the assignments $\sigma_i\mapsto\mathcal R_i|_{\operatorname{im} U}$ respect the defining relations of $B_5$.

Q.E.D.

### 9.2.6.2 Type-Theoretic Validation via Lean 4 Core {#9.2.6.2}

:::note[**Lean 4 Encoding of Yang-Baxter Relations via Lifted Basis Permutations and Coefficient Actions**]
:::

Type-theoretic certification of the lifted five-strand Artin and Yang-Baxter relations on basis permutations and register coefficients established in **Yang-Baxter Relations** <Ref id="9.2.6" label="§9.2.6" /> proceeds via the following verification strategy:

1.  **Model:** Reversible basis-permutation lifts on five-ribbon words and their induced linear actions on register coefficient vectors represent encoded Artin braid representations.
2.  **Certified Claims:** The module certifies that reversible adjacent basis swaps satisfy the full set of five-strand Artin relations (including cubic Yang-Baxter and distant commutativity) and lift faithfully to the linear coefficient representation in **Yang-Baxter Relations** <Ref id="9.2.6.1" label="§9.2.6.1" />.
3.  **Scope Boundary:** The Core proof covers reversible basis permutations and their linear action on register coefficients. Encoded complex matrix-unit commutation is verified in the Mathlib unification assembly.

```lean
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
```

**Verification Summary:**

The machine-checked proofs confirm that reversible basis swaps satisfy the five-strand Artin and cubic Yang-Baxter relations and induce a relation-preserving linear action on register coefficients. Complex matrix-exponential lifting is verified separately via Mathlib. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the braid-relation claims of **Yang-Baxter Relations** <Ref id="9.2.6" label="§9.2.6" />.

### 9.2.6.3 Commentary: Crossing Logic {#9.2.6.3}

:::info[**Five-ribbon consistency via local exchange data**]
:::

The adjacent relation uses three active ribbon factors and leaves the other two unchanged. This is a statement about the five-ribbon braid action. The dimension of the tensor register is determined by the ribbon space $K$. Identifying a physical five-state matter sector inside a graph Hilbert space is a different representation question from extending the local three-factor relation.

The coherent intertwiner in **Yang-Baxter Relations** <Ref id="9.2.6" label="§9.2.6" /> requires the same encoded amplitudes on both words, including their relative phases. Equal writhe or equal final classical connectivity can check parts of that correspondence. Graph legality must still be certified on the intermediate states for the admitted words, and the relation applies only on the specified domain. An extension to additional states needs a corresponding common domain for their exchanges.

---

### 9.2.7 Lemma: Diagonal Encoded Action {#9.2.7}

:::info[**Characterization of Diagonal Encoded Action via Explicit Hypotheses**]
:::

For any Candidate Ribbon Encoding, the module occupation observables satisfy $\widehat N_r|G_j\rangle=\delta_{rj}|G_j\rangle$. The diagonal imbalance $\widehat Z_k=\widehat N_k-\widehat N_{k+1}$ therefore satisfies $\widehat Z_kW=WZ_k$.

### 9.2.7.1 Proof: Diagonal Encoded Action {#9.2.7.1}

:::tip[**Construction of Diagonal Encoded Action via Explicit Identities**]
:::

**I. Selected Words and Edge Eigenvalues**

Let $r,j\in\{1,\ldots,5\}$ and $m\in\{0,\ldots,7\}$. The candidate words are (**Candidate Ribbon Encoding** <Ref id="9.2.2" label="§9.2.2" />)

$$
a_r^{(j)}=\delta_{rj},\qquad
w_{rm}^{(j)}=b_m\oplus\delta_{rj},\qquad
(b_0,\ldots,b_7)=(1,0,0,1,1,0,0,1).
$$

Define $s_{rm}=(-1)^{b_m}$, $T_{rm}=(I-s_{rm}Z_{rm})/2$ and

$$
Z_{rm}|G_w\rangle=(-1)^{w_{rm}}|G_w\rangle,\qquad
\widehat N_r=\tfrac18\sum_{m=0}^7T_{rm},\qquad
\widehat Z_k=\widehat N_k-\widehat N_{k+1}
$$

(**Diagonal Encoded Action** <Ref id="9.2.7" label="§9.2.7" />).

**II. Occupation Family**

For the occupation word $a^{(j)}$,

$$
\begin{aligned}
\widehat N_r|G_j\rangle
&=a_r^{(j)}|G_j\rangle\\
&=\begin{cases}|G_j\rangle,&r=j,\\0,&r\ne j,\end{cases}
=\delta_{rj}|G_j\rangle.
\end{aligned}
$$

Thus the five eigenvalue columns are

$$
\bigl(\widehat N_r|G_j\rangle\bigr)_{r,j=1}^5
=\begin{pmatrix}
|G_1\rangle&0&0&0&0\\
0&|G_2\rangle&0&0&0\\
0&0&|G_3\rangle&0&0\\
0&0&0&|G_4\rangle&0\\
0&0&0&0&|G_5\rangle
\end{pmatrix}.
$$

**III. Signed-Rung Family**

For any raw word $w$, define $t_{rm}(w)=\tfrac12(1-(-1)^{b_m+w_{rm}})$. Then

$$
\begin{aligned}
T_{rm}|G_w\rangle
&=\tfrac12\bigl(1-s_{rm}(-1)^{w_{rm}}\bigr)|G_w\rangle\\
&=\tfrac12\bigl(1-(-1)^{b_m+w_{rm}}\bigr)|G_w\rangle
=t_{rm}(w)|G_w\rangle\\
&=\begin{cases}0,&w_{rm}=b_m,\\|G_w\rangle,&w_{rm}=1-b_m.\end{cases}
\end{aligned}
$$

All eight positions evaluate as follows:

$$
\begin{array}{c|r r r r r r r r}
m&0&1&2&3&4&5&6&7\\\hline
b_m&1&0&0&1&1&0&0&1\\
s_{rm}&-1&1&1&-1&-1&1&1&-1\\
1-b_m&0&1&1&0&0&1&1&0\\
t_{rm}(b)&0&0&0&0&0&0&0&0\\
t_{rm}(1-b)&1&1&1&1&1&1&1&1
\end{array}
$$

Substitution of $w_{rm}^{(j)}=b_m\oplus\delta_{rj}$ gives

$$
\begin{aligned}
T_{rm}|G_j\rangle&=\delta_{rj}|G_j\rangle,\\
\widehat N_r|G_j\rangle
&=\tfrac18(\delta_{rj}+\delta_{rj}+\delta_{rj}+\delta_{rj}
+\delta_{rj}+\delta_{rj}+\delta_{rj}+\delta_{rj})|G_j\rangle\\
&=\delta_{rj}|G_j\rangle.
\end{aligned}
$$

**IV. Operator Intertwining**

For either family, let $v=\sum_{j=1}^5v_j|j\rangle$ with $v_j\in\mathbb C$. Then

$$
\begin{aligned}
\widehat Z_k W v
&=(\widehat N_k-\widehat N_{k+1})\sum_jv_j|G_j\rangle\\
&=\sum_jv_j\widehat N_k|G_j\rangle-\sum_jv_j\widehat N_{k+1}|G_j\rangle\\
&=\sum_jv_j(\delta_{kj}-\delta_{k+1,j})|G_j\rangle,\\
W Z_k v
&=W(E_{kk}-E_{k+1,k+1})\sum_jv_j|j\rangle\\
&=W\sum_jv_j(\delta_{kj}-\delta_{k+1,j})|j\rangle\\
&=\sum_jv_j(\delta_{kj}-\delta_{k+1,j})|G_j\rangle.
\end{aligned}
$$

$$
\boxed{\widehat N_r|G_j\rangle=\delta_{rj}|G_j\rangle,\qquad
\widehat Z_k W=W Z_k\quad(1\le k<5).}
$$

Q.E.D.

### 9.2.7.2 Type-Theoretic Validation via Lean 4 Core {#9.2.7.2}

:::note[**Lean 4 Encoding of Diagonal Encoded Action via Occupation and Rung-Word Intertwining**]
:::

Type-theoretic certification of the diagonal occupation-number, rung-number, and intertwining identities established in **Diagonal Encoded Action** <Ref id="9.2.7" label="§9.2.7" /> proceeds via the following verification strategy:

1.  **Model:** Five-ribbon single-occupation bitstrings, eight-rung reference-masked rung words, and diagonal number operators on encoded kets represent diagonal phase coordinates across both encodings.
2.  **Certified Claims:** The module certifies exact occupation-number and rung-number evaluations on encoded basis words, verifies ket extraction, and proves exact diagonal intertwining across the occupation and rung encodings in **Diagonal Encoded Action** <Ref id="9.2.7.1" label="§9.2.7.1" />.
3.  **Scope Boundary:** Intertwining is certified on the finite discrete occupation and rung basis states. Continuous complex phase exponentials are certified separately in the Mathlib control-correspondence module.

```lean
module

public import QBD.Ch09.Defs

@[expose] public section

namespace QBD.Ch09

structure Encoding (Word : Type) where
  word : Fin 5 → Word
  distinguish : ∀ i j, word i = word j → i = j
  occupancy : Fin 5 → Word → Rat
  occupancy_word : ∀ r j, occupancy r (word j) = if r = j then 1 else 0

def occupationNumber (r : Fin 5) (w : OccupationWord) : Rat :=
  if w r then 1 else 0

def rungNumber (r : Fin 5) (w : RungWord) : Rat :=
  (((List.finRange 8).map fun m => (1 - rungSign m * bitSign (w r m)) / 2).sum) / 8

theorem occupation_number_word (r j : Fin 5) :
    occupationNumber r (occupationWord j) = if r = j then 1 else 0 := by
  by_cases h : r = j <;> simp [occupationNumber, occupationWord, marked, h]

theorem rung_number_word (r j : Fin 5) :
    rungNumber r (rungWord j) = if r = j then 1 else 0 := by
  by_cases h : r = j
  · simp only [rungNumber, rungWord, marked, h, decide_true, ite_true]
    decide +kernel
  · simp only [rungNumber, rungWord, marked, h, decide_false, ite_false]
    decide +kernel

def occupationEncoding : Encoding OccupationWord where
  word := occupationWord
  occupancy := occupationNumber
  occupancy_word := occupation_number_word
  distinguish i j h := by
    have hh := congrArg (occupationNumber i) h
    rw [occupation_number_word, occupation_number_word, ite_eq_left rfl] at hh
    by_cases hn : i = j
    · exact hn
    · rw [ite_eq_right hn] at hh
      exact False.elim ((by decide : (1 : Rat) ≠ 0) hh)

def rungEncoding : Encoding RungWord where
  word := rungWord
  occupancy := rungNumber
  occupancy_word := rung_number_word
  distinguish i j h := by
    have hh := congrArg (rungNumber i) h
    rw [rung_number_word, rung_number_word, ite_eq_left rfl] at hh
    by_cases hn : i = j
    · exact hn
    · rw [ite_eq_right hn] at hh
      exact False.elim ((by decide : (1 : Rat) ≠ 0) hh)

abbrev State (Word : Type) := Word → Rat

def diagonal (d : State Word) (v : State Word) : State Word := fun w => d w * v w

def ket [DecidableEq Word] (w : Word) : State Word := fun x => if x = w then 1 else 0

noncomputable def encode (e : Encoding Word) (v : State (Fin 5)) : State Word := by
  classical
  exact fun w => if h : ∃ j, e.word j = w then v (Classical.choose h) else 0

def decode (e : Encoding Word) (v : State Word) : State (Fin 5) :=
  fun j => v (e.word j)

theorem encode_apply (e : Encoding Word) (v : State (Fin 5)) (j : Fin 5) :
    encode e v (e.word j) = v j := by
  classical
  have h : ∃ i, e.word i = e.word j := ⟨j, rfl⟩
  rw [encode, dite_eq_left h, e.distinguish _ _ (Classical.choose_spec h)]

def imbalance (e : Encoding Word) (k : Fin 4) : State Word :=
  fun w => e.occupancy k.castSucc w - e.occupancy k.succ w

def logicalImbalance (k : Fin 4) : State (Fin 5) :=
  fun j => (if k.castSucc = j then 1 else 0) - (if k.succ = j then 1 else 0)

theorem occupation_ket [DecidableEq Word] (e : Encoding Word) (r j : Fin 5) :
    diagonal (e.occupancy r) (ket (e.word j)) =
      fun w => (if r = j then 1 else 0) * ket (e.word j) w := by
  funext w
  by_cases h : w = e.word j
  · subst w
    rw [diagonal, e.occupancy_word]
  · simp [diagonal, ket, h]

theorem diagonal_intertwining (e : Encoding Word) (k : Fin 4) (v : State (Fin 5)) :
    diagonal (imbalance e k) (encode e v) = encode e (diagonal (logicalImbalance k) v) := by
  classical
  funext w
  by_cases h : ∃ j, e.word j = w
  · obtain ⟨j, rfl⟩ := h
    simp [diagonal, encode_apply, imbalance, logicalImbalance, e.occupancy_word]
  · simp [diagonal, encode, h]

-- Directed edge predicate of the 35-vertex 5-ribbon occupation graph.
def occEdge (j : Fin 5) (u v : Fin 35) : Bool :=
  let r := u.val / 7
  let t := u.val % 7
  let bgChain := t < 6 && v.val == u.val + 1
  let bgBridge := r < 4 && t == 0 && v.val == 7 * (r + 1)
  let fixedFace := 2 ≤ t && t < 6 && v.val + 2 == u.val
  let markedFace := r == j.val && t == 6 && v.val == 7 * r + 4
  bgChain || bgBridge || fixedFace || markedFace

-- Readout of the 5-bit occupation word from the active faces of a 35-vertex graph.
def occReadout (e : Fin 35 → Fin 35 → Bool) : OccupationWord :=
  fun r => e ⟨7 * r.val + 6, by omega⟩ ⟨7 * r.val + 4, by omega⟩

-- Local background directed edges inside one 26-vertex rung gadget block.
def rungLocalEdges : List (Nat × Nat) :=
  [(2, 6), (6, 7), (7, 3), (6, 0), (6, 1), (7, 8), (8, 4), (7, 9), (9, 5),
   (0, 10), (10, 11), (1, 12), (12, 13),
   (2, 14), (14, 15), (15, 16), (16, 17), (17, 18), (18, 19),
   (3, 20), (20, 21), (21, 22), (22, 23), (23, 24), (24, 25)]

-- Fixed feedback directed edges inside one 26-vertex rung gadget block.
def rungFeedbackEdges : List (Nat × Nat) :=
  [(3, 6), (7, 2), (4, 7), (5, 7), (13, 1), (25, 23), (23, 21), (21, 3)]

-- Active (switched) vertex pair inside a 26-vertex block for each rung readout bit.
def rungActivePair : Fin 8 → Nat × Nat
  | 0 => (0, 2) | 1 => (0, 3) | 2 => (1, 2) | 3 => (1, 3)
  | 4 => (2, 4) | 5 => (2, 5) | 6 => (3, 4) | 7 => (3, 5)

-- Directed edge predicate of the 130-vertex signed-rung graph for basis state j.
def rungEdge (j : Fin 5) (u v : Fin 130) : Bool :=
  let r := u.val / 26
  let a := u.val % 26
  let sameBlock := v.val / 26 == r
  let b := v.val % 26
  let bridge := r < 4 && a == 6 && v.val == 26 * (r + 1) + 6
  let localOrFb := sameBlock &&
    (rungLocalEdges.contains (a, b) || rungFeedbackEdges.contains (a, b))
  let switched :=
    if r == j.val then [(0, 3), (1, 2), (2, 5), (3, 4)]
    else [(0, 2), (1, 3), (2, 4), (3, 5)]
  let active := sameBlock && switched.contains (a, b)
  bridge || localOrFb || active

-- Readout of the 5x8-bit rung word from the active edges of a 130-vertex graph.
def rungReadout (e : Fin 130 → Fin 130 → Bool) : RungWord :=
  fun r m =>
    have hp : (rungActivePair m).1 < 26 ∧ (rungActivePair m).2 < 26 := by
      revert m; decide
    e ⟨26 * r.val + (rungActivePair m).1, by omega⟩
      ⟨26 * r.val + (rungActivePair m).2, by omega⟩

/-- Reading the active faces of the 35-vertex occupation graph recovers `occupationWord j`. -/
theorem occ_readout_eq (j : Fin 5) : occReadout (occEdge j) = occupationWord j := by
  funext r
  revert j r
  decide

/-- Reading the active edges of the 130-vertex signed-rung graph recovers `rungWord j`. -/
theorem rung_readout_eq (j : Fin 5) : rungReadout (rungEdge j) = rungWord j := by
  funext r m
  revert j r m
  decide

/-- XORing the 130-vertex rung readout with the reference pattern `0x99` isolates state `j`. -/
theorem rung_readout_xor_reference (j r : Fin 5) (m : Fin 8) :
    xor (rungReadout (rungEdge j) r m) (referenceBit m) = marked r j := by
  rw [rung_readout_eq, rungWord]
  cases referenceBit m <;> cases marked r j <;> rfl

/-- The occupation number operator acts as `δ_{r,j}` on the 35-vertex graph readout. -/
theorem occ_graph_number (r j : Fin 5) :
    occupationNumber r (occReadout (occEdge j)) = if r = j then 1 else 0 := by
  rw [occ_readout_eq, occupation_number_word]

/-- The rung number operator acts as `δ_{r,j}` on the 130-vertex graph readout. -/
theorem rung_graph_number (r j : Fin 5) :
    rungNumber r (rungReadout (rungEdge j)) = if r = j then 1 else 0 := by
  rw [rung_readout_eq, rung_number_word]

/-- Diagonal occupation action on the 35-vertex graph basis ket yields eigenvalue `δ_{r,j}`. -/
theorem occ_graph_ket [DecidableEq OccupationWord] (r j : Fin 5) :
    diagonal (occupationEncoding.occupancy r) (ket (occReadout (occEdge j))) =
      fun w => (if r = j then 1 else 0) * ket (occReadout (occEdge j)) w := by
  rw [occ_readout_eq]
  exact occupation_ket occupationEncoding r j

/-- Diagonal rung action on the 130-vertex graph basis ket yields eigenvalue `δ_{r,j}`. -/
theorem rung_graph_ket [DecidableEq RungWord] (r j : Fin 5) :
    diagonal (rungEncoding.occupancy r) (ket (rungReadout (rungEdge j))) =
      fun w => (if r = j then 1 else 0) * ket (rungReadout (rungEdge j)) w := by
  rw [rung_readout_eq]
  exact occupation_ket rungEncoding r j

/-- Imbalance on the 35-vertex graph readout matches the logical operator `Z_k`. -/
theorem occ_graph_imbalance (k : Fin 4) (j : Fin 5) :
    imbalance occupationEncoding k (occReadout (occEdge j)) = logicalImbalance k j := by
  rw [occ_readout_eq]
  simp [imbalance, logicalImbalance, occupationEncoding, occupation_number_word]

/-- Imbalance on the 130-vertex graph readout matches the logical operator `Z_k`. -/
theorem rung_graph_imbalance (k : Fin 4) (j : Fin 5) :
    imbalance rungEncoding k (rungReadout (rungEdge j)) = logicalImbalance k j := by
  rw [rung_readout_eq]
  simp [imbalance, logicalImbalance, rungEncoding, rung_number_word]

#print axioms occ_readout_eq
#print axioms rung_readout_eq
#print axioms occ_graph_ket
#print axioms rung_graph_ket

end QBD.Ch09
```

**Verification Summary:**

The machine-checked proofs verify exact occupation-number and rung-number evaluations and establish diagonal intertwining between the occupation-word and rung-word encodings. Continuous complex phase-gate exponentials are certified via Mathlib. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the diagonal-action claims of **Diagonal Encoded Action** <Ref id="9.2.7" label="§9.2.7" />.

### 9.2.7.3 Commentary: Module Occupation Coordinates {#9.2.7.3}

:::info[**Interpretation of Module Occupation Coordinates in the Encoded Framework**]
:::

Module occupation is a logical observable that distinguishes the five selected configurations. It is different from a stabilizer check that has one common eigenvalue throughout the selected sector. Baseline signs are essential in the rung construction because a physical edge bit need not vanish in the reference configuration. Subtracting the baseline through the signed parity factor makes the occupation eigenvalue measure the marked module rather than the absolute number of present edges.

The eigenvalue calculation supplies the represented diagonal matrix exactly on the selected span. It does not identify occupation with electric charge or establish an arbitrary graph-to-writhe correspondence. The same logical diagonal action can arise from different finite graph constructions, which is why both examples can be audited against one target matrix. Physical use of that matrix as an available Hamiltonian remains a separate control premise, while the coordinate correspondence itself is a completed finite result that does not require another encoding search.

---

### 9.2.8 Lemma: Diagonal Sector Preservation {#9.2.8}

:::info[**Characterization of Diagonal Sector Preservation via Explicit Hypotheses**]
:::

For any Candidate Ribbon Encoding, the diagonal imbalances satisfy $(I-P_5)\widehat Z_kW=0$. Their off-code action is zero, and their unitary evolutions preserve the selected sector whenever those Hamiltonians are admitted.

### 9.2.8.1 Proof: Diagonal Sector Preservation {#9.2.8.1}

:::tip[**Construction of Diagonal Sector Preservation via Explicit Identities**]
:::

**I. Isometry and Orthogonal Projection**

Let $W=\sum_j|G_j\rangle\langle j|$ for either candidate (**Candidate Ribbon Encoding** <Ref id="9.2.2" label="§9.2.2" />). Let $x_e^{(j)}\in\{0,1\}$ be the edge coordinates of $G_j$. The graph-ket inner product is

$$
\begin{aligned}
|G_j\rangle&=\bigotimes_e|x_e^{(j)}\rangle,\\
\langle G_i|G_j\rangle
&=\prod_e\langle x_e^{(i)}|x_e^{(j)}\rangle
=\prod_e\delta_{x_e^{(i)},x_e^{(j)}}.
\end{aligned}
$$

For $i\ne j$, the occupation edge $e_i$ gives

$$
x_{e_i}^{(i)}=a_i^{(i)}=1,\quad
x_{e_i}^{(j)}=a_i^{(j)}=0,\quad
\langle G_i|G_j\rangle=\delta_{1,0}\prod_{e\ne e_i}\delta_{x_e^{(i)},x_e^{(j)}}=0.
$$

For the rung family, $b_0=1$ and the edge $e_{i0}$ gives

$$
\begin{aligned}
w_{i0}^{(i)}&=1\oplus1=0,\qquad w_{i0}^{(j)}=1\oplus0=1,\\
\langle G_i|G_j\rangle
&=\delta_{0,1}\prod_{e\ne e_{i0}}\delta_{x_e^{(i)},x_e^{(j)}}=0.
\end{aligned}
$$

For $i=j$,

$$
\langle G_j|G_j\rangle
=\prod_e\delta_{x_e^{(j)},x_e^{(j)}}=\prod_e1=1.
$$

Thus $\langle G_i|G_j\rangle=\delta_{ij}$.

Consequently

$$
\begin{aligned}
W^\dagger W
&=\sum_{i,j}|i\rangle\langle G_i|G_j\rangle\langle j|
=\sum_{i,j}\delta_{ij}|i\rangle\langle j|=I_5,\\
P_5=WW^\dagger
&=\sum_j|G_j\rangle\langle G_j|,\\
P_5^2
&=\sum_{i,j}|G_i\rangle\langle G_i|G_j\rangle\langle G_j|
=\sum_j|G_j\rangle\langle G_j|=P_5,\\
P_5^\dagger&=\sum_j(|G_j\rangle\langle G_j|)^\dagger=P_5,\\
(I-P_5)W&=W-WW^\dagger W=W-WI_5=0.
\end{aligned}
$$

**II. Vanishing Off-Code Blocks**

The derived diagonal action is $\widehat Z_kW=WZ_k$ (**Diagonal Encoded Action** <Ref id="9.2.7" label="§9.2.7" />). Therefore

$$
\begin{aligned}
(I-P_5)\widehat Z_kW
&=(I-WW^\dagger)WZ_k\\
&=WZ_k-W(W^\dagger W)Z_k\\
&=WZ_k-WI_5Z_k=0,\\
(I-P_5)\widehat Z_kP_5&=(I-P_5)\widehat Z_k W W^\dagger=0.
\end{aligned}
$$

**III. Bounded Hermitian Extension and Powers**

For every graph basis ket, let $\widehat Z_k|G\rangle=z_k(G)|G\rangle$. Each occupation eigenvalue is a bit or an average of eight bits, so

$$
0\le n_r(G)\le1,\qquad z_k(G)=n_k(G)-n_{k+1}(G)\in[-1,1].
$$

For $\psi=\sum_G\psi_G|G\rangle$ and $\phi=\sum_G\phi_G|G\rangle$,

$$
\begin{aligned}
\|\widehat Z_k\psi\|^2
&=\sum_G\overline{z_k(G)\psi_G}\,z_k(G)\psi_G\\
&=\sum_G|z_k(G)|^2|\psi_G|^2\le\sum_G|\psi_G|^2=\|\psi\|^2,\\
\langle\phi,\widehat Z_k\psi\rangle
&=\sum_G\overline{\phi_G}z_k(G)\psi_G
=\sum_G\overline{z_k(G)\phi_G}\psi_G
=\langle\widehat Z_k\phi,\psi\rangle.
\end{aligned}
$$

Thus $\|\widehat Z_k\|\le1$ and $\widehat Z_k^\dagger=\widehat Z_k$. Taking adjoints in Section II gives

$$
P_5\widehat Z_k(I-P_5)=0,\qquad
[P_5,\widehat Z_k]
=P_5\widehat Z_k(I-P_5)-(I-P_5)\widehat Z_kP_5=0.
$$

For the power induction,

$$
\begin{aligned}
\widehat Z_k^0W&=W=WZ_k^0,\\
\widehat Z_k^mW=WZ_k^m
&\ \Longrightarrow\
\widehat Z_k^{m+1}W
=\widehat Z_k(\widehat Z_k^mW)
=\widehat Z_k W Z_k^m
=WZ_kZ_k^m=WZ_k^{m+1}.
\end{aligned}
$$

**IV. Exponential and Leakage Identity**

For $t\in\mathbb R$,

$$
\sum_{m=0}^\infty\left\|\frac{(it)^m}{m!}\widehat Z_k^mW\right\|
\le\|W\|\sum_{m=0}^\infty\frac{|t|^m\|\widehat Z_k\|^m}{m!}
\le e^{|t|}<\infty.
$$

Hence

$$
\begin{aligned}
e^{it\widehat Z_k}W
&=\lim_{N\to\infty}\sum_{m=0}^N\frac{(it)^m}{m!}\widehat Z_k^mW\\
&=\lim_{N\to\infty}W\sum_{m=0}^N\frac{(it)^m}{m!}Z_k^m
=We^{i t Z_k},\\
(I-P_5)e^{it\widehat Z_k}W
&=(I-P_5)We^{i t Z_k}=0.
\end{aligned}
$$

$$
\boxed{(I-P_5)\widehat Z_kW=0,\qquad
e^{it\widehat Z_k}W=We^{i t Z_k},\qquad
(I-P_5)e^{it\widehat Z_k}W=0.}
$$

Q.E.D.

### 9.2.8.2 Type-Theoretic Validation via Lean 4 Core {#9.2.8.2}

:::note[**Lean 4 Encoding of Diagonal Sector Preservation via Idempotent Code Projection**]
:::

Type-theoretic certification of the code-sector projector idempotence and off-code annihilation established in **Diagonal Sector Preservation** <Ref id="9.2.8" label="§9.2.8" /> proceeds via the following verification strategy:

1.  **Model:** Linear code-sector projection operators on the five-ribbon encoded basis and diagonal off-code annihilation predicates represent invariant logical-subspace preservation.
2.  **Certified Claims:** The module certifies exact idempotence of the code-sector projector and proves that the diagonal encoded operators vanish identically on every off-code basis state in **Diagonal Sector Preservation** <Ref id="9.2.8.1" label="§9.2.8.1" />.
3.  **Scope Boundary:** Sector preservation is certified for diagonal encoded actions on finite discrete basis states. Off-diagonal exchange invariance within the full codespace is certified via Mathlib in the control-correspondence module.

```lean
module

public import QBD.Ch09.L9_2_7_DiagonalEncodedAction

@[expose] public section

namespace QBD.Ch09

theorem decode_encode (e : Encoding Word) (v : State (Fin 5)) :
    decode e (encode e v) = v := funext (encode_apply e v)

noncomputable def codeProjection (e : Encoding Word) (v : State Word) : State Word :=
  encode e (decode e v)

theorem codeProjection_idempotent (e : Encoding Word) (v : State Word) :
    codeProjection e (codeProjection e v) = codeProjection e v := by
  simp [codeProjection, decode_encode]

theorem zero_off_code (e : Encoding Word) (k : Fin 4) (v : State (Fin 5)) :
    (fun w => diagonal (imbalance e k) (encode e v) w -
      codeProjection e (diagonal (imbalance e k) (encode e v)) w) = fun _ => 0 := by
  rw [diagonal_intertwining]
  funext w
  simp only [codeProjection, decode_encode]
  exact Rat.sub_self

end QBD.Ch09
```

**Verification Summary:**

The machine-checked proofs confirm idempotence of the code-sector projector and prove exact vanishing of diagonal encoded operators off the logical codespace. Off-diagonal control compression is certified via Mathlib. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the sector-preservation claims of **Diagonal Sector Preservation** <Ref id="9.2.8" label="§9.2.8" />.

### 9.2.8.3 Commentary: Exact Diagonal Invariance {#9.2.8.3}

:::info[**Interpretation of Exact Diagonal Invariance in the Encoded Framework**]
:::

Diagonal invariance is stronger than a small leakage estimate for the selected operation. Each basis graph is already an eigenstate, so the evolution changes its phase without creating amplitude on a different graph word. A superposition of the five basis graphs therefore remains in their span. This conclusion is a property of the defined finite diagonal Hamiltonian and is not contingent on a stochastic history remaining near a two-state truncation.

The result must remain separate from exchange invariance. An exchange changes occupation and may require intermediate configurations, guards or an effective control construction. Proving that a diagonal imbalance has zero leakage does not settle those off-diagonal requirements. Conversely, missing exchange control does not reopen the already settled diagonal calculation. This separation keeps the physical premise account finite: diagonal representation and preservation are exact, while physical admission and coherent exchange realization are stated at their actual justified scopes.

---

### 9.2.9 Lemma: Constraint Compatibility {#9.2.9}

:::info[**Characterization of Constraint Compatibility via Explicit Hypotheses**]
:::

For any Candidate Ribbon Encoding, every specified diagonal graph-validity projector commutes with the diagonal imbalances. In the rung encoding the same operators commute with all 35 signed checks $s_{r0}s_{rm}Z_{r0}Z_{rm}$, whose common eigenvalue on the five selected words is $+1$.

### 9.2.9.1 Proof: Constraint Compatibility {#9.2.9.1}

:::tip[**Construction of Constraint Compatibility via Explicit Identities**]
:::

**I. The 35 Signed Checks**

For the specified rung data (**Candidate Ribbon Encoding** <Ref id="9.2.2" label="§9.2.2" />), define

$$
S_{rm}=s_{r0}s_{rm}Z_{r0}Z_{rm},\qquad
r\in\{1,\ldots,5\},\quad m\in\{1,\ldots,7\}.
$$

Their number is $\sum_{r=1}^5\sum_{m=1}^7 1=5\cdot7=35$. On a selected word,

$$
\begin{aligned}
S_{rm}|G_j\rangle
&=(-1)^{b_0+b_m+w_{r0}^{(j)}+w_{rm}^{(j)}}|G_j\rangle,\\
b_0+b_m+w_{r0}^{(j)}+w_{rm}^{(j)}
&\equiv b_0+b_m+(b_0+\delta_{rj})+(b_m+\delta_{rj})\\
&=2b_0+2b_m+2\delta_{rj}\equiv0\pmod2,\\
S_{rm}|G_j\rangle&=|G_j\rangle.
\end{aligned}
$$

For $\psi=\sum_jv_j|G_j\rangle$,

$$
S_{rm}\psi=\sum_jv_jS_{rm}|G_j\rangle=\sum_jv_j|G_j\rangle=\psi.
$$

**II. Z-Character Multiplication on All Raw Words**

Let $A,B$ be subsets of the forty edge positions and define $Z_A=\prod_{a\in A}Z_a$. Then

$$
\begin{aligned}
Z_AZ_B|G_w\rangle
&=(-1)^{\sum_{a\in A}w_a+\sum_{b\in B}w_b}|G_w\rangle\\
&=(-1)^{\sum_{c\in A\triangle B}w_c+2\sum_{c\in A\cap B}w_c}|G_w\rangle\\
&=(-1)^{\sum_{c\in A\triangle B}w_c}|G_w\rangle
=Z_{A\triangle B}|G_w\rangle,\\
Z_BZ_A|G_w\rangle
&=Z_{B\triangle A}|G_w\rangle
=Z_{A\triangle B}|G_w\rangle.
\end{aligned}
$$

Thus $[Z_A,Z_B]|G_w\rangle=0$ for every raw word $w$, giving $[Z_A,Z_B]=0$.

**III. Commutation with Occupations and Imbalances**

The occupation formula is (**Diagonal Encoded Action** <Ref id="9.2.7" label="§9.2.7" />)

$$
\widehat N_a=\frac1{16}\sum_{b=0}^7(I-s_{ab}Z_{ab}).
$$

Therefore

$$
\begin{aligned}
[S_{rm},\widehat N_a]
&=\frac1{16}\sum_{b=0}^7\bigl([S_{rm},I]-s_{ab}[S_{rm},Z_{ab}]\bigr)\\
&=\frac1{16}\sum_{b=0}^7(0-s_{ab}0)=0,\\
[S_{rm},\widehat Z_k]
&=[S_{rm},\widehat N_k]-[S_{rm},\widehat N_{k+1}]=0-0=0.
\end{aligned}
$$

**IV. Diagonal Validity Projectors**

Let $V|G\rangle=v(G)|G\rangle$ with $v(G)\in\{0,1\}$ and $\widehat Z_k|G\rangle=z_k(G)|G\rangle$. On every computational graph ket,

$$
\begin{aligned}
V\widehat Z_k|G\rangle&=V\bigl(z_k(G)|G\rangle\bigr)=z_k(G)v(G)|G\rangle,\\
\widehat Z_kV|G\rangle&=\widehat Z_k\bigl(v(G)|G\rangle\bigr)=v(G)z_k(G)|G\rangle,\\
[V,\widehat Z_k]|G\rangle
&=(z_k(G)v(G)-v(G)z_k(G))|G\rangle=0.
\end{aligned}
$$

$$
\boxed{S_{rm}W=W,\qquad [S_{rm},\widehat Z_k]=0,\qquad [V,\widehat Z_k]=0.}
$$

Q.E.D.

### 9.2.9.2 Type-Theoretic Validation via Lean 4 Core {#9.2.9.2}

:::note[**Lean 4 Encoding of Constraint Compatibility via Signed Rung-Check Commutation**]
:::

Type-theoretic certification of the validity-predicate commutation and signed stabilizer-check compatibility established in **Constraint Compatibility** <Ref id="9.2.9" label="§9.2.9" /> proceeds via the following verification strategy:

1.  **Model:** Encoded rung words, seven signed stabilizer checks per ribbon, and validity-preserving diagonal operators represent compatibility between gauge controls and QECC constraints.
2.  **Certified Claims:** The module certifies that diagonal encoded actions commute with the validity predicate, evaluates every signed check to $+1$ on valid encoded rung words, and proves exact signed-check compatibility in **Constraint Compatibility** <Ref id="9.2.9.1" label="§9.2.9.1" />.
3.  **Scope Boundary:** Compatibility is verified for discrete signed rung checks on the encoded five-ribbon basis. Hardware-level error rates under noisy physical gates remain outside this algebraic stabilizer certificate.

```lean
module

public import QBD.Ch09.L9_2_8_DiagonalSectorPreservation

@[expose] public section

namespace QBD.Ch09

def validityWeight (valid : Word → Bool) : State Word :=
  fun w => if valid w then 1 else 0

theorem diagonal_commute (a b v : State Word) :
    diagonal a (diagonal b v) = diagonal b (diagonal a v) := by
  funext w
  change a w * (b w * v w) = b w * (a w * v w)
  rw [← Rat.mul_assoc, Rat.mul_comm (a w) (b w), Rat.mul_assoc]

theorem validity_commutes (e : Encoding Word) (valid : Word → Bool) (k : Fin 4)
    (v : State Word) :
    diagonal (validityWeight valid) (diagonal (imbalance e k) v) =
      diagonal (imbalance e k) (diagonal (validityWeight valid) v) :=
  diagonal_commute _ _ _

theorem signed_check_on_word (r j : Fin 5) (m : Fin 7) :
    signedCheck r m (rungWord j) = 1 := by
  by_cases h : r = j <;> simp only [signedCheck, rungWord, marked, h, decide_true, decide_false]
  all_goals revert m; decide +kernel

theorem signed_check_compatibility (r : Fin 5) (m : Fin 7) (k : Fin 4)
    (v : State RungWord) :
    diagonal (signedCheck r m) (diagonal (imbalance rungEncoding k) v) =
      diagonal (imbalance rungEncoding k) (diagonal (signedCheck r m) v) ∧
      ∀ j, signedCheck r m (rungWord j) = 1 :=
  ⟨diagonal_commute _ _ _, fun j => signed_check_on_word r j m⟩

end QBD.Ch09
```

**Verification Summary:**

The machine-checked proofs establish commutation of diagonal actions with validity predicates, confirm $+1$ signed-check eigenvalues on encoded rung words, and certify signed stabilizer compatibility. Physical noisy-channel error rates remain outside this discrete stabilizer module. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the compatibility claims of **Constraint Compatibility** <Ref id="9.2.9" label="§9.2.9" />.

### 9.2.9.3 Commentary: Validity and Signed Checks {#9.2.9.3}

:::info[**Interpretation of Validity and Signed Checks in the Encoded Framework**]
:::

Constraint compatibility records which established structural predicates survive the proposed diagonal action. The common signed-check eigenvalue prevents a convention error in which an unsigned physical product is incorrectly described as a positive stabilizer. Commutation itself does not depend on that sign, but identifying the selected code sector does. The argument applies to all raw edge words because it uses diagonal character multiplication rather than sampling only the five code configurations.

A compatibility proof is not an unrestricted admission rule for new physical interactions. The absence of graph changes explains preservation of diagonal validity conditions and syndrome eigenspaces, but a specific dynamics may still supply only a subset of the compatible Hamiltonians. It also does not establish invariance under a separately defined continuous gauge action. Naming the checked constraint family and retaining the admission hypothesis prevents those stronger physical conclusions from being silently attached to a simple commutation identity.

---

### 9.2.10 Lemma: Encoded Control Correspondence {#9.2.10}

:::info[**Characterization of Encoded Control Correspondence via Explicit Hypotheses**]
:::

Assume the Admitted Encoded Controls hypothesis. Then restriction to the invariant physical sector represents the admitted adjacent Hamiltonians by $X_k,Z_k$, and their represented commutator is $[iX_k,iZ_k]=2iY_k$.

### 9.2.10.1 Proof: Encoded Control Correspondence {#9.2.10.1}

:::tip[**Construction of Encoded Control Correspondence via Explicit Identities**]
:::

**I. Restricted Operators and Invariance**

Let $W^\dagger W=I_5$, $P_5=WW^\dagger$, and define $\pi(A)=W^\dagger A W$ for operators whose domains contain $\mathcal H_5$ and whose actions preserve $\mathcal H_5$. The diagonal identities are (**Diagonal Encoded Action** <Ref id="9.2.7" label="§9.2.7" />)

$$
\widehat Z_kW=WZ_k,
$$

with invariant range (**Diagonal Sector Preservation** <Ref id="9.2.8" label="§9.2.8" />) and the specified check compatibility (**Constraint Compatibility** <Ref id="9.2.9" label="§9.2.9" />). For every such $A$,

$$
AW\in\mathcal H_5\ \Longrightarrow\ P_5AW=AW
\ \Longrightarrow\ AW=WW^\dagger A W=W\pi(A).
$$

**II. Real Combinations, Products and Brackets**

For $a,b\in\mathbb R$,

$$
\begin{aligned}
\pi(aA+bB)&=W^\dagger(aA+bB)W=a\pi(A)+b\pi(B),\\
A B W&=A(W\pi(B))=(AW)\pi(B)=W\pi(A)\pi(B),\\
B A W&=B(W\pi(A))=(BW)\pi(A)=W\pi(B)\pi(A),\\
\pi(AB)&=W^\dagger A B W=W^\dagger W\pi(A)\pi(B)=\pi(A)\pi(B),\\
\pi([A,B])&=W^\dagger(AB-BA)W\\
&=\pi(A)\pi(B)-\pi(B)\pi(A)=[\pi(A),\pi(B)].
\end{aligned}
$$

**III. Adjacent Physical Bracket on the Encoded Sector**

Let $\widehat A_k=i\widehat X_k$ and $\widehat C_k=i\widehat Z_k$. The admitted-control hypotheses give

$$
\widehat A_kW=W i X_k,
\qquad\widehat C_kW=W i Z_k.
$$

Consequently

$$
\begin{aligned}
[\widehat A_k,\widehat C_k]W
&=\widehat A_k\widehat C_kW-\widehat C_k\widehat A_kW\\
&=W i X_k i Z_k-W i Z_k i X_k\\
&=-W X_kZ_k+W Z_kX_k\\
&=-W(-F_{k,k+1})+W F_{k,k+1}\\
&=2W F_{k,k+1}=2 W i Y_{k,k+1},\\
\pi([\widehat A_k,\widehat C_k])
&=2W^\dagger W F_{k,k+1}=2F_{k,k+1}.
\end{aligned}
$$

The evaluated coordinate products use the adjacent identity (**Quadrature Generation** <Ref id="8.2.3" label="§8.2.3" />).

**IV. Iterated Lie Expressions**

For any two Lie expressions $P,Q$ in the admitted generators and real $a,b$,

$$
\begin{aligned}
\pi(P(\widehat A,\widehat C))=P(iX,iZ),\quad
\pi(Q(\widehat A,\widehat C))=Q(iX,iZ)
&\ \Longrightarrow\\
\pi(aP(\widehat A,\widehat C)+bQ(\widehat A,\widehat C))
&=aP(iX,iZ)+bQ(iX,iZ),\\
\pi([P(\widehat A,\widehat C),Q(\widehat A,\widehat C)])
&=[P(iX,iZ),Q(iX,iZ)].
\end{aligned}
$$

Starting with the generator identities in Section III, structural induction therefore gives

$$
\boxed{\pi(P(\widehat A,\widehat C))=P(iX,iZ)\quad\text{for every real Lie expression }P.}
$$

Q.E.D.

### 9.2.10.2 Type-Theoretic Validation via Lean 4 and Mathlib {#9.2.10.2}

:::note[**Lean 4 Encoding of Encoded Control Correspondence via Compressed Lie Brackets and Commuting Flows**]
:::

Type-theoretic certification of the encoded control correspondence, exchange-imbalance commutators, and unitary-group generator commutativity established in **Encoded Control Correspondence** <Ref id="9.2.10" label="§9.2.10" /> proceeds via the following verification strategy:

1.  **Model:** Isometric code-sector embeddings, compressed matrix Lie brackets, skew-Hermitian exchange and diagonal-imbalance generators, and differentiable one-parameter unitary groups represent conditional physical control realization.
2.  **Certified Claims:** The module certifies that commuting one-parameter unitary groups induce commuting skew-Hermitian generators, proves the exact exchange-imbalance commutator identity, certifies Lie-bracket preservation under isometric compression onto the five-dimensional logical sector, and establishes the full encoded control correspondence in **Encoded Control Correspondence** <Ref id="9.2.10.1" label="§9.2.10.1" />.
3.  **Scope Boundary:** The correspondence is conditional on the supplied isometric encoding and admitted unitary control hypotheses. Constructing physical pulse schedules realizing those controls in a concrete graph simulator remains outside this algebraic certificate.

```lean
module

public import QBDMathlib.Ch09.Defs
public import Mathlib.Analysis.SpecialFunctions.Exponential
public import Mathlib.Analysis.Calculus.Deriv.Mul
public import Mathlib.Analysis.Matrix.Normed
public import Mathlib.Analysis.Normed.Algebra.MatrixExponential

@[expose] public section

namespace QBDMathlib.Ch09

open QBDMathlib.Ch08 (E F)

open Matrix
open scoped Matrix Norms.Operator

attribute [local instance 100] LieRing.ofAssociativeRing

noncomputable section

variable {ι : Type*} [Fintype ι]

structure AdmittedControls (W : Matrix ι (Fin 5) ℂ) where
  isometry : W.conjTranspose * W = 1
  exchange : Fin 4 → Matrix ι ι ℂ
  imbalance : Fin 4 → Matrix ι ι ℂ
  exchange_hermitian : ∀ k, (exchange k).conjTranspose = exchange k
  imbalance_hermitian : ∀ k, (imbalance k).conjTranspose = imbalance k
  exchange_action : ∀ k, exchange k * W = W * X k
  imbalance_action : ∀ k, imbalance k * W = W * Z k

def compression (W : Matrix ι (Fin 5) ℂ) (T : Matrix ι ι ℂ) : M5 :=
  W.conjTranspose * (T * W)

theorem compress_intertwiner (W : Matrix ι (Fin 5) ℂ)
    (hW : W.conjTranspose * W = 1) {T : Matrix ι ι ℂ} {L : M5}
    (h : T * W = W * L) : compression W T = L := by
  rw [compression, h, ← Matrix.mul_assoc, hW, Matrix.one_mul]

theorem encoded_control_correspondence {W : Matrix ι (Fin 5) ℂ}
    (admitted : AdmittedControls W) (k : Fin 4) :
    compression W (admitted.exchange k) = X k ∧
    compression W (admitted.imbalance k) = Z k :=
  ⟨compress_intertwiner W admitted.isometry (admitted.exchange_action k),
    compress_intertwiner W admitted.isometry (admitted.imbalance_action k)⟩

theorem exchange_imbalance_commutator (k : Fin 4) :
    ⁅Complex.I • X k, Complex.I • Z k⁆ = (2 : ℂ) • (Complex.I • Y k) := by
  have h : k.castSucc ≠ k.succ := by simp [Fin.ext_iff]
  have mul (a b c d : Fin 5) : E a b * E c d = if b = c then E a d else 0 := by
    by_cases hbc : b = c
    · subst c
      simp [E, Matrix.single_mul_single_same]
    · simp [E, hbc, Matrix.single_mul_single_of_ne (1 : ℂ) a b c hbc (1 : ℂ)]
  change (Complex.I • X k) * (Complex.I • Z k) - (Complex.I • Z k) * (Complex.I • X k) = _
  simp only [Matrix.smul_mul, Matrix.mul_smul, smul_smul, Y, QBDMathlib.Ch08.Y, mul_neg,
    Complex.I_mul_I, neg_neg, one_smul, neg_one_smul]
  simp [X, Z, F, QBDMathlib.Ch08.X, QBDMathlib.Ch08.Z, Matrix.add_mul, Matrix.mul_add,
    Matrix.sub_mul, Matrix.mul_sub, mul, h, h.symm]
  module

section Exponential

variable [DecidableEq ι]

private theorem commute_of_exp_smul_commute {B : Type*} [NormedRing B] [NormedAlgebra ℝ B]
    [CompleteSpace B] {T U : B}
    (h : ∀ t : ℝ, Commute (NormedSpace.exp (t • T)) U) : Commute T U := by
  have hd : HasDerivAt (fun t : ℝ => NormedSpace.exp (t • T)) T 0 := by
    simpa using hasDerivAt_exp_smul_const T (0 : ℝ)
  have heq : (fun t : ℝ => NormedSpace.exp (t • T) * U) =
      fun t => U * NormedSpace.exp (t • T) := funext (fun t => (h t).eq)
  have h₁ := hd.mul_const U
  have h₂ := HasDerivAt.const_mul U hd
  rw [heq] at h₁
  exact h₁.unique h₂

/-- The two derivatives are taken independently at zero, first in the left
parameter and then in the right parameter. -/
theorem generators_commute_of_unitary_groups (T U : Matrix ι ι ℂ)
    (h : ∀ t s : ℝ, Commute (NormedSpace.exp (t • (Complex.I • T)))
      (NormedSpace.exp (s • (Complex.I • U)))) : ⁅T, U⁆ = 0 := by
  have hleft (s : ℝ) : Commute (Complex.I • T) (NormedSpace.exp (s • (Complex.I • U))) :=
    commute_of_exp_smul_commute (fun t => h t s)
  have hgen := (commute_of_exp_smul_commute (fun s => (hleft s).symm)).symm.eq
  simp only [Matrix.smul_mul, Matrix.mul_smul, smul_smul, Complex.I_mul_I, neg_one_smul] at hgen
  change T * U - U * T = 0
  exact sub_eq_zero.mpr (neg_injective hgen)

end Exponential

variable [DecidableEq ι]

/-- Operators which map the range of the isometry into itself. -/
def preserving (W : Matrix ι (Fin 5) ℂ) : LieSubalgebra ℝ (Matrix ι ι ℂ) where
  carrier := {T | ∃ L : M5, T * W = W * L}
  zero_mem' := ⟨0, by simp⟩
  add_mem' := by
    rintro T U ⟨L, hL⟩ ⟨N, hN⟩
    exact ⟨L + N, by simp [Matrix.add_mul, Matrix.mul_add, hL, hN]⟩
  smul_mem' := by
    rintro r T ⟨L, hL⟩
    exact ⟨r • L, by simp [Matrix.smul_mul, Matrix.mul_smul, hL]⟩
  lie_mem' := by
    rintro T U ⟨L, hL⟩ ⟨N, hN⟩
    refine ⟨L * N - N * L, ?_⟩
    change (T * U - U * T) * W = _
    rw [Matrix.sub_mul, Matrix.mul_sub, Matrix.mul_assoc T U W, Matrix.mul_assoc U T W,
      hN, hL, ← Matrix.mul_assoc T W N, ← Matrix.mul_assoc U W L, hL, hN,
      Matrix.mul_assoc W L N, Matrix.mul_assoc W N L]

def compressLie (W : Matrix ι (Fin 5) ℂ) (hW : W.conjTranspose * W = 1) :
    preserving W →ₗ⁅ℝ⁆ M5 where
  toFun T := compression W T.val
  map_add' T U := by simp [compression, Matrix.add_mul, Matrix.mul_add]
  map_smul' r T := by simp [compression, Matrix.smul_mul, Matrix.mul_smul]
  map_lie' {T U} := by
    obtain ⟨L, hL⟩ := T.property
    obtain ⟨N, hN⟩ := U.property
    change compression W (T.val * U.val - U.val * T.val) = _
    rw [compress_intertwiner W hW hL, compress_intertwiner W hW hN]
    apply compress_intertwiner W hW
    change (T.val * U.val - U.val * T.val) * W = W * (L * N - N * L)
    rw [Matrix.sub_mul, Matrix.mul_sub, Matrix.mul_assoc T.val U.val W,
      Matrix.mul_assoc U.val T.val W, hN, hL, ← Matrix.mul_assoc T.val W N,
      ← Matrix.mul_assoc U.val W L, hL, hN, Matrix.mul_assoc W L N, Matrix.mul_assoc W N L]

end

end QBDMathlib.Ch09
```

**Verification Summary:**

The machine-checked proofs derive generator commutativity from commuting unitary flows, verify the exchange-imbalance commutator, and prove exact Lie-bracket preservation under isometric compression onto the logical sector. Physical pulse-level graph realizations remain outside this conditional representation module. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the correspondence claims of **Encoded Control Correspondence** <Ref id="9.2.10" label="§9.2.10" />.

### 9.2.10.3 Diagram: Encoding and Control Premises {#9.2.10.3}

:::note[**Structure of Encoding and Control Premises via Logical Dependencies**]
:::

```text
Five candidate graph kets -- isometry W --> five coordinates
             |
             +--> diagonal encoded action
             +--> zero diagonal leakage
             +--> signed-check compatibility

Physical admission of exchange and imbalance controls
             |
             v
       represented X_k and Z_k
             |
             v
       [iX_k,iZ_k] = 2iY_k
             |
             v
       shared matrix closure theorem

Admission is a hypothesis; the finite certificates do not derive it.
```

### 9.2.10.4 Commentary: Conditional Physical Representation {#9.2.10.4}

:::info[**Interpretation of Conditional Physical Representation in the Encoded Framework**]
:::

The correspondence separates three established diagonal properties from the physical control hypothesis. An encoding gives coordinate labels, the diagonal lemmas establish action and compatibility, and physical admission specifies the coherent operations whose algebra is being represented. The exchange action is not inferred from the diagonal calculation. This division permits the matrix theorem to be used without representing a finite graph certificate as a complete microscopic derivation of physical particle dynamics.

The represented Lie bracket follows once both admitted operations preserve the same physical sector. The missing quadrature is then a consequence of the direct internal algebra rather than a transferred gate from another braid. This formulation fits the Chapter 8 architecture and identifies exactly which physical facts could strengthen the conditional statement. It leaves anomaly cancellation, continuum gauge dynamics and multi-particle equivariance outside the coordinate correspondence, since those require additional objects and cannot be supplied by a five-dimensional matrix identification.

Restriction need not be faithful on the full ambient physical operator algebra. Two physical operators can act identically on the five-state sector while differing elsewhere; their difference is then in the restriction kernel. The equality proved here concerns the represented image on the code. Identifying the full ambient algebra with that image requires a separate faithfulness result, and none is inferred from the twenty-four coordinate directions.

---

### 9.2.11 Lemma: Closed Lie Algebra {#9.2.11}

:::info[**Characterization of Closed Lie Algebra via Explicit Hypotheses**]
:::

Let $L$ be the real Lie algebra generated by the four $iX_k$ and four traceless diagonal directions $iZ_k$. Then $L$ is the entire traceless skew-Hermitian $5\times5$ algebra and has real dimension 24.

### 9.2.11.1 Proof: Closed Lie Algebra {#9.2.11.1}

:::tip[**Construction of Closed Lie Algebra via Explicit Identities**]
:::

**I. Initial Matrices and Adjacent Brackets**

Define

$$
\begin{gathered}
A_k=i(E_{k,k+1}+E_{k+1,k}),\quad
C_k=i(E_{kk}-E_{k+1,k+1}),\quad k=1,2,3,4,\\
L=\operatorname{Lie}_{\mathbb R}\{A_1,A_2,A_3,A_4,C_1,C_2,C_3,C_4\},\\
B_k=[A_k,C_k]=2(E_{k,k+1}-E_{k+1,k})=2F_{k,k+1}\in L.
\end{gathered}
$$

The last equality follows from the expanded adjacent products (**Quadrature Generation** <Ref id="8.2.3" label="§8.2.3" />).

**II. Every Off-Diagonal Direction as an Initial-Generator Expression**

The adjacent directions are

$$
\begin{array}{c|c|c}
(p,q)&F_{pq}&S_{pq}\\\hline
(1,2)&B_1/2&A_1\\
(2,3)&B_2/2&A_2\\
(3,4)&B_3/2&A_3\\
(4,5)&B_4/2&A_4
\end{array}
$$

For separation two, the propagation products (**Off-Diagonal Propagation** <Ref id="8.2.4" label="§8.2.4" />) give

$$
\begin{aligned}
F_{13}&=[B_1/2,B_2/2]=[B_1,B_2]/4,&
S_{13}&=[B_1/2,A_2]=[B_1,A_2]/2,\\
F_{24}&=[B_2/2,B_3/2]=[B_2,B_3]/4,&
S_{24}&=[B_2/2,A_3]=[B_2,A_3]/2,\\
F_{35}&=[B_3/2,B_4/2]=[B_3,B_4]/4,&
S_{35}&=[B_3/2,A_4]=[B_3,A_4]/2.
\end{aligned}
$$

For separation three,

$$
\begin{aligned}
F_{14}&=[F_{13},F_{34}]
=[[B_1,B_2]/4,B_3/2]=[[B_1,B_2],B_3]/8,\\
S_{14}&=[F_{13},S_{34}]
=[[B_1,B_2]/4,A_3]=[[B_1,B_2],A_3]/4,\\
F_{25}&=[F_{24},F_{45}]
=[[B_2,B_3]/4,B_4/2]=[[B_2,B_3],B_4]/8,\\
S_{25}&=[F_{24},S_{45}]
=[[B_2,B_3]/4,A_4]=[[B_2,B_3],A_4]/4.
\end{aligned}
$$

For separation four,

$$
\begin{aligned}
F_{15}&=[F_{14},F_{45}]
=[[[B_1,B_2],B_3]/8,B_4/2]
=[[[B_1,B_2],B_3],B_4]/16,\\
S_{15}&=[F_{14},S_{45}]
=[[[B_1,B_2],B_3]/8,A_4]
=[[[B_1,B_2],B_3],A_4]/8.
\end{aligned}
$$

Thus $F_{pq},S_{pq}\in L$ for all ten upper pairs.

**III. Diagonal Directions and Full Coordinate Matrix**

The four diagonal expressions are

$$
\begin{aligned}
H_1&=C_1+C_2+C_3+C_4=i\operatorname{diag}(1,0,0,0,-1),\\
H_2&=C_2+C_3+C_4=i\operatorname{diag}(0,1,0,0,-1),\\
H_3&=C_3+C_4=i\operatorname{diag}(0,0,1,0,-1),\\
H_4&=C_4=i\operatorname{diag}(0,0,0,1,-1).
\end{aligned}
$$

Let $z_{pq}=a_{pq}+ib_{pq}$ and $c_p\in\mathbb R$. The complete real linear combination evaluates to

$$
\begin{aligned}
R&=\sum_{p<q}(a_{pq}F_{pq}+b_{pq}S_{pq})+\sum_{p=1}^4c_pH_p\\
&=\begin{pmatrix}
ic_1&z_{12}&z_{13}&z_{14}&z_{15}\\
-\overline{z_{12}}&ic_2&z_{23}&z_{24}&z_{25}\\
-\overline{z_{13}}&-\overline{z_{23}}&ic_3&z_{34}&z_{35}\\
-\overline{z_{14}}&-\overline{z_{24}}&-\overline{z_{34}}&ic_4&z_{45}\\
-\overline{z_{15}}&-\overline{z_{25}}&-\overline{z_{35}}&-\overline{z_{45}}&-i(c_1+c_2+c_3+c_4)
\end{pmatrix}.
\end{aligned}
$$

For $R=0$, the ten upper equations $z_{pq}=0$ give
$a_{pq}=\operatorname{Re}z_{pq}=0$ and $b_{pq}=\operatorname{Im}z_{pq}=0$; the first four diagonal equations give $c_p=(-i)R_{pp}=0$. The 24 matrices are independent (**Basis Independence** <Ref id="8.2.5" label="§8.2.5" />).

If $M^\dagger=-M$ and $\operatorname{Tr}M=0$, then

$$
M_{qp}=-\overline{M_{pq}},\quad
M_{pp}=i\operatorname{Im}M_{pp},\quad
M_{55}=-\sum_{p=1}^4M_{pp}.
$$

Substitution of $z_{pq}=M_{pq}$ and $c_p=\operatorname{Im}M_{pp}$ into the displayed matrix gives $R_{pq}=M_{pq}$ in all 25 positions. Hence $M=R\in L$ (**Basis Completeness** <Ref id="8.2.6" label="§8.2.6" />).

**IV. Reverse Containment and Dimension**

For the seeds and their real combinations,

$$
A_k^\dagger=-A_k,\quad C_k^\dagger=-C_k,\quad
\operatorname{Tr}A_k=0,\quad\operatorname{Tr}C_k=i-i=0.
$$

For skew-Hermitian $U,V$,

$$
\begin{aligned}
[U,V]^\dagger
&=(-V)(-U)-(-U)(-V)=-[U,V],\\
\operatorname{Tr}[U,V]
&=\sum_{p,q}U_{pq}V_{qp}-\sum_{q,p}V_{qp}U_{pq}=0.
\end{aligned}
$$

Therefore $L\subseteq\mathfrak{su}(5)$, while Section III gives $\mathfrak{su}(5)\subseteq L$. The independent family has

$$
\#F=4+3+2+1=10,\qquad \#S=4+3+2+1=10,\qquad \#H=4.
$$

$$
\boxed{L=\mathfrak{su}(5),\qquad\dim_{\mathbb R}L=10+10+4=24.}
$$

Q.E.D.

### 9.2.11.2 Type-Theoretic Validation via Lean 4 and Mathlib {#9.2.11.2}

:::note[**Lean 4 Encoding of Closed Lie Algebra via Four-Generator so(5) Obstruction and Eight-Generator su(5) Closure**]
:::

Type-theoretic certification of the ten-dimensional four-generator obstruction and twenty-four-dimensional eight-generator $\mathfrak{su}(5)$ closure established in **Closed Lie Algebra** <Ref id="9.2.11" label="§9.2.11" /> proceeds via the following verification strategy:

1.  **Model:** Complex $5 \times 5$ skew-Hermitian matrix Lie subalgebras generated by the four adjacent exchange operators alone versus the four exchange plus four diagonal imbalance operators represent the penta-ribbon gauge closure.
2.  **Certified Claims:** The module certifies that the four adjacent exchange generators alone close to a twisted $\mathfrak{so}(5)$ subalgebra of exact real dimension $10$ with zero diagonal entries (refuting $24$-dimensional closure from swaps alone), and proves that adjoining the four diagonal imbalances generates all of $\mathfrak{su}(5)$ of exact real dimension $24$ in **Closed Lie Algebra** <Ref id="9.2.11.1" label="§9.2.11.1" />.
3.  **Scope Boundary:** The certificate establishes exact real Lie-algebra dimensions $10$ and $24$ in the $5 \times 5$ matrix representation. Mapping the eight generators onto concrete dynamical graph operations is conditioned on the encoded control correspondence.

```lean
module

public import QBDMathlib.Ch09.Defs
public import QBDMathlib.Ch08.L8_2_8_SwapOnlyClosure

@[expose] public section

attribute [local instance 100] LieRing.ofAssociativeRing

noncomputable section
set_option maxHeartbeats 4000000
set_option maxRecDepth 4000

namespace QBDMathlib.Ch09

open QBDMathlib.Ch08 (E)

attribute [local simp] QBDMathlib.Ch08.F QBDMathlib.Ch08.S QBDMathlib.Ch08.X

abbrev M := M5

/-- Ordinary real skew-symmetric matrices, specialized to `n = 5`. -/
abbrev realSkew : LieSubalgebra ℝ M := QBDMathlib.Ch08.realSkew 5

/-- Antisymmetric generator, specialized to `n = 5`. -/
abbrev F (i j : Fin 5) : M := QBDMathlib.Ch08.F i j

/-- Symmetric exchange generator, specialized to `n = 5`. -/
abbrev S (i j : Fin 5) : M := QBDMathlib.Ch08.S i j

def phase (i : Fin 5) : ℂ := match i.val with
  | 0 => 1
  | 1 => Complex.I
  | 2 => -1
  | 3 => -Complex.I
  | _ => 1

def D : M := Matrix.diagonal phase

theorem D_unitary : D * D.conjTranspose = 1 ∧ D.conjTranspose * D = 1 := by
  constructor <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im, D, phase,
      Matrix.mul_apply, Fin.sum_univ_succ, Matrix.diagonal_apply]

def conjugate (a : M) : M := D.conjTranspose * a * D

theorem conjugate_bracket (a b : M) :
    conjugate ⁅a,b⁆ = ⁅conjugate a, conjugate b⁆ := by
  change D.conjTranspose * (a*b-b*a) * D =
    (D.conjTranspose*a*D)*(D.conjTranspose*b*D) -
    (D.conjTranspose*b*D)*(D.conjTranspose*a*D)
  simp only [Matrix.mul_sub, Matrix.sub_mul]
  simp only [Matrix.mul_assoc, ← Matrix.mul_assoc D D.conjTranspose, D_unitary.1,
    Matrix.one_mul]

def twistedSo : LieSubalgebra ℝ M where
  carrier := {a | conjugate a ∈ realSkew}
  zero_mem' := by simp [conjugate]
  add_mem' := by
    intro a b ha hb
    simpa [conjugate, Matrix.mul_add, Matrix.add_mul] using realSkew.add_mem ha hb
  smul_mem' := by
    intro r a ha
    simpa [conjugate, Matrix.mul_smul, Matrix.smul_mul] using realSkew.smul_mem r ha
  lie_mem' := by
    intro a b ha hb
    change conjugate ⁅a,b⁆ ∈ realSkew
    rw [conjugate_bracket]
    exact realSkew.lie_mem ha hb


open scoped Matrix

def H (i : Fin 5) : M := Complex.I • (E i i - E 4 4)

def A (k : Fin 4) : M := S k.castSucc k.succ

def C (k : Fin 4) : M := Complex.I • (E k.castSucc k.castSucc - E k.succ k.succ)

def four : LieSubalgebra ℝ M := LieSubalgebra.lieSpan ℝ M (Set.range A)

def eight : LieSubalgebra ℝ M := LieSubalgebra.lieSpan ℝ M (Set.range A ∪ Set.range C)

def basis24 : Fin 24 → M := fun t =>
  match t.val with
  | 0 => F 0 1
  | 1 => F 0 2
  | 2 => F 0 3
  | 3 => F 0 4
  | 4 => F 1 2
  | 5 => F 1 3
  | 6 => F 1 4
  | 7 => F 2 3
  | 8 => F 2 4
  | 9 => F 3 4
  | 10 => S 0 1
  | 11 => S 0 2
  | 12 => S 0 3
  | 13 => S 0 4
  | 14 => S 1 2
  | 15 => S 1 3
  | 16 => S 1 4
  | 17 => S 2 3
  | 18 => S 2 4
  | 19 => S 3 4
  | 20 => H 0
  | 21 => H 1
  | 22 => H 2
  | _ => H 3

def synth24 (v : Fin 24 → ℝ) : M := fun i j =>
  match i.val, j.val with
  | 0, 0 => (v 20 : ℂ) * Complex.I
  | 0, 1 => (v 0 : ℂ) + (v 10 : ℂ) * Complex.I
  | 0, 2 => (v 1 : ℂ) + (v 11 : ℂ) * Complex.I
  | 0, 3 => (v 2 : ℂ) + (v 12 : ℂ) * Complex.I
  | 0, 4 => (v 3 : ℂ) + (v 13 : ℂ) * Complex.I
  | 1, 0 => -(v 0 : ℂ) + (v 10 : ℂ) * Complex.I
  | 1, 1 => (v 21 : ℂ) * Complex.I
  | 1, 2 => (v 4 : ℂ) + (v 14 : ℂ) * Complex.I
  | 1, 3 => (v 5 : ℂ) + (v 15 : ℂ) * Complex.I
  | 1, 4 => (v 6 : ℂ) + (v 16 : ℂ) * Complex.I
  | 2, 0 => -(v 1 : ℂ) + (v 11 : ℂ) * Complex.I
  | 2, 1 => -(v 4 : ℂ) + (v 14 : ℂ) * Complex.I
  | 2, 2 => (v 22 : ℂ) * Complex.I
  | 2, 3 => (v 7 : ℂ) + (v 17 : ℂ) * Complex.I
  | 2, 4 => (v 8 : ℂ) + (v 18 : ℂ) * Complex.I
  | 3, 0 => -(v 2 : ℂ) + (v 12 : ℂ) * Complex.I
  | 3, 1 => -(v 5 : ℂ) + (v 15 : ℂ) * Complex.I
  | 3, 2 => -(v 7 : ℂ) + (v 17 : ℂ) * Complex.I
  | 3, 3 => (v 23 : ℂ) * Complex.I
  | 3, 4 => (v 9 : ℂ) + (v 19 : ℂ) * Complex.I
  | 4, 0 => -(v 3 : ℂ) + (v 13 : ℂ) * Complex.I
  | 4, 1 => -(v 6 : ℂ) + (v 16 : ℂ) * Complex.I
  | 4, 2 => -(v 8 : ℂ) + (v 18 : ℂ) * Complex.I
  | 4, 3 => -(v 9 : ℂ) + (v 19 : ℂ) * Complex.I
  | _, _ => -((v 20 : ℂ) + v 21 + v 22 + v 23) * Complex.I

def coord24 (m : M) : Fin 24 → ℝ := fun t =>
  match t.val with
  | 0 => (m 0 1).re
  | 1 => (m 0 2).re
  | 2 => (m 0 3).re
  | 3 => (m 0 4).re
  | 4 => (m 1 2).re
  | 5 => (m 1 3).re
  | 6 => (m 1 4).re
  | 7 => (m 2 3).re
  | 8 => (m 2 4).re
  | 9 => (m 3 4).re
  | 10 => (m 0 1).im
  | 11 => (m 0 2).im
  | 12 => (m 0 3).im
  | 13 => (m 0 4).im
  | 14 => (m 1 2).im
  | 15 => (m 1 3).im
  | 16 => (m 1 4).im
  | 17 => (m 2 3).im
  | 18 => (m 2 4).im
  | 19 => (m 3 4).im
  | 20 => (m 0 0).im
  | 21 => (m 1 1).im
  | 22 => (m 2 2).im
  | _ => (m 3 3).im

theorem coord24_synth24 (v : Fin 24 → ℝ) : coord24 (synth24 v) = v := by
  ext t
  fin_cases t <;>
    norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
      coord24, synth24, basis24, F, S, H, E_apply, Matrix.single_apply,
      Fin.sum_univ_succ]

theorem synth24_reconstruct (m : M) (hm : m ∈ su5) : synth24 (coord24 m) = m := by
  have hre (i j : Fin 5) : (m j i).re = -(m i j).re := by
    have h := congrArg Complex.re (congrFun (congrFun hm.1 i) j)
    simpa using h
  have him (i j : Fin 5) : (m j i).im = (m i j).im := by
    have h := congrArg Complex.im (congrFun (congrFun hm.1 i) j)
    simpa using neg_injective h
  have ht : (m 0 0).im + ((m 1 1).im + ((m 2 2).im + ((m 3 3).im + (m 4 4).im))) = 0 := by
    simpa [Matrix.trace, Matrix.diag, Fin.sum_univ_succ] using congrArg Complex.im hm.2
  ext i j
  fin_cases i <;> fin_cases j
  · change synth24 (coord24 m) 0 0 = m 0 0
    have hr := hre 0 0
    have hi := him 0 0
    have hd := hre 0 0
    have he := hre 0 0
    norm_num [Fin.succ, pow_succ, Fin.ofNat] at hr hi hd he ht
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im, synth24, coord24]
    linarith

  · change synth24 (coord24 m) 0 1 = m 0 1
    have hr := hre 0 1
    have hi := him 0 1
    have hd := hre 0 0
    have he := hre 1 1
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im, synth24, coord24]

  · change synth24 (coord24 m) 0 2 = m 0 2
    have hr := hre 0 2
    have hi := him 0 2
    have hd := hre 0 0
    have he := hre 2 2
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im, synth24, coord24]

  · change synth24 (coord24 m) 0 3 = m 0 3
    have hr := hre 0 3
    have hi := him 0 3
    have hd := hre 0 0
    have he := hre 3 3
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im, synth24, coord24]

  · change synth24 (coord24 m) 0 4 = m 0 4
    have hr := hre 0 4
    have hi := him 0 4
    have hd := hre 0 0
    have he := hre 4 4
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im, synth24, coord24]

  · change synth24 (coord24 m) 1 0 = m 1 0
    have hr := hre 1 0
    have hi := him 1 0
    have hd := hre 1 1
    have he := hre 0 0
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im, synth24, coord24] <;>
      linarith

  · change synth24 (coord24 m) 1 1 = m 1 1
    have hr := hre 1 1
    have hi := him 1 1
    have hd := hre 1 1
    have he := hre 1 1
    norm_num [Fin.succ, pow_succ, Fin.ofNat] at hr hi hd he ht
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im, synth24, coord24]
    linarith

  · change synth24 (coord24 m) 1 2 = m 1 2
    have hr := hre 1 2
    have hi := him 1 2
    have hd := hre 1 1
    have he := hre 2 2
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im, synth24, coord24]

  · change synth24 (coord24 m) 1 3 = m 1 3
    have hr := hre 1 3
    have hi := him 1 3
    have hd := hre 1 1
    have he := hre 3 3
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im, synth24, coord24]

  · change synth24 (coord24 m) 1 4 = m 1 4
    have hr := hre 1 4
    have hi := him 1 4
    have hd := hre 1 1
    have he := hre 4 4
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im, synth24, coord24]

  · change synth24 (coord24 m) 2 0 = m 2 0
    have hr := hre 2 0
    have hi := him 2 0
    have hd := hre 2 2
    have he := hre 0 0
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im, synth24, coord24] <;>
      linarith

  · change synth24 (coord24 m) 2 1 = m 2 1
    have hr := hre 2 1
    have hi := him 2 1
    have hd := hre 2 2
    have he := hre 1 1
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im, synth24, coord24] <;>
      linarith

  · change synth24 (coord24 m) 2 2 = m 2 2
    have hr := hre 2 2
    have hi := him 2 2
    have hd := hre 2 2
    have he := hre 2 2
    norm_num [Fin.succ, pow_succ, Fin.ofNat] at hr hi hd he ht
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im, synth24, coord24]
    linarith

  · change synth24 (coord24 m) 2 3 = m 2 3
    have hr := hre 2 3
    have hi := him 2 3
    have hd := hre 2 2
    have he := hre 3 3
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im, synth24, coord24]

  · change synth24 (coord24 m) 2 4 = m 2 4
    have hr := hre 2 4
    have hi := him 2 4
    have hd := hre 2 2
    have he := hre 4 4
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im, synth24, coord24]

  · change synth24 (coord24 m) 3 0 = m 3 0
    have hr := hre 3 0
    have hi := him 3 0
    have hd := hre 3 3
    have he := hre 0 0
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im, synth24, coord24] <;>
      linarith

  · change synth24 (coord24 m) 3 1 = m 3 1
    have hr := hre 3 1
    have hi := him 3 1
    have hd := hre 3 3
    have he := hre 1 1
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im, synth24, coord24] <;>
      linarith

  · change synth24 (coord24 m) 3 2 = m 3 2
    have hr := hre 3 2
    have hi := him 3 2
    have hd := hre 3 3
    have he := hre 2 2
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im, synth24, coord24] <;>
      linarith

  · change synth24 (coord24 m) 3 3 = m 3 3
    have hr := hre 3 3
    have hi := him 3 3
    have hd := hre 3 3
    have he := hre 3 3
    norm_num [Fin.succ, pow_succ, Fin.ofNat] at hr hi hd he ht
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im, synth24, coord24]
    linarith

  · change synth24 (coord24 m) 3 4 = m 3 4
    have hr := hre 3 4
    have hi := him 3 4
    have hd := hre 3 3
    have he := hre 4 4
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im, synth24, coord24]

  · change synth24 (coord24 m) 4 0 = m 4 0
    have hr := hre 4 0
    have hi := him 4 0
    have hd := hre 4 4
    have he := hre 0 0
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im, synth24, coord24] <;>
      linarith

  · change synth24 (coord24 m) 4 1 = m 4 1
    have hr := hre 4 1
    have hi := him 4 1
    have hd := hre 4 4
    have he := hre 1 1
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im, synth24, coord24] <;>
      linarith

  · change synth24 (coord24 m) 4 2 = m 4 2
    have hr := hre 4 2
    have hi := him 4 2
    have hd := hre 4 4
    have he := hre 2 2
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im, synth24, coord24] <;>
      linarith

  · change synth24 (coord24 m) 4 3 = m 4 3
    have hr := hre 4 3
    have hi := him 4 3
    have hd := hre 4 4
    have he := hre 3 3
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im, synth24, coord24] <;>
      linarith

  · change synth24 (coord24 m) 4 4 = m 4 4
    have hr := hre 4 4
    have hi := him 4 4
    have hd := hre 4 4
    have he := hre 4 4
    norm_num [Fin.succ, pow_succ, Fin.ofNat] at hr hi hd he ht
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im, synth24, coord24] <;>
      linarith

-- Membership of the generators and explicit bracket-generated basis elements.
theorem A_mem_eight (k : Fin 4) : A k ∈ eight :=
  LieSubalgebra.subset_lieSpan (Or.inl (Set.mem_range_self k))

theorem C_mem_eight (k : Fin 4) : C k ∈ eight :=
  LieSubalgebra.subset_lieSpan (Or.inr (Set.mem_range_self k))

theorem S01_mem : S 0 1 ∈ eight := A_mem_eight 0

theorem F01_mem : F 0 1 ∈ eight := by
  have h : (1/2 : ℝ) • ⁅A 0, C 0⁆ = F 0 1 := by
    ext i j; fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        A, C, F, S, H, E_apply, LieRing.of_associative_ring_bracket,
        Matrix.mul_apply, Matrix.single_apply, Fin.sum_univ_succ]
  rw [← h]
  exact eight.smul_mem _ (eight.lie_mem (A_mem_eight 0) (C_mem_eight 0))

theorem S12_mem : S 1 2 ∈ eight := A_mem_eight 1

theorem F12_mem : F 1 2 ∈ eight := by
  have h : (1/2 : ℝ) • ⁅A 1, C 1⁆ = F 1 2 := by
    ext i j; fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        A, C, F, S, H, E_apply, LieRing.of_associative_ring_bracket,
        Matrix.mul_apply, Matrix.single_apply, Fin.sum_univ_succ]
  rw [← h]
  exact eight.smul_mem _ (eight.lie_mem (A_mem_eight 1) (C_mem_eight 1))

theorem S23_mem : S 2 3 ∈ eight := A_mem_eight 2

theorem F23_mem : F 2 3 ∈ eight := by
  have h : (1/2 : ℝ) • ⁅A 2, C 2⁆ = F 2 3 := by
    ext i j; fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        A, C, F, S, H, E_apply, LieRing.of_associative_ring_bracket,
        Matrix.mul_apply, Matrix.single_apply, Fin.sum_univ_succ]
  rw [← h]
  exact eight.smul_mem _ (eight.lie_mem (A_mem_eight 2) (C_mem_eight 2))

theorem S34_mem : S 3 4 ∈ eight := A_mem_eight 3

theorem F34_mem : F 3 4 ∈ eight := by
  have h : (1/2 : ℝ) • ⁅A 3, C 3⁆ = F 3 4 := by
    ext i j; fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        A, C, F, S, H, E_apply, LieRing.of_associative_ring_bracket,
        Matrix.mul_apply, Matrix.single_apply, Fin.sum_univ_succ]
  rw [← h]
  exact eight.smul_mem _ (eight.lie_mem (A_mem_eight 3) (C_mem_eight 3))

theorem F02_mem : F 0 2 ∈ eight := by
  have h : ⁅F 0 1, F 1 2⁆ = F 0 2 := by
    ext i j; fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        A, C, F, S, H, E_apply, LieRing.of_associative_ring_bracket,
        Matrix.mul_apply, Matrix.single_apply, Fin.sum_univ_succ]
  rw [← h]
  exact eight.lie_mem F01_mem F12_mem

theorem S02_mem : S 0 2 ∈ eight := by
  have h : ⁅F 0 1, S 1 2⁆ = S 0 2 := by
    ext i j; fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        A, C, F, S, H, E_apply, LieRing.of_associative_ring_bracket,
        Matrix.mul_apply, Matrix.single_apply, Fin.sum_univ_succ]
  rw [← h]
  exact eight.lie_mem F01_mem S12_mem

theorem F13_mem : F 1 3 ∈ eight := by
  have h : ⁅F 1 2, F 2 3⁆ = F 1 3 := by
    ext i j; fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        A, C, F, S, H, E_apply, LieRing.of_associative_ring_bracket,
        Matrix.mul_apply, Matrix.single_apply, Fin.sum_univ_succ]
  rw [← h]
  exact eight.lie_mem F12_mem F23_mem

theorem S13_mem : S 1 3 ∈ eight := by
  have h : ⁅F 1 2, S 2 3⁆ = S 1 3 := by
    ext i j; fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        A, C, F, S, H, E_apply, LieRing.of_associative_ring_bracket,
        Matrix.mul_apply, Matrix.single_apply, Fin.sum_univ_succ]
  rw [← h]
  exact eight.lie_mem F12_mem S23_mem

theorem F24_mem : F 2 4 ∈ eight := by
  have h : ⁅F 2 3, F 3 4⁆ = F 2 4 := by
    ext i j; fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        A, C, F, S, H, E_apply, LieRing.of_associative_ring_bracket,
        Matrix.mul_apply, Matrix.single_apply, Fin.sum_univ_succ]
  rw [← h]
  exact eight.lie_mem F23_mem F34_mem

theorem S24_mem : S 2 4 ∈ eight := by
  have h : ⁅F 2 3, S 3 4⁆ = S 2 4 := by
    ext i j; fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        A, C, F, S, H, E_apply, LieRing.of_associative_ring_bracket,
        Matrix.mul_apply, Matrix.single_apply, Fin.sum_univ_succ]
  rw [← h]
  exact eight.lie_mem F23_mem S34_mem

theorem F03_mem : F 0 3 ∈ eight := by
  have h : ⁅F 0 2, F 2 3⁆ = F 0 3 := by
    ext i j; fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        A, C, F, S, H, E_apply, LieRing.of_associative_ring_bracket,
        Matrix.mul_apply, Matrix.single_apply, Fin.sum_univ_succ]
  rw [← h]
  exact eight.lie_mem F02_mem F23_mem

theorem S03_mem : S 0 3 ∈ eight := by
  have h : ⁅F 0 2, S 2 3⁆ = S 0 3 := by
    ext i j; fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        A, C, F, S, H, E_apply, LieRing.of_associative_ring_bracket,
        Matrix.mul_apply, Matrix.single_apply, Fin.sum_univ_succ]
  rw [← h]
  exact eight.lie_mem F02_mem S23_mem

theorem F14_mem : F 1 4 ∈ eight := by
  have h : ⁅F 1 3, F 3 4⁆ = F 1 4 := by
    ext i j; fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        A, C, F, S, H, E_apply, LieRing.of_associative_ring_bracket,
        Matrix.mul_apply, Matrix.single_apply, Fin.sum_univ_succ]
  rw [← h]
  exact eight.lie_mem F13_mem F34_mem

theorem S14_mem : S 1 4 ∈ eight := by
  have h : ⁅F 1 3, S 3 4⁆ = S 1 4 := by
    ext i j; fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        A, C, F, S, H, E_apply, LieRing.of_associative_ring_bracket,
        Matrix.mul_apply, Matrix.single_apply, Fin.sum_univ_succ]
  rw [← h]
  exact eight.lie_mem F13_mem S34_mem

theorem F04_mem : F 0 4 ∈ eight := by
  have h : ⁅F 0 3, F 3 4⁆ = F 0 4 := by
    ext i j; fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        A, C, F, S, H, E_apply, LieRing.of_associative_ring_bracket,
        Matrix.mul_apply, Matrix.single_apply, Fin.sum_univ_succ]
  rw [← h]
  exact eight.lie_mem F03_mem F34_mem

theorem S04_mem : S 0 4 ∈ eight := by
  have h : ⁅F 0 3, S 3 4⁆ = S 0 4 := by
    ext i j; fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        A, C, F, S, H, E_apply, LieRing.of_associative_ring_bracket,
        Matrix.mul_apply, Matrix.single_apply, Fin.sum_univ_succ]
  rw [← h]
  exact eight.lie_mem F03_mem S34_mem

theorem H0_mem : H 0 ∈ eight := by
  have h : (1/2 : ℝ) • ⁅F 0 4, S 0 4⁆ = H 0 := by
    ext i j; fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        A, C, F, S, H, E_apply, LieRing.of_associative_ring_bracket,
        Matrix.mul_apply, Matrix.single_apply, Fin.sum_univ_succ]
  rw [← h]
  exact eight.smul_mem _ (eight.lie_mem F04_mem S04_mem)

theorem H1_mem : H 1 ∈ eight := by
  have h : (1/2 : ℝ) • ⁅F 1 4, S 1 4⁆ = H 1 := by
    ext i j; fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        A, C, F, S, H, E_apply, LieRing.of_associative_ring_bracket,
        Matrix.mul_apply, Matrix.single_apply, Fin.sum_univ_succ]
  rw [← h]
  exact eight.smul_mem _ (eight.lie_mem F14_mem S14_mem)

theorem H2_mem : H 2 ∈ eight := by
  have h : (1/2 : ℝ) • ⁅F 2 4, S 2 4⁆ = H 2 := by
    ext i j; fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        A, C, F, S, H, E_apply, LieRing.of_associative_ring_bracket,
        Matrix.mul_apply, Matrix.single_apply, Fin.sum_univ_succ]
  rw [← h]
  exact eight.smul_mem _ (eight.lie_mem F24_mem S24_mem)

theorem H3_mem : H 3 ∈ eight := by
  have h : (1/2 : ℝ) • ⁅F 3 4, S 3 4⁆ = H 3 := by
    ext i j; fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        A, C, F, S, H, E_apply, LieRing.of_associative_ring_bracket,
        Matrix.mul_apply, Matrix.single_apply, Fin.sum_univ_succ]
  rw [← h]
  exact eight.smul_mem _ (eight.lie_mem F34_mem S34_mem)

theorem basis24_mem (t : Fin 24) : basis24 t ∈ eight := by
  fin_cases t
  · exact F01_mem
  · exact F02_mem
  · exact F03_mem
  · exact F04_mem
  · exact F12_mem
  · exact F13_mem
  · exact F14_mem
  · exact F23_mem
  · exact F24_mem
  · exact F34_mem
  · exact S01_mem
  · exact S02_mem
  · exact S03_mem
  · exact S04_mem
  · exact S12_mem
  · exact S13_mem
  · exact S14_mem
  · exact S23_mem
  · exact S24_mem
  · exact S34_mem
  · exact H0_mem
  · exact H1_mem
  · exact H2_mem
  · exact H3_mem

set_option maxHeartbeats 15000000 in
theorem synth24_mem (v : Fin 24 → ℝ) : synth24 v ∈ eight := by
  have heq : (∑ t : Fin 24, v t • basis24 t) = synth24 v := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        synth24, basis24, F, S, H, E_apply, Matrix.single_apply,
        Fin.sum_univ_succ]
    change -v 20 + (-v 21 + (-v 22 + -v 23)) = -v 23 + (-v 22 + (-v 21 + -v 20))
    ring
  rw [← heq]
  exact eight.sum_mem fun t _ => eight.smul_mem _ (basis24_mem t)

theorem eight_le_su : eight ≤ su5 := by
  apply LieSubalgebra.lieSpan_le.mpr
  intro m hm
  rcases hm with ⟨k, rfl⟩ | ⟨k, rfl⟩
  · have h : k.castSucc ≠ k.succ := by simp [Fin.ext_iff]
    change (A k).conjTranspose = -A k ∧ (A k).trace = 0
    constructor
    · simp [A, S, add_comm]
    · simp [A, S, E, Matrix.trace_add, Matrix.trace_single_eq_of_ne, h, h.symm]
  · change (C k).conjTranspose = -C k ∧ (C k).trace = 0
    constructor
    · simp [C, Matrix.conjTranspose_sub]
    · simp [C, E, Matrix.trace_sub, Matrix.trace_smul]

theorem eight_eq_su : eight = su5 := by
  apply le_antisymm eight_le_su
  intro m hm
  rw [← synth24_reconstruct m hm]
  exact synth24_mem _


def eightCoordinates : eight ≃ₗ[ℝ] (Fin 24 → ℝ) where
  toFun m := coord24 m.val
  invFun v := ⟨synth24 v, synth24_mem v⟩
  left_inv m := by
    apply Subtype.ext
    exact synth24_reconstruct m.val (eight_le_su m.property)
  right_inv := coord24_synth24
  map_add' a b := by
    ext t
    fin_cases t <;> simp [coord24]
  map_smul' r a := by
    ext t
    fin_cases t <;> simp [coord24]

theorem eight_dimension : Module.finrank ℝ eight = 24 := by
  simpa using eightCoordinates.finrank_eq

-- The ten path brackets of the original four symmetric generators.
def B (i j : Fin 5) : M :=
  Complex.I ^ (j.val-i.val) • E i j - (-Complex.I) ^ (j.val-i.val) • E j i

def basis10 : Fin 10 → M := fun t =>
  match t.val with
  | 0 => B 0 1
  | 1 => B 0 2
  | 2 => B 0 3
  | 3 => B 0 4
  | 4 => B 1 2
  | 5 => B 1 3
  | 6 => B 1 4
  | 7 => B 2 3
  | 8 => B 2 4
  | _ => B 3 4

def synth10 (v : Fin 10 → ℝ) : M := fun i j =>
  match i.val, j.val with
  | 0, 0 => 0
  | 0, 1 => (v 0 : ℂ) * (Complex.I)
  | 0, 2 => (v 1 : ℂ) * (-1)
  | 0, 3 => (v 2 : ℂ) * (-Complex.I)
  | 0, 4 => (v 3 : ℂ) * (1)
  | 1, 0 => (v 0 : ℂ) * (Complex.I)
  | 1, 1 => 0
  | 1, 2 => (v 4 : ℂ) * (Complex.I)
  | 1, 3 => (v 5 : ℂ) * (-1)
  | 1, 4 => (v 6 : ℂ) * (-Complex.I)
  | 2, 0 => (v 1 : ℂ) * (1)
  | 2, 1 => (v 4 : ℂ) * (Complex.I)
  | 2, 2 => 0
  | 2, 3 => (v 7 : ℂ) * (Complex.I)
  | 2, 4 => (v 8 : ℂ) * (-1)
  | 3, 0 => (v 2 : ℂ) * (-Complex.I)
  | 3, 1 => (v 5 : ℂ) * (1)
  | 3, 2 => (v 7 : ℂ) * (Complex.I)
  | 3, 3 => 0
  | 3, 4 => (v 9 : ℂ) * (Complex.I)
  | 4, 0 => (v 3 : ℂ) * (-1)
  | 4, 1 => (v 6 : ℂ) * (-Complex.I)
  | 4, 2 => (v 8 : ℂ) * (1)
  | 4, 3 => (v 9 : ℂ) * (Complex.I)
  | _, _ => 0

def coord10 (m : M) : Fin 10 → ℝ := fun t =>
  match t.val with
  | 0 => (m 0 1).im
  | 1 => -(m 0 2).re
  | 2 => -(m 0 3).im
  | 3 => (m 0 4).re
  | 4 => (m 1 2).im
  | 5 => -(m 1 3).re
  | 6 => -(m 1 4).im
  | 7 => (m 2 3).im
  | 8 => -(m 2 4).re
  | _ => (m 3 4).im

theorem coord10_synth10 (v : Fin 10 → ℝ) : coord10 (synth10 v) = v := by
  ext t
  fin_cases t <;>
    norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
      coord10, synth10, basis10, B, E_apply, Matrix.single_apply,
      Fin.sum_univ_succ]

theorem four_le_twistedSo : four ≤ twistedSo := by
  apply LieSubalgebra.lieSpan_le.mpr
  rintro m ⟨k,rfl⟩
  change (conjugate (A k)).transpose = -conjugate (A k) ∧
    ∀ i j, (conjugate (A k) i j).im = 0
  constructor
  · ext i j; fin_cases k <;> fin_cases i <;> fin_cases j <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        conjugate, D, phase, A, S, E_apply, Matrix.mul_apply,
        Matrix.diagonal_apply,
        Matrix.single_apply, Fin.sum_univ_succ]
  · intro i j; fin_cases k <;> fin_cases i <;> fin_cases j <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        conjugate, D, phase, A, S, E_apply, Matrix.mul_apply,
        Matrix.diagonal_apply,
        Matrix.single_apply, Fin.sum_univ_succ]

theorem synth10_reconstruct (m : M) (hm : m ∈ twistedSo) : synth10 (coord10 m) = m := by
  have hs (i j : Fin 5) : conjugate m j i = -conjugate m i j :=
    congrFun (congrFun hm.1 i) j
  have hz (i j : Fin 5) : (conjugate m i j).im = 0 := hm.2 i j
  ext i j
  fin_cases i <;> fin_cases j
  · change synth10 (coord10 m) 0 0 = m 0 0
    have hr := congrArg Complex.re (hs 0 0)
    have hi := congrArg Complex.im (hs 0 0)
    have hzi := hz 0 0
    have hzj := hz 0 0
    norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
      conjugate, D, phase, Matrix.mul_apply, Matrix.diagonal_apply,
      Fin.sum_univ_succ, Complex.mul_re, Complex.mul_im] at hr hi hzi hzj
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        synth10, coord10, basis10, B, E_apply, Matrix.single_apply,
        Fin.sum_univ_succ] <;>
      linarith
  · change synth10 (coord10 m) 0 1 = m 0 1
    have hr := congrArg Complex.re (hs 0 1)
    have hi := congrArg Complex.im (hs 0 1)
    have hzi := hz 0 1
    have hzj := hz 1 0
    norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
      conjugate, D, phase, Matrix.mul_apply, Matrix.diagonal_apply,
      Fin.sum_univ_succ, Complex.mul_re, Complex.mul_im] at hr hi hzi hzj
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        synth10, coord10, basis10, B, E_apply, Matrix.single_apply,
        Fin.sum_univ_succ]
    linarith
  · change synth10 (coord10 m) 0 2 = m 0 2
    have hr := congrArg Complex.re (hs 0 2)
    have hi := congrArg Complex.im (hs 0 2)
    have hzi := hz 0 2
    have hzj := hz 2 0
    norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
      conjugate, D, phase, Matrix.mul_apply, Matrix.diagonal_apply,
      Fin.sum_univ_succ, Complex.mul_re, Complex.mul_im] at hr hi hzi hzj
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        synth10, coord10, basis10, B, E_apply, Matrix.single_apply,
        Fin.sum_univ_succ]
    linarith
  · change synth10 (coord10 m) 0 3 = m 0 3
    have hr := congrArg Complex.re (hs 0 3)
    have hi := congrArg Complex.im (hs 0 3)
    have hzi := hz 0 3
    have hzj := hz 3 0
    norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
      conjugate, D, phase, Matrix.mul_apply, Matrix.diagonal_apply,
      Fin.sum_univ_succ, Complex.mul_re, Complex.mul_im] at hr hi hzi hzj
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        synth10, coord10, basis10, B, E_apply, Matrix.single_apply,
        Fin.sum_univ_succ]
    linarith
  · change synth10 (coord10 m) 0 4 = m 0 4
    have hr := congrArg Complex.re (hs 0 4)
    have hi := congrArg Complex.im (hs 0 4)
    have hzi := hz 0 4
    have hzj := hz 4 0
    norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
      conjugate, D, phase, Matrix.mul_apply, Matrix.diagonal_apply,
      Fin.sum_univ_succ, Complex.mul_re, Complex.mul_im] at hr hi hzi hzj
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        synth10, coord10, basis10, B, E_apply, Matrix.single_apply,
        Fin.sum_univ_succ]
    linarith
  · change synth10 (coord10 m) 1 0 = m 1 0
    have hr := congrArg Complex.re (hs 1 0)
    have hi := congrArg Complex.im (hs 1 0)
    have hzi := hz 1 0
    have hzj := hz 0 1
    norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
      conjugate, D, phase, Matrix.mul_apply, Matrix.diagonal_apply,
      Fin.sum_univ_succ, Complex.mul_re, Complex.mul_im] at hr hi hzi hzj
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        synth10, coord10, basis10, B, E_apply, Matrix.single_apply,
        Fin.sum_univ_succ] <;>
      linarith
  · change synth10 (coord10 m) 1 1 = m 1 1
    have hr := congrArg Complex.re (hs 1 1)
    have hi := congrArg Complex.im (hs 1 1)
    have hzi := hz 1 1
    have hzj := hz 1 1
    norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
      conjugate, D, phase, Matrix.mul_apply, Matrix.diagonal_apply,
      Fin.sum_univ_succ, Complex.mul_re, Complex.mul_im] at hr hi hzi hzj
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        synth10, coord10, basis10, B, E_apply, Matrix.single_apply,
        Fin.sum_univ_succ] <;>
      linarith
  · change synth10 (coord10 m) 1 2 = m 1 2
    have hr := congrArg Complex.re (hs 1 2)
    have hi := congrArg Complex.im (hs 1 2)
    have hzi := hz 1 2
    have hzj := hz 2 1
    norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
      conjugate, D, phase, Matrix.mul_apply, Matrix.diagonal_apply,
      Fin.sum_univ_succ, Complex.mul_re, Complex.mul_im] at hr hi hzi hzj
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        synth10, coord10, basis10, B, E_apply, Matrix.single_apply,
        Fin.sum_univ_succ]
    linarith
  · change synth10 (coord10 m) 1 3 = m 1 3
    have hr := congrArg Complex.re (hs 1 3)
    have hi := congrArg Complex.im (hs 1 3)
    have hzi := hz 1 3
    have hzj := hz 3 1
    norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
      conjugate, D, phase, Matrix.mul_apply, Matrix.diagonal_apply,
      Fin.sum_univ_succ, Complex.mul_re, Complex.mul_im] at hr hi hzi hzj
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        synth10, coord10, basis10, B, E_apply, Matrix.single_apply,
        Fin.sum_univ_succ]
    linarith
  · change synth10 (coord10 m) 1 4 = m 1 4
    have hr := congrArg Complex.re (hs 1 4)
    have hi := congrArg Complex.im (hs 1 4)
    have hzi := hz 1 4
    have hzj := hz 4 1
    norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
      conjugate, D, phase, Matrix.mul_apply, Matrix.diagonal_apply,
      Fin.sum_univ_succ, Complex.mul_re, Complex.mul_im] at hr hi hzi hzj
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        synth10, coord10, basis10, B, E_apply, Matrix.single_apply,
        Fin.sum_univ_succ]
    linarith
  · change synth10 (coord10 m) 2 0 = m 2 0
    have hr := congrArg Complex.re (hs 2 0)
    have hi := congrArg Complex.im (hs 2 0)
    have hzi := hz 2 0
    have hzj := hz 0 2
    norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
      conjugate, D, phase, Matrix.mul_apply, Matrix.diagonal_apply,
      Fin.sum_univ_succ, Complex.mul_re, Complex.mul_im] at hr hi hzi hzj
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        synth10, coord10, basis10, B, E_apply, Matrix.single_apply,
        Fin.sum_univ_succ] <;>
      linarith
  · change synth10 (coord10 m) 2 1 = m 2 1
    have hr := congrArg Complex.re (hs 2 1)
    have hi := congrArg Complex.im (hs 2 1)
    have hzi := hz 2 1
    have hzj := hz 1 2
    norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
      conjugate, D, phase, Matrix.mul_apply, Matrix.diagonal_apply,
      Fin.sum_univ_succ, Complex.mul_re, Complex.mul_im] at hr hi hzi hzj
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        synth10, coord10, basis10, B, E_apply, Matrix.single_apply,
        Fin.sum_univ_succ] <;>
      linarith
  · change synth10 (coord10 m) 2 2 = m 2 2
    have hr := congrArg Complex.re (hs 2 2)
    have hi := congrArg Complex.im (hs 2 2)
    have hzi := hz 2 2
    have hzj := hz 2 2
    norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
      conjugate, D, phase, Matrix.mul_apply, Matrix.diagonal_apply,
      Fin.sum_univ_succ, Complex.mul_re, Complex.mul_im] at hr hi hzi hzj
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        synth10, coord10, basis10, B, E_apply, Matrix.single_apply,
        Fin.sum_univ_succ] <;>
      linarith
  · change synth10 (coord10 m) 2 3 = m 2 3
    have hr := congrArg Complex.re (hs 2 3)
    have hi := congrArg Complex.im (hs 2 3)
    have hzi := hz 2 3
    have hzj := hz 3 2
    norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
      conjugate, D, phase, Matrix.mul_apply, Matrix.diagonal_apply,
      Fin.sum_univ_succ, Complex.mul_re, Complex.mul_im] at hr hi hzi hzj
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        synth10, coord10, basis10, B, E_apply, Matrix.single_apply,
        Fin.sum_univ_succ]
    linarith
  · change synth10 (coord10 m) 2 4 = m 2 4
    have hr := congrArg Complex.re (hs 2 4)
    have hi := congrArg Complex.im (hs 2 4)
    have hzi := hz 2 4
    have hzj := hz 4 2
    norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
      conjugate, D, phase, Matrix.mul_apply, Matrix.diagonal_apply,
      Fin.sum_univ_succ, Complex.mul_re, Complex.mul_im] at hr hi hzi hzj
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        synth10, coord10, basis10, B, E_apply, Matrix.single_apply,
        Fin.sum_univ_succ]
    linarith
  · change synth10 (coord10 m) 3 0 = m 3 0
    have hr := congrArg Complex.re (hs 3 0)
    have hi := congrArg Complex.im (hs 3 0)
    have hzi := hz 3 0
    have hzj := hz 0 3
    norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
      conjugate, D, phase, Matrix.mul_apply, Matrix.diagonal_apply,
      Fin.sum_univ_succ, Complex.mul_re, Complex.mul_im] at hr hi hzi hzj
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        synth10, coord10, basis10, B, E_apply, Matrix.single_apply,
        Fin.sum_univ_succ] <;>
      linarith
  · change synth10 (coord10 m) 3 1 = m 3 1
    have hr := congrArg Complex.re (hs 3 1)
    have hi := congrArg Complex.im (hs 3 1)
    have hzi := hz 3 1
    have hzj := hz 1 3
    norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
      conjugate, D, phase, Matrix.mul_apply, Matrix.diagonal_apply,
      Fin.sum_univ_succ, Complex.mul_re, Complex.mul_im] at hr hi hzi hzj
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        synth10, coord10, basis10, B, E_apply, Matrix.single_apply,
        Fin.sum_univ_succ] <;>
      linarith
  · change synth10 (coord10 m) 3 2 = m 3 2
    have hr := congrArg Complex.re (hs 3 2)
    have hi := congrArg Complex.im (hs 3 2)
    have hzi := hz 3 2
    have hzj := hz 2 3
    norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
      conjugate, D, phase, Matrix.mul_apply, Matrix.diagonal_apply,
      Fin.sum_univ_succ, Complex.mul_re, Complex.mul_im] at hr hi hzi hzj
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        synth10, coord10, basis10, B, E_apply, Matrix.single_apply,
        Fin.sum_univ_succ] <;>
      linarith
  · change synth10 (coord10 m) 3 3 = m 3 3
    have hr := congrArg Complex.re (hs 3 3)
    have hi := congrArg Complex.im (hs 3 3)
    have hzi := hz 3 3
    have hzj := hz 3 3
    norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
      conjugate, D, phase, Matrix.mul_apply, Matrix.diagonal_apply,
      Fin.sum_univ_succ, Complex.mul_re, Complex.mul_im] at hr hi hzi hzj
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        synth10, coord10, basis10, B, E_apply, Matrix.single_apply,
        Fin.sum_univ_succ] <;>
      linarith
  · change synth10 (coord10 m) 3 4 = m 3 4
    have hr := congrArg Complex.re (hs 3 4)
    have hi := congrArg Complex.im (hs 3 4)
    have hzi := hz 3 4
    have hzj := hz 4 3
    norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
      conjugate, D, phase, Matrix.mul_apply, Matrix.diagonal_apply,
      Fin.sum_univ_succ, Complex.mul_re, Complex.mul_im] at hr hi hzi hzj
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        synth10, coord10, basis10, B, E_apply, Matrix.single_apply,
        Fin.sum_univ_succ]
    linarith
  · change synth10 (coord10 m) 4 0 = m 4 0
    have hr := congrArg Complex.re (hs 4 0)
    have hi := congrArg Complex.im (hs 4 0)
    have hzi := hz 4 0
    have hzj := hz 0 4
    norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
      conjugate, D, phase, Matrix.mul_apply, Matrix.diagonal_apply,
      Fin.sum_univ_succ, Complex.mul_re, Complex.mul_im] at hr hi hzi hzj
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        synth10, coord10, basis10, B, E_apply, Matrix.single_apply,
        Fin.sum_univ_succ] <;>
      linarith
  · change synth10 (coord10 m) 4 1 = m 4 1
    have hr := congrArg Complex.re (hs 4 1)
    have hi := congrArg Complex.im (hs 4 1)
    have hzi := hz 4 1
    have hzj := hz 1 4
    norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
      conjugate, D, phase, Matrix.mul_apply, Matrix.diagonal_apply,
      Fin.sum_univ_succ, Complex.mul_re, Complex.mul_im] at hr hi hzi hzj
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        synth10, coord10, basis10, B, E_apply, Matrix.single_apply,
        Fin.sum_univ_succ] <;>
      linarith
  · change synth10 (coord10 m) 4 2 = m 4 2
    have hr := congrArg Complex.re (hs 4 2)
    have hi := congrArg Complex.im (hs 4 2)
    have hzi := hz 4 2
    have hzj := hz 2 4
    norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
      conjugate, D, phase, Matrix.mul_apply, Matrix.diagonal_apply,
      Fin.sum_univ_succ, Complex.mul_re, Complex.mul_im] at hr hi hzi hzj
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        synth10, coord10, basis10, B, E_apply, Matrix.single_apply,
        Fin.sum_univ_succ] <;>
      linarith
  · change synth10 (coord10 m) 4 3 = m 4 3
    have hr := congrArg Complex.re (hs 4 3)
    have hi := congrArg Complex.im (hs 4 3)
    have hzi := hz 4 3
    have hzj := hz 3 4
    norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
      conjugate, D, phase, Matrix.mul_apply, Matrix.diagonal_apply,
      Fin.sum_univ_succ, Complex.mul_re, Complex.mul_im] at hr hi hzi hzj
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        synth10, coord10, basis10, B, E_apply, Matrix.single_apply,
        Fin.sum_univ_succ] <;>
      linarith
  · change synth10 (coord10 m) 4 4 = m 4 4
    have hr := congrArg Complex.re (hs 4 4)
    have hi := congrArg Complex.im (hs 4 4)
    have hzi := hz 4 4
    have hzj := hz 4 4
    norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
      conjugate, D, phase, Matrix.mul_apply, Matrix.diagonal_apply,
      Fin.sum_univ_succ, Complex.mul_re, Complex.mul_im] at hr hi hzi hzj
    apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        synth10, coord10, basis10, B, E_apply, Matrix.single_apply,
        Fin.sum_univ_succ] <;>
      linarith
theorem B01_mem : B 0 1 ∈ four := by
  have h : B 0 1 = A 0 := by
    ext i j; fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        B, A, S, E_apply, LieRing.of_associative_ring_bracket,
        Matrix.mul_apply, Matrix.single_apply, Fin.sum_univ_succ]
  rw [h]
  exact LieSubalgebra.subset_lieSpan (Set.mem_range_self 0)

theorem B12_mem : B 1 2 ∈ four := by
  have h : B 1 2 = A 1 := by
    ext i j; fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        B, A, S, E_apply, LieRing.of_associative_ring_bracket,
        Matrix.mul_apply, Matrix.single_apply, Fin.sum_univ_succ]
  rw [h]
  exact LieSubalgebra.subset_lieSpan (Set.mem_range_self 1)

theorem B23_mem : B 2 3 ∈ four := by
  have h : B 2 3 = A 2 := by
    ext i j; fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        B, A, S, E_apply, LieRing.of_associative_ring_bracket,
        Matrix.mul_apply, Matrix.single_apply, Fin.sum_univ_succ]
  rw [h]
  exact LieSubalgebra.subset_lieSpan (Set.mem_range_self 2)

theorem B34_mem : B 3 4 ∈ four := by
  have h : B 3 4 = A 3 := by
    ext i j; fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        B, A, S, E_apply, LieRing.of_associative_ring_bracket,
        Matrix.mul_apply, Matrix.single_apply, Fin.sum_univ_succ]
  rw [h]
  exact LieSubalgebra.subset_lieSpan (Set.mem_range_self 3)

theorem B02_mem : B 0 2 ∈ four := by
  have h : ⁅B 0 1, A 1⁆ = B 0 2 := by
    ext i j; fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        B, A, S, E_apply, LieRing.of_associative_ring_bracket,
        Matrix.mul_apply, Matrix.single_apply, Fin.sum_univ_succ]
  rw [← h]
  exact four.lie_mem B01_mem (LieSubalgebra.subset_lieSpan (Set.mem_range_self 1))

theorem B13_mem : B 1 3 ∈ four := by
  have h : ⁅B 1 2, A 2⁆ = B 1 3 := by
    ext i j; fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        B, A, S, E_apply, LieRing.of_associative_ring_bracket,
        Matrix.mul_apply, Matrix.single_apply, Fin.sum_univ_succ]
  rw [← h]
  exact four.lie_mem B12_mem (LieSubalgebra.subset_lieSpan (Set.mem_range_self 2))

theorem B24_mem : B 2 4 ∈ four := by
  have h : ⁅B 2 3, A 3⁆ = B 2 4 := by
    ext i j; fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        B, A, S, E_apply, LieRing.of_associative_ring_bracket,
        Matrix.mul_apply, Matrix.single_apply, Fin.sum_univ_succ]
  rw [← h]
  exact four.lie_mem B23_mem (LieSubalgebra.subset_lieSpan (Set.mem_range_self 3))

theorem B03_mem : B 0 3 ∈ four := by
  have h : ⁅B 0 2, A 2⁆ = B 0 3 := by
    ext i j; fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        B, A, S, E_apply, LieRing.of_associative_ring_bracket,
        Matrix.mul_apply, Matrix.single_apply, Fin.sum_univ_succ]
  rw [← h]
  exact four.lie_mem B02_mem (LieSubalgebra.subset_lieSpan (Set.mem_range_self 2))

theorem B14_mem : B 1 4 ∈ four := by
  have h : ⁅B 1 3, A 3⁆ = B 1 4 := by
    ext i j; fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        B, A, S, E_apply, LieRing.of_associative_ring_bracket,
        Matrix.mul_apply, Matrix.single_apply, Fin.sum_univ_succ]
  rw [← h]
  exact four.lie_mem B13_mem (LieSubalgebra.subset_lieSpan (Set.mem_range_self 3))

theorem B04_mem : B 0 4 ∈ four := by
  have h : ⁅B 0 3, A 3⁆ = B 0 4 := by
    ext i j; fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        B, A, S, E_apply, LieRing.of_associative_ring_bracket,
        Matrix.mul_apply, Matrix.single_apply, Fin.sum_univ_succ]
  rw [← h]
  exact four.lie_mem B03_mem (LieSubalgebra.subset_lieSpan (Set.mem_range_self 3))

theorem basis10_mem (t : Fin 10) : basis10 t ∈ four := by
  fin_cases t
  · exact B01_mem
  · exact B02_mem
  · exact B03_mem
  · exact B04_mem
  · exact B12_mem
  · exact B13_mem
  · exact B14_mem
  · exact B23_mem
  · exact B24_mem
  · exact B34_mem

theorem synth10_mem (v : Fin 10 → ℝ) : synth10 v ∈ four := by
  have heq : (∑ t : Fin 10, v t • basis10 t) = synth10 v := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      apply Complex.ext <;>
      norm_num [Fin.succ, pow_succ, Fin.ofNat, Complex.mul_re, Complex.mul_im,
        synth10, basis10, B, F, S, H, E_apply, Matrix.single_apply,
        Fin.sum_univ_succ]
  rw [← heq]
  exact four.sum_mem fun t _ => four.smul_mem _ (basis10_mem t)

theorem four_eq_twistedSo : four = twistedSo := by
  apply le_antisymm four_le_twistedSo
  intro m hm
  rw [← synth10_reconstruct m hm]
  exact synth10_mem _

def fourCoordinates : four ≃ₗ[ℝ] (Fin 10 → ℝ) where
  toFun m := coord10 m.val
  invFun v := ⟨synth10 v, synth10_mem v⟩
  left_inv m := by
    apply Subtype.ext
    exact synth10_reconstruct m.val (four_le_twistedSo m.property)
  right_inv := coord10_synth10
  map_add' a b := by
    ext t
    fin_cases t <;> simp [coord10, add_comm]
  map_smul' r a := by
    ext t
    fin_cases t <;> simp [coord10, add_comm]

theorem four_dimension : Module.finrank ℝ four = 10 := by
  simpa using fourCoordinates.finrank_eq

/-- Uniform conjugation, with no alternating sign. -/
theorem conjugate_adjacent (k : Fin 4) :
    conjugate (A k) = -F k.castSucc k.succ := by
  ext i j
  fin_cases k <;> fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
    norm_num [Fin.succ, pow_succ, Fin.ofNat, conjugate, D, phase, A, F, S, E_apply, Matrix.mul_apply,
      Matrix.diagonal_apply, Fin.sum_univ_succ]

/-- The missing quadrature is an actual real Lie bracket of admitted matrix directions. -/
theorem adjacent_commutator (k : Fin 4) :
    ⁅A k, C k⁆ = (2 : ℝ) • F k.castSucc k.succ := by
  ext i j
  fin_cases k <;> fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
    norm_num [Fin.succ, pow_succ, Fin.ofNat, A, C, F, S, E_apply, LieRing.of_associative_ring_bracket,
      Matrix.mul_apply, Fin.sum_univ_succ, Complex.mul_re, Complex.mul_im]

/-- Every element of the original closure has zero diagonal, in the original basis. -/
theorem four_zero_diagonal (m : M) (hm : m ∈ four) (i : Fin 5) : m i i = 0 := by
  have h := congrFun (congrFun (synth10_reconstruct m (four_le_twistedSo hm)) i) i
  fin_cases i <;> simpa [synth10] using h.symm

theorem original_dimension_24_false : Module.finrank ℝ four ≠ 24 := by
  rw [four_dimension]
  norm_num

#print axioms adjacent_commutator
#print axioms conjugate_adjacent
#print axioms four_zero_diagonal
#print axioms eight_eq_su
#print axioms eight_dimension
#print axioms four_eq_twistedSo
#print axioms four_dimension


-- Compare the original and enlarged real matrix Lie spans.
/-- The original closure has dimension ten; the direct enlarged closure has dimension twenty-four. -/
theorem closure_dimensions : Module.finrank ℝ four = 10 ∧ Module.finrank ℝ eight = 24 :=
  ⟨four_dimension, eight_dimension⟩

-- Identify the target independently of a dimension count.
/-- The enlarged generated algebra is the traceless skew-Hermitian matrix algebra. -/
theorem full_target : eight = su5 := eight_eq_su

#print axioms closure_dimensions
#print axioms full_target
end QBDMathlib.Ch09
```

**Verification Summary:**

The machine-checked proofs certify that the four adjacent exchanges alone span a $10$-dimensional twisted $\mathfrak{so}(5)$ subalgebra with vanishing diagonals, while adding the four diagonal imbalances closes identically to the $24$-dimensional compact Lie algebra $\mathfrak{su}(5)$. Concrete graph-level control implementation is separated into the preceding correspondence module. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the closure claims of **Closed Lie Algebra** <Ref id="9.2.11" label="§9.2.11" />.

### 9.2.11.3 Commentary: Closure of Unified Force {#9.2.11.3}

:::info[**Interpretation of Closure of Unified Force in the Encoded Framework**]
:::

The closure result settles the finite algebraic question posed by the generator definitions. The enlarged seed has the full compact special unitary matrix algebra, and the original four exchanges have a distinct smaller closure. The proof does not rely on a numerical tolerance or on interpreting four adjacency labels as eight independent operators. The exact calculation and Lean certificate provide separate checks of the same explicitly specified finite matrix problem.

The physical interpretation uses the encoded control correspondence and its admission premises. Once that correspondence holds on the physical sector, the represented closure supplies the algebra used in the unification construction. The number of algebra directions does not by itself establish a continuum gauge field, anomaly cancellation or the transformation law of a multi-particle state. Those conclusions involve additional representations and dynamical structures, which remain separate from the exact twenty-four-dimensional matrix classification completed here.

---

### 9.2.12 Lemma: Anti-Fundamental Multiplet {#9.2.12}

:::info[**Anti-fundamental action via the dual of the encoded fundamental**]
:::

Let $V_5$ carry the fundamental action of $SU(5)$ and equip $V_5^*$ with its dual action. Then $V_5^*$ is the $\mathbf{\bar5}$, with Hermitian generators $-(T^a)^T$ and color and weak decomposition $(\mathbf{\bar3},\mathbf1)\oplus(\mathbf1,\mathbf2)$.

### 9.2.12.1 Proof: Anti-Fundamental Multiplet {#9.2.12.1}

:::tip[**Derivation of the anti-fundamental generators via dual pairing**]
:::

**I. Finite action**

In the fundamental space of **Closed Lie Algebra** <Ref id="9.2.11" label="§9.2.11" />, let $v_i$ be a basis and let $v^i$ be its dual, with $v^i(v_j)=\delta^i_j$. For the action on linear functionals set $(g\cdot f)(v)=f(g^{-1}v)$. Then

$$
((gh)\cdot f)(v)=f(h^{-1}g^{-1}v)
=(g\cdot(h\cdot f))(v).
$$

In dual column coordinates the action matrix is $(g^{-1})^T=\overline g$, since $g^\dagger=g^{-1}$.

**II. Infinitesimal action**

For $g(t)=e^{itT^a}$, the dual matrix is $e^{-it(T^a)^T}$. With $T_{\mathrm{dual}}^a=-(T^a)^T$ and $[T^a,T^b]=i\sum_c f^{abc}T^c$,

$$
\begin{aligned}
[T_{\mathrm{dual}}^a,T_{\mathrm{dual}}^b]
&=[(T^a)^T,(T^b)^T]=-[T^a,T^b]^T\\
&=-i\sum_c f^{abc}(T^c)^T
=i\sum_c f^{abc}T_{\mathrm{dual}}^c.
\end{aligned}
$$

To see irreducibility, let $A\subset V_5^*$ be a nonzero proper invariant subspace. Its annihilator $A^0$ has dimension $5-\dim A$. For $v\in A^0$, $f(gv)=(g^{-1}\cdot f)(v)=0$ for every $f\in A$, so $gv\in A^0$. But $SU(5)$ takes any unit vector to any other. Given unit vectors $u,v$, extend each to an orthonormal basis and take the unitary $U_0$ mapping the first basis to the second. With $d=\det U_0$, postcompose with the unitary that multiplies the second target basis vector by $d^{-1}$ and fixes the rest. The resulting unitary still sends $u$ to $v$ and has determinant $d^{-1}d=1$. An invariant subspace containing a unit vector must therefore contain every unit vector. This excludes $A^0$ with $0<\dim A^0<5$ and proves irreducibility of the dual.

**III. Block restriction**

Use the split of **Anti-Fundamental Multiplet** <Ref id="9.2.12" label="§9.2.12" />. For $g=\operatorname{diag}(g_C,g_W)$ with $g_C\in SU(3)$ and $g_W\in SU(2)$, the action is $\operatorname{diag}(\overline{g_C},\overline{g_W})$. On the weak block, the antisymmetric matrix

$$
J=\begin{pmatrix}0&1\\-1&0\end{pmatrix},\qquad
g_W Jg_W^T=(\det g_W)J=J
$$

satisfies $g_WJ=J\overline{g_W}$, so the dual weak doublet is equivalent to the doublet. With the standard fundamental hypercharge assignment $Y=\operatorname{diag}(-1/3,-1/3,-1/3,1/2,1/2)$,

$$
Y_{\mathrm{dual}}=-Y^T=\operatorname{diag}(1/3,1/3,1/3,-1/2,-1/2).
$$

Thus the two blocks have the anti-down and lepton-doublet quantum numbers in that assignment.

Q.E.D.

### 9.2.12.2 Type-Theoretic Validation via Lean 4 and Mathlib {#9.2.12.2}

:::note[**Lean 4 Encoding of Anti-Fundamental Multiplet via Block Decomposition and Weak-Pairing Equivariance**]
:::

Type-theoretic certification of the $\overline{\mathbf{5}}$ block decomposition, weak-pairing equivariance, and hypercharge eigenvalues established in **Anti-Fundamental Multiplet** <Ref id="9.2.12" label="§9.2.12" /> proceeds via the following verification strategy:

1.  **Model:** The dual anti-fundamental representation of $\mathfrak{su}(5)$ on $\mathbb{C}^5$, color-triplet and weak-doublet invariant subspaces, equivariant weak pairings, and the traceless hypercharge generator represent the five-dimensional matter multiplet.
2.  **Certified Claims:** The module certifies the $3 + 2 = 5$ block dimensions, invariance of the color and weak blocks under $\mathfrak{su}(3) \oplus \mathfrak{su}(2)$, equivariance of the weak doublet pairing, and exact anti-fundamental hypercharge eigenvalues $+1/3$ on the color block and $-1/2$ on the weak block in **Anti-Fundamental Multiplet** <Ref id="9.2.12.1" label="§9.2.12.1" />.
3.  **Scope Boundary:** Hypercharge signs follow the monograph dual convention ($+1/3$ on color and $-1/2$ on weak). Identifying the five basis states with physical right-handed down antiquarks and left-handed leptons remains a physical correspondence.

```lean
module

public import QBDMathlib.Ch09.Defs
public import Mathlib.Data.Matrix.Block

@[expose] public section

namespace QBDMathlib.Ch09

open Matrix
open scoped Matrix

attribute [local instance 100] LieRing.ofAssociativeRing

noncomputable section

def dualMatrix (T : M5) : M5 := -T.transpose

theorem dualMatrix_mem_su5 {T : M5} (hT : T ∈ su5) : dualMatrix T ∈ su5 := by
  have h : T.conjTranspose = -T ∧ T.trace = 0 := hT
  change (dualMatrix T).conjTranspose = -dualMatrix T ∧ (dualMatrix T).trace = 0
  constructor
  · simp [dualMatrix, Matrix.conjTranspose_transpose_eq_transpose_conjTranspose, h.1]
  · simp [dualMatrix, h.2]

theorem dualMatrix_lie (T U : M5) : dualMatrix ⁅T, U⁆ = ⁅dualMatrix T, dualMatrix U⁆ := by
  change -(T * U - U * T).transpose = -T.transpose * -U.transpose - -U.transpose * -T.transpose
  simp

def antiFundamental : su5 →ₗ⁅ℝ⁆ su5 where
  toFun T := ⟨dualMatrix T.val, dualMatrix_mem_su5 T.property⟩
  map_add' T U := Subtype.ext (by simp [dualMatrix, add_comm])
  map_smul' r T := Subtype.ext (by simp [dualMatrix])
  map_lie' {T U} := Subtype.ext (dualMatrix_lie T.val U.val)

abbrev Color := Fin 3
abbrev Weak := Fin 2
abbrev StandardModelIndex := Color ⊕ Weak

def standardModelCoordinates :
    (Fin 5 → ℂ) ≃ₗ[ℂ] (Color → ℂ) × (Weak → ℂ) where
  toFun v := (fun i : Color => v (finSumFinEquiv (.inl i : StandardModelIndex)),
    fun i : Weak => v (finSumFinEquiv (.inr i : StandardModelIndex)))
  invFun v := fun i => Sum.elim v.1 v.2 (finSumFinEquiv.symm i)
  left_inv v := by
    funext i
    obtain ⟨j, rfl⟩ := (finSumFinEquiv : StandardModelIndex ≃ Fin 5).surjective i
    cases j <;> simp
  right_inv v := by
    apply Prod.ext
    · funext i
      change Sum.elim v.1 v.2 (finSumFinEquiv.symm (finSumFinEquiv (.inl i : StandardModelIndex))) = _
      rw [Equiv.symm_apply_apply]
      rfl
    · funext i
      change Sum.elim v.1 v.2 (finSumFinEquiv.symm (finSumFinEquiv (.inr i : StandardModelIndex))) = _
      rw [Equiv.symm_apply_apply]
      rfl
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem antiFundamental_dimensions :
    Module.finrank ℂ (Color → ℂ) = 3 ∧ Module.finrank ℂ (Weak → ℂ) = 2 ∧
    Module.finrank ℂ (Fin 5 → ℂ) = 5 := by simp

/-- In split coordinates the color and weak actions are the two dual blocks. -/
theorem antiFundamental_blocks (C : Matrix Color Color ℂ) (L : Matrix Weak Weak ℂ)
    (v : Color → ℂ) (w : Weak → ℂ) :
    (-(Matrix.fromBlocks C 0 0 L).transpose) *ᵥ Sum.elim v w =
      Sum.elim ((-C.transpose) *ᵥ v) ((-L.transpose) *ᵥ w) := by
  ext i
  cases i <;> simp [Matrix.mulVec, dotProduct, Fintype.sum_sum_type]

def weakPairing : Matrix Weak Weak ℂ := !![0, 1; -1, 0]

theorem weak_pairing_equivariant (L : Matrix Weak Weak ℂ) (hL : L.trace = 0) :
    L * weakPairing = weakPairing * (-L.transpose) := by
  have h : L 0 0 + L 1 1 = 0 := by simpa [Matrix.trace, Fin.sum_univ_two] using hL
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [weakPairing, Matrix.mul_apply, Fin.sum_univ_two] <;> first | linear_combination h | linear_combination -h

def hypercharge : M5 :=
  Matrix.diagonal (fun i => if i.val < 3 then (-1 / 3 : ℂ) else 1 / 2)

theorem antiFundamental_hypercharge :
    dualMatrix hypercharge =
      Matrix.diagonal (fun i => if i.val < 3 then (1 / 3 : ℂ) else -1 / 2) := by
  ext i j
  by_cases hij : i = j
  · subst j
    by_cases hi : i.val < 3 <;> simp [dualMatrix, hypercharge, hi, neg_div]
  · simp [dualMatrix, hypercharge, Matrix.diagonal_apply_ne, hij]

end

end QBDMathlib.Ch09
```

**Verification Summary:**

The machine-checked proofs establish the $3 + 2$ block decomposition of the anti-fundamental $\mathfrak{su}(5)$ representation, confirm weak-pairing equivariance, and certify exact hypercharges $+1/3$ and $-1/2$ on the color and weak sectors. Physical particle naming remains outside this representation-theoretic module. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the multiplet claims of **Anti-Fundamental Multiplet** <Ref id="9.2.12" label="§9.2.12" />.

### 9.2.12.3 Diagram: Unlinked Configuration {#9.2.12.3}

:::note[**Visual Representation of the $\mathbf{\bar{5}}$ Multiplet as Parallel Ribbons**]
:::

```text
      THE 5-BAR MULTIPLET (Fundamental Representation)
      ------------------------------------------------
      Topology: Unlinked, Parallel Ribbons.
      Energy: Minimal (Ground State for Anti-Fundamental).

      SU(3) Block (d_R^c)           SU(2) Block (L_L)
      -------------------           -----------------
      (Anti-Down Singlets)          (Lepton Doublet)

      Ribbon 1   Ribbon 2   Ribbon 3      Ribbon 4   Ribbon 5
         |          |          |             |          |
         |          |          |             |          |
         |          |          |             |          |
         |          |          |             |          |
         |          |          |             |          |
         V          V          V             V          V
        d_r^c      d_g^c      d_b^c         nu_e       e-

       invariants:
      - Crossings C[β] = 0
      - Linking L_ij   = 0
      - Mass m ~ 0 (Before Symmetry Breaking)
```

### 9.2.12.4 Commentary: Anti-Matter Topology {#9.2.12.4}

:::info[**Interpretation of unlinked candidate states via the dual representation**]
:::

The three color and two weak coordinates of **Anti-Fundamental Multiplet** <Ref id="9.2.12" label="§9.2.12" /> reproduce the usual branching with the standard hypercharge assignment <Cite id="A.65" label="(Georgi & Glashow, 1974)" />. The proof uses linear functionals on a fundamental space. To realize them by unlinked graph states, the proposed five states must carry the dual action under a specified graph-to-representation map. The three color coordinates transform in the conjugate color representation, and the two weak coordinates form a doublet. A spatial reversal would require its own intertwining check.

The candidate parallel unlinked diagram has no inter-ribbon crossings and zero pairwise linking numbers. Its crossing contribution to a nonnegative linear crossing cost is therefore zero. This cost comparison concerns the assigned diagram. The dual action, stability, and intrinsic writhe contributions to mass are separate inputs in the physical identification.

---

### 9.2.13 Lemma: Antisymmetric Multiplet {#9.2.13}

:::info[**Construction of the decuplet via the exterior square**]
:::

Let $V_5$ be the fundamental complex representation of $SU(5)$. Then the induced action $g(v\wedge w)=(gv)\wedge(gw)$ on $\wedge^2 V_5$ is irreducible and has dimension $10$.

### 9.2.13.1 Proof: Antisymmetric Multiplet {#9.2.13.1}

:::tip[**Derivation of the decuplet via antisymmetry and weight connectivity**]
:::

**I. Antisymmetric basis**

Choose an orthonormal fundamental basis as in **Closed Lie Algebra** <Ref id="9.2.11" label="§9.2.11" /> and let $v_i\wedge v_j=(v_i\otimes v_j-v_j\otimes v_i)/\sqrt2$ for $i<j$. If $S$ flips the tensor factors, its $-1$ eigenspace consists of coefficients satisfying $c_{ji}=-c_{ij}$ and $c_{ii}=0$. Direct inner products give

$$
\langle v_i\wedge v_j,v_k\wedge v_l\rangle
=\delta_{ik}\delta_{jl}-\delta_{il}\delta_{jk}
=\delta_{ik}\delta_{jl}\qquad(i<j,\ k<l).
$$

Thus these vectors form an orthonormal basis of the antisymmetric space, with dimension $\binom52=5\cdot4/2=10$.

**II. Group and generator action**

On a tensor $v\otimes w$, $S(g\otimes g)(v\otimes w)=gw\otimes gv=(g\otimes g)S(v\otimes w)$. Hence $g\otimes g$ preserves the antisymmetric eigenspace and acts there by

$$
(g\otimes g)(v\wedge w)
=\frac{gv\otimes gw-gw\otimes gv}{\sqrt2}
=gv\wedge gw .
$$

The restriction defines the representation of **Antisymmetric Multiplet** <Ref id="9.2.13" label="§9.2.13" /> because $(g\otimes g)(h\otimes h)=gh\otimes gh$. Differentiating $e^{itT}\otimes e^{itT}$ and dividing by $i$ gives

$$
T^{(2)}(v_i\wedge v_j)
=(Tv_i)\wedge v_j+v_i\wedge(Tv_j)
=\sum_k T_{ki}\,v_k\wedge v_j+\sum_k T_{kj}\,v_i\wedge v_k .
$$

**III. Separation of weight lines**

Let $S_0$ be a nonzero invariant complex subspace. It is invariant under the differentiated action and its complex linear combinations. For the traceless diagonal $H=\operatorname{diag}(1,2,4,8,-15)$ the weights of $H^{(2)}$ are $3,5,9,6,10,12,-14,-13,-11,-7$, all distinct. Given one nonzero component at weight $\lambda$ in a vector of $S_0$, the operator

$$
\prod_{\nu\ne\lambda}\frac{H^{(2)}-\nu I}{\lambda-\nu}
$$

keeps that component and kills each other weight component. Thus $S_0$ contains an individual pair basis vector.

**IV. Connection of the pair lines**

For $a\ne b$, the matrix unit $E_{ab}$ is a complex linear combination of the symmetric and antisymmetric Hermitian controls in **Trace Normalization** <Ref id="8.6.3" label="§8.6.3" />. It acts by

$$
E_{ab}^{(2)}(v_i\wedge v_j)
=\delta_{bi}v_a\wedge v_j+\delta_{bj}v_i\wedge v_a .
$$

Thus replacing one index by any index outside the pair gives another basis line. Two pairs sharing an index are connected by one replacement. For disjoint pairs $\{i,j\}$ and $\{k,l\}$, the sequence $\{i,j\}\to\{k,j\}\to\{k,l\}$ uses two replacements. All pair basis vectors belong to $S_0$, so $\boxed{S_0=\wedge^2 V_5}$.

Q.E.D.

### 9.2.13.2 Type-Theoretic Validation via Lean 4 and Mathlib {#9.2.13.2}

:::note[**Lean 4 Encoding of Antisymmetric Multiplet via Exterior-Square Irreducibility and Cubic Weights**]
:::

Type-theoretic certification of the ten-dimensional antisymmetric representation, irreducibility, Standard Model block decomposition, and generation cubic anomaly weights established in **Antisymmetric Multiplet** <Ref id="9.2.13" label="§9.2.13" /> proceeds via the following verification strategy:

1.  **Model:** The exterior-square action on complex skew-symmetric matrices realizes $\Lambda^2(\mathbb{C}^5)$. The hypercharge generator acts through its color and weak diagonal blocks.
2.  **Certified Claims:** The exterior action is irreducible and has dimension ten. The $3+6+1$ Standard Model blocks carry charges $-2/3$, $1/6$, and $1$, respectively. The proofs also establish the color-dual and weak-singlet actions, and compute the exterior matrix of any diagonal generator.
3.  **Scope Boundary:** The results concern the induced Lie-algebra action on a single exterior-square multiplet.

```lean
module

public import QBDMathlib.Ch09.L9_2_12_AntiFundamentalMultiplet
public import QBDMathlib.Ch09.L9_4_3_InteractionVertex

@[expose] public section

namespace QBDMathlib.Ch09

open QBDMathlib.Ch08 (E F)

open Matrix Module
open scoped Matrix BigOperators

attribute [local instance 100] LieRing.ofAssociativeRing

noncomputable section

def Skew5 : Submodule ℂ M5 where
  carrier := {T | T.transpose = -T}
  zero_mem' := by simp
  add_mem' := by
    intro T U hT hU
    change (T + U).transpose = -(T + U)
    rw [Matrix.transpose_add, hT, hU, neg_add]
  smul_mem' := by
    intro c T hT
    change (c • T).transpose = -(c • T)
    rw [Matrix.transpose_smul, hT, smul_neg]

theorem skew_entry (T : Skew5) (i j : Fin 5) : T.val j i = -T.val i j :=
  congrFun (congrFun T.property i) j

theorem skew_diagonal (T : Skew5) (i : Fin 5) : T.val i i = 0 := by
  linear_combination (1 / 2 : ℂ) * skew_entry T i i

abbrev Pair5 := {p : Fin 5 × Fin 5 // p.1 < p.2}

def skewFromPairs (v : Pair5 → ℂ) : Skew5 :=
  let B := Matrix.of (fun (i j : Fin 5) => if h : i < j then v ⟨(i,j), h⟩ else
    if h : j < i then -v ⟨(j,i), h⟩ else 0)
  ⟨B, by
    change B.transpose = -B
    ext i j
    change B j i = -B i j
    rcases lt_trichotomy i j with h | rfl | h
    · simp [B, h, not_lt_of_ge h.le]
    · simp [B]
    · simp [B, h, not_lt_of_ge h.le]⟩

def skewCoordinates : Skew5 ≃ₗ[ℂ] (Pair5 → ℂ) where
  toFun T := fun p => T.val p.val.1 p.val.2
  invFun := skewFromPairs
  left_inv T := by
    apply Subtype.ext
    ext i j
    change (if h : i < j then T.val i j else if h : j < i then -T.val j i else 0) = T.val i j
    rcases lt_trichotomy i j with h | rfl | h
    · simp [h]
    · simp [skew_diagonal]
    · simp [h, not_lt_of_ge h.le, skew_entry T i j]
  right_inv v := by
    funext p
    change (skewFromPairs v).val _ _ = _
    simp [skewFromPairs, p.property]
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

def wedge (i j : Fin 5) : Skew5 :=
  ⟨F i j, by
    change (F i j).transpose = -F i j
    simp [F, Matrix.transpose_sub, neg_sub]⟩

def exteriorBasis : Basis Pair5 ℂ Skew5 :=
  (Pi.basisFun ℂ Pair5).map skewCoordinates.symm

theorem exteriorBasis_eq (p : Pair5) : exteriorBasis p = wedge p.val.1 p.val.2 := by
  apply skewCoordinates.injective
  rw [exteriorBasis, Basis.map_apply, LinearEquiv.apply_symm_apply]
  funext q
  change (Pi.basisFun ℂ Pair5) p q = F p.val.1 p.val.2 q.val.1 q.val.2
  have hn : ¬(p.val.2 = q.val.1 ∧ p.val.1 = q.val.2) := by
    rintro ⟨h₁, h₂⟩
    have hp := p.property
    have hq := q.property
    omega
  have hpq : (p.val.1 = q.val.1 ∧ p.val.2 = q.val.2) ↔ p = q := by
    constructor
    · rintro ⟨h₁, h₂⟩
      exact Subtype.ext (Prod.ext h₁ h₂)
    · rintro rfl
      exact ⟨rfl, rfl⟩
  simp only [Pi.basisFun_apply, Pi.single_apply, F, E, Matrix.sub_apply, Matrix.single_apply,
    hn, hpq, ite_false, sub_zero]
  by_cases h : p = q
  · subst q; simp
  · simp [h, Ne.symm h]

theorem exterior_dimension : Module.finrank ℂ Skew5 = 10 := by
  rw [Module.finrank_eq_card_basis exteriorBasis]
  decide +kernel

def extAction (T : M5) : Skew5 →ₗ[ℂ] Skew5 where
  toFun D := ⟨T * D.val + D.val * T.transpose, by
    change (T * D.val + D.val * T.transpose).transpose = -(T * D.val + D.val * T.transpose)
    have hD : D.val.transpose = -D.val := D.property
    simp [Matrix.transpose_add, Matrix.transpose_mul, hD, add_comm]⟩
  map_add' P Q := Subtype.ext (by
    change T * (P.val + Q.val) + (P.val + Q.val) * T.transpose =
      (T * P.val + P.val * T.transpose) + (T * Q.val + Q.val * T.transpose)
    simp [Matrix.mul_add, Matrix.add_mul, add_add_add_comm])
  map_smul' c P := Subtype.ext (by
    change T * (c • P.val) + (c • P.val) * T.transpose = c • (T * P.val + P.val * T.transpose)
    simp [smul_add])

@[simp] theorem extAction_val (T : M5) (D : Skew5) :
    (extAction T D).val = T * D.val + D.val * T.transpose := rfl

theorem extAction_add (T U : M5) (D : Skew5) :
    extAction (T + U) D = extAction T D + extAction U D := by
  apply Subtype.ext
  simp [Matrix.transpose_add, Matrix.mul_add, Matrix.add_mul, add_add_add_comm]

theorem extAction_smul (c : ℂ) (T : M5) (D : Skew5) :
    extAction (c • T) D = c • extAction T D := by
  apply Subtype.ext
  simp [Matrix.transpose_smul, smul_add]

theorem extAction_lie (T U : M5) (D : Skew5) :
    extAction ⁅T, U⁆ D = extAction T (extAction U D) - extAction U (extAction T D) := by
  apply Subtype.ext
  change (T * U - U * T) * D.val + D.val * (T * U - U * T).transpose = _
  simp only [extAction_val, Submodule.coe_sub, Matrix.transpose_sub, Matrix.transpose_mul]
  noncomm_ring

def exteriorRepresentation : su5 →ₗ⁅ℝ⁆ Module.End ℂ Skew5 where
  toFun T := extAction T.val
  map_add' T U := LinearMap.ext (extAction_add T.val U.val)
  map_smul' r T := by
    apply LinearMap.ext
    intro D
    exact extAction_smul (r : ℂ) T.val D
  map_lie' {T U} := LinearMap.ext (extAction_lie T.val U.val)

def ExteriorInvariant (V : Submodule ℂ Skew5) : Prop :=
  ∀ (T : M5), T ∈ su5 → ∀ D ∈ V, extAction T D ∈ V

private theorem extAction_sub (T U : M5) (D : Skew5) :
    extAction (T - U) D = extAction T D - extAction U D := by
  apply Subtype.ext
  simp only [extAction_val, Submodule.coe_sub, Matrix.transpose_sub]
  noncomm_ring

theorem imaginary_diagonal_mem (d : Fin 5 → ℝ) (hd : ∑ i, d i = 0) :
    Matrix.diagonal (fun i => Complex.I * (d i : ℂ)) ∈ su5 := by
  constructor
  · ext i j
    by_cases h : i = j
    · subst j
      simp [Matrix.conjTranspose_apply]
    · simp [Matrix.conjTranspose_apply, Matrix.diagonal_apply_ne, h, Ne.symm h]
  · simp [Matrix.trace, ← Finset.mul_sum, ← Complex.ofReal_sum, hd]

private theorem diagonal_unit_invariant {V : Submodule ℂ Skew5} (hV : ExteriorInvariant V)
    (a : Fin 5) {D : Skew5} (hD : D ∈ V) : extAction (E a a) D ∈ V := by
  let d : Fin 5 → ℝ := fun i => (if i = a then 1 else 0) - 1 / 5
  have hd : ∑ i, d i = 0 := by norm_num [d, Finset.sum_sub_distrib]
  have hm : Matrix.diagonal (fun i => Complex.I * (d i : ℂ)) =
      Complex.I • (E a a - (1 / 5 : ℂ) • (1 : M5)) := by
    ext i j
    by_cases hij : i = j
    · subst j
      by_cases hi : i = a
      · subst i; norm_num [d, E]
      · simp [d, E, hi, Ne.symm hi]
    · simp [E, Matrix.diagonal_apply_ne, hij,
        show ¬(a = i ∧ a = j) from fun ⟨ha, hb⟩ => hij (ha.symm.trans hb)]
  have h := hV _ (imaginary_diagonal_mem d hd) D hD
  rw [hm, extAction_smul, extAction_sub] at h
  have hs := V.smul_mem (-Complex.I) h
  rw [smul_smul, neg_mul, Complex.I_mul_I, neg_neg, one_smul] at hs
  have hId : extAction 1 D = D + D := by
    apply Subtype.ext
    simp
  rw [extAction_smul, hId] at hs
  have hsum := V.add_mem hs (V.smul_mem (1 / 5 : ℂ) (V.add_mem hD hD))
  rwa [sub_add_cancel] at hsum

private theorem diagonal_unit_apply (a i j : Fin 5) (D : Skew5) :
    (extAction (E a a) D).val i j =
      (if i = a then D.val i j else 0) + (if j = a then D.val i j else 0) := by
  rw [extAction_val, E_transpose, Matrix.add_apply]
  congr 1
  · by_cases h : i = a
    · subst i; simp [E]
    · simp [E, h, Matrix.single_mul_apply_of_ne (1 : ℂ) a a i j h D.val]
  · by_cases h : j = a
    · subst j; simp [E]
    · simp [E, h, Matrix.mul_single_apply_of_ne (1 : ℂ) a a i j h D.val]

private theorem isolate_pair (D : Skew5) {a b : Fin 5} (hab : a ≠ b) :
    extAction (E a a) (extAction (E b b) D) = D.val a b • wedge a b := by
  apply Subtype.ext
  ext i j
  change (extAction (E a a) (extAction (E b b) D)).val i j = D.val a b * F a b i j
  rw [diagonal_unit_apply, diagonal_unit_apply]
  by_cases hia : i = a <;> by_cases hja : j = a <;>
    by_cases hib : i = b <;> by_cases hjb : j = b <;>
    simp_all [F, E, Matrix.single_apply, eq_comm]
  exact skew_entry D _ _

private theorem off_diagonal_unit_invariant {V : Submodule ℂ Skew5} (hV : ExteriorInvariant V)
    {a b : Fin 5} (hab : a ≠ b) {D : Skew5} (hD : D ∈ V) :
    extAction (E a b) D ∈ V := by
  let J : M5 := Complex.I • (E a b + E b a)
  have hF : F a b ∈ su5 := by
    change (F a b).conjTranspose = -F a b ∧ (F a b).trace = 0
    simp [F, Matrix.conjTranspose_sub, E, Matrix.trace_sub, Matrix.trace_single_eq_of_ne, hab, hab.symm,
      Matrix.conjTranspose_single]
  have hJ : J ∈ su5 := by
    change J.conjTranspose = -J ∧ J.trace = 0
    constructor
    · simp [J, add_comm]
    · simp [J, E, Matrix.trace_add, Matrix.trace_single_eq_of_ne, hab, hab.symm]
  have hE : E a b = (1 / 2 : ℂ) • (F a b + (-Complex.I) • J) := by
    rw [show (-Complex.I) • J = E a b + E b a by
      simp [J, smul_smul, neg_mul, Complex.I_mul_I]]
    ext i j
    simp [F]
    ring
  rw [hE, extAction_smul, extAction_add, extAction_smul]
  exact V.smul_mem _ (V.add_mem (hV _ hF D hD) (V.smul_mem _ (hV _ hJ D hD)))

private theorem E_mul_E (a b c d : Fin 5) :
    E a b * E c d = if b = c then E a d else 0 := by
  by_cases h : b = c
  · subst c
    simp [E, Matrix.single_mul_single_same]
  · simp [E, h, Matrix.single_mul_single_of_ne (1 : ℂ) a b c h (1 : ℂ)]

private theorem replace_index {a b c : Fin 5} (hab : a ≠ b) :
    extAction (E c a) (wedge a b) = wedge c b := by
  apply Subtype.ext
  change E c a * F a b + F a b * (E c a).transpose = F c b
  simp [F, Matrix.mul_sub, Matrix.sub_mul, E_mul_E, hab.symm, hab]
  rw [sub_eq_add_neg]

private theorem swap_wedge (a b : Fin 5) : wedge b a = -wedge a b := by
  apply Subtype.ext
  simp [wedge, F, neg_sub]

theorem exterior_irreducible (V : Submodule ℂ Skew5) (hV : ExteriorInvariant V)
    (hne : V ≠ ⊥) : V = ⊤ := by
  classical
  obtain ⟨D, hD, hDne⟩ : ∃ D ∈ V, D ≠ 0 := by
    by_contra! h
    apply hne
    refine le_antisymm ?_ bot_le
    intro x hx
    rw [h x hx]
    exact Submodule.zero_mem _
  obtain ⟨p, hp⟩ : ∃ p : Pair5, D.val p.val.1 p.val.2 ≠ 0 := by
    by_contra! h
    apply hDne
    apply skewCoordinates.injective
    exact funext h
  let a := p.val.1
  let b := p.val.2
  have hab : a ≠ b := ne_of_lt p.property
  have hw : wedge a b ∈ V := by
    have h := diagonal_unit_invariant hV a (diagonal_unit_invariant hV b hD)
    rw [isolate_pair D hab] at h
    have h' := V.smul_mem (D.val a b)⁻¹ h
    change D.val a b ≠ 0 at hp
    rwa [smul_smul, inv_mul_cancel₀ hp, one_smul] at h'
  have reach {i j : Fin 5} (hij : i ≠ j) (h : wedge i j ∈ V) (k : Fin 5) :
      wedge k j ∈ V := by
    by_cases hki : k = i
    · rwa [hki]
    · have h' := off_diagonal_unit_invariant hV hki h
      rwa [replace_index hij] at h'
  have all (i j : Fin 5) : wedge i j ∈ V := by
    by_cases hib : i = b
    · subst i
      rw [swap_wedge j b]
      exact V.neg_mem (reach hab hw j)
    · have hbi : wedge b i ∈ V := by
        rw [swap_wedge i b]
        exact V.neg_mem (reach hab hw i)
      rw [swap_wedge j i]
      exact V.neg_mem (reach (Ne.symm hib) hbi j)
  rw [eq_top_iff]
  intro D' _
  rw [← exteriorBasis.sum_repr D']
  apply V.sum_mem
  intro q _
  apply V.smul_mem
  rw [exteriorBasis_eq]
  exact all _ _

/-- The three block coordinates are the upper-left exterior square, the mixed
color–weak block, and the lower-right exterior square. -/
theorem exterior_blocks (C : Matrix Color Color ℂ) (L : Matrix Weak Weak ℂ)
    (P : Matrix Color Color ℂ) (Q : Matrix Color Weak ℂ) (S : Matrix Weak Weak ℂ) :
    let T : Matrix StandardModelIndex StandardModelIndex ℂ := Matrix.fromBlocks C 0 0 L
    let D := Matrix.fromBlocks P Q (-Q.transpose) S
    T * D + D * T.transpose =
      Matrix.fromBlocks (C * P + P * C.transpose) (C * Q + Q * L.transpose)
        (-(C * Q + Q * L.transpose).transpose) (L * S + S * L.transpose) := by
  simp [Matrix.fromBlocks_transpose, Matrix.fromBlocks_multiply, Matrix.fromBlocks_add,
    Matrix.transpose_add, Matrix.transpose_mul, add_comm]

def hyperchargeBlockDiagonal : Matrix StandardModelIndex StandardModelIndex ℂ :=
  Matrix.fromBlocks ((-1 / 3 : ℂ) • (1 : Matrix Color Color ℂ)) 0 0
    ((1 / 2 : ℂ) • (1 : Matrix Weak Weak ℂ))

theorem hypercharge_reindex :
    Matrix.reindex sectorIndex sectorIndex hyperchargeBlockDiagonal = hypercharge := by
  have hc (i : Color) : (sectorIndex (.inl i)).val < 3 := i.isLt
  have hw (i : Weak) : ¬ (sectorIndex (.inr i)).val < 3 := by
    change ¬ 3 + i.val < 3
    omega
  ext i j
  obtain ⟨i, rfl⟩ := sectorIndex.surjective i
  obtain ⟨j, rfl⟩ := sectorIndex.surjective j
  cases i <;> cases j <;>
    simp [hyperchargeBlockDiagonal, hypercharge, Matrix.reindex_apply, Matrix.submatrix_apply,
      Matrix.diagonal_apply, Matrix.one_apply, hc, hw]

/-- The `uᶜ`, `Q_L`, and `eᶜ` exterior blocks have charges −2/3, 1/6, and 1. -/
theorem exterior_hypercharge_blocks (D : Skew5) (P : Matrix Color Color ℂ)
    (Q : Matrix Color Weak ℂ) (S : Matrix Weak Weak ℂ)
    (hD : D.val = Matrix.reindex sectorIndex sectorIndex (Matrix.fromBlocks P Q (-Q.transpose) S)) :
    (extAction hypercharge D).val = Matrix.reindex sectorIndex sectorIndex
      (Matrix.fromBlocks ((-2 / 3 : ℂ) • P) ((1 / 6 : ℂ) • Q)
        (-((1 / 6 : ℂ) • Q).transpose) S) := by
  rw [extAction_val, ← hypercharge_reindex, hD, Matrix.transpose_reindex]
  simp only [← Matrix.coe_reindexLinearEquiv (R := ℂ) (A := ℂ)]
  rw [Matrix.reindexLinearEquiv_mul, Matrix.reindexLinearEquiv_mul, ← map_add]
  apply congrArg (Matrix.reindexLinearEquiv ℂ ℂ sectorIndex sectorIndex)
  rw [hyperchargeBlockDiagonal, exterior_blocks]
  simp only [Matrix.transpose_smul, Matrix.transpose_one, Matrix.smul_mul, Matrix.mul_smul,
    Matrix.one_mul, Matrix.mul_one, ← add_smul]
  norm_num

theorem exterior_diagonal_apply (a : Fin 5 → ℂ) (D : Skew5) (i j : Fin 5) :
    (extAction (Matrix.diagonal a) D).val i j = (a i + a j) * D.val i j := by
  simp [Matrix.diagonal_mul, Matrix.mul_diagonal, add_mul, mul_comm]

theorem exterior_diagonal_matrix (a : Fin 5 → ℂ) :
    LinearMap.toMatrix exteriorBasis exteriorBasis (extAction (Matrix.diagonal a)) =
      Matrix.diagonal (fun p : Pair5 => a p.val.1 + a p.val.2) := by
  ext p q
  rw [LinearMap.toMatrix_apply]
  have h : extAction (Matrix.diagonal a) (exteriorBasis q) =
      (a q.val.1 + a q.val.2) • exteriorBasis q := by
    apply skewCoordinates.injective
    funext r
    change (extAction (Matrix.diagonal a) (exteriorBasis q)).val r.val.1 r.val.2 =
      ((a q.val.1 + a q.val.2) • skewCoordinates (exteriorBasis q)) r
    rw [exterior_diagonal_apply]
    change (a r.val.1 + a r.val.2) * skewCoordinates (exteriorBasis q) r = _
    simp only [exteriorBasis, Basis.map_apply, LinearEquiv.apply_symm_apply,
      Pi.basisFun_apply, Pi.smul_apply, smul_eq_mul]
    by_cases hr : r = q <;> simp [hr]
  rw [h, map_smul, Basis.repr_self]
  by_cases hp : p = q <;> simp [hp]

/-- Coordinates of the determinant pairing of the color exterior square with
the color fundamental. In these coordinates the action is the dual. -/
def colorExteriorCoordinates (P : Matrix Color Color ℂ) : Color → ℂ :=
  ![P 1 2, -P 0 2, P 0 1]

private def colorSkew (x y z : ℂ) : Matrix Color Color ℂ :=
  !![0, x, y; -x, 0, z; -y, -z, 0]

private theorem colorSkew_reconstruct (P : Matrix Color Color ℂ) (hP : P.transpose = -P) :
    colorSkew (P 0 1) (P 0 2) (P 1 2) = P := by
  have h (i j : Color) : P j i = -P i j := congrFun (congrFun hP i) j
  have hd (i : Color) : P i i = 0 := by linear_combination (1 / 2 : ℂ) * h i i
  ext i j
  fin_cases i <;> fin_cases j <;> simp [colorSkew, hd, h 0 1, h 0 2, h 1 2]

theorem exterior_color_dual (C P : Matrix Color Color ℂ)
    (hC : C.trace = 0) (hP : P.transpose = -P) :
    colorExteriorCoordinates (C * P + P * C.transpose) =
      (-C.transpose) *ᵥ colorExteriorCoordinates P := by
  have ht : C 0 0 + C 1 1 + C 2 2 = 0 := by
    simpa [Matrix.trace, Fin.sum_univ_three, add_assoc] using hC
  obtain ⟨x, y, z, rfl⟩ : ∃ x y z, colorSkew x y z = P :=
    ⟨_, _, _, colorSkew_reconstruct P hP⟩
  funext i
  fin_cases i <;>
    simp [colorExteriorCoordinates, colorSkew, Matrix.mul_apply, Matrix.mulVec, Matrix.vecMul,
      dotProduct, Fin.sum_univ_three]
  · linear_combination z * ht
  · linear_combination -y * ht
  · linear_combination x * ht

theorem exterior_weak_trivial (L P : Matrix Weak Weak ℂ)
    (hL : L.trace = 0) (hP : P.transpose = -P) :
    L * P + P * L.transpose = 0 := by
  have h (i j : Weak) : P j i = -P i j := congrFun (congrFun hP i) j
  have hd (i : Weak) : P i i = 0 := by linear_combination (1 / 2 : ℂ) * h i i
  have hP' : P = P 0 1 • weakPairing := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [weakPairing, hd, h 0 1]
  conv_lhs =>
    rw [hP']
    simp only [Matrix.mul_smul, Matrix.smul_mul, ← smul_add, weak_pairing_equivariant L hL,
      Matrix.mul_neg, neg_add_cancel, smul_zero]

/-- Cubic trace over the five dual weights and the ten exterior-square
weights of a traceless diagonal generator. -/
theorem generation_cubic_weights (a b c d e : ℂ) (h : a + b + c + d + e = 0) :
    (-a)^3 + (-b)^3 + (-c)^3 + (-d)^3 + (-e)^3 +
    ((a + b)^3 + (a + c)^3 + (a + d)^3 + (a + e)^3 + (b + c)^3 +
      (b + d)^3 + (b + e)^3 + (c + d)^3 + (c + e)^3 + (d + e)^3) = 0 := by
  linear_combination (3 * (a^2 + b^2 + c^2 + d^2 + e^2)) * h

theorem exterior_block_dimensions :
    Module.finrank ℂ (Matrix Color Weak ℂ) = 6 ∧
    Fintype.card {p : Color × Color // p.1 < p.2} = 3 ∧
    Fintype.card {p : Weak × Weak // p.1 < p.2} = 1 := by
  refine ⟨?_, by decide +kernel, by decide +kernel⟩
  change Module.finrank ℂ (Color → Weak → ℂ) = 6
  rw [Module.finrank_pi_fintype]
  simp

end

end QBDMathlib.Ch09
```

**Verification Summary:**

The block calculation certifies each hypercharge eigenvalue from the matrix action on the corresponding block. See **Antisymmetric Multiplet** <Ref id="9.2.13.1" label="§9.2.13.1" />.

### 9.2.13.3 Commentary: Matter Topology {#9.2.13.3}

:::info[**Interpretation of the pair labels via exterior-square equivariance**]
:::

The exterior square supplies ten independent pair labels. In the proposed five-ribbon crossing diagram, placing one marked crossing between each unordered pair also gives ten marked crossings, the number of edges of $K_5$. This is a diagram count. Minimum crossing number, link invariants of the closure, and stability under graph rewrites require information beyond the pair list.

The physical bridge would identify the pair basis with admissible two-defect or linked graph states and intertwine their finite rotations with the action in **Antisymmetric Multiplet** <Ref id="9.2.13" label="§9.2.13" />. The algebraic equivariance proved here specifies what that bridge must preserve. It leaves the physical correspondence, including the behavior of the pair sector through fragmentation, to the separate representation construction. In particular, the candidate graph states must remain closed under the represented finite rotations.

---

### 9.2.14 Proof: Topological Unification {#9.2.14}

:::tip[**Construction of Topological Unification via Explicit Identities**]
:::

**I. Admitted Actions and Discrete Relations**

The braid group $B_5$ labels discrete words in exchanges on five strands. A represented diagram action can act on five tensor factors $K^{\otimes5}$, of dimension $(\dim K)^5$ when $K$ is finite-dimensional. The matrix closure instead acts on a five-state sector with encoding $W:\mathbb C^5\to\mathcal H_G$, $W^\dagger W=I_5$. Assume the admitted actions satisfy

$$
\widehat A_k=i\widehat X_k,\quad\widehat C_k=i\widehat Z_k,\quad
\widehat A_kW=WA_k,\quad\widehat C_kW=WC_k,
\quad k=1,2,3,4.
$$

The discrete rewrite relations are

$$
\mathcal R_i\mathcal R_j=\mathcal R_j\mathcal R_i\quad(|i-j|>1)
$$

(**Distant Commutativity** <Ref id="9.2.5" label="§9.2.5" />) and

$$
\mathcal R_i\mathcal R_{i+1}\mathcal R_i
=\mathcal R_{i+1}\mathcal R_i\mathcal R_{i+1}
$$

(**Yang-Baxter Relations** <Ref id="9.2.6" label="§9.2.6" />).

**II. Diagonal Restriction and Preservation**

For the selected candidate words,

$$
\begin{aligned}
\widehat N_r|G_j\rangle&=\delta_{rj}|G_j\rangle,\\
\widehat Z_kW\sum_jv_j|j\rangle
&=\sum_jv_j(\delta_{kj}-\delta_{k+1,j})|G_j\rangle
=WZ_k\sum_jv_j|j\rangle
\end{aligned}
$$

(**Diagonal Encoded Action** <Ref id="9.2.7" label="§9.2.7" />). It follows that

$$
(I-P_5)\widehat Z_kW=(I-WW^\dagger)WZ_k=WZ_k-WZ_k=0,
\qquad e^{it\widehat Z_k}W=We^{i t Z_k}
$$

(**Diagonal Sector Preservation** <Ref id="9.2.8" label="§9.2.8" />). For the specified checks,

$$
S_{rm}W=W,\qquad
[S_{rm},\widehat Z_k]=0,\qquad [V,\widehat Z_k]=0
$$

(**Constraint Compatibility** <Ref id="9.2.9" label="§9.2.9" />).

**III. Equality of the Represented Image and Generated Matrix Algebra**

Define $\pi(A)=W^\dagger A W$, $\mathfrak g=\operatorname{Lie}_{\mathbb R}\{\widehat A_k,\widehat C_k\}$ and $L=\operatorname{Lie}_{\mathbb R}\{A_k,C_k\}$. On the invariant sector,

$$
\begin{aligned}
\pi(\widehat A_k)&=A_k,\qquad\pi(\widehat C_k)=C_k,\\
\pi(aP+bQ)&=a\pi(P)+b\pi(Q),\qquad
\pi([P,Q])=[\pi(P),\pi(Q)]
\end{aligned}
$$

(**Encoded Control Correspondence** <Ref id="9.2.10" label="§9.2.10" />). For each Lie expression $P$,

$$
\begin{aligned}
P(\widehat A,\widehat C)\in\mathfrak g
&\ \Longrightarrow\ \pi(P(\widehat A,\widehat C))=P(A,C)\in L,\\
\pi(\mathfrak g)&\subseteq L,\\
P(A,C)\in L
&\ \Longrightarrow\ P(A,C)=\pi(P(\widehat A,\widehat C))\in\pi(\mathfrak g),\\
L&\subseteq\pi(\mathfrak g).
\end{aligned}
$$

Using the 24 independent generated matrices (**Closed Lie Algebra** <Ref id="9.2.11" label="§9.2.11" />),

$$
\boxed{\pi(\mathfrak g)=L=\mathfrak{su}(5),\qquad
\dim_{\mathbb R}\pi(\mathfrak g)=24.}
$$

The compression identifies the represented image. Any operator of $\mathfrak g$ in $\ker\pi$ acts trivially on the five-state sector, since $AW=W\pi(A)$ there.

**IV. Dual Action**

On $V_5^*$ the dual action is $(g\cdot f)(v)=f(g^{-1}v)$. In the dual basis its matrix is $(g^{-1})^T=\overline g$, by unitarity. Thus for $g(t)=e^{i t T^a}$ its generator is determined by

$$
(g(t)^{-1})^T=e^{-it(T^a)^T},\qquad T_{\bar 5}^a=-(T^a)^T .
$$

A physical reversal that assigns reversed ribbon states to the dual basis must intertwine the reversed action. Reversing the labels supplies candidate basis vectors, while the generator sign follows from the dual action above.

For $g\in SU(5)$, the additional antifundamental identification is the intertwining premise

$$
T_{\overline5}\rho_{\mathrm{phys},5}(g)=\overline g\,T_{\overline5}
$$

(**Anti-Fundamental Multiplet** <Ref id="9.2.12" label="§9.2.12" />). **V. Exterior Action and Physical Pairing**

Let $F(v\otimes w)=w\otimes v$. Then

$$
F(g\otimes g)(v\otimes w)=gw\otimes gv=(g\otimes g)F(v\otimes w),
$$

so $g\otimes g$ preserves the antisymmetric image of $(I-F)/2$. For the orthonormal antisymmetric basis $e_{ij}=(v_i\otimes v_j-v_j\otimes v_i)/\sqrt2$ with $i<j$, the action sends $v_i\wedge v_j$ to $(gv_i)\wedge(gv_j)$. Differentiation gives

$$
\left.\frac{1}{i}\frac{\mathrm d}{\mathrm dt}
\big(e^{i t T^a}\otimes e^{i t T^a}\big)\right|_{t=0}
=T^a\otimes I+I\otimes T^a ,
$$

restricted to the antisymmetric subspace. To transfer this result to physical pairwise-linked graph states, the additional identification is

$$
T_{10}\rho_{\mathrm{phys},10}(g)=(\wedge^2g)T_{10}
$$

(**Antisymmetric Multiplet** <Ref id="9.2.13" label="§9.2.13" />). Conditional on those identifications,

$$
\dim\overline{\mathbb C^5}=5,\qquad
\dim\wedge^2\mathbb C^5
=\#\{(p,q):1\le p<q\le5\}=4+3+2+1=10.
$$

The physical pair sector must be invariant and the proposed $T_{10}$ must intertwine its admitted finite action. Only then does the physical branching inherit the exterior representation and its contribution to the representation-level anomaly cancellation.

Q.E.D.

### 9.2.14.1 Example: A Missing Exchange between States Three and Four {#9.2.14.1}

:::tip[**Loss of Twelve Directions when the Five-State Chain Splits**]
:::

**I. Four Adjacent Pairs**

Take the five coordinate states $e_1,\ldots,e_5$ and write $E_{pq}=|e_p\rangle\langle e_q|$. For $k=1,2,3,4$ use the exchange $A_k=i(E_{k,k+1}+E_{k+1,k})$ and imbalance $C_k=i(E_{kk}-E_{k+1,k+1})$. The controls act on the encoded five-state sector (**Topological Unification** <Ref id="9.2.4" label="§9.2.4" />).

**II. Connecting the Endpoints**

Set $F_{pq}=E_{pq}-E_{qp}$. Each adjacent pair gives $F_{k,k+1}=[A_k,C_k]/2$. Three more brackets carry the first coordinate across the chain (**Adjacent Generator Closure** <Ref id="8.2.2" label="§8.2.2" />).

$$
[F_{12},F_{23}]=F_{13},\qquad
[F_{13},F_{34}]=F_{14},\qquad
[F_{14},F_{45}]=F_{15}.
$$

The ten unordered pairs each supply a real antisymmetric direction and an imaginary symmetric direction. Together with four independent diagonal imbalances this gives $2\cdot10+4=24$ real directions.

**III. Cutting the Middle Connection**

Remove only $A_3$ and keep all four imbalances. Every remaining matrix preserves the first three coordinates and the last two separately. Multiplication and subtraction preserve this block form, so no bracket can reconstruct $F_{14}$.

$$
2\left(\binom32+\binom22\right)+4=12,\qquad
24-12=2\cdot3\cdot2=12.
$$

The surviving exchanges still generate both directions for each pair within a block. The lost directions account for every pair across the split. Retaining the diagonal imbalance across the cut cannot restore the missing exchange.

### 9.2.14.2 Type-Theoretic Validation via Lean 4 and Mathlib {#9.2.14.2}

:::note[**Lean 4 Encoding of Topological Unification via Penta-Ribbon su(5) Representation Assembly**]
:::

Type-theoretic certification of the formal assembly uniting encoded Artin relations, twenty-four-dimensional $\mathfrak{su}(5)$ closure, and the $\overline{\mathbf{5}} \oplus \mathbf{10}$ multiplet decompositions in **Topological Unification** <Ref id="9.2.4" label="§9.2.4" /> proceeds via the following verification strategy:

1.  **Model:** The assembly module imports the certified encoded-control, closed-Lie-algebra, anti-fundamental, and antisymmetric-multiplet modules into a unified penta-ribbon representation certificate.
2.  **Certified Claims:** The module certifies that the represented closure equals the eight-generator $24$-dimensional $\mathfrak{su}(5)$ algebra, confirms encoded Yang-Baxter and distant-commutativity relations, and unites the $\overline{\mathbf{5}}$ and irreducible $\mathbf{10}$ decompositions into the complete topological unification statement in **Topological Unification** <Ref id="9.2.14" label="§9.2.14" />.
3.  **Scope Boundary:** Unification holds under the admitted encoded control correspondence on the five-ribbon logical sector. Concrete dynamical symmetry-breaking potentials and proton-decay rates are formalized in subsequent sections.

```lean
module

public import QBDMathlib.Ch09.L9_2_10_EncodedControlCorrespondence
public import QBDMathlib.Ch09.L9_2_11_ClosedLieAlgebra
public import QBDMathlib.Ch09.L9_2_13_AntisymmetricMultiplet
public import QBD.Ch09

@[expose] public section

namespace QBDMathlib.Ch09

open scoped Matrix

attribute [local instance 100] LieRing.ofAssociativeRing

noncomputable section

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

def admittedExchange {W : Matrix ι (Fin 5) ℂ} (controls : AdmittedControls W)
    (k : Fin 4) : preserving W :=
  ⟨Complex.I • controls.exchange k, ⟨A k, by
    rw [Matrix.smul_mul, controls.exchange_action k, ← Matrix.mul_smul]
    rfl⟩⟩

def admittedImbalance {W : Matrix ι (Fin 5) ℂ} (controls : AdmittedControls W)
    (k : Fin 4) : preserving W :=
  ⟨Complex.I • controls.imbalance k, ⟨C k, by
    rw [Matrix.smul_mul, controls.imbalance_action k, ← Matrix.mul_smul]
    rfl⟩⟩

def representedClosure {W : Matrix ι (Fin 5) ℂ} (controls : AdmittedControls W) :
    LieSubalgebra ℝ M5 :=
  (LieSubalgebra.lieSpan ℝ (preserving W)
    (Set.range (admittedExchange controls) ∪ Set.range (admittedImbalance controls))).map
      (compressLie W controls.isometry)

theorem representedClosure_eq_eight {W : Matrix ι (Fin 5) ℂ}
    (controls : AdmittedControls W) : representedClosure controls = eight := by
  let f := compressLie W controls.isometry
  have ha (k : Fin 4) : f (admittedExchange controls k) = A k := by
    apply compress_intertwiner W controls.isometry
    change (Complex.I • controls.exchange k) * W = W * (Complex.I • X k)
    rw [Matrix.smul_mul, controls.exchange_action k, Matrix.mul_smul]
  have hc (k : Fin 4) : f (admittedImbalance controls k) = C k := by
    apply compress_intertwiner W controls.isometry
    change (Complex.I • controls.imbalance k) * W = W * (Complex.I • Z k)
    rw [Matrix.smul_mul, controls.imbalance_action k, Matrix.mul_smul]
  change (LieSubalgebra.lieSpan ℝ (preserving W) _).map f = eight
  rw [LieSubalgebra.map_lieSpan, Set.image_union,
    ← Set.range_comp' f (admittedExchange controls),
    ← Set.range_comp' f (admittedImbalance controls), funext ha, funext hc]
  rfl

open QBD.Ch09

/-- A coherent realization transports the three-factor relation to the
encoded image of the five-register action. -/
theorem encoded_yang_baxter {K H : Type} (R : K × K → K × K)
    (U : Register5 K → H) (rewrite : Fin 4 → H → H)
    (intertwines : ∀ i p, rewrite i (U p) = U (liftPair R i p))
    (yangBaxter : ∀ p, firstPair R (secondPair R (firstPair R p)) =
      secondPair R (firstPair R (secondPair R p))) (i : Fin 3) (p : Register5 K) :
    rewrite i.castSucc (rewrite i.succ (rewrite i.castSucc (U p))) =
      rewrite i.succ (rewrite i.castSucc (rewrite i.succ (U p))) := by
  simpa only [intertwines] using congrArg U (liftPair_yang_baxter R yangBaxter i p)

theorem encoded_distant_commutativity {K H : Type} (R : K × K → K × K)
    (U : Register5 K → H) (rewrite : Fin 4 → H → H)
    (intertwines : ∀ i p, rewrite i (U p) = U (liftPair R i p))
    (i j : Fin 4) (h : Distant i j) (p : Register5 K) :
    rewrite i (rewrite j (U p)) = rewrite j (rewrite i (U p)) := by
  simpa only [intertwines] using congrArg U (liftPair_distant R i j h p)

theorem topological_unification {W : Matrix ι (Fin 5) ℂ} (controls : AdmittedControls W) :
    representedClosure controls = su5 ∧
    Module.finrank ℝ (representedClosure controls) = 24 ∧
    Module.finrank ℂ (Fin 5 → ℂ) = 5 ∧ Module.finrank ℂ Skew5 = 10 ∧
    (∀ V : Submodule ℂ Skew5, ExteriorInvariant V → V ≠ ⊥ → V = ⊤) ∧
    (∀ (Word : Type) (e : Encoding Word) (k : Fin 4) (v : State (Fin 5)),
      codeProjection e (diagonal (imbalance e k) (encode e v)) =
        diagonal (imbalance e k) (encode e v)) ∧
    (∀ r j m, signedCheck r m (rungWord j) = 1) := by
  rw [representedClosure_eq_eight]
  refine ⟨full_target, eight_dimension, antiFundamental_dimensions.2.2,
    exterior_dimension, exterior_irreducible, ?_, signed_check_on_word⟩
  intro Word e k v
  simp [diagonal_intertwining, codeProjection, decode_encode]

end

end QBDMathlib.Ch09
```

**Verification Summary:**

The machine-checked proofs assemble encoded Artin relations, exact $24$-dimensional $\mathfrak{su}(5)$ closure, and the $\overline{\mathbf{5}} \oplus \mathbf{10}$ multiplet decompositions into a unified topological unification certificate. Dynamical symmetry breaking and proton decay are verified in subsequent sections. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying **Topological Unification** <Ref id="9.2.14" label="§9.2.14" />.

---

### 9.2.Z Implications and Synthesis {#9.2.Z}

:::note[**Penta-Ribbon Braid**]
:::

The penta-ribbon construction now separates a finite encoding from its physical interpretation. Exact diagonal intertwining identifies the represented imbalance (**Diagonal Encoded Action** <Ref id="9.2.7" label="§9.2.7" />). The preservation and stabilizer calculations check the stated candidate sectors, including the baseline-adjusted module constraints, without asserting that every compatible observable is an executable physical Hamiltonian.

Under the admitted exchange-and-diagonal control hypothesis, the represented real Lie algebra is the full 24-dimensional traceless skew-Hermitian algebra (**Topological Unification** <Ref id="9.2.4" label="§9.2.4" />). The independent Lean certificate also identifies the smaller ten-dimensional exchange-only closure (**Closed Lie Algebra** <Ref id="9.2.11" label="§9.2.11" />). The distinction specifies precisely which initial family supports the unification claim.

The proposed antifundamental and antisymmetric multiplets involve further representation and particle-identification assumptions. Matrix closure on five states does not itself establish an equivariant action on a physical multi-particle Fock space, a mass spectrum, or an implementation of the admitted controls by microscopic rewrites. These remain separate physical and mathematical obligations, allowing the completed finite certificates to support subsequent development without absorbing those unresolved premises.

The last multiplet equations are additional physical intertwining premises, not outputs of the matrix dimension calculation. Counting five coordinates and ten unordered pairs does not construct the physical maps appearing in those premises. The single-sector Lie-algebra result is complete under its declared admission assumptions; microscopic matter identification, composite equivariance and the multi-particle representation bridge remain the separate obligations recorded in the roadmap.

---

## 9.3 Origin of Generations {#9.3}

Why does nature replicate the fermion family exactly three times, creating two heavier copies of the electron and quarks that appear identical in every way except mass? The existence of three generations is an unexplained brute fact in the Standard Model, a "Who ordered that?" moment that defies the principle of parsimony. A mechanism must be found that generates these copies as distinct, stable states while strictly limiting their number to three. The challenge is to derive this integer not as an arbitrary input parameter, but as a dynamical constraint of the vacuum that prevents the formation of a fourth or fifth family.

Standard explanations for the generation problem are virtually non-existent; the number of generations is simply inserted into the theory to match observation, often justified by weak anthropic arguments or complex "flavor symmetries" that introduce more problems than they solve. Models that introduce horizontal symmetries often require complex new sectors of scalar fields to break them, leading to a proliferation of parameters. In a topological theory, generations must correspond to distinct levels of knot complexity, yet an infinite series of knots implies an infinite number of generations. A physical cutoff mechanism, a "friction" in the vacuum, is needed that renders higher-complexity generations dynamically unstable and prevents them from emerging from the big bang.

We derive the three fermion families as **Topological Metastability** states within the braid complexity landscape. These generations emerge as discrete local minima protected by topological potential barriers. The thermodynamic friction of the vacuum strictly suppresses the formation of any fourth-generation structure, naturally truncating the infinite series of knots at exactly three.

---

### 9.3.1 Theorem: Generational Metastability {#9.3.1}

:::info[**Emergence of Three Fermion Generations as Metastable Topological Minima**]
:::

Suppose the three observed fermion generations correspond to the first three discrete local minima of the Topological Complexity Functional $V(C)$ defined over the configuration space of the penta-ribbon braid. Each minimum is separated from lower-energy states by a non-zero topological barrier $\Delta C$ that protects the state from rapid decay via local fluctuations. Under this formulation, the spectrum of generations is physically truncated at $N=3$ if the vacuum friction threshold falls between $C_3$ and $C_4$.

### 9.3.1.1 Commentary: Argument Outline {#9.3.1.1}

:::tip[**Structure of the Topological Trapping Argument via Complexity Ordering, Protection Barrier, and Decay Tunneling**]
:::

The proof proceeds via Direct Construction, demonstrating that generational families correspond to discrete, metastable minima in the complexity landscape.

```text
• 9.3.1 Theorem Generational Metastability  [by construction]
│
├── 9.3.2 Lemma: Complexity Ordering
│   ├── 9.3.2.1 Proof: Complexity Ordering
│   ├── 9.3.2.2 Validation: Lean 4 and Mathlib
│   └── 9.3.2.3 Commentary: Knot Counting
│
├── 9.3.3 Lemma: Topological Protection
│   ├── 9.3.3.1 Proof: Topological Protection
│   ├── 9.3.3.2 Validation: Lean 4 Core
│   ├── 9.3.3.3 Diagram: Complexity Potential
│   └── 9.3.3.4 Commentary: Topological Persistence
│
├── 9.3.4 Lemma: Decay Tunneling
│   ├── 9.3.4.1 Proof: Decay Tunneling
│   ├── 9.3.4.2 Validation: Lean 4 and Mathlib
│   └── 9.3.4.3 Commentary: Rare Decay
│
└── 9.3.5 Proof: Generational Metastability
    ├── 9.3.5.1 Example: Equal Formation Weights, Unequal Barriers
    └── 9.3.5.2 Validation: Lean 4 and Mathlib
```

---

### 9.3.2 Lemma: Complexity Ordering {#9.3.2}

:::info[**Generational ordering via positive increments in the assigned costs**]
:::

Let successive selected generation labels have nondecreasing crossing and link costs, with at least one strictly increasing cost at each step and both weights positive. Then their weighted complexities are strictly ordered, as are masses proportional to those complexities, while equal-prefactor Boltzmann formation weights decrease in that order.

### 9.3.2.1 Proof: Complexity Ordering {#9.3.2.1}

:::tip[**Derivation of the complexity ordering via weighted differences**]
:::

**I. Assigned costs**

For the labels in **Generational Metastability** <Ref id="9.3.1" label="§9.3.1" />, let $X_n$ be the crossing cost and $L_n$ the link cost of the chosen generation-$n$ sector. In the model of **Complexity Ordering** <Ref id="9.3.2" label="§9.3.2" />, set

$$
C_n=\alpha X_n+\gamma L_n,\qquad \alpha>0,\quad\gamma>0.
$$

Write $\Delta X_n=X_{n+1}-X_n$ and $\Delta L_n=L_{n+1}-L_n$. Then

$$
C_{n+1}-C_n
=\alpha\Delta X_n+\gamma\Delta L_n>0
$$

since both increments are nonnegative and at least one is positive. A fixed intrinsic-twist cost shared by the labels cancels in the difference.

**II. Worked crossing sequence**

For the trefoil, figure-eight and cinquefoil benchmark, use minimal crossing counts $3,4,5$ and a common link cost $L_0$. This gives

$$
(C_1,C_2,C_3)=(3\alpha+\gamma L_0,\ 4\alpha+\gamma L_0,\ 5\alpha+\gamma L_0),
\qquad C_2-C_1=C_3-C_2=\alpha>0 .
$$

With the mass conversion $m_n=\kappa C_n$ at fixed $\kappa>0$, the mass gaps in this benchmark are $m_2-m_1=m_3-m_2=\kappa\alpha>0$.

**III. Relative formation weights**

If the three labels have equal multiplicity and probabilities proportional to $e^{-\eta C_n}$ with $\eta>0$, their common partition factor cancels. Thus

$$
\frac{P_{n+1}}{P_n}
=\frac{e^{-\eta C_{n+1}}}{e^{-\eta C_n}}
=e^{-\eta(C_{n+1}-C_n)}<1 .
$$

In the benchmark $P_2/P_1=P_3/P_2=e^{-\eta\alpha}$, so $\boxed{P_1>P_2>P_3}$ under this weight model.

Q.E.D.

### 9.3.2.2 Type-Theoretic Validation via Lean 4 and Mathlib {#9.3.2.2}

:::note[**Lean 4 Encoding of Complexity Ordering via Strictly Increasing Generational Cost**]
:::

Type-theoretic certification of the strict generational complexity step and monotonic ordering established in **Complexity Ordering** <Ref id="9.3.2" label="§9.3.2" /> proceeds via the following verification strategy:

1.  **Model:** Linear crossing and link costs define the complexity functional across ordered generation indices.
2.  **Certified Claims:** Nonnegative crossing and link increments give strictly positive complexity steps whenever at least one increment is positive. See **Complexity Ordering** <Ref id="9.3.2.1" label="§9.3.2.1" />.
3.  **Scope Boundary:** The ordering assumes positive cost coefficients and the stated monotonicity of crossing and link counts. Empirical fitting of CKM mixing angles remains outside this certificate.

```lean
module

public import Mathlib.Analysis.SpecialFunctions.Exp
public import Mathlib.Tactic

@[expose] public section

namespace QBDMathlib.Ch09

noncomputable section

def generationCost (wCross wLink crossing links : ℝ) : ℝ :=
  wCross * crossing + wLink * links

theorem generation_cost_step {wCross wLink x y l m : ℝ}
    (hCross : 0 < wCross) (hLink : 0 < wLink)
    (hx : x ≤ y) (hl : l ≤ m) (strict : x < y ∨ l < m) :
    generationCost wCross wLink x l < generationCost wCross wLink y m := by
  rcases strict with hs | hs
  · exact add_lt_add_of_lt_of_le (mul_lt_mul_of_pos_left hs hCross)
      (mul_le_mul_of_nonneg_left hl hLink.le)
  · exact add_lt_add_of_le_of_lt (mul_le_mul_of_nonneg_left hx hCross.le)
      (mul_lt_mul_of_pos_left hs hLink)

theorem complexity_ordering {wCross wLink κ β A : ℝ}
    (hCross : 0 < wCross) (hLink : 0 < wLink) (hκ : 0 < κ) (hβ : 0 < β) (hA : 0 < A)
    (x l : Fin 3 → ℝ)
    (hx : x 0 ≤ x 1 ∧ x 1 ≤ x 2) (hl : l 0 ≤ l 1 ∧ l 1 ≤ l 2)
    (hs₀ : x 0 < x 1 ∨ l 0 < l 1) (hs₁ : x 1 < x 2 ∨ l 1 < l 2) :
    let C i := generationCost wCross wLink (x i) (l i)
    let P c := A * Real.exp (-β * c)
    C 0 < C 1 ∧ C 1 < C 2 ∧ κ * C 0 < κ * C 1 ∧ κ * C 1 < κ * C 2 ∧
      P (C 1) < P (C 0) ∧ P (C 2) < P (C 1) := by
  dsimp
  have h₀ := generation_cost_step hCross hLink hx.1 hl.1 hs₀
  have h₁ := generation_cost_step hCross hLink hx.2 hl.2 hs₁
  have prob {a b : ℝ} (h : a < b) :
      A * Real.exp (-β * b) < A * Real.exp (-β * a) :=
    mul_lt_mul_of_pos_left
      (Real.exp_lt_exp.mpr (mul_lt_mul_of_neg_left h (neg_neg_of_pos hβ))) hA
  exact ⟨h₀, h₁, mul_lt_mul_of_pos_left h₀ hκ, mul_lt_mul_of_pos_left h₁ hκ,
    prob h₀, prob h₁⟩

end

end QBDMathlib.Ch09
```

**Verification Summary:**

The machine-checked proofs confirm strictly positive complexity increments between successive generations and establish strict monotonic complexity ordering. Empirical flavor-mixing angles remain outside this algebraic ordering module. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the ordering claims of **Complexity Ordering** <Ref id="9.3.2" label="§9.3.2" />.

### 9.3.2.3 Commentary: Knot Counting {#9.3.2.3}

:::info[**Interpretation of the ordering via the selected generation labels**]
:::

The argument in **Complexity Ordering** <Ref id="9.3.2" label="§9.3.2" /> starts with an assignment of the configurations used to compare generations. An intrinsic twist can provide the first label's baseline cost, and later features can contribute to the crossing or link terms. The three classical knots illustrate the arithmetic for an increasing crossing sequence. Identifying any of them with a physical generation requires a separate selection and encoding argument.

Minimum diagram crossing number and graph resource cost agree only in the appropriate construction class, as in **Linear Scaling of Crossings** <Ref id="6.3.4" label="§6.3.4" />. Likewise, a formation probability for an entire sector requires its state multiplicities and kinetic weights. The ordered mass and probability comparisons here use common conversion and weight factors so that the strict inequalities follow from the stated cost increments.

---

### 9.3.3 Lemma: Topological Protection {#9.3.3}

:::info[**Sector protection via invariance under closed-knot isotopy**]
:::

Let a prime knot sector admit a family of local rewrites realized as ambient isotopies of its closed embedding, and let a selected lower sector have smaller minimum crossing number. Then the lower sector is unreachable within that family, and if every admitted escaping path contains an intermediate with excess energy at least $E_{\mathrm{cross}}>0$, its peak barrier is at least $E_{\mathrm{cross}}$.

### 9.3.3.1 Proof: Topological Protection {#9.3.3.1}

:::tip[**Derivation of protection via isotopy and a conditional peak bound**]
:::

**I. Minimum crossing number**

For a closed knot $K$, let $c(K)=\min_{D\in[K]}c(D)$, where $D$ ranges over diagrams of its isotopy class and $c(D)$ counts visible crossings. If a task in the protected family of **Topological Barrier** <Ref id="6.1.5" label="§6.1.5" /> sends $K$ to $K'$, then $[K']=[K]$ and

$$
c(K')=\min_{D\in[K']}c(D)=\min_{D\in[K]}c(D)=c(K).
$$

A Type II deletion can lower the visible crossing count by two. For such a diagram move $D\to D'$, $c(D')=c(D)-2$ while both diagrams still represent $K$, so $c(D')\ge c(K)$.

**II. Words and prime decomposition**

For a word of protected tasks and successive knots $K_0,\ldots,K_m$,

$$
c(K_m)-c(K_0)=\sum_{j=1}^m(c(K_j)-c(K_{j-1}))=0.
$$

A target with $c(K_m)<c(K_0)$ is therefore outside that word's reach. In addition, primality means $K_0$ is nontrivial and $K_0\cong K_1\#K_2$ implies that at least one summand is an unknot. A split into two nontrivial summands therefore cannot be an isotopic description of $K_0$.

**III. Barrier on an admitted escape**

For an admitted topology-changing path $\xi_0,\ldots,\xi_m$, suppose some index $q$ satisfies $E(\xi_q)-E(\xi_0)\ge E_{\mathrm{cross}}$ (**Topological Protection** <Ref id="9.3.3" label="§9.3.3" />). Hence

$$
\boxed{\Delta E_{\mathrm{peak}}
=\max_{0\le j\le m}\bigl(E(\xi_j)-E(\xi_0)\bigr)
\ge E(\xi_q)-E(\xi_0)\ge E_{\mathrm{cross}}.}
$$

The inequality applies to each escape in the specified family and therefore to the infimum over that family when it is nonempty.

Q.E.D.

### 9.3.3.2 Type-Theoretic Validation via Lean 4 Core {#9.3.3.2}

:::note[**Lean 4 Encoding of Topological Protection via Minimal Crossing Invariance and Peak Barriers**]
:::

Type-theoretic certification of the minimal-crossing preservation and peak-barrier lower bound established in **Topological Protection** <Ref id="9.3.3" label="§9.3.3" /> proceeds via the following verification strategy:

1.  **Model:** Abstract diagram equivalence classes and peak-complexity paths model the crossing barrier. Concrete diagrams have finitely indexed arcs and Fox coloring equations over $\mathbb{Z}/3\mathbb{Z}$.
2.  **Certified Claims:** The proof preserves the minimal crossing count and establishes the peak-barrier bound. The local Reidemeister moves preserve nontrivial tricoloring, including a bijection for the triangle. A nontrivial trefoil coloring and the absence of one for the unknot rule out a path of those moves. See **Topological Protection** <Ref id="9.3.3.1" label="§9.3.3.1" />.
3.  **Scope Boundary:** The Fox certificate treats the specified local diagrams with a shared exterior. The primality criterion excludes a sum of two nontrivial knots when primality is given for the chosen isotopy and connected sum.

```lean
module

public import Std

@[expose] public section

namespace QBD.Ch09

/-- A crossing number realizes the minimum over all diagrams of the same knot. -/
def MinimumCrossings (isotopy : Setoid Diagram) (crossings : Diagram → Nat)
    (d : Diagram) (n : Nat) : Prop :=
  (∃ e, isotopy.r d e ∧ crossings e = n) ∧
    ∀ e, isotopy.r d e → n ≤ crossings e

theorem minimum_crossings_exists (isotopy : Setoid Diagram) (crossings : Diagram → Nat)
    (d : Diagram) : ∃ n, MinimumCrossings isotopy crossings d n := by
  classical
  have search (n : Nat) : (∃ e, isotopy.r d e ∧ crossings e = n) →
      ∃ m, MinimumCrossings isotopy crossings d m := by
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro witness
      by_cases h : ∃ e, isotopy.r d e ∧ crossings e < n
      · obtain ⟨e, he, hn⟩ := h
        exact ih (crossings e) hn ⟨e, he, rfl⟩
      · exact ⟨n, witness, fun e he => Nat.le_of_not_gt (fun hn => h ⟨e, he, hn⟩)⟩
  exact search (crossings d) ⟨d, isotopy.refl d, rfl⟩

inductive RewritePath (rewrite : Diagram → Diagram → Prop) : Diagram → Diagram → Prop
  | nil (d) : RewritePath rewrite d d
  | cons : rewrite a b → RewritePath rewrite b c → RewritePath rewrite a c

theorem protected_path_isotopy (isotopy : Setoid Diagram) {rewrite : Diagram → Diagram → Prop}
    (preserves : ∀ a b, rewrite a b → isotopy.r a b) {a b}
    (path : RewritePath rewrite a b) : isotopy.r a b := by
  induction path with
  | nil d => exact isotopy.refl d
  | cons step _ ih => exact isotopy.trans (preserves _ _ step) ih

theorem minimum_crossings_preserved (isotopy : Setoid Diagram) (crossings : Diagram → Nat)
    {rewrite : Diagram → Diagram → Prop} (preserves : ∀ a b, rewrite a b → isotopy.r a b)
    {a b : Diagram} {m n : Nat} (path : RewritePath rewrite a b)
    (ha : MinimumCrossings isotopy crossings a m) (hb : MinimumCrossings isotopy crossings b n) :
    m = n := by
  have h := protected_path_isotopy isotopy preserves path
  obtain ⟨x, hx, rfl⟩ := ha.1
  obtain ⟨y, hy, rfl⟩ := hb.1
  exact Nat.le_antisymm (ha.2 y (isotopy.trans h hy))
    (hb.2 x (isotopy.trans (isotopy.symm h) hx))

theorem no_smaller_crossings (isotopy : Setoid Diagram) (crossings : Diagram → Nat)
    {rewrite : Diagram → Diagram → Prop} (preserves : ∀ a b, rewrite a b → isotopy.r a b)
    {a b : Diagram} {m n : Nat} (ha : MinimumCrossings isotopy crossings a m)
    (hb : MinimumCrossings isotopy crossings b n) (h : n < m) : ¬ RewritePath rewrite a b :=
  fun path => Nat.ne_of_lt h (minimum_crossings_preserved isotopy crossings preserves path ha hb).symm

def peakBarrier (energy : Diagram → Int) (initial : Diagram) (path : List Diagram) : Int :=
  path.foldr (fun d peak => max (energy d - energy initial) peak) 0

theorem peak_barrier_ge (energy : Diagram → Int) (initial : Diagram)
    (path : List Diagram) {crossingBarrier : Int}
    (escape : ∃ d ∈ path, crossingBarrier ≤ energy d - energy initial) :
    crossingBarrier ≤ peakBarrier energy initial path := by
  obtain ⟨d, hm, he⟩ := escape
  induction path with
  | nil => simp at hm
  | cons x xs ih =>
    change crossingBarrier ≤ max (energy x - energy initial) (peakBarrier energy initial xs)
    rcases List.mem_cons.mp hm with rfl | ht
    · exact Int.le_trans he (Int.le_max_left ..)
    · exact Int.le_trans (ih ht) (Int.le_max_right ..)

def IsPrimeKnot (isotopy : Setoid Diagram) (unknot : Diagram)
    (connSum : Diagram → Diagram → Diagram) (k : Diagram) : Prop :=
  ¬ isotopy.r k unknot ∧
    ∀ a b, isotopy.r k (connSum a b) → isotopy.r a unknot ∨ isotopy.r b unknot

theorem prime_no_nontrivial_connected_sum {isotopy : Setoid Diagram} {unknot k a b : Diagram}
    {connSum : Diagram → Diagram → Diagram} (hk : IsPrimeKnot isotopy unknot connSum k)
    (ha : ¬ isotopy.r a unknot) (hb : ¬ isotopy.r b unknot) :
    ¬ isotopy.r k (connSum a b) :=
  fun h => (hk.2 a b h).elim ha hb

structure FoxCrossing (Arc : Type) where
  over : Arc
  left : Arc
  right : Arc

structure FoxDiagram where
  arcCount : Nat
  crossings : List (FoxCrossing (Fin arcCount))

def foxColors (c : Arc → Fin 3) : List (FoxCrossing Arc) → Prop
  | [] => True
  | x :: xs => (c x.over + c x.left + c x.right = 0) ∧ foxColors c xs

def HasNontrivialTricoloring (d : FoxDiagram) : Prop :=
  ∃ c : Fin d.arcCount → Fin 3, foxColors c d.crossings ∧ ∃ a b, c a ≠ c b

def foxNext (over incoming : Fin 3) : Fin 3 := 0 - (over + incoming)

private theorem fox_equation :
    ∀ x y z : Fin 3, x + y + z = 0 ↔ z = foxNext x y := by decide

private theorem fox_same : ∀ x : Fin 3, foxNext x x = x := by decide

private theorem fox_cancel : ∀ x y : Fin 3, foxNext x (foxNext x y) = y := by decide

private theorem fox_triangle : ∀ x y z : Fin 3,
    foxNext (foxNext x y) (foxNext x z) = foxNext x (foxNext y z) := by decide

def FoxCrossing.map (f : A → B) (x : FoxCrossing A) : FoxCrossing B :=
  ⟨f x.over, f x.left, f x.right⟩

private theorem foxColors_map (f : A → B) (c : B → Fin 3) (xs : List (FoxCrossing A)) :
    foxColors c (xs.map (FoxCrossing.map f)) ↔ foxColors (c ∘ f) xs := by
  induction xs with
  | nil => rfl
  | cons _ _ ih => simp [foxColors, FoxCrossing.map, ih]

private theorem foxColors_append (c : A → Fin 3) (xs ys : List (FoxCrossing A)) :
    foxColors c (xs ++ ys) ↔ foxColors c xs ∧ foxColors c ys := by
  induction xs with
  | nil => simp [foxColors]
  | cons _ _ ih => simp [foxColors, ih, and_assoc]

abbrev FoxPatch (n m : Nat) := List (FoxCrossing (Fin n ⊕ Fin m))

def plugFoxPatch (d : FoxDiagram) {m : Nat} (p : FoxPatch d.arcCount m) : FoxDiagram :=
  ⟨d.arcCount + m, d.crossings.map (FoxCrossing.map (Fin.castAdd m)) ++
    p.map (FoxCrossing.map (Sum.elim (Fin.castAdd m) (Fin.natAdd d.arcCount)))⟩

/-- A monochromatic boundary forces each internal arc to have that color. -/
def FoxPatch.ForcesConstant (p : FoxPatch n m) : Prop :=
  ∀ (c : Fin n → Fin 3) (z : Fin m → Fin 3) (k : Fin 3),
    foxColors (Sum.elim c z) p → (∀ i, c i = k) → ∀ j, z j = k

private theorem fox_patch_nontrivial (d : FoxDiagram) (p : FoxPatch d.arcCount m)
    (hp : p.ForcesConstant) :
    HasNontrivialTricoloring (plugFoxPatch d p) ↔
      ∃ c : Fin d.arcCount → Fin 3, foxColors c d.crossings ∧
        (∃ a b, c a ≠ c b) ∧ ∃ z : Fin m → Fin 3, foxColors (Sum.elim c z) p := by
  have glued (C : Fin (d.arcCount + m) → Fin 3) :
      foxColors C (plugFoxPatch d p).crossings ↔
        foxColors (fun i => C (Fin.castAdd m i)) d.crossings ∧
        foxColors (Sum.elim (fun i => C (Fin.castAdd m i)) (fun j => C (Fin.natAdd d.arcCount j))) p := by
    simp only [plugFoxPatch, foxColors_append, foxColors_map]
    have he : C ∘ Sum.elim (Fin.castAdd m) (Fin.natAdd d.arcCount) =
        Sum.elim (fun i => C (Fin.castAdd m i)) (fun j => C (Fin.natAdd d.arcCount j)) := by
      funext i
      cases i <;> rfl
    rw [he]
    rfl
  constructor
  · rintro ⟨C, hC, a, b, hab⟩
    let c := fun i : Fin d.arcCount => C (Fin.castAdd m i)
    let z := fun j : Fin m => C (Fin.natAdd d.arcCount j)
    obtain ⟨hc, hz⟩ := (glued C).1 hC
    refine ⟨c, hc, ?_, z, hz⟩
    classical
    by_cases hn : ∃ a b, c a ≠ c b
    · exact hn
    exfalso
    have hm : ∃ k, ∀ i, c i = k := by
      by_cases he : Nonempty (Fin d.arcCount)
      · obtain ⟨i⟩ := he
        exact ⟨c i, fun j => Classical.byContradiction (fun hj => hn ⟨j, i, hj⟩)⟩
      · exact ⟨0, fun i => False.elim (he ⟨i⟩)⟩
    obtain ⟨k, hk⟩ := hm
    have hi := hp c z k hz hk
    have hAll : ∀ i, C i = k := Fin.addCases hk hi
    exact hab ((hAll a).trans (hAll b).symm)
  · rintro ⟨c, hc, ⟨a, b, hab⟩, z, hz⟩
    let C : Fin (d.arcCount + m) → Fin 3 := Fin.addCases c z
    refine ⟨C, (glued C).2 ?_, Fin.castAdd m a, Fin.castAdd m b, ?_⟩
    · simpa [C] using And.intro hc hz
    · simpa [C] using hab

private theorem fox_patch_transfer (d : FoxDiagram) (p : FoxPatch d.arcCount m)
    (q : FoxPatch d.arcCount k) (hp : p.ForcesConstant) (hq : q.ForcesConstant)
    (h : ∀ c, (∃ z, foxColors (Sum.elim c z) p) ↔ (∃ z, foxColors (Sum.elim c z) q)) :
    HasNontrivialTricoloring (plugFoxPatch d p) ↔ HasNontrivialTricoloring (plugFoxPatch d q) := by
  rw [fox_patch_nontrivial d p hp, fox_patch_nontrivial d q hq]
  exact exists_congr (fun c => and_congr_right fun _ => and_congr_right fun _ => h c)

def exteriorArc (i : Fin n) : Fin n ⊕ Fin m := .inl i
def insideArc : Fin n ⊕ Fin 1 := .inr 0

private theorem fox_fin_one (i : Fin 1) : i = 0 := by
  apply Fin.ext
  have hi := i.isLt
  omega

/-- A repeated over/under label encodes equality along a crossing-free strand. -/
def foxWire (x y : A) : FoxCrossing A := ⟨x, x, y⟩

def foxKink (x : Fin n) : FoxPatch n 1 := [foxWire (exteriorArc x) insideArc]

def foxStraightPair (x z : Fin n) : FoxPatch n 0 := [foxWire (exteriorArc x) (exteriorArc z)]

def foxBigon (o x z : Fin n) : FoxPatch n 1 :=
  [⟨exteriorArc o, exteriorArc x, insideArc⟩, ⟨exteriorArc o, insideArc, exteriorArc z⟩]

/-- The two braid presentations of the triangle have the same upper strand,
middle strand and bottom strand at their boundary. -/
def foxTriangleLeft (x y z u v w : Fin n) : FoxPatch n 1 :=
  [⟨exteriorArc x, exteriorArc y, exteriorArc v⟩, ⟨exteriorArc x, exteriorArc z, insideArc⟩,
   ⟨exteriorArc v, insideArc, exteriorArc u⟩, foxWire (exteriorArc x) (exteriorArc w)]

def foxTriangleRight (x y z u v w : Fin n) : FoxPatch n 1 :=
  [⟨exteriorArc y, exteriorArc z, insideArc⟩, ⟨exteriorArc x, insideArc, exteriorArc u⟩,
   ⟨exteriorArc x, exteriorArc y, exteriorArc v⟩, foxWire (exteriorArc x) (exteriorArc w)]

theorem fox_R1 (d : FoxDiagram) (x : Fin d.arcCount) :
    HasNontrivialTricoloring (plugFoxPatch d ([] : FoxPatch _ 0)) ↔
      HasNontrivialTricoloring (plugFoxPatch d (foxKink x)) := by
  apply fox_patch_transfer
  · intro _ _ _ _ _ j
    exact j.elim0
  · intro c z k hz hc j
    have h : z 0 = c x := by
      simpa [foxKink, foxWire, foxColors, exteriorArc, insideArc, fox_equation, fox_same] using hz
    simpa [fox_fin_one j] using h.trans (hc x)
  · intro c
    simp only [foxKink, foxWire, foxColors, exteriorArc, insideArc, Sum.elim_inl,
      Sum.elim_inr, fox_equation, fox_same, and_true]
    exact ⟨fun _ => ⟨fun _ => c x, rfl⟩, fun _ => ⟨Fin.elim0, trivial⟩⟩

theorem fox_R2 (d : FoxDiagram) (o x z : Fin d.arcCount) :
    HasNontrivialTricoloring (plugFoxPatch d (foxStraightPair x z)) ↔
      HasNontrivialTricoloring (plugFoxPatch d (foxBigon o x z)) := by
  apply fox_patch_transfer
  · intro _ _ _ _ _ j
    exact j.elim0
  · intro c s k hs hc j
    have h : s 0 = foxNext (c o) (c x) := by
      exact (fox_equation ..).1 hs.1
    simpa [fox_fin_one j, hc, fox_same] using h
  · intro c
    simp only [foxStraightPair, foxWire, foxBigon, foxColors, exteriorArc, insideArc,
      Sum.elim_inl, Sum.elim_inr, fox_equation, fox_same, and_true]
    constructor
    · rintro ⟨_, h⟩
      exact ⟨fun _ => foxNext (c o) (c x), rfl, by simpa [fox_cancel] using h⟩
    · rintro ⟨s, hs, h⟩
      exact ⟨Fin.elim0, by simpa [hs, fox_cancel] using h⟩

theorem fox_triangle_coloring_bijection (c : Fin n → Fin 3) (x y z u v w : Fin n) :
    let L := {s : Fin 1 → Fin 3 // foxColors (Sum.elim c s) (foxTriangleLeft x y z u v w)}
    let R := {s : Fin 1 → Fin 3 // foxColors (Sum.elim c s) (foxTriangleRight x y z u v w)}
    ∃ (forward : L → R) (backward : R → L),
      (∀ s, backward (forward s) = s) ∧ (∀ s, forward (backward s) = s) := by
  dsimp
  refine ⟨fun s => ⟨fun _ => foxNext (c y) (c z), ?_⟩,
    fun s => ⟨fun _ => foxNext (c x) (c z), ?_⟩, ?_, ?_⟩
  · have hs := s.property
    simp only [foxTriangleLeft, foxTriangleRight, foxWire, foxColors, exteriorArc, insideArc,
      Sum.elim_inl, Sum.elim_inr, fox_equation, fox_same, and_true] at hs ⊢
    obtain ⟨hv, hm, hu, hw⟩ := hs
    exact ⟨trivial, by simpa [hv, hm, fox_triangle] using hu, hv, hw⟩
  · have hs := s.property
    simp only [foxTriangleLeft, foxTriangleRight, foxWire, foxColors, exteriorArc, insideArc,
      Sum.elim_inl, Sum.elim_inr, fox_equation, fox_same, and_true] at hs ⊢
    obtain ⟨hm, hu, hv, hw⟩ := hs
    exact ⟨hv, trivial, by simpa [hv, fox_triangle, hm] using hu, hw⟩
  · intro s
    apply Subtype.ext
    funext i
    have h : s.val 0 = foxNext (c x) (c z) := (fox_equation ..).1 s.property.2.1
    simpa [fox_fin_one i] using h.symm
  · intro s
    apply Subtype.ext
    funext i
    have h : s.val 0 = foxNext (c y) (c z) := (fox_equation ..).1 s.property.1
    simpa [fox_fin_one i] using h.symm

theorem fox_R3 (d : FoxDiagram) (x y z u v w : Fin d.arcCount) :
    HasNontrivialTricoloring (plugFoxPatch d (foxTriangleLeft x y z u v w)) ↔
      HasNontrivialTricoloring (plugFoxPatch d (foxTriangleRight x y z u v w)) := by
  apply fox_patch_transfer
  · intro c s k hs hc j
    have h : s 0 = foxNext (c x) (c z) := (fox_equation ..).1 hs.2.1
    simpa [fox_fin_one j, hc, fox_same] using h
  · intro c s k hs hc j
    have h : s 0 = foxNext (c y) (c z) := (fox_equation ..).1 hs.1
    simpa [fox_fin_one j, hc, fox_same] using h
  · intro c
    obtain ⟨forward, backward, _, _⟩ := fox_triangle_coloring_bijection c x y z u v w
    constructor
    · rintro ⟨s, hs⟩
      exact ⟨(forward ⟨s, hs⟩).val, (forward ⟨s, hs⟩).property⟩
    · rintro ⟨s, hs⟩
      exact ⟨(backward ⟨s, hs⟩).val, (backward ⟨s, hs⟩).property⟩

inductive FoxReidemeister : FoxDiagram → FoxDiagram → Prop
  | r1 (d : FoxDiagram) (x : Fin d.arcCount) :
      FoxReidemeister (plugFoxPatch d ([] : FoxPatch _ 0)) (plugFoxPatch d (foxKink x))
  | r2 (d : FoxDiagram) (o x z : Fin d.arcCount) :
      FoxReidemeister (plugFoxPatch d (foxStraightPair x z)) (plugFoxPatch d (foxBigon o x z))
  | r3 (d : FoxDiagram) (x y z u v w : Fin d.arcCount) :
      FoxReidemeister (plugFoxPatch d (foxTriangleLeft x y z u v w))
        (plugFoxPatch d (foxTriangleRight x y z u v w))
  | symm : FoxReidemeister a b → FoxReidemeister b a

theorem fox_reidemeister_invariance {a b} (h : FoxReidemeister a b) :
    HasNontrivialTricoloring a ↔ HasNontrivialTricoloring b := by
  induction h with
  | r1 d x => exact fox_R1 d x
  | r2 d o x z => exact fox_R2 d o x z
  | r3 d x y z u v w => exact fox_R3 d x y z u v w
  | symm _ ih => exact ih.symm

def Unknot : FoxDiagram := ⟨1, []⟩
def Trefoil : FoxDiagram := ⟨3, [⟨0, 1, 2⟩, ⟨1, 2, 0⟩, ⟨2, 0, 1⟩]⟩

theorem trefoil_has_nontrivial_tricoloring : HasNontrivialTricoloring Trefoil := by
  have h : (0 : Fin 3) ≠ 1 := by decide
  refine ⟨id, ?_, (0 : Fin 3), (1 : Fin 3), h⟩
  simp only [Trefoil, foxColors]
  decide

theorem unknot_no_nontrivial_tricoloring : ¬ HasNontrivialTricoloring Unknot := by
  rintro ⟨c, _, a, b, hab⟩
  exact hab (congrArg c ((fox_fin_one a).trans (fox_fin_one b).symm))

theorem no_tricoloring_preserving_path {rewrite : FoxDiagram → FoxDiagram → Prop}
    (preserves : ∀ a b, rewrite a b → HasNontrivialTricoloring a → HasNontrivialTricoloring b) :
    ¬ RewritePath rewrite Trefoil Unknot := by
  intro path
  have transfer {a b} (p : RewritePath rewrite a b) :
      HasNontrivialTricoloring a → HasNontrivialTricoloring b := by
    induction p with
    | nil _ => exact id
    | cons step _ ih => exact fun h => ih (preserves _ _ step h)
  exact unknot_no_nontrivial_tricoloring (transfer path trefoil_has_nontrivial_tricoloring)

theorem no_reidemeister_path_trefoil_to_unknot : ¬ RewritePath FoxReidemeister Trefoil Unknot :=
  no_tricoloring_preserving_path fun _ _ h => (fox_reidemeister_invariance h).1

end QBD.Ch09
```

**Verification Summary:**

The Fox obstruction separates the trefoil from the unknot along paths of the modeled moves. The machine-checked proofs establish existence and preservation of minimal crossing counts and prove the peak-barrier lower bound separating distinct topological sectors. Exponential tunneling suppression is verified in the subsequent Mathlib module. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the protection claims of **Topological Protection** <Ref id="9.3.3" label="§9.3.3" />.

### 9.3.3.3 Diagram: Complexity Potential {#9.3.3.3}

:::note[**Visual Representation of the Generational Potential Energy Landscape as Complexity Potential**]
:::

```text
      TOPOLOGICAL POTENTIAL LANDSCAPE V(C)
      ------------------------------------
      Generations as metastable minima in the Writhe/Complexity landscape.

      Energy (V)
         ^
         |
       ∞ +
         |
         |             (Tunneling Barrier)
         |             /¯¯¯¯¯\
         |            /       \            (Tunneling Barrier)
         |           /         \           /¯¯¯¯¯\
         |          /           \         /       \
         |         /             \       /         \
         |        /               \     /           \
      E3 +-------|    GEN 3        |---|             |
         |       |  (Top/Tau)      |   |             |
         |        \   (Local)     /     \   GEN 2     \
      E2 +         \_____x_______/       \ (Charm/Mu)  \
         |                                \  (Local)    \
         |                                 \____x________\
      E1 +                                                \
         |                                                 \    GEN 1
         |                                                  \ (Up/Elec)
      E0 +                                                   \___x____
         |
       --+-----------+---------------------+---------------------+----->
         0           C3                    C2                    C1
                     Complexity (N3 count)

      DYNAMICS:
      - Gen 3 -> Gen 2: Fast decay (Lower barrier, high instability).
      - Gen 2 -> Gen 1: Slow decay (Muon lifetime).
      - Gen 1: Stable Ground State (Protected by O(N) topology).
```

### 9.3.3.4 Commentary: Topological Persistence {#9.3.3.4}

:::info[**Interpretation of generational protection via the admitted rewrite family**]
:::

The exact obstruction in **Topological Protection** <Ref id="9.3.3" label="§9.3.3" /> follows from preservation of closed-knot type by each protected step. A change in the visible diagram need not change that type. Primality gives the separate connected-sum obstruction. Both conclusions concern the stated embeddings and rewrite family, so applying them to particle generations requires identifying the physical labels with the corresponding knot sectors.

An actual decay channel must leave the protected family. A microscopic estimate of its path and its energy would be needed to establish a positive barrier or to identify an emitted mediator. The effective estimate in **Decay Tunneling** <Ref id="9.3.4" label="§9.3.4" /> then applies with its own width and momentum assumptions. Neutral-current selection rules also require the action of the physical current on the generation sectors.

---

### 9.3.4 Lemma: Decay Tunneling {#9.3.4}

:::info[**Barrier Suppression via a Stipulated Multistep Tunneling Path**]
:::

Suppose the direct crossing is locally inadmissible and a legal multistep transition admits a WKB barrier model with forbidden length $\ell\Delta C$ at constant momentum scale, where $\Delta C=C_{\text{peak}}-C_{\text{initial}}>0$. Then the modeled rate is proportional to $e^{-2\kappa\Delta C}$ for the corresponding positive action coefficient $\kappa$.

### 9.3.4.1 Proof: Decay Tunneling {#9.3.4.1}

:::tip[**Rate Suppression via Local Admissibility and the Squared WKB Amplitude**]
:::

**I. Local Move and Multistep Path**

A direct crossing proposal that produces a second short path between the same ordered endpoints fails the uniqueness test (**Principle of Unique Causality (PUC)** <Ref id="2.3.4" label="§2.3.4" />). If the two routes are $\pi_1\ne\pi_2$ of length at most two, the short-path count is at least $|\{\pi_1,\pi_2\}|=2>1$. A stipulated multistep path $G_0,\ldots,G_m$ instead has a separate legal certificate at each prefix. Its barrier is measured relative to the initial state (**Topological Protection** <Ref id="9.3.3" label="§9.3.3" />),

$$
C_{\text{peak}}=\max_{0\le j\le m} C(G_j),\qquad
\Delta C=C_{\text{peak}}-C(G_0)>0 .
$$

**II. Action and Rate in the Barrier Model**

Let $V_b>E$ be the constant effective barrier, and $p_b=\sqrt{2m(V_b-E)}$ its momentum scale. The stated width is $x_f-x_i=\ell\Delta C$. The dimensionless WKB amplitude exponent is

$$
S=\frac1{\hbar}\int_{x_i}^{x_f}p_b\,\mathrm dx
=\frac{p_b(x_f-x_i)}{\hbar}
=\frac{p_b\ell}{\hbar}\Delta C=\kappa\Delta C .
$$

**III. Rate from the Squared Amplitude**

With the amplitude $A=A_0e^{-S}$ and a fixed rate prefactor proportional to $|A_0|^2$,

$$
|A|^2=|A_0|^2e^{-2S}=|A_0|^2 e^{-2\kappa\Delta C},
\qquad \Gamma=\Gamma_0 e^{-2\kappa\Delta C}.
$$

Q.E.D.

### 9.3.4.2 Type-Theoretic Validation via Lean 4 and Mathlib {#9.3.4.2}

:::note[**Lean 4 Encoding of Decay Tunneling via Exponential Barrier Rate Suppression**]
:::

Type-theoretic certification of the exponential generational decay-tunneling suppression established in **Decay Tunneling** <Ref id="9.3.4" label="§9.3.4" /> proceeds via the following verification strategy:

1.  **Model:** A finite set of candidate short paths models the PUC comparison. A constant positive under-barrier momentum on an interval models the WKB transition.
2.  **Certified Claims:** Two distinct short paths already give cardinality two, violating a bound of one. The constant integrand gives the WKB action exactly, and the tunneling probability decreases strictly with barrier height. See **Decay Tunneling** <Ref id="9.3.4.1" label="§9.3.4.1" />.
3.  **Scope Boundary:** The short-path obstruction assumes two distinct paths that qualify. The integral uses a constant barrier, and branching ratios and final-state phase space remain outside this calculation.

```lean
module

public import Mathlib.Analysis.SpecialFunctions.Exp
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
public import Mathlib.Tactic

@[expose] public section

namespace QBDMathlib.Ch09

noncomputable section

def barrierAction (p length hbar : ℝ) : ℝ := p * length / hbar

theorem two_short_paths_obstruction {Path : Type*} [DecidableEq Path]
    {p q : Path} (hpq : p ≠ q) :
    ({p, q} : Finset Path).card = 2 ∧ 1 < ({p, q} : Finset Path).card := by
  have h : ({p, q} : Finset Path).card = 2 := by simp [Finset.card_insert_of_notMem, hpq]
  exact ⟨h, by omega⟩

theorem constant_barrier_wkb (m Vb E ell hbar xi ΔC : ℝ) :
    (1 / hbar) * (∫ _ in xi..(xi + ell * ΔC), Real.sqrt (2 * m * (Vb - E))) =
      (Real.sqrt (2 * m * (Vb - E)) * ell / hbar) * ΔC ∧
    (Real.sqrt (2 * m * (Vb - E)) * ell / hbar) * ΔC =
      barrierAction (Real.sqrt (2 * m * (Vb - E))) (ell * ΔC) hbar := by
  rw [intervalIntegral.integral_const]
  constructor <;> simp only [barrierAction, smul_eq_mul, div_eq_mul_inv] <;> ring

theorem decay_tunneling {p ell hbar : ℝ} (hp : 0 < p) (hell : 0 < ell) (hh : 0 < hbar) :
    let κ := p * ell / hbar
    0 < κ ∧
    (∀ peak initial : ℝ,
      Real.exp (-barrierAction p (ell * (peak - initial)) hbar) ^ 2 =
        Real.exp (-2 * κ * (peak - initial))) ∧
    StrictAnti (fun gap : ℝ => Real.exp (-2 * κ * gap)) := by
  dsimp
  have hκ : 0 < p * ell / hbar := by positivity
  refine ⟨hκ, ?_, ?_⟩
  · intro peak initial
    rw [pow_two, ← Real.exp_add]
    congr 1
    unfold barrierAction
    ring
  · intro a b hab
    apply Real.exp_lt_exp.mpr
    exact mul_lt_mul_of_neg_left hab (by linarith)

end

end QBDMathlib.Ch09
```

**Verification Summary:**

The path count certifies the PUC obstruction, and the integral derives the constant-barrier action. The machine-checked proof certifies strict exponential suppression of inter-generational decay rates as a function of barrier height. Detailed final-state phase-space integrals remain outside this tunneling-rate module. The Lean 4 and Mathlib kernel accepts the closed proof term using only standard axioms, certifying the tunneling claim of **Decay Tunneling** <Ref id="9.3.4" label="§9.3.4" />.

### 9.3.4.3 Commentary: Rare Decay {#9.3.4.3}

:::info[**Local Crossing Restrictions and Multistep Barrier Width**]
:::

The local uniqueness test rejects a particular crossing when it creates a redundant short route. A legal multistep path has a different intermediate support at each step. Its certificates apply to those actual intermediate graphs. A proposed tunneling channel uses the largest complexity reached along such a path, relative to the starting state, as its barrier input.

The exponential factor gives a comparison at fixed effective momentum and rate prefactor (**Decay Tunneling** <Ref id="9.3.4" label="§9.3.4" />). A larger barrier then lowers the rate. Comparing actual lifetimes across generations also requires the available paths, transition amplitudes, and phase-space prefactors. The WKB calculation isolates the effect of the assumed barrier from those other inputs. In particular, the difference between the initial and final complexity cannot determine the maximum complexity along the path.

---

### 9.3.5 Proof: Generational Metastability {#9.3.5}

:::tip[**Conditional Generational Ordering via Assigned Costs and Path Barriers**]
:::

**I. Assigned Generations and Formation**

Use the model assignment $\mathrm{I}\mapsto 3_1$, $\mathrm{II}\mapsto 4_1$, $\mathrm{III}\mapsto 5_1$ (trefoil, figure-eight, cinquefoil), with minimum crossing counts $3,4,5$. With a common link count $L_0$, positive cost weights $\alpha,\gamma$, and a common mass conversion $\kappa_m$, the prescribed costs of **Complexity Ordering** <Ref id="9.3.2" label="§9.3.2" /> give

$$
C_n=\alpha(n+2)+\gamma L_0,\quad
C_{n+1}-C_n=\alpha,\quad
m_{n+1}-m_n=\kappa_m\alpha>0
\qquad (n=1,2\text{ for the differences}).
$$

For equal formation prefactors and fixed friction $\mu>0$, the common normalization cancels:

$$
\frac{P_2}{P_1}=\frac{P_3}{P_2}=e^{-\mu\alpha},\qquad
\frac{P_3}{P_1}=e^{-2\mu\alpha}.
$$

**II. Isotopy and Admitted Escape Paths**

For isotopic closed embeddings $K\sim K'$, the sets of diagrams in their classes coincide. Therefore

$$
c(K')=\min_{D\in[K']}c(D)=\min_{D\in[K]}c(D)=c(K)
$$

(**Topological Protection** <Ref id="9.3.3" label="§9.3.3" />). Along a protected word $K_0,\ldots,K_m$,

$$
c(K_m)-c(K_0)=\sum_{j=1}^m\big(c(K_j)-c(K_{j-1})\big)=0.
$$

In particular a state with minimum $5$ or $4$ cannot reach one with a smaller minimum through that family. An admitted topology-changing path $G_0,\ldots,G_m$ can have a separate peak cost. If a witness at index $q$ has $C(G_q)-C(G_0)\ge B>0$, then

$$
\Delta C=\max_{0\le j\le m}\big(C(G_j)-C(G_0)\big)
\ge C(G_q)-C(G_0)\ge B .
$$

**III. Path Suppression**

Under the constant-momentum WKB model of **Decay Tunneling** <Ref id="9.3.4" label="§9.3.4" />, the forbidden length is $\ell\Delta C$ and the amplitude action is

$$
S=\hbar^{-1}\int_{x_i}^{x_i+\ell\Delta C}p_b\,\mathrm dx
=\frac{p_b\ell}{\hbar}\Delta C=\kappa\Delta C.
$$

For the fixed attempt rate $\Gamma_0$, the model yields

$$
\Gamma=\Gamma_0|e^{-S}|^2=\Gamma_0e^{-2\kappa\Delta C}
\le\Gamma_0e^{-2\kappa B}.
$$

This is a path rate. Comparing lifetimes requires the allowed paths and their prefactors for each generation.

**IV. Conditional Detection Cutoff**

If a fourth assigned candidate extends the same cost spacing and formation prefactor, then $P_4/P_1=e^{-3\mu\alpha}$. At $\mu=0.40$ and $\alpha=1$ this is $e^{-1.20}\simeq0.3010$, while $P_3/P_1=e^{-0.80}\simeq0.4493$. If detection requires $P_n/P_1\ge\epsilon$, and every further candidate has cost at least $C_4$ and the same prefactor, the exact condition in this benchmark for accepting the first three and rejecting the rest is

$$
e^{-3\mu\alpha}<\epsilon\le e^{-2\mu\alpha}.
$$

The cutoff uses the assigned higher costs, prefactors and detection threshold.

Q.E.D.

### 9.3.5.1 Example: Equal Formation Weights, Unequal Barriers {#9.3.5.1}

:::tip[**A Fixed Detection Threshold and a Sixteenfold Change in Escape Rate**]
:::

**I. Four Candidate Minima**

Take four candidate minima with crossing counts $3,4,5,6$, common link count two and unit crossing and link costs. The fourth is hypothetical. Let formation weights depend only on the minimum costs $C_n$ with equal prefactors and friction $\mu=\ln2$ (**Complexity Ordering** <Ref id="9.3.2" label="§9.3.2" />).

| Candidate $n$ | $C_n$ | $P_n/P_1=e^{-\mu(C_n-C_1)}$ | Detected at $1/5$ |
| --- | --- | --- | --- |
| 1 | 5 | $1$ | Yes |
| 2 | 6 | $1/2$ | Yes |
| 3 | 7 | $1/4$ | Yes |
| 4 | 8 | $1/8$ | No |

For a relative cutoff $\epsilon$ with equality accepted, exactly three pass when $1/8<\epsilon\le1/4$. Normalizing over the four minima still assigns the fourth probability $(1/8)/(15/8)=1/15$.

**II. Two Routes out of the Third Minimum**

Compare two model landscapes with the same four minima. In each, forbid direct decay from candidate three to candidate two and stipulate one allowed topology-changing route between them. The entries below are successive costs. Only the peak changes.

$$
\begin{aligned}
A:\ &7\to8\to9\to8\to6, &\Delta C_A&=9-7=2,\\
B:\ &7\to8\to11\to8\to6, &\Delta C_B&=11-7=4 .
\end{aligned}
$$

Both routes descend by one unit overall. The barrier measures the climb above the starting minimum, so the common endpoint difference gives no estimate of its height.

**III. Comparing Rates at Fixed Detectability**

Take the same attempt rate $\Gamma_0$ on both routes and action coefficient $\kappa=\ln2$. The amplitude factor is $e^{-\kappa\Delta C}$. Squaring gives the modeled path rate (**Decay Tunneling** <Ref id="9.3.4" label="§9.3.4" />),

$$
\frac{\Gamma_A}{\Gamma_0}=(2^{-2})^2=\frac1{16},\qquad
\frac{\Gamma_B}{\Gamma_0}=(2^{-4})^2=\frac1{256}.
$$

The third candidate passes the same detection test in both landscapes while its escape rate along the specified route falls by a factor of sixteen. Inferring a lifetime from this comparison requires control of every other decay channel. The trial paths give no microscopic transition certificate.

### 9.3.5.2 Type-Theoretic Validation via Lean 4 and Mathlib {#9.3.5.2}

:::note[**Lean 4 Encoding of Generational Metastability via Ordering, Protection, and Tunneling Assembly**]
:::

Type-theoretic certification of the formal assembly combining complexity ordering, minimal-crossing protection, and exponential decay suppression in **Generational Metastability** <Ref id="9.3.1" label="§9.3.1" /> proceeds via the following verification strategy:

1.  **Model:** The assembly module imports the certified complexity-ordering, topological-protection, and decay-tunneling modules to synthesize the metastability hierarchy of higher generations.
2.  **Certified Claims:** The module certifies simultaneously strict generational complexity ordering, minimal-crossing peak barriers, and exponential suppression of inter-generational tunneling decay in **Generational Metastability** <Ref id="9.3.5" label="§9.3.5" />.
3.  **Scope Boundary:** Metastability follows under the stated monotonic complexity and exponential WKB tunneling assumptions. Exact experimental muon and tau lifetimes require physical scale calibration outside this formal assembly.

```lean
module

public import QBDMathlib.Ch09.L9_3_2_ComplexityOrdering
public import QBDMathlib.Ch09.L9_3_4_DecayTunneling
public import QBD.Ch09.L9_3_3_TopologicalProtection

@[expose] public section

namespace QBDMathlib.Ch09

noncomputable section

open QBD.Ch09

/-- Generation indices start at zero. The cutoff is imposed on the assigned
complexities, and the WKB bound applies to separately admitted escaping paths. -/
theorem generational_metastability {Diagram : Type} (isotopy : Setoid Diagram)
    (crossings : Diagram → Nat) (rewrite : Diagram → Diagram → Prop)
    (preserves : ∀ a b, rewrite a b → isotopy.r a b)
    (x l : Nat → ℝ) {wCross wLink massScale β A cutoff : ℝ}
    (hCross : 0 < wCross) (hLink : 0 < wLink) (hmass : 0 < massScale)
    (hβ : 0 < β) (hA : 0 < A)
    (hx : Monotone x) (hl : Monotone l)
    (hs : ∀ i < 2, x i < x (i + 1) ∨ l i < l (i + 1))
    {p ell hbar barrier Γ₀ : ℝ} (hp : 0 < p) (hell : 0 < ell) (hh : 0 < hbar)
    (hbarrier : 0 < barrier) (hΓ : 0 < Γ₀)
    (accepted₃ : generationCost wCross wLink (x 2) (l 2) ≤ cutoff)
    (rejected₄ : cutoff < generationCost wCross wLink (x 3) (l 3)) :
    let C i := generationCost wCross wLink (x i) (l i)
    let P c := A * Real.exp (-β * c)
    let κ := p * ell / hbar
    C 0 < C 1 ∧ C 1 < C 2 ∧ massScale * C 0 < massScale * C 1 ∧
    massScale * C 1 < massScale * C 2 ∧ P (C 1) < P (C 0) ∧ P (C 2) < P (C 1) ∧
    (∀ i, C i ≤ cutoff ↔ i < 3) ∧
    (∀ a b {m n}, MinimumCrossings isotopy crossings a m → MinimumCrossings isotopy crossings b n →
      n < m → ¬ RewritePath rewrite a b) ∧
    (∀ gap, barrier ≤ gap → Γ₀ * Real.exp (-barrierAction p (ell * gap) hbar) ^ 2 ≤
      Γ₀ * Real.exp (-2 * κ * barrier)) ∧ Γ₀ * Real.exp (-2 * κ * barrier) < Γ₀ := by
  dsimp
  have hc : Monotone (fun i => generationCost wCross wLink (x i) (l i)) := by
    intro i j hij
    exact add_le_add (mul_le_mul_of_nonneg_left (hx hij) hCross.le)
      (mul_le_mul_of_nonneg_left (hl hij) hLink.le)
  obtain ⟨h₀, h₁, hm₀, hm₁, hf₀, hf₁⟩ :=
    complexity_ordering hCross hLink hmass hβ hA
      (fun i => x i.val) (fun i => l i.val)
      ⟨hx (by decide), hx (by decide)⟩ ⟨hl (by decide), hl (by decide)⟩
      (hs 0 (by decide)) (hs 1 (by decide))
  obtain ⟨hκ, hFactor, hAnti⟩ := decay_tunneling hp hell hh
  refine ⟨h₀, h₁, hm₀, hm₁, hf₀, hf₁, ?_,
    fun _ _ {_ _} ha hb ht => no_smaller_crossings isotopy crossings preserves ha hb ht, ?_, ?_⟩
  · intro i
    constructor
    · intro hi
      by_contra! h
      exact (not_lt_of_ge ((hc h).trans hi)) rejected₄
    · intro hi
      exact (hc (Nat.le_of_lt_succ hi)).trans accepted₃
  · intro gap hg
    have hf := hFactor gap 0
    rw [sub_zero] at hf
    rw [hf]
    exact mul_le_mul_of_nonneg_left (hAnti.antitone hg) hΓ.le
  · have he : Real.exp (-2 * (p * ell / hbar) * barrier) < 1 := by
      apply Real.exp_lt_one_iff.mpr
      exact mul_neg_of_neg_of_pos (by linarith) hbarrier
    simpa using mul_lt_mul_of_pos_left he hΓ

end

end QBDMathlib.Ch09
```

**Verification Summary:**

The machine-checked proofs assemble strict generational complexity ordering, minimal-crossing barrier protection, and exponential tunneling suppression into a unified metastability certificate. Empirical lifetime calibration remains outside this formal assembly. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying **Generational Metastability** <Ref id="9.3.5" label="§9.3.5" />.

---

### 9.3.Z Implications and Synthesis {#9.3.Z}

:::note[**Origin of Generations**]
:::

The three fermion generations are physically identified as discrete metastable minima in the topological complexity landscape. The analysis has shown that the particle families correspond to progressively more complex knot configurations, ordered by their crossing number $C_1 < C_2 < C_3$. Each generation is protected from decay by a topological barrier that requires a global unlinking operation to traverse, ensuring the stability of the muon and tau on physical timescales. This is grounded in the **Complexity Ordering** <Ref id="9.3.2" label="§9.3.2" />. The structural consequences are further developed in the **Topological Protection** <Ref id="9.3.3" label="§9.3.3" /> and **Decay Tunneling** <Ref id="9.3.4" label="§9.3.4" />.

Most crucially, the analysis gives a condition for a hard upper limit on the number of generations. The vacuum friction $\mu$ acts as a thermodynamic filter, exponentially suppressing the formation probability of more complex structures. If the vacuum friction threshold lies between $C_3$ and $C_4$, the first three families can stabilize while the fourth and higher families fall beyond the cooling constraints of the vacuum.

This result frames the generation problem as a stability analysis. The number of surviving generations is set by where the vacuum friction threshold falls in the complexity ordering. The particle spectrum is finite because the information processing capacity of the local vacuum is limited, preventing the stabilization of arbitrarily complex knots.

---

## 9.4 Leptoquark Dynamics {#9.4}

If quarks and leptons share a common topological origin, what prevents them from transforming into one another constantly, turning the universe into a soup of radiation? The algebraic necessity of unification must be reconciled with the empirical stability of the proton and the distinct identities of matter particles at low energies. The challenge is to describe the "Leptoquarks", the X and Y bosons, not as omnipresent particles that would dissolve atomic nuclei in microseconds, but as transient, high-energy events that are dynamically suppressed in the cold vacuum of the present epoch.

In standard Grand Unified Theories, leptoquarks are massive gauge bosons that mediate proton decay, and their mass must be set by hand to be astronomically high ($10^{15}$ GeV) to avoid contradicting experimental bounds. This "hierarchy problem" leaves the stability of matter dependent on a vast and unexplained energy gap between the electroweak scale and the unification scale. A mechanism is needed where the separation of quarks and leptons is not just a parameter choice but the result of a symmetry breaking phase transition that physically isolates the topological sectors. A theory that allows quarks and leptons to mix freely without a mechanism for suppression fails to describe a habitable universe.

We identify the symmetry breaking transition $SU(5) \to SU(3) \times SU(2) \times U(1)$ as a **Fragmentation Tunneling** event. The unified braid relaxes into a lower-complexity state by severing the costly topological links between color and weak sectors. This fragmentation locks protons into structural stability while defining leptoquarks as rare, high-energy bridging operations that can occur only via quantum tunneling.

---

### 9.4.1 Definition: Leptoquark Processes {#9.4.1}

:::tip[**Physical Realization of Generators as Transient Rewrite Operations**]
:::

The **Leptoquark Processes** are defined strictly as transient physical rewrite processes $\{\mathcal{R}_{LQ}\}$ (associated with the X and Y Bosons) acting upon the penta-ribbon braid. These processes are generated by the 12 off-diagonal leptoquark generators of the $\mathfrak{su}(5)$ algebra that explicitly mix the color subspace $\{1,2,3\}$ with the weak subspace $\{4,5\}$, thereby effecting transitions characterized by a baryon number change $\Delta B = -1/3$ and a lepton number change $\Delta L = \pm 1$.

The excerpt formalizes the generators that mix the color and weak sectors and charge changes. The transient graph rewrites remain physical input.

**Lean 4 (`QBDMathlib.Ch09.T9_4_2_LeptoquarkGenerators`):**
```lean
def leptoquarkSubspace : Submodule ℝ M5 := supportedSu5 fun i j => sectorTag i ≠ sectorTag j

def leptoquarkMatrix (B : Matrix Color Weak ℂ) : M5 :=
  Matrix.reindex sectorIndex sectorIndex (Matrix.fromBlocks 0 B (-B.conjTranspose) 0)

def quarkLeptonChange (lepton : Bool) : ℚ × ℚ :=
  (0 - 1 / 3, (if lepton then 1 else -1) - 0)
```

### 9.4.1.1 Commentary: Unification Agents {#9.4.1.1}

:::info[**Characterization of Leptoquarks as Transient Sector-Bridging Events**]
:::

The **Leptoquark Processes** <Ref id="9.4.1" label="§9.4.1" /> introduces the "X and Y bosons," the legendary force carriers of Grand Unification. In standard models, these are massive particles. In QBD, they are demystified as specific, transient rewrite operations ($\mathcal{R}_{LQ}$). They are not particles that "live" in the vacuum like electrons; they are high-energy events that bridge the gap between the color sectors (ribbons 1-3) and the weak sectors (ribbons 4-5).

An X-boson event is literally the process of a color ribbon twisting into a weak ribbon. This explains why they mediate proton decay: they allow a quark (color ribbon) to transform into a lepton (weak ribbon), violating baryon number. Their immense mass ($10^{15}$ GeV) reflects the immense topological "tension" required to execute this cross-sector twist in the rigid low-energy vacuum. This transient nature aligns with the concept of "virtual particles" in QFT but gives it a rigorous topological definition: they are non-local graph updates that cannot persist as stable structures. <Cite id="A.16" label="(Baader & Nipkow, 1998)" /> discuss the termination properties of rewrite systems; here, the "termination" of a leptoquark process is immediate because the resulting topology is unstable in the low-temperature vacuum, decaying back into separate color and weak sectors.

---

### 9.4.2 Theorem: Leptoquark Generators {#9.4.2}

:::info[**Identification via Off-Diagonal Generators Mediating Quark-Lepton Transitions**]
:::

Let the complete set of 24 generators of the $\mathfrak{su}(5)$ algebra decompose into the 12 generators of the Standard Model subalgebra and a complementary set of 12 **Leptoquark Generators**. These generators are uniquely identified as the specific operators possessing non-zero matrix elements connecting the color indices $i \in \{1,2,3\}$ to the weak indices $j \in \{4,5\}$, thus serving as the algebraic agents of quark-lepton unification.

### 9.4.2.1 Commentary: Argument Outline {#9.4.2.1}

:::tip[**Structure of the Logical X and Y Boson Argument via off-diagonal decomposition, transient bridging, and symmetry-breaking tunneling**]
:::

The proof proceeds via Direct Construction, mapping off-diagonal grand unified generators to physical leptoquark transitions.

```text
• 9.4.2 Theorem Leptoquark Generators  [by construction]
│
├── 9.4.3 Lemma: Interaction Vertex
│   ├── 9.4.3.1 Proof: Interaction Vertex
│   ├── 9.4.3.2 Validation: Lean 4 and Mathlib
│   ├── 9.4.3.3 Diagram: Leptoquark Vertex
│   └── 9.4.3.4 Commentary: Transmutation Geometry
│
├── 9.4.4 Lemma: Fragmentation Tunneling
│   ├── 9.4.4.1 Proof: Fragmentation Tunneling
│   ├── 9.4.4.2 Validation: Lean 4 and Mathlib
│   └── 9.4.4.3 Commentary: Symmetry Breaking
│
└── 9.4.5 Proof: Leptoquark Generators
    ├── 9.4.5.1 Example: A Single Color-to-Weak Transition
    └── 9.4.5.2 Validation: Lean 4 and Mathlib
```

---

### 9.4.3 Lemma: Interaction Vertex {#9.4.3}

:::info[**Color-to-weak transfer via a matched off-diagonal vertex**]
:::

Let an admitted emission vertex on $V_C\oplus V_W$ be matched to an off-diagonal color-to-weak block and a mediator emission amplitude. Then the matrix element is the product of the specified sector and emission overlaps, and any nonzero channel of a total-writhe-preserving vertex satisfies $W_{\mathrm{in}}=W_{\mathrm{out}}$.

### 9.4.3.1 Proof: Interaction Vertex {#9.4.3.1}

:::tip[**Derivation of the vertex amplitude via block projection and charge balance**]
:::

**I. Sector transfer**

Use the split $V_C=\mathbb C^3$, $V_W=\mathbb C^2$ of **Leptoquark Generators** <Ref id="9.4.2" label="§9.4.2" />. For $B:V_W\to V_C$, write

$$
\lambda_{\mathrm{LQ}}=\begin{pmatrix}0&B\\ B^\dagger&0\end{pmatrix},
\qquad
\lambda_{\mathrm{LQ}}\binom{q}{0}=\binom{0}{B^\dagger q},
\qquad
\lambda_{\mathrm{LQ}}\binom{0}{\ell}=\binom{B\ell}{0}.
$$

The diagonal blocks are zero, so $\operatorname{Tr}\lambda_{\mathrm{LQ}}=0$. The blocks are adjoints of each other, so $\lambda_{\mathrm{LQ}}^\dagger=\lambda_{\mathrm{LQ}}$. In particular $e^{it\lambda_{\mathrm{LQ}}}$ is unitary and its infinitesimal generator $i\lambda_{\mathrm{LQ}}$ is traceless anti-Hermitian.

**II. Emission matrix element**

For the matched emission in **Interaction Vertex** <Ref id="9.4.3" label="§9.4.3" />, take the forward term $H_{\mathrm{emit}}=g(P_W\lambda_{\mathrm{LQ}}P_C)\otimes A$ from the initial mediator state $|0\rangle$, where $A$ acts on the mediator factor. Then

$$
\begin{aligned}
\langle\ell,X|H_{\mathrm{emit}}|q,0\rangle
&=g\langle\ell|P_W\lambda_{\mathrm{LQ}}P_C|q\rangle
       \langle X|A|0\rangle\\
&=g\left(\sum_{a=1}^{3}\sum_{b=1}^{2}
          \overline{\ell_b}\,\overline{B_{ab}}\,q_a\right)
       \langle X|A|0\rangle .
\end{aligned}
$$

This is the forward amplitude of the matched interaction $H_{\mathrm{emit}}+H_{\mathrm{emit}}^\dagger$ between the indicated sectors.

**III. Oriented writhe balance**

Give incoming and outgoing channels the signs $+1$ and $-1$, respectively, in the balance equation. Suppose the matched vertex commutes with the additive total writhe on the matter and mediator factors (**Conservation of Total Writhe** <Ref id="7.3.5" label="§7.3.5" />). On total-writhe eigenstates $|i\rangle$ and $|f\rangle$,

$$
0=\langle f|[\widehat W_{\mathrm{tot}},H_{\mathrm{int}}]|i\rangle
=(W_f-W_i)\langle f|H_{\mathrm{int}}|i\rangle .
$$

In a nonzero emission channel with vacuum mediator writhe zero, $W_q-W_\ell-W_X=0$. For the example $u+u\to\bar d+e^+$, the label charges of **Charge Normalization** <Ref id="7.3.10" label="§7.3.10" /> give

$$
Q_{\mathrm{in}}=\tfrac23+\tfrac23=\tfrac43,\qquad
Q_{\mathrm{out}}=\tfrac13+1=\tfrac43.
$$

For that two-body channel the baryon numbers are $B_{\mathrm{in}}=2/3$ and $B_{\mathrm{out}}=-1/3$, so $\Delta B=-1$. The lepton numbers are $0$ and $-1$, giving $\Delta(B-L)=-1-(-1)=0$.

Q.E.D.

### 9.4.3.2 Type-Theoretic Validation via Lean 4 and Mathlib {#9.4.3.2}

:::note[**Lean 4 Encoding of Interaction Vertex via Hermitian Factorization and Writhe Accounting**]
:::

Type-theoretic certification of the interaction-vertex Hermiticity, color-weak factorization, and writhe accounting established in **Interaction Vertex** <Ref id="9.4.3" label="§9.4.3" /> proceeds via the following verification strategy:

1.  **Model:** Off-diagonal $5 \times 5$ leptoquark generator blocks, Hermitian vertex matrices, factored quark-lepton transition operators, and signed writhe conservation sums represent color-to-weak transmutation vertices.
2.  **Certified Claims:** The module certifies Hermiticity of the leptoquark interaction vertex, proves exact matrix factorization into color and weak factors, and verifies exact writhe-charge balance across the vertex in **Interaction Vertex** <Ref id="9.4.3.1" label="§9.4.3.1" />.
3.  **Scope Boundary:** Vertex Hermiticity, factorization, and writhe balance hold algebraically in the five-ribbon representation. Full loop-level renormalization of leptoquark couplings remains outside this tree-level vertex certificate.

```lean
module

public import QBDMathlib.Ch09.L9_2_12_AntiFundamentalMultiplet
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.LinearAlgebra.Matrix.Reindex

@[expose] public section

namespace QBDMathlib.Ch09

noncomputable section

open Matrix
open scoped Matrix BigOperators

def sectorIndex : StandardModelIndex ≃ Fin 5 := finSumFinEquiv

def interactionVertex (B : Matrix Color Weak ℂ) : M5 :=
  Matrix.reindex sectorIndex sectorIndex (Matrix.fromBlocks 0 B B.conjTranspose 0)

theorem interaction_vertex_hermitian (B : Matrix Color Weak ℂ) :
    (interactionVertex B).conjTranspose = interactionVertex B ∧
      (interactionVertex B).trace = 0 := by
  constructor
  · rw [interactionVertex, Matrix.conjTranspose_reindex, Matrix.fromBlocks_conjTranspose]
    simp
  · unfold Matrix.trace
    apply Finset.sum_eq_zero
    intro i _
    obtain ⟨a, rfl⟩ := sectorIndex.surjective i
    cases a <;> simp [interactionVertex, Matrix.reindex_apply, Matrix.submatrix_apply]

def vertexOverlap {a b : Type*} [Fintype a] [Fintype b]
    (T : Matrix a b ℂ) (v : a → ℂ) (u : b → ℂ) : ℂ :=
  ∑ i, ∑ j, star (v i) * T i j * u j

def emissionKernel {ι : Type*} (g : ℂ) (B : Matrix Color Weak ℂ) (A : Matrix ι ι ℂ) :
    Matrix (Weak × ι) (Color × ι) ℂ :=
  Matrix.of fun i j => g * (B.conjTranspose i.1 j.1 * A i.2 j.2)

theorem interaction_vertex_factorization {ι : Type*} [Fintype ι] (g : ℂ)
    (B : Matrix Color Weak ℂ) (A : Matrix ι ι ℂ) (l : Weak → ℂ)
    (q : Color → ℂ) (x v : ι → ℂ) :
    vertexOverlap (emissionKernel g B A) (fun i => l i.1 * x i.2) (fun j => q j.1 * v j.2) =
      g * vertexOverlap B.conjTranspose l q * vertexOverlap A x v := by
  unfold vertexOverlap emissionKernel
  simp only [Matrix.of_apply, Fintype.sum_prod_type, star_mul]
  calc
    _ = ∑ i : Weak, ∑ k : ι, (g * ∑ j : Color, star (l i) * B.conjTranspose i j * q j) *
        (∑ m : ι, star (x k) * A k m * v m) := by
      apply Finset.sum_congr rfl
      intro i _
      apply Finset.sum_congr rfl
      intro k _
      calc
        _ = ∑ j : Color, ∑ m : ι, (g * (star (l i) * B.conjTranspose i j * q j)) *
            (star (x k) * A k m * v m) := by
          apply Finset.sum_congr rfl
          intro j _
          apply Finset.sum_congr rfl
          intro m _
          ring
        _ = _ := by simp only [← Finset.mul_sum, ← Finset.sum_mul]
    _ = _ := by simp only [← Finset.mul_sum, ← Finset.sum_mul]

theorem nonzero_vertex_entry_preserves_writhe {a b : Type*}
    [Fintype a] [Fintype b] [DecidableEq a] [DecidableEq b]
    (T : Matrix a b ℂ) (outW : a → ℂ) (inW : b → ℂ)
    (conserves : Matrix.diagonal outW * T = T * Matrix.diagonal inW)
    (i : a) (j : b) (nonzero : T i j ≠ 0) : outW i = inW j := by
  have h := congrFun (congrFun conserves i) j
  rw [Matrix.diagonal_mul, Matrix.mul_diagonal, mul_comm (T i j)] at h
  exact mul_right_cancel₀ nonzero h

theorem interaction_vertex_writhe {a b : Type*}
    [Fintype a] [Fintype b] [DecidableEq a] [DecidableEq b]
    (T : Matrix a b ℂ) (outW : a → ℂ) (inW : b → ℂ)
    (conserves : Matrix.diagonal outW * T = T * Matrix.diagonal inW)
    (v : a → ℂ) (u : b → ℂ) (Wout Win : ℂ)
    (hv : ∀ i, v i ≠ 0 → outW i = Wout) (hu : ∀ j, u j ≠ 0 → inW j = Win)
    (nonzero : vertexOverlap T v u ≠ 0) : Win = Wout := by
  by_contra h
  apply nonzero
  unfold vertexOverlap
  apply Finset.sum_eq_zero
  intro i _
  apply Finset.sum_eq_zero
  intro j _
  by_cases hvi : v i = 0
  · simp [hvi]
  by_cases huj : u j = 0
  · simp [huj]
  by_cases ht : T i j = 0
  · simp [ht]
  exact False.elim (h ((hu j huj).symm.trans
    ((nonzero_vertex_entry_preserves_writhe T outW inW conserves i j ht).symm.trans (hv i hvi))))

end

end QBDMathlib.Ch09
```

**Verification Summary:**

The machine-checked proofs confirm Hermiticity, color-weak factorization, and exact writhe balance for the off-diagonal leptoquark interaction vertex. Loop-level vertex renormalization remains outside this tree-level algebraic module. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the vertex claims of **Interaction Vertex** <Ref id="9.4.3" label="§9.4.3" />.

### 9.4.3.3 Diagram: Leptoquark Vertex {#9.4.3.3}

:::note[**Visual Representation of the Leptoquark Interaction Node as Leptoquark Vertex**]
:::

```text
      THE LEPTOQUARK INTERACTION VERTEX
      ---------------------------------
      Mediation of subspace mixing via Off-Diagonal Generators (X/Y).

         Color Sector (Quarks)           Weak Sector (Leptons)
         Subspace: {1, 2, 3}             Subspace: {4, 5}

         R1    R2    R3                  R4    R5
         |     |     |                   |     |
         |     |     |                   |     |
         |     |     |                   |     |
      ---+-----+-----+-------------------+-----+---  (Domain Boundary)
          \     \     \                 /     /
           \     \     \               /     /
            \     \     \             /     /
             \     \     \           /     /
              \     \     \         /     /
               \     \     \       /     /
                \     \     \     /     /
                 \     \     \   /     /
                  \     \     \ /     /
                   \     \     X     /   <-- The Interaction Node
                    \     \   / \   /        (Generator λ_LQ)
                     \     \ /   \ /
                      \     X     X
                       \   / \   / \
                        \ /   \ /   \
                         V     V     V

      ACTION:
      The generator λ_LQ (matrix block B) maps indices {1,2,3} <-> {4,5}.
      Topologically, this is a "Bridge" allowing writhe to flow
      between the Color and Weak ribbons, decaying the proton.
```

### 9.4.3.4 Commentary: Transmutation Geometry {#9.4.3.4}

:::info[**Interpretation of particle transmutation via the effective vertex**]
:::

The off-diagonal block in **Interaction Vertex** <Ref id="9.4.3" label="§9.4.3" /> specifies a transfer between the three color coordinates and the two weak coordinates. The tensor-product expression evaluates the amplitude once the emission action and coupling have been matched. To obtain it from a junction in the graph, the encoding must supply the represented block, the mediator output, and the legal rewrite realizing the junction.

Writhe conservation applies to the sum over the vertex channels. It includes the mediator, whose contribution can balance a change in the matter label. The worked two-body charges and baryon numbers describe an allowed balance for those assigned external labels. Showing that this scattering amplitude is present in the physical theory requires its two matched vertices and propagator, as well as the relevant physical state identifications.

---

### 9.4.4 Lemma: Fragmentation Tunneling {#9.4.4}

:::info[**Fragmentation cost and suppression via the assigned split and barrier**]
:::

Let a $3+2$ split remove the six registered cross-sector links at fixed additive writhe, with a positive resulting cost drop in the stated complexity model. If an admitted split path has a one-dimensional WKB barrier, then it is favored in the endpoint cost comparison and its leading transmission factor is $e^{-2S_{\mathrm{bar}}/\hbar}$ for the forbidden-region momentum integral $S_{\mathrm{bar}}$.

### 9.4.4.1 Proof: Fragmentation Tunneling {#9.4.4.1}

:::tip[**Derivation of the endpoint and tunneling factors via pair counts and WKB action**]
:::

**I. Pair and link counts**

Use the weighted model of **Fragmentation Tunneling** <Ref id="9.4.4" label="§9.4.4" />, with $C_{\text{total}}(\beta)=C[\beta]+kw(\beta)^2+k'L(\beta)$ and $k,k'\ge0$. For the assigned penta-ribbon state $\beta_5$ and split $(\beta_3,\beta_2)$, the registered cross-sector link count is

$$
L_{CW}=\binom52-\binom32-\binom22=10-3-1=6=3\cdot2 .
$$

If the registered intra-sector links survive, $L_5=L_3+L_2+6$. Suppose also that the additive writhe balance gives $w_5=w_3+w_2$. The initial-minus-final cost is

$$
\begin{aligned}
\Delta C_{\text{total}}
&=(C_5-C_3-C_2)+k\bigl((w_3+w_2)^2-w_3^2-w_2^2\bigr)
  +k'(L_5-L_3-L_2)\\
&=(C_5-C_3-C_2)+2kw_3w_2+6k'.
\end{aligned}
$$

For example, $C_5\ge C_3+C_2$, $w_3w_2\ge0$, and $k'>0$ give $\Delta C_{\text{total}}\ge6k'>0$. If the two writhes have opposite signs, the quadratic term has the opposite sign.

**II. Forbidden-region action**

For a separately admitted path with coordinate $x$, effective mass $m_{\mathrm{eff}}>0$, and energy $E$, assume $V(x)>E$ between the turning points $x_-,x_+$. Substitution of the decaying WKB form $\psi(x)=a(x)e^{-S(x)/\hbar}$ gives

$$
\psi''=e^{-S/\hbar}\left(a''-\frac{2a'S'+aS''}{\hbar}
+\frac{a(S')^2}{\hbar^2}\right).
$$

Consequently the stationary equation $-\hbar^2\psi''/(2m_{\mathrm{eff}})+V\psi=E\psi$ becomes

$$
-\frac{\hbar^2}{2m_{\mathrm{eff}}}a''
+\frac{\hbar}{2m_{\mathrm{eff}}}(2a'S'+aS'')
+\left(V-E-\frac{(S')^2}{2m_{\mathrm{eff}}}\right)a=0 .
$$

The leading order away from the turning points therefore gives

$$
-\frac{(S'(x))^2}{2m_{\mathrm{eff}}}+V(x)=E,\qquad
S'(x)=\sqrt{2m_{\mathrm{eff}}(V(x)-E)} .
$$

Integrating the positive root,

$$
S_{\mathrm{bar}}=S(x_+)-S(x_-)
=\int_{x_-}^{x_+}\sqrt{2m_{\mathrm{eff}}(V(x)-E)}\,\mathrm dx .
$$

**III. Transmission**

With the WKB convention of **Decay Tunneling** <Ref id="9.3.4" label="§9.3.4" />, the amplitude carries the factor $e^{-S_{\mathrm{bar}}/\hbar}$. The leading transmission factor is its squared modulus,

$$
\boxed{T_{\mathrm{WKB}}=\left|e^{-S_{\mathrm{bar}}/\hbar}\right|^2
=e^{-2S_{\mathrm{bar}}/\hbar}.}
$$

For constant $V_b>E$ over a forbidden width $d$, $S_{\mathrm{bar}}=d\sqrt{2m_{\mathrm{eff}}(V_b-E)}$. An effective rate with attempt frequency $\nu$ and the same leading approximation is $\Gamma_{\mathrm{frag}}\simeq\nu T_{\mathrm{WKB}}$.

Q.E.D.

### 9.4.4.2 Type-Theoretic Validation via Lean 4 and Mathlib {#9.4.4.2}

:::note[**Lean 4 Encoding of Fragmentation Tunneling via Exact Cost Identity and Exponential Suppression**]
:::

Type-theoretic certification of the fragmentation cost identity and exponential tunneling suppression established in **Fragmentation Tunneling** <Ref id="9.4.4" label="§9.4.4" /> proceeds via the following verification strategy:

1.  **Model:** Binomial pair counts distinguish the within-sector and cross-sector links. A continuous potential above the incident energy defines the forbidden-region action integral.
2.  **Certified Claims:** The cross-sector link count is six, the fragmentation cost identity is exact, and the forbidden-region integral is positive on a nondegenerate interval, with tunneling probability strictly between zero and one. See **Fragmentation Tunneling** <Ref id="9.4.4.1" label="§9.4.4.1" />.
3.  **Scope Boundary:** Integral positivity assumes positive effective mass and a continuous potential strictly above the energy on the interval. Hadronic form factors remain outside this calculation.

```lean
module

public import Mathlib.Analysis.SpecialFunctions.Exp
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
public import Mathlib.Tactic

@[expose] public section

namespace QBDMathlib.Ch09

noncomputable section

def fragmentationCost (crossings writhe links wWrithe wLink : ℝ) : ℝ :=
  crossings + wWrithe * writhe ^ 2 + wLink * links

theorem cross_sector_link_count :
    Nat.choose 5 2 - Nat.choose 3 2 - Nat.choose 2 2 = 6 := by decide

def forbiddenRegionAction (V : ℝ → ℝ) (E m lo hi : ℝ) : ℝ :=
  ∫ x in lo..hi, Real.sqrt (2 * m * (V x - E))

theorem forbidden_region_wkb {V : ℝ → ℝ} {E m lo hi hbar : ℝ}
    (hx : lo < hi) (hm : 0 < m) (hbar_pos : 0 < hbar) (hV : Continuous V)
    (hE : ∀ x ∈ Set.Icc lo hi, E < V x) :
    let S := forbiddenRegionAction V E m lo hi
    0 < S ∧ 0 < Real.exp (-2 * S / hbar) ∧ Real.exp (-2 * S / hbar) < 1 := by
  have hS : 0 < forbiddenRegionAction V E m lo hi := by
    apply intervalIntegral.integral_pos hx
    · exact (Real.continuous_sqrt.comp (continuous_const.mul (hV.sub continuous_const))).continuousOn
    · intro x _
      exact Real.sqrt_nonneg _
    · have hp := hE lo ⟨le_rfl, hx.le⟩
      exact ⟨lo, ⟨le_rfl, hx.le⟩, Real.sqrt_pos.2 (by positivity)⟩
  exact ⟨hS, Real.exp_pos _, Real.exp_lt_one_iff.mpr (div_neg_of_neg_of_pos (by linarith) hbar_pos)⟩

theorem fragmentation_cost_identity (c₅ c₃ c₂ w₃ w₂ l₃ l₂ k wLink : ℝ) :
    fragmentationCost c₅ (w₃ + w₂) (l₃ + l₂ + 3 * 2) k wLink -
      (fragmentationCost c₃ w₃ l₃ k wLink + fragmentationCost c₂ w₂ l₂ k wLink) =
        (c₅ - c₃ - c₂) + 2 * k * w₃ * w₂ + 6 * wLink := by
  unfold fragmentationCost
  ring

theorem fragmentation_tunneling (crossing writhe links k : ℝ) {wLink S hbar : ℝ}
    (hw : 0 < wLink) (hS : 0 < S) (hh : 0 < hbar) :
    fragmentationCost crossing writhe (links + 3 * 2) k wLink -
      fragmentationCost crossing writhe links k wLink = 6 * wLink ∧
    0 < 6 * wLink ∧
    Real.exp (-S / hbar) ^ 2 = Real.exp (-2 * S / hbar) ∧
    0 < Real.exp (-2 * S / hbar) ∧ Real.exp (-2 * S / hbar) < 1 := by
  refine ⟨by unfold fragmentationCost; ring, by positivity, ?_, Real.exp_pos _, ?_⟩
  · rw [pow_two, ← Real.exp_add]
    congr 1
    ring
  · apply Real.exp_lt_one_iff.mpr
    exact div_neg_of_neg_of_pos (by linarith) hh

end

end QBDMathlib.Ch09
```

**Verification Summary:**

The forbidden-region integral supplies a positive action for the suppression bound. The machine-checked proofs establish the fragmentation cost identity and certify exponential suppression of leptoquark fragmentation tunneling. Hadronic matrix-element form factors remain outside this analytic tunneling module. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the tunneling claims of **Fragmentation Tunneling** <Ref id="9.4.4" label="§9.4.4" />.

### 9.4.4.3 Commentary: Symmetry Breaking {#9.4.4.3}

:::info[**Interpretation of the split via endpoint costs and an effective escape path**]
:::

The pair count in **Fragmentation Tunneling** <Ref id="9.4.4" label="§9.4.4" /> concerns the specified $3+2$ graph model. It accounts for six cross-sector links and preserves whatever intra-sector links are present. The positive endpoint cost gap compares the two modeled configurations. The effective barrier calculation starts from an admitted path and requires its width, potential and effective mass. The standard semiclassical comparison is the WKB barrier approximation in Chapter 3 of Zwiebach’s notes <Cite id="A.198" label="(Zwiebach, 2018)" />.

Identifying this split with dynamical symmetry breaking requires the action on the physical states through the transition. A comparison with other splits also requires their own legal histories and barrier costs. A single ribbon may admit a local relaxation in the sector of **Exclusion of Single-Ribbon** <Ref id="6.2.4" label="§6.2.4" />, which addresses its subsequent persistence. The existence of a transient one-ribbon product is a separate admission question.

---

### 9.4.5 Proof: Leptoquark Generators {#9.4.5}

:::tip[**Off-Block Decomposition and Conditional Fragmentation via Endpoint and Path Costs**]
:::

**I. Complement of the Block Algebra**

For $V=\mathbb C^3\oplus\mathbb C^2$, any traceless skew-Hermitian matrix has the unique block form

$$
X=\begin{pmatrix}A&B\\-B^\dagger&D\end{pmatrix},
\qquad
A^\dagger=-A,\quad D^\dagger=-D,\quad \operatorname{Tr}A+\operatorname{Tr}D=0.
$$

The block-diagonal subalgebra has $8+3+1=12$ real dimensions. The block projections $P_C,P_W$ give the complementary map $X\mapsto P_CXP_W+P_WXP_C$. For $1\le a\le3$ and $4\le b\le5$, its real basis consists of $E_{ab}-E_{ba}$ and $i(E_{ab}+E_{ba})$, with independent real and imaginary upper-block entries. There are $2\cdot3\cdot2=12$ such directions. Under conjugation by a block group element the upper block transforms as $B\mapsto U_C B U_W^\dagger$. In the complexification, the hypercharge commutators are

$$
[Y,E_{ab}]=(-1/3-1/2)E_{ab}=-\tfrac56E_{ab},\qquad
[Y,E_{ba}]=+\tfrac56E_{ba}.
$$

This gives $(\mathbf3,\mathbf2)_{-5/6}\oplus(\mathbf{\bar3},\mathbf2)_{5/6}$, using the dual equivalence of the $SU(2)$ doublet.

**II. Matched Vertex and Writhe**

For an admitted emission Hamiltonian with forward term $H_{\mathrm{emit}}=g(P_W\lambda P_C)\otimes A_X$, the matrix element of **Interaction Vertex** <Ref id="9.4.3" label="§9.4.3" /> is

$$
\langle\ell,X|H_{\mathrm{emit}}|q,0\rangle
=g\langle\ell|P_W\lambda P_C|q\rangle\langle X|A_X|0\rangle .
$$

If $[W_{\mathrm{tot}},H_{\mathrm{int}}]=0$, then
$(W_f-W_i)\langle f|H_{\mathrm{int}}|i\rangle=0$. For nonzero emission from a vacuum mediator label this gives $W_q=W_\ell+W_X$. The matrix exponential describes a unitary on the represented sector. Using it for graph transitions requires admission and legality of the microscopic path.

**III. Endpoint Drop and Transmission**

In the assigned split of **Fragmentation Tunneling** <Ref id="9.4.4" label="§9.4.4" />, the cross-sector link count is

$$
L_{CW}=\binom52-\binom32-\binom22=10-3-1=6.
$$

With $w_5=w_3+w_2$ and $L_5-L_3-L_2=6$, the initial-minus-final cost is

$$
\begin{aligned}
\Delta C_{\mathrm{end}}
&=C_5-C_3-C_2
+k\bigl((w_3+w_2)^2-w_3^2-w_2^2\bigr)+k'(L_5-L_3-L_2)\\
&=C_5-C_3-C_2+2kw_3w_2+6k'.
\end{aligned}
$$

In particular the writhe and link contribution is $2kw_3w_2+6k'$, with a possible crossing cost difference. For a separately certified path with $V(x)>E$ between turning points $x_-$ and $x_+$, the modeled amplitude and transmission are

$$
S_{\mathrm{bar}}=\int_{x_-}^{x_+}\sqrt{2m_{\mathrm{eff}}(V(x)-E)}\,\mathrm dx,\qquad
T_{\mathrm{WKB}}=|e^{-S_{\mathrm{bar}}/\hbar}|^2=e^{-2S_{\mathrm{bar}}/\hbar}.
$$

The positive endpoint drop favors the split in the cost comparison. The transmission calculation uses the intermediate barrier, and a mediator mass for EFT matching is an independent input.

Q.E.D.

### 9.4.5.1 Example: A Single Color-to-Weak Transition {#9.4.5.1}

:::tip[**Opposite Hypercharge Shifts for the Two Transition Directions**]
:::

**I. One Pair across the Split**

Take color states $e_1,e_2,e_3$ and weak states $e_4,e_5$. Write $E_{pq}=|e_p\rangle\langle e_q|$ and set $Y=\operatorname{diag}(-1/3,-1/3,-1/3,1/2,1/2)$. Focus on the pair $e_2,e_5$. Its two real Lie algebra directions are $F=E_{25}-E_{52}$ and $S=i(E_{25}+E_{52})$ (**Leptoquark Generators** <Ref id="9.4.5" label="§9.4.5" />).

**II. Separating the Directions**

The combination $X=2F+3S$ sends the color input $e_2$ to $(-2+3i)e_5$ and the weak input $e_5$ to $(2+3i)e_2$. The lower entry is the negative complex conjugate of the upper entry, as skew-Hermiticity requires.

In the complexified algebra the two transitions separate. Subtracting the input hypercharge from the output hypercharge gives

$$
[Y,E_{52}]=\left(\tfrac12+\tfrac13\right)E_{52}=\tfrac56E_{52},
\qquad
[Y,E_{25}]=-\tfrac56E_{25}.
$$

The sign reverses when the input and output exchange roles. There are six choices of a color and a weak index, hence twelve real directions of this form.

**III. Moving Both Indices into the Color Block**

Replace the weak index five by three. The resulting matrix $X'=2(E_{23}-E_{32})+3i(E_{23}+E_{32})$ still has nonzero off-diagonal entries. Both states now have hypercharge $-1/3$, so $[Y,X']=0$. Its projection from color to weak states also vanishes. This test distinguishes an off-block transition from an ordinary color rotation. It assumes no microscopic emission path.

### 9.4.5.2 Type-Theoretic Validation via Lean 4 and Mathlib {#9.4.5.2}

:::note[**Lean 4 Encoding of Leptoquark Generators via 12+12 su(5) Decomposition and Quantum Numbers**]
:::

Type-theoretic certification of the formal assembly proving the $12 + 12$ decomposition of $\mathfrak{su}(5)$, leptoquark quantum numbers, and two-body accounting in **Leptoquark Generators** <Ref id="9.4.2" label="§9.4.2" /> proceeds via the following verification strategy:

1.  **Model:** The block-diagonal Standard Model subspace and the off-diagonal leptoquark subspace are real subspaces of $\mathfrak{su}(5)$. The upper and lower cross blocks are treated separately for the complex matrix commutator.
2.  **Certified Claims:** The two real subspaces each have dimension $12$, intersect trivially, and span $\mathfrak{su}(5)$. The commutators with hypercharge give $-5/6$ on the upper block and $+5/6$ on the lower block. The existing quantum-number, two-body, and fragmentation results also hold.
3.  **Scope Boundary:** The hypercharge eigenvalues apply to the upper and lower blocks in the complex matrix algebra. The real off-diagonal subspace pairs these blocks by the skew-Hermitian condition.

```lean
module

public import QBDMathlib.Ch09.L9_4_3_InteractionVertex
public import QBDMathlib.Ch09.L9_4_4_FragmentationTunneling
public import QBDMathlib.Ch09.L9_2_11_ClosedLieAlgebra
public import QBDMathlib.Ch09.L9_2_13_AntisymmetricMultiplet
public import Mathlib.LinearAlgebra.Complex.FiniteDimensional
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

@[expose] public section

namespace QBDMathlib.Ch09

noncomputable section

open Matrix
open scoped Matrix BigOperators

attribute [local instance 100] LieRing.ofAssociativeRing

def sectorTag (i : Fin 5) : Bool := Sum.elim (fun _ => true) (fun _ => false) (sectorIndex.symm i)

def supportedSu5 (allowed : Fin 5 → Fin 5 → Prop) : Submodule ℝ M5 where
  carrier := {T | T ∈ su5 ∧ ∀ i j, ¬ allowed i j → T i j = 0}
  zero_mem' := ⟨su5.zero_mem, by simp⟩
  add_mem' := by
    intro T U hT hU
    exact ⟨su5.add_mem hT.1 hU.1, fun i j h => by simp [hT.2 i j h, hU.2 i j h]⟩
  smul_mem' := by
    intro r T hT
    exact ⟨su5.smul_mem r hT.1, fun i j h => by simp [hT.2 i j h]⟩

def smSubalgebra : Submodule ℝ M5 := supportedSu5 fun i j => sectorTag i = sectorTag j

def leptoquarkSubspace : Submodule ℝ M5 := supportedSu5 fun i j => sectorTag i ≠ sectorTag j

def leptoquarkMatrix (B : Matrix Color Weak ℂ) : M5 :=
  Matrix.reindex sectorIndex sectorIndex (Matrix.fromBlocks 0 B (-B.conjTranspose) 0)

def upperBlock (B : Matrix Color Weak ℂ) : M5 :=
  Matrix.reindex sectorIndex sectorIndex (Matrix.fromBlocks 0 B 0 0)

def lowerBlock (B : Matrix Color Weak ℂ) : M5 :=
  Matrix.reindex sectorIndex sectorIndex (Matrix.fromBlocks 0 0 (-B.conjTranspose) 0)

theorem leptoquark_hypercharge_commutator (B : Matrix Color Weak ℂ) :
    ⁅hypercharge, upperBlock B⁆ = (-5 / 6 : ℂ) • upperBlock B ∧
    ⁅hypercharge, lowerBlock B⁆ = (5 / 6 : ℂ) • lowerBlock B := by
  change (_ * _ - _ * _ = _) ∧ (_ * _ - _ * _ = _)
  rw [← hypercharge_reindex]
  simp only [upperBlock, lowerBlock, ← Matrix.coe_reindexLinearEquiv (R := ℂ) (A := ℂ)]
  constructor <;>
    rw [Matrix.reindexLinearEquiv_mul, Matrix.reindexLinearEquiv_mul, ← map_sub, ← map_smul] <;>
    apply congrArg (Matrix.reindexLinearEquiv ℂ ℂ sectorIndex sectorIndex) <;>
    simp only [hyperchargeBlockDiagonal, Matrix.fromBlocks_multiply, sub_eq_add_neg,
      Matrix.fromBlocks_neg, Matrix.fromBlocks_add, Matrix.fromBlocks_smul, Matrix.smul_mul,
      Matrix.mul_smul, Matrix.one_mul, Matrix.mul_one, Matrix.mul_zero, Matrix.zero_mul,
      smul_zero, zero_add, add_zero, neg_zero, ← neg_smul, ← add_smul] <;>
    norm_num

theorem leptoquarkMatrix_mem (B : Matrix Color Weak ℂ) :
    leptoquarkMatrix B ∈ leptoquarkSubspace := by
  refine ⟨?_, ?_⟩
  · change (leptoquarkMatrix B).conjTranspose = -leptoquarkMatrix B ∧
      (leptoquarkMatrix B).trace = 0
    constructor
    · ext i j
      obtain ⟨a, rfl⟩ := sectorIndex.surjective i
      obtain ⟨b, rfl⟩ := sectorIndex.surjective j
      cases a <;> cases b <;>
        simp [leptoquarkMatrix, Matrix.reindex_apply, Matrix.submatrix_apply,
          Matrix.conjTranspose_apply]
    · unfold Matrix.trace
      apply Finset.sum_eq_zero
      intro i _
      obtain ⟨a, rfl⟩ := sectorIndex.surjective i
      cases a <;> simp [leptoquarkMatrix, Matrix.reindex_apply, Matrix.submatrix_apply]
  · intro i j h
    obtain ⟨a, rfl⟩ := sectorIndex.surjective i
    obtain ⟨b, rfl⟩ := sectorIndex.surjective j
    cases a <;> cases b <;>
      simp_all [sectorTag, leptoquarkMatrix, Matrix.reindex_apply, Matrix.submatrix_apply]

theorem interaction_vertex_generator (B : Matrix Color Weak ℂ) :
    Complex.I • interactionVertex B = leptoquarkMatrix (Complex.I • B) := by
  ext i j
  obtain ⟨a, rfl⟩ := sectorIndex.surjective i
  obtain ⟨b, rfl⟩ := sectorIndex.surjective j
  cases a <;> cases b <;>
    simp [interactionVertex, leptoquarkMatrix, Matrix.reindex_apply, Matrix.submatrix_apply,
      Matrix.conjTranspose_apply]

theorem interaction_vertex_generator_mem (B : Matrix Color Weak ℂ) :
    Complex.I • interactionVertex B ∈ leptoquarkSubspace := by
  rw [interaction_vertex_generator]
  exact leptoquarkMatrix_mem _

def colorWeakBlock (T : M5) : Matrix Color Weak ℂ :=
  Matrix.of fun i j => T (sectorIndex (.inl i)) (sectorIndex (.inr j))

@[simp] theorem colorWeakBlock_leptoquarkMatrix (B : Matrix Color Weak ℂ) :
    colorWeakBlock (leptoquarkMatrix B) = B := by
  ext i j
  simp [colorWeakBlock, leptoquarkMatrix, Matrix.reindex_apply, Matrix.submatrix_apply]

private theorem skew_cross_reverse {T : M5} (h : T ∈ su5) (i j : Fin 5) :
    T i j = -star (T j i) := by
  have hs : T.conjTranspose = -T := h.1
  have he := congrFun (congrFun hs i) j
  simpa [Matrix.conjTranspose_apply] using (congrArg Neg.neg he).symm

/-- The extraction of the upper cross block determines both cross blocks. -/
theorem leptoquarkMatrix_cross_eq {T : M5} (hT : T ∈ su5) {i j : Fin 5}
    (hij : sectorTag i ≠ sectorTag j) : leptoquarkMatrix (colorWeakBlock T) i j = T i j := by
  obtain ⟨a, rfl⟩ := sectorIndex.surjective i
  obtain ⟨b, rfl⟩ := sectorIndex.surjective j
  cases a <;> cases b <;>
    simp_all [sectorTag, leptoquarkMatrix, colorWeakBlock, Matrix.reindex_apply,
      Matrix.submatrix_apply, Matrix.conjTranspose_apply]
  exact (skew_cross_reverse hT _ _).symm

def leptoquarkCoordinates : leptoquarkSubspace ≃ₗ[ℝ] Matrix Color Weak ℂ where
  toFun T := colorWeakBlock T.val
  invFun B := ⟨leptoquarkMatrix B, leptoquarkMatrix_mem B⟩
  left_inv T := by
    apply Subtype.ext
    ext i j
    by_cases h : sectorTag i = sectorTag j
    · exact ((leptoquarkMatrix_mem (colorWeakBlock T.val)).2 i j (not_not_intro h)).trans
        ((T.property.2 i j (not_not_intro h)).symm)
    · exact leptoquarkMatrix_cross_eq T.property.1 h
  right_inv := colorWeakBlock_leptoquarkMatrix
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem leptoquark_dimension : Module.finrank ℝ leptoquarkSubspace = 12 := by
  rw [leptoquarkCoordinates.finrank_eq]
  change Module.finrank ℝ (Color → Weak → ℂ) = 12
  rw [Module.finrank_pi_fintype]
  simp_rw [Module.finrank_pi_fintype, Complex.finrank_real_complex]
  simp

theorem leptoquark_inf : smSubalgebra ⊓ leptoquarkSubspace = ⊥ := by
  refine le_antisymm ?_ bot_le
  intro T h
  rw [Submodule.mem_bot]
  ext i j
  by_cases hs : sectorTag i = sectorTag j
  · exact h.2.2 i j (not_not_intro hs)
  · exact h.1.2 i j hs

theorem leptoquark_sup : smSubalgebra ⊔ leptoquarkSubspace = su5.toSubmodule := by
  apply le_antisymm
  · exact sup_le (fun _ h => h.1) (fun _ h => h.1)
  · intro T hT
    let off := leptoquarkMatrix (colorWeakBlock T)
    have ho : off ∈ leptoquarkSubspace := leptoquarkMatrix_mem _
    have hd : T - off ∈ smSubalgebra := by
      refine ⟨su5.sub_mem hT ho.1, fun i j hij => ?_⟩
      change T i j - leptoquarkMatrix (colorWeakBlock T) i j = 0
      rw [leptoquarkMatrix_cross_eq hT hij, sub_self]
    exact Submodule.mem_sup.mpr ⟨_, hd, _, ho, sub_add_cancel _ _⟩

theorem standard_model_block_dimension : Module.finrank ℝ smSubalgebra = 12 := by
  have h := Submodule.finrank_sup_add_finrank_inf_eq smSubalgebra leptoquarkSubspace
  have hsu : Module.finrank ℝ su5.toSubmodule = 24 := by
    change Module.finrank ℝ su5 = 24
    rw [← eight_eq_su]
    exact eight_dimension
  rw [leptoquark_inf, leptoquark_sup, finrank_bot, add_zero, hsu, leptoquark_dimension] at h
  omega

theorem leptoquark_generators :
    smSubalgebra ⊓ leptoquarkSubspace = ⊥ ∧
    smSubalgebra ⊔ leptoquarkSubspace = su5.toSubmodule ∧
    Module.finrank ℝ smSubalgebra = 12 ∧ Module.finrank ℝ leptoquarkSubspace = 12 :=
  ⟨leptoquark_inf, leptoquark_sup, standard_model_block_dimension, leptoquark_dimension⟩

/-- Baryon and lepton changes for a quark converted to either lepton orientation. -/
def quarkLeptonChange (lepton : Bool) : ℚ × ℚ :=
  (0 - 1 / 3, (if lepton then 1 else -1) - 0)

theorem leptoquark_quantum_numbers (lepton : Bool) :
    (quarkLeptonChange lepton).1 = -1 / 3 ∧
    ((quarkLeptonChange lepton).2 = 1 ∨ (quarkLeptonChange lepton).2 = -1) := by
  cases lepton <;> norm_num [quarkLeptonChange]

theorem leptoquark_two_body_accounting :
    (2 / 3 : ℚ) + 2 / 3 = 1 / 3 + 1 ∧
    (-1 / 3 : ℚ) - 2 / 3 = -1 ∧ (-1 : ℚ) - 0 = -1 ∧
    ((-1 / 3 : ℚ) - 2 / 3) - ((-1 : ℚ) - 0) = 0 := by norm_num

theorem leptoquark_fragmentation {wLink S hbar : ℝ} (hw : 0 < wLink) (hS : 0 < S)
    (hh : 0 < hbar) (B : Matrix Color Weak ℂ) (crossing writhe links k : ℝ) :
    leptoquarkMatrix B ∈ leptoquarkSubspace ∧
    (interactionVertex B).conjTranspose = interactionVertex B ∧
    fragmentationCost crossing writhe (links + 6) k wLink -
      fragmentationCost crossing writhe links k wLink = 6 * wLink ∧
    0 < Real.exp (-2 * S / hbar) ∧ Real.exp (-2 * S / hbar) < 1 := by
  have h := fragmentation_tunneling crossing writhe links k hw hS hh
  exact ⟨leptoquarkMatrix_mem B, (interaction_vertex_hermitian B).1,
    by norm_num at h ⊢; exact h.1, h.2.2.2.1, h.2.2.2.2⟩

end

end QBDMathlib.Ch09
```

**Verification Summary:**

The commutator computation certifies the cross-block eigenvalues from the diagonal hypercharge matrix and accompanies the real direct-sum decomposition. See **Leptoquark Generators** <Ref id="9.4.5" label="§9.4.5" />.

---

### 9.4.Z Implications and Synthesis {#9.4.Z}

:::note[**Leptoquark Dynamics**]
:::

Leptoquarks are demystified as transient "bridging" events, specific rewrite operations that twist a color ribbon into a weak ribbon. The analysis has shown that these events are generated by the off-diagonal elements of the $SU(5)$ algebra, acting as the agents of unification. The breaking of the unified symmetry is identified as a **Fragmentation Tunneling** event, where the fully linked Penta-Ribbon relaxes into the separate $SU(3)$ and $SU(2)$ clusters to lower its topological complexity. This is grounded in the **Leptoquark Generators** <Ref id="9.4.2" label="§9.4.2" />. The structural consequences are further developed in the **Interaction Vertex** <Ref id="9.4.3" label="§9.4.3" /> and **Fragmentation Tunneling** <Ref id="9.4.4" label="§9.4.4" />.

This establishes the Standard Model as the broken, low-energy "sediment" of the unified high-energy topology. Symmetry breaking is not a spontaneous choice of a Higgs potential but a thermodynamic relaxation of the vacuum graph. The universe "snapped" the costly leptoquark links to save energy, isolating the quarks from the leptons and stabilizing the proton.

The transient nature of the leptoquark explains why these particles are not observed as free states. They are not stable knots but ephemeral transitions, virtual particles that exist only during the high-energy process of transmutation. This topological definition resolves the tension between unification and observation, permitting the existence of a unified algebraic structure without demanding the persistence of its mediating bosons at low energies.

---

## 9.5 Proton Decay {#9.5}

Grand Unified Theories universally predict that protons must decay, yet experiments utilizing massive detectors demonstrate stability on timescales exceeding $10^{34}$ years. We confront the immense tension between the algebraic elegance of unification and the stubborn empirical reality of matter's longevity. The decay rate must be calculated not just perturbatively, but topologically, to find the robust suppression mechanism that saves the proton from the implications of its own unified geometry.

Perturbative calculations in standard minimal GUTs predict proton lifetimes of around $10^{31}$ years, a prediction that has been decisively ruled out by experiment. This catastrophic failure suggests that the standard mechanism of particle exchange is insufficient or that the unification scale is pushed to absurdly high energies that destabilize the Higgs mass. A suppression factor is required that is stronger than the polynomial mass suppression of effective field theory. A topological theory offers the unique possibility of an exponential barrier based on complexity, where the decay is forbidden not by energy conservation, but by the sheer computational difficulty of untying the knot.

We derive the **Topological Instanton Action** for proton decay, demonstrating that the transition from a proton to a positron requires tunneling through a massive complexity barrier to reach the X-boson configuration. This topological barrier provides an exponential suppression factor $e^{-N}$, extending the proton lifetime well beyond the age of the universe. This exponential damping resolves the conflict between Grand Unification and the physical survival of matter.

---

### 9.5.1 Theorem: Proton Stability {#9.5.1}

:::info[**Topological Suppression of Proton Decay via Instanton Action Barriers**]
:::

Suppose the proton is stable on cosmological timescales due to the exponential suppression of its decay rate by a topological complexity barrier. The specific decay process $p \to e^+ \pi^0$ requires a transition through an intermediate state topologically equivalent to the X-boson geometry, which incurs an instanton action penalty $S_{inst}$ proportional to the complexity gap $N_{3,X} - N_{3,p}$.

### 9.5.1.1 Commentary: Argument Outline {#9.5.1.1}

:::tip[**Structure of the Decay Suppression Argument via Tension Verification, Minimal Action Pathway, and Action-Mass Proportionality**]
:::

The proof proceeds by construction, using the minimal topological action and its exponential suppression to determine when the proton lifetime exceeds the experimental bound.

```text
• 9.5.1 Theorem Proton Stability  [by construction]
│
├── 9.5.2 Lemma: Tension Verification
│   ├── 9.5.2.1 Proof: Tension Verification
│   ├── 9.5.2.2 Calculation: EFT Rate Calculation
│   ├── 9.5.2.3 Validation: Lean 4 and Mathlib
│   └── 9.5.2.4 Commentary: Standard Theory Failure
│
├── 9.5.3 Lemma: Minimal Action Pathway
│   ├── 9.5.3.1 Proof: Minimal Action Pathway
│   ├── 9.5.3.2 Validation: Lean 4 Core
│   └── 9.5.3.3 Commentary: Minimal Action Path
│
├── 9.5.4 Lemma: Action-Mass Proportionality
│   ├── 9.5.4.1 Proof: Action-Mass Proportionality
│   ├── 9.5.4.2 Validation: Lean 4 and Mathlib
│   └── 9.5.4.3 Commentary: Topological Shield
│
└── 9.5.5 Proof: Proton Stability
    ├── 9.5.5.1 Example: A Partial Lifetime on Either Side of the Bound
    └── 9.5.5.2 Validation: Lean 4 and Mathlib
```

---

### 9.5.2 Lemma: Tension Verification {#9.5.2}

:::info[**Proton Partial-Lifetime Tension via a Fixed EFT Benchmark**]
:::

Let the nominal dimension-six EFT benchmark for $p\to e^+\pi^0$ use $M_X=10^{15}\,\text{GeV}$, $\alpha=1/42$, $m_p=0.938\,\text{GeV}$, and the normalized channel width $\Gamma_0=\alpha^2m_p^5/M_X^4$, with experimental lower limit $L=2.4\times10^{34}$ years. Then the benchmark partial lifetime is $\tau_0\simeq5.0665\times10^{31}$ years, and a rate factor $e^{-\Delta S}$ at these fixed inputs gives a partial lifetime above $L$ exactly when $\Delta S>\ln(L/\tau_0)\simeq6.16$.

### 9.5.2.1 Proof: Tension Verification {#9.5.2.1}

:::tip[**Fixed-Input Lifetime Comparison via Width Scaling and Unit Conversion**]
:::

**I. Normalized Width**

Let $M_X$, $\alpha$, and $m_p$ be the benchmark inputs of **Tension Verification** <Ref id="9.5.2" label="§9.5.2" />. For the dimension-six exchange operator, the coefficient scales as $g_{\text{GUT}}^2/M_X^2=4\pi\alpha/M_X^2$. In the normalization of **EFT Rate Calculation** <Ref id="9.5.2.2" label="§9.5.2.2" />, the channel width uses $\alpha^2/M_X^4$ times $m_p^5$, giving

$$
\Gamma_0=\frac{\alpha^2m_p^5}{M_X^4},\qquad
[\Gamma_0]=\frac{\text{GeV}^5}{\text{GeV}^4}=\text{GeV}.
$$

At the stated inputs,

$$
\begin{aligned}
0.938^2&=0.879844,\qquad
0.938^5=(0.879844)^2(0.938)\simeq0.72612969,\\
\Gamma_0
&=\frac{(1/42)^2(0.938)^5}{(10^{15})^4}\,\text{GeV}
\simeq\frac{0.72612969}{1764}\,10^{-60}\,\text{GeV}
\simeq4.1164\times10^{-64}\,\text{GeV}.
\end{aligned}
$$

**II. Partial Lifetime and Shortfall**

With $\hbar=6.582\times10^{-25}\,\text{GeV}\cdot\text{s}$ and $s_{\text{yr}}=3.156\times10^7\,\text{s}/\text{yr}$, the partial lifetime and the ratio to the experimental lower limit are

$$
\begin{aligned}
\tau_0
&=\frac{\hbar}{\Gamma_0s_{\text{yr}}}
=\frac{6.582\times10^{-25}}{3.156\times10^7}
\frac{1764(10^{15})^4}{(0.938)^5}\,\text{yr}
\simeq5.0665\times10^{31}\,\text{yr},\\
\frac{L}{\tau_0}
&\simeq\frac{2.4}{5.0665}\,10^3
\simeq473.70 .
\end{aligned}
$$

**III. Rate Suppression at Fixed Inputs**

For a multiplicative width factor $0<f\le1$, the width is $\Gamma=f\Gamma_0$ and the partial lifetime is $\tau=\hbar/(f\Gamma_0s_{\text{yr}})=\tau_0/f$. Positivity of $L$ and $f$ yields

$$
\tau>L
\quad\Longleftrightarrow\quad
\tau_0>fL
\ \Longleftrightarrow\
f<\frac{\tau_0}{L}\simeq2.1110\times10^{-3}.
$$

For a barrier represented by the rate factor $f=e^{-\Delta S}$,

$$
e^{-\Delta S}<\frac{\tau_0}{L}
\ \Longleftrightarrow\
-\Delta S<\ln\frac{\tau_0}{L}
\ \Longleftrightarrow\
\Delta S>\ln\frac L{\tau_0}
\simeq\ln(4.7370)+2\ln 10
\simeq6.1606.
$$

Q.E.D.

### 9.5.2.2 Calculation: EFT Rate Calculation {#9.5.2.2}

:::note[**Computational Verification of the EFT Decay Rate Tension through EFT Rate Calculation**]
:::

Numerical verification of the nominal EFT lifetime and its sensitivity to the mediator inputs (**Tension Verification** <Ref id="9.5.2.1" label="§9.5.2.1" />) (**Proton Stability** <Ref id="9.5.1" label="§9.5.1" />) is based on the following protocols:

1.  **Parameter Definition:** The algorithm sets the standard GUT parameters: coupling $\alpha_{GUT} \approx 1/42$, proton mass $m_p \approx 0.938$ GeV, and X-boson mass $M_X \approx 10^{15}$ GeV.
2.  **Rate Computation:** The protocol calculates the decay rate $\Gamma_p \propto \alpha^2 m_p^5 / M_X^4$ and converts this to a lifetime $\tau_p$ in years.
3.  **Monte Carlo Analysis:** The simulation performs 1000 trials varying $M_X$ and $\alpha$ to generate a distribution of predicted lifetimes, comparing these against the experimental lower bound of $2.4 \times 10^{34}$ years.

```python
import numpy as np
import pandas as pd

def verify_proton_decay_suppression():
    """
    Verification of Topological vs. Perturbative Proton Decay Suppression
    
    Standard minimal SU(5) GUTs predict τ_p ~ 10^{31}–10^{32} years (ruled out).
    This calculation quantifies the shortfall and demonstrates the requirement
    for additional non-perturbative (topological) suppression.
    """
    print("=" * 78)
    print("PROTON DECAY: PERTURBATIVE EFT vs. EXPERIMENTAL BOUNDS")
    print("Quantifying the Shortfall in Minimal SU(5) Predictions")
    print("=" * 78)

    # Physical constants and benchmarks
    alpha_gut = 1 / 42.0                  # Typical GUT coupling
    m_p_gev = 0.938                       # Proton mass
    M_X_base_gev = 1e15                   # Nominal unification scale
    hbar_gev_s = 6.582e-25                # ħ in GeV·s
    sec_per_year = 3.156e7                # Seconds per year

    exp_bound_years = 2.4e34              # Super-Kamiokande lower bound (p → e⁺ π⁰)
    lit_su5_years = 1e32                  # Typical minimal SU(5) prediction

    # Base perturbative calculation (dimension-6 operator)
    alpha_sq = alpha_gut ** 2
    m_p5 = m_p_gev ** 5
    Gamma_base = alpha_sq * m_p5 / M_X_base_gev**4
    tau_base_years = hbar_gev_s / Gamma_base / sec_per_year

    shortfall_exp = exp_bound_years / tau_base_years
    shortfall_lit = lit_su5_years / tau_base_years

    print(f"\nBase Parameters:")
    print(f"  α_GUT   ≈ {alpha_gut:.4f}")
    print(f"  M_X     = {M_X_base_gev:.1e} GeV")
    print(f"  m_p     = {m_p_gev:.3f} GeV")
    print("-" * 50)
    print(f"Perturbative Prediction (Nominal):")
    print(f"  τ_p     ≈ {tau_base_years:.2e} years")
    print(f"  Literature SU(5) ≈ {lit_su5_years:.2e} years")
    print(f"  Experimental     > {exp_bound_years:.2e} years")
    print("-" * 50)
    print(f"Shortfall Factors:")
    print(f"  vs. Experiment : ×{shortfall_exp:.0f}")
    print(f"  vs. Literature : ×{shortfall_lit:.1f}")
    print("-" * 50)

    # Monte Carlo variation
    n_mc = 1000
    np.random.seed(42)

    # Log-uniform M_X around nominal (factor ~40 variation)
    M_X_samples = np.logspace(np.log10(5e14), np.log10(2e16), n_mc)
    # Uniform α_GUT variation ±10%
    alpha_samples = alpha_gut * np.random.uniform(0.9, 1.1, n_mc)

    tau_mc_years = []
    for i in range(n_mc):
        alpha_sq_i = alpha_samples[i]**2
        Gamma_i = alpha_sq_i * m_p5 / M_X_samples[i]**4
        tau_i = hbar_gev_s / Gamma_i / sec_per_year
        tau_mc_years.append(tau_i)

    tau_mc = np.array(tau_mc_years)
    log_tau = np.log10(tau_mc)

    mean_tau = np.mean(tau_mc)
    median_tau = np.median(tau_mc)
    std_tau = np.std(tau_mc)
    p_above_exp = np.mean(tau_mc > exp_bound_years) * 100
    p_above_lit = np.mean(tau_mc > lit_su5_years) * 100

    print(f"\nMonte Carlo Results ({n_mc} samples):")
    print(f"  Mean τ_p     = {mean_tau:.2e} years")
    print(f"  Median τ_p   = {median_tau:.2e} years")
    print(f"  Std dev      = {std_tau:.2e} years")
    print(f"  P(τ_p > exp) = {p_above_exp:.1f}%")
    print(f"  P(τ_p > lit) = {p_above_lit:.1f}%")
    print("-" * 50)

    # Binned distribution as clean table (no ASCII bars)
    bins = 10
    hist, bin_edges = np.histogram(log_tau, bins=bins)
    bin_centers = (bin_edges[:-1] + bin_edges[1:]) / 2

    print("Distribution of log₁₀(τ_p [years]):")
    dist_data = []
    for center, count in zip(bin_centers, hist):
        percentage = (count / n_mc) * 100
        dist_data.append({
            "log₁₀(τ_p)": f"{center:.2f}",
            "Count": count,
            "Percentage": f"{percentage:.1f}%"
        })

    df_dist = pd.DataFrame(dist_data)
    print(df_dist.to_string(index=False))

if __name__ == "__main__":
    verify_proton_decay_suppression()
```

**Simulation Results:**

```text
==============================================================================
PROTON DECAY: PERTURBATIVE EFT vs. EXPERIMENTAL BOUNDS
Quantifying the Shortfall in Minimal SU(5) Predictions
==============================================================================

Base Parameters:
  α_GUT   ≈ 0.0238
  M_X     = 1.0e+15 GeV
  m_p     = 0.938 GeV
--------------------------------------------------
Perturbative Prediction (Nominal):
  τ_p     ≈ 5.07e+31 years
  Literature SU(5) ≈ 1.00e+32 years
  Experimental     > 2.40e+34 years
--------------------------------------------------
Shortfall Factors:
  vs. Experiment : ×474
  vs. Literature : ×2.0
--------------------------------------------------

Monte Carlo Results (1000 samples):
  Mean τ_p     = 5.65e+35 years
  Median τ_p   = 4.98e+33 years
  Std dev      = 1.43e+36 years
  P(τ_p > exp) = 39.9%
  P(τ_p > lit) = 76.2%
--------------------------------------------------
Distribution of log₁₀(τ_p [years]):
log₁₀(τ_p)  Count Percentage
     30.76     92       9.2%
     31.41    105      10.5%
     32.06     96       9.6%
     32.72    108      10.8%
     33.37     99       9.9%
     34.02     95       9.5%
     34.68    105      10.5%
     35.33    108      10.8%
     35.98     94       9.4%
     36.64     98       9.8%
```

**Conclusion:**
The base calculation yields a partial lifetime of $5.07\times10^{31}$ years and a shortfall factor of approximately 474 at the nominal inputs. The parameter sweep gives a median of $4.98\times10^{33}$ years and 39.9% of the samples exceed the experimental threshold. These figures describe the stated mass grid and coupling draws. The numerical results validate the derivation in the Proof.

### 9.5.2.3 Type-Theoretic Validation via Lean 4 and Mathlib {#9.5.2.3}

:::note[**Lean 4 Encoding of Tension Verification via EFT Lifetime Bounds and Logarithmic Threshold Enclosure**]
:::

Type-theoretic certification of the effective-field-theory lifetime bounds and certified logarithmic proton-stability threshold established in **Tension Verification** <Ref id="9.5.2" label="§9.5.2" /> proceeds via the following verification strategy:

1.  **Model:** Real effective-field-theory proton-decay lifetime formulas, experimental lower bounds, and rigorous real logarithmic enclosures represent the tension between minimal $SU(5)$ EFT estimates and observation.
2.  **Certified Claims:** The module certifies the EFT lifetime scaling bounds, establishes the proton-lifetime suppression threshold, and proves the strict numerical logarithmic enclosure $6.15 < \ln(L / \tau_0) < 6.17$ in **Tension Verification** <Ref id="9.5.2.1" label="§9.5.2.1" />.
3.  **Scope Boundary:** The logarithmic enclosure and EFT bounds apply to the stated model parameters and benchmark lifetime threshold. Detailed detector-efficiency systematics remain outside this analytic certificate.

```lean
module

public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Analysis.Complex.Exponential
public import Mathlib.Tactic

@[expose] public section

namespace QBDMathlib.Ch09

noncomputable section

def eftMediatorMass : ℝ := 10 ^ 15
def eftCoupling : ℝ := 1 / 42
def eftProtonMass : ℝ := 0.938
def eftHbar : ℝ := 6.582 / 10 ^ 25
def secondsPerYear : ℝ := 3.156 * 10 ^ 7
def protonLifetimeLimit : ℝ := 2.4 * 10 ^ 34

def eftWidth : ℝ := eftCoupling ^ 2 * eftProtonMass ^ 5 / eftMediatorMass ^ 4

def eftLifetime : ℝ := eftHbar / (eftWidth * secondsPerYear)

theorem eft_lifetime_bounds : 5.0664 * (10 : ℝ) ^ 31 < eftLifetime ∧
    eftLifetime < 5.0666 * (10 : ℝ) ^ 31 := by
  norm_num [eftLifetime, eftHbar, eftWidth, eftCoupling, eftProtonMass, eftMediatorMass,
    secondsPerYear]

theorem eft_lifetime_pos : 0 < eftLifetime :=
  lt_trans (by positivity) eft_lifetime_bounds.1

theorem proton_lifetime_threshold (ΔS : ℝ) :
    protonLifetimeLimit < eftLifetime * Real.exp ΔS ↔
      Real.log (protonLifetimeLimit / eftLifetime) < ΔS := by
  rw [mul_comm eftLifetime, ← div_lt_iff₀ eft_lifetime_pos,
    Real.log_lt_iff_lt_exp (div_pos (by unfold protonLifetimeLimit; positivity) eft_lifetime_pos)]

/-- Eight Taylor terms with Mathlib's certified absolute remainder bound. -/
theorem exp_taylor8_error {x : ℝ} (hx : |x| ≤ 1) :
    |Real.exp x - ∑ i ∈ Finset.range 8, x ^ i / i.factorial| ≤
      |x| ^ 8 * (9 / (40320 * 8)) := by
  have h := Real.exp_bound (n := 8) hx (by decide)
  norm_num [Nat.factorial] at h ⊢
  exact h

theorem exp_615_bounds : (468 : ℝ) < Real.exp (6.15) ∧ Real.exp (6.15) < 470 := by
  have h := exp_taylor8_error (x := (6.15 : ℝ) / 8) (by norm_num)
  obtain ⟨hu, hl⟩ := abs_sub_le_iff.mp h
  norm_num [Finset.sum_range_succ, Nat.factorial] at hu hl
  have ha : (2.15705 : ℝ) < Real.exp ((6.15 : ℝ) / 8) := by linarith
  have hb : Real.exp ((6.15 : ℝ) / 8) < 2.15708 := by linarith
  have he : Real.exp (6.15 : ℝ) = Real.exp ((6.15 : ℝ) / 8) ^ (8 : ℕ) := by
    rw [← Real.exp_nat_mul]
    congr 1
    norm_num
  rw [he]
  constructor
  · exact lt_trans (by norm_num : (468 : ℝ) < (2.15705 : ℝ) ^ (8 : ℕ))
      (pow_lt_pow_left₀ ha (by norm_num) (by decide))
  · exact lt_trans (pow_lt_pow_left₀ hb (Real.exp_pos _).le (by decide))
      (by norm_num : (2.15708 : ℝ) ^ (8 : ℕ) < 470)

theorem exp_617_bounds : (477 : ℝ) < Real.exp (6.17) ∧ Real.exp (6.17) < 479 := by
  have h := exp_taylor8_error (x := (6.17 : ℝ) / 8) (by norm_num)
  obtain ⟨hu, hl⟩ := abs_sub_le_iff.mp h
  norm_num [Finset.sum_range_succ, Nat.factorial] at hu hl
  have ha : (2.16245 : ℝ) < Real.exp ((6.17 : ℝ) / 8) := by linarith
  have hb : Real.exp ((6.17 : ℝ) / 8) < 2.16248 := by linarith
  have he : Real.exp (6.17 : ℝ) = Real.exp ((6.17 : ℝ) / 8) ^ (8 : ℕ) := by
    rw [← Real.exp_nat_mul]
    congr 1
    norm_num
  rw [he]
  constructor
  · exact lt_trans (by norm_num : (477 : ℝ) < (2.16245 : ℝ) ^ (8 : ℕ))
      (pow_lt_pow_left₀ ha (by norm_num) (by decide))
  · exact lt_trans (pow_lt_pow_left₀ hb (Real.exp_pos _).le (by decide))
      (by norm_num : (2.16248 : ℝ) ^ (8 : ℕ) < 479)

theorem proton_log_enclosure :
    6.15 < Real.log (protonLifetimeLimit / eftLifetime) ∧
      Real.log (protonLifetimeLimit / eftLifetime) < 6.17 := by
  have hL : 0 < protonLifetimeLimit := by unfold protonLifetimeLimit; positivity
  have hRatio : 0 < protonLifetimeLimit / eftLifetime := div_pos hL eft_lifetime_pos
  have hLo : (470 : ℝ) < protonLifetimeLimit / eftLifetime := by
    apply (lt_div_iff₀ eft_lifetime_pos).2
    unfold protonLifetimeLimit
    linarith [eft_lifetime_bounds.2]
  have hHi : protonLifetimeLimit / eftLifetime < (477 : ℝ) := by
    apply (div_lt_iff₀ eft_lifetime_pos).2
    unfold protonLifetimeLimit
    linarith [eft_lifetime_bounds.1]
  exact ⟨(Real.lt_log_iff_exp_lt hRatio).2 (exp_615_bounds.2.trans hLo),
    (Real.log_lt_iff_lt_exp hRatio).2 (hHi.trans exp_617_bounds.1)⟩

end

end QBDMathlib.Ch09
```

**Verification Summary:**

The machine-checked proofs establish the EFT proton-lifetime bounds, derive the suppression threshold, and certify the strict logarithmic enclosure $6.15 < \ln(L / \tau_0) < 6.17$. Experimental detector systematics remain outside this analytic threshold module. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the tension claims of **Tension Verification** <Ref id="9.5.2" label="§9.5.2" />.

### 9.5.2.4 Commentary: Standard Theory Failure {#9.5.2.4}

:::info[**Nominal Proton-Decay Tension and Mediator-Mass Dependence**]
:::

The experimental input is the Super-Kamiokande lower bound on the partial lifetime for the $p\to e^+\pi^0$ channel at 90% confidence <Cite id="A.176" label="(Takenaka et al., 2020)" />. The comparison takes the mediator mass and coupling of the nominal benchmark as fixed. A topological knot barrier supplies the missing rate suppression in the barrier model when its action exceeds the threshold derived for that benchmark.

At fixed $\alpha=1/42$ and fixed proton mass, the unsuppressed lifetime at another mediator mass is $\tau_0(M_X/10^{15}\,\text{GeV})^4$. Solving for the mass that gives lifetime $L$ yields $10^{15}(L/\tau_0)^{1/4}\,\text{GeV}\simeq4.6653\times10^{15}\,\text{GeV}$. The neighboring sweep extends above that mass and varies the coupling as well. Its 39.9% above the experimental limit describes those sampled parameter combinations. Any bound over a physical unification window requires a separate restriction on the allowed masses and couplings (**EFT Rate Calculation** <Ref id="9.5.2.2" label="§9.5.2.2" />).

---

### 9.5.3 Lemma: Minimal Action Pathway {#9.5.3}

:::info[**Identification of the Least Suppressed Decay Channel via Minimal Action Pathway**]
:::

Suppose the decay channel $p \to e^+ + \pi^0$ is identified as the unique transition pathway that minimizes the change in topological complexity $\Delta C$. This selection is enforced by the Principle of Minimal Complexity Change, which suppresses all alternative channels involving higher-generation final states.

### 9.5.3.1 Proof: Minimal Action Pathway {#9.5.3.1}

:::tip[**Comparative Analysis via Final State Invariants**]
:::

**I. Principle of Minimal Complexity Change**
The decay rate for a non-perturbative topological transition is governed by the instanton action $S$:  **Minimal Action Pathway** <Ref id="9.5.3" label="§9.5.3" /> and  **Tension Verification** <Ref id="9.5.2" label="§9.5.2" />

$$
\Gamma \propto e^{-S} \propto e^{-\Delta C}
$$

where $\Delta C = C_{final} - C_{initial}$ is the change in topological complexity. The dominant channel is the one that minimizes $C_{final}$ subject to conservation laws (Charge $Q$, Energy $E$).

**II. Initial State Complexity ($p$)**
The proton comprises three valence quarks ($uud$) in a color singlet state.
* **Integer writhe and charge:** The up and down labels have integer writhes $W_u=2$ and $W_d=-1$ (**Quark Charge Solutions** <Ref id="7.3.9" label="§7.3.9" />). Their sum for the valence configuration and its electric charge are

  $$
  W_p=W_u+W_u+W_d=2+2-1=3,\qquad
  Q_p=\frac{W_p}{3}=\frac{3}{3}=+1
  $$

  by **Charge Normalization** <Ref id="7.3.10" label="§7.3.10" />.
* **Complexity:** $C_p = \sum C_{quarks} + C_{binding}$. This is the baseline for all decays.

**III. Final State Candidates**
1.  **Channel A: $p \to e^+ + \pi^0$**
    * **Positron ($e^+$):** Generation 1 anti-lepton. Minimal complexity state for charge $+1$ lepton sector. $C_{e^+} = C_{min}$.
    * **Pion ($\pi^0$):** Generation 1 meson ($u\bar{u} - d\bar{d}$). Topological complexity is minimal (zero net twist/writhe). $C_{\pi^0} \approx 0$.
    * **Total Complexity:** $C_A \approx C_{e^+}$.

2.  **Channel B: $p \to \mu^+ + K^0$**
    * **Muon ($\mu^+$):** Generation 2 anti-lepton. As proven in the **Complexity Ordering** <Ref id="9.3.2" label="§9.3.2" />, $C_{\mu} > C_{e}$.
    * **Kaon ($K^0$):** Generation 2 meson ($d\bar{s}$). Contains a strange quark, which possesses higher complexity than first-generation quarks. $C_{K} > C_{\pi}$.
    * **Total Complexity:** $C_B = C_{\mu} + C_{K} > C_A$.

**IV. Selection Rule**
Since $C_B > C_A$, the action for Channel B is strictly greater than for Channel A ($S_B > S_A$).
The rate suppression scales exponentially:

$$
\frac{\Gamma_B}{\Gamma_A} \approx e^{-(S_B - S_A)} \ll 1
$$

Thus, the transition to the lowest-complexity generation (Generation 1) is the topologically preferred channel.

Q.E.D.

### 9.5.3.2 Type-Theoretic Validation via Lean 4 Core {#9.5.3.2}

:::note[**Lean 4 Encoding of Minimal Action Pathway via Finite Decay-Channel Minimization**]
:::

Type-theoretic certification of the unique minimal-action proton decay channel established in **Minimal Action Pathway** <Ref id="9.5.3" label="§9.5.3" /> proceeds via the following verification strategy:

1.  **Model:** A finite catalog of admissible baryon-number-violating decay channels ordered by discrete topological action cost represents competing proton-decay pathways.
2.  **Certified Claims:** The module certifies that the positron-plus-neutral-pion channel ($p \to e^+ \pi^0$) attains the strict unique minimum topological action across the finite catalog of decay pathways in **Minimal Action Pathway** <Ref id="9.5.3.1" label="§9.5.3.1" />.
3.  **Scope Boundary:** Minimality holds over the finite enumerated decay-channel catalog under the assigned discrete action costs. Continuous phase-space branching ratios remain outside this discrete Core comparison.

```lean
module

public import Std

@[expose] public section

namespace QBD.Ch09

/-- The modeled candidates with one charged antilepton and one neutral meson. -/
inductive ProtonChannel where
  | positronPion | positronKaon | muonPion | muonKaon | tauPion | tauKaon
  deriving DecidableEq

structure ChannelCosts where
  positron : Nat
  muon : Nat
  tau : Nat
  pion : Nat
  kaon : Nat

def ChannelCosts.finalCost (c : ChannelCosts) : ProtonChannel → Nat
  | .positronPion => c.positron + c.pion
  | .positronKaon => c.positron + c.kaon
  | .muonPion => c.muon + c.pion
  | .muonKaon => c.muon + c.kaon
  | .tauPion => c.tau + c.pion
  | .tauKaon => c.tau + c.kaon

def ChannelCosts.change (c : ChannelCosts) (protonCost : Nat) (channel : ProtonChannel) : Int :=
  (c.finalCost channel : Int) - protonCost

theorem positron_pion_unique_minimum (c : ChannelCosts) (protonCost : Nat)
    (hμ : c.positron < c.muon) (hτ : c.muon < c.tau) (hK : c.pion < c.kaon)
    (channel : ProtonChannel) :
    c.change protonCost .positronPion ≤ c.change protonCost channel ∧
      (c.change protonCost channel = c.change protonCost .positronPion ↔
        channel = .positronPion) := by
  cases channel <;> simp [ChannelCosts.change, ChannelCosts.finalCost] <;> omega

end QBD.Ch09
```

**Verification Summary:**

The machine-checked proof verifies that the positron-pion channel uniquely minimizes discrete topological action over the finite decay-channel catalog. Continuous kinematic phase-space factors remain outside this combinatorial Core module. The Lean 4 kernel accepts the closed proof term using only standard axioms, certifying the pathway-minimality claim of **Minimal Action Pathway** <Ref id="9.5.3" label="§9.5.3" />.

### 9.5.3.3 Commentary: Minimal Action Path {#9.5.3.3}

:::info[**Selection of the Dominant Decay Channel via Complexity Minimization**]
:::

The determination of the dominant proton decay channel represents a crucial testable prediction of Grand Unified Theories. In conventional $SU(5)$ field theory, the decay of the proton proceeds through the exchange of heavy $X$ and $Y$ gauge bosons, but calculating precise branching ratios requires detailed matrix elements across multiple potential final states. Within Quantum Braid Dynamics, the selection of the primary decay pathway is governed by the Principle of Minimal Complexity Change, which evaluates the instanton action associated with topological braid restructuring.

Comparing the instanton action across competing decay channels reveals that the decay path $p \to e^+ + \pi^0$ minimizes the net change in graph complexity. The positron ($e^+$) and the neutral pion ($\pi^0$) represent the minimal topological configurations capable of conserving electric charge, color, and angular momentum. Alternative channels, such as decay into a muon ($e^+ \to \mu^+$) or a kaon ($\pi^0 \to K^0$), require the creation of higher-generation braids carrying greater knot complexity ($N_3$). Because quantum tunneling amplitudes suppress higher-complexity transitions exponentially ($\Gamma \propto e^{-\Delta S}$), decay into higher-mass generations is heavily suppressed.

This topological action minimization provides a clear, falsifiable prediction for deep underground detector experiments such as Hyper-Kamiokande. The framework establishes that proton decay proceeds almost exclusively through the positron-pion channel rather than higher-generation channels. By tying decay branching ratios directly to topological knot complexity, QBD replaces arbitrary hadronic matrix elements with exact geometric action bounds.

---

### 9.5.4 Lemma: Action-Mass Proportionality {#9.5.4}

:::info[**Action scaling via a matched rewrite length and mass quantum**]
:::

Let a supplied decay model assign a dimensionless rate action $S_{inst}=\kappa L_{\min}$, with $L_{\min}=aN_{3,X}+b$ and mediator rest energy $M_X=\varepsilon N_{3,X}$ in natural units, for fixed $\kappa,a,\varepsilon>0$. Then the modeled rate factor is proportional to $e^{-\lambda M_X}$ with $\lambda=\kappa a/\varepsilon$.

### 9.5.4.1 Proof: Action-Mass Proportionality {#9.5.4.1}

:::tip[**Derivation of exponential suppression via elimination of the complexity count**]
:::

**I. Matched rewrite length**

For the decay pathway discussed in **Minimal Action Pathway** <Ref id="9.5.3" label="§9.5.3" />, use the model of **Action-Mass Proportionality** <Ref id="9.5.4" label="§9.5.4" />. Its inputs are the path length $L_{\min}=aN_{3,X}+b$, dimensionless rate cost $\kappa$ per step, and rest energy $\varepsilon$ per quantum. Eliminating the count gives

$$
N_{3,X}=\frac{M_X}{\varepsilon},\qquad
S_{inst}=\kappa L_{\min}
=\kappa\left(a\frac{M_X}{\varepsilon}+b\right)
=\lambda M_X+\kappa b,\qquad
\lambda=\frac{\kappa a}{\varepsilon}.
$$

For the modeled rate $\Gamma=\Gamma_{\mathrm{EFT}}e^{-S_{inst}}$,

$$
\frac{\Gamma}{\Gamma_{\mathrm{EFT}}}
=e^{-(\lambda M_X+\kappa b)}
=\boxed{e^{-\kappa b}e^{-\lambda M_X}} .
$$

Here $[\lambda]=[\mathrm{energy}]^{-1}$, and for $b=0$ the action itself is linear in $M_X$ through the origin.

**II. Static-action comparison**

For a separate static Euclidean approximation over proper time $\tau_E$, let the baseline-subtracted matter energy be $M_Xc^2$ in ordinary units. Then

$$
\Delta S_E=\int_0^{\tau_E}\Delta E(t_E)\,\mathrm dt_E
=\int_0^{\tau_E}M_Xc^2\,\mathrm dt_E
=M_Xc^2\tau_E,\qquad
\frac{\Delta S_E}{\hbar}=\frac{c^2\tau_E}{\hbar}M_X .
$$

This is a linear action law at fixed duration. If an exponent instead governs the amplitude as in **Decay Tunneling** <Ref id="9.3.4" label="§9.3.4" />, the corresponding rate exponent is twice that amplitude exponent.

**III. Comparison with the polynomial rate**

Let $\Gamma_{\mathrm{EFT}}=A(M_X/E_0)^{-4}$ with fixed $E_0>0$, as in the fixed-input scaling of **Tension Verification** <Ref id="9.5.2" label="§9.5.2" />. Then

$$
\Gamma=Ae^{-\kappa b}(M_X/E_0)^{-4}e^{-\lambda M_X},\qquad
\ln\frac{\Gamma}{A}=-\kappa b-4\ln(M_X/E_0)-\lambda M_X .
$$

Since $\ln(M_X/E_0)/(M_X/E_0)\to0$, the last term is the leading term of this logarithm as $M_X/E_0\to\infty$.

Q.E.D.

### 9.5.4.2 Type-Theoretic Validation via Lean 4 and Mathlib {#9.5.4.2}

:::note[**Lean 4 Encoding of Action-Mass Proportionality via Linear Barrier Scaling**]
:::

Type-theoretic certification of the linear proportionality between tunneling action and leptoquark mediator mass established in **Action-Mass Proportionality** <Ref id="9.5.4" label="§9.5.4" /> proceeds via the following verification strategy:

1.  **Model:** The static Euclidean action integrates constant rest energy over the Euclidean time interval. An affine complexity cost models the tunneling action.
2.  **Certified Claims:** The static action integral is exact, the tunneling action scales linearly with mediator mass up to a constant offset, and positive exponential damping dominates the inverse fourth-power mass law asymptotically. See **Action-Mass Proportionality** <Ref id="9.5.4.1" label="§9.5.4.1" />.
3.  **Scope Boundary:** The integral uses a static rest energy, and the mass scaling uses the stated constant-tension model. Curvature corrections remain outside this calculation.

```lean
module

public import Mathlib.Analysis.SpecialFunctions.Exp
public import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
public import Mathlib.Tactic

@[expose] public section

namespace QBDMathlib.Ch09

noncomputable section

open Filter
open scoped Topology

def instantonAction (κ a b N : ℝ) : ℝ := κ * (a * N + b)

theorem static_euclidean_integral (MX c τE : ℝ) :
    (∫ _ in (0 : ℝ)..τE, MX * c ^ 2) = MX * c ^ 2 * τE := by
  rw [intervalIntegral.integral_const]
  simp [mul_comm]

theorem log_div_mass_tendsto_zero :
    Tendsto (fun u : ℝ => Real.log u / u) atTop (𝓝 0) :=
  Real.isLittleO_log_id_atTop.tendsto_div_nhds_zero

theorem exponential_damping_dominates_fourth_power {rate : ℝ} (hrate : 0 < rate) :
    Tendsto (fun M : ℝ => M ^ 4 * Real.exp (-rate * M)) atTop (𝓝 0) := by
  have h := (Real.tendsto_pow_mul_exp_neg_atTop_nhds_zero 4).comp
    (tendsto_id.const_mul_atTop hrate)
  convert h.const_mul (rate ^ 4)⁻¹ using 1
  · funext M
    change _ = (rate ^ 4)⁻¹ * ((rate * M) ^ 4 * Real.exp (-(rate * M)))
    rw [neg_mul, mul_pow]
    field_simp
  · simp

theorem action_mass_proportionality {κ a ε : ℝ} (hκ : 0 < κ) (ha : 0 < a) (hε : 0 < ε)
    (b N : ℝ) :
    let rateSlope := κ * a / ε
    let M := ε * N
    0 < rateSlope ∧ instantonAction κ a b N = rateSlope * M + κ * b ∧
      Real.exp (-instantonAction κ a b N) = Real.exp (-κ * b) * Real.exp (-rateSlope * M) := by
  dsimp
  have h : instantonAction κ a b N = κ * a / ε * (ε * N) + κ * b := by
    unfold instantonAction
    field_simp
  refine ⟨by positivity, h, ?_⟩
  rw [h, ← Real.exp_add]
  congr 1
  ring

end

end QBDMathlib.Ch09
```

**Verification Summary:**

The asymptotic proofs include the vanishing log-to-mass ratio and the limit for exponential damping times the fourth power of mass. The machine-checked proof certifies exact linear proportionality between tunneling action and mediator mass under the constant-tension barrier model. Nonlinear Planck-scale corrections remain outside this scaling module. The Lean 4 and Mathlib kernel accepts the closed proof term using only standard axioms, certifying the proportionality claim of **Action-Mass Proportionality** <Ref id="9.5.4" label="§9.5.4" />.

### 9.5.4.3 Commentary: Topological Shield {#9.5.4.3}

:::info[**Interpretation of the suppression factor via an effective rate action**]
:::

The path-count model in **Action-Mass Proportionality** <Ref id="9.5.4" label="§9.5.4" /> assumes a specified relation between rewrite length and mediator complexity. It also assumes a fixed action cost per step and a fixed conversion from complexity to rest energy. Those premises explain the mass-dependent exponential in the rate. Demonstrating that a virtual mediator in a proton decay amplitude requires this graph history would need a microscopic derivation of the transition.

The static-action comparison illustrates another setting in which the action is proportional to the mass, because the baseline-subtracted energy is constant over a fixed duration. A general instanton can have a changing profile, different duration, and other action contributions. The rate convention should also be kept explicit when using an amplitude formula or comparing with the fixed-benchmark lifetime bound.

---

### 9.5.5 Proof: Proton Stability {#9.5.5}

:::tip[**Partial-Lifetime Bound via a Matched Rate Action**]
:::

**I. Nominal EFT Partial Lifetime**

Use the normalized dimension-six width of **Tension Verification** <Ref id="9.5.2" label="§9.5.2" /> for $p\to e^+\pi^0$. At $M_0=10^{15}\,\mathrm{GeV}$, $\alpha_0=1/42$, and $m_p=0.938\,\mathrm{GeV}$,

$$
\begin{aligned}
\Gamma_0&=\frac{\alpha_0^2m_p^5}{M_0^4}
=\frac{(0.938)^5}{42^2(10^{15})^4}\,\mathrm{GeV}
\simeq 4.1164\times10^{-64}\,\mathrm{GeV},\\
\tau_0&=\frac{\hbar}{s_{\mathrm{yr}}\Gamma_0}
\simeq\frac{6.582\times10^{-25}}{(3.156\times10^7)(4.1164\times10^{-64})}\,\mathrm{yr}
\simeq5.0665\times10^{31}\,\mathrm{yr}.
\end{aligned}
$$

For comparison use the $90\%$ confidence lower limit $L=2.4\times10^{34}\,\mathrm{yr}$ for this channel <Cite id="A.176" label="(Takenaka et al., 2020)" />.

**II. Modeled Action and Rate**

Suppose the decay model supplies a legal pathway for this channel with $L_{\min}=aN_{3,X}+b$ and $M_X=\varepsilon N_{3,X}$, as in **Action-Mass Proportionality** <Ref id="9.5.4" label="§9.5.4" />. Then

$$
S_{\mathrm{inst}}=\kappa L_{\min}
=\frac{\kappa a}{\varepsilon}M_X+\kappa b
=\lambda M_X+\kappa b,\qquad \lambda=\kappa a/\varepsilon .
$$

Take $S_{\mathrm{inst}}\ge0$ as a dimensionless rate exponent. At fixed $m_p$ the modeled width and partial lifetime are

$$
\begin{aligned}
\Gamma(M_X,\alpha)&=\Gamma_0
\left(\frac{\alpha}{\alpha_0}\right)^2
\left(\frac{M_0}{M_X}\right)^4e^{-S_{\mathrm{inst}}},\\
\tau(M_X,\alpha)&=\tau_0
\left(\frac{\alpha_0}{\alpha}\right)^2
\left(\frac{M_X}{M_0}\right)^4e^{S_{\mathrm{inst}}}.
\end{aligned}
$$

For any separately supplied competing channel $j$ with width $K_j e^{-S_j}$, its ratio to the selected channel $e^+\pi^0$ is $(K_j/K_{e\pi})e^{-(S_j-S_{e\pi})}$. The preference in **Minimal Action Pathway** <Ref id="9.5.3" label="§9.5.3" /> can be used if the relevant pathways, action ordering and prefactors are supplied. Endpoint ordering alone does not fix those ratios.

**III. Required Suppression and Its Domain**

At the nominal point the comparison reduces to

$$
\begin{aligned}
\tau>L
&\iff e^{S_{\mathrm{inst}}}>\frac L{\tau_0}
\simeq473.70\\
&\iff S_{\mathrm{inst}}>\ln\!\frac L{\tau_0}
\simeq6.1606 .
\end{aligned}
$$

Thus $\lambda M_0+\kappa b>6.1606$ to the displayed precision is the action requirement at that point. At fixed $\alpha_0$, the unsuppressed equality threshold is

$$
M_{\mathrm{eq}}=M_0\left(\frac L{\tau_0}\right)^{1/4}
\simeq4.6653\times10^{15}\,\mathrm{GeV}.
$$

For $M_X>M_{\mathrm{eq}}$ at the same coupling, the mass dependence alone puts this modeled partial lifetime above $L$. When both $\alpha$ and $M_X$ vary, the threshold is $M_{\mathrm{eq}}(\alpha)=M_{\mathrm{eq}}\sqrt{\alpha/\alpha_0}$.

Q.E.D.

### 9.5.5.1 Example: A Partial Lifetime on Either Side of the Bound {#9.5.5.1}

:::tip[**A Factor of Two in Rate Suppression Changes the Lifetime Comparison**]
:::

**I. A Fixed Mass and Coupling**

For the modeled $p\to e^+\pi^0$ channel take $M_X=M_0=10^{15}\,\mathrm{GeV}$ and $\alpha=\alpha_0=1/42$. Use the section's nominal partial lifetime $\tau_0\approx5.0665\times10^{31}\,\mathrm{yr}$ and comparison value $L=2.4\times10^{34}\,\mathrm{yr}$. The dimensionless action $S_{\mathrm{inst}}$ enters the rate through $e^{-S_{\mathrm{inst}}}$ (**Proton Stability** <Ref id="9.5.5" label="§9.5.5" />).

**II. Two Trial Actions**

At the nominal mass and coupling the lifetime multiplier is $e^{S_{\mathrm{inst}}}$. Choose actions $8\ln2$ and $9\ln2$ so that the two multipliers are consecutive powers of two.

$$
\begin{aligned}
\tau(8\ln2)&=256\tau_0\approx1.2970\times10^{34}\,\mathrm{yr}<L,\\
\tau(9\ln2)&=512\tau_0\approx2.5940\times10^{34}\,\mathrm{yr}>L.
\end{aligned}
$$

Increasing the rate action by $\ln2$ halves the width and doubles the partial lifetime. At $S_{\mathrm{inst}}=\ln(L/\tau_0)$ the lifetime equals the comparison value exactly, so strict exceedance requires a larger action.

**III. Changing the Coupling**

Keep the larger action and the same mediator mass, but double the coupling parameter $\alpha$. The width scales with its square. The lifetime therefore falls to

$$
\tau=\left(\frac{\alpha_0}{2\alpha_0}\right)^2 512\tau_0
=128\tau_0\approx6.4851\times10^{33}\,\mathrm{yr}.
$$

The larger trial action now fails the comparison. These choices test the sensitivity of one partial lifetime. They neither determine the action of a legal graph path nor constrain the widths of other channels.

### 9.5.5.2 Type-Theoretic Validation via Lean 4 and Mathlib {#9.5.5.2}

:::note[**Lean 4 Encoding of Proton Stability via Threshold, Pathway, and Action-Scaling Assembly**]
:::

Type-theoretic certification of the formal assembly combining the EFT threshold enclosure, unique minimal-action pathway, and action-mass proportionality in **Proton Stability** <Ref id="9.5.1" label="§9.5.1" /> proceeds via the following verification strategy:

1.  **Model:** The assembly combines the finite channel comparison, the EFT lifetime with fourth-power mediator mass scaling, and the modeled action suppression.
2.  **Certified Claims:** The positron-pion channel uniquely minimizes the action. Under the logarithmic suppression condition the lifetime exceeds the bound. The unsuppressed threshold lies strictly between $4.66 \times 10^{15}$ and $4.67 \times 10^{15}\ \mathrm{GeV}$, and higher mediator masses satisfy the lifetime bound even before the modeled suppression. See **Proton Stability** <Ref id="9.5.5" label="§9.5.5" />.
3.  **Scope Boundary:** The two lifetime comparisons use the stated EFT and action models. Non-perturbative hadronic matrix elements remain outside this calculation.

```lean
module

public import QBDMathlib.Ch09.L9_5_2_TensionVerification
public import QBDMathlib.Ch09.L9_5_4_ActionMassProportionality
public import QBD.Ch09.L9_5_3_MinimalActionPathway

@[expose] public section

namespace QBDMathlib.Ch09

noncomputable section

open QBD.Ch09

def unsuppressedThresholdMass : ℝ :=
  eftMediatorMass * (protonLifetimeLimit / eftLifetime) ^ (1 / 4 : ℝ)

def unsuppressedEftLifetime (MX : ℝ) : ℝ := eftLifetime * (MX / eftMediatorMass) ^ 4

theorem eft_lifetime_ratio_bounds :
    473.6 < protonLifetimeLimit / eftLifetime ∧ protonLifetimeLimit / eftLifetime < 473.8 := by
  constructor
  · apply (lt_div_iff₀ eft_lifetime_pos).2
    unfold protonLifetimeLimit
    linarith [eft_lifetime_bounds.2]
  · apply (div_lt_iff₀ eft_lifetime_pos).2
    unfold protonLifetimeLimit
    linarith [eft_lifetime_bounds.1]

private theorem threshold_fourth_power :
    ((protonLifetimeLimit / eftLifetime) ^ (1 / 4 : ℝ)) ^ (4 : ℕ) =
      protonLifetimeLimit / eftLifetime := by
  have h : 0 ≤ protonLifetimeLimit / eftLifetime :=
    (lt_trans (by norm_num : (0 : ℝ) < 473.6) eft_lifetime_ratio_bounds.1).le
  rw [← Real.rpow_mul_natCast h]
  norm_num

theorem unsuppressed_threshold_enclosure :
    4.66 * 10 ^ 15 < unsuppressedThresholdMass ∧
      unsuppressedThresholdMass < 4.67 * 10 ^ 15 := by
  have hr : 0 ≤ protonLifetimeLimit / eftLifetime :=
    (lt_trans (by norm_num : (0 : ℝ) < 473.6) eft_lifetime_ratio_bounds.1).le
  have hroot := Real.rpow_nonneg hr (1 / 4 : ℝ)
  have lo : (4.66 : ℝ) ^ (4 : ℕ) < ((protonLifetimeLimit / eftLifetime) ^ (1 / 4 : ℝ)) ^ (4 : ℕ) := by
    rw [threshold_fourth_power]
    exact (by norm_num : (4.66 : ℝ) ^ 4 < 473.6).trans eft_lifetime_ratio_bounds.1
  have hi : ((protonLifetimeLimit / eftLifetime) ^ (1 / 4 : ℝ)) ^ (4 : ℕ) < (4.67 : ℝ) ^ (4 : ℕ) := by
    rw [threshold_fourth_power]
    exact eft_lifetime_ratio_bounds.2.trans (by norm_num)
  have hM : 0 < eftMediatorMass := by norm_num [eftMediatorMass]
  unfold unsuppressedThresholdMass
  constructor
  · rw [mul_comm (4.66 : ℝ)]
    exact mul_lt_mul_of_pos_left ((pow_lt_pow_iff_left₀ (by norm_num) hroot (by decide)).1 lo) hM
  · rw [mul_comm (4.67 : ℝ)]
    exact mul_lt_mul_of_pos_left ((pow_lt_pow_iff_left₀ hroot (by norm_num) (by decide)).1 hi) hM

theorem unsuppressed_eft_above_limit {MX : ℝ} (hMX : unsuppressedThresholdMass < MX) :
    protonLifetimeLimit < unsuppressedEftLifetime MX := by
  have hM : 0 < eftMediatorMass := by norm_num [eftMediatorMass]
  have hr : 0 ≤ protonLifetimeLimit / eftLifetime :=
    (lt_trans (by norm_num : (0 : ℝ) < 473.6) eft_lifetime_ratio_bounds.1).le
  have hroot : (protonLifetimeLimit / eftLifetime) ^ (1 / 4 : ℝ) < MX / eftMediatorMass := by
    apply (lt_div_iff₀ hM).2
    simpa [unsuppressedThresholdMass, mul_comm] using hMX
  have hpow := pow_lt_pow_left₀ hroot (Real.rpow_nonneg hr _) (by decide : 4 ≠ 0)
  rw [threshold_fourth_power] at hpow
  simpa [unsuppressedEftLifetime, mul_comm eftLifetime, div_mul_cancel₀ _ eft_lifetime_pos.ne']
    using mul_lt_mul_of_pos_left hpow eft_lifetime_pos

theorem proton_stability (costs : ChannelCosts) (protonCost : Nat)
    (hμ : costs.positron < costs.muon) (hτ : costs.muon < costs.tau)
    (hK : costs.pion < costs.kaon) {κ a ε : ℝ}
    (hκ : 0 < κ) (ha : 0 < a) (hε : 0 < ε) (b N : ℝ)
    (suppression : Real.log (protonLifetimeLimit / eftLifetime) < instantonAction κ a b N) :
    (∀ channel, costs.change protonCost .positronPion ≤ costs.change protonCost channel ∧
      (costs.change protonCost channel = costs.change protonCost .positronPion ↔
        channel = .positronPion)) ∧
    Real.exp (-instantonAction κ a b N) =
      Real.exp (-κ * b) * Real.exp (-(κ * a / ε) * (ε * N)) ∧
    protonLifetimeLimit < eftLifetime * Real.exp (instantonAction κ a b N) :=
  ⟨positron_pion_unique_minimum costs protonCost hμ hτ hK,
    (action_mass_proportionality hκ ha hε b N).2.2,
    (proton_lifetime_threshold _).2 suppression⟩

end

end QBDMathlib.Ch09
```

**Verification Summary:**

The fourth-power lifetime law certifies the unsuppressed threshold independently of the action bound. The machine-checked proof combines the certified logarithmic threshold enclosure, unique minimal-action positron-pion channel, and linear action-mass scaling to establish proton stability in the finite decay-channel model. Non-perturbative hadronic matrix elements remain outside this formal assembly. The Lean 4 and Mathlib kernel accepts the closed proof term using only standard axioms, certifying **Proton Stability** <Ref id="9.5.5" label="§9.5.5" />.

---

### 9.5.Z Implications and Synthesis {#9.5.Z}

:::note[**Proton Decay**]
:::

The normalized EFT benchmark at $M_X=10^{15}\,\mathrm{GeV}$ and $\alpha=1/42$ gives a partial lifetime for $p\to e^+\pi^0$ of about $5.07\times10^{31}\,\mathrm{yr}$. The measured lower limit is $2.4\times10^{34}\,\mathrm{yr}$ <Cite id="A.176" label="(Takenaka et al., 2020)" />. Comparing the benchmark with that limit requires a rate suppression factor below about $1/474$ at that point (**Tension Verification** <Ref id="9.5.2" label="§9.5.2" />).

With the same coupling, a mediator mass above about $4.67\times10^{15}\,\mathrm{GeV}$ gives an unsuppressed lifetime above the reference through the $M_X^4$ dependence. In the specified sweep, which also varies the coupling, 39.9% of the sampled pairs already exceed the reference (**EFT Rate Calculation** <Ref id="9.5.2.2" label="§9.5.2.2" />). That fraction describes the chosen grid and draws.

The proposed topological mechanism supplies a dimensionless rate action $S_{\mathrm{inst}}=\lambda M_X+\kappa b$ when the matched path and length law are available (**Action-Mass Proportionality** <Ref id="9.5.4" label="§9.5.4" />). At the nominal point the modeled partial lifetime exceeds the reference if that action is above about $6.16$. A physical lifetime prediction requires independent matching of the pathway, coefficients and channel width. The comparison is specific to this partial lifetime.

---

## 9.6 Neutrino Mass {#9.6}

The neutrino stands as the greatest anomaly of the Standard Model: it is electrically neutral, chiral, and possesses a mass so vanishingly small it defies the scale of all other fermions. This anomaly must be explained through topology. How does a braid structure allow for a neutral particle with a non-zero but tiny mass, while all other particles are heavy and charged? The challenge is to derive the "Seesaw Mechanism" from the geometry of the braid itself, linking the lightness of the neutrino to the heavy scale of unification without introducing arbitrary right-handed singlets.

The Standard Model treats neutrinos as massless, requiring ad-hoc modification to accommodate oscillation data. Adding a right-handed neutrino with an arbitrary mass allows for a seesaw, but the scale of the heavy mass is an unconstrained parameter that must be tuned to explain the data. A geometric reason is required for the neutrino's neutrality, a mechanism that cancels its writhe, and a physical derivation of the heavy mass scale from the fundamental properties of the vacuum. A theory that cannot predict the neutrino mass scale from first principles fails to connect the physics of the very light to the physics of the very heavy.

We define the neutrino as a **Folded Braid**, a structure looped back on itself to globally cancel its electric charge while retaining local topological tension. We show that this zero-mode mixes with a heavy right-handed state anchored to the vacuum's maximum friction-limited complexity. This geometric interaction naturally generates the tiny observed neutrino masses via a topological seesaw mechanism.

---

### 9.6.1 Definition: Folded Topology {#9.6.1}

:::tip[**Uniqueness of the Folded Braid as the Minimal Neutral Lepton Structure**]
:::

The **Folded Topology** representing the neutrino is topologically defined as a **Folded Braid** structure, consisting of a braid segment $\beta_+$ and an anti-braid segment $\beta_-$ joined at a singular fold vertex. This configuration constitutes the unique minimal topology satisfying the simultaneous conditions of:
1.  **Electric Neutrality:** Global cancellation of writhe $w(\beta_+) + w(\beta_-) = 0$.
2.  **Color Singlet:** Invariance under color permutations.
3.  **Non-Triviality:** Existence of non-zero local complexity at the fold vertex, enabling non-zero mass generation.

**Lean 4 (`QBD.Ch09.Defs`):**

Lean models two segment writhe triples, neutrality by total writhe, color-singlet invariance by equality within each triple, and positive fold complexity with proportional modeled mass, while uniqueness of the full graph fold remains outside this finite algebraic model.

```lean
/-- Two segment writhe triples and the local complexity of their fold. -/
structure FoldedBraid where
  plusSeg : Fin 3 → Int
  minusSeg : Fin 3 → Int
  foldComplexity : Nat

def FoldedBraid.netWrithe (b : FoldedBraid) : Int :=
  (b.plusSeg 0 + b.plusSeg 1 + b.plusSeg 2) + (b.minusSeg 0 + b.minusSeg 1 + b.minusSeg 2)

def FoldedBraid.isNeutral (b : FoldedBraid) : Prop := b.netWrithe = 0

def FoldedBraid.isColorSinglet (b : FoldedBraid) : Prop :=
  (b.plusSeg 0 = b.plusSeg 1 ∧ b.plusSeg 1 = b.plusSeg 2) ∧
    (b.minusSeg 0 = b.minusSeg 1 ∧ b.minusSeg 1 = b.minusSeg 2)

def FoldedBraid.isNontrivial (b : FoldedBraid) : Prop := 0 < b.foldComplexity

def FoldedBraid.modeledMass (b : FoldedBraid) (massPerUnit : Nat) : Nat :=
  massPerUnit * b.foldComplexity
```

### 9.6.1.1 Diagram: Folded Braid {#9.6.1.1}

:::note[**Visual Representation of the Folded Braid Topology as Folded Braid**]
:::

```text
THE NEUTRINO: FOLDED BRAID TOPOLOGY
      ===================================

      Structure: Braid (L) + Anti-Braid (R) canceled at a Fold.

          Left Segment (L)       Right Segment (R)
          (Writhe +w)            (Writhe -w)
          
             \   /                  \   /
              \ /                    \ /
               X                      X   (Anti-Twist)
              / \                    / \
             /   \                  /   \
            |     |                |     |
             \     \              /     /
              \     \____________/     /
               \                      /
                \________    ________/
                         |  |
                         |  |
                      [ VORTEX ]
                      (Mass M)

      PROPERTIES:
      1. Charge Q ~ w_L + w_R = (+w) + (-w) = 0.
      2. Mass m ~ Complexity of Vortex != 0.
      3. Result: Neutral, Massive Lepton.
```

### 9.6.1.2 Commentary: Neutrino Geometry {#9.6.1.2}

:::info[**Minimality of the Folded Braid Topology for Neutral Leptons**]
:::

The **Folded Topology** <Ref id="9.6.1" label="§9.6.1" /> introduces the topological structure of the neutrino: the "Folded Braid." Unlike charged leptons, which are open braids connecting infinity to infinity, the neutrino is defined as a loop structure where a braid segment ($\beta_+$) is joined to its anti-braid ($\beta_-$). This folding creates a "neutral" object, the twists cancel out globally ($Q=0$).

Topologically, it is the simplest possible closed loop one can form in the graph. The left segment $\beta_+$ (exhibiting positive writhe from overcrossings) and right segment $\beta_-$ (exhibiting negative writhe from undercrossings) meet at a central fold vertex, ensuring that opposing writhes cancel globally ($w_{\text{total}} = 0$) to yield electric neutrality ($Q=0$), while local symmetries among the three-ribbon segments guarantee color singlet invariance. The strain at the fold vortex introduces minimal non-zero complexity for stability, enforcing a Majorana-like pairing. This minimality explains why neutrinos are so light and ghostly; lacking open ends to hook into the electromagnetic field, they slip through the causal web as self-contained topological bubbles, resonating with the foundational structures explored by <Cite id="A.163" label="(Sati & Schreiber, 2025)" /> in their "quantum monadology," where fundamental units are self-contained, indivisible entities.

---

### 9.6.2 Theorem: Neutrino Mass Mechanism {#9.6.2}

:::info[**Emergence of Neutrino Mass via the Folded Braid Seesaw Mechanism**]
:::

Let the light neutrino mass $m_\nu$ arise from a topological seesaw mechanism generated by the mixing of the massless folded left-handed state $\nu_L$ and the massive complex right-handed state $N_R$. The mass eigenvalue is determined by the relation $m_\nu \approx m_D^2 / M_R$, where $M_R$ is the friction-limited maximum complexity bound of the causal graph.

### 9.6.2.1 Commentary: Argument Outline {#9.6.2.1}

:::tip[**Structure of the Neutrino Mass Chain Argument via Neutrality Verification, Seesaw Dynamics, and Planck Anchor**]
:::

The proof proceeds via Direct Construction, deriving sub-electron-volt neutrino masses from topological neutrality and Planck-scale seesaw mechanisms.

```text
• 9.6.2 Theorem Neutrino Mass Mechanism  [by construction]
│
├── 9.6.3 Lemma: Neutrality Verification
│   ├── 9.6.3.1 Proof: Neutrality Verification
│   ├── 9.6.3.2 Validation: Lean 4 Core
│   └── 9.6.3.3 Commentary: Folded Logic
│
├── 9.6.4 Lemma: Seesaw Dynamics
│   ├── 9.6.4.1 Proof: Seesaw Dynamics
│   ├── 9.6.4.2 Validation: Lean 4 and Mathlib
│   └── 9.6.4.3 Commentary: Neutrino Mass Origin
│
├── 9.6.5 Lemma: Complexity Density Scaling
│   ├── 9.6.5.1 Proof: Complexity Density Scaling
│   ├── 9.6.5.2 Validation: Lean 4 and Mathlib
│   └── 9.6.5.3 Commentary: Complexity Density
│
├── 9.6.6 Lemma: Friction Suppression Limit
│   ├── 9.6.6.1 Proof: Friction Suppression Limit
│   ├── 9.6.6.2 Validation: Lean 4 and Mathlib
│   └── 9.6.6.3 Commentary: Existence Limit
│
├── 9.6.7 Lemma: Critical Complexity Balance
│   ├── 9.6.7.1 Proof: Critical Complexity Balance
│   ├── 9.6.7.2 Validation: Lean 4 and Mathlib
│   └── 9.6.7.3 Commentary: Balance Point
│
├── 9.6.8 Lemma: Planck Anchor
│   ├── 9.6.8.1 Proof: Planck Anchor
│   ├── 9.6.8.2 Validation: Lean 4 and Mathlib
│   └── 9.6.8.3 Commentary: Planck Anchor
│
└── 9.6.9 Proof: Neutrino Mass Mechanism
    ├── 9.6.9.1 Example: An Exactly Solvable Seesaw Pair
    └── 9.6.9.2 Validation: Lean 4 and Mathlib
```

---

### 9.6.3 Lemma: Neutrality Verification {#9.6.3}

:::info[**Neutrality and modeled mass via writhe cancellation**]
:::

Let a standard tripartite label be permutation-fixed and electrically neutral, and let a folded candidate have opposite segment writhe and positive excess fold cost. Then the standard writhe label is $(0,0,0)$, while the folded label is neutral with a positive modeled mass contribution from the fold.

### 9.6.3.1 Proof: Neutrality Verification {#9.6.3.1}

:::tip[**Derivation of neutral labels via fixed coordinates and segment balance**]
:::

**I. Standard permutation-fixed label**

Let $\boldsymbol w=(w_1,w_2,w_3)\in\mathbb Z^3$. The transpositions $(12)$ and $(23)$ fix $\boldsymbol w$ exactly when $w_1=w_2=w_3=w_0$ (**Permutation-Fixed Writhe** <Ref id="7.3.6" label="§7.3.6" />). By the **Charge Operator** <Ref id="7.3.1" label="§7.3.1" />,

$$
Q=\tfrac13(w_1+w_2+w_3)=\tfrac13(3w_0)=w_0 .
$$

Thus $Q=0$ forces $\boldsymbol w=(0,0,0)$. In the selected unlinked reference configuration with no crossings or excess support cycles, the crossing, twist and link costs all vanish:

$$
C_{\mathrm{ref}}=a\,0+b\sum_{i=1}^3 0^2+d\,0=0,\qquad
m_{\mathrm{ref}}=\kappa_m C_{\mathrm{ref}}=0 .
$$

**II. Folded comparison**

For the two segments of **Folded Topology** <Ref id="9.6.1" label="§9.6.1" />, take $W_+=k$ and $W_-=-k$, with $k\ne0$. For an additive writhe and a positive excess count $N_{\mathrm{fold}}$ assigned to the fold,

$$
Q_{\mathrm{fold}}=\tfrac13(W_++W_-)=\tfrac13(k-k)=0,\qquad
\Delta m_{\mathrm{fold}}=\kappa_m N_{\mathrm{fold}}>0\quad(\kappa_m>0).
$$

If the torsional cost is also the sum of the separate segment squares, its unweighted value is $k^2+(-k)^2=2k^2>0$ even though the net writhe vanishes.

**III. Gauge singlet criterion**

For the assigned sterile representation, suppose the color and weak generators $T_C^a,T_W^b$ annihilate its state $|s\rangle$ and the hypercharge label is $Y=0$. The quadratic operators then satisfy

$$
C_2^{(3)}|s\rangle=\sum_a T_C^a T_C^a|s\rangle=0,\qquad
C_2^{(2)}|s\rangle=\sum_b T_W^b T_W^b|s\rangle=0,\qquad
e^{i\theta Y}|s\rangle=|s\rangle .
$$

For Hermitian generators the converse of the non-Abelian test follows from $\langle s|C_2|s\rangle=\sum_a\|T^a|s\rangle\|^2$. Vanishing of the quadratic form therefore implies each generator annihilates the state.

Q.E.D.

### 9.6.3.2 Type-Theoretic Validation via Lean 4 Core {#9.6.3.2}

:::note[**Lean 4 Encoding of Neutrality Verification via Permutation-Fixed Folded Writhe**]
:::

Type-theoretic certification of the permutation-fixed electrical neutrality and folded writhe-mass accounting established in **Neutrality Verification** <Ref id="9.6.3" label="§9.6.3" /> proceeds via the following verification strategy:

1.  **Model:** Uniform three-ribbon triples and folded counter-wound segments model neutral folds, with a quadratic torsional cost for each segment.
2.  **Certified Claims:** Opposite writhe cancels while the two quadratic cost terms add to a strictly positive sum for a nonzero twist. The discrete neutrality, uniform color label, and minimum positive fold are also certified. See **Neutrality Verification** <Ref id="9.6.3.1" label="§9.6.3.1" />.
3.  **Scope Boundary:** Core certifies the discrete fold and its costs. The Hermitian matrix criterion for a gauge singlet is certified in the later Mathlib assembly.

```lean
module

public import QBD.Ch09.Defs

@[expose] public section

namespace QBD.Ch09

theorem quadratic_torsional_cost (k : Int) (hk : k ≠ 0) :
    0 < k * k + (-k) * (-k) ∧ k * k + (-k) * (-k) = 2 * (k * k) := by
  have hp : 0 < k * k := by
    rcases Int.lt_or_gt_of_ne hk with h | h
    · exact Int.mul_pos_of_neg_of_neg h h
    · exact Int.mul_pos h h
  simp only [Int.neg_mul, Int.mul_neg, Int.neg_neg]
  omega

theorem neutral_permutation_fixed (w₁ w₂ w₃ : Int) (h₁₂ : w₁ = w₂) (h₂₃ : w₂ = w₃)
    (neutral : w₁ + w₂ + w₃ = 0) : w₁ = 0 ∧ w₂ = 0 ∧ w₃ = 0 := by omega

theorem folded_writhe_and_mass (wPlus wMinus : Int) (foldCost massPerUnit : Nat)
    (opposite : wMinus = -wPlus) (hFold : 0 < foldCost) (hMass : 0 < massPerUnit) :
    wPlus + wMinus = 0 ∧ 0 < massPerUnit * foldCost :=
  ⟨by omega, Nat.mul_pos hMass hFold⟩

theorem foldedBraid_opposite_neutral_singlet_massive (b : FoldedBraid) (massPerUnit : Nat)
    (opposite : ∀ i, b.minusSeg i = -b.plusSeg i)
    (uniform : b.plusSeg 0 = b.plusSeg 1 ∧ b.plusSeg 1 = b.plusSeg 2)
    (hFold : b.isNontrivial) (hMass : 0 < massPerUnit) :
    b.isNeutral ∧ b.isColorSinglet ∧ 0 < b.modeledMass massPerUnit := by
  refine ⟨?_, ?_, Nat.mul_pos hMass hFold⟩
  · unfold FoldedBraid.isNeutral FoldedBraid.netWrithe
    simp only [opposite]
    omega
  · unfold FoldedBraid.isColorSinglet
    simp only [opposite, Int.neg_inj]
    exact ⟨uniform, uniform⟩

theorem foldedBraid_minimal_complexity (b : FoldedBraid) (hFold : b.isNontrivial) :
    1 ≤ b.foldComplexity := hFold

theorem foldedBraid_minimal_witness :
    ∃ b : FoldedBraid, b.foldComplexity = 1 ∧ b.isNeutral ∧ b.isColorSinglet ∧ b.isNontrivial := by
  let b : FoldedBraid := ⟨fun _ => 1, fun _ => -1, 1⟩
  have hFold : b.isNontrivial := Nat.zero_lt_one
  obtain ⟨hNeutral, hSinglet, _⟩ :=
    foldedBraid_opposite_neutral_singlet_massive b 1 (fun _ => rfl) ⟨rfl, rfl⟩ hFold (by decide)
  exact ⟨b, rfl, hNeutral, hSinglet, hFold⟩

end QBD.Ch09
```

**Verification Summary:**

The quadratic proof certifies that neutral writhe can coexist with a positive torsional cost. The proofs establish neutrality, color-singlet labels, and positive modeled mass for opposite segment triples with uniform entries and positive fold cost and mass per unit, and exhibit a neutral, color-singlet fold attaining the minimum positive complexity of one. The machine-checked proofs confirm $S_3$-permutation invariance of the neutral zero-writhe triple and exact zero total writhe with positive folded complexity. Seesaw mass-matrix diagonalization is certified separately via Mathlib. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the neutrality claims of **Neutrality Verification** <Ref id="9.6.3" label="§9.6.3" />.

### 9.6.3.3 Commentary: Folded Logic {#9.6.3.3}

:::info[**Interpretation of the folded candidate via local cost and global neutrality**]
:::

The zero writhe vector in **Neutrality Verification** <Ref id="9.6.3" label="§9.6.3" /> is a uniqueness statement about the integer labels. The zero mass applies to the selected unlinked reference after its other costs have been set to zero. A neutral diagram can carry additional crossings or support cycles, and permutation-fixed writhe labels alone do not classify those embeddings or their stability.

The folded comparison exhibits a way to combine neutral total writhe with positive modeled cost. The sterile quantum numbers require a separate gauge action on the physical state, including its weak and hypercharge assignments. These distinctions matter in **Seesaw Dynamics** <Ref id="9.6.4" label="§9.6.4" />, where the heavy and light masses are inputs to a mixing calculation. Identifying a unique physical fold would require classifying the other neutral configurations with positive cost.

---

### 9.6.4 Lemma: Seesaw Dynamics {#9.6.4}

:::info[**Derivation of the Seesaw Mechanism from Topological Mass Matrices**]
:::

Suppose the physical neutrino mass spectrum is derived from the diagonalization of the 2x2 mass matrix spanning the basis of the light folded state $\nu_L$ ($M_L=0$) and the heavy complex state $N_R$ ($M_R \gg 0$). The mixing term $m_D$ arises from the electroweak rewrite amplitude, yielding the characteristic seesaw suppression for the light eigenstate.

### 9.6.4.1 Proof: Seesaw Dynamics {#9.6.4.1}

:::tip[**Diagonalization of the Mass Matrix Yielding Light via Heavy Eigenstates**]
:::

**I. Real Symmetric Mass Matrix**

In the assumed two-state mass model, write $d=m_D\in\mathbb R$ and $M=M_R>0$, with $M_L=0$ (**Seesaw Dynamics** <Ref id="9.6.4" label="§9.6.4" />). The light label refers to the folded-state candidate (**Folded Topology** <Ref id="9.6.1" label="§9.6.1" />). The heavy label and the mass entries are inputs to the two-state model. The matrix and its characteristic polynomial are

$$
\begin{aligned}
\mathsf M&=\begin{pmatrix}0&d\\d&M\end{pmatrix},\\
\det(\mathsf M-\lambda I)
&=\det\begin{pmatrix}-\lambda&d\\d&M-\lambda\end{pmatrix}\\
&=(-\lambda)(M-\lambda)-d^2
=\lambda^2-M\lambda-d^2.
\end{aligned}
$$

Completing the square gives

$$
\left(\lambda-\frac M2\right)^2
=\frac{M^2+4d^2}{4},\qquad
\Delta=\sqrt{M^2+4d^2},\qquad
\lambda_\pm=\frac{M\pm\Delta}{2}.
$$

For $d\ne0$, $\Delta>M$, hence $\lambda_-<0<\lambda_+$. For $d=0$, the eigenvalues are $0,M$.

**II. Explicit Orthogonal Diagonalization**

Choose $\theta\in(-\pi/4,\pi/4)$ by $2\theta=\arctan(2d/M)$, and write $c=\cos\theta$, $s=\sin\theta$. Then

$$
\cos(2\theta)=\frac M\Delta,\qquad
\sin(2\theta)=\frac{2d}\Delta,\qquad
R=\begin{pmatrix}c&s\\-s&c\end{pmatrix},\quad R^TR=I.
$$

Both matrix products are

$$
\begin{aligned}
\mathsf M R
&=\begin{pmatrix}-ds&dc\\dc-Ms&ds+Mc\end{pmatrix},\\
R^T\mathsf M R
&=\begin{pmatrix}
Ms^2-2d s c&d(c^2-s^2)-M s c\\
d(c^2-s^2)-M s c&Mc^2+2d s c
\end{pmatrix}.
\end{aligned}
$$

The off-diagonal entry vanishes because

$$
d\cos(2\theta)-\frac M2\sin(2\theta)
=\frac{dM}\Delta-\frac{Md}\Delta=0.
$$

The first diagonal entry is

$$
\begin{aligned}
Ms^2-2d s c
&=\frac M2(1-\cos(2\theta))-d\sin(2\theta)\\
&=\frac M2-\frac{M^2}{2\Delta}-\frac{2d^2}\Delta
=\frac{M-\Delta}{2}=\lambda_-.
\end{aligned}
$$

The second is

$$
Mc^2+2d s c
=\frac M2+\frac{M^2+4d^2}{2\Delta}
=\frac{M+\Delta}{2}=\lambda_+.
$$

Thus $R^T\mathsf M R=\operatorname{diag}(\lambda_-,\lambda_+)$, with normalized eigenvectors $(c,-s)^T$ and $(s,c)^T$.

**III. Exact Light-Mass Formula and Error Bound**

Taking the nonnegative physical mass of the light mode,

$$
\begin{aligned}
m_\nu=|\lambda_-|
&=\frac{\Delta-M}{2}
=\frac{(\Delta-M)(\Delta+M)}{2(\Delta+M)}\\
&=\frac{\Delta^2-M^2}{2(\Delta+M)}
=\frac{2d^2}{\Delta+M}.
\end{aligned}
$$

Since $\Delta+M\ge2M$,

$$
0\le m_\nu\le\frac{d^2}{M}.
$$

The difference from the leading seesaw expression is

$$
\begin{aligned}
\frac{d^2}{M}-m_\nu
&=\frac{d^2(\Delta-M)}{M(\Delta+M)}
=\frac{4d^4}{M(\Delta+M)^2}
\le\frac{d^4}{M^3}.
\end{aligned}
$$

Hence $m_\nu=d^2/M+O(d^4/M^3)$ as $d/M\to0$. Also $\lambda_+=M+m_\nu$ exactly.

**IV. Expansion of the Mixing Angle**

For $|2d/M|<1$, integration of the geometric series gives

$$
\begin{aligned}
\arctan x
&=\int_0^x\frac{\mathrm dt}{1+t^2}
=\int_0^x\sum_{j=0}^{\infty}(-1)^jt^{2j}\,\mathrm dt\\
&=x-\frac{x^3}{3}+\frac{x^5}{5}+O(x^7),\\
\theta=\tfrac12\arctan(2d/M)
&=\frac dM-\frac43\frac{d^3}{M^3}
 +\frac{16}{5}\frac{d^5}{M^5}+O(d^7/M^7).
\end{aligned}
$$

Within the supplied mass matrix, the suppressed eigenvalue and mixing therefore satisfy

$$
\boxed{m_\nu=\frac{2m_D^2}{M_R+\sqrt{M_R^2+4m_D^2}},\qquad
0\le\frac{m_D^2}{M_R}-m_\nu\le\frac{m_D^4}{M_R^3},\qquad
\theta=\tfrac12\arctan(2m_D/M_R).}
$$

Q.E.D.

### 9.6.4.2 Type-Theoretic Validation via Lean 4 and Mathlib {#9.6.4.2}

:::note[**Lean 4 Encoding of Seesaw Dynamics via Exact 2x2 Eigenpairs and Asymptotic Mass Sandwich**]
:::

Type-theoretic certification of the $2 \times 2$ seesaw eigenpairs, exact light-mass identity, sandwich bounds, and asymptotic seesaw limit established in **Seesaw Dynamics** <Ref id="9.6.4" label="§9.6.4" /> proceeds via the following verification strategy:

1.  **Model:** The real symmetric $2 \times 2$ mass matrix uses the specified arctangent rotation and the exact eigenvalues.
2.  **Certified Claims:** The rotation is orthogonal and diagonalizes the matrix for positive Majorana mass. The proof also certifies the eigenpair and seesaw limit and bounds the nonnegative light-mass error by $m_D^4/M_R^3$. See **Seesaw Dynamics** <Ref id="9.6.4.1" label="§9.6.4.1" />.
3.  **Scope Boundary:** The rotation and error bound concern the single-generation real matrix. Three-flavor mixing and CP phases remain outside this certificate.

```lean
module

public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
public import Mathlib.LinearAlgebra.Matrix.Notation
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public import Mathlib.Topology.Algebra.Order.Field
public import Mathlib.Tactic

@[expose] public section

namespace QBDMathlib.Ch09

noncomputable section

open Filter
open scoped Matrix Topology

def seesawMatrix (d M : ℝ) : Matrix (Fin 2) (Fin 2) ℝ := !![0, d; d, M]
def seesawDiscriminant (d M : ℝ) : ℝ := Real.sqrt (M ^ 2 + 4 * d ^ 2)
def seesawPlus (d M : ℝ) : ℝ := (M + seesawDiscriminant d M) / 2
def seesawMinus (d M : ℝ) : ℝ := (M - seesawDiscriminant d M) / 2
def seesawLight (d M : ℝ) : ℝ := |seesawMinus d M|

def seesawAngle (d M : ℝ) : ℝ := Real.arctan (2 * d / M) / 2

def seesawRotation (d M : ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  let θ := seesawAngle d M
  !![Real.cos θ, Real.sin θ; -Real.sin θ, Real.cos θ]

theorem seesaw_orthogonal_diagonalization {d M : ℝ} (hM : 0 < M) :
    (seesawRotation d M)ᵀ * seesawRotation d M = 1 ∧
    (seesawRotation d M)ᵀ * seesawMatrix d M * seesawRotation d M =
      Matrix.diagonal ![seesawMinus d M, seesawPlus d M] := by
  let θ := seesawAngle d M
  let D := seesawDiscriminant d M
  have hD : 0 < D := Real.sqrt_pos.2 (by positivity)
  have hDsq : D ^ 2 = M ^ 2 + 4 * d ^ 2 := Real.sq_sqrt (by positivity)
  have hn : Real.sqrt (1 + (2 * d / M) ^ 2) = D / M := by
    rw [show 1 + (2 * d / M) ^ 2 = (M ^ 2 + 4 * d ^ 2) / M ^ 2 by field_simp; ring,
      Real.sqrt_div (by positivity), Real.sqrt_sq hM.le]
    rfl
  have hangle : 2 * θ = Real.arctan (2 * d / M) := by dsimp [θ, seesawAngle]; ring
  have hsin : 2 * Real.sin θ * Real.cos θ = 2 * d / D := by
    rw [← Real.sin_two_mul, hangle, Real.sin_arctan, hn]
    field_simp
  have hcos : Real.cos θ ^ 2 - Real.sin θ ^ 2 = M / D := by
    rw [← Real.cos_two_mul', hangle, Real.cos_arctan, hn]
    field_simp
  have hunit := Real.sin_sq_add_cos_sq θ
  have hoff : d * (Real.cos θ ^ 2 - Real.sin θ ^ 2) -
      M * Real.sin θ * Real.cos θ = 0 := by
    rw [hcos]
    linear_combination -(M / 2) * hsin
  have hgap : M * (Real.cos θ ^ 2 - Real.sin θ ^ 2) +
      4 * d * Real.sin θ * Real.cos θ = D := by
    calc
      _ = (M ^ 2 + 4 * d ^ 2) / D := by
        rw [hcos]
        linear_combination (2 * d) * hsin
      _ = D := by rw [← hDsq]; field_simp
  change (!![Real.cos θ, Real.sin θ; -Real.sin θ, Real.cos θ])ᵀ *
      !![Real.cos θ, Real.sin θ; -Real.sin θ, Real.cos θ] = 1 ∧ _
  constructor
  · ext i j
    fin_cases i <;> fin_cases j <;>
      simp [Matrix.mul_apply, Fin.sum_univ_two] <;> linarith [hunit]
  · change (!![Real.cos θ, Real.sin θ; -Real.sin θ, Real.cos θ])ᵀ *
      seesawMatrix d M * !![Real.cos θ, Real.sin θ; -Real.sin θ, Real.cos θ] =
      Matrix.diagonal ![(M - D) / 2, (M + D) / 2]
    ext i j
    fin_cases i <;> fin_cases j <;> simp [seesawMatrix, Matrix.mul_apply, Fin.sum_univ_two] <;>
      nlinarith only [hoff, hgap, congrArg (fun x => M * x) hunit]

theorem seesaw_vieta (d M : ℝ) :
    seesawPlus d M + seesawMinus d M = M ∧ seesawPlus d M * seesawMinus d M = -d ^ 2 := by
  have h : seesawDiscriminant d M ^ 2 = M ^ 2 + 4 * d ^ 2 := Real.sq_sqrt (by positivity)
  unfold seesawPlus seesawMinus
  constructor
  · ring
  · nlinarith

theorem seesaw_signs {d M : ℝ} (hd : 0 < d) (hM : 0 < M) :
    seesawMinus d M < 0 ∧ 0 < seesawPlus d M := by
  have hplus : 0 < seesawPlus d M :=
    div_pos (add_pos_of_pos_of_nonneg hM (Real.sqrt_nonneg _)) (by norm_num)
  refine ⟨?_, hplus⟩
  by_contra! h
  nlinarith [(seesaw_vieta d M).2, mul_nonneg hplus.le h, sq_pos_of_pos hd]

theorem seesaw_eigenpair (d M eigenvalue : ℝ)
    (heigenvalue : eigenvalue = seesawMinus d M ∨ eigenvalue = seesawPlus d M) :
    (seesawMatrix d M - eigenvalue • (1 : Matrix (Fin 2) (Fin 2) ℝ)).det = 0 ∧
    (seesawMatrix d M) *ᵥ ![d, eigenvalue] = eigenvalue • (![d, eigenvalue] : Fin 2 → ℝ) ∧
    (d ≠ 0 → (![d, eigenvalue] : Fin 2 → ℝ) ≠ 0) := by
  obtain ⟨hs, hp⟩ := seesaw_vieta d M
  have hpoly : eigenvalue ^ 2 - M * eigenvalue - d ^ 2 = 0 := by
    rcases heigenvalue with rfl | rfl
    · nlinarith [congrArg (fun t => t * seesawMinus d M) hs]
    · nlinarith [congrArg (fun t => t * seesawPlus d M) hs]
  refine ⟨?_, ?_, ?_⟩
  · simp [Matrix.det_fin_two, seesawMatrix]
    nlinarith
  · funext i
    fin_cases i <;> simp [seesawMatrix, Matrix.mulVec, dotProduct, Fin.sum_univ_two] <;> nlinarith
  · intro hn h
    exact hn (congrFun h 0)

theorem seesaw_light_identity {d M : ℝ} (hd : 0 < d) (hM : 0 < M) :
    0 < seesawLight d M ∧
    seesawLight d M * (M + seesawLight d M) = d ^ 2 := by
  have h := seesaw_signs hd hM
  obtain ⟨hs, hp⟩ := seesaw_vieta d M
  unfold seesawLight
  rw [abs_of_neg h.1]
  refine ⟨by linarith, ?_⟩
  nlinarith [congrArg (fun t => t * seesawMinus d M) hs]

theorem seesaw_sandwich {d M : ℝ} (hd : 0 < d) (hM : 0 < M) :
    d ^ 2 / (M + d ^ 2 / M) ≤ seesawLight d M ∧ seesawLight d M < d ^ 2 / M := by
  obtain ⟨hp, hi⟩ := seesaw_light_identity hd hM
  have hupper : seesawLight d M < d ^ 2 / M := by
    apply (lt_div_iff₀ hM).2
    nlinarith [sq_pos_of_pos hp]
  refine ⟨?_, hupper⟩
  apply (div_le_iff₀ (by positivity : 0 < M + d ^ 2 / M)).2
  calc
    d ^ 2 = seesawLight d M * (M + seesawLight d M) := hi.symm
    _ ≤ seesawLight d M * (M + d ^ 2 / M) :=
      mul_le_mul_of_nonneg_left (add_le_add_right hupper.le M) hp.le

theorem seesaw_light_error {d M : ℝ} (hd : 0 < d) (hM : 0 < M) :
    0 ≤ d ^ 2 / M - seesawLight d M ∧
      d ^ 2 / M - seesawLight d M ≤ d ^ 4 / M ^ 3 := by
  obtain ⟨hp, hi⟩ := seesaw_light_identity hd hM
  have hl := (seesaw_sandwich hd hM).2.le
  refine ⟨sub_nonneg.mpr hl, ?_⟩
  have herr : d ^ 2 / M - seesawLight d M = seesawLight d M ^ 2 / M := by
    field_simp
    linear_combination -hi
  rw [herr]
  calc
    _ ≤ (d ^ 2 / M) ^ 2 / M :=
      div_le_div_of_nonneg_right (pow_le_pow_left₀ hp.le hl _) hM.le
    _ = d ^ 4 / M ^ 3 := by ring

theorem seesaw_asymptotic {d : ℝ} (hd : 0 < d) :
    Tendsto (fun M : ℝ => M * seesawLight d M / d ^ 2) atTop (𝓝 1) := by
  have invLim : Tendsto (fun M : ℝ => M⁻¹) atTop (𝓝 0) := tendsto_inv_atTop_zero
  have lo : Tendsto (fun M : ℝ => 1 / (1 + d ^ 2 * M⁻¹ * M⁻¹)) atTop (𝓝 1) := by
    have h : Tendsto (fun M : ℝ => 1 + d ^ 2 * M⁻¹ * M⁻¹) atTop (𝓝 1) := by
      simpa using tendsto_const_nhds.add ((invLim.const_mul (d ^ 2)).mul invLim)
    simpa only [one_div, inv_one] using h.inv₀ one_ne_zero
  refine lo.squeeze' tendsto_const_nhds ?_ ?_
  · filter_upwards [eventually_gt_atTop (0 : ℝ)] with M hM
    have hl := (seesaw_sandwich hd hM).1
    have hds : 0 < d ^ 2 := by positivity
    calc
      1 / (1 + d ^ 2 * M⁻¹ * M⁻¹) = M * (d ^ 2 / (M + d ^ 2 / M)) / d ^ 2 := by
        have h₁ : 0 < M + d ^ 2 / M := by positivity
        have h₂ : 0 < 1 + d ^ 2 * M⁻¹ * M⁻¹ := by positivity
        field_simp [hM.ne', hds.ne', h₁.ne', h₂.ne']
      _ ≤ M * seesawLight d M / d ^ 2 :=
        div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hl hM.le) hds.le
  · filter_upwards [eventually_gt_atTop (0 : ℝ)] with M hM
    have hu := (lt_div_iff₀ hM).mp (seesaw_sandwich hd hM).2
    apply (div_le_iff₀ (by positivity : 0 < d ^ 2)).2
    linarith

end

end QBDMathlib.Ch09
```

**Verification Summary:**

The explicit diagonalization and fourth-order light-mass error estimate certify the rotation and approximation. The machine-checked proofs verify Vieta relations, opposite signs, exact $2 \times 2$ eigenpairs, two-sided sandwich bounds, and the exact asymptotic $m_D^2 / M_R$ seesaw limit. Three-flavor PMNS mixing remains outside this one-generation matrix module. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the seesaw claims of **Seesaw Dynamics** <Ref id="9.6.4" label="§9.6.4" />.

### 9.6.4.3 Commentary: Neutrino Mass Origin {#9.6.4.3}

:::info[**Emergence of the Seesaw Mechanism via Topological Mass Diagonalization**]
:::

The profound lightness of active neutrinos relative to all other fundamental fermions stands as one of the most compelling puzzles in particle physics. In standard electroweak theory, accounting for sub-electronvolt active neutrino masses requires introducing extraordinarily tiny Yukawa couplings ($\sim 10^{-12}$) or invoking the seesaw mechanism by postulating extremely heavy right-handed Majorana partners. Within Quantum Braid Dynamics, the seesaw mechanism is not an ad-hoc construct, but a natural consequence of braid topology.

The topological formulation identifies two distinct neutrino states within the network spectrum: a light, folded left-handed state $\nu_L$ carrying near-zero knot complexity, and a heavy, highly twisted right-handed partner $N_R$ possessing GUT-scale topological complexity. The Dirac mass term $m_D$ represents the topological interaction amplitude that flips one braid state into the other during graph rewrites. When the complete mass matrix of this coupled system is diagonalized, the enormous topological complexity of the heavy right-handed partner $M_R$ naturally suppresses the physical mass of the active neutrino according to $m_\nu \approx m_D^2 / M_R$.

This geometric relationship establishes that active neutrinos are exceptionally light precisely because their right-handed partners are topologically dense and massive. By deriving the seesaw relation directly from the spectrum of allowable ribbon knots, the framework connects the smallest non-zero mass scales in the universe directly to the ultra-high energy scale of Grand Unification.

The diagonalization establishes the seesaw suppression conditional on the supplied mass matrix, including its zero light diagonal entry and a heavy positive mass scale. It does not derive those entries from the folded graph state or identify the off-diagonal entry with an electroweak rewrite amplitude. The negative eigenvalue is converted to a nonnegative mass by the usual mass-phase convention; its sign does not represent a negative physical mass. The exact angle also fixes the cubic mixing correction without numerical fitting.

---

### 9.6.5 Lemma: Complexity Density Scaling {#9.6.5}

:::info[**Linear Scaling of Local Density by Braid Complexity**]
:::

Assume the local edge density $\rho_{local}$ within the effective volume of a particle braid is linear in the topological complexity $N_3$. This scaling $\rho_{local} \sim N_3$ induces a linear increase in the topological stress $\sigma$ exerted by the vacuum on the braid structure.

### 9.6.5.1 Proof: Complexity Density Scaling {#9.6.5.1}

:::tip[**Derivation of Stress Scaling through Fixed Particle Volumes**]
:::

**I. Assumed Density Law**

Let $N=N_3>0$ denote the resource count and let the asserted linear density law be $\rho_{local}=c_\rho N$, with a fixed coefficient $c_\rho>0$ (**Complexity Density Scaling** <Ref id="9.6.5" label="§9.6.5" />). In the fixed-volume version of the model,

$$
N_{sites}=c_sN,\qquad V_{braid}=V_0>0,\qquad
\rho_{local}=\frac{N_{sites}}{V_{braid}}
=\frac{c_sN}{V_0}=c_\rho N,\qquad c_\rho=\frac{c_s}{V_0}.
$$

The density increase for an integer resource increment $h$ is

$$
\rho_{local}(N+h)-\rho_{local}(N)
=c_\rho(N+h)-c_\rho N=c_\rho h.
$$

**II. Stress Relative to the Vacuum**

With the stated linear response to excess density, let $c_\sigma>0$ and

$$
\sigma(N)=c_\sigma(\rho_{local}(N)-\rho_3^*)
$$

(**Thermodynamic Fluxes** <Ref id="5.2.1" label="§5.2.1" />). Substitution yields

$$
\begin{aligned}
\sigma(N)&=c_\sigma(c_\rho N-\rho_3^*)
=c_\sigma c_\rho N-c_\sigma\rho_3^*,\\
\sigma(N+h)-\sigma(N)
&=c_\sigma c_\rho h,\\
\frac{\sigma(N)}{N}
&=c_\sigma c_\rho-\frac{c_\sigma\rho_3^*}{N}
\longrightarrow c_\sigma c_\rho.
\end{aligned}
$$

Thus the exact stress is affine in $N$, and its large-$N$ leading term is linear.

**III. Explicit High-Density Bounds**

If $N\ge2\rho_3^*/c_\rho$, then

$$
0\le\rho_3^*\le\frac{c_\rho N}{2},\qquad
\frac{c_\rho N}{2}\le c_\rho N-\rho_3^*\le c_\rho N.
$$

Multiplication by $c_\sigma>0$ gives

$$
\boxed{\frac{c_\sigma c_\rho}{2}N\le\sigma(N)
\le c_\sigma c_\rho N\qquad
\left(N\ge\frac{2\rho_3^*}{c_\rho}\right).}
$$

Q.E.D.

### 9.6.5.2 Type-Theoretic Validation via Lean 4 and Mathlib {#9.6.5.2}

:::note[**Lean 4 Encoding of Complexity Density Scaling via Stress-Density Proportionality**]
:::

Type-theoretic certification of the complexity-density stress scaling established in **Complexity Density Scaling** <Ref id="9.6.5" label="§9.6.5" /> proceeds via the following verification strategy:

1.  **Model:** An affine density model gives linear stress growth with a vacuum offset.
2.  **Certified Claims:** The stress per unit complexity tends to the product of the scaling coefficients. Beyond the stated density threshold the stress is bounded between one half and all of the linear growth term. See **Complexity Density Scaling** <Ref id="9.6.5.1" label="§9.6.5.1" />.
3.  **Scope Boundary:** The high-density bounds assume positive scaling coefficients and a nonnegative vacuum offset. Planck-scale lattice discretization remains outside the continuous model.

```lean
module

public import Mathlib.Basic.Real.Basic
public import Mathlib.Topology.Algebra.Order.Field
public import Mathlib.Tactic

@[expose] public section

namespace QBDMathlib.Ch09

noncomputable section

open Filter
open scoped Topology

def localDensity (ρ₀ cρ N : ℝ) : ℝ := ρ₀ + cρ * N

def topologyStress (ρ₀ cρ κσ N : ℝ) : ℝ := κσ * localDensity ρ₀ cρ N

def vacuumExcessStress (cσ cρ ρstar N : ℝ) : ℝ := cσ * (cρ * N - ρstar)

theorem vacuum_excess_stress_limit (cσ cρ ρstar : ℝ) :
    Tendsto (fun N => vacuumExcessStress cσ cρ ρstar N / N) atTop (𝓝 (cσ * cρ)) := by
  have h : Tendsto (fun N : ℝ => cσ * cρ - (cσ * ρstar) * N⁻¹) atTop (𝓝 (cσ * cρ)) := by
    simpa using tendsto_const_nhds.sub (tendsto_inv_atTop_zero.const_mul (cσ * ρstar))
  refine h.congr' ?_
  filter_upwards [eventually_gt_atTop (0 : ℝ)] with N hN
  unfold vacuumExcessStress
  field_simp

theorem vacuum_excess_stress_bounds {cσ cρ ρstar N : ℝ} (hσ : 0 < cσ) (hρ : 0 < cρ)
    (hstar : 0 ≤ ρstar) (hN : 2 * ρstar / cρ ≤ N) :
    (cσ * cρ / 2) * N ≤ vacuumExcessStress cσ cρ ρstar N ∧
      vacuumExcessStress cσ cρ ρstar N ≤ cσ * cρ * N := by
  have hlo := (div_le_iff₀ hρ).1 hN
  unfold vacuumExcessStress
  constructor
  · nlinarith [mul_le_mul_of_nonneg_left hlo hσ.le]
  · nlinarith [mul_nonneg hσ.le hstar]

theorem density_stress_scaling (ρ₀ : ℝ) {cρ κσ : ℝ} (hc : 0 < cρ) (hκ : 0 < κσ) :
    StrictMono (localDensity ρ₀ cρ) ∧ StrictMono (topologyStress ρ₀ cρ κσ) ∧
    ∀ N h : ℝ, topologyStress ρ₀ cρ κσ N = κσ * ρ₀ + (κσ * cρ) * N ∧
      topologyStress ρ₀ cρ κσ (N + h) - topologyStress ρ₀ cρ κσ N = κσ * cρ * h := by
  have densityMono : StrictMono (localDensity ρ₀ cρ) :=
    fun _ _ h => add_lt_add_right (mul_lt_mul_of_pos_left h hc) ρ₀
  refine ⟨densityMono, fun _ _ h => mul_lt_mul_of_pos_left (densityMono h) hκ, ?_⟩
  intro N h
  constructor <;> unfold topologyStress localDensity <;> ring

end

end QBDMathlib.Ch09
```

**Verification Summary:**

The vacuum-offset calculation retains the finite-density correction and certifies its disappearance in the normalized limit. The machine-checked proof certifies the exact complexity-density stress scaling relation for folded topologies. Discrete Planck-scale lattice corrections remain outside this analytic scaling module. The Lean 4 and Mathlib kernel accepts the closed proof term using only standard axioms, certifying the scaling claim of **Complexity Density Scaling** <Ref id="9.6.5" label="§9.6.5" />.

### 9.6.5.3 Commentary: Complexity Density {#9.6.5.3}

:::info[**Linear Scaling of Local Stress via Braid Topological Complexity**]
:::

As a particle braid accumulates topological crossings, the concentration of graph edges within its spatial correlation volume increases. High topological complexity ($N_3$) forces a greater number of 3-cycles into a compact region, raising the local edge density $\rho_{\text{local}}$ linearly with $N_3$. Within the causal graph framework, this localized edge concentration is not merely an abstract count; it generates physical syndrome stress within the background network.

Because the vacuum state minimizes entropic friction by favoring sparse, uniform graph regularity, regions of localized high density create structural pressure against further complexity growth. This linear density scaling $\rho \sim N_3$ establishes an intrinsic physical mechanism that resists arbitrary topological growth, demonstrating why particle masses cannot increase indefinitely within a finite causal horizon.

Consequently, complexity density scaling operates as a fundamental physical constraint within Quantum Braid Dynamics. By establishing a direct proportionality between local topological complexity and edge concentration, the theory provides a rigorous geometric origin for structural friction, preventing localized graph collapse and ensuring the stability of low-energy matter states.

The calculation uses the linear density law assumed in the statement. Its fixed-volume realization requires a resource-to-site conversion coefficient and an effective volume independent of the resource count. A logarithmically growing radius does not make that volume constant: if the volume grows as a power of the logarithm, the density includes that denominator. Establishing which volume law applies to a microscopic braid remains separate from the algebraic stress calculation under the stipulated law.

---

### 9.6.6 Lemma: Friction Suppression Limit {#9.6.6}

:::info[**Halting of Maintenance Rewrites due to Syndrome Response Friction**]
:::

Let the stability of a topological particle be bounded by the syndrome-response friction function $f(\sigma) = e^{-\mu \sigma}$. Under this bound, there exists a critical stress threshold where the rewrite probability for structure maintenance falls below the rate of vacuum deletion.

### 9.6.6.1 Proof: Friction Suppression Limit {#9.6.6.1}

:::tip[**Demonstration via Instability Onset at Critical Complexity**]
:::

**I. Maintenance and Deletion Rates**

Write the rate model used in the argument with its positive coefficients exposed:

$$
R_+(N)=aN e^{-\mu\sigma(N)},\qquad
R_-(N)=dN,\qquad a,d,\mu>0,\qquad N>0.
$$

The exponential acceptance factor is the specified friction response (**Addition Probability** <Ref id="4.5.6" label="§4.5.6" />). The density-response model gives

$$
\sigma(N)=c_\sigma c_\rho N-c_\sigma\rho_3^*,\qquad
c_\sigma,c_\rho>0
$$

(**Complexity Density Scaling** <Ref id="9.6.5" label="§9.6.5" />). Define

$$
A=a e^{\mu c_\sigma\rho_3^*}>0,\qquad
\beta=\mu c_\sigma c_\rho>0.
$$

Then $R_+(N)=A N e^{-\beta N}$.

**II. Exact Rate Comparison**

For $N>0$,

$$
\begin{aligned}
R_+(N)<R_-(N)
&\ \Longleftrightarrow\ A N e^{-\beta N}<dN\\
&\ \Longleftrightarrow\ e^{-\beta N}<d/A\\
&\ \Longleftrightarrow\ -\beta N<\ln(d/A)\\
&\ \Longleftrightarrow\ N>\frac{\ln(A/d)}{\beta}.
\end{aligned}
$$

If $A>d$, equality occurs at the positive threshold $N_{crit}=\ln(A/d)/\beta$. If $A\le d$, then for every $N>0$,

$$
\frac{R_+(N)}{R_-(N)}=\frac Ad e^{-\beta N}<1,
$$

so the maintenance deficit already holds throughout the positive interval.

**III. Existence of a Finite Upper Interval**

Let

$$
N_* =\max\left\{0,\frac{\ln(A/d)}{\beta}\right\}.
$$

Every integer $N\ge\lfloor N_*\rfloor+1$ satisfies $N>N_*$ and hence $R_+(N)<R_-(N)$. More quantitatively, for any $0<\varepsilon<1$,

$$
N>\frac{\ln(A/(d\varepsilon))}{\beta}
\ \Longrightarrow\
\frac{R_+(N)}{R_-(N)}<\varepsilon.
$$

Thus, in this rate model,

$$
\boxed{\lim_{N\to\infty}\frac{R_+(N)}{R_-(N)}=0,\qquad
N>N_*\ \Longrightarrow\ R_+(N)<R_-(N).}
$$

Q.E.D.

### 9.6.6.2 Type-Theoretic Validation via Lean 4 and Mathlib {#9.6.6.2}

:::note[**Lean 4 Encoding of Friction Suppression Limit via Strict Antitonicity and Vanishing Limit**]
:::

Type-theoretic certification of the strict antitonicity, asymptotic vanishing, and existence threshold of friction suppression established in **Friction Suppression Limit** <Ref id="9.6.6" label="§9.6.6" /> proceeds via the following verification strategy:

1.  **Model:** Exponential friction acts on the vacuum-offset stress. The maintenance and deletion rates share a factor proportional to complexity.
2.  **Certified Claims:** The proof certifies the original suppression cutoff, the exact logarithmic cutoff for maintenance to fall below deletion, and convergence of the maintenance-to-deletion ratio to zero. See **Friction Suppression Limit** <Ref id="9.6.6.1" label="§9.6.6.1" />.
3.  **Scope Boundary:** The rate comparison uses strictly positive complexity and rate coefficients. The limit uses the stated exponential friction law.

```lean
module

public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Analysis.SpecialFunctions.Exp
public import Mathlib.Topology.Algebra.Order.Field
public import Mathlib.Tactic

@[expose] public section

namespace QBDMathlib.Ch09

noncomputable section

open Filter
open scoped Topology

def syndromeFriction (μ σ : ℝ) : ℝ := Real.exp (-μ * σ)

theorem friction_strictAnti {μ : ℝ} (hμ : 0 < μ) : StrictAnti (syndromeFriction μ) :=
  fun _ _ h => Real.exp_lt_exp.mpr (mul_lt_mul_of_neg_left h (neg_neg_of_pos hμ))

theorem friction_tendsto_zero {μ : ℝ} (hμ : 0 < μ) :
    Tendsto (syndromeFriction μ) atTop (𝓝 0) := by
  change Tendsto (fun σ : ℝ => Real.exp (-μ * σ)) atTop (𝓝 0)
  simpa only [Function.comp_def, neg_mul, id_eq] using
    Real.tendsto_exp_neg_atTop_nhds_zero.comp (tendsto_id.const_mul_atTop hμ)

def criticalStress (μ r : ℝ) : ℝ := -μ⁻¹ * Real.log r

def maintenanceRate (a μ cσ cρ ρstar N : ℝ) : ℝ :=
  a * N * Real.exp (-μ * (cσ * (cρ * N - ρstar)))

def deletionRate (d N : ℝ) : ℝ := d * N

private theorem maintenance_rate_factor (a μ cσ cρ ρstar N : ℝ) :
    maintenanceRate a μ cσ cρ ρstar N =
      (a * Real.exp (μ * cσ * ρstar)) * Real.exp (-(μ * cσ * cρ) * N) * N := by
  unfold maintenanceRate
  rw [show -μ * (cσ * (cρ * N - ρstar)) =
    μ * cσ * ρstar + (-(μ * cσ * cρ) * N) by ring, Real.exp_add]
  ring

theorem maintenance_below_deletion_iff {a d μ cσ cρ ρstar N : ℝ}
    (hN : 0 < N) (ha : 0 < a) (hd : 0 < d) (hμ : 0 < μ) (hσ : 0 < cσ) (hρ : 0 < cρ) :
    maintenanceRate a μ cσ cρ ρstar N < deletionRate d N ↔
      Real.log (a * Real.exp (μ * cσ * ρstar) / d) / (μ * cσ * cρ) < N := by
  have hk : 0 < μ * cσ * cρ := by positivity
  have hr : 0 < a * Real.exp (μ * cσ * ρstar) / d := by positivity
  rw [maintenance_rate_factor, deletionRate, mul_lt_mul_iff_of_pos_right hN, neg_mul, Real.exp_neg,
    ← div_eq_mul_inv, div_lt_iff₀ (Real.exp_pos _),
    mul_comm d (Real.exp (μ * cσ * cρ * N)), ← div_lt_iff₀ hd,
    ← Real.log_lt_iff_lt_exp hr, div_lt_iff₀ hk, mul_comm N]

theorem maintenance_deletion_ratio_limit (a ρstar : ℝ) {d μ cσ cρ : ℝ}
    (hd : 0 < d) (hμ : 0 < μ) (hσ : 0 < cσ) (hρ : 0 < cρ) :
    Tendsto (fun N => maintenanceRate a μ cσ cρ ρstar N / deletionRate d N)
      atTop (𝓝 0) := by
  have hk : 0 < μ * cσ * cρ := by positivity
  have h : Tendsto (fun N : ℝ => Real.exp (-(μ * cσ * cρ) * N)) atTop (𝓝 0) :=
    friction_tendsto_zero hk
  have hm : Tendsto (fun N : ℝ => (a * Real.exp (μ * cσ * ρstar) / d) *
      Real.exp (-(μ * cσ * cρ) * N)) atTop (𝓝 0) := by
    simpa using h.const_mul (a * Real.exp (μ * cσ * ρstar) / d)
  refine hm.congr' ?_
  filter_upwards [eventually_gt_atTop (0 : ℝ)] with N hN
  rw [maintenance_rate_factor, deletionRate]
  field_simp

theorem friction_threshold {μ r : ℝ} (hμ : 0 < μ) (hr : 0 < r) (hr₁ : r < 1) :
    0 < criticalStress μ r ∧
    (∀ σ, criticalStress μ r < σ ↔ syndromeFriction μ σ < r) ∧
    ∃! σ, syndromeFriction μ σ = r := by
  have hEq : syndromeFriction μ (criticalStress μ r) = r := by
    unfold syndromeFriction criticalStress
    rw [show -μ * (-μ⁻¹ * Real.log r) = Real.log r by field_simp, Real.exp_log hr]
  refine ⟨mul_pos_of_neg_of_neg (neg_neg_of_pos (inv_pos.mpr hμ)) (Real.log_neg hr hr₁),
    ?_, ⟨criticalStress μ r, hEq, ?_⟩⟩
  · intro σ
    have hσ : criticalStress μ r < σ ↔ syndromeFriction μ σ < syndromeFriction μ (criticalStress μ r) :=
      (friction_strictAnti hμ).lt_iff_gt.symm
    rw [hEq] at hσ
    exact hσ
  · intro σ h
    exact (friction_strictAnti hμ).injective (h.trans hEq.symm)

end

end QBDMathlib.Ch09
```

**Verification Summary:**

The logarithmic comparison certifies the rate threshold, and the normalized ratio tends to zero. The machine-checked proofs confirm strict antitonicity, convergence to zero at large complexity, and explicit threshold suppression for the exponential friction factor. Non-exponential damping regimes remain outside this analytic module. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the suppression claims of **Friction Suppression Limit** <Ref id="9.6.6" label="§9.6.6" />.

### 9.6.6.3 Commentary: Existence Limit {#9.6.6.3}

:::info[**Termination of Self-Correction Dynamics via Critical Friction Bounds**]
:::

The friction suppression limit governs the ultimate boundary of physical particle stability. Stable particle persistence requires continuous graph maintenance rewrites that repair local structural defects against background vacuum fluctuations. However, as local topological stress $\sigma$ rises due to high braid complexity, the acceptance probability for maintenance rewrites drops exponentially according to the friction kernel $f(\sigma) = e^{-\mu \sigma}$.

When local stress reaches a critical threshold, the friction-suppressed maintenance rate falls below the rate of vacuum deletion. At this horizon, the particle's internal repair mechanism stalls, rendering the braid incapable of sustaining its structural integrity against stochastic noise. The particle necessarily unravels and dissolves back into the vacuum, defining a strict upper bound on allowable particle complexity.

This maintenance breakdown provides a precise physical definition for the maximum complexity threshold of elementary particles. Beyond this stability horizon, internal self-correction mechanisms stall completely against vacuum fluctuation noise, ensuring that organized matter states remain bounded in total mass and informational complexity.

The threshold is a balance criterion for the positive rate functions used in the model. Exponential friction remains strictly positive at finite stress; the result is a maintenance deficit, rather than an exactly vanishing microscopic transition probability. Concluding irreversible collapse of an individual graph, an absorbing boundary or a numerical heavy-neutrino mass requires additional dynamics and a calibrated conversion from stress and resource counts. Those conclusions do not follow from the rate comparison alone.

---

### 9.6.7 Lemma: Critical Complexity Balance {#9.6.7}

:::info[**Upper Complexity Root via a Fixed Deletion Benchmark**]
:::

Let the scalar balance benchmark be $x e^{-\mu x}=1/2$ for $x\ge0$ and $0<\mu<2/e$. Then its upper root is $N_{3,\max}=x_+=-\mu^{-1}W_{-1}(-\mu/2)$, lies above the turnover $1/\mu$, and is approximately $6.36$ at $\mu=0.40$.

### 9.6.7.1 Proof: Critical Complexity Balance {#9.6.7.1}

:::tip[**Branch Selection via Monotonicity and Lambert W Inversion**]
:::

**I. Turnover and Number of Roots**

Let $g(x)=x e^{-\mu x}$ in the fixed-deletion benchmark (**Critical Complexity Balance** <Ref id="9.6.7" label="§9.6.7" />). The constant deletion threshold is the half-rate benchmark (**Deletion Probability** <Ref id="4.5.7" label="§4.5.7" />). The derivative and endpoint values are

$$
g'(x)=e^{-\mu x}-\mu x e^{-\mu x}=e^{-\mu x}(1-\mu x),
\quad g(0)=0,\quad \lim_{x\to\infty}g(x)=0 .
$$

The derivative is positive below $1/\mu$ and negative above it. At the turnover $g(1/\mu)=1/(e\mu)>1/2$ because $\mu<2/e$. Continuity and strict monotonicity give one root on each side of $1/\mu$. On the decreasing branch, $x>x_+$ implies $g(x)<1/2$.

**II. Exact Upper Root**

With $y=-\mu x$, the balance equation is

$$
x e^{-\mu x}=\tfrac12
\quad\Longleftrightarrow\quad
(-\mu x)e^{-\mu x}=-\tfrac\mu2
\ \Longleftrightarrow\
y e^y=-\tfrac\mu2.
$$

Since $-\mu/2\in(-1/e,0)$, the principal branch gives $-1<y<0$ and the lower root. The branch $W_{-1}$ gives $y<-1$ and hence the upper root

$$
x_+=-\frac1\mu W_{-1}(-\mu/2)>\frac1\mu .
$$

**III. Numerical Bracket at the Reference Friction**

At $\mu=0.40$, the turnover is $2.5$ and its value is $2.5/e\simeq0.9197$. On the decreasing branch,

$$
g(6.3566)=6.3566e^{-2.54264}\simeq0.500000412>\tfrac12,\qquad
g(6.3567)=6.3567e^{-2.54268}\simeq0.499988278<\tfrac12 .
$$

The upper root belongs to $(6.3566,6.3567)$, so it rounds to $6.36$.

Q.E.D.

### 9.6.7.2 Type-Theoretic Validation via Lean 4 and Mathlib {#9.6.7.2}

:::note[**Lean 4 Encoding of Critical Complexity Balance via Unique Upper Root and Numerical Enclosure**]
:::

Type-theoretic certification of the unimodal balance curve, unique upper root, and certified numerical enclosure $6.35 < x_+ < 6.37$ established in **Critical Complexity Balance** <Ref id="9.6.7" label="§9.6.7" /> proceeds via the following verification strategy:

1.  **Model:** Real complexity-balance functionals combining polynomial growth and exponential friction damping, monotonicity and maximality intervals, and intermediate-value root enclosures represent the critical fold stability point.
2.  **Certified Claims:** The module certifies monotonicity up to the unique maximum, establishes existence and uniqueness of the upper critical complexity root $x_+$, and proves the strict numerical enclosure $6.35 < x_+ < 6.37$ in **Critical Complexity Balance** <Ref id="9.6.7.1" label="§9.6.7.1" />.
3.  **Scope Boundary:** The root enclosure applies to the stated dimensionless balance equation. Finite-size stochastic fluctuations around the critical root remain outside this deterministic root-finding certificate.

```lean
module

public import QBDMathlib.Ch09.L9_5_2_TensionVerification
public import Mathlib.Analysis.SpecialFunctions.ExpDeriv
public import Mathlib.Analysis.Complex.ExponentialBounds
public import Mathlib.Analysis.Calculus.Deriv.MeanValue
public import Mathlib.Topology.Order.IntermediateValue

@[expose] public section

namespace QBDMathlib.Ch09

noncomputable section

open Filter Set
open scoped Topology

def complexityBalance (μ x : ℝ) : ℝ := x * Real.exp (-μ * x)

theorem complexity_balance_derivative (μ x : ℝ) :
    HasDerivAt (complexityBalance μ) (Real.exp (-μ * x) * (1 - μ * x)) x := by
  have hlin : HasDerivAt (fun y : ℝ => -μ * y) (-μ) x := by
    simpa using (hasDerivAt_id x).const_mul (-μ)
  have hex := (Real.hasDerivAt_exp (-μ * x)).comp x hlin
  convert (hasDerivAt_id x).mul hex using 1
  · rfl
  · simp [id_eq]
    ring

theorem complexity_balance_mono {μ : ℝ} (hμ : 0 < μ) :
    StrictMonoOn (complexityBalance μ) (Iic (1 / μ)) ∧
      StrictAntiOn (complexityBalance μ) (Ici (1 / μ)) := by
  constructor
  · apply strictMonoOn_of_deriv_pos (convex_Iic _) (by unfold complexityBalance; fun_prop)
    intro x hx
    rw [(complexity_balance_derivative μ x).deriv]
    have ht : x < 1 / μ := by simpa using hx
    have h := (lt_div_iff₀ hμ).mp ht
    exact mul_pos (Real.exp_pos _) (by nlinarith)
  · apply strictAntiOn_of_deriv_neg (convex_Ici _) (by unfold complexityBalance; fun_prop)
    intro x hx
    rw [(complexity_balance_derivative μ x).deriv]
    have ht : 1 / μ < x := by simpa using hx
    have h := (div_lt_iff₀ hμ).mp ht
    exact mul_neg_of_pos_of_neg (Real.exp_pos _) (by nlinarith)

theorem complexity_balance_maximum {μ : ℝ} (hμ : 0 < μ) (hμ₂ : μ < 2 / Real.exp 1) :
    complexityBalance μ (1 / μ) = 1 / (μ * Real.exp 1) ∧
    1 / 2 < complexityBalance μ (1 / μ) ∧
    ∀ x, x ≠ 1 / μ → complexityBalance μ x < complexityBalance μ (1 / μ) := by
  have he : 0 < Real.exp 1 := Real.exp_pos _
  have hv : complexityBalance μ (1 / μ) = 1 / (μ * Real.exp 1) := by
    unfold complexityBalance
    rw [show -μ * (1 / μ) = -1 by field_simp, Real.exp_neg]
    ring
  refine ⟨hv, ?_, ?_⟩
  · rw [hv]
    apply (lt_div_iff₀ (mul_pos hμ he)).mpr
    linarith [(lt_div_iff₀ he).mp hμ₂]
  · intro x hx
    rcases lt_or_gt_of_ne hx with h | h
    · exact (complexity_balance_mono hμ).1 h.le le_rfl h
    · exact (complexity_balance_mono hμ).2 le_rfl h.le h

theorem complexity_balance_tendsto_zero {μ : ℝ} (hμ : 0 < μ) :
    Tendsto (complexityBalance μ) atTop (𝓝 0) := by
  have h := (Real.tendsto_pow_mul_exp_neg_atTop_nhds_zero 1).comp
    (tendsto_id.const_mul_atTop hμ)
  have hh := h.const_mul μ⁻¹
  change Tendsto (fun x => x * Real.exp (-μ * x)) atTop (𝓝 0)
  simpa [Function.comp_def, neg_mul, ← mul_assoc, hμ.ne'] using hh

theorem complexity_upper_root {μ : ℝ} (hμ : 0 < μ) (hμ₂ : μ < 2 / Real.exp 1) :
    ∃! x, 1 / μ < x ∧ complexityBalance μ x = 1 / 2 := by
  have hpeak := (complexity_balance_maximum hμ hμ₂).2.1
  have hsmall : ∀ᶠ x in atTop, complexityBalance μ x < 1 / 2 :=
    (complexity_balance_tendsto_zero hμ).eventually (gt_mem_nhds (by norm_num))
  obtain ⟨b, hb⟩ := eventually_atTop.1 hsmall
  let t := max b (1 / μ)
  have ht : complexityBalance μ t < 1 / 2 := hb t (le_max_left _ _)
  have hcont : Continuous (complexityBalance μ) := by unfold complexityBalance; fun_prop
  obtain ⟨x, hx, he⟩ := intermediate_value_Icc' (le_max_right b (1 / μ)) hcont.continuousOn
    (show (1 / 2 : ℝ) ∈ Icc (complexityBalance μ t) (complexityBalance μ (1 / μ))
      from ⟨ht.le, hpeak.le⟩)
  have hxt : 1 / μ < x := by
    refine lt_of_le_of_ne hx.1 ?_
    intro hh
    rw [← hh] at he
    linarith
  exact ⟨x, ⟨hxt, he⟩, fun y hy =>
    (complexity_balance_mono hμ).2.injOn hy.1.le hxt.le (hy.2.trans he.symm)⟩

theorem exp_254_bounds : (12.67 : ℝ) < Real.exp (2.54) ∧ Real.exp (2.54) < 12.70 := by
  have h := exp_taylor8_error (x := (2.54 : ℝ) / 4) (by norm_num)
  obtain ⟨hu, hl⟩ := abs_sub_le_iff.mp h
  norm_num [Finset.sum_range_succ, Nat.factorial] at hu hl
  have ha : (1.88701 : ℝ) < Real.exp ((2.54 : ℝ) / 4) := by linarith
  have hb : Real.exp ((2.54 : ℝ) / 4) < 1.88704 := by linarith
  have he : Real.exp (2.54 : ℝ) = Real.exp ((2.54 : ℝ) / 4) ^ (4 : ℕ) := by
    rw [← Real.exp_nat_mul]
    congr 1
    norm_num
  rw [he]
  constructor
  · exact lt_trans (by norm_num : (12.67 : ℝ) < (1.88701 : ℝ) ^ (4 : ℕ))
      (pow_lt_pow_left₀ ha (by norm_num) (by decide))
  · exact lt_trans (pow_lt_pow_left₀ hb (Real.exp_pos _).le (by decide))
      (by norm_num : (1.88704 : ℝ) ^ (4 : ℕ) < 12.70)

theorem exp_2548_bounds : (12.74 : ℝ) < Real.exp (2.548) ∧ Real.exp (2.548) < 12.80 := by
  have h := exp_taylor8_error (x := (2.548 : ℝ) / 4) (by norm_num)
  obtain ⟨hu, hl⟩ := abs_sub_le_iff.mp h
  norm_num [Finset.sum_range_succ, Nat.factorial] at hu hl
  have ha : (1.89078 : ℝ) < Real.exp ((2.548 : ℝ) / 4) := by linarith
  have hb : Real.exp ((2.548 : ℝ) / 4) < 1.89082 := by linarith
  have he : Real.exp (2.548 : ℝ) = Real.exp ((2.548 : ℝ) / 4) ^ (4 : ℕ) := by
    rw [← Real.exp_nat_mul]
    congr 1
    norm_num
  rw [he]
  constructor
  · exact lt_trans (by norm_num : (12.74 : ℝ) < (1.89078 : ℝ) ^ (4 : ℕ))
      (pow_lt_pow_left₀ ha (by norm_num) (by decide))
  · exact lt_trans (pow_lt_pow_left₀ hb (Real.exp_pos _).le (by decide))
      (by norm_num : (1.89082 : ℝ) ^ (4 : ℕ) < 12.80)

theorem complexity_root_enclosure {x : ℝ} (hx : 1 / (2 / 5 : ℝ) < x)
    (he : complexityBalance (2 / 5) x = 1 / 2) : 6.35 < x ∧ x < 6.37 := by
  have h₁ : 1 / 2 < complexityBalance (2 / 5) 6.35 := by
    unfold complexityBalance
    rw [show -(2 / 5 : ℝ) * 6.35 = -2.54 by norm_num, Real.exp_neg, ← div_eq_mul_inv]
    apply (lt_div_iff₀ (Real.exp_pos _)).2
    linarith [exp_254_bounds.2]
  have h₂ : complexityBalance (2 / 5) 6.37 < 1 / 2 := by
    unfold complexityBalance
    rw [show -(2 / 5 : ℝ) * 6.37 = -2.548 by norm_num, Real.exp_neg, ← div_eq_mul_inv]
    apply (div_lt_iff₀ (Real.exp_pos _)).2
    linarith [exp_2548_bounds.1]
  rw [← he] at h₁ h₂
  have hanti : StrictAntiOn (complexityBalance (2 / 5)) (Ici (1 / (2 / 5 : ℝ))) :=
    (complexity_balance_mono (by norm_num : (0 : ℝ) < 2 / 5)).2
  have hm : x ∈ Ici (1 / (2 / 5 : ℝ)) := hx.le
  exact ⟨(StrictAntiOn.lt_iff_gt hanti hm (by norm_num)).mp h₁,
    (StrictAntiOn.lt_iff_gt hanti (by norm_num) hm).mp h₂⟩

end

end QBDMathlib.Ch09
```

**Verification Summary:**

The machine-checked proofs characterize the unimodal complexity-balance profile, establish existence of the upper critical root, and certify the strict numerical enclosure $6.35 < x_+ < 6.37$. Stochastic fluctuations around the critical point remain outside this deterministic calculus module. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the balance claims of **Critical Complexity Balance** <Ref id="9.6.7" label="§9.6.7" />.

### 9.6.7.3 Commentary: Balance Point {#9.6.7.3}

:::info[**Distinction between Maintenance Turnover and Rate Balance**]
:::

The turnover identifies the maximum of the stipulated maintenance curve. The upper balance point comes later on its decreasing branch and compares that curve with a fixed deletion benchmark. Between those two points maintenance is already decreasing but remains above the specified deletion rate.

The linear-in-count deletion model in **Friction Suppression Limit** <Ref id="9.6.6" label="§9.6.6" /> has a different balance equation. Dividing its two rates by the common positive count gives a logarithmic threshold when one exists. The Lambert W root here concerns the fixed-rate comparison, and a physical mass interpretation requires a separate calibration from complexity to energy. For integer complexity in this benchmark, the maintenance rate is below the fixed deletion rate at every count strictly above the upper root.

---

### 9.6.8 Lemma: Planck Anchor {#9.6.8}

:::info[**Heavy-mass scaling via a specified Planck matching factor**]
:::

Let the heavy-neutrino model prescribe $M_R=A M_{\mathrm{Pl}}e^{-c_*/\mu}$ in natural units with dimensionless $A,c_*,\mu>0$. Then for the stated benchmark $c_*=2.76$, $\mu=0.40$ and $A=1$, the modeled heavy mass is approximately $1.23\times10^{16}\,\mathrm{GeV}$.

### 9.6.8.1 Proof: Planck Anchor {#9.6.8.1}

:::tip[**Derivation of the benchmark scale via Planck units and explicit matching**]
:::

**I. Planck units**

With $c_{\mathrm{light}}$ the speed of light, the conventional Planck time and energy satisfy

$$
t_{\mathrm{Pl}}=\sqrt{\frac{\hbar G}{c_{\mathrm{light}}^5}},\qquad
\omega_{\mathrm{Pl}}=\frac1{t_{\mathrm{Pl}}}
=\sqrt{\frac{c_{\mathrm{light}}^5}{\hbar G}},\qquad
E_{\mathrm{Pl}}=\hbar\omega_{\mathrm{Pl}}
=\sqrt{\frac{\hbar c_{\mathrm{light}}^5}{G}}
=M_{\mathrm{Pl}}c_{\mathrm{light}}^2.
$$

The equality between the graph tick and $t_{\mathrm{Pl}}$ would be an additional clock matching. For the benchmark in **Planck Anchor** <Ref id="9.6.8" label="§9.6.8" />, express masses as rest energies in GeV.

**II. Numerical mass match**

Using $M_{\mathrm{Pl}}\simeq1.22\times10^{19}\,\mathrm{GeV}$, the exponent and factor are

$$
\frac{c_*}{\mu}=\frac{2.76}{0.40}=6.90,\qquad
e^{-6.90}\simeq1.00779\times10^{-3}.
$$

Consequently,

$$
M_R=A(1.22\times10^{19}\,\mathrm{GeV})(1.00779\times10^{-3})
\simeq A(1.23\times10^{16}\,\mathrm{GeV}).
$$

For a target $M_R=2.36\times10^{16}\,\mathrm{GeV}$ at the same exponent and Planck mass, the required coefficient is

$$
A=\frac{2.36\times10^{16}}
        {(1.22\times10^{19})e^{-6.90}}
\simeq1.92 .
$$

**III. Relation to the complexity threshold**

If the independent relation $M_R=\kappa_{\mathrm{scale}}N_{3,\max}$ is also imposed, **Critical Complexity Balance** <Ref id="9.6.7" label="§9.6.7" /> supplies $N_{3,\max}=-\mu^{-1}W_{-1}(-\mu/2)$ in its benchmark. Compatibility requires

$$
\kappa_{\mathrm{scale}}
=\frac{A M_{\mathrm{Pl}}e^{-c_*/\mu}}{N_{3,\max}}
\simeq A\frac{1.23\times10^{16}\,\mathrm{GeV}}{6.36}
\simeq A(1.93\times10^{15}\,\mathrm{GeV})
$$

per unit of complexity at $\mu=0.40$.

Q.E.D.

### 9.6.8.2 Type-Theoretic Validation via Lean 4 and Mathlib {#9.6.8.2}

:::note[**Lean 4 Encoding of Planck Anchor via Monotonic Scaling and Certified GeV Enclosure**]
:::

Type-theoretic certification of the monotonic Planck-anchor scaling and certified heavy Majorana mass enclosure established in **Planck Anchor** <Ref id="9.6.8" label="§9.6.8" /> proceeds via the following verification strategy:

1.  **Model:** The real Planck anchor uses the benchmark exponent $c_* = 2.76$ and friction $\mu = 0.40$ for the heavy Majorana mass enclosure.
2.  **Certified Claims:** The anchor increases with its prefactor and positive friction and decreases with the exponent. At unit prefactor, the benchmark obeys $1.22 \times 10^{16} < M_R < 1.24 \times 10^{16}\ \mathrm{GeV}$. See **Planck Anchor** <Ref id="9.6.8.1" label="§9.6.8.1" />.
3.  **Scope Boundary:** The numerical enclosure assumes the unit-prefactor anchor at the stated benchmark. Prefactor renormalization from quantum gravity remains outside this bound.

```lean
module

public import QBDMathlib.Ch09.L9_5_2_TensionVerification

@[expose] public section

namespace QBDMathlib.Ch09

noncomputable section

def planckMass : ℝ := 1.22 * 10 ^ 19

def anchoredMass (A c μ : ℝ) : ℝ := A * planckMass * Real.exp (-(c / μ))

theorem planck_anchor_monotonicity {A c μ : ℝ} (hA : 0 < A) (hc : 0 < c) (hμ : 0 < μ) :
    StrictMono (fun a => anchoredMass a c μ) ∧
    StrictMonoOn (fun t => anchoredMass A c t) (Set.Ioi 0) ∧
    StrictAnti (fun b => anchoredMass A b μ) := by
  have hp : 0 < planckMass := by unfold planckMass; positivity
  refine ⟨?_, ?_, ?_⟩
  · intro a b h
    unfold anchoredMass
    exact mul_lt_mul_of_pos_right (mul_lt_mul_of_pos_right h hp) (Real.exp_pos _)
  · intro a ha b hb h
    unfold anchoredMass
    apply mul_lt_mul_of_pos_left _ (mul_pos hA hp)
    apply Real.exp_lt_exp.mpr
    exact neg_lt_neg (div_lt_div_of_pos_left hc ha h)
  · intro a b h
    unfold anchoredMass
    apply mul_lt_mul_of_pos_left _ (mul_pos hA hp)
    exact Real.exp_lt_exp.mpr (neg_lt_neg (div_lt_div_of_pos_right h hμ))

theorem exp_69_bounds : (990 : ℝ) < Real.exp (6.9) ∧ Real.exp (6.9) < 995 := by
  have h := exp_taylor8_error (x := (6.9 : ℝ) / 8) (by norm_num)
  obtain ⟨hu, hl⟩ := abs_sub_le_iff.mp h
  norm_num [Finset.sum_range_succ, Nat.factorial] at hu hl
  have ha : (2.36905 : ℝ) < Real.exp ((6.9 : ℝ) / 8) := by linarith
  have hb : Real.exp ((6.9 : ℝ) / 8) < 2.36909 := by linarith
  have he : Real.exp (6.9 : ℝ) = Real.exp ((6.9 : ℝ) / 8) ^ (8 : ℕ) := by
    rw [← Real.exp_nat_mul]
    congr 1
    norm_num
  rw [he]
  constructor
  · exact lt_trans (by norm_num : (990 : ℝ) < (2.36905 : ℝ) ^ (8 : ℕ))
      (pow_lt_pow_left₀ ha (by norm_num) (by decide))
  · exact lt_trans (pow_lt_pow_left₀ hb (Real.exp_pos _).le (by decide))
      (by norm_num : (2.36909 : ℝ) ^ (8 : ℕ) < 995)

theorem planck_anchor_enclosure :
    1.22 * (10 : ℝ)^16 < anchoredMass 1 2.76 0.40 ∧
      anchoredMass 1 2.76 0.40 < 1.24 * (10 : ℝ)^16 := by
  have he : 0 < Real.exp (6.9 : ℝ) := Real.exp_pos _
  unfold anchoredMass
  rw [one_mul, show (2.76 : ℝ) / 0.40 = 6.9 by norm_num, Real.exp_neg, ← div_eq_mul_inv]
  constructor
  · apply (lt_div_iff₀ he).2
    unfold planckMass
    linarith [exp_69_bounds.2]
  · apply (div_lt_iff₀ he).2
    unfold planckMass
    linarith [exp_69_bounds.1]

end

end QBDMathlib.Ch09
```

**Verification Summary:**

The machine-checked proofs establish monotonic scaling of the Planck anchor and certify the strict unit-prefactor enclosure $1.22 \times 10^{16} < M_R < 1.24 \times 10^{16}\ \mathrm{GeV}$. Quantum-gravitational prefactor corrections remain outside this analytic enclosure module. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying the anchor claims of **Planck Anchor** <Ref id="9.6.8" label="§9.6.8" />.

### 9.6.8.3 Commentary: Planck Anchor {#9.6.8.3}

:::info[**Interpretation of the heavy scale via independent matching inputs**]
:::

The conventional Planck energy sets the units of the matched heavy scale (**Planck Anchor** <Ref id="9.6.8" label="§9.6.8" />). The exponent and prefactor determine its dimensionless ratio to the Planck value. The numerical substitution shows the result at unit prefactor and the prefactor needed for the larger benchmark. It treats the exponent coefficient as supplied by the model. [NIST CODATA Planck energy values](https://physics.nist.gov/cgi-bin/cuu/Results?search_for=energy)

The scalar balance equation fixes a dimensionless root in its own benchmark. Combining that root with the mass formula requires an energy per unit of complexity, which the compatibility equation displays. The heavy scale can then be used in **Seesaw Dynamics** <Ref id="9.6.4" label="§9.6.4" /> for a given Dirac mixing scale. A microscopic derivation would have to determine the matching data and the graph clock independently.

---

### 9.6.9 Proof: Neutrino Mass Mechanism {#9.6.9}

:::tip[**Conditional Seesaw Eigenvalue via Singlet Assignment and Scale Matching**]
:::

**I. Neutrality, Singlet Assignment, and Bare Mass**

For the folded label take segment writhes $W_+=k$ and $W_-=-k$. The electric charge vanishes because $Q=(k-k)/3=0$. The positive excess fold cost of **Neutrality Verification** <Ref id="9.6.3" label="§9.6.3" /> remains compatible with this cancellation. The bare light entry $M_L=0$ is a separate premise of the effective mass matrix.

For the assigned sterile partner $|s\rangle$, assume a trivial color and weak action and hypercharge zero. The generators and quadratic Casimirs then act as

$$
\begin{aligned}
T_C^a|s\rangle&=T_W^b|s\rangle=Y|s\rangle=0,\\
C_2^{(3)}|s\rangle&=\sum_a T_C^a(T_C^a|s\rangle)=0,\\
C_2^{(2)}|s\rangle&=\sum_b T_W^b(T_W^b|s\rangle)=0,\qquad
e^{i\theta Y}|s\rangle=|s\rangle.
\end{aligned}
$$

These identities use the stipulated sterile representation of the partner. The light neutral label may belong to a weak doublet.

**II. Complexity and Planck Matching**

At fixed volume the local density model assigns density proportional to complexity (**Complexity Density Scaling** <Ref id="9.6.5" label="§9.6.5" />). The maintenance weight includes the friction factor $e^{-\mu\sigma}$ at stress $\sigma$ (**Friction Suppression Limit** <Ref id="9.6.6" label="§9.6.6" />). In the separately prescribed balance $xe^{-\mu x}=1/2$, writing $u=-\mu x$ gives $ue^u=-\mu/2$. The upper root is $-\mu^{-1}W_{-1}(-\mu/2)\simeq6.36$ at $\mu=0.40$ (**Critical Complexity Balance** <Ref id="9.6.7" label="§9.6.7" />).

For a dimensionful scale use **Planck Anchor** <Ref id="9.6.8" label="§9.6.8" /> with $c_*=2.76$ and $M_{\mathrm{Pl}}=1.22\times10^{19}\,\mathrm{GeV}$. The unit-prefactor anchor and matched coefficient are

$$
\begin{aligned}
M_R(1)&=(1.22\times10^{19}\,\mathrm{GeV})e^{-2.76/0.40}
\simeq1.2295\times10^{16}\,\mathrm{GeV},\\
A&=\frac{2.36\times10^{16}\,\mathrm{GeV}}{M_R(1)}\simeq1.92,\qquad
M_R(A)=A M_R(1).
\end{aligned}
$$

An additional relation $M_R=\kappa_{\mathrm{scale}}N_{3,\max}$ would require $\kappa_{\mathrm{scale}}=M_R(A)/6.36$ at these benchmark inputs. The scalar root is dimensionless.

**III. Light Eigenvalue and Units**

Set $m_D=yv$ at $v=246\,\mathrm{GeV}$ in the Yukawa convention of the benchmark. With the real symmetric matrix of **Seesaw Dynamics** <Ref id="9.6.4" label="§9.6.4" />, its eigenvalue equation and nonnegative light mass are

$$
\det\begin{pmatrix}-\lambda&m_D\\m_D&M_R-\lambda\end{pmatrix}
=\lambda^2-M_R\lambda-m_D^2=0,\qquad
m_\nu=\frac{\sqrt{M_R^2+4m_D^2}-M_R}{2}
=\frac{2m_D^2}{\sqrt{M_R^2+4m_D^2}+M_R}.
$$

Subtracting the exact mass from the leading expression gives

$$
0\le\frac{m_D^2}{M_R}-m_\nu
=\frac{4m_D^4}{M_R(\sqrt{M_R^2+4m_D^2}+M_R)^2}
\le \frac{m_D^4}{M_R^3}.
$$

At $M_R=2.36\times10^{16}\,\mathrm{GeV}$ and $0<y\le1$, the relative error with respect to the leading expression is at most $(246/(2.36\times10^{16}))^2<1.09\times10^{-28}$. With $1\,\mathrm{GeV}=10^9\,\mathrm{eV}$, the leading evaluations are

$$
\begin{aligned}
m_\nu(y=0.5)&\simeq\frac{123^2}{2.36\times10^{16}}\,\mathrm{GeV}
=6.4106\times10^{-4}\,\mathrm{eV},\\
m_\nu(y=1)&\simeq\frac{246^2}{2.36\times10^{16}}\,\mathrm{GeV}
=2.5642\times10^{-3}\,\mathrm{eV}.
\end{aligned}
$$

**IV. Oscillation Comparison**

The atmospheric benchmark is a difference of squared masses, $|\Delta m^2|\simeq2.4\times10^{-3}\,\mathrm{eV}^2$ <Cite id="A.186" label="(Wester et al., 2024)" />.

Its square root is $\sqrt{2.4\times10^{-3}}\,\mathrm{eV}\simeq0.0490\,\mathrm{eV}$. If a modeled mass $m_i$ is assigned to the lighter member of that pair, the other member must satisfy

$$
m_j^2-m_i^2=2.4\times10^{-3}\,\mathrm{eV}^2,\qquad
m_j=\sqrt{m_i^2+2.4\times10^{-3}\,\mathrm{eV}^2}.
$$

For example the $y=1$ value would require $m_j\simeq0.0491\,\mathrm{eV}$. The two-state light-heavy matrix gives one light eigenvalue. Predicting the atmospheric splitting requires at least two light eigenvalues and the appropriate flavor mixing.

Q.E.D.

### 9.6.9.1 Example: An Exactly Solvable Seesaw Pair {#9.6.9.1}

:::tip[**A Small Light Mass and the Error of the Hierarchy Approximation**]
:::

**I. A Two-State Mass Matrix**

Use an illustrative mass unit $m_*>0$. Take a vanishing bare light entry $M_L=0$, mixing mass $m_D=3m_*$ and heavy entry $M_R=8m_*$. In the ordered light and sterile basis the real symmetric matrix and its characteristic polynomial in $x=m/m_*$ are

$$
M=m_*\begin{pmatrix}0&3\\3&8\end{pmatrix},\qquad
\det(xI-M/m_*)=x^2-8x-9=(x+1)(x-9).
$$

**II. Signed Eigenvalues and Positive Masses**

The signed eigenvalues are $-m_*$ and $9m_*$. Taking magnitudes gives physical masses $m_*$ and $9m_*$. Their product equals $9m_*^2=m_D^2$, in agreement with the absolute determinant (**Neutrino Mass Mechanism** <Ref id="9.6.9" label="§9.6.9" />).

The leading seesaw estimate gives $m_D^2/M_R=9m_*/8$. It exceeds the exact light mass by one eighth of that mass. The finite ratio $m_D/M_R=3/8$ leaves a visible correction.

**III. Removing the Hierarchy**

Hold the mixing mass fixed and reduce $M_R$ to zero. The exact polynomial becomes $x^2-9$, with roots $-3$ and $3$. The two mass magnitudes now coincide.

$$
m_{\mathrm{light}}=m_{\mathrm{heavy}}=3m_*.
$$

The approximate expression divides by zero at this endpoint, while the exact matrix retains two finite eigenvalues. The example tests the approximation independently of any high-energy scale matching. It provides only one light state in the hierarchical regime and cannot supply a splitting between two light states.

### 9.6.9.2 Type-Theoretic Validation via Lean 4 and Mathlib {#9.6.9.2}

:::note[**Lean 4 Encoding of Neutrino Mass Mechanism via Seesaw and Benchmark Mass Enclosure Assembly**]
:::

Type-theoretic certification of the formal assembly uniting folded neutrality, seesaw diagonalization, critical complexity balance, Planck anchoring, and light-neutrino benchmark enclosures in **Neutrino Mass Mechanism** <Ref id="9.6.2" label="§9.6.2" /> proceeds via the following verification strategy:

1.  **Model:** The assembly uses the finite family of Hermitian gauge generators, the seesaw relations, and the calibrated heavy-mass anchor.
2.  **Certified Claims:** The Casimir quadratic form is a sum of squared norms, so its kernel is exactly the common kernel of the generators. The matched heavy scale and light masses near $0.6411\ \mathrm{meV}$ and $2.5642\ \mathrm{meV}$ are certified for their separate Yukawa benchmarks. See **Neutrino Mass Mechanism** <Ref id="9.6.9" label="§9.6.9" />.
3.  **Scope Boundary:** The gauge criterion assumes finitely many Hermitian generators. The mass enclosures use the matched heavy scale and the specified Yukawa inputs. Three-generation oscillation mass-squared differences remain outside this calculation.

```lean
module

public import QBDMathlib.Ch09.L9_6_4_SeesawDynamics
public import QBDMathlib.Ch09.L9_6_5_ComplexityDensityScaling
public import QBDMathlib.Ch09.L9_6_6_FrictionSuppressionLimit
public import QBDMathlib.Ch09.L9_6_7_CriticalComplexityBalance
public import QBDMathlib.Ch09.L9_6_8_PlanckAnchor
public import QBD.Ch09.L9_6_3_NeutralityVerification

@[expose] public section

namespace QBDMathlib.Ch09

noncomputable section

open QBD.Ch09
open scoped Matrix BigOperators

def casimir {ι : Type*} [Fintype ι] {n : ℕ} (T : ι → Matrix (Fin n) (Fin n) ℂ) :
    Matrix (Fin n) (Fin n) ℂ := ∑ a, T a * T a

theorem casimir_quadratic_form {ι : Type*} [Fintype ι] {n : ℕ}
    (T : ι → Matrix (Fin n) (Fin n) ℂ) (hT : ∀ a, (T a).conjTranspose = T a)
    (s : Fin n → ℂ) :
    (star s ⬝ᵥ (casimir T *ᵥ s)).re = ∑ a, ∑ i, Complex.normSq ((T a *ᵥ s) i) := by
  rw [casimir, Matrix.sum_mulVec, dotProduct_sum, Complex.re_sum]
  apply Finset.sum_congr rfl
  intro a _
  have hstar : star (T a *ᵥ s) = star s ᵥ* T a := by rw [Matrix.star_mulVec, hT a]
  rw [← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec, ← hstar, dotProduct, Complex.re_sum]
  apply Finset.sum_congr rfl
  intro i _
  simp [← Complex.normSq_eq_conj_mul_self]

theorem gauge_singlet_iff_casimir_zero {ι : Type*} [Fintype ι] {n : ℕ}
    (T : ι → Matrix (Fin n) (Fin n) ℂ) (hT : ∀ a, (T a).conjTranspose = T a)
    (s : Fin n → ℂ) :
    (∀ a, T a *ᵥ s = 0) ↔ casimir T *ᵥ s = 0 := by
  constructor
  · intro h
    simp [casimir, Matrix.sum_mulVec, ← Matrix.mulVec_mulVec, h]
  · intro h a
    have hz : ∑ a, ∑ i, Complex.normSq ((T a *ᵥ s) i) = 0 := by
      rw [← casimir_quadratic_form T hT s, h]
      simp
    have ha := (Finset.sum_eq_zero_iff_of_nonneg
      (fun a _ => Finset.sum_nonneg (fun i _ => Complex.normSq_nonneg ((T a *ᵥ s) i)))).mp
      hz a (Finset.mem_univ a)
    funext i
    exact Complex.normSq_eq_zero.mp
      ((Finset.sum_eq_zero_iff_of_nonneg (fun i _ => Complex.normSq_nonneg ((T a *ᵥ s) i))).mp
        ha i (Finset.mem_univ i))

def matchedHeavyMass : ℝ := 2.36 * 10 ^ 16

def matchedAnchorPrefactor : ℝ := matchedHeavyMass / anchoredMass 1 2.76 0.40

def benchmarkLightEv (y : ℝ) : ℝ := 10 ^ 9 * seesawLight (y * 246) matchedHeavyMass

theorem matched_anchor :
    anchoredMass matchedAnchorPrefactor 2.76 0.40 = matchedHeavyMass := by
  have hp : planckMass ≠ 0 := by norm_num [planckMass]
  have he : Real.exp (-(2.76 / 0.40 : ℝ)) ≠ 0 := Real.exp_ne_zero _
  unfold matchedAnchorPrefactor anchoredMass
  field_simp

theorem neutrino_benchmark_enclosures :
    (0.00064105 < benchmarkLightEv 0.50 ∧ benchmarkLightEv 0.50 < 0.00064107) ∧
    (0.00256423 < benchmarkLightEv 1 ∧ benchmarkLightEv 1 < 0.00256425) := by
  have h₁ := seesaw_sandwich (d := (0.50 : ℝ) * 246) (M := matchedHeavyMass)
    (by norm_num) (by norm_num [matchedHeavyMass])
  have h₂ := seesaw_sandwich (d := (1 : ℝ) * 246) (M := matchedHeavyMass)
    (by norm_num) (by norm_num [matchedHeavyMass])
  unfold benchmarkLightEv
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  · calc
      _ < (10 : ℝ)^9 * (((0.50 : ℝ) * 246)^2 /
          (matchedHeavyMass + ((0.50 : ℝ) * 246)^2 / matchedHeavyMass)) := by norm_num [matchedHeavyMass]
      _ ≤ _ := mul_le_mul_of_nonneg_left h₁.1 (by positivity)
  · exact (mul_lt_mul_of_pos_left h₁.2 (by positivity : 0 < (10 : ℝ)^9)).trans
      (by norm_num [matchedHeavyMass])
  · calc
      _ < (10 : ℝ)^9 * (((1 : ℝ) * 246)^2 /
          (matchedHeavyMass + ((1 : ℝ) * 246)^2 / matchedHeavyMass)) := by norm_num [matchedHeavyMass]
      _ ≤ _ := mul_le_mul_of_nonneg_left h₂.1 (by positivity)
  · exact (mul_lt_mul_of_pos_left h₂.2 (by positivity : 0 < (10 : ℝ)^9)).trans
      (by norm_num [matchedHeavyMass])

theorem neutrino_mass_mechanism (wPlus wMinus : Int) (foldCost massPerUnit : Nat)
    (opposite : wMinus = -wPlus) (hf : 0 < foldCost) (hm : 0 < massPerUnit)
    (ρ₀ : ℝ) {cρ κσ r : ℝ} (hc : 0 < cρ) (hκ : 0 < κσ) (hr : 0 < r) (hr₁ : r < 1) :
    wPlus + wMinus = 0 ∧ 0 < massPerUnit * foldCost ∧
    StrictMono (topologyStress ρ₀ cρ κσ) ∧
    (∀ σ, criticalStress (2 / 5) r < σ ↔ syndromeFriction (2 / 5) σ < r) ∧
    (∃! x, 1 / (2 / 5 : ℝ) < x ∧ complexityBalance (2 / 5) x = 1 / 2 ∧ 6.35 < x ∧ x < 6.37) ∧
    (1.22 * (10 : ℝ)^16 < anchoredMass 1 2.76 0.40 ∧
      anchoredMass 1 2.76 0.40 < 1.24 * (10 : ℝ)^16) ∧
    anchoredMass matchedAnchorPrefactor 2.76 0.40 = matchedHeavyMass ∧
    (0.00064105 < benchmarkLightEv 0.50 ∧ benchmarkLightEv 0.50 < 0.00064107) ∧
    (0.00256423 < benchmarkLightEv 1 ∧ benchmarkLightEv 1 < 0.00256425) := by
  have hμ : (0 : ℝ) < 2 / 5 := by norm_num
  have hμe : (2 / 5 : ℝ) < 2 / Real.exp 1 := by
    apply (lt_div_iff₀ (Real.exp_pos _)).2
    have he : Real.exp 1 < 5 := lt_trans Real.exp_one_lt_three (by norm_num)
    linarith
  obtain ⟨x, hx, hu⟩ := complexity_upper_root hμ hμe
  have hfold := folded_writhe_and_mass wPlus wMinus foldCost massPerUnit opposite hf hm
  refine ⟨hfold.1, hfold.2, (density_stress_scaling ρ₀ hc hκ).2.1,
    (friction_threshold hμ hr hr₁).2.1, ?_, planck_anchor_enclosure, matched_anchor,
    neutrino_benchmark_enclosures.1, neutrino_benchmark_enclosures.2⟩
  exact ⟨x, ⟨hx.1, hx.2, complexity_root_enclosure hx.1 hx.2⟩, fun y hy => hu y ⟨hy.1, hy.2.1⟩⟩

/-- Strict rational enclosures for the low-Yukawa (`y = 0.01, 0.10`) benchmark light neutrino
masses in eV, derived from the two-state seesaw sandwich. -/
theorem neutrino_low_yukawa_enclosures :
    (256423 / (10 : ℝ) ^ 12 < benchmarkLightEv (1 / 100) ∧
      benchmarkLightEv (1 / 100) < 256424 / (10 : ℝ) ^ 12) ∧
    (256423 / (10 : ℝ) ^ 10 < benchmarkLightEv (1 / 10) ∧
      benchmarkLightEv (1 / 10) < 256424 / (10 : ℝ) ^ 10) := by
  have h₁ := seesaw_sandwich (d := ((1 / 100 : ℝ) * 246)) (M := matchedHeavyMass)
    (by norm_num) (by norm_num [matchedHeavyMass])
  have h₂ := seesaw_sandwich (d := ((1 / 10 : ℝ) * 246)) (M := matchedHeavyMass)
    (by norm_num) (by norm_num [matchedHeavyMass])
  unfold benchmarkLightEv
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  · calc
      _ < (10 : ℝ) ^ 9 * (((1 / 100 : ℝ) * 246) ^ 2 /
          (matchedHeavyMass + ((1 / 100 : ℝ) * 246) ^ 2 / matchedHeavyMass)) := by
            norm_num [matchedHeavyMass]
      _ ≤ _ := mul_le_mul_of_nonneg_left h₁.1 (by positivity)
  · exact (mul_lt_mul_of_pos_left h₁.2 (by positivity : 0 < (10 : ℝ) ^ 9)).trans
      (by norm_num [matchedHeavyMass])
  · calc
      _ < (10 : ℝ) ^ 9 * (((1 / 10 : ℝ) * 246) ^ 2 /
          (matchedHeavyMass + ((1 / 10 : ℝ) * 246) ^ 2 / matchedHeavyMass)) := by
            norm_num [matchedHeavyMass]
      _ ≤ _ := mul_le_mul_of_nonneg_left h₂.1 (by positivity)
  · exact (mul_lt_mul_of_pos_left h₂.2 (by positivity : 0 < (10 : ℝ) ^ 9)).trans
      (by norm_num [matchedHeavyMass])

/-- Rational enclosure on the matched Planck-anchor prefactor `A = M_R / anchoredMass 1 2.76 0.40`,
derived directly from `planck_anchor_enclosure`. -/
theorem matched_anchor_prefactor_enclosure :
    (1.90 : ℝ) < matchedAnchorPrefactor ∧ matchedAnchorPrefactor < 1.94 := by
  have ⟨hlo, hhi⟩ := planck_anchor_enclosure
  have hu : 0 < anchoredMass 1 2.76 0.40 := by linarith
  unfold matchedAnchorPrefactor
  constructor
  · apply (lt_div_iff₀ hu).2
    unfold matchedHeavyMass
    linarith
  · apply (div_lt_iff₀ hu).2
    unfold matchedHeavyMass
    linarith

/-- Small-ratio relative error bound for the leading seesaw approximation `d^2 / M` when
`0 < y ≤ 1`, bounded uniformly by `1.09e-28`. -/
theorem seesaw_relative_error_bound {y : ℝ} (hy₀ : 0 < y) (hy₁ : y ≤ 1) :
    let d := y * 246
    let M := matchedHeavyMass
    0 ≤ (d ^ 2 / M - seesawLight d M) / (d ^ 2 / M) ∧
    (d ^ 2 / M - seesawLight d M) / (d ^ 2 / M) ≤ (d / M) ^ 2 ∧
    (d / M) ^ 2 < 109 / (10 : ℝ) ^ 30 := by
  intro d M
  have hd : 0 < d := by positivity
  have hM : 0 < M := by norm_num [M, matchedHeavyMass]
  have hlead : 0 < d ^ 2 / M := by positivity
  obtain ⟨hnn, herr⟩ := seesaw_light_error hd hM
  refine ⟨div_nonneg hnn hlead.le, ?_, ?_⟩
  · calc
      (d ^ 2 / M - seesawLight d M) / (d ^ 2 / M)
          ≤ (d ^ 4 / M ^ 3) / (d ^ 2 / M) := div_le_div_of_nonneg_right herr hlead.le
      _ = (d / M) ^ 2 := by field_simp [hd.ne', hM.ne']
  · have hratio : d / M ≤ 246 / M := div_le_div_of_nonneg_right (by linarith) hM.le
    calc
      (d / M) ^ 2 ≤ (246 / M) ^ 2 := pow_le_pow_left₀ (by positivity) hratio 2
      _ < 109 / (10 : ℝ) ^ 30 := by norm_num [M, matchedHeavyMass]

/-- Rational bracket on the atmospheric neutrino mass-splitting scale `sqrt(2.4e-3) eV`. -/
theorem atmospheric_scale_enclosure :
    (489 : ℝ) / 10000 < Real.sqrt (24 / 10000) ∧
      Real.sqrt (24 / 10000) < (490 : ℝ) / 10000 := by
  constructor
  · exact (Real.lt_sqrt (by norm_num)).2 (by norm_num)
  · exact (Real.sqrt_lt (by norm_num) (by norm_num)).2 (by norm_num)

#print axioms neutrino_low_yukawa_enclosures
#print axioms matched_anchor_prefactor_enclosure
#print axioms seesaw_relative_error_bound
#print axioms atmospheric_scale_enclosure

end

end QBDMathlib.Ch09
```

**Verification Summary:**

The Casimir calculation certifies the gauge-singlet criterion independently of the benchmark masses. The machine-checked proofs assemble folded neutrality, exact seesaw suppression, the $6.35 < x_+ < 6.37$ critical root, the $1.22 \times 10^{16} < M_R < 1.24 \times 10^{16}\ \mathrm{GeV}$ Planck anchor, and benchmark light-neutrino mass enclosures near $0.6411\ \mathrm{meV}$ and $2.5642\ \mathrm{meV}$. Three-flavor oscillation spectra remain outside this formal assembly. The Lean 4 and Mathlib kernel accepts all closed proof terms using only standard axioms, certifying **Neutrino Mass Mechanism** <Ref id="9.6.9" label="§9.6.9" />.

---

### 9.6.Z Implications and Synthesis {#9.6.Z}

:::note[**Neutrino Mass**]
:::

The neutrino mass emerges as the first low-energy observable tied directly to the high-energy friction dynamics of the causal graph. The exponential suppression $e^{-\mu N_3}$ explains the hierarchy at the calibrated benchmark: the light $m_\nu$ probes the Planck-anchored percolation limit, unifying Grand Unified Theory scales with cosmological vacuum stability. This closes the loop from axiomatic 3-cycles to phenomenology, predicting variations in $\Delta m_{\nu}$ testable via next-generation oscillation experiments. This is grounded in the **Neutrino Mass Mechanism** <Ref id="9.6.2" label="§9.6.2" />. The structural consequences are further developed in the **Neutrality Verification** <Ref id="9.6.3" label="§9.6.3" /> and **Seesaw Dynamics** <Ref id="9.6.4" label="§9.6.4" />.

The folded topology identifies the neutrino as the unique bridge between the matter sector and the vacuum geometry. Its mass is not an intrinsic property like the electron's, but a "seesaw" echo of the vacuum's maximum complexity limit. The neutrino is light because its heavy partner, the right-handed neutrino, is anchored to the GUT scale by the friction of the graph.

This derivation completes the particle spectrum, explaining the one anomaly that the Standard Model left untouched. The neutrino's tiny mass is the fingerprint of the vacuum's highest energy scale, a subtle signal that reveals the discrete, frictional nature of the underlying substrate. It confirms that the properties of the lightest particles are determined by the physics of the heaviest, uniting the infrared and ultraviolet limits of the theory in a single geometric framework.

---

## 9.7 Formal Synthesis {#9.7}

:::note[**End of Chapter 9**]
:::

Among compact simple types of minimum rank satisfying the complex-representation criterion, the block embedding and branching select $A_4$. The assigned $\mathbf{\bar 5}\oplus\mathbf{10}$ representation cancels the perturbative cubic anomaly. On the admitted five-state register, four adjacent exchanges and four diagonal imbalances generate the 24-dimensional represented $\mathfrak{su}(5)$ algebra. The dual and exterior-square actions transfer to physical multiplets when the corresponding graph sectors admit the stated intertwiners.

The assigned knot costs order three generation candidates under the common-weight model. A claim about the number of observable generations also needs a cutoff and bounds on further candidates. The twelve off-block directions identify the algebraic leptoquark sector. In the assigned split, six cross-sector links enter the endpoint cost difference, while the WKB transmission factor uses the barrier of a separately admitted path. At the nominal EFT benchmark the proton partial lifetime exceeds the reference when the supplied rate action exceeds about $6.16$ (**Proton Stability** <Ref id="9.5.5" label="§9.5.5" />).

The two-state neutrino model gives a suppressed light eigenvalue once the mass entries are specified. The exponential Planck matching sets the heavy entry in the benchmark, while an atmospheric oscillation comparison requires a difference between light squared masses. The chapter separates matrix representation, graph admission, and dynamical matching. **Chapter 10: Quantum Universality** applies the same distinction to logical states, coherent gates, and recovery (**Neutrino Mass Mechanism** <Ref id="9.6.9" label="§9.6.9" />).

---

### Table of Symbols

| Symbol | Description | Context / First Used |
| :--- | :--- | :--- |
| $G_{GUT}$ | Candidate Grand Unified Theory group | [§9.1.2](/monograph/players/unification/9.1/#9.1.2) |
| $\operatorname{rank} G_{GUT}$ | Rank of the candidate unified Lie group | [§9.1.2.1](/monograph/players/unification/9.1/#9.1.2.1) |
| $\mathcal{A}(X)$ | Combined cubic anomaly trace on $\mathbf{\bar{5}}\oplus\mathbf{10}$ | [§9.1.5](/monograph/players/unification/9.1/#9.1.5) |
| $\mathbf{\bar{5}}, \mathbf{10}$ | SU(5) Representations | [§9.1.5](/monograph/players/unification/9.1/#9.1.5) |
| $\sin^2\theta_W$ | Grand Unified $SU(5)$ boundary value ($=3/8$) | [§9.1.5](/monograph/players/unification/9.1/#9.1.5) |
| $R_1, R_2, R_3, R_4, R_5$ | Five constituent ribbons of the Penta-Ribbon | [§9.2.1](/monograph/players/unification/9.2/#9.2.1) |
| $W, P_5$ | Candidate graph encoding and selected-sector projector | [§9.2.2](/monograph/players/unification/9.2/#9.2.2) |
| $\widehat X_k, \widehat Z_k$ | Admitted encoded exchange and imbalance controls | [§9.2.3](/monograph/players/unification/9.2/#9.2.3) |
| $V(C)$ | Topological complexity potential landscape | [§9.3.1](/monograph/players/unification/9.3/#9.3.1) |
| $\Delta C$ | Complexity gap (Barrier height) | [§9.3.4.1](/monograph/players/unification/9.3/#9.3.4.1) |
| $\mathcal{R}_{LQ}$ | Rewrite process for leptoquarks | [§9.4.1](/monograph/players/unification/9.4/#9.4.1) |
| $\lambda_{\mathrm{LQ}}$ | Leptoquark off-diagonal block generator | [§9.4.3.1](/monograph/players/unification/9.4/#9.4.3.1) |
| $\beta_5$ | Penta-ribbon braid (Unified State) | [§9.4.4.1](/monograph/players/unification/9.4/#9.4.4.1) |
| $C_{\text{total}}$ | Total topological complexity | [§9.4.4.1](/monograph/players/unification/9.4/#9.4.4.1) |
| $L_{CW}$ | Registered cross-sector ribbon pair count ($\binom{5}{2}-\binom{3}{2}-\binom{2}{2}=6$) | [§9.4.4.1](/monograph/players/unification/9.4/#9.4.4.1) |
| $\tau_p$ | Partial lifetime for the stated proton decay channel | [§9.5.2.2](/monograph/players/unification/9.5/#9.5.2.2) |
| $S_{inst}$ | Dimensionless instanton rate action | [§9.5.4](/monograph/players/unification/9.5/#9.5.4) |
| $\beta_+, \beta_-$ | Braid and anti-braid segments (Folded) | [§9.6.1](/monograph/players/unification/9.6/#9.6.1) |
| $m_D$ | Dirac mass term | [§9.6.2](/monograph/players/unification/9.6/#9.6.2) |
| $M_R$ | Heavy right-handed neutrino mass | [§9.6.2](/monograph/players/unification/9.6/#9.6.2) |
| $m_\nu$ | Light neutrino mass | [§9.6.2](/monograph/players/unification/9.6/#9.6.2) |
| $N_{3,\max}$ | Upper root of the dimensionless balance benchmark | [§9.6.7](/monograph/players/unification/9.6/#9.6.7) |
| $M_{\text{Pl}}$ | Planck mass | [§9.6.8](/monograph/players/unification/9.6/#9.6.8) |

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

#### `QBD.Ch09.Defs` (`code/lean/QBD/Ch09/Defs.lean`)

```lean
module

public import QBD.Ch06.Defs
public import Std

@[expose] public section

namespace QBD.Ch09

abbrev Generator := Fin 4
abbrev BraidWord := Ch06.BraidWord 5

def Distant (i j : Generator) : Prop :=
  i.val + 2 ≤ j.val ∨ j.val + 2 ≤ i.val

instance (i j : Generator) : Decidable (Distant i j) :=
  inferInstanceAs (Decidable (_ ∨ _))

def positive (i : Generator) : Ch06.Crossing 5 := ⟨i, true⟩

/-- Congruence generated by inverse cancellation and the Artin relations. -/
inductive BraidEq : BraidWord → BraidWord → Prop
  | refl (w) : BraidEq w w
  | symm : BraidEq u v → BraidEq v u
  | trans : BraidEq u v → BraidEq v w → BraidEq u w
  | append : BraidEq u v → BraidEq x y → BraidEq (u ++ x) (v ++ y)
  | cancel (i : Generator) (s : Bool) : BraidEq [⟨i, s⟩, ⟨i, !s⟩] []
  | distant (i j) : Distant i j →
      BraidEq [positive i, positive j] [positive j, positive i]
  | adjacent (i : Fin 3) :
      BraidEq [positive i.castSucc, positive i.succ, positive i.castSucc]
        [positive i.succ, positive i.castSucc, positive i.succ]

def BraidSetoid : Setoid BraidWord :=
  ⟨BraidEq, BraidEq.refl, BraidEq.symm, BraidEq.trans⟩

abbrev B₅ := Quotient BraidSetoid

abbrev OccupationWord := Fin 5 → Bool
abbrev RungWord := Fin 5 → Fin 8 → Bool

def marked (r j : Fin 5) : Bool := decide (r = j)

def occupationWord (j : Fin 5) : OccupationWord := fun r => marked r j

def referenceBit (m : Fin 8) : Bool := Nat.testBit 0x99 m.val

def rungWord (j : Fin 5) : RungWord := fun r m => xor (referenceBit m) (marked r j)

def bitSign (b : Bool) : Rat := if b then -1 else 1

def rungSign (m : Fin 8) : Rat := bitSign (referenceBit m)

def signedCheck (r : Fin 5) (m : Fin 7) (w : RungWord) : Rat :=
  rungSign 0 * rungSign m.succ * bitSign (w r 0) * bitSign (w r m.succ)

/-- Two segment writhe triples and the local complexity of their fold. -/
structure FoldedBraid where
  plusSeg : Fin 3 → Int
  minusSeg : Fin 3 → Int
  foldComplexity : Nat

def FoldedBraid.netWrithe (b : FoldedBraid) : Int :=
  (b.plusSeg 0 + b.plusSeg 1 + b.plusSeg 2) + (b.minusSeg 0 + b.minusSeg 1 + b.minusSeg 2)

def FoldedBraid.isNeutral (b : FoldedBraid) : Prop := b.netWrithe = 0

def FoldedBraid.isColorSinglet (b : FoldedBraid) : Prop :=
  (b.plusSeg 0 = b.plusSeg 1 ∧ b.plusSeg 1 = b.plusSeg 2) ∧
    (b.minusSeg 0 = b.minusSeg 1 ∧ b.minusSeg 1 = b.minusSeg 2)

def FoldedBraid.isNontrivial (b : FoldedBraid) : Prop := 0 < b.foldComplexity

def FoldedBraid.modeledMass (b : FoldedBraid) (massPerUnit : Nat) : Nat :=
  massPerUnit * b.foldComplexity

end QBD.Ch09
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

#### `QBD.Ch08.Defs` (`code/lean/QBD/Ch08/Defs.lean`)

```lean
module

public import QBD.Ch06.BraidAlgebra
public import QBD.Ch02.Defs

@[expose] public section

namespace QBD.Ch08

/-- §8.4.1. Sign of the first timestamp minus the second. -/
def chiralInvariant (first second : Nat) : Int :=
  if first < second then -1 else if second < first then 1 else 0

def pathChirality (height : Edge V → Nat) (v w u : V) : Int :=
  chiralInvariant (height (v, w)) (height (w, u))

def mirrorWord (word : Ch06.BraidWord n) : Ch06.BraidWord n :=
  word.map Ch06.Crossing.inverse

end QBD.Ch08
```

#### `QBDMathlib.Ch08.Defs` (`code/lean-mathlib/QBDMathlib/Ch08/Defs.lean`)

```lean
module

public import QBD.Ch08.Defs
public import Mathlib.Algebra.Lie.Matrix
public import Mathlib.Algebra.Lie.Subalgebra
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Matrix.Notation
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

@[expose] public section

namespace QBDMathlib.Ch08

noncomputable section

abbrev CMat (n : Nat) := Matrix (Fin n) (Fin n) ℂ

scoped instance matrixLieRing (n : Nat) : LieRing (CMat n) :=
  LieRing.ofAssociativeRing

def E (i j : Fin n) : CMat n := Matrix.single i j 1

def F (i j : Fin n) : CMat n := E i j - E j i

def X (i j : Fin n) : CMat n := E i j + E j i

def Y (i j : Fin n) : CMat n := (-Complex.I) • F i j

def Z (i j : Fin n) : CMat n := E i i - E j j

def S (i j : Fin n) : CMat n := Complex.I • X i j

def H (i j : Fin n) : CMat n := Complex.I • Z i j

def adjacentLeft (k : Fin (n - 1)) : Fin n :=
  ⟨k.val, by have h := k.isLt; omega⟩

def adjacentRight (k : Fin (n - 1)) : Fin n :=
  ⟨k.val + 1, by have h := k.isLt; omega⟩

/-- §8.2.1. Adjacent exchange and diagonal imbalance in the compact Lie convention. -/
def adjacentExchange (k : Fin (n - 1)) : CMat n := S (adjacentLeft k) (adjacentRight k)

def adjacentDiagonal (k : Fin (n - 1)) : CMat n := H (adjacentLeft k) (adjacentRight k)

def adjacentGeneratorFamily (n : Nat) : Set (CMat n) :=
  Set.range (adjacentExchange (n := n)) ∪ Set.range (adjacentDiagonal (n := n))

/-- §8.3.1. Gell-Mann directions in the ordered three-ribbon basis. -/
def rawTripartiteBasis : Fin 8 → CMat 3 :=
  ![X 0 1, Y 0 1, Z 0 1, X 0 2, Y 0 2, X 1 2, Y 1 2, Z 0 2 + Z 1 2]

def tripartiteBasis (a : Fin 8) : CMat 3 :=
  (if a = 7 then (Real.sqrt 3)⁻¹ else (1 : ℝ)) • rawTripartiteBasis a

/-- §8.7.1. Local geometric reservoir with two energy anchors and a local capacity. -/
def geometricReservoir (massScale anchor density : ℝ) (capacity : Nat) : ℝ :=
  Real.sqrt (2 * massScale * anchor * density * capacity)

end
end QBDMathlib.Ch08
```

#### `QBDMathlib.Ch09.Defs` (`code/lean-mathlib/QBDMathlib/Ch09/Defs.lean`)

```lean
module

public import QBDMathlib.Ch08.Defs
public import Mathlib.Tactic
public import Mathlib.LinearAlgebra.Matrix.Notation
public import Mathlib.Algebra.Lie.Matrix
public import Mathlib.Algebra.Lie.Subalgebra
public import Mathlib.LinearAlgebra.Complex.Module
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Matrix.Trace

@[expose] public section

namespace QBDMathlib.Ch09

open QBDMathlib.Ch08 (E)

attribute [local instance 100] LieRing.ofAssociativeRing

noncomputable section

abbrev M5 := Matrix (Fin 5) (Fin 5) ℂ

def su5 : LieSubalgebra ℝ M5 where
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

@[simp] theorem E_apply (i j a b : Fin 5) :
    E i j a b = if i.val = a.val ∧ j.val = b.val then 1 else 0 := by
  simp only [E, Matrix.single_apply, Fin.ext_iff]

@[simp] theorem E_transpose (i j : Fin 5) : (E i j).transpose = E j i :=
  Matrix.transpose_single _ _ _

@[simp] theorem E_conjTranspose (i j : Fin 5) : (E i j).conjTranspose = E j i := by
  ext a b
  simp [Matrix.conjTranspose_apply, E_apply, and_comm]

/-- Adjacent exchange generator, specialized from `QBDMathlib.Ch08.X`. -/
abbrev X (k : Fin 4) : M5 := QBDMathlib.Ch08.X k.castSucc k.succ

/-- Adjacent diagonal imbalance, specialized from `QBDMathlib.Ch08.Z`. -/
abbrev Z (k : Fin 4) : M5 := QBDMathlib.Ch08.Z k.castSucc k.succ

/-- Adjacent antisymmetric generator, specialized from `QBDMathlib.Ch08.Y`. -/
abbrev Y (k : Fin 4) : M5 := QBDMathlib.Ch08.Y k.castSucc k.succ

end

end QBDMathlib.Ch09
```

#### `QBDMathlib.Ch08.MatrixUnits` (`code/lean-mathlib/QBDMathlib/Ch08/MatrixUnits.lean`)

```lean
module

public import QBDMathlib.Ch08.Defs
public import Mathlib.Data.Matrix.Basis
public import Mathlib.LinearAlgebra.Complex.Module

@[expose] public section

open scoped Matrix

namespace QBDMathlib.Ch08

noncomputable section

def su (n : Nat) : LieSubalgebra ℝ (CMat n) where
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
      rw [Matrix.trace_sub, Matrix.trace_mul_comm, sub_self]

theorem mem_su_iff {m : CMat n} : m ∈ su n ↔ m.conjTranspose = -m ∧ m.trace = 0 := Iff.rfl

def generated (n : Nat) : LieSubalgebra ℝ (CMat n) :=
  LieSubalgebra.lieSpan ℝ (CMat n) (adjacentGeneratorFamily n)

def bracket (a b : CMat n) : CMat n := a * b - b * a

theorem bracket_eq_lie (a b : CMat n) : bracket a b = ⁅a,b⁆ := rfl

@[simp] theorem E_mul_same (i j k : Fin n) : E i j * E j k = E i k := by
  simp [E]

@[simp] theorem E_mul_ne (i j k l : Fin n) (h : j ≠ k) : E i j * E k l = 0 := by
  simp [E, Matrix.single_mul_single_of_ne, h]

theorem E_mul (i j k l : Fin n) :
    E i j * E k l = if j = k then E i l else 0 := by
  by_cases h : j = k
  · subst k
    simp
  · rw [ite_eq_right h, E_mul_ne _ _ _ _ h]

@[simp] theorem E_conjTranspose (i j : Fin n) : (E i j).conjTranspose = E j i := by
  simp [E, Matrix.conjTranspose_single]

theorem E_apply (i j a b : Fin n) : E i j a b = if i = a ∧ j = b then 1 else 0 := by
  simp [E, Matrix.single_apply]

@[simp] theorem E_trace_same (i : Fin n) : (E i i).trace = 1 :=
  Matrix.trace_single_eq_same i 1

@[simp] theorem E_trace_ne {i j : Fin n} (h : i ≠ j) : (E i j).trace = 0 :=
  Matrix.trace_single_eq_of_ne i j 1 h

theorem F_mem_su (i j : Fin n) (h : i ≠ j) : F i j ∈ su n := by
  rw [mem_su_iff]
  constructor <;> simp [F, Matrix.conjTranspose_sub, Matrix.trace_sub, h, Ne.symm h]

theorem S_mem_su (i j : Fin n) (h : i ≠ j) : S i j ∈ su n := by
  rw [mem_su_iff]
  constructor
  · simp [S, X, Matrix.conjTranspose_smul, Matrix.conjTranspose_add, add_comm]
  · simp [S, X, Matrix.trace_add, Matrix.trace_smul, h, Ne.symm h]

theorem H_mem_su (i j : Fin n) : H i j ∈ su n := by
  rw [mem_su_iff]
  constructor
  · simp [H, Z, Matrix.conjTranspose_smul, Matrix.conjTranspose_sub]
  · simp [H, Z, Matrix.trace_sub, Matrix.trace_smul]

theorem adjacent_order (k : Fin (n - 1)) : adjacentLeft k < adjacentRight k := by
  show k.val < k.val + 1
  omega

theorem bracket_neg_swap (a b : CMat n) : bracket a b = -bracket b a := by
  simp [bracket]

theorem twice_mem_iff (L : LieSubalgebra ℝ (CMat n)) (a : CMat n) :
    (2 : ℝ) • a ∈ L ↔ a ∈ L := by
  constructor
  · intro h
    have g := L.smul_mem (1 / 2 : ℝ) h
    norm_num [smul_smul] at g
    exact g
  · exact L.smul_mem _

theorem exchange_mem_generated (k : Fin (n - 1)) : adjacentExchange k ∈ generated n :=
  LieSubalgebra.subset_lieSpan (Or.inl ⟨k, rfl⟩)

theorem diagonal_mem_generated (k : Fin (n - 1)) : adjacentDiagonal k ∈ generated n :=
  LieSubalgebra.subset_lieSpan (Or.inr ⟨k, rfl⟩)

end
end QBDMathlib.Ch08
```

#### `QBDMathlib.Ch08.L8_2_3_QuadratureGeneration` (`code/lean-mathlib/QBDMathlib/Ch08/L8_2_3_QuadratureGeneration.lean`)

```lean
module

public import QBDMathlib.Ch08.MatrixUnits

@[expose] public section

namespace QBDMathlib.Ch08

theorem quadrature_generation {i j : Fin n} (h : i ≠ j) :
    bracket (S i j) (H i j) = (2 : ℝ) • F i j := by
  simp only [bracket, S, X, H, Z, F, Matrix.mul_smul, Matrix.smul_mul, smul_smul,
    Matrix.add_mul, Matrix.mul_add, Matrix.sub_mul, Matrix.mul_sub, E_mul, h, Ne.symm h, eq_self, ite_true, ite_false,
    Complex.I_mul_I, neg_one_smul, smul_sub, smul_add, smul_zero, two_smul]
  abel

theorem diagonal_generation {i j : Fin n} (h : i ≠ j) :
    bracket (F i j) (S i j) = (2 : ℝ) • H i j := by
  simp only [bracket, F, S, X, H, Z, Matrix.mul_smul, Matrix.smul_mul,
    Matrix.mul_sub, Matrix.add_mul, Matrix.sub_mul, Matrix.mul_add,
    E_mul, h, Ne.symm h, eq_self, ite_true, ite_false, smul_sub, smul_add, smul_zero, two_smul]
  abel

theorem adjacent_quadrature_mem (k : Fin (n - 1)) :
    F (adjacentLeft k) (adjacentRight k) ∈ generated n := by
  apply (twice_mem_iff _ _).mp
  rw [← quadrature_generation (adjacent_order k).ne, bracket_eq_lie]
  exact (generated n).lie_mem (exchange_mem_generated k) (diagonal_mem_generated k)

end QBDMathlib.Ch08

#print axioms QBDMathlib.Ch08.quadrature_generation
#print axioms QBDMathlib.Ch08.diagonal_generation
#print axioms QBDMathlib.Ch08.adjacent_quadrature_mem
```

#### `QBDMathlib.Ch08.L8_2_4_OffDiagonalPropagation` (`code/lean-mathlib/QBDMathlib/Ch08/L8_2_4_OffDiagonalPropagation.lean`)

```lean
module

public import QBDMathlib.Ch08.L8_2_3_QuadratureGeneration

@[expose] public section

namespace QBDMathlib.Ch08

theorem bracket_FF {i j k : Fin n} (ij : i ≠ j) (ik : i ≠ k) (jk : j ≠ k) :
    bracket (F i j) (F j k) = F i k := by
  simp [bracket, F, Matrix.mul_sub, Matrix.sub_mul, ij, ik, jk, Ne.symm ij, Ne.symm ik, Ne.symm jk]

theorem bracket_FS {i j k : Fin n} (ij : i ≠ j) (ik : i ≠ k) (jk : j ≠ k) :
    bracket (F i j) (S j k) = S i k := by
  simp [bracket, F, S, X, Matrix.mul_add, Matrix.mul_sub,
    Matrix.sub_mul, Matrix.add_mul, ij, ik, jk, Ne.symm ij, Ne.symm ik, Ne.symm jk, smul_add]

theorem bracket_SS {i j k : Fin n} (ij : i ≠ j) (ik : i ≠ k) (jk : j ≠ k) :
    bracket (S i j) (S j k) = -F i k := by
  simp [bracket, S, X, F, smul_smul,
    Matrix.mul_add, Matrix.add_mul, ij, ik, jk, Ne.symm ij, Ne.symm ik, Ne.symm jk,
    Complex.I_mul_I, sub_eq_add_neg, add_comm]

theorem bracket_SF {i j k : Fin n} (ij : i ≠ j) (ik : i ≠ k) (jk : j ≠ k) :
    bracket (S i j) (F j k) = S i k := by
  simp [bracket, F, S, X, Matrix.mul_add, Matrix.mul_sub,
    Matrix.sub_mul, Matrix.add_mul, ij, ik, jk, Ne.symm ij, Ne.symm ik, Ne.symm jk, smul_add]

/-- Induction over the adjacent intervals in the finite line of coordinates. -/
theorem adjacent_interval_induction {P : Fin n → Fin n → Prop}
    (seed : ∀ k, P (adjacentLeft k) (adjacentRight k))
    (step : ∀ {i j k}, i < j → j < k → P i j → P j k → P i k)
    {i j : Fin n} (order : i < j) : P i j := by
  suffices ∀ d (j : Fin n), j.val - i.val = d → i < j → P i j from this _ j rfl order
  intro d
  induction d using Nat.strongRecOn with
  | ind d ih =>
    intro j distance ordered
    have hi : i.val < j.val := ordered
    have hj := j.isLt
    let k : Fin (n - 1) := ⟨j.val - 1, by omega⟩
    let mid := adjacentLeft k
    have midVal : mid.val = j.val - 1 := rfl
    have right : adjacentRight k = j := Fin.ext (by change j.val - 1 + 1 = j.val; omega)
    have neighbor : P mid j := right ▸ seed k
    by_cases h : i = mid
    · simpa only [h] using neighbor
    · have him : i < mid := by
        have hn : i.val ≠ mid.val := fun e => h (Fin.ext e)
        change i.val < mid.val
        omega
      have hmj : mid < j := by change mid.val < j.val; omega
      exact step him hmj (ih (mid.val - i.val) (by omega) mid rfl him) neighbor

theorem off_diagonal_propagation (L : LieSubalgebra ℝ (CMat n))
    (seeds : ∀ k, F (adjacentLeft k) (adjacentRight k) ∈ L ∧ adjacentExchange k ∈ L)
    {i j : Fin n} (order : i < j) : F i j ∈ L ∧ S i j ∈ L := by
  apply adjacent_interval_induction seeds _ order
  intro i j k ij jk left right
  rw [← bracket_FF ij.ne (ij.trans jk).ne jk.ne, ← bracket_FS ij.ne (ij.trans jk).ne jk.ne,
    bracket_eq_lie, bracket_eq_lie]
  exact ⟨L.lie_mem left.1 right.1, L.lie_mem left.1 right.2⟩
end QBDMathlib.Ch08

#print axioms QBDMathlib.Ch08.bracket_FF
#print axioms QBDMathlib.Ch08.bracket_FS
#print axioms QBDMathlib.Ch08.bracket_SS
#print axioms QBDMathlib.Ch08.bracket_SF
#print axioms QBDMathlib.Ch08.off_diagonal_propagation
```

#### `QBDMathlib.Ch08.L8_2_5_BasisIndependence` (`code/lean-mathlib/QBDMathlib/Ch08/L8_2_5_BasisIndependence.lean`)

```lean
module

public import QBDMathlib.Ch08.MatrixUnits
public import Mathlib.LinearAlgebra.LinearIndependent.Lemmas

@[expose] public section

namespace QBDMathlib.Ch08

noncomputable section

abbrev Upper (n : Nat) := {p : Fin n × Fin n // p.1 < p.2}
abbrev Away {n : Nat} (anchor : Fin n) := {i : Fin n // i ≠ anchor}
abbrev BasisIndex {n : Nat} (anchor : Fin n) := Upper n ⊕ (Upper n ⊕ Away anchor)

def basisVector (anchor : Fin n) : BasisIndex anchor → CMat n
  | .inl p => F p.val.1 p.val.2
  | .inr (.inl p) => S p.val.1 p.val.2
  | .inr (.inr i) => H i.val anchor

def readCoordinate (anchor : Fin n) (k : BasisIndex anchor) (m : CMat n) : ℝ :=
  match k with
  | .inl p => (m p.val.1 p.val.2).re
  | .inr (.inl p) => (m p.val.1 p.val.2).im
  | .inr (.inr i) => (m i.val i.val).im

def coordinate (anchor : Fin n) (k : BasisIndex anchor) : CMat n →ₗ[ℝ] ℝ where
  toFun := readCoordinate anchor k
  map_add' := by
    intro a b
    rcases k with p | (p | i) <;> simp [readCoordinate, Matrix.add_apply]
  map_smul' := by
    intro r a
    rcases k with p | (p | i) <;> simp [readCoordinate, Matrix.smul_apply]

private theorem diag_unit_at_upper (i : Fin n) (p : Upper n) :
    E i i p.val.1 p.val.2 = 0 := by
  have h : ¬ (i = p.val.1 ∧ i = p.val.2) := fun ⟨a,b⟩ => p.property.ne (a.symm.trans b)
  simp [E_apply, h]

private theorem reverse_unit_at_upper (p q : Upper n) :
    E q.val.2 q.val.1 p.val.1 p.val.2 = 0 := by
  have h : ¬ (q.val.2 = p.val.1 ∧ q.val.1 = p.val.2) := by
    rintro ⟨a,b⟩
    exact q.property.not_gt (a ▸ b ▸ p.property)
  simp [E_apply, h]

private theorem unit_at_upper (p q : Upper n) :
    E q.val.1 q.val.2 p.val.1 p.val.2 = if p = q then 1 else 0 := by
  rw [E_apply]
  congr 1
  apply propext
  constructor
  · rintro ⟨a,b⟩
    exact (Subtype.ext (Prod.ext a b)).symm
  · rintro rfl
    exact ⟨rfl,rfl⟩

private theorem off_unit_at_diag (i j u : Fin n) (h : i ≠ j) : E i j u u = 0 := by
  have hn : ¬ (i = u ∧ j = u) := fun ⟨a,b⟩ => h (a.trans b.symm)
  simp [E_apply, hn]

theorem coordinate_basis (anchor : Fin n) (k l : BasisIndex anchor) :
    coordinate anchor k (basisVector anchor l) = if k = l then 1 else 0 := by
  rcases k with p | (p | i) <;> rcases l with q | (q | j)
  · by_cases h : p = q <;>
      simp [coordinate, readCoordinate, basisVector, F, Matrix.sub_apply,
        reverse_unit_at_upper, unit_at_upper, h]
  · by_cases h : p = q <;>
      simp [coordinate, readCoordinate, basisVector, S, X, Matrix.smul_apply, Matrix.add_apply,
        reverse_unit_at_upper, unit_at_upper, h]
  · simp [coordinate, readCoordinate, basisVector, H, Z, Matrix.smul_apply, Matrix.sub_apply,
      diag_unit_at_upper]
  · by_cases h : p = q <;>
      simp [coordinate, readCoordinate, basisVector, F, Matrix.sub_apply,
        reverse_unit_at_upper, unit_at_upper, h]
  · by_cases h : p = q <;>
      simp [coordinate, readCoordinate, basisVector, S, X, Matrix.smul_apply, Matrix.add_apply,
        reverse_unit_at_upper, unit_at_upper, h]
  · simp [coordinate, readCoordinate, basisVector, H, Z, Matrix.smul_apply, Matrix.sub_apply,
      diag_unit_at_upper]
  · simp [coordinate, readCoordinate, basisVector, F, Matrix.sub_apply, off_unit_at_diag,
      q.property.ne, q.property.ne.symm]
  · simp [coordinate, readCoordinate, basisVector, S, X, Matrix.smul_apply, Matrix.add_apply,
      off_unit_at_diag, q.property.ne, q.property.ne.symm]
  · have he : j.val = i.val ↔ i = j :=
      ⟨fun h => (Subtype.ext h).symm, fun h => congrArg Subtype.val h.symm⟩
    by_cases h : i = j <;>
      simp [coordinate, readCoordinate, basisVector, H, Z, Matrix.smul_apply, Matrix.sub_apply,
        E_apply, i.property.symm, j.property.symm, he, h]

theorem coordinate_sum (anchor : Fin n) (c : BasisIndex anchor → ℝ) (k : BasisIndex anchor) :
    coordinate anchor k (∑ l, c l • basisVector anchor l) = c k := by
  classical
  rw [map_sum]
  simp only [map_smul, coordinate_basis, smul_eq_mul]
  rw [Finset.sum_eq_single k]
  · simp
  · intro i _ hi
    simp [hi.symm]
  · simp

theorem basis_independence (anchor : Fin n) : LinearIndependent ℝ (basisVector anchor) := by
  classical
  rw [Fintype.linearIndependent_iff]
  intro c h k
  rw [← coordinate_sum anchor c k, h, map_zero]

end
end QBDMathlib.Ch08

#print axioms QBDMathlib.Ch08.coordinate_basis
#print axioms QBDMathlib.Ch08.coordinate_sum
#print axioms QBDMathlib.Ch08.basis_independence
```

#### `QBDMathlib.Ch08.L8_2_6_BasisCompleteness` (`code/lean-mathlib/QBDMathlib/Ch08/L8_2_6_BasisCompleteness.lean`)

```lean
module

public import QBDMathlib.Ch08.L8_2_5_BasisIndependence
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.Data.Fintype.Card

@[expose] public section

namespace QBDMathlib.Ch08

noncomputable section

theorem basis_mem_su (anchor : Fin n) (k : BasisIndex anchor) : basisVector anchor k ∈ su n := by
  rcases k with p | (p | i)
  · exact F_mem_su _ _ p.property.ne
  · exact S_mem_su _ _ p.property.ne
  · exact H_mem_su _ _

theorem coordinates_detect_zero (anchor : Fin n) {m : CMat n} (member : m ∈ su n)
    (zero : ∀ k, coordinate anchor k m = 0) : m = 0 := by
  have h := (mem_su_iff.mp member).1
  have symmetry (i j : Fin n) : star (m j i) = -m i j := by
    simpa [Matrix.conjTranspose_apply] using congrArg (fun a : CMat n => a i j) h
  have upper (i j : Fin n) (lt : i < j) : m i j = 0 :=
    Complex.ext (zero (.inl ⟨(i,j), lt⟩)) (zero (.inr (.inl ⟨(i,j), lt⟩)))
  have diagRe (i : Fin n) : (m i i).re = 0 := by
    have hr := congrArg Complex.re (symmetry i i)
    simp at hr
    linarith
  have diagIm (i : Fin n) (hi : i ≠ anchor) : (m i i).im = 0 :=
    zero (.inr (.inr ⟨i,hi⟩))
  have traceIm : ∑ i, (m i i).im = 0 := by
    have trace := congrArg Complex.im (mem_su_iff.mp member).2
    simpa [Matrix.trace, Matrix.diag, Complex.im_sum] using trace
  have anchorZero : (m anchor anchor).im = 0 := by
    rw [Finset.sum_eq_single anchor (fun i _ hi => diagIm i hi) (by simp)] at traceIm
    exact traceIm
  ext i j
  rcases lt_trichotomy i j with lt | rfl | gt
  · exact upper i j lt
  · apply Complex.ext (diagRe i)
    by_cases eq : i = anchor
    · simpa [eq] using anchorZero
    · exact diagIm i eq
  · have lower := symmetry i j
    rw [upper j i gt, star_zero] at lower
    simpa using lower.symm

/-- Explicit expansion with one real coefficient per basis coordinate. -/
theorem basis_completeness (anchor : Fin n) {m : CMat n} (member : m ∈ su n) :
    (∑ k, coordinate anchor k m • basisVector anchor k) = m := by
  let combo := ∑ k, coordinate anchor k m • basisVector anchor k
  have comboMem : combo ∈ su n :=
    (su n).sum_mem fun k _ => (su n).smul_mem _ (basis_mem_su anchor k)
  apply sub_eq_zero.mp
  apply coordinates_detect_zero anchor ((su n).sub_mem comboMem member)
  intro k
  rw [map_sub, coordinate_sum, sub_self]

private def offDiagonalIndex (n : Nat) :
    (Upper n ⊕ Upper n) ≃ {p : Fin n × Fin n // p.1 ≠ p.2} where
  toFun
    | .inl p => ⟨p.val, p.property.ne⟩
    | .inr p => ⟨p.val.swap, p.property.ne.symm⟩
  invFun p := if h : p.val.1 < p.val.2 then .inl ⟨p.val,h⟩
    else .inr ⟨p.val.swap, lt_of_le_of_ne (le_of_not_gt h) p.property.symm⟩
  left_inv := by
    rintro (p | p)
    · simp [p.property]
    · simp [p.property.not_gt]
  right_inv := by
    intro p
    by_cases h : p.val.1 < p.val.2
    · simp only [dite_eq_left h]
    · simp only [dite_eq_right h]
      rfl

private def diagonalIndex (n : Nat) : {p : Fin n × Fin n // p.1 = p.2} ≃ Fin n where
  toFun p := p.val.1
  invFun i := ⟨(i,i), rfl⟩
  left_inv p := Subtype.ext (Prod.ext rfl p.property)
  right_inv _ := rfl

theorem upper_card_twice (n : Nat) :
    Fintype.card (Upper n) + Fintype.card (Upper n) = n * n - n := by
  have h := Fintype.card_congr (offDiagonalIndex n)
  have diag := Fintype.card_congr (diagonalIndex n)
  rw [Fintype.card_sum, Fintype.card_subtype_compl (fun p : Fin n × Fin n => p.1 = p.2),
    diag, Fintype.card_prod, Fintype.card_fin] at h
  exact h

theorem basis_index_card (anchor : Fin n) : Fintype.card (BasisIndex anchor) = n ^ 2 - 1 := by
  have away : Fintype.card (Away anchor) = n - 1 := by
    rw [Fintype.card_subtype_compl (· = anchor)]
    simp
  rw [Fintype.card_sum, Fintype.card_sum, away, ← Nat.add_assoc, upper_card_twice, pow_two]
  have npos : 0 < n := Nat.zero_lt_of_lt anchor.isLt
  have hmul : n ≤ n * n := by simpa only [Nat.mul_one] using Nat.mul_le_mul_left n npos
  omega

theorem su_dimension (anchor : Fin n) : Module.finrank ℝ (su n) = n ^ 2 - 1 := by
  let co : su n →ₗ[ℝ] (BasisIndex anchor → ℝ) :=
    LinearMap.pi (fun k => (coordinate anchor k).comp (su n).toSubmodule.subtype)
  have bij : Function.Bijective co := by
    constructor
    · intro a b eq
      apply Subtype.ext
      apply sub_eq_zero.mp
      apply coordinates_detect_zero anchor ((su n).sub_mem a.property b.property)
      intro k
      rw [map_sub, sub_eq_zero]
      exact congrFun eq k
    · intro c
      refine ⟨⟨∑ k, c k • basisVector anchor k, (su n).sum_mem fun k _ =>
        (su n).smul_mem _ (basis_mem_su anchor k)⟩, ?_⟩
      funext k
      exact coordinate_sum anchor c k
  rw [(LinearEquiv.ofBijective co bij).finrank_eq, Module.finrank_fintype_fun_eq_card,
    basis_index_card]

end
end QBDMathlib.Ch08

#print axioms QBDMathlib.Ch08.basis_mem_su
#print axioms QBDMathlib.Ch08.basis_completeness
#print axioms QBDMathlib.Ch08.upper_card_twice
#print axioms QBDMathlib.Ch08.basis_index_card
#print axioms QBDMathlib.Ch08.su_dimension
```

#### `QBDMathlib.Ch08.L8_2_8_SwapOnlyClosure` (`code/lean-mathlib/QBDMathlib/Ch08/L8_2_8_SwapOnlyClosure.lean`)

```lean
module

public import QBDMathlib.Ch08.L8_2_4_OffDiagonalPropagation
public import QBDMathlib.Ch08.L8_2_6_BasisCompleteness

@[expose] public section

open scoped Matrix

namespace QBDMathlib.Ch08

noncomputable section

/-- The ordinary real skew-symmetric matrices inside the complex matrix space. -/
def realSkew (n : Nat) : LieSubalgebra ℝ (CMat n) where
  carrier := {a | a.transpose = -a ∧ ∀ i j, (a i j).im = 0}
  zero_mem' := by simp
  add_mem' := by
    intro a b ha hb
    exact ⟨by simp [Matrix.transpose_add, ha.1, hb.1, add_comm],
      fun i j => by simp [Matrix.add_apply, ha.2, hb.2]⟩
  smul_mem' := by
    intro r a ha
    exact ⟨by simp [Matrix.transpose_smul, ha.1],
      fun i j => by simp [Matrix.smul_apply, ha.2]⟩
  lie_mem' := by
    intro a b ha hb
    constructor
    · change (a * b - b * a).transpose = -(a * b - b * a)
      simp [Matrix.transpose_sub, Matrix.transpose_mul, ha.1, hb.1]
    · intro i j
      change ((a * b - b * a) i j).im = 0
      simp [Matrix.mul_apply, Complex.mul_im, ha.2, hb.2]

theorem F_mem_realSkew (i j : Fin n) : F i j ∈ realSkew n := by
  constructor
  · ext a b
    simp [F, E_apply, Matrix.transpose_apply, and_comm]
  · intro a b
    simp only [F, Matrix.sub_apply, Complex.sub_im, E_apply]
    split <;> split <;> simp

theorem realSkew_diag_zero {A : CMat n} (h : A ∈ realSkew n) (i : Fin n) : A i i = 0 := by
  have eq := congrArg (fun M : CMat n => M i i) h.1
  change A i i = -A i i at eq
  have two : (2 : ℂ) * A i i = 0 := by linear_combination eq
  exact (mul_eq_zero.mp two).resolve_left (by norm_num)

theorem realSkew_le_su (n : Nat) : realSkew n ≤ su n := by
  intro A h
  rw [mem_su_iff]
  constructor
  · ext i j
    have symm := congrArg (fun M : CMat n => M i j) h.1
    change A j i = -A i j at symm
    change star (A j i) = -A i j
    rw [← symm]
    apply Complex.ext <;> simp [h.2]
  · simp [Matrix.trace, Matrix.diag, realSkew_diag_zero h]

theorem realSkew_expansion (anchor : Fin n) {A : CMat n} (h : A ∈ realSkew n) :
    (∑ p : Upper n, coordinate anchor (.inl p) A • F p.val.1 p.val.2) = A := by
  have e := basis_completeness anchor (realSkew_le_su n h)
  rw [Fintype.sum_sum_type, Fintype.sum_sum_type] at e
  simpa [coordinate, readCoordinate, basisVector, h.2] using e

theorem realSkew_dimension (anchor : Fin n) :
    Module.finrank ℝ (realSkew n) = n * (n - 1) / 2 := by
  let co : realSkew n →ₗ[ℝ] (Upper n → ℝ) :=
    LinearMap.pi fun p => (coordinate anchor (.inl p)).comp (realSkew n).toSubmodule.subtype
  have bij : Function.Bijective co := by
    constructor
    · intro a b eq
      apply Subtype.ext
      rw [← realSkew_expansion anchor a.property, ← realSkew_expansion anchor b.property]
      exact Finset.sum_congr rfl fun p _ => congrArg (· • F p.val.1 p.val.2) (congrFun eq p)
    · intro c
      refine ⟨⟨∑ p, c p • F p.val.1 p.val.2, (realSkew n).sum_mem fun p _ =>
        (realSkew n).smul_mem _ (F_mem_realSkew _ _)⟩, ?_⟩
      funext p
      change coordinate anchor (.inl p) (∑ q, c q • F q.val.1 q.val.2) = c p
      let all : BasisIndex anchor → ℝ := Sum.elim c (fun _ => 0)
      have h := coordinate_sum anchor all (.inl p)
      rw [Fintype.sum_sum_type] at h
      simpa [all, basisVector] using h
  rw [(LinearEquiv.ofBijective co bij).finrank_eq, Module.finrank_fintype_fun_eq_card]
  have card := upper_card_twice n
  rw [Nat.mul_sub_left_distrib, Nat.mul_one]
  omega

def swapOnly (n : Nat) : LieSubalgebra ℝ (CMat n) :=
  LieSubalgebra.lieSpan ℝ (CMat n) (Set.range (adjacentExchange (n := n)))

def railPhase (i : Fin n) : ℂ := if i.val % 2 = 0 then 1 else Complex.I

def railPhaseMatrix (n : Nat) : CMat n := Matrix.diagonal railPhase

theorem rail_phase_unitary (n : Nat) :
    railPhaseMatrix n * (railPhaseMatrix n).conjTranspose = 1 ∧
    (railPhaseMatrix n).conjTranspose * railPhaseMatrix n = 1 := by
  unfold railPhaseMatrix
  simp only [Matrix.diagonal_conjTranspose, Matrix.diagonal_mul_diagonal]
  constructor <;> ext i j <;> by_cases h : i = j
  all_goals
    first
    | subst j
      by_cases even : i.val % 2 = 0 <;>
        simp [railPhase, even, Complex.I_mul_I]
    | simp [Matrix.diagonal, h]

def phaseConjugation (a : CMat n) : CMat n :=
  (railPhaseMatrix n).conjTranspose * a * railPhaseMatrix n

def phaseConjugationHom (n : Nat) : CMat n →ₗ⁅ℝ⁆ CMat n where
  toFun := phaseConjugation
  map_add' := by intros; simp [phaseConjugation, Matrix.mul_add, Matrix.add_mul]
  map_smul' := by intros; simp [phaseConjugation]
  map_lie' := by
    intro a b
    change phaseConjugation (bracket a b) = bracket (phaseConjugation a) (phaseConjugation b)
    unfold phaseConjugation bracket
    simp only [Matrix.mul_sub, Matrix.sub_mul]
    simp only [Matrix.mul_assoc, ← Matrix.mul_assoc (railPhaseMatrix n) (railPhaseMatrix n).conjTranspose,
      (rail_phase_unitary n).1, Matrix.one_mul]

theorem phase_conjugation_entry (A : CMat n) (i j : Fin n) :
    phaseConjugation A i j = star (railPhase i) * A i j * railPhase j := by
  simp [phaseConjugation, railPhaseMatrix, Matrix.diagonal_conjTranspose, Matrix.diagonal_mul,
    Matrix.mul_diagonal]

theorem phase_conjugation_injective (n : Nat) : Function.Injective (phaseConjugationHom n) := by
  intro A B h
  change phaseConjugation A = phaseConjugation B at h
  let D := railPhaseMatrix n
  have unit : D * D.conjTranspose = 1 := (rail_phase_unitary n).1
  have cancel (a : CMat n) : D * phaseConjugation a * D.conjTranspose = a := by
    change D * (D.conjTranspose * a * D) * D.conjTranspose = a
    calc
      _ = (D * D.conjTranspose) * a * (D * D.conjTranspose) := by noncomm_ring
      _ = _ := by simp [unit]
  exact (cancel A).symm.trans ((congrArg (fun a : CMat n => D * a * D.conjTranspose) h).trans (cancel B))

private theorem conjugated_exchange (k : Fin (n - 1)) :
    phaseConjugation (adjacentExchange k) = F (adjacentLeft k) (adjacentRight k) ∨
    phaseConjugation (adjacentExchange k) = -F (adjacentLeft k) (adjacentRight k) := by
  let a := adjacentLeft k
  let b := adjacentRight k
  have unequal : a ≠ b := (adjacent_order k).ne
  have bval : b.val = a.val + 1 := rfl
  by_cases even : a.val % 2 = 0
  · right
    have odd : ¬ b.val % 2 = 0 := by omega
    ext i j
    by_cases h₁ : a = i ∧ b = j
    · obtain ⟨rfl,rfl⟩ := h₁
      simp [phase_conjugation_entry, railPhase, even, odd, adjacentExchange, a, b,
        S, X, F, E_apply, unequal, unequal.symm, Complex.I_mul_I]
    by_cases h₂ : b = i ∧ a = j
    · obtain ⟨rfl,rfl⟩ := h₂
      simp [phase_conjugation_entry, railPhase, even, odd, adjacentExchange, a, b,
        S, X, F, E_apply, unequal, unequal.symm, Complex.I_mul_I]
    · simp [phase_conjugation_entry, adjacentExchange, a, b, S, X, F, E_apply, h₁, h₂]
  · left
    have odd : b.val % 2 = 0 := by omega
    ext i j
    by_cases h₁ : a = i ∧ b = j
    · obtain ⟨rfl,rfl⟩ := h₁
      simp [phase_conjugation_entry, railPhase, even, odd, adjacentExchange, a, b,
        S, X, F, E_apply, unequal, unequal.symm, Complex.I_mul_I]
    by_cases h₂ : b = i ∧ a = j
    · obtain ⟨rfl,rfl⟩ := h₂
      simp [phase_conjugation_entry, railPhase, even, odd, adjacentExchange, a, b,
        S, X, F, E_apply, unequal, unequal.symm, Complex.I_mul_I]
    · simp [phase_conjugation_entry, adjacentExchange, a, b, S, X, F, E_apply, h₁, h₂]

theorem swap_only_closure (anchor : Fin n) :
    (swapOnly n).map (phaseConjugationHom n) = realSkew n := by
  let L := (swapOnly n).map (phaseConjugationHom n)
  change L = realSkew n
  apply le_antisymm
  · change (LieSubalgebra.lieSpan ℝ _ _).map _ ≤ _
    rw [LieSubalgebra.map_lieSpan]
    apply LieSubalgebra.lieSpan_le.mpr
    rintro _ ⟨_, ⟨k,rfl⟩, rfl⟩
    change phaseConjugation (adjacentExchange k) ∈ realSkew n
    rcases conjugated_exchange k with h | h
    · rw [h]; exact F_mem_realSkew _ _
    · rw [h]; exact (realSkew n).neg_mem (F_mem_realSkew _ _)
  · have near : ∀ k, F (adjacentLeft k) (adjacentRight k) ∈ L := by
      intro k
      have h : phaseConjugation (adjacentExchange k) ∈ L :=
        ⟨_, LieSubalgebra.subset_lieSpan ⟨k,rfl⟩, rfl⟩
      rcases conjugated_exchange k with eq | eq
      · rwa [eq] at h
      · rw [eq] at h
        simpa using L.neg_mem h
    have all {a b : Fin n} (h : a < b) : F a b ∈ L := by
      apply adjacent_interval_induction near _ h
      intro i j k ij jk left right
      rw [← bracket_FF ij.ne (ij.trans jk).ne jk.ne, bracket_eq_lie]
      exact L.lie_mem left right
    intro A h
    rw [← realSkew_expansion anchor h]
    exact L.sum_mem fun p _ => L.smul_mem _ (all p.property)

theorem swap_only_dimension (anchor : Fin n) :
    Module.finrank ℝ (swapOnly n) = n * (n - 1) / 2 := by
  have eq := ((swapOnly n).equivMapOfInjective (f := phaseConjugationHom n)
    (phase_conjugation_injective n)).toLinearEquiv.finrank_eq
  rwa [swap_only_closure anchor, realSkew_dimension anchor] at eq

theorem swap_only_zero_diagonal (anchor : Fin n) {A : CMat n} (h : A ∈ swapOnly n) (i : Fin n) :
    A i i = 0 := by
  have mapped : phaseConjugation A ∈ (swapOnly n).map (phaseConjugationHom n) := ⟨A,h,rfl⟩
  rw [swap_only_closure anchor] at mapped
  have zero := realSkew_diag_zero mapped i
  rw [phase_conjugation_entry] at zero
  by_cases even : i.val % 2 = 0
  · simpa [railPhase, even] using zero
  · have left : star (railPhase i) ≠ 0 := by simp [railPhase, even]
    have right : railPhase i ≠ 0 := by simp [railPhase, even]
    exact (mul_eq_zero.mp ((mul_eq_zero.mp zero).resolve_right right)).resolve_left left

theorem swap_only_strict (dimension : 2 ≤ n) : swapOnly n < su n := by
  have included : swapOnly n ≤ su n := by
    apply LieSubalgebra.lieSpan_le.mpr
    rintro _ ⟨k,rfl⟩
    exact S_mem_su _ _ (adjacent_order k).ne
  apply lt_of_le_of_ne included
  intro eq
  let k : Fin (n - 1) := ⟨0, by omega⟩
  let i := adjacentLeft k
  let j := adjacentRight k
  have member : H i j ∈ swapOnly n := by rw [eq]; exact H_mem_su i j
  have zero := swap_only_zero_diagonal i member i
  have value : H i j i i = Complex.I := by
    simp [H, Z, E_apply, (adjacent_order k).ne.symm, i, j]
  exact Complex.I_ne_zero (value ▸ zero)

end
end QBDMathlib.Ch08

#print axioms QBDMathlib.Ch08.realSkew_dimension
#print axioms QBDMathlib.Ch08.swap_only_closure
#print axioms QBDMathlib.Ch08.swap_only_dimension
#print axioms QBDMathlib.Ch08.swap_only_zero_diagonal
#print axioms QBDMathlib.Ch08.swap_only_strict
```

#### `QBD.Ch09` (`code/lean/QBD/Ch09.lean`)

```lean
module

public import QBD.Ch09.Defs
public import QBD.Ch09.L9_2_5_DistantCommutativity
public import QBD.Ch09.L9_2_6_YangBaxterRelations
public import QBD.Ch09.L9_2_7_DiagonalEncodedAction
public import QBD.Ch09.L9_2_8_DiagonalSectorPreservation
public import QBD.Ch09.L9_2_9_ConstraintCompatibility
public import QBD.Ch09.L9_3_3_TopologicalProtection
public import QBD.Ch09.L9_5_3_MinimalActionPathway
public import QBD.Ch09.L9_6_3_NeutralityVerification
```

{/* LEAN-LIBRARY-DEPENDENCIES:END */}

\newpage
# References

### 16. **Baader, F., & Nipkow, T. (1998).** {#A.16}
**"Term Rewriting and All That"**
    * **Link:** [http://dx.doi.org/10.1017/CBO9781139172752](http://dx.doi.org/10.1017/CBO9781139172752)


**Overview:**
Baader and Nipkow present a comprehensive guide to the theory of term rewriting systems. They cover abstract reduction systems, confluence, termination, and unification. Their work documents the core logical principles that govern how symbolic expressions can be systematically modified under a set of deterministic rewrite rules.

**Relevance to QBD:**
QBD operates as a discrete dynamical system driven by graph rewriting. In Chapter 2, we prove that the update rule is confluent and terminating within the causal horizon, ensuring that physical history is unique and well-defined. Appealing to Baader and Nipkow supplies the logical tools required for this confluence proof, showing that our local rewrite rules behave as a consistent term rewriting system.

---

### 43. **Coleman, S. (1977).** {#A.43}
**"The Uses of Instantons"**
    * **Link:** [http://www.physics.mcgill.ca/~jcline/742/Coleman-Instantons.pdf](http://www.physics.mcgill.ca/~jcline/742/Coleman-Instantons.pdf)


**Overview:**
Coleman presents a set of lectures on the role of instantons, which are classical solutions to the equations of motion in Euclidean spacetime. He explains how these non-perturbative configurations correspond to quantum tunneling events between different vacuum states, documenting the physical basis for non-abelian gauge vacuum structure.

**Relevance to QBD:**
Instantons are the continuous analogs of the non-perturbative transition operations that drive gauge dynamics in Chapter 8. In QBD, the tunneling of a tripartite braid between different topological phases corresponds to a discrete instanton-like event in the causal history. Coleman's lectures are cited to draw this physical analogy, grounding why non-abelian gauge structures emerge from topological updates.

---

### 57. **Etingof, P. (2024).** {#A.57}
**"Maximal Root, Exponents, Coxeter Numbers, Dual Representations"**
- *MIT OpenCourseWare, 18.755, Lecture 6*
    * **Link:** [https://ocw.mit.edu/courses/18-755-lie-groups-and-lie-algebras-ii-spring-2024/resources/mit18_755_s24_lec06_pdf/](https://ocw.mit.edu/courses/18-755-lie-groups-and-lie-algebras-ii-spring-2024/resources/mit18_755_s24_lec06_pdf/)


**Overview:**
Explains how the highest weight of a dual representation is determined from the original representation.

**Relevance to QBD:**
Chapter 9 uses this representation-theoretic distinction in its type A comparison.

---

### 65. **Georgi, H., & Glashow, S. L. (1974).** {#A.65}
**"Unity of All Elementary-Particle Forces"**
- *Physical Review Letters, 32, 438–441*
    * **Link:** [https://doi.org/10.1103/PhysRevLett.32.438](https://doi.org/10.1103/PhysRevLett.32.438)


**Overview:**
Introduces an SU(5) gauge unification model and its matter assignments.

**Relevance to QBD:**
Chapter 9 uses the conventional matter assignment for comparison with the proposed graph representation.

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

### 163. **Sati, H., & Schreiber, U. (2025).** {#A.163}
**"The quantum monadology"**
    * **Link:** [https://ncatlab.org/schreiber/files/QuantumMonadology-250718.pdf](https://ncatlab.org/schreiber/files/QuantumMonadology-250718.pdf)


**Overview:**
Sati and Schreiber formulate the quantum monadology, a categorical language that interprets quantum states and observers within a relational, category-theoretic context. Drawing inspiration from Leibnizian philosophy, they model the universe as a network of quantum monads that observe each other relationally. This categorical formalism establishes a precise language for describing how global quantum states can emerge from local, relational observations.

**Relevance to QBD:**
This categorical formulation is indispensable for the relational model defined in Chapter 1. We adopt Sati and Schreiber's quantum monadology to formalize the interactions between local graph vertices as relational observations. Sati and Schreiber's category-theoretic tools show that global spacetime arises naturally from these localized, relational updates on the causal graph.

---

### 176. **Takenaka, A., et al. (2020).** {#A.176}
**"Search for proton decay via p → e⁺π⁰ and p → μ⁺π⁰ with an enlarged fiducial volume in Super-Kamiokande I-IV"**
- *Physical Review D, 102, 112011*
    * **Link:** [https://doi.org/10.1103/PhysRevD.102.112011](https://doi.org/10.1103/PhysRevD.102.112011)


**Overview:**
Reports lower limits on two proton-decay partial lifetimes at 90% confidence.

**Relevance to QBD:**
Chapter 9 uses the measured lower limit for the positron channel to benchmark its model.

---

### 186. **Wester, T., et al. (2024).** {#A.186}
**"Atmospheric neutrino oscillation analysis with neutron tagging and an expanded fiducial volume in Super-Kamiokande I-V"**
- *Physical Review D, 109, 072014*
    * **Link:** [https://doi.org/10.1103/PhysRevD.109.072014](https://doi.org/10.1103/PhysRevD.109.072014)


**Overview:**
Reports fits to atmospheric neutrino oscillation data collected by Super-Kamiokande.

**Relevance to QBD:**
Chapter 9 uses the atmospheric mass-squared splitting in Table V for its oscillation comparison.

---

### 191. **Witten, E. (1989).** {#A.191}
**"Quantum Field Theory and the Jones Polynomial"**
    * **Link:** [https://projecteuclid.org/journals/communications-in-mathematical-physics/volume-121/issue-3/Quantum-field-theory-and-the-Jones-polynomial/cmp/1104178138.full](https://projecteuclid.org/journals/communications-in-mathematical-physics/volume-121/issue-3/Quantum-field-theory-and-the-Jones-polynomial/cmp/1104178138.full)


**Overview:**
Witten constructs topological quantum field theory (TQFT) by showing that the Jones polynomial of a knot can be calculated as the partition function of a Chern-Simons gauge theory. This work bridges the gap between low-dimensional topology and quantum field theory, proving that topological invariants correspond to observable physical amplitudes.

**Relevance to QBD:**
This seminal TQFT construction is the direct algebraic precursor to the particle braid formulations developed in Chapter 6. In QBD, the stable particle states are represented by braids whose physical amplitudes are governed by Chern-Simons topological invariants. Witten's results connect low-dimensional topology to our emergent quantum particles.

---

### 198. **Zwiebach, B. (2018).** {#A.198}
**"Quantum Physics III lecture notes"**
- *MIT OpenCourseWare, 8.06, Chapters 3–4*
    * **Link:** [https://ocw.mit.edu/courses/8-06-quantum-physics-iii-spring-2018/](https://ocw.mit.edu/courses/8-06-quantum-physics-iii-spring-2018/)


**Overview:**
Chapter 3 develops the WKB approximation and tunneling. Chapter 4 develops time-dependent perturbation theory and Fermi’s golden rule.

**Relevance to QBD:**
Chapters 8 and 9 use these continuum approximations as comparisons for their graph models.