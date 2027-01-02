# §19.4.11.1 — Bulk and Boundary Contributions
from math import e, exp, pi, sqrt

mu = 1/sqrt(2*pi)
def p(s):
    return exp(-mu*s)

def q(s):
    return min(1, (1 + (e-1)*s)*p(s)/2)

a, b, c = [q(s) for s in (10, 16, 20)]
u, v, w = [1-x/3 for x in (a, b, c)]
S = [(1-a)*u*v, (1-b)*v*w*u**2, (1-c)*w**2*v**2, (1-c)*w**4]
near, far = p(11)*u**3*v, p(15)*u*w
bulk = S[1]/4 + (S[2]+S[3])/8
leaf = (S[0]+near+far)/2
rho = bulk + leaf
eta = (a/3)**2 * (1-b)**2 * u**7 * (1-p(11))**16
zeta = p(21)*(1-q(4))*(1-q(2)/3)**3
for label, values in [
    ("q", [a, b, c]), ("avoid", [u, v, w]), ("survive", S),
    ("births", [near, far, near+far]), ("bulk leaf total", [bulk, leaf, rho]),
    ("scale", [rho**(1/3)]), ("eta zeta product", [eta, zeta, eta*zeta])
]:
    print(label, *(f"{x:.10g}" for x in values))
assert 0 < rho < 1 and 0 < eta*zeta < 1
