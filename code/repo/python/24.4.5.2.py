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
