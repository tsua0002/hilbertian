"""Exact check: icosahedral-orbit representations of (x^2+y^2+z^2)^k, k = 2, 4, 5.

Solves for weights w_i with sum_i w_i sum_{u in orbit_i} <u,x>^{2k} = |x|^{2k}
over Q(sqrt5), with unit axis vectors. Prints exact weights.
"""
import itertools
import sympy as sp

x, y, z = sp.symbols('x y z')
X3 = (x, y, z)
phi = (1 + sp.sqrt(5)) / 2


def cyc(v):
    a, b, c = v
    return [(a, b, c), (b, c, a), (c, a, b)]


def axes(points):
    """One representative per antipodal pair, normalised to unit length."""
    out = []
    for p in points:
        p = tuple(sp.nsimplify(t) for t in p)
        if all(t == 0 for t in p):
            continue
        neg = tuple(-t for t in p)
        if any(sp.simplify(sum((a - b) ** 2 for a, b in zip(p, q))) == 0 or
               sp.simplify(sum((a - b) ** 2 for a, b in zip(neg, q))) == 0 for q in out):
            continue
        out.append(p)
    return [tuple(t / sp.sqrt(sum(s ** 2 for s in p)) for t in p) for p in out]


def signs(v):
    res = set()
    for s in itertools.product([1, -1], repeat=3):
        res.add(tuple(si * vi for si, vi in zip(s, v)))
    return list(res)


ico = axes([w for v in cyc((0, 1, phi)) for w in signs(v)])
dod = axes(signs((1, 1, 1)) + [w for v in cyc((0, phi, 1 / phi)) for w in signs(v)])
icd = axes([w for v in cyc((0, 0, phi)) for w in signs(v)] +
           [w for v in cyc((sp.Rational(1, 2), phi ** 2 / 2, phi / 2)) for w in signs(v)])
print('axes:', len(ico), len(dod), len(icd))


def powsum(ax, p):
    return sp.expand(sum((u[0] * x + u[1] * y + u[2] * z) ** p for u in ax))


def solve(orbits, p):
    ws = sp.symbols('w0:%d' % len(orbits))
    target = sp.expand((x ** 2 + y ** 2 + z ** 2) ** (p // 2))
    expr = sp.expand(sum(w * powsum(o, p) for w, o in zip(ws, orbits)) - target)
    eqs = [sp.simplify(c) for c in sp.Poly(expr, *X3).coeffs()]
    sol = sp.solve(eqs, ws, dict=True)
    return sol


for name, orbits, p in [('p=4 ico', [ico], 4), ('p=8 ico+dod', [ico, dod], 8),
                        ('p=10 ico+dod+icd', [ico, dod, icd], 10),
                        ('p=10 ico+dod', [ico, dod], 10)]:
    sol = solve(orbits, p)
    print(name, [{k: (sp.nsimplify(sp.simplify(v)), float(v)) for k, v in s.items()} for s in sol])
