"""Exact SymPy checks of literature identities quoted in docs/research/ALG-004-minima-audit.md."""
import itertools
import sympy as sp


def q(xs):
    return sum(v ** 2 for v in xs)


def check(name, xs, lhs, rhs):
    d = sp.expand(lhs - rhs)
    print(name, 'OK' if d == 0 else 'FAIL')


# Reznick (1992) Thm 9.28 as quoted by Flavi (5.22): 11 sixth powers for n=3
x1, x2, x3, x4 = sp.symbols('x1:5')
s3 = sp.sqrt(3)
# layout of (5.22) is ambiguous in the PDF text; test candidate readings
cands = []
for a in [sp.Rational(7, 10), sp.Rational(7, 20)]:
    for b in [sp.Rational(1, 540), sp.Rational(1, 270)]:
        for c in [sp.Rational(1, 540), sp.Rational(1, 270)]:
            r = (sp.Rational(14, 27) * x1 ** 6 + a * (x2 ** 6 + x3 ** 6)
                 + b * sum((2 * x1 + e * s3 * v) ** 6 for v in (x2, x3) for e in (1, -1))
                 + c * sum((x1 + e2 * s3 * x2 + e3 * s3 * x3) ** 6 for e2 in (1, -1) for e3 in (1, -1)))
            if sp.expand(r - q((x1, x2, x3)) ** 3) == 0:
                cands.append((a, b, c))
print('Reznick 11-term n=3,p=6 readings that verify:', cands)

# Kempner (1912) as quoted by Flavi (5.19): 24 sixth powers for n=4
X = (x1, x2, x3, x4)
r = (sp.Rational(8, 15) * sum(v ** 6 for v in X)
     + sp.Rational(1, 15) * sum((X[i] + e * X[j]) ** 6 for i, j in itertools.combinations(range(4), 2) for e in (1, -1))
     + sp.Rational(1, 120) * sum((x1 + a * x2 + b * x3 + c * x4) ** 6 for a in (1, -1) for b in (1, -1) for c in (1, -1)))
check('Kempner n=4 p=6 (24 terms)', X, q(X) ** 3, r)


# Stroud/Reznick family (5.20), n = 3..7, positive iff n < 8
def stroud6(n):
    xs = sp.symbols('y1:%d' % (n + 1))
    r = (sp.Rational(2 * (8 - n), 15) * sum(v ** 6 for v in xs)
         + sp.Rational(1, 15) * sum((xs[i] + e * xs[j]) ** 6 for i, j in itertools.combinations(range(n), 2) for e in (1, -1))
         + sp.Rational(1, 15 * 2 ** (n - 1)) * sum((xs[0] + sum(s * v for s, v in zip(sg, xs[1:]))) ** 6
                                                  for sg in itertools.product((1, -1), repeat=n - 1)))
    ok = sp.expand(r - q(xs) ** 3) == 0
    size = n + n * (n - 1) + 2 ** (n - 1) if n != 8 else n * (n - 1) + 2 ** (n - 1)
    return ok, size


for n in range(3, 8):
    print('Stroud p=6 n=%d' % n, stroud6(n))


