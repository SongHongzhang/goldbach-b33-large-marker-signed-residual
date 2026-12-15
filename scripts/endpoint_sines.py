"""Small checks of the exact, untruncated half-endpoint identity."""
from itertools import product
from math import cos, gcd, pi, sin, tan


def factors(d):
    return [p for p in range(2, d+1)
            if d % p == 0 and all(p % i for i in range(2, p))]


def ram(d, m):
    out = 1
    for p in factors(d):
        out *= p-1 if m % p == 0 else -1
    return out


def partition(s, t, n):
    g = gcd(s, t)
    rows = [(s//g, t//g, 1)]
    for p in factors(g):
        choices = [(1, 1, p-1), (p, 1, p-2)] if n % p == 0 else [
            (1, 1, -1), (p, 1, -1), (1, p, -1)]
        rows = [(x*u, y*v, a*b) for x, y, a in rows
                for u, v, b in choices if b]
    return rows


def direct(s, t, n):
    # Two uniform shifts on {-1,0,1} and one on {0,1}.
    return sum(ram(s, m)*ram(t, n-m)
               for i, j, k, b in product(range(n), range(-1, 2),
                                         range(-1, 2), range(2))
               for m in [i+j+k+b]) / 18


def transformed(x, y, n):
    mod = x*y
    out = 0.0
    for k in range(1, (mod+1)//2):
        if gcd(k, mod) != 1:
            continue
        phi = (1+2*cos(2*pi*k/mod))/3
        a = (n*k*pow(y, -1, x)) % x
        b = (n*k*pow(x, -1, y)) % y
        out += phi**2*(sin(2*pi*a/x)+sin(2*pi*b/y))/tan(pi*k/mod)
    return out


def check():
    tests = 0
    peak = 0
    for x, y, g, n in product([2, 3, 5, 7, 11], [2, 3, 5, 7, 11],
                              [1, 2, 3, 5, 6, 10, 15], range(2, 22)):
        if gcd(x, y) != 1 or gcd(x*y, g) != 1:
            continue
        s, t = g*x, g*y
        rows = partition(s, t, n)
        for m in range(-2, n+3):
            assert ram(s, m)*ram(t, n-m) == sum(
                a*ram(u, m)*ram(v, n-m) for u, v, a in rows)
        delta = abs(direct(s, t, n) - sum(
            a*transformed(u, v, n) for u, v, a in rows))
        assert delta < 1e-8, (s, t, n, delta)
        peak = max(peak, delta)
        tests += 1
    print(tests, "cases, maximum absolute error", peak)


if __name__ == "__main__":
    check()
