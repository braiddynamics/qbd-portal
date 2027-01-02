# §19.3.6.2 — Exact ball counts on the four-axis lattice
from itertools import product
from math import comb, log


def ball(r):
    return sum(comb(4, k)*2**k*comb(r, k) for k in range(5))


for r in range(5):
    cube = product(range(-r, r+1), repeat=4)
    assert ball(r) == sum(sum(map(abs, x)) <= r for x in cube)

print("radius    vertices         count/R^4    doubling exponent")
for r in (1, 4, 16, 64, 256, 1024):
    slope = log(ball(2*r)/ball(r))/log(2)
    print(f"{r:6} {ball(r):16} {ball(r)/r**4:12.7f} {slope:15.7f}")
