"""Check both boundary variables and all additive frequencies for small primes."""
from cmath import exp, pi
from itertools import product

def check(p):
    unit = range(1, p)
    E = [exp(2j*pi*z/p) for z in range(p)]
    S = [sum(E[(u+z*pow(u,-1,p))%p] for u in unit) for z in range(p)]
    K = [sum(E[(u+v+z*pow(u*v,-1,p))%p] for u,v in product(unit,repeat=2))/p for z in range(p)]
    def U(l,m):
        return K[l*m%p] - (l==0 and m==0)
    for l,m in product(range(p),repeat=2):
        x,y = int(m==0),int(l==0)
        assert abs((1-x)*(1-y)*K[l*m%p] - (U(l,m)-x/p-y/p+x*y*(1+1/p))) < 1e-9
    for l,t in product(range(p),repeat=2):
        val = sum(U(l,m)*E[t*m%p] for m in range(p))
        target = S[(-l*pow(t,-1,p))%p] if t else 0
        assert abs(val-target)<1e-9
    return p*p

if __name__ == "__main__":
    print(sum(check(p) for p in [2,3,5,7,11,13,17,19,23,29,31,37,41,43]), "pairs per check")
