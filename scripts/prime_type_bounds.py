"""Enumerate enlarged type lists; all integer lengths are in units of 10^-5."""
from fractions import Fraction
from itertools import combinations, product
from math import comb, factorial, prod


def ordinary():
    for g, x, y, z in product(range(9), range(5), range(3), range(2)):
        rank = g + 2*x + 3*y + 4*z
        if rank > 8:
            continue
        if not z and 8560*g + 14805*x + 21055*y <= 50700:
            continue
        if 3920*g + 12495*x + 18745*y + 24995*z >= 57850:
            continue
        yield g, x, y, z
    yield 0, 0, 0, 2
    yield 1, 0, 0, 2


def cuts(side, small_pair=False):
    g, x, y, z = side
    if small_pair:
        def large(a, b, c):
            return c > 0 or b >= 2 or (a >= 1 and b >= 1)
        return sum(comb(g, i)*comb(y, j)*comb(z, k)
                   for i, j, k in product(range(g+1), range(y+1), range(z+1))
                   if large(i, j, k) and large(g-i, y-j, z-k)) // 2
    w = [1]*g + [2]*x + [3]*y + [4]*z
    return sum(4 <= sum(s) <= sum(w)-4
               for k in range(len(w)+1) for s in combinations(w, k)) // 2


def coefficient(a, b, small_pair):
    value = 0
    for i, j in product(range(a[0]+1), range(b[0]+1)):
        if i+j > (2 if small_pair else 1):
            continue
        left = cuts((a[0]-i, *a[1:]), small_pair)
        right = cuts((b[0]-j, *b[1:]), small_pair)
        value += (-1)**(i+j)*comb(a[0], i)*comb(b[0], j)*(2**i*left+2**j*right-1)
    return value


def rows(short):
    sides = list(ordinary()) if not short else [
        (g, 0, y, z) for g, y, z in product(range(4), range(3), range(3))
        if (z == 0 and g == 3 and y == 2) or (z == 1 and y <= 1 and g+y <= 3)
        or (z == 2 and y == 0 and g <= 1)]
    for a, b in product(sides, repeat=2):
        g, x, y, z = (i+j for i, j in zip(a, b))
        if short and not (2 <= g <= 3 and (g == 3 or y)):
            continue
        if not short and not (x or y or g >= 2):
            continue
        if z == 4:
            continue
        k = coefficient(a, b, short)
        if not short:
            e = sum(t == (1, 0, 0, 2) for t in (a, b))
            assert k == (1-b[0])*cuts(a)+(1-a[0])*cuts(b)+g-1-2*e
        yield a, b, k, Fraction(k, prod(map(factorial, a+b)))


if __name__ == "__main__":
    for small in (False, True):
        data = list(rows(small))
        print("short", small, "count", len(data))
        for col in [2, 3]:
            for fn in [min, max]:
                v = fn(r[col] for r in data)
                cases = [r for r in data if r[col] == v]
                print(col, v, len(cases), cases[:6])
                reference = ([-7, 1, Fraction(-7, 12), Fraction(1, 4)] if small
                             else [-475, 42, -1, 1])
                assert v == reference[2*(col-2) + int(fn == max)]
    from prime_partitions import check_lengths, reduced
    for p, q, expected in [
        ((67850,)*8, (200000,342700), 42),
        ((200000,342800), (200000,342700), -1),
        ((67850,200000,274950), (200000,342700), 1),
    ]:
        check_lengths(p, q)
        assert reduced(p, q) == expected
