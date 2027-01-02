# Chapter 18: String Limit (Worldsheets)

**Abstract**

Chapter 18 formalizes the dynamical initialization of the universe from a frozen, pre-geometric tree vacuum substrate within the Quantum Braid Dynamics framework. This formulation addresses the planck-scale pathologies of continuous inflationary field potentials and fine-tuned initial parameters by establishing an intrinsic, topological mechanism for cosmic expansion. Spacetime is shown to emerge from a spontaneous, parity-violating tunneling event on a directed bipartite regular Bethe tree substrate with initial dimensions $d_S = d_H = 1$. Spontaneous loop nucleation drives the transition into a multi-dimensional spatial manifold through a slot alignment probability of $2^{-6}$ across a linearly scaling population of $2N$ active precursors. Under the frictionless early-growth limit, the non-linear kinetics of the Master Equation induce a quasi-exponential de Sitter expansion phase where the cosmic scale factor satisfies a volume-complexity link $a(t) \propto N_3(t)^{1/3}$. Microscopic stochastic update noise is exponentially dampened by steric hindrance, imprinting a red-tilted curvature perturbation spectrum with a spectral index $n_s = 1 - 2\varepsilon - 2\eta \approx 0.96$. Finally, spatial curvature relaxation and small-world pre-geometric connectivity drive the universe toward a globally stable flatness attractor governed by a strictly negative Jacobian eigenvalue $J \approx -0.3331$, completely resolving the horizon and flatness problems.

---

# Chapter 18: String Limit (Worldsheets)

Having built a holographic theory of quantum gravity out of discrete causal networks, we now face the final bridge of Part 3: connecting localized topological braids to the fundamental objects of high-energy physics, **relativistic strings**. In conventional string theory, particles and forces are vibrations of one-dimensional filaments postulated from the start. In Quantum Braid Dynamics, those filaments are not primitive; they emerge as collective excitations sweeping through a discrete graph. Our goal in this "String Limit" is to uncover the exact mathematical machinery by which a propagating chain of graph updates reproduces the Nambu-Goto area action, T-duality, chiral critical dimensions, and the heterotic gauge architecture.

The bridge from discrete rewrites to continuum worldsheets demands precision at every joint. Counting local graph updates gives an algorithmic action, while an embedded mesh carries a geometric surface area; only when cell-level update costs calibrate cleanly against induced areas does minimizing update cost converge to the Nambu-Goto worldsheet action. Likewise, linear confinement of a static flux chain, reciprocal-radius T-duality of compact zero modes, and the separate thermal winding instability each rest on distinct kinematic mechanisms that must be derived on their own terms rather than blurred together.

We follow this architecture all the way to the gauge symmetries of particle physics. After deriving the worldsheet action and spatial T-duality spectrum, we compute the bosonic and RNS ghost central charges to fix the chiral critical dimensions $D_L = 26$ and $D_R = 10$ together with their physical level-matching and GSO projections. Modular $T$- and $S$-invariance then constrain the 16 excess left-moving modes to an even self-dual lattice, selecting $E_8 \times E_8$ under an orthogonal rank-eight split. Finally, we verify ten-dimensional Green-Schwarz anomaly cancellation, trace the exceptional branching chain down to the Standard Model algebra, and compute how discrete Wilson-line holonomies carve out the unbroken gauge subgroup.

:::tip[Preconditions and Goals]
* Derive the Nambu-Goto worldsheet action from calibrated causal-tube costs and linear flux-tube bounds.
* Prove spatial T-duality under reciprocal radius exchange and locate the thermal winding threshold.
* Fix the chiral critical dimensions at 26 and 10 from BRST nilpotency, level matching, and GSO projection.
* Establish genus-one modular invariance and select the E8 x E8 lattice via an orthogonal rank-eight split.
* Verify ten-dimensional Green-Schwarz anomaly cancellation, E8 branching, and Wilson-line centralizers.
:::

---

## 18.1 Discrete Worldsheet (Braid Isomorphism) {#18.1}

Connecting holographic spacetime to elementary particle physics requires understanding how a localized topological defect moves through a discrete causal graph. In conventional string theory, a particle is modeled as a smooth one-dimensional filament sweeping out a two-dimensional worldsheet governed by the Nambu-Goto area action. In Quantum Braid Dynamics, smooth worldsheets are not handed to us as fundamental ingredients; they emerge when a charged loop or chain of graph edges steps forward through successive local rewrites. Imagine following a single twisted loop frame by frame: its consecutive positions and the connecting rewrite plaquettes stitch together a two-dimensional spacetime mesh, the **Causal Tube**.

Treating that worldsheet as a smooth continuum surface from the outset hides the real microscopic question: how does string tension emerge from discrete graph update costs? A static flux chain connecting two separated defects can spend a positive cost per occupied link, yet refining the mesh inside a narrow patch can multiply the number of update cells without enlarging the physical area at all. Even knowing that shortest directed paths dominate a Euclidean path sum does not automatically guarantee that the discrete update ledger converges to a geometric area functional as the mesh is refined.

We resolve both the static and dynamical questions cleanly. First, we bound the excess-length path tail and establish two-sided linear confinement bounds for connected flux tubes. Next, we eliminate the auxiliary worldsheet metric on each nondegenerate cell to turn the discrete Polyakov functional into the exact cellwise Nambu-Goto determinant. Combining this algebraic reduction with a summable cell-cost calibration and convergent area quadrature proves that the signed update action of the causal tube converges directly to the continuum Nambu-Goto action of tension $T_0$.

---

### 18.1.1 Definition: Causal Tube {#18.1.1}

:::tip[**Causal Tube ($\mathcal T$) as the Swept Worldsheet Mesh of a Charged Graph Defect**]
:::

A **Causal Tube** $\mathcal T$ is the worldsheet mesh swept by a specified charged chain or loop in an admitted graph history. Let $\gamma_t$ denote the chain or loop embedded in the graph slice $G_t$ at integer update time $t$. An open chain includes prescribed endpoint data for its charge assignment. Let $U(t,t+1)$ denote the ordered local rewrites that carry the defect to the next slice, and $C_{t,t+1}$ the connecting edges and cells that record those rewrites.

$$
\gamma_t\subset G_t,\qquad Q(\gamma_t)\ne0,\qquad
\gamma_{t+1}=U(t,t+1)\gamma_t,\qquad
\mathcal T=\left(\bigcup_{t=t_0}^{t_f}\gamma_t\times\{t\}\right)
\cup\left(\bigcup_{t=t_0}^{t_f-1} C_{t,t+1}\right).
$$

Let $\mathcal T^{(2)}$ denote the two-dimensional cells of the assembled mesh and $\epsilon_p$ the update cost of cell $p$. For an embedded Lorentzian comparison, let $\mathrm{d}\mu_{g_p}$ denote the positive area density of the nondegenerate induced cell metric.

$$
S_{\mathrm{op}}[\mathcal T]=-\sum_{p\in\mathcal T^{(2)}}\epsilon_p,\qquad
A[\mathcal T]=\sum_{p\in\mathcal T^{(2)}}a_p,\qquad
a_p=\int_p\mathrm{d}\mu_{g_p}.
$$

The excerpt gives directed paths, as core walks on the graph with adjacency `edge`, and the positive constant-cost path model used in the minimum-action comparison. The swept charged mesh and its signed cell action and area have no corresponding Lean definition.

**Lean 4 (`QBD.Ch18.Defs`):**
```lean
abbrev DirectedPath {V : Type u} (edge : V → V → Prop) (a b : V) := Walk ⟨edge⟩ a b

def pathAction (μ : Nat) (p : DirectedPath edge s t) : Nat := μ * p.length
```

### 18.1.1.1 Diagram: Braid Sweeping a Surface {#18.1.1.1}

:::note[**Schematic Representation of Braid Sweeping via Causal Tube Worldsheet in Spacetime**]
:::

```text
       TIME (t)
          ^
          |           [ CAUSAL TUBE / WORLDSHEET ]
      t_f |      . . . . . . . . . . . . . . . . . .
          |    (   FINAL STATE (Loop at t_f)       )
          |     ` . . . . . | . . . . . . . . . . ´
          |                 |
          |               /   \  <-- History of Updates (The "Surface")
          |              /     \     Calibrated cell costs
          |             |       |
          |             |       |
          |              \     /
          |               \   /
      t_0 |     . . . . . . | . . . . . . . . . . .
          |    (   INITIAL STATE (Loop at t_0)     )
          |     ` . . . . . . . . . . . . . . . . ´
          |
          +--------------------------------------------> SPACE (x)

    Mechanism:
    1. At t=0, the particle is a closed loop of twisted edges (Braid).
    2. As time evolves, local rewrite rules propagate the twist.
    3. The locus of all active updates forms a 2D cylinder in 3D spacetime.
    4. With the stated calibration, the cell cost sum tends to tension times area.
```

### 18.1.1.2 Commentary: Anatomy of a Discrete String {#18.1.1.2}

:::info[**Worldsheet Interpretation of Defect Motion via a Mesh of Graph Rewrites**]
:::

A charged defect occupies a chain or loop at a given update time. Connecting successive supports records where the intervening rewrites act, much as following a moving string traces a worldsheet. Two histories with the same initial and final chains can sweep different meshes. One can carry a defect along a direct route and another can take it through an intermediate detour. The tube retains this difference in the intervening cells even when the endpoint data agree.

Refining a geometric cell can increase the number of recorded updates while leaving its total area unchanged. With a fixed cost per refined cell, the action assigned to that patch can then increase just because the resolution changes. A worldsheet comparison requires the sum of the refined cell costs to track the physical area of the patch. The tension fixes the conversion between the two quantities, and the accumulation of calibration errors determines whether it remains valid on the full tube.

---

### 18.1.2 Theorem: Action Equivalence (Nambu-Goto) {#18.1.2}

:::info[**Nambu-Goto Action via Calibrated Cell Costs and Geometric Quadrature**]
:::

Suppose an admitted family of causal tubes has nondegenerate Lorentzian induced cells, its calibrated update weights converge to $T_0$ times the cell areas, and its cell area sums converge to the area of a smooth worldsheet. Then the limit of its signed update functional is the Nambu-Goto action of tension $T_0$.

### 18.1.2.1 Commentary: Argument Outline {#18.1.2.1}

:::tip[**Structure of the Action Equivalence (Nambu-Goto) Argument via Directed Path Dominance, Linear Flux Confinement, Auxiliary Metric Elimination, and Calibrated Area Limits**]
:::

The proof proceeds by limits, establishing directed path dominance, linear flux-tube confinement, and cellwise auxiliary-metric elimination before taking the continuum limit of calibrated graph update counts to the Nambu-Goto worldsheet action.

```text
• 18.1.2 Theorem Action Equivalence (Nambu-Goto)  [by limits]
│
├── 18.1.3 Lemma: Minimum-Action Directed Paths
│   ├── 18.1.3.1 Proof: Minimum-Action Directed Paths
│   ├── 18.1.3.2 Validation: Lean 4 Core
│   ├── 18.1.3.3 Validation: Lean 4 and Mathlib
│   └── 18.1.3.4 Commentary: Shortest Rope in the Large-Gap Regime
│
├── 18.1.4 Lemma: Linear Flux-Tube Confinement Bounds
│   ├── 18.1.4.1 Proof: Linear Flux-Tube Confinement Bounds
│   ├── 18.1.4.2 Validation: Lean 4 and Mathlib
│   └── 18.1.4.3 Commentary: Rubber Band Universe
│
├── 18.1.5 Lemma: Auxiliary Metric Elimination
│   ├── 18.1.5.1 Proof: Auxiliary Metric Elimination
│   ├── 18.1.5.2 Validation: Lean 4 and Mathlib
│   └── 18.1.5.3 Commentary: Auxiliary Worldsheet Metric
│
├── 18.1.6 Lemma: Calibrated Update-Count Area Limit
│   ├── 18.1.6.1 Proof: Calibrated Update-Count Area Limit
│   ├── 18.1.6.2 Validation: Lean 4 and Mathlib
│   └── 18.1.6.3 Commentary: Tension Scale as Action per Area
│
└── 18.1.7 Proof: Action Equivalence (Nambu-Goto)
    ├── 18.1.7.1 Example: Accumulated Error on a Refining Worldsheet
    ├── 18.1.7.2 Calculation: Disordered-Lattice Flux-Tube Benchmark
    └── 18.1.7.3 Validation: Lean 4 and Mathlib
```

---

### 18.1.3 Lemma: Minimum-Action Directed Paths {#18.1.3}

:::info[**Concentration on Minimum-Action Paths from Exponential Excess-Length Suppression**]
:::

Suppose a nonempty class of admitted directed paths has fixed positive action per hop. Then every shortest path minimizes action, and the positive Euclidean weight of nonminimal paths relative to the minimal class is bounded by $C/(e^{\mu-s}-1)$ if the relative excess-length count is at most $Ce^{sj}$ and $\mu>s$.

### 18.1.3.1 Proof: Minimum-Action Directed Paths {#18.1.3.1}

:::tip[**Geometric Path Tails from the Bound on Excess-Length Multiplicity**]
:::

**I. Diamond Weights**

A history of **Causal Tube** <Ref id="18.1.1" label="§18.1.1" /> consists of ordered admitted updates. Its endpoint routes follow consecutive transitions as in **Directed Path** <Ref id="1.2.3" label="§1.2.3" />. The constant-action hypothesis assigns the same positive cost to each transition.

Let $d$ denote the smallest admitted number of hops. It exists because the path class is nonempty and the lengths are nonnegative integers. For a path $\gamma_*$ with $d$ hops, every admitted path satisfies

$$
S[\gamma]-S[\gamma_*]=\epsilon_{\text{op}}\bigl(|\gamma|-d\bigr)\ge 0,
\qquad S[\gamma]=S[\gamma_*]\ \Longleftrightarrow\ |\gamma|=d .
$$

The second equivalence uses $\epsilon_{\text{op}}>0$ and identifies all minimizers.

**II. Directed Diamond**

For the directed diamond let the adjacency convention be $D_{ij}=1$ when $i\to j$. In the order $(s,u,v,t)$ the adjacency matrix and the nonzero two-step row out of $s$ are

$$
D=\begin{pmatrix}0&1&1&0\\0&0&0&1\\0&0&0&1\\0&0&0&0\end{pmatrix},
\qquad
(D^2)_{st}=D_{su}D_{ut}+D_{sv}D_{vt}=1+1=2.
$$

There is no $s\to t$ edge. Both nonzero terms terminate at $t$, whose row in $D$ is zero, so $D^3=0$ and no longer route exists. The two length-two routes are precisely $s\to u\to t$ and $s\to v\to t$, with action $2\epsilon_{\text{op}}$ on each.

**III. Excess-Path Bound**

For the general count, the total normalized excess weight is exactly

$$
\frac{\sum_{j\ge1}N_j e^{-\mu(d+j)}}{N_0e^{-\mu d}}
=\sum_{j\ge1}(N_j/N_0)e^{-\mu j}\le C\sum_{j\ge1}r^j=\frac{Cr}{1-r},
\qquad r=e^{s-\mu}.
$$

For $\mu>s$, the ratio satisfies $0<r<1$. Reindexing the subtracted sum to start at $j=2$ gives

$$
(1-r)\sum_{j=1}^m r^j=\sum_{j=1}^m r^j-\sum_{j=2}^{m+1}r^j=r-r^{m+1}.
$$

The limit gives $Cr/(1-r)=C/(e^{\mu-s}-1)$. Let $R$ denote the exact ratio of the total excess weight $W_+$ to the minimum weight $W_0>0$. Its fraction of the full weight is

$$
\frac{W_+}{W_0+W_+}=\frac{R}{1+R}
\le\frac{C/(e^{\mu-s}-1)}{1+C/(e^{\mu-s}-1)},
$$

because $R/(1+R)=1-1/(1+R)$ is increasing for $R\ge0$.

**IV. Shortest-Path Action and Excess Bound**

The minimal-action paths are the shortest ones. With the stated growth bound and $\mu>s$, the excess-to-minimum weight ratio is at most $C/(e^{\mu-s}-1)$.

Q.E.D.

### 18.1.3.2 Type-Theoretic Validation via Lean 4 Core {#18.1.3.2}

:::note[**Lean 4 Encoding of Directed Path Core via Inductive Path Action and Diamond Multiplicity**]
:::

Type-theoretic certification of the equivalence between positive-weight path-action minimization and shortest directed path length, plus exact diamond-graph multiplicity established in **Minimum-Action Directed Paths** <Ref id="18.1.3" label="§18.1.3" /> proceeds via the following verification strategy:

1.  **Model:** Inductive directed paths over a graph edge relation with linear action $\mu \cdot \mathrm{length}(p)$ for $\mu > 0$, together with an explicit four-vertex diamond adjacency matrix.
2.  **Certified Claims:** Minimizing path action is equivalent to minimizing combinatorial path length; any connected pair admits a shortest directed path; equal actions coincide with equal lengths; and the diamond adjacency matrix has exact length-two count $2$ and vanishing cube.
3.  **Scope Boundary:** This Core module certifies discrete shortest-path existence and diamond multiplicity over natural-number weights; real-valued exponential tail bounds are certified in the companion Mathlib module.

```lean
module
public import QBD.Ch18.Defs
@[expose] public section

namespace QBD.Ch18

theorem pathAction_minimizer_iff (μ : Nat) (hμ : 0 < μ) (p : DirectedPath edge s t) :
    (∀ q : DirectedPath edge s t, pathAction μ p ≤ pathAction μ q) ↔
      ∀ q : DirectedPath edge s t, p.length ≤ q.length := by
  simp only [pathAction, Nat.mul_le_mul_left_iff hμ]

theorem shortest_path_exists (p : DirectedPath edge s t) :
    ∃ shortest : DirectedPath edge s t, ∀ q : DirectedPath edge s t,
      shortest.length ≤ q.length := by
  suffices h : ∀ n, ∀ q : DirectedPath edge s t, q.length = n →
      ∃ shortest : DirectedPath edge s t, ∀ r : DirectedPath edge s t,
        shortest.length ≤ r.length from h p.length p rfl
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro q hq
    by_cases h : ∃ r : DirectedPath edge s t, r.length < n
    · obtain ⟨r, hr⟩ := h
      exact ih r.length hr r rfl
    · refine ⟨q, fun r => ?_⟩
      rw [hq]
      exact Nat.le_of_not_gt (fun hr => h ⟨r, hr⟩)

theorem pathAction_eq_iff (μ : Nat) (hμ : 0 < μ) (p q : DirectedPath edge s t) :
    pathAction μ p = pathAction μ q ↔ p.length = q.length := by
  simp only [pathAction, Nat.mul_left_cancel_iff hμ]

theorem diamond_square : diamondMul diamond diamond .s .t = 2 := rfl

theorem diamond_cube : diamondMul (diamondMul diamond diamond) diamond = fun _ _ => 0 := by
  funext i j
  cases i <;> cases j <;> rfl

end QBD.Ch18
```

**Verification Summary:**

The Lean 4 Core kernel proves constructively that positive-weight action minimization selects shortest directed paths and verifies exact length-two multiplicity on the diamond graph. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Minimum-Action Directed Paths** <Ref id="18.1.3" label="§18.1.3" />.

### 18.1.3.3 Type-Theoretic Validation via Lean 4 and Mathlib {#18.1.3.3}

:::note[**Lean 4 Encoding of Minimum-Action Directed Paths via Real Action Equivalence and Exponential Tail Suppression**]
:::

Type-theoretic certification of the real-valued minimum-action path selection and exponential suppression of non-minimal excess path weights in the large-gap regime established in **Minimum-Action Directed Paths** <Ref id="18.1.3" label="§18.1.3" /> proceeds via the following verification strategy:

1.  **Model:** Real-weighted directed paths with action $\mu \cdot \mathrm{length}(p)$ ($\mu > 0$) paired with geometric series majorants $C e^{-g(k+1)}$ for excess-length multiplicity counts bounded by $C e^{s(k+1)}$ with $s < \mu$.
2.  **Certified Claims:** Real action minimization coincides with combinatorial length minimization; excess path weights are summable and bounded above by $C / (e^{\mu - s} - 1)$; and the fractional contribution $R(g)/(1 + R(g))$ of all non-minimal paths vanishes as the gap $g \to \infty$.
3.  **Scope Boundary:** Tail suppression assumes an exponential multiplicity envelope $C e^{s(k+1)}$ strictly below the action penalty $s < \mu$.

```lean
module
public import QBDMathlib.Ch18.Defs
@[expose] public section

open Filter QBD.Ch18
open scoped Topology

namespace QBDMathlib.Ch18

theorem real_pathAction_minimizer (μ : ℝ) (hμ : 0 < μ) (p : DirectedPath edge s t) :
    (∀ q : DirectedPath edge s t, μ * p.length ≤ μ * q.length) ↔
      ∀ q : DirectedPath edge s t, p.length ≤ q.length := by
  simp only [mul_le_mul_iff_right₀ hμ, Nat.cast_le]

theorem exact_diamond :
    diamondMul diamond diamond .s .t = 2 ∧
    diamondMul (diamondMul diamond diamond) diamond = fun _ _ => 0 :=
  ⟨diamond_square, diamond_cube⟩

theorem excess_majorant (C gap : ℝ) (hg : 0 < gap) :
    HasSum (fun k : ℕ => C * Real.exp (-gap * (k+1))) (C / (Real.exp gap - 1)) := by
  let r := Real.exp (-gap)
  have hr₀ : 0 < r := Real.exp_pos _
  have hr₁ : r < 1 := Real.exp_lt_one_iff.mpr (by linarith)
  have hs := (hasSum_geometric_of_lt_one hr₀.le hr₁).mul_left (C * r)
  have hE : Real.exp gap ≠ 0 := (Real.exp_pos _).ne'
  have hE₁ : Real.exp gap - 1 ≠ 0 := sub_ne_zero.mpr (Real.one_lt_exp_iff.mpr hg).ne'
  convert hs using 1
  · ext k
    rw [mul_add, mul_one, Real.exp_add, mul_comm (-gap) (k : ℝ), Real.exp_nat_mul]
    dsimp [r]
    ring
  · dsimp [r]
    rw [Real.exp_neg]
    field_simp

theorem excess_weight_bound (C gap : ℝ) (hg : 0 < gap) (weights : ℕ → ℝ)
    (h₀ : ∀ k, 0 ≤ weights k) (hC : ∀ k, weights k ≤ C * Real.exp (-gap * (k+1))) :
    Summable weights ∧ (∑' k, weights k) ≤ C / (Real.exp gap - 1) := by
  have hs := excess_majorant C gap hg
  have hw := Summable.of_nonneg_of_le h₀ hC hs.summable
  exact ⟨hw, hs.tsum_eq ▸ hw.tsum_le_tsum hC hs.summable⟩

theorem weighted_path_tail (C μ s : ℝ) (hgap : s < μ) (counts : ℕ → ℝ)
    (hn : ∀ k, 0 ≤ counts k) (hc : ∀ k, counts k ≤ C * Real.exp (s * (k+1))) :
    Summable (fun k : ℕ => counts k * Real.exp (-μ * (k+1))) ∧
      (∑' k : ℕ, counts k * Real.exp (-μ * (k+1))) ≤ C / (Real.exp (μ-s) - 1) := by
  apply excess_weight_bound C (μ-s) (sub_pos.mpr hgap)
  · intro k
    exact mul_nonneg (hn k) (Real.exp_nonneg _)
  · intro k
    calc
      _ ≤ (C * Real.exp (s * (k+1))) * Real.exp (-μ * (k+1)) :=
        mul_le_mul_of_nonneg_right (hc k) (Real.exp_nonneg _)
      _ = _ := by
        rw [mul_assoc, ← Real.exp_add]
        congr 2
        ring

theorem excess_fraction_limit (C : ℝ) (R : ℝ → ℝ)
    (hR : ∀ g > 0, 0 ≤ R g ∧ R g ≤ C / (Real.exp g - 1)) :
    Tendsto (fun g => R g / (1 + R g)) atTop (𝓝 0) := by
  have hden : Tendsto (fun g => Real.exp g - 1) atTop atTop :=
    tendsto_atTop.2 fun b => by
      filter_upwards [(tendsto_atTop.1 Real.tendsto_exp_atTop) (b + 1)] with g hg'
      change b ≤ Real.exp g - 1
      linarith
  have hbound : Tendsto (fun g => C / (Real.exp g - 1)) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop hden
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hbound ?_ ?_
  · filter_upwards [eventually_gt_atTop (0 : ℝ)] with g hg
    have := (hR g hg).1
    positivity
  · filter_upwards [eventually_gt_atTop (0 : ℝ)] with g hg
    obtain ⟨h₀, h₁⟩ := hR g hg
    exact (div_le_self h₀ (by linarith)).trans h₁

end QBDMathlib.Ch18
```

**Verification Summary:**

The Lean 4 kernel with Mathlib certifies real-weighted shortest-path equivalence, geometric-series summability of excess path weights, and vanishing non-minimal path fraction in the large-gap limit. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Minimum-Action Directed Paths** <Ref id="18.1.3" label="§18.1.3" />.

### 18.1.3.4 Commentary: Shortest Rope in the Large-Gap Regime {#18.1.3.4}

:::info[**Concentration of Directed Histories in the Weighted Path Ensemble**]
:::

Selecting minimal paths does not require the topological defect to evaluate global geometry deliberatively. In the stated path ensemble each extra hop carries a fixed penalty, while the number of paths at a given excess can grow. The tail calculation compares these two rates. Enlarging the penalty relative to the growth rate suppresses excess length in the normalized sum.

A directed diamond preserves two equally short histories, since each branch connects the same endpoints in two steps. Increasing the penalty preserves that degeneracy while suppressing any alternatives with extra steps. Enlarging the graph at fixed penalty has a different effect, because a new path of the same excess still has the same relative weight. Concentration therefore depends on the excess-length distribution and the counting bound, which together determine whether route multiplicity overwhelms or yields to the local penalty.

---

### 18.1.4 Lemma: Linear Flux-Tube Confinement Bounds {#18.1.4}

:::info[**Linear Flux-Tube Bounds from Connected Support and an Admitted Trial Chain**]
:::

Suppose every admitted flux configuration separating the defects by $r$ has a connected support containing at least $r/\ell$ occupied links and excess energy at least $\epsilon_-$ per occupied link, and an admitted trial chain uses at most $Cr/\ell+C_0$ links and costs at most $\epsilon_+$ per link, with $0<\epsilon_-\le\epsilon_+<\infty$. Then its minimum excess energy is bounded below and above by positive linear functions of $r$, with a possible additive upper term.

### 18.1.4.1 Proof: Linear Flux-Tube Confinement Bounds {#18.1.4.1}

:::tip[**Two-Sided Energy Comparison from Connected Supports and an Admitted Trial Chain**]
:::

**I. Link Count and Admitted Configurations**

Let $E(r)$ denote the infimum of the energies of admitted configurations at separation $r$, and let $N(\gamma)$ denote the number of occupied links in the connected support. The relevant configuration is the spatial chain of the discrete history underlying **Causal Tube** <Ref id="18.1.1" label="§18.1.1" />. The geometric link-count premise is $N(\gamma)\ge r/\ell$. In a length realization where each link spans at most $\ell$, this follows by taking a simple path $\pi_\gamma$ between the terminals within the support: its length bounds $r$ from above and its distinct edges number at most $N(\gamma)$, so

$$
r\le \sum_{e\in\pi_\gamma}\operatorname{length}(e)
\le\ell\,|\pi_\gamma|\le\ell\,N(\gamma).
$$

**II. Lower Energy Bound**

Every admitted support costs at least $\epsilon_-$ per occupied link. The lower inequality therefore holds for every configuration at the specified separation:

$$
E(\gamma)-E_0\ge\sum_{e\in\gamma}\epsilon_-=\epsilon_-N(\gamma)\ge \frac{\epsilon_-}{\ell}r,
\qquad
E(r)-E_0=\inf_\gamma(E(\gamma)-E_0)\ge\frac{\epsilon_-}{\ell}r .
$$

**III. Admitted Trial Chain**

The trial configuration $\gamma_r$ is in the same admissible class, uses at most $Cr/\ell+C_0$ links and costs at most $\epsilon_+$ per link. Hence

$$
E(r)-E_0\le E(\gamma_r)-E_0\le\epsilon_+N(\gamma_r)
\le(\epsilon_+C/\ell)r+\epsilon_+C_0.
$$

This variational step uses a single competitor for the infimum. The constant-cost endpoint comparison is the special path optimization in **Minimum-Action Directed Paths** <Ref id="18.1.3" label="§18.1.3" /> when all admitted chains have the same positive cost per link.

**IV. Two-Sided Growth Bound**

The excess minimum lies between $(\epsilon_-/\ell)r$ and $(\epsilon_+C/\ell)r+\epsilon_+C_0$. For $r\ge r_0>0$ the latter is bounded by $\epsilon_+(C/\ell+\max(C_0,0)/r_0)r$, yielding a uniform linear comparison on that range.

Q.E.D.

### 18.1.4.2 Type-Theoretic Validation via Lean 4 and Mathlib {#18.1.4.2}

:::note[**Lean 4 Encoding of Linear Flux-Tube Confinement Bounds via Link-Count Bracketing and Asymptotic Tension**]
:::

Type-theoretic certification of the two-sided linear energy bounds in separation $r$ and strict positivity of the asymptotic string tension bracket established in **Linear Flux-Tube Confinement Bounds** <Ref id="18.1.4" label="§18.1.4" /> proceeds via the following verification strategy:

1.  **Model:** Discrete flux-tube configurations $\gamma \in \Gamma$ with positive link length $\ell$, link-energy bounds $\varepsilon_{\min} \le \varepsilon_{\max}$, and a trial configuration scaling linearly with separation $r$.
2.  **Certified Claims:** Any flux-tube energy $E(\gamma) - E_0$ satisfies the lower linear bound $(\varepsilon_{\min}/\ell) r$ while the trial path provides an upper linear envelope; consequently, any asymptotic slope $\sigma = \lim_{r \to \infty} E(r)/r$ satisfies $0 < a \le \sigma \le b$.
3.  **Scope Boundary:** The asymptotic tension bracket applies whenever the energy-per-separation limit $\sigma$ exists under the two-sided linear envelope.

```lean
module
public import QBDMathlib.Ch18.Defs
@[expose] public section

open Filter
open scoped Topology

namespace QBDMathlib.Ch18

theorem linear_flux_bounds {Γ : Type*} (r ℓ εmin εmax C C₀ E₀ : ℝ)
    (hℓ : 0 < ℓ) (hmin : 0 < εmin) (hmax : εmin ≤ εmax)
    (links : Γ → ℕ) (E : Γ → ℝ) (trial : Γ)
    (hlinks : ∀ γ, r ≤ ℓ * links γ) (hcost : ∀ γ, εmin * links γ ≤ E γ - E₀)
    (htrial : (links trial : ℝ) ≤ C * r / ℓ + C₀)
    (htrialCost : E trial - E₀ ≤ εmax * links trial) :
    εmin / ℓ * r ≤ (⨅ γ, E γ - E₀) ∧
      (⨅ γ, E γ - E₀) ≤ εmax * C / ℓ * r + εmax * C₀ := by
  have : Nonempty Γ := ⟨trial⟩
  have hb (γ : Γ) : εmin / ℓ * r ≤ E γ - E₀ := by
    have hh : r / ℓ ≤ (links γ : ℝ) := (div_le_iff₀ hℓ).2 (by simpa [mul_comm] using hlinks γ)
    calc
      εmin / ℓ * r = εmin * (r / ℓ) := by ring
      _ ≤ εmin * links γ := mul_le_mul_of_nonneg_left hh hmin.le
      _ ≤ E γ - E₀ := hcost γ
  refine ⟨le_ciInf hb, (ciInf_le ⟨εmin / ℓ * r, ?_⟩ trial).trans (htrialCost.trans ?_)⟩
  · rintro _ ⟨γ, rfl⟩
    exact hb γ
  · calc
      εmax * links trial ≤ εmax * (C * r / ℓ + C₀) :=
        mul_le_mul_of_nonneg_left htrial (hmin.le.trans hmax)
      _ = _ := by ring

theorem asymptotic_tension_bracket (a b c σ : ℝ) (ha : 0 < a) (E : ℝ → ℝ)
    (h : ∀ r > 0, a * r ≤ E r ∧ E r ≤ b * r + c)
    (hlim : Tendsto (fun r => E r / r) atTop (𝓝 σ)) :
    0 < σ ∧ a ≤ σ ∧ σ ≤ b := by
  have hc : Tendsto (fun r : ℝ => b + c / r) atTop (𝓝 b) := by
    simpa using (tendsto_const_nhds (x := b)).add
      ((tendsto_const_nhds (x := c)).div_atTop tendsto_id)
  have hlo : a ≤ σ := by
    apply le_of_tendsto_of_tendsto tendsto_const_nhds hlim
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with r hr
    exact (le_div_iff₀ hr).2 (h r hr).1
  refine ⟨ha.trans_le hlo, hlo, le_of_tendsto_of_tendsto hlim hc ?_⟩
  filter_upwards [eventually_gt_atTop (0 : ℝ)] with r hr
  apply (div_le_iff₀ hr).2
  convert (h r hr).2 using 1
  field_simp

end QBDMathlib.Ch18
```

**Verification Summary:**

The Lean 4 kernel with Mathlib certifies the two-sided linear confinement energy bounds and proves that the asymptotic flux-tube tension $\sigma$ is strictly positive and bracketed by the microscopic link bounds. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Linear Flux-Tube Confinement Bounds** <Ref id="18.1.4" label="§18.1.4" />.

### 18.1.4.3 Commentary: Rubber Band Universe {#18.1.4.3}

:::info[**Origin of Linear Interaction Energy in the Admitted Flux-Chain Sector**]
:::

Separating topological defects requires an energy expenditure that scales linearly with distance in the admitted flux sector, mimicking the restoring force of an ideal elastic band. The lower comparison comes from a connected occupied support and a positive cost per link. Connecting two points farther apart requires more links when each step has a bounded geometric reach.

The upper comparison needs an admitted trial chain of controlled length. A connected configuration could otherwise make a long detour around geometrical or sector constraints, so a lower link count alone cannot determine the minimum's growth. A trial configuration supplies the energy ceiling because the minimization includes that particular configuration. The two comparisons describe the specified flux sector. A field able to spread flux across a widening transverse region may fall outside the fixed cost per link model and requires a different energy estimate.

---

### 18.1.5 Lemma: Auxiliary Metric Elimination {#18.1.5}

:::info[**Reduction of the Polyakov Functional by Elimination of the Auxiliary Metric**]
:::

Let each discrete cell have a nondegenerate Lorentzian induced tensor $g_{ab}=\Delta_aX\cdot\Delta_bX$ and auxiliary metric $h_{ab}$ on the positive Weyl branch. Then the stationary value after eliminating $h$ from the Polyakov cell action is the Nambu-Goto cell action.

### 18.1.5.1 Proof: Auxiliary Metric Elimination {#18.1.5.1}

:::tip[**Stationary Cell Area Action via Inverse-Metric Variation**]
:::

**I. Inverse-Metric Variation**

The induced metric $g_{ab}=\Delta_aX\cdot\Delta_bX$ comes from the cell embedding in **Causal Tube** <Ref id="18.1.1" label="§18.1.1" />. In the variation below the embedding coordinates are fixed; only the auxiliary metric is varied.

The pairing uses the Lorentz form preserved by the transformations in **Poincaré Covariance** <Ref id="14.3.3" label="§14.3.3" />. For an affine change $X\mapsto LX+b$, the constant translation drops out of the cell differences and $\Delta_a X^{\mathsf T}L^{\mathsf T}\eta L\Delta_b X=\Delta_a X^{\mathsf T}\eta\Delta_b X$. In particular the same fixed tensor $g_{ab}$ enters both cell actions in any Lorentz frame.

With the same cell coordinate measure in both functions, let $S_P=-T_0\sum_p\sqrt{-\det h_p}\,h_p^{ab}g_{p,ab}/2$.

Differentiating the inverse identity and contracting with $h_{bd}$ gives the covariant variation in terms of the independent contravariant one:

$$
0=\delta(h_{ac}h^{cb})h_{bd}
=(\delta h_{ac})\delta^c_d+h_{ac}\delta h^{cb}h_{bd},
\qquad
\delta h_{ad}=-h_{ac}h_{bd}\delta h^{cb}.
$$

Jacobi's determinant identity then gives

$$
\delta\sqrt{-\det h}
=\tfrac12\sqrt{-\det h}\,h^{ab}\delta h_{ab}
=-\tfrac12\sqrt{-\det h}\,h_{cd}\delta h^{cd}.
$$

The product rule on the cell integrand contributes this term times $h^{cd}g_{cd}$ and the separate variation $\sqrt{-\det h}\,g_{ab}\delta h^{ab}$. Adding them gives

$$
\begin{aligned}
\delta S_P
&=-\frac{T_0}{2}\sum_p
\left[-\tfrac12\sqrt{-\det h_p}\,h_{p,ab}\delta h_p^{ab}\,h_p^{cd}g_{p,cd}
+\sqrt{-\det h_p}\,g_{p,ab}\delta h_p^{ab}\right]\\
&=-\frac{T_0}{2}\sum_p\sqrt{-\det h_p}\,
\bigl(g_{p,ab}-\tfrac12 h_{p,ab}h_p^{cd}g_{p,cd}\bigr)\delta h_p^{ab}.
\end{aligned}
$$

**II. Stationary Weyl Branch**

For nonzero $T_0$ and invertible $h$, the prefactor of the variation is nonzero. The coefficient of $\delta h^{ab}$ is symmetric. Variations with only one diagonal entry and with only a symmetric off-diagonal pair isolate its three independent entries, forcing them all to vanish. With $c=\frac12 h^{cd}g_{cd}$ this yields $g_{ab}=ch_{ab}$. The nondegeneracy of $g$ implies $c\ne0$ and the chosen branch selects $c>0$. Conversely, if $h=c^{-1}g$ with $c>0$, then

$$
g_{ab}-\tfrac12 h_{ab}h^{cd}g_{cd}
= g_{ab}-\tfrac12(c^{-1}g_{ab})(c\,g^{cd}g_{cd})
=g_{ab}-\tfrac12(c^{-1}g_{ab})(2c)=0 .
$$

Thus every metric in this scale family is stationary, and the equation imposes no extra constraint on the chosen scale at a cell.

**III. Area on Each Cell**

In dimension two the determinant scales as $c^{-2}$, and the inverse scales as $c$. On the branch $c>0$ this gives

$$
\sqrt{-\det h}=c^{-1}\sqrt{-\det g},\qquad
h^{ab}g_{ab}=c\,g^{ab}g_{ab}=2c,\qquad
-\tfrac{T_0}{2}\sqrt{-\det h}\,h^{ab}g_{ab}=-T_0\sqrt{-\det g}.
$$

Independent variations at each cell give independent positive scales $c_p$, each of which cancels in its corresponding summand. Hence $S_P|_{\mathrm{stat}}=\sum_p(-T_0\sqrt{-\det g_p})=S_{\mathrm{NG}}$. When $T_0=0$ both functionals vanish on every admitted cell.

**IV. Stationary Cell Action**

On the admitted Weyl branch, eliminating the stationary auxiliary metric leaves exactly the Nambu-Goto cell action with the same tension.

Q.E.D.

### 18.1.5.2 Type-Theoretic Validation via Lean 4 and Mathlib {#18.1.5.2}

:::note[**Lean 4 Encoding of Auxiliary Metric Elimination via Lorentzian First Variation and On-Shell Nambu-Goto Density**]
:::

Type-theoretic certification of the algebraic elimination of the auxiliary $2 \times 2$ worldsheet metric $h$ from the Polyakov density to recover the Nambu-Goto area density $-T \sqrt{-\det g}$ established in **Auxiliary Metric Elimination** <Ref id="18.1.5" label="§18.1.5" /> proceeds via the following verification strategy:

1.  **Model:** Symmetric $2 \times 2$ metrics $h, g$ with Lorentzian signature $\det h < 0$, explicit inverse metric $h^{-1}$, and affine inverse-metric variations $t \mapsto (h^{-1} + t \delta)^{-1}$.
2.  **Certified Claims:** Inverse-metric variation satisfies the exact matrix identity $\delta h = -h (\delta h^{-1}) h$; the Polyakov density has exact derivative given by the first variation along every symmetric $\delta$; vanishing first variation forces conformal proportionality $g = c h$ with $c = \tfrac{1}{2} \operatorname{tr}(h^{-1} g)$; and substituting $g = c h$ ($c > 0$) reduces the Polyakov density identically to $-T \sqrt{-\det g}$.
3.  **Scope Boundary:** Exact on-shell equivalence holds pointwise for any Lorentzian auxiliary metric $\det h < 0$ on the positive conformal branch $c > 0$.

```lean
module
public import QBDMathlib.Ch18.Defs
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Analysis.Calculus.Deriv.Add
public import Mathlib.Analysis.Calculus.Deriv.Inv
public import Mathlib.Analysis.Calculus.Deriv.Mul
public import Mathlib.Analysis.Calculus.Deriv.Pow
@[expose] public section

open scoped BigOperators

namespace QBDMathlib.Ch18

open SymmetricMetric

/-- The covariant first variation obtained by multiplying the differentiated
inverse identity by the covariant metric. -/
theorem inverse_metric_variation (h dh dk : SymmetricMetric) (hh : h.det ≠ 0)
    (hprod : ∀ i j : Fin 2,
      ∑ k, (dh.entry i k * h.inverse.entry k j + h.entry i k * dk.entry k j) = 0)
    (i j : Fin 2) :
    dh.entry i j = -(∑ k : Fin 2, ∑ l : Fin 2,
      h.entry i k * dk.entry k l * h.entry l j) := by
  have ha := hprod 0 0
  have hb := hprod 0 1
  have hc := hprod 1 0
  have hd := hprod 1 1
  simp [entry, inverse, Fin.sum_univ_two] at ha hb hc hd
  field_simp [hh] at ha hb hc hd
  unfold det at ha hb hc hd
  fin_cases i <;> fin_cases j <;> simp [entry, Fin.sum_univ_two] <;>
    apply mul_left_cancel₀ hh <;> unfold det
  · linear_combination h.1 * ha + h.2.1 * hb
  · linear_combination h.2.1 * ha + h.2.2 * hb
  · linear_combination h.1 * hc + h.2.1 * hd
  · linear_combination h.2.1 * hc + h.2.2 * hd

/-- The first-variation functional with respect to an independent symmetric
inverse-metric variation. -/
noncomputable def metricFirstVariation (T : ℝ) (h g δ : SymmetricMetric) : ℝ :=
  -T / 2 * Real.sqrt (-h.det) *
    (δ.contraction g - h.inverse.contraction g / 2 * δ.contraction h)

theorem stationary_metric_proportional (T : ℝ) (h g : SymmetricMetric)
    (hT : T ≠ 0) (hh : h.det < 0)
    (hstat : ∀ δ, metricFirstVariation T h g δ = 0) :
    g = h.scale (h.inverse.contraction g / 2) := by
  have hp : -T / 2 * Real.sqrt (-h.det) ≠ 0 :=
    mul_ne_zero (div_ne_zero (neg_ne_zero.mpr hT) (by norm_num))
      (Real.sqrt_pos.2 (neg_pos.mpr hh)).ne'
  have hz (δ : SymmetricMetric) :
      δ.contraction g - h.inverse.contraction g / 2 * δ.contraction h = 0 :=
    (mul_eq_zero.mp (hstat δ)).resolve_left hp
  have h₁ := hz (1, 0, 0)
  have h₂ := hz (0, 1, 0)
  have h₃ := hz (0, 0, 1)
  simp only [contraction, one_mul, mul_one, mul_zero, zero_mul, add_zero, zero_add] at h₁ h₂ h₃
  apply Prod.ext
  · exact sub_eq_zero.mp h₁
  · apply Prod.ext
    · simp only [scale, contraction]
      nlinarith only [h₂]
    · exact sub_eq_zero.mp h₃

theorem on_shell_area (T c : ℝ) (h g : SymmetricMetric) (hh : h.det < 0)
    (hc : 0 < c) (hg : g = h.scale c) :
    polyakov T h g = -T * Real.sqrt (-g.det) := by
  subst g
  have hd : (h.scale c).det = c^2 * h.det := by
    unfold det scale
    ring
  have ht : h.inverse.contraction (h.scale c) = 2*c := by
    unfold contraction inverse scale
    field_simp [hh.ne]
    unfold det
    ring
  rw [polyakov, ht, hd, show -(c^2 * h.det) = c^2 * (-h.det) by ring,
    Real.sqrt_mul (sq_nonneg c), Real.sqrt_sq hc.le]
  ring

theorem stationary_positive_branch (T : ℝ) (h g : SymmetricMetric)
    (hT : T ≠ 0) (hh : h.det < 0) (hc : 0 < h.inverse.contraction g / 2)
    (hs : ∀ δ, metricFirstVariation T h g δ = 0) :
    polyakov T h g = -T * Real.sqrt (-g.det) :=
  on_shell_area T _ h g hh hc (stationary_metric_proportional T h g hT hh hs)

theorem metric_inverse_det (h : SymmetricMetric) (_hh : h.det ≠ 0) :
    h.inverse.det = h.det⁻¹ := by
  unfold inverse det at *
  field_simp

theorem metric_inverse_inverse (h : SymmetricMetric) (hh : h.det ≠ 0) :
    h.inverse.inverse = h := by
  change (h.inverse.2.2 / h.inverse.det, -h.inverse.2.1 / h.inverse.det,
    h.inverse.1 / h.inverse.det) = h
  rw [metric_inverse_det h hh]
  rcases h with ⟨a, b, c⟩
  simp [inverse, div_eq_mul_inv, hh]

def affineInverseMetric (k δ : SymmetricMetric) (t : ℝ) : SymmetricMetric :=
  (k.1 + t * δ.1, k.2.1 + t * δ.2.1, k.2.2 + t * δ.2.2)

theorem polyakov_inverse_derivative (T : ℝ) (h g δ : SymmetricMetric) (hh : h.det < 0) :
    HasDerivAt (fun t => polyakov T (affineInverseMetric h.inverse δ t).inverse g)
      (metricFirstVariation T h g δ) 0 := by
  let k := h.inverse
  let d := -k.det
  let q := Real.sqrt d
  have hk : k.det = h.det⁻¹ := metric_inverse_det h hh.ne
  have hd : 0 < d := by
    change 0 < -k.det
    exact neg_pos.mpr (hk.symm ▸ inv_lt_zero'.mpr hh)
  have hq : 0 < q := Real.sqrt_pos.mpr hd
  have hsq : q^2 = d := Real.sq_sqrt hd.le
  have hs : Real.sqrt (-h.det) = q⁻¹ := by
    change Real.sqrt (-h.det) = (Real.sqrt (-k.det))⁻¹
    rw [hk, neg_inv, Real.sqrt_inv, inv_inv]
  have hcoef :
      -(k.1 * δ.2.2 + k.2.2 * δ.1 - 2 * k.2.1 * δ.2.1) =
        d * δ.contraction h := by
    unfold d
    rw [hk]
    dsimp [k, inverse, contraction]
    field_simp [hh.ne]
    ring
  have hexpand (t : ℝ) : -(affineInverseMetric k δ t).det =
      d + (d * δ.contraction h) * t - δ.det * t^2 := by
    rw [← hcoef]
    unfold affineInverseMetric d det
    ring
  have hdet : HasDerivAt (fun t => -(affineInverseMetric k δ t).det)
      (d * δ.contraction h) 0 := by
    simp_rw [hexpand]
    have h₁ : HasDerivAt (fun t : ℝ => d + d * δ.contraction h * t)
        (d * δ.contraction h) 0 := by
      exact HasDerivAt.const_add d (hasDerivAt_const_mul (d * δ.contraction h))
    have h₂ : HasDerivAt (fun t : ℝ => δ.det * t^2) 0 0 := by
      simpa only [Nat.reduceSub, pow_one, mul_zero] using
        HasDerivAt.const_mul δ.det (hasDerivAt_pow 2 (0 : ℝ))
    simpa only [sub_zero, Pi.sub_def] using HasDerivAt.sub h₁ h₂
  have hval : -(affineInverseMetric k δ 0).det = d := by simp [hexpand]
  have hroot := hdet.sqrt (by rw [hval]; exact hd.ne')
  rw [hval] at hroot
  have hrootVal : Real.sqrt (-(affineInverseMetric k δ 0).det) = q := by rw [hval]
  have hinv := hroot.inv (by rw [hrootVal]; exact hq.ne')
  rw [hrootVal] at hinv
  change HasDerivAt _ (-(d * δ.contraction h / (2 * q)) / q^2) 0 at hinv
  have hder : -(d * δ.contraction h / (2 * q)) / q^2 =
      -(δ.contraction h / (2 * q)) := by
    rw [← hsq]
    field_simp [hq.ne']
  rw [hder] at hinv
  have htr (t : ℝ) : (affineInverseMetric k δ t).contraction g =
      k.contraction g + t * δ.contraction g := by
    unfold affineInverseMetric contraction
    ring
  have htrace : HasDerivAt (fun t => (affineInverseMetric k δ t).contraction g)
      (δ.contraction g) 0 := by
    simp_rw [htr]
    exact HasDerivAt.const_add (k.contraction g) (hasDerivAt_mul_const (δ.contraction g))
  have haction := (hinv.mul htrace).const_mul (-T / 2)
  have hact := haction.congr_of_eventuallyEq (f₁ :=
    fun t => polyakov T (affineInverseMetric k δ t).inverse g) ?_
  · change HasDerivAt _ (-T / 2 *
      (-(δ.contraction h / (2 * q)) * (affineInverseMetric k δ 0).contraction g +
        (Real.sqrt (-(affineInverseMetric k δ 0).det))⁻¹ * δ.contraction g)) 0 at hact
    rw [hrootVal, htr 0, zero_mul, add_zero] at hact
    have heq : -T / 2 * (-(δ.contraction h / (2 * q)) * k.contraction g +
        q⁻¹ * δ.contraction g) = metricFirstVariation T h g δ := by
      unfold metricFirstVariation
      rw [hs]
      change -T / 2 * (-(δ.contraction h / (2 * q)) * k.contraction g +
        q⁻¹ * δ.contraction g) =
        -T / 2 * q⁻¹ * (δ.contraction g - k.contraction g / 2 * δ.contraction h)
      field_simp [hq.ne']
      ring
    rw [heq] at hact
    exact hact
  · filter_upwards [hdet.continuousAt.eventually_ne (by rw [hval]; exact hd.ne')] with t ht
    have hne : (affineInverseMetric k δ t).det ≠ 0 := neg_ne_zero.mp ht
    unfold polyakov
    rw [metric_inverse_det _ hne, metric_inverse_inverse _ hne, neg_inv, Real.sqrt_inv]
    simp only [Pi.mul_apply, Pi.inv_apply]
    ring

theorem stationary_polyakov (T : ℝ) (h g : SymmetricMetric)
    (hT : T ≠ 0) (hh : h.det < 0)
    (hstat : ∀ δ, deriv (fun t => polyakov T (affineInverseMetric h.inverse δ t).inverse g) 0 = 0) :
    g = h.scale (h.inverse.contraction g / 2) := by
  apply stationary_metric_proportional T h g hT hh
  intro δ
  rw [← (polyakov_inverse_derivative T h g δ hh).deriv, hstat δ]

end QBDMathlib.Ch18
```

**Verification Summary:**

The Lean 4 kernel with Mathlib differentiates the $2 \times 2$ Polyakov action with respect to the inverse auxiliary metric, proves conformal proportionality at stationarity, and certifies exact on-shell reduction to $-T \sqrt{-\det g}$. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Auxiliary Metric Elimination** <Ref id="18.1.5" label="§18.1.5" />.

### 18.1.5.3 Commentary: Auxiliary Worldsheet Metric {#18.1.5.3}

:::info[**Independence of the Cell Action from the Auxiliary Weyl Scale**]
:::

Formulating the Polyakov action on the causal tube replaces the square root of the induced metric determinant by a functional with an auxiliary metric. The auxiliary variable has no radial or time derivatives in this cell calculation. Its equation therefore constrains the metric on the same cell where the induced tensor is evaluated.

At a stationary point the worldsheet stress vanishes and fixes the auxiliary tensor up to a positive scale. In two dimensions the area density scales by the same factor by which the inverse metric scales down, so the cell functional loses all dependence on that freedom. This gives the induced area action on each nondegenerate cell. Relating it to the graph requires calibrating the cost of each update against the cell area, a geometric input absent from the auxiliary equation.

---

### 18.1.6 Lemma: Calibrated Update-Count Area Limit {#18.1.6}

:::info[**Convergence to the Worldsheet Area Action due to Vanishing Aggregate Calibration Error and Convergent Area Sums**]
:::

Suppose the nonnegative cell areas $a_{j,p}$ sum to a convergent worldsheet area $A$, the signed action is $S_j=-\sum_p\epsilon_{j,p}$, and $\sum_p|\epsilon_{j,p}-T_0a_{j,p}|\to0$. Then $S_j\to -T_0 A$.

### 18.1.6.1 Proof: Calibrated Update-Count Area Limit {#18.1.6.1}

:::tip[**Action Convergence through Separate Calibration and Area Errors**]
:::

**I. Accumulated Calibration Error**

The cells of **Causal Tube** <Ref id="18.1.1" label="§18.1.1" /> supply the partition for the quadrature. The area on each cell is the induced area in **Auxiliary Metric Elimination** <Ref id="18.1.5" label="§18.1.5" />.

Let $A_j=\sum_p a_{j,p}$ and $S_j=-\sum_p\epsilon_{j,p}$ denote the discrete area and signed action. Then

$$
|S_j+T_0A|
=\left|S_j+T_0A_j+T_0(A-A_j)\right|
=\left|-\sum_p(\epsilon_{j,p}-T_0a_{j,p})+T_0(A-A_j)\right|
\le\sum_p|\epsilon_{j,p}-T_0a_{j,p}|+|T_0|\,|A_j-A|.
$$

**II. Common-Area Calibration**

For $M_j$ cells of common positive area $a_j$ and cost $\epsilon_j$, expand the first term of the estimate:

$$
\sum_{p=1}^{M_j}|\epsilon_j-T_0a_j|
=M_ja_j|\epsilon_j/a_j-T_0|=A_j|\epsilon_j/a_j-T_0|.
$$

Convergence of $A_j$ bounds them by a common $M>0$. For each $\varepsilon>0$, the ratio condition gives an index beyond which $|\epsilon_j/a_j-T_0|<\varepsilon/(2M)$, and quadrature gives an index beyond which $|T_0||A_j-A|<\varepsilon/2$. Beyond the larger index,

$$
|S_j+T_0 A|\le A_j|\epsilon_j/a_j-T_0|+|T_0||A_j-A|<\varepsilon.
$$

For $T_0=0$ the second term vanishes at every index.

**III. Nonuniform Cell Limit**

For arbitrary cell areas, let $E_j=\sum_p|\epsilon_{j,p}-T_0a_{j,p}|$. Given $\varepsilon>0$, the stipulated convergence gives indices $j_E,j_A$ such that $E_j<\varepsilon/2$ for $j\ge j_E$ and $|A_j-A|<\varepsilon/[2(1+|T_0|)]$ for $j\ge j_A$. For $j\ge\max\{j_E,j_A\}$, the bound from Part I gives

$$
|S_j+T_0A|\le E_j+|T_0|\,|A_j-A|
<\frac{\varepsilon}{2}+\frac{|T_0|\varepsilon}{2(1+|T_0|)}
<\varepsilon .
$$

The estimate also applies when $T_0=0$, since the quadrature term is then identically zero.

**IV. Convergence of the Signed Action**

The vanishing total calibration error and convergent quadrature imply $S_j\to-T_0 A$.

Q.E.D.

### 18.1.6.2 Type-Theoretic Validation via Lean 4 and Mathlib {#18.1.6.2}

:::note[**Lean 4 Encoding of Calibrated Update-Count Area Limit via Cellwise Triangle Inequality and Uniform Continuum Limit**]
:::

Type-theoretic certification of the cellwise calibration error control and convergence of discrete worldsheet update sums to the continuum Nambu-Goto action $-T A$ established in **Calibrated Update-Count Area Limit** <Ref id="18.1.6" label="§18.1.6" /> proceeds via the following verification strategy:

1.  **Model:** Sequences of finite worldsheet cell decompositions with local action costs $\varepsilon_j(p)$ and cell areas $a_j(p)$, plus uniform $M_j$-cell refinements.
2.  **Certified Claims:** The deviation $|{-}\sum_p \varepsilon(p) + T A|$ is bounded by $\sum_p |\varepsilon(p) - T a(p)| + |T| |\sum_p a(p) - A|$; whenever both calibration and area remainders vanish, the discrete action converges to $-T A$; and uniform cells with $M_j a_j \to A$ and $\varepsilon_j / a_j \to T$ converge to $-T A$.
3.  **Scope Boundary:** Continuum convergence takes vanishing total calibration defect and total cell-area convergence to $A$ as explicit refinement hypotheses.

```lean
module
public import QBDMathlib.Ch18.Defs
@[expose] public section

open Filter
open scoped BigOperators Topology

namespace QBDMathlib.Ch18

theorem calibration_bound {ι : Type*} (cells : Finset ι) (ε a : ι → ℝ) (T A : ℝ) :
    |-(∑ p ∈ cells, ε p) + T*A| ≤
      (∑ p ∈ cells, |ε p - T*a p|) + |T| * |(∑ p ∈ cells, a p) - A| := by
  have he : -(∑ p ∈ cells, ε p) + T*A =
      -(∑ p ∈ cells, (ε p - T*a p)) + T*(A - ∑ p ∈ cells, a p) := by
    rw [Finset.sum_sub_distrib, ← Finset.mul_sum]
    ring
  rw [he]
  refine (abs_add_le ..).trans ?_
  rw [abs_neg, abs_mul, abs_sub_comm A]
  exact add_le_add (Finset.abs_sum_le_sum_abs (fun p => ε p - T*a p) cells) le_rfl

theorem calibrated_area_limit {ι : Type*} (cells : ℕ → Finset ι)
    (ε a : ℕ → ι → ℝ) (T A : ℝ)
    (he : Tendsto (fun j => ∑ p ∈ cells j, |ε j p - T*a j p|) atTop (𝓝 0))
    (ha : Tendsto (fun j => ∑ p ∈ cells j, a j p) atTop (𝓝 A)) :
    Tendsto (fun j => -(∑ p ∈ cells j, ε j p)) atTop (𝓝 (-T*A)) := by
  have hz := (ha.sub (tendsto_const_nhds (x := A))).abs
  rw [sub_self, abs_zero] at hz
  have hh := he.add ((tendsto_const_nhds (x := |T|)).mul hz)
  rw [mul_zero, add_zero] at hh
  apply tendsto_iff_dist_tendsto_zero.mpr
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hh
    (fun _ => dist_nonneg) ?_
  intro j
  dsimp only
  rw [Real.dist_eq, show -(∑ p ∈ cells j, ε j p) - -T * A =
    -(∑ p ∈ cells j, ε j p) + T*A by ring]
  exact calibration_bound (cells j) (ε j) (a j) T A

theorem uniform_calibration (M : ℕ → ℕ) (ε a : ℕ → ℝ) (T A : ℝ)
    (hp : ∀ j, 0 < a j)
    (ha : Tendsto (fun j => (M j : ℝ)*a j) atTop (𝓝 A))
    (hε : Tendsto (fun j => ε j / a j) atTop (𝓝 T)) :
    Tendsto (fun j => -((M j : ℝ)*ε j)) atTop (𝓝 (-T*A)) := by
  have heq : (fun j => -((M j : ℝ)*ε j)) =
      fun j => -(ε j / a j * ((M j : ℝ) * a j)) := by
    funext j
    field_simp [(hp j).ne']
  rw [heq]
  simpa only [neg_mul] using (hε.mul ha).neg

end QBDMathlib.Ch18
```

**Verification Summary:**

The Lean 4 kernel with Mathlib certifies the finite-cell calibration inequality and proves convergence of calibrated discrete update sums to the continuum worldsheet action $-T A$. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Calibrated Update-Count Area Limit** <Ref id="18.1.6" label="§18.1.6" />.

### 18.1.6.3 Commentary: Tension Scale as Action per Area {#18.1.6.3}

:::info[**Control of Worldsheet Action via Area-Weighted Calibration under Refinement**]
:::

A unit of graph action and a unit of geometric area have different dimensions. Dividing the first by the second assigns a tension. At a fixed mesh the ratio makes a definite statement about the chosen cell size. A refinement study asks whether the ratios remain compatible with a finite physical tension as the cell sizes decrease.

The sum of absolute residuals controls the accumulation of calibration error, including when the cells have unequal areas. In the uniform case the residual factors into the total area times the error in the inferred tension, so a bounded total area turns a vanishing tension error into a vanishing action error. The geometric quadrature supplies a separate limit for the total area itself. Both controls are needed when the same physical worldsheet is represented at different resolutions.

---

### 18.1.7 Proof: Action Equivalence (Nambu-Goto) {#18.1.7}

:::tip[**Nambu-Goto Limit from Metric Elimination and Calibrated Area Quadrature**]
:::

**I. Area and Calibration**

Eliminating the auxiliary metric by **Auxiliary Metric Elimination** <Ref id="18.1.5" label="§18.1.5" /> puts the Polyakov functional in cellwise determinant form. The calibrated total error compares the cell areas to the actual update costs (**Calibrated Update-Count Area Limit** <Ref id="18.1.6" label="§18.1.6" />).

**II. Worldsheet Quadrature**

The auxiliary metric calculation gives $h=c^{-1}g$ on the positive-scale branch. Keeping the coordinate cell weight implicit on both sides, its action contribution is

$$
-\frac{T_0}{2}\sqrt{-\det h}\,h^{ab}g_{ab}
=-\frac{T_0}{2}(c^{-1}\sqrt{-\det g})(2c)
=-T_0\sqrt{-\det g}.
$$

With the cell coordinate weights included let $A_j$ be the resulting discrete induced area. The error of comparing the graph update action to $-T_0 A_j$ is bounded by the weighted calibration residual $\sum_p|\epsilon_{j,p}-T_0a_{j,p}|$. The separate quadrature premise gives $A_j\to\int\sqrt{-\det g}\,\mathrm{d}^2\sigma$. Let $A=\int\sqrt{-\det g}\,\mathrm{d}^2\sigma$. With $S_j=-\sum_p\epsilon_{j,p}$ insert and subtract $T_0A_j$ to obtain

$$
\begin{aligned}
|S_j+T_0 A|
&=\left|-\sum_p(\epsilon_{j,p}-T_0a_{j,p})+T_0(A-A_j)\right|\\
&\le \sum_p|\epsilon_{j,p}-T_0a_{j,p}|+|T_0||A-A_j|\longrightarrow0 .
\end{aligned}
$$

**III. Confinement and Discrete Path Weights**

At fixed endpoints the contribution of length excess in the directed path sum has the geometric bound of **Minimum-Action Directed Paths** <Ref id="18.1.3" label="§18.1.3" />. The static energy scaling from **Linear Flux-Tube Confinement Bounds** <Ref id="18.1.4" label="§18.1.4" /> follows in the admitted flux sector.

**IV. Continuum Action Equality**

Under the stated calibration and quadrature, the signed update action converges to the Nambu-Goto action at tension $T_0$.

Q.E.D.

### 18.1.7.1 Example: Accumulated Error on a Refining Worldsheet {#18.1.7.1}

:::tip[**A Vanishing Cell Error with a Finite Action Shift**]
:::

**I. Area on a Nonuniform Sheet**

Take the unit square in coordinates $(t,x)$ with induced metric $g=\operatorname{diag}(-1,(1+x)^2)$ and tension $T_0=2$. Choose the auxiliary metric $h=g/3$. The inverse metric contributes a factor of three in the contraction, while the volume density contributes its reciprocal (**Auxiliary Metric Elimination** <Ref id="18.1.5" label="§18.1.5" />).

$$
-\frac{T_0}{2}\sqrt{-\det h}\,h^{ab}g_{ab}
=-\frac{1+x}{3}\cdot6=-2(1+x).
$$

The area is $A=\int_0^1(1+x)\,\mathrm dx=3/2$, so the target action is $-3$.

**II. Two Errors at Finite Resolution**

Partition each coordinate into $n$ equal intervals. In column $i=0,\ldots,n-1$ sample the density at the left endpoint. Each of the $n$ cells in that column has area $a_i=(1+i/n)/n^2$. Hence

$$
A_n=n\sum_{i=0}^{n-1}a_i
=1+\frac{n(n-1)}{2n^2}=\frac32-\frac1{2n}.
$$

Charge each cell $\epsilon_i=2a_i+1/(2n^3)$. The aggregate calibration error is $n^2/(2n^3)=1/(2n)$. With the negative sign for the action, the calibration and quadrature errors partly cancel (**Calibrated Update-Count Area Limit** <Ref id="18.1.6" label="§18.1.6" />).

$$
S_n=-2A_n-\frac1{2n}=-3+\frac1{2n}.
$$

**III. A Bias Proportional to Cell Size**

Keep the same area samples and change the excess cost to $1/(2n^2)$ per cell. This excess still tends to zero on every cell. Summing over the sheet gives

$$
S_n=-2A_n-n^2\frac1{2n^2}=-3+\frac1n-\frac12
\longrightarrow-\frac72.
$$

At $n=2$ the second rule gives the exact target $-3$ because the two errors cancel. Further refinement removes the quadrature error while the total excess cost stays at $1/2$. Agreement on that mesh therefore conceals the wrong limiting action.

### 18.1.7.2 Calculation: Disordered-Lattice Flux-Tube Benchmark {#18.1.7.2}

:::note[**Estimation of the Linear Cost Coefficient from Shortest Paths on Disordered Grids**]
:::

Verification of the finite disordered-path cost fit in **Action Equivalence (Nambu-Goto)** <Ref id="18.1.7" label="§18.1.7" /> is based on the following protocols:

1.  **Disordered Grids:** Thirty square lattices are sampled for each separation from the listed set between 2 and 24. Each edge receives an independently perturbed positive weight.
2.  **Shortest Paths:** A weighted graph distance between two sites in the central column supplies the minimum cost for that sample. The mean is evaluated independently at each separation.
3.  **Finite Fit:** The mean costs are fitted to $\sigma L+V_0-\gamma/L$. The run checks the sign of the fitted linear coefficient and records the remaining fit parameters.

```python
import networkx as nx
import numpy as np
from scipy.optimize import curve_fit

def fit_weighted_paths():
    """§18.1.7.2: Fit mean weighted-path costs to sigma L + V0 - gamma/L."""
    print("Disordered-Lattice Weighted-Path Benchmark (Section 18.1.7.2)")
    print("=" * 80)

    separations = [2, 4, 6, 8, 10, 12, 16, 20, 24]
    energies = []

    np.random.seed(42)
    n_samples = 30  # Number of independent random grids

    print(f"{'Separation (L)':<18} | {'Mean Path Cost':<20} | {'Mean Cost / L':<20} | {'Status'}")
    print("-" * 85)

    for L in separations:
        grid_size = L + 12
        sample_actions = []

        for sample in range(n_samples):
            G = nx.grid_2d_graph(grid_size, grid_size)

            # Use independent clipped Gaussian edge weights.
            for u, v in G.edges():
                G[u][v]['weight'] = max(0.1, 1.0 + np.random.normal(0.0, 0.15))

            source = (grid_size // 2, 2)
            sink = (grid_size // 2, 2 + L)

            min_action = nx.shortest_path_length(G, source, sink, weight='weight')
            sample_actions.append(min_action)

        mean_energy = float(np.mean(sample_actions))
        energies.append(mean_energy)

        eff_tension = mean_energy / L
        status = "sampled"

        print(f"{L:<18} | {mean_energy:<20.4f} | {eff_tension:<20.4f} | {status}")

    print("-" * 85)

    # Fit the phenomenological cost model: V(L) = sigma * L + V_0 - gamma / L
    def string_potential(L, sigma, V_0, gamma):
        return sigma * L + V_0 - (gamma / L)

    popt, _ = curve_fit(string_potential, separations, energies, p0=[1.0, 0.0, 0.1])
    sigma_fit, V0_fit, gamma_fit = popt

    # Reference Luescher coefficient for the separate 3D effective-string model: pi / 24.
    gamma_theory = np.pi / 24.0
    assert sigma_fit > 0

    print(f"Weighted-Path Cost Fit:")
    print(f"  Linear Coefficient (sigma):      {sigma_fit:.4f} cost per lattice step")
    print(f"  Offset (V_0):    {V0_fit:.4f}")
    print(f"  Inverse-Length Coefficient (gamma): {gamma_fit:.4f}  (Reference Value = {gamma_theory:.4f})")
    print("-" * 85)
    print("checks:")
    print("1. Random Grid Sampling               : 30 realizations per separation")
    print("2. Positive Fitted Linear Term        : pass")
    print("3. Inverse-Length Coefficient         : reported as a fitted parameter")
    print("=" * 80)

if __name__ == "__main__":
    fit_weighted_paths()
```

**Simulation Results:**

```text
Disordered-Lattice Weighted-Path Benchmark (Section 18.1.7.2)
================================================================================
Separation (L)     | Mean Path Cost       | Mean Cost / L        | Status
-------------------------------------------------------------------------------------
2                  | 1.9534               | 0.9767               | sampled
4                  | 4.0229               | 1.0057               | sampled
6                  | 6.0378               | 1.0063               | sampled
8                  | 8.0510               | 1.0064               | sampled
10                 | 9.8751               | 0.9875               | sampled
12                 | 11.9791              | 0.9983               | sampled
16                 | 16.0875              | 1.0055               | sampled
20                 | 19.7975              | 0.9899               | sampled
24                 | 24.0523              | 1.0022               | sampled
-------------------------------------------------------------------------------------
Weighted-Path Cost Fit:
  Linear Coefficient (sigma):      0.9966 cost per lattice step
  Offset (V_0):    0.0434
  Inverse-Length Coefficient (gamma): 0.1324  (Reference Value = 0.1309)
-------------------------------------------------------------------------------------
checks:
1. Random Grid Sampling               : 30 realizations per separation
2. Positive Fitted Linear Term        : pass
3. Inverse-Length Coefficient         : reported as a fitted parameter
================================================================================
```

**Conclusion:**
The cost at separation 24 is 24.0523, and the fit gives $\sigma=0.9966$, $V_0=0.0434$, and $\gamma=0.1324$. The fitted linear coefficient is positive, as in the cost-growth estimate of **Linear Flux-Tube Confinement Bounds** <Ref id="18.1.4.1" label="§18.1.4.1" />. The sampled minima corroborate the proof's linear growth comparison over the tested separations.

### 18.1.7.3 Type-Theoretic Validation via Lean 4 and Mathlib {#18.1.7.3}

:::note[**Lean 4 Encoding of Action Equivalence (Nambu-Goto) via Cellwise Metric Elimination and Continuum Convergence**]
:::

Type-theoretic certification of the unified convergence of calibrated discrete worldsheet sums with cellwise stationary auxiliary metrics to the continuum Nambu-Goto action $-T A$ established in **Action Equivalence (Nambu-Goto)** <Ref id="18.1.2" label="§18.1.2" /> proceeds via the following verification strategy:

1.  **Model:** Refinement sequences of finite cell decompositions carrying cellwise Lorentzian auxiliary metrics $h_{j,p}$, induced metrics $g_{j,p}$, local update costs $\varepsilon_{j,p}$, and coordinate weights.
2.  **Certified Claims:** Combining cellwise Polyakov stationarity on the positive branch with vanishing calibration defect and Riemann-sum area convergence proves that both the discrete update sum and the stationary Polyakov sum converge identically to the Nambu-Goto action $-T A$.
3.  **Scope Boundary:** The unified limit assumes cellwise Lorentzian stationarity, positive conformal factor, and vanishing calibration and area defects.

```lean
module
public import QBDMathlib.Ch18.L18_1_3_MinimumActionDirectedPaths
public import QBDMathlib.Ch18.L18_1_4_LinearFluxTubeBounds
public import QBDMathlib.Ch18.L18_1_5_AuxiliaryMetricElimination
public import QBDMathlib.Ch18.L18_1_6_CalibratedAreaLimit
@[expose] public section

open Filter
open scoped BigOperators Topology

namespace QBDMathlib.Ch18

theorem nambu_goto_action_equivalence {ι : Type*} (cells : ℕ → Finset ι)
    (h g : ℕ → ι → SymmetricMetric) (ε weight : ℕ → ι → ℝ) (T A : ℝ)
    (hT : T ≠ 0)
    (hh : ∀ j p, (h j p).det < 0)
    (hc : ∀ j p, 0 < (h j p).inverse.contraction (g j p) / 2)
    (hs : ∀ j p δ, deriv (fun t =>
      polyakov T (affineInverseMetric (h j p).inverse δ t).inverse (g j p)) 0 = 0)
    (he : Tendsto (fun j => ∑ p ∈ cells j,
      |ε j p - T * (weight j p * Real.sqrt (-(g j p).det))|) atTop (𝓝 0))
    (ha : Tendsto (fun j => ∑ p ∈ cells j,
      weight j p * Real.sqrt (-(g j p).det)) atTop (𝓝 A)) :
    (∀ j, (∑ p ∈ cells j, weight j p * polyakov T (h j p) (g j p)) =
      -T * ∑ p ∈ cells j, weight j p * Real.sqrt (-(g j p).det)) ∧
    Tendsto (fun j => -(∑ p ∈ cells j, ε j p)) atTop (𝓝 (-T*A)) := by
  refine ⟨?_, calibrated_area_limit cells ε _ T A he ha⟩
  intro j
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro p _
  rw [on_shell_area T _ _ _ (hh j p) (hc j p)
    (stationary_polyakov T _ _ hT (hh j p) (hs j p))]
  ring

end QBDMathlib.Ch18
```

**Verification Summary:**

The Lean 4 kernel with Mathlib unites cellwise auxiliary metric elimination with calibrated update-count convergence into a single end-to-end Nambu-Goto action equivalence certificate. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Action Equivalence (Nambu-Goto)** <Ref id="18.1.2" label="§18.1.2" />.

---

### 18.1.Z Implications and Synthesis {#18.1.Z}

:::note[**Relativistic Strings from Discrete Worldsheets**]
:::

The continuum string limit takes shape through the **Causal Tube** <Ref id="18.1.1" label="§18.1.1" /> and **Action Equivalence (Nambu-Goto)** <Ref id="18.1.2" label="§18.1.2" />. On static slices, excess-length path tails decay exponentially against path multiplicity, sandwiching the static flux-chain energy between two linear inequalities without assuming uniqueness of the minimizing chain (**Linear Flux-Tube Confinement Bounds** <Ref id="18.1.4" label="§18.1.4" />); the disordered-lattice flux-tube benchmark illustrates this shortest-route scaling directly. Dynamically, eliminating the unconstrained Weyl scale on every nondegenerate worldsheet cell recovers the exact cellwise Nambu-Goto determinant, and the discrete update ledger converges to the continuum Nambu-Goto action of tension $T_0$ whenever cell costs calibrate against induced areas with summable residual (**Calibrated Update-Count Area Limit** <Ref id="18.1.6" label="§18.1.6" />).

Physically, this bridges discrete graph updates and relativistic string mechanics cleanly. A propagating topological defect sweeps out a two-dimensional spacetime mesh whose local rewrite cost acts as a discrete action density, while flux confinement emerges as a linear energy penalty on stretched connecting chains. Separating static confinement from mesh-refinement quadrature makes clear why string tension is not merely a link count: it is the physical action-per-area scale that survives continuum refinement across cells of varying geometry.

Deriving the classical Nambu-Goto action from calibrated causal tubes establishes the dynamics of an open or closed string sheet, yet a quantum string carries far richer kinematics once a spatial direction is curled into a circle. We turn next to T-duality and the compact spectrum, showing how kinetic momentum and topological winding exchange identically under reciprocal radius inversion while thermal compactification triggers its own distinct winding instability.

---

## 18.2 T-Duality and Spectrum {#18.2}

A braided flux tube sweeping out a Nambu-Goto area explains string tension, but a real string is much more than a classical rubber sheet: it vibrates, travels, and wraps around compact dimensions. Imagine curling one spatial direction into a circle of radius $R$. For a point particle, shrinking that circle is pure pain, because squeezing a wavelength inside a smaller circumference drives its momentum energy $n/R$ sky-high. A closed string, however, has a second trick: it can wind $w$ times around the circle, paying a stretching energy $wR/\alpha'$ that shrinks as the circle collapses. T-duality is the startling symmetry that swaps these two channels whenever $R \leftrightarrow \alpha'/R$.

Trying to describe compact excitations purely through point-particle momentum modes misses half the physics and blinds us to how geometry behaves at small scales. Even on a discrete graph, a finite periodic chain carries only finitely many translation characters, so we must pass carefully to the integer Fourier spectrum of the continuum circle and track which physical projection selects the surviving states. Thermal compactification sharpens this distinction further: antiperiodic fermions on a Euclidean thermal circle can shift the momentum quantization to half-integers, altering which winding mode first turns massless as the radius shrinks.

We unlock this spectrum by defining the commuting kinetic and winding charges $(n,w)$ on the compact circle and combining the left- and right-moving Virasoro constraints into their sum and difference. Adding them yields the mass-squared spectrum; subtracting them enforces level matching between oscillators and compact charges. Inverting the radius $R \to \alpha'/R$ while swapping $n \leftrightarrow w$ and reflecting the compact right-mover preserves both equations and the physical projection identically, proving exact spatial T-duality before we analyze the separate heterotic thermal winding threshold where the Hagedorn instability emerges.

---

### 18.2.1 Definition: Winding vs Kinetic Modes {#18.2.1}

:::tip[**Winding vs Kinetic Modes ($(n,w)$) as the Topological and Translation Charges of a Compact Coordinate**]
:::

**Winding vs Kinetic Modes** is the pair of integer charges $(n,w)$ of a free closed mode on the compact circle $S^1_R=\mathbb R/(2\pi R\mathbb Z)$ of radius $R>0$. The kinetic charge $n$ labels a translation character. The winding charge $w_{\mathrm{wind}}$, written $w$ in the compact-circle formulas, is the signed degree of the closed spatial worldsheet map into $S^1_R$. It labels the homotopy sector in $\pi_1(S^1_R)\cong\mathbb Z$.

Let $T_\delta$ denote translation by $\delta$ acting separately on each winding sector. On the orthogonal direct sum of these sectors the winding operator $W$ acts by multiplication by $w$ on the sector component $\psi_w$, with domain $\sum_w w^2\|\psi_w\|^2<\infty$. A joint mode $|n,w\rangle$ has circle wavefunction $f_n(x)=(2\pi R)^{-1/2}\mathrm{e}^{\mathrm{i}n x/R}$ in its sector.

$$
(T_\delta f)(x)=f(x+\delta\bmod 2\pi R),\qquad
T_\delta|n,w\rangle=\mathrm{e}^{\mathrm{i}n\delta/R}|n,w\rangle,\qquad
W|n,w\rangle=w|n,w\rangle .
$$

The translation character is single-valued precisely when $\mathrm{e}^{2\pi\mathrm{i}n}=1$. A real lift of the spatial loop changes by $2\pi Rw$ after one circuit. In units $\hbar=c=1$, its kinetic momentum and the length and energy of the uniform winding representative are

$$
p_n=\frac nR,\qquad L_w=2\pi R|w|,\qquad
E_{\mathrm{wind}}=\sigma L_w=\frac{|w|R}{\alpha'},\qquad
\sigma=\frac1{2\pi\alpha'},\quad\alpha'>0 .
$$

The sign of $w$ specifies orientation and enters the chiral momenta. The compact term formed from their average square is

$$
p_L=\frac nR+\frac{wR}{\alpha'},\qquad
p_R=\frac nR-\frac{wR}{\alpha'},\qquad
\frac{p_L^2+p_R^2}{2}=\left(\frac nR\right)^2+\left(\frac{wR}{\alpha'}\right)^2 .
$$

The excerpts formalize the circle mode and compact momenta. The momentum formulas take real arguments, while the circle mode uses an integer translation label.

**Lean 4 (`QBDMathlib.Ch18.L18_2_3_TranslationWindingDecomposition`):**
```lean
def circleMode (R : ℝ) (n : ℤ) (x : ℝ) : ℂ :=
  (Real.sqrt (2 * Real.pi * R) : ℂ)⁻¹ *
    Complex.exp ((n : ℂ) * I / (R : ℂ) * (x : ℂ))
```

**Lean 4 (`QBDMathlib.Ch18.Defs`):**
```lean
def pLeft (R α n w : ℝ) : ℝ := n / R + w * R / α

def pRight (R α n w : ℝ) : ℝ := n / R - w * R / α

def compactMass (R α n w : ℝ) : ℝ := (n / R)^2 + (w * R / α)^2
```

### 18.2.1.1 Diagram: Winding/Momentum Duality {#18.2.1.1}

:::note[**Exchange of Compact Modes by Reciprocal Spatial Radii**]
:::

```text
COMPACT DIMENSION (Circle of Radius R)

      (A) MOMENTUM MODE (n)              (B) WINDING MODE (w)
      Standard Particle Motion           Topological Soliton

          /---\                                 _______
         /     \  (Wave Packet)           -----/-------\-----
      --|   P   |--> v                   |     | Graph |     |
         \     /                         |     | Loop  |     |
          \---/                          |     \_______/     |
                                         |                   |
      Momentum: |n| / R                  Winding: |w| R / alpha'
      (Quantized Momentum)               (Stretching Tension)

      -------------------------------------------------------

      THE DUALITY MAP (R -> alpha'/R):

      Small R (Tiny Circle):             Large R (Big Circle):
      - Momentum (n) is High Energy.     - Momentum (n) is Low Energy.
      - Winding (w) is Low Energy.       - Winding (w) is High Energy.
        (Short string to wrap)             (Long string to wrap)
```

### 18.2.1.2 Commentary: Big Circle and the Little Circle {#18.2.1.2}

:::info[**Spectral Interpretation of Momentum and Winding via Spatial Circle Compactification**]
:::

A wave on a spatial circle fits an integer number of wavelengths around the circumference. Enlarging the circle therefore lowers the momentum associated with a fixed nonzero Fourier label. An extended string also has a signed wrapping number, and enlarging the same circle increases the length it must cover at fixed nonzero winding. A point particle has the first kind of excitation. The extended string carries both, so increasing the radius can raise the energy of one sector while lowering that of another.

The reciprocal-radius map changes which charge is called momentum and which is called winding. In the chiral description this leaves the left-moving compact momentum fixed and reverses the right-moving one. The implication for the physical spectrum depends on how that reversal acts on the oscillator sector and on the physical-state projection. A comparison of the compact zero modes by itself probes only one part of the state space. In particular, the thermal circle has its own boundary conditions and sector selection.

---

### 18.2.2 Theorem: Spectral Invariance (T-Duality) {#18.2.2}

:::info[**Spectral Invariance through Radius Exchange and an Equivariant Projection**]
:::

Suppose a free spatial compact-boson sector has $p_L=n/R+wR/\alpha'$ and $p_R=n/R-wR/\alpha'$ for $R,\alpha'>0$ and integers $n,w$ (**Winding vs Kinetic Modes** <Ref id="18.2.1" label="§18.2.1" />), with matched intercepts, invariant oscillator levels and physical projectors intertwined by momentum-winding exchange and right-moving compact reflection. Then the physical mass spectrum is invariant under $(R,n,w)\mapsto(\alpha'/R,w,n)$.

### 18.2.2.1 Commentary: Argument Outline {#18.2.2.1}

:::tip[**Structure of the Spectral Invariance (T-Duality) Argument via Translation-Winding Decomposition, Virasoro Decoupling, and Thermal Winding Analysis**]
:::

The proof proceeds by construction, decomposing compact circle excitations into commuting kinetic and winding sectors, decoupling the chiral Virasoro mass and level-matching equations under reciprocal radius exchange, and separating the heterotic thermal winding threshold.

```text
• 18.2.2 Theorem Spectral Invariance (T-Duality)  [by construction]
│
├── 18.2.3 Lemma: Translation-Winding Joint Decomposition
│   ├── 18.2.3.1 Proof: Translation-Winding Joint Decomposition
│   ├── 18.2.3.2 Validation: Lean 4 and Mathlib
│   └── 18.2.3.3 Commentary: Two Clocks of a Compact Universe
│
├── 18.2.4 Lemma: Free Compact Boson Virasoro Decoupling
│   ├── 18.2.4.1 Proof: Free Compact Boson Virasoro Decoupling
│   ├── 18.2.4.2 Validation: Lean 4 and Mathlib
│   └── 18.2.4.3 Commentary: Cancellation of Mass Cross Terms
│
├── 18.2.5 Lemma: Heterotic Thermal Winding Instability
│   ├── 18.2.5.1 Proof: Heterotic Thermal Winding Instability
│   ├── 18.2.5.2 Validation: Lean 4 and Mathlib
│   └── 18.2.5.3 Commentary: Self-Dual Radius vs Hagedorn Instability
│
└── 18.2.6 Proof: Spectral Invariance (T-Duality)
    ├── 18.2.6.1 Example: A Momentum Filter under Radius Inversion
    ├── 18.2.6.2 Validation: Lean 4 Core
    └── 18.2.6.3 Validation: Lean 4 and Mathlib
```

---

### 18.2.3 Lemma: Translation-Winding Joint Decomposition {#18.2.3}

:::info[**Joint Translation and Winding Labels from Sector Preservation**]
:::

Suppose translation $T$ preserves the winding sectors of the compact coordinate. Then $T$ and the winding operator $W$ commute on the finite sector span and admit a joint momentum-winding decomposition.

### 18.2.3.1 Proof: Translation-Winding Joint Decomposition {#18.2.3.1}

:::tip[**Direct Construction via Operator Commutativity on the Compactified Lattice**]
:::

**I. Invariant Winding Sectors**

The two labels are those of **Winding vs Kinetic Modes** <Ref id="18.2.1" label="§18.2.1" />. The sector completion uses the orthogonal direct-sum norm from **Vertex Fock Space Formalization** <Ref id="10.3.6" label="§10.3.6" /> with winding in place of size. Distinct eigenspaces are orthogonal, so for finite components $\|\sum_w\psi_w\|^2=\sum_{v,w}\langle\psi_v,\psi_w\rangle=\sum_w\|\psi_w\|^2$. The assumed invariance of each winding eigenspace makes the Fourier calculation a separate decomposition within each sector.

Let $\psi=\sum_{w\in F}\psi_w$ denote a vector with finitely many winding components, where $W\psi_w=w\psi_w$ and $F\subset\mathbb Z$ is finite. Since each $T\psi_w$ lies in the same winding sector,

$$
TW\psi
=T\sum_{w\in F}w\psi_w=\sum_{w\in F}w\,T\psi_w
=W\sum_{w\in F}T\psi_w=WT\psi .
$$

The domain of the diagonal winding operator consists of states satisfying $\sum_w w^2\|\psi_w\|^2<\infty$. Truncation at $|w|\le M$ converges in the graph norm because the discarded norm is $\sum_{|w|>M}(1+w^2)\|\psi_w\|^2\to0$. This establishes the asserted core without assuming that $W$ is bounded.

**II. Finite Fourier Basis**

On the $N$-site circle let $(Tf)(j)=f(j+1\bmod N)$. For $f_k(j)=N^{-1/2}e^{2\pi ikj/N}$ with integral $k$, $f_k(j+N)=f_k(j)$ since $e^{2\pi ik}=1$. Thus even across the periodic wrap,

$$
(Tf_k)(j)=f_k(j+1\bmod N)=N^{-1/2}e^{2\pi ik(j+1)/N}
=e^{2\pi ik/N}f_k(j).
$$

Their inner products are

$$
\langle f_{k'},f_k\rangle=N^{-1}\sum_{j=0}^{N-1}z^j,\qquad z=e^{2\pi i(k-k')/N}.
$$

With $0\le k,k'<N$, $z=1$ occurs exactly at $k=k'$, and the sum then equals $N/N=1$. For $z\ne1$,

$$
(1-z)\sum_{j=0}^{N-1}z^j=1-z^N=0.
$$

The reverse sum over wave numbers has the same geometric form:

$$
\sum_{k=0}^{N-1}f_k(j)\overline{f_k(h)}
=\frac1N\sum_{k=0}^{N-1}e^{2\pi ik(j-h)/N}=\delta_{jh}
\quad(0\le j,h<N).
$$

Thus any vector $a$ on the sites has reconstruction $a(j)=\sum_k f_k(j)\sum_h\overline{f_k(h)}a(h)$. This verifies spanning as well as orthogonality.

**III. Continuous Circle Characters**

On the continuum circle the functions $f_n(x)=(2\pi R)^{-1/2}e^{inx/R}$ are periodic under $x\mapsto x+2\pi R$ for integral $n$. Evaluating translation directly gives

$$
(T_{\delta x}f_n)(x)=\frac{e^{in(x+\delta x)/R}}{\sqrt{2\pi R}}
=e^{in\delta x/R}f_n(x).
$$

The continuum functions are orthonormal since

$$
\langle f_m,f_n\rangle
=\frac{1}{2\pi R}\int_0^{2\pi R}e^{i(n-m)x/R}\,\mathrm{d}x
=\begin{cases}
1 & n=m,\\
\dfrac{e^{2\pi i(n-m)}-1}{2\pi i(n-m)}=0 & n\ne m .
\end{cases}
$$

The algebra of finite linear combinations of these characters contains constants, is closed under conjugation, and separates points on the circle through $e^{ix/R}$. By the complex Stone-Weierstrass theorem it is uniformly dense in the continuous functions on this compact circle. These are dense in $L^2$ for its finite arc-length measure, so a vector orthogonal to all the characters is orthogonal to a dense subspace and must be zero. In winding sector $w$, these functions give the stated basis of translation eigenvectors, with $W$ acting on each as multiplication by $w$.

**IV. Joint Sector Labels**

Translation commutes with winding on the finite sector span. Its characters within each invariant winding sector give the joint decomposition.

Q.E.D.

### 18.2.3.2 Type-Theoretic Validation via Lean 4 and Mathlib {#18.2.3.2}

:::note[**Lean 4 Encoding of Translation-Winding Joint Decomposition via Finite ZMod and Continuum Circle Fourier Bases**]
:::

Type-theoretic certification of the commutativity of sector-preserving translations with winding number, finite $\mathbb{Z}/N\mathbb{Z}$ character orthonormality, and continuum $L^2(S^1_R)$ Fourier completeness established in **Translation-Winding Joint Decomposition** <Ref id="18.2.3" label="§18.2.3" /> proceeds via the following verification strategy:

1.  **Model:** Winding-graded complex vector spaces, finite cyclic group characters on $\mathbb{Z}/N\mathbb{Z}$, and continuum circle modes $e^{i n x / R} / \sqrt{2 \pi R}$ on $[0, 2 \pi R]$.
2.  **Certified Claims:** Winding-preserving linear translations commute with the winding operator; finite cyclic modes are orthonormal and reconstruct arbitrary vectors; continuum circle modes transform by $e^{i n \delta / R}$ under shifts, are orthonormal on $[0, 2 \pi R]$, and form a complete Hilbert basis on the circle of radius $R > 0$.
3.  **Scope Boundary:** Continuum completeness is certified on $L^2$ of the circle of circumference $2 \pi R$ for every $R > 0$.

```lean
module
public import QBDMathlib.Ch18.Defs
public import Mathlib.Analysis.Fourier.ZMod
public import Mathlib.Analysis.Fourier.AddCircle
public import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
@[expose] public section

open scoped BigOperators ComplexConjugate
open Complex AddChar ZMod

namespace QBDMathlib.Ch18

theorem translation_winding_commute {V : ℤ → Type*} [∀ w, AddCommGroup (V w)]
    [∀ w, Module ℂ (V w)] (T : ∀ w, V w →ₗ[ℂ] V w) (ψ : ∀ w, V w) :
    (fun w : ℤ => T w ((w : ℂ) • ψ w)) = fun w : ℤ => (w : ℂ) • T w (ψ w) := by
  funext w
  exact map_smul (T w) _ _

noncomputable section

def finiteMode (N : ℕ) [NeZero N] (k j : ZMod N) : ℂ :=
  (Real.sqrt N : ℂ)⁻¹ * ZMod.stdAddChar (j*k)

theorem finite_mode_translation (N : ℕ) [NeZero N] (k j : ZMod N) :
    finiteMode N k (j + 1) = ZMod.stdAddChar k * finiteMode N k j := by
  unfold finiteMode
  rw [add_mul, one_mul, map_add_eq_mul]
  ring

theorem finite_fourier_reconstruction (N : ℕ) [NeZero N] (a : ZMod N → ℂ) (j : ZMod N) :
    a j = (N : ℂ)⁻¹ * ∑ k : ZMod N, ZMod.stdAddChar (k*j) *
      ∑ h : ZMod N, ZMod.stdAddChar (-(h*k)) * a h := by
  have h := congrFun ((ZMod.dft (N := N) (E := ℂ)).symm_apply_apply a) j
  simpa only [ZMod.invDFT_apply, ZMod.dft_apply, smul_eq_mul] using h.symm

theorem finite_character_orthogonality (N : ℕ) [NeZero N] (k l : ZMod N) :
    (N : ℂ)⁻¹ * ∑ j : ZMod N, ZMod.stdAddChar (j*(l-k)) =
      if l = k then 1 else 0 := by
  have hN : (N : ℂ) ≠ 0 := by exact_mod_cast NeZero.ne N
  split_ifs with h
  · subst l
    simp [hN]
  · have hz : ∑ j : ZMod N, ZMod.stdAddChar ((l-k)*j) = 0 :=
      sum_eq_zero_of_ne_one (ZMod.isPrimitive_stdAddChar N (sub_ne_zero.mpr h))
    rw [show (∑ j : ZMod N, ZMod.stdAddChar (j*(l-k))) = 0 by
      simpa only [mul_comm] using hz, mul_zero]

theorem finite_modes_orthonormal (N : ℕ) [NeZero N] (k l : ZMod N) :
    (∑ j : ZMod N, conj (finiteMode N k j) * finiteMode N l j) =
      if l = k then 1 else 0 := by
  have hN : (0 : ℝ) ≤ N := Nat.cast_nonneg N
  have hs : (Real.sqrt N : ℂ)^2 = (N : ℂ) := by
    rw [← ofReal_pow, Real.sq_sqrt hN, ofReal_natCast]
  have hconj (x : ZMod N) : conj (ZMod.stdAddChar x) = ZMod.stdAddChar (-x) := by
    rw [AddChar.map_neg_eq_inv, ZMod.stdAddChar_apply, ← Circle.coe_inv_eq_conj, Circle.coe_inv]
  rw [← finite_character_orthogonality N k l, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  unfold finiteMode
  rw [map_mul, map_inv₀, conj_ofReal, hconj]
  calc
    _ = ((Real.sqrt N : ℂ)⁻¹)^2 *
      (ZMod.stdAddChar (-(j*k)) * ZMod.stdAddChar (j*l)) := by ring
    _ = (N : ℂ)⁻¹ * ZMod.stdAddChar (j*(l-k)) := by
      rw [inv_pow, hs, ← map_add_eq_mul, show -(j*k) + j*l = j*(l-k) by ring]

def circleMode (R : ℝ) (n : ℤ) (x : ℝ) : ℂ :=
  (Real.sqrt (2 * Real.pi * R) : ℂ)⁻¹ *
    Complex.exp ((n : ℂ) * I / (R : ℂ) * (x : ℂ))

theorem circle_mode_translation (R x shift : ℝ) (n : ℤ) :
    circleMode R n (x + shift) =
      exp ((n : ℂ) * I / (R : ℂ) * (shift : ℂ)) * circleMode R n x := by
  unfold circleMode
  rw [ofReal_add, mul_add, exp_add]
  ring

theorem circle_character_integral (R : ℝ) (hR : 0 < R) (n : ℤ) :
    (∫ x in (0 : ℝ)..(2*Real.pi*R),
        Complex.exp ((n : ℂ)*I/(R : ℂ)*(x : ℂ))) =
      if n = 0 then (2*Real.pi*R : ℝ) else 0 := by
  have hRc : (R : ℂ) ≠ 0 := by exact_mod_cast hR.ne'
  split_ifs with hn
  · subst n
    simp
  · have hnc : (n : ℂ) ≠ 0 := by exact_mod_cast hn
    rw [integral_exp_mul_complex (div_ne_zero (mul_ne_zero hnc I_ne_zero) hRc)]
    push_cast
    rw [show (n : ℂ)*I/(R : ℂ)*(2*(Real.pi : ℂ)*(R : ℂ)) =
      (n : ℂ)*(2*Real.pi*I) by field_simp, exp_int_mul_two_pi_mul_I]
    simp

theorem circle_modes_orthonormal (R : ℝ) (hR : 0 < R) (m n : ℤ) :
    (∫ x in (0 : ℝ)..(2 * Real.pi * R), conj (circleMode R m x) * circleMode R n x) =
      if n = m then 1 else 0 := by
  have hp : 0 < 2 * Real.pi * R := by positivity
  have hs : (Real.sqrt (2 * Real.pi * R) : ℂ)^2 = ((2 * Real.pi * R : ℝ) : ℂ) := by
    rw [← ofReal_pow, Real.sq_sqrt hp.le]
  have hRc : (R : ℂ) ≠ 0 := by exact_mod_cast hR.ne'
  have heq (x : ℝ) : conj (circleMode R m x) * circleMode R n x =
      ((2 * Real.pi * R : ℝ) : ℂ)⁻¹ * exp (((n - m : ℤ) : ℂ) * I / (R : ℂ) * (x : ℂ)) := by
    unfold circleMode
    rw [map_mul, map_inv₀, conj_ofReal, ← exp_conj]
    simp only [map_mul, map_div₀, conj_ofReal, Complex.conj_I, map_intCast]
    rw [mul_mul_mul_comm, ← pow_two, inv_pow, hs, ← exp_add]
    congr 2
    push_cast
    field_simp
    ring
  simp_rw [heq]
  rw [intervalIntegral.integral_const_mul, circle_character_integral R hR (n-m)]
  by_cases h : n = m
  · rw [h, sub_self, ite_eq_left rfl, ite_eq_left rfl]
    exact inv_mul_cancel₀ (by exact_mod_cast hp.ne')
  · simp [h, sub_ne_zero.mpr h]

theorem circle_fourier_complete (R : ℝ) (hR : 0 < R) :
    letI : Fact (0 < 2 * Real.pi * R) := ⟨by positivity⟩
    Orthonormal ℂ (fourierLp (T := 2 * Real.pi * R) (p := 2)) ∧
    Submodule.topologicalClosure (Submodule.span ℂ
      (Set.range (fourierLp (T := 2 * Real.pi * R) (p := 2)))) = ⊤ := by
  let : Fact (0 < 2 * Real.pi * R) := ⟨by positivity⟩
  exact ⟨orthonormal_fourier, span_fourierLp_closure_eq_top (by simp)⟩

end

end QBDMathlib.Ch18
```

**Verification Summary:**

The Lean 4 kernel with Mathlib verifies translation-winding commutativity, finite discrete Fourier orthonormality and inversion, and continuum $S^1_R$ Fourier mode orthonormality and completeness. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Translation-Winding Joint Decomposition** <Ref id="18.2.3" label="§18.2.3" />.

### 18.2.3.3 Commentary: Two Clocks of a Compact Universe {#18.2.3.3}

:::info[**Interpretation of Joint Translation and Winding Labels using Circle Characters**]
:::

Compactified graph topologies can maintain two independent labels in the admitted representation. Translation changes the position around the circle while preserving the winding sector. Within each sector the translation is diagonal in Fourier modes. On a finite cyclic graph the same procedure produces residue classes, since adding the number of sites to a Fourier index leaves the eigenvalue unchanged.

Simultaneous diagonalization gives a basis but leaves the energy assigned to each pair of labels open. The left and right Virasoro momenta supply the quadratic mass combination and the term that pairs oscillator levels. A radius exchange can preserve those expressions while acting nontrivially on the oscillator part. It preserves the admitted spectrum only when the transformation also carries the physical projection to the corresponding one. The distinction separates kinematic charge labels from the dynamical and projection data used in a duality test.

---

### 18.2.4 Lemma: Free Compact Boson Virasoro Decoupling {#18.2.4}

:::info[**Separation of Mass and Matching Conditions by Sum and Difference of the Chiral Constraints**]
:::

Let $p_L,p_R$ be the momenta of the represented free compact boson. Then the average of $p_L^2$ and $p_R^2$ is $(n/R)^2+(wR/\alpha')^2$, and $\alpha'(p_L^2-p_R^2)/4=nw$.

### 18.2.4.1 Proof: Free Compact Boson Virasoro Decoupling {#18.2.4.1}

:::tip[**Worldsheet Constraints by Adding and Subtracting the Two Virasoro Equations**]
:::

**I. Physical Chiral Constraints**

Each joint sector has independent translation and winding labels as in **Translation-Winding Joint Decomposition** <Ref id="18.2.3" label="§18.2.3" />. The compact chiral momenta combine those contributions with opposite winding signs in **Winding vs Kinetic Modes** <Ref id="18.2.1" label="§18.2.1" />.

Let $a=n/R$ and $b=wR/\alpha'$ denote the compact momentum and winding terms, so $p_L=a+b$ and $p_R=a-b$. For each sector the Virasoro constraint contains the same noncompact term $-\alpha'M^2/4$, its compact quadratic term, its oscillator level, and the corresponding intercept. Solving each separately gives

$$
\begin{aligned}
0=-\frac{\alpha'M^2}{4}+\frac{\alpha' p_L^2}{4}+N_L-a_L
&\quad\Longrightarrow\quad M^2=p_L^2+\frac4{\alpha'}(N_L-a_L),\\
0=-\frac{\alpha'M^2}{4}+\frac{\alpha' p_R^2}{4}+N_R-a_R
&\quad\Longrightarrow\quad M^2=p_R^2+\frac4{\alpha'}(N_R-a_R).
\end{aligned}
$$

**II. Average and Compact Mass**

The two mixed terms in the half-sum have opposite coefficients. Thus

$$
\begin{aligned}
M^2&=\tfrac12[(a+b)^2+(a-b)^2]+\frac2{\alpha'}(N_L-a_L+N_R-a_R)\\
&=\tfrac12[(a^2+2ab+b^2)+(a^2-2ab+b^2)]
+\frac2{\alpha'}(N_L-a_L+N_R-a_R)\\
&=(n/R)^2+(w R/\alpha')^2+\frac2{\alpha'}(N_L+N_R-a_L-a_R).
\end{aligned}
$$

**III. Difference and Level Matching**

Subtracting gives

$$
0=\tfrac{\alpha'}4[(a+b)^2-(a-b)^2]+(N_L-a_L)-(N_R-a_R)
=nw+(N_L-a_L)-(N_R-a_R),
$$

where $a=n/R$ and $b=wR/\alpha'$. The cross term survives in the constraint selecting allowed levels.

**IV. Mass and Level Contributions**

The compact mass term is the half-sum of the two squares, $a^2+b^2$. Their difference contributes $\alpha'(p_L^2-p_R^2)/4=nw$ to level matching.

Q.E.D.

### 18.2.4.2 Type-Theoretic Validation via Lean 4 and Mathlib {#18.2.4.2}

:::note[**Lean 4 Encoding of Free Compact Boson Virasoro Decoupling via Chiral Zero-Mode Sum and Difference Identities**]
:::

Type-theoretic certification of the cancellation of momentum-winding cross terms in the mass-squared sum and isolation of the $n w$ level-matching constraint established in **Free Compact Boson Virasoro Decoupling** <Ref id="18.2.4" label="§18.2.4" /> proceeds via the following verification strategy:

1.  **Model:** Real compact radius $R \neq 0$, Regge slope $\alpha' \neq 0$, momentum and winding charges $n, w$, and chiral left-right zero modes $p_L, p_R$.
2.  **Certified Claims:** The half-sum $(p_L^2 + p_R^2)/2$ cancels the cross term identically to yield the compact mass contribution; the scaled difference $(\alpha'/4)(p_L^2 - p_R^2)$ equals $n w$; and the simultaneous left and right Virasoro constraints are logically equivalent to the decoupled mass-squared formula together with $n w + N_L - N_R = 0$.
3.  **Scope Boundary:** The algebraic equivalence holds for all nonzero real radii $R$ and nonzero slopes $\alpha'$.

```lean
module
public import QBDMathlib.Ch18.Defs
@[expose] public section

namespace QBDMathlib.Ch18

theorem compact_halfSum (R α n w : ℝ) :
    (pLeft R α n w ^ 2 + pRight R α n w ^ 2) / 2 = compactMass R α n w := by
  unfold pLeft pRight compactMass
  ring

theorem compact_difference (R α n w : ℝ) (hR : R ≠ 0) (hα : α ≠ 0) :
    α / 4 * (pLeft R α n w ^ 2 - pRight R α n w ^ 2) = n * w := by
  unfold pLeft pRight
  field_simp
  ring

theorem virasoro_decoupling (R α n w m left right : ℝ) (hR : R ≠ 0) (hα : α ≠ 0) :
    (-α * m / 4 + α * pLeft R α n w ^ 2 / 4 + left = 0 ∧
      -α * m / 4 + α * pRight R α n w ^ 2 / 4 + right = 0) ↔
      m = massSquared R α n w left right ∧ n * w + left - right = 0 := by
  have hs := compact_halfSum R α n w
  have hd := compact_difference R α n w hR hα
  have hm : α * massSquared R α n w left right =
      α * compactMass R α n w + 2 * (left + right) := by
    unfold massSquared
    field_simp
  constructor
  · rintro ⟨h₁, h₂⟩
    refine ⟨mul_left_cancel₀ hα ?_, by linarith only [h₁, h₂, hd]⟩
    rw [hm]
    nlinarith only [h₁, h₂, congrArg (fun x => α * x) hs]
  · rintro ⟨rfl, h⟩
    have hs' := congrArg (fun x => α * x) hs
    constructor <;> nlinarith only [hm, hs', hd, h]

end QBDMathlib.Ch18
```

**Verification Summary:**

The Lean 4 kernel with Mathlib certifies exact cross-term cancellation in $(p_L^2 + p_R^2)/2$ and proves full logical equivalence between the chiral Virasoro constraints and the decoupled mass and level-matching equations. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Free Compact Boson Virasoro Decoupling** <Ref id="18.2.4" label="§18.2.4" />.

### 18.2.4.3 Commentary: Cancellation of Mass Cross Terms {#18.2.4.3}

:::info[**Separation of Mass and Level Matching in the Chiral Compact-Momentum Algebra**]
:::

The momenta seen by the left and right worldsheet movers contain the same translational part and opposite winding parts. Squaring either momentum produces a cross term. Averaging the two squares cancels their opposite cross terms and gives the sum that appears in the physical mass. The cancellation is at the level of these two momenta, with their common normalization.

Subtraction gives the level-matching condition because the pure momentum and winding squares cancel, leaving their product with the normalization fixed by the Virasoro equations. A radius exchange preserves that product and interchanges the two pure squares. The symmetry of the zero-mode expressions therefore holds in both constraints for different algebraic reasons. The oscillator levels still have to satisfy the matching rule, which retains information that would be lost by examining the mass expression alone.

---

### 18.2.5 Lemma: Heterotic Thermal Winding Instability {#18.2.5}

:::info[**Thermal Threshold from the First Heterotic Unit-Winding Mass Zero**]
:::

Suppose the flat heterotic thermal sector has no Wilson lines and its thermal projection admits the unit-winding NS ground mode with $|n|=1/2$ and $nw=1/2$. Then the first inverse temperature at which this mode is massless on heating is $\beta_H=\pi(2+\sqrt2)\sqrt{\alpha'}$ in units $k_B=1$.

### 18.2.5.1 Proof: Heterotic Thermal Winding Instability {#18.2.5.1}

:::tip[**Derivation via Euclidean Thermal Circle Compactification**]
:::

**I. Thermal Ground-State Mass**

The mass and level equations have the form derived in **Free Compact Boson Virasoro Decoupling** <Ref id="18.2.4" label="§18.2.4" />. Its momentum and winding terms follow the compact assignments in **Winding vs Kinetic Modes** <Ref id="18.2.1" label="§18.2.1" />, with the current thermal projection admitting half-integral momentum.

The Euclidean circle has radius $R_\tau=\beta/(2\pi)$. For $a_L=1$, $a_R=1/2$ and $N_L=N_R=0$, level matching is $nw-1+1/2=0$ and the oscillator term in the mass is $2(-1-1/2)/\alpha'=-3/\alpha'$. In the admitted sector $|n|=1/2$ and $|w|=1$, giving $m^2=R_\tau^2/\alpha'^2+1/(4R_\tau^2)-3/\alpha'$.

**II. First Threshold**

For the dimensionless squared radius $y=R_\tau^2/\alpha'$, the threshold equation is $y+1/(4y)-3=0$. Multiplying the mass equation by $4\alpha' y$ gives $4y^2-12y+1=0$. The discriminant is $(-12)^2-4\cdot4\cdot1=128=(8\sqrt2)^2$. The roots are

$$
y_\pm=\frac{12\pm8\sqrt2}{8}
=\frac{3\pm2\sqrt2}{2}=\frac{(\sqrt2\pm1)^2}{2},
$$

where the last square expands to $2+1\pm2\sqrt2$. Cooling corresponds to large $y$; on heating $y$ decreases and first crosses $y_+$. Therefore

$$
\beta_H=2\pi\sqrt{\alpha'}\sqrt{y_+}
=2\pi\sqrt{\alpha'}\frac{\sqrt2+1}{\sqrt2}
=\pi(2+\sqrt2)\sqrt{\alpha'}.
$$

**III. Sign of the Admitted Thermal Mass**

The root formulas give $y_++y_-=3$ and $y_+y_-=1/4$. Substituting these into the mass polynomial yields

$$
\alpha' y m^2
=y^2-3y+\tfrac14
=y^2-(y_++y_-)y+y_+y_-=(y-y_+)(y-y_-).
$$

The denominator $\alpha' y$ is positive throughout the radius domain. Since $0<y_-<y_+$, the specified mode has $m^2<0$ precisely for $y_-<y<y_+$ and $m^2>0$ on either side of that closed interval.

**IV. First Thermal Crossing**

On heating the admitted mode first reaches zero mass at $\beta_H=\pi(2+\sqrt2)\sqrt{\alpha'}$.

Q.E.D.

### 18.2.5.2 Type-Theoretic Validation via Lean 4 and Mathlib {#18.2.5.2}

:::note[**Lean 4 Encoding of Heterotic Thermal Winding Instability via Quadratic Factorization and Hagedorn Threshold**]
:::

Type-theoretic certification of the exact root factorization of the thermal winding mass, open tachyonic instability interval $(y_-, y_+)$, and exact heterotic Hagedorn inverse temperature established in **Heterotic Thermal Winding Instability** <Ref id="18.2.5" label="§18.2.5" /> proceeds via the following verification strategy:

1.  **Model:** Dimensionless thermal radius variable $y > 0$, positive slope $\alpha' > 0$, and the heterotic thermal winding mass function with roots $y_{\pm} = (\sqrt{2} \pm 1)^2 / 2$.
2.  **Certified Claims:** Clearing denominators yields the quadratic $4 y^2 - 12 y + 1 = (y - y_+)(y - y_-) \cdot 4$ with $0 < y_- < y_+$; the thermal winding mass is strictly negative if and only if $y_- < y < y_+$ and vanishes precisely at $y_\pm$; and the upper critical point yields the exact Hagedorn inverse temperature $\pi (2 + \sqrt{2}) \sqrt{\alpha'}$.
3.  **Scope Boundary:** Sign and root characterizations hold for all strictly positive $\alpha'$ and $y$.

```lean
module
public import QBDMathlib.Ch18.Defs
@[expose] public section

namespace QBDMathlib.Ch18

noncomputable section

def yMinus : ℝ := (3 - 2 * Real.sqrt 2) / 2
def yPlus : ℝ := (3 + 2 * Real.sqrt 2) / 2

def thermalMass (α y : ℝ) : ℝ := (y + 1 / (4 * y) - 3) / α

theorem thermal_clear (y : ℝ) (hy : 0 < y) :
    y + 1 / (4 * y) - 3 = 0 ↔ 4 * y^2 - 12 * y + 1 = 0 := by
  have h : 4 * y ≠ 0 := by positivity
  rw [← mul_right_inj' h]
  field_simp
  ring_nf

theorem thermal_root_forms :
    yMinus = (Real.sqrt 2 - 1)^2 / 2 ∧ yPlus = (Real.sqrt 2 + 1)^2 / 2 := by
  have hs := Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)
  unfold yMinus yPlus
  constructor <;> nlinarith

theorem thermal_roots (y : ℝ) :
    y^2 - 3*y + 1/4 = (y - yPlus) * (y - yMinus) := by
  unfold yPlus yMinus
  nlinarith only [Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)]

theorem thermal_root_order : 0 < yMinus ∧ yMinus < yPlus := by
  have hp : 0 < Real.sqrt 2 := by positivity
  have hlt : Real.sqrt 2 < 3/2 := by
    nlinarith [Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)]
  unfold yMinus yPlus
  constructor <;> linarith

theorem thermal_mass_factor (α y : ℝ) (hα : 0 < α) (hy : 0 < y) :
    α * y * thermalMass α y = (y - yPlus) * (y - yMinus) := by
  rw [← thermal_roots]
  unfold thermalMass
  field_simp
  ring

theorem thermal_instability (α y : ℝ) (hα : 0 < α) (hy : 0 < y) :
    thermalMass α y < 0 ↔ yMinus < y ∧ y < yPlus := by
  have hp : 0 < α * y := mul_pos hα hy
  have h := thermal_mass_factor α y hα hy
  have hs : thermalMass α y < 0 ↔ α * y * thermalMass α y < 0 := by
    simpa only [mul_zero] using (mul_lt_mul_iff_right₀ (b := thermalMass α y) (c := 0) hp).symm
  rw [hs, h, mul_neg_iff]
  have ho := thermal_root_order.2
  constructor
  · rintro (⟨h₁, h₂⟩ | ⟨h₁, h₂⟩) <;> constructor <;> linarith
  · rintro ⟨h₁, h₂⟩
    exact Or.inr ⟨by linarith, by linarith⟩

theorem thermal_massless_roots (α y : ℝ) (hα : 0 < α) (hy : 0 < y) :
    thermalMass α y = 0 ↔ y = yMinus ∨ y = yPlus := by
  have hαy : α * y ≠ 0 := (mul_pos hα hy).ne'
  rw [← mul_right_inj' hαy, mul_zero, thermal_mass_factor α y hα hy,
    mul_eq_zero, sub_eq_zero, sub_eq_zero, or_comm]

theorem hagedorn_inverse_temperature (α : ℝ) :
    2 * Real.pi * Real.sqrt α * Real.sqrt yPlus =
      Real.pi * (2 + Real.sqrt 2) * Real.sqrt α := by
  have hs : 0 ≤ (2 + Real.sqrt 2) / 2 := by positivity
  have hq : ((2 + Real.sqrt 2) / 2)^2 = yPlus := by
    unfold yPlus
    nlinarith only [Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)]
  rw [← hq, Real.sqrt_sq hs]
  ring

end

end QBDMathlib.Ch18
```

**Verification Summary:**

The Lean 4 kernel with Mathlib factors the heterotic thermal winding mass exactly, certifies the open tachyonic window $(y_-, y_+)$, and derives the exact closed-form Hagedorn inverse temperature $\pi (2 + \sqrt{2}) \sqrt{\alpha'}$. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Heterotic Thermal Winding Instability** <Ref id="18.2.5" label="§18.2.5" />.

### 18.2.5.3 Commentary: Self-Dual Radius vs Hagedorn Instability {#18.2.5.3}

:::info[**Interpretation of the Thermal Threshold in the Heterotic Winding Ensemble**]
:::

Compactifying Euclidean time on a thermal circle of radius $\beta/(2\pi)$ introduces winding modes with masses depending on temperature. In the heterotic comparison the admitted unit-winding ground mode also carries half a unit of thermal momentum. This term changes the polynomial for its massless point and produces two positive roots. Starting at low temperature selects the larger radius as the first instability encountered on heating.

The winding contribution grows at large thermal radius, and the half-integer momentum contribution grows at small radius. The negative intercept can then produce an unstable interval between the two roots. The reciprocal-radius fixed point instead gives the circumference $\beta_{\mathrm{sd}}=2\pi\sqrt{\alpha'}$, equal to $2\pi\ell_P$ under the Planck-scale identification <Cite id="A.126" label="(Mertens et al., 2014)" />. For the Type-II unit-winding ground mode with zero momentum and two half-unit intercepts, the radius term balances $2/\alpha'$ at $\beta_{\mathrm{II}}=2\pi\sqrt{2\alpha'}$. Each massless point diagnoses the onset of an instability for its specified mode, without determining the resulting phase.

---

### 18.2.6 Proof: Spectral Invariance (T-Duality) {#18.2.6}

:::tip[**Invariance of the Projected Spectrum through Right Reflection and Projection Intertwining**]
:::

**I. Inversion of Joint Charges**

The continuum circle has a joint basis with two integer labels (**Translation-Winding Joint Decomposition** <Ref id="18.2.3" label="§18.2.3" />). Exchanging those labels preserves the compact mass contribution and the integer contribution to level matching (**Free Compact Boson Virasoro Decoupling** <Ref id="18.2.4" label="§18.2.4" />).

With $R'=\alpha'/R$, $n'=w$, $w'=n$,

$$
p_L'=wR/\alpha'+n/R=p_L,\qquad
p_R'=wR/\alpha'-n/R=-p_R.
$$

**II. Oscillator Reflection**

For a positive compact right-moving mode number $n$ the reflection changes each oscillator's sign. Hence its contribution to the right-moving level satisfies

$$
\tilde\alpha_{-n}\tilde\alpha_n\longmapsto
(-\tilde\alpha_{-n})(-\tilde\alpha_n)=\tilde\alpha_{-n}\tilde\alpha_n .
$$

Each unreflected term is unchanged as well, so the total $N_R$ is preserved. The stipulated reflection of any right-moving compact fermion preserves its bilinears by the same cancellation of two minus signs. Thus the equality of the squared left and right momenta, together with unchanged oscillator counts and matched intercepts, gives

$$
p_L'^2+\frac4{\alpha'}(N_L'-a_L')
=p_L^2+\frac4{\alpha'}(N_L-a_L),\qquad
p_R'^2+\frac4{\alpha'}(N_R'-a_R')
=p_R^2+\frac4{\alpha'}(N_R-a_R).
$$

Equivalently, the difference constraint from **Free Compact Boson Virasoro Decoupling** <Ref id="18.2.4" label="§18.2.4" /> has unchanged compact term $n'w'=wn=nw$. Thus the level equation has the same zero set under the exchange.

**III. Projected Spectral Bijection**

Let $D$ denote the induced transformation and $P_R,P_{R'}$ the two physical projections. The unprojected transformation is invertible: applying it twice exchanges the labels twice, reflects each indicated oscillator twice and returns $\alpha'/(\alpha'/R)=R$. For a vector $\psi=P_R\psi$, the equivariance premise gives

$$
P_{R'}D\psi=DP_R\psi=D\psi .
$$

For a vector $\varphi=P_{R'}\varphi$ in the target image, multiplication of the equivariance equation on the left and right by $D^{-1}$ gives $P_R D^{-1}=D^{-1}P_{R'}$, hence $P_R D^{-1}\varphi=D^{-1}\varphi$. The two restrictions to projected images are mutual inverses, and the mass equalities show that they restrict further to inverse maps on every mass eigenspace.

The same reindexing acts on the positive spatial Gaussian sum. For $\beta>0$ and any common symmetric cutoff $K$, define

$$
Z_K(R;\beta)=\sum_{n,w=-K}^K
 e^{-\beta[(n/R)^2+(wR/\alpha')^2]} .
$$

At $R'=\alpha'/R$ the exponent is $-\beta[(nR/\alpha')^2+(w/R)^2]$. The map $(n,w)\mapsto(w,n)$ is a bijection of the cutoff square, so $Z_K(R';\beta)=Z_K(R;\beta)$ term by term after the permutation. For fixed $R>0$ the infinite sum converges as the product of two one-dimensional Gaussians; taking $K\to\infty$ preserves the equality. This argument uses integral spatial labels and does not apply to the half-integral thermal momentum of **Heterotic Thermal Winding Instability** <Ref id="18.2.5" label="§18.2.5" />.

**IV. Projected Spectrum Invariance**

Spatial radius inversion with momentum-winding exchange gives a mass-preserving bijection of the admitted projected states when the oscillator and projector equivariance hold.

Q.E.D.

### 18.2.6.1 Example: A Momentum Filter under Radius Inversion {#18.2.6.1}

:::tip[**Preservation of Both Mass Equations and Loss of a Projected State**]
:::

**I. A Matched Pair of Levels**

Take a free spatial circle with $\alpha'=1$, $R=3$, momentum number $n=2$ and winding number $w=1$. Choose equal intercepts $a_L=a_R=1$ and oscillator levels $N_L=1$, $N_R=3$. The compact momenta are $p_L=n/R+wR=11/3$ and $p_R=n/R-wR=-7/3$. The level difference is $nw+N_L-N_R=2+1-3=0$ (**Free Compact Boson Virasoro Decoupling** <Ref id="18.2.4" label="§18.2.4" />). Both mass equations give the same value,

$$
M_L^2=p_L^2+4(N_L-a_L)=\frac{121}{9},\qquad
M_R^2=p_R^2+4(N_R-a_R)=\frac{49}{9}+8=\frac{121}{9}.
$$

**II. Transport of the Selection Rule**

Let $D$ exchange the charges and reflect the right compact oscillators. Reflection preserves their number operators. At $R'=1/3$ the new labels $(n',w')=(1,2)$ give

$$
p_L'=3+\frac23=\frac{11}3,\qquad
p_R'=3-\frac23=\frac73 .
$$

Both squared momenta survive. Now impose an illustrative even-momentum filter $P$ on the source. Its transported filter $P'$ selects even winding because $w'=n$. For the chosen unit state $\psi$, the two orders of selection and exchange agree (**Spectral Invariance (T-Duality)** <Ref id="18.2.2" label="§18.2.2" />).

$$
P'D\psi=D\psi=DP\psi .
$$

**III. The Same Filter at Both Radii**

Instead let $\widehat P$ select even momentum at the target. The new momentum number is odd, so

$$
\widehat P D\psi=0,\qquad \lVert\widehat P D\psi-DP\psi\rVert=1.
$$

The exchange loses this state from the selected sector despite exact agreement of the two mass equations. This test of the projector hypothesis leaves open whether another state supplies the same mass. The parity filters here serve only as model projections.

### 18.2.6.2 Type-Theoretic Validation via Lean 4 Core {#18.2.6.2}

:::note[**Lean 4 Encoding of T-Duality Involution Core via Charge-Swap Bijection and Cutoff Preservation**]
:::

Type-theoretic certification of the involutivity, bijectivity, product invariance, and cutoff preservation of the momentum-winding swap $(n, w) \mapsto (w, n)$ established in **Spectral Invariance (T-Duality)** <Ref id="18.2.2" label="§18.2.2" /> proceeds via the following verification strategy:

1.  **Model:** Integer momentum-winding charge pairs $(n, w) \in \mathbb{Z} \times \mathbb{Z}$ under the coordinate swap involution and symmetric box cutoffs $|n|, |w| \le K$.
2.  **Certified Claims:** The charge swap is involutive and bijective on $\mathbb{Z} \times \mathbb{Z}$, preserves the level-matching product $n w$ identically, and restricts to a bijection on every finite symmetric cutoff box of bound $K$.
3.  **Scope Boundary:** This Core module establishes the discrete charge-swap bijection without real analysis; reciprocal-radius spectral and partition-function invariance are certified in the companion Mathlib module.

```lean
module
public import QBD.Ch18.Defs
@[expose] public section

namespace QBD.Ch18

theorem chargeSwap_involutive (p : Int × Int) : chargeSwap (chargeSwap p) = p := by
  cases p
  rfl

theorem chargeSwap_bijective :
    (∀ ⦃p q⦄, chargeSwap p = chargeSwap q → p = q) ∧
      (∀ q, ∃ p, chargeSwap p = q) := by
  constructor
  · intro p q h
    simpa only [chargeSwap_involutive] using congrArg chargeSwap h
  · intro q
    exact ⟨chargeSwap q, chargeSwap_involutive q⟩

theorem chargeSwap_product (p : Int × Int) :
    (chargeSwap p).1 * (chargeSwap p).2 = p.1 * p.2 :=
  Int.mul_comm _ _

theorem chargeSwap_cutoff (K : Nat) (p : Int × Int) :
    cutoff K (chargeSwap p) ↔ cutoff K p := and_comm

theorem chargeSwap_cutoff_bijective (K : Nat) (q : Int × Int) (hq : cutoff K q) :
    ∃ p, cutoff K p ∧ chargeSwap p = q ∧ ∀ p', chargeSwap p' = q → p' = p := by
  refine ⟨chargeSwap q, (chargeSwap_cutoff K q).2 hq, chargeSwap_involutive q, ?_⟩
  intro p hp
  simpa only [chargeSwap_involutive] using congrArg chargeSwap hp

end QBD.Ch18
```

**Verification Summary:**

The Lean 4 Core kernel proves constructively that the momentum-winding swap is an involutive, product-preserving bijection on all charges and on every finite symmetric cutoff box. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Spectral Invariance (T-Duality)** <Ref id="18.2.2" label="§18.2.2" />.

### 18.2.6.3 Type-Theoretic Validation via Lean 4 and Mathlib {#18.2.6.3}

:::note[**Lean 4 Encoding of Spectral Invariance (T-Duality) via Reciprocal-Radius Bijection and Partition Identity**]
:::

Type-theoretic certification of the exact invariance of chiral momenta, mass-squared spectrum, projected mass eigenspaces, and finite-cutoff thermal partition sums under $R \mapsto \alpha' / R$ established in **Spectral Invariance (T-Duality)** <Ref id="18.2.2" label="§18.2.2" /> proceeds via the following verification strategy:

1.  **Model:** Real compact radius $R \neq 0$, slope $\alpha' \neq 0$, integer charge pairs $(n, w)$, abstract oscillator sectors with right-moving reflection, and finite-cutoff Boltzmann partition sums.
2.  **Certified Claims:** Replacing $(R, n, w)$ with $(\alpha'/R, w, n)$ fixes $p_L$, negates $p_R$, and leaves $m^2$ invariant; reflecting right-moving oscillators preserves oscillator levels; the combined map induces an explicit bijection between projected mass eigenspaces; and the finite-cutoff partition function is strictly invariant under $R \mapsto \alpha'/R$.
3.  **Scope Boundary:** Partition-function invariance is proved over arbitrary finite symmetric cutoffs $K$; eigenspace bijections hold for any compatible level-preserving projection.

```lean
module
public import QBDMathlib.Ch18.L18_2_3_TranslationWindingDecomposition
public import QBDMathlib.Ch18.L18_2_4_CompactBosonVirasoroDecoupling
public import QBDMathlib.Ch18.L18_2_5_HeteroticThermalWindingInstability
@[expose] public section

open scoped BigOperators
open QBD.Ch18

namespace QBDMathlib.Ch18

theorem reciprocal_momenta (R α n w : ℝ) (hR : R ≠ 0) (hα : α ≠ 0) :
    pLeft (α/R) α w n = pLeft R α n w ∧
    pRight (α/R) α w n = -pRight R α n w := by
  unfold pLeft pRight
  constructor <;> field_simp <;> ring

theorem reciprocal_mass (R α n w left right : ℝ) (hR : R ≠ 0) (hα : α ≠ 0) :
    massSquared (α/R) α w n left right = massSquared R α n w left right := by
  have h := reciprocal_momenta R α n w hR hα
  simp only [massSquared, ← compact_halfSum, h, neg_sq]

theorem right_reflection_preserves_level {ι : Type*} (I : Finset ι)
    (a b weight : ι → ℝ) (reflected : ι → Bool) :
    (∑ i ∈ I, weight i *
      ((if reflected i then -a i else a i) * (if reflected i then -b i else b i))) =
      ∑ i ∈ I, weight i * (a i * b i) := by
  apply Finset.sum_congr rfl
  intro i _
  split <;> simp_all

/-- Equivariance carries fixed points of the physical projectors in both directions. -/
def projectedDuality {X Y : Type*} (D : X ≃ Y) (P : X → X) (P' : Y → Y)
    (h : ∀ x, P' (D x) = D (P x)) : {x // P x = x} ≃ {y // P' y = y} where
  toFun x := ⟨D x, (h x).trans (congrArg D x.property)⟩
  invFun y := ⟨D.symm y, D.injective (by rw [← h, D.apply_symm_apply, y.property])⟩
  left_inv x := Subtype.ext (D.symm_apply_apply x)
  right_inv y := Subtype.ext (D.apply_symm_apply y)

theorem duality_on_mass_eigenspaces {X Y : Type*} (D : X ≃ Y) (P : X → X) (P' : Y → Y)
    (m : X → ℝ) (m' : Y → ℝ) (value : ℝ)
    (hp : ∀ x, P' (D x) = D (P x)) (hm : ∀ x, m' (D x) = m x) :
    Nonempty ({x // P x = x ∧ m x = value} ≃ {y // P' y = y ∧ m' y = value}) := by
  refine ⟨D.subtypeEquiv (fun x => ?_)⟩
  rw [hp, hm, D.injective.eq_iff]

/-- The oscillator reflection is an involution on the represented oscillator states,
and the two shifted levels are preserved by it. -/
theorem compact_projected_mass_duality {Ω : Type*} (reflect : Ω ≃ Ω)
    (left right : Ω → ℝ) (hL : ∀ o, left (reflect o) = left o)
    (hRlevel : ∀ o, right (reflect o) = right o) (R α mass : ℝ)
    (hR : R ≠ 0) (hα : α ≠ 0)
    (P P' : ((ℤ × ℤ) × Ω) → ((ℤ × ℤ) × Ω))
    (hp : ∀ x, P' (chargeSwap x.1, reflect x.2) =
      (chargeSwap (P x).1, reflect (P x).2)) :
    Nonempty
      ({x : (ℤ × ℤ) × Ω // P x = x ∧
        massSquared R α x.1.1 x.1.2 (left x.2) (right x.2) = mass} ≃
       {x : (ℤ × ℤ) × Ω // P' x = x ∧
        massSquared (α/R) α x.1.1 x.1.2 (left x.2) (right x.2) = mass}) := by
  let D : ((ℤ × ℤ) × Ω) ≃ ((ℤ × ℤ) × Ω) := (Equiv.prodComm ℤ ℤ).prodCongr reflect
  apply duality_on_mass_eigenspaces D P P' _ _ mass hp
  intro x
  change massSquared (α/R) α (x.1.2 : ℝ) (x.1.1 : ℝ)
    (left (reflect x.2)) (right (reflect x.2)) = _
  rw [hL, hRlevel, reciprocal_mass R α _ _ _ _ hR hα]

noncomputable def compactPartition (K : ℕ) (R α β : ℝ) : ℝ :=
  ∑ n ∈ Finset.Icc (-(K : ℤ)) K, ∑ w ∈ Finset.Icc (-(K : ℤ)) K,
    Real.exp (-β * compactMass R α n w)

theorem compact_partition_duality (K : ℕ) (R α β : ℝ) (hR : R ≠ 0) (hα : α ≠ 0) :
    compactPartition K (α/R) α β = compactPartition K R α β := by
  unfold compactPartition
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro n _
  apply Finset.sum_congr rfl
  intro w _
  rw [← compact_halfSum, ← compact_halfSum R]
  obtain ⟨hl, hr⟩ := reciprocal_momenta R α (n : ℝ) (w : ℝ) hR hα
  rw [hl, hr, neg_sq]

end QBDMathlib.Ch18
```

**Verification Summary:**

The Lean 4 kernel with Mathlib certifies reciprocal-radius invariance of chiral momenta, mass squared, projected mass eigenspaces, and cutoff partition sums under the T-duality involution. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Spectral Invariance (T-Duality)** <Ref id="18.2.2" label="§18.2.2" />.

---

### 18.2.Z Implications and Synthesis {#18.2.Z}

:::note[**Reciprocal Radii and Dual Spectra**]
:::

Compactifying a closed string on a circle turns **Winding vs Kinetic Modes** <Ref id="18.2.1" label="§18.2.1" /> into an exact spectral symmetry under **Spectral Invariance (T-Duality)** <Ref id="18.2.2" label="§18.2.2" />. The commuting kinetic and winding operators diagonalize cleanly on the continuum integer Fourier spectrum (contrasted against the periodic character ring of a finite chain) in **Translation-Winding Joint Decomposition** <Ref id="18.2.3" label="§18.2.3" />. Separating the sum and difference of the two chiral Virasoro constraints cancels cross terms in the symmetric mass-squared spectrum while preserving the product $nw$ in level matching (**Free Compact Boson Virasoro Decoupling** <Ref id="18.2.4" label="§18.2.4" />). Inverting $R \to \alpha'/R$, exchanging $n \leftrightarrow w$, and reflecting the compact right-mover leaves both equations and the physical projection strictly invariant, as confirmed by the finite symmetric-cutoff T-duality verification.

Physically, this duality replaces the point-particle divergence at $R \to 0$ with a mirror symmetry around the self-dual radius $R_* = \sqrt{\alpha'}$. Shrinking a spatial circle drives kinetic momentum energy upward as $n/R$ while making wrapped string modes cheaper as $wR/\alpha'$, so ultra-small and ultra-large spatial radii carry the exact same excitation spectrum. Keeping thermal compactification separate inside **Heterotic Thermal Winding Instability** <Ref id="18.2.5" label="§18.2.5" /> sharpens the physics even further: antiperiodic fermions on a Euclidean time circle admit half-integral thermal momentum and shift the first massless winding mode to the distinct Hagedorn threshold $\beta_H = \pi(2+\sqrt{2})\sqrt{\alpha'}$.

Spatial T-duality and the thermal winding threshold establish the compact kinematics of the worldsheet, yet a consistent quantum string must still survive worldsheet gauge invariance without negative-norm ghosts. We turn next to the critical dimensions, where balancing matter against ghosts locks the left-moving bosonic and right-moving superstring sectors at $D_L = 26$ and $D_R = 10$.

---

## 18.3 Critical Dimension (D=26 & D=10) {#18.3}

Worldsheet area laws and T-duality give us the kinematics of vibrating strings, yet every consistent string theory hits a famous wall: the critical dimension. Why does a bosonic string demand $26$ dimensions while a superstring demands $10$? Those numbers do not fall out of thin air; they are the exact ledger balance between the positive central charge of worldsheet matter and the negative central charge of gauge-fixing ghosts. In standard string theory, they are read as literal extra spatial directions curled up into tiny invisible manifolds, immediately saddling physics with a vast moduli problem.

Reading every entry in an oscillator count as a macroscopic direction an observer can walk through conflates an operator algebra with physical space. On a trivalent causal graph, transverse mode counts and real Clifford spinor-vector conditions supply distinct structural constraints, and neither count by itself tells us which combinations actually survive the closed-string physical-state conditions. If we treat kinematic mode labels as raw spatial dimensions without checking the worldsheet gauge algebra, we lose sight of what is spacetime geometry and what is internal symmetry.

We cut through this confusion by working directly inside the chiral worldsheet representation: free bosonic matter on the left, Ramond-Neveu-Schwarz scalar-fermion pairs on the right. Balancing matter against the $bc$ and $\beta\gamma$ ghost systems forces BRST nilpotency to lock the left-moving count at $D_L = 26$ and the right-moving count at $D_R = 10$, because nothing else cancels the conformal anomaly. Applying the zero-point energies, level matching, and the right-moving GSO projection then carves out the tachyon-free physical spectrum, leaving a surplus of exactly sixteen left-moving modes ready to build an internal gauge lattice.

---

### 18.3.1 Theorem: Chiral Critical Dimensions {#18.3.1}

:::info[**Chiral Critical Dimensions through Matter and Ghost Anomaly Cancellation**]
:::

Suppose a represented closed worldsheet has kinematic product $\mathcal H_L\otimes\mathcal H_R$, with $D_L$ free bosonic coordinates and intercept $a_L=1$ on the left and $D_R$ free scalar-fermion pairs with conventional RNS spin-sector ordering on the right. Then both chiral BRST charges are nilpotent if and only if $D_L=26$ and $D_R=10$, with physical states further subject to level matching and the right GSO projection.

### 18.3.1.1 Commentary: Argument Outline {#18.3.1.1}

:::tip[**Structure of the Chiral Critical Dimensions Argument via Clifford Triality, Tripartite Mode Saturation, Chiral BRST Nilpotency, Zero-Point Intercepts, and GSO Level Matching**]
:::

The proof proceeds by construction, balancing bosonic and superstring matter-ghost central charges to lock BRST nilpotency at twenty-six left-moving and ten right-moving modes, then applying zero-point intercepts, level matching, and the right GSO projection.

```text
• 18.3.1 Theorem Chiral Critical Dimensions  [by construction]
│
├── 18.3.2 Lemma: Real Clifford Modules & Spin(8) Triality
│   ├── 18.3.2.1 Proof: Real Clifford Modules & Spin(8) Triality
│   ├── 18.3.2.2 Validation: Lean 4 Core
│   ├── 18.3.2.3 Validation: Lean 4 and Mathlib
│   └── 18.3.2.4 Commentary: Topological Origin of "8"
│
├── 18.3.3 Lemma: Tripartite Mode-Space Saturation
│   ├── 18.3.3.1 Proof: Tripartite Mode-Space Saturation
│   ├── 18.3.3.2 Validation: Lean 4 and Mathlib
│   └── 18.3.3.3 Commentary: Thicker Vacuum
│
├── 18.3.4 Lemma: Bosonic BRST Operator Nilpotency
│   ├── 18.3.4.1 Proof: Bosonic BRST Operator Nilpotency
│   ├── 18.3.4.2 Validation: Lean 4 Core
│   ├── 18.3.4.3 Validation: Lean 4 and Mathlib
│   └── 18.3.4.4 Commentary: Bosonic BRST Cohomology
│
├── 18.3.5 Lemma: Superstring BRST Nilpotency
│   ├── 18.3.5.1 Proof: Superstring BRST Nilpotency
│   ├── 18.3.5.2 Validation: Lean 4 and Mathlib
│   └── 18.3.5.3 Commentary: Super-Virasoro & Superghost Cancellation
│
├── 18.3.6 Lemma: Chiral Zero-Point Energies
│   ├── 18.3.6.1 Proof: Chiral Zero-Point Energies
│   ├── 18.3.6.2 Validation: Lean 4 and Mathlib
│   └── 18.3.6.3 Commentary: Regularized Casimir Intercepts
│
├── 18.3.7 Lemma: Heterotic Level Matching & GSO Projection
│   ├── 18.3.7.1 Proof: Heterotic Level Matching & GSO Projection
│   ├── 18.3.7.2 Validation: Lean 4 Core
│   ├── 18.3.7.3 Validation: Lean 4 and Mathlib
│   └── 18.3.7.4 Commentary: Consistent 10D Massless Spectrum
│
├── 18.3.8 Lemma: Diagonal Clifford Phases & the T Gate
│   ├── 18.3.8.1 Proof: Diagonal Clifford Phases & the T Gate
│   ├── 18.3.8.2 Validation: Lean 4 and Mathlib
│   └── 18.3.8.3 Commentary: Magic of Matter (Circuit Correspondence)
│
└── 18.3.9 Proof: Chiral Critical Dimensions
    ├── 18.3.9.1 Example: Opposite Chiral Anomalies at Zero Total Charge
    └── 18.3.9.2 Validation: Lean 4 and Mathlib
```

---

### 18.3.2 Lemma: Real Clifford Modules & Spin(8) Triality {#18.3.2}

:::info[**Spinor-Vector Matching by Classification of Real Clifford Modules**]
:::

Let $S_{\min}$ be a minimal irreducible real module of $Cl^0_{0,N}$. Then $\dim_{\mathbb R}S_{\min}$ is $N$ precisely for $N\in\{1,2,4,8\}$, and at $N=8$ triality exchanges the vector and the two real half-spin representations.

### 18.3.2.1 Proof: Real Clifford Modules & Spin(8) Triality {#18.3.2.1}

:::tip[**Exhaustion of Equal Module Sizes from Period-Eight Growth**]
:::

**I. Even Subalgebra**

Let $f_i=e_i e_N$ denote the even generators for $1\le i<N$. The relations $e_i^2=-1$ and $e_i e_j=-e_j e_i$ for distinct indices give

$$
f_i^2=e_i e_N e_i e_N=-e_i^2e_N^2=-1,\qquad
f_if_j=-e_ie_je_N^2=e_ie_j=-f_jf_i \quad(i\ne j).
$$

For each $j$, the Clifford relations reduce words in the $j$ generators to linear combinations of ordered monomials with distinct indices, by commuting distinct generators and replacing each adjacent square by $-1$. For independence, on $\bigwedge\mathbb R^j$ let $a_i$ denote exterior multiplication by $e_i$ and $b_i$ contraction with $e_i$. This representation uses the exchange sign $-1$ for two odd insertions, the antisymmetric product convention of **Spin-Statistics Relation** <Ref id="14.3.7" label="§14.3.7" />. Indeed $a_i a_k\omega=e_i\wedge e_k\wedge\omega=-a_k a_i\omega$, and taking adjoints in the orthonormal wedge basis gives $\{b_i,b_k\}=0$. The contraction product rule is $b_i a_k\omega=\delta_{ik}\omega-a_kb_i\omega$. Thus $\{a_i-b_i,a_k-b_k\}=-2\delta_{ik}$, giving a representation of the Clifford relations. For $i_1<\cdots<i_p$ the contraction at each stage vanishes on the wedge of the later, distinct generators. Consequently

$$
(a_{i_1}-b_{i_1})\cdots(a_{i_p}-b_{i_p})\,1
=e_{i_1}\wedge\cdots\wedge e_{i_p}.
$$

A vanishing linear combination of ordered Clifford monomials therefore sends $1$ to a vanishing linear combination of the exterior basis vectors. All coefficients are zero. The universal property gives a homomorphism $Cl_{0,N-1}\to Cl_{0,N}^{\mathrm{even}}$ sending generators to the $f_i$. Every even ordered monomial factors into pairs. A pair ending with index $N$ is $f_i$ and a pair avoiding $N$ is $f_if_j$. Hence the map is onto. The subset basis has $2^{N-1}$ even monomials because toggling index $N$ bijects its even and odd parts. The source has $2^{N-1}$ monomials in total, so rank-nullity proves injectivity.

**II. Real Clifford Classification**

The real Clifford algebra classification gives the following list for indices $j=0,\ldots,8$ <Cite id="A.14" label="(Atiyah et al., 1964)" />.

| $j$ | $Cl_{0,j}$ | $\dim_{\mathbb R}S_{\min}$ |
| ---: | --- | ---: |
| 0 | $\mathbb R$ | 1 |
| 1 | $\mathbb C$ | 2 |
| 2 | $\mathbb H$ | 4 |
| 3 | $\mathbb H\oplus\mathbb H$ | 4 |
| 4 | $M_2(\mathbb H)$ | 8 |
| 5 | $M_4(\mathbb C)$ | 8 |
| 6 | $M_8(\mathbb R)$ | 8 |
| 7 | $M_8(\mathbb R)\oplus M_8(\mathbb R)$ | 8 |
| 8 | $M_{16}(\mathbb R)$ | 16 |

At $j=2$ the Pauli operators of **Bell Stabilizer Certification** <Ref id="15.1.5" label="§15.1.5" /> give a concrete check on the real algebra and its sign convention. The matrices $\mathrm{i}X,\mathrm{i}Z$ square to $-I$, anticommute, and their product is $-XZ$, which also squares to $-I$. The four matrices $I,\mathrm{i}X,\mathrm{i}Z,-XZ$ are real-linearly independent: the diagonal entries separate the first and third coefficients and the off-diagonal entries separate the second and fourth. Their multiplication gives the quaternion units and, by the four-dimensional monomial count, realizes $Cl_{0,2}\cong\mathbb H$.

**III. Module Sizes and Periodicity**

For $M_k(\mathbb F)$ with $\mathbb F=\mathbb R,\mathbb C$ or $\mathbb H$, let $E_{ii}$ denote the diagonal matrix units. Any irreducible module is the direct sum $\bigoplus_i E_{ii}S$ because their sum is the identity and they annihilate one another. The off-diagonal units $E_{ij},E_{ji}$ induce inverse maps between $E_{jj}S$ and $E_{ii}S$. Each component is generated from $E_{11}S$, which must be a simple module for the scalar corner algebra $\mathbb F$. Otherwise a proper nonzero scalar submodule of that corner would generate a proper nonzero invariant direct sum under the matrix units. Hence

$$
\dim_{\mathbb R}S=k\dim_{\mathbb R}E_{11}S=k\dim_{\mathbb R}\mathbb F
\quad\text{with}\quad
\dim_{\mathbb R}\mathbb F\in\{1,2,4\}.
$$

In a direct sum, the two central idempotents project onto invariant submodules, so irreducibility forces exactly one summand to act nontrivially. The periodicity $Cl_{0,j+8}\cong Cl_{0,j}\otimes M_{16}(\mathbb R)$ multiplies the minimum by $16$. For each residue $n\in\{1,\ldots,8\}$, the table gives $d(n)\ge n$. For a fixed $n\in\{1,\ldots,8\}$, the inductive assertion at index $k\ge1$ is $d(n+8k)>n+8k$. For $k=1$ the table and periodicity give $d(n+8)=16d(n)\ge16n>n+8$, since $15n>8$. If it holds at $k$ and $N=n+8k$, then

$$
d(N+8)=16d(N)>16N=N+15N>N+8.
$$

The eight residue classes cover all $N>8$. For the first eight dimensions the table uses $j=N-1$, giving $(d(1),\ldots,d(8))=(1,2,4,4,8,8,8,8)$ and equality exactly at $1,2,4,8$. At $N=8$ the three outer nodes of the $D_4$ Dynkin diagram carry the vector and two half-spin highest weights; The central node is characterized by degree three and must be fixed. Each of the $3!=6$ permutations of its neighboring terminal nodes preserves all incidences, so the diagram automorphism group is $S_3$, acting on those three representations.

**IV. Minimal Spin Dimensions**

The real minimal even-Clifford module has dimension $N$ exactly at $N=1,2,4,8$. At eight, triality permutes the vector and both real half-spin representations.

Q.E.D.

### 18.3.2.2 Type-Theoretic Validation via Lean 4 Core {#18.3.2.2}

:::note[**Lean 4 Encoding of Clifford Periodicity Core via Bott Period-8 Table and D4 Outer Automorphism Enumeration**]
:::

Type-theoretic certification of the Bott period-8 growth of real Clifford module dimensions, exact saturation at $N \in \{1, 2, 4, 8\}$, and explicit $S_3$ enumeration of $D_4$ leg permutations established in **Real Clifford Modules & Spin(8) Triality** <Ref id="18.3.2" label="§18.3.2" /> proceeds via the following verification strategy:

1.  **Model:** Recursive real Clifford module dimension function obeying $\mathrm{dim}(N + 8) = 16 \cdot \mathrm{dim}(N)$ and center-fixing bijections of the four-node $D_4$ star graph.
2.  **Certified Claims:** The first eight dimensions equal $[1, 2, 4, 4, 8, 8, 8, 8]$; $\mathrm{dim}(N) \ge N$ for all $N > 0$ with strict inequality for $N \ge 9$; equality $\mathrm{dim}(N) = N$ holds if and only if $N \in \{1, 2, 4, 8\}$; and center-fixing $D_4$ automorphisms restrict to the $6$ permutations of its $3$ outer legs.
3.  **Scope Boundary:** This Core module proves Bott periodicity arithmetic and discrete $D_4$ leg combinatorics; algebraic even-subalgebra Clifford relations and cardinality via `Nat.card` are certified in the companion Mathlib module.

```lean
module
public import QBD.Ch18.Defs
@[expose] public section

namespace QBD.Ch18

theorem cliffordDim_table :
    (List.range 8).map (fun n => cliffordDim (n + 1)) = [1, 2, 4, 4, 8, 8, 8, 8] := rfl

theorem cliffordDim_period (N : Nat) (hN : 0 < N) :
    cliffordDim (N + 8) = 16 * cliffordDim N := by
  have h₁ : (N + 8 - 1) / 8 = (N - 1) / 8 + 1 := by omega
  have h₂ : (N + 8 - 1) % 8 = (N - 1) % 8 := by omega
  simp only [cliffordDim, ite_eq_right (by omega : N + 8 ≠ 0), ite_eq_right (by omega : N ≠ 0),
    h₁, h₂, Nat.pow_succ]
  rw [Nat.mul_left_comm, ← Nat.mul_assoc]

theorem cliffordDim_growth (N : Nat) (hN : 0 < N) :
    N ≤ cliffordDim N ∧ (9 ≤ N → N < cliffordDim N) := by
  induction N using Nat.strongRecOn with
  | ind N ih =>
    by_cases h : N ≤ 8
    · obtain rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl :
        N = 1 ∨ N = 2 ∨ N = 3 ∨ N = 4 ∨ N = 5 ∨ N = 6 ∨ N = 7 ∨ N = 8 := by omega
      all_goals decide
    · have hp : 0 < N - 8 := by omega
      have he : N - 8 + 8 = N := by omega
      have hb := (ih (N - 8) (by omega) hp).1
      have hr := cliffordDim_period (N - 8) hp
      rw [he] at hr
      omega

theorem cliffordDim_saturation (N : Nat) (hN : 0 < N) :
    cliffordDim N = N ↔ N = 1 ∨ N = 2 ∨ N = 4 ∨ N = 8 := by
  by_cases h : N ≤ 8
  · obtain rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl :
        N = 1 ∨ N = 2 ∨ N = 3 ∨ N = 4 ∨ N = 5 ∨ N = 6 ∨ N = 7 ∨ N = 8 := by omega
    all_goals decide
  · have := (cliffordDim_growth N hN).2 (by omega)
    omega

/-- The central node is none, and each outer node is a leg of type Fin 3. -/
def extendLegPermutation (p q : Fin 3 → Fin 3) : (Option (Fin 3) → Option (Fin 3)) ×
    (Option (Fin 3) → Option (Fin 3)) := (Option.map p, Option.map q)

theorem extendLegPermutation_inverses (p q : Fin 3 → Fin 3)
    (hp : ∀ i, q (p i) = i) (hq : ∀ i, p (q i) = i) :
    (∀ i, (extendLegPermutation p q).2 ((extendLegPermutation p q).1 i) = i) ∧
    (∀ i, (extendLegPermutation p q).1 ((extendLegPermutation p q).2 i) = i) := by
  constructor <;> intro i <;> cases i <;> simp [extendLegPermutation, hp, hq]

/-- The six permutations, listed by their images of the three legs. -/
def legOrders : List (Nat × Nat × Nat) :=
  [(0, 1, 2), (0, 2, 1), (1, 0, 2), (1, 2, 0), (2, 0, 1), (2, 1, 0)]

theorem legOrders_exact (a b c : Nat) :
    (a, b, c) ∈ legOrders ↔ a < 3 ∧ b < 3 ∧ c < 3 ∧ a ≠ b ∧ a ≠ c ∧ b ≠ c := by
  simp only [legOrders, List.mem_cons, List.not_mem_nil, or_false, Prod.mk.injEq]
  omega

theorem legOrders_count : legOrders.Nodup ∧ legOrders.length = 6 := by decide

theorem centerFixing_restrict (f : Option (Fin 3) → Option (Fin 3))
    (hf : ∀ x y, f x = f y → x = y) (hc : f none = none) :
    ∃ p : Fin 3 → Fin 3, f = Option.map p := by
  have hs (i : Fin 3) : (f (some i)).isSome = true := by
    cases h : f (some i) with
    | none =>
      have := hf (some i) none (h.trans hc.symm)
      contradiction
    | some j => rfl
  refine ⟨fun i => (f (some i)).get (hs i), ?_⟩
  funext x
  cases x with
  | none => exact hc
  | some i =>
    cases h : f (some i) with
    | none =>
      have hi := hs i
      rw [h] at hi
      contradiction
    | some j => simp [h]

end QBD.Ch18
```

**Verification Summary:**

The Lean 4 Core kernel certifies Bott period-8 growth, proves that real spinor-vector dimension equality occurs exclusively for $N \in \{1, 2, 4, 8\}$, and enumerates all $6$ center-fixing $D_4$ leg permutations. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Real Clifford Modules & Spin(8) Triality** <Ref id="18.3.2" label="§18.3.2" />.

### 18.3.2.3 Type-Theoretic Validation via Lean 4 and Mathlib {#18.3.2.3}

:::note[**Lean 4 Encoding of Real Clifford Modules & Spin(8) Triality via Even-Subalgebra Relations and D4 Stabilizer**]
:::

Type-theoretic certification of the anticommuting square-minus-one generators in the even Clifford subalgebra, spinor-vector dimension saturation at $N = 8$, and order-$6$ $D_4$ triality symmetry established in **Real Clifford Modules & Spin(8) Triality** <Ref id="18.3.2" label="§18.3.2" /> proceeds via the following verification strategy:

1.  **Model:** Abstract associative rings with anticommuting generators $e_i^2 = -1$ and the finite group of center-fixing automorphisms of the $D_4$ Dynkin graph.
2.  **Certified Claims:** Products $e_i e_N$ in the even Clifford subalgebra square to $-1$ and mutually anticommute; spinor-vector dimension saturation holds if and only if $N \in \{1, 2, 4, 8\}$; and every element of the $D_4$ center stabilizer preserves graph adjacency with exact group order $6$.
3.  **Scope Boundary:** Ring-level even-subalgebra relations hold in any associative ring with Clifford generators; triality is certified at the Dynkin-diagram automorphism level.

```lean
module
public import QBDMathlib.Ch18.Defs
public import Mathlib.LinearAlgebra.CliffordAlgebra.EvenEquiv
public import Mathlib.Logic.Equiv.Option
public import Mathlib.Data.Fintype.Perm
@[expose] public section

namespace QBDMathlib.Ch18

open CliffordAlgebra QBD.Ch18

noncomputable section

def evenCliffordEquiv {V : Type*} [AddCommGroup V] [Module ℝ V]
    (Q : QuadraticForm ℝ V) :
    CliffordAlgebra.even (CliffordAlgebra.EquivEven.Q' Q) ≃ₐ[ℝ] CliffordAlgebra Q :=
  (CliffordAlgebra.equivEven Q).symm

theorem even_generator_square {A : Type*} [Ring A] (ei eN : A)
    (hi : ei * ei = -1) (hN : eN * eN = -1) (h : eN * ei = -(ei * eN)) :
    (ei * eN) * (ei * eN) = -1 := by
  calc
    (ei * eN) * (ei * eN) = ei * (eN * ei) * eN := by noncomm_ring
    _ = -(ei * ei) * (eN * eN) := by rw [h]; noncomm_ring
    _ = -1 := by simp [hi, hN]

theorem even_generators_anticommute {A : Type*} [Ring A] (ei ej eN : A)
    (hN : eN * eN = -1) (hi : eN * ei = -(ei * eN)) (hj : eN * ej = -(ej * eN))
    (hij : ei * ej + ej * ei = 0) :
    (ei * eN) * (ej * eN) + (ej * eN) * (ei * eN) = 0 := by
  have pair (x y : A) (hy : eN * y = -(y * eN)) : (x * eN) * (y * eN) = x*y := by
    calc
      (x * eN) * (y * eN) = x * (eN*y) * eN := by noncomm_ring
      _ = -(x*y) * (eN*eN) := by rw [hy]; noncomm_ring
      _ = x*y := by simp [hN]
  rw [pair ei ej hj, pair ej ei hi, hij]

theorem spinor_vector_saturation (N : ℕ) (hN : 0 < N) :
    cliffordDim N = N ↔ N = 1 ∨ N = 2 ∨ N = 4 ∨ N = 8 :=
  cliffordDim_saturation N hN

def D4CenterStabilizer : Subgroup (Equiv.Perm (Option (Fin 3))) where
  carrier := {p | p none = none}
  one_mem' := rfl
  mul_mem' {p q} hp hq := by change p (q none) = none; rw [show q none = none from hq]; exact hp
  inv_mem' {p} hp := by
    change p.symm none = none
    apply p.injective
    simpa using (show p none = none from hp).symm

/-- The star edges of the D₄ diagram join the centre to each of the three legs. -/
def D4Adjacent (x y : Option (Fin 3)) : Prop :=
  (x = none ∧ y ≠ none) ∨ (y = none ∧ x ≠ none)

theorem triality_preserves_edges (p : D4CenterStabilizer) (x y : Option (Fin 3)) :
    D4Adjacent (p.1 x) (p.1 y) ↔ D4Adjacent x y := by
  have h : p.1 none = none := p.2
  have he (z : Option (Fin 3)) : p.1 z = none ↔ z = none := by
    nth_rw 1 [← h]
    exact p.1.injective.eq_iff
  simp only [D4Adjacent, ne_eq, he]

def trialityEquiv : Equiv.Perm (Fin 3) ≃* D4CenterStabilizer where
  toFun p := ⟨Equiv.optionCongr p, rfl⟩
  invFun p := Equiv.removeNone p.1
  left_inv p := Equiv.removeNone_optionCongr p
  right_inv p := by
    apply Subtype.ext
    apply Equiv.ext
    intro x
    cases x with
    | none => exact (show p.1 none = none from p.2).symm
    | some i =>
      change some (Equiv.removeNone p.1 i) = p.1 (some i)
      apply Equiv.removeNone_some
      cases he : p.1 (some i) with
      | none =>
        have hc := p.1.injective (he.trans (show p.1 none = none from p.2).symm)
        cases hc
      | some j => exact ⟨j, rfl⟩
  map_mul' p q := by
    apply Subtype.ext
    exact Equiv.ext fun x => by cases x <;> rfl

theorem triality_order : Nat.card D4CenterStabilizer = 6 := by
  rw [← Nat.card_congr trialityEquiv.toEquiv, Nat.card_eq_fintype_card, Fintype.card_perm]
  decide

end

end QBDMathlib.Ch18
```

**Verification Summary:**

The Lean 4 kernel with Mathlib verifies the even Clifford generator algebra, the exact $N \in \{1, 2, 4, 8\}$ saturation theorem, and adjacency preservation and order $6$ of the $D_4$ triality group. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Real Clifford Modules & Spin(8) Triality** <Ref id="18.3.2" label="§18.3.2" />.

### 18.3.2.4 Commentary: Topological Origin of "8" {#18.3.2.4}

:::info[**Role of Triality in the Classification of Equal Spinor and Vector Dimensions**]
:::

Fixing eight transverse dimensions in a spinor-vector comparison is an algebraic restriction on the represented modules. The real even Clifford algebra specifies the possible irreducible spin modules, and their sizes grow with the algebra type. Equality between the minimal real spinor dimension and the vector dimension occurs for four small vector dimensions. The largest is eight, where the two real half-spin modules and the vector have equal dimension.

In eight dimensions the diagram symmetry permutes the vector and two real half-spin modules. This gives the largest equality a representation-theoretic meaning beyond matching column counts. The dimension table comes from the sizes and division-algebra types of the even Clifford blocks, and periodicity multiplies those sizes by sixteen in eight steps, preventing the equality from recurring at larger ranks. The worldsheet anomaly condition is a separate test fixing the matter content in the supplied conformal representation.

---

### 18.3.3 Lemma: Tripartite Mode-Space Saturation {#18.3.3}

:::info[**Transverse Bosonic Mode Count from a Tripartite Direct Sum**]
:::

Suppose the trivalent lattice postulate assigns three independent eight-dimensional transverse mode spaces to a vertex. Then the transverse direct sum is 24-dimensional and adjoining two longitudinal coordinates gives 26 coordinate modes.

### 18.3.3.1 Proof: Tripartite Mode-Space Saturation {#18.3.3.1}

:::tip[**Matter Central Charge from the Direct-Sum Basis and Free-Scalar Contractions**]
:::

**I. Transverse Spanning**

At the root of the **Regular Bethe Fragment** <Ref id="3.2.1" label="§3.2.1" />, there are three outgoing branches. The mode-space premise assigns one independent factor to each branch. Let $V_1,V_2,V_3$ denote those factors and $v_{i,1},\ldots,v_{i,8}$ a basis of $V_i$. The eight-dimensional module in **Real Clifford Modules & Spin(8) Triality** <Ref id="18.3.2" label="§18.3.2" /> has the dimension used in this representation. Let $\iota_i$ denote the inclusion in $V=V_1\oplus V_2\oplus V_3$. Each $v=(v_1,v_2,v_3)$ expands componentwise:

$$
v_i=\sum_{a=1}^8 c_{i,a}v_{i,a}
\quad\Longrightarrow\quad
v=\sum_{i=1}^3\iota_i(v_i)
=\sum_{i=1}^3\sum_{a=1}^8c_{i,a}\iota_i(v_{i,a}).
$$

**II. Independence and Longitudinal Completion**

The projection $\pi_j:V\to V_j$ satisfies $\pi_j\iota_i=0$ for $j\ne i$ and $\pi_j\iota_j=I_{V_j}$. Thus any zero relation satisfies

$$
0=\sum_{i,a}c_{i,a}\iota_i(v_{i,a})
\quad\Longrightarrow\quad
0=\sum_{a=1}^8c_{j,a}v_{j,a}
\quad\Longrightarrow\quad
c_{j,1}=\cdots=c_{j,8}=0\quad (j=1,2,3).
$$

The two longitudinal coordinates form a stipulated independent factor $L=\operatorname{span}(\ell_1,\ell_2)$, rather than a subspace of $V$. An arbitrary vector of $V\oplus L$ is a sum of its transverse part and $b_1\ell_1+b_2\ell_2$. Projecting a zero relation to $L$ first forces $b_1=b_2=0$; the preceding argument then treats all the transverse coefficients. Consequently

$$
\dim V=8+8+8=24,\qquad \dim(V\oplus L)=24+2=26.
$$

**III. Central Charge in the Free-Scalar Dictionary**

For the normalization $\partial X^i(z)\partial X^j(w)\sim-\delta^{ij}/(z-w)^2$, let $T=-\frac12\sum_i:\partial X^i\partial X^i:$ denote the free-boson stress tensor. A fourth-order pole requires pairing both fields at $z$ with distinct fields at $w$. There are exactly two such bijections, both with product $\delta^{ij}\delta^{ij}$ in their numerator. Their contribution is

$$
T(z)T(w)\big|_{(z-w)^{-4}}
=\frac{1}{4(z-w)^4}\sum_{i,j}\left(\delta^{ij}\delta^{ij}+\delta^{ij}\delta^{ij}\right)
=\frac{26}{2(z-w)^4}.
$$

**IV. Dimension and Matter Charge**

The stipulated direct sum has 24 transverse and 26 total coordinate modes. With one free chiral scalar for each total mode, the fourth-order Virasoro coefficient is $c_{\text{mat}}/2=26/2$.

Q.E.D.

### 18.3.3.2 Type-Theoretic Validation via Lean 4 and Mathlib {#18.3.3.2}

:::note[**Lean 4 Encoding of Tripartite Mode-Space Saturation via Finite-Dimensional Vector Space Rank and Scalar Pole**]
:::

Type-theoretic certification of the exact $24$-dimensional transverse mode sum from three $8$-dimensional sectors, $26$-dimensional light-cone extension, and critical scalar pole $D/2 = 13$ established in **Tripartite Mode-Space Saturation** <Ref id="18.3.3" label="§18.3.3" /> proceeds via the following verification strategy:

1.  **Model:** Three finite-dimensional real vector spaces each of rank $8$, extended by a two-dimensional light-cone factor $\mathbb{R}^2$, paired with the rational scalar pole function $D/2$.
2.  **Certified Claims:** The product of three $8$-dimensional real spaces has exact finite rank $24$; appending the $2$-dimensional light-cone factor yields exact total dimension $26$; and the scalar pole $D/2$ evaluates to $13$ at $D = 26$.
3.  **Scope Boundary:** Dimension arithmetic holds for arbitrary triples of $8$-dimensional finite-dimensional real vector spaces.

```lean
module
public import QBDMathlib.Ch18.Defs
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Basis.VectorSpace
@[expose] public section

open scoped BigOperators

namespace QBDMathlib.Ch18

theorem tripartite_dimension (V : Fin 3 → Type*) [∀ i : Fin 3, AddCommGroup (V i)]
    [∀ i : Fin 3, Module ℝ (V i)] [∀ i : Fin 3, Module.Finite ℝ (V i)]
    (hV : ∀ i, Module.finrank ℝ (V i) = 8) :
    Module.finrank ℝ (∀ i, V i) = 24 ∧
      Module.finrank ℝ ((∀ i, V i) × (Fin 2 → ℝ)) = 26 := by
  have ht : Module.finrank ℝ (∀ i, V i) = 24 := by
    rw [Module.finrank_pi_fintype]
    simp [hV]
  refine ⟨ht, ?_⟩
  rw [Module.finrank_prod, ht, Module.finrank_fintype_fun_eq_card]
  norm_num

/-- Numerator of the fourth-order pole from the two scalar Wick pairings. -/
noncomputable def scalarPole (D : ℕ) : ℚ :=
  (1 / 4) * ∑ i : Fin D, ∑ j : Fin D,
    ((if i = j then 1 else 0) + (if i = j then 1 else 0))

theorem scalarPole_eq (D : ℕ) : scalarPole D = (D : ℚ) / 2 := by
  classical
  unfold scalarPole
  simp [Finset.sum_add_distrib]
  ring

theorem scalarPole_critical : scalarPole 26 = 13 := by
  rw [scalarPole_eq]
  norm_num

end QBDMathlib.Ch18
```

**Verification Summary:**

The Lean 4 kernel with Mathlib verifies that three $8$-dimensional transverse sectors assemble to rank $24$, extend with two light-cone directions to rank $26$, and yield the exact critical scalar pole $13$. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Tripartite Mode-Space Saturation** <Ref id="18.3.3" label="§18.3.3" />.

### 18.3.3.3 Commentary: Thicker Vacuum {#18.3.3.3}

:::info[**Origin of the Left Matter Central Charge in the Tripartite Mode Space**]
:::

Interpreting the chiral asymmetry through trivalent vertex coordination offers a concrete mode-counting comparison. A choice of three independent transverse spaces of dimension eight gives twenty-four independent transverse coordinates. The independence is an input to the direct sum. Identifying vectors across the copies would change the count even if the underlying graph still has three incident branches.

The three factors combine as a direct sum, so their dimensions add. A tensor product would multiply dimensions and count a different set of degrees of freedom. The physical interpretation then adds two longitudinal coordinates and assigns one unit of matter central charge to each chiral scalar. This identifies the input to the bosonic ghost balance. Graph coordination motivates the three factors, while the direct-sum hypothesis and the free-field dictionary specify which independent modes and stress tensor the comparison uses.

---

### 18.3.4 Lemma: Bosonic BRST Operator Nilpotency {#18.3.4}

:::info[**Bosonic BRST Nilpotency by Virasoro Central-Term Cancellation**]
:::

Let $Q$ be the conventionally ordered bosonic BRST charge. Then $Q$ is nilpotent if and only if $c_{\text{mat}}=26$ and the intercept is $a=1$.

### 18.3.4.1 Proof: Bosonic BRST Operator Nilpotency {#18.3.4.1}

:::tip[**Bosonic BRST Anomaly by Ghost Contraction and the First Two Virasoro Modes**]
:::

**I. Charge and Ghost Constraints**

The free chiral scalars with the stress normalization in **Tripartite Mode-Space Saturation** <Ref id="18.3.3" label="§18.3.3" /> supply one realization of the matter Virasoro representation. Its physical chiral constraint has the intercept subtraction used in **Free Compact Boson Virasoro Decoupling** <Ref id="18.2.4" label="§18.2.4" />: for that sector the zero-mode constraint is $L_0-a=0$ with $L_0=-\alpha'M^2/4+\alpha' p_L^2/4+N_L$. The conventional ghost ordering below determines the admissible intercept, with $c_{\text{mat}}$ initially unrestricted.

The conventional charge is

$$
Q=\sum_n c_{-n}L_n-\tfrac12\sum_{m,n}(m-n):c_{-m}c_{-n}b_{m+n}:-a c_0,
\qquad \{b_m,c_n\}=\delta_{m+n,0}.
$$

Here $L_n$ is the matter Virasoro generator with central charge $c_{\text{mat}}$. The ghost relations are $\{b_k,c_{-m}\}=\delta_{km}$ and $\{b_k,b_{m+n}\}=0$. Moving $b_k$ past each odd factor in order gives

$$
\{c_{-m}c_{-n}b_{m+n},b_k\}
=\bigl(\delta_{km}c_{-n}-\delta_{kn}c_{-m}\bigr)b_{m+n}.
$$

In the contraction of the cubic term, the two Kronecker deltas restrict the sums as follows:

$$
-\frac12\sum_{m,n}(m-n)
:\bigl(\delta_{km}c_{-n}-\delta_{kn}c_{-m}\bigr)b_{m+n}:
=-\frac12\sum_n(k-n):c_{-n}b_{k+n}:
+\frac12\sum_m(m-k):c_{-m}b_{m+k}:
=\sum_n(n-k):c_{-n}b_{k+n}: .
$$

This is the physical-vacuum ordered ghost mode $\ell_k^{\mathrm{gh}}$. The linear term in the charge separately contracts to $L_k$, and its intercept term contracts to $-a\delta_{k,0}$. Thus $\mathcal L_k=\{Q,b_k\}=L_k+\ell_k^{\mathrm{gh}}-a\delta_{k,0}$. The physical-vacuum shift is $\ell_k^{\mathrm{gh}}=L_k^{\mathrm{gh}}+\delta_{k,0}$. In the conformal convention $L_0^{\mathrm{gh}}$ annihilates the conformal vacuum and $[L_0^{\mathrm{gh}},c_1]=-c_1$, so $L_0^{\mathrm{gh}}c_1|0\rangle=-c_1|0\rangle$ while $\ell_0^{\mathrm{gh}}c_1|0\rangle=0$.

**II. Reparametrization Ghost Central Term**

Let $u=z-w$, $J_1=:(\partial b)c:$ and $J_2=:b\partial c:$. For anticommuting ghosts of weights $(\lambda,1-\lambda)$ the stress tensor is $(1-\lambda)J_1-\lambda J_2$, with $b(z)c(w)\sim c(z)b(w)\sim u^{-1}$. The only Wick double pairing connects positions $1,4$ and $2,3$ and has positive fermionic sign. The two derivatives give $\partial_z u^{-1}=-u^{-2}$, $\partial_w u^{-1}=u^{-2}$ and $\partial_z\partial_w u^{-1}=-2u^{-3}$. Hence the products contributing to the fourth-order pole are

$$
\begin{array}{c|cc}
 &J_1(w)&J_2(w)\\ \hline
J_1(z)&(-u^{-2})(u^{-2})&(-2u^{-3})(u^{-1})\\
J_2(z)&(u^{-1})(-2u^{-3})&(u^{-2})(-u^{-2})
\end{array}
$$

Writing the coefficient of $u^{-4}$ as $c_{\text{gh}}/2$, the diagonal terms each have coefficient $-1$ and the two mixed terms each have coefficient $-2$. This gives

$$
\frac{c_{\text{gh}}}{2}
=-(1-\lambda)^2-\lambda^2+4\lambda(1-\lambda)
=-(6\lambda^2-6\lambda+1).
$$

At $\lambda=2$ this is $-(24-12+1)=-13$, so $c_{\text{gh}}=-26$. Combining the matter and ghost Virasoro brackets gives

$$
[\mathcal L_m,\mathcal L_n]=(m-n)\mathcal L_{m+n}
+\left[\frac{c_{\text{mat}}-26}{12}(m^3-m)+2(a-1)m\right]\delta_{m+n,0}.
$$

In the central term the zero-mode shift contributes $(m-n)(a-1)\delta_{m+n,0}=2m(a-1)\delta_{m+n,0}$.

**III. Detecting the Anomaly in the Square**

The term with two matter constraints gives $\frac12\sum c_{-m}c_{-n}[L_m,L_n]$. Its matter part cancels the mixed bracket with the cubic ghost term, whose $b_{m+n}$ contraction supplies $-\frac12(m-n)c_{-m}c_{-n}L_{m+n}$. The normal-ordered terms with three $c$ factors and one $b$ from the square of the ghost term have cyclic coefficient

$$
\begin{aligned}
&(m-n)(m+n-k)+(n-k)(n+k-m)+(k-m)(k+m-n)\\
&=(m^2-n^2+n^2-k^2+k^2-m^2)
+(-km+kn-mn+mk-nk+nm)=0 .
\end{aligned}
$$

Further contractions remove a $b,c$ pair and can only leave two $c$ factors. Let $Q_0=Q+ac_0$ denote the charge without the explicit intercept. The matter term anticommutes with $c_0$, and contracting $b_{m+n}$ in the cubic term fixes $n=-m$. Since $c_0^2=0$, the intercept contribution is

$$
Q^2-Q_0^2=-a\{Q_0,c_0\}
=\frac a2\sum_m (m-(-m))c_{-m}c_m
=2a\sum_{m>0}m\,c_{-m}c_m .
$$

The final equality pairs the $m$ and $-m$ terms using $c_mc_{-m}=-c_{-m}c_m$. Thus the remaining square is a two-ghost operator of total mode number zero. Its coefficient can be determined without rearranging the normal-ordered sums. Direct expansion of $[Q,\{Q,b_m\}]$ gives $Q^2b_m-b_m Q^2=[Q^2,b_m]$. Anticommuting with $b_n$ and grouping the four resulting products gives

$$
\{[Q^2,b_m],b_n\}
=\{Q,[\mathcal L_m,b_n]\}-[\mathcal L_m,\mathcal L_n].
$$

Since $[\mathcal L_m,b_n]=(m-n)b_{m+n}$, the first term is $(m-n)\mathcal L_{m+n}$, canceling the same term in the commutator. For $m>0$ and $j>0$, the mode anticommutators give

$$
[c_{-j}c_j,b_m]
=c_{-j}\{c_j,b_m\}-\{c_{-j},b_m\}c_j
=-\delta_{m,j}c_j,\qquad
\{[c_{-j}c_j,b_m],b_n\}=-\delta_{m,j}\delta_{n,-j}.
$$

Hence taking $n=-m$ extracts minus the coefficient of $c_{-m}c_m$ on the left, and minus the central term on the right. The two coefficients therefore agree.

**IV. Necessity and Sufficiency**

For $m=1$ the coefficient is $2(a-1)$. Its vanishing gives $a=1$. At $m=2$ the remaining coefficient is $(c_{\text{mat}}-26)(8-2)/12=(c_{\text{mat}}-26)/2$, which forces $c_{\text{mat}}=26$. Conversely those values make every coefficient zero. This is nilpotency on the complex before passing to cohomology.

**V. Bosonic Nilpotency Criterion**

The conventional bosonic charge squares to zero exactly when $a=1$ and $c_{\text{mat}}=26$.

Q.E.D.

### 18.3.4.2 Type-Theoretic Validation via Lean 4 Core {#18.3.4.2}

:::note[**Lean 4 Encoding of BRST Polynomial Core via Integer Ghost Charge, Cubic Jacobi Identity, and Critical Roots**]
:::

Type-theoretic certification of the exact integer ghost central charges $c_{bc} = -26$ and $c_{\beta\gamma} = 11$, cubic ghost Jacobi cancellation, and unique integer critical roots $(c, a) = (26, 1)$ and $D_R = 10$ established in **Bosonic BRST Operator Nilpotency** <Ref id="18.3.4" label="§18.3.4" /> proceeds via the following verification strategy:

1.  **Model:** Exact integer polynomial formulas for the $bc$ ghost charge, cubic ghost Jacobi sum, bosonic BRST anomaly polynomial, and superghost charge.
2.  **Certified Claims:** The weight-$2$ $bc$ ghost charge equals $-26$; the cubic ghost Jacobi sum vanishes identically for all integers $m, n, k$; the bosonic anomaly vanishes for all $m \ge 1$ if and only if $c = 26$ and $a = 1$; and the superghost charge $11$ yields combined charge $-15$ and unique right dimension $D = 10$.
3.  **Scope Boundary:** This Core module proves the exact integer polynomial identities without real analysis; real-coefficient Wick contractions and mode criteria are certified in the companion Mathlib modules.

```lean
module

public import QBD.Ch18.Defs
public import Lean

@[expose] public section

namespace QBD.Ch18

theorem ghostCharge_two : ghostCharge 2 = -26 := rfl

theorem cubicGhost_jacobi (m n k : Int) :
    (m-n)*(m+n-k) + (n-k)*(n+k-m) + (k-m)*(k+m-n) = 0 := by
  grind

theorem bosonicAnomaly_vanishes (c a : Int) :
    (∀ m : Int, 1 ≤ m → bosonicAnomaly c a m = 0) ↔ c = 26 ∧ a = 1 := by
  constructor
  · intro h
    have h₁ := h 1 (by decide)
    have h₂ := h 2 (by decide)
    unfold bosonicAnomaly at h₁ h₂
    change (c - 26) * 0 + 24 * (a - 1) * 1 = 0 at h₁
    change (c - 26) * 6 + 24 * (a - 1) * 2 = 0 at h₂
    omega
  · rintro ⟨rfl, rfl⟩ m _
    simp [bosonicAnomaly]

theorem superghost_charge : twiceSuperghostCharge 3 = 2 * 11 := rfl

theorem combinedGhost_charge : ghostCharge 2 + 11 = -15 := rfl

theorem rightDimension (D : Int) : 3 * D = 2 * 15 ↔ D = 10 := by omega

end QBD.Ch18
```

**Verification Summary:**

The Lean 4 Core kernel proves constructively that the bosonic BRST anomaly polynomial vanishes for all modes if and only if $(c, a) = (26, 1)$ and that combined superghost cancellation locks $D = 10$. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Bosonic BRST Operator Nilpotency** <Ref id="18.3.4" label="§18.3.4" />.

### 18.3.4.3 Type-Theoretic Validation via Lean 4 and Mathlib {#18.3.4.3}

:::note[**Lean 4 Encoding of Bosonic BRST Operator Nilpotency via Real Wick Contraction and Mode-Coefficient Vanishing**]
:::

Type-theoretic certification of the real-weight $bc$ Wick contraction formula, exact $c_{bc}(2) = -26$ ghost charge, real cubic ghost Jacobi identity, and unique bosonic BRST nilpotency criterion established in **Bosonic BRST Operator Nilpotency** <Ref id="18.3.4" label="§18.3.4" /> proceeds via the following verification strategy:

1.  **Model:** Real-valued conformal weight polynomials for $bc$ ghosts, cubic ghost mode sums, and the bosonic BRST anomaly coefficient as a function of $(c, a, m)$.
2.  **Certified Claims:** The $bc$ Wick contraction sum equals $c_{bc}(\lambda)/2$ for every real weight $\lambda$ and evaluates to $-26$ at $\lambda = 2$; the real cubic ghost Jacobi identity holds identically; and the bosonic BRST anomaly coefficient vanishes for all $m \ge 1$ if and only if $c = 26$ and $a = 1$.
3.  **Scope Boundary:** Nilpotency is certified through exact vanishing of the mode-dependent central anomaly polynomial across all positive integer modes.

```lean
module
public import QBDMathlib.Ch18.Defs
@[expose] public section

namespace QBDMathlib.Ch18

def bcCharge (weight : ℝ) : ℝ := -2 * (6 * weight^2 - 6 * weight + 1)

theorem bc_wick_coefficient (weight : ℝ) :
    -(1-weight)^2 - weight^2 + 4*weight*(1-weight) = bcCharge weight / 2 := by
  unfold bcCharge
  ring

theorem bcCharge_two : bcCharge 2 = -26 := by norm_num [bcCharge]

theorem ghostJacobi (m n k : ℝ) :
    (m-n)*(m+n-k) + (n-k)*(n+k-m) + (k-m)*(k+m-n) = 0 := by ring

noncomputable def bosonicCoefficient (c a m : ℝ) : ℝ :=
  (c - 26) / 12 * (m^3 - m) + 2 * (a - 1) * m

theorem bosonic_coefficient_criterion (c a : ℝ) :
    (∀ m : ℕ, 1 ≤ m → bosonicCoefficient c a m = 0) ↔ c = 26 ∧ a = 1 := by
  constructor
  · intro h
    have h₁ := h 1 (by decide)
    have h₂ := h 2 (by decide)
    norm_num [bosonicCoefficient] at h₁ h₂
    constructor <;> linarith
  · rintro ⟨rfl, rfl⟩ m _
    simp [bosonicCoefficient]

end QBDMathlib.Ch18
```

**Verification Summary:**

The Lean 4 kernel with Mathlib certifies the $bc$ Wick contraction identity, $c_{bc}(2) = -26$, cubic ghost Jacobi cancellation, and the exact $(c, a) = (26, 1)$ bosonic BRST nilpotency condition. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Bosonic BRST Operator Nilpotency** <Ref id="18.3.4" label="§18.3.4" />.

### 18.3.4.4 Commentary: Bosonic BRST Cohomology {#18.3.4.4}

:::info[**Consistency of the Physical-State Quotient from Bosonic BRST Anomaly Cancellation**]
:::

Establishing BRST nilpotency provides the algebra used to separate gauge redundancy from physical states. If the charge squares to zero, its image lies in its kernel and one can identify two closed states that differ by an exact state. The normal ordering of the ghosts affects the zero-mode part of the calculation and therefore the intercept that enters the mass conditions.

The ghost-mode anticommutators isolate the two potential obstructions to this quotient. The lowest nonzero Virasoro mode tests the intercept because its cubic central factor vanishes. The next mode retains that factor and tests the sum of the matter and ghost charges once the intercept is fixed. These are independent operator conditions, and cancellation of both makes exact states closed. The inner product and the exclusion of negative-norm physical states are separate questions about the resulting cohomology.

---

### 18.3.5 Lemma: Superstring BRST Nilpotency {#18.3.5}

:::info[**Right-Moving Nilpotency via Super-Virasoro Ghost Balance**]
:::

Let $Q$ be the standard RNS BRST charge with conventional spin-sector normal ordering. Then $Q$ is nilpotent if and only if the matter central charge is $15$.

### 18.3.5.1 Proof: Superstring BRST Nilpotency {#18.3.5.1}

:::tip[**Detection of the RNS Central Anomaly via Mixed OPE Residues and Ghost Contractions**]
:::

**I. Ghost Stress-Tensor Contractions**

The bosonic reparametrization ghost complex is the one in **Bosonic BRST Operator Nilpotency** <Ref id="18.3.4" label="§18.3.4" />; the right sector adds the supercurrent constraint and its commuting ghost pair.

Let $u=z-w$, $K_1=:(\partial\beta)\gamma:$ and $K_2=:\beta\partial\gamma:$. With $\beta(z)\gamma(w)\sim u^{-1}$ and $\gamma(z)\beta(w)\sim-u^{-1}$, the commuting-pair stress tensor of weights $(\lambda,1-\lambda)$ is $(\lambda-1)K_1+\lambda K_2$. The reverse contraction has the opposite sign, while the Wick sign for the nested pairing is positive. Differentiation in the same order as for the reparametrization ghosts gives

$$
\begin{array}{c|cc}
 &K_1(w)&K_2(w)\\ \hline
K_1(z)&(-u^{-2})(-u^{-2})&(-2u^{-3})(-u^{-1})\\
K_2(z)&(u^{-1})(2u^{-3})&(u^{-2})(u^{-2})
\end{array}
$$

Each squared term now gives $u^{-4}$ and each mixed term $2u^{-4}$. Thus the superghost central charge is

$$
\frac{c_{\beta\gamma}}2=(\lambda-1)^2+\lambda^2+4\lambda(\lambda-1)
=6\lambda^2-6\lambda+1
=\frac{27}{2}-9+1=\frac{11}{2}
\qquad(\lambda=3/2).
$$

The commuting pair contributes $11$ and the independent reparametrization ghosts contribute $-26$, so the combined ghost contribution is $-15$.

**II. Decomposition of the Charge**

Plane conformal normal ordering is used, with $G_m(z)G_m(w)\sim 2c_{\mathrm{mat}}/(3u^3)+2T_m(w)/u$ for the matter supercurrent $G_m$. In this normalization the standard RNS BRST charge has the decomposition below, with $\oint$ including the factor $1/(2\pi\mathrm{i})$, $T_* =T_m+T_{\beta\gamma}$ and $F=:\gamma^2:$ <Cite id="A.60" label="(Friedan et al., 1986)" />.

$$
A=\oint\bigl(cT_*+:bc\partial c:\bigr),\qquad
B=\oint\gamma G_m,\qquad D=-\oint bF,\qquad Q=A+B+D .
$$

These contour integrands are single-valued in both spin sectors. In particular the monodromies of $\gamma$ and $G_m$ agree, so their product is single-valued. The charge $A$ is the plane-ordered Virasoro BRST charge for the stress tensor $T_*$, which commutes with $b,c$ and has central charge $c_{\mathrm{mat}}+11$. Contraction with $b_n$ gives the mode of $T_*+T_{bc}$ without an extra zero-mode shift, since the $bc$ cubic contraction gives exactly $T_{bc}=-:(\partial b)c:-2:b\partial c:$. Thus its square contains only products of two $c$ ghosts, and their coefficients vanish at $c_{\mathrm{mat}}+11=26$ by the two-ghost coefficient calculation in **Bosonic BRST Operator Nilpotency** <Ref id="18.3.4" label="§18.3.4" />.

The OPEs with $T_*$ give weights $-1/2$ to $\gamma$ and $3/2$ to $G_m$. Neither stress tensor has contractions with the other system's field, so the double pole on $\gamma G_m$ has coefficient $(-1/2+3/2)\gamma G_m=\gamma G_m$. The single pole differentiates the product. Multiplying by $c(z)=c(w)+u\partial c(w)+\cdots$ gives the residue $\partial(c\gamma G_m)$, whose contour integral is zero. Thus $\{A,B\}=0$. There are no contractions between the two $bF$ fields or between $\gamma G_m$ and $bF$, which gives $D^2=\{B,D\}=0$.

**III. Mixed Residue with the Quadratic Superghost Term**

The contraction terms of $T_{\beta\gamma}(z)F(w)$ through finite order are obtained by expanding the uncontracted $\gamma$ factor at $z$:

$$
\begin{aligned}
-\frac{:\gamma(z)\gamma(w):}{u^2}
+\frac{3:\partial\gamma(z)\gamma(w):}{u}
&=-\frac{F}{u^2}+\frac{2:\partial\gamma\,\gamma:}{u}
+\left(3-\frac12\right):\partial^2\gamma\,\gamma:+O(u)\\
&=-\frac{F}{u^2}+\frac{\partial F}{u}
+\frac52:\partial^2\gamma\,\gamma:+O(u).
\end{aligned}
$$

In the residue of the $A$ current with $bF$, contraction of $c(z)$ with $b(w)$ gives $FT_m$, the fully normal-ordered product $:T_{\beta\gamma}F:$, and the finite contraction $\tfrac52:\partial^2\gamma\,\gamma:$ above. The terms with uncontracted $c,b$ give $-:(\partial c)b:F+:cb:\partial F$. Contraction of $:bc\partial c:$ with $b$ adds $T_{bc}F$. In the common order these three $bc$ terms sum to

$$
-:(\partial c)b:F+:cb:\partial F+T_{bc}F
=-:b\partial c:F-:(\partial b)c:F-:bc:\partial F
=-\partial(:bc:F).
$$

Also $:T_{\beta\gamma}F:=\frac12:(\partial\beta)\gamma^3:+\frac32:\beta(\partial\gamma)\gamma^2:=\frac12\partial(:\beta\gamma^3:)$. Both total derivatives integrate to zero. Accounting for the minus sign in $D$ gives $\{A,D\}=-\oint (FT_m+\frac52:\partial^2\gamma\,\gamma:)$. On the other hand only $G_m(z)G_m(w)$ contracts in $B^2$. The $u^{-3}$ pole selects the $u^2$ Taylor coefficient $\partial^2\gamma/2$ and the $u^{-1}$ pole selects $F$. Hence

$$
B^2=\frac12\oint\left(2FT_m+\frac{c_{\mathrm{mat}}}{3}:\partial^2\gamma\,\gamma:\right),\qquad
Q^2=A^2+\frac{c_{\mathrm{mat}}-15}{6}\oint:\partial^2\gamma\,\gamma: .
$$

**IV. Detecting the Residual Mode Coefficient**

In $\gamma(z)=\sum_r\gamma_r z^{1/2-r}$, two derivatives multiply each summand by $(1/2-r)(-1/2-r)=r^2-1/4$. The residue condition is $r+s=0$. Thus the superghost term in the square is

$$
K_{\gamma\gamma}=\frac12\sum_r a_r\gamma_{-r}\gamma_r,\qquad
a_r=\frac{c_{\text{tot}}}3\left(r^2-\frac14\right).
$$

For $r>0$ the terms for $r$ and $-r$ coincide since $a_{-r}=a_r$. The ghost commutator convention is $[\beta_r,\gamma_s]=\delta_{r+s,0}$. Two ghost commutators on the finite-excitation domain isolate the coefficient:

$$
[\beta_{-r},K_{\gamma\gamma}]=a_r\gamma_{-r},\qquad
[\beta_r,[\beta_{-r},K_{\gamma\gamma}]]=a_r .
$$

Here $c_{\mathrm{tot}}=c_{\mathrm{mat}}-15$, and $A^2$ commutes with both $\beta$ modes because it contains only $c$ ghosts. Choosing $r=3/2$ in NS gives $r^2-1/4=2$, and choosing $r=1$ in R gives $r^2-1/4=3/4$. Nilpotency in either sector therefore forces $c_{\mathrm{mat}}=15$. At this value the entire superghost term, including the Ramond zero mode, vanishes and $A^2=0$ by Part II.

**V. RNS Nilpotency Criterion**

Under the given spin-sector ordering, vanishing of the central obstruction is equivalent to $c_{\text{mat}}=15$, and the charge is nilpotent at that value.

Q.E.D.

### 18.3.5.2 Type-Theoretic Validation via Lean 4 and Mathlib {#18.3.5.2}

:::note[**Lean 4 Encoding of Superstring BRST Nilpotency via Superghost Wick Contraction and NS/R Mode Criteria**]
:::

Type-theoretic certification of the exact $\beta\gamma$ superghost charge $11$, combined superstring ghost charge $-15$, and unique superstring critical dimension $D = 10$ established in **Superstring BRST Nilpotency** <Ref id="18.3.5" label="§18.3.5" /> proceeds via the following verification strategy:

1.  **Model:** Real conformal-weight polynomials for commuting $\beta\gamma$ superghosts and the super-Virasoro BRST anomaly coefficient across both NS ($r = 3/2$) and R ($r = 1$) mode sectors.
2.  **Certified Claims:** The $\beta\gamma$ Wick contraction equals $c_{\beta\gamma}(\lambda)/2$ and gives $c_{\beta\gamma}(3/2) = 11$; combining $bc$ and $\beta\gamma$ ghosts yields $-15$; the super-Virasoro anomaly vanishes for any $r^2 \neq 1/4$ (including both $r = 3/2$ and $r = 1$) if and only if $c = 15$; and $\tfrac{3}{2} D = 15$ holds if and only if $D = 10$.
3.  **Scope Boundary:** Central-charge cancellation is certified at the level of the super-Virasoro mode anomaly polynomial in both spin sectors.

```lean
module
public import QBDMathlib.Ch18.L18_3_4_BosonicBRSTNilpotency
@[expose] public section

namespace QBDMathlib.Ch18

def betaGammaCharge (weight : ℝ) : ℝ := 2 * (6 * weight^2 - 6 * weight + 1)

theorem betaGamma_wick_coefficient (weight : ℝ) :
    (weight-1)^2 + weight^2 + 4*weight*(weight-1) = betaGammaCharge weight / 2 := by
  unfold betaGammaCharge
  ring

theorem betaGammaCharge_three_halves : betaGammaCharge (3/2) = 11 := by
  norm_num [betaGammaCharge]

theorem superstring_ghost_balance : bcCharge 2 + betaGammaCharge (3/2) = -15 := by
  rw [bcCharge_two, betaGammaCharge_three_halves]
  norm_num

noncomputable def superCoefficient (c r : ℝ) : ℝ := (c - 15) / 3 * (r^2 - 1/4)

theorem super_coefficient_criterion (c r : ℝ) (hr : r^2 ≠ 1/4) :
    superCoefficient c r = 0 ↔ c = 15 := by
  unfold superCoefficient
  rw [mul_eq_zero]
  have h : r^2 - 1/4 ≠ 0 := sub_ne_zero.mpr hr
  rw [or_iff_left h, div_eq_zero_iff, or_iff_left (by norm_num : (3 : ℝ) ≠ 0), sub_eq_zero]

theorem super_spin_sector_criteria (c : ℝ) :
    (superCoefficient c (3/2) = 0 ↔ c = 15) ∧
    (superCoefficient c 1 = 0 ↔ c = 15) := by
  constructor <;> apply super_coefficient_criterion <;> norm_num

theorem right_critical_dimension (D : ℝ) : D * (3/2) = 15 ↔ D = 10 := by
  constructor <;> intro h <;> linarith

end QBDMathlib.Ch18
```

**Verification Summary:**

The Lean 4 kernel with Mathlib verifies the $\beta\gamma$ superghost charge $11$, total ghost charge $-15$, unique central charge $c = 15$ across NS and R sectors, and unique right-moving critical dimension $D = 10$. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Superstring BRST Nilpotency** <Ref id="18.3.5" label="§18.3.5" />.

### 18.3.5.3 Commentary: Super-Virasoro & Superghost Cancellation {#18.3.5.3}

:::info[**Role of Ghost Statistics in the Right-Moving RNS Anomaly Balance**]
:::

The RNS gauge algebra contains an odd supercurrent constraint in addition to the ordinary stress-tensor constraint. Opposite ghost parity means its ghost pair commutes, unlike the anticommuting first-order system for the stress tensor. Its weights also differ. Both features enter the fourth-order stress-tensor pole and determine the balance between the two ghost contributions.

The central terms in the even-even and odd-odd brackets have different mode polynomials. In the square of the BRST charge the commuting ghosts for the odd constraints carry a symmetric coefficient, and contraction with their conjugate modes isolates it. A bosonic cancellation alone would miss that condition. The real right-moving fermion contributes half the scalar central charge, so a full scalar-fermion multiplet supplies the specific matter coefficient required to cancel the combined right-moving ghost contribution.

---

### 18.3.6 Lemma: Chiral Zero-Point Energies {#18.3.6}

:::info[**Chiral Intercepts from Regularized Integral and Half-Integral Frequencies**]
:::

Suppose the transverse spectrum has 24 left bosons and eight right bosons with eight RNS fermions. Then the regularized zero-point energies are $-1$ on the left, zero in right Ramond and $-1/2$ in right Neveu-Schwarz.

### 18.3.6.1 Proof: Chiral Zero-Point Energies {#18.3.6.1}

:::tip[**Zero-Point Energies from Bernoulli Values in Each Spin Sector**]
:::

**I. Zeta Values and Intercepts**

The left multiplicity is twenty-four after subtracting two longitudinal directions from the critical dimension in **Bosonic BRST Operator Nilpotency** <Ref id="18.3.4" label="§18.3.4" />. The corresponding subtraction from the critical right dimension in **Superstring BRST Nilpotency** <Ref id="18.3.5" label="§18.3.5" /> leaves eight transverse scalar-fermion pairs.

With $B_2(x)=x^2-x+1/6$, the zeta regularization is $\zeta(-1,x)=-B_2(x)/2$. The frequency sums are understood as Hurwitz-zeta values by analytic continuation. The integer and half-integer shifts give

$$
\zeta(-1,1)=-\tfrac12(1-1+1/6)=-1/12,\qquad
\zeta(-1,1/2)=-\tfrac12(1/4-1/2+1/6)=1/24 .
$$

These are regularized values of the two frequency sequences, with the positive integer sequence beginning at one and the half-integer sequence at one half.

**II. Sector Energies**

In the adopted light-cone representation two longitudinal bosons are eliminated from each chiral matter sector. This leaves $26-2=24$ left bosons and $10-2=8$ right bosons, paired on the right with eight transverse fermions. A boson contributes $+\frac12$ times the integer sum. A fermion contributes $-\frac12$ times the integer sum in Ramond and the half-integer sum in NS. This gives

$$
E_{0,L}=24(-1/24)=-1,\qquad
E_{0,R,\mathrm R}=8(-1/24)+8(1/24)=0,\qquad
E_{0,R,\mathrm{NS}}=8(-1/24)+8(-1/48)=-1/2 .
$$

**III. Ramond Zero Modes**

The transverse fermionic modes obey $\{\psi_r^i,\psi_s^j\}=\delta^{ij}\delta_{r+s,0}$. For $r>0$ the fermion contribution to $L_0$ above its ground value is $\sum_{i,r>0}r\psi_{-r}^i\psi_r^i$. Every term commutes with each $\psi_0^j$, since moving $\psi_0^j$ through the two nonzero modes gives two minus signs and no contraction:

$$
[\psi_{-r}^i\psi_r^i,\psi_0^j]
=\psi_{-r}^i\{\psi_r^i,\psi_0^j\}-\{\psi_{-r}^i,\psi_0^j\}\psi_r^i=0 .
$$

The bosonic oscillators and the ground value also commute with $\psi_0^j$, so $L_0\psi_0^j|\Omega\rangle=\psi_0^jL_0|\Omega\rangle=E_{0,R,\mathrm R}\psi_0^j|\Omega\rangle$ on a Ramond ground state. The relations $\{\psi_0^i,\psi_0^j\}=\delta^{ij}$ give the zero-mode Clifford action within this energy eigenspace.

**IV. Regularized Sector Energies**

The oscillator zero-point energies are $-1$ on the left, $0$ on the right in Ramond and $-1/2$ on the right in Neveu-Schwarz.

Q.E.D.

### 18.3.6.2 Type-Theoretic Validation via Lean 4 and Mathlib {#18.3.6.2}

:::note[**Lean 4 Encoding of Chiral Zero-Point Energies via Mathlib Hurwitz Zeta Evaluation at Minus One**]
:::

Type-theoretic certification of the analytic Hurwitz zeta evaluation $\zeta(x, -1) = -B_2(x)/2$ and exact chiral vacuum energies $a_L = 1$, $a_{\mathrm{NS}} = 1/2$, and $a_{\mathrm{R}} = 0$ established in **Chiral Zero-Point Energies** <Ref id="18.3.6" label="§18.3.6" /> proceeds via the following verification strategy:

1.  **Model:** Mathlib's analytic `HurwitzZeta.hurwitzZeta` function on $[0, 1]$ evaluated at $s = -1$ via the second Bernoulli polynomial $B_2(x)$.
2.  **Certified Claims:** For every $x \in [0, 1]$, $\zeta(x, -1) = -B_2(x)/2$; specializing gives exact regularized frequencies $\zeta(1, -1) = -1/12$ and $\zeta(1/2, -1) = 1/24$; and summing over transverse bosonic and fermionic modes yields exact vacuum energies $-1$ (left), $-1/2$ (NS), and $0$ (Ramond).
3.  **Scope Boundary:** Zero-point energies are derived directly from Mathlib's analytic continuation of the Hurwitz zeta function without formal divergent-series assumptions.

```lean
module
public import QBDMathlib.Ch18.Defs
public import Mathlib.NumberTheory.LSeries.HurwitzZetaValues
@[expose] public section

namespace QBDMathlib.Ch18

noncomputable section

def bernoulli₂ (x : ℂ) : ℂ := x^2 - x + 1/6

theorem hurwitz_minus_one (x : ℝ) (hx : x ∈ Set.Icc (0 : ℝ) 1) :
    HurwitzZeta.hurwitzZeta x (-1) = -bernoulli₂ (x : ℂ) / 2 := by
  have h := HurwitzZeta.hurwitzZeta_neg_nat (k := 1) (by decide) hx
  norm_num [Polynomial.bernoulli_def, Finset.sum_range_succ, bernoulli₂,
    bernoulli_zero, bernoulli_one, bernoulli_two] at h ⊢
  linear_combination h

theorem zeta_frequencies :
    HurwitzZeta.hurwitzZeta (1 : ℝ) (-1) = -1/12 ∧
    HurwitzZeta.hurwitzZeta (↑(1/2 : ℝ)) (-1) = 1/24 := by
  constructor
  · rw [hurwitz_minus_one 1 (by norm_num)]
    norm_num [bernoulli₂]
  · rw [hurwitz_minus_one (1/2) (by norm_num)]
    norm_num [bernoulli₂]

def leftVacuumEnergy : ℂ := 24 * (HurwitzZeta.hurwitzZeta (1 : ℝ) (-1) / 2)
def ramondVacuumEnergy : ℂ :=
  8 * (HurwitzZeta.hurwitzZeta (1 : ℝ) (-1) / 2 - HurwitzZeta.hurwitzZeta (1 : ℝ) (-1) / 2)
def nsVacuumEnergy : ℂ :=
  8 * (HurwitzZeta.hurwitzZeta (1 : ℝ) (-1) / 2 -
    HurwitzZeta.hurwitzZeta (↑(1/2 : ℝ)) (-1) / 2)

theorem chiral_vacuum_energies :
    leftVacuumEnergy = -1 ∧ nsVacuumEnergy = -1/2 ∧ ramondVacuumEnergy = 0 := by
  norm_num [leftVacuumEnergy, nsVacuumEnergy, ramondVacuumEnergy,
    zeta_frequencies.1, zeta_frequencies.2]

end

end QBDMathlib.Ch18
```

**Verification Summary:**

The Lean 4 kernel with Mathlib evaluates the analytically continued Hurwitz zeta function at $s = -1$ to certify $\zeta(1, -1) = -1/12$, $\zeta(1/2, -1) = 1/24$, and the exact heterotic chiral vacuum energies $(-1, -1/2, 0)$. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Chiral Zero-Point Energies** <Ref id="18.3.6" label="§18.3.6" />.

### 18.3.6.3 Commentary: Regularized Casimir Intercepts {#18.3.6.3}

:::info[**Origin of the Chiral Intercepts in the Ramond and Neveu-Schwarz Frequency Sums**]
:::

In the right-moving supersymmetric sector, the momentum labels of bosons are integral. Ramond fermions have the same integral frequencies and the opposite sign in their zero-point energies, so the oscillator contributions cancel. Neveu-Schwarz modes are half-integral, changing the regulated oscillator sum and leaving a nonzero right intercept.

The finite vacuum shifts therefore distinguish boundary conditions on the same field content. Ramond zero modes label the ground multiplet while the nonzero frequencies determine the cancellation in its oscillator energy. In the NS sector the distinct shift enters the right mass condition before the GSO projection decides which levels survive. The twenty-four transverse scalars supply the left intercept separately. Level matching pairs the two constraints, so one chiral vacuum-energy calculation cannot determine the closed-string mass on its own.

---

### 18.3.7 Lemma: Heterotic Level Matching & GSO Projection {#18.3.7}

:::info[**Physical Heterotic Levels through Left-Right Matching and the GSO Projection**]
:::

Suppose the right sector has the supersymmetric GSO projection and the uncompactified heterotic mass formula with internal momentum $P$. Then level matching is $\alpha'M^2/4=N_L+P^2/2-1=N_R-a_R$, and physical levels satisfy $M^2\ge0$.

### 18.3.7.1 Proof: Heterotic Level Matching & GSO Projection {#18.3.7.1}

:::tip[**Exclusion of Negative Mass Levels through the GSO-Parity Restriction**]
:::

**I. Chiral Constraints**

The two physical constraints have the common noncompact term $-\alpha'M^2/4$, as in the chiral calculation of **Free Compact Boson Virasoro Decoupling** <Ref id="18.2.4" label="§18.2.4" />. The extra left momentum contributes $P^2/2$ and the intercepted levels use the zero-point energies in **Chiral Zero-Point Energies** <Ref id="18.3.6" label="§18.3.6" />. Equating the two forms of the mass gives

$$
0=-\frac{\alpha'M^2}{4}+N_L+\frac{P^2}{2}-1
=-\frac{\alpha'M^2}{4}+N_R-a_R,
\qquad
N_L+\frac{P^2}{2}-1=N_R-a_R .
$$

**II. Right-Moving Projected Levels**

In the NS convention where the vacuum has even fermion excitation parity, the supersymmetric projector retains the odd parity space. Thus it kills the vacuum and retains the one-fermion states of lowest frequency:

$$
P_{\text{NS}}=\frac{I-(-1)^F}{2},\qquad
P_{\text{NS}}|0\rangle_{\text{NS}}=0,\qquad
P_{\text{NS}}\psi^i_{-1/2}|0\rangle_{\text{NS}}
=\psi^i_{-1/2}|0\rangle_{\text{NS}}.
$$

Every NS excitation with odd fermion number contains at least one fermionic creation oscillator of frequency at least $1/2$, and bosonic oscillators add nonnegative level. In R, the nonzero modes have integral positive frequency, and the chirality projector acts within the level-zero Clifford module. Hence

$$
N_R-a_R=
\begin{cases}
N_R-\tfrac12\ge0 & \text{NS after projection},\\
N_R\ge0 & \text{R after projection}.
\end{cases}
$$

The two lower bounds are attained by the indicated single NS fermion and a surviving R ground state, respectively.

**III. Left Zero-Mass Cases**

Positive definiteness and evenness give $P^2/2\in\mathbb Z_{\ge0}$, and oscillator level gives $N_L\in\mathbb Z_{\ge0}$. At zero mass the left constraint has exactly two solutions for these integer contributions:

$$
N_L+\frac{P^2}{2}=1
\quad\Longrightarrow\quad
(N_L,P^2/2)\in\{(1,0),(0,1)\}.
$$

If $N_L\ge2$ the left side is at least two. For $N_L=1$, $P^2=0$ forces $P=0$; for $N_L=0$, $P^2=2$ requires a norm-two lattice vector. Conversely either case solves the left equation and has zero mass when paired with a retained right level satisfying $N_R=a_R$.

**IV. Projected Mass Bound**

The level-matched physical masses are nonnegative. The zero-mass left contributions are exactly the oscillator and norm-two momentum cases above, subject to the right-moving projection.

Q.E.D.

### 18.3.7.2 Type-Theoretic Validation via Lean 4 Core {#18.3.7.2}

:::note[**Lean 4 Encoding of Level Matching Core via Cleared-Denominator Arithmetic and NS Parity Projector**]
:::

Type-theoretic certification of the cleared-denominator level matching, idempotence of the NS parity projector, tachyon removal, and exact enumeration of massless left-moving states established in **Heterotic Level Matching & GSO Projection** <Ref id="18.3.7" label="§18.3.7" /> proceeds via the following verification strategy:

1.  **Model:** Integer cleared-denominator level-matching equations, discrete parity projection on fermion-number counts, and natural-number left-moving excitation pairs $(N_L, P^2)$.
2.  **Certified Claims:** Matching left and right mass levels yields $2 N_L + P^2 - 2 = 2 N_R - 2 a_R$; the NS parity projector is idempotent, annihilates the $F = 0$ tachyonic vacuum, and fixes $F = 1$ massless states; every odd-fermion NS state has doubled level at least $1$; and massless left states satisfy $(N_L, P^2) \in \{(1, 0), (0, 2)\}$.
3.  **Scope Boundary:** This Core module certifies discrete integer level matching and parity projection; real-valued mass non-negativity and linear-operator projection are certified in the companion Mathlib module.

```lean
module
public import QBD.Ch18.Defs
@[expose] public section

namespace QBD.Ch18

theorem clearedLevelMatching (massLevel NL P2 twiceNR twiceAR : Int)
    (hL : massLevel = 2 * NL + P2 - 2) (hR : massLevel = twiceNR - twiceAR) :
    2 * NL + P2 - 2 = twiceNR - twiceAR := hL.symm.trans hR

theorem nsParityProjector_idempotent (F : Nat) (x : Int) :
    nsParityProjector F (nsParityProjector F x) = nsParityProjector F x := by
  by_cases h : F % 2 = 1 <;> simp [nsParityProjector, h]

theorem nsParityProjector_vacuum (x : Int) : nsParityProjector 0 x = 0 := rfl

theorem nsParityProjector_first (x : Int) : nsParityProjector 1 x = x := rfl

theorem masslessLeft (NL P2 : Nat) :
    2 * NL + P2 = 2 ↔ (NL = 1 ∧ P2 = 0) ∨ (NL = 0 ∧ P2 = 2) := by omega

/-- Each fermionic oscillator contributes its positive doubled NS frequency. -/
def doubledNSLevel (bosons : Nat) (fermions : List Nat) : Nat :=
  2 * bosons + (fermions.map (fun k => 2*k+1)).sum

theorem projected_ns_level (bosons : Nat) (fermions : List Nat)
    (hodd : fermions.length % 2 = 1) : 1 ≤ doubledNSLevel bosons fermions := by
  cases fermions with
  | nil => simp at hodd
  | cons k ks => simp only [doubledNSLevel, List.map_cons, List.sum_cons]; omega

end QBD.Ch18
```

**Verification Summary:**

The Lean 4 Core kernel proves constructively that the NS parity projector removes the tachyon, enforces non-negative odd-fermion levels, and restricts massless left-moving states to $(N_L, P^2) = (1, 0)$ or $(0, 2)$. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Heterotic Level Matching & GSO Projection** <Ref id="18.3.7" label="§18.3.7" />.

### 18.3.7.3 Type-Theoretic Validation via Lean 4 and Mathlib {#18.3.7.3}

:::note[**Lean 4 Encoding of Heterotic Level Matching & GSO Projection via Linear Parity Idempotence and Tachyon-Free Mass Bounds**]
:::

Type-theoretic certification of the heterotic level matching, idempotence of the linear operator projector $\tfrac{1}{2}(1 - P)$, non-negativity of all GSO-projected NS and Ramond masses, and massless left-sector classification established in **Heterotic Level Matching & GSO Projection** <Ref id="18.3.7" label="§18.3.7" /> proceeds via the following verification strategy:

1.  **Model:** Real mass-shell equations with $\alpha' > 0$, linear involutions $P^2 = 1$ on real vector spaces, and half-integer NS fermion mode lists of odd length.
2.  **Certified Claims:** Joint left-right mass-shell equations force $N_L + P^2/2 - 1 = N_R - a_R$; any linear involution $P^2 = 1$ induces an idempotent projector $\tfrac{1}{2}(1 - P)$; every odd-fermion NS state and every Ramond state satisfies $m \ge 0$ for $\alpha' > 0$; and massless left states occur exclusively at $(N_L, P^2/2) = (1, 0)$ or $(0, 1)$.
3.  **Scope Boundary:** Mass non-negativity holds for all positive $\alpha'$ and all non-negative bosonic oscillator levels.

```lean
module
public import QBDMathlib.Ch18.Defs
@[expose] public section

open scoped BigOperators

namespace QBDMathlib.Ch18

theorem heterotic_level_matching (α m NL P2 NR aR : ℝ)
    (hL : -α*m/4 + NL + P2/2 - 1 = 0)
    (hR : -α*m/4 + NR - aR = 0) :
    α*m/4 = NL + P2/2 - 1 ∧ NL + P2/2 - 1 = NR - aR := by
  constructor <;> linarith

theorem parity_projection {V : Type*} [AddCommGroup V] [Module ℝ V] (P : Module.End ℝ V)
    (hP : P * P = 1) :
    ((1/2 : ℝ) • (1 - P)) * ((1/2 : ℝ) • (1 - P)) = (1/2 : ℝ) • (1 - P) := by
  rw [smul_mul_assoc, mul_smul_comm, smul_smul]
  have h : (1 - P) * (1 - P) = (2 : ℝ) • (1 - P) := by
    rw [sub_mul, mul_sub, mul_sub, one_mul, one_mul, mul_one, hP, two_smul]
    abel
  rw [h, smul_smul]
  norm_num

theorem ns_retained_level (fermionModes : List ℕ) (bosonicLevel : ℝ)
    (hb : 0 ≤ bosonicLevel) (hodd : fermionModes.length % 2 = 1) :
    0 ≤ bosonicLevel + (fermionModes.map (fun k : ℕ => (k : ℝ) + 1/2)).sum - 1/2 := by
  cases fermionModes with
  | nil => simp at hodd
  | cons k ks =>
    have hn (xs : List ℕ) : 0 ≤ (xs.map (fun j : ℕ => (j : ℝ) + 1/2)).sum := by
      induction xs with
      | nil => simp
      | cons x xs ih =>
        simp only [List.map_cons, List.sum_cons]
        linarith [Nat.cast_nonneg (α := ℝ) x]
    simp only [List.map_cons, List.sum_cons]
    linarith [Nat.cast_nonneg (α := ℝ) k, hn ks]

theorem projected_mass_nonnegative (α m NR aR : ℝ) (hα : 0 < α)
    (hlevel : 0 ≤ NR - aR) (hm : α * m / 4 = NR - aR) : 0 ≤ m := by
  have h : 0 ≤ α * m := by linarith
  exact nonneg_of_mul_nonneg_right h hα

theorem ns_projected_mass_nonnegative (α m bosonicLevel : ℝ) (fermionModes : List ℕ)
    (hα : 0 < α) (hb : 0 ≤ bosonicLevel) (hodd : fermionModes.length % 2 = 1)
    (hm : α*m/4 = bosonicLevel + (fermionModes.map (fun j : ℕ => (j : ℝ) + 1/2)).sum - 1/2) :
    0 ≤ m :=
  projected_mass_nonnegative α m _ (1/2) hα (ns_retained_level fermionModes bosonicLevel hb hodd) hm

theorem ramond_projected_mass_nonnegative (α m level : ℝ) (hα : 0 < α)
    (hl : 0 ≤ level) (hm : α*m/4 = level) : 0 ≤ m :=
  projected_mass_nonnegative α m level 0 hα (by simpa) (by simpa)

theorem massless_left_levels (NL halfP2 : ℕ) :
    (NL : ℝ) + halfP2 - 1 = 0 ↔
      (NL = 1 ∧ halfP2 = 0) ∨ (NL = 0 ∧ halfP2 = 1) := by
  rw [sub_eq_zero, ← Nat.cast_add, ← Nat.cast_one (R := ℝ), Nat.cast_inj]
  omega

end QBDMathlib.Ch18
```

**Verification Summary:**

The Lean 4 kernel with Mathlib verifies heterotic level matching, linear GSO projector idempotence, tachyon-free mass non-negativity in both NS and Ramond sectors, and exact massless left-sector classification. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Heterotic Level Matching & GSO Projection** <Ref id="18.3.7" label="§18.3.7" />.

### 18.3.7.4 Commentary: Consistent 10D Massless Spectrum {#18.3.7.4}

:::info[**Selection of Massless Heterotic Branches via Level Matching and the GSO Projection**]
:::

A negative right mass level could arise in the Neveu-Schwarz sector before the projection, because the vacuum has no oscillators to offset its intercept. The specified GSO parity selects the opposite sector. Its first admitted excitation carries one half unit of oscillator level, so it already reaches the zero-mass threshold. The Ramond ground level reaches zero with no intercept shift.

On the left, a single oscillator or a lattice momentum of squared norm two supplies the unit required at zero mass. The former can furnish neutral excitations, while the latter singles out internal roots. Level matching compares these possibilities with the admitted right excitations at the same mass. It therefore keeps the choice of a right spin sector separate from the question of which internal gauge charges the left momentum lattice makes available.

---

### 18.3.8 Lemma: Diagonal Clifford Phases & the T Gate {#18.3.8}

:::info[**Relative Phase Groups via Diagonal Clifford and T Powers**]
:::

Assume the diagonal phase convention fixes the first entry to one. Then the phase subgroup generated by $S=\operatorname{diag}(1,i)$ is the group of fourth-root relative phases, and adjoining $T=\operatorname{diag}(1,e^{i\pi/4})$ supplies eighth-root phases in that diagonal subgroup.

### 18.3.8.1 Proof: Diagonal Clifford Phases & the T Gate {#18.3.8.1}

:::tip[**Diagonal Phase Classification through Matrix Powers and a Spectral Test**]
:::

**I. Diagonal Powers**

The Pauli, Hadamard and phase matrices have the single-qubit convention of **Clifford Generation** <Ref id="10.9.2" label="§10.9.2" />. The representative of each projective diagonal matrix has first entry one.

For $T=\operatorname{diag}(1,e^{\mathrm{i}\pi/4})$, the power formula holds at $j=0$. Multiplying by $T$ gives the induction step

$$
T^{j+1}=\operatorname{diag}(1,e^{\mathrm{i}j\pi/4})\operatorname{diag}(1,e^{\mathrm{i}\pi/4})
=\operatorname{diag}(1,e^{\mathrm{i}(j+1)\pi/4}).
$$

For $j<0$ the same formula follows by inverting $T^{-j}$. Equality to $I$ holds exactly when $j\pi/4\in2\pi\mathbb Z$, that is, $8\mid j$. The powers with even index are $T^{2j}=\operatorname{diag}(1,e^{\mathrm{i}j\pi/2})=S^j$.

**II. Single-Axis Rotation**

For the Pauli $Z$ of **Bell Stabilizer Certification** <Ref id="15.1.5" label="§15.1.5" />, $Z^{2n}=I$ and $Z^{2n+1}=Z$ for $n\ge0$. Separating the exponential series by parity gives

$$
e^{-\mathrm{i}\pi Z/8}
=\cos(\pi/8)I-\mathrm{i}\sin(\pi/8)Z
=\operatorname{diag}(e^{-\mathrm{i}\pi/8},e^{\mathrm{i}\pi/8}),
\qquad e^{\mathrm{i}\pi/8}e^{-\mathrm{i}\pi Z/8}=T.
$$

**III. Product and Projective Rotation**

For $H=2^{-1/2}\left(\begin{smallmatrix}1&1\\1&-1\end{smallmatrix}\right)$, multiplication with $S=\operatorname{diag}(1,\mathrm{i})$ gives

$$
HS=\frac1{\sqrt2}\begin{pmatrix}1&1\\1&-1\end{pmatrix}
\begin{pmatrix}1&0\\0&\mathrm{i}\end{pmatrix}
=\frac1{\sqrt2}\begin{pmatrix}1&\mathrm{i}\\1&-\mathrm{i}\end{pmatrix}.
$$

Let $\omega=(1-\mathrm{i})/\sqrt2=e^{-\mathrm{i}\pi/4}$. Then $\operatorname{Tr}(HS)=\omega$ and $\det(HS)=(-\mathrm{i}-\mathrm{i})/2=-\mathrm{i}=\omega^2$. With $\lambda=\omega\mu$ the characteristic equation becomes

$$
0=\lambda^2-\omega\lambda+\omega^2=\omega^2(\mu^2-\mu+1),
\qquad
\mu=\frac{1\pm\mathrm{i}\sqrt3}{2}=e^{\pm\mathrm{i}\pi/3}.
$$

The eigenvalue ratio is

$$
\frac{\lambda_+}{\lambda_-}
=\frac{\omega e^{\mathrm{i}\pi/3}}{\omega e^{-\mathrm{i}\pi/3}}
=e^{2\pi\mathrm{i}/3}
\notin\{1,\mathrm{i},-1,-\mathrm{i}\},
$$

since its fourth power is $e^{2\pi\mathrm{i}/3}\ne1$.

**IV. Diagonal Phase Classification**

The projective diagonal subgroup generated by $S$ contains four relative phases and the extension generated by $T$ contains eight.

Q.E.D.

### 18.3.8.2 Type-Theoretic Validation via Lean 4 and Mathlib {#18.3.8.2}

:::note[**Lean 4 Encoding of Diagonal Clifford Phases & the T Gate via Complex Matrix Powers and Axial Exponential**]
:::

Type-theoretic certification of the exact multiplicative orders $8$ and $4$ of the $T$ and $S$ gates, $T^2 = S$, axial Pauli-$Z$ exponential representation, and projective order-$3$ spectrum of $H S$ established in **Diagonal Clifford Phases & the T Gate** <Ref id="18.3.8" label="§18.3.8" /> proceeds via the following verification strategy:

1.  **Model:** $2 \times 2$ complex matrices for diagonal phase gates $T, S$, Pauli $Z$, and Hadamard $H$, using Mathlib's normed-space matrix exponential.
2.  **Certified Claims:** $T^k = I$ holds if and only if $8 \mid k$ (exact order $8$), $T^2 = S$, and $S^k = I$ holds if and only if $4 \mid k$; $e^{i \pi / 8} \exp(-i \pi Z / 8) = T$ identically; and the two eigenvalues of $H S$ satisfy $\lambda_1 / \lambda_2 = e^{2 \pi i / 3}$ with projective order $3$.
3.  **Scope Boundary:** All gate orders, exponential identities, and eigenvalue ratios are certified over exact complex $2 \times 2$ matrices.

```lean
module
public import QBDMathlib.Core.QuantumGates
public import QBDMathlib.Ch18.Defs
public import Mathlib.Analysis.Normed.Algebra.MatrixExponential
public import Mathlib.Analysis.SpecialFunctions.Exponential
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
@[expose] public section

open QBDMathlib.Core.QuantumGates
open Complex Matrix

namespace QBDMathlib.Ch18

noncomputable section

def phase (z : ℂ) : Matrix (Fin 2) (Fin 2) ℂ := diagonal ![1, z]

def tGate : Matrix (Fin 2) (Fin 2) ℂ := phase (exp (2*(Real.pi : ℂ)*I/8))

def sGate : Matrix (Fin 2) (Fin 2) ℂ := phase I

theorem phase_power (z : ℂ) (k : ℕ) : phase z ^ k = phase (z ^ k) := by
  rw [phase, diagonal_pow]
  congr 1
  ext i
  fin_cases i <;> simp

theorem phase_eq_one (z : ℂ) : phase z = 1 ↔ z = 1 := by
  constructor
  · intro h
    simpa [phase] using congrFun (congrFun h (1 : Fin 2)) (1 : Fin 2)
  · rintro rfl
    ext i j
    fin_cases i <;> fin_cases j <;> simp [phase]

theorem tGate_power_iff (k : ℕ) : tGate ^ k = 1 ↔ 8 ∣ k := by
  rw [tGate, phase_power, phase_eq_one]
  exact (isPrimitiveRoot_exp 8 (by decide)).pow_eq_one_iff_dvd k

theorem tGate_order : tGate ^ 8 = 1 ∧ ∀ k : ℕ, 1 ≤ k → k < 8 → tGate ^ k ≠ 1 := by
  refine ⟨(tGate_power_iff 8).2 dvd_rfl, ?_⟩
  intro k hk hlt h
  exact (not_le_of_gt hlt) (Nat.le_of_dvd hk ((tGate_power_iff k).1 h))

theorem tGate_squared : tGate ^ 2 = sGate := by
  rw [tGate, phase_power, sGate, ← exp_nat_mul,
    show (2 : ℕ) * (2*(Real.pi : ℂ)*I/8) = (Real.pi : ℂ)/2*I by push_cast; ring, exp_pi_div_two_mul_I]

theorem sGate_power_iff (k : ℕ) : sGate ^ k = 1 ↔ 4 ∣ k := by
  rw [← tGate_squared, ← pow_mul, tGate_power_iff]
  omega

theorem axial_rotation :
    exp ((Real.pi : ℂ)*I/8) • NormedSpace.exp ((-(Real.pi : ℂ)*I/8 : ℂ) • pauliZ) = tGate := by
  have hZ : pauliZ = diagonal ![1, -1] := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [pauliZ, Matrix.diagonal]
  rw [hZ, ← diagonal_smul, Matrix.exp_diagonal, tGate, phase]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [← Complex.exp_eq_exp_ℂ, ← Complex.exp_add]
  · rw [show (Real.pi : ℂ) * I / 8 + (-((Real.pi : ℂ) * I) / 8) = 0 by ring, exp_zero]
  · congr 1
    ring

/-- The determinant test exhibits the two eigenvalues and their projective ratio. -/
theorem hadamard_phase_spectrum :
    ∃ eigen₁ eigen₂ : ℂ, eigen₂ ≠ 0 ∧
      (QBDMathlib.Core.QuantumGates.hadamard * sGate - eigen₁ • (1 : Matrix (Fin 2) (Fin 2) ℂ)).det = 0 ∧
      (QBDMathlib.Core.QuantumGates.hadamard * sGate - eigen₂ • (1 : Matrix (Fin 2) (Fin 2) ℂ)).det = 0 ∧
      eigen₁ / eigen₂ = exp (2*(Real.pi : ℂ)*I/3) ∧ (eigen₁ / eigen₂)^4 ≠ 1 := by
  let q : ℂ := (Real.sqrt 2 : ℂ)⁻¹
  let ω : ℂ := q * (1-I)
  have hw : ω ≠ 0 := by
    apply mul_ne_zero (inv_ne_zero (by exact_mod_cast Real.sqrt_ne_zero'.2 (by norm_num)))
    intro h
    have := congrArg Complex.re h
    norm_num at this
  have hdet (μ : ℂ) (hμ : μ^2 - μ + 1 = 0) :
      (QBDMathlib.Core.QuantumGates.hadamard * sGate - (ω*μ) • (1 : Matrix (Fin 2) (Fin 2) ℂ)).det = 0 := by
    have hmat : QBDMathlib.Core.QuantumGates.hadamard * sGate = !![q, q*I; q, -q*I] := by
      ext i j
      fin_cases i <;> fin_cases j <;> simp [QBDMathlib.Core.QuantumGates.hadamard, sGate, phase, q, Matrix.mul_diagonal]
    rw [hmat, Matrix.det_fin_two]
    simp [ω]
    linear_combination q^2 * (1-I)^2 * hμ - q^2 * Complex.I_sq
  have hpoly (z : ℂ) (hc : z^3 = -1) (hn : z ≠ -1) : z^2-z+1 = 0 := by
    have h : (z + 1) * (z^2-z+1) = 0 := by linear_combination hc
    exact (mul_eq_zero.mp h).resolve_left (by simpa [add_eq_zero_iff_eq_neg] using hn)
  have hroot : IsPrimitiveRoot (exp (2*(Real.pi : ℂ)*I/6)) 6 := isPrimitiveRoot_exp 6 (by decide)
  let z : ℂ := exp (2*(Real.pi : ℂ)*I/6)
  have hz₀ : z ≠ 0 := exp_ne_zero _
  have hz₃ : z^3 = -1 := by
    dsimp [z]
    rw [← exp_nat_mul, show (3 : ℕ) * (2*(Real.pi : ℂ)*I/6) = (Real.pi : ℂ)*I by push_cast; ring, exp_pi_mul_I]
  have hzn : z ≠ -1 := by
    intro h
    have hd := (hroot.pow_eq_one_iff_dvd 2).1 (by change z^2 = 1; rw [h]; norm_num)
    norm_num at hd
  have hi₃ : z⁻¹^3 = -1 := by rw [inv_pow, hz₃]; norm_num
  have hin : z⁻¹ ≠ -1 := by
    intro h
    apply hzn
    simpa using congrArg Inv.inv h
  refine ⟨ω*z, ω*z⁻¹, mul_ne_zero hw (inv_ne_zero hz₀), hdet _ (hpoly _ hz₃ hzn),
    hdet _ (hpoly _ hi₃ hin), ?_, ?_⟩
  · rw [mul_div_mul_left _ _ hw, div_inv_eq_mul, ← pow_two]
    dsimp [z]
    rw [← exp_nat_mul]
    congr 1
    push_cast
    ring
  · rw [mul_div_mul_left _ _ hw, div_inv_eq_mul, ← pow_two, ← pow_mul]
    intro h
    have hd := (hroot.pow_eq_one_iff_dvd 8).1 h
    norm_num at hd

end

end QBDMathlib.Ch18
```

**Verification Summary:**

The Lean 4 kernel with Mathlib certifies the exact order-$8$ $T$-gate law, $T^2 = S$, the axial Pauli-$Z$ exponential formula for $T$, and the order-$3$ projective eigenvalue ratio of $H S$. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Diagonal Clifford Phases & the T Gate** <Ref id="18.3.8" label="§18.3.8" />.

### 18.3.8.3 Commentary: Magic of Matter (Circuit Correspondence) {#18.3.8.3}

:::info[**Scope of the Circuit Correspondence in the Diagonal Clifford Subgroup**]
:::

For a single qubit the diagonal phase convention fixes the first entry to one, so the second entry measures a relative phase. Powers of the phase gate give the four Clifford values in this convention. Powers of the eighth-root gate give eight values, with even powers returning to the Clifford subset. The classification depends on the chosen subgroup and convention, which makes it a precise test of the phase data entering the circuit correspondence.

A general Clifford operation can rotate between axes. The product of Hadamard and phase gates has an eigenvalue ratio of order three, while the diagonal subgroup permits only ratios of order dividing four. This demonstrates why a short list of diagonal phases cannot classify arbitrary Clifford operations through their spectra. The gate calculation characterizes the specified circuit representation. Relating that representation to worldsheet fermions also requires a separate map of the physical degrees of freedom.

---

### 18.3.9 Proof: Chiral Critical Dimensions {#18.3.9}

:::tip[**Chiral Dimensions from Independent Central-Charge Equations and Mode Counts**]
:::

**I. Independent Chiral Anomaly Balances**

The left ghost charge is $-26$ in **Bosonic BRST Operator Nilpotency** <Ref id="18.3.4" label="§18.3.4" />. The right ghost charge is $-26+11=-15$ with the additional commuting pair in **Superstring BRST Nilpotency** <Ref id="18.3.5" label="§18.3.5" />.

The free-scalar fourth-order coefficient in **Tripartite Mode-Space Saturation** <Ref id="18.3.3" label="§18.3.3" /> is $1/2$ per field. For a right-moving real fermion with $\psi(z)\psi(w)\sim u^{-1}$, $u=z-w$, the stress tensor is $T_\psi=-:\psi\partial\psi:/2$. In the product of the two stresses the crossing pairing of positions $(1,3),(2,4)$ has sign $-1$ and the nested pairing $(1,4),(2,3)$ has sign $+1$. Thus the fourth-order coefficient is

$$
T_\psi(z)T_\psi(w)\big|_{u^{-4}}
=\tfrac14\left[-(u^{-1})(-2u^{-3})+(u^{-2})(-u^{-2})\right]
=\frac{1}{4u^4}.
$$

Independent fields have no cross contraction. With $c/2$ the fourth-order coefficient, the matter charges are therefore $D_L$ on the left and $D_R+D_R/2$ on the right. The two chiral coefficients are

$$
c_{L,\text{tot}}=D_L-26,\qquad
c_{R,\text{tot}}=D_R+\frac{D_R}{2}-26+11
=\frac32(D_R-10).
$$

They are coefficients in separate operator algebras. Cancellation of the sum of the two numbers would leave a central term in either algebra if its own coefficient were nonzero.

**II. Level Subtraction and Right Projection**

Let $\ell_L=N_L+P^2/2-1$ and $\ell_R=N_R-a_R$ denote the two oscillator-plus-momentum levels, with intercepts as in **Chiral Zero-Point Energies** <Ref id="18.3.6" label="§18.3.6" />. The paired constraints in **Heterotic Level Matching & GSO Projection** <Ref id="18.3.7" label="§18.3.7" /> give

$$
\left(-\frac{\alpha'}4M^2+\ell_L\right)
-\left(-\frac{\alpha'}4M^2+\ell_R\right)=\ell_L-\ell_R=0 .
$$

Let $P_{\text{lm}}$ denote the projector onto $\ell_L=\ell_R$, and let $P_{\text{GSO}}$ be the stipulated level-preserving right projector. Each preserves the eigenspaces of both level operators, so the projectors commute and

$$
\mathcal H_{\text{phys}}\ \subseteq\
\operatorname{ran}\!\left[P_{\text{lm}}(I_L\otimes P_{\text{GSO}})\right]
=\operatorname{ran}P_{\text{lm}}\cap\operatorname{ran}(I_L\otimes P_{\text{GSO}}).
$$

Indeed if $\psi=P_{\mathrm{lm}}(I_L\otimes P_{\mathrm{GSO}})\phi$, applying either projector to $\psi$ fixes it by commutativity and idempotence. Conversely, a vector fixed by both is fixed by their product. These restrictions act on states of the already defined chiral complexes. They leave the central coefficients of those complexes as computed above.

**III. Dimensions in the Represented Mode Spaces**

Removing the two longitudinal coordinates gives $D_L-2=24$, the dimension of the transverse direct sum in **Tripartite Mode-Space Saturation** <Ref id="18.3.3" label="§18.3.3" />. On the right $D_R-2=8$ agrees with the common dimension of the vector and real half-spin modules in **Real Clifford Modules & Spin(8) Triality** <Ref id="18.3.2" label="§18.3.2" />.

In the separate single-qubit phase comparison, the eigenvalue ratio of $T^j$ is $e^{i\pi j/4}$ (**Diagonal Clifford Phases & the T Gate** <Ref id="18.3.8" label="§18.3.8" />). It is a fourth root of unity precisely when $(e^{i\pi j/4})^4=(-1)^j=1$, that is, when $j$ is even. This is a gate classification within the stipulated representation, independent of the two central-charge equations.

**IV. Critical Chiral Dimensions**

The separate cancellations require $(D_L,D_R)=(26,10)$. The closed-string level equation and the right GSO projection supply additional conditions on states in that product representation.

Q.E.D.

### 18.3.9.1 Example: Opposite Chiral Anomalies at Zero Total Charge {#18.3.9.1}

:::tip[**Two Dimension Assignments with the Same Sum of Central Charges**]
:::

**I. A Compensated Change of Field Content**

Count one unit of matter central charge per free scalar and one half per real fermion. The left sector has $D_L$ scalars and ghost charge $-26$. The right sector has $D_R$ scalar-fermion pairs and ghost charge $-26+11=-15$. Keep the left intercept at one and the conventional right spin-sector ordering (**Chiral Critical Dimensions** <Ref id="18.3.1" label="§18.3.1" />).

| $(D_L,D_R)$ | $c_L=D_L-26$ | $c_R=3D_R/2-15$ | $c_L+c_R$ |
| --- | --- | --- | --- |
| $(26,10)$ | $0$ | $0$ | $0$ |
| $(29,8)$ | $3$ | $-3$ | $0$ |

Adding three left scalars compensates numerically for removing two right pairs. The second row tests the anomaly equations before imposing any physical state conditions.

**II. A Mode That Detects the Difference**

For the left Virasoro modes $m,-m$ the central remainder at intercept one is $A_L(m)=c_L(m^3-m)/12$ (**Bosonic BRST Operator Nilpotency** <Ref id="18.3.4" label="§18.3.4" />). Mode one gives zero in both rows. Mode two distinguishes them,

$$
A_L(2)\big|_{26}=\frac{0}{12}(8-2)=0,\qquad
A_L(2)\big|_{29}=\frac{3}{12}(8-2)=\frac32 .
$$

The right Virasoro central term at mode two in the second row is $-3/2$. The left commutator uses only left generators, so its central remainder stays $3/2$ on the tensor product. The right term occurs in a separate commutator.

**III. Attempted Repair by an Intercept Shift**

Allow a trial left intercept $a$ while retaining the 29 scalars. The extra term $2(a-1)m$ changes both tests,

$$
A_L(2)=\frac32+4(a-1),\qquad A_L(1)=2(a-1).
$$

Canceling mode two requires $a=5/8$, which gives $A_L(1)=-3/4$. Restoring mode one forces $a=1$ and restores the mode-two obstruction. Neither the opposite right anomaly nor this intercept adjustment produces a nilpotent left charge.

### 18.3.9.2 Type-Theoretic Validation via Lean 4 and Mathlib {#18.3.9.2}

:::note[**Lean 4 Encoding of Chiral Critical Dimensions via Joint Bosonic-Superstring Anomaly Vanishing and Massless Spectrum**]
:::

Type-theoretic certification of the simultaneous locking of $(D_L, D_R, a) = (26, 10, 1)$ together with the exact chiral vacuum intercepts and massless left-sector classification established in **Chiral Critical Dimensions** <Ref id="18.3.1" label="§18.3.1" /> proceeds via the following verification strategy:

1.  **Model:** Coupled bosonic and super-Virasoro BRST anomaly criteria over real dimensions $(D_L, D_R, a)$, paired with the Hurwitz-zeta vacuum energies and massless level-matching constraint.
2.  **Certified Claims:** Simultaneous vanishing of the bosonic anomaly for all $m \ge 1$ and the super-Virasoro anomaly for all $r$ holds if and only if $D_L = 26$, $D_R = 10$, and $a = 1$; furthermore, the chiral vacuum energies equal $(-1, -1/2, 0)$ and massless left states satisfy $(N_L, P^2/2) \in \{(1, 0), (0, 1)\}$.
3.  **Scope Boundary:** The unified certificate combines the BRST polynomial criteria, Hurwitz-zeta intercepts, and massless left-level equations into a single closed theorem.

```lean
module
public import QBDMathlib.Ch18.L18_3_2_RealCliffordTriality
public import QBDMathlib.Ch18.L18_3_3_TripartiteModeSpaceSaturation
public import QBDMathlib.Ch18.L18_3_5_SuperstringBRSTNilpotency
public import QBDMathlib.Ch18.L18_3_6_ChiralZeroPointEnergies
public import QBDMathlib.Ch18.L18_3_7_HeteroticLevelMatchingGSO
public import QBDMathlib.Ch18.L18_3_8_DiagonalCliffordPhasesTGate
@[expose] public section

namespace QBDMathlib.Ch18

theorem chiral_critical_dimensions (DL DR a : ℝ) :
    ((∀ m : ℕ, 1 ≤ m → bosonicCoefficient DL a m = 0) ∧
      ∀ r : ℝ, superCoefficient (DR * (3/2)) r = 0) ↔
    DL = 26 ∧ DR = 10 ∧ a = 1 := by
  rw [bosonic_coefficient_criterion]
  constructor
  · rintro ⟨⟨hL, ha⟩, hR⟩
    exact ⟨hL, (right_critical_dimension _).1
      ((super_spin_sector_criteria _).1.mp (hR (3/2))), ha⟩
  · rintro ⟨rfl, rfl, rfl⟩
    refine ⟨⟨rfl, rfl⟩, fun r => ?_⟩
    norm_num [superCoefficient]

theorem critical_intercepts_and_massless_levels (NL halfP2 : ℕ) :
    leftVacuumEnergy = -1 ∧ nsVacuumEnergy = -1/2 ∧ ramondVacuumEnergy = 0 ∧
    ((NL : ℝ) + halfP2 - 1 = 0 ↔
      (NL = 1 ∧ halfP2 = 0) ∨ (NL = 0 ∧ halfP2 = 1)) :=
  ⟨chiral_vacuum_energies.1, chiral_vacuum_energies.2.1, chiral_vacuum_energies.2.2,
    massless_left_levels NL halfP2⟩

end QBDMathlib.Ch18
```

**Verification Summary:**

The Lean 4 kernel with Mathlib certifies that joint chiral BRST anomaly cancellation uniquely locks $(D_L, D_R, a) = (26, 10, 1)$ alongside the exact vacuum intercepts and massless left-sector spectrum. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Chiral Critical Dimensions** <Ref id="18.3.1" label="§18.3.1" />.

---

### 18.3.Z Implications and Synthesis {#18.3.Z}

:::note[**Chiral Anomaly Balance and Physical State Selection**]
:::

Worldsheet gauge invariance inside **Chiral Critical Dimensions** <Ref id="18.3.1" label="§18.3.1" /> locks the two chiral sectors to exact, non-negotiable mode counts. Alongside the structural benchmarks of real Clifford triality and tripartite mode-space saturation, balancing free bosonic matter against the $c = -26$ reparametrization $bc$ ghosts forces $D_L = 26$ (**Bosonic BRST Operator Nilpotency** <Ref id="18.3.4" label="§18.3.4" />). On the right-moving side, balancing RNS scalar-fermion pairs against the combined $bc$ and $\beta\gamma$ ghost system ($c = -15$) forces $D_R = 10$ (**Superstring BRST Nilpotency** <Ref id="18.3.5" label="§18.3.5" />). The weight-derived central-charge calculation verifies both ghost closures directly from conformal weights, and **Diagonal Clifford Phases & the T Gate** <Ref id="18.3.8" label="§18.3.8" /> records the companion circuit-phase correspondence.

Once the gauge algebra closes, **Chiral Zero-Point Energies** <Ref id="18.3.6" label="§18.3.6" /> fixes the regularized Casimir intercepts of the transverse oscillators, and **Heterotic Level Matching & GSO Projection** <Ref id="18.3.7" label="§18.3.7" /> carves out the physical spectrum. The right-moving GSO projection eliminates the Neveu-Schwarz tachyon cleanly, while level matching forces surviving left- and right-moving excitations to agree on physical mass. In the massless sector, this opens two complementary left-moving channels: ordinary transverse oscillator excitations and norm-two internal lattice momenta.

Canceling both chiral conformal anomalies leaves an exact surplus of sixteen left-moving bosonic modes with no right-moving partners. We turn next to that sixteen-dimensional internal momentum lattice, where genus-one modular invariance and an orthogonal rank-eight split force those excess modes into the exceptional $E_8 \times E_8$ gauge architecture.

---

## 18.4 Heterotic Lattice & Genus-One Modular Consistency (E8 x E8) {#18.4}

That mismatch between twenty-six left-moving bosonic modes and ten right-moving superstring modes is not a blemish; it is the engine of heterotic unification. The sixteen leftover left-moving bosons have nowhere to go except an internal momentum lattice, and the moment we close the worldsheet into a one-loop torus, quantum consistency becomes ruthlessly selective. A torus can be sliced along infinitely many equivalent bases of fundamental cycles, and physics cannot care which basis we draw. Requiring the vacuum partition function to remain invariant under the modular group $SL(2,\mathbb{Z})$ turns the sixteen internal bosons into an ironclad filter on nature's gauge algebra.

Guessing an arbitrary gauge group ignores the tight arithmetic of the torus amplitude. Modular translation $T: \tau \mapsto \tau + 1$ forces every internal lattice vector to have an even squared norm, while modular inversion $S: \tau \mapsto -1/\tau$ locks the lattice to be self-dual with unit covolume. Remarkably, in sixteen dimensions only two even self-dual lattices exist, $\mathrm{Spin}(32)/\mathbb{Z}_2$ and $E_8 \times E_8$, and they share the exact same unrefined theta series. Distinguishing the two requires more than checking the partition sum; it demands an integral splitting of the lattice itself into two orthogonal rank-eight factors.

We build the heterotic vacuum through chiral fusion, pairing the left-moving bosonic lattice sum with the right-moving GSO-projected RNS oscillators and noncompact momentum integral. Imposing an orthogonal integral rank-eight split uniquely singles out the double exceptional lattice $\Gamma_8 \oplus \Gamma_8$, whose $480$ norm-two vectors generate the root system of $E_8 \times E_8$. Tracking the Dedekind eta factors, Jacobi theta spin structures, and lattice theta series step by step, we verify exact genus-one modular invariance of the full heterotic partition function.

---

### 18.4.1 Definition: Chiral Fusion {#18.4.1}

:::tip[**Chiral Fusion ($\mathcal H_{\mathrm{Het}},\Gamma_{\mathrm{int}}$) as the Projected Chiral State Space of a Heterotic Worldsheet**]
:::

**Chiral Fusion** is the state-space construction that combines a left-moving bosonic sector and a right-moving Ramond-Neveu-Schwarz sector with a specified physical projection. The chiral matter counts are $26$ and $10$ respectively (**Chiral Critical Dimensions** <Ref id="18.3.1" label="§18.3.1" />). Let $P_{\mathrm{phys}}$ denote the prescribed projection on the represented tensor-product state space, implementing level matching and the right GSO selection on the admitted chiral sectors.

$$
\mathcal H_L^{(26)}\cong\mathcal H_L^{(10)}\otimes\mathcal H_{\mathrm{int}}^{(16)},
\qquad
\mathcal H_{\mathrm{Het}}=
P_{\mathrm{phys}}\bigl(\mathcal H_R^{(10)}\otimes\mathcal H_L^{(26)}\bigr).
$$

The superscripts count matter coordinate fields. The additional 16 left-moving fields carry momenta in a full-rank Euclidean lattice $\Gamma_{\mathrm{int}}\subset\mathbb R^{16}$. The even self-dual lattice condition consists of the parity and duality constraints

$$
\langle p,p\rangle\in2\mathbb Z\quad(p\in\Gamma_{\mathrm{int}}),\qquad
\Gamma_{\mathrm{int}}=\Gamma_{\mathrm{int}}^*,\qquad
\Gamma_{\mathrm{int}}^*=\{q\in\mathbb R^{16}:\langle q,p\rangle\in\mathbb Z\ \text{for all }p\in\Gamma_{\mathrm{int}}\}.
$$

An orthogonal lattice splitting is an additional restriction on the compactification data. It requires every lattice vector to have a unique decomposition into vectors of two rank-eight sublattices:

$$
\Gamma_{\mathrm{int}}=\Gamma_1\oplus\Gamma_2,\qquad
\langle p_1,p_2\rangle=0\quad
(p_1\in\Gamma_1,\ p_2\in\Gamma_2).
$$

The excerpts give the projected spin trace and the dual lattice under an input pairing. The full projected chiral Hilbert space has no corresponding Lean definition.

**Lean 4 (`QBDMathlib.Ch18.T18_4_2_EmergenceE8xE8Lattice`):**
```lean
def rightSpin (θ₂ θ₃ θ₄ η : ℂ) : ℂ := (θ₃^4 - θ₄^4 - θ₂^4) / (2*η^12)

def heteroticTrace (y : ℝ) (E η θ₂ θ₃ θ₄ : ℂ) : ℂ :=
  ((y : ℂ)^4)⁻¹ * (E^2 / η^24) * conj (rightSpin θ₂ θ₃ θ₄ η)
```

**Lean 4 (`QBDMathlib.Ch18.L18_4_5_OrthogonalRankEightSplitting`):**
```lean
def dualBy {V : Type*} (pairing : V → V → ℝ) (L : Set V) : Set V :=
  {v | ∀ w ∈ L, integralPairing (pairing v w)}
```

### 18.4.1.1 Diagram: Heterotic Construction {#18.4.1.1}

:::note[**Heterotic Construction from Two Chiral Sectors and a Rank-Sixteen Lattice**]
:::

```text
THE HETEROTIC GRAPH CONSTRUCTION
       (Unifying Bosons and Fermions)

       Right-Movers (Superstring)          Left-Movers (Bosonic String)
       --------------------------          ----------------------------
       Sector: Worldsheet RNS matter       Sector: Worldsheet bosonic matter
       Type:   Bosons and fermions         Type:   Bosons
       Dim:    10D (Effective)             Dim:    26D (Effective)

                \  /                                 |
                 \/  (Twist)                   .-----o-----.
                 /\                            |  Lattice  |
                /  \                           '-----o-----'

                  |                                  |
                  v                                  v
       +-----------------------+          +-----------------------+
       |   Supersymmetric      |          |   Compactified        |
       |   Sector (Matter)     |          |   Internal Sector     |
       +-----------------------+          +-----------------------+
                  |                                  |
                  `-----------> [ MERGE ] <----------'
                                   |
                                   v
                      +-------------------------+
                      |   HETEROTIC STRING      |
                      |   E8 x E8 (if split)    |
                      +-------------------------+

    The dimension difference 26 - 10 = 16 fixes the internal rank.
    The E8 x E8 branch requires an orthogonal split of the integral
    momentum lattice into two even unimodular rank-eight factors.
```

### 18.4.1.2 Commentary: Internal Phase Dial {#18.4.1.2}

:::info[**Organization of Internal Gauge Charges via the Heterotic Momentum Lattice**]
:::

The extra left-moving bosons admit discrete internal momenta. Their squared length fixes their contribution to the left conformal weight, but vectors with the same length can represent different charges. In particular, norm-two vectors can furnish gauge root states in the admitted chiral spectrum. A count of states at a fixed weight records the number of such vectors. Identifying the algebra also requires their pairings, which specify how the corresponding charges are organized.

The lattice split determines whether the two sets of charges are independently available. A vector can have components in both real subspaces while its separate projections fail the lattice membership test. In that case the corresponding charge occurs only with its correlated partner in the other subspace. The orthogonal integral split excludes this kind of linkage. Each projected charge is itself an allowed lattice vector, so choosing a charge in one factor places no lattice restriction on the choice in the other.

---

### 18.4.2 Theorem: Emergence of the E8 x E8 Lattice (Genus-One) {#18.4.2}

:::info[**Identification of the E8 Product from Modular Covariance and an Orthogonal Rank-Eight Split**]
:::

Suppose a positive-definite rank-16 internal momentum lattice $\Gamma_{\mathrm{int}}$ splits orthogonally as a direct sum of two rank-eight lattices and its theta series $\Theta$ satisfies $\Theta(\tau+1)=\Theta(\tau)$ and $\Theta(-1/\tau)=(-\mathrm{i}\tau)^8\Theta(\tau)$. Then $\Gamma_{\mathrm{int}}$ is isometric to $E_8\oplus E_8$ and $\Theta=E_4^2$. Moreover, for the flat ten-dimensional light-cone vacuum trace with eight transverse noncompact bosons and the supersymmetric right GSO projection, the integrand

$$
(\operatorname{Im}\tau)^{-4}
\frac{E_4(\tau)^2}{\eta(\tau)^{24}}\,
\overline{\frac{\theta_3(\tau)^4-\theta_4(\tau)^4-\theta_2(\tau)^4}{2\eta(\tau)^{12}}}
$$

is modular invariant with respect to $\mathrm{d}^2\tau/(\operatorname{Im}\tau)^2$.

### 18.4.2.1 Commentary: Argument Outline {#18.4.2.1}

:::tip[**Structure of the Emergence of the E8 x E8 Lattice (Genus-One) Argument via Modular Evenness, Self-Duality, Orthogonal Rank-Eight Splitting, Eisenstein Identification, and Oscillator Cancellation**]
:::

The proof proceeds by exclusion, using modular translation, modular inversion, and an orthogonal rank-eight split to eliminate every non-even, non-unimodular, or glued rank-sixteen candidate before verifying full genus-one modular invariance through Eisenstein and oscillator factors.

```text
• 18.4.2 Theorem Emergence of the E8 x E8 Lattice (Genus-One)  [by exclusion]
│
├── 18.4.3 Lemma: Evenness from Modular T-Invariance
│   ├── 18.4.3.1 Proof: Evenness from Modular T-Invariance
│   ├── 18.4.3.2 Validation: Lean 4 and Mathlib
│   └── 18.4.3.3 Commentary: Integer Norms & Polarization
│
├── 18.4.4 Lemma: Self-Duality from Modular S-Invariance
│   ├── 18.4.4.1 Proof: Self-Duality from Modular S-Invariance
│   ├── 18.4.4.2 Validation: Lean 4 Core
│   ├── 18.4.4.3 Validation: Lean 4 and Mathlib
│   └── 18.4.4.4 Commentary: Rank-16 Even Unimodular Classification
│
├── 18.4.5 Lemma: Orthogonal Rank-Eight Lattice Splitting
│   ├── 18.4.5.1 Proof: Orthogonal Rank-Eight Lattice Splitting
│   ├── 18.4.5.2 Validation: Lean 4 and Mathlib
│   └── 18.4.5.3 Commentary: Exclusion of Lattice Glue Vectors
│
├── 18.4.6 Lemma: Eisenstein Identification
│   ├── 18.4.6.1 Proof: Eisenstein Identification
│   ├── 18.4.6.2 Validation: Lean 4 and Mathlib
│   └── 18.4.6.3 Commentary: Weight-4 Modularity & Jacobi Cosets
│
├── 18.4.7 Lemma: Left-Moving Oscillator T-Cancellation
│   ├── 18.4.7.1 Proof: Left-Moving Oscillator T-Cancellation
│   ├── 18.4.7.2 Validation: Lean 4 and Mathlib
│   └── 18.4.7.3 Commentary: Full SL(2, Z) Sector Balance
│
└── 18.4.8 Proof: Emergence of the E8 x E8 Lattice (Genus-One)
    ├── 18.4.8.1 Example: Two Lattices with 480 Roots
    └── 18.4.8.2 Validation: Lean 4 and Mathlib
```

---

### 18.4.3 Lemma: Evenness from Modular T-Invariance {#18.4.3}

:::info[**Evenness of Momentum Norms from Modular Translation**]
:::

Suppose a positive-definite lattice $\Gamma$ has a scalar unshifted theta function invariant under $\tau\mapsto\tau+1$ after the other chiral multipliers are accounted for. Then every squared norm of $\Gamma$ is an even integer and $\Gamma\subseteq\Gamma^*$.

### 18.4.3.1 Proof: Evenness from Modular T-Invariance {#18.4.3.1}

:::tip[**Evenness from Isolation of the First Nontrivial Shell Phase**]
:::

**I. Radial Shells**

The internal momenta range over the left lattice in **Chiral Fusion** <Ref id="18.4.1" label="§18.4.1" />. The left Virasoro level includes $P^2/2$ for each such momentum (**Heterotic Level Matching & GSO Projection** <Ref id="18.3.7" label="§18.3.7" />). Its contribution to the scalar trace with $q=e^{2\pi i\tau}$ is therefore $q^{P^2/2}=e^{\pi i\tau P^2}$.

Let $0=a_0<a_1<a_2<\cdots$ denote the distinct squared lengths and $m_j$ the multiplicity of shell $a_j$. Discreteness and positive definiteness make these multiplicities finite. For $y>0$ the lattice Gaussian is absolutely summable because in a lattice basis a positive definite quadratic form bounds a positive multiple of the squared Euclidean norm. Hence at $\tau=iy$ terms can be grouped by shells:

$$
0=\Theta_\Gamma(1+iy)-\Theta_\Gamma(iy)
=\sum_{j\ge0}m_j(e^{\pi i a_j}-1)e^{-\pi y a_j}.
$$

**II. Isolation by Gaussian Decay**

If a coefficient is nonzero, let $k$ be the first such index and multiply by $e^{\pi y a_k}$ and drop the zero terms below $k$:

$$
0=m_k(e^{\pi i a_k}-1)+\sum_{j>k}m_j(e^{\pi i a_j}-1)e^{-\pi y(a_j-a_k)}.
$$

For any fixed $y_0>0$ the terms in the remaining tail are dominated by $2m_j e^{-\pi y_0(a_j-a_k)}$, whose sum converges by the lattice Gaussian estimate. Hence $y\to\infty$ leaves $m_k(e^{\pi i a_k}-1)=0$, a contradiction.

**III. Polarization**

The shell coefficients vanish and $m_j>0$, so $e^{\pi ia_j}=1$, implying $a_j\in 2\mathbb Z$. For any $v,w\in\Gamma$, the three vectors $v,w,v+w$ are all in $\Gamma$. Their squared norms are even, and expansion of the third norm gives

$$
2\langle v,w\rangle=\|v+w\|^2-\|v\|^2-\|w\|^2\in 2\mathbb Z .
$$

Thus $\langle v,w\rangle\in\mathbb Z$ for every $w\in\Gamma$, which is the condition $v\in\Gamma^*$.

**IV. Evenness and Integral Pairing**

Each shell norm is an even integer, and polarization gives the integral embedding $\Gamma\subseteq\Gamma^*$.

Q.E.D.

### 18.4.3.2 Type-Theoretic Validation via Lean 4 and Mathlib {#18.4.3.2}

:::note[**Lean 4 Encoding of Evenness from Modular T-Invariance via Gaussian Shell Uniqueness and Polarization**]
:::

Type-theoretic certification of the exponential Dirichlet-series shell uniqueness, extraction of even squared norms from $T$-invariance, and integrality of inner products by polarization established in **Evenness from Modular T-Invariance** <Ref id="18.4.3" label="§18.4.3" /> proceeds via the following verification strategy:

1.  **Model:** Strictly increasing sequences of squared norms with positive shell multiplicities, complex exponential Dirichlet series on $y > 0$, and real inner-product subgroups.
2.  **Certified Claims:** Any absolutely convergent Gaussian shell series vanishing for all $y > 0$ has identically zero coefficients; $e^{i \pi a} = 1$ holds if and only if $a$ is an even integer; $T$-invariance of a positive-multiplicity theta series forces every shell norm to be even; and polarization of even squared norms forces every lattice inner product to be an integer.
3.  **Scope Boundary:** Shell uniqueness requires strict monotonicity of distinct norm shells and absolute summability at $y = 1$.

```lean
module
public import QBDMathlib.Ch18.Defs
public import Mathlib.Analysis.Normed.Group.Tannery
public import Mathlib.Analysis.InnerProductSpace.Basic
public import Mathlib.Analysis.Normed.Ring.InfiniteSum
public import Mathlib.Analysis.SpecialFunctions.Complex.Log
@[expose] public section

open Filter
open scoped Topology

namespace QBDMathlib.Ch18

theorem gaussian_decay (a : ℝ) (ha : 0 < a) :
    Tendsto (fun y : ℝ => Real.exp (-y*a)) atTop (𝓝 0) := by
  apply Real.tendsto_exp_atBot.comp
  apply tendsto_atBot.mpr
  intro b
  filter_upwards [eventually_ge_atTop (-b/a)] with y hy
  have hm := (div_le_iff₀ ha).1 hy
  linarith

/-- Scale by the first nonzero shell, using a summable majorant for the scaled tail. -/
theorem gaussian_shell_uniqueness (a : ℕ → ℝ) (c : ℕ → ℂ)
    (ha : StrictMono a) (habs : Summable (fun j => ‖c j‖ * Real.exp (-a j)))
    (hzero : ∀ y : ℝ, 0 < y →
      (∑' j, c j * (Real.exp (-y * a j) : ℂ)) = 0) :
    ∀ j, c j = 0 := by
  classical
  by_contra h
  push Not at h
  let k := Nat.find h
  have hk : c k ≠ 0 := Nat.find_spec h
  have hprev (j : ℕ) (hj : j < k) : c j = 0 := by
    by_contra hn
    exact (not_le_of_gt hj) (Nat.find_min' h hn)
  let f (y : ℝ) (j : ℕ) := c j * (Real.exp (-y * (a j - a k)) : ℂ)
  let g (j : ℕ) : ℂ := if j = k then c k else 0
  have hlim (j : ℕ) : Tendsto (f · j) atTop (𝓝 (g j)) := by
    rcases lt_trichotomy j k with hj | rfl | hj
    · simp [f, g, hprev j hj, hj.ne]
    · simp [f, g]
    · have hd : 0 < a j - a k := sub_pos.mpr (ha hj)
      have hz := Complex.continuous_ofReal.continuousAt.tendsto.comp (gaussian_decay _ hd)
      have ht := (tendsto_const_nhds (x := c j)).mul hz
      simpa [f, g, hj.ne', Function.comp_def] using ht
  have hb : ∀ᶠ y : ℝ in atTop, ∀ j, ‖f y j‖ ≤
      Real.exp (a k) * (‖c j‖ * Real.exp (-a j)) := by
    filter_upwards [eventually_ge_atTop (1 : ℝ)] with y hy j
    by_cases hj : j < k
    · simp [f, hprev j hj]
    · have hd : 0 ≤ a j - a k := sub_nonneg.mpr (ha.monotone (Nat.le_of_not_gt hj))
      dsimp only [f]
      rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (Real.exp_pos _)]
      rw [mul_left_comm, ← Real.exp_add]
      apply mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr _) (norm_nonneg _)
      nlinarith [mul_nonneg (sub_nonneg.mpr hy) hd]
  have hs := tendsto_tsum_of_dominated_convergence (habs.mul_left (Real.exp (a k))) hlim hb
  have hg : (∑' j, g j) = c k := by simp [g]
  rw [hg] at hs
  have hz : ∀ᶠ y : ℝ in atTop, (∑' j, f y j) = 0 := by
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with y hy
    have he (j : ℕ) : f y j =
        (Real.exp (y * a k) : ℂ) * (c j * (Real.exp (-y * a j) : ℂ)) := by
      unfold f
      rw [mul_left_comm, ← Complex.ofReal_mul, ← Real.exp_add]
      congr 3
      ring
    rw [tsum_congr he, tsum_mul_left, hzero y hy, mul_zero]
  have he : (fun _ : ℝ => (0 : ℂ)) =ᶠ[atTop] fun y => ∑' j, f y j :=
    Filter.EventuallyEq.symm hz
  exact hk (tendsto_nhds_unique hs (tendsto_const_nhds.congr' he))

theorem phase_one_iff_even (a : ℝ) :
    Complex.exp ((Real.pi : ℂ) * Complex.I * a) = 1 ↔ ∃ n : ℤ, a = 2 * n := by
  rw [Complex.exp_eq_one_iff]
  have hπ : (Real.pi : ℂ) * Complex.I ≠ 0 :=
    mul_ne_zero (by exact_mod_cast Real.pi_ne_zero) Complex.I_ne_zero
  constructor
  · rintro ⟨n, hn⟩
    refine ⟨n, ?_⟩
    have he : (a : ℂ) = 2 * n := mul_left_cancel₀ hπ (by
      calc
        _ = (n : ℂ) * (2 * Real.pi * Complex.I) := hn
        _ = _ := by ring)
    exact_mod_cast he
  · rintro ⟨n, rfl⟩
    exact ⟨n, by push_cast; ring⟩

theorem modularT_shell_even (a : ℕ → ℝ) (m : ℕ → ℕ)
    (ha : StrictMono a) (hm : ∀ j, 0 < m j)
    (habs : Summable (fun j => ‖(m j : ℂ) *
      (Complex.exp ((Real.pi : ℂ) * Complex.I * a j) - 1)‖ * Real.exp (-(Real.pi * a j))))
    (hT : ∀ y : ℝ, 0 < y →
      (∑' j, (m j : ℂ) * (Complex.exp ((Real.pi : ℂ) * Complex.I * a j) - 1) *
        (Real.exp (-y * (Real.pi * a j)) : ℂ)) = 0) :
    ∀ j, ∃ n : ℤ, a j = 2 * n := by
  intro j
  have hz := gaussian_shell_uniqueness (fun j => Real.pi * a j)
    (fun j => (m j : ℂ) * (Complex.exp ((Real.pi : ℂ) * Complex.I * a j) - 1))
    (fun i j h => mul_lt_mul_of_pos_left (ha h) Real.pi_pos) habs hT j
  have hm' : (m j : ℂ) ≠ 0 := by exact_mod_cast (hm j).ne'
  exact (phase_one_iff_even _).mp (sub_eq_zero.mp ((mul_eq_zero.mp hz).resolve_left hm'))

def integralPairing (x : ℝ) : Prop := ∃ n : ℤ, x = n

theorem polarization_integral {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    (L : AddSubgroup V) (he : ∀ x ∈ L, ∃ n : ℤ, ‖x‖^2 = 2*n)
    (v w : V) (hv : v ∈ L) (hw : w ∈ L) : integralPairing (inner ℝ v w) := by
  obtain ⟨p, hp⟩ := he v hv
  obtain ⟨q, hq⟩ := he w hw
  obtain ⟨r, hr⟩ := he (v+w) (L.add_mem hv hw)
  refine ⟨r-p-q, ?_⟩
  push_cast
  linarith only [norm_add_sq_real v w, hp, hq, hr]

end QBDMathlib.Ch18
```

**Verification Summary:**

The Lean 4 kernel with Mathlib certifies Gaussian shell uniqueness, proves that modular $T$-invariance enforces even squared norms across all lattice shells, and derives integral inner products by polarization. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Evenness from Modular T-Invariance** <Ref id="18.4.3" label="§18.4.3" />.

### 18.4.3.3 Commentary: Integer Norms & Polarization {#18.4.3.3}

:::info[**Enforcement of Lattice Evenness via Translation of the Theta Series**]
:::

Modular translation attaches a phase to each fixed-norm shell of the same one-loop theta series. Every vector on a shell has the same phase and the multiplicity is positive. At large imaginary modulus the first shell with a nontrivial phase would dominate the difference between the translated sum and the original. The symmetry consequently constrains every norm in the momentum lattice, including excited shells beyond the norm-two roots.

Once the norms are even, polarization converts the condition on individual vectors into an integral pairing between pairs of momenta. The lattice then embeds in its dual, although the embedding may have index greater than one. Modular translation constrains the phases of the momentum shells. Inversion tests the covolume of the same chiral sum and fixes the remaining index, which identifies the relation between the lattice and its dual.

---

### 18.4.4 Lemma: Self-Duality from Modular S-Invariance {#18.4.4}

:::info[**Lattice Self-Duality by Poisson Summation**]
:::

Suppose $\Gamma$ is a positive-definite integral lattice of rank $r$ whose theta function satisfies $\Theta_\Gamma(-1/\tau)=(-\mathrm{i}\tau)^{r/2}\Theta_\Gamma(\tau)$. Then $\Gamma$ is self-dual, and if it is even and of rank $16$ it is isometric to $E_8\oplus E_8$ or $D_{16}^+$.

### 18.4.4.1 Proof: Self-Duality from Modular S-Invariance {#18.4.4.1}

:::tip[**Dual Index and Lattice Types via Gaussian Poisson Summation and Root Counts**]
:::

**I. Fourier Transform and Covolume**

The internal momenta form the lattice in **Chiral Fusion** <Ref id="18.4.1" label="§18.4.1" />. Polarization of the even norms gives an integral pairing by **Evenness from Modular T-Invariance** <Ref id="18.4.3" label="§18.4.3" />. Poisson summation uses the full-rank positive-definite pairing on the real span.

For $\tau=iy$ with $y>0$, the one-dimensional transform is $F_y(\xi)=\int_{\mathbb R}e^{-\pi x^2/y}e^{-2\pi\mathrm{i}x\xi}\,\mathrm{d}x$. Differentiation in $\xi$ is dominated by $2\pi |x|e^{-\pi x^2/y}$. Replacing $xe^{-\pi x^2/y}$ by $-(y/2\pi)\partial_x e^{-\pi x^2/y}$ and integrating by parts gives

$$
F_y'(\xi)
=\mathrm{i}y\int_{\mathbb R}(\partial_x e^{-\pi x^2/y})e^{-2\pi\mathrm{i}x\xi}\,\mathrm{d}x
=-2\pi y\xi F_y(\xi).
$$

The boundary term vanishes by Gaussian decay. Scaling $x=\sqrt y\,t$ gives $F_y(0)=\sqrt y$, since the square of the positive integral $\int_{\mathbb R}e^{-\pi t^2}\,\mathrm{d}t$ is $2\pi\int_0^\infty s e^{-\pi s^2}\,\mathrm{d}s=1$. The differential equation then gives $F_y(\xi)=\sqrt y\,e^{-\pi y\xi^2}$. Multiplication over the $r$ independent coordinates gives $y^{r/2}e^{-\pi y|\xi|^2}$. The lattice Poisson formula applies to this Schwartz function on the full-rank lattice, with prefactor $(\operatorname{covol}\Gamma)^{-1}$. Summation over $\Gamma^*$ and comparison with the prescribed inversion law give

$$
\Theta_\Gamma(i/y)
=\frac{y^{r/2}}{\operatorname{covol}\Gamma}\sum_{\xi\in\Gamma^*}e^{-\pi y|\xi|^2}
=\frac{y^{r/2}}{\operatorname{covol}\Gamma}\Theta_{\Gamma^*}(iy)
=y^{r/2}\Theta_\Gamma(iy).
$$

The power $y^{r/2}$ is positive and cancels. For a lattice basis matrix $B$ let $b>0$ be its least singular value. For $y\ge1$,

$$
\sum_{m\in\mathbb Z^r}e^{-\pi y|Bm|^2}
\le \left(1+2\sum_{k=1}^\infty e^{-\pi b^2 k^2}\right)^r<\infty,
$$

since $k^2\ge k$ bounds the positive tail by a geometric series. The same estimate holds for the dual basis. The $m=0$ contribution is one, and each nonzero term tends to zero under the summable bound. Taking the limit of $\Theta_{\Gamma^*}(iy)/\operatorname{covol}\Gamma=\Theta_\Gamma(iy)$ therefore gives $1/\operatorname{covol}\Gamma=1$.

**II. Dual Index**

Let $B$ denote a lattice basis matrix, so $\Gamma=B\mathbb Z^r$. A vector belongs to the dual exactly when $B^\top v$ has integer components. Thus $\operatorname{covol}\Gamma=|\det B|$ and $\operatorname{covol}\Gamma^*=|\det(B^\top)^{-1}|=|\det B|^{-1}$. Integrality gives the full-rank inclusion $\Gamma\subseteq\Gamma^*$. A fundamental cell of the former comprises one fundamental cell of the latter for each coset, so

$$
[\Gamma^*:\Gamma]=\frac{\operatorname{covol}\Gamma}{\operatorname{covol}\Gamma^*}=|\det B|^2=1 .
$$

Hence the two lattices coincide.

**III. Rank-Sixteen Root Count**

For an even unimodular lattice of rank sixteen, $\langle v,v\rangle/2\in\mathbb Z$ gives invariance under $\tau\mapsto\tau+1$. The Gaussian bound on $\operatorname{Im}\tau\ge y_0>0$ gives uniform convergence there, so the theta function is holomorphic in the upper half-plane. Its nonnegative integral exponents give holomorphy at the cusp and constant term one. Under inversion the assumed factor $(-\mathrm{i}\tau)^8$ equals $\tau^8$. These two transformations generate the full modular group, giving weight eight. The valence formula bounds the cusp order of a nonzero holomorphic modular form of weight $k$ by $k/12$, since the other orders are nonnegative <Cite id="A.165" label="(Serre, 1973)" />. The difference $\Theta_\Gamma-E_4^2$ has weight eight and vanishing constant term. If nonzero it would have cusp order at least one, in conflict with $8/12<1$. Thus $\Theta_\Gamma=E_4^2$. The expansion $E_4=1+240\sum_{n\ge1}(\sum_{d\mid n}d^3)q^n$ gives coefficient $240\cdot1^3$ at $q=e^{2\pi\mathrm{i}\tau}$, and hence

$$
\Theta_\Gamma=(1+240q+O(q^2))^2=1+2(240)q+O(q^2)=1+480q+O(q^2).
$$

The $q$ term of the theta series counts vectors with $|v|^2/2=1$. Their reflections preserve the lattice, since $s_v(w)=w-\langle v,w\rangle v$ for a norm-two vector $v$. They form a simply laced crystallographic root system in their span. The ADE classification applies, since all roots have the same norm and the root angles give the simply laced Cartan integers.

A component $A_n$ has $n(n+1)$ directed coordinate differences on $n+1$ axes. A component $D_n$ has $4\binom n2=2n(n-1)$ roots.

**IV. Even Unimodular Overlattices**

For the exceptional types the respective counts are $72,126,240$: in $E_8$ they come from $4\binom82=112$ integer roots and $2^7=128$ half-integer sign choices; for $E_7$ orthogonal to $e_1-e_2$, there are two integer roots on the first pair, $4\binom62=60$ on the rest, and $64$ half roots with the first two signs equal; for $E_6$ orthogonal to the first-three coordinate differences, the counts are $4\binom52=40$ and $32$ half roots with the first three signs equal. The count, divided by the component rank, gives the following list:

| Component | Roots | Roots per rank |
| --- | ---: | ---: |
| $A_n$ | $n(n+1)$ | $n+1$ |
| $D_n$ | $2n(n-1)$ | $2(n-1)$ |
| $E_6$ | 72 | 12 |
| $E_7$ | 126 | 18 |
| $E_8$ | 240 | 30 |

For each component $i$ of rank $r_i$ the ratio is at most 30, because $r_i\le16$. Only $D_{16}$ and $E_8$ can attain 30. Thus the chain

$$
480=\sum_i|\Phi_i|\le30\sum_i r_i\le30\cdot16=480
$$

forces full rank and equality in every component. One $D_{16}$ uses the full rank. If there is no such component, equality forces exactly two $E_8$ factors.

For the exceptional product the root lattice already has covolume one. Indeed $D_8$ has index two in $\mathbb Z^8$ by parity and adjoining the half vector adds precisely its second coset, yielding $E_8$ of covolume one. For $D_{16}$, the dual quotient has four cosets represented by $0,e_1,h,h-e_1$, where $h=(1/2,\ldots,1/2)$. To see the list, pairing with $e_i\pm e_j$ forces all coordinates of a dual vector to be simultaneously integral or half-integral, and the parity of the integer part gives two classes of each. A unimodular overlattice of $D_{16}$ must add one index-two coset. The $e_1$ coset contains an odd-norm vector and is excluded. For $x\in D_{16}$, $2\langle h,x\rangle=\sum_i x_i$ is even, and $|h|^2=16/4=4$. Therefore $|h+x|^2=4+\sum_i x_i+|x|^2$ is even across the half coset. Also $2h\in D_{16}$, so the union is an index-two lattice. Its covolume is $2/2=1$. Reversing the first coordinate preserves $D_{16}$ and sends $h$ to $h-e_1$. This proves both admissible choices yield $D_{16}^{+}$ up to isometry.

**V. Unit Dual Index**

Inversion covariance and integrality force $\Gamma=\Gamma^*$. In the even rank-sixteen case the resulting possibilities are $D_{16}^+$ and $E_8\oplus E_8$.

Q.E.D.

### 18.4.4.2 Type-Theoretic Validation via Lean 4 Core {#18.4.4.2}

:::note[**Lean 4 Encoding of ADE Root-Ratio Core via Simply-Laced Root Counts and Rank-16/Rank-8 Classifications**]
:::

Type-theoretic certification of the exact root-to-rank upper bounds for simply-laced ADE root systems and exhaustive classification of $480$-root rank-$16$ and $240$-root rank-$8$ sums established in **Self-Duality from Modular S-Invariance** <Ref id="18.4.4" label="§18.4.4" /> proceeds via the following verification strategy:

1.  **Model:** Inductive ADE root-system components ($A_n, D_n, E_6, E_7, E_8$) with exact rank and root-count formulas summed over finite lists.
2.  **Certified Claims:** Every ADE component of rank at most $16$ satisfies $\mathrm{roots} \le 30 \cdot \mathrm{rank}$ with equality exclusively for $D_{16}$ or $E_8$; every rank-$\le 16$ list with $480$ roots is either $[D_{16}]$ or $[E_8, E_8]$; and every rank-$\le 8$ list with $240$ roots is uniquely $[E_8]$.
3.  **Scope Boundary:** This Core module certifies the discrete ADE root-count classification constructively; Poisson covolume extraction and Gram-matrix self-duality are certified in the companion Mathlib module.

```lean
module
public import Init
@[expose] public section

namespace QBD.Ch18

/-- In the two infinite families, the parameter counts ranks above 1 and 4. -/
inductive ADEComponent
  | A (extra : Nat)
  | D (extra : Nat)
  | E6 | E7 | E8
  deriving DecidableEq

namespace ADEComponent

def rank : ADEComponent → Nat
  | .A n => n + 1
  | .D n => n + 4
  | .E6 => 6
  | .E7 => 7
  | .E8 => 8

def roots (c : ADEComponent) : Nat :=
  match c with
  | .A _ => (c.rank + 1) * c.rank
  | .D _ => (2 * (c.rank - 1)) * c.rank
  | .E6 => 72
  | .E7 => 126
  | .E8 => 240

def D16 : ADEComponent := .D 12

theorem positive_rank (c : ADEComponent) : 0 < c.rank := by
  cases c <;> simp [rank] <;> omega

theorem root_count_A (n : Nat) :
    (.A n : ADEComponent).roots = (n+1)*(n+2) :=
  Nat.mul_comm _ _

theorem root_count_D (n : Nat) :
    (.D n : ADEComponent).roots = 2*(n+4)*(n+3) := by
  change (2*(n+3))*(n+4) = (2*(n+4))*(n+3)
  rw [Nat.mul_assoc, Nat.mul_assoc, Nat.mul_comm (n+3) (n+4)]

theorem rank16_bound (c : ADEComponent) (hr : c.rank ≤ 16) :
    c.roots ≤ 30*c.rank ∧ (c.roots = 30*c.rank ↔ c = D16 ∨ c = .E8) := by
  cases c with
  | A n =>
    have h : n + 1 ≤ 16 := hr
    have hlt : (n+2)*(n+1) < 30*(n+1) :=
      Nat.mul_lt_mul_of_pos_right (by omega) (by omega)
    exact ⟨Nat.le_of_lt hlt, by simp [roots, rank, D16, Nat.ne_of_lt hlt]⟩
  | D n =>
    have h : n + 4 ≤ 16 := hr
    have hle : 2*(n+3) ≤ 30 := by omega
    change (2*(n+3))*(n+4) ≤ 30*(n+4) ∧
      ((2*(n+3))*(n+4) = 30*(n+4) ↔ ADEComponent.D n = D16 ∨ ADEComponent.D n = .E8)
    refine ⟨Nat.mul_le_mul_right _ hle, ?_⟩
    rw [Nat.mul_right_cancel_iff (by omega : 0 < n+4)]
    simp only [D16, ADEComponent.D.injEq, reduceCtorEq, or_false]
    omega
  | E6 => decide
  | E7 => decide
  | E8 => decide

theorem rank8_bound (c : ADEComponent) (hr : c.rank ≤ 8) (hne : c ≠ .E8) :
    c.roots ≤ 18*c.rank := by
  cases c with
  | A n =>
    have h : n+1 ≤ 8 := hr
    exact Nat.mul_le_mul_right (n+1) (by omega : n+2 ≤ 18)
  | D n =>
    have h : n+4 ≤ 8 := hr
    exact Nat.mul_le_mul_right (n+4) (by omega : 2*(n+3) ≤ 18)
  | E6 => decide
  | E7 => decide
  | E8 => exact False.elim (hne rfl)

def totalRank (cs : List ADEComponent) : Nat := (cs.map rank).sum
def totalRoots (cs : List ADEComponent) : Nat := (cs.map roots).sum

theorem rank16_sum_bound (cs : List ADEComponent) (hr : totalRank cs ≤ 16) :
    totalRoots cs ≤ 30 * totalRank cs ∧
    (totalRoots cs = 30 * totalRank cs → ∀ c ∈ cs, c = D16 ∨ c = .E8) := by
  induction cs with
  | nil => simp [totalRank, totalRoots]
  | cons c cs ih =>
    change c.rank + totalRank cs ≤ 16 at hr
    have hc := rank16_bound c (by omega)
    have hs := ih (by omega)
    change c.roots + totalRoots cs ≤ 30 * (c.rank + totalRank cs) ∧
      (c.roots + totalRoots cs = 30 * (c.rank + totalRank cs) →
        ∀ x ∈ c :: cs, x = D16 ∨ x = .E8)
    refine ⟨by omega, fun he x hx => ?_⟩
    rcases List.mem_cons.mp hx with rfl | hx
    · exact hc.2.mp (by omega)
    · exact hs.2 (by omega) x hx

theorem eq_nil_of_totalRank_zero (cs : List ADEComponent) (h : totalRank cs = 0) :
    cs = [] := by
  cases cs with
  | nil => rfl
  | cons c cs =>
    change c.rank + totalRank cs = 0 at h
    have := positive_rank c
    omega

theorem rank16_classification (cs : List ADEComponent) (hr : totalRank cs ≤ 16)
    (ht : totalRoots cs = 480) : cs = [D16] ∨ cs = [.E8, .E8] := by
  obtain ⟨hb, he⟩ := rank16_sum_bound cs hr
  have hr' : totalRank cs = 16 := by omega
  have hmember := he (by omega)
  cases cs with
  | nil => contradiction
  | cons c rest =>
    rcases hmember c (by simp) with rfl | rfl
    · change 16 + totalRank rest = 16 at hr'
      rw [eq_nil_of_totalRank_zero rest (by omega)]
      exact Or.inl rfl
    · change 8 + totalRank rest = 16 at hr'
      cases rest with
      | nil => contradiction
      | cons d tail =>
        rcases hmember d (by simp) with rfl | rfl
        · change 8 + (16 + totalRank tail) = 16 at hr'
          omega
        · change 8 + (8 + totalRank tail) = 16 at hr'
          rw [eq_nil_of_totalRank_zero tail (by omega)]
          exact Or.inr rfl

theorem rank8_sum_bound (cs : List ADEComponent) (hr : totalRank cs ≤ 8)
    (hne : .E8 ∉ cs) : totalRoots cs ≤ 18 * totalRank cs := by
  induction cs with
  | nil => decide
  | cons c cs ih =>
    change c.rank + totalRank cs ≤ 8 at hr
    have hc := rank8_bound c (by omega) (fun h => hne (h ▸ List.mem_cons_self))
    have hs := ih (by omega) (fun h => hne (List.mem_cons_of_mem _ h))
    change c.roots + totalRoots cs ≤ 18 * (c.rank + totalRank cs)
    omega

theorem rank_le_totalRank (cs : List ADEComponent) (x : ADEComponent) (hx : x ∈ cs) :
    x.rank ≤ totalRank cs := by
  induction cs with
  | nil => contradiction
  | cons c cs ih =>
    change x.rank ≤ c.rank + totalRank cs
    rcases List.mem_cons.mp hx with rfl | hm
    · omega
    · have := ih hm
      omega

theorem rank8_classification (cs : List ADEComponent) (hr : totalRank cs ≤ 8)
    (ht : totalRoots cs = 240) : cs = [.E8] := by
  induction cs with
  | nil => contradiction
  | cons c cs ih =>
    change c.rank + totalRank cs ≤ 8 at hr
    change c.roots + totalRoots cs = 240 at ht
    by_cases h : c = .E8
    · subst c
      change 8 + totalRank cs ≤ 8 at hr
      rw [eq_nil_of_totalRank_zero cs (by omega)]
    · by_cases hm : .E8 ∈ cs
      · have hd : 8 ≤ totalRank cs := rank_le_totalRank cs .E8 hm
        have := positive_rank c
        omega
      · have hb := rank8_sum_bound (c :: cs) hr (by
          intro hE
          rcases List.mem_cons.mp hE with hE | hE
          · exact h hE.symm
          · exact hm hE)
        change c.roots + totalRoots cs ≤ 18 * (c.rank + totalRank cs) at hb
        omega

end ADEComponent

end QBD.Ch18
```

**Verification Summary:**

The Lean 4 Core kernel proves constructively that $480$ roots in rank at most $16$ classify uniquely to $D_{16}$ or $E_8 \oplus E_8$, and that $240$ roots in rank at most $8$ classify uniquely to $E_8$. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Self-Duality from Modular S-Invariance** <Ref id="18.4.4" label="§18.4.4" />.

### 18.4.4.3 Type-Theoretic Validation via Lean 4 and Mathlib {#18.4.4.3}

:::note[**Lean 4 Encoding of Self-Duality from Modular S-Invariance via Poisson Covolume Extraction and Unit Gram Determinant**]
:::

Type-theoretic certification of the asymptotic theta-function limit $\theta(i y) \to 1$, Poisson extraction of unit covolume, Gram-determinant lattice index identity, and rank-$16$ root-system classification established in **Self-Duality from Modular S-Invariance** <Ref id="18.4.4" label="§18.4.4" /> proceeds via the following verification strategy:

1.  **Model:** Summable Gaussian theta series, positive covolume scaling under modular inversion, integer Gram matrices of lattice inclusions $L \le L^*$, and rank-$16$ ADE root-system lists.
2.  **Certified Claims:** Any positive-shell Gaussian theta series converges to $1$ as $y \to \infty$; modular $S$-invariance with Poisson scaling forces $\mathrm{covol}(L) = 1$; $\det(B^T B) = |\det B|^2$ and unit Gram determinant $|\det G| = 1$ force $L = L^*$; and rank-$\le 16$ root systems with $480$ roots are uniquely $D_{16}$ or $E_8 \oplus E_8$.
3.  **Scope Boundary:** Unit covolume is extracted from the Poisson-resummed modular $S$-transformation identity as $y \to \infty$.

```lean
module
public import QBDMathlib.Ch18.L18_4_3_EvennessModularT
public import Mathlib.LinearAlgebra.FreeModule.Finite.CardQuotient
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
@[expose] public section

open Filter Matrix Module
open scoped Topology

namespace QBDMathlib.Ch18

theorem gaussian_theta_limit {ι : Type*} (a : ι → ℝ) (origin : ι)
    (h0 : a origin = 0) (hp : ∀ i ≠ origin, 0 < a i)
    (hs : Summable (fun i => Real.exp (-a i))) :
    Tendsto (fun y : ℝ => ∑' i, Real.exp (-y * a i)) atTop (𝓝 1) := by
  classical
  have hpos (i : ι) : 0 ≤ a i := by
    by_cases h : i = origin
    · simp [h, h0]
    · exact (hp i h).le
  have hpoint (i : ι) :
      Tendsto (fun y : ℝ => Real.exp (-y * a i)) atTop (𝓝 (if i = origin then 1 else 0)) := by
    by_cases h : i = origin
    · simp [h, h0]
    · simpa [h] using gaussian_decay (a i) (hp i h)
  have hb : ∀ᶠ y : ℝ in atTop, ∀ i, ‖Real.exp (-y * a i)‖ ≤ Real.exp (-a i) := by
    filter_upwards [eventually_ge_atTop (1 : ℝ)] with y hy i
    rw [Real.norm_eq_abs, abs_of_pos (Real.exp_pos _), Real.exp_le_exp]
    nlinarith [mul_nonneg (sub_nonneg.mpr hy) (hpos i)]
  have h := tendsto_tsum_of_dominated_convergence hs hpoint hb
  simpa using h

theorem poisson_covolume_one (covol : ℝ) (_hcov : 0 < covol) (theta dual : ℝ → ℝ)
    (ht : Tendsto theta atTop (𝓝 1)) (hd : Tendsto dual atTop (𝓝 1))
    (hPoisson : ∀ y : ℝ, 0 < y → y^8 / covol * dual y = y^8 * theta y) :
    covol = 1 := by
  have he : ∀ᶠ y in atTop, covol⁻¹ * dual y = theta y := by
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with y hy
    apply mul_left_cancel₀ (show y^8 ≠ 0 by positivity)
    calc
      _ = y^8 / covol * dual y := by ring
      _ = _ := hPoisson y hy
  have hz : covol⁻¹ = 1 := by
    have hh := (tendsto_const_nhds (x := covol⁻¹)).mul hd
    exact tendsto_nhds_unique (by simpa using hh) (ht.congr' (Filter.EventuallyEq.symm he))
  simpa using congrArg Inv.inv hz

theorem gram_determinant {ι : Type*} [Fintype ι] [DecidableEq ι] (B : Matrix ι ι ℝ) :
    (B.transpose * B).det = |B.det|^2 := by
  rw [Matrix.det_mul, Matrix.det_transpose, sq_abs, pow_two]

/-- In dual-basis coordinates the inclusion of the original lattice is the Gram matrix. -/
theorem lattice_index_from_gram {V ι : Type*} [AddCommGroup V]
    [Fintype ι] [DecidableEq ι] (L dual : AddSubgroup V) (hle : L ≤ dual)
    (b : Basis ι ℤ L.toIntSubmodule) (bDual : Basis ι ℤ dual.toIntSubmodule)
    (G : Matrix ι ι ℤ)
    (hG : ∀ i j, bDual.repr ⟨b j, hle (b j).property⟩ i = G i j) :
    L.relIndex dual = G.det.natAbs := by
  rw [AddSubgroup.relIndex_eq_natAbs_det L dual hle b bDual]
  congr 1
  rw [Basis.det_apply]
  congr 1
  ext i j
  exact hG i j

theorem lattice_eq_dual_of_unit_gram {V ι : Type*} [AddCommGroup V]
    [Fintype ι] [DecidableEq ι] (L dual : AddSubgroup V) (hle : L ≤ dual)
    (b : Basis ι ℤ L.toIntSubmodule) (bDual : Basis ι ℤ dual.toIntSubmodule)
    (G : Matrix ι ι ℤ)
    (hG : ∀ i j, bDual.repr ⟨b j, hle (b j).property⟩ i = G i j)
    (hdet : G.det.natAbs = 1) : L = dual := by
  have h := lattice_index_from_gram L dual hle b bDual G hG
  rw [hdet] at h
  exact le_antisymm hle (AddSubgroup.relIndex_eq_one.mp h)

theorem rank16_root_system (cs : List QBD.Ch18.ADEComponent)
    (hr : QBD.Ch18.ADEComponent.totalRank cs ≤ 16)
    (hc : QBD.Ch18.ADEComponent.totalRoots cs = 480) :
    cs = [QBD.Ch18.ADEComponent.D16] ∨ cs = [.E8, .E8] :=
  QBD.Ch18.ADEComponent.rank16_classification cs hr hc

end QBDMathlib.Ch18
```

**Verification Summary:**

The Lean 4 kernel with Mathlib certifies asymptotic theta-limit extraction of unit covolume, proves $L = L^*$ from $|\det G| = 1$, and links to the rank-$16$ root-system classification. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Self-Duality from Modular S-Invariance** <Ref id="18.4.4" label="§18.4.4" />.

### 18.4.4.4 Commentary: Rank-16 Even Unimodular Classification {#18.4.4.4}

:::info[**Residual Lattice Ambiguity in the Genus-One Theta Series**]
:::

Modular inversion exchanges the lattice and its dual through Poisson summation. Comparing the constant term at large imaginary modulus isolates the covolume. At covolume one the earlier integral inclusion of the lattice in its dual has index one. This step uses the full lattice, including its zero vector and every nonzero shell.

At rank sixteen the theta series has 480 norm-two vectors for both even unimodular choices. The exceptional product organizes them into two mutually orthogonal rank-eight components. The orthogonal case has a single rank-sixteen root system and requires a spinor coset to obtain a unimodular lattice while preserving evenness. The unrefined theta series discards the pairings that would distinguish these arrangements. A product selection therefore needs additional information about an integral split or about the internal charges.

---

### 18.4.5 Lemma: Orthogonal Rank-Eight Lattice Splitting {#18.4.5}

:::info[**Uniqueness of the Exceptional Product from an Orthogonal Integral Split**]
:::

Suppose an even self-dual positive-definite rank-16 lattice splits orthogonally as two rank-eight lattices. Then it is $E_8\oplus E_8$ up to isometry.

### 18.4.5.1 Proof: Orthogonal Rank-Eight Lattice Splitting {#18.4.5.1}

:::tip[**Recognition of Exceptional Factors through Componentwise Duality and Root Classification**]
:::

**I. Componentwise Duality**

Let $\Gamma=\Gamma_1\oplus\Gamma_2$ denote the stipulated orthogonal sum of rank-eight integral lattices, and let $W_i=\mathbb R\Gamma_i$. The ambient evenness is the condition supplied by **Evenness from Modular T-Invariance** <Ref id="18.4.3" label="§18.4.3" /> in the modular setting. Ambient self-duality is the condition supplied by **Self-Duality from Modular S-Invariance** <Ref id="18.4.4" label="§18.4.4" />. For $v_i\in W_i$ and $u_i\in\Gamma_i$, orthogonality gives

$$
\langle v_1+v_2,u_1+u_2\rangle=\langle v_1,u_1\rangle+\langle v_2,u_2\rangle .
$$

If $v_1+v_2\in\Gamma^*$, taking $u_2=0$ and $u_1=0$ in turn shows $v_i\in\Gamma_i^*$ for both $i$. Conversely $v_i\in\Gamma_i^*$ makes both terms integers for every pair $(u_1,u_2)$, placing the sum in $\Gamma^*$. Projecting $\Gamma=\Gamma^*$ along the orthogonal factors therefore yields

$$
\Gamma^*=\Gamma_1^*\oplus\Gamma_2^*,\qquad
\Gamma_i=\operatorname{pr}_i\Gamma=\operatorname{pr}_i\Gamma^*=\Gamma_i^*.
$$

Every $u_i\in\Gamma_i$ lies in $\Gamma$ via the inclusion, so evenness gives $\langle u_i,u_i\rangle\in2\mathbb Z$.

**II. Norm-Two Roots in Each Factor**

Poisson summation and evenness give a holomorphic theta series of weight $8/2=4$ with constant term one. The difference from the normalized $E_4$ would be a cusp form of weight four, and the valence bound gives cusp order at most $4/12<1$ for a nonzero form <Cite id="A.165" label="(Serre, 1973)" />. Thus

$$
\Theta_{\Gamma_i}=E_4=1+240q+O(q^2),\qquad
\#\{\alpha\in\Gamma_i:\|\alpha\|^2=2\}=240 .
$$

The norm-two vectors are stable under the reflection $s_\alpha(v)=v-\langle v,\alpha\rangle\alpha$ by integrality. For distinct nonopposite roots, Cauchy-Schwarz gives $|\langle v,\alpha\rangle|<2$; integrality leaves only $0,\pm1$. This yields a simply laced crystallographic root system in its span.

| Component of rank at most eight | Number of roots | Roots per rank |
| --- | ---: | ---: |
| $A_j$ | $j(j+1)$ | $j+1\le 9$ |
| $D_j$ | $2j(j-1)$ | $2(j-1)\le14$ |
| $E_6$ | $72$ | $12$ |
| $E_7$ | $126$ | $18$ |
| $E_8$ | $240$ | $30$ |

The component counts follow from the root enumeration in **Self-Duality from Modular S-Invariance** <Ref id="18.4.4" label="§18.4.4" />. In the absence of an $E_8$ component, the sum over component ranks is at most eight and the number of roots is at most $18\cdot 8=144<240$. An $E_8$ component therefore occurs and exhausts the rank and all 240 roots.

**III. No Proper Enlargement**

In the coordinate realization, $D_8=\{x\in\mathbb Z^8:\sum_i x_i\equiv0\pmod2\}$. The coordinate-sum homomorphism onto $\mathbb Z/2\mathbb Z$ has this kernel, and the half-vector $h=(1/2,\ldots,1/2)$ satisfies $h\notin D_8$ and $2h\in D_8$. The $E_8$ root lattice is $D_8\cup(D_8+h)$ by the integer and half-integer root enumeration. Consequently

$$
[\mathbb Z^8:D_8]=2,\quad [E_8:D_8]=2,\quad
\operatorname{covol}E_8=\frac{2\,\operatorname{covol}\mathbb Z^8}{2}=1 .
$$

The root lattice embeds with full rank in the unimodular summand, so $[\Gamma_i:E_8]=\operatorname{covol}E_8/\operatorname{covol}\Gamma_i=1$.

**IV. Identification of the Summands**

Each summand is its full $E_8$ root lattice. The assumed integral orthogonal decomposition therefore identifies the ambient lattice with $E_8\oplus E_8$.

Q.E.D.

### 18.4.5.2 Type-Theoretic Validation via Lean 4 and Mathlib {#18.4.5.2}

:::note[**Lean 4 Encoding of Orthogonal Rank-Eight Lattice Splitting via Unimodular Factor Splitting and Exhaustive E8 Root Enumeration**]
:::

Type-theoretic certification of the inheritance of evenness and self-duality on orthogonal factors, exclusion of integral enlargements, explicit $E_8$ Gram determinant $1$, and exhaustive $240$-root enumeration established in **Orthogonal Rank-Eight Lattice Splitting** <Ref id="18.4.5" label="§18.4.5" /> proceeds via the following verification strategy:

1.  **Model:** Orthogonal product pairings on $V \times W$, explicit doubled $E_8$ basis and integer Gram matrix with verified determinant $1$, and explicit lists of $112$ integer and $128$ half-integer $E_8$ roots.
2.  **Certified Claims:** An orthogonal product lattice is even and self-dual if and only if each factor is even and self-dual; a self-dual sublattice admits no proper integral enlargement (ruling out glue vectors); the explicit $E_8$ Gram matrix has diagonal $2$ and determinant $1$; its norm-$2$ vectors are exhaustively the $112 + 128 = 240$ listed roots; and rank-$8$ root systems of size $240$ classify uniquely to $E_8$.
3.  **Scope Boundary:** Exhaustive root enumeration is certified constructively over the doubled integer lattice representation of $E_8$.

```lean
module
public import QBDMathlib.Ch18.L18_4_4_SelfDualityModularS
@[expose] public section

open Matrix
open scoped BigOperators

namespace QBDMathlib.Ch18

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

theorem rank8_root_system (cs : List QBD.Ch18.ADEComponent)
    (hr : QBD.Ch18.ADEComponent.totalRank cs ≤ 8)
    (hc : QBD.Ch18.ADEComponent.totalRoots cs = 240) : cs = [.E8] :=
  QBD.Ch18.ADEComponent.rank8_classification cs hr hc

end QBDMathlib.Ch18
```

**Verification Summary:**

The Lean 4 kernel with Mathlib certifies orthogonal-factor self-duality, rules out integral glue enlargements, verifies $\det G_{E_8} = 1$, and exhaustively enumerates all $240$ roots of $E_8$. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Orthogonal Rank-Eight Lattice Splitting** <Ref id="18.4.5" label="§18.4.5" />.

### 18.4.5.3 Commentary: Exclusion of Lattice Glue Vectors {#18.4.5.3}

:::info[**Selection of Independent Exceptional Charge Sectors from an Integral Orthogonal Split**]
:::

An orthogonal decomposition of the ambient Euclidean space allows independent coordinates in its two subspaces. An orthogonal decomposition of the lattice is stronger, since each lattice vector must be the sum of vectors in the two integral sublattices. If a vector has components that are only individually in the duals, their combination can define an overlattice through a glue class.

The integral split allows each duality test to be made against one factor at a time. Ambient self-duality then forces each factor to be self-dual, as well as even by inheritance, so the rank-eight classification applies separately. Cross-factor gluing would obstruct that inference even with an orthogonal splitting of the real space. The product conclusion thus rests on independent availability of the integral charges, the extra physical input that distinguishes it from the other modular possibility.

---

### 18.4.6 Lemma: Eisenstein Identification {#18.4.6}

:::info[**Exceptional Theta Series as the Normalized Weight-Four Eisenstein Series**]
:::

Let $E_8$ be the even self-dual rank-eight lattice. Then $\Theta_{E_8}(\tau)=E_4(\tau)=\tfrac12(\theta_2^8+\theta_3^8+\theta_4^8)$.

### 18.4.6.1 Proof: Eisenstein Identification {#18.4.6.1}

:::tip[**Derivation via Poisson Summation Formula and Modular Forms Space Dimension**]
:::

**I. Parity Filter for the Integer Coset**

The summand identified in **Orthogonal Rank-Eight Lattice Splitting** <Ref id="18.4.5" label="§18.4.5" /> has an integral and a half-integral coset. Its squared-length parity is the one tested by modular translation in **Evenness from Modular T-Invariance** <Ref id="18.4.3" label="§18.4.3" />.

With $u=e^{\pi i\tau}$, the parity filter $(1+(-1)^{\sum_i n_i})/2$ gives

$$
\sum_{n\in D_8}u^{|n|^2}
=\tfrac12\bigl[(\textstyle\sum_j u^{j^2})^8+(\textstyle\sum_j(-1)^j u^{j^2})^8\bigr]
=\tfrac12(\theta_3^8+\theta_4^8).
$$

**II. Half-Integer Coset and Eisenstein Comparison**

For $D_8+h$ the same filter in the integer coordinates gives the ordinary term $\theta_2^8/2$ and a signed term proportional to $(\sum_j(-1)^j u^{(j+1/2)^2})^8$. Under the substitution $k=-j-1$, $(k+1/2)^2=(-j-1/2)^2=(j+1/2)^2$ and $(-1)^k=-(-1)^j$. The map has no integral fixed point. If $F$ is the signed series, reindexing therefore gives

$$
F=\sum_{j\in\mathbb Z}(-1)^j u^{(j+1/2)^2}
=\sum_{k\in\mathbb Z}(-1)^{-k-1}u^{(-k-1+1/2)^2}=-F .
$$

Absolute convergence for $\operatorname{Im}\tau>0$ justifies both reindexing and factoring the eight independent coordinate series. Let $G=\sum_j u^{(j+1/2)^2}=\theta_2$. The half-coset term and the total are therefore

$$
\Theta_{D_8+h}=\tfrac12(G^8+F^8)=\tfrac12\theta_2^8,\qquad
\Theta_{E_8}=\Theta_{D_8}+\Theta_{D_8+h}
=\tfrac12(\theta_2^8+\theta_3^8+\theta_4^8).
$$

**III. Modular Form Identification**

Poisson covariance and evenness make the resulting series a holomorphic weight-four form with constant term one. The valence formula forbids a nonzero weight-four cusp form because $1>4/12$, so subtraction of the constant-normalized $E_4$ gives zero <Cite id="A.165" label="(Serre, 1973)" />.

**IV. Theta Identity**

The combined coset sum of the even unimodular rank-eight lattice is $\Theta_{E_8}=\tfrac12(\theta_2^8+\theta_3^8+\theta_4^8)=E_4$.

Q.E.D.

### 18.4.6.2 Type-Theoretic Validation via Lean 4 and Mathlib {#18.4.6.2}

:::note[**Lean 4 Encoding of Eisenstein Identification via Jacobi Coset Theta Sums and Weight-Four Modular Uniqueness**]
:::

Type-theoretic certification of the Jacobi theta-function representation of $\Theta_{E_8}$, exact weight-$4$ modular-form uniqueness $f = E_4$, and leading $q$-expansion coefficients $(1, 240, 2160)$ established in **Eisenstein Identification** <Ref id="18.4.6" label="§18.4.6" /> proceeds via the following verification strategy:

1.  **Model:** Parity-filtered Cartesian theta sums over $\mathbb{Z}^8$ and $(\mathbb{Z} + 1/2)^8$ together with Mathlib's `ModularForm` space of weight $4$ for $\mathrm{SL}_2(\mathbb{Z})$ and its Eisenstein series $E_4$.
2.  **Certified Claims:** Signed half-integer theta sums vanish by reflection symmetry, yielding $\Theta_{E_8}(\tau) = \tfrac{1}{2}(\theta_3^8 + \theta_4^8 + \theta_2^8)$; every normalized weight-$4$ modular form on $\mathrm{SL}_2(\mathbb{Z})$ equals $E_4$ identically so any split pair multiplies to $E_4^2$; and the leading $q$-expansion coefficients of $E_4$ are $1$, $240$, and $2160$.
3.  **Scope Boundary:** Weight-$4$ uniqueness uses Mathlib's finite-dimensionality of `ModularForm` of weight $4$ on the full modular group.

```lean
module
public import QBDMathlib.Ch18.L18_4_5_OrthogonalRankEightSplitting
public import Mathlib.Analysis.Normed.Ring.InfiniteSum
public import Mathlib.NumberTheory.ArithmeticFunction.Misc
public import Mathlib.NumberTheory.ModularForms.LevelOne.DimensionFormula
@[expose] public section

open scoped BigOperators

namespace QBDMathlib.Ch18

noncomputable section

def paritySign (m : ℤ) : ℂ := (-1 : ℂ)^m

theorem parity_sign_add (m n : ℤ) : paritySign (m+n) = paritySign m * paritySign n :=
  zpow_add₀ (by norm_num) m n

theorem parity_sign_even (m : ℤ) : paritySign m = if m % 2 = 0 then 1 else -1 := by
  have he : m = m%2 + 2*(m/2) := by omega
  have htwo : paritySign (2*(m/2)) = 1 := by
    unfold paritySign
    rw [zpow_mul]
    norm_num
  have hsplit : paritySign m = paritySign (m%2) := by
    conv_lhs => rw [he]
    rw [parity_sign_add, htwo, mul_one]
  rw [hsplit]
  have h : m%2 = 0 ∨ m%2 = 1 := by omega
  rcases h with h | h <;> simp [h, paritySign]

theorem signed_half_theta_zero (f : ℤ → ℂ) (hf : ∀ j, f (-j-1) = f j) :
    (∑' j : ℤ, paritySign j * f j) = 0 := by
  let e : ℤ ≃ ℤ :=
    ⟨fun j => -j-1, fun j => -j-1, fun j => by dsimp; omega, fun j => by dsimp; omega⟩
  have he (j : ℤ) : paritySign (e j) = -paritySign j := by
    rw [parity_sign_even, parity_sign_even j]
    change (if (-j-1)%2 = 0 then _ else _) = _
    split_ifs <;> norm_num <;> omega
  have h := e.tsum_eq (fun j => paritySign j * f j)
  have hs : (∑' j : ℤ, paritySign j * f j) = -(∑' j : ℤ, paritySign j * f j) := by
    calc
      _ = ∑' j, paritySign (e j) * f (e j) := h.symm
      _ = _ := by simp only [he, show ∀ j, f (e j) = f j from hf, neg_mul, tsum_neg]
  linear_combination hs / 2

theorem half_gaussian_reflection (u : ℂ) (j : ℤ) :
    Complex.exp (u * (((-j-1 : ℤ) : ℂ) + 1/2)^2) =
      Complex.exp (u * ((j : ℂ) + 1/2)^2) := by
  push_cast
  congr 1
  ring

/-- Product factorization on the finite number of independent coordinate axes. -/
theorem theta_cartesian_factor (f : ℤ → ℂ) (hf : Summable fun j => ‖f j‖) (n : ℕ) :
    (∑' v : Fin n → ℤ, ∏ i, f (v i)) = (∑' j, f j)^n ∧
    Summable (fun v : Fin n → ℤ => ‖∏ i, f (v i)‖) := by
  induction n with
  | zero =>
    constructor
    · simp
    · let : Fintype (Fin 0 → ℤ) := Fintype.ofFinite _
      exact (hasSum_fintype _).summable
  | succ n ih =>
    let e := Fin.consEquiv (fun _ : Fin (n+1) => ℤ)
    have hterm (v : ℤ × (Fin n → ℤ)) :
        (∏ i, f (e v i)) = f v.1 * ∏ i, f (v.2 i) := by
      simp [e, Fin.prod_univ_succ, Fin.consEquiv_apply]
    constructor
    · rw [← e.tsum_eq, pow_succ', ← ih.1, tsum_mul_tsum_of_summable_norm hf ih.2]
      exact tsum_congr hterm
    · rw [← e.summable_iff]
      change Summable (fun v : ℤ × (Fin n → ℤ) => ‖∏ i, f (e v i)‖)
      simpa only [hterm, norm_mul] using hf.mul_norm ih.2

def evenCosetTheta (n : ℕ) (f : ℤ → ℂ) : ℂ :=
  ∑' v : Fin n → ℤ, if (∑ i, v i) % 2 = 0 then ∏ i, f (v i) else 0

theorem parity_sign_sum (n : ℕ) (v : Fin n → ℤ) :
    paritySign (∑ i, v i) = ∏ i, paritySign (v i) := by
  classical
  induction (Finset.univ : Finset (Fin n)) using Finset.induction_on with
  | empty => simp [paritySign]
  | insert i I hi ih =>
    rw [Finset.sum_insert hi, Finset.prod_insert hi, parity_sign_add, ih]

theorem parity_filtered_theta (f : ℤ → ℂ) (hf : Summable fun j => ‖f j‖)
    (hs : Summable fun j => ‖paritySign j * f j‖) (n : ℕ) :
    evenCosetTheta n f = ((∑' j, f j)^n + (∑' j, paritySign j * f j)^n) / 2 := by
  have hf' := theta_cartesian_factor f hf n
  have hs' := theta_cartesian_factor (fun j => paritySign j * f j) hs n
  have he (v : Fin n → ℤ) :
      (if (∑ i, v i) % 2 = 0 then ∏ i, f (v i) else 0) =
        ((∏ i, f (v i)) + ∏ i, paritySign (v i) * f (v i)) / 2 := by
    rw [Finset.prod_mul_distrib, ← parity_sign_sum, parity_sign_even]
    split_ifs <;> ring
  unfold evenCosetTheta
  simp_rw [he]
  rw [tsum_div_const, hf'.2.of_norm.tsum_add hs'.2.of_norm, hf'.1, hs'.1]

theorem e8_theta_parity_formula (f h : ℤ → ℂ)
    (hf : Summable fun j => ‖f j‖) (hfs : Summable fun j => ‖paritySign j * f j‖)
    (hh : Summable fun j => ‖h j‖) (hhs : Summable fun j => ‖paritySign j * h j‖)
    (hreflect : ∀ j, h (-j-1) = h j) :
    evenCosetTheta 8 f + evenCosetTheta 8 h =
      ((∑' j, h j)^8 + (∑' j, f j)^8 + (∑' j, paritySign j * f j)^8) / 2 := by
  rw [parity_filtered_theta f hf hfs, parity_filtered_theta h hh hhs,
    signed_half_theta_zero h hreflect]
  ring

/-- Coefficients of the standard divisor-sum normalization of E₄. -/
def e4Coefficient (n : ℕ) : ℕ :=
  if n = 0 then 1 else 240 * ∑ d ∈ n.divisors, d^3

theorem e4_first_coefficients :
    e4Coefficient 0 = 1 ∧ e4Coefficient 1 = 240 ∧ e4Coefficient 2 = 2160 := by
  decide +kernel

def thetaIntegerWeight (τ : ℂ) (j : ℤ) : ℂ :=
  Complex.exp (Real.pi * Complex.I * τ * (j : ℂ)^2)

def thetaHalfWeight (τ : ℂ) (j : ℤ) : ℂ :=
  Complex.exp (Real.pi * Complex.I * τ * ((j : ℂ)+1/2)^2)

theorem exceptional_theta_value (τ : ℂ)
    (h₃ : Summable (fun j => ‖thetaIntegerWeight τ j‖))
    (h₄ : Summable (fun j => ‖paritySign j * thetaIntegerWeight τ j‖))
    (h₂ : Summable (fun j => ‖thetaHalfWeight τ j‖))
    (hh : Summable (fun j => ‖paritySign j * thetaHalfWeight τ j‖)) :
    evenCosetTheta 8 (thetaIntegerWeight τ) + evenCosetTheta 8 (thetaHalfWeight τ) =
      ((∑' j, thetaHalfWeight τ j)^8 + (∑' j, thetaIntegerWeight τ j)^8 +
        (∑' j, paritySign j * thetaIntegerWeight τ j)^8) / 2 :=
  e8_theta_parity_formula _ _ h₃ h₄ h₂ hh (half_gaussian_reflection _)

open scoped MatrixGroups
open ModularForm EisensteinSeries UpperHalfPlane Module

theorem normalized_weight_four (f : ModularForm 𝒮ℒ 4)
    (hf : (qExpansion 1 f).coeff 0 = 1) : f = E₄ := by
  have h0 : (qExpansion 1 (f-E₄)).coeff 0 = 0 := by
    rw [ModularForm.qExpansion_sub one_pos one_mem_strictPeriods_SL]
    rw [map_sub, hf, E_qExpansion_coeff_zero (by decide : 3 ≤ 4) (by decide : Even 4), sub_self]
  have hZ : Module.rank ℂ (CuspForm 𝒮ℒ 4) = 0 :=
    CuspForm.rank_eq_zero_of_weight_lt_twelve (by decide)
  have h := (rank_zero_iff_forall_zero.mp hZ) (ModularForm.toCuspForm (f-E₄) h0)
  apply sub_eq_zero.mp
  ext z
  exact congrArg (fun g : CuspForm 𝒮ℒ 4 => g z) h

theorem split_theta_product (left right : ModularForm 𝒮ℒ 4)
    (hl : (qExpansion 1 left).coeff 0 = 1) (hr : (qExpansion 1 right).coeff 0 = 1)
    (τ : ℍ) : left τ * right τ = E₄ τ ^ 2 := by
  rw [normalized_weight_four left hl, normalized_weight_four right hr, pow_two]

theorem eisenstein_four_leading :
    (qExpansion 1 E₄).coeff 0 = 1 ∧ (qExpansion 1 E₄).coeff 1 = 240 ∧
    (qExpansion 1 E₄).coeff 2 = 2160 := by
  refine ⟨E_qExpansion_coeff_zero (by decide) ⟨2, rfl⟩, E₄_qExpansion_coeff_one, ?_⟩
  norm_num [E_qExpansion_coeff _ ⟨2, rfl⟩, show bernoulli 4 = -1/30 by decide +kernel,
    ArithmeticFunction.sigma_apply, show (2 : ℕ).divisors = {1, 2} by decide]

end

end QBDMathlib.Ch18
```

**Verification Summary:**

The Lean 4 kernel with Mathlib derives the Jacobi coset identity for $\Theta_{E_8}$, proves uniqueness of the normalized weight-$4$ modular form $E_4$, and certifies its leading coefficients $(1, 240, 2160)$. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Eisenstein Identification** <Ref id="18.4.6" label="§18.4.6" />.

### 18.4.6.3 Commentary: Weight-4 Modularity & Jacobi Cosets {#18.4.6.3}

:::info[**Interpretation of the Exceptional Theta Series via Coset Parity Projection**]
:::

The even-integer lattice and its half-integer translate give a particularly concrete view of the exceptional theta series. The integer coordinates must satisfy a parity condition. Adding the ordinary sum and the alternating sum projects onto even parity, producing the two integer theta terms. The signed term from the half-integer translate cancels in pairs because opposite indices have the same exponent and opposite signs.

The coset expression and the modular characterization test different features of the same counting function. The explicit parity projection identifies the admissible momenta, while self-duality and rank fix its modular weight. Holomorphy at the cusp and unit constant term select the normalized weight-four Eisenstein series. This lets the torus trace use a single modular form without losing the interpretation of its coefficients as counts of vectors contributing at specified internal conformal weights.

---

### 18.4.7 Lemma: Left-Moving Oscillator T-Cancellation {#18.4.7}

:::info[**Cancellation of the Left Translation Phase by Eta Multipliers**]
:::

Suppose the left chiral oscillator factor is $\eta^{-24}$ with internal theta numerator $E_4^2$. Then the combined left factor $E_4^2/\eta^{24}$ is invariant under $T$.

### 18.4.7.1 Proof: Left-Moving Oscillator T-Cancellation {#18.4.7.1}

:::tip[**Triviality of the Left Translation Phase from the Total Eta Multiplier**]
:::

**I. Eta Multiplier**

The theta numerator is fixed by **Eisenstein Identification** <Ref id="18.4.6" label="§18.4.6" />. The chiral trace has sixteen internal and eight transverse left oscillator factors for the field content of **Chiral Fusion** <Ref id="18.4.1" label="§18.4.1" />.

For $q=e^{2\pi i\tau}$, $\eta(\tau)=e^{2\pi i\tau/24}\prod_{n\ge1}(1-q^n)$. Under $\tau\mapsto\tau+1$, $q$ is fixed. Factoring the changed leading exponential yields

$$
\eta(\tau+1)=e^{2\pi i(\tau+1)/24}\prod_{n\ge1}(1-q^n)=e^{i\pi/12}\eta(\tau),\qquad
E_4(\tau+1)=\sum_{n\ge0}a_n q^n=E_4(\tau).
$$

**II. Combined Left Phase**

The theta numerator is periodic and the two oscillator factors transform separately. Their phases are obtained by multiplying the eta phase by the inverse powers:

$$
\eta(\tau+1)^{-16}=e^{-16i\pi/12}\eta(\tau)^{-16}=e^{-4i\pi/3}\eta(\tau)^{-16},
\qquad
\eta(\tau+1)^{-8}=e^{-8i\pi/12}\eta(\tau)^{-8}=e^{-2i\pi/3}\eta(\tau)^{-8}.
$$

**III. Triviality of the Total Phase**

The factor $\eta^{-16}$ is internal and $\eta^{-8}$ comes from the transverse bosons. Together they contribute

$$
\frac{E_4(\tau+1)^2}{\eta(\tau+1)^{16}\eta(\tau+1)^8}
=(e^{i\pi/12})^{-(16+8)}\frac{E_4(\tau)^2}{\eta(\tau)^{24}}
=e^{-2\pi i}\frac{E_4(\tau)^2}{\eta(\tau)^{24}}=\frac{E_4(\tau)^2}{\eta(\tau)^{24}} .
$$

The right spin sum and noncompact Gaussian weights enter the full trace below.

**IV. Invariance of the Left Factor**

The product of oscillator multipliers is one, so $E_4^2/\eta^{24}$ is invariant under $T$.

Q.E.D.

### 18.4.7.2 Type-Theoretic Validation via Lean 4 and Mathlib {#18.4.7.2}

:::note[**Lean 4 Encoding of Left-Moving Oscillator T-Cancellation via Dedekind Eta Phase-24 Identity**]
:::

Type-theoretic certification of the exact $24$-th root of unity phase law of Dedekind $\eta(\tau + 1)$ and exact $T$-invariance of $E_4(\tau)^2 / \eta(\tau)^{24}$ established in **Left-Moving Oscillator T-Cancellation** <Ref id="18.4.7" label="§18.4.7" /> proceeds via the following verification strategy:

1.  **Model:** Mathlib's Dedekind eta function `ModularForm.eta` on the upper half-plane paired with the phase factor $\zeta_{24} = e^{i \pi / 12}$ and any $T$-invariant function $E_4$.
2.  **Certified Claims:** $\zeta_{24}^{24} = 1$ and $\zeta_{24}^{12} = -1$; Dedekind eta satisfies $\eta(z + 1) = \zeta_{24} \eta(z)$ identically; and consequently $E_4(z + 1)^2 / \eta(z + 1)^{24} = E_4(z)^2 / \eta(z)^{24}$ with exact cancellation of the $24$ oscillator phases.
3.  **Scope Boundary:** The $T$-cancellation identity holds for every $T$-invariant numerator $E_4$ on the domain of `ModularForm.eta`.

```lean
module
public import QBDMathlib.Ch18.L18_4_6_EisensteinIdentification
public import Mathlib.NumberTheory.ModularForms.DedekindEta
@[expose] public section

open Complex

namespace QBDMathlib.Ch18

noncomputable section

def etaPhase : ℂ := exp (2 * Real.pi * I / 24)

theorem etaPhase_pow24 : etaPhase ^ 24 = 1 := by
  unfold etaPhase
  rw [← exp_nat_mul]
  push_cast
  rw [show (24 : ℂ) * (2 * Real.pi * I / 24) = 2 * Real.pi * I by ring,
    exp_two_pi_mul_I]

theorem etaPhase_pow12 : etaPhase ^ 12 = -1 := by
  unfold etaPhase
  rw [← exp_nat_mul]
  push_cast
  rw [show (12 : ℂ) * (2 * Real.pi * I / 24) = Real.pi * I by ring,
    exp_pi_mul_I]

theorem eta_translation (z : ℂ) : ModularForm.eta (z+1) = etaPhase * ModularForm.eta z := by
  have hp : (fun n : ℕ => 1 - ModularForm.eta_q n (z+1)) =
      fun n => 1 - ModularForm.eta_q n z := by
    funext n
    rw [ModularForm.eta_q_eq_pow, ModularForm.eta_q_eq_pow,
      mul_add, mul_one, exp_add, exp_two_pi_mul_I, mul_one]
  rw [ModularForm.eta, ModularForm.eta, hp]
  unfold Function.Periodic.qParam etaPhase
  push_cast
  rw [mul_add, mul_one, add_div, exp_add]
  ring

theorem left_oscillator_T (E4 : ℂ → ℂ) (hT : ∀ z, E4 (z+1) = E4 z) (z : ℂ) :
    E4 (z+1)^2 / ModularForm.eta (z+1)^24 = E4 z^2 / ModularForm.eta z^24 := by
  rw [hT, eta_translation, mul_pow, etaPhase_pow24, one_mul]

end

end QBDMathlib.Ch18
```

**Verification Summary:**

The Lean 4 kernel with Mathlib proves $\eta(z + 1) = e^{i \pi / 12} \eta(z)$ and certifies exact cancellation of the $24$-th power oscillator phase in $E_4(\tau)^2 / \eta(\tau)^{24}$. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Left-Moving Oscillator T-Cancellation** <Ref id="18.4.7" label="§18.4.7" />.

### 18.4.7.3 Commentary: Full SL(2, Z) Sector Balance {#18.4.7.3}

:::info[**Role of Left Oscillator Multipliers in the Modular Torus Trace**]
:::

Weight-four modularity combines with the Dedekind eta functions in the chiral torus trace. A translation of the modulus fixes the Fourier powers in the theta numerator but multiplies the eta function by a phase. Sixteen internal oscillators account for one power of that phase, while the eight transverse left oscillators account for the remainder.

The total number of left oscillators gives a trivial translation multiplier when both contributions are included. That cancellation is only one condition on the torus integrand. Inversion also changes the complex weight and the noncompact Gaussian factor, while the right spin structures are permuted and carry their own multipliers. Following these contributions separately identifies what the isolated lattice test establishes and which cancellations depend on the transverse degrees of freedom and the physical spin-structure sum.

---

### 18.4.8 Proof: Emergence of the E8 x E8 Lattice (Genus-One) {#18.4.8}

:::tip[**Modular Trace Invariance through Transformation of Both Chiral Factors and the Torus Measure**]
:::

**I. Internal Lattice Factor**

For the internal momentum lattice $\Gamma_{\mathrm{int}}$, the $T$ condition makes it even (**Evenness from Modular T-Invariance** <Ref id="18.4.3" label="§18.4.3" />). The $S$ condition then gives self-duality (**Self-Duality from Modular S-Invariance** <Ref id="18.4.4" label="§18.4.4" />).

The stipulated orthogonal split selects $E_8\oplus E_8$ by **Orthogonal Rank-Eight Lattice Splitting** <Ref id="18.4.5" label="§18.4.5" />. Orthogonality adds the squared norms, so the direct-sum theta series is the product of the two factor series $E_4$ from **Eisenstein Identification** <Ref id="18.4.6" label="§18.4.6" />.

**II. Projected Chiral Torus Trace**

In the flat ten-dimensional light-cone vacuum comparison, with the eight transverse noncompact bosons and the supersymmetric right projection, the integrand with respect to the invariant torus measure is proportional to

$$
(\operatorname{Im}\tau)^{-4}\frac{E_4(\tau)^2}{\eta(\tau)^{24}}\,
\overline{\frac{\theta_3(\tau)^4-\theta_4(\tau)^4-\theta_2(\tau)^4}{2\eta(\tau)^{12}}} .
$$

The factor $(\operatorname{Im}\tau)^{-4}$ comes from eight noncompact Gaussian integrations, each proportional to $(\operatorname{Im}\tau)^{-1/2}$. The left denominator counts 16 internal plus eight transverse oscillators. The right denominator has eight from the transverse bosons and four from the eight real fermions paired into four complex fermions. The three numerator terms and their signs are the specified right GSO vacuum sum <Cite id="A.77" label="(Gross et al., 1985)" />.

**III. Modular Translation**

The left phase is one by **Left-Moving Oscillator T-Cancellation** <Ref id="18.4.7" label="§18.4.7" />. Let $N(\tau)=\theta_3^4-\theta_4^4-\theta_2^4$ denote the right numerator. Under $T$, $\theta_3$ and $\theta_4$ exchange and $\theta_2$ acquires $e^{i\pi/4}$. Therefore

$$
N(\tau+1)=\theta_4^4-\theta_3^4-e^{i\pi}\theta_2^4=-N(\tau),
\qquad
\eta(\tau+1)^{12}=e^{i\pi}\eta(\tau)^{12}=-\eta(\tau)^{12}.
$$

The right quotient, imaginary part, and measure are unchanged.

**IV. Modular Inversion and Measure**

For $S\tau=-1/\tau$, the fourth powers of the theta constants each gain $(-i\tau)^2$, with $\theta_2$ and $\theta_4$ exchanged. The eta factor has multiplier $(-i\tau)^{1/2}$ and $E_4(S\tau)=\tau^4E_4(\tau)$. Thus

$$
\frac{N(S\tau)}{2\eta(S\tau)^{12}}
=\frac{(-i\tau)^2(\theta_3^4-\theta_2^4-\theta_4^4)}
{2(-i\tau)^6\eta(\tau)^{12}}
=\tau^{-4}\frac{N(\tau)}{2\eta(\tau)^{12}},\qquad
\frac{E_4(S\tau)^2}{\eta(S\tau)^{24}}
=\frac{\tau^8}{(-i\tau)^{12}}\frac{E_4(\tau)^2}{\eta(\tau)^{24}}
=\tau^{-4}\frac{E_4(\tau)^2}{\eta(\tau)^{24}} .
$$

Writing $y=\operatorname{Im}\tau$, direct conjugation gives $\operatorname{Im}(-1/\tau)=y/|\tau|^2$. The derivative of $S$ is $\tau^{-2}$, so its real Jacobian is $|\tau|^{-4}$. Hence the factor $y^{-4}$ gains $|\tau|^8$ and cancels the product $\tau^{-4}\bar\tau^{-4}$. The measure transforms as

$$
\frac{\mathrm{d}^2(S\tau)}{(\operatorname{Im} S\tau)^2}
=\frac{|\tau|^{-4}\,\mathrm{d}^2\tau}{y^2|\tau|^{-4}}=\frac{\mathrm{d}^2\tau}{y^2}.
$$

These two generators establish invariance of the specified integrand and measure.

**V. Integrated Amplitude**

In the supersymmetric vacuum the Jacobi identity makes the signed sum vanish. A regulated graph amplitude comparison still requires the stipulated sector-by-sector identification. Under an integrable majorant it passes to the modular integral by dominated convergence.

**VI. Lattice and Modular Trace Conclusions**

With the stipulated split the internal lattice is $E_8\oplus E_8$ and its theta factor is $E_4^2$. The full calibrated mode trace and measure satisfy the stated modular comparison under the integration hypotheses.

Q.E.D.

### 18.4.8.1 Example: Two Lattices with 480 Roots {#18.4.8.1}

:::tip[**A Test for Orthogonal Splitting beyond the First Theta Coefficient**]
:::

**I. Two Choices of Half-Integer Shift**

In orthonormal coordinates let $D_r$ consist of integral vectors with even coordinate sum. Write $s_r=(1/2,\ldots,1/2)$ and $D_r^+=D_r\cup(s_r+D_r)$. Compare the two rank-sixteen possibilities (**Self-Duality from Modular S-Invariance** <Ref id="18.4.4" label="§18.4.4" />),

$$
\Gamma_A=D_8^+\oplus D_8^+=E_8\oplus E_8,\qquad
\Gamma_B=D_{16}^+ .
$$

In $\Gamma_A$ the two blocks admit independent shifts. In $\Gamma_B$ the shift acts on all sixteen coordinates at once. A root has squared norm two and contributes one unit to the coefficient of $q$ in $\Theta_\Gamma=\sum_{v\in\Gamma}q^{\lVert v\rVert^2/2}$.

**II. Equal Shell Sizes**

Each integral root has two entries $\pm1$ and all others zero. In eight coordinates a shifted root has eight entries $\pm1/2$, since these already contribute $8/4=2$. Even parity requires an even number of minus signs, so the first seven signs determine the eighth. In sixteen coordinates the minimum shifted squared norm is $16/4=4$.

$$
\begin{aligned}
[q]\Theta_{\Gamma_A}&=2\left(4\binom82+2^7\right)=2(112+128)=480,\\
[q]\Theta_{\Gamma_B}&=4\binom{16}2=480 .
\end{aligned}
$$

A root in the orthogonal product occupies just one block because each nonzero component costs at least two units of squared norm.

**III. A Chain across the Two Blocks**

In $\Gamma_B$ take $r_i=e_i-e_{i+1}$ for $1\le i\le15$. These integral roots satisfy

$$
r_7\cdot r_8=r_8\cdot r_9=-1,\qquad
r_i\cdot r_{i+1}=-1\quad(1\le i<15).
$$

The bridge $r_8$ has odd coordinate sum in each eight-coordinate block, so it lies outside $\Gamma_A$. A change of basis cannot rescue a split of $\Gamma_B$ either. In any orthogonal lattice split each summand is even, hence every root lies in one summand. Nonzero successive pairings force the entire chain into that same summand. Its fifteen vectors are independent, as the first fifteen coordinates give a triangular matrix with unit diagonal. No rank-eight summand contains them. This distinguishes the splitting hypothesis even when the root counts agree (**Orthogonal Rank-Eight Lattice Splitting** <Ref id="18.4.5" label="§18.4.5" />).

### 18.4.8.2 Type-Theoretic Validation via Lean 4 and Mathlib {#18.4.8.2}

:::note[**Lean 4 Encoding of Emergence of the E8 x E8 Lattice (Genus-One) via Full SL(2, Z) Trace Invariance and Split Theta Recognition**]
:::

Type-theoretic certification of the exact $T$- and $S$-invariance of the heterotic genus-one trace, modular measure Jacobian invariance, and unique split-lattice recognition as $E_8 \oplus E_8$ with theta product $E_4^2$ established in **Emergence of the E8 x E8 Lattice (Genus-One)** <Ref id="18.4.2" label="§18.4.2" /> proceeds via the following verification strategy:

1.  **Model:** The full heterotic genus-one trace expression in $(y, E, \eta, \theta_2, \theta_3, \theta_4)$, real $2 \times 2$ Jacobian determinant of $\tau \mapsto -1/\tau$, and pairs of rank-$8$ ADE root lists and weight-$4$ modular forms.
2.  **Certified Claims:** The heterotic trace is strictly invariant under both modular $T$ and modular $S$ transformations; the hyperbolic measure Jacobian cancels $(-1/\tau).\mathrm{im}^2$ to preserve $1/\tau.\mathrm{im}^2$; and any split rank-$(8, 8)$ pair with $240$ roots per factor and normalized weight-$4$ theta functions is uniquely $([E_8], [E_8])$ with product $E_4^2$.
3.  **Scope Boundary:** Genus-one $T$- and $S$-invariance are certified algebraically from the modular transformation laws of $E_4, \eta$, and Jacobi theta functions.

```lean
module
public import QBDMathlib.Ch18.L18_4_7_LeftOscillatorTCancellation
@[expose] public section

open Complex
open scoped ComplexConjugate

namespace QBDMathlib.Ch18

noncomputable section

def rightSpin (θ₂ θ₃ θ₄ η : ℂ) : ℂ := (θ₃^4 - θ₄^4 - θ₂^4) / (2*η^12)

def heteroticTrace (y : ℝ) (E η θ₂ θ₃ θ₄ : ℂ) : ℂ :=
  ((y : ℂ)^4)⁻¹ * (E^2 / η^24) * conj (rightSpin θ₂ θ₃ θ₄ η)

theorem genus_one_T (y : ℝ) (E η θ₂ θ₃ θ₄ : ℂ) :
    heteroticTrace y E (etaPhase*η) (exp (Real.pi*I/4)*θ₂) θ₄ θ₃ =
      heteroticTrace y E η θ₂ θ₃ θ₄ := by
  have hphase : exp (Real.pi*I/4)^4 = -1 := by
    rw [← exp_nat_mul]
    push_cast
    rw [show (4 : ℂ) * (Real.pi*I/4) = Real.pi*I by ring, exp_pi_mul_I]
  unfold heteroticTrace rightSpin
  rw [mul_pow etaPhase η, etaPhase_pow24, one_mul, mul_pow etaPhase η,
    etaPhase_pow12, mul_pow (exp _) θ₂, hphase]
  congr 2
  rw [show θ₄^4 - θ₃^4 - -1*θ₂^4 = -(θ₃^4 - θ₄^4 - θ₂^4) by ring,
    show (2 : ℂ) * (-1*η^12) = -(2*η^12) by ring, neg_div_neg_eq]

theorem inversion_imaginary_part (τ : ℂ) :
    (-1 / τ).im = τ.im / normSq τ := by
  simp [neg_div, inv_im]

theorem inversion_measure (y J : ℝ) (hy : y ≠ 0) (hJ : J ≠ 0) :
    J⁻¹ ^ 2 / (y / J)^2 = 1 / y^2 := by field_simp

/-- The real derivative matrix of complex multiplication. For inversion the
multiplier is τ⁻². -/
def complexDerivativeMatrix (c : ℂ) : Matrix (Fin 2) (Fin 2) ℝ :=
  !![c.re, -c.im; c.im, c.re]

theorem complexDerivativeMatrix_det (c : ℂ) :
    (complexDerivativeMatrix c).det = normSq c := by
  simp [complexDerivativeMatrix, Matrix.det_fin_two, normSq_apply]

theorem modular_inversion_jacobian (τ : ℂ) :
    (complexDerivativeMatrix (τ⁻¹^2)).det = (normSq τ)⁻¹^2 := by
  rw [complexDerivativeMatrix_det, map_pow, map_inv₀]

theorem modular_inversion_measure (τ : ℂ) (hτ : τ ≠ 0) (hy : τ.im ≠ 0) :
    (complexDerivativeMatrix (τ⁻¹^2)).det / ((-1/τ).im)^2 = 1 / τ.im^2 := by
  rw [modular_inversion_jacobian, inversion_imaginary_part]
  exact inversion_measure _ _ hy (mt normSq_eq_zero.mp hτ)

/-- The inversion multiplier is checked for the left and right chiral factors,
before using the noncompact measure weight. -/
theorem genus_one_S (τ : ℂ) (hτ : τ ≠ 0) (hy : τ.im ≠ 0) (E η θ₂ θ₃ θ₄ u : ℂ)
    (hu : u^2 = -I*τ) :
    heteroticTrace (-1/τ).im (τ^4*E) (u*η) (u*θ₄) (u*θ₃) (u*θ₂) =
      heteroticTrace τ.im E η θ₂ θ₃ θ₄ := by
  have hJ : normSq τ ≠ 0 := mt normSq_eq_zero.mp hτ
  have hpair : (normSq τ : ℂ) = τ * conj τ := (mul_conj τ).symm
  have hi : I^2 = (-1 : ℂ) := I_sq
  have hu0 : u ≠ 0 := by
    intro hz
    subst u
    simp [I_ne_zero, hτ] at hu
  have hl : (τ^4*E)^2 / (u*η)^24 = τ⁻¹^4 * (E^2/η^24) := by
    rw [mul_pow, mul_pow, show u^24 = (u^2)^12 by ring, hu]
    have h₀ : (-I)^12 = (1 : ℂ) := by
      rw [show (-I : ℂ)^12 = (I^2)^6 by ring, hi]
      norm_num
    rw [mul_pow, h₀, one_mul]
    by_cases hη : η = 0
    · simp [hη]
    · field_simp [hτ, hη]
  have hr : rightSpin (u*θ₄) (u*θ₃) (u*θ₂) (u*η) =
      τ⁻¹^4 * rightSpin θ₂ θ₃ θ₄ η := by
    unfold rightSpin
    have h4 : u^4 = -τ^2 := by
      rw [show u^4 = (u^2)^2 by ring, hu, mul_pow, neg_sq, hi]
      ring
    have h12 : u^12 = -τ^6 := by rw [show u^12 = (u^4)^3 by ring, h4]; ring
    simp only [mul_pow, h4, h12]
    by_cases hη : η = 0
    · simp [hη]
    · field_simp [hτ, hη]
      ring
  unfold heteroticTrace
  rw [inversion_imaginary_part, hl, hr, map_mul, map_pow, map_inv₀]
  push_cast
  rw [hpair]
  have hy' : (τ.im : ℂ) ≠ 0 := by exact_mod_cast hy
  have hc : conj τ ≠ 0 := (map_ne_zero (starRingEnd ℂ)).mpr hτ
  field_simp [hy', hτ, hc]

theorem split_lattice_root_types (left right : List QBD.Ch18.ADEComponent)
    (hl : QBD.Ch18.ADEComponent.totalRank left ≤ 8)
    (hr : QBD.Ch18.ADEComponent.totalRank right ≤ 8)
    (hL : QBD.Ch18.ADEComponent.totalRoots left = 240)
    (hR : QBD.Ch18.ADEComponent.totalRoots right = 240) :
    left ++ right = [.E8, .E8] := by
  rw [rank8_root_system left hl hL, rank8_root_system right hr hR]
  rfl

open UpperHalfPlane EisensteinSeries ModularForm
open scoped MatrixGroups

theorem split_lattice_theta_recognition (left right : List QBD.Ch18.ADEComponent)
    (f g : ModularForm 𝒮ℒ 4)
    (hl : QBD.Ch18.ADEComponent.totalRank left ≤ 8)
    (hr : QBD.Ch18.ADEComponent.totalRank right ≤ 8)
    (hf₀ : (qExpansion 1 f).coeff 0 = 1) (hg₀ : (qExpansion 1 g).coeff 0 = 1)
    (hf₁ : (qExpansion 1 f).coeff 1 = (QBD.Ch18.ADEComponent.totalRoots left : ℂ))
    (hg₁ : (qExpansion 1 g).coeff 1 = (QBD.Ch18.ADEComponent.totalRoots right : ℂ)) :
    left ++ right = [.E8, .E8] ∧ ∀ τ : ℍ, f τ * g τ = E₄ τ ^ 2 := by
  refine ⟨split_lattice_root_types left right hl hr ?_ ?_, split_theta_product f g hf₀ hg₀⟩
  · rw [normalized_weight_four f hf₀, eisenstein_four_leading.2.1] at hf₁
    exact_mod_cast hf₁.symm
  · rw [normalized_weight_four g hg₀, eisenstein_four_leading.2.1] at hg₁
    exact_mod_cast hg₁.symm

end

end QBDMathlib.Ch18
```

**Verification Summary:**

The Lean 4 kernel with Mathlib certifies both modular $T$- and $S$-invariance of the heterotic genus-one trace, modular measure invariance, and unique recognition of the split lattice as $E_8 \oplus E_8$ with theta series $E_4^2$. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Emergence of the E8 x E8 Lattice (Genus-One)** <Ref id="18.4.2" label="§18.4.2" />.

---

### 18.4.Z Implications and Synthesis {#18.4.Z}

:::note[**Modular Selection of the Exceptional Lattice**]
:::

Through **Chiral Fusion** <Ref id="18.4.1" label="§18.4.1" /> and **Emergence of the E8 x E8 Lattice (Genus-One)** <Ref id="18.4.2" label="§18.4.2" />, one-loop torus consistency narrows the sixteen excess left-moving bosons down to a razor-thin arithmetic classification. Modular $T$-invariance tests squared momentum norms shell by shell to force an even lattice, while Poisson resummation under modular $S$-invariance locks the covolume at unity (**Self-Duality from Modular S-Invariance** <Ref id="18.4.4" label="§18.4.4" />), leaving only two even unimodular lattices in sixteen dimensions: $\mathrm{Spin}(32)/\mathbb{Z}_2$ and $E_8 \times E_8$. Imposing **Orthogonal Rank-Eight Lattice Splitting** <Ref id="18.4.5" label="§18.4.5" /> rules out cross-sector glue vectors and uniquely isolates $\Gamma_8 \oplus \Gamma_8$, whose unimodularity, evenness, and $480$ norm-two roots are verified directly by the exact Gram-matrix suite.

Completing the full genus-one vacuum trace confirms that every factor transforms in lockstep under $SL(2,\mathbb{Z})$. **Eisenstein Identification** <Ref id="18.4.6" label="§18.4.6" /> equates each rank-eight theta series to the weight-four Eisenstein series $E_4(\tau)$, while **Left-Moving Oscillator T-Cancellation** <Ref id="18.4.7" label="§18.4.7" /> cancels the twenty-four transverse Dedekind eta phases cleanly against the right-moving GSO spin structures and noncompact momentum measure. Because both rank-sixteen lattices share the same unrefined theta series, separating modular invariance from the integral rank-eight split makes the exact selection mechanism completely transparent.

Genus-one modular invariance secures the $E_8 \times E_8$ internal algebra on the worldsheet, yet ten-dimensional chiral gauge and gravitational anomalies can still break quantum consistency in target spacetime. In the final section of this chapter, we verify Green-Schwarz anomaly cancellation, trace the maximal exceptional branching chain to the Standard Model algebra, and compute discrete Wilson-line centralizers.

---

## 18.5 Anomaly Cancellation & Standard Model Embedding {#18.5}

Deriving $E_8 \times E_8$ from modular invariance hands us a breathtakingly rich gauge algebra, but a chiral quantum theory in ten dimensions walks a razor's edge: gravitational and gauge anomalies can shatter local conservation laws at one loop. Both anomalies fuse into a single twelve-form anomaly polynomial, and surviving it requires a near-miraculous algebraic cancellation. Even once ten-dimensional consistency holds, a second question immediately confronts us: how does a massive exceptional group like $E_8$ contain the humble $SU(3) \times SU(2) \times U(1)$ gauge structure of the Standard Model?

Answering both questions demands separating three distinct mathematical steps that are too easily blurred together. First, canceling the ten-dimensional anomaly depends on exact trace identities that factorize the twelve-form polynomial so the two-form $B$-field can absorb it. Second, branching the adjoint representation of $E_8$ into Standard Model multiplets supplies quarks, leptons, and their conjugates in balanced pairs: it gives the algebraic home for particle physics, while the net number of chiral generations belongs to the Dirac index of the compactification geometry. Third, breaking a grand unified group down to the Standard Model via discrete Wilson lines depends on the exact centralizer of those holonomies, not merely on counting roots.

We execute each step in turn. We compute the ten-dimensional anomaly polynomial directly in the adjoint trace convention and show how the Green-Schwarz counterterm cancels its factorized gauge-gravitational descent for $E_8 \times E_8$ and $SO(32)$. We then trace the maximal subgroup chain $\mathfrak{e}_8 \supset \mathfrak{e}_6 \oplus \mathfrak{su}(3) \supset \mathfrak{so}(10) \oplus \mathfrak{u}(1) \supset \mathfrak{su}(5) \supset \mathfrak{g}_{\mathrm{SM}}$, separating the algebraic multiplet content from the topological chirality index, and compute explicit Wilson-line centralizers to determine the exact unbroken four-dimensional gauge group.

---

### 18.5.1 Theorem: Heterotic Anomalies & Gauge Embedding {#18.5.1}

:::info[**Heterotic Gauge Consistency via Anomaly Descent and Exceptional Branching**]
:::

Suppose the represented continuum sector has the standard ten-dimensional heterotic chiral supergravity and adjoint matter, with gauge algebra $\mathfrak e_8\oplus\mathfrak e_8$ or $\mathfrak{so}(32)$ and the Green-Schwarz two-form with matched descent normalization. Then the perturbative local anomaly is canceled by the Green-Schwarz term. Moreover, in an $E_8$ factor the Standard Model Lie algebra $\mathfrak g_{\mathrm{SM}}=\mathfrak{su}(3)\oplus\mathfrak{su}(2)\oplus\mathfrak u(1)$ is a subalgebra via

$$
\mathfrak e_8\supset\mathfrak e_6\oplus\mathfrak{su}(3)\supset
\mathfrak{so}(10)\oplus\mathfrak u(1)\supset\mathfrak{su}(5)\supset\mathfrak g_{\mathrm{SM}}.
$$

### 18.5.1.1 Commentary: Argument Outline {#18.5.1.1}

:::tip[**Structure of the Heterotic Anomalies & Gauge Embedding Argument via Green-Schwarz Anomaly Factorization, Exceptional Branching, and Discrete Wilson-Line Holonomy**]
:::

The proof proceeds by construction, factorizing the ten-dimensional anomaly polynomial for Green-Schwarz cancellation, tracing the maximal exceptional subgroup chain down to the Standard Model algebra, and computing discrete Wilson-line centralizers.

```text
• 18.5.1 Theorem Heterotic Anomalies & Gauge Embedding  [by construction]
│
├── 18.5.2 Lemma: Green-Schwarz 10D Anomaly Factorization
│   ├── 18.5.2.1 Proof: Green-Schwarz 10D Anomaly Factorization
│   ├── 18.5.2.2 Validation: Lean 4 and Mathlib
│   ├── 18.5.2.3 Diagram: Local Anomaly Descent
│   └── 18.5.2.4 Commentary: Gravitational + Gauge Anomaly Cancel
│
├── 18.5.3 Lemma: Exceptional Branching Chain
│   ├── 18.5.3.1 Proof: Exceptional Branching Chain
│   ├── 18.5.3.2 Calculation: E8 Root Brackets & Jacobi Check
│   ├── 18.5.3.3 Validation: Lean 4 Core
│   ├── 18.5.3.4 Validation: Lean 4 and Mathlib
│   └── 18.5.3.5 Commentary: Branching & Chiral Index Generations
│
├── 18.5.4 Lemma: Discrete Wilson-Line Symmetry Breaking
│   ├── 18.5.4.1 Proof: Discrete Wilson-Line Symmetry Breaking
│   ├── 18.5.4.2 Validation: Lean 4 and Mathlib
│   ├── 18.5.4.3 Diagram: Exceptional Branching and Holonomy
│   └── 18.5.4.4 Commentary: Code of the Constants
│
└── 18.5.5 Proof: Heterotic Anomalies & Gauge Embedding
    ├── 18.5.5.1 Example: Wilson Lines of Order Two in SU(5)
    └── 18.5.5.2 Validation: Lean 4 and Mathlib
```

---

### 18.5.2 Lemma: Green-Schwarz 10D Anomaly Factorization {#18.5.2}

:::info[**Ten-Dimensional Anomaly Cancellation via Green-Schwarz Factorization**]
:::

Suppose the ten-dimensional chiral supergravity and adjoint matter have the standard heterotic field content for gauge algebra $\mathfrak e_8\oplus\mathfrak e_8$ or $\mathfrak{so}(32)$, with the Green-Schwarz two-form and matched descent normalization, and let $r_{2j}=\operatorname{tr}R^{2j}$ and $P_{2j}=\operatorname{Tr}_{\mathrm{ad}}F^{2j}$ denote the tangent-vector and adjoint traces of the normalized curvatures. Then the local perturbative anomaly polynomial is the factorized product

$$
I_{12}=\frac{1}{768}X_4\wedge X_8,\qquad
X_4=r_2-\frac{P_2}{30},\qquad
X_8=r_4+\frac{r_2^2}{4}-\frac{P_2r_2}{30}+\frac{P_4}{3}-\frac{P_2^2}{900},
$$

with exterior products implicit between even-degree forms, and the descended anomaly is canceled by the Green-Schwarz two-form counterterm.

### 18.5.2.1 Proof: Green-Schwarz 10D Anomaly Factorization {#18.5.2.1}

:::tip[**Anomaly Factorization by Expanding the Index Density and Evaluating Adjoint Root Traces**]
:::

**I. Index Density and Trace Convention**

The respective critical dimensions are established by the chiral balances of **Chiral Critical Dimensions** <Ref id="18.3.9" label="§18.3.9" />; the local spacetime anomaly calculation here separately assumes the ten-dimensional heterotic field content and the chosen gauge algebra.

Let $r_{2j}=\operatorname{tr}R^{2j}$ be the tangent-vector traces and $P_{2j}=\operatorname{Tr}_{\mathrm{ad}}F^{2j}$ the adjoint traces. The trace convention uses the normalized curvatures of the ten-dimensional local anomaly polynomial <Cite id="A.3" label="(Adams et al., 2010)" />. The same-chirality gravitino and gaugino and the opposite-chirality dilatino give

$$
I_{12}=\tfrac12[\widehat A(R)(\operatorname{ch}_{\mathrm{ad}}F+\operatorname{ch}(T_{\mathbb C})-2)]_{12}.
$$

One trivial spinor subtraction is from the Rarita-Schwinger complex and the other from the dilatino. The factor $1/2$ is for the Majorana condition. In this convention the gauge expansion is $n-P_2/2!+P_4/4!-P_6/6!$ through degree twelve, where $n=\dim G$. The same expansion with $n=10$ and $r_j$ gives the tangent character.

For paired formal roots $\pm x_i$ the normalized traces are $r_{2j}=2(-1)^j\sum_i x_i^{2j}$. With $t=x/2$ and $u=\sinh(t)/t-1=t^2/6+t^4/120+t^6/5040+O(t^8)$, the logarithm of the genus factor is

$$
\begin{aligned}
-\log(1+u)
&=-u+u^2/2-u^3/3+O(t^8)\\
&=-\frac{t^2}{6}+\left(-\frac1{120}+\frac1{72}\right)t^4
+\left(-\frac1{5040}+\frac1{720}-\frac1{648}\right)t^6+O(t^8)\\
&=-\frac{x^2}{24}+\frac{x^4}{2880}-\frac{x^6}{181440}+O(x^8).
\end{aligned}
$$

Summing over roots gives the degree-four, degree-eight and degree-twelve logarithmic coefficients $\ell_4=r_2/48$, $\ell_8=r_4/5760$ and $\ell_{12}=r_6/362880$, respectively. The exponential contributes $\ell_4$ at degree four, $\ell_8+\ell_4^2/2$ at degree eight, and $\ell_{12}+\ell_4\ell_8+\ell_4^3/6$ at degree twelve. Thus

$$
A_4=r_2/48,\qquad
A_8=r_4/5760+r_2^2/4608,\qquad
A_{12}=r_6/362880+r_2r_4/276480+r_2^3/663552.
$$

Taking the degree-twelve product therefore gives

$$
2 I_{12}=(n+8)A_{12}
-\tfrac12(P_2+r_2)A_8+\tfrac1{24}(P_4+r_4)A_4
-\tfrac1{720}(P_6+r_6).
$$

Inserting the three genus coefficients yields the following expansion of twice the anomaly polynomial:

$$
\begin{aligned}
2I_{12}={}&(n+8)\left(\frac{r_6}{362880}
+\frac{r_2r_4}{276480}+\frac{r_2^3}{663552}\right)\\
&-\tfrac12(P_2+r_2)\left(\frac{r_4}{5760}+\frac{r_2^2}{4608}\right)
+\frac{(P_4+r_4)r_2}{1152}
-\frac{P_6+r_6}{720}.
\end{aligned}
$$

Collecting the pure tangent terms uses $362880/720=504$. The full list after division by two is

$$
\begin{aligned}
I_{12}={}&
\frac{n-496}{725760}r_6+
\left(\frac{n-496}{552960}+\frac1{768}\right)r_2r_4+
\left(\frac{n-496}{1327104}+\frac1{3072}\right)r_2^3\\
&-\frac{P_2r_4}{23040}-\frac{P_2r_2^2}{18432}
+\frac{P_4r_2}{2304}-\frac{P_6}{1440}.
\end{aligned}
$$

For example the coefficient of $r_2r_4$ before division by two is $(n+8)/276480-1/11520+1/1152=(n-496)/276480+1/384$.

**II. Adjoint Trace Reductions from Roots**

An invariant trace polynomial of a compact Lie algebra is determined by its restriction to a Cartan, since every element is conjugate to one in that Cartan. There the adjoint eigenvalues are the root pairings and zero weights contribute zero at positive powers. For $\mathfrak{so}(32)$ the Cartan coordinates are $x_i$, $1\le i\le16$. The vector eigenvalues are $\pm x_i$ and the roots are $\pm e_i\pm e_j$ for $i<j$. Let $S_{2j}=\sum_i x_i^{2j}$, so $p_{2j}=2S_{2j}$. The sign sum on a pair removes every odd binomial term and multiplies each surviving term by four. Each index belongs to 15 pairs, and the cross sums satisfy $2\sum_{i<j}x_i^2x_j^2=S_2^2-S_4$ and $\sum_{i\ne j}x_i^4x_j^2=S_4S_2-S_6$. Therefore

$$
\begin{aligned}
P_2&=4\cdot15S_2=30p_2,\\
P_4&=4\cdot15S_4+4\binom42\frac{S_2^2-S_4}{2}
=48S_4+12S_2^2=24p_4+3p_2^2,\\
P_6&=4\cdot15S_6+4\binom62(S_4S_2-S_6)
=60S_4S_2=15p_2p_4.
\end{aligned}
$$

The coefficient of $p_2p_4$ in $-P_6+P_4P_2/48-P_2^3/14400$ is $-15+24\cdot30/48=0$. The coefficient of $p_2^3$ is $3\cdot30/48-30^3/14400=90/48-27000/14400=0$.

The integral and half-integral root families counted in **Self-Duality from Modular S-Invariance** <Ref id="18.4.4" label="§18.4.4" /> give 112 integer-pair roots and 128 even-parity half roots for each $E_8$ factor. These two families are the complete list of nonzero weights entering its adjoint trace. Through degree six the average of any monomial with an odd-exponent coordinate is zero: choose one odd-exponent coordinate and another unused coordinate, and flip their two signs. This preserves the sign parity and reverses the monomial. The even exponents survive with common factor $128/2^{2j}$. Writing $S_2=\sum_i x_i^2$, the resulting sums are

$$
\begin{aligned}
P_2&=(28+32)S_2=60S_2,\\
P_4&=(28+8)\sum_i x_i^4+(24+48)\sum_{i<j}x_i^2x_j^2=36S_2^2,\\
P_6&=(28+2)\sum_i x_i^6+(60+30)\sum_{i\ne j}x_i^4x_j^2
+180\sum_{i<j<k}x_i^2x_j^2x_k^2=30S_2^3.
\end{aligned}
$$

Thus on each factor $P_4=P_2^2/100$ and $P_6=P_2^3/7200$. In the direct sum with $P_2^{(i)}=u_i$, the coefficient of each $u_i^3$ in the gauge remainder is $-1/7200+1/4800-1/14400=0$ and the coefficient of each $u_i^2u_j$, $i\ne j$, is $1/4800-3/14400=0$. Also $n=8+112+128=248$ for each exceptional factor and $n=32\cdot31/2=496$ for the orthogonal option, so the gravitational remainder vanishes in both cases.

**III. Factorized Polynomial and Local Descent**

The two proposed factors are

$$
X_4=r_2-P_2/30,\qquad
X_8=r_4+r_2^2/4-P_2r_2/30+P_4/3-P_2^2/900.
$$

Multiplying the two groups separately exposes the cancellation:

$$
\begin{aligned}
X_4X_8={}&
\left(r_2r_4+\frac{r_2^3}{4}-\frac{P_2r_2^2}{30}
+\frac{P_4r_2}{3}-\frac{P_2^2r_2}{900}\right)\\
&+\left(-\frac{P_2r_4}{30}-\frac{P_2r_2^2}{120}
+\frac{P_2^2r_2}{900}-\frac{P_2P_4}{90}+\frac{P_2^3}{27000}\right)\\
={}&r_2r_4+\frac{r_2^3}{4}-\frac{P_2r_4}{30}
-\frac{P_2r_2^2}{24}+\frac{P_4r_2}{3}-\frac{P_2P_4}{90}+\frac{P_2^3}{27000}.
\end{aligned}
$$

Dividing by 768 matches the gravitational and mixed coefficients above at $n=496$. The difference in the pure gauge terms is $(-P_6+P_4P_2/48-P_2^3/14400)/1440$, which vanishes by the two trace checks. Therefore $I_{12}=X_4X_8/768$ in these units.

The curvature Bianchi identity $DF=0$ gives $\mathrm{d}\operatorname{Tr}F^k=\operatorname{Tr}(D F^k)=\sum_{j=0}^{k-1}\operatorname{Tr}(F^j(DF)F^{k-1-j})=0$. The same identity holds for $R$. Under $\delta F=[F,\varepsilon]$ the variation of the trace is $\operatorname{Tr}[F^k,\varepsilon]=0$, and the tangent trace is likewise invariant. Hence $\mathrm{d}X_8=0$ and $\delta X_8=0$. With local descent $\mathrm{d}X_3^{(0)}=X_4$ and $\delta X_3^{(0)}=\mathrm{d}X_2^{(1)}$, the product rules give

$$
\begin{aligned}
\mathrm{d}(X_3^{(0)}\wedge X_8)
&=X_4\wedge X_8-X_3^{(0)}\wedge\mathrm{d}X_8=X_4\wedge X_8,\\
\delta(X_3^{(0)}\wedge X_8)
&=\mathrm{d}X_2^{(1)}\wedge X_8
=\mathrm{d}(X_2^{(1)}\wedge X_8)-X_2^{(1)}\wedge\mathrm{d}X_8
=\mathrm{d}(X_2^{(1)}\wedge X_8).
\end{aligned}
$$

If the resulting local quantum variation is $\kappa\int X_2^{(1)}\wedge X_8$ in the matched convention, the transform $\delta B=X_2^{(1)}$ gives $\delta[-\kappa\int B\wedge X_8]=-\kappa\int X_2^{(1)}\wedge X_8$ because $\delta X_8=0$. The sum is zero pointwise at the level of the ten-form integrands. The common coefficient is fixed by the normalized factorization and local descent <Cite id="A.75" label="(Green & Schwarz, 1984)" />.

**IV. Local Descent Cancellation**

At each of the two admitted heterotic gauge algebras, the factorized local anomaly variation is canceled by the variation of the two-form coupling with the matched normalization.

Q.E.D.

### 18.5.2.2 Type-Theoretic Validation via Lean 4 and Mathlib {#18.5.2.2}

:::note[**Lean 4 Encoding of Green-Schwarz 10D Anomaly Factorization via Rational 12-Form Expansion and Trace Identities**]
:::

Type-theoretic certification of the unique cancellation of the irreducible gravitational $\operatorname{tr} R^6$ term at $n = 496$, exact $SO(32)$ and $E_8 \times E_8$ trace reductions, $I_{12} = X_4 X_8 / 768$ factorization, and descent cancellation established in **Green-Schwarz 10D Anomaly Factorization** <Ref id="18.5.2" label="§18.5.2" /> proceeds via the following verification strategy:

1.  **Model:** Exact rational anomaly $12$-form polynomials in curvature traces $(r_2, r_4, r_6)$ and gauge traces $(P_2, P_4, P_6)$, $E_8$ root-moment sums, and an abstract rational algebra for descent.
2.  **Certified Claims:** The irreducible gravitational term vanishes if and only if $n = 496$; at $n = 496$, $I_{12}$ splits into $X_4 X_8 / 768$ plus a gauge remainder; exact trace reductions for both $SO(32)$ and $E_8 \times E_8$ annihilate the gauge remainder identically; and the Green-Schwarz counterterm cancels the factorized anomaly under descent.
3.  **Scope Boundary:** Trace reductions and $12$-form factorization are certified over exact rational polynomials; explicit $E_8$ moments are computed directly from the $240$ roots.

```lean
module
public import QBDMathlib.Ch18.L18_4_5_OrthogonalRankEightSplitting
@[expose] public section

namespace QBDMathlib.Ch18

def anomaly12 (n r₂ r₄ r₆ P₂ P₄ P₆ : ℚ) : ℚ :=
  ((n+8)*(r₆/362880+r₂*r₄/276480+r₂^3/663552) -
    (P₂+r₂)/2*(r₄/5760+r₂^2/4608) + (P₄+r₄)*r₂/1152 -
    (P₆+r₆)/720)/2

def greenSchwarz4 (r₂ P₂ : ℚ) : ℚ := r₂ - P₂/30
def greenSchwarz8 (r₂ r₄ P₂ P₄ : ℚ) : ℚ :=
  r₄ + r₂^2/4 - P₂*r₂/30 + P₄/3 - P₂^2/900

def gaugeRemainder (P₂ P₄ P₆ : ℚ) : ℚ := -P₆ + P₄*P₂/48 - P₂^3/14400

theorem irreducible_gravity_coefficient (n : ℚ) :
    anomaly12 n 0 0 1 0 0 0 = 0 ↔ n = 496 := by
  unfold anomaly12
  constructor <;> intro h <;> linarith

theorem anomaly12_expansion (n r₂ r₄ r₆ P₂ P₄ P₆ : ℚ) :
    anomaly12 n r₂ r₄ r₆ P₂ P₄ P₆ =
      (n-496)/725760*r₆ + ((n-496)/552960+1/768)*r₂*r₄ +
      ((n-496)/1327104+1/3072)*r₂^3 - P₂*r₄/23040 -
      P₂*r₂^2/18432 + P₄*r₂/2304 - P₆/1440 := by
  unfold anomaly12
  ring

theorem factorization_with_remainder (r₂ r₄ r₆ P₂ P₄ P₆ : ℚ) :
    anomaly12 496 r₂ r₄ r₆ P₂ P₄ P₆ =
      greenSchwarz4 r₂ P₂ * greenSchwarz8 r₂ r₄ P₂ P₄ / 768 +
        gaugeRemainder P₂ P₄ P₆ / 1440 := by
  unfold anomaly12 greenSchwarz4 greenSchwarz8 gaugeRemainder
  ring

/-- Sum over the four choices of signs for an orthogonal root pair. -/
def signedPairTrace (k : ℕ) (x y : ℚ) : ℚ :=
  (x+y)^k + (x-y)^k + (-x+y)^k + (-x-y)^k

theorem signed_pair_expansion (x y : ℚ) :
    signedPairTrace 2 x y = 4*(x^2+y^2) ∧
    signedPairTrace 4 x y = 4*(x^4+y^4)+24*x^2*y^2 ∧
    signedPairTrace 6 x y = 4*(x^6+y^6)+60*(x^4*y^2+x^2*y^4) := by
  unfold signedPairTrace
  refine ⟨?_, ?_, ?_⟩ <;> ring

theorem so32_trace_reduction (s₂ s₄ s₆ : ℚ) :
    60*s₂ = 30*(2*s₂) ∧
    60*s₄ + 24*((s₂^2-s₄)/2) = 24*(2*s₄)+3*(2*s₂)^2 ∧
    60*s₆ + 60*(s₄*s₂-s₆) = 15*(2*s₂)*(2*s₄) := by
  refine ⟨?_, ?_, ?_⟩ <;> ring

/-- Integer moments before dividing doubled coordinates by two.
These are the representative even monomials in degrees two, four and six. -/
def doubledRootMoment (exponents : List ℕ) : ℤ :=
  (e8Roots.map (fun v => (List.zipWith (fun x k => x^k) v exponents).prod)).sum

set_option maxRecDepth 4096 in
set_option maxHeartbeats 2000000 in
theorem e8_trace_moments :
    doubledRootMoment [2] = 240 ∧
    doubledRootMoment [4] = 576 ∧ doubledRootMoment [2,2] = 192 ∧
    doubledRootMoment [6] = 1920 ∧ doubledRootMoment [4,2] = 384 ∧
    doubledRootMoment [2,2,2] = 128 := by decide +kernel

theorem e8_trace_reduction (s₂ s₄ s₆ pairs orderedPairs triples : ℚ)
    (hp : s₂^2 = s₄ + 2*pairs) (hc : s₂^3 = s₆ + 3*orderedPairs + 6*triples) :
    (28+32)*s₂ = 60*s₂ ∧
    (28+8)*s₄+(24+48)*pairs = (60*s₂)^2/100 ∧
    (28+2)*s₆+(60+30)*orderedPairs+180*triples = (60*s₂)^3/7200 := by
  refine ⟨by ring, ?_, ?_⟩
  · linear_combination -36*hp
  · linear_combination -30*hc

theorem so32_gauge_remainder (p₂ p₄ : ℚ) :
    gaugeRemainder (30*p₂) (24*p₄+3*p₂^2) (15*p₂*p₄) = 0 := by
  unfold gaugeRemainder
  ring

theorem e8_pair_gauge_remainder (u v : ℚ) :
    gaugeRemainder (u+v) (u^2/100+v^2/100) (u^3/7200+v^3/7200) = 0 := by
  unfold gaugeRemainder
  ring

theorem so32_anomaly_factorization (r₂ r₄ r₆ p₂ p₄ : ℚ) :
    anomaly12 496 r₂ r₄ r₆ (30*p₂) (24*p₄+3*p₂^2) (15*p₂*p₄) =
      greenSchwarz4 r₂ (30*p₂)*greenSchwarz8 r₂ r₄ (30*p₂) (24*p₄+3*p₂^2)/768 := by
  rw [factorization_with_remainder, so32_gauge_remainder, zero_div, add_zero]

theorem e8_pair_anomaly_factorization (r₂ r₄ r₆ u v : ℚ) :
    anomaly12 496 r₂ r₄ r₆ (u+v) (u^2/100+v^2/100) (u^3/7200+v^3/7200) =
      greenSchwarz4 r₂ (u+v)*greenSchwarz8 r₂ r₄ (u+v) (u^2/100+v^2/100)/768 := by
  rw [factorization_with_remainder, e8_pair_gauge_remainder, zero_div, add_zero]

/-- With the factor 1/768 in the coupling and δB = ω, the variations cancel
pointwise. The same equality exhibits the convention moving it into δB. -/
theorem greenSchwarz_descent {A : Type*} [Ring A] [Algebra ℚ A] (ω X₈ : A) :
    (1/768 : ℚ) • (ω * X₈) + ((-1/768 : ℚ) • ω) * X₈ = 0 := by
  rw [smul_mul_assoc, ← add_smul]
  norm_num

end QBDMathlib.Ch18
```

**Verification Summary:**

The Lean 4 kernel with Mathlib certifies $n = 496$ gravitational cancellation, proves exact trace reductions for both $SO(32)$ and $E_8 \times E_8$, and verifies full Green-Schwarz factorization and descent cancellation. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Green-Schwarz 10D Anomaly Factorization** <Ref id="18.5.2" label="§18.5.2" />.

### 18.5.2.3 Diagram: Local Anomaly Descent {#18.5.2.3}

:::note[**Local Anomaly Cancellation by Common Descent and Opposite Variations**]
:::

```text
        +-------------------------------------------+
        |   Chiral Gravitino + Gaugino - Dilatino   |
        +---------------------+---------------------+
                              |
                              v
                  12-form anomaly I_12
                              |  adjoint trace reductions + dim(G) = 496
                              v
                          X_4 ^ X_8
                              |  d X_3^(0) = X_4,  d X_8 = 0
                              v
                        X_3^(0) ^ X_8
                              |  delta X_3^(0) = d X_2^(1)
                              v
                   Descent form X_2^(1) ^ X_8
                    /                      \
                   v                        v
        +--------------------+    +--------------------+
        | Quantum Variation  |    | Two-Form Counter-  |
        | +k int X_2^(1)^X_8 |    | term -k int B^X_8  |
        +---------+----------+    +---------+----------+
                  |                         | delta B = X_2^(1)
                  |                         v
                  |               -k int X_2^(1) ^ X_8
                  \                         /
                   +-----------+-----------+
                               |
                               v
                  +-------------------------+
                  | Total Local Variation=0 |
                  +-------------------------+
```

### 18.5.2.4 Commentary: Gravitational + Gauge Anomaly Cancel {#18.5.2.4}

:::info[**Cancellation of the Mixed Local Anomaly via Two-Form Descent**]
:::

Demonstrating anomaly cancellation addresses a consistency question for ten-dimensional supergravity coupled to chiral gauge matter. The gravitational and gauge traces appear in one twelve-form, including mixed terms. The gravitational remainder vanishes at the required dimension, while the adjoint trace identities remove the irreducible gauge remainder for the stated semisimple choices.

Once the irreducible terms cancel, the remaining mixed terms must carry the coefficients of a product of a four-form and an eight-form. Descent of the four-form supplies the transformation of the two-form, and the invariant eight-form fixes its coupling. Their shared normalization makes the variation equal and opposite to the local anomaly. The trace identities and transformation law thus enter at different stages, from the factorization of the polynomial to the actual cancellation of its descended variation.

---

### 18.5.3 Lemma: Exceptional Branching Chain {#18.5.3}

:::info[**Standard Model Subgroup through Exceptional Representation Branching**]
:::

Suppose the gauge algebra contains a subalgebra isomorphic to $\mathfrak e_8$. Then the Standard Model Lie algebra $\mathfrak g_{\mathrm{SM}}=\mathfrak{su}(3)\oplus\mathfrak{su}(2)\oplus\mathfrak u(1)$ is a subalgebra through the inclusions

$$
\mathfrak e_8\supset\mathfrak e_6\oplus\mathfrak{su}(3)\supset
\mathfrak{so}(10)\oplus\mathfrak u(1)\supset\mathfrak{su}(5)\supset\mathfrak g_{\mathrm{SM}},
$$

with the adjoint restriction to $\mathfrak e_6\oplus\mathfrak{su}(3)$ and the $\mathbf{27}$ restriction to $\mathfrak{so}(10)\oplus\mathfrak u(1)$ given by

$$
\begin{aligned}
\mathbf{248}&=(\mathbf{78},\mathbf1)\oplus(\mathbf1,\mathbf8)\oplus
(\mathbf{27},\mathbf3)\oplus(\overline{\mathbf{27}},\overline{\mathbf3}),\\
\mathbf{27}&=\mathbf{16}_{1}\oplus\mathbf{10}_{-2}\oplus\mathbf1_{4}.
\end{aligned}
$$

### 18.5.3.1 Proof: Exceptional Branching Chain {#18.5.3.1}

:::tip[**Exceptional Embedding via Root-Weight Projection and Computation of the Subgroup Kernel**]
:::

**I. Root Subsystems and Their Commuting Cartans**

The exceptional rank-eight factor is the lattice identified in **Orthogonal Rank-Eight Lattice Splitting** <Ref id="18.4.5" label="§18.4.5" />. Its norm-two roots are the root realization counted in **Self-Duality from Modular S-Invariance** <Ref id="18.4.4" label="§18.4.4" />, prior to restriction to the two commuting subsystems.

The $E_8$ roots consist of $\pm e_i\pm e_j$ and $\frac12(\pm e_1\pm\cdots\pm e_8)$ with an even number of minus signs. The six differences $e_i-e_j$ for distinct $i,j\le3$ form $A_2$. The perpendicular roots have their first three coordinates equal. This requires the two nonzero integer coordinates both to be among $4,\ldots,8$, giving $4\binom52=40$ roots of $D_5$. For half roots the first three signs are all plus or all minus. The remaining five signs have prescribed parity, giving $2^4$ choices in each case and 32 half roots. Orthogonality to the two generators $e_1-e_2$ and $e_2-e_3$ is exactly $\alpha_1=\alpha_2=\alpha_3$. The root types counted above are disjoint, so the subsystem tally is

$$
|A_2|=3\cdot2=6,\qquad
|\Phi(E_8)\cap A_2^\perp|=4\binom52+2\cdot2^4=40+32=72 .
$$

The 72 perpendicular roots span rank six. The $D_5$ roots span the last five axes, and a half root with three equal first coordinates contributes a direction outside that span. For every such half root with signs $s_i$, its inner product with the $D_5$ root $s_4e_4+s_5e_5$ is $1$. Since $D_5$ is irreducible, all these roots belong to the same irreducible component as $D_5$. In the simply laced classification, the irreducible systems of rank six are $A_6,D_6,E_6$, with $42,60,72$ roots respectively. Thus the perpendicular subsystem is $E_6$. The sum of an $A_2$ root and an $E_6$ root has squared norm four and hence is outside the norm-two root set. The corresponding root spaces commute, as do the Cartans with the opposite subsystem by orthogonality.

**II. Project the Remaining Roots and Branch the 27**

Let $w_i=e_i-(e_1+e_2+e_3)/3$ be the three weights of the $A_2$ fundamental. For a fixed $+w_i$ projection the integer roots are $e_i\pm e_j$ with $j=4,\ldots,8$ (ten), and $-e_j-e_k$ on the two other first-three indices (one). The half roots projecting to $+w_i$ have a plus sign on $i$ and two minus signs on the other first-three coordinates, with an even number of minus signs on the last five coordinates (sixteen). All other nonadjoint roots have the negative projections by simultaneous root reversal. The projection is determined by the first three coordinates modulo their common component. A root with two nonzero integer coordinates among those three either has opposite signs, already in $A_2$, or equal signs, giving $\pm(w_j+w_k)=\mp w_i$. A half root with unequal first signs has exactly one sign different and gives the corresponding $\pm w_i$. Roots with first three coordinates equal were counted in the perpendicular subsystem. Thus the six projected sectors and the two zero/complement subsystems account for the whole root set:

$$
6+72+2\cdot3(10+1+16)=6+72+162=240 .
$$

Together with the $72+6$ subsystem roots it accounts for all 240 roots, with the eight Cartan directions already in the two subsystem adjoints.

The $D_5$ weights in a fixed $+w_i$ sector are the ten vector weights $\pm e_j$, the zero weight, and the sixteen even-parity half-spin weights. For $H=-2(e_1+e_2+e_3)$, the charge is the scalar product with $H$. The three kinds of roots give the separate contributions

$$
\begin{array}{c|c|c}
\text{sector}&\alpha_1+\alpha_2+\alpha_3 & \langle H,\alpha\rangle\\ \hline
e_i\pm e_j &1 & -2\\
-e_j-e_k &-2 & 4\\
\tfrac12(e_i-e_j-e_k+\cdots) &-\tfrac12 &1
\end{array}
$$

Here the first line uses $j>3$, while the second and third lines use the other first-three labels for $j,k$. For $i=1$, take the $E_6$ root $q=\frac12(e_1+\cdots+e_8)$. The singlet and one vector root have explicit transitions

$$
\begin{aligned}
(-e_2-e_3)+q
&=\tfrac12(e_1-e_2-e_3+e_4+e_5+e_6+e_7+e_8),\\
(e_1+e_4)-q
&=\tfrac12(e_1-e_2-e_3+e_4-e_5-e_6-e_7-e_8).
\end{aligned}
$$

There are two and six minus signs respectively, so both sums are roots in the $+w_1$ half-spin sector. In each case the two summands have inner product $-1$ because their squared norms and the squared norm of their sum are all two. Their difference then has norm squared six and lies outside the root system. The root string through the integer root in the $\pm q$ direction therefore starts at that root and contains its neighbor above. In the corresponding root $\mathfrak{sl}_2$, the raising operator has a nonzero matrix element between these neighbors, as does the lowering operator in the reverse direction. The three $D_5$ summands are irreducible and occur with multiplicity one. Any $E_6$ submodule restricts to a sum of these summands by complete reducibility for $D_5$. The two bidirectional transitions force a nonzero submodule to contain all three. The other two positive projections follow by permuting the first three coordinates. For example, adding $e_j-e_i$ to $e_i+e_4$ gives $e_j+e_4$ and connects the two sectors by an $A_2$ root operator. Root reversal gives the conjugate projections. Thus

$$
\mathbf{248}
=(\mathbf{78},\mathbf1)\oplus(\mathbf1,\mathbf8)
\oplus(\mathbf{27},\mathbf3)\oplus(\overline{\mathbf{27}},\overline{\mathbf3}),
\qquad
\mathbf{27}=\mathbf{16}_{1}\oplus\mathbf{10}_{-2}\oplus\mathbf1_{4}.
$$

Choose the $SU(5)$ embedding with defining weights $-e_j$ restricted to the trace-free Cartan in the last five coordinates. The $D_5$ vector weights $\pm e_j$ give $\mathbf{10}\to\mathbf5\oplus\overline{\mathbf5}$. A spin weight whose minus signs lie in $S\subseteq\{4,\ldots,8\}$ is $\frac12\sum_{j=4}^8 e_j-\sum_{j\in S}e_j$. On the trace-free Cartan the common term vanishes. The remaining sum is an exterior weight in $\bigwedge^{|S|}\mathbf5$, and the earlier parity count gives $|S|=0,2,4$. These degrees have dimensions $1,10,5$. The invariant volume pairs $\bigwedge^4\mathbf5$ with $\mathbf5$ by exterior multiplication, so $\mathbf{16}\to\mathbf1\oplus\mathbf{10}\oplus\overline{\mathbf5}$. Choosing $+e_j$ for the defining weights instead exchanges each $SU(5)$ representation with its conjugate.

**III. Abelian Generator, Global Kernel, and Chirality**

The diagonal $Y_{\mathrm{SM}}=\operatorname{diag}(-1/3,-1/3,-1/3,1/2,1/2)$ has trace zero and commutes with the standard block subalgebra. The homomorphism $(A,B,e^{it})\mapsto\operatorname{diag}(e^{-2it}A,e^{3it}B)$ has determinant $e^{-6it}e^{6it}=1$. For an element of the kernel, each block must be the identity, so the only candidates are

$$
A=e^{2it}I_3,\quad B=e^{-3it}I_2,\qquad
\det A=e^{6it}=1,\quad \det B=e^{-6it}=1 .
$$

Conversely the six residues $t=\pi j/3$ for $j=0,\ldots,5$ produce six kernel elements. They are powers of the $j=1$ element and distinct by their circle coordinates. To see surjectivity, take any $(U_3,U_2)$ with $\det U_3\det U_2=1$. For $t$ satisfying $e^{-6it}=\det U_3$, define $A=e^{2it}U_3$ and $B=e^{-3it}U_2$. Their determinants satisfy $\det A=e^{6it}\det U_3=1$ and $\det B=e^{-6it}\det U_2=1$. Thus $(U_3,U_2)$ is in the image.

The adjoint branching contains equal formal multiplicities of each conjugate pair. Net four-dimensional chirality requires the difference of zero-mode multiplicities of the compactification Dirac operator or the specified projection. For a twisted Dirac operator on a compact smooth spin six-manifold this difference is $\operatorname{ind}D_E=\int[\widehat A(TX)\operatorname{ch}(E)]_6$, depending on the chosen bundle. It is not a count of summands in the unprojected adjoint <Cite id="A.36" label="(Candelas et al., 1985)" />.

**IV. Exceptional Embedding**

The commuting $A_2$ and $E_6$ subsystems give the stated exceptional branching, and the block embedding supplies the Standard Model Lie algebra with the computed global kernel for that block map.

Q.E.D.

### 18.5.3.2 Calculation: E8 Root Brackets & Jacobi Check {#18.5.3.2}

:::note[**Verification of Selected Root Brackets from an Integral Lattice Cocycle**]
:::

Verification of the exceptional root brackets and subsystem counts in **Exceptional Branching Chain** <Ref id="18.5.3.1" label="§18.5.3.1" /> is based on the following protocols:

1.  **Root Basis:** The doubled integer and half-integer roots define the 240 root directions. Their coordinates are checked in a chosen integral basis with the associated Gram matrix.
2.  **Bracket Construction:** A lattice cocycle fixes the root-sum signs. Opposite roots give a Cartan bracket, and the Cartan-root commutators come from the Gram pairings.
3.  **Jacobi and Subalgebras:** The test compares cyclic nested brackets on its selected basis triples and counts roots in the prescribed color and weak coordinate subsystems.

```python
"""Test E8 root-lattice brackets, including Cartan terms, on basis triples."""

from collections import Counter
from itertools import combinations, product

import numpy as np


def verify_root_brackets():
    # Doubled Euclidean coordinates keep the half-integer roots integral.
    roots = []
    for i, j in combinations(range(8), 2):
        for first, second in product((-2, 2), repeat=2):
            vector = [0] * 8
            vector[i], vector[j] = first, second
            roots.append(tuple(vector))
    roots.extend(signs for signs in product((-1, 1), repeat=8) if signs.count(-1) % 2 == 0)
    root_ids = {root: i for i, root in enumerate(roots)}
    assert len(root_ids) == 240
    units = 2 * np.eye(8, dtype=int)
    basis = np.array(
        [units[i] - units[i + 1] for i in range(6)]
        + [units[5] + units[6], -np.ones(8, dtype=int)]
    )
    numerators = basis @ basis.T
    assert np.all(numerators % 4 == 0)
    gram = numerators // 4
    coordinates = np.rint(np.linalg.solve(basis.T, np.array(roots).T)).astype(int).T
    assert np.array_equal(coordinates @ basis, roots)
    pairing = coordinates @ gram
    cocycle = np.tril(gram, k=-1) + np.diag(np.diag(gram) // 2)
    signs = 1 - 2 * ((coordinates @ cocycle @ coordinates.T) % 2)
    cartan_start = len(roots)
    brackets = {}
    for i, root in enumerate(roots):
        opposite = root_ids[tuple(-value for value in root)]
        brackets[i, opposite] = tuple(
            (cartan_start + k, -int(value))
            for k, value in enumerate(coordinates[i])
            if value
        )
        for j, other in enumerate(roots):
            target = root_ids.get(tuple(a + b for a, b in zip(root, other)))
            if target is not None:
                brackets[i, j] = ((target, int(signs[i, j])),)
        for k, value in enumerate(pairing[i]):
            if value:
                brackets[cartan_start + k, i] = ((i, int(value)),)
                brackets[i, cartan_start + k] = ((i, -int(value)),)

    def check_jacobi(a, b, c):
        result = Counter()
        for x, y, z in ((a, b, c), (b, c, a), (c, a, b)):
            for inner, coefficient in brackets.get((y, z), ()):
                for outer, factor in brackets.get((x, inner), ()):
                    result[outer] += coefficient * factor
        assert not any(result.values()), (a, b, c)

    checked = 0
    for i, root in enumerate(roots):
        opposite = root_ids[tuple(-value for value in root)]
        for j in range(248):
            check_jacobi(i, opposite, j)
            checked += 1
    # Sample general triples in addition to all triples involving opposite roots.
    for a, b, c in np.random.default_rng(42).integers(0, 248, size=(10000, 3)):
        check_jacobi(a, b, c)
        checked += 1
    a2 = sum(not any(root[3:]) and sum(root[:3]) == 0 for root in roots)
    a1 = sum(not any(root[:3] + root[5:]) and sum(root[3:5]) == 0 for root in roots)
    assert (a2, a1) == (6, 2)
    print("E8 root brackets and selected subalgebras (Section 18.5.3.2)")
    print(f"E8 roots: {len(roots)}")
    print(f"Color A2 roots: {a2}")
    print(f"Weak A1 roots: {a1}")
    print(f"Jacobi basis triples checked: {checked}")


if __name__ == "__main__":
    verify_root_brackets()
```

**Simulation Results:**

```text
E8 root brackets and selected subalgebras (Section 18.5.3.2)
E8 roots: 240
Color A2 roots: 6
Weak A1 roots: 2
Jacobi basis triples checked: 69520
```

**Conclusion:**
The rank-eight enumeration yields 240 vectors of the root norm used in **Self-Duality from Modular S-Invariance** <Ref id="18.4.4.1" label="§18.4.4.1" />. The chosen color and weak subsystems contain six and two roots, and 69,520 selected basis triples satisfy the Jacobi check. The subsystem counts and computed brackets confirm the finite root comparisons used in the embedding proof.

### 18.5.3.3 Type-Theoretic Validation via Lean 4 Core {#18.5.3.3}

:::note[**Lean 4 Encoding of Exceptional Branching Core via Adjoint Dimension Partition and Z6 Kernel Arithmetic**]
:::

Type-theoretic certification of the exact $E_8 \supset E_6 \times SU(3)$ root and adjoint dimension counts, $E_6 \supset SO(10) \times U(1)$ charge neutrality, hypercharge tracelessness, and $\mathbb{Z}_6$ kernel modular arithmetic established in **Exceptional Branching Chain** <Ref id="18.5.3" label="§18.5.3" /> proceeds via the following verification strategy:

1.  **Model:** Exact natural-number and integer arithmetic for the $240$-root and $248$-dimensional adjoint decompositions, $27 = 16 + 10 + 1$ fundamental branching, scaled hypercharge list, and residue classes modulo $6$.
2.  **Certified Claims:** The root partition $6 + 72 + 2 \cdot 3 \cdot (10 + 1 + 16) = 240$ and adjoint sum $78 + 8 + 2 \cdot 27 \cdot 3 = 248$ hold identically; $U(1)$ charges sum to $0$ on the $27$; the cleared hypercharge diagonal is traceless; and $(2 j, -3 j)$ both vanish modulo $6$ if and only if $6 \mid j$.
3.  **Scope Boundary:** This Core module establishes the discrete branching dimensions and modulo-$6$ kernel arithmetic; explicit $E_8$ root-sector filtering and $SU(5)$ complex matrix embeddings are certified in the companion Mathlib module.

```lean
module
public import Init
@[expose] public section

namespace QBD.Ch18

theorem exceptional_root_partition : 6 + 72 + 2*3*(10+1+16) = (240 : Nat) := rfl

theorem exceptional_adjoint_dimensions : 78*1 + 1*8 + 27*3 + 27*3 = (248 : Nat) := rfl

theorem exceptional_fundamental_dimensions : 16+10+1 = (27 : Nat) := rfl

theorem exceptional_charge_neutrality : 16*1 + 10*(-2) + 1*4 = (0 : Int) := rfl

def sixHypercharge : List Int := [-2, -2, -2, 3, 3]

theorem sixHypercharge_traceless : sixHypercharge.sum = 0 := rfl

theorem standardModel_kernel_arithmetic (j : Int) :
    ((3*(2*j)) % 6 = 0 ∧ (2*(-3*j)) % 6 = 0) ∧
      ((2*j) % 6 = 0 ∧ (-3*j) % 6 = 0 ↔ j % 6 = 0) := by omega

theorem standardModel_kernel_residues (j : Int) :
    j % 6 = 0 ∨ j % 6 = 1 ∨ j % 6 = 2 ∨ j % 6 = 3 ∨ j % 6 = 4 ∨ j % 6 = 5 := by omega

end QBD.Ch18
```

**Verification Summary:**

The Lean 4 Core kernel verifies constructively the $240$-root and $248$-adjoint branching counts, $U(1)$ and hypercharge tracelessness, and exact modulo-$6$ kernel arithmetic for the Standard Model embedding. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Exceptional Branching Chain** <Ref id="18.5.3" label="§18.5.3" />.

### 18.5.3.4 Type-Theoretic Validation via Lean 4 and Mathlib {#18.5.3.4}

:::note[**Lean 4 Encoding of Exceptional Branching Chain via Disjoint E8 Root Filtering and SU(5) Standard Model Block Kernel**]
:::

Type-theoretic certification of the disjoint partition of all $240$ $E_8$ roots into $A_2$, $E_6$, and fundamental sectors, traceless hypercharge generator, and exact $\mathbb{Z}_6$ kernel of the $SU(3) \times SU(2) \times U(1) \to SU(5)$ embedding established in **Exceptional Branching Chain** <Ref id="18.5.3" label="§18.5.3" /> proceeds via the following verification strategy:

1.  **Model:** Explicit $240$-element $E_8$ root list partitioned by $A_2$ projection, $5 \times 5$ rational hypercharge matrix, and block-diagonal special unitary $5 \times 5$ complex matrices parametrized by $SU(3) \times SU(2) \times U(1)$.
2.  **Certified Claims:** Filtering the $240$ $E_8$ roots yields exactly $6$ $A_2$ roots, $72$ $E_6$ roots, and disjoint fundamental sectors of exact multiplicities; the hypercharge matrix is traceless; the Standard Model block map lands in $SU(5)$; and its kernel is parametrized injectively by the $6$-th roots of unity in $\mathbb{C}$.
3.  **Scope Boundary:** Root-sector partitioning is verified exhaustively over the $240$ $E_8$ roots; the Standard Model group quotient is certified at the exact complex $SU(5)$ matrix level.

```lean
module
public import QBDMathlib.Ch18.L18_4_5_OrthogonalRankEightSplitting
public import Mathlib.LinearAlgebra.UnitaryGroup
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.Algebra.Group.Submonoid.Operations
@[expose] public section

open Matrix Complex
open scoped ComplexConjugate

namespace QBDMathlib.Ch18

/- Doubled coordinates multiply the first-three A₂ projection by three. -/
def a2Projection (r : List ℤ) : List ℤ :=
  let s := (r.take 3).sum
  (r.take 3).map (fun x => 3*x-s)

def a2Root (r : List ℤ) : Bool :=
  (r.drop 3).all (· == 0) && (r.take 3).sum == 0

def e6Root (r : List ℤ) : Bool := r[0]! == r[1]! && r[1]! == r[2]!

def positiveFundamentalWeights : List (List ℤ) := [[4,-2,-2],[-2,4,-2],[-2,-2,4]]

def branchingSector (w : List ℤ) : List (List ℤ) :=
  e8Roots.filter (fun r => a2Projection r == w)

def branchingCharge (r : List ℤ) : ℤ := -(r.take 3).sum

theorem root_subsystems_count :
    (e8Roots.filter a2Root).length = 6 ∧
    (e8Roots.filter e6Root).length = 72 := by decide +kernel

set_option maxRecDepth 4096 in
set_option maxHeartbeats 2000000 in
theorem exceptional_root_sectors :
    e8Roots.all (fun r => a2Root r || e6Root r ||
      positiveFundamentalWeights.contains (a2Projection r) ||
      positiveFundamentalWeights.contains ((a2Projection r).map Neg.neg)) = true ∧
    positiveFundamentalWeights.all (fun w =>
      (branchingSector w).length == 27 &&
      ((branchingSector w).filter (fun r => branchingCharge r == -2)).length == 10 &&
      ((branchingSector w).filter (fun r => branchingCharge r == 4)).length == 1 &&
      ((branchingSector w).filter (fun r => branchingCharge r == 1)).length == 16 &&
      (branchingSector (w.map Neg.neg)).length == 27) = true := by
  decide +kernel

set_option maxRecDepth 4096 in
set_option maxHeartbeats 2000000 in
theorem exceptional_root_sectors_disjoint :
    e8Roots.all (fun r =>
      (if a2Root r then 1 else 0) + (if e6Root r then 1 else 0) +
      positiveFundamentalWeights.count (a2Projection r) +
      positiveFundamentalWeights.count ((a2Projection r).map Neg.neg) == 1) = true := by
  decide +kernel

theorem e6_root_transitions :
    let q : List ℤ := [1,1,1,1,1,1,1,1]
    let singlet : List ℤ := [0,-2,-2,0,0,0,0,0]
    let vector : List ℤ := [2,0,0,2,0,0,0,0]
    q ∈ e8Roots ∧ e6Root q = true ∧
    singlet ∈ branchingSector [4,-2,-2] ∧ vector ∈ branchingSector [4,-2,-2] ∧
    List.zipWith (· + ·) singlet q ∈ branchingSector [4,-2,-2] ∧
    List.zipWith (· - ·) vector q ∈ branchingSector [4,-2,-2] := by decide +kernel

theorem branching_multiplicities :
    (72+6)*1 + 1*(6+2) + (16+10+1)*3 + (16+10+1)*3 = (248 : ℕ) ∧
    (16*1 + 10*(-2) + 1*4 : ℤ) = 0 :=
  ⟨by decide, QBD.Ch18.exceptional_charge_neutrality⟩

def hypercharge : Matrix (Fin 5) (Fin 5) ℚ := diagonal ![-1/3,-1/3,-1/3,1/2,1/2]

theorem hypercharge_trace : hypercharge.trace = 0 := by
  norm_num [hypercharge, Matrix.trace, Fin.sum_univ_succ]

theorem hypercharge_cleared :
    (6 : ℚ) • hypercharge = diagonal ![-2,-2,-2,3,3] := by
  ext i j
  fin_cases i <;> fin_cases j <;> norm_num [hypercharge]

noncomputable def standardModelBlock (A : Matrix (Fin 3) (Fin 3) ℂ)
    (B : Matrix (Fin 2) (Fin 2) ℂ) (z : ℂ) : Matrix (Fin 3 ⊕ Fin 2) (Fin 3 ⊕ Fin 2) ℂ :=
  fromBlocks ((z^2)⁻¹ • A) 0 0 (z^3 • B)

theorem standardModelBlock_det (A : Matrix (Fin 3) (Fin 3) ℂ)
    (B : Matrix (Fin 2) (Fin 2) ℂ) (z : ℂ) (hz : z ≠ 0)
    (hA : A.det = 1) (hB : B.det = 1) : (standardModelBlock A B z).det = 1 := by
  rw [standardModelBlock, det_fromBlocks_zero₂₁, det_smul, det_smul, hA, hB]
  norm_num
  rw [← pow_mul, ← pow_mul]
  exact inv_mul_cancel₀ (pow_ne_zero _ hz)

theorem standardModelBlock_special_unitary (A : Matrix (Fin 3) (Fin 3) ℂ)
    (B : Matrix (Fin 2) (Fin 2) ℂ) (z : ℂ) (hz : z * conj z = 1)
    (hA : A ∈ specialUnitaryGroup _ ℂ) (hB : B ∈ specialUnitaryGroup _ ℂ) :
    standardModelBlock A B z ∈ specialUnitaryGroup _ ℂ := by
  have hz₀ : z ≠ 0 := by rintro rfl; simp at hz
  obtain ⟨hAU, hAD⟩ := mem_specialUnitaryGroup_iff.mp hA
  obtain ⟨hBU, hBD⟩ := mem_specialUnitaryGroup_iff.mp hB
  have hscale {ι : Type} [Fintype ι] [DecidableEq ι]
      (X : Matrix ι ι ℂ) (c : ℂ) (hc : c * conj c = 1)
      (hX : X ∈ unitaryGroup ι ℂ) : (c • X) * star (c • X) = 1 := by
    rw [star_smul, smul_mul_assoc, mul_smul_comm, smul_smul]
    change (c * conj c) • (X * star X) = _
    rw [hc, one_smul, mem_unitaryGroup_iff.mp hX]
  have h₂ : (z^2)⁻¹ * conj ((z^2)⁻¹) = 1 := by
    rw [map_inv₀, map_pow, ← mul_inv, ← mul_pow, hz, one_pow, inv_one]
  have h₃ : z^3 * conj (z^3) = 1 := by rw [map_pow, ← mul_pow, hz, one_pow]
  refine ⟨?_, standardModelBlock_det A B z hz₀ hAD hBD⟩
  change standardModelBlock A B z ∈ unitaryGroup (Fin 3 ⊕ Fin 2) ℂ
  rw [mem_unitaryGroup_iff, standardModelBlock, star_eq_conjTranspose,
    fromBlocks_conjTranspose, conjTranspose_zero, conjTranspose_zero, fromBlocks_multiply]
  simp only [Matrix.mul_zero, Matrix.zero_mul, add_zero, zero_add, ← star_eq_conjTranspose]
  exact (congrArg₂ (fun X Y => fromBlocks X 0 0 Y)
    (hscale A _ h₂ hAU) (hscale B _ h₃ hBU)).trans fromBlocks_one

theorem standardModelBlock_kernel (A : Matrix (Fin 3) (Fin 3) ℂ)
    (B : Matrix (Fin 2) (Fin 2) ℂ) (z : ℂ) (hz : z ≠ 0)
    (hA : A.det = 1) :
    standardModelBlock A B z = 1 ↔
      A = z^2 • 1 ∧ B = (z^3)⁻¹ • 1 ∧ z^6 = 1 := by
  have hz₂ := pow_ne_zero 2 hz
  have hz₃ := pow_ne_zero 3 hz
  constructor
  · intro h
    rw [standardModelBlock, ← fromBlocks_one] at h
    have ha := congrArg toBlocks₁₁ h
    have hb := congrArg toBlocks₂₂ h
    change (z^2)⁻¹ • A = 1 at ha
    change z^3 • B = 1 at hb
    have ha' : A = z^2 • 1 := by
      rw [← ha, smul_smul, mul_inv_cancel₀ hz₂, one_smul]
    have hb' : B = (z^3)⁻¹ • 1 := by
      rw [← hb, smul_smul, inv_mul_cancel₀ hz₃, one_smul]
    refine ⟨ha', hb', ?_⟩
    rw [ha', det_smul, det_one, mul_one] at hA
    simpa [← pow_mul] using hA
  · rintro ⟨rfl, rfl, _⟩
    rw [standardModelBlock, smul_smul, smul_smul,
      inv_mul_cancel₀ hz₂, mul_inv_cancel₀ hz₃, one_smul, one_smul, fromBlocks_one]

theorem standardModel_six_phases : Nat.card (rootsOfUnity 6 ℂ) = 6 :=
  Complex.card_rootsOfUnity 6

theorem standardModel_primitive_phase :
    IsPrimitiveRoot (exp (2*Real.pi*I/6)) 6 := Complex.isPrimitiveRoot_exp 6 (by decide)

abbrev StandardModelTriple :=
  Matrix (Fin 3) (Fin 3) ℂ × Matrix (Fin 2) (Fin 2) ℂ × ℂˣ

noncomputable def standardModelKernelParam : rootsOfUnity 6 ℂ →* StandardModelTriple where
  toFun z :=
    let t := ((z : ℂˣ) : ℂ)
    (t^2 • 1, (t^3)⁻¹ • 1, z)
  map_one' := by simp
  map_mul' z w := by
    apply Prod.ext
    · change (((z : ℂˣ) : ℂ) * ((w : ℂˣ) : ℂ))^2 • (1 : Matrix (Fin 3) (Fin 3) ℂ) =
        (((z : ℂˣ) : ℂ)^2 • 1) * (((w : ℂˣ) : ℂ)^2 • 1)
      rw [mul_pow, smul_mul_assoc, mul_smul_comm, smul_smul, one_mul]
    · apply Prod.ext
      · change ((((z : ℂˣ) : ℂ) * ((w : ℂˣ) : ℂ))^3)⁻¹ • (1 : Matrix (Fin 2) (Fin 2) ℂ) =
          ((((z : ℂˣ) : ℂ)^3)⁻¹ • 1) * ((((w : ℂˣ) : ℂ)^3)⁻¹ • 1)
        rw [mul_pow, mul_inv, smul_mul_assoc, mul_smul_comm, smul_smul, one_mul]
      · rfl

theorem standardModelKernelParam_injective : Function.Injective standardModelKernelParam := by
  intro z w h
  exact Subtype.ext (congrArg (fun x : StandardModelTriple => x.2.2) h)

/-- The image is the full kernel among determinant-one blocks. -/
theorem standardModelKernelParam_range (x : StandardModelTriple) (hA : x.1.det = 1) :
    x ∈ MonoidHom.mrange standardModelKernelParam ↔ standardModelBlock x.1 x.2.1 (x.2.2 : ℂ) = 1 := by
  have hz : (x.2.2 : ℂ) ≠ 0 := Units.ne_zero _
  rw [standardModelBlock_kernel _ _ _ hz hA]
  constructor
  · rintro ⟨z, rfl⟩
    exact ⟨rfl, rfl, (mem_rootsOfUnity' 6 _).mp z.property⟩
  · rintro ⟨ha, hb, hz6⟩
    exact ⟨⟨x.2.2, (mem_rootsOfUnity' 6 _).mpr hz6⟩,
      Prod.ext ha.symm (Prod.ext hb.symm rfl)⟩

noncomputable def standardModelKernelEquiv :
    Multiplicative (ZMod 6) ≃* MonoidHom.mrange standardModelKernelParam :=
  by
    have he := zmodCyclicMulEquiv (rootsOfUnity.isCyclic ℂ 6)
    rw [standardModel_six_phases] at he
    exact he.trans (MulEquiv.ofBijective standardModelKernelParam.mrangeRestrict
      ⟨fun _ _ h => standardModelKernelParam_injective (congrArg Subtype.val h),
        standardModelKernelParam.mrangeRestrict_surjective⟩)

end QBDMathlib.Ch18
```

**Verification Summary:**

The Lean 4 kernel with Mathlib certifies the disjoint $240$-root $E_8 \supset E_6 \times SU(3)$ partition, hypercharge tracelessness, special-unitarity of the $SU(5)$ block embedding, and its exact $\mathbb{Z}_6$ kernel. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Exceptional Branching Chain** <Ref id="18.5.3" label="§18.5.3" />.

### 18.5.3.5 Commentary: Branching & Chiral Index Generations {#18.5.3.5}

:::info[**Distinction between Adjoint Multiplicities and Chiral Generations in Compactification**]
:::

Explaining the existence of three fermion generations remains one of the central empirical puzzles of elementary particle physics. The multiplicity three in the exceptional branching belongs to a representation of the commuting rank-two algebra. The original ten-dimensional adjoint contains the conjugate branch as well. Merely counting those summands cannot distinguish the number of left-handed families from the number of their conjugates.

The compact manifold, gauge bundle, and any projection data determine which representation components support zero modes. The index measures a signed difference between the two four-dimensional chiralities. A projection can change the surviving content only as specified by its action on those modes. The exceptional branching identifies which components are available for this calculation. Establishing a net family count requires evaluating the multiplicities or their index for a specified compactification, beyond the multiplicity recorded by the rank-two commuting algebra.

---

### 18.5.4 Lemma: Discrete Wilson-Line Symmetry Breaking {#18.5.4}

:::info[**Residual Gauge Symmetry as the Centralizer of the Wilson-Line Holonomy**]
:::

Suppose the compactification uses a flat connection on an internal space with fundamental group $\mathbb Z_m$ and compact connected gauge group $G$. Then its holonomies have finitely many conjugacy classes and the unbroken subgroup for a holonomy $W$ is the centralizer $Z_G(W)$.

### 18.5.4.1 Proof: Discrete Wilson-Line Symmetry Breaking {#18.5.4.1}

:::tip[**Residual Gauge Group as the Centralizer of the Cyclic Holonomy**]
:::

**I. Cyclic Holonomy Classes**

Let $g_0$ generate $\pi_1=\mathbb Z_m$. A holonomy homomorphism $\rho$ has $W=\rho(g_0)$ with $W^m=I$. Conversely each such $W$ defines a map $\rho_W(g_0^j)=W^j$. For any integer $k$ and any $j,h$,

$$
W^{j+km}=W^j(W^m)^k=W^j,\qquad
\rho_W(g_0^jg_0^h)=W^{j+h}=W^jW^h.
$$

This establishes well-definedness and multiplicativity. In the compact connected group $G$, every element is conjugate into a fixed maximal torus $T\cong U(1)^r$. The coordinates of any torus representative of an $m$-torsion element satisfy

$$
W^m=I
\quad\Longleftrightarrow\quad
(e^{i m t_1},\ldots,e^{i m t_r})=(1,\ldots,1)
\quad\Longleftrightarrow\quad
t_j\equiv 2\pi k_j/m\pmod{2\pi},\quad 0\le k_j<m .
$$

There are $m$ possibilities for each coordinate, hence at most $m^r$ conjugacy classes; further conjugacies between representatives can decrease this count. In the exceptional-product branch of **Orthogonal Rank-Eight Lattice Splitting** <Ref id="18.4.5" label="§18.4.5" />, the two independent rank-eight Cartans give $r=8+8=16$, so this construction bounds the number of cyclic classes there by $m^{16}$.

**II. Block Centralizer**

The block subgroup calculation for **Exceptional Branching Chain** <Ref id="18.5.3" label="§18.5.3" /> uses unit determinants on block matrices. In the $SU(3)$ example, $W=\operatorname{diag}(-1,-1,1)$ obeys $W^m=\operatorname{diag}((-1)^m,(-1)^m,1)$ and thus defines a $\mathbb Z_m$ holonomy precisely for even $m$. Let $U=\begin{pmatrix}A&b\\c&d\end{pmatrix}$ be a candidate transformation in its $2+1$ eigenspace decomposition. Then

$$
WU-UW=\begin{pmatrix}0&-2b\\2c&0\end{pmatrix}=0
\quad\Longleftrightarrow\quad b=c=0.
$$

For a block diagonal solution, the ambient group conditions reduce exactly to

$$
U^\dagger U=\operatorname{diag}(A^\dagger A,|d|^2)=I_3,\qquad
\det U=\det(A)d=1 .
$$

Conversely any $A\in U(2)$ and $d\in U(1)$ satisfying that determinant relation gives a block diagonal element commuting with $W$. The subgroup is $S(U(2)\times U(1))$.

**III. Generator Centralizers**

For a flat connection a parallel gauge transformation with value $u$ in a fixed frame at a base point must take the value $P_\gamma uP_\gamma^{-1}$ after transport along a path $\gamma$. If $\gamma,\gamma'$ end at the same point, equality of the two candidate values is equivalent to

$$
P_\gamma uP_\gamma^{-1}=P_{\gamma'}uP_{\gamma'}^{-1}
\quad\Longleftrightarrow\quad
(P_{\gamma'}^{-1}P_\gamma)u=u(P_{\gamma'}^{-1}P_\gamma).
$$

Here $P_{\gamma'}^{-1}P_\gamma$ is the holonomy of the based loop formed by $\gamma$ and the reverse of $\gamma'$. Thus the transport defines a single-valued parallel transformation precisely when $u$ commutes with the holonomy image. For a generator $g_a$ let $h=\rho(g_a)$. The equality $uh=hu$ implies $h^{-1}u=uh^{-1}$ by multiplying on both sides by $h^{-1}$. For a word $h_1\cdots h_\ell$ of generator images and inverses, let $P_j=h_1\cdots h_j$ with $P_0=I$. The statement $uP_j=P_ju$ holds at $j=0$. If it holds for a prefix with $j<\ell$, then $uP_{j+1}=(uP_j)h_{j+1}=P_j(uh_{j+1})=P_jh_{j+1}u=P_{j+1}u$. Induction gives commutation with the entire word. Necessity follows by testing each generator. Thus

$$
C_G(\rho(\pi_1))=\bigcap_a C_G(\rho(g_a)),\qquad
C_G(\rho(\mathbb Z_m))=C_G(W).
$$

**IV. Residual Gauge Group**

Cyclic holonomies have finitely many classes up to conjugacy, and the residual gauge group of each is the centralizer of its generator image.

Q.E.D.

### 18.5.4.2 Type-Theoretic Validation via Lean 4 and Mathlib {#18.5.4.2}

:::note[**Lean 4 Encoding of Discrete Wilson-Line Symmetry Breaking via Torsion Holonomy and SU(3) Block Centralizer**]
:::

Type-theoretic certification of the cyclic torsion holonomy periodicity, finite $m^r$ torus torsion count, exact $SU(3)$ centralizer characterization of a $\mathbb{Z}_2$ Wilson line, and generator-set centralizer reduction established in **Discrete Wilson-Line Symmetry Breaking** <Ref id="18.5.4" label="§18.5.4" /> proceeds via the following verification strategy:

1.  **Model:** Group homomorphisms $\rho : G \to H$ on torsion elements, $r$-fold families of $m$-th roots of unity, and the diagonal order-$2$ matrix $W \in SU(3)$ acting on $3 \times 3$ complex block matrices.
2.  **Certified Claims:** Torsion relations $g^m = 1$ propagate to $\rho(g)^m = 1$ with $m$-periodic powers; there are exactly $m^r$ order-$m$ holonomies on an $r$-generator torus; $W \in SU(3)$ has exact order $2$ and commutes with $U$ if and only if $U$ is $2 \oplus 1$ block-diagonal with $A \in U(2)$, $d \in U(1)$, and $\det(A)\det(d) = 1$; and centralizing a homomorphism image is equivalent to commuting with the images of a generating set.
3.  **Scope Boundary:** The explicit block centralizer is certified for the order-$2$ diagonal Wilson line in $SU(3)$; generator centralizer reduction holds for arbitrary groups.

```lean
module
public import QBDMathlib.Ch18.L18_5_3_ExceptionalBranchingChain
public import Mathlib.GroupTheory.Subgroup.Centralizer
@[expose] public section

open Complex Matrix

namespace QBDMathlib.Ch18

theorem cyclic_holonomy {G H : Type*} [Group G] [Group H]
    (ρ : G →* H) (g : G) (m : ℕ) (hg : g^m = 1) :
    ρ g ^ m = 1 := by rw [← map_pow, hg, map_one]

theorem cyclic_holonomy_word {G : Type*} [Group G] (W : G) (m : ℕ) (hW : W^m = 1)
    (j k : ℤ) : W^(j + k*m) = W^j := by
  rw [zpow_add, mul_comm k, zpow_mul]
  simp [hW]

theorem torus_torsion_card (m r : ℕ) [NeZero m] :
    Nat.card (Fin r → rootsOfUnity m ℂ) = m^r := by
  rw [Nat.card_pi]
  rw [Finset.prod_const, Finset.card_univ, Fintype.card_fin, Complex.card_rootsOfUnity]

def wilsonW : Matrix (Fin 2 ⊕ Fin 1) (Fin 2 ⊕ Fin 1) ℂ :=
  diagonal (Sum.elim (fun _ => -1) (fun _ => 1))

theorem wilsonW_special_unitary : wilsonW ∈ specialUnitaryGroup (Fin 2 ⊕ Fin 1) ℂ := by
  rw [mem_specialUnitaryGroup_iff, mem_unitaryGroup_iff]
  constructor
  · simp only [wilsonW, star_eq_conjTranspose, diagonal_conjTranspose, diagonal_mul_diagonal]
    rw [← diagonal_one]
    congr 1
    funext i
    cases i <;> simp
  · simp [wilsonW, det_diagonal, Fintype.prod_sum_type]

theorem wilsonW_power (m : ℕ) :
    wilsonW ^ m = 1 ↔ Even m := by
  rw [wilsonW, diagonal_pow]
  constructor
  · intro h
    have hh := congrFun (congrFun h (Sum.inl (0 : Fin 2))) (Sum.inl (0 : Fin 2))
    exact (neg_one_pow_eq_one_iff_even (by norm_num : (-1 : ℂ) ≠ 1)).mp (by simpa using hh)
  · intro hm
    ext i j
    cases i <;> cases j <;> simp [Matrix.one_apply, diagonal_apply, hm.neg_one_pow]

def wilsonBlock (A : Matrix (Fin 2) (Fin 2) ℂ) (d : Matrix (Fin 1) (Fin 1) ℂ) :
    Matrix (Fin 2 ⊕ Fin 1) (Fin 2 ⊕ Fin 1) ℂ := fromBlocks A 0 0 d

theorem wilson_commutes_iff_blocks (U : Matrix (Fin 2 ⊕ Fin 1) (Fin 2 ⊕ Fin 1) ℂ) :
    Commute wilsonW U ↔ ∃ A d, U = wilsonBlock A d := by
  constructor
  · intro h
    refine ⟨U.toBlocks₁₁, U.toBlocks₂₂, ?_⟩
    ext i j
    have he := congrFun (congrFun h.eq i) j
    rw [wilsonW, diagonal_mul, mul_diagonal] at he
    cases i <;> cases j <;> simp [wilsonBlock, toBlocks₁₁, toBlocks₂₂] at he ⊢
    · linear_combination -he / 2
    · linear_combination he / 2
  · rintro ⟨A, d, rfl⟩
    change wilsonW * wilsonBlock A d = wilsonBlock A d * wilsonW
    ext i j
    rw [wilsonW, diagonal_mul, mul_diagonal]
    cases i <;> cases j <;> simp [wilsonBlock]

theorem wilson_block_unitary_determinant
    (A : Matrix (Fin 2) (Fin 2) ℂ) (d : Matrix (Fin 1) (Fin 1) ℂ) :
    wilsonBlock A d ∈ specialUnitaryGroup (Fin 2 ⊕ Fin 1) ℂ ↔
      A ∈ unitaryGroup (Fin 2) ℂ ∧ d ∈ unitaryGroup (Fin 1) ℂ ∧ A.det * d.det = 1 := by
  rw [mem_specialUnitaryGroup_iff, mem_unitaryGroup_iff, mem_unitaryGroup_iff,
    mem_unitaryGroup_iff, wilsonBlock, det_fromBlocks_zero₂₁]
  simp only [star_eq_conjTranspose, fromBlocks_conjTranspose, conjTranspose_zero,
    fromBlocks_multiply, Matrix.mul_zero, Matrix.zero_mul, add_zero, zero_add]
  rw [← fromBlocks_one]
  constructor
  · rintro ⟨h, hd⟩
    exact ⟨congrArg toBlocks₁₁ h, congrArg toBlocks₂₂ h, hd⟩
  · rintro ⟨hA, hd, hdet⟩
    rw [hA, hd]
    exact ⟨rfl, hdet⟩

theorem centralizer_of_generators {G H : Type*} [Group G] [Group H]
    (ρ : G →* H) (S : Set G) (hS : Subgroup.closure S = ⊤) (u : H) :
    u ∈ Subgroup.centralizer (Set.range ρ) ↔ ∀ g ∈ S, Commute (ρ g) u := by
  constructor
  · intro h g _
    exact (Subgroup.mem_centralizer_iff.mp h) _ ⟨g, rfl⟩
  · intro h
    rw [Subgroup.mem_centralizer_iff]
    rintro _ ⟨g, rfl⟩
    have hp : Subgroup.closure S ≤ (Subgroup.centralizer {u}).comap ρ := by
      apply (Subgroup.closure_le _).mpr
      intro x hx
      exact Subgroup.mem_centralizer_iff.mpr (by
        intro y hy
        rw [Set.mem_singleton_iff.mp hy]
        exact (h x hx).eq.symm)
    exact ((Subgroup.mem_centralizer_iff.mp (hp (by simp [hS] : g ∈ Subgroup.closure S))) u
      (Set.mem_singleton u)).symm

end QBDMathlib.Ch18
```

**Verification Summary:**

The Lean 4 kernel with Mathlib verifies cyclic torsion holonomy, the $m^r$ torus holonomy count, exact $S(U(2) \times U(1))$ block-centralizer breaking in $SU(3)$, and generator-level centralizer reduction. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Discrete Wilson-Line Symmetry Breaking** <Ref id="18.5.4" label="§18.5.4" />.

### 18.5.4.3 Diagram: Exceptional Branching and Holonomy {#18.5.4.3}

:::note[**Gauge Algebra Selection through Subgroup Restriction and Holonomy Centralizers**]
:::

```text
    STAGE I: EXCEPTIONAL BRANCHING          STAGE II: DISCRETE HOLONOMY
    ------------------------------          ---------------------------
            +---------------+                +-----------------------+
            | One E8 Factor |                | Flat Holonomy Maps    |
            +-------+-------+                | rho : pi_1(X) -> G    |
                    |                        +-----------+-----------+
       +------------+------------+                       |
       |            |            |                       v
       v            v            v            Holonomy Images {W_j}
     A2 (6)      E6 (72)     Mixed (162)                 |
    SU(3)       E6 factor   (27,3)+(27*,3*)   Centralizer Condition:
                                 |                g W_j = W_j g
                         restrict E6 -> Spin(10)xU(1)    |
                                 v                       v
                       27 -> 16_+1 + 10_-2 + 1_+4   +------------+
                                 |                  | Intersect  |
                         restrict to SU(5)          |  Z_G(W_j)  |
                                 v                  +-----+------+
                          10 + 5-bar + 1                  |
                                 |                        v
                        block embedding (3+2)    Unbroken Subgroup
                                 v               (Net chirality set
                         S(U(3) x U(2))           by Dirac index)
                      (SU(3)xSU(2)xU(1))/Z6
```

### 18.5.4.4 Commentary: Code of the Constants {#18.5.4.4}

:::info[**Selection of the Surviving Gauge Group from Discrete Wilson-Line Holonomy**]
:::

Internal compactified dimensions can support nontrivial fundamental groups, allowing a flat gauge potential to develop holonomy around a noncontractible loop. A finite cyclic group makes that choice discrete up to conjugacy. In a maximal torus the allowed eigenangles are constrained by the order of the loop. This restriction concerns the possible flat connections rather than the value of every low-energy parameter.

Parallel transport fixes a repeated-eigenvalue block as a whole, permitting rotations within it subject to the original gauge-group constraints. An off-block entry instead mixes eigenspaces with different transported phases and fails to commute with the holonomy. For several loop generators the allowed transformations must satisfy each condition. This determines the residual group from the chosen flat connection, while the physical couplings also depend on the compact metric and gauge kinetic data.

---

### 18.5.5 Proof: Heterotic Anomalies & Gauge Embedding {#18.5.5}

:::tip[**Anomaly and Gauge Conclusions through Descent, Branching, and Holonomy**]
:::

**I. Local Variation**

The two-form term uses the matched descent normalization of **Green-Schwarz 10D Anomaly Factorization** <Ref id="18.5.2" label="§18.5.2" />. For the represented semisimple ten-dimensional theory, the two variations have opposite coefficients multiplying the same descended form:

$$
\delta\Gamma_{\text{1-loop}}+\delta S_{\text{GS}}
=\kappa\int X_2^{(1)}\wedge X_8-\kappa\int X_2^{(1)}\wedge X_8=0 .
$$

**II. Subgroup and Compactification Data**

The embedding of the Standard Model algebra uses the exceptional branching in **Exceptional Branching Chain** <Ref id="18.5.3" label="§18.5.3" />. The surviving group for the specified holonomy follows the centralizer calculation in **Discrete Wilson-Line Symmetry Breaking** <Ref id="18.5.4" label="§18.5.4" />.

**III. Unbroken Algebra and Index**

If $g_j$ generate the fundamental group, an element of the gauge group commutes with the whole holonomy image exactly when it commutes with each $\rho(g_j)$. Commuting with a generator also commutes with its inverse and with any product of generators. Hence

$$
G_{\text{unbroken}}=C_G(\rho(\pi_1))=\bigcap_j C_G(\rho(g_j)).
$$

For each $W_j=\rho(g_j)$, the condition is $W_j u W_j^{-1}=u$. If $u(t)$ lies in the common centralizer with $u(0)=I$ and $u'(0)=X$, differentiation gives $\operatorname{Ad}(W_j)X=X$. Conversely, if all these linear equations hold, then $W_j e^{tX}W_j^{-1}=e^{t\operatorname{Ad}(W_j)X}=e^{tX}$ for every $j$ and $t$. This identifies the surviving Lie algebra as $\bigcap_j\ker(\operatorname{Ad}(W_j)-I)$. Its representation content alone leaves net chirality to the index of the chosen compactification.

**IV. Anomaly and Embedding Conclusions**

The admitted ten-dimensional spectrum has a cancelable local perturbative anomaly. Its $E_8$ branch contains the specified Standard Model Lie algebra through the distinct subgroup restriction.

Q.E.D.

### 18.5.5.1 Example: Wilson Lines of Order Two in SU(5) {#18.5.5.1}

:::tip[**Different Unbroken Algebras from Holonomies of the Same Order**]
:::

**I. A Cyclic Holonomy in the Gauge Subgroup**

Restrict attention to the $SU(5)$ subgroup in the exceptional branching chain (**Exceptional Branching Chain** <Ref id="18.5.3" label="§18.5.3" />). Take a flat connection with fundamental group $\mathbb Z_2$ and assign its generator the matrix

$$
W=\operatorname{diag}(1,1,1,-1,-1).
$$

The two negative entries give determinant one and $W^2=I_5$. For a matrix unit $E_{ij}$ and diagonal entries $w_i$, conjugation gives $WE_{ij}W^{-1}=w_iw_j^{-1}E_{ij}$. Thus $E_{12}$ survives and $E_{14}$ changes sign. The same signs act on the real Lie algebra generators $E_{ij}-E_{ji}$ and $\mathrm i(E_{ij}+E_{ji})$ for $i<j$.

**II. Counting the Surviving Generators**

Only entries within an eigenspace commute with $W$ (**Discrete Wilson-Line Symmetry Breaking** <Ref id="18.5.4" label="§18.5.4" />). The centralizer consists of blocks $A\in U(3)$ and $B\in U(2)$ with $\det A\det B=1$. The determinant condition removes one real dimension,

$$
\dim S(U(3)\times U(2))=3^2+2^2-1=12 .
$$

The traceless generators within the blocks contribute eight and three dimensions. The remaining direction is $\mathrm i\operatorname{diag}(2,2,2,-3,-3)$, whose trace vanishes since $3\cdot2-2\cdot3=0$. This gives the Standard Model Lie algebra inside the chosen subgroup. The six cross-block pairs account for the other twelve real directions of $\mathfrak{su}(5)$.

**III. Changing Only the Multiplicities**

Keep the same fundamental group and take $\widetilde W=\operatorname{diag}(1,-1,-1,-1,-1)$. Again the determinant is one and the order is two. Now $E_{12}$ changes sign while $E_{24}$ survives. The surviving dimension becomes

$$
\dim S(U(1)\times U(4))=1^2+4^2-1=16 .
$$

The two holonomies have different eigenvalue multiplicities and hence belong to distinct conjugacy classes. Their common order alone cannot select the unbroken algebra. The count concerns only the $SU(5)$ sector and leaves the full exceptional centralizer and the compactification index undetermined.

### 18.5.5.2 Type-Theoretic Validation via Lean 4 and Mathlib {#18.5.5.2}

:::note[**Lean 4 Encoding of Heterotic Anomalies & Gauge Embedding via Unified Factorization, SU(5) Embedding, and Wilson-Line Centralizer**]
:::

Type-theoretic certification of the simultaneous certification of $E_8 \times E_8$ Green-Schwarz anomaly factorization and descent, $SU(5)$ Standard Model block embedding, and $S(U(2) \times U(1))$ Wilson-line residual gauge symmetry established in **Heterotic Anomalies & Gauge Embedding** <Ref id="18.5.1" label="§18.5.1" /> proceeds via the following verification strategy:

1.  **Model:** The combined rational $E_8 \times E_8$ $12$-form anomaly polynomial, complex $SU(5)$ Standard Model block matrices, and $SU(3)$ $\mathbb{Z}_2$ Wilson-line centralizer.
2.  **Certified Claims:** At $n = 496$, the $E_8 \times E_8$ anomaly polynomial factorizes identically into $X_4 X_8 / 768$ with vanishing descent sum while the Standard Model block map lands in $SU(5)$; and the residual gauge group commuting with the order-$2$ Wilson line in $SU(3)$ is characterized identically by $2 \oplus 1$ special unitary blocks.
3.  **Scope Boundary:** The unified theorem assembles the verified anomaly-factorization, group-embedding, and Wilson-line centralizer results into a single closed certificate.

```lean
module
public import QBDMathlib.Ch18.L18_5_2_GreenSchwarzFactorization
public import QBDMathlib.Ch18.L18_5_4_DiscreteWilsonLineBreaking
@[expose] public section

open Matrix
open scoped ComplexConjugate

namespace QBDMathlib.Ch18

/-- Anomaly factorization, cancellation of the descended variation, and the
block embedding and global kernel for the indicated heterotic branch. -/
theorem heterotic_anomalies_and_embedding (r₂ r₄ r₆ u v ω : ℚ)
    (A : Matrix (Fin 3) (Fin 3) ℂ) (B : Matrix (Fin 2) (Fin 2) ℂ)
    (z : ℂ) (hz : z * conj z = 1)
    (hA : A ∈ specialUnitaryGroup _ ℂ) (hB : B ∈ specialUnitaryGroup _ ℂ) :
    anomaly12 496 r₂ r₄ r₆ (u+v) (u^2/100+v^2/100) (u^3/7200+v^3/7200) =
      greenSchwarz4 r₂ (u+v)*greenSchwarz8 r₂ r₄ (u+v) (u^2/100+v^2/100)/768 ∧
    (1/768 : ℚ) • (ω * greenSchwarz8 r₂ r₄ (u+v) (u^2/100+v^2/100)) +
      ((-1/768 : ℚ) • ω) * greenSchwarz8 r₂ r₄ (u+v) (u^2/100+v^2/100) = 0 ∧
    standardModelBlock A B z ∈ specialUnitaryGroup _ ℂ ∧
    (standardModelBlock A B z = 1 ↔ A = z^2 • 1 ∧ B = (z^3)⁻¹ • 1 ∧ z^6 = 1) := by
  have hz₀ : z ≠ 0 := by rintro rfl; simp at hz
  exact ⟨e8_pair_anomaly_factorization r₂ r₄ r₆ u v, greenSchwarz_descent _ _,
    standardModelBlock_special_unitary A B z hz hA hB,
    standardModelBlock_kernel A B z hz₀ (mem_specialUnitaryGroup_iff.mp hA).2⟩

theorem wilson_residual_special_unitary (U : Matrix (Fin 2 ⊕ Fin 1) (Fin 2 ⊕ Fin 1) ℂ) :
    (U ∈ specialUnitaryGroup _ ℂ ∧ Commute wilsonW U) ↔
      ∃ A d, U = wilsonBlock A d ∧ A ∈ unitaryGroup (Fin 2) ℂ ∧
        d ∈ unitaryGroup (Fin 1) ℂ ∧ A.det * d.det = 1 := by
  constructor
  · rintro ⟨hU, hC⟩
    obtain ⟨A, d, rfl⟩ := (wilson_commutes_iff_blocks U).mp hC
    exact ⟨A, d, rfl, (wilson_block_unitary_determinant A d).mp hU⟩
  · rintro ⟨A, d, rfl, h⟩
    exact ⟨(wilson_block_unitary_determinant A d).mpr h,
      (wilson_commutes_iff_blocks _).mpr ⟨A, d, rfl⟩⟩

end QBDMathlib.Ch18
```

**Verification Summary:**

The Lean 4 kernel with Mathlib unites $E_8 \times E_8$ Green-Schwarz anomaly cancellation, $SU(5)$ Standard Model block embedding, and $\mathbb{Z}_2$ Wilson-line centralizer breaking into a single machine-checked certificate. The Lean 4 kernel accepts all closed proof terms using only standard axioms, certifying the formal claims of **Heterotic Anomalies & Gauge Embedding** <Ref id="18.5.1" label="§18.5.1" />.

---

### 18.5.Z Implications and Synthesis {#18.5.Z}

:::note[**Anomaly Cancellation and Standard Model Architecture**]
:::

The three pillars of **Heterotic Anomalies & Gauge Embedding** <Ref id="18.5.1" label="§18.5.1" /> carry the $E_8 \times E_8$ lattice from worldsheet consistency to four-dimensional gauge architecture. Inside **Green-Schwarz 10D Anomaly Factorization** <Ref id="18.5.2" label="§18.5.2" />, exact adjoint trace identities eliminate the irreducible sixth-order curvature and gauge terms and factorize the twelve-form anomaly polynomial into $X_4 \wedge X_8$, allowing the two-form $B$-field counterterm to cancel local ten-dimensional anomalies completely for both $E_8 \times E_8$ and $SO(32)$. Moving to four-dimensional particle content, **Exceptional Branching Chain** <Ref id="18.5.3" label="§18.5.3" /> and its root-bracket Jacobi calculation embed the Standard Model algebra cleanly along $\mathfrak{e}_8 \supset \mathfrak{e}_6 \oplus \mathfrak{su}(3) \supset \mathfrak{so}(10) \oplus \mathfrak{u}(1) \supset \mathfrak{su}(5) \supset \mathfrak{g}_{\mathrm{SM}}$, while **Discrete Wilson-Line Symmetry Breaking** <Ref id="18.5.4" label="§18.5.4" /> computes the exact unbroken gauge subgroup as the common centralizer of specified holonomies.

Keeping these three mathematical operations cleanly distinct prevents formal representation counts from being conflated with topological chirality. Anomaly factorization certifies ten-dimensional quantum consistency; adjoint branching supplies the complete algebraic home for Standard Model quarks, leptons, and their conjugates in balanced pairs; and discrete Wilson-line centralizers break the grand unified group without introducing extra light Higgs fields, while the net number of chiral generations belongs squarely to the Dirac index of the internal compactification bundle.

With worldsheet tension, T-duality, chiral critical dimensions, modular $E_8 \times E_8$ selection, anomaly cancellation, and Standard Model embedding locked together, the string limit of Part 3 reaches completion. We now assemble the Formal Synthesis of Chapter 18 and close Part 3, transitioning from the deductive architecture of the spacetime stage to the cosmological and astrophysical predictions of Part 4.

---

## 18.6 Formal Synthesis {#18.6}

:::note[**End of Chapter 18**]
:::

The structural bedrock of Chapter 18 derives relativistic string mechanics from the discrete evolution of topological defects. Sweeping a localized braid through successive graph rewrites builds a causal tube whose auxiliary cell metric eliminates cleanly and whose calibrated update costs converge to the Nambu-Goto worldsheet action of tension $T_0$ under **Action Equivalence (Nambu-Goto)** <Ref id="18.1.2" label="§18.1.2" /> alongside two-sided linear flux-tube confinement bounds. Compactifying a spatial direction swaps kinetic momentum and topological winding identically under reciprocal radius inversion, while balancing bosonic and RNS matter against their respective ghost systems locks BRST nilpotency at $D_L = 26$ and $D_R = 10$ under **Chiral Critical Dimensions** <Ref id="18.3.1" label="§18.3.1" /> together with level matching and the tachyon-free GSO projection.

Dynamic enforcement of one-loop modular covariance and spacetime anomaly cancellation converts the sixteen excess left-moving modes into the unified gauge architecture of high-energy physics. Modular $T$- and $S$-invariance force an even self-dual rank-sixteen momentum lattice, and an orthogonal rank-eight integral split uniquely selects $\Gamma_8 \oplus \Gamma_8$ inside **Emergence of the E8 x E8 Lattice (Genus-One)** <Ref id="18.4.2" label="§18.4.2" />, with Eisenstein theta series and Dedekind eta factors canceling all worldsheet modular phases. In target spacetime, **Heterotic Anomalies & Gauge Embedding** <Ref id="18.5.1" label="§18.5.1" /> factorizes the ten-dimensional anomaly polynomial for exact Green-Schwarz cancellation, traces the maximal $E_8$ branching chain directly to $\mathfrak{g}_{\mathrm{SM}} = \mathfrak{su}(3) \oplus \mathfrak{su}(2) \oplus \mathfrak{u}(1)$, and computes discrete Wilson-line centralizers while keeping net four-dimensional chirality anchored to the Dirac index of the compactification bundle.

Having built the rules in Part 1, identified the players in Part 2, and constructed the stage in Part 3, the deductive architecture of the emergent physical background stands complete. A discrete network of causal relations weaves itself into smooth Lorentzian geometry, links distant regions across bi-metric entanglement bridges without breaking causality, encodes bulk horizons and linearized Einstein gravity holographically on its boundary, and resolves propagating topological defects into anomaly-free heterotic strings. Space, time, gravity, and unified gauge fields stand revealed as interlocking facets of one coherent computational substrate.

We now pivot from mathematical construction of the stage to physical predictions on cosmic scales. Turning to **Chapter 19**, which opens **Part 4: The Output**, we apply this geometric and thermodynamic machinery to the early universe, confronting cosmic inflation, primordial nucleosynthesis, and dark-sector relics directly against observation.

---

### Table of Symbols

| Symbol | Description | Context / First Used |
| :--- | :--- | :--- |
| $\mathcal T$ | Causal-tube worldsheet mesh | [§18.1.1](/monograph/stage/worldsheets/18.1/#18.1.1) |
| $T_0$ | Worldsheet tension | [§18.1.2](/monograph/stage/worldsheets/18.1/#18.1.2) |
| $w_{\mathrm{wind}}$ | Winding number, written $w$ in compact-circle formulas | [§18.2.1](/monograph/stage/worldsheets/18.2/#18.2.1) |
| $\beta_H$ | Thermal instability threshold | [§18.2.5](/monograph/stage/worldsheets/18.2/#18.2.5) |
| $\Gamma_{\mathrm{int}}$ | Internal momentum lattice | [§18.4.1](/monograph/stage/worldsheets/18.4/#18.4.1) |
| $Y_{\mathrm{SM}}$ | Hypercharge generator | [§18.5.3.1](/monograph/stage/worldsheets/18.5/#18.5.3.1) |

---

### Conclusion to Part 3: The Architecture of the Stage

Part 3 answers a foundational question of modern physics: how can a discrete relational graph produce smooth spacetime, gravitational curvature, holographic horizons, and unified gauge strings without postulating a pre-existing continuum background? Across Chapters 11 through 17, path costs, mesoscopic volume measures, and rewrite foliations assemble the classical Lorentzian manifold and its linearized gravitational dynamics directly from causal connectivity.

Entanglement and holography then bind geometry permanently to quantum information. Bi-metric screening keeps sparse topological bridges hidden from macroscopic geodesics even as Bell stabilizers saturate the Tsirelson bound, optimal transport contracts across minimal throats, and no-signaling marginals police both teleportation and delayed-choice quantum erasure. Scaling that interface to entire boundaries turns causal tensor networks into Ryu-Takayanagi minimal surfaces, caps horizon entropy at $A/(4\ell_P^2)$ via calibrated binary plaquettes, shields bulk algebras through entanglement-wedge error correction, and locks the boundary entanglement first law directly to the linearized Einstein equations.

Finally, propagating topological defects sweep out calibrated causal tubes whose continuum limit recovers the Nambu-Goto string action, T-duality, chiral critical dimensions $D_L = 26$ and $D_R = 10$, modular $E_8 \times E_8$ unification, Green-Schwarz anomaly cancellation, and Standard Model gauge embedding. With the stage fully built and its symmetries secured, Part 4 puts the entire framework to the cosmological test, beginning with the physics of the early universe in Chapter 19.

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

#### `QBD.Ch18.Defs` (`code/lean/QBD/Ch18/Defs.lean`)

```lean
module
public import Init
public import QBD.Core.Walk
@[expose] public section

namespace QBD.Ch18

/-- Directed paths are core walks on the graph with adjacency `edge`. -/
abbrev DirectedPath {V : Type u} (edge : V → V → Prop) (a b : V) := Walk ⟨edge⟩ a b

def pathAction (μ : Nat) (p : DirectedPath edge s t) : Nat := μ * p.length

inductive Diamond
  | s | u | v | t
  deriving DecidableEq

def diamond : Diamond → Diamond → Nat
  | .s, .u | .s, .v | .u, .t | .v, .t => 1
  | _, _ => 0

def diamondMul (A B : Diamond → Diamond → Nat) (i j : Diamond) : Nat :=
  A i .s * B .s j + A i .u * B .u j + A i .v * B .v j + A i .t * B .t j

def chargeSwap (p : Int × Int) : Int × Int := (p.2, p.1)

def cutoff (K : Nat) (p : Int × Int) : Prop :=
  p.1.natAbs ≤ K ∧ p.2.natAbs ≤ K

/-- Residues are indexed from rank one, as in the even Clifford table. -/
def cliffordResidue (n : Nat) : Nat :=
  match n with
  | 0 => 1
  | 1 => 2
  | 2 | 3 => 4
  | _ => 8

def cliffordDim (N : Nat) : Nat :=
  if N = 0 then 0 else 16 ^ ((N - 1) / 8) * cliffordResidue ((N - 1) % 8)

def ghostCharge (weight : Int) : Int := -2 * (6 * weight^2 - 6 * weight + 1)

def bosonicAnomaly (c a m : Int) : Int :=
  (c - 26) * (m^3 - m) + 24 * (a - 1) * m

/-- Twice the commuting ghost charge at weight k/2. -/
def twiceSuperghostCharge (k : Int) : Int := 6 * k^2 - 12 * k + 4

def nsParityProjector (fermions : Nat) (x : Int) : Int :=
  if fermions % 2 = 1 then x else 0

end QBD.Ch18
```

#### `QBD.Ch18` (`code/lean/QBD/Ch18.lean`)

```lean
module

public import QBD.Ch18.Defs
public import QBD.Ch18.L18_1_3_DirectedPathCore
public import QBD.Ch18.L18_2_6_TDualityInvolutionCore
public import QBD.Ch18.L18_3_2_CliffordPeriodicityCore
public import QBD.Ch18.L18_3_4_BRSTPolynomialCore
public import QBD.Ch18.L18_3_7_LevelMatchingCore
public import QBD.Ch18.L18_4_4_ADERootRatioCore
public import QBD.Ch18.L18_5_3_ExceptionalBranchingCore
```

#### `QBDMathlib.Ch18.Defs` (`code/lean-mathlib/QBDMathlib/Ch18/Defs.lean`)

```lean
module
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.NormNum
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import QBD.Ch18
@[expose] public section

open scoped BigOperators

namespace QBDMathlib.Ch18

noncomputable section

def pLeft (R α n w : ℝ) : ℝ := n / R + w * R / α

def pRight (R α n w : ℝ) : ℝ := n / R - w * R / α

def compactMass (R α n w : ℝ) : ℝ := (n / R)^2 + (w * R / α)^2

def massSquared (R α n w left right : ℝ) : ℝ :=
  compactMass R α n w + 2 / α * (left + right)

abbrev SymmetricMetric := ℝ × ℝ × ℝ

namespace SymmetricMetric

def det (h : SymmetricMetric) : ℝ := h.1 * h.2.2 - h.2.1^2

def scale (c : ℝ) (h : SymmetricMetric) : SymmetricMetric :=
  (c * h.1, c * h.2.1, c * h.2.2)

def contraction (h g : SymmetricMetric) : ℝ :=
  h.1 * g.1 + 2 * h.2.1 * g.2.1 + h.2.2 * g.2.2

def inverse (h : SymmetricMetric) : SymmetricMetric :=
  (h.2.2 / h.det, -h.2.1 / h.det, h.1 / h.det)

def entry (h : SymmetricMetric) (i j : Fin 2) : ℝ :=
  if i = 0 then (if j = 0 then h.1 else h.2.1) else (if j = 0 then h.2.1 else h.2.2)

end SymmetricMetric

def polyakov (T : ℝ) (h g : SymmetricMetric) : ℝ :=
  -T / 2 * Real.sqrt (-h.det) * h.inverse.contraction g

end

end QBDMathlib.Ch18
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

{/* LEAN-LIBRARY-DEPENDENCIES:END */}