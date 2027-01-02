---
title: "Appendix B: Master List of Definitions & Theorems - Chapter 25"
sidebar_class_name: "theme-doc-sidebar-item-hidden"
---

This appendix serves as a centralized, rigorous catalog of the foundational mathematical postulates, definitions, axioms, lemmas, and theorems introduced in Chapter 25 of the Quantum Braid Dynamics (QBD) monograph.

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

**In Plain English:**  
Section 25.1.1 formalizes the properties of the QBD theorem regarding discrete london screening and integer fluxoids.

---

### 25.1.2 Lemma: Even Writhe and Singlet Pair Charge {#25.1.2}

:::info[**Signed Pair Charge and Spin Selection via Writhe Addition and Fermionic Exchange**]
:::

Let two identical spin-$1/2$ carriers in the selected charge sector $(-1,-1,-1)$ obey the fermionic exchange law of **Topological Statistics** <Ref id="7.1.2" label="§7.1.2" />, with even relative orbital and symmetric remaining internal state. The allowed spin space is the singlet line, the pair has total writhe $-6$ and charge $-2e$, and exchanging two such pairs by constituent permutations gives sign $+1$.

**In Plain English:**  
Section 25.1.2 formalizes the properties of the QBD lemma regarding even writhe and singlet pair charge.

---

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

**In Plain English:**  
Section 25.1.2.1 formalizes the properties of the QBD proof regarding even writhe and singlet pair charge.

---

### 25.1.3 Lemma: Gauged Villain Energy and Link Current {#25.1.3}

:::info[**Gauge Invariance and Stationary Link Balance via Variation of the Villain Energy**]
:::

Let $v=d\theta-A-2\pi m$ and $A_\ell=(q/\hbar)\int_\ell\mathbf A\cdot\mathrm{d}\mathbf l$ in the energy of **Discrete London Screening and Integer Fluxoids** <Ref id="25.1.1" label="§25.1.1" />. The energy is invariant under vertex gauge changes and integer changes of phase lift, with physical matter current and interior stationary link equation

$$
I_\ell=\frac{qJ}{\hbar}v_\ell,\qquad
(\eta_L^2\,\mathrm{Id}+d^*d)A=\eta_L^2(d\theta-2\pi m).
$$

**In Plain English:**  
Section 25.1.3 formalizes the properties of the QBD lemma regarding gauged villain energy and link current.

---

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

**In Plain English:**  
Section 25.1.3.1 formalizes the properties of the QBD proof regarding gauged villain energy and link current.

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

**In Plain English:**  
Section 25.1.4 formalizes the properties of the QBD lemma regarding planar screening and reflected slab.

---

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

**In Plain English:**  
Section 25.1.4.1 formalizes the properties of the QBD proof regarding planar screening and reflected slab.

---

### 25.1.5 Lemma: Integer Fluxoid Circulation {#25.1.5}

:::info[**Signed Winding and the Positive Flux Unit via Closed-Link Summation**]
:::

Let $\mathcal C$ be a closed oriented link path, $\Phi=\sum_{\ell\in\mathcal C}\mathcal A_\ell$ its vector potential circulation and $q=-2e$ in **Gauged Villain Energy and Link Current** <Ref id="25.1.3" label="§25.1.3" />. The fluxoid is $\Phi'=\Phi+\hbar^2\sum_{\ell\in\mathcal C}I_\ell/(q^2J)=n\Phi_0$ for $n=\sum_{\ell\in\mathcal C}m_\ell$ and $\Phi_0=h/(2e)$, with $\Phi=n\Phi_0$ for this same integer exactly when the current sum vanishes.

**In Plain English:**  
Section 25.1.5 formalizes the properties of the QBD lemma regarding integer fluxoid circulation.

---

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

**In Plain English:**  
Section 25.1.5.1 formalizes the properties of the QBD proof regarding integer fluxoid circulation.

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

**In Plain English:**  
Section 25.1.6 formalizes the properties of the QBD proof regarding discrete london screening and integer fluxoids.

---

### 25.1.6.2 Calculation: Discrete London Slab and Flux Unit {#25.1.6.2}

:::note[**Finite-Spacing Screening via a Tridiagonal Boundary Solve**]
:::

Verification of **Discrete London Screening and Integer Fluxoids** <Ref id="25.1.6" label="§25.1.6" /> is based on the following protocols:

1.  **Initialization:** Use the illustrative niobium parameters $n_s=3.0\times10^{28}\,\mathrm{m}^{-3}$ counting pairs and $m^*=2m_e$ for **Discrete London Screening and Integer Fluxoids** <Ref id="25.1.1" label="§25.1.1" />. The numerical inputs in SI units are $m_e=9.1093837015\times10^{-31}\,\mathrm{kg}$, $\mu_{\rm em}=4\pi\times10^{-7}\,\mathrm{H/m}$, $h=6.62607015\times10^{-34}\,\mathrm{J\,s}$ and $e=1.602176634\times10^{-19}\,\mathrm C$. The resulting depth is a model value for these inputs.
2.  **Execution:** At $Na=10\lambda_L$ compute $J/\kappa_A$ from the two cell energies. Solve for $B_j/B_0$ with first row $B_0/B_0=1$, interior coefficients $(-1,2+\eta_L^2,-1)$ and reflected last row $(-2,2+\eta_L^2)$. Compute the half-space endpoint at the same spacing and subtract it from the numerical slab endpoint.
3.  **Metric:** The largest discrepancy from the discrete profile over all nodes must be below $10^{-11}$. The offsets must approach $\operatorname{sech}(10)-e^{-10}$ from above on the four grids. Direct link sums on the example ring must recover the flux and fluxoid in units of $\Phi_0$ within $10^{-14}$.

```python
# §25.1.6.2 — Discrete London Slab and Flux Unit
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

**In Plain English:**  
Section 25.1.6.2 formalizes the properties of the QBD calculation regarding discrete london slab and flux unit.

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

**In Plain English:**  
Section 25.2.1 formalizes the properties of the QBD theorem regarding dual yukawa reduction and peierls bound.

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

**In Plain English:**  
Section 25.2.2 formalizes the properties of the QBD lemma regarding free-twist quotient and gaussian reduction.

---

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

**In Plain English:**  
Section 25.2.2.1 formalizes the properties of the QBD proof regarding free-twist quotient and gaussian reduction.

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

**In Plain English:**  
Section 25.2.3 formalizes the properties of the QBD lemma regarding translated-lattice cylinder bound.

---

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

**In Plain English:**  
Section 25.2.3.1 formalizes the properties of the QBD proof regarding translated-lattice cylinder bound.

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

**In Plain English:**  
Section 25.2.4 formalizes the properties of the QBD lemma regarding euler circuits and rooted component tails.

---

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

**In Plain English:**  
Section 25.2.4.1 formalizes the properties of the QBD proof regarding euler circuits and rooted component tails.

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

**In Plain English:**  
Section 25.2.5 formalizes the properties of the QBD proof regarding dual yukawa reduction and peierls bound.

---

### 25.2.5.2 Calculation: Four-Loop Relative Gibbs Weights {#25.2.5.2}

:::note[**Numerical Cylinder Comparison via Truncated Integer Curl Sums**]
:::

Verification of **Dual Yukawa Reduction and Peierls Bound** <Ref id="25.2.5" label="§25.2.5" /> is based on the following protocols:

1.  **Initialization:** Use a periodic $3^3$ cube with $J=1$ and $\eta_L^2=1/4$ for **Dual Yukawa Reduction and Peierls Bound** <Ref id="25.2.1" label="§25.2.1" />. Form $M=(\Delta+\mathrm{Id}/4)/(4\pi^2)$ in dual edge coordinates and invert it for $G$. A unit $x$ link at the origin produces the four-edge curl $g$ with support $S$. Four further unit-link curls $u_i$ vanish on $S$.
2.  **Execution:** For $K_c=1,2,4$ enumerate $w=\sum_{i=1}^4 n_i u_i$ with $-K_c\le n_i\le K_c$. The counts are $3^4=81$, $5^4=625$ and $9^4=6561$. At each $\beta$ divide the sum of weights at $g+w$ by the corresponding sum at $w$.
3.  **Metric:** Compare the two matrix expressions for the Schur complement to tolerance $10^{-12}$. Check the sampled ratios against $\exp[-\beta g_S^T(M_{SS})^{-1}g_S/2]$ with tolerance $10^{-13}$. The finite boxes probe four independent background directions. The centered-maximum proof uses the complete lattice sum and makes no general assertion for truncated boxes.

```python
# §25.2.5.2 — Four-Loop Relative Gibbs Weights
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

**In Plain English:**  
Section 25.2.5.2 formalizes the properties of the QBD calculation regarding four-loop relative gibbs weights.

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

**In Plain English:**  
Section 25.3.1 formalizes the properties of the QBD theorem regarding width suppression of slip resistivity.

---

### 25.3.2 Lemma: Lifted Area and Local Cancellation {#25.3.2}

:::info[**Cancellation of Local Sheet Increments via Lifted Transverse Area**]
:::

Let a small component contain fewer than $d$ occupied dual edges in the model of **Width Suppression of Slip Resistivity** <Ref id="25.3.1" label="§25.3.1" />. The normalized projected area $U$ of the small components is well defined and the corrected increment $j_*(v,e)=j(e)-[U(v')-U(v)]$ vanishes whenever every component touching the edit square before or after the move is small, so any path returning to its initial curl with one net sheet increment visits a component of at least $d$ edges.

**In Plain English:**  
Section 25.3.2 formalizes the properties of the QBD lemma regarding lifted area and local cancellation.

---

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

**In Plain English:**  
Section 25.3.2.1 formalizes the properties of the QBD proof regarding lifted area and local cancellation.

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

**In Plain English:**  
Section 25.3.3 formalizes the properties of the QBD lemma regarding exceptional jumps and fourth moments.

---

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

**In Plain English:**  
Section 25.3.3.1 formalizes the properties of the QBD proof regarding exceptional jumps and fourth moments.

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

**In Plain English:**  
Section 25.3.4 formalizes the properties of the QBD lemma regarding reversible response and current variance.

---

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

**In Plain English:**  
Section 25.3.4.1 formalizes the properties of the QBD proof regarding reversible response and current variance.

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

**In Plain English:**  
Section 25.3.5 formalizes the properties of the QBD lemma regarding specimen geometry and length cancellation.

---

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

**In Plain English:**  
Section 25.3.5.1 formalizes the properties of the QBD proof regarding specimen geometry and length cancellation.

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

**In Plain English:**  
Section 25.3.6 formalizes the properties of the QBD proof regarding width suppression of slip resistivity.

---

### 25.3.6.2 Calculation: Projected Sheet Response and Barriers {#25.3.6.2}

:::note[**Finite-State Variance and Stationary Drift via a Periodic Sheet Quotient**]
:::

Verification of **Width Suppression of Slip Resistivity** <Ref id="25.3.6" label="§25.3.6" /> is based on the following protocols:

1.  **Initialization:** Restrict edits to subsets of one $3\times3$ sheet of $x$ links in a $3^3$ torus with $J=1$, $\eta_L^2=1/4$ and $\nu=1$ for **Reversible Response and Current Variance** <Ref id="25.3.4" label="§25.3.4" />. Two sheets have the same curl exactly when their difference has both transverse differences zero. Connectivity makes this difference constant. For binary occupations the nonzero constant cases are $+1$ and $-1$, relating full and empty only. Thus the quotient has $2^9-1=511$ states. This specimen tests the response normalization at $D=3$, below the assumed $D\ge8$.
2.  **Execution:** A monotone path to a nonempty subset $S$ has last predecessor $S\setminus\{i\}$ for one $i\in S$. Starting with $B(\varnothing)=0$, minimize the peak by $B(S)=\max\{E(S),\min_{i\in S}B(S\setminus\{i\})\}$. Every predecessor deletes one set bit and has a smaller mask, so the increasing mask order supplies the previously minimized costs. For the response include both directions of each flip and retain its signed increment even across the full-to-empty identification.
3.  **Metric:** For the connected finite graph solve $-L\phi=b_j$ with additive constant fixed by zero uniform mean. The equilibrium mean of $b_j$ vanishes by reverse-edge cancellation. The corrected increment $g(v,e)=j(e)+\phi(v')-\phi(v)$ has $b_g=b_j+L\phi=0$, so the correlation integral vanishes and the bounded endpoint difference leaves the coefficient equal to $D_g$. Independently solve for the stationary law at dimensionless forces $f=\beta I\Phi_0=\pm10^{-4}$ using rates $c\exp(fj/2)$. Compare the centered drift derivative with $D_g$ to within $10^{-10}$ at each temperature. The finite stationary test checks the factor of two independently of the large-width estimate.

```python
# §25.3.6.2 — Projected Sheet Response and Barriers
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

**In Plain English:**  
Section 25.3.6.2 formalizes the properties of the QBD calculation regarding projected sheet response and barriers.

---
