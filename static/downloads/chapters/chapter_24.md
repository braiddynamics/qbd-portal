# Chapter 24: Gravitational Extremes (Gravity)

**Abstract**

Chapter 24 delivers the rigorous, non-perturbative derivation of the Yang-Mills mass gap and color confinement from the discrete topology of Quantum Braid Dynamics, fulfilling the requirements of the Clay Millennium Problem while strictly adhering to axiomatic Wightman quantum field theory. The non-perturbative gauge Hilbert space is constructed with gauge-invariant projection and strict vacuum isolation. Because non-trivial braid closures on trivalent ribbons require a topological trefoil minimum crossing number $C_{\min} = 3$, the non-vacuum gauge spectrum possesses a strictly positive lower energy bound. Real-space causal poset block-decimation renormalization yields asymptotic freedom and Callan-Symanzik dimensional transmutation. Tripartite ribbon flux tubes enforce area-law Wilson loop decay and linear string tension, dynamically transitioning to meson pair production at the crossover radius $R_c \approx 1.2\text{ fm}$. Reflection positivity and Osterwalder-Schrader reconstruction establish the continuum Wightman QFT limit.

---

---

# Chapter 24: Gravitational Extremes (Gravity)

Chapter 23 proved that cosmic-web pancakes, filaments, and halos remain over a hundred orders of magnitude below discrete graph saturation; reaching the true ultraviolet limits of gravity requires following matter into relativistic compact stars, gravitational collapse, event horizons, and black hole evaporation. In classical General Relativity, exceeding the hydrostatic stability ceiling drives matter relentlessly toward infinite density and diverging curvature invariants, while semiclassical evaporation around a singular Schwarzschild endpoint triggers the black hole information paradox. Within Quantum Braid Dynamics, these gravitational extremes must be confronted with exact stability certificates, explicit relativistic arrest laws, regular horizon geometry, and unitary moving-cut quantum channels rather than heuristic analogies.

Conventional continuum treatments leave critical gaps across every stage of extreme collapse. Compact-star stability is routinely inferred from turning points of mass-radius curves without certifying the actual radial pulsation spectrum; phenomenological density caps collapse under relativistic pressure sourcing or simultaneous discrete updates; naive regular-metric continuations hide curvature divergences or energy-condition violations outside the core; and semiclassical Schwarzschild evaporation laws are extrapolated unchanged down to zero mass even when interior modifications produce an extremal horizon where surface temperature vanishes.

We resolve these gravitational extremes systematically across five linked investigations. First, outward-rounded binary64 interval integration certifies opposite radial stability signs on either side of the quadratic stellar mass peak. Next, separating microscopic batch overshoot, causal cold-barotrope ceilings, and discrete Chapter 11 curvature bounds from continuum dynamics isolates the squared-reciprocal running gravitational coupling $G = G_N(1 + y)^{-2}$ as a closed-form relativistic bounce mechanism with bounded curvature. Matching this interior across a zero-surface-stress Israel junction to its regular exterior fixes the anisotropic exterior stress, simple and extremal horizon latency divergences, and Chapter 16 plaquette entropy capacity. Evaluating thermal emission directly on this regular exterior replaces finite-time Schwarzschild evaporation with an asymptotic $M(t) - M_e = \Theta(t^{-1})$ approach to extremality, while adding an external memory register to Chapter 17's two-layer moving-cut relay yields exact flagged reference-preserving quantum recovery across horizon restoration.

:::tip[Preconditions and Goals]
* Certify radial stability and instability across the quadratic relativistic stellar sequence via interval enclosures.
* Establish batch-overshoot, causal barotrope, and discrete curvature bounds alongside a relativistic core bounce.
* Prove zero-stress Israel matching to the regular exterior, its energy-condition domain, and plaquette capacity.
* Derive the near-extremal inverse-time evaporation law, modified horizon first law, and restricted entropy crossing.
* Construct flagged reference-preserving quantum recovery on Chapter 17's two-layer moving-cut horizon relay.
:::

---

## 24.1 Degenerate Matter and Certified Radial Stability {#24.1}

Determining when a cold relativistic star ceases to resist its own gravity marks the physical threshold between stable compact remnants and runaway gravitational collapse. In Newtonian polytropes, hydrostatic stability hinges on a simple adiabatic index threshold ($\Gamma_1 > 4/3$), yet in General Relativity pressure itself gravitates, destabilizing ultra-dense cores well before the sound speed reaches light speed. Testing whether a relativistic stellar family genuinely transitions from stable oscillation to exponential collapse requires bounding the lowest eigenvalue $\omega_0^2$ of the radial pulsation operator rather than relying on equilibrium mass curves alone.

Shortcut stability analyses routinely fail in two distinct ways. Treating the maximum of a numerically sampled mass-central-density curve as an automatic proof of instability assumes global mode-crossing properties that are rarely verified along the entire stellar profile, while equating a calibrated quadratic equation of state $P = K\rho^2$ with an ultrarelativistic Fermi gas confuses a single-point pressure ratio with the logarithmic adiabatic derivative $\Gamma_1$ that governs radial perturbations. Even direct numerical eigensolvers leave open whether rounding error, truncated central series, or approximate surface radii contaminate the sign of a small fundamental frequency near marginal stability.

We settle the radial stability transition rigorously for the quadratic relativistic fluid ($P = K\rho^2$, $K = 168000\,\mathrm{cm^5\,g^{-1}\,s^{-2}}$). Deriving the exact conserved-number first law ($\Gamma_1 = 2(1 + a\rho)$) and recasting the Tolman-Oppenheimer-Volkoff equations into a pole-free weighted-density system provide whole-cell interval enclosures across the star. Evaluating the Kokkotas-Ruoff radial comparison quotient on positive polynomial trial displacements using outward-rounded binary64 arithmetic then certifies strictly positive $\omega_0^2 R_{\mathrm{phys}}^2/c^2 \in [0.02955, 0.03402]$ at $\rho_c = 2.0 \times 10^{15}\,\mathrm{g/cm}^3$ and strictly negative $\omega_0^2 R_{\mathrm{phys}}^2/c^2 \in [-0.03132, -0.02586]$ at $\rho_c = 2.5 \times 10^{15}\,\mathrm{g/cm}^3$, flanking the independent numerical mass benchmark of $2.143666\,M_\odot$ at $11.94692\,\mathrm{km}$.

---

### 24.1.1 Theorem: Radial Stability Bounds at Two Central Densities {#24.1.1}

:::info[**Fundamental Radial Frequencies via Positive Comparison Functions**]
:::

Let a cold, static, spherically symmetric perfect fluid have total energy density $\epsilon=\rho c^2$, pressure $P=K\rho^2$ throughout the star, $K=168000\,\mathrm{cm^5\,g^{-1}\,s^{-2}}$ and $c=29979245800\,\mathrm{cm/s}$. Assume the regular Tolman-Oppenheimer-Volkoff equilibrium with zero surface pressure, Schwarzschild time at infinity and the self-adjoint radial pulsation model below with adiabatic perturbations following the same equation of state. Then the lowest squared frequency $\omega_0^2$ and physical surface radius $R_{\mathrm{phys}}$ satisfy the following bounds under outward-rounded binary64 arithmetic.

$$
\begin{aligned}
\rho_c=2.0\times10^{15}\,\mathrm{g/cm^3}
&\quad\Longrightarrow\quad
0.02955\le\omega_0^2 R_{\mathrm{phys}}^2/c^2\le0.03402,\\
\rho_c=2.5\times10^{15}\,\mathrm{g/cm^3}
&\quad\Longrightarrow\quad
-0.03132\le\omega_0^2 R_{\mathrm{phys}}^2/c^2\le-0.02586.
\end{aligned}
$$

### 24.1.1.1 Commentary: Argument Outline {#24.1.1.1}

:::tip[**Structure of the Stability Argument via Background Enclosure and Radial Comparison**]
:::

The proof proceeds by construction. The cold first law fixes the adiabatic derivative. Interval integration encloses the background and its first pressure zero. A positive trial function gives a lower bound for every admissible displacement and an upper bound through its own energy. Two polynomial trials separate the signs in **Radial Stability Bounds at Two Central Densities** <Ref id="24.1.1" label="§24.1.1" />.

```text
• 24.1.1 Theorem Radial Stability Bounds at Two Central Densities  [by construction]
│
├── 24.1.2 Lemma: Cold First-Law Adiabatic Index
│   ├── 24.1.2.1 Proof: Cold First-Law Adiabatic Index
│   └── 24.1.2.2 Commentary: Thermodynamic Density and Stiffness
│
├── 24.1.3 Lemma: Regular Center and Surface Enclosure
│   ├── 24.1.3.1 Proof: Regular Center and Surface Enclosure
│   └── 24.1.3.2 Commentary: Pressure Surface
│
├── 24.1.4 Lemma: Kokkotas–Ruoff Radial Comparison Identity
│   ├── 24.1.4.1 Proof: Kokkotas–Ruoff Radial Comparison Identity
│   └── 24.1.4.2 Commentary: Fundamental Mode Comparison
│
├── 24.1.5 Lemma: Outward-Rounded Binary64 Sign Certification
│   ├── 24.1.5.1 Proof: Outward-Rounded Binary64 Sign Certification
│   ├── 24.1.5.2 Calculation: Radial Comparison Enclosures
│   └── 24.1.5.3 Commentary: Stability at Two Densities
│
└── 24.1.6 Proof: Radial Stability Bounds at Two Central Densities
    ├── 24.1.6.1 Example: Fermi Pressure and Quadratic Stiffness
    └── 24.1.6.2 Calculation: Quadratic Stellar Mass Benchmark
```

---

### 24.1.2 Lemma: Cold First-Law Adiabatic Index {#24.1.2}

:::info[**Conserved Particle Density via Compression at Fixed Particle Number**]
:::

Let the quadratic fluid obey the cold first law at conserved particle density $n>0$ with dilute normalization $\rho/n\to m_b>0$ as $\rho\downarrow0$, and put $a=K/c^2$. Then $m_b n=\rho/(1+a\rho)$, the adiabatic index is $\Gamma_1=2(1+a\rho)$ and the squared sound speed in units of $c^2$ is $2a\rho$.

### 24.1.2.1 Proof: Cold First-Law Adiabatic Index {#24.1.2.1}

:::tip[**Pressure Variation via the Fixed-Number Energy Differential**]
:::

**I. Conserved variable**

For a fixed particle number $N_b=nV$ the volume differential satisfies $0=V\,dn+n\,dV$. Thus $dV/V=-dn/n$. The cold work relation $d(\epsilon V)=-P\,dV$ becomes $V\,d\epsilon=-(\epsilon+P)dV$. Division by $V(\epsilon+P)$ gives

$$
\frac{dn}{n}=\frac{c^2\,d\rho}{\rho c^2+K\rho^2}
=\left(\frac1\rho-\frac{a}{1+a\rho}\right)d\rho.
$$

**II. Integration constant**

Between positive densities $\rho_1,\rho_2$ the two antiderivatives give
$\ln(n_2/n_1)=\ln(\rho_2/\rho_1)-\ln[(1+a\rho_2)/(1+a\rho_1)]$.
Hence $n(1+a\rho)/\rho$ is constant. Its dilute limit is $1/m_b$, proving the stated relation.

**III. Adiabatic response**

Along the same cold curve $dP/d\epsilon=(2K\rho)/c^2=2a\rho$. For the sound speed $c_s$ and the logarithmic pressure response,

$$
\frac{c_s^2}{c^2}=\frac{dP}{d\epsilon},\qquad
\Gamma_1=\frac{n}{P}\frac{dP}{dn}
=\frac{\epsilon+P}{P}\frac{dP}{d\epsilon}
=\frac{1+a\rho}{a\rho}\,2a\rho=2(1+a\rho).
$$

This fixes the adiabatic stiffness entering **Regular Center and Surface Enclosure** <Ref id="24.1.3" label="§24.1.3" /> and **Radial Stability Bounds at Two Central Densities** <Ref id="24.1.1" label="§24.1.1" />.

Q.E.D.

### 24.1.2.2 Commentary: Thermodynamic Density and Stiffness {#24.1.2.2}

:::info[**Conserved Particle Number and Total Energy Density**]
:::

Distinguishing total mass-energy density $\rho = \epsilon/c^2$ from conserved baryon number density $n$ is essential whenever a relativistic equation of state is specified directly as $P(\epsilon)$. In Newtonian gravity, rest-mass density and particle number density are proportional up to a constant mass $m_b$, so a quadratic polytrope $P = K\rho^2$ carries a constant adiabatic index $\Gamma_1 = 2$. Once relativistic internal energy enters the gravitating total density $\epsilon = \rho c^2$, compressing a fixed number of particles performs work against $P$ and increases the energy per particle, yielding $m_b n = \rho/(1 + a\rho)$ (**Cold First-Law Adiabatic Index** <Ref id="24.1.2" label="§24.1.2" />).

This distinction directly governs radial oscillation stiffness inside compact cores. Because radial perturbations conserve baryon number within each fluid shell, the restoring force responds to $\Gamma_1 = (n/P)(\mathrm{d}P/\mathrm{d}n) = 2(1 + a\rho)$ rather than the bare logarithmic slope $\mathrm{d}\ln P/\mathrm{d}\ln\epsilon = 2$. At high central density, relativistic enthalpy enhances $\Gamma_1$ linearly with $a\rho$ while keeping the acoustic speed strictly subluminal ($c_s^2/c^2 = 2a\rho < 1$) throughout both certified stellar models.

---

### 24.1.3 Lemma: Regular Center and Surface Enclosure {#24.1.3}

:::info[**Regular Stellar Profiles via a Weighted Interior Density and Interval Continuation**]
:::

Let $r$ measure radius in units of $\ell=\sqrt{K/G}$, $m=GM(r)/(c^2\ell)$ for enclosed mass $M(r)$, $u=K\rho/c^2$ and $b=m/r^3$ in the regular quadratic stellar model. Then the central value is $b(0)=4\pi u_c/3$ for central value $u_c$, and the interval continuation below encloses the unique regular profile up to a first zero $R$ whenever the cell inclusion, compactness and endpoint sign tests succeed.

### 24.1.3.1 Proof: Regular Center and Surface Enclosure {#24.1.3.1}

:::tip[**Surface Localization via the Integrated Mass Equation and a First-Exit Test**]
:::

**I. Dimensionless hydrostatic equations**

Use the continuum mass and pressure equations with physical radius $l=\ell r$ and $p=4\pi$,

$$
\frac{dM}{dl}=p l^2\rho,\qquad
\frac{dP}{dl}=-\frac{G(\rho+P/c^2)(M+p l^3 P/c^2)}
{l^2(1-2GM/(lc^2))}.
$$

Here $\rho=c^2u/K$, $P=c^4u^2/K$ and $G\ell^2/K=1$. Thus $m'=pG\ell^2r^2u/K=pr^2u$. In the pressure equation the two numerator factors become $c^2u(1+u)/K$ and $(c^2\ell/G)(m+pr^3u^2)$. With $f=1-2m/r$ the resulting equation is

$$
\frac{2c^4u}{K\ell}u'=-\frac{c^4u(1+u)}{K\ell}\frac{m+pr^3u^2}{r^2 f},
\qquad
u'=s(r,u,b)=-\frac{(1+u)r(b+pu^2)}{2(1-2r^2b)}.
$$

Cancellation uses $u>0$ in the interior. The smooth right side continues across zero for bracketing only. Positive mass and $f>0$ imply $u'<0$ for $r>0$ inside. By **Cold First-Law Adiabatic Index** <Ref id="24.1.2" label="§24.1.2" /> the maximum squared sound-speed ratio is $2u_c$. Even at the larger input $2K\rho_c=8.4\times10^{20}<c^2=8.9875517873681764\times10^{20}$.

**II. Central solution**

Integrating from $m(0)=0$ and changing variables $l'=rt$ in the dimensionless integral gives

$$
b(r)=\frac p{r^3}\int_0^r (l')^2u(l')\,dl'
=p\int_0^1t^2u(rt)\,dt,\qquad b(0)=pu_c/3.
$$

For two profiles the sup norm of the difference of their means is at most $(p/3)\|u_1-u_2\|_\infty$. On a closed sup-norm ball of radius $\delta<u_c$ about the constant $u_c$, choose $r_0$ small enough that $2r_0^2 p(u_c+\delta)/3<1/2$. The function $s/r$ extends smoothly there. Let $M$ bound its magnitude and $L$ bound both state derivatives on this compact range. The integral map $Tu=u_c+\int_0^r s(v,u(v),b(v))\,dv$ satisfies

$$
\|Tu-u_c\|_\infty\le Mr_0^2/2,\qquad
\|Tu_1-Tu_2\|_\infty\le L(1+p/3)r_0^2\|u_1-u_2\|_\infty/2 .
$$

Shrinking $r_0$ makes the first bound at most $\delta$ and the second coefficient less than one. The contraction theorem gives the unique regular solution. Away from zero $b'=(pu-3b)/r$ follows by differentiating $r^3b=m$, so ordinary local uniqueness continues the profile wherever $f>0$.

**III. Whole-cell enclosure**

Let $u_a,b_a$ now denote endpoint intervals at the left end $a$ of a radial cell $I=[a,a+h]$. Choose a trial interval $U$ for $u$. Splitting the mass integral at a shows that for $a<r\le a+h$,

$$
b(r)=(1-w)b(a)+w p\bar u/3,\quad
w=1-(a/r)^3,\quad
\bar u=\frac{3\int_a^r v^2u(v)\,dv}{r^3-a^3}.
$$

The weights integrate to one, so $\bar u\in U$ while the profile stays in $U$. Enclose $b$ by the hull $B$ of $b_a$ and $pU/3$. Evaluate $S=s(I,U,B)$ only if the denominator is strictly positive. Require $u_a+[0,h]S$ strictly inside $U$. At a first exit the integral of the derivative still puts u strictly inside $U$, a contradiction. The bounded state and positive denominator also preclude loss of continuation inside the cell. Tighten $U$ to that integral enclosure. For $a>0$ replace $B$ by $b_a+[0,1-(a/(a+h))^3](pU/3-b_a)$, then recompute $S$.

**IV. Endpoint recursion**

For $0\le t\le h$, $u(a+t)\in u_a+tS$. The nonnegative mass weight gives

$$
\begin{aligned}
m(a+h)&\in a^3 b_a+p\int_0^h(a+t)^2(u_a+tS)\,dt\\
&=a^3 b_a+ph\left[(a^2+ah+h^2/3)u_a
+h(a^2/2+2ah/3+h^2/4)S\right].
\end{aligned}
$$

Divide this interval by $(a+h)^3$ for the next $b$. At $a=0$ use $u_0+hS$ for the next $u$. Elsewhere let $H=b+pu^2$. The derivatives $H'=b'+2 p u s$ and $f'=-4rb-2r^2b'$ give

$$
s'=-\frac{(1+u+rs)H+(1+u)r(b'+2 p u s)}{2f}-s\frac{f'}f .
$$

Since $\int_0^h(h-t)\,dt=h^2/2$, an interval for $s'$ over the cell gives the endpoint enclosure $u_a+h s(a,u_a,b_a)+h^2s'(I)/2$. The central bounds start the induction. If the left boxes contain the exact data, the cell and endpoint inclusions just proved supply the same hypothesis for the next cell. The last strictly positive lower endpoint and first strictly negative upper endpoint therefore bracket a zero by continuity. The negative slope tests and central positivity make this the unique first zero. Its physical radius is $\ell R$, supplying the surface bracket for **Radial Stability Bounds at Two Central Densities** <Ref id="24.1.1" label="§24.1.1" />.

Q.E.D.

### 24.1.3.2 Commentary: Pressure Surface {#24.1.3.2}

:::info[**Central Regularity and Surface Bracketing**]
:::

Integrating the Tolman-Oppenheimer-Volkoff equations from the center poses an immediate analytical obstacle: the raw mass-to-radius ratio $m/r^3$ appears as a $0/0$ indeterminate form at $r = 0$, preventing standard point-to-point numerical routines from certifying the central trajectory without introducing an unvalidated series cutoff. Replacing enclosed mass $m(r)$ by the weighted mean interior density $b(r) = m(r)/r^3$ removes this coordinate singularity identically and converts the central boundary condition into a smooth contraction map anchored at $b(0) = 4\pi u_c/3$ (**Regular Center and Surface Enclosure** <Ref id="24.1.3" label="§24.1.3" />).

Because the outward-rounded continuation tracks whole-cell enclosures of both $u$ and $b$ rather than isolated point samples, the stellar surface is localized without artificial clipping. Extending the smooth interior right-hand side across $u = 0$ allows the last strictly positive lower endpoint and first strictly negative upper endpoint to bracket the unique first pressure zero $R$ rigorously. Carrying that full radius bracket forward into the metric factor $f(R) = 1 - 2R^2 b(R)$ guarantees that every downstream variational bound accounts for surface-radius uncertainty automatically.

---

### 24.1.4 Lemma: Kokkotas-Ruoff Radial Comparison Identity {#24.1.4}

:::info[**Two-Sided Variational Bounds via a Positive Trial Displacement**]
:::

Assume the radial pulsation form of Kokkotas and Ruoff with the lowest eigenvalue given by the infimum of the Rayleigh quotient over the regular form core and its closure. For a positive interior trial $y=x^3 B(x^2)$ with polynomial $B>0$ on $[0,1]$ and $x=r/R$, the dimensionless fundamental eigenvalue lies between the infimum and supremum of the regular comparison quotient $\mathcal L$ derived below.

### 24.1.4.1 Proof: Kokkotas-Ruoff Radial Comparison Identity {#24.1.4.1}

:::tip[**Bounds on the Radial Spectrum via a Weighted Square**]
:::

**I. Radial operator and lapse**

Use $x$ derivatives in this proof. Let the metric factors be $e^{2\nu}$ and $e^{2\lambda}=1/f$, with $f=1-2R^2x^2b$. Hydrostatic conservation $P_x=-(\epsilon+P)\nu_x$ gives $\nu_x=-2u_x/(1+u)$ because $P_x=2c^4uu_x/K$ and $\epsilon+P=c^4u(1+u)/K$. At $x=1$, $u=0$ and $e^\nu=\sqrt{f(R)}$ where $f(R)$ denotes the surface value in radial coordinates. Integration gives $e^\nu=\sqrt{f(R)}/(1+u)^2$. By **Regular Center and Surface Enclosure** <Ref id="24.1.3" label="§24.1.3" />,

$$
\begin{aligned}
g=\nu_x/x&=R^2(b+4\pi u^2)/f,\\
h=\lambda_x/x&=R^2(2b+xb_x)/f=R^2(4\pi u-b)/f.
\end{aligned}
$$

The second equality uses $xb_x=4\pi u-3b$. For radial displacement $\xi$, write $z=x^2e^{-\nu}\xi$. With $Z=f e^{2\nu}$ the pulsation equation in dimensionless variables is

$$
\begin{aligned}
Lz&=-(\Pi z_x)_x-Qz=\lambda_{\mathrm{rad}} Wz,\qquad
\lambda_{\mathrm{rad}}=\omega^2 R_{\mathrm{phys}}^2/c^2,\\
W&=u(1+u)e^\nu/(x^2 f^{3/2}),\\
\Pi/W&=2uZ,\qquad Q/W=Z(x^2g^2+4g-8\pi R^2u^2/f).
\end{aligned}
$$

Indeed $\Gamma_1P/(\epsilon+P)=2(1+u)u^2/[u(1+u)]=2u$ by **Cold First-Law Adiabatic Index** <Ref id="24.1.2" label="§24.1.2" />. The metric ratio is $e^{\lambda+3\nu}/e^{3\lambda+\nu}=Z$. The pressure term scales as $G R_{\mathrm{phys}}^2P/c^4=G(K/G)R^2u^2/K=R^2u^2$. Two radial derivatives contribute $R_{\mathrm{phys}}^{-2}$, which gives the displayed frequency normalization.

**II. Boundary terms**

The regular core consists of smooth trial displacements with $z=O(x^3)$, $z_x=O(x^2)$ at zero and bounded $z$ and derivative at the surface. There $\Gamma_1P z_x\to0$ is the free-surface condition. At the center $\Pi,W=O(x^{-2})$, so $\Pi z z_x=O(x^3)$ and $\Pi(y_x/y)z^2=O(x^{-2}x^{-1}x^6)=O(x^3)$. At the surface $\Pi=2u^2(1+u)e^{3\nu}/(x^2\sqrt f)$ tends to zero and $y(1)>0$. Both boundary terms vanish there as well.

**III. Lower and upper comparison**

For $v=z/y$ expand $z_x=y_xv+yv_x$. The mixed term is $\Pi yy_x(v^2)_x$. Integrating it by parts replaces it inside the integral by $-(\Pi yy_x)_x v^2$. Since $(\Pi yy_x)_x=\Pi y_x^2+y(\Pi y_x)_x$, cancellation gives

$$
\int_0^1(\Pi z_x^2-Qz^2)\,dx
=\int_0^1\Pi y^2v_x^2\,dx+\int_0^1 W z^2\mathcal L\,dx,
\qquad \mathcal L=\frac{Ly}{Wy}.
$$

The first integral is nonnegative. Division by $\int Wz^2>0$ bounds each quotient below by $\inf\mathcal L$. The inequality persists under form closure by convergence of the energy and weighted norm. For $z=y$ the square vanishes, and this admissible quotient is at most $\sup\mathcal L$. Taking the infimum over trials puts the lowest eigenvalue between those two bounds.

**IV. Regular quotient**

The logarithmic derivative of $\Pi$ is
$2u_x/u+u_x/(1+u)+3\nu_x+\lambda_x-2/x$.
With $u_x=-(1+u)xg/2$,

$$
d=\frac{\Pi_x+2\Pi/x}{xW}
=2uZ\left[-\frac{1+u}{u}g-\frac g2+3g+h\right]
=Z[(3u-2)g+2uh].
$$

Put $t=x^2$ and use primes on $B$ for $t$ derivatives. Then $y_x=x^2(3B+2tB')$ and $y_{xx}=2x(3B+2tB')+2x^3(5B'+2tB'')$. Subtracting $2y_x/x$ leaves $x^3(10B'+4tB'')$. Grouping the two derivative terms of $Ly$ accordingly gives

$$
\mathcal L=
-\frac{2uZ(10B'+4tB'')+d(3B+2tB')}{B}
-Z\left(tg^2+4g-\frac{8\pi R^2u^2}{f}\right).
$$

Only positive denominators $B,f,1+u$ and the positive radius enter the endpoint limits.

Q.E.D.

### 24.1.4.2 Commentary: Fundamental Mode Comparison {#24.1.4.2}

:::info[**Lowest Frequency and the Sign of the Trial Energy**]
:::

Linear radial perturbations of a relativistic star reduce to a singular Sturm-Liouville eigenvalue problem whose weight $W$ and stiffness $\Pi$ both diverge as $x^{-2}$ at the center while $\Pi$ vanishes at the free surface. Factoring a trial displacement as $y = x^3 B(x^2)$ with strictly positive polynomial $B$ on $[0, 1]$ simultaneously enforces central regularity, satisfies the free-surface pressure condition $\Gamma_1 P y_x \to 0$, and eliminates every coordinate pole from the local comparison quotient $\mathcal{L} = L y / (W y)$ (**Kokkotas-Ruoff Radial Comparison Identity** <Ref id="24.1.4" label="§24.1.4" />).

Completing the weighted square in $v = z/y$ turns a single positive trial function into a two-sided spectral trap for the fundamental eigenvalue $\omega_0^2$. Because $\int_0^1 \Pi y^2 v_x^2\,\mathrm{d}x \ge 0$ for every admissible displacement $z$ in the form domain, $\inf \mathcal{L}$ bounds the entire radial spectrum from below; simultaneously, evaluating the Rayleigh quotient on $y$ itself yields a weighted average of $\mathcal{L}$ that cannot exceed $\sup \mathcal{L}$. Whenever a single positive trial keeps $\mathcal{L}$ strictly positive or strictly negative across $[0, 1]$, the sign of $\omega_0^2$ is settled without computing exact eigenfunctions or invoking turning-point theorems.

---

### 24.1.5 Lemma: Outward-Rounded Binary64 Sign Certification {#24.1.5}

:::info[**Whole-Cell Frequency Enclosures via Directed Rounding**]
:::

Assume correctly rounded binary64 basic operations with gradual underflow, adjacent floating-point neighbors and nearest conversion of decimal literals. For the two central densities of **Radial Stability Bounds at Two Central Densities** <Ref id="24.1.1" label="§24.1.1" />, the respective polynomial trials in the calculation below satisfy $B>0$ on $[0,1]$ and the regular quotient $\mathcal L$ is enclosed throughout the interior in $[0.02955,0.03402]$ and $[-0.03132,-0.02586]$ at radial step $1/16384$.

### 24.1.5.1 Proof: Outward-Rounded Binary64 Sign Certification {#24.1.5.1}

:::tip[**Certified Signs via Interval Propagation and Polynomial Recursion**]
:::

**I. Inputs and operations**

The central factors $2,2.5,10^{15},168000,29979245800$ are exactly representable, and the code forms their products and quotient inside intervals. The adjacent binary64 values printed as $3.141592653589793$ and $3.1415926535897936$ enclose $\pi$. For example, the alternating partial sums $S_n(z)=\sum_{j=0}^n(-1)^jz^{2j+1}/(2j+1)$ give

$$
16 S_{13}(1/5)-4S_4(1/239)<\pi<
16 S_{12}(1/5)-4S_5(1/239)
$$

by the arctangent identity $\pi=16\arctan(1/5)-4\arctan(1/239)$. Indeed for $\theta=\arctan(1/5)$, $\tan(2\theta)=10/24=5/12$ and $\tan(4\theta)=120/119$. Subtracting $\arctan(1/239)$ gives tangent $(120\cdot239-119)/(119\cdot239+120)=1$ in the first quadrant, hence the difference is $\pi/4$. The program compares the alternating bounds with the binary endpoints using rational arithmetic. The trial coefficients denote the binary numbers loaded by the program, so their initial intervals are singletons.

For addition, endpoint sums bound every possible sum. For multiplication, fixing one factor makes the result linear in the other, so extrema over the rectangle occur at its four corners. Reciprocation reverses endpoints on a positive interval. Moving each rounded lower extremum one representable number down and each upper extremum one up contains the exact result. Negation simply exchanges and negates the endpoints. Applying this argument at each arithmetic node preserves inclusion.

**II. Radial coverage**

For $n=8192,16384$ the mesh points $i/n$ up to 2 are exact dyadics. Starting at $u_c$ and $4\pi u_c/3$, the code checks strict inclusion on every cell by **Regular Center and Surface Enclosure** <Ref id="24.1.3" label="§24.1.3" />. The trial enlargement by five steps below and one above is tested each time. The tightening uses the actual derivative box. A denominator interval touching zero aborts the calculation. The integration ends only after an endpoint upper bound becomes negative. If $R\in[R_l,R_h]$, every stored cell ending at or beyond $R_l$ is included in the hull for $1-2R^2 b(R)$. This covers the first zero even if its bracket spans several cells.

**III. Polynomial and derivative enclosure**

For a partially accumulated polynomial $U$, adjoining the next coefficient $c$ replaces $U$ by $tU+c$. Its derivatives are $tU'+U$ and $tU''+2U'$. The zero polynomial and both derivatives start at zero. If the three old intervals enclose those functions, the simultaneous update encloses the next three by the arithmetic rule above. Iterating through all seven coefficients thus encloses $B,B',B''$ on the entire squared-radius interval of each cell. The positivity assertion precedes division by $B$.

**IV. Extremal endpoints**

For each cell the regular expression in **Kokkotas-Ruoff Radial Comparison Identity** <Ref id="24.1.4" label="§24.1.4" /> is evaluated with the full surface bracket. Taking the minimum of the lower endpoints and maximum of the upper endpoints encloses their union. On the fine mesh the calculation below checks the unprinted endpoints against inward neighbors of the claimed decimal bounds. Thus the rounded output rows are only a display of the checks. The coarser run independently gives $[0.02731,0.03627]$ and $[-0.03407,-0.02312]$.

Q.E.D.

### 24.1.5.2 Calculation: Radial Comparison Enclosures {#24.1.5.2}

:::note[**Radial Sign Verification via Dyadic Meshes and Interval Arithmetic**]
:::

Verification of **Outward-Rounded Binary64 Sign Certification** <Ref id="24.1.5.1" label="§24.1.5.1" /> is based on the following protocols:

1.  **Initialization:** Python uses binary64 intervals for the central densities and fixed polynomial coefficients in ascending powers of $t=x^2$ over the surface enclosure of **Regular Center and Surface Enclosure** <Ref id="24.1.3" label="§24.1.3" />.
2.  **Execution:** Each mesh advances the dimensionless radius through the pressure zero, then evaluates the two-sided quotient on every stored cell using the enclosed radius.
3.  **Metric:** Each row must pass the strict positivity, surface and interval endpoint tests. The density column is in $10^{15}\,\mathrm{g/cm^3}$ and both radial endpoints are in units of $\ell$.

```python
# §24.1.5.2  -  Radial Comparison Enclosures
from fractions import Fraction
from math import nextafter, inf

class I:
    def __init__(self,a,b=None):
        self.l,self.h = float(a),float(a if b is None else b)
        assert -inf < self.l <= self.h < inf
    def __add__(self,y):
        y=iv(y)
        return I(nextafter(self.l+y.l,-inf),nextafter(self.h+y.h,inf))
    __radd__=__add__
    def __neg__(self):
        return I(-self.h,-self.l)
    def __sub__(self,y):
        return self+(-iv(y))
    def __rsub__(self,y):
        return iv(y)+(-self)
    def __mul__(self,y):
        y=iv(y)
        a,b,c,d=self.l*y.l,self.h*y.l,self.l*y.h,self.h*y.h
        return I(nextafter(min(a,b,c,d),-inf),nextafter(max(a,b,c,d),inf))
    __rmul__=__mul__
    def __truediv__(self,y):
        y=iv(y)
        assert y.l>0
        return self*I(nextafter(1./y.h,-inf),nextafter(1./y.l,inf))
    def __repr__(self):
        return f'[{self.l},{self.h}]'

def iv(y):
    return y if isinstance(y,I) else I(y)

def partial(n, q):
    return sum(Fraction((-1)**j, (2*j+1)*q**(2*j+1)) for j in range(n+1))


pi_box = I(3.141592653589793, 3.1415926535897936)
assert pi_box.l < 16*partial(13, 5) - 4*partial(4, 239)
assert pi_box.h > 16*partial(12, 5) - 4*partial(5, 239)
P = 4*pi_box
C=I(29979245800)
# Trial polynomials in squared fractional radius, in ascending power order.
trials = {2:[1,-.68114047,.43044641,-.21549356,.13364838,-.07228183,.01777889],
          2.5:[1,-.87708550,.68077416,-.45501152,.30166177,-.15118162,.03532515]}

def slope(r,u,b):
    return -(1+u)*r*(b+P*u*u)/(2*(1-2*r*r*b))

def integrate(y,n):
    u=I(y)*10**15*168000/(C*C)
    b=P*u/3
    rows=[]
    step=1./n
    assert n & (n-1)==0
    lo=0
    for i in range(2*n):
        a=i*step
        end=a+step
        r=I(a,end)
        # Bootstrap u by a strict inward enclosure. b is the weighted mean.
        U=I(u.l-5*step,u.h+step)
        B=I(min(b.l,(P*U/3).l),max(b.h,(P*U/3).h))
        s=slope(r,U,B)
        assert U.l < (u+I(0,step)*s).l and (u+I(0,step)*s).h < U.h
        U=u+I(0,step)*s
        B=I(min(b.l,(P*U/3).l),max(b.h,(P*U/3).h))
        if i:
            w=1-I(a)*a*a/(I(end)*end*end)
            B=b+I(0,w.h)*(P*U/3-b)
        s=slope(r,U,B)
        rows.append((r,U,B))
        # Integrate m'=4 pi r^2 u with u(a+t) enclosed by u(a)+t*s.
        A=I(a)
        m=A*A*A*b+P*step*((A*A+A*step+I(step)*step/3)*u+
                         step*(A*A/2+2*A*step/3+I(step)*step/4)*s)
        if i:
            # Taylor remainder bounded throughout the cell away from the origin.
            db=(P*U-3*B)/r
            f=1-2*r*r*B
            df=-4*r*B-2*r*r*db
            H=B+P*U*U
            ds=-((1+U+r*s)*H+(1+U)*r*(db+2*P*U*s))/(2*f)-s*df/f
            u=u+step*(slope(A,u,b)+step*ds/2)
        else:
            u=u+step*s
        b=m/(I(end)*end*end)
        assert s.h<0 or (i==0 and U.l>0 and B.l>0)
        if u.l>0:
            lo=end
        if u.h<0:
            return rows,I(lo,end)
    raise AssertionError("no surface")

def ratio(row,R,surface_f,coef):
    r,u,b=row
    t=(r/R)*(r/R)
    B=D=E=I(0)
    # Horner update for B and its first two derivatives.
    for c in reversed(coef):
        E,D,B=E*t+2*D,D*t+B,B*t+c
    assert B.l>0
    f=1-2*r*r*b
    z=f*surface_f/((1+u)*(1+u)*(1+u)*(1+u))
    G=R*R*(b+P*u*u)/f
    H=R*R*(P*u-b)/f
    d=z*((3*u-2)*G+2*u*H)
    return -(2*u*z*(10*D+4*t*E)+d*(3*B+2*t*D))/B-z*(t*G*G+4*G-2*P*R*R*u*u/f)

def check(y,n):
    rows,R=integrate(y,n)
    # Include every interval that could contain the zero-pressure surface.
    fs=[1-2*R*R*b for r,u,b in rows if r.h>=R.l]
    f=I(min(x.l for x in fs),max(x.h for x in fs))
    assert f.l>0
    vals=[ratio(row,R,f,trials[y]) for row in rows]
    low,high=min(v.l for v in vals),max(v.h for v in vals)
    print(f"{y:3.1f} {n:5} {R.l:.14f} {R.h:.14f} {low: .10f} {high: .10f}")
    return low,high

if __name__=="__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    bounds = {
        (8192, 2): (.02731, .03627), (8192, 2.5): (-.03407, -.02312),
        (16384, 2): (.02955, .03402), (16384, 2.5): (-.03132, -.02586),
    }
    print("§24.1.5.2 Radial Comparison Enclosures")
    print("rho     n R_left           R_right          ratio_min     ratio_max")
    for (n, y), (lower, upper) in bounds.items():
        low, high = check(y, n)
        assert nextafter(lower, inf) < low <= high < nextafter(upper, -inf)
    print("status: pass")
```

**Simulation Results:**
```text
§24.1.5.2 Radial Comparison Enclosures
rho     n R_left           R_right          ratio_min     ratio_max
2.0  8192 0.77722167968750 0.77734375000000  0.0273165679  0.0362656648
2.5  8192 0.73168945312500 0.73181152343750 -0.0340649070 -0.0231237924
2.0 16384 0.77722167968750 0.77728271484375  0.0295543609  0.0340154537
2.5 16384 0.73175048828125 0.73181152343750 -0.0313189736 -0.0258610997
status: pass
```

### 24.1.5.3 Commentary: Stability at Two Densities {#24.1.5.3}

:::info[**Separation of the Two Radial Signs**]
:::

Turning the variational comparison identity into a rigorous computer-assisted certificate requires controlling every source of floating-point error across the entire stellar radius. Using exact dyadic step sizes ($h = 1/8192$ and $h = 1/16384$), rational Machin-series verification for the binary64 enclosure of $\pi$, simultaneous Horner evaluation for $(B, B', B'')$, and outward-rounded arithmetic at every elementary operation guarantees that the computed interval bounds contain the exact real quotient $\mathcal{L}(x)$ at every point of $[0, 1]$ (**Outward-Rounded Binary64 Sign Certification** <Ref id="24.1.5" label="§24.1.5" />).

Refining the dyadic mesh from $n = 8192$ to $n = 16384$ tightens both enclosures cleanly without shifting either sign: at $\rho_c = 2.0 \times 10^{15}\,\mathrm{g/cm}^3$ the dimensionless fundamental eigenvalue stays strictly positive inside $[0.02955, 0.03402]$, whereas at $\rho_c = 2.5 \times 10^{15}\,\mathrm{g/cm}^3$ it stays strictly negative inside $[-0.03132, -0.02586]$. Because the polynomial coefficients enter strictly as fixed binary trial functions, no accuracy proof for the heuristic Ritz fit that suggested them is needed; the interval evaluation alone certifies linear stability on the lower branch and exponential radial growth on the upper branch.

---

### 24.1.6 Proof: Radial Stability Bounds at Two Central Densities {#24.1.6}

:::tip[**Radial Mode Classification via the Variational Infimum**]
:::

**I. Admissibility**

The conserved-density first law fixes $\Gamma_1P=2(1+u)P$ by **Cold First-Law Adiabatic Index** <Ref id="24.1.2" label="§24.1.2" />. The first surface radii are positive and $f$ stays positive up to them by **Regular Center and Surface Enclosure** <Ref id="24.1.3" label="§24.1.3" /> and the cell checks in **Outward-Rounded Binary64 Sign Certification** <Ref id="24.1.5" label="§24.1.5" />. Each polynomial gives $y=x^3 B(x^2)$ with bounded derivative and $B(0)=1$, so $y/x^3\to1$ and $\Gamma_1P y_x\to0$ at the surface.

**II. The lower-density star**

For the first trial, **Kokkotas-Ruoff Radial Comparison Identity** <Ref id="24.1.4" label="§24.1.4" /> and the certified extrema give

$$
0.02955\le\inf\mathcal L\le\omega_0^2 R_{\mathrm{phys}}^2/c^2
\le\sup\mathcal L\le0.03402 .
$$

Since $R_{\mathrm{phys}}^2/c^2>0$, the lowest squared frequency is positive. All radial eigenvalues are at least this large, so every radial mode has real nonzero frequency.

**III. The higher-density star**

For the second trial the corresponding chain is
$-0.03132\le\inf\mathcal L\le\omega_0^2 R_{\mathrm{phys}}^2/c^2\le\sup\mathcal L\le-0.02586$.
Writing $\omega_0^2=-\sigma^2$ with $\sigma>0$, the amplitude equation $\ddot A-\sigma^2 A=0$ admits $A=e^{\sigma t}$ since $\ddot A=\sigma^2 e^{\sigma t}$. This establishes linear radial instability. If the lowest eigenvalue varies continuously along the intervening family, the intermediate value theorem supplies a neutral mode somewhere between these densities. The sign tests alone do not locate that mode or fix the nonlinear outcome.

Q.E.D.

### 24.1.6.1 Example: Fermi Pressure and Quadratic Stiffness {#24.1.6.1}

:::tip[**Pressure Comparison via Spin Counting and Fixed-Number Work**]
:::

**I. Two spin states**

Consider the pressure response at fixed particle number (**Cold First-Law Adiabatic Index** <Ref id="24.1.2" label="§24.1.2" />). For a uniform zero-temperature gas in the continuum approximation with two spin states and $E(p)=pc$, the occupied momentum ball gives

$$
n=\frac{2(4\pi)}{(2\pi\hbar)^3}\int_0^{p_F}p^2\,dp
=\frac{p_F^3}{3\pi^2\hbar^3},\qquad
\epsilon_F=\frac{c}{\pi^2\hbar^3}\int_0^{p_F}p^3\,dp
=\frac{cp_F^4}{4\pi^2\hbar^3}.
$$

**II. Compression at fixed particle number**

The count gives $p_F=\hbar(3\pi^2 n)^{1/3}$. Inserting its fourth power yields $\epsilon_F=C n^{4/3}$ with $C=3\hbar c(3\pi^2)^{1/3}/4$. For fixed $N_b$, $E_F=V C(N_b/V)^{4/3}=C N_b^{4/3}V^{-1/3}$. Thus
$P_F=-\partial_V E_F=C N_b^{4/3}V^{-4/3}/3=\epsilon_F/3$.

**III. Pressure and slope**

The quadratic law has $P/\epsilon=u$ and $dP/d\epsilon=2u$. At $u=1/3$ its pressure ratio agrees with the gas while its derivative is $2/3$, twice the gas derivative $1/3$. For example, doubling the particle number density multiplies the gas energy density and its pressure by $2^{4/3}$. The logarithmic index remains $4/3$. In the quadratic star at the equal-pressure-ratio point, the index instead equals $2(1+1/3)=8/3$. A pressure match at one density therefore cannot supply the adiabatic derivative used by the radial operator. The gas comparison leaves $K$ undetermined. The stellar calculation uses the supplied quadratic law through the entire interior of **Radial Stability Bounds at Two Central Densities** <Ref id="24.1.1" label="§24.1.1" />.

### 24.1.6.2 Calculation: Quadratic Stellar Mass Benchmark {#24.1.6.2}

:::note[**Numerical Mass Optimization via the First Pressure Zero**]
:::

Verification of **Radial Stability Bounds at Two Central Densities** <Ref id="24.1.6" label="§24.1.6" /> is based on the following protocols:

1.  **Initialization:** The independent equilibrium calculation uses $G=6.67430\times10^{-8}$ in cgs and $M_\odot=1.98847\times10^{33}\,\mathrm g$ over the surface model of **Regular Center and Surface Enclosure** <Ref id="24.1.3" label="§24.1.3" />. For each relative tolerance $\tau$, set $r_0=0.01\sqrt\tau$ and approximate the central ball mass by $4\pi u_c r_0^3/3$.
2.  **Execution:** SciPy integrates to the first zero of u and minimizes the negative mass on $\rho_c/10^{15}\in[1.4,2.65]$ in cgs. The surface conversions are $M/M_\odot=m(R)\ell c^2/(G M_\odot)$ and $R_{\rm km}=R\ell/10^5$.
3.  **Metric:** The four reported coordinates must change by less than $10^{-6}$ between runs. The mass must exceed the coarse sample at $10^{15.30}\,\mathrm{g/cm^3}$ and both neighbors displaced by $10^{13}\,\mathrm{g/cm^3}$. This numerical benchmark tests a local mass maximum separately from the radial signs.

```python
# §24.1.6.2  -  Quadratic Stellar Mass Benchmark
from math import pi, sqrt
from scipy.integrate import solve_ivp
from scipy.optimize import minimize_scalar

G, c, K, MS = 6.67430e-8, 29979245800, 168000, 1.98847e33
unit = sqrt(K / G)


def star(y, tol):
    """Return stellar mass, radius and central sound speed in solar, km and c units."""
    uc = y * 1e15 * K / c**2

    def rhs(r, state):
        u, m = state
        assert r > 2*m
        du = -(1+u)*(m+4*pi*r**3*u**2) / (2*r*(r-2*m))
        return du, 4*pi*r*r*u

    def surface(r, state):
        return state[0]

    surface.terminal = True
    r0 = .01 * sqrt(tol)
    sol = solve_ivp(rhs, (r0, 3), [uc, 4*pi*r0**3*uc/3], events=surface,
                    method="DOP853", rtol=tol, atol=tol*1e-3)
    assert sol.status == 1
    return sol.y[1, -1]*unit*c**2/G/MS, sol.t[-1]*unit/1e5, sqrt(2*uc)


print("§24.1.6.2 Quadratic Stellar Mass Benchmark")
print("rtol  rho_c/1e15    M/M_sun      R/km    sound/c")
peaks = []
for tol in (1e-9, 1e-12):
    opt = minimize_scalar(lambda y: -star(y, tol)[0], bounds=(1.4, 2.65),
                          method="bounded", options={"xatol": 1e-8})
    assert opt.success
    row = (opt.x, *star(opt.x, tol))
    assert row[3] < 1 and row[1] > star(10**.3, tol)[0]
    for delta in (-.01, .01):
        assert row[1] > star(opt.x + delta, tol)[0]
    peaks.append(row)
    print(f"{tol:.0e} {row[0]:.8f} {row[1]:.8f} {row[2]:.7f} {row[3]:.7f}")
assert max(abs(x-y) for x, y in zip(*peaks)) < 1e-6
print("status: pass")
```

**Simulation Results:**
```text
§24.1.6.2 Quadratic Stellar Mass Benchmark
rtol  rho_c/1e15    M/M_sun      R/km    sound/c
1e-09 2.24971691 2.14366595 11.9469202 0.9170919
1e-12 2.24971690 2.14366595 11.9469202 0.9170919
status: pass
```

---

### 24.1.Z Implications and Synthesis {#24.1.Z}

:::note[**Degenerate Matter and Certified Radial Stability Synthesis**]
:::

Outward-rounded interval integration of the weighted-density Tolman-Oppenheimer-Volkoff equations and the Kokkotas-Ruoff radial comparison quotient establishes a rigorous stability transition for the quadratic relativistic stellar family (**Radial Stability Bounds at Two Central Densities** <Ref id="24.1.1" label="§24.1.1" />). Anchoring adiabatic stiffness to conserved baryon number fixes $\Gamma_1 = 2(1 + a\rho)$ and subluminal sound speed $c_s^2/c^2 = 2a\rho$ (**Cold First-Law Adiabatic Index** <Ref id="24.1.2" label="§24.1.2" />), while the pole-free interior density $b = m/r^3$ encloses the regular profile and brackets the unique first pressure zero $R$ across exact dyadic meshes. Combining the completed-square comparison identity with outward-rounded binary64 arithmetic (**Outward-Rounded Binary64 Sign Certification** <Ref id="24.1.5" label="§24.1.5" />) certifies strictly stable radial oscillations at $\rho_c = 2.0 \times 10^{15}\,\mathrm{g/cm}^3$ ($0.02955 \le \omega_0^2 R_{\mathrm{phys}}^2/c^2 \le 0.03402$) and strictly unstable exponential collapse at $\rho_c = 2.5 \times 10^{15}\,\mathrm{g/cm}^3$ ($-0.03132 \le \omega_0^2 R_{\mathrm{phys}}^2/c^2 \le -0.02586$).

Separating these certified sign enclosures from both the ultrarelativistic Fermi-gas contrast and the numerical mass optimization clarifies the exact reach of the hydrostatic model. Matching pressure at a single density ($u = 1/3$) leaves the adiabatic index of the quadratic fluid ($8/3$) twice that of an ideal ultrarelativistic gas ($4/3$) and leaves the stiffness constant $K$ externally specified. Likewise, the separate numerical mass benchmark locates a local maximum of $2.143666\,M_\odot$ at $11.94692\,\mathrm{km}$ ($\rho_c = 2.24972 \times 10^{15}\,\mathrm{g/cm}^3$, $c_s/c = 0.91709$) between the two certified densities without requiring an unproved global turning-point theorem to establish the change of radial sign.

Certifying that sufficiently compressed relativistic stars lose radial stability immediately raises the dynamical question of collapse itself. Once hydrostatic equilibrium fails and infalling matter drives local densities far beyond nuclear scale, what microscopic obstructions defeat naive density caps and causal barotropes, and how does a squared-reciprocal running gravitational coupling arrest collapse into a closed-form relativistic bounce? We address core arrest and discrete curvature bounds in the following section.

---

## 24.2 Relativistic Core Arrest and Discrete Curvature {#24.2}

Certifying linear radial instability above the relativistic stellar mass threshold forces the central question of gravitational collapse: once hydrostatic equilibrium fails, what halts an infalling core before density and spacetime curvature diverge? In classical General Relativity, collapsing pressureless dust contracts monotonically to zero areal radius in finite proper time, terminating in a curvature singularity where the smooth metric breaks down. Resolving core arrest within Quantum Braid Dynamics requires separating what the discrete substrate already bounds from what continuum gravitational dynamics must supply.

Three tempting shortcuts fail under direct mathematical scrutiny. Imposing a hard density cap on the parallel evolution operator fails because simultaneous zero-stress rewrites can jump past the ceiling in a single tick; invoking an infinite positive-pressure wall at finite baryon density is forbidden for any causal cold barotrope ($0 \le \mathrm{d}P/\mathrm{d}\epsilon \le 1$); and bounding discrete graph curvature alone neither proves triangle-count monotonicity nor converts automatically into continuum singularity avoidance. Even inside a running-coupling modification of gravity, a naive reciprocal suppression $G \propto (1 + y)^{-1}$ leaves the effective energy density logarithmically unbounded at high compression.

We clear all three obstructions explicitly and derive a closed-form non-singular bounce. After proving the **5**-vertex simultaneous-batch overshoot, the quadratic causal enthalpy ceiling, and the two-sided Chapter 11 Ollivier-Ricci curvature bounds alongside a **5**-vertex non-monotonicity witness, we adopt the squared-reciprocal running gravitational coupling $G = G_N(1 + y)^{-2}$ as an explicit continuum dynamical extension. Contracted Bianchi closure fixes the induced vacuum response uniquely, keeping effective energy density strictly below $\epsilon_*$ while flipping the active gravitational density $\epsilon + 3P$ negative above $y = 1/2$, so every closed dust ball released from rest beyond $x_0 > \sqrt[3]{2}$ ($0 < k < 1$) contracts to the exact inner turning radius $x_{\min} = (1 + \sqrt{1 + 4x_0^3})/(2x_0^2)$ in finite proper time and smoothly re-expands.

---

### 24.2.1 Theorem: Relativistic Core Bounce {#24.2.1}

:::info[**Closed-Form Relativistic Core Bounce via Squared-Reciprocal Running Coupling**]
:::

Let a homogeneous FLRW ball in units $c=1$ have comoving boundary $\chi_b>0$, areal radius $R=a(t)\chi_b$ at proper time $t$, spatial curvature parameter $K_{\rm sp}$ and separately conserved comoving dust $\epsilon_d=\epsilon_*y$ with $\epsilon_*>0$ and $u^\mu u_\mu=-1$. Assume $G_N>0$ and a differentiable vacuum law compatible with the contracted Bianchi identity for all homogeneous dust histories in the field equation

$$
\begin{aligned}
\mathcal G_{\mu\nu}+\Lambda(y)g_{\mu\nu}
&=8\pi G_N(1+y)^{-2}\epsilon_d u_\mu u_\nu,\qquad \Lambda(0)=0,
\end{aligned}
$$

with mass parameter, scales and dimensionless variables defined by

$$
\begin{aligned}
M&=\frac{4\pi}{3}\epsilon_d R^3>0,&
A&=\frac{8\pi G_N\epsilon_*}{3},&
R_c^3&=\frac{2G_NM}{A},\\
x&=R/R_c,& \lambda&=A R_c^2,&
B(x)&=\frac{x^2}{1+x^3}.
\end{aligned}
$$

Then for release at rest at $x_0>\sqrt[3]{2}$ with $0<k=K_{\rm sp}\chi_b^2=\lambda B(x_0)<1$, the boundary contracts to a unique inner turning radius in finite proper time and re-expands, with $\epsilon<\epsilon_*$ throughout and turning data given by

$$
R_{\min}=R_c x_{\min},\qquad
x_{\min}=\frac{1+\sqrt{1+4x_0^3}}{2x_0^2},\qquad
\ddot R=\frac{\lambda}{2R_c}B'(x_{\min})>0.
$$

### 24.2.1.1 Commentary: Argument Outline {#24.2.1.1}

:::tip[**Structure of the Core Bounce Argument via Bianchi Conservation and Radial Motion**]
:::

The proof proceeds by construction. The first three lemmas delimit the microscopic and fluid claims independently. They test a density ceiling, a pressure pole and a proposed curvature ordering. The dynamical premises of **Relativistic Core Bounce** <Ref id="24.2.1" label="§24.2.1" /> enter in the last two lemmas. Conservation fixes the effective stress for the stipulated coupling. The two FLRW equations then determine both the allowed radii and the direction of motion at rest.

```text
• 24.2.1 Theorem Relativistic Core Bounce  [by construction]
│
├── 24.2.2 Lemma: Simultaneous-Batch Density Overshoot
│   ├── 24.2.2.1 Proof: Simultaneous-Batch Density Overshoot
│   └── 24.2.2.2 Commentary: Admission and Overshoot
│
├── 24.2.3 Lemma: Causal Cold-Barotrope Pressure Ceiling
│   ├── 24.2.3.1 Proof: Causal Cold-Barotrope Pressure Ceiling
│   └── 24.2.3.2 Commentary: Finite Pressure Support
│
├── 24.2.4 Lemma: Ollivier–Ricci Bounds and Non-Monotonicity
│   ├── 24.2.4.1 Proof: Ollivier–Ricci Bounds and Non-Monotonicity
│   └── 24.2.4.2 Commentary: Discrete Curvature and Density
│
├── 24.2.5 Lemma: Bianchi Closure for Running Coupling
│   ├── 24.2.5.1 Proof: Bianchi Closure for Running Coupling
│   └── 24.2.5.2 Commentary: Coupling and Vacuum Response
│
├── 24.2.6 Lemma: Closed-Form Homogeneous Turnaround
│   ├── 24.2.6.1 Proof: Closed-Form Homogeneous Turnaround
│   └── 24.2.6.2 Commentary: Turning Points and Initial Data
│
└── 24.2.7 Proof: Relativistic Core Bounce
    └── 24.2.7.1 Example: Release at Six Core Volumes
```

---

### 24.2.2 Lemma: Simultaneous-Batch Density Overshoot {#24.2.2}

:::info[**Failure of a Snapshot Density Ceiling via Parallel Triangle Closure**]
:::

Let the tick follow the **Evolution Operator** <Ref id="4.6.1" label="§4.6.1" />. There is a connected admissible five-vertex input with directed triangle density $\rho_3=|\mathcal C_3|/|V|=0$ whose next density is $4/5$ with probability one, so $\rho_3\le\sqrt{2\pi}/6$ fails to be invariant even with an additional gate that admits every proposal at zero input density.

### 24.2.2.1 Proof: Simultaneous-Batch Density Overshoot {#24.2.2.1}

:::tip[**Exact Tick Enumeration via Unique Paths and Frozen Deletion Sites**]
:::

**I. Addition sites**

On vertices $0,1,2,3,4$ the height-one edges are $0\to2$, $1\to2$, $2\to3$ and $2\to4$. Every vertex touches $2$. The first two vertices have no incoming edges and the last two have no outgoing edges. Only $2$ can be a middle vertex. Its incoming and outgoing sets give the following complete product.

$$
\begin{array}{c|c|c}
\text{start}&\text{two-edge paths}&\text{return edges}\\ \hline
0&(0,2,3),\ (0,2,4)&3\to0,\ 4\to0\\
1&(1,2,3),\ (1,2,4)&3\to1,\ 4\to1
\end{array}
$$

No start is adjacent to an end. Each path therefore has distinct vertices, a unique middle, no direct bypass and a vacant return edge.

**II. Causal admissibility**

The input has no strictly increasing pair of heights. Each return source has one incoming edge of height one, so its new height is $1+1=2$. For any subset of returns, a strictly increasing path of length at least two must have heights $(1,2)$ since those are the only heights. Its second edge starts at $3$ or $4$, hence its first edge starts at $2$. All mediated arrows therefore point from $2$ into $\{0,1\}$. Neither target starts a mediated arrow, excluding a mediated cycle even for the full batch.

**III. Selection and census**

Every old arrow advances one layer in $\{0,1\},\{2\},\{3,4\}$. No old triangle exists, so the deletion list is empty and each proposal has stress $0+0+0=0$. Its probability is $\exp(-\mu\cdot0)=1$. The joint probability is $1^4=1$. All returns go from the last layer to the first, so none has its reverse in the batch. In the new graph every step advances one layer modulo three. A triangle has exactly one return, and for each return the other two edges are forced by the unique middle $2$. Counting once per return removes cyclic rotations. Consequently

$$
\rho_3'=\frac{2\cdot2}{5}=\frac45,\qquad
\frac{\sqrt{2\pi}}6<\frac{\sqrt8}6<\frac36=\frac12<\frac45
$$

since $\pi<4$ and $8<9$. An input gate open at zero leaves all four selections unchanged. The **Bulk Saturation Limit** <Ref id="16.2.1" label="§16.2.1" /> concerns admission at saturation. Here the entire batch is selected before the threshold is reached in **Relativistic Core Bounce** <Ref id="24.2.1" label="§24.2.1" />.

Q.E.D.

### 24.2.2.2 Commentary: Admission and Overshoot {#24.2.2.2}

:::info[**Snapshot Admission and the Density after a Tick**]
:::

Distinguishing local admission rules from global post-tick invariants exposes a fundamental limitation of synchronous parallel graph updates (**Simultaneous-Batch Density Overshoot** <Ref id="24.2.2" label="§24.2.2" />). On the **5**-vertex bipartite star, every eligible return edge closes a disjoint directed **2**-path across the central hub with zero pre-existing cycle stress, so each proposal executes with probability **1** and passes acyclic effective causality as a complete batch. Even an auxiliary admission gate that shuts off strictly above a target threshold remains wide open at $\rho_3 = 0$, allowing the synchronous step to leap straight to $\rho_3' = 4/5 > \sqrt{2\pi}/6$.

Consequently, discrete saturation ceilings such as the **Bulk Saturation Limit** <Ref id="16.2.1" label="§16.2.1" /> regulate whether further cycles are admitted *after* saturation is reached rather than preventing simultaneous multi-site jumps from overshooting a density threshold in one step. Preventing singular collapse in continuum gravity therefore cannot rely on borrowing a heuristic snapshot cap from the fixed-carrier discrete scheduler; it requires an explicit dynamical arrest law compatible with relativistic conservation.

---

### 24.2.3 Lemma: Causal Cold-Barotrope Pressure Ceiling {#24.2.3}

:::info[**Finite Enthalpy and Pressure via Causal Compression**]
:::

Let a differentiable cold barotrope have finite initial energy density $\epsilon_0$ and pressure $P_0$ at conserved particle density $n_0>0$ and satisfy the following hypotheses on $n_0\le n<n_c<\infty$, namely $w=\epsilon+P>0$, $d\epsilon/dn=w/n$ and $0\le dP/d\epsilon\le1$. Then for $w_0=\epsilon_0+P_0$ the pressure satisfies

$$
w(n)\le w_0(n/n_0)^2,\qquad
0\le P(n)-P_0\le\epsilon(n)-\epsilon_0
\le\frac{w_0}{2}\left[(n/n_0)^2-1\right].
$$

### 24.2.3.1 Proof: Causal Cold-Barotrope Pressure Ceiling {#24.2.3.1}

:::tip[**Enthalpy Growth via the Cold First Law and Causal Sound Speed**]
:::

**I. Differential comparison**

Write $s=dP/d\epsilon$. The chain rule gives $P'=s\epsilon'=sw/n$ and $w'=(1+s)w/n$, where primes here denote $n$ derivatives. The rescaled derivative is

$$
\frac{\mathrm{d}}{\mathrm{d}n}\frac{w}{n^2}
=\frac{(1+s)w}{n^3}-\frac{2w}{n^3}
=\frac{(s-1)w}{n^3}\le0.
$$

Hence $w(n)/n^2\le w_0/n_0^2$. Multiplication by $n^2>0$ proves the first estimate.

**II. Pressure increment**

From $0\le s\le1$ and $w>0$,

$$
0\le P'=s\frac wn\le\frac wn=\epsilon'
\le\frac{w_0 n}{n_0^2}.
$$

**III. Finite endpoint**

The functions $P$, $\epsilon-P$ and $w_0 n^2/(2n_0^2)-\epsilon$ have nonnegative derivatives. Comparing each with its value at $n_0$ gives successively $P-P_0\ge0$, $\epsilon-\epsilon_0\ge P-P_0$ and

$$
\epsilon-\epsilon_0\le\frac{w_0 n^2}{2n_0^2}-\frac{w_0 n_0^2}{2n_0^2}
=\frac{w_0}{2}\left[(n/n_0)^2-1\right]
\le\frac{w_0}{2}\left[(n_c/n_0)^2-1\right]<\infty.
$$

The monotone pressure has a finite one-sided limit. This excludes a pressure pole at $n_c$ while allowing finite pressure support below the stability ceiling (**Radial Stability Bounds at Two Central Densities** <Ref id="24.1.1" label="§24.1.1" />) inside **Relativistic Core Bounce** <Ref id="24.2.1" label="§24.2.1" />.

Q.E.D.

### 24.2.3.2 Commentary: Finite Pressure Support {#24.2.3.2}

:::info[**Scope of the Causal Compression Bound**]
:::

Relativistic causality tightly constrains how rapidly isotropic material pressure can stiffen under compression (**Causal Cold-Barotrope Pressure Ceiling** <Ref id="24.2.3" label="§24.2.3" />). Requiring the acoustic speed to remain subluminal ($0 \le \mathrm{d}P/\mathrm{d}\epsilon \le 1$) alongside the cold first law forces the enthalpy per squared baryon density $w/n^2$ to be non-increasing, capping both energy density and pressure at finite quadratic multiples of $(n/n_0)^2$ across any finite compression ratio $n < n_c$.

This ceiling closes off the common heuristic of arresting gravitational collapse by inserting an infinite positive-pressure wall at a finite packing density $n_c$. While finite causal pressure can certainly support stable stars below the stellar mass limit (**Radial Stability Bounds at Two Central Densities** <Ref id="24.1.1" label="§24.1.1" />), positive pressure also gravitates in General Relativity through $\epsilon + 3P > 0$. Reversing runaway relativistic collapse therefore demands an effective stress that violates the strong energy condition ($\epsilon + 3P < 0$) rather than an ever-stiffer causal barotrope.

---

### 24.2.4 Lemma: Ollivier-Ricci Bounds and Non-Monotonicity {#24.2.4}

:::info[**Discrete Curvature Bounds and Triangle Ordering via Transport**]
:::

Let the graph carry the **Lazy Causal Measure** <Ref id="11.2.1" label="§11.2.1" /> with equal thirds and its causal Ollivier-Ricci curvature, and write $E_v$ for the set of directed edges incident to $v$. For $|E_v|>0$ and $\ell_0>0$ the scalar proxy $R(v)=6\sum_{e\in E_v}K(e)/(\ell_0^2|E_v|)$ satisfies the following bounds, although an edge on five vertices can have lower curvature at a higher directed triangle count.

$$
-\frac43\le K(e)\le1,\qquad
-\frac8{\ell_0^2}\le R(v)\le\frac6{\ell_0^2}.
$$

### 24.2.4.1 Proof: Ollivier-Ricci Bounds and Non-Monotonicity {#24.2.4.1}

:::tip[**Transport Bounds via Sector Radii and a Matching Distance Witness**]
:::

**I. Cost of any coupling**

Write $d$ for undirected distance in steps. At $u$ the self sector costs zero to reach $u$. Each nonempty past or future sector of size $m$ costs $m\cdot\frac{1}{3m}\cdot1=1/3$ and an empty sector stays at $u$. Thus $D_u=\sum_p d(p,u)\mu_u(p)\le2/3$. For $u\to v$ the product law supplies a coupling. Every coupling $\pi$ satisfies

$$
\begin{aligned}
0\le\sum_{p,q}d(p,q)\pi(p,q)
&\le\sum_{p,q}[d(p,u)+1+d(v,q)]\pi(p,q)\\
&=\sum_p d(p,u)\mu_u(p)+1+\sum_q d(v,q)\mu_v(q)\\
&=D_u+1+D_v\le\tfrac23+1+\tfrac23=\tfrac73.
\end{aligned}
$$

The infimum $W_1$ lies in the same interval. Hence $1-7/3=-4/3\le1-W_1\le1$. Summing over $m_v=|E_v|$ gives $-4m_v/3\le\sum_{E_v}K(e)\le m_v$. Multiplication by $6/(\ell_0^2m_v)$ yields the stated scalar bounds.

**II. Two edge neighborhoods**

Both graphs have $u\to v\to w\to u$ on vertices ordered $(u,v,w,x,y)$. The first adds only $w\to x,w\to y$. A triangle through $u\to v$ needs a third vertex in $N^+(v)\cap N^-(u)=\{w\}\cap\{w\}=\{w\}$. The other two sectors are $N^+(u)=\{v\}$ and $N^-(v)=\{u\}$. Thus both laws put one third at each of $u,v,w$. Their diagonal coupling costs zero and $K_1(u,v)=1$.

The second adds only $v\to x,x\to u,y\to u$ to the common triangle. Now $N^+(v)\cap N^-(u)=\{w,x\}\cap\{w,x,y\}=\{w,x\}$, giving two triangles. The other sectors stay singletons. The past third at $u$ splits into three ninths and the future third at $v$ into two sixths. In the stated vertex order,

$$
\begin{aligned}
\mu_u&=(1/3,1/3,1/9,1/9,1/9),\\
\mu_v&=(1/3,1/3,1/6,1/6,0),\\
\mu_v-\mu_u&=(0,0,1/18,1/18,-2/18).
\end{aligned}
$$

**III. Optimal transport**

Leave the smaller of the two masses at each vertex in place. Send $1/18$ from $y$ to each of $w,x$. Both distances are two since $y$ has only neighbor $u$ and $u$ touches both targets. The cost is $2/18+2/18=2/9$. For $f(p)=d(y,p)$ the triangle inequality gives $f(q)-f(p)\le d(p,q)$. Every coupling therefore costs at least

$$
\sum_{p,q}[f(q)-f(p)]\pi(p,q)
=\sum_q f(q)(\mu_v-\mu_u)(q)
=\frac{2+2-2\cdot0}{18}=\frac29.
$$

Thus $K_2(u,v)=1-2/9=7/9<1$ while the triangle count rises from one to two. The comparison concerns the graph class at fixed vertex count. The scalar estimate uses only its metric (**Lazy Causal Measure** <Ref id="11.2.1" label="§11.2.1" />) and measures and supplies no continuum curvature estimate for **Relativistic Core Bounce** <Ref id="24.2.1" label="§24.2.1" />.

Q.E.D.

### 24.2.4.2 Commentary: Discrete Curvature and Density {#24.2.4.2}

:::info[**Local Sector Weights and Triangle Counts**]
:::

Optimal transport on the discrete causal graph supplies universal, architecture-independent curvature bounds (**Ollivier-Ricci Bounds and Non-Monotonicity** <Ref id="24.2.4" label="§24.2.4" />). Because the lazy triality measure allocates at most one third of its mass to past neighbors and one third to future neighbors at unit hop distance, the Wasserstein-**1** cost across any directed edge cannot exceed $7/3$, locking every edge curvature inside $[-4/3, 1]$ and every vertex scalar proxy inside $[-8/\ell_0^2, 6/\ell_0^2]$ regardless of local degree or cycle congestion.

At the same time, the **5**-vertex transport comparison demonstrates why local curvature is not a monotone function of triangle count alone. Adding a second triangle alongside an unshared incoming edge dilutes the source vertex's past weight across three neighbors instead of one, raising the optimal transport cost from $0$ to $2/9$ and lowering $K(u, v)$ from $1$ to $7/9$ even as the triangle count doubles. Keeping these discrete bounds strictly separated from continuum metric regularity preserves mathematical rigor: graph transport controls microscopic curvature on its own terms without substituting for a relativistic field equation.

---

### 24.2.5 Lemma: Bianchi Closure for Running Coupling {#24.2.5}

:::info[**Effective Homogeneous Stress via Squared-Reciprocal Running Coupling**]
:::

Let the field equation of **Relativistic Core Bounce** <Ref id="24.2.1" label="§24.2.1" /> admit a general $C^1$ coupling $G=G_N g(y)$ with $g(0)=1$ and $F(y)=\int_0^y g(s)\,ds$, retaining separate dust conservation, compatibility for arbitrary homogeneous compression histories and $\Lambda(0)=0$. Then the vacuum law is unique and the effective stress at constant $G_N$ satisfies

$$
\begin{aligned}
\frac{\Lambda(y)}{8\pi G_N\epsilon_*}&=F-yg,\qquad
\frac{\epsilon}{\epsilon_*}=F,\qquad
\frac P{\epsilon_*}=yg-F,\\
g=(1+y)^{-2}\quad&\Longrightarrow\quad
\frac{(\epsilon,P,\epsilon+3P)}{\epsilon_*}
=\frac{(y(1+y),-y^2,y(1-2y))}{(1+y)^2},\\
g=(1+y)^{-1}\quad&\Longrightarrow\quad
\epsilon/\epsilon_*=\ln(1+y)\longrightarrow\infty\quad(y\to\infty).
\end{aligned}
$$

### 24.2.5.1 Proof: Bianchi Closure for Running Coupling {#24.2.5.1}

:::tip[**Vacuum Response via the Temporal Projection of Stress Conservation**]
:::

**I. Conserved dust and the coupling law**

The **Topological Mass Functional** <Ref id="7.4.2" label="§7.4.2" /> concerns inertial mass. **Sakharov Induced Metric Elasticity (G)** <Ref id="14.4.3" label="§14.4.3" /> fixes an equilibrium coupling at the vacuum cycle density. Here the dependence of $G$ on dust density and the absence of additional derivative terms in the field equation are dynamical hypotheses.

Write $T^d_{\mu\nu}=\epsilon_d u_\mu u_\nu$ and $\dot h=u^\mu\nabla_\mu h$. In comoving coordinates the spatial volume element scales as $a^3$, hence $\nabla_\mu u^\mu=a^{-3}\partial_t(a^3)=3\dot a/a$. Contracting $\nabla^\mu T^d_{\mu\nu}=0$ with $u^\nu$ removes the acceleration term since $u^\nu\dot u_\nu=\tfrac12\partial_t(-1)=0$. The remaining terms give

$$
0=-\dot\epsilon_d-3\epsilon_d\dot a/a,\qquad
\partial_t(\epsilon_d R^3)
=R^3(\dot\epsilon_d+3\epsilon_d\dot R/R)=0
$$

because $\dot R/R=\dot a/a$. Thus $M$ is a conserved areal-radius mass parameter. Its definition requires no Euclidean proper-volume formula for curved slices.

**II. Vacuum law**

Metric compatibility and $\nabla^\mu\mathcal G_{\mu\nu}=0$ give

$$
\begin{aligned}
\nabla_\nu\Lambda
&=8\pi G_N[(\nabla^\mu g)T^d_{\mu\nu}+g\nabla^\mu T^d_{\mu\nu}]\\
&=8\pi G_N\epsilon_* y\,g'(y)\dot y\,u_\nu,\\
\Lambda'(y)\dot y
&=8\pi G_N\epsilon_* y\,g'(y)\dot y\,u^\nu u_\nu
=-8\pi G_N\epsilon_* y\,g'(y)\dot y.
\end{aligned}
$$

The spatial projection vanishes on both sides by homogeneity. At each positive density a varying history fixes the coefficient of $\dot y$. This determines a single constitutive law also at rest. With $L=\Lambda/(8\pi G_N\epsilon_*)$, integration by parts yields

$$
L(y)-L(0)=-\int_0^y s g'(s)\,ds
=-[s g(s)]_0^y+\int_0^y g(s)\,ds=F(y)-yg(y).
$$

Since $L(0)=0$, the integration constant is fixed. Differentiation gives $L'=g-g-yg'=-yg'$, verifying the identity even when multiplied by $\dot y=0$.

**III. Effective stress**

Moving the vacuum term to the right and dividing by $8\pi G_N$ gives
$T^{\rm eff}_{\mu\nu}=\epsilon_*[yg\,u_\mu u_\nu-Lg_{\mu\nu}]$.
Comparison with $(\epsilon+P)u_\mu u_\nu+Pg_{\mu\nu}$ gives $P/\epsilon_*=-L=yg-F$ and $\epsilon/\epsilon_*=yg+L=F$. For the squared reciprocal,

$$
\begin{aligned}
F&=[-(1+s)^{-1}]_0^y=1-\frac1{1+y}=\frac y{1+y},\\
P/\epsilon_*&=\frac y{(1+y)^2}-\frac{y(1+y)}{(1+y)^2}
=-\frac{y^2}{(1+y)^2},\\
(\epsilon+3P)/\epsilon_*&=\frac{y+y^2-3y^2}{(1+y)^2}
=\frac{y(1-2y)}{(1+y)^2}.
\end{aligned}
$$

For finite $y>0$, $0<F<1$ and $(\epsilon+P)/\epsilon_*=y/(1+y)^2>0$. Thus $P<0$ and $|P|<\epsilon$. The alternative reciprocal gives $F=[\ln(1+s)]_0^y=\ln(1+y)$, which exceeds any $b>0$ for $y>e^b-1$.

Q.E.D.

### 24.2.5.2 Commentary: Coupling and Vacuum Response {#24.2.5.2}

:::info[**Equilibrium Calibration and Density-Dependent Gravity**]
:::

Extending **Sakharov Induced Metric Elasticity (G)** <Ref id="14.4.3" label="§14.4.3" /> from static vacuum equilibrium into an evolving dense core introduces an explicit dynamical postulate. Newton's coupling weakens smoothly with dust density as $G = G_N g(y)$ (**Bianchi Closure for Running Coupling** <Ref id="24.2.5" label="§24.2.5" />). Once that running coupling enters the Einstein equations alongside separately conserved dust, the contracted Bianchi identity leaves zero freedom in the vacuum sector, it forces the unique induced cosmological response $\Lambda(y)/(8\pi G_N\epsilon_*) = F(y) - yg(y)$, transferring energy reversibly between weakening gravitational coupling and a negative-pressure vacuum core.

Within this family, bounded effective energy density is strictly equivalent to integrability of $g$ on $[0, \infty)$. The bare reciprocal law $g = (1 + y)^{-1}$ misses this criterion logarithmically ($\epsilon/\epsilon_* = \ln(1 + y) \to \infty$), whereas the squared-reciprocal law $g = (1 + y)^{-2}$ saturates cleanly at $\epsilon/\epsilon_* = y/(1 + y) < 1$ while keeping $|P| < \epsilon$ and $\epsilon + P > 0$ everywhere at finite density. Simultaneously, its active gravitational density $(\epsilon + 3P)/\epsilon_* = y(1 - 2y)/(1 + y)^2$ turns strictly negative for $y > 1/2$, supplying the exact repulsive core required to reverse relativistic collapse without violating the weak, null, or dominant energy conditions inside the ball.

---

### 24.2.6 Lemma: Closed-Form Homogeneous Turnaround {#24.2.6}

:::info[**Inner Turning Radius and Finite Transit Time via Two Simple Roots**]
:::

Let $R_c,\lambda>0$, $x=R/R_c>0$, $B(x)=x^2/(1+x^3)$ and $0<k=\lambda B(x_0)<1$ for $x_0>\sqrt[3]{2}$ in the radial system

$$
\dot R^2=\lambda B(x)-k,\qquad
\ddot R=\frac{\lambda}{2R_c}B'(x).
$$

The solution released from rest at $x_0$ reaches $x_{\min}=(1+\sqrt{1+4x_0^3})/(2x_0^2)$ in finite proper time, where this sole inner positive turn has positive acceleration, whereas the same system at $k=0$ has no positive finite turn.

### 24.2.6.1 Proof: Closed-Form Homogeneous Turnaround {#24.2.6.1}

:::tip[**Turning-Point Classification via Factorization and Proper-Time Integration**]
:::

**I. Allowed interval**

The quotient rule gives
$B'=[2x(1+x^3)-3x^4]/(1+x^3)^2=x(2-x^3)/(1+x^3)^2$.
Hence $B$ increases from zero to its maximum at $b=\sqrt[3]{2}$ and decreases thereafter to zero since $B=1/(x+x^{-2})$. Thus $0<B(x_0)<B(b)$ cuts the increasing branch once, at $x_{\min}\in(0,b)$. To evaluate it, expand

$$
\begin{aligned}
(1+x^3)(1+x_0^3)[B(x)-B(x_0)]
&=x^2-x_0^2+x^2x_0^2(x_0-x)\\
&=(x_0-x)(x_0^2x^2-x-x_0).
\end{aligned}
$$

The quadratic roots are $x_\pm=(1\pm\sqrt{1+4x_0^3})/(2x_0^2)$. The radical exceeds one, so $x_-<0$ and $x_+=x_{\min}$. In particular

$$
\lambda B(x)-k=(x_0-x)(x-x_{\min})H(x),\qquad
H(x)=\frac{\lambda x_0^2(x-x_-)}{(1+x^3)(1+x_0^3)}>0.
$$

For $x>0$ the speed squared is nonnegative precisely on $[x_{\min},x_0]$.

**II. Initial direction and continuation**

The acceleration equation gives a smooth first-order system for $(R,\dot R)$ on $R>0$, hence a unique local solution. Along it

$$
\frac{\mathrm{d}}{\mathrm{d}t}[\dot R^2-\lambda B(x)+k]
=2\dot R\ddot R-\lambda B'(x)\dot R/R_c
=\dot R[\lambda B'(x)/R_c-\lambda B'(x)/R_c]=0.
$$

The bracket vanishes initially. Thus the constraint persists and both $R$ and $\dot R$ stay in a compact region with $R\ge R_c x_{\min}>0$ and $|\dot R|\le\sqrt{\lambda B(b)}$. The smooth vector field is bounded there, so at any finite endpoint the state has a limit from which local existence continues it. Initially $B'(x_0)<0$, hence $\ddot R(0)<0$. The velocity becomes negative and cannot change sign in the open allowed interval.

**III. Transit time**

On the contracting arc $dt=-R_c\,dx/\sqrt{\lambda B(x)-k}$. The factor $H$ satisfies

$$
H(x)\ge h=\frac{\lambda x_0^2(x_{\min}-x_-)}{(1+x_0^3)^2}>0
$$

since $x\ge x_{\min}$ and $x^3\le x_0^3$. With $D=x_0-x_{\min}$ and $x=x_{\min}+D\sin^2\theta$, one has $dx=2D\sin\theta\cos\theta\,d\theta$ and $\sqrt{(x_0-x)(x-x_{\min})}=D\cos\theta\sin\theta$ for $0<\theta<\pi/2$. Thus the improper integral through both endpoints satisfies

$$
T=R_c\int_{x_{\min}}^{x_0}\frac{dx}{\sqrt{\lambda B(x)-k}}
\le\frac{R_c}{\sqrt h}\int_0^{\pi/2}2\,d\theta
=\frac{\pi R_c}{\sqrt h}<\infty.
$$

Integration from any interior radius back to release is justified by the same bound. If contraction stayed in the open interval forever, every elapsed time would be bounded by $T$. Continuation and strict decrease therefore force arrival at $x_{\min}$, and the integral gives its arrival time.

**IV. Reversal**

At $T$ the constraint gives $\dot R(T)=0$. Since $x_{\min}^3<2$, the acceleration equation gives
$\ddot R(T)=\lambda x_{\min}(2-x_{\min}^3)/[2R_c(1+x_{\min}^3)^2]>0$.
By continuity $\ddot R$ stays positive on a neighborhood of $T$, so $\dot R(T+s)=\int_T^{T+s}\ddot R(t)\,dt>0$ for sufficiently small $s>0$. For $k=0$ the constraint instead reads $\dot R^2=\lambda x^2/(1+x^3)>0$ throughout $0<x<\infty$, completing the bounce closure of **Bianchi Closure for Running Coupling** <Ref id="24.2.5" label="§24.2.5" /> inside **Relativistic Core Bounce** <Ref id="24.2.1" label="§24.2.1" />.

Q.E.D.

### 24.2.6.2 Commentary: Turning Points and Initial Data {#24.2.6.2}

:::info[**Spatial Curvature and Release from Rest**]
:::

In the squared-reciprocal homogeneous core, spatial curvature $k = K_{\mathrm{sp}}\chi_b^2$ controls whether outward acceleration actually reverses infall (**Closed-Form Homogeneous Turnaround** <Ref id="24.2.6" label="§24.2.6" />). Because the effective potential function $B(x) = x^2/(1 + x^3)$ vanishes at both $x \to 0^+$ and $x \to \infty$ with a single peak at $b = \sqrt[3]{2}$, any closed ball released from rest outside the peak ($x_0 > \sqrt[3]{2}$, $0 < k = \lambda B(x_0) < 1$) intersects the rising inner branch at a unique simple root $x_{\min} = (1 + \sqrt{1 + 4x_0^3})/(2x_0^2) > 0$.

Factoring the speed constraint isolates both simple zeros cleanly, proving that the contracting boundary traverses the peak at maximum inward speed, decelerates across the negative-active-density core ($x < \sqrt[3]{2}$), hits $\dot{R} = 0$ in strictly finite proper time, and rebounds with $\ddot{R}(T) > 0$. By contrast, on the spatially flat $k = 0$ branch, $\dot{R}^2 = \lambda x^2/(1 + x^3)$ remains strictly positive at every positive radius, showing sharply that negative active density alone decelerates collapse, whereas positive binding curvature ($k > 0$) is essential for a finite-radius bounce.

---

### 24.2.7 Proof: Relativistic Core Bounce {#24.2.7}

:::tip[**Relativistic Core Motion via the Temporal and Spatial FLRW Equations**]
:::

**I. Scope of the dynamical assumptions**

A bound on the dust density cannot be inferred by identifying it with a universally capped triangle count. **Simultaneous-Batch Density Overshoot** <Ref id="24.2.2" label="§24.2.2" /> violates that cap, and **Ollivier-Ricci Bounds and Non-Monotonicity** <Ref id="24.2.4" label="§24.2.4" /> bounds a graph scalar independently of the count. Nor does a cold causal pressure pole supply the turn, by **Causal Cold-Barotrope Pressure Ceiling** <Ref id="24.2.3" label="§24.2.3" />. The conserved material here is dust with zero pressure. The pressure entering the spatial field equation belongs to the effective stress. In fact the closure below gives $P=-\epsilon_*(\epsilon/\epsilon_*)^2=-\epsilon^2/\epsilon_*$, so $dP/d\epsilon=-2\epsilon/\epsilon_*<0$ at positive density. Treating this as an ordinary material sound speed would violate the hypothesis of the cold-fluid estimate.

**II. Density and length scales**

By **Bianchi Closure for Running Coupling** <Ref id="24.2.5" label="§24.2.5" />, $\epsilon_dR^3$ is constant. The scale definitions imply

$$
R_c^3=\frac{2G_N(4\pi\epsilon_d R^3/3)}{8\pi G_N\epsilon_*/3}
=\frac{\epsilon_d}{\epsilon_*}R^3,\qquad
y=x^{-3},\qquad
\frac{\epsilon}{\epsilon_*}=\frac{x^{-3}}{1+x^{-3}}=\frac1{1+x^3}.
$$

In particular $0<\epsilon<\epsilon_*$ at every positive radius. This ceiling applies to the effective source. The conserved dust density is $\epsilon_* x^{-3}$.

**III. Independent field equations**

For the FLRW metric $ds^2=-dt^2+a^2[d\chi^2/(1-K_{\rm sp}\chi^2)+\chi^2d\Omega^2]$ the boundary lies in the coordinate patch since $k<1$. Write $H_a=\dot a/a$. The temporal and spatial Einstein equations for the effective perfect fluid are

$$
3(H_a^2+K_{\rm sp}/a^2)=8\pi G_N\epsilon,\qquad
2\ddot a/a+H_a^2+K_{\rm sp}/a^2=-8\pi G_N P.
$$

Multiplication of the temporal equation by $R^2/3$ uses $H_aR=\dot R$ and $K_{\rm sp}R^2/a^2=k$, giving

$$
\dot R^2+k=\frac{8\pi G_N\epsilon_*}{3}\frac{R_c^2 x^2}{1+x^3}
=\lambda B(x).
$$

Subtracting one third of the temporal equation from the spatial equation gives $2\ddot a/a=-8\pi G_N(P+\epsilon/3)$. Since $\ddot R/R=\ddot a/a$,

$$
\begin{aligned}
\ddot R
&=-\frac{A R}{2}\frac{y(1-2y)}{(1+y)^2}
=-\frac{A R_c x}{2}\frac{x^{-3}-2x^{-6}}{(1+x^{-3})^2}\\
&=\frac{A R_c x}{2}\frac{2-x^3}{(1+x^3)^2}
=\frac{\lambda}{2R_c}B'(x).
\end{aligned}
$$

This equation holds at rest as well. Conversely the two radial equations recover the temporal and spatial equations by division by $R^2>0$ and $R>0$ and addition of the eliminated temporal term. Reconstructing $a=R/\chi_b$ and $\epsilon_d=3M/(4\pi R^3)$ preserves dust conservation.

**IV. Release and rebound**

The release constraint is $k=\lambda B(x_0)$. The hypotheses of **Closed-Form Homogeneous Turnaround** <Ref id="24.2.6" label="§24.2.6" /> now hold. Its contracting solution reaches

$$
R_{\min}=R_c\,\frac{1+\sqrt{1+4x_0^3}}{2x_0^2}>0
$$

in finite time, with positive acceleration there and outward velocity immediately afterwards. The same constraint excludes a positive finite turn at $k=0$. The reversal follows from the negative active density $\epsilon+3P$ at $x^3<2$, without a microscopic packing ceiling or a divergent material pressure.

Q.E.D.

### 24.2.7.1 Example: Release at Six Core Volumes {#24.2.7.1}

:::tip[**Exact Radius Halving via a Square Discriminant**]
:::

**I. Release data**

Let $\lambda=1$ and $R_0^3=6R_c^3$, using the areal volume $4\pi R^3/3$. Then $x_0=\sqrt[3]{6}>\sqrt[3]{2}$ and $k=B(x_0)=\sqrt[3]{36}/7$. Since $0<36<7^3=343$, this gives $0<k<1$. The discriminant in **Closed-Form Homogeneous Turnaround** <Ref id="24.2.6" label="§24.2.6" /> is $1+4\cdot6=25$, hence

$$
x_{\min}=\frac{1+5}{2x_0^2}=\frac3{x_0^2}
=\frac{3x_0}{6}=\frac{x_0}{2},\qquad
B(x_{\min})=\frac{x_0^2/4}{1+6/8}=\frac{x_0^2}{7}=k.
$$

**II. Fastest contraction**

The acceleration changes sign inside the allowed interval. Indeed, the cubed radius in units of $R_c^3$ falls from six to $6/8=3/4$, passing through two. At $b=\sqrt[3]{2}$ the acceleration vanishes because $2-b^3=0$. The velocity there is still inward. To check its magnitude directly, the constraint gives

$$
\dot R^2=B(b)-k=\frac{\sqrt[3]{4}}{3}-\frac{\sqrt[3]{36}}7>0,
\qquad
(7\sqrt[3]{4})^3=343\cdot4=1372>972=27\cdot36=(3\sqrt[3]{36})^3.
$$

Both terms are positive, so cubing preserves their order. The shell traverses the maximum of $B$ at its greatest inward speed. It then slows while still contracting until the second zero of the speed. This separates the onset of outward acceleration from the reversal of the motion.

**III. Change of active density**

At release $y_0=1/6$ and at rebound $y_{\min R}=8/6=4/3$. The two effective densities in units of $\epsilon_*$ are $(1/6)/(7/6)=1/7$ and $(4/3)/(7/3)=4/7$. The corresponding active densities are

$$
\frac{(1/6)(1-2/6)}{(7/6)^2}=\frac4{49},\qquad
\frac{(4/3)(1-8/3)}{(7/3)^2}=-\frac{20}{49}.
$$

Thus $\ddot R/R$ changes from $-(A/2)(4/49)=-2A/49$ to $-(A/2)(-20/49)=10A/49$.

---

### 24.2.Z Implications and Synthesis {#24.2.Z}

:::note[**Relativistic Core Arrest and Discrete Curvature Synthesis**]
:::

Separating discrete microscopic obstructions from continuum relativistic dynamics establishes a clean, non-singular core arrest mechanism (**Relativistic Core Bounce** <Ref id="24.2.1" label="§24.2.1" />). On the discrete and material side, the **5**-vertex parallel batch leaps deterministically from $\rho_3 = 0$ to $4/5 > \sqrt{2\pi}/6$ (**Simultaneous-Batch Density Overshoot** <Ref id="24.2.2" label="§24.2.2" />). Causal cold barotropes obey the quadratic enthalpy ceiling $w(n) \le w_0(n/n_0)^2$ excluding a finite-density pressure pole (**Causal Cold-Barotrope Pressure Ceiling** <Ref id="24.2.3" label="§24.2.3" />), while Chapter 11's lazy causal measure locks discrete curvature inside $-4/3 \le K(e) \le 1$ and $-8/\ell_0^2 \le R(v) \le 6/\ell_0^2$ while refuting universal triangle-count monotonicity (**Ollivier-Ricci Bounds and Non-Monotonicity** <Ref id="24.2.4" label="§24.2.4" />).

On the continuum side, adopting the squared-reciprocal running gravitational coupling $G = G_N(1 + y)^{-2}$ as an explicit dynamical extension determines a unique Bianchi-consistent vacuum response with bounded effective density $\epsilon/\epsilon_* = y/(1 + y) < 1$, strict interior compliance with the weak, null, and dominant energy conditions, and a repulsive active density $(\epsilon + 3P)/\epsilon_* = y(1 - 2y)/(1 + y)^2 < 0$ above $y = 1/2$ (**Bianchi Closure for Running Coupling** <Ref id="24.2.5" label="§24.2.5" />). Solving the coupled FLRW equations proves that every closed dust ball released from rest at $x_0 > \sqrt[3]{2}$ ($0 < k < 1$) contracts in finite proper time to the exact inner turning radius $x_{\min} = (1 + \sqrt{1 + 4x_0^3})/(2x_0^2) > 0$ with positive outward acceleration (**Closed-Form Homogeneous Turnaround** <Ref id="24.2.6" label="§24.2.6" />), illustrated concretely by exact radius halving ($x_{\min} = x_0/2$) at $x_0 = \sqrt[3]{6}$, where active density flips from $+4/49$ to $-20/49$.

Establishing a regular, rebounding interior immediately raises the exterior spacetime question: how does this homogeneous FLRW core join smoothly across its moving boundary $R(t)$ onto a static spherically symmetric exterior metric, what anisotropic stresses and horizon structures arise outside the core, and how do simple and extremal horizons govern stationary latency and Chapter 16's plaquette entropy capacity? We construct and classify that matched exterior in the following section.

---

## 24.3 Matched Exterior, Horizons, and Entropy Capacity {#24.3}

Establishing a non-singular rebounding FLRW interior resolves collapse only inside the homogeneous dust ball. Turning that interior into a complete gravitational spacetime requires joining it smoothly across its moving boundary $R(t)$ onto an exterior metric, classifying the resulting horizons, and linking horizon geometry to operational clock latency and discrete information capacity. In classical collapse, a dust ball joins cleanly to vacuum Schwarzschild across a zero-stress surface, yet modifying gravity inside the core immediately raises whether a regular Hayward-type exterior can match $R(t)$ without artificial surface shells or hidden central curvature divergences.

Heuristic treatments of regular black holes frequently gloss over three structural distinctions. Matching an interior bounce onto a static exterior metric does not imply that the exterior obeys the same energy conditions as the interior, nor does a finite central metric value guarantee bounded tidal curvature without checking every independent orthonormal Riemann component. Equally, conflating the divergent coordinate latency of a hovering exterior clock with the finite proper crossing speed of the infalling surface, or conflating geometric horizon area with the actual von Neumann entropy of a quantized boundary state, blurs distinct geometric and statistical laws.

We resolve each interface explicitly for the matched regular exterior. Regular null coordinates establish exact continuity of both fundamental forms across $R(t)$, including every horizon crossing, with zero Israel surface stress. Direct evaluation of the exterior Einstein source proves bounded central curvature ($\mathcal{R}/A \to 12$) while isolating the exact region ($y < 1/2$) where tangential pressure violates the dominant energy condition. Factoring the lapse squared classifies zero, one double, or two simple horizons around the extremal threshold $M_e = 3\sqrt{3}/(4G_N\sqrt{A})$ with distinct stationary latency divergences ($h^{-1/2}$ versus $h^{-1}$), while pairing horizon area with Chapter 16's calibrated plaquettes cleanly separates combinatorial triangulation remainders from state-dependent entropy deficits.

---

### 24.3.1 Theorem: Matched Horizons and Entropy Capacity {#24.3.1}

:::info[**Matched Regular Exterior and Stationary Latency via Junction Geometry with Calibrated Entropy Capacity**]
:::

Let the ball of **Relativistic Core Bounce** <Ref id="24.2.1" label="§24.2.1" /> have a spherical exterior in units $c=1$ with time $T$ normalized at infinity, regular null charts at zeros of $f$ and line element

$$
ds_+^2=-f(r)\,\mathrm{d}T^2+\frac{\mathrm{d}r^2}{f(r)}+r^2\,\mathrm{d}\Omega^2,\qquad
f(r)=1-\lambda B(r/R_c)=1-\frac{2G_N M r^2}{r^3+R_c^3},\qquad
R_c^3=\frac{2G_NM}{A}.
$$

Then the boundary has zero surface stress, the static continuation has bounded central curvature, and its positive Killing horizons number zero, one double or two simple according as $M$ lies below, at or above $M_e=3\sqrt3/(4G_N\sqrt A)$. At an exposed outer root $r_H$, a fixed positive local stationary correction duration gives coordinate latency of order $h^{-1/2}$ for a simple root and $h^{-1}$ for a double root as $h=r-r_H\downarrow0$, while a separate binary calibration with $N_f$ faces of area $a_f=4\ell_P^2\ln2$ and state dimension at most $2^{N_f}$ gives

$$
\frac S{k_B}\le N_f\ln2
=\frac{A_H}{4\ell_P^2}+\left(N_f-\frac{A_H}{a_f}\right)\ln2,\qquad A_H=4\pi r_H^2.
$$

### 24.3.1.1 Commentary: Argument Outline {#24.3.1.1}

:::tip[**Structure of the Horizon Argument via Matching, Stress, Root Multiplicity and State Counting**]
:::

The proof proceeds by construction. The first two lemmas match the moving surface and determine the stress required by the chosen exterior. The third classifies the zeros of the lapse squared and converts local durations into stationary coordinate time. The fourth compares the geometric area with the area assigned to an admissible face count. These are the geometric and statistical inputs to **Matched Horizons and Entropy Capacity** <Ref id="24.3.1" label="§24.3.1" />.

```text
• 24.3.1 Theorem Matched Horizons and Entropy Capacity  [by construction]
│
├── 24.3.2 Lemma: Zero-Surface-Stress Israel Junction
│   ├── 24.3.2.1 Proof: Zero-Surface-Stress Israel Junction
│   └── 24.3.2.2 Commentary: Crossing the Moving Boundary
│
├── 24.3.3 Lemma: Anisotropic Stress and Energy Conditions
│   ├── 24.3.3.1 Proof: Anisotropic Stress and Energy Conditions
│   └── 24.3.3.2 Commentary: Domain of the Exterior Stress
│
├── 24.3.4 Lemma: Horizon Multiplicity and Stationary Latency
│   ├── 24.3.4.1 Proof: Horizon Multiplicity and Stationary Latency
│   └── 24.3.4.2 Commentary: Stationary and Falling Clocks
│
├── 24.3.5 Lemma: Calibrated Plaquette Horizon Capacity
│   ├── 24.3.5.1 Proof: Calibrated Plaquette Horizon Capacity
│   └── 24.3.5.2 Commentary: Area Calibration and State Choice
│
└── 24.3.6 Proof: Matched Horizons and Entropy Capacity
    ├── 24.3.6.1 Example: Two Crossings and a Binary Capacity Gap
    └── 24.3.6.2 Calculation: Simple and Double Horizon Clock Rates
```

---

### 24.3.2 Lemma: Zero-Surface-Stress Israel Junction {#24.3.2}

:::info[**Continuity of Both Fundamental Forms via the Boundary Equations**]
:::

Let $R=a(t)\chi_b$ follow **Closed-Form Homogeneous Turnaround** <Ref id="24.2.6" label="§24.2.6" /> with $k=K_{\rm sp}\chi_b^2<1$ and exterior $f(r)=1-\lambda B(r/R_c)$. With the normal directed toward increasing radius on both sides, the induced metric is $-\mathrm{d}t^2+R^2\,\mathrm{d}\Omega^2$ and the mixed extrinsic curvatures agree at $\operatorname{diag}(0,\sqrt{1-k}/R,\sqrt{1-k}/R)$, including at crossings of $f=0$.

### 24.3.2.1 Proof: Zero-Surface-Stress Israel Junction {#24.3.2.1}

:::tip[**Geodesic Boundary and Angular Curvature via Regular Null Coordinates**]
:::

**I. Interior normal**

Write $E=\sqrt{1-k}>0$ and use proper time $t$ on the boundary. In the interior metric
$-\mathrm{d}t^2+a^2[\mathrm{d}\chi^2/(1-K_{\rm sp}\chi^2)+\chi^2\,\mathrm{d}\Omega^2]$
the pullback sets $\mathrm{d}\chi=0$ and $a^2\chi_b^2=R^2$. The tangent and normal in the radial plane are $U_-=(1,0)$ and $n_-=(0,E/a)$. Their inner product vanishes and $n_-^2=(a^2/E^2)(E/a)^2=1$. In particular $n_-(a\chi)=E$ at $\chi_b$. The comoving acceleration vanishes because $g_{tt}=-1$ is constant and $g_{ti}=0$ for spatial $i$, giving $\Gamma^\mu_{tt}=0$.

For $\mathcal K_{ij}=e_i^\mu e_j^\nu\nabla_\mu n_\nu$, differentiation of $U\cdot n=0$ gives $\mathcal K_{tt}=-n\cdot\nabla_U U$. For areal radius $r$ the angular metric is $r^2\gamma_{AB}$ with $\gamma$ the unit sphere metric. Thus $\mathcal K_{AB}=\tfrac12 n(r^2)\gamma_{AB}=r n(r)\gamma_{AB}$ and $\mathcal K^A{}_B=n(r)\delta^A_B/r$. These formulas give the stated interior components.

**II. Exterior embedding**

The radial equations imply

$$
\begin{aligned}
f(R)+\dot R^2&=1-\lambda B(R/R_c)+\lambda B(R/R_c)-k=E^2,\\
\ddot R+\tfrac12 f'(R)&=\frac{\lambda}{2R_c}B'(R/R_c)-\frac{\lambda}{2R_c}B'(R/R_c)=0.
\end{aligned}
$$

For $\sigma=\pm1$ the differential $\mathrm{d}v=\mathrm{d}T+\sigma\,\mathrm{d}r/f$ gives, away from zeros,

$$
-f(\mathrm{d}v-\sigma\,\mathrm{d}r/f)^2+\mathrm{d}r^2/f
=-f\,\mathrm{d}v^2+2\sigma\,\mathrm{d}v\,\mathrm{d}r.
$$

The radial block has determinant $-1$ even at a zero. Choose $\sigma=1$ during contraction and $\sigma=-1$ during expansion. With $V=\dot v=1/(E-\sigma\dot R)$ the denominator is $E+|\dot R|$. At a crossing $|\dot R|=E$ and $V=1/(2E)$. The charts overlap at each turn where $f=E^2>0$. Since $f=(E-\sigma\dot R)(E+\sigma\dot R)$, the tangent $U_+=(V,\dot R)$ satisfies

$$
fV=E+\sigma\dot R,\qquad
U_+^2=V(-fV+2\sigma\dot R)=V(-E+\sigma\dot R)=-1.
$$

The exterior pullback therefore agrees with the interior. The normal covector $n_{+\mu}=(-\dot R,V)$ annihilates $U_+$. The inverse block has entries $g^{vv}=0$, $g^{vr}=\sigma$, $g^{rr}=f$, so

$$
n_+^r=-\sigma\dot R+fV=E,\qquad
n_+^2=-2\sigma\dot RV+fV^2=1.
$$

This fixes the same angular curvatures on the exterior side.

**III. Normal acceleration**

Only $\partial_r g_{vv}=-f'$ contributes to the radial-plane connection. In the radial component the three coefficients are $\Gamma^r_{vv}=ff'/2$, $\Gamma^r_{vr}=-\sigma f'/2$ and $\Gamma^r_{rr}=0$. Therefore

$$
(\nabla_{U_+}U_+)^r
=\ddot R+\tfrac12 f'(fV^2-2\sigma V\dot R)
=\ddot R+\tfrac12 f'=0.
$$

The angular acceleration vanishes since $\Gamma^A_{vv}=\Gamma^A_{vr}=\Gamma^A_{rr}=0$ for each angular index $A$. Unit normalization makes the acceleration orthogonal to $U_+$. It is therefore a multiple of $n_+$, and the multiple is its radial component divided by $E>0$. It vanishes. Spherical symmetry excludes mixed angular-time terms, completing equality of the two extrinsic curvatures.

**IV. Surface stress**

With induced metric $q$ and jumps taken exterior minus interior, the Israel surface tensor obeys
$8\pi G_N S_{ij}=-[\mathcal K_{ij}]+q_{ij}q^{ab}[\mathcal K_{ab}]=0$.
The calculation samples $f$ and $f'$ only on the swept interval $[R_{\min},R_0]$. It imposes no uniqueness on continuations beyond that interval from **Relativistic Core Bounce** <Ref id="24.2.1" label="§24.2.1" /> inside **Matched Horizons and Entropy Capacity** <Ref id="24.3.1" label="§24.3.1" />.

Q.E.D.

### 24.3.2.2 Commentary: Crossing the Moving Boundary {#24.3.2.2}

:::info[**Local Matching and the Choice of Exterior Continuation**]
:::

Matching a contracting cosmological ball to a static exterior across a moving hypersurface tests whether the two spacetimes fit together without introducing a thin material shell (**Zero-Surface-Stress Israel Junction** <Ref id="24.3.2" label="§24.3.2" />). In static diagonal coordinates, the metric diverges precisely where the collapsing boundary crosses a Killing horizon ($f = 0$). Switching to regular ingoing and outgoing Eddington-Finkelstein charts ($\sigma = \pm 1$) keeps the radial metric determinant fixed at $-1$ and keeps the boundary null velocity $V = 1/(E + |\dot{R}|)$ strictly positive through every crossing, proving that both the induced metric and the full extrinsic curvature tensor agree identically on both sides.

Keeping the scope of this local junction sharp prevents over-interpreting the global exterior. Because the Israel conditions sample $f$ and $f'$ exclusively along the radial interval $[R_{\min}, R_0]$ swept by the moving dust boundary, zero surface stress confirms consistency between the rebounding interior and the chosen Hayward-type exterior on that domain without uniquely determining continuations outside it. At the same time, exact equality of the radial pressure $P_{\mathrm{in}} = P_r = -\epsilon_e$ across $R(t)$ verifies that the moving interface carries neither impulsive tension nor surface mass.

---

### 24.3.3 Lemma: Anisotropic Stress and Energy Conditions {#24.3.3}

:::info[**Exterior Stress and Central Curvature via the Spherical Mass Function**]
:::

Let $y=R_c^3/r^3$ for $r>0$ in the exterior of **Matched Horizons and Entropy Capacity** <Ref id="24.3.1" label="§24.3.1" />. The effective Einstein source at constant $G_N$ satisfies the radial null condition with equality and the dominant energy condition exactly for $y\ge1/2$, with principal stresses and central scalar curvature given by

$$
\epsilon_e=\epsilon_*\frac{y^2}{(1+y)^2},\qquad
P_r=-\epsilon_e,\qquad
P_\perp=\epsilon_e\frac{2-y}{1+y},\qquad
\lim_{r\downarrow0}\frac{\mathcal R}{A}=12.
$$

### 24.3.3.1 Proof: Anisotropic Stress and Energy Conditions {#24.3.3.1}

:::tip[**Principal Pressures via the Radial Einstein Equations and Stress Conservation**]
:::

**I. Curvature of the metric**

Write $f=1-2G_Nm(r)/r$. Comparing the subtracted terms gives $m=Mr^3/(r^3+R_c^3)$. At large radius the exact difference from the Schwarzschild function is

$$
f-\left(1-\frac{2G_NM}{r}\right)
=\frac{2G_NM}{r}\left(1-\frac{r^3}{r^3+R_c^3}\right)
=\frac{2G_N M R_c^3}{r(r^3+R_c^3)}.
$$

For $f\ne0$ use the diagonal coordinates and write $p=f'/(2f)$. From the metric derivatives $-f'$, $-f'/f^2$, $2\cdot r$ and $\partial_\theta\sin^2\theta=2\sin\theta\cos\theta$, the nonzero connection entries up to lower-index symmetry are

$$
\begin{aligned}
\Gamma^T_{Tr}&=p,&\Gamma^r_{TT}&=ff'/2,&\Gamma^r_{rr}&=-p,\\
\Gamma^r_{\theta\theta}&=-rf,&\Gamma^r_{\phi\phi}&=-rf\sin^2\theta,&
\Gamma^\theta_{r\theta}&=\Gamma^\phi_{r\phi}=1/r,\\
\Gamma^\theta_{\phi\phi}&=-\sin\theta\cos\theta,&
\Gamma^\phi_{\theta\phi}&=\cot\theta.
\end{aligned}
$$

The traces $\Gamma^\alpha_{\alpha r}=p-p+2/r$ and $\Gamma^\alpha_{\alpha\theta}=\cot\theta$ enter the Ricci contraction. With primes denoting $r$ derivatives, the derivative and product terms are

$$
\begin{aligned}
\mathcal R_{TT}
&=(ff'/2)'+(2/r)ff'/2-2p f f'/2
=f(f''/2+f'/r),\\
\mathcal R_{rr}
&=-p'+2/r^2-2p/r-(2p^2+2/r^2)
=-\frac1f(f''/2+f'/r),\\
\mathcal R_{\theta\theta}
&=-(rf)'+\csc^2\theta-2f+2f-\cot^2\theta
=1-f-rf'.
\end{aligned}
$$

Here $p'+2p^2=f''/(2f)$ because the two terms in $(f')^2/(2f^2)$ cancel. Spherical symmetry gives $\mathcal R_{\phi\phi}=\sin^2\theta\,\mathcal R_{\theta\theta}$. Set $D=f''/2+f'/r$ and $J=(1-f-rf')/r^2$. The mixed Ricci eigenvalues are $(-D,-D,J,J)$, so subtracting half the trace $-D+J$ gives Einstein eigenvalues $(-J,-J,D,D)$. The radial plane carries a multiple of the identity even where $r$ is timelike. These expressions extend across the zeros by the regular chart of **Zero-Surface-Stress Israel Junction** <Ref id="24.3.2" label="§24.3.2" />.

**II. Radial and transverse pressures**

Since $rf=r-2G_Nm$, one has $1-(rf)'=2G_Nm'$ and hence $8\pi G_N\epsilon_e=J=2G_Nm'/r^2$ and $8\pi G_NP_r=-J$. The quotient derivative gives

$$
\begin{aligned}
m'&=M\frac{3r^2(r^3+R_c^3)-3r^5}{(r^3+R_c^3)^2}
=\frac{3Mr^2 R_c^3}{(r^3+R_c^3)^2},\\
\epsilon_e&=\frac{m'}{4\pi r^2}
=\frac{3M}{4\pi R_c^3}\frac{R_c^6}{(r^3+R_c^3)^2}
=\epsilon_*\frac{y^2}{(1+y)^2},
\end{aligned}
$$

using $R_c^3=2G_NM/A=3M/(4\pi\epsilon_*)$. In $\nabla_\mu T^\mu{}_r=0$ each diagonal entry contributes $\Gamma^\mu_{\mu r}(P_r-T^\mu{}_\mu)$ with no sum inside the difference. The radial term cancels, the temporal term is $p(P_r+\epsilon_e)=0$ and the two angular terms sum to $2(P_r-P_\perp)/r$. Thus $P_r'+2(P_r-P_\perp)/r=0$. Since $ry'=-3y$,

$$
\begin{aligned}
r\epsilon_e'&=\epsilon_*\frac{2y(1+y)-2y^2}{(1+y)^3}(-3y)
=-\frac{6\epsilon_e}{1+y},\\
P_\perp&=P_r+\frac r2 P_r'
=-\epsilon_e+\frac{3\epsilon_e}{1+y}
=\epsilon_e\frac{2-y}{1+y}.
\end{aligned}
$$

**III. Energy conditions**

In a principal orthonormal frame the null contraction for a unit spatial direction $s$ is $\sum_i(\epsilon_e+P_i)s_i^2$ since $\sum_i s_i^2=1$. Its radial coefficient is zero and the transverse coefficient is $\epsilon_e(1+y+2-y)/(1+y)=3\epsilon_e/(1+y)>0$. For an observer with velocity components $v_i$ the energy current has components $\gamma(\epsilon_e,-P_i v_i)$, so future causality requires $\epsilon_e\ge0$ and $\sum_i P_i^2v_i^2\le\epsilon_e^2$. This holds for all $|v|<1$ if $|P_i|\le\epsilon_e$ for each $i$, and a boost along any violating direction with $\epsilon_e/|P_i|<|v|<1$ fails the test. Radial equality leaves

$$
|2-y|\le1+y
\quad\Longleftrightarrow\quad
-1-y\le2-y\le1+y
\quad\Longleftrightarrow\quad
-1\le2,\quad 1\le2y.
$$

Thus the dominant condition fails for $0<y<1/2$, including sufficiently large radii.

**IV. Central continuation**

The traced Einstein equation gives $\mathcal R=8\pi G_N(\epsilon_e-P_r-2P_\perp)$. Therefore

$$
\frac{\mathcal R}{A}
=6\frac{y^2}{(1+y)^2}\left(1-\frac{2-y}{1+y}\right)
=6\frac{2-1/y}{(1+1/y)^3}\longrightarrow12.
$$

To check the independent tidal components, put $q=r^3/R_c^3$. Then $rq'=3q$ and $f=1-Ar^2/(1+q)$. In the central static region the unit frame rescales the coordinate vectors by $f^{-1/2},f^{1/2},1/r,1/(r\sin\theta)$ in order. For each coordinate pair $i,j$ the normalized component is $g_{ii}\mathcal R^i{}_{jij}/|g_{ii}g_{jj}|$ without summation, where

$$
\mathcal R^i{}_{jij}=\partial_i\Gamma^i_{jj}-\partial_j\Gamma^i_{ij}
+\sum_\alpha(\Gamma^i_{i\alpha}\Gamma^\alpha_{jj}
-\Gamma^i_{j\alpha}\Gamma^\alpha_{ij}).
$$

Time reversal and the angular reflections fixing the point force terms with an odd occurrence of any such frame direction to vanish. Rotations identify the two angular directions. The connection above therefore leaves the following independent components,

$$
\begin{aligned}
\mathcal R_{\hat T\hat r\hat T\hat r}
&=-f(-p'-p^2-p^2)=f(p'+2p^2)=f''/2,\\
\mathcal R_{\hat T\hat\theta\hat T\hat\theta}
&=(-f/r^2)p(-rf)=f'/(2r),\\
\mathcal R_{\hat r\hat\theta\hat r\hat\theta}
&=[-(r f)'+p r f+f]/r^2=-f'/(2r),\\
\mathcal R_{\hat\theta\hat\phi\hat\theta\hat\phi}
&=\frac{(\sin^2\theta-\cos^2\theta)-f\sin^2\theta+\cos^2\theta}
{r^2\sin^2\theta}=\frac{1-f}{r^2}.
\end{aligned}
$$

Writing $U(q)=(2-q)/(1+q)^2$ yields

$$
\begin{aligned}
(1-f)/r^2&=A/(1+q)\to A,\\
f'/r&=-A[2(1+q)-3q]/(1+q)^2=-AU(q)\to-2A,\\
f''&=-A[U(q)+3qU'(q)],\qquad
U'(q)=\frac{-(1+q)-2(2-q)}{(1+q)^3}=\frac{q-5}{(1+q)^3}.
\end{aligned}
$$

Hence $f''\to-2A$ and all these components stay bounded. The limit tests the chosen static continuation. The moving ball occupies the center of the matched solution in **Matched Horizons and Entropy Capacity** <Ref id="24.3.1" label="§24.3.1" />.

Q.E.D.

### 24.3.3.2 Commentary: Domain of the Exterior Stress {#24.3.3.2}

:::info[**Central Curvature and the Exterior Energy Conditions**]
:::

Evaluating the exterior Einstein tensor directly reveals why a regular spherically symmetric exterior behaves fundamentally differently from the homogeneous dust interior (**Anisotropic Stress and Energy Conditions** <Ref id="24.3.3" label="§24.3.3" />). While the squared-reciprocal interior satisfies the weak, null, and dominant energy conditions at every finite positive density, the matched static exterior requires an anisotropic stress-energy tensor whose radial pressure equals $-\epsilon_e$, saturating the radial null condition, while its transverse pressure $P_\perp = \epsilon_e(2 - y)/(1 + y)$ exceeds $\epsilon_e$ whenever $y < 1/2$. The dominant energy condition therefore fails throughout the outer region $r > \sqrt[3]{2}\,R_c$ even though the interior obeys it everywhere.

At small radii, the static continuation exhibits genuinely non-singular geometry rather than merely a finite lapse function. Evaluating all four independent orthonormal Riemann curvature components alongside the Ricci scalar shows that every tidal component approaches a finite de Sitter-like limit ($\pm A$, with $\mathcal{R}/A \to 12$) as $r \downarrow 0$, avoiding the logarithmic central curvature divergence of the bare reciprocal coupling. Because the homogeneous dust ball occupies the actual center of the matched collapse spacetime, this bounded static limit characterizes the chosen exterior continuation cleanly without assuming inner-horizon stability or global geodesic completeness.

---

### 24.3.4 Lemma: Horizon Multiplicity and Stationary Latency {#24.3.4}

:::info[**Simple and Extremal Latency Exponents via the Horizon Mass Curve**]
:::

Let $G_N,A>0$ be fixed, $M>0$ and $f=1-2G_N M r^2/(r^3+2G_NM/A)$. The minimum mass for a positive zero is $M_e=3\sqrt3/(4G_N\sqrt A)$ at the double root $r_e=\sqrt{3/A}$, with two simple roots $r_-<r_e<r_+$ for $M>M_e$ and stationary latency for fixed proper duration $\Delta\tau_{\mathrm{corr}}>0$ satisfying

$$
\Delta t_L(r_H+h)\sim
\begin{cases}
\Delta\tau_{\mathrm{corr}}/\sqrt{f'(r_+)h},&r_H=r_+,\quad M>M_e,\\
\Delta\tau_{\mathrm{corr}}\sqrt{3/A}/h,&r_H=r_e,\quad M=M_e
\end{cases}
\qquad(h\downarrow0).
$$

### 24.3.4.1 Proof: Horizon Multiplicity and Stationary Latency {#24.3.4.1}

:::tip[**Horizon Classification and Clock Rates via Factorization of the Lapse Squared**]
:::

**I. Positive roots**

Write $f=N/D$ with $D=r^3+2G_NM/A>0$ and $N=r^3-2G_NM(r^2-A^{-1})$ for the matched exterior (**Zero-Surface-Stress Israel Junction** <Ref id="24.3.2" label="§24.3.2" />) of **Matched Horizons and Entropy Capacity** <Ref id="24.3.1" label="§24.3.1" />. At a root the positive quantity $r^3$ equals $2G_NM(r^2-A^{-1})$, requiring $r>A^{-1/2}$. Solving and differentiating on this domain gives

$$
\begin{aligned}
M(r)&=\frac{r^3}{2G_N(r^2-A^{-1})},\\
M'(r)&=\frac{3r^2(r^2-A^{-1})-2r^4}{2G_N(r^2-A^{-1})^2}
=\frac{r^2(r^2-3/A)}{2G_N(r^2-A^{-1})^2}.
\end{aligned}
$$

The left endpoint sends the denominator to zero from above with numerator tending to $A^{-3/2}>0$. At infinity $M(r)=r/[2G_N(1-1/(Ar^2))]\to\infty$. The derivative changes from negative to positive at $r_e=\sqrt{3/A}$. Each strictly monotone branch therefore takes every value above the minimum exactly once. At the minimum,

$$
M_e=\frac{(3/A)^{3/2}}{2G_N(3/A-1/A)}
=\frac{3\sqrt3}{4G_N\sqrt A}
=\frac{9}{8\sqrt{2\pi}}G_N^{-3/2}\epsilon_*^{-1/2},
$$

since $A=8\pi G_N\epsilon_*/3$. In the regular null chart the Killing field $\partial_v$ has norm squared $-f$ and covector $-f\,\mathrm{d}v+\sigma\,\mathrm{d}r$. At a zero it is null and normal to $r=\text{constant}$, identifying a Killing horizon.

**II. Local order of each zero**

At a root $r_H$, $D(r_H)=2G_N M r_H^2$. Since $N(r_H)=0$, the quotient derivative at fixed mass reduces to

$$
f'(r_H)=\frac{3r_H^2-4G_N M r_H}{2G_N M r_H^2}
=\frac{3(r_H^2-A^{-1})}{r_H^3}-\frac2{r_H}
=\frac{1-3/(Ar_H^2)}{r_H}.
$$

This is negative at $r_-$ and positive at $r_+$. At $M_e$ one has $2G_NM_e=3r_e/2$ and $A^{-1}=r_e^2/3$. Expanding the product gives

$$
N=(r-r_e)^2(r+r_e/2)=r^3-\tfrac32r_e r^2+\tfrac12 r_e^3.
$$

Thus the root is exactly double and

$$
\lim_{h\downarrow0}\frac{f(r_e+h)}{h^2}
=\frac{3r_e/2}{r_e^3+r_e^3/2}=\frac1{r_e^2}=\frac A3.
$$

For the simple outer root the derivative definition gives $f(r_++h)/h\to f'(r_+)>0$.

**III. Stationary clocks**

At fixed $r$ and angles in the exterior region $f>0$, the metric gives $\mathrm{d}\tau^2=f\,\mathrm{d}T^2$. Integrating the positive square root at that fixed radius gives $\Delta\tau_{\mathrm{corr}}=\sqrt f\,\Delta t_L$. If $f(r_H+h)/h^j\to C>0$, then

$$
\frac{\Delta t_L(r_H+h)}{\Delta\tau_{\mathrm{corr}} C^{-1/2}h^{-j/2}}
=\sqrt{\frac{C}{f(r_H+h)/h^j}}\longrightarrow1.
$$

For sufficiently small $h>0$, $f(r_H+h)\le2Ch^j$, so any target $L>0$ is exceeded when also $h<[\Delta\tau_{\mathrm{corr}}^2/(2CL^2)]^{1/j}$. The pairs $(j,C)=(1,f'(r_+))$ and $(2,A/3)$ give the stated laws. The observers in the limit occupy distinct stationary worldlines.

Q.E.D.

### 24.3.4.2 Commentary: Stationary and Falling Clocks {#24.3.4.2}

:::info[**Clock Comparison at Simple and Double Horizons**]
:::

Factoring the numerator of the exterior lapse squared divides the parameter space sharply at the extremal threshold $M_e = 3\sqrt{3}/(4G_N\sqrt{A})$ and $r_e = \sqrt{3/A}$ (**Horizon Multiplicity and Stationary Latency** <Ref id="24.3.4" label="§24.3.4" />). Below $M_e$, no Killing horizon forms; above $M_e$, an outer horizon $r_+$ and an inner horizon $r_-$ appear as simple zeros with opposite surface-gravity signs; and precisely at $M_e$, both coalesce into an exact double root where $f(r_e + h) \sim (A/3)h^2$ and static surface gravity vanishes.

This root multiplicity directly governs the operational desynchronization experienced by hovering exterior observers. Holding a local error-correction clock at fixed radius $r_H + h$ requires asymptotic coordinate time $\Delta t_L \propto h^{-1/2}$ outside a simple horizon $r_+$ but a strictly steeper $\Delta t_L \propto h^{-1}$ outside an extremal double horizon $r_e$. Crucially, that divergence belongs exclusively to the family of stationary worldlines resisting infall: the freely falling boundary itself crosses both $r_+$ and $r_-$ at finite proper speed $|\dot{R}| = \sqrt{1 - k}$, highlighting the operational distinction between comoving collapse and distant stationary monitoring.

---

### 24.3.5 Lemma: Calibrated Plaquette Horizon Capacity {#24.3.5}

:::info[**Binary State Capacity via Admissible Face Counts and Area Remainders**]
:::

Let $A_H>0$, $a_f=4\ell_P^2\ln2$, $z=A_H/a_f$ and $N_f$ belong to a specified set of admissible nonnegative integers. For a horizon state supported in dimension at most $2^{N_f}$, entropy is bounded by the binary capacity $C_f$ in natural units, with equality precisely for a maximally mixed full binary space and signed area discrepancy given by

$$
S/k_B\le C_f=N_f\ln2,\qquad
C_f-\frac{A_H}{4\ell_P^2}=(N_f-z)\ln2.
$$

### 24.3.5.1 Proof: Calibrated Plaquette Horizon Capacity {#24.3.5.1}

:::tip[**Entropy Deficit and Rounding Error via Spectral Weights and Neighboring Counts**]
:::

**I. State dependence**

The **Horizon Entropy Bound** <Ref id="16.2.2" label="§16.2.2" /> uses assigned area $N_f a_f$. To identify the equality case, let the $d$ positive eigenvalues be $p_i$ with $\sum_i p_i=1$ and $d\le2^{N_f}$. Strict concavity of $\ln$ gives

$$
\frac S{k_B}=\sum_{i=1}^d p_i\ln\frac1{p_i}
\le\ln\left(\sum_{i=1}^d p_i\frac1{p_i}\right)
=\ln d\le\ln(2^{N_f})=N_f\ln2.
$$

The first equality condition requires all $1/p_i$ equal, hence $p_i=1/d$. The second requires $d=2^{N_f}$. Independent fair bits realize both by **Calibrated Horizon Plaquette Entropy** <Ref id="16.2.7" label="§16.2.7" />.

**II. Assigned and geometric areas**

The **Geometric Tiling Factor of Trapped Surfaces** <Ref id="16.2.6" label="§16.2.6" /> assigns $a_f$ to each face. Since $z\ln2=A_H\ln2/(4\ell_P^2\ln2)=A_H/(4\ell_P^2)$, subtraction separates the errors,

$$
\frac S{k_B}-\frac{A_H}{4\ell_P^2}
=(N_f-z)\ln2-\left(C_f-\frac S{k_B}\right).
$$

Only the first term depends solely on the count. If $a\le z\le b$ are adjacent admissible counts, choosing the nearer gives
$|N_f-z|=\min(z-a,b-z)\le[(z-a)+(b-z)]/2=(b-a)/2$.
If exceeding the area is forbidden, the largest feasible count is $a$ for $z<b$, so $0\le z-N_f<b-a$ there. At $z=b$ the count $b$ fits exactly. With all nonnegative integers allowed the step is one, giving nearest error at most $\ln2/2$ in capacity and downward deficit strictly below $\ln2$.

**III. Spherical triangulations**

For a closed simplicial sphere with $E_s$ edges each triangular face contributes three incidences and each edge receives two. Thus $3N_f=2E_s$, forcing even $N_f$. A face needs three distinct neighbors along its edges since two distinct simplices cannot share two edges. Hence at least four faces are necessary. The tetrahedron realizes four. If a sphere realizes $4+2j$ faces, placing a vertex inside one face and joining it to its three corners replaces one disk by three triangles with the same boundary. The new sphere has $4+2j-1+3=4+2(j+1)$ faces. Induction realizes every even count from four when only combinatorial triangulability is required.

For $z\ge4$ the step is therefore two, so nearest rounding costs at most $\ln2$ and downward rounding loses less than $2\ln2$. For $0<z<4$ the nearest count is four with excess $(4-z)\ln2$ and no downward choice exists. Additional geometric restrictions require the actual admissible gaps. None of these estimates bounds the state deficit by the rounding error.

Q.E.D.

### 24.3.5.2 Commentary: Area Calibration and State Choice {#24.3.5.2}

:::info[**Binary Capacity and the Entropy of a Horizon State**]
:::

Connecting geometric horizon area $A_H = 4\pi r_H^2$ to microscopic statistical entropy requires separating two independent contributions that are often conflated in discrete quantum gravity (**Calibrated Plaquette Horizon Capacity** <Ref id="24.3.5" label="§24.3.5" />). Under Chapter 16's area quantum $a_f = 4\ell_P^2\ln 2$ (**Geometric Tiling Factor of Trapped Surfaces** <Ref id="16.2.6" label="§16.2.6" />), the difference between physical von Neumann entropy $S/k_B$ and the Bekenstein-Hawking benchmark $A_H/(4\ell_P^2)$ splits cleanly into a geometric counting remainder $(N_f - z)\ln 2$ and a nonnegative state deficit $C_f - S/k_B$.

On a closed simplicial sphere, Euler incidence ($3N_f = 2E_s$) restricts admissible face counts to even integers $N_f \ge 4$, bounding nearest-count rounding error by $\ln 2$ and no-excess downward rounding by $2\ln 2$ for $z \ge 4$. Even when the discrete tiling matches $A_H$ closely, however, actual horizon entropy achieves the capacity ceiling $N_f\ln 2$ if and only if the horizon occupies the maximally mixed state across all $2^{N_f}$ binary configurations (**Calibrated Horizon Plaquette Entropy** <Ref id="16.2.7" label="§16.2.7" />). Freezing even a single boundary plaquette deducts a full bit independently of tiling resolution, proving that stationary latency divergence and geometric area calibration cannot by themselves fix the microscopic horizon state.

---

### 24.3.6 Proof: Matched Horizons and Entropy Capacity {#24.3.6}

:::tip[**Exposure of the Outer Horizon via the Boundary Trajectory and Static Continuation**]
:::

**I. Matched source**

The identity $\lambda B(r/R_c)=A r^2 R_c^3/(r^3+R_c^3)=2G_N M r^2/(r^3+R_c^3)$ puts the prescribed metric in the form required by **Zero-Surface-Stress Israel Junction** <Ref id="24.3.2" label="§24.3.2" />. Both fundamental forms agree. The radial pressure provides a separate consistency check. On the boundary $y=R_c^3/R^3$ has the same value on each side, so **Bianchi Closure for Running Coupling** <Ref id="24.2.5" label="§24.2.5" /> and **Anisotropic Stress and Energy Conditions** <Ref id="24.3.3" label="§24.3.3" /> give

$$
P_{\rm in}=-\epsilon_*\frac{y^2}{(1+y)^2}=-\epsilon_e=P_r.
$$

Indeed the exterior radial stress tensor restricted to the radial plane is $-\epsilon_e$ times its metric, so contraction with the moving unit normal gives $-\epsilon_e n^2=-\epsilon_e$. The same lemma bounds the independent central curvature components of the continuation.

**II. Location relative to the ball**

By **Horizon Multiplicity and Stationary Latency** <Ref id="24.3.4" label="§24.3.4" /> the zeros exist exactly for $M\ge M_e$. To locate them relative to the trajectory, put $b=\sqrt[3]{2}$. The sign of $B'(x)=x(2-x^3)/(1+x^3)^2$ makes $f$ strictly decreasing up to $bR_c$ and strictly increasing afterwards. The two turning radii straddle $bR_c$ by **Closed-Form Homogeneous Turnaround** <Ref id="24.2.6" label="§24.2.6" />. At each turn $f=1-k>0$. For two simple roots the minimum is negative, so the ordering is

$$
R_{\min}<r_-<bR_c<r_+<R_0.
$$

For a double root the minimum is zero and $R_{\min}<bR_c=r_e<R_0$. The contracting boundary therefore crosses each available root with $\dot R=-\sqrt{1-k}$, leaving the outer radius in the exterior once $R<r_H$. Before the first crossing the formal outer root lies inside the ball. This local analysis neither selects a global continuation of the outgoing branch nor proves stability of an inner horizon or geodesic completeness.

**III. Clock and state observables**

In the exposed stationary region the simple and double expansions yield, respectively,
$\sqrt h\,\Delta t_L\to\Delta\tau_{\mathrm{corr}}/\sqrt{f'(r_+)}$ and $h\,\Delta t_L\to r_e\Delta\tau_{\mathrm{corr}}$. Both limits are positive. At the root the spherical area element is $r_H^2\sin\theta\,\mathrm{d}\theta\,\mathrm{d}\phi$, so $A_H=2\pi r_H^2[-\cos\theta]_0^\pi=4\pi r_H^2$. Applying **Calibrated Plaquette Horizon Capacity** <Ref id="24.3.5" label="§24.3.5" /> to this area gives the claimed upper bound with signed remainder. The clock calculation supplies neither the face area nor the state weights.

Q.E.D.

### 24.3.6.1 Example: Two Crossings and a Binary Capacity Gap {#24.3.6.1}

:::tip[**Exact Horizon Radii and a State Deficit via a Factorable Mass Choice**]
:::

**I. Boundary data**

In units with $A=G_N=1$ choose $M=4/3$ and release the ball at $R_0=4$. Then $R_c^3=8/3$, $x_0^3=64/(8/3)=24>2$ and the rest condition fixes

$$
k=1-f(4)=\frac{(8/3)16}{64+8/3}=\frac{128}{200}=\frac{16}{25}.
$$

The release is admissible since $0<16/25<1$. Multiplying the numerator and denominator of $f$ by three gives

$$
f(r)=\frac{3r^3-8r^2+8}{3r^3+8}
=\frac{(r-2)(3r^2-2r-4)}{3r^3+8}.
$$

The remaining roots are $(2\pm\sqrt{4+48})/6=(1\pm\sqrt{13})/3$. Since $1<\sqrt{13}<5$, one is negative and the other lies strictly between zero and two. The boundary crosses the outer root at two and the inner root at $(1+\sqrt{13})/3$ during contraction. At either crossing its proper radial speed is $\sqrt{1-16/25}=3/5$.

**II. Stationary comparison**

At the outer root $f'(2)=(1-3/4)/2=1/8$ (**Horizon Multiplicity and Stationary Latency** <Ref id="24.3.4" label="§24.3.4" />). Thus a stationary observer at $2+h$ requires coordinate time asymptotic to $\Delta\tau_{\mathrm{corr}}\sqrt{8/h}$ for one local correction. The finite crossing speed and divergent stationary time refer to different observers. On the boundary the proper time per unit radial displacement tends to $1/|\dot R|=5/3$. For a stationary observer the radial displacement is identically zero.

**III. Face and state deficits**

To illustrate the separate calibration, choose $\ell_P^2=4\pi/(9\ln2)$ in these length units. The geometric area is $4\pi\cdot2^2=16\pi$, so $z=16\pi/[4(4\pi/(9\ln2))\ln2]=9$. With a closed simplicial sphere and no area excess, the largest admissible count is eight. Its capacity falls short of the geometric comparison by $(9-8)\ln2=\ln2$.

Suppose the first face is fixed and the other seven faces are independent and fair. Each allowed string has weight $2^{-7}$ and the number of such strings is $1\cdot2^7$. The entropy is therefore $-2^7\,2^{-7}\ln(2^{-7})=7\ln2$ in natural units. The missing face and the fixed face each account for one of the two missing bits relative to the continuous area comparison.

### 24.3.6.2 Calculation: Simple and Double Horizon Clock Rates {#24.3.6.2}

:::note[**Latency Scaling via Direct Evaluation of the Exterior Metric**]
:::

Verification of **Matched Horizons and Entropy Capacity** <Ref id="24.3.6" label="§24.3.6" /> is based on the following protocols:

1.  **Initialization:** Set $A=G_N=\Delta\tau_{\mathrm{corr}}=1$ for the exterior horizons of **Matched Horizons and Entropy Capacity** <Ref id="24.3.1" label="§24.3.1" />. The simple case has $(M,r_H)=(4/3,2)$ and the double case has $(M,r_H)=(3\sqrt3/4,\sqrt3)$. The dimensional mass coefficient is $M_e/\sqrt{8\pi/3}$ in these units.
2.  **Execution:** Evaluate $1-2Mr^2/(r^3+2M)$ directly with 60 decimal digits at $r=r_H+h$. Multiplication of its inverse square root by $\sqrt h$ or $h$ tests the two powers without using a factored expression near the double zero.
3.  **Metric:** The absolute errors relative to $\sqrt8$ and $\sqrt3$ must decrease on the sampled offsets and finish below $10^{-7}$. The printed mass coefficient uses the standard library value of $\pi$.

```python
# §24.3.6.2  -  Simple and Double Horizon Clock Rates
from decimal import Decimal as D, getcontext
from math import pi, sqrt

getcontext().prec = 60
re = D(3).sqrt()
me = 3 * re / 4

def latency(mass, radius):
    f = 1 - 2 * mass * radius**2 / (radius**3 + 2 * mass)
    assert f > 0
    return 1 / f.sqrt()

print("§24.3.6.2 Simple and Double Horizon Clock Rates")
print(f"critical mass coefficient: {float(me) / sqrt(8 * pi / 3):.11f}")
print("h       sqrt(h)*simple   h*double")
previous = (D(1), D(1))
for j in (2, 4, 6, 8):
    h = D(10) ** (-j)
    simple = h.sqrt() * latency(D(4) / 3, 2 + h)
    double = h * latency(me, re + h)
    errors = (abs(simple - D(8).sqrt()), abs(double - re))
    assert all(a < b for a, b in zip(errors, previous))
    print(f"1e-{j:02d}   {simple:.10f}     {double:.10f}")
    previous = errors
assert max(previous) < D("1e-7")
print("status: pass")
```

**Simulation Results:**
```text
§24.3.6.2 Simple and Double Horizon Clock Rates
critical mass coefficient: 0.44881006545
h       sqrt(h)*simple   h*double
1e-02   2.8093673985     1.7387366331
1e-04   2.8282327097     1.7321174762
1e-06   2.8284251802     1.7320514742
1e-08   2.8284271053     1.7320508142
status: pass
```

---

### 24.3.Z Implications and Synthesis {#24.3.Z}

:::note[**Matched Exterior, Horizons, and Entropy Capacity Synthesis**]
:::

Joining the rebounding squared-reciprocal interior onto its matched spherical exterior completes the classical horizon geometry and discrete capacity accounting of gravitational collapse (**Matched Horizons and Entropy Capacity** <Ref id="24.3.1" label="§24.3.1" />). Regular Eddington-Finkelstein null charts certify exact continuity of the induced metric and extrinsic curvature across $R(t)$ through every horizon crossing with zero Israel surface stress (**Zero-Surface-Stress Israel Junction** <Ref id="24.3.2" label="§24.3.2" />). Evaluating the exterior Einstein equations confirms bounded central curvature ($\mathcal{R}/A \to 12$ and finite orthonormal tidal components) while proving that the anisotropic exterior stress satisfies the radial null condition with equality yet violates the dominant energy condition throughout $y < 1/2$ (**Anisotropic Stress and Energy Conditions** <Ref id="24.3.3" label="§24.3.3" />).

Analyzing the roots of $f(r)$ establishes the exact extremal horizon threshold $r_e = \sqrt{3/A}$, $M_e = 3\sqrt{3}/(4G_N\sqrt{A}) \approx 0.44881006545\,G_N^{-3/2}\epsilon_*^{-1/2}$ separating horizonless bounces, extremal double horizons, and two-horizon black holes ($R_{\min} < r_- < \sqrt[3]{2}\,R_c < r_+ < R_0$), and proves that stationary exterior correction latency diverges as $h^{-1/2}$ at a simple outer horizon and as $h^{-1}$ at an extremal double horizon (**Horizon Multiplicity and Stationary Latency** <Ref id="24.3.4" label="§24.3.4" />). Pairing the horizon area $A_H = 4\pi r_H^2$ with Chapter 16's calibrated binary plaquettes ($a_f = 4\ell_P^2\ln 2$) isolates simplicial triangulation remainders ($N_f \in 2\mathbb{Z}_{\ge 2}$) cleanly from the state-dependent entropy deficit $C_f - S/k_B$ (**Calibrated Plaquette Horizon Capacity** <Ref id="24.3.5" label="§24.3.5" />).

With the outer horizon's surface gravity vanishing at the finite extremal mass $M_e$ rather than diverging as $M \downarrow 0$, semiclassical black hole evaporation on this matched exterior departs sharply from the singular Schwarzschild $2/3$-power law. How does thermal luminosity evolve as $M(t)$ approaches $M_e$, how does the modified exterior change the horizon first law, and when can an entropy crossing occur? We establish the near-extremal evaporation law in the following section.

---

## 24.4 Near-Extremal Evaporation and Horizon Entropy Crossing {#24.4}

In classical Schwarzschild black hole thermodynamics, thermal evaporation accelerates as the horizon shrinks. Because Hawking temperature scales inversely with mass ($T_S \propto M_S^{-1}$), luminosity diverges as $M_S^{-2}$, driving the area to zero in finite time along $A_S(t)/A_S(0) = (1 - t/t_{\mathrm{evap}})^{2/3}$ and forcing every finite-weight radiation entropy curve to cross the vanishing horizon capacity before the endpoint. Replacing the singular Schwarzschild interior with the matched regular exterior alters that thermal evolution fundamentally, because the outer horizon temperature vanishes at the finite extremal threshold $M_e = 3r_e/(4G_N)$ instead of diverging at zero mass.

Extrapolating Schwarzschild evaporation formulas onto a regular exterior creates two immediate inconsistencies. First, assuming finite-time evaporation to zero area ignores the vanishing surface gravity at $r_e = \sqrt{3/A}$, which throttles thermal emission long before the horizon disappears. Second, copying the standard Schwarzschild thermodynamic identity $\mathrm{d}M = T_+\,\mathrm{d}S_A$ overlooks the metric-dependent mass variation of the regular core scale $R_c^3 = 2G_N M/A$, decoupling the continuous area functional $S_A = \pi r_+^2/G_N$ from the integrated thermal energy loss $-\dot{M}/T_+$.

We resolve the quasistatic evaporation dynamics of the matched regular exterior directly. Differentiating the exterior lapse at fixed mass fixes the exact Euclidean horizon temperature $T_+ = [1 - 3/(Ar_+^2)]/(4\pi r_+)$ alongside the modified area response $T_+(\mathrm{d}S_A/\mathrm{d}M) = (1 - 1/(Ar_+^2))^2$. Integrating the Stefan-Boltzmann luminosity law $-\dot{M} = \sigma(M)A_H T_+^4$ proves that excess mass decays strictly as $\Delta(t) = M(t) - M_e = \Theta(t^{-1})$ and normalized horizon area approaches $x_e = r_e^2/r_{+,0}^2$ as $\Theta(t^{-1/2})$ without ever reaching extremality in finite time, restricting finite-time intersection of the stipulated entropy branches $b(1-x)$ and $x$ strictly to initial horizons satisfying $x_e < b/(1+b)$.

---

### 24.4.1 Theorem: Extremal Approach and Entropy Crossing {#24.4.1}

:::info[**Asymptotic Extremal Evaporation and Horizon Entropy Crossing via Quasistatic Luminosity**]
:::

Let $c=\hbar=k_B=1$ and fix $A,G_N>0$ in the exterior family of **Matched Horizons and Entropy Capacity** <Ref id="24.3.1" label="§24.3.1" />, with outer radius $r_+(M)$, extremal radius $r_e=\sqrt{3/A}$ and threshold mass $M_e=3r_e/(4G_N)$. Assume the inverse regular Euclidean period sets the temperature $T_+$ of each simple outer horizon and the mass evolves in asymptotic time $t$ with continuous $0<\sigma_-\le\sigma(M)\le\sigma_+<\infty$ on $(M_e,M_0]$ according to

$$
M(0)=M_0>M_e,\qquad
-\dot M=\sigma(M)A_H T_+^4,\qquad
A_H=4\pi r_+^2,\qquad x=\frac{A_H}{A_{H,0}}.
$$

Then $\Delta(t)=M(t)-M_e$ is positive for every finite $t\ge0$ and satisfies $\Delta(t)=\Theta(t^{-1})$ as $t\to\infty$, while the stipulated normalized entropy branches $b(1-x)$ and $x$ for fixed $b>0$ cross at a unique finite time exactly when

$$
x_e=\frac{r_e^2}{r_{+,0}^2}<\frac{b}{1+b},\qquad r_{+,0}=r_+(M_0).
$$

### 24.4.1.1 Commentary: Argument Outline {#24.4.1.1}

:::tip[**Structure of the Evaporation Argument via Surface Temperature, Mass Loss and Attainable Areas**]
:::

The proof proceeds by construction. The outer horizon mass curve has a quadratic minimum where the temperature has a simple zero as a function of radius. Their ratio determines the leading power of the luminosity in the excess mass. Integrating the resulting bounds determines which areas the solution reaches in finite time. The crossing test in **Extremal Approach and Entropy Crossing** <Ref id="24.4.1" label="§24.4.1" /> then compares the branch intersection with that range.

```text
• 24.4.1 Theorem Extremal Approach and Entropy Crossing  [by construction]
│
├── 24.4.2 Lemma: Surface Temperature and Modified First Law
│   ├── 24.4.2.1 Proof: Surface Temperature and Modified First Law
│   └── 24.4.2.2 Commentary: Area Response and Energy Loss
│
├── 24.4.3 Lemma: Inverse-Time Decay of Excess Mass
│   ├── 24.4.3.1 Proof: Inverse-Time Decay of Excess Mass
│   └── 24.4.3.2 Commentary: Approach to the Limiting Mass
│
├── 24.4.4 Lemma: Restricted Entropy Crossing Condition
│   ├── 24.4.4.1 Proof: Restricted Entropy Crossing Condition
│   └── 24.4.4.2 Commentary: Entropy Branches and Recovery
│
└── 24.4.5 Proof: Extremal Approach and Entropy Crossing
    ├── 24.4.5.1 Example: Three Outcomes at Fixed Branch Weight
    └── 24.4.5.2 Calculation: Near-Extremal Luminosity Coefficient
```

---

### 24.4.2 Lemma: Surface Temperature and Modified First Law {#24.4.2}

:::info[**Temperature and the Area Differential via the Regular Exterior Horizon Curve**]
:::

Let $r=r_+(M)>r_e$ on the outer branch of **Horizon Multiplicity and Stationary Latency** <Ref id="24.3.4" label="§24.3.4" /> with fixed $A,G_N$, inverse-period temperature and continuous area functional $S_A=\pi r^2/G_N$. The temperature and its area response satisfy

$$
\begin{aligned}
T_+&=\frac{1-3/(Ar^2)}{4\pi r},&
T_+\frac{\mathrm{d}S_A}{\mathrm{d}M}
&=\left(1-\frac{1}{Ar^2}\right)^2,\\
\lim_{M\downarrow M_e}\frac{T_+}{\sqrt{M-M_e}}
&=\frac{1}{2\pi r_e^2}\sqrt{\frac{8G_N r_e}{9}}.
\end{aligned}
$$

### 24.4.2.1 Proof: Surface Temperature and Modified First Law {#24.4.2.1}

:::tip[**Simple-Root Period and Quadratic Mass Gap via Separate Radial Derivatives**]
:::

**I. Fixed-mass derivative**

Use $s$ for the radial coordinate of a single static exterior. Holding $M$ fixed in $f(s;M)$ keeps $R_c^3=2G_NM/A$ fixed. At $s=r$ the numerator vanishes, so differentiation of the quotient gives

$$
\begin{aligned}
f(s;M)&=\frac{s^3-2G_NM(s^2-A^{-1})}{s^3+2G_NM/A},\\
d_+&=\partial_s f(r;M)
=\frac{3r^2-4G_N M r}{2G_N M r^2}
=\frac{3}{2G_NM}-\frac2r.
\end{aligned}
$$

The denominator at the root is $2G_N M r^2$ by the vanishing numerator. Only now use $2G_NM=r^3/(r^2-A^{-1})$. This yields $d_+=3(r^2-A^{-1})/r^3-2/r=(r^2-r_e^2)/r^3>0$. Differentiating $f(r;M(r))=0$ along the mass curve instead would include the term $\partial_M f\,M'(r)$ and give zero for the sum.

**II. Euclidean period**

In the Euclidean radial plane the squared line element is $f\,\mathrm{d}\tau_E^2+\mathrm{d}s^2/f$. Write $h=s-r=d_+\rho^2/4$ for $\rho>0$. As $f(r+h;M)=d_+h+O(h^2)$,

$$
\begin{aligned}
f&=\tfrac14 d_+^2\rho^2[1+O(\rho^2)],\\
\frac{\mathrm{d}s^2}{f}
&=\frac{(d_+\rho/2)^2}{(d_+^2\rho^2/4)[1+O(\rho^2)]}\,\mathrm{d}\rho^2
=[1+O(\rho^2)]\,\mathrm{d}\rho^2.
\end{aligned}
$$

The proper distance to the origin is $\int_0^\rho[1+O(u^2)]\,\mathrm{d}u=\rho+O(\rho^3)$. A period $\beta$ gives circumference $\beta\sqrt f=\beta d_+\rho/2+O(\rho^3)$. A regular origin requires the limiting ratio $\beta d_+/2=2\pi$, hence $\beta=4\pi/d_+$ and

$$
T_+=\beta^{-1}=\frac{r^2-r_e^2}{4\pi r^3}.
$$

The period argument uses a simple zero. The temperature at the endpoint below is a one-sided limit of this family.

**III. Area response along the family**

Now vary $M$ through static solutions. The outer derivative $M'(r)=r^2(r^2-r_e^2)/[2G_N(r^2-A^{-1})^2]$ is positive, so the inverse derivative exists. Since $\mathrm{d}S_A/\mathrm{d}r=2\pi r/G_N$,

$$
\begin{aligned}
T_+\frac{\mathrm{d}S_A}{\mathrm{d}M}
&=\frac{r^2-r_e^2}{4\pi r^3}
\frac{2\pi r}{G_N}
\frac{2G_N(r^2-A^{-1})^2}{r^2(r^2-r_e^2)}\\
&=\frac{(r^2-A^{-1})^2}{r^4}
=\left(1-\frac1{Ar^2}\right)^2.
\end{aligned}
$$

The factor is strictly less than one at finite radius and tends to $(1-1/3)^2=4/9$ at the threshold. Thus identifying $\mathrm{d}M$ with $T_+\,\mathrm{d}S_A$ would omit a mass-dependent factor.

**IV. Exact excess mass**

Using $A^{-1}=r_e^2/3$ and $2G_NM_e=3r_e/2$ gives

$$
\begin{aligned}
\Delta&=\frac{r^3-(3r_e/2)(r^2-r_e^2/3)}{2G_N(r^2-r_e^2/3)}\\
&=\frac{r^3-(3r_e/2)r^2+r_e^3/2}{2G_N(r^2-r_e^2/3)}
=(r-r_e)^2\frac{r+r_e/2}{2G_N(r^2-r_e^2/3)}.
\end{aligned}
$$

The strictly increasing outer branch has $r\downarrow r_e$ as $M\downarrow M_e$. Since $r-r_e>0$, the two relevant quotients satisfy

$$
\begin{aligned}
\frac{\Delta}{(r-r_e)^2}&\longrightarrow
\frac{3r_e/2}{2G_N(2r_e^2/3)}=\frac9{8G_Nr_e},\\
\frac{T_+}{r-r_e}&=\frac{r+r_e}{4\pi r^3}
\longrightarrow\frac{2r_e}{4\pi r_e^3}=\frac1{2\pi r_e^2}.
\end{aligned}
$$

Dividing the second quotient by the positive square root of the first yields the stated limit. Its strict positivity gives $T_+\asymp\sqrt\Delta$ on the matched exterior (**Matched Horizons and Entropy Capacity** <Ref id="24.3.1" label="§24.3.1" />) for **Extremal Approach and Entropy Crossing** <Ref id="24.4.1" label="§24.4.1" />.

Q.E.D.

### 24.4.2.2 Commentary: Area Response and Energy Loss {#24.4.2.2}

:::info[**Mass Variation and the Continuous Area Functional**]
:::

Separating radial differentiation at fixed mass from differentiation along the static horizon family exposes the exact thermodynamics of the regular exterior (**Surface Temperature and Modified First Law** <Ref id="24.4.2" label="§24.4.2" />). Holding $M$ fixed in $f(s; M)$ isolates the true surface gravity $d_+ = (r^2 - r_e^2)/r^3$ that removes the Euclidean conical singularity and fixes the Hawking period $\beta = 4\pi/d_+$, yielding a temperature $T_+$ that vanishes linearly in $r - r_e$ as the outer and inner horizons coalesce. Because the horizon mass curve $M(r)$ has a quadratic minimum at $r_e$, the excess mass scales as $\Delta \propto (r - r_e)^2$, locking the near-extremal temperature to the square-root law $T_+ \asymp \sqrt{M - M_e}$.

Evaluating the change of the continuous area functional $S_A = \pi r^2/G_N$ across the static family simultaneously uncovers a sharp departure from vacuum General Relativity. Because the regular exterior carries an anisotropic mass-dependent stress profile through $R_c^3 = 2G_N M/A$, varying $M$ modifies the exterior matter distribution alongside the horizon radius, introducing the factor $T_+(\mathrm{d}S_A/\mathrm{d}M) = (1 - 1/(Ar^2))^2 < 1$ that falls to $4/9$ at the extremal threshold. Any thermodynamic budget that equates $-\dot{M}/T_+$ directly to $-\dot{S}_A$ omits this mass-dependent correction and overestimates the rate of area loss throughout the evaporation trajectory.

---

### 24.4.3 Lemma: Inverse-Time Decay of Excess Mass {#24.4.3}

:::info[**Asymptotic Approach to Extremality via Two-Sided Luminosity Bounds**]
:::

Assume the quasistatic mass law and coefficient bounds of **Extremal Approach and Entropy Crossing** <Ref id="24.4.1" label="§24.4.1" />. The solution is unique for all $t\ge0$ with $\Delta(t)>0$, and there are constants $0<c_1\le c_2<\infty$ such that

$$
\begin{aligned}
\lim_{M\downarrow M_e}\frac{4\pi r_+^2 T_+^4}{(M-M_e)^2}
&=\frac{16G_N^2}{81\pi^3 r_e^4},\\
\frac1{\Delta(0)^{-1}+c_2t}
&\le\Delta(t)\le\frac1{\Delta(0)^{-1}+c_1t}.
\end{aligned}
$$

### 24.4.3.1 Proof: Inverse-Time Decay of Excess Mass {#24.4.3.1}

:::tip[**Global Mass Evolution via the Inverse Elapsed-Time Integral**]
:::

**I. Luminosity coefficient**

Set $Q(M)=4\pi r_+^2 T_+^4/\Delta^2$ for $\Delta=M-M_e>0$. By **Surface Temperature and Modified First Law** <Ref id="24.4.2" label="§24.4.2" />,

$$
\begin{aligned}
Q_e&=\lim_{M\downarrow M_e}4\pi r_+^2\left(\frac{T_+}{\sqrt\Delta}\right)^4\\
&=\frac{4\pi r_e^2}{16\pi^4 r_e^8}
\frac{64G_N^2r_e^2}{81}
=\frac{16G_N^2}{81\pi^3 r_e^4}.
\end{aligned}
$$

The outer radius and temperature are continuous and positive above threshold. Setting $Q(M_e)=Q_e>0$ gives a positive continuous function on $[M_e,M_0]$. It attains a positive minimum $Q_{\min}$ and finite maximum $Q_{\max}$. With $c_1=\sigma_-Q_{\min}$, $c_2=\sigma_+Q_{\max}$ and $L(M)=\sigma(M)Q(M)(M-M_e)^2$, multiplication by the positive factors gives

$$
0<c_1(M-M_e)^2\le L(M)\le c_2(M-M_e)^2.
$$

**II. Elapsed time**

For $M_e<m\le M_0$ the time required to reach mass $m$ is represented by

$$
\mathcal T(m)=\int_m^{M_0}\frac{\mathrm{d}u}{L(u)}.
$$

The integrand is continuous on each such interval. Reciprocal bounds reverse the luminosity inequalities. With $\Delta_0=M_0-M_e$ their common integral factor is

$$
\int_m^{M_0}\frac{\mathrm{d}u}{(u-M_e)^2}
=\left[-\frac1{u-M_e}\right]_m^{M_0}
=\frac1{m-M_e}-\frac1{\Delta_0}.
$$

Consequently

$$
\frac1{c_2}\left(\frac1{m-M_e}-\frac1{\Delta_0}\right)
\le\mathcal T(m)\le
\frac1{c_1}\left(\frac1{m-M_e}-\frac1{\Delta_0}\right).
$$

The lower bound diverges as $m\downarrow M_e$. Since $\mathcal T(M_0)=0$ and $\mathcal T'(m)=-1/L(m)<0$, the time map covers $[0,\infty)$ exactly once. Its inverse $M(t)$ has derivative $1/\mathcal T'(M(t))=-L(M(t))$. Conversely any solution above threshold satisfies $\mathrm{d}\mathcal T(M(t))/\mathrm{d}t=(-1/L)(-L)=1$ and starts at elapsed time zero. It must be this inverse, and continuity precludes reaching $M_e$ at finite time.

**III. Inverse-time law**

At $m=M(t)$ multiply the left bound by $c_2$ and the right bound by $c_1$. Moving the initial term across gives

$$
\Delta_0^{-1}+c_1t\le\Delta(t)^{-1}\le\Delta_0^{-1}+c_2t.
$$

All three quantities are positive, so taking reciprocals gives the claimed two-sided estimate. For $t\ge1/(c_2\Delta_0)$ one has $\Delta_0^{-1}\le c_2t$, whence

$$
\frac1{2c_2t}\le\frac1{\Delta_0^{-1}+c_2t}
\le\Delta(t)\le\frac1{\Delta_0^{-1}+c_1t}\le\frac1{c_1t}.
$$

Thus $\Delta=\Theta(t^{-1})$. The bounds require no limiting value of $\sigma(M)$ at $M_e$.

**IV. Schwarzschild comparison**

For a separate Schwarzschild family let $r_S=2G_NM_S$ and take constant coefficient $\sigma_S>0$. Differentiating $1-2G_NM_S/r$ at fixed mass gives $2G_NM_S/r_S^2=1/(2G_NM_S)$ at the horizon. The simple-root period gives $T_S=1/(8\pi G_NM_S)$. With $A_S=4\pi r_S^2=16\pi G_N^2M_S^2$,

$$
-\dot M_S=\frac{\sigma_S\,16\pi G_N^2M_S^2}{(8\pi G_NM_S)^4}
=\frac{\sigma_S}{256\pi^3G_N^2M_S^2}
=\frac{\alpha_S}{M_S^2},\qquad
\alpha_S=\frac{\sigma_S}{256\pi^3G_N^2}.
$$

The derivative of $M_S^3$ is $3M_S^2\dot M_S=-3\alpha_S$. Integration from zero therefore gives $M_S^3=M_{S,0}^3-3\alpha_S t$. Factoring out $M_{S,0}^3$ and defining $t_{\mathrm{evap}}=M_{S,0}^3/(3\alpha_S)$ yields

$$
\frac{A_S(t)}{A_S(0)}
=\left(\frac{M_S(t)}{M_{S,0}}\right)^2
=\left(\frac{M_S^3(t)}{M_{S,0}^3}\right)^{2/3}
=\left(1-\frac{t}{t_{\mathrm{evap}}}\right)^{2/3}
$$

for $0\le t<t_{\mathrm{evap}}$. This finite endpoint follows from the Schwarzschild inverse-square luminosity, contrasting with the extremal approach of **Extremal Approach and Entropy Crossing** <Ref id="24.4.1" label="§24.4.1" />.

Q.E.D.

### 24.4.3.2 Commentary: Approach to the Limiting Mass {#24.4.3.2}

:::info[**Quasistatic Evolution and the Schwarzschild Comparison**]
:::

Near-extremal throttling transforms black hole evaporation from a finite-time runaway into an eternal asymptotic relaxation (**Inverse-Time Decay of Excess Mass** <Ref id="24.4.3" label="§24.4.3" />). Substituting $T_+ \asymp \sqrt{\Delta}$ into the Stefan-Boltzmann luminosity law $-\dot{M} = \sigma(M)4\pi r_+^2 T_+^4$ drives the radiated power down quadratically as $\Delta^2$, with exact universal geometric coefficient $Q_e = 16G_N^2/(81\pi^3 r_e^4)$. Because the elapsed-time integral $\int_m^{M_0} \mathrm{d}u / L(u)$ diverges like $(m - M_e)^{-1}$ at the lower limit, the evaporating horizon loses excess mass as $\Delta(t) = \Theta(t^{-1})$ and can never attain $M_e$ in finite asymptotic time under any bounded positive greybody profile $\sigma(M)$.

Contrasting this law directly against the vacuum Schwarzschild benchmark clarifies how sensitive the evaporation endpoint is to interior regularity. On a Schwarzschild background, $T_S \propto M_S^{-1}$ drives $-\dot{M}_S \propto M_S^{-2}$, shrinking the horizon area to zero along $(1 - t/t_{\mathrm{evap}})^{2/3}$ in finite lifetime $t_{\mathrm{evap}}$. On the matched regular exterior, the finite extremal floor $r_e$ removes the temperature divergence completely, stretching the area decay into a slow $x(t) - x_e = \Theta(t^{-1/2})$ tail that leaves no finite evaporation lifetime against which to rescale the crossing epoch.

---

### 24.4.4 Lemma: Restricted Entropy Crossing Condition {#24.4.4}

:::info[**Finite Branch Intersection via the Attainable Area Interval**]
:::

Let $x(t)$ be continuous and strictly decreasing from $x(0)=1$ to a limit $0<x_e<1$ as $t\to\infty$, and let $b>0$. The branches $s_1=b(1-x)$ and $s_2=x$ have a unique finite crossing exactly for $x_e<x_{\mathrm{cross}}=b/(1+b)$, with asymptotic contact at $x_e=x_{\mathrm{cross}}$ and limiting minimum $\min\{b(1-x_e),x_e\}$ in all cases.

### 24.4.4.1 Proof: Restricted Entropy Crossing Condition {#24.4.4.1}

:::tip[**Crossing, Contact and Separation via the Signed Branch Difference**]
:::

**I. Reachable values**

For every finite $t$ and $u>t$, monotonicity gives $x_e\le x(u)<x(t)$. Conversely for any $z$ strictly between $x_e$ and one, convergence gives a finite $u$ with $x(u)-x_e<(z-x_e)/2$, hence $x(u)<(z+x_e)/2<z$. Continuity on $[0,u]$ supplies a time with $x=z$, and strict decrease ensures uniqueness. Including $x(0)=1$ gives the range $(x_e,1]$.

**II. Sign and crossing**

The difference factors as

$$
s_1-s_2=b-bx-x=b-(1+b)x=(1+b)(x_{\mathrm{cross}}-x),\qquad
x_{\mathrm{cross}}=\frac b{1+b}=1-\frac1{1+b}.
$$

Since $0<x_{\mathrm{cross}}<1$, equality occurs at finite time exactly when $x_{\mathrm{cross}}>x_e$. In that case $x>x_{\mathrm{cross}}$ before the crossing, so $s_1<s_2$ and the minimum increases with decreasing $x$. Afterwards $x<x_{\mathrm{cross}}$, so $s_2<s_1$ and the minimum decreases. At the intersection both values are $b[1-b/(1+b)]=b/(1+b)$.

**III. Limiting alternatives**

If $x_e=x_{\mathrm{cross}}$, the difference is strictly negative for every finite time and tends to zero. If $x_e>x_{\mathrm{cross}}$, the separation $s_2-s_1=(1+b)(x-x_{\mathrm{cross}})$ is bounded below by $(1+b)(x_e-x_{\mathrm{cross}})>0$. In both cases the minimum stays on $s_1$ and tends to $b(1-x_e)$. In the crossing case it tends to $x_e$. The difference at the endpoint has sign determined by $x_{\mathrm{cross}}-x_e$, so these three limits equal $\min\{b(1-x_e),x_e\}>0$ along **Inverse-Time Decay of Excess Mass** <Ref id="24.4.3" label="§24.4.3" /> in **Extremal Approach and Entropy Crossing** <Ref id="24.4.1" label="§24.4.1" />.

Q.E.D.

### 24.4.4.2 Commentary: Entropy Branches and Recovery {#24.4.4.2}

:::info[**Area-Based Entropy Comparisons and the Choice of Radiation State**]
:::

Replacing a zero-area endpoint with a strictly positive limiting area fraction $x_e = r_e^2/r_{+,0}^2$ changes the qualitative geometry of the Page-curve crossing (**Restricted Entropy Crossing Condition** <Ref id="24.4.4" label="§24.4.4" />). Because $x(t)$ sweeps only the half-open interval $(x_e, 1]$ over all finite times $t \ge 0$, the rising branch $s_1 = b(1-x)$ intersects the falling capacity branch $s_2 = x$ if and only if the initial black hole starts sufficiently far above extremality that $x_e < b/(1+b)$. Near-extremal black holes with $x_e > b/(1+b)$ remain permanently separated ($s_1 < s_2$), while critical initial data $x_e = b/(1+b)$ exhibit asymptotic contact as $t \to \infty$ with no finite turnover.

Even when a finite crossing does occur, the limiting minimum $\min\{b(1 - x_e), x_e\}$ stays strictly positive rather than returning to zero. Together with the modified first-law inequality $-b\dot{S}_A < b(-\dot{M})/T_+$, this positive floor demonstrates cleanly that comparing two continuous area-based curves cannot establish either final radiation purity or faithful quantum state recovery. Assessing whether quantum information entangled with an external reference actually survives horizon dynamics requires an explicit unitary channel on the discrete graph cut rather than a semiclassical area comparison.

---

### 24.4.5 Proof: Extremal Approach and Entropy Crossing {#24.4.5}

:::tip[**Horizon Area Evolution and Entropy Intersection via the Outer Mass Branch**]
:::

**I. Evolution along the outer branch**

At fixed $A$ the scale $R_c^3=2G_NM/A$ varies with the mass. The quasistatic hypothesis samples a succession of static exteriors. The junction for a single conserved dust ball does not prescribe that evolution. By **Surface Temperature and Modified First Law** <Ref id="24.4.2" label="§24.4.2" /> the temperature is positive for every $M>M_e$ and tends to zero as $\sqrt{M-M_e}$ times a positive constant. Thus the luminosity in **Inverse-Time Decay of Excess Mass** <Ref id="24.4.3" label="§24.4.3" /> is strictly positive on the open branch. The unique solution decreases strictly, has positive excess mass at finite time and obeys $\Delta(t)=\Theta(t^{-1})$.

**II. Range of the area**

The horizon mass derivative on $r>r_e$ is positive. Along the solution this gives

$$
\dot r_+=\frac{\dot M}{M'(r_+)}<0,\qquad
x(t)=\frac{4\pi r_+^2(t)}{4\pi r_{+,0}^2},\qquad
\dot x=\frac{2r_+\dot r_+}{r_{+,0}^2}<0.
$$

Continuity of the inverse outer branch down to its minimum gives $r_+\to r_e$ as $\Delta\downarrow0$. In fact the exact gap factorization gives

$$
\frac{x-x_e}{\sqrt\Delta}
=\frac{r_++r_e}{r_{+,0}^2}\frac{r_+-r_e}{\sqrt\Delta}
\longrightarrow\frac{2r_e}{r_{+,0}^2}\sqrt{\frac{8G_Nr_e}{9}}>0.
$$

The mass bounds give $(2c_2t)^{-1/2}\le\sqrt\Delta\le(c_1t)^{-1/2}$ for sufficiently large $t$. The positive limit bounds the displayed quotient between half and twice its limit eventually. Hence $x-x_e=\Theta(t^{-1/2})$, with $0<x_e<1$ because $0<r_e<r_{+,0}$. The endpoint remains excluded at every finite time.

**III. Branch interpretation and crossing time**

The continuous area functional has $S_A/S_{A,0}=x$. The face-count remainder and the state deficit in **Calibrated Plaquette Horizon Capacity** <Ref id="24.3.5" label="§24.3.5" /> are absent from this continuous comparison. To see why the other branch needs a separate assumption, suppose an emitted entropy flux were assigned the value $b(-\dot M)/T_+$. The actual rate of decrease of the area functional satisfies

$$
-b\dot S_A=b\frac{-\dot M}{T_+}\left(1-\frac1{Ar_+^2}\right)^2
<b\frac{-\dot M}{T_+}
$$

at every finite time. Integration over $[0,t]$ for $t>0$ gives $b(S_{A,0}-S_A(t))<\int_0^t b[-\dot M(u)]/T_+(u)\,\mathrm{d}u$. The rising branch $b(1-x)$ is an independent assumption.

By **Restricted Entropy Crossing Condition** <Ref id="24.4.4" label="§24.4.4" /> a finite crossing occurs precisely for $x_e<x_{\mathrm{cross}}=b/(1+b)$. Then $r_{\mathrm{cross}}=r_{+,0}\sqrt{x_{\mathrm{cross}}}$ lies strictly between $r_e$ and $r_{+,0}$, so $M_e<M(r_{\mathrm{cross}})<M_0$. Inverting the mass evolution gives the unique time

$$
t_c=\int_{M(r_{\mathrm{cross}})}^{M_0}
\frac{\mathrm{d}u}{\sigma(u)\,4\pi r_+(u)^2 T_+(u)^4}
\le\frac1{c_1}\left[\frac1{M(r_{\mathrm{cross}})-M_e}-\frac1{M_0-M_e}\right]<\infty.
$$

When $x_e=x_{\mathrm{cross}}$, the separation is $(1+b)(x-x_e)=\Theta(t^{-1/2})$ and stays positive. The limiting minimum in every case is positive. A crossing alone therefore establishes neither final purity nor recovery of an input state.

Q.E.D.

### 24.4.5.1 Example: Three Outcomes at Fixed Branch Weight {#24.4.5.1}

:::tip[**Finite Crossing and Asymptotic Contact via Initial Horizon Radius**]
:::

**I. Critical initial radius**

Let $A=G_N=1$ and $b=4/3$. Then $r_e^2=3$ and $x_{\mathrm{cross}}=(4/3)/(1+4/3)=4/7$. The criterion in **Restricted Entropy Crossing Condition** <Ref id="24.4.4" label="§24.4.4" /> becomes

$$
\frac3{r_{+,0}^2}<\frac47
\quad\Longleftrightarrow\quad
21<4r_{+,0}^2
\quad\Longleftrightarrow\quad
r_{+,0}>\frac{\sqrt{21}}2.
$$

All three initial radii below are greater than $\sqrt3$ because their squares are $4$, $21/4$ and $9$. The strictly increasing outer mass curve therefore gives admissible initial masses for all three.

**II. Separation and contact**

For $r_{+,0}=2$ the mass is $2^3/[2(2^2-1)]=4/3$. This is the simple horizon in the preceding exterior example. Here $x_e=3/4$, so the limiting first branch is $(4/3)(1-3/4)=1/3$ and the limiting second branch is $3/4$. Their separation remains at least $3/4-1/3=5/12$. The first branch stays smaller throughout the evolution.

At $r_{+,0}=\sqrt{21}/2$ the limiting area fraction is $3/(21/4)=4/7$. Both branches tend to $4/7$, since $(4/3)(1-4/7)=4/7$. At each finite time the radius still exceeds $\sqrt3$, so the area fraction still exceeds $4/7$. There is no finite turnover.

**III. Finite crossing**

For $r_{+,0}=3$ the mass is $27/[2(9-1)]=27/16$ and $x_e=3/9=1/3$. The crossing radius satisfies $r_{\mathrm{cross}}^2=9(4/7)=36/7>3$. Thus $r_{\mathrm{cross}}=6/\sqrt7$ and

$$
M(r_{\mathrm{cross}})=\frac{216/(7\sqrt7)}{2(36/7-1)}
=\frac{216}{58\sqrt7}=\frac{108}{29\sqrt7}.
$$

The crossing lies on the open outer branch, and the minimum subsequently decreases to $1/3$. In the Schwarzschild comparison the same branch weight gives $(1-t_c/t_{\mathrm{evap}})^{2/3}=4/7$. Raising both sides to $3/2$ gives $t_c/t_{\mathrm{evap}}=1-(4/7)^{3/2}$. The regular family has no finite evaporation lifetime against which to normalize its crossing time.

### 24.4.5.2 Calculation: Near-Extremal Luminosity Coefficient {#24.4.5.2}

:::note[**Excess-Mass Scaling via Numerical Inversion of the Outer Horizon Curve**]
:::

Verification of **Extremal Approach and Entropy Crossing** <Ref id="24.4.5" label="§24.4.5" /> is based on the following protocols:

1.  **Initialization:** Set $A=G_N=1$ from **Surface Temperature and Modified First Law** <Ref id="24.4.2" label="§24.4.2" />, so $r_e^4=9$ and the predicted coefficient is $16/(81\pi^3\cdot9)=16/(729\pi^3)$. The trial excesses range from $10^{-4}$ to $10^{-16}$.
2.  **Execution:** Bisect the increasing mass curve $r^3/[2(r^2-1)]$ above $\sqrt3$ using 60 decimal digits. Evaluate the fixed-mass radial derivative from the quotient numerator at the numerical root. Divide the resulting temperature by $\sqrt\Delta$ and the power by $\Delta^2$.
3.  **Metric:** The recovered mass residual must be below $10^{-45}$. Both scaled errors must decrease and finish below $10^{-8}$ in absolute value. The calculation uses the standard library approximation to $\pi$.

```python
# §24.4.5.2  -  Near-Extremal Luminosity Coefficient
from decimal import Decimal as D, getcontext
from math import pi

getcontext().prec = 60
pi_d = D(str(pi))
re = D(3).sqrt()
me = 3 * re / 4
temp_limit = (8 * re / 9).sqrt() / (2 * pi_d * re**2)
power_limit = 16 / (729 * pi_d**3)

def mass(r):
    return r**3 / (2 * (r**2 - 1))

def outer_radius(m):
    lo, hi = re, D(3)
    assert mass(lo) < m < mass(hi)
    for _ in range(170):
        mid = (lo + hi) / 2
        if mass(mid) < m:
            lo = mid
        else:
            hi = mid
    return (lo + hi) / 2

print("§24.4.5.2 Near-Extremal Luminosity Coefficient")
print("delta    radius          T/sqrt(delta)    power/delta^2")
previous = (D(1), D(1))
for j in (4, 8, 12, 16):
    delta = D(10)**(-j)
    m = me + delta
    r = outer_radius(m)
    assert r > re and abs(mass(r) - m) < D("1e-45")
    slope = (3 * r**2 - 4 * m * r) / (r**3 + 2 * m)
    temp = slope / (4 * pi_d)
    scaled = temp / delta.sqrt()
    power = 4 * pi_d * r**2 * temp**4 / delta**2
    errors = (abs(scaled - temp_limit), abs(power - power_limit))
    assert all(a < b for a, b in zip(errors, previous))
    print(f"1e-{j:02d}    {r:.11f}   {scaled:.11f}    {power:.11f}")
    previous = errors
assert max(previous) < D("1e-8")
print(f"limit: {power_limit:.11f}")
print("status: pass")
```

**Simulation Results:**
```text
§24.4.5.2 Near-Extremal Luminosity Coefficient
delta    radius          T/sqrt(delta)    power/delta^2
1e-04    1.74456299152   0.06519581825    0.00069097468
1e-08    1.73217489859   0.06582054034    0.00070768358
1e-12    1.73205204838   0.06582676530    0.00070785092
1e-16    1.73205081998   0.06582682755    0.00070785259
limit: 0.00070785261
status: pass
```

---

### 24.4.Z Implications and Synthesis {#24.4.Z}

:::note[**Near-Extremal Evaporation and Horizon Entropy Crossing Synthesis**]
:::

Evaluating quasistatic thermal emission directly on the matched regular exterior replaces finite-time Schwarzschild evaporation with an asymptotic approach to extremality (**Extremal Approach and Entropy Crossing** <Ref id="24.4.1" label="§24.4.1" />). Differentiating the exterior lapse at fixed mass yields the exact Euclidean horizon temperature $T_+ = [1 - 3/(Ar_+^2)]/(4\pi r_+)$ scaling as $\sqrt{M - M_e}$ near the double root $r_e = \sqrt{3/A}$, while varying along the static mass family yields the modified area response $T_+(\mathrm{d}S_A/\mathrm{d}M) = (1 - 1/(Ar_+^2))^2 < 1$ (**Surface Temperature and Modified First Law** <Ref id="24.4.2" label="§24.4.2" />). Under any bounded positive luminosity coefficient $\sigma(M)$, the emitted power vanishes quadratically in $\Delta = M - M_e$ with exact near-extremal coefficient $Q_e = 16G_N^2/(81\pi^3 r_e^4)$ ($0.00070785261$ at $A = G_N = 1$), locking the excess mass to $\Delta(t) = \Theta(t^{-1})$ and the normalized horizon area to $x(t) - x_e = \Theta(t^{-1/2})$ with no finite-time arrival at $M_e$ (**Inverse-Time Decay of Excess Mass** <Ref id="24.4.3" label="§24.4.3" />).

Restricting the attainable area range to $(x_e, 1]$ establishes a sharp initial-radius criterion for the stipulated normalized entropy branches $b(1 - x)$ and $x$ (**Restricted Entropy Crossing Condition** <Ref id="24.4.4" label="§24.4.4" />). A unique finite crossing occurs if and only if $x_e < b/(1+b)$ (such as $r_{+,0} = 3 > \sqrt{21}/2$ at $b = 4/3$), whereas $x_e = b/(1+b)$ produces asymptotic contact and $x_e > b/(1+b)$ maintains permanent separation. Because the modified first law separates $b(1 - x)$ from integrated thermal flux and the limiting branch minimum $\min\{b(1 - x_e), x_e\}$ remains strictly positive in every regime, semiclassical area curves leave the microscopic recovery of quantum states entangled with an external reference unresolved.

Settling quantum information transfer across a dynamical horizon therefore requires moving from continuous thermodynamic curves to an explicit discrete quantum channel. How does Chapter 17's two-layer moving-cut relay behave when a broken horizon edge deterministically restores on the second tick, and how does introducing an external memory register preserve arbitrary reference correlations across restoration? We construct and verify that flagged recovery channel in the following section.

---

## 24.5 Flagged External-Memory Recovery on the Moving Cut {#24.5}

The preceding thermodynamic analysis demonstrated that continuous area-based entropy curves on the matched regular exterior cannot settle whether quantum information entangled with an external reference actually survives horizon dynamics. Resolving quantum information recovery requires testing an explicit discrete channel built directly on Chapter 17's moving-cut relay. Along that cut, logical access shifts dynamically across the horizon boundary as graph edges delete and restore.

Evaluating the unmodified two-layer schedule exposes an immediate physical obstruction that naive evaporation models overlook. Because an open triangle gap restores deterministically on the next tick, logical access on the exterior port $W_2$ does not accumulate across ticks; instead, it drops from $q$ on tick **1** to $(1 - q)q$ on tick **2**, plunging from certainty to zero at $q = 1$ as the restored triangle pulls the routed qubit back onto the interior port $Y_3$. Meanwhile, both sides retain orthogonal copies of the fine graph tags, creating classical label entropy that must be kept strictly distinct from the entanglement entropy of the extracted quantum payload.

We resolve information retention across restoration constructively through a flagged external-memory swap. Introducing an isolated external memory qubit $A$ and classical flag $B$ that swap $W_2$ into $A$ upon the first visible gap preserves every reference correlation, including off-diagonal coherences, across subsequent restoration, outputting the exact state $\rho_{FA}$ with probability $s = 1 - (1 - q)^2$ and bounding the unflagged trace-norm error sharply by $2(1 - q)^2$ (yielding $2.1434 \times 10^{-6}$ for a Bell reference at Chapter 5's $q \approx 0.998849$ and exact zero at $q = 1$). Extending parallel copies to **10** Bell pairs separates deterministic ordered extraction ($\min(m, 20 - m)$, peaking at **10** bits) cleanly from synchronous independent extraction ($20s(1 - s) \le 5$ bits conditioned on flags, plus $20h_2(s)$ when flags are retained).

---

### 24.5.1 Theorem: Flagged Reference-Preserving Recovery {#24.5.1}

:::info[**Flagged Reference-Preserving Recovery via External Memory on the Chapter 17 Two-Layer Relay**]
:::

Let the **Protected Relay** <Ref id="17.7.1" label="§17.7.1" /> start at the intact triangle with arbitrary joint state $\rho_{FDQ}$ of a finite reference $F$, anchors $D$ and routed qubit $Q$, under the two protected layers of sectorwise logical transfer with deletion probability $0\le q\le1$. Add an isolated blank qubit $A$ and a classical flag $B$, swap $W_2$ with $A$ immediately after the first visible gap, and retain only the success or failure flag alongside the memory and reference after two ticks. Then with $\rho_{FQ}=\operatorname{Tr}_D\rho_{FDQ}$, $\rho_F=\operatorname{Tr}_Q\rho_{FQ}$ and $\rho_{FA}$ denoting $\rho_{FQ}$ with $Q$ relabeled as $A$, the output satisfies

$$
\begin{aligned}
p&=(1-q)^2,\qquad s=1-p,\\
\omega_{BFA}
&=s\,|s\rangle\langle s|_B\otimes\rho_{FA}
+p\,|f\rangle\langle f|_B\otimes\rho_F\otimes|0\rangle\langle0|_A,\\
\|\operatorname{Tr}_B\omega_{BFA}-\rho_{FA}\|_1&\le2p.
\end{aligned}
$$

### 24.5.1.1 Commentary: Argument Outline {#24.5.1.1}

:::tip[**Structure of the Recovery Argument via Restoration, Controlled Exchange and Payload Entropy**]
:::

The proof proceeds by construction. The two transition rows distinguish a current gap from a gap seen at either time. The exchange moves the routed state into a register outside the restoring dynamics. The resulting channel gives the reference error in **Flagged Reference-Preserving Recovery** <Ref id="24.5.1" label="§24.5.1" />. The last lemma applies parallel copies of the channel to entangled inputs and separates schedule dependence from the cost of recording the flags.

```text
• 24.5.1 Theorem Flagged Reference-Preserving Recovery  [by construction]
│
├── 24.5.2 Lemma: Two-Tick Restoration and Fine-Tag Entropy
│   ├── 24.5.2.1 Proof: Two-Tick Restoration and Fine-Tag Entropy
│   └── 24.5.2.2 Commentary: Access after Restoration
│
├── 24.5.3 Lemma: External-Memory First-Gap Swap Channel
│   ├── 24.5.3.1 Proof: External-Memory First-Gap Swap Channel
│   └── 24.5.3.2 Commentary: Residual Port Access
│
├── 24.5.4 Lemma: Ordered and Synchronous Payload Entropies
│   ├── 24.5.4.1 Proof: Ordered and Synchronous Payload Entropies
│   └── 24.5.4.2 Commentary: Schedule and Register Choice
│
└── 24.5.5 Proof: Flagged Reference-Preserving Recovery
    ├── 24.5.5.1 Example: Bell Reference and the Exact Memory Error
    └── 24.5.5.2 Calculation: Two-Tick Bell Recovery Error
```

---

### 24.5.2 Lemma: Two-Tick Restoration and Fine-Tag Entropy {#24.5.2}

:::info[**Instantaneous Relay Access and Fine-Tag Entropy via the Marked Transition Rows**]
:::

Let the **Marked Network** <Ref id="17.6.1" label="§17.6.1" /> start at $C$ with blank history and let $g_i$ be the probability that the unmodified relay places $Q$ at $W_2$ after tick $i$. The entropies $H_i$ of the visible fine tags on either side, in nats with $0\ln0=0$, and the access probabilities satisfy

$$
\begin{aligned}
J&=-(1-q)\ln(1-q)-q\ln q+q\ln3,\\
g_1&=q,\qquad g_2=(1-q)q,\qquad H_1=J,\qquad H_2=(2-q)J.
\end{aligned}
$$

### 24.5.2.1 Proof: Two-Tick Restoration and Fine-Tag Entropy {#24.5.2.1}

:::tip[**Complete Two-Layer Census via the Unique Parent of Each Successor**]
:::

**I. Legal rows**

Write $u=1-q$. The intact triangle has three occupied slots. By **Triangle Transition Row** <Ref id="17.6.7" label="§17.6.7" /> retention has weight $u$ and deletion of slot $e\in\{0,1,2\}$ has weight $q/3$. A gap $P_e$ leaves the path $e+1\to e+2\to e$ modulo three. Only its middle vertex has both an incoming and an outgoing edge. The endpoints have no bypass and the missing return is $e\to e+1$. With no old triangle the stress is zero, so acceptance is $\exp(0)=1$ and the deletion list is empty. The incoming height at $e$ is zero, hence the restored edge has height $1+0=1$ (**Gap Restoration** <Ref id="17.6.8" label="§17.6.8" />). The other two remain at zero. Thus $P_e$ goes to $C_e$, distinguishable from $C$ and from either other restored label by the location of the height-one edge.

**II. Complete histories**

Starting at $C$, retention permits the intact row again and each first deletion forces its own restoration. The following entries are per slot where a slot occurs. The history coordinates are those of the marked network.

$$
\begin{array}{c|c|c|c|c}
\text{tick 1}&\text{tick 2}&\text{final history}&\text{weight}&\text{multiplicity}\\ \hline
C&C&(2,\varnothing)&u\cdot u&1\\
C&P_e&(1,e)&u\cdot q/3&3\\
P_e&C_e&(2,e)&(q/3)\cdot1&3
\end{array}
$$

The two-layer weights sum to $u^2+3uq/3+3q/3=u(u+q)+q=1$. Only a gap places $Q$ at $W_2$. Summing the three first-tick deletions gives $g_1=\sum_e q/3=q$, while the second layer gives $g_2=\sum_e uq/3=uq$. Their difference is $q-uq=q^2$. In a restored sector the relay returns to $Y_3$ and a Bell pair occupies $Y_2W_2$. In particular $q=1$ gives access probabilities one and zero in successive ticks.

**III. Fine-tag entropy**

Each side carries an orthogonal graph label. Tracing the opposite copy sends $|g\rangle\langle g'|$ to $\langle g'|g\rangle=\delta_{g,g'}$. At each time the reachable graph label fixes its history, so retaining that history adds no conditional uncertainty. The first tag entropy is

$$
H_1=-u\ln u-3(q/3)\ln(q/3)
=-u\ln u-q\ln q+q\ln3=J,
$$

in agreement with **Fine Label Entropy** <Ref id="17.9.3" label="§17.9.3" />. For $0<q<1$ the final labels identify the whole two-step path. Writing $v=q/3$ and using $u+3v=1$ gives

$$
\begin{aligned}
H_2&=-u^2\ln(u^2)-3uv\ln(uv)-3v\ln v\\
&=-(2u^2+3uv)\ln u-3v(u+1)\ln v\\
&=-(1+u)u\ln u-(1+u)3v\ln v=(2-q)J.
\end{aligned}
$$

At $q=0$ the sole path has probability one and both entropies vanish. At $q=1$ each layer has three labels of weight $1/3$, so both entropies equal $-3(1/3)\ln(1/3)=\ln3$. The second layer then preserves the slot information even though access has returned to the other side.

Q.E.D.

### 24.5.2.2 Commentary: Access after Restoration {#24.5.2.2}

:::info[**Current Port Occupancy and Retained Graph Records**]
:::

Tracking the exact transition rows across two consecutive ticks separates transient port occupancy from permanent historical records (**Two-Tick Restoration and Fine-Tag Entropy** <Ref id="24.5.2" label="§24.5.2" />). Because every deleted triangle leaves a unique zero-stress open **2**-path, the next rewrite deterministically inserts the missing return edge at causal height **1**, restoring the closed triangle into one of three distinguishable labeled states $C_e$ and returning the routed relay qubit to the interior port $Y_3$. Instantaneous exterior access therefore drops from $q$ to $(1 - q)q$, and vanishes completely at $q = 1$, proving that the bare Chapter 17 schedule cannot act as an accumulating radiation register on its own.

Despite this return of logical access to the interior, classical record entropy grows or persists across the second layer. Because each reachable tick-**2** graph label uniquely identifies its parent trajectory and each side retains an orthogonal copy of the fine tag, tracing out the opposite side eliminates off-diagonal tag coherences and fixes the visible label entropy at $H_1 = J$ after tick **1** and $H_2 = (2 - q)J$ after tick **2**. Even at $q = 1$, where logical access leaves $W_2$ entirely on tick **2**, the exterior still records $\ln 3$ nats of classical edge-identity information, establishing why fine graph records must be accounted for independently of payload recovery.

---

### 24.5.3 Lemma: External-Memory First-Gap Swap Channel {#24.5.3}

:::info[**Reference Transfer via a Gap-Controlled Swap before Re-Encoding**]
:::

Let a blank memory qubit $A$ receive the first gap output of **Protected Relay** <Ref id="17.7.1" label="§17.7.1" /> by exchange with $W_2$, with $A$ protected from all subsequent relay operations. After decoding the residual relay into a common register $L$ and tracing anchors, ancillary pairs and fine records, the two unnormalized blocks on $F,A,L$ are

$$
\omega_s=(q+(1-q)q)\,\rho_{FA}\otimes|0\rangle\langle0|_L,\qquad
\omega_f=(1-q)^2\,\rho_{FL}\otimes|0\rangle\langle0|_A,
$$

where register subscripts specify the tensor order up to the canonical permutation and $\rho_{FL}$ is the input marginal with $Q$ relabeled as $L$.

### 24.5.3.1 Proof: External-Memory First-Gap Swap Channel {#24.5.3.1}

:::tip[**Branchwise Transfer of Reference Matrix Entries via Protected Routing**]
:::

**I. Control and decoding**

Initialize the flag to failure. After each encoding read the visible graph label in its sector basis. On a gap with the flag still unset apply the exchange and set the success flag. Otherwise leave the memory and flag unchanged. This is an added instrument with a classical record. Reading a copied label can remove sector coherences. The transition lift assigns each reachable successor one parent by **Transition Weights** <Ref id="17.7.9" label="§17.7.9" />, so the diagonal output block for a successor uses only that parent's diagonal input block. No discarded cross term changes the probabilities or the retained conditional states.

For $j\in\{0,1\}$ the gap encoding is $|0\rangle_{Y_2}|j\rangle_{W_2}|0\rangle_{Y_3}$. The closed encoding is $|\Phi\rangle_{Y_2W_2}|j\rangle_{Y_3}$, where $|\Phi\rangle=(|00\rangle+|11\rangle)/\sqrt2$. The sector decoder takes $L$ from $W_2$ in a gap and from $Y_3$ at closure. Tracing the other factors of either encoding contributes one since their states are normalized and independent of $j$. This is the relay readout of **Reference and Relay Recovery** <Ref id="17.7.7" label="§17.7.7" />.

**II. Exchange on matrix units**

Expand the input as $\rho_{FDQ}=\sum_{i,j=0}^1 X_{ij}^{FD}\otimes|i\rangle\langle j|_Q$. On a gap, the exchange $U$ sends $|i\rangle_{W_2}|0\rangle_A$ to $|0\rangle_{W_2}|i\rangle_A$. Applying the same map to the bra yields

$$
U\bigl(|i\rangle\langle j|_{W_2}\otimes|0\rangle\langle0|_A\bigr)U^\dagger
=|0\rangle\langle0|_{W_2}\otimes|i\rangle\langle j|_A.
$$

Thus the joint output on $F,D,A$ is $\sum_{ij} X_{ij}^{FD}\otimes|i\rangle\langle j|_A$ and the residual relay factors as a blank. Tracing $D$ gives $\sum_{ij}\operatorname{Tr}_D(X_{ij}^{FD})\otimes|i\rangle\langle j|_A=\rho_{FA}$. This includes both off-diagonal entries. If a second layer follows, $FA$ acts as the untouched reference and the protected payload now contains the blank in place of $Q$.

**III. Success times and failure**

Write $u=1-q$. For $P_e\to C_e$ the first exchange has already saved the input. Restoration encodes the blank at $Y_3$, so each of the three weights $q/3$ multiplies $\rho_{FA}\otimes|0\rangle\langle0|_L$. For $C\to P_e$ the first tick leaves the input at $Y_3$. The second layer routes it to $W_2$, and the exchange gives the same joint state with weight $uq/3$ per slot. Tracing the fine records adds these disjoint contributions with total weight $3q/3+3uq/3=q(1+u)=(1-u)(1+u)=1-u^2$.

Only $C\to C$ avoids both exchanges. Its weight is $u^2$, the input remains at $Y_3$ and the memory is blank. Decoding $Y_3$ gives $\rho_{FL}$, proving the failure block. No branch leaves a second copy of the transferred qubit.

Q.E.D.

### 24.5.3.2 Commentary: Residual Port Access {#24.5.3.2}

:::info[**External Storage and the Location of the Untransferred State**]
:::

Coupling the moving-cut relay to an external memory register $A$ via a gap-controlled swap resolves the restoration bottleneck without duplicating quantum information (**External-Memory First-Gap Swap Channel** <Ref id="24.5.3" label="§24.5.3" />). Whenever the visible graph label signals a gap on tick **1**, exchanging $W_2$ with the blank register $A$ transfers the full joint state $\rho_{FA}$, including every off-diagonal reference block $X_{ij}^{FD}$, outside the restoring dynamics while feeding a blank qubit $|0\rangle$ back into the relay. When the triangle subsequently restores on tick **2**, the closed encoding merely moves that blank qubit onto $Y_3$, leaving the saved quantum state in $A$ completely undisturbed.

Tracking the residual decoded port $L$ alongside $A$ makes the conservation of quantum information completely explicit. On every success branch (total weight $s = q + (1 - q)q = 1 - (1 - q)^2$), the payload sits faithfully in $A$ and the residual port $L$ holds $|0\rangle\langle 0|$; on the sole failure branch $C \to C$ (weight $p = (1 - q)^2$), the memory $A$ stays blank while the intact state $\rho_{FL}$ remains untouched at $Y_3$. No branch ever creates a second copy, and access to both the flag and the residual port restores $\rho_{FA}$ identically even at $q = 0$, whereas restricting strictly to the external memory incurs at most the sharp $2(1 - q)^2$ trace-norm error.

---

### 24.5.4 Lemma: Ordered and Synchronous Payload Entropies {#24.5.4}

:::info[**Ten-Pair Payload Entropy via Split Pairs and Independent Success Flags**]
:::

Let twenty copies of the channel (**External-Memory First-Gap Swap Channel** <Ref id="24.5.3" label="§24.5.3" />) carry ten independent Bell pairs $(Q_i,Q_{10+i})$ for $1\le i\le10$, with one blank memory per module and all graph tags, anchors, permanent pairs and residual ports excluded from the payload readout. In bits, deterministic successful extraction in order $1,\ldots,20$ gives memory entropy $\min(m,20-m)$ after $m$ extractions, while simultaneous two-tick extraction with independent success flags of probability $s$ satisfies

$$
\begin{aligned}
S_2(\mathbf A\mid\mathbf B)&=20s(1-s),\\
S_2(\mathbf A\mathbf B)&=20s(1-s)+20h_2(s),\\
h_2(s)&=-s\log_2 s-(1-s)\log_2(1-s).
\end{aligned}
$$

### 24.5.4.1 Proof: Ordered and Synchronous Payload Entropies {#24.5.4.1}

:::tip[**Memory Spectra via the Four Flag Patterns of Each Bell Pair**]
:::

**I. One pair**

For this calculation $S_2$ denotes von Neumann entropy with base-two logarithms and $0\log_2 0=0$ on the flagged memory channel (**External-Memory First-Gap Swap Channel** <Ref id="24.5.3" label="§24.5.3" />) of **Flagged Reference-Preserving Recovery** <Ref id="24.5.1" label="§24.5.1" />. Write $Z_0=|0\rangle\langle0|$ and $\Phi=|\Phi\rangle\langle\Phi|$. If neither half transfers, both memories are blank. If both transfer, the two exchanges send each term $|ii\rangle_Q|00\rangle_A$ to $|00\rangle_Q|ii\rangle_A$, so their coherent sum gives the pure Bell state in memory. For a single transfer, tracing the untransferred partner gives

$$
\operatorname{Tr}_2\Phi
=\frac12\sum_{i,j=0}^1 |i\rangle\langle j|\langle j|i\rangle
=\frac12\sum_{i=0}^1|i\rangle\langle i|=\frac{I_2}{2}.
$$

The two choices of transferred half put that marginal in different registers. With one denoting success, the four conditional states are

$$
\begin{array}{c|c|c|c}
\text{flags}&\text{memories}&\text{nonzero eigenvalues}&S_2\\ \hline
00&Z_0\otimes Z_0&1&0\\
10&(I_2/2)\otimes Z_0&1/2,1/2&1\\
01&Z_0\otimes(I_2/2)&1/2,1/2&1\\
11&\Phi&1&0
\end{array}
$$

The mixed rows have entropy $-2(1/2)\log_2(1/2)=1$ bit. The pure rows have entropy $-\log_2 1=0$. For a fixed extraction pattern the state factors over pairs because the inputs are a product over pairs and the conditional exchanges act locally. If $d$ pairs are split between memory and residual ports, the tensor spectrum has $2^d$ nonzero entries, each $(1/2)^d$. Its entropy is $-2^d2^{-d}\log_2(2^{-d})=d$ bits.

**II. Ordered extraction**

After $0\le m\le10$ successes in the prescribed order, the first $m$ pairs each have one half stored and the other $10-m$ have neither half stored. Thus $d=m$. After $m=10+j$ successes for $0\le j\le10$, the first $j$ partners have joined their stored halves. The remaining $10-j$ pairs are split, so $d=10-j=20-m$. Since $m\le20-m$ precisely for $m\le10$, these counts give $\min(m,20-m)$. This schedule starts modules in the specified order with certain transfer, achievable at $q=1$.

**III. Synchronous extraction**

For a binary flag string $\beta$ let $w_\beta$ be its probability and $\rho_\beta$ the conditional memory state. A given pair has probabilities $(1-s)^2$, $s(1-s)$, $(1-s)s$ and $s^2$ in table order. The expected split count is the sum of the ten probabilities of a split,

$$
S_2(\mathbf A\mid\mathbf B)
=\sum_\beta w_\beta S_2(\rho_\beta)
=\sum_{i=1}^{10}[s(1-s)+(1-s)s]=20s(1-s).
$$

This is the mean over recorded flags. The entropy for a specific outcome is its own split count.

**IV. Retained flags**

For conditional eigenvalues $\lambda_{\beta j}$ the joint state has orthogonal flag blocks with eigenvalues $w_\beta\lambda_{\beta j}$. Omitting zero terms and using $\sum_j\lambda_{\beta j}=1$ gives

$$
\begin{aligned}
S_2(\mathbf A\mathbf B)
&=-\sum_{\beta,j}w_\beta\lambda_{\beta j}
(\log_2 w_\beta+\log_2\lambda_{\beta j})\\
&=-\sum_\beta w_\beta\log_2 w_\beta+S_2(\mathbf A\mid\mathbf B).
\end{aligned}
$$

For $0<s<1$ put $p_1=s$, $p_0=1-s$. Independence gives $w_\beta=\prod_{i=1}^{20}p_{\beta_i}$. For each $i$ the sum over the other nineteen entries has weight $(p_0+p_1)^{19}=1$. Therefore

$$
-\sum_\beta w_\beta\log_2 w_\beta
=-\sum_{i=1}^{20}\sum_{a=0}^1 p_a\log_2 p_a=20h_2(s).
$$

At $s=0$ or $s=1$ only one string occurs and every pair has equal flags. Both entropy contributions are zero. Discarding the flags instead produces $\sum_\beta w_\beta\rho_\beta$, whose entropy need not equal the conditional mean.

Q.E.D.

### 24.5.4.2 Commentary: Schedule and Register Choice {#24.5.4.2}

:::info[**Payload Entropy and the Cost of Classical Records**]
:::

Applying **20** parallel relay-memory modules to **10** initially entangled Bell pairs exposes how strongly the macroscopic entropy profile depends on both the extraction schedule and the choice of retained registers (**Ordered and Synchronous Payload Entropies** <Ref id="24.5.4" label="§24.5.4" />). Under deterministic ordered extraction (realizable at $q = 1$), pulling one member from each pair before pulling its partner drives the split-pair count linearly up to **10** bits at $m = 10$ and symmetrically back to zero at $m = 20$, reproducing the exact triangular Page curve $\min(m, 20 - m)$ on the extracted payload alone.

Running all **20** modules synchronously under independent success probability $s$ produces a fundamentally different profile. Each Bell pair contributes **1** bit of conditional entanglement entropy only when one member transfers and its partner fails (probability $2s(1 - s)$), capping the mean conditional payload entropy at $20s(1 - s) \le 5$ bits, half the ordered peak, while retaining the **20** classical success flags adds $20h_2(s)$ bits of classical record entropy. Keeping the payload register $\mathbf{A}$ cleanly separated from flags $\mathbf{B}$, permanent crossing Bell pairs ($Y_1W_1$, and $XY$ across $ZY\mid XW$), and fine graph tags ($\ln 3$ nats per module at $q = 1$) prevents classical record entropy or unextracted pairs from being mistaken for thermal radiation purity.

---

### 24.5.5 Proof: Flagged Reference-Preserving Recovery {#24.5.5}

:::tip[**Reference Recovery and Memory Error via Orthogonal Success and Failure Blocks**]
:::

**I. Final readout**

By **Two-Tick Restoration and Fine-Tag Entropy** <Ref id="24.5.2" label="§24.5.2" /> the final labels $C_e$ identify early successes and $P_e$ identify late successes. Only $C$ records two retentions. The flag is thus a function of the final graph label. Summing the success weights gives $s=q+(1-q)q=2q-q^2=1-(1-q)^2$ and the failure weight is $p=(1-q)^2$.

By **External-Memory First-Gap Swap Channel** <Ref id="24.5.3" label="§24.5.3" /> tracing $L$ multiplies the success state by $\operatorname{Tr}|0\rangle\langle0|=1$ and sends the failure marginal $\rho_{FL}$ to $\rho_F$. Appending the two orthogonal flag projectors gives

$$
\omega_{BFA}
=(1-p)|s\rangle\langle s|_B\otimes\rho_{FA}
+p|f\rangle\langle f|_B\otimes\rho_F\otimes|0\rangle\langle0|_A.
$$

For $s>0$ projection onto success and division by its trace $s$ recovers every entry of $\rho_{FA}$. At $q=0$ the success event has zero weight. If the decoded residual port is also available, leave $A$ in place on success and exchange $L$ with $A$ on failure. The two resulting reference-memory blocks sum to $(1-p)\rho_{FA}+p\rho_{FA}=\rho_{FA}$, including at $q=0$.

**II. Memory without the residual port**

Discarding the flag gives the difference from the target

$$
\begin{aligned}
\operatorname{Tr}_B\omega_{BFA}-\rho_{FA}
&=(1-p)\rho_{FA}+p\rho_F\otimes|0\rangle\langle0|-\rho_{FA}\\
&=p(\rho_F\otimes|0\rangle\langle0|-\rho_{FA}).
\end{aligned}
$$

For a positive state the trace norm is the sum of its eigenvalues, hence one. Homogeneity and the triangle inequality give

$$
\|\operatorname{Tr}_B\omega_{BFA}-\rho_{FA}\|_1
\le p\bigl(\|\rho_F\otimes|0\rangle\langle0|\|_1+\|\rho_{FA}\|_1\bigr)=2p.
$$

The bound is attained for a fixed input $|1\rangle$ and trivial reference. The difference then has diagonal entries $p,-p$ in the memory basis, giving $|p|+|-p|=2p$. This is the full trace norm. Trace distance divides it by two.

**III. Joint payloads and side records**

The exchange acts as the identity on every register outside the selected port and its memory. For $N$ modules each local matrix unit $|i_a\rangle\langle j_a|$ on a success branch becomes the same matrix unit on $A_a$. On a joint basis operator $\bigotimes_{a=1}^N|i_a\rangle\langle j_a|$ the tensor product of these maps therefore preserves every coefficient, including those coupling different modules to $F$. With independent controls the all-success weight is $\prod_{a=1}^N s=s^N$. Grouping the remaining patterns into a normalized state $\eta$ when $s^N<1$ gives unconditional output $s^N\rho_{F\mathbf A}+(1-s^N)\eta$. Its error is at most $(1-s^N)(1+1)=2(1-s^N)$ by the same norm estimate, and for $s^N=1$ the output is exact.

For ten Bell pairs the ordered schedule reaches $\min(10,20-10)=10$ bits at $m=10$ (**Ordered and Synchronous Payload Entropies** <Ref id="24.5.4" label="§24.5.4" />). In a synchronous run the conditional mean is $20s(1-s)=5-20(s-1/2)^2\le5$ bits. At $q=1$ the synchronous output contains ten complete pairs with zero payload entropy, while each final fine label still has entropy $\ln3$ nats. For every $q$ the flag is fixed by the final tag $G$, so each conditional flag distribution has a single weight one and $H(G,B)=H(G)+H(B\mid G)=H(G)$. The permanent $Y_1W_1$ pair crosses either cut, while the permanent $XY$ pair crosses only $ZY\mid XW$ because $X$ and $Y$ lie together on $XY\mid ZW$. Each crossing pair contributes one bit to a one-sided readout by the same $I_2/2$ marginal calculation. Neither pair belongs to the memory registers. Neither the transfer nor the payload entropy calculation supplies a law connecting the extraction schedule to the horizon area.

Q.E.D.

### 24.5.5.1 Example: Bell Reference and the Exact Memory Error {#24.5.5.1}

:::tip[**Exact Trace Norm via the Spectrum of a Two-Qubit Difference**]
:::

**I. Input and failure state**

Let $F$ be a qubit and prepare $FQ$ in $|\Phi\rangle=(|00\rangle+|11\rangle)/\sqrt2$ with independent anchors. The target on $FA$ is $\Phi=|\Phi\rangle\langle\Phi|$. Tracing $Q$ removes the two cross terms since $\langle0|1\rangle=0$. The reference marginal is $I_2/2$, so the failure output in the exchange model of **External-Memory First-Gap Swap Channel** <Ref id="24.5.3" label="§24.5.3" /> is $\tau=(I_2/2)\otimes|0\rangle\langle0|$. In the ordered basis $00,01,10,11$ the difference is

$$
\tau-\Phi
=\frac12\left[
\begin{pmatrix}1&0&0&0\\0&0&0&0\\0&0&1&0\\0&0&0&0\end{pmatrix}
-\begin{pmatrix}1&0&0&1\\0&0&0&0\\0&0&0&0\\1&0&0&1\end{pmatrix}
\right]
=\frac12\begin{pmatrix}0&0&0&-1\\0&0&0&0\\0&0&1&0\\-1&0&0&-1\end{pmatrix}.
$$

**II. Spectrum**

The basis vectors $01$ and $10$ have eigenvalues $0$ and $1/2$. On the span of $00$ and $11$ the characteristic equation is

$$
(-z)(-1/2-z)-1/4=0
\quad\Longleftrightarrow\quad
4z^2+2z-1=0,\qquad
z_\pm=\frac{-2\pm\sqrt{4+16}}8=\frac{-1\pm\sqrt5}4.
$$

The two roots have opposite signs. Multiplying the sum of the absolute eigenvalues by the failure probability gives the exact unflagged memory error,

$$
p\|\tau-\Phi\|_1
=p\left(\frac12+\frac{\sqrt5-1}4+\frac{\sqrt5+1}4\right)
=\frac{1+\sqrt5}{2}(1-q)^2.
$$

**III. Restoration at certain deletion**

At $q=1$ all three first-tick gaps have probability $1/3$ and all three restore on tick two. Without the exchange the final routed qubit lies at $Y_3$ in every branch. With the exchange the final memory is instead entangled with $F$ in every branch and the restored routed qubit is blank. The trace norm vanishes because $(1-1)^2=0$. For $q=0$ the memory remains blank and the norm equals $(1+\sqrt5)/2$. In both cases the reference by itself stays maximally mixed, so inspecting that marginal alone cannot distinguish the two outputs.

### 24.5.5.2 Calculation: Two-Tick Bell Recovery Error {#24.5.5.2}

:::note[**Numerical Reference Test via Branch Enumeration and Partial Trace**]
:::

Verification of **Flagged Reference-Preserving Recovery** <Ref id="24.5.5" label="§24.5.5" /> is based on the following protocols:

1.  **Initialization:** Evaluate the intact row at $\mu=1/\sqrt{2\pi}$ and $\lambda=e-1$ for **Flagged Reference-Preserving Recovery** <Ref id="24.5.1" label="§24.5.1" />. Since $1+2(e-1)=2e-1$, the deletion probability is $q=\min\{1,(2e-1)\exp(-2/\sqrt{2\pi})/2\}$. Include $q=0$ and $q=1$ as endpoint tests.
2.  **Execution:** Enumerate every retention, gap and restoration. In register order $F,Q,A$ exchange the last two axes at the first gap. Store the two Bell amplitudes as ones and divide their outer products by two. Trace out $Q$ by contracting its two indices and sum the resulting memory blocks with their path probabilities.
3.  **Metric:** Check the two access probabilities and the two fine-tag entropies by requiring each discrepancy to have magnitude below $10^{-13}$. For the eigenvalues $z_i$ of the unflagged output difference, compute $\sum_i|z_i|$ and compare with $(1+\sqrt5)(1-q)^2/2$ at the same tolerance. Require exact zero at certain deletion.

```python
# §24.5.5.2  -  Two-Tick Bell Recovery Error
from math import e, exp, log, pi, sqrt
import numpy as np

def entropy(weights):
    return -sum(w * log(w) for w in weights if w > 0)

def row(g, q):
    if g == "C":
        return [("C", 1 - q)] + [("P" + str(i), q / 3) for i in range(3)]
    assert g.startswith("P")
    return [("C" + g[1], 1.0)]

bell = np.eye(2).ravel()
target = np.outer(bell, bell) / 2
psi = np.kron(bell, [1, 0]).reshape(2, 2, 2)
q0 = min(1.0, (2 * e - 1) * exp(-2 / sqrt(2 * pi)) / 2)
print("§24.5.5.2 Two-Tick Bell Recovery Error")
print("q              W tick 1       W tick 2       failure         trace norm")
for q in (0.0, q0, 1.0):
    first = row("C", q)
    final = {}
    blocks = np.zeros((2, 4, 4))
    for g, wg in first:
        for h, wh in row(g, q):
            assert h not in final
            final[h] = wg * wh
            state, hit = psi, False
            for label in (g, h):
                if label.startswith("P") and not hit:
                    state, hit = state.swapaxes(1, 2), True
            reduced = np.einsum("ija,kjb->iakb", state, state.conj()) / 2
            blocks[int(hit)] += final[h] * reduced.reshape(4, 4)
    assert len(final) == 7 and abs(sum(final.values()) - 1) < 1e-13
    w1 = sum(w for g, w in first if g.startswith("P"))
    w2 = sum(w for h, w in final.items() if h.startswith("P"))
    assert abs(w1 - q) < 1e-13 and abs(w2 - (1 - q) * q) < 1e-13
    J = entropy([q, 1 - q]) + q * log(3)
    assert abs(entropy(w for _, w in first) - J) < 1e-13
    assert abs(entropy(final.values()) - (2 - q) * J) < 1e-13
    miss = np.trace(blocks[0])
    assert abs(miss - (1 - q)**2) < 1e-13
    assert np.max(abs(blocks[1] - (1 - miss) * target)) < 1e-13
    error = sum(abs(np.linalg.eigvalsh(blocks.sum(axis=0) - target)))
    assert abs(error - (1 + sqrt(5)) * (1 - q)**2 / 2) < 1e-13
    if q == 1:
        assert error == 0
    print(f"{q:.10f}   {w1:.10f}   {w2:.10f}   {miss:.8e}   {error:.8e}")
print("status: pass")
```

**Simulation Results:**
```text
§24.5.5.2 Two-Tick Bell Recovery Error
q              W tick 1       W tick 2       failure         trace norm
0.0000000000   0.0000000000   0.0000000000   1.00000000e+00   1.61803399e+00
0.9988490471   0.9988490471   0.0011496282   1.32469249e-06   2.14339748e-06
1.0000000000   1.0000000000   0.0000000000   0.00000000e+00   0.00000000e+00
status: pass
```

---

### 24.5.Z Implications and Synthesis {#24.5.Z}

:::note[**Flagged External-Memory Recovery on the Moving Cut Synthesis**]
:::

Instantiating Chapter 17's two-layer moving-cut relay alongside an external memory register establishes an exact, reference-preserving quantum recovery channel across a dynamically restoring cut (**Flagged Reference-Preserving Recovery** <Ref id="24.5.1" label="§24.5.1" />). Auditing the unmodified transition rows proves that deterministic tick-**2** gap restoration lowers exterior port access from $q$ to $(1 - q)q$ (dropping from $1$ to $0$ at $q = 1$) while preserving classical fine-tag entropy $H_1 = J$ and $H_2 = (2 - q)J$ (**Two-Tick Restoration and Fine-Tag Entropy** <Ref id="24.5.2" label="§24.5.2" />). Inserting an isolated memory qubit $A$ swapped with $W_2$ upon the first visible gap rescues the full joint state $\rho_{FA}$ across restoration without cloning, leaving the untransferred payload intact on the interior port $Y_3$ in the failure branch $C \to C$ of weight $p = (1 - q)^2$ (**External-Memory First-Gap Swap Channel** <Ref id="24.5.3" label="§24.5.3" />).

Evaluating this flagged channel quantitatively confirms both its accuracy and its operational boundaries. Without residual-port access, the unflagged memory trace-norm error is sharply bounded by $2(1 - q)^2$, attaining the exact closed-form Bell-reference value $\frac{1+\sqrt{5}}{2}(1 - q)^2 = 2.14339748 \times 10^{-6}$ at Chapter 5's $q_0 = 0.9988490471$ and vanishing identically at $q = 1$. Across **20** modules carrying **10** Bell pairs, deterministic ordered extraction yields the exact triangular payload curve $\min(m, 20 - m)$ peaking at **10** bits, whereas synchronous independent extraction caps conditional payload entropy at $20s(1 - s) \le 5$ bits and adds $20h_2(s)$ bits when binary flags are retained (**Ordered and Synchronous Payload Entropies** <Ref id="24.5.4" label="§24.5.4" />), while keeping permanent cut pairs and fine tags cleanly separate from the payload readout and leaving any dynamical link between extraction scheduling and semiclassical horizon area explicit as an independent interface.

With certified stellar stability, closed-form non-singular core arrest, matched regular horizon geometry and capacity, near-extremal inverse-time evaporation, and flagged moving-cut quantum recovery all proved and numerically verified, the final section now synthesizes Chapter 24's complete architecture and symbol ledger before transitioning to macroscopic quantum condensates in Chapter 25.

---

## 24.6 Formal Synthesis {#24.6}

:::note[**End of Chapter 24**]
:::

Extreme gravitational collapse, regular horizon geometry, near-extremal thermodynamics, and moving-cut quantum recovery stand established across five tightly scoped formal pillars. For cold relativistic matter obeying the quadratic barotrope $P = K\rho^2$, conserved-number thermodynamics fixes $\Gamma_1 = 2(1 + a\rho)$, pole-free weighted-density continuation encloses the stellar profile and pressure surface, and outward-rounded binary64 evaluation of the Kokkotas-Ruoff radial comparison quotient certifies strict linear stability at $\rho_c = 2.0 \times 10^{15}\,\mathrm{g/cm}^3$ ($0.02955 \le \omega_0^2 R_{\mathrm{phys}}^2/c^2 \le 0.03402$) and strict linear instability at $\rho_c = 2.5 \times 10^{15}\,\mathrm{g/cm}^3$ ($-0.03132 \le \omega_0^2 R_{\mathrm{phys}}^2/c^2 \le -0.02586$), flanking the independent numerical mass benchmark of $2.143666\,M_\odot$ at $11.94692\,\mathrm{km}$ (**Radial Stability Bounds at Two Central Densities** <Ref id="24.1.1" label="§24.1.1" />). Beyond hydrostatic equilibrium, exact obstructions separate discrete and material bounds, the **5**-vertex simultaneous-batch density overshoot to $\rho_3' = 4/5$, the quadratic causal cold-barotrope enthalpy ceiling, and Chapter 11's two-sided Ollivier-Ricci curvature bounds ($-4/3 \le K \le 1$, $-8/\ell_0^2 \le R \le 6/\ell_0^2$) with a **5**-vertex non-monotonicity counterexample, from continuum core arrest. Adopting the squared-reciprocal running gravitational coupling $G = G_N(1 + y)^{-2}$ as an explicit dynamical extension fixes the Bianchi-consistent vacuum response uniquely, keeps effective energy density strictly below $\epsilon_*$ while obeying interior weak, null, and dominant energy conditions, and turns active density $\epsilon + 3P$ negative above $y = 1/2$, driving every closed dust ball released from rest beyond $x_0 > \sqrt[3]{2}$ ($0 < k < 1$) to the exact inner bounce radius $x_{\min} = (1 + \sqrt{1 + 4x_0^3})/(2x_0^2)$ in finite proper time (**Relativistic Core Bounce** <Ref id="24.2.1" label="§24.2.1" />).

Joining this rebounding homogeneous interior to its matched regular spherical exterior across regular Eddington-Finkelstein null charts establishes exact zero-surface-stress Israel continuity through every horizon crossing while proving bounded central static curvature ($\mathcal{R}/A \to 12$ and finite orthonormal tidal components) alongside anisotropic exterior dominant-energy-condition violation throughout $y < 1/2$ (**Matched Horizons and Entropy Capacity** <Ref id="24.3.1" label="§24.3.1" />). Factoring the exterior lapse isolates the extremal threshold $r_e = \sqrt{3/A}$, $M_e = 3\sqrt{3}/(4G_N\sqrt{A}) \approx 0.44881006545\,G_N^{-3/2}\epsilon_*^{-1/2}$, proves distinct stationary latency divergences ($h^{-1/2}$ at simple outer horizons versus $h^{-1}$ at extremal double roots), and separates Chapter 16's calibrated binary-plaquette triangulation remainders ($N_f \in 2\mathbb{Z}_{\ge 2}$) cleanly from state-dependent entropy deficits. Evaluating quasistatic thermal emission directly on this regular exterior derives the exact Euclidean temperature $T_+ = [1 - 3/(Ar_+^2)]/(4\pi r_+) \asymp \sqrt{M - M_e}$ and modified area response $T_+(\mathrm{d}S_A/\mathrm{d}M) = (1 - 1/(Ar_+^2))^2$, proving inverse-time mass relaxation $\Delta(t) = \Theta(t^{-1})$ with near-extremal luminosity coefficient $16G_N^2/(81\pi^3 r_e^4)$ ($0.00070785261$ at $A = G_N = 1$), no finite-time extremal arrival, and a sharp finite entropy crossing criterion $x_e < b/(1+b)$ contrasted against Schwarzschild's finite-lifetime $2/3$-power law. On the discrete quantum side, auditing Chapter 17's two-layer moving-cut relay shows that deterministic tick-**2** restoration drops exterior port access from $q$ to $(1-q)q$ with fine-tag entropies $J$ and $(2-q)J$, while introducing a gap-controlled external memory swap $W_2 \leftrightarrow A$ recovers arbitrary reference-entangled states $\rho_{FA}$ with probability $1 - (1-q)^2$, bounds unflagged memory trace-norm error sharply by $2(1-q)^2$ ($2.14339748 \times 10^{-6}$ for a Bell reference at $q_0 = 0.9988490471$, exact zero at $q = 1$), and distinguishes ordered **10**-pair payload entropy ($\min(m, 20-m)$, peak **10** bits) from synchronous flagged entropy ($20s(1-s) \le 5$ bits, plus $20h_2(s)$ with flags retained) (**Flagged Reference-Preserving Recovery** <Ref id="24.5.1" label="§24.5.1" />).

Replacing heuristic singularity caps, extrapolated Schwarzschild evaporation endpoints, and unlinked toy recovery circuits with interval-certified stability bounds, exact Bianchi-closed relativistic turnarounds, regular-exterior thermodynamics, and flagged moving-cut quantum channels brings gravitational extremes under strict mathematical control while keeping every dynamical extension and inter-regime boundary transparent. From the high-density, strong-curvature limit of compact stars and regular horizons, we turn now to **Chapter 25**, where coherent macroscopic entanglement at low temperatures organizes paired fermion braids into a single discrete gauged Villain lattice governing London screening, integer fluxoid quantization, relative-weight Peierls vortex suppression, and vanishing slip resistivity.

---

### Table of Symbols

| Symbol | Description | Context / First Used |
| :--- | :--- | :--- |
| $\omega_0^2$ | Lowest squared radial pulsation frequency in asymptotic time | [§24.1.1](/monograph/output/extremes/24.1/#24.1.1) |
| $R_{\mathrm{phys}}$ | Physical stellar radius at zero surface pressure | [§24.1.1](/monograph/output/extremes/24.1/#24.1.1) |
| $\Gamma_1$ | Cold adiabatic logarithmic pressure derivative of the stellar fluid | [§24.1.2](/monograph/output/extremes/24.1/#24.1.2) |
| $u_c$ | Central pressure-to-energy ratio $K\rho_c/c^2$ | [§24.1.3](/monograph/output/extremes/24.1/#24.1.3) |
| $\lambda_{\mathrm{rad}}$ | Dimensionless squared radial pulsation eigenvalue $\omega^2 R_{\mathrm{phys}}^2/c^2$ | [§24.1.4.1](/monograph/output/extremes/24.1/#24.1.4.1) |
| $M_\odot$ | Solar mass unit for compact-star benchmarks | [§24.1.6.2](/monograph/output/extremes/24.1/#24.1.6.2) |
| $\epsilon_d$ | Conserved interior dust energy density during spherical collapse | [§24.2.1](/monograph/output/extremes/24.2/#24.2.1) |
| $x_{\min}$ | Dimensionless inner turning radius $R_{\min}/R_c$ of a nonsingular core bounce | [§24.2.1](/monograph/output/extremes/24.2/#24.2.1) |
| $K(e)$ | Ollivier-Ricci discrete curvature of a causal graph edge | [§24.2.4](/monograph/output/extremes/24.2/#24.2.4) |
| $r_H$ | Outer Killing horizon areal radius of the regular exterior | [§24.3.1](/monograph/output/extremes/24.3/#24.3.1) |
| $A_H$ | Geometric outer horizon area $4\pi r_H^2$ | [§24.3.1](/monograph/output/extremes/24.3/#24.3.1) |
| $M_e$ | Extremal threshold mass admitting a degenerate double horizon | [§24.3.1](/monograph/output/extremes/24.3/#24.3.1) |
| $a_f$ | Horizon area per binary plaquette face | [§24.3.1](/monograph/output/extremes/24.3/#24.3.1) |
| $\Delta t_L$ | Stationary coordinate latency across the regular horizon shell | [§24.3.4](/monograph/output/extremes/24.3/#24.3.4) |
| $T_+$ | Surface-gravity temperature of the outer regular horizon | [§24.4.1](/monograph/output/extremes/24.4/#24.4.1) |
| $t_{\mathrm{evap}}$ | Finite Schwarzschild evaporation lifetime comparison scale | [§24.4.3.1](/monograph/output/extremes/24.4/#24.4.3.1) |
| $x_{\mathrm{cross}}$ | Normalized horizon area fraction at the Page-branch crossing | [§24.4.4](/monograph/output/extremes/24.4/#24.4.4) |
| $\omega_{BFA}$ | Joint output state of the flagged moving-cut recovery relay | [§24.5.1](/monograph/output/extremes/24.5/#24.5.1) |
| $h_2$ | Binary Shannon entropy in bits | [§24.5.4](/monograph/output/extremes/24.5/#24.5.4) |

\newpage
# References

### 103. **Kokkotas, K. D., & Ruoff, J. (2000).** {#A.103}
**"Radial oscillations of relativistic stars"**
- *arXiv preprint gr-qc/0011093*
    * **Link:** [https://arxiv.org/abs/gr-qc/0011093](https://arxiv.org/abs/gr-qc/0011093)


**Overview:**
The authors formulate the radial oscillation problem for static relativistic stars and compare numerical methods for computing its spectrum.

**Relevance to QBD:**
Chapter 24 uses the free-surface condition and the self-adjoint pulsation equation in equations (13)-(17) to bound the fundamental radial frequency of a quadratic fluid.