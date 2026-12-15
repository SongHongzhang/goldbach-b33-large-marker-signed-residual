"""Enumerate subsets of positions of total weight four in a list of weight eight."""
from fractions import Fraction
from itertools import combinations, product
from math import comb


def coefficient(positions):
    count = len(positions)
    result = Fraction()
    for size in range(1, count):
        valid = sum(sum(subset) == 4 for subset in combinations(positions, size))
        result += Fraction(count * valid, 2 * size * (count - size) * comb(count, size))
    return result


def main():
    rows = 0
    for counts in product(range(9), range(5), range(3), range(2)):
        positions = [k for k, c in enumerate(counts, 1) for _ in range(c)]
        if sum(positions) != 8:
            continue
        value = coefficient(positions)
        assert 0 <= value <= Fraction(1, 2)
        if len(positions) >= 5:
            assert value == Fraction(1, 4)
        print(counts, len(positions), value)
        rows += 1
    assert rows == 14


if __name__ == "__main__":
    main()
