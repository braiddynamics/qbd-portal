# §19.1.6.2 — First nonempty batch
from fractions import Fraction
from math import comb

p = Fraction(1, 64)
print("M  onset       single|onset  multiple|onset  mean|onset")
for m in (3, 6, 126):
    mass = [comb(m, k) * p**k * (1-p)**(m-k) for k in range(m+1)]
    onset = sum(mass[1:])
    mean = sum(k * w for k, w in enumerate(mass))
    assert onset == 1-(1-p)**m and mean == m*p
    conditional = [onset, mass[1]/onset, sum(mass[2:])/onset, mean/onset]
    print(m, *(f"{float(x):.9f}" for x in conditional))
