"""Check the filtered partition sum. Lengths in units of 10^-6."""
from fractions import Fraction
from itertools import combinations
from math import comb, factorial

from prime_partitions import B, T, check_lengths, partitions, reduced, sums


def profile(xs):
    f = j = kept = 0
    for blocks in partitions(xs):
        m, r = sum(blocks), len(blocks)
        if m-max(blocks) < B:
            continue
        assert m-max(blocks) > 124950
        weight = (-1)**(r-1)*factorial(r-1)
        cut = Fraction()
        for k in range(1, r):
            hits = sum(T < sum(z) < m-T for z in combinations(blocks, k))
            cut += Fraction(r*hits, 2*k*(r-k)*comb(r, k))
        if not any(124950 < z < 148050 or 187450 < z < 210550 for z in sums(blocks)):
            assert cut == 1
        f += weight
        j += weight*cut
        kept += 1
    expected = int(len(xs) == 1)-1+sum(x < B for x in xs)
    expected -= sum(x+y < B for x, y in combinations(xs, 2))
    assert f == expected
    assert j == -int(len(xs) == 2 and min(xs) > T)
    return kept, f, j


if __name__ == "__main__":
    zz = (271350,)*2
    for p, q, target in [
        ((250800, 210000, 41000, 41000), zz, 0),
        ((135700,)*4, (135675,)*4, 1),
        ((67850,)*8, (67837,)*4+(67838,)*4, 49),
        ((67850,)*8, (200000, 342700), -7),
        ((67850,)*8, zz, -7),
    ]:
        check_lengths(p, q)
        a, f, j = profile(p)
        b, h, k = profile(q)
        value = f*h-j*k
        print(a, b, reduced(p, q), value)
        assert j*k == 0 and value == target
    assert profile(zz) == (1, -1, -1)
