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
