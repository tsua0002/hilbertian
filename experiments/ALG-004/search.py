"""Numerical search for (x1^2+...+xn^2)^k = sum_{j<m} <a_j,x>^{2k}.

Uses the Bombieri (apolar) inner product: <l_a^p, l_b^p> = (a.b)^p and
||q^k||^2 = prod_{j<k} (n+2j)/(2j+1), so that
  F(A) = sum_{ij} (a_i.a_j)^p - 2 sum_i |a_i|^{2k... } + ||q^k||^2
is exactly the squared apolar norm of the residual. F = 0 iff exact identity.
Numerical evidence only; nothing here is a proof.
usage: search.py n p m trials seed
"""
import sys
import numpy as np
from scipy.optimize import minimize

n, p, m, trials, seed = map(int, sys.argv[1:6])
k = p // 2
C = np.prod([(n + 2 * j) / (2 * j + 1) for j in range(k)])
rng = np.random.default_rng(seed)


def f(v):
    A = v.reshape(m, n)
    G = A @ A.T
    d = np.diag(G)
    F = np.sum(G ** p) - 2 * np.sum(d ** k) + C
    # gradient
    W = p * G ** (p - 1)            # dF/dG (symmetric, counts both i,j)
    g = 2 * W @ A                  # d/dA of sum_ij G_ij^p
    g -= 2 * (2 * k) * (d ** (k - 1))[:, None] * A
    return F, g.ravel()


best = np.inf
bestA = None
scale = (C / m) ** (1 / p)
for t in range(trials):
    A0 = rng.standard_normal((m, n))
    A0 = scale * A0 / np.linalg.norm(A0, axis=1, keepdims=True)
    r = minimize(f, A0.ravel(), jac=True, method='L-BFGS-B',
                 options={'maxiter': 20000, 'ftol': 1e-30, 'gtol': 1e-16})
    if r.fun < best:
        best, bestA = r.fun, r.x.reshape(m, n)
    if best < 1e-12:
        break
print(f"n={n} p={p} m={m} trials={t + 1} seed={seed} best_residual={best:.3e} rel={best / C:.3e}")
if bestA is not None and best < 1e-12:
    np.save(f"sol_n{n}_p{p}_m{m}_s{seed}.npy", bestA)
