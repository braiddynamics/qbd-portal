"""Test E8 root-lattice brackets, including Cartan terms, on basis triples."""

from collections import Counter
from itertools import combinations, product

import numpy as np


def verify_root_brackets():
    # Doubled Euclidean coordinates keep the half-integer roots integral.
    roots = []
    for i, j in combinations(range(8), 2):
        for first, second in product((-2, 2), repeat=2):
            vector = [0] * 8
            vector[i], vector[j] = first, second
            roots.append(tuple(vector))
    roots.extend(signs for signs in product((-1, 1), repeat=8) if signs.count(-1) % 2 == 0)
    root_ids = {root: i for i, root in enumerate(roots)}
    assert len(root_ids) == 240
    units = 2 * np.eye(8, dtype=int)
    basis = np.array(
        [units[i] - units[i + 1] for i in range(6)]
        + [units[5] + units[6], -np.ones(8, dtype=int)]
    )
    numerators = basis @ basis.T
    assert np.all(numerators % 4 == 0)
    gram = numerators // 4
    coordinates = np.rint(np.linalg.solve(basis.T, np.array(roots).T)).astype(int).T
    assert np.array_equal(coordinates @ basis, roots)
    pairing = coordinates @ gram
    cocycle = np.tril(gram, k=-1) + np.diag(np.diag(gram) // 2)
    signs = 1 - 2 * ((coordinates @ cocycle @ coordinates.T) % 2)
    cartan_start = len(roots)
    brackets = {}
    for i, root in enumerate(roots):
        opposite = root_ids[tuple(-value for value in root)]
        brackets[i, opposite] = tuple(
            (cartan_start + k, -int(value))
            for k, value in enumerate(coordinates[i])
            if value
        )
        for j, other in enumerate(roots):
            target = root_ids.get(tuple(a + b for a, b in zip(root, other)))
            if target is not None:
                brackets[i, j] = ((target, int(signs[i, j])),)
        for k, value in enumerate(pairing[i]):
            if value:
                brackets[cartan_start + k, i] = ((i, int(value)),)
                brackets[i, cartan_start + k] = ((i, -int(value)),)

    def check_jacobi(a, b, c):
        result = Counter()
        for x, y, z in ((a, b, c), (b, c, a), (c, a, b)):
            for inner, coefficient in brackets.get((y, z), ()):
                for outer, factor in brackets.get((x, inner), ()):
                    result[outer] += coefficient * factor
        assert not any(result.values()), (a, b, c)

    checked = 0
    for i, root in enumerate(roots):
        opposite = root_ids[tuple(-value for value in root)]
        for j in range(248):
            check_jacobi(i, opposite, j)
            checked += 1
    # Sample general triples in addition to all triples involving opposite roots.
    for a, b, c in np.random.default_rng(42).integers(0, 248, size=(10000, 3)):
        check_jacobi(a, b, c)
        checked += 1
    a2 = sum(not any(root[3:]) and sum(root[:3]) == 0 for root in roots)
    a1 = sum(not any(root[:3] + root[5:]) and sum(root[3:5]) == 0 for root in roots)
    assert (a2, a1) == (6, 2)
    print("E8 root brackets and selected subalgebras (Section 17.5.3.2)")
    print(f"E8 roots: {len(roots)}")
    print(f"Color A2 roots: {a2}")
    print(f"Weak A1 roots: {a1}")
    print(f"Jacobi basis triples checked: {checked}")


if __name__ == "__main__":
    verify_root_brackets()
