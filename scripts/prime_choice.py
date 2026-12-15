"""Exponents in units of 10^-7. Short factors equal one."""
from fractions import Fraction
from prime_partitions import reduced, sums


def choices(s, q, expected):
    i = 625000
    h = sum(s)+sum(q)+i-10000000
    t4 = min(4*2631000, 4*2499500+abs(sum(s)-sum(q)-i))
    assert min(s+q) > 392000
    for y in sums(s+q+(i,)):
        assert not 4*(h+500) <= 4*y <= t4
        assert not 4*(h+600) <= 4*y <= t4-400
    out = []
    for j, x in enumerate(s):
        p = s[:j]+s[j+1:]
        if x > i or not (5070000 < sum(q) < sum(p) <= 10855000-sum(q)):
            continue
        ss = sums(p+q)
        assert all(not (856000 <= l <= 1249500 or 1480500 <= l <= 1874500
                        or 2105500 <= l <= 2499500) for l in ss)
        assert any(1249500 < l < 1480500 or 1874500 < l < 2105500 for l in ss)
        assert all(not 4*(h+500) <= 4*(l+a) <= t4
                   for l in ss for a in (0, x, i, x+i))
        def rescale(values):
            return tuple(Fraction(u, 10) for u in values)
        out.append((x, reduced(rescale(p), rescale(q))))
    print(out)
    assert [k for x, k in out] == expected


if __name__ == "__main__":
    zz = (2713500,)*2
    choices((625000, 2508000, 2100000, 410000, 410000), zz, [-1])
    choices((625000,)+(678500,)*8, (678370,)*4+(678380,)*4, [-475])
    choices((624996, 624997, 624998, 624999, 625000, 2928000), zz, [1]*5)
