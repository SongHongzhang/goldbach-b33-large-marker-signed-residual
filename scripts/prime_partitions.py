"""Compare the partition sum with the deletion formula in units of 10^-6."""
from collections import defaultdict
from fractions import Fraction
from itertools import combinations, product
from math import comb, factorial

B, T = 85600, 249950
GAPS = [(124950, 148050), (187450, 210550)]


def partitions(xs):
    if not xs:
        yield ()
        return
    for rest in partitions(xs[1:]):
        yield (xs[0],) + rest
        for i, value in enumerate(rest):
            yield rest[:i] + (value + xs[0],) + rest[i + 1:]


def sums(xs):
    out = {0}
    for x in xs:
        out |= {s + x for s in out}
    return out


def check_lengths(p, q):
    assert sum(p) == 542800 and sum(q) == 542700
    assert min(p + q) > 39200
    ss = sums(p + q)
    assert any(a < s < b for s in ss for a, b in GAPS)
    for s in ss:
        assert not (B <= s <= 124950 or 148050 <= s <= 187450 or 210550 <= s <= T)
        for d in (0, 62500, 125000):
            assert not 210550 <= s + d <= 249975


def aggregate(xs):
    data = defaultdict(lambda: [0, Fraction()])
    for blocks in partitions(xs):
        r = len(blocks)
        value = Fraction()
        ss = sums(blocks)
        has_gap = any(a < s < b for s in ss for a, b in GAPS)
        total = sum(blocks)
        for k in range(1, r):
            hits = sum(T < sum(c) < total - T for c in combinations(blocks, k))
            value += Fraction(r * hits, 2 * k * (r-k) * comb(r, k))
        w = (-1)**(r-1) * factorial(r-1)
        key = None if has_gap else tuple(sorted(s for s in ss if s < B))
        data[key][0] += w
        data[key][1] += w * value
    return data


def direct(p, q):
    result = Fraction()
    for (a, (x, u)), (b, (y, v)) in product(aggregate(p).items(), aggregate(q).items()):
        if a is None or b is None or any(l < i+j < h for i in a for j in b for l, h in GAPS):
            result += x*y - u*v
    return result


def deletion(xs):
    for k in range(3):
        for rm in combinations(range(len(xs)), k):
            u = sum(xs[i] for i in rm)
            if u >= B:
                continue
            rest = tuple(x for i, x in enumerate(xs) if i not in rm)
            total = sum(rest)
            cuts = sum(T < rest[0]+sum(c) < total-T
                       for j in range(len(rest)) for c in combinations(rest[1:], j))
            yield u, (-1)**k, 2**k * cuts


def reduced(p, q):
    return sum(a*b*(x+y-1) for (i, a, x), (j, b, y)
               in product(deletion(p), deletion(q)) if i+j < B)


if __name__ == "__main__":
    for p, q, expected in [
        ((250800, 210000, 41000, 41000), (271350,)*2, -1),
        ((135700,)*4, (135675,)*4, 5),
        ((67850,)*8, (67837,)*4 + (67838,)*4, -475),
        ((67850,)*8, (271350,)*2, 35),
    ]:
        check_lengths(p, q)
        full, closed = direct(p, q), reduced(p, q)
        print(p, q, full, closed)
        assert full == closed == expected
