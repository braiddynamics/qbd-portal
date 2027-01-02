---
title: "Appendix B: Master List of Definitions & Theorems - Chapter 24"
sidebar_class_name: "theme-doc-sidebar-item-hidden"
---

This appendix serves as a centralized, rigorous catalog of the foundational mathematical postulates, definitions, axioms, lemmas, and theorems introduced in Chapter 24 of the Quantum Braid Dynamics (QBD) monograph.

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

**In Plain English:**  
Section 24.1.1 formalizes the properties of the QBD theorem regarding radial stability bounds at two central densities.

---

### 24.1.2 Lemma: Cold First-Law Adiabatic Index {#24.1.2}

:::info[**Conserved Particle Density via Compression at Fixed Particle Number**]
:::

Let the quadratic fluid obey the cold first law at conserved particle density $n>0$ with dilute normalization $\rho/n\to m_b>0$ as $\rho\downarrow0$, and put $a=K/c^2$. Then $m_b n=\rho/(1+a\rho)$, the adiabatic index is $\Gamma_1=2(1+a\rho)$ and the squared sound speed in units of $c^2$ is $2a\rho$.

**In Plain English:**  
Section 24.1.2 formalizes the properties of the QBD lemma regarding cold first-law adiabatic index.

---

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

**In Plain English:**  
Section 24.1.2.1 formalizes the properties of the QBD proof regarding cold first-law adiabatic index.

---

### 24.1.3 Lemma: Regular Center and Surface Enclosure {#24.1.3}

:::info[**Regular Stellar Profiles via a Weighted Interior Density and Interval Continuation**]
:::

Let $r$ measure radius in units of $\ell=\sqrt{K/G}$, $m=GM(r)/(c^2\ell)$ for enclosed mass $M(r)$, $u=K\rho/c^2$ and $b=m/r^3$ in the regular quadratic stellar model. Then the central value is $b(0)=4\pi u_c/3$ for central value $u_c$, and the interval continuation below encloses the unique regular profile up to a first zero $R$ whenever the cell inclusion, compactness and endpoint sign tests succeed.

**In Plain English:**  
Section 24.1.3 formalizes the properties of the QBD lemma regarding regular center and surface enclosure.

---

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

**In Plain English:**  
Section 24.1.3.1 formalizes the properties of the QBD proof regarding regular center and surface enclosure.

---

### 24.1.4 Lemma: Kokkotas-Ruoff Radial Comparison Identity {#24.1.4}

:::info[**Two-Sided Variational Bounds via a Positive Trial Displacement**]
:::

Assume the radial pulsation form of Kokkotas and Ruoff with the lowest eigenvalue given by the infimum of the Rayleigh quotient over the regular form core and its closure. For a positive interior trial $y=x^3 B(x^2)$ with polynomial $B>0$ on $[0,1]$ and $x=r/R$, the dimensionless fundamental eigenvalue lies between the infimum and supremum of the regular comparison quotient $\mathcal L$ derived below.

**In Plain English:**  
Section 24.1.4 formalizes the properties of the QBD lemma regarding kokkotas-ruoff radial comparison identity.

---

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

**In Plain English:**  
Section 24.1.4.1 formalizes the properties of the QBD proof regarding kokkotas-ruoff radial comparison identity.

---

### 24.1.5 Lemma: Outward-Rounded Binary64 Sign Certification {#24.1.5}

:::info[**Whole-Cell Frequency Enclosures via Directed Rounding**]
:::

Assume correctly rounded binary64 basic operations with gradual underflow, adjacent floating-point neighbors and nearest conversion of decimal literals. For the two central densities of **Radial Stability Bounds at Two Central Densities** <Ref id="24.1.1" label="§24.1.1" />, the respective polynomial trials in the calculation below satisfy $B>0$ on $[0,1]$ and the regular quotient $\mathcal L$ is enclosed throughout the interior in $[0.02955,0.03402]$ and $[-0.03132,-0.02586]$ at radial step $1/16384$.

**In Plain English:**  
Section 24.1.5 formalizes the properties of the QBD lemma regarding outward-rounded binary64 sign certification.

---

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

**In Plain English:**  
Section 24.1.5.1 formalizes the properties of the QBD proof regarding outward-rounded binary64 sign certification.

---

### 24.1.5.2 Calculation: Radial Comparison Enclosures {#24.1.5.2}

:::note[**Radial Sign Verification via Dyadic Meshes and Interval Arithmetic**]
:::

Verification of **Outward-Rounded Binary64 Sign Certification** <Ref id="24.1.5.1" label="§24.1.5.1" /> is based on the following protocols:

1.  **Initialization:** Python uses binary64 intervals for the central densities and fixed polynomial coefficients in ascending powers of $t=x^2$ over the surface enclosure of **Regular Center and Surface Enclosure** <Ref id="24.1.3" label="§24.1.3" />.
2.  **Execution:** Each mesh advances the dimensionless radius through the pressure zero, then evaluates the two-sided quotient on every stored cell using the enclosed radius.
3.  **Metric:** Each row must pass the strict positivity, surface and interval endpoint tests. The density column is in $10^{15}\,\mathrm{g/cm^3}$ and both radial endpoints are in units of $\ell$.

```python
# §24.1.5.2 — Radial Comparison Enclosures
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

**In Plain English:**  
Section 24.1.5.2 formalizes the properties of the QBD calculation regarding radial comparison enclosures.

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

**In Plain English:**  
Section 24.1.6 formalizes the properties of the QBD proof regarding radial stability bounds at two central densities.

---

### 24.1.6.2 Calculation: Quadratic Stellar Mass Benchmark {#24.1.6.2}

:::note[**Numerical Mass Optimization via the First Pressure Zero**]
:::

Verification of **Radial Stability Bounds at Two Central Densities** <Ref id="24.1.6" label="§24.1.6" /> is based on the following protocols:

1.  **Initialization:** The independent equilibrium calculation uses $G=6.67430\times10^{-8}$ in cgs and $M_\odot=1.98847\times10^{33}\,\mathrm g$ over the surface model of **Regular Center and Surface Enclosure** <Ref id="24.1.3" label="§24.1.3" />. For each relative tolerance $\tau$, set $r_0=0.01\sqrt\tau$ and approximate the central ball mass by $4\pi u_c r_0^3/3$.
2.  **Execution:** SciPy integrates to the first zero of u and minimizes the negative mass on $\rho_c/10^{15}\in[1.4,2.65]$ in cgs. The surface conversions are $M/M_\odot=m(R)\ell c^2/(G M_\odot)$ and $R_{\rm km}=R\ell/10^5$.
3.  **Metric:** The four reported coordinates must change by less than $10^{-6}$ between runs. The mass must exceed the coarse sample at $10^{15.30}\,\mathrm{g/cm^3}$ and both neighbors displaced by $10^{13}\,\mathrm{g/cm^3}$. This numerical benchmark tests a local mass maximum separately from the radial signs.

```python
# §24.1.6.2 — Quadratic Stellar Mass Benchmark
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

**In Plain English:**  
Section 24.1.6.2 formalizes the properties of the QBD calculation regarding quadratic stellar mass benchmark.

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

**In Plain English:**  
Section 24.2.1 formalizes the properties of the QBD theorem regarding relativistic core bounce.

---

### 24.2.2 Lemma: Simultaneous-Batch Density Overshoot {#24.2.2}

:::info[**Failure of a Snapshot Density Ceiling via Parallel Triangle Closure**]
:::

Let the tick follow the **Evolution Operator** <Ref id="4.6.1" label="§4.6.1" />. There is a connected admissible five-vertex input with directed triangle density $\rho_3=|\mathcal C_3|/|V|=0$ whose next density is $4/5$ with probability one, so $\rho_3\le\sqrt{2\pi}/6$ fails to be invariant even with an additional gate that admits every proposal at zero input density.

**In Plain English:**  
Section 24.2.2 formalizes the properties of the QBD lemma regarding simultaneous-batch density overshoot.

---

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

**In Plain English:**  
Section 24.2.2.1 formalizes the properties of the QBD proof regarding simultaneous-batch density overshoot.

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

**In Plain English:**  
Section 24.2.3 formalizes the properties of the QBD lemma regarding causal cold-barotrope pressure ceiling.

---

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

**In Plain English:**  
Section 24.2.3.1 formalizes the properties of the QBD proof regarding causal cold-barotrope pressure ceiling.

---

### 24.2.4 Lemma: Ollivier-Ricci Bounds and Non-Monotonicity {#24.2.4}

:::info[**Discrete Curvature Bounds and Triangle Ordering via Transport**]
:::

Let the graph carry the **Lazy Causal Measure** <Ref id="11.2.1" label="§11.2.1" /> with equal thirds and its causal Ollivier-Ricci curvature, and write $E_v$ for the set of directed edges incident to $v$. For $|E_v|>0$ and $\ell_0>0$ the scalar proxy $R(v)=6\sum_{e\in E_v}K(e)/(\ell_0^2|E_v|)$ satisfies the following bounds, although an edge on five vertices can have lower curvature at a higher directed triangle count.

$$
-\frac43\le K(e)\le1,\qquad
-\frac8{\ell_0^2}\le R(v)\le\frac6{\ell_0^2}.
$$

**In Plain English:**  
Section 24.2.4 formalizes the properties of the QBD lemma regarding ollivier-ricci bounds and non-monotonicity.

---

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

**In Plain English:**  
Section 24.2.4.1 formalizes the properties of the QBD proof regarding ollivier-ricci bounds and non-monotonicity.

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

**In Plain English:**  
Section 24.2.5 formalizes the properties of the QBD lemma regarding bianchi closure for running coupling.

---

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

**In Plain English:**  
Section 24.2.5.1 formalizes the properties of the QBD proof regarding bianchi closure for running coupling.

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

**In Plain English:**  
Section 24.2.6 formalizes the properties of the QBD lemma regarding closed-form homogeneous turnaround.

---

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

**In Plain English:**  
Section 24.2.6.1 formalizes the properties of the QBD proof regarding closed-form homogeneous turnaround.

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

**In Plain English:**  
Section 24.2.7 formalizes the properties of the QBD proof regarding relativistic core bounce.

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

**In Plain English:**  
Section 24.3.1 formalizes the properties of the QBD theorem regarding matched horizons and entropy capacity.

---

### 24.3.2 Lemma: Zero-Surface-Stress Israel Junction {#24.3.2}

:::info[**Continuity of Both Fundamental Forms via the Boundary Equations**]
:::

Let $R=a(t)\chi_b$ follow **Closed-Form Homogeneous Turnaround** <Ref id="24.2.6" label="§24.2.6" /> with $k=K_{\rm sp}\chi_b^2<1$ and exterior $f(r)=1-\lambda B(r/R_c)$. With the normal directed toward increasing radius on both sides, the induced metric is $-\mathrm{d}t^2+R^2\,\mathrm{d}\Omega^2$ and the mixed extrinsic curvatures agree at $\operatorname{diag}(0,\sqrt{1-k}/R,\sqrt{1-k}/R)$, including at crossings of $f=0$.

**In Plain English:**  
Section 24.3.2 formalizes the properties of the QBD lemma regarding zero-surface-stress israel junction.

---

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

**In Plain English:**  
Section 24.3.2.1 formalizes the properties of the QBD proof regarding zero-surface-stress israel junction.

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

**In Plain English:**  
Section 24.3.3 formalizes the properties of the QBD lemma regarding anisotropic stress and energy conditions.

---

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

**In Plain English:**  
Section 24.3.3.1 formalizes the properties of the QBD proof regarding anisotropic stress and energy conditions.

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

**In Plain English:**  
Section 24.3.4 formalizes the properties of the QBD lemma regarding horizon multiplicity and stationary latency.

---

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

**In Plain English:**  
Section 24.3.4.1 formalizes the properties of the QBD proof regarding horizon multiplicity and stationary latency.

---

### 24.3.5 Lemma: Calibrated Plaquette Horizon Capacity {#24.3.5}

:::info[**Binary State Capacity via Admissible Face Counts and Area Remainders**]
:::

Let $A_H>0$, $a_f=4\ell_P^2\ln2$, $z=A_H/a_f$ and $N_f$ belong to a specified set of admissible nonnegative integers. For a horizon state supported in dimension at most $2^{N_f}$, entropy is bounded by the binary capacity $C_f$ in natural units, with equality precisely for a maximally mixed full binary space and signed area discrepancy given by

$$
S/k_B\le C_f=N_f\ln2,\qquad
C_f-\frac{A_H}{4\ell_P^2}=(N_f-z)\ln2.
$$

**In Plain English:**  
Section 24.3.5 formalizes the properties of the QBD lemma regarding calibrated plaquette horizon capacity.

---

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

**In Plain English:**  
Section 24.3.5.1 formalizes the properties of the QBD proof regarding calibrated plaquette horizon capacity.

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

**In Plain English:**  
Section 24.3.6 formalizes the properties of the QBD proof regarding matched horizons and entropy capacity.

---

### 24.3.6.2 Calculation: Simple and Double Horizon Clock Rates {#24.3.6.2}

:::note[**Latency Scaling via Direct Evaluation of the Exterior Metric**]
:::

Verification of **Matched Horizons and Entropy Capacity** <Ref id="24.3.6" label="§24.3.6" /> is based on the following protocols:

1.  **Initialization:** Set $A=G_N=\Delta\tau_{\mathrm{corr}}=1$ for the exterior horizons of **Matched Horizons and Entropy Capacity** <Ref id="24.3.1" label="§24.3.1" />. The simple case has $(M,r_H)=(4/3,2)$ and the double case has $(M,r_H)=(3\sqrt3/4,\sqrt3)$. The dimensional mass coefficient is $M_e/\sqrt{8\pi/3}$ in these units.
2.  **Execution:** Evaluate $1-2Mr^2/(r^3+2M)$ directly with 60 decimal digits at $r=r_H+h$. Multiplication of its inverse square root by $\sqrt h$ or $h$ tests the two powers without using a factored expression near the double zero.
3.  **Metric:** The absolute errors relative to $\sqrt8$ and $\sqrt3$ must decrease on the sampled offsets and finish below $10^{-7}$. The printed mass coefficient uses the standard library value of $\pi$.

```python
# §24.3.6.2 — Simple and Double Horizon Clock Rates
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

**In Plain English:**  
Section 24.3.6.2 formalizes the properties of the QBD calculation regarding simple and double horizon clock rates.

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

**In Plain English:**  
Section 24.4.1 formalizes the properties of the QBD theorem regarding extremal approach and entropy crossing.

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

**In Plain English:**  
Section 24.4.2 formalizes the properties of the QBD lemma regarding surface temperature and modified first law.

---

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

**In Plain English:**  
Section 24.4.2.1 formalizes the properties of the QBD proof regarding surface temperature and modified first law.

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

**In Plain English:**  
Section 24.4.3 formalizes the properties of the QBD lemma regarding inverse-time decay of excess mass.

---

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

**In Plain English:**  
Section 24.4.3.1 formalizes the properties of the QBD proof regarding inverse-time decay of excess mass.

---

### 24.4.4 Lemma: Restricted Entropy Crossing Condition {#24.4.4}

:::info[**Finite Branch Intersection via the Attainable Area Interval**]
:::

Let $x(t)$ be continuous and strictly decreasing from $x(0)=1$ to a limit $0<x_e<1$ as $t\to\infty$, and let $b>0$. The branches $s_1=b(1-x)$ and $s_2=x$ have a unique finite crossing exactly for $x_e<x_{\mathrm{cross}}=b/(1+b)$, with asymptotic contact at $x_e=x_{\mathrm{cross}}$ and limiting minimum $\min\{b(1-x_e),x_e\}$ in all cases.

**In Plain English:**  
Section 24.4.4 formalizes the properties of the QBD lemma regarding restricted entropy crossing condition.

---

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

**In Plain English:**  
Section 24.4.4.1 formalizes the properties of the QBD proof regarding restricted entropy crossing condition.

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

**In Plain English:**  
Section 24.4.5 formalizes the properties of the QBD proof regarding extremal approach and entropy crossing.

---

### 24.4.5.2 Calculation: Near-Extremal Luminosity Coefficient {#24.4.5.2}

:::note[**Excess-Mass Scaling via Numerical Inversion of the Outer Horizon Curve**]
:::

Verification of **Extremal Approach and Entropy Crossing** <Ref id="24.4.5" label="§24.4.5" /> is based on the following protocols:

1.  **Initialization:** Set $A=G_N=1$ from **Surface Temperature and Modified First Law** <Ref id="24.4.2" label="§24.4.2" />, so $r_e^4=9$ and the predicted coefficient is $16/(81\pi^3\cdot9)=16/(729\pi^3)$. The trial excesses range from $10^{-4}$ to $10^{-16}$.
2.  **Execution:** Bisect the increasing mass curve $r^3/[2(r^2-1)]$ above $\sqrt3$ using 60 decimal digits. Evaluate the fixed-mass radial derivative from the quotient numerator at the numerical root. Divide the resulting temperature by $\sqrt\Delta$ and the power by $\Delta^2$.
3.  **Metric:** The recovered mass residual must be below $10^{-45}$. Both scaled errors must decrease and finish below $10^{-8}$ in absolute value. The calculation uses the standard library approximation to $\pi$.

```python
# §24.4.5.2 — Near-Extremal Luminosity Coefficient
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

**In Plain English:**  
Section 24.4.5.2 formalizes the properties of the QBD calculation regarding near-extremal luminosity coefficient.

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

**In Plain English:**  
Section 24.5.1 formalizes the properties of the QBD theorem regarding flagged reference-preserving recovery.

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

**In Plain English:**  
Section 24.5.2 formalizes the properties of the QBD lemma regarding two-tick restoration and fine-tag entropy.

---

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

**In Plain English:**  
Section 24.5.2.1 formalizes the properties of the QBD proof regarding two-tick restoration and fine-tag entropy.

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

**In Plain English:**  
Section 24.5.3 formalizes the properties of the QBD lemma regarding external-memory first-gap swap channel.

---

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

**In Plain English:**  
Section 24.5.3.1 formalizes the properties of the QBD proof regarding external-memory first-gap swap channel.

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

**In Plain English:**  
Section 24.5.4 formalizes the properties of the QBD lemma regarding ordered and synchronous payload entropies.

---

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

**In Plain English:**  
Section 24.5.4.1 formalizes the properties of the QBD proof regarding ordered and synchronous payload entropies.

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

**In Plain English:**  
Section 24.5.5 formalizes the properties of the QBD proof regarding flagged reference-preserving recovery.

---

### 24.5.5.2 Calculation: Two-Tick Bell Recovery Error {#24.5.5.2}

:::note[**Numerical Reference Test via Branch Enumeration and Partial Trace**]
:::

Verification of **Flagged Reference-Preserving Recovery** <Ref id="24.5.5" label="§24.5.5" /> is based on the following protocols:

1.  **Initialization:** Evaluate the intact row at $\mu=1/\sqrt{2\pi}$ and $\lambda=e-1$ for **Flagged Reference-Preserving Recovery** <Ref id="24.5.1" label="§24.5.1" />. Since $1+2(e-1)=2e-1$, the deletion probability is $q=\min\{1,(2e-1)\exp(-2/\sqrt{2\pi})/2\}$. Include $q=0$ and $q=1$ as endpoint tests.
2.  **Execution:** Enumerate every retention, gap and restoration. In register order $F,Q,A$ exchange the last two axes at the first gap. Store the two Bell amplitudes as ones and divide their outer products by two. Trace out $Q$ by contracting its two indices and sum the resulting memory blocks with their path probabilities.
3.  **Metric:** Check the two access probabilities and the two fine-tag entropies by requiring each discrepancy to have magnitude below $10^{-13}$. For the eigenvalues $z_i$ of the unflagged output difference, compute $\sum_i|z_i|$ and compare with $(1+\sqrt5)(1-q)^2/2$ at the same tolerance. Require exact zero at certain deletion.

```python
# §24.5.5.2 — Two-Tick Bell Recovery Error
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

**In Plain English:**  
Section 24.5.5.2 formalizes the properties of the QBD calculation regarding two-tick bell recovery error.

---
