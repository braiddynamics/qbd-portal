# §19.5.5.2 — Propagator Covariance Decay
from fractions import Fraction as F
from math import e, exp, pi, sqrt

# Bound information about the root from the full leaf vector.
x = F(171574, 10**6)**259
assert 10**198*x < 1 - 2*x
print(f"depth 259 information bound (nats): {float(x/(1-2*x)):.6e}")

# Root column of the finite inverse, verified by the original equations.
d = 4
h = [F(1, 4)]
for j in range(1, d):
    h.append(1 / (4 - 2*h[-1]))
g = [1 / (4 - 3*h[-1])]
for pivot in reversed(h):
    g.append(g[-1]*pivot)
assert 4*g[0] - 3*g[1] == 1
for j in range(1, d):
    assert 4*g[j] - g[j-1] - 2*g[j+1] == 0
assert 4*g[d] == g[d-1]
print("root column:", *g)
print("opposite leaves:", g[d]**2 / g[0])

# Compare with actual rewrite counts. Each symbol names one directed side.
mu = 1/sqrt(2*pi)
def p(s):
    return exp(-mu*s)

def q(s):
    return min(1, (1+(e-1)*s)*p(s)/2)

old = [({f"arm{i//2}", f"twig{i}", f"back{i}"}, 10) for i in range(4)]
old += [({"stem", f"arm{j}", f"up{j}"}, 16) for j in range(2)]
old += [({"trunk", "stem", "return"}, 20)]

def candidates(i):
    j = i//2
    return [{f"back{i}", f"arm{j}", f"twig{i}"},
            {f"back{i}", f"arm{1-j}", f"near{i}"},
            {f"back{i}", "return", f"far{i}"}]

def joint(edges):
    mass = 1.0
    for sides, stress in old:
        mass *= 1 - q(stress)*len(edges & sides)/3
    for i in range(4):
        if f"near{i}" in edges:
            mass *= p(11)
        if f"far{i}" in edges:
            mass *= p(15)
    return mass

m = sum(joint(t) for t in candidates(0))
row = [sum(joint(t | s) for t in candidates(0) for s in candidates(i)) - m*m
       for i in range(4)]
print(f"leaf mean: {m:.10f}")
print("row:", *(f"{x:.10f}" for x in row))
print(f"leaf coefficient: {sum(row):.10f}")
u = 1 - q(20)/3
b = (1-q(20))*u**4
adjacent = (1-q(20))**2*u**5 - b*b
print(f"interior mean: {b:.10f}")
print(f"interior bound coefficient: {b*(1-b)+4*adjacent:.10f}")
