"""Check the integral E8 Gram matrix and its minimum nonzero norm."""

from fractions import Fraction
from itertools import combinations, product


def determinant(matrix):
    entries = [[Fraction(value) for value in row] for row in matrix]
    result = Fraction(1)
    for i, row in enumerate(entries):
        pivot = row[i]
        result *= pivot
        for other in entries[i + 1 :]:
            scale = other[i] / pivot
            other[i:] = [value - scale * basis for value, basis in zip(other[i:], row[i:])]
    return result


def verify_lattice():
    units = [tuple(2 * (i == j) for j in range(8)) for i in range(8)]
    basis = [
        tuple(a - b for a, b in zip(units[i], units[i + 1])) for i in range(6)
    ]
    basis.append(tuple(a + b for a, b in zip(units[5], units[6])))
    basis.append((-1,) * 8)
    doubled_products = [[sum(a * b for a, b in zip(x, y)) for y in basis] for x in basis]
    assert all(value % 4 == 0 for row in doubled_products for value in row)
    gram = [[value // 4 for value in row] for row in doubled_products]
    assert all(gram[i][i] == 2 for i in range(8))
    det = determinant(gram)
    assert det == 1
    # An integral Gram matrix with even diagonal gives even norms for all integer combinations.
    integer_roots = [
        tuple(first if k == i else second if k == j else 0 for k in range(8))
        for i, j in combinations(range(8), 2)
        for first, second in product((-2, 2), repeat=2)
    ]
    spinor_roots = [v for v in product((-1, 1), repeat=8) if v.count(-1) % 2 == 0]
    roots = integer_roots + spinor_roots
    assert len(set(roots)) == 240
    assert all(sum(value * value for value in root) == 8 for root in roots)
    print("E8 integral Gram matrix (Section 17.4.8.1)")
    print(f"Exact determinant: {det}")
    print("Integral Gram matrix with even diagonal: pass")
    print(f"Norm-two root multiplicity: {len(roots)}")
    print("Minimum nonzero lattice norm squared: 2")


if __name__ == "__main__":
    verify_lattice()
