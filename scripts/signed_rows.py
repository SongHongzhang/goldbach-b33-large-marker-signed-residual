"""Run with Python 3.10+. Exact row arithmetic, floating-point log weights."""
from itertools import count, islice, permutations
from math import fsum, gcd, isqrt, lcm, log


def prime(k):
    return k > 1 and all(k % d for d in range(2, isqrt(k) + 1))


def mu(k):
    if any(k % (d*d) == 0 for d in range(2, isqrt(k) + 1)):
        return 0
    return (-1)**sum(prime(d) and k % d == 0 for d in range(2, k + 1))


def cbrt(n):
    lo, hi = 0, n + 1
    while hi - lo > 1:
        mid = (hi + lo) // 2
        if mid**3 <= n:
            lo = mid
        else:
            hi = mid
    return lo


def sample(u, scale):
    n = u**16
    lo, hi = cbrt(n), cbrt(n*n)
    primes = list(islice(filter(prime, count(scale*u**8//4 + 1)), 100))
    assert primes[0]**128 > n**59
    assert primes[-1] * lo < n
    labels = range(1, u + 1)
    den = lcm(*labels)
    kernel = {}
    for d in labels:
        for e in labels:
            g = gcd(d, e)
            if n % g == 0 and mu(d)*mu(e):
                kernel[d, e] = mu(d)*mu(e), den // lcm(d, e)
    rows = []
    hits = 0
    for p, q in permutations(primes, 2):
        left = max(p*lo, n - q*hi)
        right = min(p*hi, n - q*lo)
        length = max(0, right - left)
        # Keep both actual endpoint tests. Reflecting b reverses the strict end.
        a0 = lo + 1 + (n*pow(p, -1, q) - lo - 1) % q
        sol = [(a, (n-p*a)//q) for a in range(a0, min(hi, n//p) + 1, q)
               if q*lo < n-p*a <= q*hi]
        hits += bool(sol)
        unit = p*q*den
        x = {(d, e): sign * (unit*sum(a % d == 0 and b % e == 0 for a, b in sol)
                             - length*k)
             for (d, e), (sign, k) in kernel.items()}
        trace = sum(x.get((d, d), 0) for d in labels)
        total = sum(x.values())
        diag = trace*(2*total - trace)
        edge = {(d, e): x.get((d, e), 0) + x.get((e, d), 0)
                for d in labels for e in labels if d < e}
        vertices = sum(sum(y for pair, y in edge.items() if d in pair)**2 for d in labels)
        edges = sum(y*y for y in edge.values())
        off = sum(y*z for (d, e), y in x.items() for (f, g), z in x.items()
                  if len({d, e, f, g}) == 4)
        assert total**2 == diag + vertices - edges + off
        rows.append((log(p)*log(q), total/unit, abs(total)/unit, total**2/unit**2,
                     diag/unit**2, vertices/unit**2, edges/unit**2, off/unit**2,
                     sum(map(abs, x.values()))**2/unit**2))
    weight = fsum(row[0] for row in rows)
    print(u, scale, primes[0], primes[-1], hits,
          *(f"{fsum(row[0]*row[i] for row in rows)/weight:.8f}" for i in range(1, 9)))


if __name__ == "__main__":
    print("U scale first last hits mean abs_mean square diag vertices edges off mass2")
    for cutoff in (6, 8):
        for factor in (3, 6):
            sample(cutoff, factor)
