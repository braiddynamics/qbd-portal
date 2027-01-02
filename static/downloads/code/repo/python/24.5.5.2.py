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
