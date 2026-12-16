# ALG-004 experiments (literature audit companion)

These are scratch experiments that support `docs/research/ALG-004-minima-audit.md`. They follow the protocol in `experiments/README.md`.

- Exact checks (SymPy) are separate from numerical exploration (NumPy/SciPy).
- Nothing here is a Lean proof.
- Numerical results are **numerical evidence only**.

Environment: Python 3 in a virtualenv, SymPy 1.14.0, NumPy 2.5.5, SciPy 1.18.1. Install with `pip install sympy numpy scipy`. Run every script with `python -I`.

## Exact checks

- **`identities.py`** re-checks literature identities by exact expansion:
  - Reznick's 11-term representation of (x²+y²+z²)³ (Rez92 Thm 9.28, as printed in Flavi arXiv:2411.03161 (5.22)). The coefficients are 14/27, 7/10, 1/540 and 1/540.
  - Kempner's 24-term (x₁²+…+x₄²)³.
  - Stroud's family (5.20) for n = 3…7, with sizes 13, 24, 41, 68 and 113.

  Output: all OK.
- **`orbits.py`** solves exactly over ℚ(√5) for positive weights on icosahedral orbits of unit axes:
  - k = 2: the icosahedron (6 axes), weight 5/6.
  - k = 4: icosahedron + dodecahedron (6 + 10 axes), weights 15/28 and 81/140. This is Reznick's 16.
  - k = 5: icosahedron + dodecahedron + icosidodecahedron (6 + 10 + 15 axes), weights 125/252, 27/140 and 128/315. This gives **N(3,10) ≤ 31** with an exact certificate.
  - k = 5 with the icosahedron and dodecahedron only: no solution.

## Numerical search

`search.py n p m trials seed` minimises the squared apolar (Bombieri) norm of Σⱼ⟨aⱼ,x⟩^p − ‖x‖^p with L-BFGS-B from random starts.

- It saves `sol_n{n}_p{p}_m{m}_s{seed}.npy` when the residual is below 1e-12.
- `polish.py file p` refines a solution with Levenberg–Marquardt and reports the max residual on 5000 fresh random unit vectors, plus the Jacobian rank.
- `verify.py file p` re-evaluates a solution independently.
- `batch1.sh` and `batch2.sh` are the exact batches that were run.

Run log (relative residual = F / ‖q^k‖²; "found" means ≲ 1e-13):

```
n=3 p=8 m=15 trials=30 seed=1 rel=5.948e-03   | m=16 found (calibration, N(3,8)=16)
n=6 p=4 m=21 trials=30 seed=1 rel=1.832e-02   | m=22 found (calibration)
n=7 p=4 m=28 found (calibration); n=4 p=4: m=10 not found, m=11 found; n=3 p=4: m=5 no, m=6 found; n=3 p=6: m=10 no, m=11 found
n=4 p=6 m=21 trials=40 seed=1 rel=9.138e-03
n=4 p=6 m=22 trials=40 seed=1 rel=2.078e-03
n=4 p=6 m=22 trials=100 seed=3 rel=2.078e-03  (same local minimum value)
n=4 p=6 m=23 trials=2  seed=1 rel=2.109e-14  found (Hardin-Sloane value)
n=8 p=4 m=37 trials=40 seed=1 rel=1.208e-02
n=8 p=4 m=38 trials=40 seed=1 rel=1.107e-02
n=8 p=4 m=39 trials=30 seed=1 rel=9.205e-03
n=8 p=4 m=40 trials=30 seed=1 rel=3.832e-03
n=8 p=4 m=41 trials=30 seed=2 rel=2.580e-03
n=8 p=4 m=42 trials=30 seed=2 rel=1.262e-03
n=8 p=4 m=43 trials=30 seed=2 rel=3.330e-04
n=8 p=4 m=43 trials=80 seed=4 rel=3.330e-04  (same value again)
n=8 p=4 m=44 trials=30 seed=2 rel=8.693e-06
n=8 p=4 m=44 trials=13 seed=3 rel=2.798e-15  found
n=8 p=4 m=45 trials=2  seed=2 rel=5.729e-15  found (also m=46,48,50)
n=3 p=10 m=22 trials=40 seed=1 rel=7.282e-04
n=3 p=10 m=23 trials=40 seed=1 rel=2.715e-04
n=3 p=10 m=23 trials=80 seed=2 rel=2.715e-04  (same value again)
n=3 p=10 m=24 trials=1  seed=1 rel=1.453e-15  found (also m=25,26)
n=5 p=6 m=36/37/38 trials=30 seed=1 rel=1.964e-02/1.254e-02/9.200e-03
n=4 p=8 m=36/37/38/40 trials=30 seed=1 rel=8.225e-03/6.070e-03/2.840e-03/1.833e-04
```

Polished solutions are stored as plain text, one vector aⱼ per row, 17 significant digits. With these vectors, (Σxᵢ²)^k ≈ Σⱼ⟨aⱼ,x⟩^{2k}.

- **`sol_n8_p4_m45.txt`**: the max residual on unit vectors is 1.3e-15. The Jacobian rank is 330, equal to the dimension of the space of quartics in 8 variables, so the residual map is a submersion and this point is certifiable by Newton–Kantorovich/Krawczyk (not done).
- **`sol_n8_p4_m44.txt`**: the max residual is 1.6e-15, but the Jacobian rank is 323 < 330. The parameter count 44·8 − dim O(8) = 324 < 330 shows that this is a **non-generic** (special) configuration. It cannot be certified by a plain Newton argument; it calls for exact structure (symmetry) detection.
- **`sol_n3_p10_m24.txt`**: the max residual is 4.4e-15. The Jacobian rank is 66, equal to the dimension of the space of 10-ics in 3 variables, so this is a submersion.

Heuristic parameter count, not a theorem: a generic solution needs m·n − n(n−1)/2 ≥ C(n+p−1, p).

- This gives m ≥ 45 for (8,4), 23 for (4,6), 23 for (3,10) and 43 for (4,8).
- Highly symmetric configurations (600-cell, E8, tight designs) beat this count.
