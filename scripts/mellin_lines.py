"""Direct finite checks for the three Mellin lines, including q=2."""
from cmath import exp, pi


def trial(q):
    d = q - 1
    z = next(i for i in range(1, q) if len({pow(i, k, q) for k in range(d)}) == d)
    units = [pow(z, k, q) for k in range(d)]
    roots = [exp(2j*pi*k/q) for k in range(q)]
    chars = [{a: exp(2j*pi*(k*t % d)/d) for t, a in enumerate(units)}
             for k in range(d)]
    s = [sum(roots[(u+x*pow(u, -1, q)) % q] for u in units) for x in range(q)]
    k = [sum(roots[u]*s[x*pow(u, -1, q) % q] for u in units)/q for x in range(q)]
    Z = {(a, c): sum(k[a*y % q]*k[c*y % q].conjugate()*roots[y]
                     for y in range(q)) for a in units for c in units}
    tau = [sum(h[a]*roots[a] for a in units) for h in chars]
    errors = []
    for i, f in enumerate(chars):
        for j, h in enumerate(chars):
            direct = sum(f[a]*h[c]*v for (a, c), v in Z.items())
            rhs = (h[q-1]*tau[i]**3*tau[j]**3*tau[(-i-j) % d]+d*d*(i == j == 0))/q**2
            errors.append(abs(direct-rhs))
    mean = sum(Z.values())/d**2
    for a, c in Z:
        direct = sum(Z[t, c]+Z[a, t]+Z[a*t % q, c*t % q] for t in units)/d-2*mean
        rhs = (q+1)/d**2-(s[c]+s[-a])/(q*d)-q*(a == c)/d
        errors.append(abs(direct-rhs))
    assert max(errors) < 1e-8, (q, max(errors))
    return d*d, max(errors)


if __name__ == "__main__":
    results = [trial(p) for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31)]
    print("Pairs per identity:", sum(m for m, _ in results))
    print("Max absolute error:", max(x for _, x in results))
