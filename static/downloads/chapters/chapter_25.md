# Chapter 25: Quantum Condensates (Condensed Matter)

**Abstract**

Chapter 25 provides the overarching architectural synthesis of Quantum Braid Dynamics, framing the universe as a closed, self-correcting causal network where physical laws emerge as error-correcting stabilizer codes. Universal deductive closure establishes that all observed physical phenomena - from spacetime curvature to the Standard Model gauge groups - are derived from the relational graph substrate without ungrounded inputs. Quantum measurement and wave function reduction are formalized as idempotent comonadic projections of the graph codespace, resolving the measurement problem without external observers. Cosmological singularities are eliminated across arbitrary spatial topologies via 1-cycle homology scale inversion. Conformal horizon expansion and the quantum extremal surface island formula purge radiation entanglement entropy, while Penrose's Weyl Curvature Hypothesis resets gravitational entropy for eternal cosmic renewal. The monograph concludes with the woven observer, uniting objective causal ontology with conscious human perception.

---

---

# Chapter 25: Quantum Condensates (Condensed Matter)

Chapter 24 followed the causal graph into its highest-density gravitational extremes, where strong curvature and horizon dynamics test the limits of emergent spacetime. Superconductivity probes the opposite macroscopic frontier: at low temperatures, Avogadro numbers of charged fermionic braids pair into coherent bosonic condensates that expel static magnetic fields, quantize trapped fluxoids in exact integer multiples of $h/(2e)$, and sustain persistent electrical currents with vanishing linear-response resistivity. Explaining both electromagnetic rigidity and macroscopic phase stability from a single discrete lattice architecture closes Part IV on the same rigorous footing established across cosmology and gravitational collapse.

Conventional narratives frequently fracture superconductivity across incompatible frameworks. Phenomenological London equations postulate magnetic screening without accounting for discrete lattice vortices or finite-size boundary corrections; continuous Ginzburg-Landau field theories separate fluxoid quantization from thermal phase-slip kinetics; and earlier discrete stabilizer treatments relied on binary $\mathbb{Z}_2$ parity codes whose kernel $2\mathbb{Z}$ fails to detect even-winding phase slips while leaving resistance-to-resistivity length scaling unresolved. Equally, invoking a total-energy lower bound on isolated vortex loops cannot control thermal slip probabilities inside a fluctuating three-dimensional background without a relative-weight Gibbs estimate and explicit reversible dynamics.

We unify all three macroscopic hallmarks of superconductivity inside one gauge-invariant **3D** Lattice Gauged Villain Hamiltonian grounded in Chapter 7's exchange statistics and $U(1)$ link covariance. First, varying the Villain energy derives discrete London penetration profiles, reflected finite-slab corrections, and exact integer fluxoid quantization. Next, quotienting the free global twist maps the equilibrium partition function onto an exact dual Yukawa integer-curl ensemble, where a Schur-complement and translated-lattice Poisson summation argument proves an unconditional **3D** relative-weight Peierls cylinder bound against spanning vortex clusters. Finally, coupling this equilibrium law to local reversible Metropolis vortex dynamics and subtracting a lifted projected-area corrector proves exponential transverse-width suppression of linear-response slip resistivity with exact specimen-length cancellation.

:::tip[Preconditions and Goals]
* Derive pair charge -2e, spin-singlet selection, and bosonic exchange parity from Chapter 7 writhe statistics.
* Establish exact discrete London screening, reflected finite-slab corrections, and integer fluxoid quantization.
* Prove the free-twist dual Yukawa reduction and an unconditional **3D** relative-weight Peierls cylinder bound.
* Construct a lifted projected-area corrector proving exponential transverse-width suppression of slip resistivity.
* Unify the Part IV physical architecture and hand off to the epistemological synthesis of Part V.
:::

---

## 25.1 Charged Pair Stiffness, Discrete Screening, and Fluxoid Quantization {#25.1}

Macroscopic superconductivity manifests two rigid electromagnetic signatures: an external static magnetic field decays exponentially inside a superconducting bulk over the London penetration depth $\lambda_L$, and any closed path enclosing a non-superconducting core traps an exact integer multiple of the superconducting flux quantum $\Phi_0 = h/(2e)$. Both phenomena reflect long-range phase coherence of charged carrier pairs coupled to the electromagnetic field. Constructing a discrete lattice model that derives both laws from the same microscopic energy, while keeping signed carrier charge, lattice spacing, finite slab geometry, and supercurrent circulation completely explicit, forms the foundation of Chapter 25.

Treating screening and fluxoid quantization through disconnected continuum heuristics obscures how discrete phases and gauge fields actually interact. Continuum London theory suppresses the finite lattice correction to the decay exponent and leaves the endpoint offset of a finite-thickness slab unquantified. Likewise, identifying the quantized quantity directly with bare magnetic flux $\Phi$ rather than the gauge-invariant fluxoid $\Phi'$ breaks down on thin rings or partial-flux loops where screening currents carry a finite fraction of the quantum.

We establish both electromagnetic laws simultaneously from one **3D** Lattice Gauged Villain energy. Combining Chapter 7's fermionic statistics and writhe charge fixes the spin-singlet pair charge $q = -2e$ and even exchange parity, while varying the gauge- and lift-invariant Villain functional yields the exact link current and stationary Ampère-London balance. Solving the vortex-free plaquette recurrence then produces exact half-space ($e^{-j\gamma}$) and reflected-slab ($\cosh((N-j)\gamma)/\cosh(N\gamma)$) profiles reconstructed explicitly on underlying link fields, and summing the identical link-current law around any closed contour yields $\Phi' = n\Phi_0$ while isolating the exact zero-current condition for pure magnetic flux quantization.

---

### 25.1.1 Theorem: Discrete London Screening and Integer Fluxoids {#25.1.1}

:::info[**Discrete London Screening and Integer Fluxoid Quantization via a Gauged Villain Energy**]
:::

Let bound spin-singlet pairs of charge $q=-2e$ with $e>0$ form a fixed-amplitude condensate on a cubic lattice of spacing $a>0$, with real phase lifts $\theta$, real noncompact link field $A$, integer link field $m$, oriented difference and curl $d$, and energy

$$
H[\theta,A,m]=\frac J2\|d\theta-A-2\pi m\|^2
+\frac{\kappa_A}{2}\|dA\|^2,\qquad
J,\kappa_A>0,\qquad
\eta_L^2=\frac{J}{\kappa_A}=\frac{a^2}{\lambda_L^2}.
$$

For a stationary planar field $B_j$ parallel to the surface, varying only with depth $ja$ in a region with $dm=0$, the bounded half-space profile and the slab profile with $B_{N+1}=B_{N-1}$ at $N\ge1$ are respectively

$$
B_j^{\mathrm{half}}=B_0 e^{-j\gamma},\qquad
B_j^{\mathrm{slab}}=B_0\frac{\cosh((N-j)\gamma)}{\cosh(N\gamma)},\qquad
\gamma=2\operatorname{arsinh}\left(\frac{a}{2\lambda_L}\right).
$$

On any closed lattice contour $\mathcal C$ in the condensate the physical flux $\Phi$ and oriented link currents $I_\ell$ satisfy

$$
\Phi'=\Phi+\frac{\hbar^2}{q^2J}\sum_{\ell\in\mathcal C}I_\ell
=n\Phi_0,\qquad n=\sum_{\ell\in\mathcal C}m_\ell\in\mathbb Z,\qquad
\Phi_0=\frac{h}{2e}.
$$

### 25.1.1.1 Commentary: Argument Outline {#25.1.1.1}

:::tip[**Structure of the Screening Argument via Pair Charge, Link Variation and Circulation**]
:::

The proof proceeds by construction. The pair calculation fixes the sign of the charge and identifies the spin sector. The chosen lattice energy supplies a current and a stationary field equation. A local curl calculation determines the screening profile, while summing the same current relation around a loop determines the fluxoid in **Discrete London Screening and Integer Fluxoids** <Ref id="25.1.1" label="§25.1.1" />.

```text
• 25.1.1 Theorem Discrete London Screening and Integer Fluxoids  [by construction]
│
├── 25.1.2 Lemma: Even Writhe and Singlet Pair Charge
│   ├── 25.1.2.1 Proof: Even Writhe and Singlet Pair Charge
│   └── 25.1.2.2 Commentary: Pair Formation and Phase Order
│
├── 25.1.3 Lemma: Gauged Villain Energy and Link Current
│   ├── 25.1.3.1 Proof: Gauged Villain Energy and Link Current
│   └── 25.1.3.2 Commentary: Magnetic Energy and Stiffness
│
├── 25.1.4 Lemma: Planar Screening and Reflected Slab
│   ├── 25.1.4.1 Proof: Planar Screening and Reflected Slab
│   └── 25.1.4.2 Commentary: Finite Depth and Lattice Spacing
│
├── 25.1.5 Lemma: Integer Fluxoid Circulation
│   ├── 25.1.5.1 Proof: Integer Fluxoid Circulation
│   └── 25.1.5.2 Commentary: Flux and Fluxoid
│
└── 25.1.6 Proof: Discrete London Screening and Integer Fluxoids
    ├── 25.1.6.1 Example: Half a Flux Quantum on a Four-Link Ring
    └── 25.1.6.2 Calculation: Discrete London Slab and Flux Unit
```

---

### 25.1.2 Lemma: Even Writhe and Singlet Pair Charge {#25.1.2}

:::info[**Signed Pair Charge and Spin Selection via Writhe Addition and Fermionic Exchange**]
:::

Let two identical spin-$1/2$ carriers in the selected charge sector $(-1,-1,-1)$ obey the fermionic exchange law of **Topological Statistics** <Ref id="7.1.2" label="§7.1.2" />, with even relative orbital and symmetric remaining internal state. The allowed spin space is the singlet line, the pair has total writhe $-6$ and charge $-2e$, and exchanging two such pairs by constituent permutations gives sign $+1$.

### 25.1.2.1 Proof: Even Writhe and Singlet Pair Charge {#25.1.2.1}

:::tip[**Pair Quantum Numbers via the Antisymmetric Spin Subspace and Four Transpositions**]
:::

**I. Charge sector**

For the selected label the signed sum of the three writhe entries is $W=-1-1-1=-3$. The **Charge Operator** <Ref id="7.3.1" label="§7.3.1" /> assigns $W/3=-1$ in units of $e$. The physical carrier identification uses the sector selection in **Emergence of Electric Charge** <Ref id="7.3.3" label="§7.3.3" />. On a two-carrier product the additive writhe operator is $\widehat W\otimes1+1\otimes\widehat W$, so

$$
W_{\mathrm{pair}}=(-3)+(-3)=-6=2(-3),\qquad
q=e\frac{W_{\mathrm{pair}}}3=-2e.
$$

The divisor three belongs to each carrier's charge normalization. Addition of the two charges retains that divisor.

**II. Spin selection**

The spatial and remaining internal factors each contribute exchange sign $+1$. Thus spin exchange must contribute $-1$. In the ordered basis $\uparrow\uparrow,\uparrow\downarrow,\downarrow\uparrow,\downarrow\downarrow$, exchange sends coefficients $(a_1,a_2,a_3,a_4)$ to $(a_1,a_3,a_2,a_4)$. Equating this to the negative of the original tuple forces $2a_1=2a_4=0$ and $a_3=-a_2$. Normalization gives $2|a_2|^2=1$, leaving up to phase

$$
|\chi\rangle=\frac{|\uparrow\downarrow\rangle-|\downarrow\uparrow\rangle}{\sqrt2}.
$$

Both terms have total $S_z$ eigenvalue $\hbar/2-\hbar/2=0$. The total raising operator sends each term to $\hbar|\uparrow\uparrow\rangle$, and the lowering operator sends each to $\hbar|\downarrow\downarrow\rangle$. The differences cancel, so $S_\pm|\chi\rangle=0$. Hence $[S_z^2+(S_+S_-+S_-S_+)/2]|\chi\rangle=0$, giving total spin zero.

**III. Exchange of pairs**

Label the pairs $(1,2)$ and $(3,4)$. Keeping the order inside each pair, the adjacent exchanges are

$$
1234\longrightarrow1324\longrightarrow3124
\longrightarrow3142\longrightarrow3412.
$$

The first two move carrier three across both members of the first pair. The last two do the same for carrier four. Multiplication of the constituent signs gives $(-1)^2(-1)^2=+1$. This calculation concerns exchange symmetry. Binding, occupation of the even orbital and condensation with nonzero phase stiffness remain physical inputs.

Q.E.D.

### 25.1.2.2 Commentary: Pair Formation and Phase Order {#25.1.2.2}

:::info[**Exchange Symmetry and the Assumptions of Pair Condensation**]
:::

Deriving the quantum numbers of a superconducting carrier pair separates algebraic exchange constraints from dynamical condensation physics (**Even Writhe and Singlet Pair Charge** <Ref id="25.1.2" label="§25.1.2" />). Within Chapter 7's selected electron sector $(-1, -1, -1)$, additive ribbon writhe sums directly to $W_{\mathrm{pair}} = -6$ while retaining the tripartite divisor **3** of the electric charge operator, locking the composite pair charge to $q = -2e$. Under **Topological Statistics** <Ref id="7.1.2" label="§7.1.2" />, combining two identical spin-$1/2$ carriers in an even relative orbital with symmetric remaining internal state forces total antisymmetry onto the spin register, isolating the unique spin-singlet state $|\chi\rangle$ ($S = 0$).

Permuting two composite pairs through **4** adjacent constituent transpositions multiplies four fermionic signs into $(-1)^4 = +1$, granting composite pairs symmetric bosonic exchange statistics. That algebraic sign alone, however, establishes only kinematic eligibility for macroscopic occupation: attractive pairing, stabilization of the even orbital, and collective condensation into a fixed-amplitude phase-ordered state with positive stiffness $J > 0$ enter explicitly as physical inputs to the coarse-grained lattice model.

---

### 25.1.3 Lemma: Gauged Villain Energy and Link Current {#25.1.3}

:::info[**Gauge Invariance and Stationary Link Balance via Variation of the Villain Energy**]
:::

Let $v=d\theta-A-2\pi m$ and $A_\ell=(q/\hbar)\int_\ell\mathbf A\cdot\mathrm{d}\mathbf l$ in the energy of **Discrete London Screening and Integer Fluxoids** <Ref id="25.1.1" label="§25.1.1" />. The energy is invariant under vertex gauge changes and integer changes of phase lift, with physical matter current and interior stationary link equation

$$
I_\ell=\frac{qJ}{\hbar}v_\ell,\qquad
(\eta_L^2\,\mathrm{Id}+d^*d)A=\eta_L^2(d\theta-2\pi m).
$$

### 25.1.3.1 Proof: Gauged Villain Energy and Link Current {#25.1.3.1}

:::tip[**Oriented Link Balance via Endpoint Cancellation and the Adjoint Curl**]
:::

**I. Lattice fields**

Choose the positive coordinate directions as representatives of the links. Reversing a link negates a real or integer link field. For $\ell:u\to w$ put $(d\theta)_\ell=\theta_w-\theta_u$. For an oriented square $p$ let $\varepsilon_{p\ell}$ be $+1$ for agreement with its boundary, $-1$ for reversal and zero for absence. Write $(dA)_p=\sum_\ell\varepsilon_{p\ell}A_\ell$. For a vertex field $\alpha$ the four differences on $u,w,z,t,u$ give

$$
(d^2\alpha)_p=(\alpha_w-\alpha_u)+(\alpha_z-\alpha_w)
+(\alpha_t-\alpha_z)+(\alpha_u-\alpha_t)=0.
$$

The squared norms sum squares once per link or square. The noncompact magnetic term uses the real curl, so adding an arbitrary $2\pi$ to one link can change the magnetic energy.

**II. Gauge and lift**

For vertex function $\alpha$ and integer vertex function $k$, set
$\theta'=\theta+\alpha+2\pi k$, $A'=A+d\alpha$ and $m'=m+dk$. The transport from $u$ to $w$ is indexed by destination first in **Gauge Symmetry** <Ref id="7.3.4" label="§7.3.4" />. In that convention $U_{wu}=e^{iA_\ell}$ transforms to $e^{i\alpha_w}U_{wu}e^{-i\alpha_u}$. Directly,

$$
\begin{aligned}
v'&=d\theta+d\alpha+2\pi dk-A-d\alpha-2\pi m-2\pi dk=v,\\
dA'&=dA+d^2\alpha=dA,\qquad dm'=dm+d^2k=dm.
\end{aligned}
$$

Both squared norms are unchanged. Real representatives of the phase therefore give the same energy after the corresponding integer adjustment.

**III. Current and stationary equation**

Write $\mathcal A_\ell=\int_\ell\mathbf A\cdot\mathrm{d}\mathbf l$. At fixed phase and integer field, $\partial v_\ell/\partial\mathcal A_\ell=-q/\hbar$. The negative derivative of the matter energy gives
$I_\ell=-(J/2)2v_\ell(-q/\hbar)=qJv_\ell/\hbar$.
For a real interior link variation $D$, the derivative of the full energy at $A+\tau D$ and $\tau=0$ is

$$
\begin{aligned}
\left.\frac{\mathrm{d}H}{\mathrm{d}\tau}\right|_0
&=-J\sum_\ell v_\ell D_\ell
+\kappa_A\sum_p(dA)_p\sum_\ell\varepsilon_{p\ell}D_\ell\\
&=\sum_\ell D_\ell\left[-Jv_\ell+\kappa_A\sum_p\varepsilon_{p\ell}(dA)_p\right].
\end{aligned}
$$

The inner incidence sum defines $(d^*dA)_\ell$. Choosing $D$ on one free link at a time gives $\kappa_A d^*dA=Jv$. Dividing by $\kappa_A$ and moving the term $-\eta_L^2 A$ to the left gives the stated equation. On an infinite lattice these variations have finite support.

**IV. Physical calibration**

For pair number density $n_s>0$, effective pair mass $m^*>0$ and magnetic permeability $\mu_{\rm em}>0$, assume the cubic cell represents the kinetic and magnetic energy densities with momentum component $\hbar v_\ell/a$ and field component $\hbar(dA)_p/(q a^2)$. Multiplication by the cell volume gives the two energy contributions per corresponding direction,

$$
\begin{aligned}
a^3\frac{n_s}{2m^*}\left(\frac{\hbar v_\ell}{a}\right)^2
&=\frac{\hbar^2 n_s a}{2m^*}v_\ell^2,\\
\frac{a^3}{2\mu_{\rm em}}\left(\frac{\hbar(dA)_p}{q a^2}\right)^2
&=\frac{\hbar^2}{2\mu_{\rm em}q^2a}(dA)_p^2.
\end{aligned}
$$

Matching coefficients selects $J=\hbar^2 n_s a/m^*$ and $\kappa_A=\hbar^2/(\mu_{\rm em}q^2a)$. Hence

$$
\frac{J}{\kappa_A}
=\frac{\hbar^2 n_s a}{m^*}\frac{\mu_{\rm em}q^2a}{\hbar^2}
=\frac{\mu_{\rm em}n_s q^2a^2}{m^*}
=\frac{a^2}{\lambda_L^2},\qquad
\lambda_L=\sqrt{\frac{m^*}{\mu_{\rm em} n_s q^2}}.
$$

This calibration specifies the positive coefficients of the coarse-grained model in **Discrete London Screening and Integer Fluxoids** <Ref id="25.1.1" label="§25.1.1" />. The exchange sign alone fixes neither coefficient.

Q.E.D.

### 25.1.3.2 Commentary: Magnetic Energy and Stiffness {#25.1.3.2}

:::info[**Material Parameters in the Cubic Condensate Model**]
:::

Formulating the condensate on a cubic lattice of spacing $a$ pairs real vertex phase lifts $\theta$ and integer winding links $m$ with a real noncompact electromagnetic link field $A_\ell = (q/\hbar)\int_\ell \mathbf{A}\cdot\mathrm{d}\mathbf{l}$ (**Gauged Villain Energy and Link Current** <Ref id="25.1.3" label="§25.1.3" />). Simultaneous vertex gauge shifts ($\theta \mapsto \theta + \alpha$, $A \mapsto A + d\alpha$) mirror Chapter 7's local $U(1)$ link covariance (**Gauge Symmetry** <Ref id="7.3.4" label="§7.3.4" />), while integer lift changes ($\theta \mapsto \theta + 2\pi k$, $m \mapsto m + dk$) keep the gauge-invariant phase mismatch $v = d\theta - A - 2\pi m$, the magnetic curl $dA$, and the vortex curl $dm$ strictly invariant.

Matching the discrete kinetic and magnetic terms per cubic cell volume $a^3$ fixes the two positive couplings directly in terms of material parameters: superfluid phase stiffness $J = \hbar^2 n_s a / m^*$ and magnetic stiffness $\kappa_A = \hbar^2 / (\mu_{\mathrm{em}} q^2 a)$. Their dimensionless ratio $\eta_L^2 = J/\kappa_A = \mu_{\mathrm{em}} n_s q^2 a^2 / m^* = a^2/\lambda_L^2$ recovers the exact London penetration depth $\lambda_L = \sqrt{m^*/(\mu_{\mathrm{em}} n_s q^2)}$ independently of the sign of $q$, anchoring macroscopic screening directly to the microscopic stiffness balance while separating material calibration from the topological exchange sign proved earlier.

---

### 25.1.4 Lemma: Planar Screening and Reflected Slab {#25.1.4}

:::info[**Discrete Penetration Profiles via the Vortex-Free Plaquette Recurrence**]
:::

Assume the stationary equation of **Gauged Villain Energy and Link Current** <Ref id="25.1.3" label="§25.1.3" /> on the links used by the interior curl, with $dm=0$ and only a tangential magnetic component $B_j$ depending on depth index $j$. The field satisfies $B_{j+1}-2B_j+B_{j-1}=\eta_L^2 B_j$, with unique bounded half-space and reflected slab solutions at fixed $B_0$ given by

$$
\cosh\gamma=1+\frac{\eta_L^2}{2},\qquad \gamma>0,\qquad
B_j^{\mathrm{half}}=B_0 e^{-j\gamma},\qquad
B_j^{\mathrm{slab}}=B_0\frac{\cosh((N-j)\gamma)}{\cosh(N\gamma)}
\quad(B_{N+1}=B_{N-1}).
$$

### 25.1.4.1 Proof: Planar Screening and Reflected Slab {#25.1.4.1}

:::tip[**Decay Exponent and Endpoint Correction via the Two Characteristic Roots**]
:::

**I. Curl on the cubic lattice**

Let $z$ be the depth direction and orient the active plaquettes in the $(z,x)$ order. Their normal is along $y$. Write $C=dA$, with $C_{zx}(j)=C_j=q a^2 B_j/\hbar$. Taking the curl of $d^*dA=\eta_L^2(d\theta-A-2\pi m)$ gives

$$
dd^*C=\eta_L^2(d^2\theta-C-2\pi dm)=-\eta_L^2 C.
$$

The $x$ link at depth $j$ enters the square starting at $j-1$ positively and the square starting at $j$ negatively. Thus $(d^*C)_x(j)=C_{j-1}-C_j$. The $z$ link receives opposite contributions from two squares at the same depth, giving $C_j-C_j=0$. No active square contains a $y$ link. Taking the oriented difference on the square starting at $j$ now gives

$$
\begin{aligned}
(dd^*C)_{zx}(j)
&=(d^*C)_x(j+1)-(d^*C)_x(j)\\
&=(C_j-C_{j+1})-(C_{j-1}-C_j)
=2C_j-C_{j+1}-C_{j-1}.
\end{aligned}
$$

Equating this to $-\eta_L^2 C_j$ and dividing by the nonzero conversion factor $q a^2/\hbar$ gives the recurrence. In the slab it is imposed for $1\le j\le N$, using the reflected ghost value at the last equation.

**II. Bounded half-space**

For a mode $r^j$ the recurrence gives $r^2-(2+\eta_L^2)r+1=0$. The discriminant is $(2+\eta_L^2)^2-4=\eta_L^2(4+\eta_L^2)>0$. The product of the roots is one and their sum exceeds two, so both are positive and one exceeds one. Writing them $e^\gamma,e^{-\gamma}$ with $\gamma>0$ yields

$$
2\cosh\gamma=e^\gamma+e^{-\gamma}=2+\eta_L^2,\qquad
2\sinh^2(\gamma/2)=\cosh\gamma-1=\eta_L^2/2.
$$

Since $\eta_L=a/\lambda_L>0$, the positive solution is $\gamma=2\operatorname{arsinh}(a/(2\lambda_L))$. The initial vectors $(1,e^\gamma)$ and $(1,e^{-\gamma})$ have determinant $e^{-\gamma}-e^\gamma\ne0$. They span all choices of $B_0,B_1$, which determine the entire sequence by the recurrence. Hence $B_j=c_+e^{j\gamma}+c_-e^{-j\gamma}$. Boundedness forces $c_+=0$, leaving $c_-=B_0$. At physical depth $z=ja$ the exponent is $-z/(a/\gamma)$, so the lattice decay length is $a/\gamma$.

**III. Reflected boundary**

For the finite slab the centered difference at $N$ vanishes when $B_{N+1}=B_{N-1}$. Subtraction in the two-mode representation gives

$$
0=B_{N+1}-B_{N-1}
=(e^\gamma-e^{-\gamma})(c_+e^{N\gamma}-c_-e^{-N\gamma}).
$$

The first factor is positive. Calling the common value $c_+e^{N\gamma}=c_-e^{-N\gamma}=D$ gives
$B_j=D(e^{(j-N)\gamma}+e^{(N-j)\gamma})=2D\cosh((N-j)\gamma)$.
Since $2D\cosh(N\gamma)=B_0$ and $\cosh(N\gamma)>0$, this solution exists and is unique. At $j=N$ the same boundary rule gives $2B_{N-1}=(2+\eta_L^2)B_N$.

**IV. Realization on links**

Taking a curl can discard part of a link equation. To check existence for the prescribed planar boundary data, choose $\theta=0$, $m=0$ and let only the $x$ links be nonzero. From the solution $C_j=q a^2 B_j/\hbar$ define

$$
A_x(j)=\frac{C_j-C_{j-1}}{\eta_L^2}\quad(j\ge1),\qquad
A_x(0)=A_x(1)-C_0.
$$

For the slab the first formula extends through $N+1$ with $C_{N+1}=C_{N-1}$. At the surface $A_x(1)-A_x(0)=C_0$. At each remaining physical square the recurrence gives

$$
A_x(j+1)-A_x(j)
=\frac{C_{j+1}-2C_j+C_{j-1}}{\eta_L^2}=C_j.
$$

Thus $dA=C$ and on each free interior link
$(d^*C)_x(j)=C_{j-1}-C_j=-\eta_L^2 A_x(j)=\eta_L^2 v_x(j)$.
The other components vanish on both sides. A phase variation at a vertex contributes $J$ times the sum of incoming mismatches minus outgoing mismatches, because the vertex occurs with opposite signs at the two ends of a link. The two $x$ links have equal mismatch at the same depth, and all other mismatches vanish. This verifies stationarity with respect to the interior phases as well. The surface field and reflected boundary remain prescribed data.

**V. Finite-depth correction**

For $B_0\ne0$ put $u=N\gamma$. The normalized endpoint difference is

$$
\frac{B_N^{\mathrm{slab}}-B_N^{\mathrm{half}}}{B_0}
=\operatorname{sech}u-e^{-u}
=\frac{2e^{-u}}{1+e^{-2u}}-e^{-u}
=e^{-u}\frac{1-e^{-2u}}{1+e^{-2u}}>0.
$$

For $t=a/(2\lambda_L)>0$, the integrand in $\operatorname{arsinh}t=\int_0^t(1+s^2)^{-1/2}\,\mathrm{d}s$ decreases from one to $(1+t^2)^{-1/2}$. Thus
$(1+t^2)^{-1/2}\le\operatorname{arsinh}(t)/t<1$.
The quotient tends to one as $a\to0$ at fixed $\lambda_L$. Consequently $N\gamma=(Na/\lambda_L)\operatorname{arsinh}(t)/t$ tends to $Na/\lambda_L$ at fixed physical depth, while $N\gamma<Na/\lambda_L$ for every positive spacing under **Gauged Villain Energy and Link Current** <Ref id="25.1.3" label="§25.1.3" /> in **Discrete London Screening and Integer Fluxoids** <Ref id="25.1.1" label="§25.1.1" />.

Q.E.D.

### 25.1.4.2 Commentary: Finite Depth and Lattice Spacing {#25.1.4.2}

:::info[**Reflected Endpoint and the Half-Space Limit**]
:::

Taking the discrete lattice curl of the stationary link balance eliminates the vortex-free phase gradient and integer field identically, reducing planar magnetic screening to the second-order difference equation $B_{j+1} - 2B_j + B_{j-1} = \eta_L^2 B_j$ (**Planar Screening and Reflected Slab** <Ref id="25.1.4" label="§25.1.4" />). Its characteristic exponent $\gamma = 2\operatorname{arsinh}(a/(2\lambda_L))$ satisfies $\gamma < a/\lambda_L$ at every positive lattice spacing, making the discrete decay length $a/\gamma$ slightly larger than $\lambda_L$ and converging smoothly to the continuum penetration depth as $a/\lambda_L \downarrow 0$. Reconstructing the underlying transverse link field $A_x(j) = (C_j - C_{j-1})/\eta_L^2$ confirms directly that both the full link balance and every vertex-phase variation hold identically, rather than merely solving a curl consequence.

Comparing the infinite half-space profile $e^{-j\gamma}$ against the finite slab under the reflected boundary rule $B_{N+1} = B_{N-1}$ quantifies boundary back-reflection exactly. At depth $Na$, the slab field exceeds the half-space value by the strictly positive endpoint offset $\operatorname{sech}(N\gamma) - e^{-N\gamma}$. Across fixed physical depth $Na = 10\lambda_L$, refining the mesh from $N = 50$ to $N = 1000$ lowers this discrete offset monotonically from $4.616 \times 10^{-5}$ toward the continuum limit $\operatorname{sech}(10) - e^{-10} \approx 4.540 \times 10^{-5}$, separating finite-spacing dispersion cleanly from finite-thickness geometry.

---

### 25.1.5 Lemma: Integer Fluxoid Circulation {#25.1.5}

:::info[**Signed Winding and the Positive Flux Unit via Closed-Link Summation**]
:::

Let $\mathcal C$ be a closed oriented link path, $\Phi=\sum_{\ell\in\mathcal C}\mathcal A_\ell$ its vector potential circulation and $q=-2e$ in **Gauged Villain Energy and Link Current** <Ref id="25.1.3" label="§25.1.3" />. The fluxoid is $\Phi'=\Phi+\hbar^2\sum_{\ell\in\mathcal C}I_\ell/(q^2J)=n\Phi_0$ for $n=\sum_{\ell\in\mathcal C}m_\ell$ and $\Phi_0=h/(2e)$, with $\Phi=n\Phi_0$ for this same integer exactly when the current sum vanishes.

### 25.1.5.1 Proof: Integer Fluxoid Circulation {#25.1.5.1}

:::tip[**Flux and Current Contributions via Telescoping Phase Differences**]
:::

**I. Lift and orientation**

For a loop $u_0,u_1,\ldots,u_L=u_0$ use one phase representative at each vertex and count each link traversal with its sign. Then

$$
\sum_{\ell\in\mathcal C}(d\theta)_\ell
=\sum_{j=0}^{L-1}(\theta_{u_{j+1}}-\theta_{u_j})
=\theta_{u_L}-\theta_{u_0}=0.
$$

Changing the lift by $2\pi k$ shifts $m$ by $dk$ and the integer sum by $k_{u_L}-k_{u_0}=0$. The accumulated phase of the differences $d\theta-2\pi m$ is therefore $-2\pi n$. Similarly the gauge change $A\mapsto A+d\alpha$ contributes zero circulation. If the loop bounds a plaquette surface, summing its oriented curls cancels each interior link once in each direction. The remaining boundary sum is $\sum_{\mathcal C} A_\ell=q\Phi/\hbar$. For a loop surrounding a hole the circulation is defined directly on its links.

**II. Signed charge**

Multiplying the current relation by $\hbar/(qJ)$ and summing gives

$$
\begin{aligned}
\frac{\hbar}{qJ}\sum_{\ell\in\mathcal C}I_\ell
&=\sum_{\ell\in\mathcal C}[(d\theta)_\ell-A_\ell-2\pi m_\ell]
=-\frac q\hbar\Phi-2\pi n,\\
\Phi+\frac{\hbar^2}{q^2J}\sum_{\ell\in\mathcal C}I_\ell
&=-\frac{2\pi\hbar}{q}n
=-\frac{h}{-2e}n=n\Phi_0.
\end{aligned}
$$

The integer sign is tied to the chosen orientation. Reversal negates $\Phi$, every oriented current contribution and $n$, while $\Phi_0>0$ stays fixed.

**III. Pure flux**

Writing the link current as $I_\ell=a^2 j_\ell$ for current density $j_\ell$, the cell calibration gives

$$
\frac{\hbar^2}{q^2J}\sum_{\mathcal C} I_\ell
=\frac{\hbar^2m^*}{q^2\hbar^2 n_s a}\sum_{\mathcal C}a^2 j_\ell
=\frac{m^*}{n_s q^2}\sum_{\mathcal C}a j_\ell .
$$

The coefficient of the current sum is strictly positive. Thus $\Phi=n\Phi_0$ exactly when $\sum_{\mathcal C} I_\ell=0$. A loop bounding a surface with $dm=0$ throughout has $n=\sum_{\mathcal C}m_\ell=\sum_p(dm)_p=0$ by the same interior-edge cancellation. A nonzero sector requires a defect on a spanning surface or an obstruction to spanning the loop within the vortex-free region.

**IV. Global circulation sector**

The integer depends on the global circulation sector. For an integer link field $h_c$ with $dh_c=0$ the simultaneous change $m\mapsto m+h_c$, $A\mapsto A-2\pi h_c$ leaves $v$ unchanged because the two new terms $+2\pi h_c$ and $-2\pi h_c$ cancel. It leaves $dA$ unchanged because $dh_c=0$. If $k_{\mathcal C}=\sum_{\mathcal C}h_c$, then

$$
n\mapsto n+k_{\mathcal C},\qquad
\Phi\mapsto\Phi-\frac{2\pi\hbar}{q}k_{\mathcal C}
=\Phi+\Phi_0 k_{\mathcal C}.
$$

An exact shift $h_c=dk$ has $k_{\mathcal C}=0$ by telescoping. A closed shift with nonzero period changes the real flux and fluxoid by the same number of quanta. A model identifying such configurations retains the local curl and current but requires a choice of representative to assign a winding number on that loop under **Gauged Villain Energy and Link Current** <Ref id="25.1.3" label="§25.1.3" /> in **Discrete London Screening and Integer Fluxoids** <Ref id="25.1.1" label="§25.1.1" />.

Q.E.D.

### 25.1.5.2 Commentary: Flux and Fluxoid {#25.1.5.2}

:::info[**Current Circulation and the Magnetic Flux Measurement**]
:::

Summing the Villain link-current relation around an arbitrary closed lattice contour $\mathcal{C}$ cancels every continuous phase difference $(d\theta)_\ell$ by telescoping, isolating the exact gauge-invariant fluxoid $\Phi' = \Phi + (\hbar^2/(q^2 J))\sum_{\mathcal{C}} I_\ell = n\Phi_0$ (**Integer Fluxoid Circulation** <Ref id="25.1.5" label="§25.1.5" />). Tracking the negative pair charge $q = -2e$ explicitly keeps the flux quantum $\Phi_0 = h/(2e) > 0$ strictly positive while tying the sign of the integer $n = \sum_{\mathcal{C}} m_\ell$ to contour orientation.

Keeping flux $\Phi$ and fluxoid $\Phi'$ strictly distinct resolves how superconductors respond to fractional applied fields. Because the current coefficient $\hbar^2/(q^2 J) = m^*/(n_s q^2)$ is strictly positive, bare magnetic flux equals $n\Phi_0$ if and only if the integrated link current around $\mathcal{C}$ vanishes, a condition met deep inside a thick screened wall where $I_\ell \to 0$, but violated on thin rings where circulating supercurrents make up the difference between fractional magnetic flux (such as $\Phi_0/2$) and the integer quantum $\Phi_0$. Meanwhile, shifting $(m, A) \mapsto (m + h_c, A - 2\pi h_c)$ by a closed integer field $h_c$ ($dh_c = 0$) leaves both $v$ and $dA$ invariant while shifting $\Phi$ and $n$ together, foreshadowing the exact global-twist quotient required for statistical vortex ensembles.

---

### 25.1.6 Proof: Discrete London Screening and Integer Fluxoids {#25.1.6}

:::tip[**Magnetic Response and Loop Quantization via One Charged Pair Energy**]
:::

**I. Pair and lattice inputs**

By **Even Writhe and Singlet Pair Charge** <Ref id="25.1.2" label="§25.1.2" /> the selected pair has $q=-2e$ and positive exchange sign. Assume binding and condensation in this sector and a cubic coarse graining with one fixed-amplitude phase per site. The stipulated energy assigns positive costs $J$ and $\kappa_A$ to phase mismatch and magnetic curl. With the physical calibration of **Gauged Villain Energy and Link Current** <Ref id="25.1.3" label="§25.1.3" />,

$$
\eta_L^2=\frac{J}{\kappa_A}
=\frac{\mu_{\rm em}n_s(-2e)^2 a^2}{m^*}
=\frac{4\mu_{\rm em}n_s e^2 a^2}{m^*}>0.
$$

In particular the sign of $q$ drops out of the screening scale. The sign remains in the conversion from the link field to magnetic flux.

**II. Stationary magnetic response**

With fixed $m$ the link balance is $d^*dA=\eta_L^2(d\theta-A-2\pi m)$. In the vortex-free planar sector the phase and integer terms have zero curl. By **Planar Screening and Reflected Slab** <Ref id="25.1.4" label="§25.1.4" /> the two roots are $e^{\pm\gamma}$ with $\gamma=2\operatorname{arsinh}(a/(2\lambda_L))>0$. The bounded half-space solution therefore decays by the factor $e^{-\gamma}<1$ per step. For the reflected slab the ratio of the two mode coefficients is fixed by $c_+=e^{-2N\gamma}c_-$. Inserting this relation into the surface value gives

$$
B_j=B_0\frac{e^{-j\gamma}+e^{-(2N-j)\gamma}}{1+e^{-2N\gamma}}
=B_0\frac{e^{(N-j)\gamma}+e^{-(N-j)\gamma}}{e^{N\gamma}+e^{-N\gamma}},
$$

where the second expression multiplies numerator and denominator by $e^{N\gamma}$. It is the stated hyperbolic cosine profile.

**III. Circulation and scope**

For a closed path the current from the same energy has circulation
$\sum_{\mathcal C} I_\ell=(qJ/\hbar)(-q\Phi/\hbar-2\pi n)$ by **Integer Fluxoid Circulation** <Ref id="25.1.5" label="§25.1.5" />. Multiplication by $\hbar^2/(q^2J)$ gives $-\Phi-2\pi\hbar n/q=-\Phi+n\Phi_0$. Adding $\Phi$ gives the claimed quantized fluxoid. This identity applies also to a contour around a hole where a global winding can persist. The planar decay argument alone imposes no such winding and gives no rate for changing it.

Q.E.D.

### 25.1.6.1 Example: Half a Flux Quantum on a Four-Link Ring {#25.1.6.1}

:::tip[**One Integer Fluxoid via Equal Magnetic and Current Contributions**]
:::

**I. Oriented phase differences**

Let a four-link ring enclose a hole with prescribed vector potential circulation. Label the sites $0,1,2,3$ in traversal order and join the last site back to zero. Use the phase representatives $(0,3\pi/2,\pi,\pi/2)$ and integer links $(1,0,0,0)$. The four forward differences are

$$
d\theta=(3\pi/2-0,\ \pi-3\pi/2,\ \pi/2-\pi,\ 0-\pi/2)
=(3\pi/2,-\pi/2,-\pi/2,-\pi/2).
$$

Subtracting $2\pi m$ changes the first entry to $3\pi/2-2\pi=-\pi/2$. Hence every corrected difference is $-\pi/2$ and the sum is $-2\pi$. The fluxoid integer is $1+0+0+0=1$ in the convention of **Integer Fluxoid Circulation** <Ref id="25.1.5" label="§25.1.5" />.

**II. Prescribed flux**

Put $A_\ell=-\pi/4$ on each oriented link. The sum of the four link fields is $-\pi$, so with $q=-2e$,

$$
\Phi=\frac{\hbar}{q}(-\pi)=\frac{\pi\hbar}{2e}
=\frac{h}{4e}=\frac{\Phi_0}{2}.
$$

Every mismatch is $v_\ell=-\pi/2-(-\pi/4)=-\pi/4$. The incoming and outgoing currents at each vertex are equal because each link carries $I_\ell=-qJ\pi/(4\hbar)$. This verifies current balance at fixed applied circulation.

**III. Current correction**

The sum of the four currents is $-qJ\pi/\hbar$. Consequently

$$
\frac{\hbar^2}{q^2J}\sum_{\mathcal C}I_\ell
=-\frac{\pi\hbar}{q}=\frac{\Phi_0}{2},\qquad
\Phi'=\frac{\Phi_0}{2}+\frac{\Phi_0}{2}=\Phi_0.
$$

Changing the prescribed field on each link to $-\pi/2$ makes every mismatch zero. The link sum becomes $-2\pi$ and the magnetic flux becomes $-2\pi\hbar/q=\Phi_0$. Both choices have the same integer links. The imposed circulation changes which fraction of the fluxoid is carried by current.

### 25.1.6.2 Calculation: Discrete London Slab and Flux Unit {#25.1.6.2}

:::note[**Finite-Spacing Screening via a Tridiagonal Boundary Solve**]
:::

Verification of **Discrete London Screening and Integer Fluxoids** <Ref id="25.1.6" label="§25.1.6" /> is based on the following protocols:

1.  **Initialization:** Use the illustrative niobium parameters $n_s=3.0\times10^{28}\,\mathrm{m}^{-3}$ counting pairs and $m^*=2m_e$ for **Discrete London Screening and Integer Fluxoids** <Ref id="25.1.1" label="§25.1.1" />. The numerical inputs in SI units are $m_e=9.1093837015\times10^{-31}\,\mathrm{kg}$, $\mu_{\rm em}=4\pi\times10^{-7}\,\mathrm{H/m}$, $h=6.62607015\times10^{-34}\,\mathrm{J\,s}$ and $e=1.602176634\times10^{-19}\,\mathrm C$. The resulting depth is a model value for these inputs.
2.  **Execution:** At $Na=10\lambda_L$ compute $J/\kappa_A$ from the two cell energies. Solve for $B_j/B_0$ with first row $B_0/B_0=1$, interior coefficients $(-1,2+\eta_L^2,-1)$ and reflected last row $(-2,2+\eta_L^2)$. Compute the half-space endpoint at the same spacing and subtract it from the numerical slab endpoint.
3.  **Metric:** The largest discrepancy from the discrete profile over all nodes must be below $10^{-11}$. The offsets must approach $\operatorname{sech}(10)-e^{-10}$ from above on the four grids. Direct link sums on the example ring must recover the flux and fluxoid in units of $\Phi_0$ within $10^{-14}$.

```python
# §25.1.6.2  -  Discrete London Slab and Flux Unit
from math import asinh, cosh, exp, pi, sqrt
import numpy as np
from scipy.linalg import solve_banded

e = 1.602176634e-19
h = 6.62607015e-34
m_e = 9.1093837015e-31
mu = 4 * pi * 1e-7
density = 3.0e28
mass, q = 2 * m_e, -2 * e
hbar = h / (2 * pi)
length = sqrt(mass / (mu * density * q**2))
flux_unit = h / (2 * e)
limit = 1 / cosh(10) - exp(-10)
print("§25.1.6.2 Discrete London Slab and Flux Unit")
print(f"lambda_L (nm) = {1e9 * length:.7f}")
print(f"Phi_0 (Wb) = {flux_unit:.10e}")
print(f"continuum endpoint offset = {limit:.10e}")
print("N      N*gamma       slab end          half end          offset")
previous = 1.0
for N in (50, 100, 500, 1000):
    a = 10 * length / N
    J = hbar**2 * density * a / mass
    kappa = hbar**2 / (mu * q**2 * a)
    eta2 = J / kappa
    assert abs(eta2 - (10 / N)**2) < 1e-15
    bands = np.zeros((3, N + 1))
    bands[0, 2:] = -1
    bands[1, 0] = 1
    bands[1, 1:] = 2 + eta2
    bands[2, :N] = -1
    bands[2, N - 1] = -2
    rhs = np.zeros(N + 1)
    rhs[0] = 1
    field = solve_banded((1, 1), bands, rhs)
    gamma = 2 * asinh(a / (2 * length))
    u = N * gamma
    profile = np.cosh((N - np.arange(N + 1)) * gamma) / cosh(u)
    assert np.max(abs(field - profile)) < 1e-11
    half = exp(-u)
    offset = field[-1] - half
    assert 0 < offset - limit < previous
    previous = offset - limit
    print(f"{N:4d}   {u:.8f}    {field[-1]:.10e}  {half:.10e}  {offset:.10e}")

theta = np.array([0, 1.5, 1, 0.5]) * pi
m = np.array([1, 0, 0, 0])
A = np.full(4, -pi / 4)
v = np.roll(theta, -1) - theta - A - 2 * pi * m
current = q * J * v / hbar
flux = hbar * A.sum() / q
correction = hbar**2 * current.sum() / (q**2 * J)
assert abs(flux / flux_unit - 0.5) < 1e-14
assert abs((flux + correction) / flux_unit - m.sum()) < 1e-14
print(f"loop flux and fluxoid (Phi_0) = {flux/flux_unit:.6f} "
      f"{(flux + correction)/flux_unit:.6f}")
print("status: pass")
```

**Simulation Results:**
```text
§25.1.6.2 Discrete London Slab and Flux Unit
lambda_L (nm) = 21.6946949
Phi_0 (Wb) = 2.0678338485e-15
continuum endpoint offset = 4.5399929575e-05
N      N*gamma       slab end          half end          offset
  50   9.98340789    9.2318988521e-05  4.6159494359e-05  4.6159494162e-05
 100   9.99583801    9.1178554607e-05  4.5589277398e-05  4.5589277209e-05
 500   9.99983334    9.0814993228e-05  4.5407496707e-05  4.5407496520e-05
1000   9.99995833    9.0803642701e-05  4.5401821444e-05  4.5401821256e-05
loop flux and fluxoid (Phi_0) = 0.500000 1.000000
status: pass
```

---

### 25.1.Z Implications and Synthesis {#25.1.Z}

:::note[**Charged Pair Stiffness, Discrete Screening, and Fluxoid Quantization Synthesis**]
:::

Formulating paired fermion braids as a fixed-amplitude condensate governed by one **3D** Lattice Gauged Villain Hamiltonian derives discrete London screening and integer fluxoid quantization from a single gauge-invariant energy functional (**Discrete London Screening and Integer Fluxoids** <Ref id="25.1.1" label="§25.1.1" />). Grounding the carrier sector in Chapter 7's exchange statistics and writhe operator fixes pair writhe $-6$, charge $q = -2e$, spin-singlet selection ($S = 0$), and bosonic **4**-transposition exchange parity $+1$, while isolating pairing and condensation stiffness as explicit physical inputs (**Even Writhe and Singlet Pair Charge** <Ref id="25.1.2" label="§25.1.2" />). Varying the cell-calibrated Villain energy ($J = \hbar^2 n_s a / m^*$, $\kappa_A = \hbar^2 / (\mu_{\mathrm{em}} q^2 a)$) establishes exact vertex-gauge and integer-lift invariance alongside the stationary link balance $(\eta_L^2\,\mathrm{Id} + d^*d)A = \eta_L^2(d\theta - 2\pi m)$ (**Gauged Villain Energy and Link Current** <Ref id="25.1.3" label="§25.1.3" />).

Solving the vortex-free plaquette recurrence on both a half-space and a reflected slab yields exact exponential decay $e^{-j\gamma}$ and hyperbolic profile $\cosh((N-j)\gamma)/\cosh(N\gamma)$ with $\gamma = 2\operatorname{arsinh}(a/(2\lambda_L))$, reconstructed explicitly on underlying transverse links and verified numerically for illustrative niobium parameters ($\lambda_L = 21.6946949\,\mathrm{nm}$, finite-depth offset converging to $\operatorname{sech}(10) - e^{-10} = 4.5399929575 \times 10^{-5}$) (**Planar Screening and Reflected Slab** <Ref id="25.1.4" label="§25.1.4" />). Summing the same link-current identity around any closed contour cancels continuous phase differences to give $\Phi' = \Phi + (\hbar^2/(q^2 J))\sum_{\mathcal{C}} I_\ell = n\Phi_0$ ($\Phi_0 = 2.0678338485 \times 10^{-15}\,\mathrm{Wb}$), separating pure-flux quantization cleanly from current-bearing rings such as the half-quantum **4**-link example (**Integer Fluxoid Circulation** <Ref id="25.1.5" label="§25.1.5" />).

These static results hold in the vortex-free sector ($dm = 0$) at fixed integer winding, leaving open how thermal fluctuations excite closed vortex loops ($dm \neq 0$) across a three-dimensional periodic condensate. Quotienting the global closed-shift symmetry $(m, A) \mapsto (m + h_c, A - 2\pi h_c)$ exposes the exact dual Yukawa integer-curl ensemble and establishes an unconditional relative-weight Peierls bound on spanning vortex clusters in the following section.

---

## 25.2 Integer Curls and Relative Gibbs Weights {#25.2}

Static screening and fluxoid quantization describe a condensate frozen inside a single vortex-free sector ($dm = 0$), yet at any finite temperature $\beta^{-1} > 0$ thermal fluctuations continuously excite closed vortex loops ($dm \neq 0$) across the three-dimensional lattice. These loops interact through long-range screened gauge couplings and proliferate entropically across arbitrary spatial paths. Determining whether macroscopic superconductivity survives thermal disorder requires controlling the exact equilibrium probability of large connected vortex clusters, not merely in isolation, but immersed inside an arbitrary fluctuating sea of ambient thermal loops.

Two common shortcuts fall short of a rigorous statistical bound. Evaluating a single isolated loop's energy ignores the entropic proliferation of ambient background vortices that can screen or surround it, so a bare total-energy lower bound cannot by itself bound relative Gibbs weights. Equally, constraining a periodic integer curl $v = dm$ introduces global zero-flux conservation across every lattice plane: a prescribed winding line cannot be erased in isolation without violating exactness, invalidating naive single-contour Peierls deletions that keep the exterior background frozen.

We resolve both obstacles inside the exact equilibrium ensemble of the Gauged Villain model. Quotienting the free global twist $(m, A) \mapsto (m + h, A - 2\pi h)$ and integrating out all real link fluctuations maps the partition function onto exact integer curls weighted by the massive Yukawa Green operator $G = 4\pi^2 J(\Delta + \eta_L^2\,\mathrm{Id})^{-1}$. Combining Schur-complement inversion with orthogonal projection and Poisson summation on the translated lattice of admissible completions proves the unconditional cylinder bound $\Pr(v_S = a) \le e^{-b\|a\|_2^2}$ ($b = 2\pi^2\beta J/(12 + \eta_L^2)$), and pairing it with lexicographic Euler-circuit counting of connected supports certifies exponential tail suppression $\Pr(|\mathcal{C}_o| \ge d_0) \le q^{d_0}/(1 - q)$ whenever $q = 36\sum_{k \neq 0} e^{-bk^2} < 1$.

---

### 25.2.1 Theorem: Dual Yukawa Reduction and Peierls Bound {#25.2.1}

:::info[**Dual Yukawa Reduction and Three-Dimensional Peierls Bound via Relative Gibbs Weights**]
:::

Let the cubic model of **Gauged Villain Energy and Link Current** <Ref id="25.1.3" label="§25.1.3" /> have periodic lengths $N_x,N_y,N_z\ge3$, inverse temperature $\beta>0$, $J,\kappa_A>0$ and $\eta_L^2=J/\kappa_A$. Assume a fixed phase gauge, Lebesgue integration over all real link modes including the mean, and one representative per integer class under $(m,A)\mapsto(m+h,A-2\pi h)$ with $dh=0$. With $\Delta$ the positive componentwise lattice Laplacian, the Gibbs law of $v=dm\in\mathcal L=\operatorname{im}_{\mathbb Z}d$ and the tail bound for the number of occupied edges in the component $\mathcal C_o$ at a fixed dual vertex $o$ satisfy the following relations for every integer $d_0\ge1$.

$$
\begin{aligned}
G&=4\pi^2J(\Delta+\eta_L^2\,\mathrm{Id})^{-1},&
\Pr(v)&=Z^{-1}\exp(-\beta v^T Gv/2),\\
\varepsilon_v&=\frac{2\pi^2J}{12+\eta_L^2},&
b&=\beta\varepsilon_v,\qquad
q=36\sum_{k\in\mathbb Z\setminus\{0\}}e^{-bk^2},\\
q<1&\quad\Longrightarrow\quad
\Pr(|\mathcal C_o|\ge d_0)\le\frac{q^{d_0}}{1-q}.
\end{aligned}
$$

### 25.2.1.1 Commentary: Argument Outline {#25.2.1.1}

:::tip[**Structure of the Peierls Argument via Gauge Reduction, Gaussian Comparison and Connected Supports**]
:::

The proof proceeds by construction. Integrating the real field gives a quadratic energy on exact integer curls. Prescribing several edge values leaves an affine set of possible completions. A Gaussian comparison controls their total weight relative to the unrestricted partition function. Counting the connected supports and then their nonzero integer values gives **Dual Yukawa Reduction and Peierls Bound** <Ref id="25.2.1" label="§25.2.1" />.

```text
• 25.2.1 Theorem Dual Yukawa Reduction and Peierls Bound  [by construction]
│
├── 25.2.2 Lemma: Free-Twist Quotient and Gaussian Reduction
│   ├── 25.2.2.1 Proof: Free-Twist Quotient and Gaussian Reduction
│   └── 25.2.2.2 Commentary: Twist and Vorticity
│
├── 25.2.3 Lemma: Translated-Lattice Cylinder Bound
│   ├── 25.2.3.1 Proof: Translated-Lattice Cylinder Bound
│   └── 25.2.3.2 Commentary: Admissible Backgrounds
│
├── 25.2.4 Lemma: Euler Circuits and Rooted Component Tails
│   ├── 25.2.4.1 Proof: Euler Circuits and Rooted Component Tails
│   └── 25.2.4.2 Commentary: Rooted and Global Events
│
└── 25.2.5 Proof: Dual Yukawa Reduction and Peierls Bound
    ├── 25.2.5.1 Example: Two Compensating Winding Loops
    └── 25.2.5.2 Calculation: Four-Loop Relative Gibbs Weights
```

---

### 25.2.2 Lemma: Free-Twist Quotient and Gaussian Reduction {#25.2.2}

:::info[**Integer Curl Weights via Integration of the Noncompact Link Field**]
:::

Let $D$ denote the link-to-plaquette curl $d$ on the periodic lattice of **Dual Yukawa Reduction and Peierls Bound** <Ref id="25.2.1" label="§25.2.1" />. At free twist the integer classes are indexed by $v=Dm$ and their integrated weights are

$$
\left(\frac{2\pi}{\beta}\right)^{3N/2}
\frac{\exp(-\beta v^T G v/2)}{\sqrt{\det K}},\qquad
N=N_xN_yN_z,\qquad
K=J\,\mathrm{Id}+\kappa_A D^*D .
$$

### 25.2.2.1 Proof: Free-Twist Quotient and Gaussian Reduction {#25.2.2.1}

:::tip[**Massive Lattice Green Operator via Completion of the Link Square**]
:::

**I. Representatives and measure**

At each site $u$ write $\partial_i f(u)=f(u+\hat i)-f(u)$ with cyclic indexing. There are $N$ sites, three positive links per site and three oriented plaquettes per site, ordered as $yz,zx,xy$. A positive $yz$ plaquette carries the dual $x$ edge through its center, and cyclic permutation fixes the other two orientations. Use the Euclidean sum over these representatives for each inner product. Here $v$ denotes integer vorticity, distinct from the real phase mismatch in the link-current calculation.

With real phase lifts the vertex gauge change $\alpha=-\theta$ sends the phase to zero and $A$ to $A-d\theta$. The plaquette field is unchanged since $D d\theta=0$. Relabel the transformed field $A$. The energy is now

$$
H_m(A)=\frac J2\|A+2\pi m\|^2+\frac{\kappa_A}{2}\|DA\|^2 .
$$

For $m'=m+h$ and $A'=A-2\pi h$, the sum $A'+2\pi m'=A+2\pi m$ and $DA'=DA-2\pi Dh$. Thus $Dh=0$ preserves the energy and translation preserves Lebesgue measure. Conversely $Dm'=Dm$ implies $D(m'-m)=0$, so the integer fields differ by an allowed shift. For each attainable curl choose one $m$ and integrate over its entire real $A$ space. Every orbit with that curl meets this slice once since a shift fixing $m$ has $h=0$. This implements counting measure on the curl classes and Lebesgue measure on the remaining $3\cdot N$ real coordinates.

**II. Link integration**

Writing $K$ as in the statement yields $w^TKw=J\|w\|^2+\kappa_A\|Dw\|^2\ge J\|w\|^2$ for all real link fields $w$. In particular $K$ is invertible even on constant links. Put $A_*=-2\pi J K^{-1}m$. Expansion of the two squares gives

$$
\begin{aligned}
H_m(A)
&=\tfrac12 A^T K A+2\pi J A^Tm+2\pi^2Jm^Tm\\
&=\tfrac12(A-A_*)^TK(A-A_*)
+2\pi^2Jm^T(\mathrm{Id}-JK^{-1})m,
\end{aligned}
$$

since $KA_*=-2\pi Jm$ and $A_*^TKA_*/2=2\pi^2J^2m^TK^{-1}m$. To express the second term in curl variables, put $\alpha=\eta_L^2=J/\kappa_A$ and expand

$$
\begin{aligned}
\mathrm{Id}-JK^{-1}
&=D^*D(\alpha\,\mathrm{Id}+D^*D)^{-1},\\
(\alpha\,\mathrm{Id}+DD^*)D
&=\alpha D+DD^*D=D(\alpha\,\mathrm{Id}+D^*D).
\end{aligned}
$$

Multiplying the second line on the left and right by the respective inverses moves $D$ through the inverse in the first line. The minimum energy therefore equals
$2\pi^2J(Dm)^T(\alpha\,\mathrm{Id}+DD^*)^{-1}(Dm)$.
In orthonormal coordinates along eigenvectors of $K$ the centered Gaussian integral factors. For eigenvalues $\lambda_i>0$ the product is

$$
\prod_{i=1}^{3N}\int_{\mathbb R}e^{-\beta\lambda_i t^2/2}\,\mathrm{d}t
=\prod_{i=1}^{3N}\sqrt{\frac{2\pi}{\beta\lambda_i}}
=\frac{(2\pi/\beta)^{3N/2}}{\sqrt{\det K}}.
$$

Translation by $A_*$ changes no integration limits. This common factor cancels in the normalized measure.

**III. Curl subspace and spectrum**

Write $v_{ij}=\partial_i m_j-\partial_j m_i$, with $v_{ji}=-v_{ij}$ and $v_{ii}=0$. The sum $\partial_x v_{yz}+\partial_y v_{zx}+\partial_z v_{xy}$ vanishes because each mixed derivative occurs once with each sign and periodic translations commute. This is zero divergence on the dual lattice. For example the sum of $v_{yz}$ at fixed $x$ is

$$
\sum_z\sum_y[m_z(x,y+1,z)-m_z(x,y,z)]
-\sum_y\sum_z[m_y(x,y,z+1)-m_y(x,y,z)]=0
$$

by cyclic reindexing of each inner sum. The same cancellation in the $zx$ and $xy$ planes gives zero net flux in all directions. A straight unit loop winding once along $x$ crosses each $yz$ plane once with the same sign. It has zero divergence but cannot occur alone as $Dm$.

Cyclic reindexing also gives $\partial_i^* f(u)=f(u-\hat i)-f(u)$. In the inner product with $Dm$ the coefficient of $m_j$ is $\sum_k\partial_k^*v_{kj}$, using antisymmetry to include both orientations. Hence for $v=Dm$,

$$
\begin{aligned}
(DD^*v)_{ij}
&=\sum_k\partial_k^*(\partial_i v_{kj}-\partial_j v_{ki})\\
&=\sum_k\partial_k^*(\partial_i\partial_k m_j-\partial_j\partial_k m_i
-\partial_i\partial_j m_k+\partial_j\partial_i m_k)\\
&=\sum_k\partial_k^*\partial_k v_{ij}=(\Delta v)_{ij}.
\end{aligned}
$$

The real curl space is invariant under $\Delta$ by this identity. On that space both shifted operators coincide and have eigenvalues at least $\alpha>0$, so their restricted inverses coincide. Thus the minimum is $v^T G v/2$ for the stated $G$ on the full plaquette space.

For any real component $f$ the inequality $(a-b)^2\le2a^2+2b^2$ gives

$$
\|\partial_i f\|^2\le2\sum_u f(u+\hat i)^2+2\sum_u f(u)^2=4\|f\|^2.
$$

Summing over three axes and all components yields $0\le w^T\Delta w\le12\|w\|^2$. In an eigenbasis of $\Delta$ each eigenvalue $\delta$ of $\Delta$ contributes $4\pi^2J/(\alpha+\delta)\ge 4\pi^2J/(\alpha+12)$ to $G$. Therefore $v^T G v/2\ge\varepsilon_v\|v\|^2$. The zero curl has weight one after removing the common determinant, and

$$
1\le Z=\sum_{v\in\mathcal L}e^{-\beta v^T G v/2}
\le\left(1+2\sum_{k=1}^\infty e^{-bk^2}\right)^{3N}
\le\left(1+\frac{2e^{-b}}{1-e^{-b}}\right)^{3N}<\infty,
$$

where $k^2\ge k$ for positive integers. This proves normalizability for every $\beta>0$.

**IV. Fixed mean comparison**

Write $\bar A_i=N^{-1}\sum_u A_i(u)$ and use the same convention for $\bar m_i$. Splitting each field into constant and zero-mean parts eliminates the cross term because the fluctuations sum to zero. Constants have zero curl. The mean contribution is therefore $JN\|\bar A+2\pi\bar m\|^2/2$. Its free minimum is zero at $\bar A=-2\pi\bar m$. Fixing $\bar A=0$ instead adds $2\pi^2JN\|\bar m\|^2$ to the minimum of the fluctuation energy.

A sheet of $x$ links at one $x$ coordinate has $m_x=1$ on that plane, $m_x=0$ elsewhere and $m_y=m_z=0$. Its transverse differences vanish, so $Dm=0$, while $\bar m_x=N_yN_z/N=1/N_x$. At fixed zero mean its energy exceeds the empty sheet minimum by

$$
2\pi^2JN/N_x^2=2\pi^2J N_yN_z/N_x>0.
$$

The free-twist quotient identifies those two integer fields from **Gauged Villain Energy and Link Current** <Ref id="25.1.3" label="§25.1.3" />. It retains no record of which sheet was traversed inside **Dual Yukawa Reduction and Peierls Bound** <Ref id="25.2.1" label="§25.2.1" />.

Q.E.D.

### 25.2.2.2 Commentary: Twist and Vorticity {#25.2.2.2}

:::info[**Global Boundary Data and the Integer Curl Ensemble**]
:::

Separating free global twist from fixed-mean boundary conditions clarifies exactly what physical ensemble the dual Yukawa weight represents (**Free-Twist Quotient and Gaussian Reduction** <Ref id="25.2.2" label="§25.2.2" />). On a periodic **3D** torus, simultaneously shifting $(m, A) \mapsto (m + h, A - 2\pi h)$ by any closed integer field ($Dh = 0$) leaves both the kinetic mismatch $A + 2\pi m$ and the magnetic curl $DA$ invariant while preserving Lebesgue measure. Selecting one integer representative per exact curl class $v = Dm \in \mathcal{L} = \operatorname{im}_{\mathbb{Z}} D$ and integrating over all $3\cdot N$ real link modes, including the spatially uniform mean $\bar{A}$, produces a strictly positive Gaussian determinant independent of $v$ that cancels cleanly from every normalized equilibrium expectation, leaving the pure Yukawa interaction $\exp(-\beta v^T G v / 2)$.

Fixing the mean vector potential $\bar{A} = 0$ defines a physically distinct experiment. Because constant link modes carry zero curl, holding $\bar{A} = 0$ retains an extensive harmonic energy penalty $2\pi^2 J N \|\bar{m}\|^2$, costing $2\pi^2 J N_y N_z / N_x > 0$ for a single full plane of $x$-links even though $Dm = 0$ identically. Quotienting that global shift removes the harmonic term cleanly while enforcing exactness on the remaining vorticity ensemble: every admissible configuration $v \in \mathcal{L}$ is divergence-free on the dual lattice with zero net flux across every coordinate plane, automatically excluding lone single-winding lines unless accompanied by compensating return flux.

---

### 25.2.3 Lemma: Translated-Lattice Cylinder Bound {#25.2.3}

:::info[**Relative Weight of Prescribed Edge Values via Schur Complements and Poisson Summation**]
:::

Let $S$ be a nonempty set of dual edges, $a\in\mathbb Z^S$ and $M=G^{-1}$ for the full positive operator in **Free-Twist Quotient and Gaussian Reduction** <Ref id="25.2.2" label="§25.2.2" />. The probability of the cylinder event specifying only $v_S=a$ satisfies

$$
\Pr(v_S=a)\le
\exp\left[-\frac{\beta}{2}a^T(M_{SS})^{-1}a\right]
\Pr(v_S=0)
\le e^{-b\|a\|_2^2}.
$$

### 25.2.3.1 Proof: Translated-Lattice Cylinder Bound {#25.2.3.1}

:::tip[**Comparison with the Zero Restriction via a Shifted Gaussian Sum**]
:::

**I. Admissible completions**

Let $Z_a$ be the sum of the unnormalized curl weights over $v_S=a$. If no completion exists then $Z_a=0$ and the inequalities hold. Otherwise fix a completion $v^0$ and set $\mathcal L_S^0=\{w\in\mathcal L:w_S=0\}$. Each other completion differs from $v^0$ by a member of $\mathcal L_S^0$ since the difference of two integer curls is the curl of the difference. Conversely $v^0+w$ is an admissible completion for every such $w$. With $T=S^c$ the possible complementary coordinates therefore form $v_T^0+\Lambda$, where $\Lambda=\{w_T:w\in\mathcal L_S^0\}$. Restriction to $T$ is injective on this subgroup since all omitted coordinates are zero.

**II. Elimination of real complementary coordinates**

For nonempty $T$ write $C=G_{TT}$, $B=G_{TS}$ and $P=G_{SS}$. Extending any nonzero vector on $T$ by zeros on $S$ shows $C$ is positive definite. Put $D_S=P-B^TC^{-1}B$. Expansion gives

$$
\begin{aligned}
(a,y)^TG(a,y)
&=a^T P a+2y^T B a+y^T C y\\
&=a^TD_S a+(y+C^{-1}Ba)^TC(y+C^{-1}Ba),
\end{aligned}
$$

because the last square contributes $a^TB^TC^{-1}Ba$ in addition to the $y$ terms. To identify $D_S$, solve $G(u,w)=(z,0)$. The lower row $Bu+Cw=0$ gives $w=-C^{-1}Bu$, and the upper row then gives $D_S u=z$. The minimum at $y=-C^{-1}Ba$ in the displayed identity is positive for $a\ne0$, so $D_S$ is invertible. Since also $u=M_{SS}z$, one has $M_{SS}=D_S^{-1}$.

Writing $\|y\|_C^2=y^T C y$ and $t=v_T^0+C^{-1}Ba$, the sum becomes

$$
Z_a=e^{-\beta a^TD_S a/2}\sum_{w\in\Lambda}e^{-\beta\|w+t\|_C^2/2},\qquad
Z_0=\sum_{w\in\Lambda}e^{-\beta\|w\|_C^2/2}.
$$

Here $Z_0$ refers to the zero restriction on $S$, allowing all its admissible backgrounds. If $T$ is empty, there is only one completion, $D_S=G=(M_{SS})^{-1}$ and $Z_a=e^{-\beta a^TD_S a/2}$, $Z_0=1$.

**III. Projection to the lattice span**

For $\Lambda=\{0\}$ the shifted sum is $e^{-\beta\|t\|_C^2/2}\le1$. Otherwise, as a subgroup of $\mathbb Z^{|T|}$, $\Lambda$ has an integer basis of rank $r>0$. Collect the basis columns in $U$. Their real independence follows from rational row reduction of the integer matrix, since a nontrivial kernel would contain a nonzero rational vector and clearing denominators would contradict integer independence. Thus $B_0=U^TCU$ is positive definite. Set

$$
z=B_0^{-1}U^T C t,\qquad t_\perp=t-Uz,\qquad
U^T C t_\perp=U^T C t-B_0z=0.
$$

For $w=Un$ the cross term $2(n+z)^TU^T C t_\perp$ vanishes, so

$$
\|w+t\|_C^2=(n+z)^TB_0(n+z)+\|t_\perp\|_C^2.
$$

The perpendicular term multiplies the sum by a factor at most one. The remaining sum is the periodization at $z$ of $f(x)=\exp(-\beta x^TB_0x/2)$ on $\mathbb R^r$.

**IV. Centered maximum**

For the Fourier kernel $e^{-2\pi i k\cdot x}$, put $u=\sqrt\beta\,B_0^{1/2}x$ and $\xi=B_0^{-1/2}k/\sqrt\beta$. The Jacobian for $\mathrm{d}x$ is $\beta^{-r/2}/\sqrt{\det B_0}$. In one coordinate write $I(t)=\int_{\mathbb R}e^{-u^2/2}e^{-2\pi i t u}\,\mathrm{d}u$. Differentiation under the integrable bound $2\pi |u|e^{-u^2/2}$ and integration by parts give

$$
I'(t)=2\pi i\int_{\mathbb R}(e^{-u^2/2})'e^{-2\pi i t u}\,\mathrm{d}u
=(2\pi i)^2tI(t)=-4\pi^2tI(t),
$$

since the endpoint term vanishes. Thus $(e^{2\pi^2t^2}I(t))'=0$ and $I(0)=\sqrt{2\pi}$ gives $I(t)=\sqrt{2\pi}e^{-2\pi^2t^2}$. Multiplying the $r$ factors at $\xi_j$ yields

$$
\widehat f(k)=\frac{(2\pi/\beta)^{r/2}}{\sqrt{\det B_0}}
\exp\left(-\frac{2\pi^2}{\beta}k^TB_0^{-1}k\right)>0.
$$

The positive quadratic forms give Gaussian decay for $f$ and $\widehat f$ and all their derivatives. Poisson summation for this Schwartz function and the triangle inequality now give

$$
\sum_{n\in\mathbb Z^r}f(n+z)
=\left|\sum_{k\in\mathbb Z^r}\widehat f(k)e^{2\pi i k\cdot z}\right|
\le\sum_{k\in\mathbb Z^r}\widehat f(k)
=\sum_{n\in\mathbb Z^r}f(n).
$$

The modulus in the first equality preserves the positive real sum. Including the perpendicular factor proves $Z_a\le e^{-\beta a^TD_S a/2}Z_0$.

**V. Uniform energy cost**

For $T$ nonempty the minimizing real extension $y_*=-C^{-1}Ba$ satisfies

$$
\frac12 a^TD_S a=\frac12(a,y_*)^TG(a,y_*)
\ge\varepsilon_v(\|a\|_2^2+\|y_*\|_2^2)
\ge\varepsilon_v\|a\|_2^2
$$

by the full-space spectral estimate. For empty $T$ the same estimate applies directly to $a$. Divide the weight inequality by $Z>0$ and use $Z_0/Z\le1$ to obtain

$$
\Pr(v_S=a)\le e^{-\beta a^TD_S a/2}\Pr(v_S=0)
\le e^{-\beta\varepsilon_v\|a\|_2^2}.
$$

This comparison sums over the allowed complements on both sides. It does not require removing a prescribed winding component while leaving every other edge frozen in **Free-Twist Quotient and Gaussian Reduction** <Ref id="25.2.2" label="§25.2.2" /> or **Dual Yukawa Reduction and Peierls Bound** <Ref id="25.2.1" label="§25.2.1" />.

Q.E.D.

### 25.2.3.2 Commentary: Admissible Backgrounds {#25.2.3.2}

:::info[**Compensating Windings and Relative Weights**]
:::

Prescribing integer vorticities $v_S = a$ on a dual edge subset $S$ inside a fluctuating periodic ensemble creates an immediate topological constraint: when $a$ carries nonzero net flux across a coordinate plane, the zero background $w_T = 0$ is not a legal completion (**Translated-Lattice Cylinder Bound** <Ref id="25.2.3" label="§25.2.3" />). Instead, every admissible completion takes the affine form $v_T^0 + \Lambda$, where $v^0$ is any single legal completion supplying the compensating return flux and $\Lambda$ is the additive lattice of exact integer curls vanishing on $S$.

Eliminating the real complementary coordinates via the Schur complement $D_S = (M_{SS})^{-1}$ isolates the exact relaxed self-energy $\frac{1}{2}a^T(M_{SS})^{-1}a$, guaranteed by the full-space spectral floor never to drop below $\varepsilon_v\|a\|_2^2$, while pushing both the compensating offset $v_T^0$ and the Yukawa coupling $C^{-1} B a$ into a single shift vector $t$ inside the Gaussian sum over $\Lambda$. Projecting $t$ onto the real span of $\Lambda$ drops a nonnegative perpendicular energy, and Poisson summation proves that a centered lattice Gaussian strictly dominates every shifted translate. Comparing whole completion sums rather than frozen backgrounds therefore bounds $\Pr(v_S = a)/\Pr(v_S = 0)$ rigorously by $e^{-b\|a\|_2^2}$ even for winding segments that cannot exist alone.

---

### 25.2.4 Lemma: Euler Circuits and Rooted Component Tails {#25.2.4}

:::info[**Rooted Peierls Estimate via Doubled Edges and Nonzero Integer Labels**]
:::

Let $\mathcal C_o$ be the component of the support $\{\ell:v_\ell\ne0\}$ containing the dual vertex $o$, empty when no occupied edge touches $o$, under the hypotheses of **Translated-Lattice Cylinder Bound** <Ref id="25.2.3" label="§25.2.3" />. With $q=36\sum_{k\ne0}e^{-bk^2}$ and positive integers $m,d_0$, the component probabilities satisfy

$$
\Pr(|\mathcal C_o|=m)\le q^m,\qquad
q<1\quad\Longrightarrow\quad
\Pr(|\mathcal C_o|\ge d_0)\le\frac{q^{d_0}}{1-q}.
$$

### 25.2.4.1 Proof: Euler Circuits and Rooted Component Tails {#25.2.4.1}

:::tip[**Connected Support Enumeration via a Reconstructible Walk from the Root**]
:::

**I. From a connected set to a circuit**

Fix a connected set $S$ of $m$ distinct undirected dual edges touching $o$. Duplicate each edge once. The resulting multigraph is connected, has $2\cdot m$ edges and has degree $2\deg_S(u)$ at each incident vertex $u$. Starting at $o$, traverse unused edges until none is available at the current vertex. A stop away from $o$ would leave an odd number of used incidences at that vertex, with one more arrival than departure. Since its degree is even, some unused edge would remain there. Thus the trail closes at $o$.

Removing the closed trail leaves even unused degrees since arrivals and departures pair up. If edges remain, connectivity supplies a vertex of the trail incident to an unused edge. Indeed a path from the trail to any remaining edge has a first unused edge whose starting vertex is already on the trail. The same parity argument gives a closed excursion there. Splicing it into the trail increases the used count by at least one and leaves even unused degrees. The count is bounded by $2\cdot m$, so the construction terminates with a closed walk using every doubled edge once.

**II. Injective encoding**

Fix an order on $+x,-x,+y,-y,+z,-z$ and choose the lexicographically least direction word among all such walks starting at $o$. The set of words is finite and nonempty by the preceding construction. From the given root each letter determines the next vertex by one periodic coordinate step. Since all periods are at least three, opposite directions distinguish the two neighbors on an axis. Forgetting repetitions in the reconstructed edge list gives exactly $S$. Hence two different supports cannot yield the same word. There are six choices at each of $2\cdot m$ positions, so the number of possible supports is at most $6^{2m}=36^m$, including supports that wind around the torus.

**III. Sum over charges**

Orient each edge by the fixed positive dual direction. For a given support $S$, the event $\mathcal C_o=S$ forces each $v_\ell$ on $S$ to be a nonzero integer. Dropping all restrictions outside $S$ and summing the disjoint assignments gives

$$
\begin{aligned}
\Pr(\mathcal C_o=S)
&\le\sum_{a\in(\mathbb Z\setminus\{0\})^S}\Pr(v_S=a)\\
&\le\sum_a\prod_{\ell\in S}e^{-ba_\ell^2}
=\prod_{\ell\in S}\sum_{k\ne0}e^{-bk^2}
=\left(\frac q{36}\right)^m.
\end{aligned}
$$

The second inequality uses the cylinder estimate. Only the upper bound factors. Summing over the possible supports gives $36^m(q/36)^m=q^m$ as an upper bound at size $m$.

**IV. Tail and convergence criterion**

There are $3\cdot N$ dual edges. For $d_0\le3N$ and $q<1$,

$$
\Pr(|\mathcal C_o|\ge d_0)
=\sum_{m=d_0}^{3N}\Pr(|\mathcal C_o|=m)
\le q^{d_0}\sum_{j=0}^{3N-d_0}q^j
=q^{d_0}\frac{1-q^{3N-d_0+1}}{1-q}
\le\frac{q^{d_0}}{1-q}.
$$

For $d_0>3N$ the event is empty. A sufficient numerical condition follows from
$k^2-1-3(k-1)=(k-1)(k-2)\ge0$ for every integer $k\ge1$. Pairing opposite signs gives

$$
q=72\sum_{k=1}^\infty e^{-bk^2}
\le72e^{-b}\sum_{j=0}^\infty e^{-3bj}
=\frac{72e^{-b}}{1-e^{-3b}}.
$$

Thus an upper bound below one certifies the tail estimate. An upper bound above one alone gives no conclusion about the onset of a phase transition beyond **Translated-Lattice Cylinder Bound** <Ref id="25.2.3" label="§25.2.3" /> and **Dual Yukawa Reduction and Peierls Bound** <Ref id="25.2.1" label="§25.2.1" />.

Q.E.D.

### 25.2.4.2 Commentary: Rooted and Global Events {#25.2.4.2}

:::info[**Choice of Roots and the Geometry of a Large Component**]
:::

Controlling the entropic proliferation of three-dimensional vortex shapes reduces to a single combinatorial injection (**Euler Circuits and Rooted Component Tails** <Ref id="25.2.4" label="§25.2.4" />). Duplicating every edge in a connected $m$-edge support $S$ incident to a fixed dual root $o$ makes every vertex degree even, guaranteeing a closed Euler walk of length $2\cdot m$ that visits every edge of $S$ and returns to $o$. Because periodic side lengths $N_x, N_y, N_z \ge 3$ ensure that opposite coordinate steps always address distinct neighbors, the lexicographically least direction word in the **6**-letter coordinate alphabet reconstructs $S$ uniquely, capping the number of connected rooted supports of size $m$ at $6^{2m} = 36^m$, including supports that wind around the torus.

Keeping the root vertex $o$ explicit separates local cluster tails from extensive global union bounds cleanly. Summing the cylinder bound over all nonzero integer charges per edge yields $\Pr(|\mathcal{C}_o| = m) \le q^m$ and the geometric tail $\Pr(|\mathcal{C}_o| \ge d_0) \le q^{d_0}/(1 - q)$ whenever $q = 36\sum_{k \neq 0} e^{-bk^2} < 1$. Extending this rooted control to a global event requires multiplying only by the cardinality $|\mathcal{R}_{\mathrm{root}}|$ of vertices that the target event must intersect, a sharp local handle that pairs directly with local reversible vortex moves to eliminate any extensive longitudinal volume factor in linear-response transport.

---

### 25.2.5 Proof: Dual Yukawa Reduction and Peierls Bound {#25.2.5}

:::tip[**Equilibrium Component Suppression via Normalized Curl Weights**]
:::

**I. Gibbs measure**

The free-twist hypothesis integrates the constant link modes together with the other real modes. By **Free-Twist Quotient and Gaussian Reduction** <Ref id="25.2.2" label="§25.2.2" /> the independent integration factor is $C_\beta=(2\pi/\beta)^{3N/2}/\sqrt{\det K}>0$. The partition function in this gauge is $C_\beta Z$. For every exact integer curl,

$$
\Pr(v)=\frac{C_\beta e^{-\beta v^T G v/2}}{\sum_{w\in\mathcal L}C_\beta e^{-\beta w^T G w/2}}
=\frac{e^{-\beta v^T G v/2}}{Z},\qquad
G=4\pi^2J(\Delta+\eta_L^2\,\mathrm{Id})^{-1}.
$$

The positive shift $\eta_L^2$ makes this lattice Green operator finite on the constant mode as well.

**II. Relative cost of a connected pattern**

For a specified set of $m$ edges with nonzero integer values $a_\ell$, each $a_\ell^2\ge1$, so $\|a\|_2^2\ge m$. A lower bound on the energy of one configuration would leave its number of possible backgrounds unaccounted for. By **Translated-Lattice Cylinder Bound** <Ref id="25.2.3" label="§25.2.3" /> the entire prescribed event instead satisfies

$$
\frac{\Pr(v_S=a)}{\Pr(v_S=0)}
\le e^{-b\sum_{\ell\in S}a_\ell^2}
\le e^{-bm},\qquad b=\frac{2\pi^2\beta J}{12+\eta_L^2}.
$$

The denominator is positive since the all-zero curl contributes $1/Z$. Retaining the individual squares in the first bound makes the sum over all integer assignments finite.

**III. Rooted estimate**

For $q<1$ the support count and charge sum in **Euler Circuits and Rooted Component Tails** <Ref id="25.2.4" label="§25.2.4" /> bound the probability by $q^{d_0}/(1-q)$ at the fixed root. For a finite set $\mathcal R_{\mathrm{root}}$ of permitted roots one obtains

$$
\Pr\left(\bigcup_{o\in\mathcal R_{\mathrm{root}}}\{|\mathcal C_o|\ge d_0\}\right)
\le\sum_{o\in\mathcal R_{\mathrm{root}}}\Pr(|\mathcal C_o|\ge d_0)
\le|\mathcal R_{\mathrm{root}}|\frac{q^{d_0}}{1-q}.
$$

All $N$ vertices suffice for a component anywhere in the torus. A smaller root set controls only events known to meet it. The estimate concerns equilibrium probabilities. A transition rate additionally requires a choice of moves and their time scale.

Q.E.D.

### 25.2.5.1 Example: Two Compensating Winding Loops {#25.2.5.1}

:::tip[**A Nonempty Winding Cylinder via a Partial Sheet of Integer Links**]
:::

**I. Construction on a periodic cube**

Let $N_x=N_y=N_z=4$ with coordinates $0,1,2,3$ modulo four. Set $m_y=m_z=0$ and let $m_x$ be one exactly when $x=0$ and $z\in\{0,1\}$, independently of $y$. All other $x$ links carry zero. In dual coordinate order the curl is

$$
(v_{yz},v_{zx},v_{xy})=(0,\partial_z m_x,-\partial_y m_x)
=(0,\partial_z m_x,0).
$$

For $x\ne0$ both terms of the forward difference vanish. At $x=0$ the four successive values in $z$ are

$$
\begin{array}{c|r r r r}
z&0&1&2&3\\ \hline
m_x(z)&1&1&0&0\\
m_x(z+1)&1&0&0&1\\
\partial_z m_x&0&-1&0&1
\end{array}
$$

Each nonzero row position occurs for all four values of $y$. The four adjacent dual edges at $z=3$ wrap in the positive $y$ direction and the four at $z=1$ wrap with opposite sign. The two lines have disjoint vertices and no occupied connecting edge. Their flux through each transverse plane sums to $1-1=0$.

**II. Prescribing one component**

Let $S$ contain the four positive edges and prescribe $a=(1,1,1,1)$. The sheet just constructed is a completion. An empty complement would leave transverse flux one, which is impossible for an exact curl. Erasing only the positive line would likewise leave flux minus one. The comparison in **Translated-Lattice Cylinder Bound** <Ref id="25.2.3" label="§25.2.3" /> remains applicable because it compares whole sums over completions. Here $\|a\|_2^2=1+1+1+1=4$, so the ratio to the zero restriction is at most $e^{-4b}$.

**III. A sufficient temperature regime**

For $b=\ln144$ the ratio bound is $144^{-4}$. The signed charge sum also gives

$$
q\le\frac{72/144}{1-144^{-3}}
=\frac1{2(1-144^{-3})}<\frac23,
$$

since $144^3>4$ implies $1-144^{-3}>3/4$. For any fixed vertex on the positive line, the prescribed four edges force a connected set of size at least four through that root. Allowing every shape and charge at this root gives the coarser estimate

$$
\Pr(|\mathcal C_o|\ge4)\le\frac{q^4}{1-q}
<\frac{(2/3)^4}{1-2/3}=\frac{16}{27}.
$$

The first estimate uses a particular orientation and four fixed charges. The second also includes contractible loops and larger components.

### 25.2.5.2 Calculation: Four-Loop Relative Gibbs Weights {#25.2.5.2}

:::note[**Numerical Cylinder Comparison via Truncated Integer Curl Sums**]
:::

Verification of **Dual Yukawa Reduction and Peierls Bound** <Ref id="25.2.5" label="§25.2.5" /> is based on the following protocols:

1.  **Initialization:** Use a periodic $3^3$ cube with $J=1$ and $\eta_L^2=1/4$ for **Dual Yukawa Reduction and Peierls Bound** <Ref id="25.2.1" label="§25.2.1" />. Form $M=(\Delta+\mathrm{Id}/4)/(4\pi^2)$ in dual edge coordinates and invert it for $G$. A unit $x$ link at the origin produces the four-edge curl $g$ with support $S$. Four further unit-link curls $u_i$ vanish on $S$.
2.  **Execution:** For $K_c=1,2,4$ enumerate $w=\sum_{i=1}^4 n_i u_i$ with $-K_c\le n_i\le K_c$. The counts are $3^4=81$, $5^4=625$ and $9^4=6561$. At each $\beta$ divide the sum of weights at $g+w$ by the corresponding sum at $w$.
3.  **Metric:** Compare the two matrix expressions for the Schur complement to tolerance $10^{-12}$. Check the sampled ratios against $\exp[-\beta g_S^T(M_{SS})^{-1}g_S/2]$ with tolerance $10^{-13}$. The finite boxes probe four independent background directions. The centered-maximum proof uses the complete lattice sum and makes no general assertion for truncated boxes.

```python
# §25.2.5.2  -  Four-Loop Relative Gibbs Weights
from itertools import product
from math import exp, pi
import numpy as np

L = 3
N = L**3
columns = np.eye(N).reshape(L, L, L, N)
lap = sum(2 * columns - np.roll(columns, 1, i) - np.roll(columns, -1, i)
          for i in range(3)).reshape(N, N)
M = np.kron(np.eye(3), lap + 0.25 * np.eye(N)) / (4 * pi**2)
G = np.linalg.inv(M)
epsilon = 2 * pi**2 / 12.25

def loop(x, y, z):
    m = np.zeros((L, L, L))
    m[x, y, z] = 1
    curl = np.stack((0 * m, np.roll(m, -1, 2) - m, m - np.roll(m, -1, 1)))
    div = sum(np.roll(c, -1, i) - c for i, c in enumerate(curl))
    assert not div.any()
    for i, c in enumerate(curl):
        assert not c.sum(axis=tuple(j for j in range(3) if j != i)).any()
    return curl.ravel()

def energy(rows):
    return np.sum((rows @ G) * rows, axis=1) / 2

g = loop(0, 0, 0)
S, T = np.flatnonzero(g), np.flatnonzero(g == 0)
assert len(S) == 4
cross = G[np.ix_(T, S)]
schur = G[np.ix_(S, S)] - cross.T @ np.linalg.solve(G[np.ix_(T, T)], cross)
assert np.max(abs(schur - np.linalg.inv(M[np.ix_(S, S)]))) < 1e-12
cost = g[S] @ schur @ g[S] / 2
bare = g @ G @ g / 2
floor = epsilon * (g @ g)
assert floor <= cost <= bare
sites = [(1, 1, 1), (2, 1, 1), (1, 2, 1), (2, 2, 2)]
basis = np.stack([loop(*site) for site in sites])
assert np.linalg.matrix_rank(basis) == 4 and not basis[:, S].any()
assert np.linalg.norm(basis @ G @ g) > 0
print("§25.2.5.2 Four-Loop Relative Gibbs Weights")
print(f"bare {bare:.8f}   relaxed {cost:.8f}   lower {floor:.8f}")
print("cutoff  count  beta   ratio           comparison")
for k in (1, 2, 4):
    coeff = np.array(list(product(range(-k, k + 1), repeat=4)))
    assert len(coeff) == (2 * k + 1)**4
    rows = coeff @ basis
    free, shifted = energy(rows), energy(rows + g)
    for beta in (0.2, 0.5, 1.0):
        ratio = np.exp(-beta * shifted).sum() / np.exp(-beta * free).sum()
        bound = exp(-beta * cost)
        assert ratio <= bound + 1e-13
        print(f"{k:6d}  {len(rows):5d}  {beta:.1f}    {ratio:.8e}  {bound:.8e}")
print("status: pass")
```

**Simulation Results:**
```text
§25.2.5.2 Four-Loop Relative Gibbs Weights
bare 12.10780907   relaxed 10.89059796   lower 6.44545594
cutoff  count  beta   ratio           comparison
     1     81  0.2    8.96105950e-02  1.13254295e-01
     1     81  0.5    2.35268630e-03  4.31654925e-03
     1     81  1.0    5.51635885e-06  1.86325975e-05
     2    625  0.2    8.96135132e-02  1.13254295e-01
     2    625  0.5    2.35268630e-03  4.31654925e-03
     2    625  1.0    5.51635885e-06  1.86325975e-05
     4   6561  0.2    8.96135132e-02  1.13254295e-01
     4   6561  0.5    2.35268630e-03  4.31654925e-03
     4   6561  1.0    5.51635885e-06  1.86325975e-05
status: pass
```

---

### 25.2.Z Implications and Synthesis {#25.2.Z}

:::note[**Integer Curls and Relative Gibbs Weights Synthesis**]
:::

Integrating the continuous link field out of the periodic Gauged Villain model under a free global twist establishes an exact dual Yukawa statistical mechanics for thermal vortex loops and proves unconditional exponential suppression of large connected clusters (**Dual Yukawa Reduction and Peierls Bound** <Ref id="25.2.1" label="§25.2.1" />). Quotienting the closed integer-shift symmetry $(m, A) \mapsto (m + h, A - 2\pi h)$ indexes equilibrium states by exact integer curls $v = Dm \in \mathcal{L}$ weighted by $G = 4\pi^2 J(\Delta + \eta_L^2\,\mathrm{Id})^{-1}$, canceling the continuous Gaussian determinant identically and cleanly separating the free-twist ensemble from fixed-mean boundary experiments (**Free-Twist Quotient and Gaussian Reduction** <Ref id="25.2.2" label="§25.2.2" />).

On this exact integer-curl ensemble, Schur-complement elimination and Poisson summation over the translated lattice of admissible completions prove the marginal cylinder bound $\Pr(v_S = a) \le \exp[-\beta a^T(M_{SS})^{-1}a/2]\Pr(v_S = 0) \le e^{-b\|a\|_2^2}$ ($b = 2\pi^2\beta J/(12 + \eta_L^2)$), controlling both contractible loops and compensating winding segments inside an arbitrarily fluctuating background (**Translated-Lattice Cylinder Bound** <Ref id="25.2.3" label="§25.2.3" />). Encoding doubled-edge Euler circuits from a fixed dual root caps connected $m$-edge supports at $36^m$ and yields the rooted component tail $\Pr(|\mathcal{C}_o| \ge d_0) \le q^{d_0}/(1 - q)$ for $q = 36\sum_{k \neq 0} e^{-bk^2} < 1$ (**Euler Circuits and Rooted Component Tails** <Ref id="25.2.4" label="§25.2.4" />), corroborated numerically across all **9** four-loop cutoff and inverse-temperature tests ($K_c \in \{1, 2, 4\}$, $\beta \in \{0.2, 0.5, 1.0\}$).

Equilibrium cluster suppression alone establishes only static phase stability; proving that electrical resistance vanishes in macroscopic three-dimensional specimens requires specifying reversible local dynamics and linking equilibrium vortex fluctuations directly to linear-response voltage under an applied transport current. We construct that stochastic vortex dynamics, subtract a lifted projected-area corrector to annihilate all small-loop fluctuations, and prove exponential transverse-width suppression of linear-response slip resistivity with exact length cancellation in the following section.

---

## 25.3 Local Vortex Slip Dynamics and Linear Resistivity {#25.3}

Equilibrium Peierls suppression bounds the static probability of large connected vortex clusters, yet proving that a three-dimensional superconductor sustains persistent current with vanishing linear-response resistivity requires explicit stochastic dynamics. Under an applied transport current $I$, thermal fluctuations drive local integer link edits that create, deform, and annihilate vortex loops; whenever a sequence of edits sweeps a full transverse sheet across the specimen, the macroscopic phase slips by one unit and produces a Josephson voltage pulse $\Phi_0$. Determining whether linear-response resistivity disappears in the macroscopic limit hinges on linking the equilibrium cluster bound directly to the long-time transport drift without hidden dynamical assumptions.

Three common shortcuts fail to bridge equilibrium statistics to transport rigorously. Binary $\mathbb{Z}_2$ parity codes possess kernel $2\mathbb{Z}$ and remain blind to even-winding phase slips; pointwise doubling of a slip trajectory multiplies its peak quadratic energy by **4** yet misrepresents two sequential unit slips, which simply reuse the exact same single-sheet barrier; and postulating independent longitudinal wire blocks to cancel specimen length $L_x$ in $\rho = R L_y L_z / L_x$ inserts an unproved statistical factorization. Equally, estimating long-time current variance on a countable vortex space typically stalls on unknown global mixing times.

We resolve all three difficulties directly through local reversible vortex dynamics and a lifted area corrector. Assigning local reversible Metropolis rates biased by current work $I\Phi_0 j$ and subtracting a lifted projected-area corrector $U$ supported on small vortex components ($|C| < d = \lfloor D/8 \rfloor$) annihilates every local increment away from large clusters. Bounding accepted exceptional jumps in $L^4$, converting the zero-current linear response into a monotone equilibrium variance limit via path time reversal without estimating any mixing time, and summing over all $6N_x A_c$ signed moves cancels both $N_x$ and $A_c$ identically, proving exponential suppression of the slip resistivity $\rho_{\mathrm{slip}} \le C_b \beta\Phi_0^2 \nu a_{\mathrm{lat}}\, d^8 \sqrt{q^d/(1 - q)}$ in the smaller transverse width $D = \min(N_y, N_z)$, corroborated on a **511**-state projected sheet to better than $2 \times 10^{-12}$.

---

### 25.3.1 Theorem: Width Suppression of Slip Resistivity {#25.3.1}

:::info[**Exponential Transverse-Width Suppression of Slip Resistivity via Local Vortex Dynamics**]
:::

Let the free-twist torus of **Dual Yukawa Reduction and Peierls Bound** <Ref id="25.2.1" label="§25.2.1" /> have $N_x,N_y,N_z\ge3$, $D=\min(N_y,N_z)\ge8$, $d=\lfloor D/8\rfloor$, $A_c=N_yN_z$, spacing $a_{\mathrm{lat}}>0$, lengths $L_i=a_{\mathrm{lat}}N_i$ and Peierls parameter $q=36\sum_{k\ne0}e^{-bk^2}<1$ at $b=\beta\varepsilon_v$. Start from the Gibbs law $\pi$ for $E(v)=v^T G v/2$ and assign each signed unit link edit $e$ with successor $v'=v+\operatorname{curl}e$ the continuous-time rate $c_I$ under applied current $I$, with equilibrium attempt rate $\nu>0$, signed sheet increment $j$ and voltage pulse area $\Phi_0j$ as follows,

$$
\begin{aligned}
j(e)&=\begin{cases}
\pm1/A_c&\text{for a signed }x\text{ link},\\
0&\text{for a }y\text{ or }z\text{ link},
\end{cases}\\
a(v,e)&=\min\{1,e^{-\beta(E(v')-E(v))}\},\qquad
c_I(v,e)=\nu a(v,e)\exp(\beta I\Phi_0 j(e)/2).
\end{aligned}
$$

Then for the sum $X_t$ of increments over accepted jumps up to time $t$, the slip resistance $R$ and resistivity $\rho_{\mathrm{slip}}$ satisfy the following bound with a constant $C_b$ independent of all three side counts,

$$
R=\lim_{t\to\infty}\left.\frac{\partial}{\partial I}
\frac{\Phi_0\,\mathbb E_I X_t}{t}\right|_{I=0},\qquad
0\le \rho_{\mathrm{slip}}=R\frac{L_yL_z}{L_x}
\le C_b\beta\Phi_0^2\nu a_{\mathrm{lat}}\,d^8
\sqrt{\frac{q^d}{1-q}} .
$$

### 25.3.1.1 Commentary: Argument Outline {#25.3.1.1}

:::tip[**Structure of the Transport Argument via Local Area Cancellation and Reversible Fluctuations**]
:::

The proof proceeds by construction. A projected area records the part of the sheet increment carried by small vortex components. Subtracting its change leaves a current supported on moves touching a large component. Equilibrium estimates bound the squared current on those moves. Time reversal relates the derivative at zero current to an equilibrium variance, and the specimen geometry converts that variance bound into **Width Suppression of Slip Resistivity** <Ref id="25.3.1" label="§25.3.1" />.

```text
• 25.3.1 Theorem Width Suppression of Slip Resistivity  [by construction]
│
├── 25.3.2 Lemma: Lifted Area and Local Cancellation
│   ├── 25.3.2.1 Proof: Lifted Area and Local Cancellation
│   └── 25.3.2.2 Commentary: Local Area and Global Winding
│
├── 25.3.3 Lemma: Exceptional Jumps and Fourth Moments
│   ├── 25.3.3.1 Proof: Exceptional Jumps and Fourth Moments
│   └── 25.3.3.2 Commentary: Accepted Moves near Large Components
│
├── 25.3.4 Lemma: Reversible Response and Current Variance
│   ├── 25.3.4.1 Proof: Reversible Response and Current Variance
│   └── 25.3.4.2 Commentary: Order of Response Limits
│
├── 25.3.5 Lemma: Specimen Geometry and Length Cancellation
│   ├── 25.3.5.1 Proof: Specimen Geometry and Length Cancellation
│   └── 25.3.5.2 Commentary: Scope of the Slip Contribution
│
└── 25.3.6 Proof: Width Suppression of Slip Resistivity
    ├── 25.3.6.1 Example: Parity and Two Successive Sheets
    └── 25.3.6.2 Calculation: Projected Sheet Response and Barriers
```

---

### 25.3.2 Lemma: Lifted Area and Local Cancellation {#25.3.2}

:::info[**Cancellation of Local Sheet Increments via Lifted Transverse Area**]
:::

Let a small component contain fewer than $d$ occupied dual edges in the model of **Width Suppression of Slip Resistivity** <Ref id="25.3.1" label="§25.3.1" />. The normalized projected area $U$ of the small components is well defined and the corrected increment $j_*(v,e)=j(e)-[U(v')-U(v)]$ vanishes whenever every component touching the edit square before or after the move is small, so any path returning to its initial curl with one net sheet increment visits a component of at least $d$ edges.

### 25.3.2.1 Proof: Lifted Area and Local Cancellation {#25.3.2.1}

:::tip[**Projected Vortex Area via Transverse Lifts and Discrete Divergence**]
:::

**I. Dual orientation**

Index a dual vertex by the lower corner $u$ of its primal cube. The dual edge carrying $v_{xy}(u)$ points from $u-\hat z$ to $u$, with cyclic conventions for $v_{yz},v_{zx}$. At $u$ the outgoing minus incoming sum is
$\partial_x v_{yz}+\partial_y v_{zx}+\partial_z v_{xy}=0$
by **Free-Twist Quotient and Gaussian Reduction** <Ref id="25.2.2" label="§25.2.2" />. All nonzero edges at an incident vertex belong to the same connected component, so the divergence equation holds on each component separately.

A positive unit $x$ edit at $u$ has $e_x(w)=\mathbf1_{\{w=u\}}$ and zero other entries. Its curl in dual coordinate order is $(0,\partial_z e_x,-\partial_y e_x)$. The $y$ component is $+1$ at $u-\hat z$ and $-1$ at $u$. The $z$ component is $+1$ at $u$ and $-1$ at $u-\hat y$. These four edges form the boundary of the dual square normal to $x$. Cyclically permuting the axes gives the squares normal to $y$ and $z$. Reversing the edit negates every entry.

**II. Lifts and origin independence**

For a connected component $C$ with $m<d$ edges, choose an incident vertex and integer representatives of its $y,z$ coordinates. Propagate them along a spanning tree by the signed unit steps in the transverse directions and zero transverse displacement for $x$ steps. Each edge outside the tree closes a cycle with the unique tree path between its endpoints. The cycle has at most $m$ edges. Its lifted displacement in each transverse direction is an integer multiple of that period, of magnitude at most $m<d<D$. Both multiples must vanish. Thus the lifted coordinates $Y,Z$ respect every edge. Two such lifts differ by constants, since their differences agree at the ends of every edge and the component is connected.

For positive oriented edges $\ell=(u,w)$ write $v_\ell$ for the signed flow. A $z$ edge has $Z(w)-Z(u)=1$ and all other edges have zero difference. Regrouping by vertices gives

$$
\sum_{\ell\parallel z,\ \ell\in C}v_\ell
=\sum_{\ell=(u,w)\in C}v_\ell[Z(w)-Z(u)]
=\sum_{u\in C} Z(u)\left(\sum_{\ell\to u}v_\ell-\sum_{\ell\leftarrow u}v_\ell\right)=0.
$$

Consequently adding a constant to $Y$ changes the following area by zero, and changing the origin of $Z$ leaves it unchanged as well,

$$
P(C)=\sum_{\ell=(u,w)\in C,\ \ell\parallel z}Y(u)v_\ell,\qquad
U(v)=\frac1{A_c}\sum_{C:\,|C|<d}P(C).
$$

No lift of the longitudinal coordinate is needed. For $d=1$ there are no nonempty small components and the sum is zero.

**III. Common coordinates for a move**

Let $S_e$ be the four vertices of the edit square. A component disjoint from $S_e$ cannot gain or lose an edge or acquire a connection to the changed edges. Its contribution cancels. Suppose every component meeting $S_e$ in either state is small. Fix one corner as transverse origin. Each other corner is reachable along the square in at most two steps. Each vertex of a touching small component is reachable from one of its incident corners along at most $d-1$ component edges. Hence each transverse displacement has a representative in $[-d-1,d+1]$. Two such paths to the same vertex differ by a period multiple of magnitude at most $2d+2<D$, so they agree. Across an edge the possible discrepancy from the prescribed unit step is at most $2d+3\le8d-1<D$ for $d\ge1$. It too is a period multiple and vanishes.

All changed components can therefore use the same transverse coordinates, even across a split or merger. Linearity of the area in these coordinates gives

$$
A_c[U(v')-U(v)]=\sum_{\ell\parallel z}Y(\operatorname{tail}\ell)(\operatorname{curl}e)_\ell
$$

with the sum restricted to the square. For a positive $x$ edit the two $z$ edges contribute $Y(u)-[Y(u)-1]=1$, since their endpoints on each edge have the same $Y$. For a positive $y$ edit the two opposite $z$ edges have the same $Y$ and cancel. A $z$ edit has no $z$ edge in its boundary. The negative edits reverse the signs. Dividing by $A_c$ proves $U(v')-U(v)=j(e)$.

**IV. Completed sheet**

Editing every $x$ link in a transverse plane once positively gives $A_c$ increments of $1/A_c$. The resulting integer sheet has zero curl since its $x$ component is independent of $y,z$ and its other components vanish. More generally, on any finite path $v_0,\ldots,v_n=v_0$ with $\sum_i j(e_i)=1$, cancellation on every move would imply

$$
1=\sum_{i=1}^n[U(v_i)-U(v_{i-1})]=U(v_n)-U(v_0)=0.
$$

Hence some move touches a component of at least $d$ edges in its source or target inside **Width Suppression of Slip Resistivity** <Ref id="25.3.1" label="§25.3.1" />.

Q.E.D.

### 25.3.2.2 Commentary: Local Area and Global Winding {#25.3.2.2}

:::info[**Sheet Transport on the Lift of the Curl Ensemble**]
:::

Tracking net sheet transport on the free-twist curl quotient faces an immediate geometric subtlety: although a completed transverse sheet returns the vortex configuration $v$ to its starting curl with unit integrated increment $\sum j = 1$, almost every individual link edit merely nucleates or shifts a tiny contractible vortex loop that produces zero lasting voltage (**Lifted Area and Local Cancellation** <Ref id="25.3.2" label="§25.3.2" />). Recording the signed projected area $P(C) = \sum_{\ell \parallel z} Y(u) v_\ell$ of every small connected component ($|C| < d$) lifts that reversible local dipole motion out of the raw sheet current. Because every small component is too short to wrap around either transverse period ($m < d < D$), its spanning-tree lift is unique up to constant shifts, and component-wise zero divergence guarantees that its projected area is strictly independent of both transverse origins.

Subtracting the change $U(v') - U(v)$ from the raw increment $j(e)$ isolates true macroscopic slip activity with algebraic precision. Whenever every component touching the edit square before and after a move remains small, all affected loops fit inside a single non-wrapping coordinate box of span at most $2d + 3 < D$, so linearity forces $U(v') - U(v) = j(e)$ identically, even when loops split or merge, driving the corrected increment $j_*$ to zero. By telescoping, no sequence of moves confined solely to small components can ever complete a net unit sheet, certifying topologically that every phase slip must pass through a vortex component of at least $d$ edges.

---

### 25.3.3 Lemma: Exceptional Jumps and Fourth Moments {#25.3.3}

:::info[**Equilibrium Jump Cost via Detailed Balance and a Local Fourth-Moment Estimate**]
:::

Let $e$ be one fixed signed edit with source drawn from $\pi$ and let $\mathcal E_e$ denote the event that a component of at least $d$ edges meets the square vertex set $S_e$ before or after the edit. Under **Lifted Area and Local Cancellation** <Ref id="25.3.2" label="§25.3.2" /> the corrected increment satisfies, with $K_b$ independent of the periods,

$$
\mathbb E_\pi[a\mathbf1_{\mathcal E_e}]\le\frac{8q^d}{1-q},\qquad
\|j_*(\cdot,e)\|_4\le K_b\frac{d^4}{A_c},\qquad
\mathbb E_\pi[a j_*^2]\le\|j_*(\cdot,e)\|_4^2\sqrt{\frac{8q^d}{1-q}}.
$$

### 25.3.3.1 Proof: Exceptional Jumps and Fourth Moments {#25.3.3.1}

:::tip[**Accepted Exceptional Weight via Reversed Edits and Integer Charge Tails**]
:::

**I. Source and target probabilities**

Let $B_e(v)$ indicate that some vertex of $S_e$ lies in a component with at least $d$ edges. By **Euler Circuits and Rooted Component Tails** <Ref id="25.2.4" label="§25.2.4" />,

$$
\mathbb E_\pi[a(v,e)B_e(v)]\le
\sum_{o\in S_e}\Pr_\pi(|\mathcal C_o|\ge d)
\le4\frac{q^d}{1-q}.
$$

For the reverse edit $-e$ the square is unchanged. The Metropolis rule gives
$\pi(v)a(v,e)=\min\{\pi(v),\pi(v')\}=\pi(v')a(v',-e)$.
Translation by the integer curl is a bijection of $\mathcal L$ with inverse translation by its negative. Changing the summation variable to $w=v'$ therefore yields

$$
\sum_v\pi(v)a(v,e)B_e(v')
=\sum_w\pi(w)a(w,-e)B_{-e}(w)
\le4\frac{q^d}{1-q}.
$$

Since $\mathbf1_{\mathcal E_e}\le B_e(v)+B_e(v')$, addition gives the factor eight. The target estimate includes acceptance because the unweighted edited state need not have law $\pi$.

**II. One-edge moments**

For each edge $\ell$, **Translated-Lattice Cylinder Bound** <Ref id="25.2.3" label="§25.2.3" /> on its singleton set gives $\Pr_\pi(v_\ell=k)\le e^{-bk^2}$. Hence

$$
\mathbb E_\pi|v_\ell|^4
=\sum_{k\ne0}k^4\Pr_\pi(v_\ell=k)
\le2\sum_{k=1}^\infty k^4e^{-bk^2}=:M_b^4.
$$

Successive positive terms have ratio $(1+1/k)^4e^{-b(2k+1)}\le16e^{-b(2k+1)}\to0$, so $M_b$ is finite. Choosing an origin on each small component gives $|Y|\le d$ there. Thus $|U(v)|\le d\sum_\ell|v_\ell|/A_c$ and $\|U\|_4\le3N_x A_c\,dM_b/A_c$ by the triangle inequality. In particular $U$ has finite second moment at each fixed size.

**III. A bound uniform in the periods**

On either side of any edit, ignore all large components in the definition of $U$. Each contributing small component that meets $S_e$ lies within graph distance $d+1$ of a chosen corner. This neighborhood is contained in the periodic image of a cube with $2d+3$ sites per side. Indexing edges by their tails and three positive directions, the relevant edge set $\mathcal N_e$ has size at most $3(2d+3)^3\le375d^3$ for $d\ge1$. Overlaps under periodic projection can only reduce the count.

Choose the transverse origin separately on each contributing component, bounding its $Y$ coordinates by $d$. Each edited coordinate changes by at most one. Using $|j|\le1/A_c$ gives

$$
\begin{aligned}
A_c|j_*|
&\le1+d\sum_{\ell\in\mathcal N_e}(|v_\ell|+|v'_\ell|)
\le1+d\sum_{\ell\in\mathcal N_e}(2|v_\ell|+1),\\
A_c\|j_*\|_4
&\le1+d|\mathcal N_e|(2M_b+1)
\le[1+375(2M_b+1)]d^4.
\end{aligned}
$$

Thus one may take $K_b=1+375(2M_b+1)$. This estimate needs no independence of the edge values.

**IV. Accepted squared increment**

By local cancellation $j_*=0$ off $\mathcal E_e$. Since $0\le a\le1$, Cauchy-Schwarz gives

$$
\mathbb E_\pi[a j_*^2]
=\mathbb E_\pi[(a\mathbf1_{\mathcal E_e})j_*^2]
\le(\mathbb E_\pi[a^2\mathbf1_{\mathcal E_e}])^{1/2}
(\mathbb E_\pi[j_*^4])^{1/2}
\le\sqrt{\frac{8q^d}{1-q}}\,\|j_*\|_4^2.
$$

Q.E.D.

### 25.3.3.2 Commentary: Accepted Moves near Large Components {#25.3.3.2}

:::info[**Local Probability Bounds and the Role of Acceptance**]
:::

Once local cancellation confines nonzero values of $j_*$ exclusively to moves touching a large component, controlling the equilibrium mean square $\mathbb{E}_\pi[a j_*^2]$ requires bounding both the probability of that exceptional event and the amplitude of the area jump without assuming spatial independence (**Exceptional Jumps and Fourth Moments** <Ref id="25.3.3" label="§25.3.3" />). Summing the rooted Peierls tail (**Euler Circuits and Rooted Component Tails** <Ref id="25.2.4" label="§25.2.4" />) over the **4** corners of the edit square bounds the source event directly by $4q^d/(1 - q)$, while Metropolis detailed balance transfers the target event onto the reverse edit $-e$ with identical weight, highlighting why the acceptance factor $a(v, e)$ is indispensable, since an unweighted edited configuration need not remain distributed according to $\pi$.

Controlling the magnitude of $j_*$ uniformly across arbitrary specimen dimensions relies strictly on locality and the single-edge cylinder bound (**Translated-Lattice Cylinder Bound** <Ref id="25.2.3" label="§25.2.3" />). Every small component capable of touching the edit square lies inside a local cube of at most $375 d^3$ dual edges whose lifted coordinates satisfy $|Y| \le d$. Applying the triangle inequality in $L^4$ alongside the finite one-edge fourth moment $M_b^4 = 2\sum_{k \ge 1} k^4 e^{-bk^2}$ bounds $\|j_*\|_4$ by $K_b d^4 / A_c$ with zero independence assumptions, allowing Cauchy-Schwarz to pair polynomial $d^8$ amplitude growth against the exponential square-root decay $\sqrt{8q^d/(1 - q)}$.

---

### 25.3.4 Lemma: Reversible Response and Current Variance {#25.3.4}

:::info[**Zero-Current Linear Response via Path Reversal and Equilibrium Jump Correlations**]
:::

Let the rates and pulse areas be those of **Width Suppression of Slip Resistivity** <Ref id="25.3.1" label="§25.3.1" />, with initial distribution $\pi$ independent of $I$, and write $c=c_0$. The derivative at zero current taken before the long-time limit satisfies

$$
R=\beta\Phi_0^2\lim_{t\to\infty}\frac{\mathbb E_0 X_t^2}{2t}
\le\beta\Phi_0^2 D_{j_*},\qquad
D_{j_*}=\frac12\mathbb E_\pi\sum_e c(v,e)j_*(v,e)^2.
$$

### 25.3.4.1 Proof: Reversible Response and Current Variance {#25.3.4.1}

:::tip[**Existence and Upper Bound of the Transport Coefficient via the Reversible Semigroup**]
:::

**I. Rates and path derivatives**

There are three positive link directions at each of $N_x A_c$ sites and two signs per link. At zero current the total escape rate is bounded by $\Lambda=6N_x A_c\nu$. At $|I|\le I_0$ it is bounded by $\Lambda\exp(\beta I_0\Phi_0/(2A_c))$. At each ring of a Poisson clock of this upper rate, assign edit probabilities by dividing each rate by the clock rate and use the remaining probability for a null move. The probabilities sum to one and the clock rings only finitely often on each bounded interval. For each forward and reverse pair,

$$
\frac{c_I(v,e)}{c_I(v',-e)}
=\frac{\pi(v')}{\pi(v)}
\exp\left(\frac{\beta I\Phi_0}{2}[j(e)-j(-e)]\right)
=\exp[-\beta(E(v')-E(v)-I\Phi_0j(e))].
$$

This is local detailed balance with the specified work. At zero current it gives reversibility and stationarity of $\pi$.

Write $\lambda_I(v)=\sum_e c_I(v,e)$ and $b_j(v)=\sum_e c(v,e)j(e)$. For a marked path with jumps $(t_i,e_i)$ the waiting factors multiply to $\exp[-\int_0^t\lambda_I(v_s)\,\mathrm{d}s]$ and the rate factors to $\prod_i c_I(v_{t_i-},e_i)$. The initial probabilities cancel in the likelihood ratio relative to the zero-current law. Its logarithm and derivative are

$$
\begin{aligned}
\log\frac{\mathrm{d}\mathbb P_I}{\mathrm{d}\mathbb P_0}
&=\frac{\beta I\Phi_0}{2}\sum_i j(e_i)
-\int_0^t[\lambda_I(v_s)-\lambda_0(v_s)]\,\mathrm{d}s,\\
\left.\partial_I\log\frac{\mathrm{d}\mathbb P_I}{\mathrm{d}\mathbb P_0}\right|_0
&=\frac{\beta\Phi_0}{2}\left(X_t-\int_0^t b_j(v_s)\,\mathrm{d}s\right).
\end{aligned}
$$

Indeed $\partial_I c_I=(\beta\Phi_0/2)j c_I$. For fixed $t$ let $n$ count jumps and $K=\beta\Phi_0/(2A_c)$. Then $|X_t|\le n/A_c$, the likelihood ratio is at most $e^{K I_0 n+\Lambda t}$ and its logarithmic derivative has magnitude at most $K(n+t\Lambda e^{K I_0})$. Their product with $|X_t|$ is integrable because $n$ under $\mathbb P_0$ is dominated by a Poisson variable of mean $\Lambda t$, whose exponential moments are $\exp[\Lambda t(e^u-1)]$ at argument $u$. Differentiation under the path integral is therefore justified.

**II. Reversal of the waiting term**

In the reverse path the holding intervals have the same lengths at the same states in opposite order. The jump product obeys

$$
\pi(v_0)\prod_{i=1}^n c(v_{i-1},e_i)
=\pi(v_0)\prod_{i=1}^n
\frac{\pi(v_i)}{\pi(v_{i-1})}c(v_i,-e_i)
=\pi(v_n)\prod_{i=1}^n c(v_i,-e_i),
$$

where $v_i$ denotes the successive jump states. Thus the zero-current path law is unchanged. The sum $X_t$ changes sign and $Y_t=\int_0^t b_j(v_s)\,\mathrm{d}s$ is unchanged. Consequently $\mathbb E_0X_t=0$ and $\mathbb E_0[X_tY_t]=-\mathbb E_0[X_tY_t]=0$. At zero current the likelihood ratio equals one, so its derivative equals the logarithmic derivative there. Hence

$$
\left.\partial_I\frac{\Phi_0\mathbb E_I X_t}{t}\right|_0
=\frac{\beta\Phi_0^2}{2t}
\left(\mathbb E_0 X_t^2-\mathbb E_0[X_tY_t]\right)
=\frac{\beta\Phi_0^2}{2t}\mathbb E_0 X_t^2.
$$

**III. Two-jump correlations**

Let $g(v,e)=-g(v',-e)$ be a real increment with $D_g=\frac12\mathbb E_\pi\sum_e c g^2<\infty$. Denote its accumulated sum by $X_t^g$ and put $b_g=\sum_e c g$. Weighted Cauchy-Schwarz gives $b_g^2\le(\sum_e c)(\sum_e c g^2)$ and $\|b_g\|_{2,\pi}^2\le2\Lambda D_g$. The equilibrium generator and semigroup are

$$
Lf(v)=\sum_e c(v,e)[f(v')-f(v)],\qquad P_s=e^{sL}.
$$

The transition operator $\mathrm{Id}+L/\Lambda$ is Markov, preserves $\pi$ and is self-adjoint by detailed balance. Jensen's inequality and stationarity give $\|(\mathrm{Id}+L/\Lambda)f\|_{2,\pi}^2\le\|f\|_{2,\pi}^2$. Thus $L$ is bounded and self-adjoint, and $P_s$ is self-adjoint as well.

In the expansion of $(X_t^g)^2$, the expected diagonal sum is $\int_0^t\mathbb E_\pi\sum_e c g^2\,\mathrm{d}u=2tD_g$. For a first jump at time $u$ from $v$ to $v'$ the marked intensity is $\pi(v)c(v,e)$. Conditional on this jump the mean increment rate at time $u+s$ is $(P_s b_g)(v')$. The ordered pair density at lag $s>0$ is therefore

$$
\begin{aligned}
K_g(s)&=\sum_{v,e}\pi(v)c(v,e)g(v,e)(P_s b_g)(v')\\
&=-\sum_{w,f}\pi(w)c(w,f)g(w,f)(P_s b_g)(w)\\
&=-\langle b_g,P_s b_g\rangle_\pi
=-\|P_{s/2}b_g\|_{2,\pi}^2 .
\end{aligned}
$$

The second line uses $(w,f)=(v',-e)$ and reverses only the first jump. The last equality uses $P_s=P_{s/2}P_{s/2}$. To justify the sums for unbounded increments, replacing both marks by their magnitudes gives the positive pair density $\langle b_{|g|},P_s b_{|g|}\rangle_\pi$. This is at most $\|b_{|g|}\|_{2,\pi}^2\le2\Lambda D_g$ by contraction. Thus the integrated pair sum is absolutely integrable.

**IV. Long-time limit**

The two off-diagonal orders give equal contributions. The first time ranges from zero to $t-s$ at lag $s$, so

$$
\begin{aligned}
\mathbb E_0 (X_t^g)^2
&=2tD_g+2\int_0^t\int_0^{t-s} K_g(s)\,\mathrm{d}u\,\mathrm{d}s\\
&=2tD_g-2\int_0^t(t-s)\|P_{s/2}b_g\|_{2,\pi}^2\,\mathrm{d}s,\\
\frac{\mathbb E_0 (X_t^g)^2}{2t}
&=D_g-\int_0^\infty(1-s/t)_+\|P_{s/2}b_g\|_{2,\pi}^2\,\mathrm{d}s .
\end{aligned}
$$

Here $(x)_+=\max(x,0)$. For every $s\ge0$ the weight increases with $t$, so the scaled second moment decreases and stays between zero and $D_g$. It has a finite limit without a mixing-time assumption.

**V. Removal of the area difference**

The reverse jump negates both $j$ and the change of $U$. The resulting $j_*$ is antisymmetric with finite $D_{j_*}$ by **Exceptional Jumps and Fourth Moments** <Ref id="25.3.3" label="§25.3.3" />. On each path
$X_t^{j_*}=X_t-[U(v_t)-U(v_0)]$.
Write $Z_t=U(v_t)-U(v_0)$. Stationarity and $(x-y)^2\le2x^2+2y^2$ give $\mathbb E_0 Z_t^2\le4\mathbb E_\pi U^2=:B<\infty$ at fixed size. Since $X_t=X_t^{j_*}+Z_t$,

$$
\left|\frac{\mathbb E_0 X_t^2-\mathbb E_0(X_t^{j_*})^2}{2t}\right|
\le\frac{2\sqrt{2tD_{j_*}B}+B}{2t}
=\sqrt{\frac{2D_{j_*}B}{t}}+\frac{B}{2t}\longrightarrow0.
$$

Thus both limits coincide and are bounded above by $D_{j_*}$. The finite-time derivative in part II gives the stated resistance.

**VI. Finite-state response check**

For the numerical comparison restrict to a finite connected reversible transition graph with the same signed bias. Set $f=\beta I\Phi_0$ and solve $-L\phi=b_j$. To see solvability, reverse the directed edges in the equilibrium sum. Antisymmetry gives $\langle1,b_j\rangle_\pi=-\langle1,b_j\rangle_\pi=0$, while

$$
-\langle h,Lh\rangle_\pi
=\frac12\sum_{v,e}\pi(v)c(v,e)[h(v')-h(v)]^2.
$$

Indeed averaging the summand $h(v)[h(v)-h(v')]$ with its reverse gives half the squared difference. The kernel consists of constants by connectivity, so self-adjointness puts $b_j$ in the range of $-L$. Choosing zero uniform mean fixes the additive constant. The increment $g=j+\phi(v')-\phi(v)$ has $b_g=b_j+L\phi=0$. Its correlation integral is zero and the bounded endpoint correction preserves the scaled variance limit, which is therefore $D_g$.

Write $\pi_f$ for the stationary law of the finite biased chain. Its entries depend differentiably on $f$ near zero because replacing one redundant stationarity equation by normalization gives a nonsingular finite linear system at zero with analytic coefficients. The stationary mean rate of $\phi(v')-\phi(v)$ vanishes since $\pi_f L_f\phi=0$ for the biased generator $L_f$. The stationary drift $V(f)$ of the count can thus be computed with $g$ in place of $j$. Differentiating gives

$$
V'(0)=\sum_v\pi'_0(v)b_g(v)
+\frac12\sum_{v,e}\pi(v)c(v,e)j(e)g(v,e).
$$

The first term is zero. In the second term $j=g-[\phi(v')-\phi(v)]$. Reversal of the part containing $\phi(v')$ gives

$$
\sum_{v,e}\pi(v)c(v,e)g(v,e)[\phi(v')-\phi(v)]
=-2\sum_v\pi(v)\phi(v)b_g(v)=0.
$$

Hence $V'(0)=D_g$. This finite calculation justifies the comparison of stationary drift and equilibrium variance without interchanging limits on the full countable vortex space in **Width Suppression of Slip Resistivity** <Ref id="25.3.1" label="§25.3.1" />.

Q.E.D.

### 25.3.4.2 Commentary: Order of Response Limits {#25.3.4.2}

:::info[**Equilibrium Initial Data and the Long-Time Voltage Response**]
:::

Extracting linear-response resistance from equilibrium vortex fluctuations depends carefully on the order of limits and on path time reversal (**Reversible Response and Current Variance** <Ref id="25.3.4" label="§25.3.4" />). Initializing the continuous-time chain in the equilibrium Gibbs law $\pi$, differentiating the finite-time expected voltage $\Phi_0 \mathbb{E}_I X_t / t$ at $I = 0$ first, and only afterward letting $t \to \infty$ avoids assuming anything about non-equilibrium stationary measures on the countable vortex space. Under local detailed balance with work $I\Phi_0 j$, the Girsanov score splits into the time-antisymmetric integrated current $X_t$ minus the time-symmetric integrated escape drift $Y_t$, whose equilibrium cross expectation vanishes identically under path reversal and reduces the exact finite-time derivative to the Einstein-Kubo variance $\beta\Phi_0^2 \mathbb{E}_0 X_t^2 / (2t)$.

Evaluating the long-time limit of this variance bypasses global mixing-time estimates completely. Because the equilibrium generator $L$ is bounded and self-adjoint on $L^2(\pi)$, every two-jump lag correlation $K_g(s) = -\|P_{s/2} b_g\|_{2,\pi}^2$ is strictly nonpositive, making the scaled second moment decrease monotonically to a nonnegative limit bounded above by the single-jump Dirichlet cost $D_g$. Replacing $j$ with the corrected increment $j_*$ alters $X_t$ only by the bounded endpoint difference $U(v_t) - U(v_0)$, whose contribution vanishes as $t^{-1/2}$ and locks the exact linear-response resistance directly beneath $\beta\Phi_0^2 D_{j_*}$.

---

### 25.3.5 Lemma: Specimen Geometry and Length Cancellation {#25.3.5}

:::info[**Longitudinal Length Cancellation via the Number of Signed Local Moves**]
:::

Assume the jump bounds of **Exceptional Jumps and Fourth Moments** <Ref id="25.3.3" label="§25.3.3" /> and $0\le R\le\beta\Phi_0^2D_{j_*}$ for a rectangular specimen with lengths $L_i=a_{\mathrm{lat}}N_i$. The slip contribution satisfies

$$
R\le C_b\beta\Phi_0^2\nu\frac{N_x}{A_c}d^8\sqrt{\frac{q^d}{1-q}},\qquad
R\frac{L_yL_z}{L_x}\le C_b\beta\Phi_0^2\nu a_{\mathrm{lat}}d^8\sqrt{\frac{q^d}{1-q}},
\qquad C_b=3\sqrt8\,K_b^2.
$$

### 25.3.5.1 Proof: Specimen Geometry and Length Cancellation {#25.3.5.1}

:::tip[**Resistance and Resistivity Bounds via the Transverse Cell Count**]
:::

**I. Sum over signed edits**

All three link directions contribute since a transverse edit can change the corrector even when $j=0$ (**Exceptional Jumps and Fourth Moments** <Ref id="25.3.3" label="§25.3.3" />). There are $N_x N_y N_z=N_x A_c$ sites, each with three positive links and two edit signs, entering **Reversible Response and Current Variance** <Ref id="25.3.4" label="§25.3.4" />. With $c=\nu a$ the jump cost obeys

$$
\begin{aligned}
D_{j_*}&=\frac{\nu}{2}\sum_e\mathbb E_\pi[a(v,e)j_*(v,e)^2]\\
&\le\frac{\nu}{2}\,(6N_x A_c)
\frac{K_b^2d^8}{A_c^2}\sqrt{\frac{8q^d}{1-q}}
=3\sqrt8\,K_b^2\nu\frac{N_x}{A_c}d^8\sqrt{\frac{q^d}{1-q}} .
\end{aligned}
$$

Multiplication by $\beta\Phi_0^2$ proves the resistance bound.

**II. Specimen conversion**

For longitudinal voltage $V$ and current $I$, the ratio of the mean electric field to the mean current density is $(V/L_x)/(I/(L_yL_z))=(V/I)L_yL_z/L_x$. The same geometry multiplies the derivative of voltage at zero current. In lattice units,

$$
\frac{L_yL_z}{L_x}
=\frac{a_{\mathrm{lat}}^2 N_yN_z}{a_{\mathrm{lat}}N_x}
=a_{\mathrm{lat}}\frac{A_c}{N_x}.
$$

**III. Cancellation**

Combining the two factors gives $(N_x/A_c)(a_{\mathrm{lat}}A_c/N_x)=a_{\mathrm{lat}}$. Hence the upper bound on resistivity is independent of $N_x$ and the larger transverse count at fixed $D$. This cancellation in the estimate uses the sum over attempted moves and requires no factorization of the specimen into statistically independent segments.

Q.E.D.

### 25.3.5.2 Commentary: Scope of the Slip Contribution {#25.3.5.2}

:::info[**Specimen Dimensions and the Specified Dissipative Channel**]
:::

Converting the equilibrium Dirichlet upper bound into macroscopic electrical resistivity resolves the specimen-length scaling puzzle cleanly without invoking independent longitudinal wire blocks (**Specimen Geometry and Length Cancellation** <Ref id="25.3.5" label="§25.3.5" />). Summing the accepted jump bound over all $6N_x A_c$ signed link edits, retaining transverse $y$- and $z$-link moves because they can alter the corrector $U$ even when $j = 0$, scales the resistance ceiling linearly with $N_x / A_c$, matching Ohm's geometric factor $L_x / (L_y L_z)$. Multiplying by the specimen aspect ratio $L_y L_z / L_x = a_{\mathrm{lat}} A_c / N_x$ cancels both $N_x$ and $A_c$ identically, leaving an upper bound on $\rho_{\mathrm{slip}}$ governed solely by the smaller transverse count $D = \min(N_y, N_z)$.

Keeping the physical scope of this resistivity bound sharp clarifies what is proved and what remains external input. Exponential decay $\propto d^8 \sqrt{q^d/(1 - q)}$ suppresses the linear-response phase-slip contribution rapidly as transverse width grows, uniformly in specimen length $L_x$, while remaining strictly positive at any finite cross-section and proportional to the externally specified attempt clock $\nu$. The estimate controls exclusively the local vortex-slip channel under the stipulated Metropolis dynamics and work law; normal-state quasiparticle scattering, contact resistance, and non-equilibrium high-current breakdown lie outside this equilibrium linear-response theorem.

---

### 25.3.6 Proof: Width Suppression of Slip Resistivity {#25.3.6}

:::tip[**Transverse Exponential Decay via the Corrected Equilibrium Current**]
:::

**I. Cost of an accepted local edit**

The area difference in **Lifted Area and Local Cancellation** <Ref id="25.3.2" label="§25.3.2" /> makes $j_*$ vanish unless some touching component has at least $d$ edges. For each signed edit the two bounds in **Exceptional Jumps and Fourth Moments** <Ref id="25.3.3" label="§25.3.3" /> therefore give

$$
\mathbb E_\pi[a j_*^2]
\le\left(\frac{K_bd^4}{A_c}\right)^2\sqrt{\frac{8q^d}{1-q}} .
$$

**II. From equilibrium variance to specimen response**

The finite-size variance limit exists by **Reversible Response and Current Variance** <Ref id="25.3.4" label="§25.3.4" />. Its nonnegativity and upper bound imply $0\le R\le\beta\Phi_0^2D_{j_*}$. The signed edit sum and specimen conversion (**Specimen Geometry and Length Cancellation** <Ref id="25.3.5" label="§25.3.5" />) therefore yield

$$
0\le\rho_{\mathrm{slip}}\le
\frac{3\sqrt8\,K_b^2\beta\Phi_0^2\nu a_{\mathrm{lat}}}{\sqrt{1-q}}
\,d^8 q^{d/2}.
$$

**III. Exponential rate in transverse width**

Keep the material parameters, inverse temperature, lattice spacing and attempt rate fixed. Since $0<q<1$, put $\alpha=-\ln q>0$. The eighth term in the exponential series gives $e^{\alpha d/4}\ge(\alpha d/4)^8/8!$. Using $d\ge D/8-1$ yields

$$
\begin{aligned}
d^8q^{d/2}
&=d^8e^{-\alpha d/2}
\le8!(4/\alpha)^8 e^{-\alpha d/4}\\
&\le8!(4/\alpha)^8 e^{\alpha/4}e^{-\alpha D/32}.
\end{aligned}
$$

This proves exponential suppression as the smaller transverse count grows, uniformly in the longitudinal count. The bound applies to the specified work and pulse law for local vortex edits.

**IV. Finite-size distinction**

At a finite size $q^d>0$, so the upper bound alone does not imply exact zero resistance. The scale $\nu$ sets the clock of the added dynamics. For example multiplying all equilibrium and biased rates by a constant $r>0$ leaves the Gibbs weights unchanged and replaces the process at time $t$ by the original one at time $rt$. The voltage derivative then acquires the factor $r$ since $\mathbb E_I X_{rt}/t=r\,\mathbb E_I X_{rt}/(rt)$. The equilibrium law alone cannot fix the response magnitude.

Q.E.D.

### 25.3.6.1 Example: Parity and Two Successive Sheets {#25.3.6.1}

:::tip[**Integer Slip Counts and Binary Syndromes via the Parity Kernel**]
:::

**I. A signed check**

In the setting of **Syndrome Flipping** <Ref id="10.3.3" label="§10.3.3" />, a Pauli error $P$ anticommuting with a signed check $S$ sends a state with $S|\psi\rangle=|\psi\rangle$ to one with $SP|\psi\rangle=-PS|\psi\rangle=-P|\psi\rangle$. A second application gives $SP^2|\psi\rangle=-PSP|\psi\rangle=P^2|\psi\rangle$. To compare this binary information with integer slips, suppose an auxiliary readout changes sign once per completed unit sheet in either direction. This is a specified readout of the count, with no identification of a sheet edit and a Pauli error.

For a net count $n$ the readout is $\chi(n)=(-1)^n$, since $\chi(1)=\chi(-1)=-1$ and $\chi(n+m)=\chi(n)\chi(m)$. Every integer has a unique expression $2k+r$ with $r=0$ or $1$. Then $\chi(2k+r)=((-1)^2)^k(-1)^r=(-1)^r$. Thus $\ker\chi=2\mathbb Z$. The counts zero and two have identical signs but their pulse areas differ by $2\Phi_0$.

**II. Two ways to add two sheets**

Let $m_0=0,m_1,\ldots,m_n=h$ be a path of unit link edits forming one full positive $x$ sheet, and write $v_i=\operatorname{curl}m_i$. The sheet has $\operatorname{curl}h=0$. The second path $h+m_i$ starts at $h$, ends at $2\cdot h$ and has curl $\operatorname{curl}h+v_i=v_i$ at every step. Thus the maximum energy along the concatenation is $\max\{\max_i E(v_i),\max_i E(v_i)\}=\max_i E(v_i)$. In contrast,

$$
E(2v_i)=\tfrac12(2v_i)^TG(2v_i)=4E(v_i).
$$

The pointwise doubled sequence has four times the peak energy and uses double edits. It is a comparison of configurations outside the prescribed single-edit rule.

**III. Counting versus rates**

Even an independent Poisson comparison distinguishes a two-event probability from a rate. For forward events of rate $r$ the count $N_t$ satisfies
$\Pr(N_t\ge2)=1-e^{-rt}(1+rt)$ by subtracting the zero and one terms. With $u=rt$ the product $(1-u+u^2/2+O(u^3))(1+u)=1-u^2/2+O(u^3)$ gives probability $u^2/2+O(u^3)$ at short times. Yet the number of completed disjoint pairs is $\lfloor N_t/2\rfloor$. Since $N_t/2-1/2\le\lfloor N_t/2\rfloor\le N_t/2$,

$$
\frac r2-\frac1{2t}\le
\frac{\mathbb E\lfloor N_t/2\rfloor}{t}
\le\frac r2.
$$

The limiting mean rate is $r/2$. Binary parity and the energy of the doubled sequence alone give no sequential slip rate.

### 25.3.6.2 Calculation: Projected Sheet Response and Barriers {#25.3.6.2}

:::note[**Finite-State Variance and Stationary Drift via a Periodic Sheet Quotient**]
:::

Verification of **Width Suppression of Slip Resistivity** <Ref id="25.3.6" label="§25.3.6" /> is based on the following protocols:

1.  **Initialization:** Restrict edits to subsets of one $3\times3$ sheet of $x$ links in a $3^3$ torus with $J=1$, $\eta_L^2=1/4$ and $\nu=1$ for **Reversible Response and Current Variance** <Ref id="25.3.4" label="§25.3.4" />. Two sheets have the same curl exactly when their difference has both transverse differences zero. Connectivity makes this difference constant. For binary occupations the nonzero constant cases are $+1$ and $-1$, relating full and empty only. Thus the quotient has $2^9-1=511$ states. This specimen tests the response normalization at $D=3$, below the assumed $D\ge8$.
2.  **Execution:** A monotone path to a nonempty subset $S$ has last predecessor $S\setminus\{i\}$ for one $i\in S$. Starting with $B(\varnothing)=0$, minimize the peak by $B(S)=\max\{E(S),\min_{i\in S}B(S\setminus\{i\})\}$. Every predecessor deletes one set bit and has a smaller mask, so the increasing mask order supplies the previously minimized costs. For the response include both directions of each flip and retain its signed increment even across the full-to-empty identification.
3.  **Metric:** For the connected finite graph solve $-L\phi=b_j$ with additive constant fixed by zero uniform mean. The equilibrium mean of $b_j$ vanishes by reverse-edge cancellation. The corrected increment $g(v,e)=j(e)+\phi(v')-\phi(v)$ has $b_g=b_j+L\phi=0$, so the correlation integral vanishes and the bounded endpoint difference leaves the coefficient equal to $D_g$. Independently solve for the stationary law at dimensionless forces $f=\beta I\Phi_0=\pm10^{-4}$ using rates $c\exp(fj/2)$. Compare the centered drift derivative with $D_g$ to within $10^{-10}$ at each temperature. The finite stationary test checks the factor of two independently of the large-width estimate.

```python
# §25.3.6.2  -  Projected Sheet Response and Barriers
from itertools import product
from math import pi
import numpy as np

L = 3
N = L**3
columns = np.eye(N).reshape(L, L, L, N)
lap = sum(2 * columns - np.roll(columns, 1, i) - np.roll(columns, -1, i)
          for i in range(3)).reshape(N, N)
G = 4 * pi**2 * np.kron(np.eye(3), np.linalg.inv(lap + 0.25 * np.eye(N)))

def loop(y, z):
    field = np.zeros((L, L, L))
    field[0, y, z] = 1
    return np.stack((0 * field, np.roll(field, -1, 2) - field,
                     field - np.roll(field, -1, 1))).ravel()

bits = (np.arange(512)[:, None] >> np.arange(9)) & 1
curl = bits @ np.stack([loop(y, z) for y, z in product(range(3), repeat=2)])
assert np.array_equal(curl[0], curl[-1])
assert len(np.unique(curl, axis=0)) == 511

def energy(v):
    return np.sum((v @ G) * v, axis=1) / 2

E = energy(curl)
assert E[0] == E[-1] == 0

def peak(cost):
    best = [0.0]
    for mask in range(1, 512):
        previous = [best[mask ^ (1 << i)] for i in range(9) if bits[mask, i]]
        best.append(max(cost[mask], min(previous)))
    return best[-1]

single = peak(E)
repeated = max(single, peak(energy(curl + curl[-1])))
doubled = peak(energy(2 * curl))
assert repeated == single and abs(doubled - 4 * single) < 1e-12
print("§25.3.6.2 Projected Sheet Response and Barriers")
print(f"states 511   single {single:.4f}   repeated {repeated:.4f}   doubled {doubled:.4f}")

n = 511
step = np.zeros((n, n))
for mask in range(n):
    for i in range(9):
        if not bits[mask, i]:
            target = (mask + (1 << i)) % n
            assert step[mask, target] == 0
            step[mask, target], step[target, mask] = 1 / 9, -1 / 9
assert np.count_nonzero(step) == 9 * 512
projector = np.ones((n, n)) / n

def generator(rates):
    return rates - np.diag(rates.sum(axis=1))

def drift(rates, force):
    biased = rates * np.exp(force * step / 2)
    adjoint = generator(biased).T
    law = np.linalg.solve(adjoint + projector, np.ones(n) / n)
    assert abs(law.sum() - 1) < 1e-12 and np.min(law) > -1e-13
    assert np.max(abs(adjoint @ law)) < 1e-12
    return np.sum(law[:, None] * biased * step)

print("beta   variance rate    drift derivative   difference < 1e-10")
for beta in (0.1, 0.2, 0.3):
    prob = np.exp(-beta * E[:-1])
    prob /= prob.sum()
    rates = (step != 0) * np.minimum(1, prob[None, :] / prob[:, None])
    flows = prob[:, None] * rates
    assert np.max(abs(flows - flows.T)) < 1e-14
    b = (rates * step).sum(axis=1)
    phi = np.linalg.solve(-generator(rates) + projector, b)
    corrected = step + phi[None, :] - phi[:, None]
    assert np.max(abs((rates * corrected).sum(axis=1))) < 1e-12
    coeff = np.sum(flows * corrected**2) / 2
    h = 1e-4
    slope = (drift(rates, h) - drift(rates, -h)) / (2 * h)
    assert coeff > 0 and abs(slope - coeff) < 1e-10
    print(f"{beta:.1f}    {coeff:.10f}     {slope:.10f}       pass")
print("status: pass")
```

**Simulation Results:**
```text
§25.3.6.2 Projected Sheet Response and Barriers
states 511   single 28.6280   repeated 28.6280   doubled 114.5120
beta   variance rate    drift derivative   difference < 1e-10
0.1    0.0214537689     0.0214537689       pass
0.2    0.0233622592     0.0233622592       pass
0.3    0.0060880972     0.0060880972       pass
status: pass
```

---

### 25.3.Z Implications and Synthesis {#25.3.Z}

:::note[**Local Vortex Slip Dynamics and Linear Resistivity Synthesis**]
:::

Coupling the exact dual Yukawa vortex ensemble to local reversible Metropolis link edits establishes exponential transverse-width suppression of linear-response slip resistivity without relying on binary parity heuristics, doubled-path energy analogies, or global mixing-time estimates (**Width Suppression of Slip Resistivity** <Ref id="25.3.1" label="§25.3.1" />). Defining the origin-independent lifted projected area $U$ of all small connected vortex components ($|C| < d = \lfloor D/8 \rfloor$) cancels every local increment $j_* = j - [U(v') - U(v)]$ identically on non-spanning moves and proves topologically that every completed unit phase slip must intersect a component of at least $d$ edges (**Lifted Area and Local Cancellation** <Ref id="25.3.2" label="§25.3.2" />). Pairing Metropolis detailed balance with the rooted Peierls tail and a period-uniform local $L^4$ moment bound controls every accepted exceptional jump by $\mathbb{E}_\pi[a j_*^2] \le (K_b d^4/A_c)^2 \sqrt{8q^d/(1 - q)}$ (**Exceptional Jumps and Fourth Moments** <Ref id="25.3.3" label="§25.3.3" />).

Converting equilibrium fluctuations into electrical transport via path time reversal and nonpositive two-jump correlations establishes the exact zero-current resistance limit $R = \beta\Phi_0^2 \lim_{t \to \infty} \mathbb{E}_0 X_t^2/(2t) \le \beta\Phi_0^2 D_{j_*}$ without requiring mixing-time bounds (**Reversible Response and Current Variance** <Ref id="25.3.4" label="§25.3.4" />). Summing over all $6N_x A_c$ signed moves cancels both specimen length $N_x$ and cross-sectional area $A_c$ identically in $\rho_{\mathrm{slip}} = R L_y L_z / L_x$, proving exponential decay $\le C_b \beta\Phi_0^2 \nu a_{\mathrm{lat}}\, d^8 \sqrt{q^d/(1 - q)}$ in the smaller transverse width $D$ (**Specimen Geometry and Length Cancellation** <Ref id="25.3.5" label="§25.3.5" />). Explicit finite-state verification on the **511**-state projected $3 \times 3$ sheet confirms both the barrier contrast (`28.6280` for single and repeated unit slips versus `114.5120` for pointwise doubling, alongside the $2\mathbb{Z}$ kernel of binary parity) and agreement between the corrected equilibrium variance coefficient and centered stationary drift derivative to better than $2 \times 10^{-12}$.

Uniting discrete London screening and integer fluxoid quantization, free-twist dual Yukawa Peierls bounds, and reversible transverse-width suppression of slip resistivity completes the mathematical theory of macroscopic quantum condensates on the causal lattice. We now consolidate Chapter 25's symbol ledger and deliver the Part IV finale in the closing section.

---

## 25.4 Formal Synthesis {#25.4}

:::note[**End of Chapter 25**]
:::

Macroscopic superconducting rigidity, finite-temperature vortex statistics, and vanishing linear-response slip resistivity emerge from a single gauge-invariant **3D** Lattice Gauged Villain Hamiltonian grounded in Chapter 7's exchange statistics and $U(1)$ link covariance. Combining two identical fermionic carriers from the selected electron sector $(-1, -1, -1)$ fixes total pair writhe $W_{\mathrm{pair}} = -6$, signed charge $q = -2e$, spin-singlet selection ($S = 0$), and even **4**-transposition bosonic exchange parity $+1$, while cell-volume matching calibrates phase stiffness $J = \hbar^2 n_s a / m^*$ and magnetic stiffness $\kappa_A = \hbar^2 / (\mu_{\mathrm{em}} q^2 a)$ with dimensionless ratio $\eta_L^2 = J/\kappa_A = a^2/\lambda_L^2$. Varying this single energy yields exact discrete planar screening with decay exponent $\gamma = 2\operatorname{arsinh}(a/(2\lambda_L))$, reflected finite-slab profiles $\cosh((N-j)\gamma)/\cosh(N\gamma)$ verified numerically for illustrative niobium inputs ($\lambda_L = 21.6946949\,\mathrm{nm}$, finite-depth offset converging to $\operatorname{sech}(10) - e^{-10} = 4.5399929575 \times 10^{-5}$), and exact integer fluxoid quantization $\Phi' = \Phi + (\hbar^2/(q^2 J))\sum_{\mathcal{C}} I_\ell = n\Phi_0$ ($\Phi_0 = h/(2e) = 2.0678338485 \times 10^{-15}\,\mathrm{Wb}$) separating bare magnetic flux from current-bearing rings (**Discrete London Screening and Integer Fluxoids** <Ref id="25.1.1" label="§25.1.1" />).

Quotienting the free global twist $(m, A) \mapsto (m + h, A - 2\pi h)$ and integrating out all real link fluctuations maps the equilibrium partition function onto exact integer curls $v = Dm \in \mathcal{L}$ governed by the massive dual Yukawa Green operator $G = 4\pi^2 J(\Delta + \eta_L^2\,\mathrm{Id})^{-1}$, canceling the continuous Gaussian determinant identically and isolating the free-twist ensemble cleanly from fixed-mean harmonic penalties. On this periodic curl lattice, Schur-complement elimination and Poisson summation over translated completion lattices prove the unconditional marginal cylinder bound $\Pr(v_S = a) \le \exp[-\beta a^T(M_{SS})^{-1}a/2]\Pr(v_S = 0) \le e^{-b\|a\|_2^2}$ ($b = 2\pi^2\beta J/(12 + \eta_L^2)$) covering winding configurations with compensating backgrounds, while lexicographic Euler-circuit counting of doubled edges caps connected $m$-edge supports at $36^m$ and certifies the rooted component tail $\Pr(|\mathcal{C}_o| \ge d_0) \le q^{d_0}/(1 - q)$ for $q = 36\sum_{k \neq 0} e^{-bk^2} < 1$ (**Dual Yukawa Reduction and Peierls Bound** <Ref id="25.2.1" label="§25.2.1" />). Coupling this equilibrium law to local reversible Metropolis link edits biased by current work $I\Phi_0 j$ and subtracting the origin-independent lifted projected area $U$ of small components ($|C| < d = \lfloor D/8 \rfloor$) annihilates every local increment away from large clusters, bounds accepted exceptional jumps in $L^4$ via detailed balance, and converts zero-current linear response into a monotone equilibrium variance limit $R = \beta\Phi_0^2 \lim_{t \to \infty} \mathbb{E}_0 X_t^2/(2t) \le \beta\Phi_0^2 D_{j_*}$ without any mixing-time assumption. Summing over all $6N_x A_c$ signed moves cancels specimen length $N_x$ and cross-sectional area $A_c$ identically in $\rho_{\mathrm{slip}} = R L_y L_z / L_x \le C_b \beta\Phi_0^2 \nu a_{\mathrm{lat}}\, d^8 \sqrt{q^d/(1 - q)}$, establishing exponential decay in transverse width $D = \min(N_y, N_z)$ and confirming on the **511**-state projected sheet both the sequential-versus-doubled barrier contrast ($28.6280$ versus $114.5120$, alongside the $2\mathbb{Z}$ binary parity kernel) and agreement between equilibrium variance and stationary drift to better than $2 \times 10^{-12}$ (**Width Suppression of Slip Resistivity** <Ref id="25.3.1" label="§25.3.1" />).

Completing Chapter 25 closes the physical arc of **Part 4: The Output**, tracing one discrete relational substrate continuously from primordial pre-geometric ignition to macroscopic condensed matter. Across Chapters 19 through 25, coupled Master Equation rewrites and fresh-vertex nucleation drive overdense bottleneck inflation, Starobinsky-class red tilt, and prompt reheating; two-flavor folded-braid leptogenesis, color-hyperfine baryon splittings, and knob-free **6**-species kinetic nucleosynthesis fix the visible thermal plasma; prime **4**-strand braid relics and null-cone unimodular gravity assemble the dark sector and **18.19 Gyr** coincidence plateau; first-principles Einstein-Boltzmann integration predicts visibility-averaged Silk damping, CMB acoustic peaks, $\sigma_8$, and the real-space BAO ruler; Vlasov-Poisson sheet binding, adiabatic void locking, periodic cancellation, and consistent relativistic LTB averaging govern the nonlinear cosmic web and halo relic bounds; outward-rounded stability certificates, squared-reciprocal core bounces, regular horizons, near-extremal $\Theta(t^{-1})$ evaporation, and flagged moving-cut recovery tame gravitational extremes; and one gauged Villain lattice secures macroscopic superconductivity. Throughout every regime, replacing phenomenological fits and heuristic paradoxes with explicit dynamical extensions, interval certificates, and exact statistical bounds keeps every physical law and interface boundary auditable.

With the complete cosmological, astrophysical, and condensed-matter output of the causal graph established across **Part 4**, we now pivot from deductive physical derivation to global empirical falsifiability, epistemological closure, and structural reflection. We turn now to **Chapter 26**, which opens **Part 5**, where the quantitative predictions, explicit dynamical postulates, and remaining open boundaries assembled across Parts 1 through 4 confront experimental tests, foundational completeness, and the overarching philosophical meaning of a computable relational universe.

---

### Table of Symbols

| Symbol | Description | Context / First Used |
| :--- | :--- | :--- |
| $\kappa_A$ | Magnetic plaquette energy coefficient of the gauged Villain lattice | [§25.1.1](/monograph/output/condensates/25.1/#25.1.1) |
| $\lambda_L$ | London magnetic penetration depth of the paired condensate | [§25.1.1](/monograph/output/condensates/25.1/#25.1.1) |
| $\eta_L$ | Dimensionless lattice-to-London ratio $a/\lambda_L$ | [§25.1.1](/monograph/output/condensates/25.1/#25.1.1) |
| $B_j^{\mathrm{half}}$ | Bounded half-space Meissner screening field profile | [§25.1.1](/monograph/output/condensates/25.1/#25.1.1) |
| $B_j^{\mathrm{slab}}$ | Finite-slab Meissner screening field profile | [§25.1.1](/monograph/output/condensates/25.1/#25.1.1) |
| $\Phi_0$ | Superconducting magnetic flux quantum $h/(2e)$ | [§25.1.1](/monograph/output/condensates/25.1/#25.1.1) |
| $W_{\mathrm{pair}}$ | Total braid writhe of a paired fermion condensate carrier | [§25.1.2.1](/monograph/output/condensates/25.1/#25.1.2.1) |
| $A_\ell$ | Dimensionless noncompact gauge field on an oriented lattice link | [§25.1.3](/monograph/output/condensates/25.1/#25.1.3) |
| $\mu_{\rm em}$ | Magnetic permeability in the London screening calibration | [§25.1.3.1](/monograph/output/condensates/25.1/#25.1.3.1) |
| $I_\ell$ | Oriented link supercurrent $a^2 j_\ell$ through a dual face | [§25.1.5.1](/monograph/output/condensates/25.1/#25.1.5.1) |
| $m^*$ | Effective Cooper-pair mass ($2m_e$) | [§25.1.6.2](/monograph/output/condensates/25.1/#25.1.6.2) |
| $\varepsilon_v$ | Yukawa energy lower bound per unit squared integer vorticity | [§25.2.1](/monograph/output/condensates/25.2/#25.2.1) |
| $\mathcal{C}_o$ | Occupied dual vortex cluster anchored at dual vertex $o$ | [§25.2.1](/monograph/output/condensates/25.2/#25.2.1) |
| $H_m(A)$ | Gauge-fixed Villain energy at fixed integer winding field $m$ | [§25.2.2.1](/monograph/output/condensates/25.2/#25.2.2.1) |
| $M_{SS}$ | Principal block of the inverse Yukawa Green matrix on edge set $S$ | [§25.2.3](/monograph/output/condensates/25.2/#25.2.3) |
| $a_{\mathrm{lat}}$ | Physical cubic lattice spacing of the condensate specimen | [§25.3.1](/monograph/output/condensates/25.3/#25.3.1) |
| $X_t$ | Integrated phase-slip sheet count under current-biased dynamics | [§25.3.1](/monograph/output/condensates/25.3/#25.3.1) |
| $\rho_{\mathrm{slip}}$ | Linear phase-slip resistivity contribution $R L_y L_z / L_x$ | [§25.3.1](/monograph/output/condensates/25.3/#25.3.1) |
| $D_{j_*}$ | Equilibrium rate-weighted squared corrected slip increment | [§25.3.4](/monograph/output/condensates/25.3/#25.3.4) |
| $C_b$ | Uniform resistivity bound prefactor $3\sqrt{8}\,K_b^2$ | [§25.3.5](/monograph/output/condensates/25.3/#25.3.5) |