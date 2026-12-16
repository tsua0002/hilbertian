# ALG-004 literature audit: exact minima and bounds for N(n, 2k)

Status: literature audit (ROADMAP step 3). No new mathematical result is claimed.
Nothing in this document is formally verified unless it says so explicitly.
Audit date: 2026-12-16.

## 1. Problem and notation

N(n, p), with p = 2k, is the least N such that ℓ₂ⁿ embeds linearly and isometrically into ℓ_pᴺ.
Equivalently, it is the least N with real vectors a₁, …, a_N ∈ ℝⁿ such that

  (x₁² + … + xₙ²)ᵏ = Σⱼ ⟨aⱼ, x⟩^{2k},

and equivalently the least number of nodes of a positive-weight cubature formula of index p on S^{n−1}.
A centrally symmetric (antipodal) formula of degree p+1 gives one of index p with half as many nodes.
The equivalence is Theorem 2.1 in Nozaki–Sawa [NS14], credited there to Lyubich–Vaserstein [LV93] and Reznick [Rez92].

Notation in the literature:

- Lyubich and coauthors write N_ℝ(m, p): m is the source dimension and p is the exponent. Here n plays the role of m.
- Reznick and Flavi write h_{n,2s} or q_n^s, with s = k, and call minimal real representations the "width".
- Flavi's rk is the **complex** Waring rank. rk_ℝ is the real rank, which is the quantity relevant here. See trap T3.

Write T(n, k) = C(n+k−1, k) = dim of the space of degree-k forms in n variables (the size of the middle catalecticant).

## 2. General bounds

| Ref. id | Statement | Source | Read? |
|---|---|---|---|
| L1 | N(n, 2k) ≥ T(n, k) | Lyubich [Lyu07], eq. (4.8)–(4.9), Λ_ℝ(m, q) = C(m+q−1, m−1). Also Flavi [Fla25], Cor. 3.34 (complex rank, so it also bounds the real rank). Originally Reznick [Rez92] (full-rank catalecticants), as reported in [Fla25] §1 | read [Lyu07], [Fla25] |
| L2 | If T(n, k) is attained, the representation is "tight": an antipodal tight spherical (2k+1)-design. Real tight representations exist only if k = 1, or n = 2, or (k=2, n=3), or (k=2, n=m²−2 with m odd), or (k=3, n=3m²−4), or (k=5, n=24) | Reznick [Rez92] Prop. 9.2, quoted as Thm 4.2 of [Fla25]. Underlying classification: Bannai–Damerell [BD79, BD80] | read via [Fla25] only |
| L2′ | Consequently N(n, 2k) ≥ T(n, k) + 1 in every case not listed in L2 | from L1 + L2 | derived |
| L3 | Yudin-type linear programming bound (Thm 4.1), asymptotically better than L1 as p → ∞ | Lyubich [Lyu07] Thm 4.1, Prop. 5.1 | read. **Not evaluated** for the small cases below |
| U1 | N(n, p) ≤ C(n+p−1, p) − 1 ("GUB") | Lyubich [Lyu08] eq. (2); for ℝ and ℂ already Delbaen–Jarchow–Pełczyński [DJP98] | read [Lyu08] |
| U2 | N(n, p−2) ≤ N(n, p) and N(n, p) ≤ N(n+1, p) | [LS14] eq. (1.16). The second follows by restricting to a subspace | read |
| U3 | A cubature of index q with N points on S^{n−1} yields one with ((q+2)/2)^{M−n}·N points on S^{M−1} | Shatalov [Sha01] Thm 4.4.9, quoted as Thm 4.1(i) of [NS14] | read via [NS14] |
| E1 | N(2, 2k) = k+1, attained by k+1 equally spaced directions (regular polygon), unique up to rotation | [LV93], [Rez92]; cited as (1.15) in [LS14] and §6.1 of [Lyu07]; uniqueness Rez92 Thm 9.5 per [Fla25] Thm 4.21 | read via [LS14], [Lyu07], [Fla25] |

## 3. Table of N(n, 2k), n = 2…8, p ∈ {4, 6, 8, 10}

Legend for each entry: `lower – upper`, or a single value when exact.

Status:

- **P**: proved in the literature.
- **P\***: proved in the literature, but this audit could only read a secondary source that quotes the primary one.
- **C**: computed in this audit (exact rational/algebraic identity checked in SymPy; not yet formalized).
- **N**: numerical only.
- **?**: "à vérifier": recalled or plausible, not confirmed by any source read here.

All lower bounds are L1 or L2′ unless stated. They are P (L1 read in [Lyu07]; the L2 case analysis is P\* via [Fla25]).

### p = 4 (k = 2), T(n,2) = n(n+1)/2

| n | T | N(n,4) | Upper bound source | Status |
|---|---|---|---|---|
| 2 | 3 | **3** | E1 (three directions at 60°). Formally verified in this repo: `Hilbertian.least_l2_l4_dimension` | P, Lean |
| 3 | 6 | **6** (tight) | Icosahedron, 6 axes. Unique as a real representation (Rez92 Thm 9.13, via [Fla25]). Weight check: Σ over the 6 unit axes of ⟨u,x⟩⁴ = (6/5)‖x‖⁴, recomputed here | P\*, C |
| 4 | 10 | **11** | 11 = T+1. Rez92 is cited for this value by [LS14] Table 1 (e1) and [LS14] §4 ("N_ℝ(4,4) = 11") | P\* |
| 5 | 15 | **16** | Stroud's degree-5 formulas, used in Rez92 (8.35). The real rank is T+1 for n = 4, 5, 6 per [Fla25] §1 | P\* |
| 6 | 21 | **22** | same | P\* |
| 7 | 28 | **28** (tight) | Tight 5-design with 56 points (28 equiangular lines), DGS77, cited in [Fla25] Thm 5.18 | P\* |
| 8 | 36 | **37 – 51** (numerically ≤ 44, §4) | 51: Shatalov [Sha01] Cor. 4.4.12, family (4.2) with l = 3, s = 0 (m = 2l+2+s = 8, n = 3^{s+1}((l+1)²+1) = 51), as quoted in [NS14] Thm 4.1(ii). The PDF layout was checked: "2l" is on the baseline, so not 2^l. Older and weaker bounds: 84 (U3 applied to N(7,4) = 28) and 120 (E8 roots) | lower P\*, upper P\* (the 51 is ?-level until the thesis is read) |

Notes for p = 4:

- Flavi [Fla25] Thm 5.18 gives the **complex** rank: T+1 for most n, 37 ≤ rk(q₈²) ≤ 45 (Thm 5.15). His n = 8 decomposition has complex and negative coefficients, so it is not an isometric embedding. The real N(8,4) is not settled by it.
- For n ≥ 9, the S_n-symmetric family of [Fla25] Thm 5.9 needs g⁴ = 8 − n, so it is non-real. The real values N(n,4) for n ≥ 9 (except n = 23) are outside this table and appear under-documented. Bounds there: König/Shatalov families and [NS14] Thm 4.3.

### p = 6 (k = 3), T(n,3) = C(n+2,3)

| n | T | N(n,6) | Upper bound source | Status |
|---|---|---|---|---|
| 2 | 4 | **4** | E1 | P |
| 3 | 10 | **11** | Rez92 Thm 9.28, 11-term identity (5.22) in [Fla25]; minimality also in Rez92. Identity re-checked exactly in `experiments/ALG-004/identities.py`. Complex rank is also 11 ([Fla25] Cor. 5.39) | P\* |
| 4 | 20 | **21 – 23** | 23: Hardin–Sloane [HS94], "Expressing (a²+b²+c²+d²)³ as a sum of 23 sixth powers" (DIMACS TR 93-54 abstract read; used as input i1 in [LS14] Table 2). 24: Kempner 1912 (identity (5.19) in [Fla25], re-checked exactly here) | P (abstract), C (24) |
| 5 | 35 | **36 – 41** | 41: Stroud seventh-degree formula, Rez92 (8.33), identity (5.20) in [Fla25]. Positive because the coefficient 2(8−n)/15 > 0 for n < 8; size n + n(n−1) + 2^{n−1}. Re-checked exactly here for n = 3,…,7. Listed as No. 3 in Shatalov's table ([NS14] Table 2) | P |
| 6 | 56 | **57 – 63** | 63: No. 4 of Shatalov's table ([NS14] Table 2), attributed to Goethals–Seidel 1981 [GS81]. The Stroud family gives 68 | P\* |
| 7 | 84 | **85 – 91** | 91: [NS14] Example 4.9, eq. (4.6). 113 from Stroud. [NS14] Remark 4.11 notes that no 84-point index-6 formula exists by Bannai–Damerell [BD80] Thm 1 | P |
| 8 | 120 | **120** (tight) | E8 root system: 240 roots, 120 lines, tight 7-design (DGS77). This is the case s = 3, n = 3·2² − 4 of L2. No. 6 in [NS14] Table 2 | P\* |

### p = 8 (k = 4), T(n,4) = C(n+3,4). No tight case for n ≥ 3, so lower = T+1

| n | T | N(n,8) | Upper bound source | Status |
|---|---|---|---|---|
| 2 | 5 | **5** | E1 | P |
| 3 | 15 | **16** | Rez92 (8.31): icosahedron + dodecahedron axes (6 + 10), identity (5.23) in [Fla25]. Real minimality in Rez92; complex rank 16 ([Fla25] Cor. 5.43). Recomputed here: with unit axes, weights 15/28 (icosahedron) and 81/140 (dodecahedron) | P\*, C |
| 4 | 35 | **36 – 60** | 60 from N(4,10) ≤ 60 (600-cell / Salihov [Sal75], input i2 of [LS14]) and U2. Nothing better was found in the sources read | P\* |
| 5 | 70 | **71 – 360** | 360 = N(5,10) bound r2 of [LS14] Table 3, then U2. GUB = 494 | P |
| 6 | 126 | **127 – 615** | [LS14] Table 3, r6 | P |
| 7 | 210 | **211 – 1200** | U2 from N(8,8) ≤ 1200. Sawa–Xu [SX14] give explicit rational index-8 formulas in all dimensions; their counts are not tabulated here (?) | P (bound), ? (Sawa–Xu counts) |
| 8 | 330 | **331 – 1200** | [LS14] r8, from N(8,10) ≤ 1200 (de la Harpe–Pache–Venkov [dlHPV07], input i4) | P |

### p = 10 (k = 5), T(n,5) = C(n+4,5). Tight only for n = 24 (Leech, N(24,10) = 98 280), so lower = T+1 here

| n | T | N(n,10) | Upper bound source | Status |
|---|---|---|---|---|
| 2 | 6 | **6** | E1 | P |
| 3 | 21 | **22 – 31** (numerically ≤ 24, §4) | 31: computed in this audit. Icosahedral orbits: 6 icosahedron axes, 10 dodecahedron axes and 15 icosidodecahedron axes, with unit axes and exact weights 125/252, 27/140 and 128/315 (all positive). See `experiments/ALG-004/orbits.py`. Whether Rez92 already contains this or something better is unknown (?). [Fla25] §5.2: "s = 5 is the first power of unknown rank" in three variables (complex rank). GUB = 65 | C (upper), P (lower) |
| 4 | 56 | **57 – 60** | 60: 600-cell, 120 vertices / 60 axes, an 11-design (Salihov 1975 [Sal75]; input i2 of [LS14]) | P\* |
| 5 | 126 | **127 – 360** | [LS14] Table 3, r2 | P |
| 6 | 252 | **253 – 1296** | [LS14] Table 3, r7 | P |
| 7 | 462 | **463 – 1200** | U2 from N(8,10) ≤ 1200 | P |
| 8 | 792 | **793 – 1200** | [dlHPV07], input i4 of [LS14] | P\* |

Related exact values outside the window, as reported by [LS14] Table 1:

- N_ℝ(23, 6) = 2300 and N_ℝ(24, 10) = 98 280 (tight designs, DGS77).
- N_ℝ(23, 4) = 276 (tight 5-design, 552 points) per [Fla25] Thm 5.18 and DGS77.

[LS14] §1: "The exact values N_K(m,p) are unknown, except for some special cases."

## 4. Numerical probes (numerical evidence only, not proof)

Script: `experiments/ALG-004/search.py` (NumPy 2.5.5, SciPy 1.18.1, Python 3, seeds given).

- **Objective.** The script minimises the squared apolar (Bombieri) norm of the residual, F(A) = Σᵢⱼ ⟨aᵢ,aⱼ⟩^p − 2 Σᵢ ‖aᵢ‖^p + Π_{j<k}(n+2j)/(2j+1). F = 0 exactly when the identity holds.
- **Method.** L-BFGS from random starts.
- **"Found".** Means a relative residual of order 1e-16 (machine precision).

Calibration: the script recovers the known values N(3,4)=6, N(4,4)=11, N(6,4)=22, N(7,4)=28, N(3,6)=11 and N(3,8)=16, and fails one below each of them.

| (n, p) | m | Result (L-BFGS, best relative F; starts, seed) |
|---|---|---|
| (8, 4) | 37 / 38 / 39 / 40 | not found: 1.2e-2 / 1.1e-2 / 9.2e-3 / 3.8e-3 (40, 40, 30, 30 starts; seed 1) |
| (8, 4) | 41 / 42 / 43 | not found: 2.6e-3 / 1.3e-3 / 3.3e-4 (30 starts each; seed 2) |
| (8, 4) | 43 | not found again: 3.3e-4 (80 starts, seed 4), the same local-minimum value |
| (8, 4) | **44** | not found with seed 2 (8.7e-6), then **found** with seed 3 after 13 starts (2.8e-15) |
| (8, 4) | **45**, 46, 48, 50 | **found** (5.7e-15 at m = 45 after 2 starts, seed 2) |
| (4, 6) | 21 / 22 | not found: 9.1e-3 / 2.1e-3 (40 starts each; seed 1); m = 22 again 2.1e-3 with 100 starts (seed 3), the same local-minimum value |
| (4, 6) | 23 | found (2.1e-14 after 2 starts), consistent with Hardin–Sloane |
| (5, 6) | 36 / 37 / 38 | not found: 2.0e-2 / 1.3e-2 / 9.2e-3 (30 starts; seed 1) |
| (4, 8) | 36 / 37 / 38 / 40 | not found: 8.2e-3 / 6.1e-3 / 2.8e-3 / 1.8e-4 (30 starts; seed 1) |
| (3, 10) | 22 / 23 | not found: 7.3e-4 / 2.7e-4 (40 starts; seed 1); m = 23 again 2.7e-4 with 80 starts (seed 2) |
| (3, 10) | **24**, 25, 26 | **found** (1.5e-15 at m = 24, first start, seed 1) |

Polishing: `experiments/ALG-004/polish.py` runs Levenberg–Marquardt on point-evaluation residuals.

- (8,4), m = 45: max |Σⱼ⟨aⱼ,x⟩⁴ − 1| over 5000 fresh random unit vectors is 1.3e-15. The Jacobian of the residual map has rank 330, which equals dim of quartic forms in 8 variables.
- (3,10), m = 24: the same quantity is 4.4e-15, and the Jacobian rank is 66, which equals dim of the 10-ic forms in 3 variables.

- (8,4), m = 44: the max residual is 1.6e-15, but the Jacobian rank is only 323 < 330. The parameter count 44·8 − dim O(8) = 324 is below 330, so this is a **non-generic** configuration. It needs exact structure detection, for example its symmetry group, before it can be certified.

The two submersive solutions (m = 45 and m = 24) are non-degenerate: the residual map is a submersion there. A Newton–Kantorovich / Krawczyk interval certificate would then turn each into a **rigorous** existence proof of an exact real solution. This would give N(8,4) ≤ 45 and N(3,10) ≤ 24, but **this certificate has not been done**. Until it is, these bounds, and N(8,4) ≤ 44, are numerical evidence only. The vectors are committed as `experiments/ALG-004/sol_*.txt`.

Heuristic parameter count (not a theorem): a generic solution needs m·n − n(n−1)/2 ≥ C(n+p−1, p).

- This gives m ≥ 45 for (8,4), 23 for (4,6), 23 for (3,10) and 43 for (4,8).
- Symmetric constructions beat it: the 600-cell, E8, tight designs, and the special 44-term (8,4) solution.
- It explains why 23 is natural for (4,6), and why m = 23 deserves a longer search for (3,10).

Note that 45 coincides with Flavi's complex upper bound for rk(q₈²) ([Fla25] Thm 5.15). This may be a coincidence and should be investigated.

A failed local search is **not** evidence of non-existence in any rigorous sense. It only indicates where certificate searches should start.

## 5. Known traps

- **T1. n = 2 is classical.** N(2, 2k) = k+1, via regular polygons (E1), unique up to rotation. It is not a research target. ALG-003 is its k = 2 case.
- **T2. Tight cases are not open.** For (n,k) = (3,2), (7,2), (23,2), (8,3), (23,3), (24,5), N = T is attained by DGS tight designs. Conversely, L2 rules out N = T everywhere else, so the first open question is always whether N = T+1.
- **T3. Complex vs real rank.** Flavi's [Fla25] rank results (e.g. rk(q_n²) = T+1 for n ≥ 9, n ≠ 23, and 37 ≤ rk(q₈²) ≤ 45) concern complex Waring decompositions with possibly negative or complex coefficients. They give lower bounds for N, never upper bounds.
- **T4. Positivity.** Several classical identities have negative coefficients and do **not** give embeddings:
  - Reznick (10.35) as quoted in [Fla25] (5.4) has coefficient (4−n)/3 < 0 for n ≥ 5.
  - The BHMT family [Fla25] (5.21) has coefficient 2(5−n) < 0 for n ≥ 6.
  - Stroud's p = 6 family (5.20) is admissible only for n ≤ 8; at n = 8 the coordinate terms vanish.
- **T5. Designs vs cubature.** Reznick 1995 [Rez95] proves that no spherical 5-design (equal weights) in ℝⁿ, n ≥ 3, has n(n+1)/2 + 1 antipodal pairs. N(4,4) = 11 = T+1 does not contradict this: minimal embeddings use **unequal** weights. Design tables (Hardin–Sloane, Sloane's web tables) bound N from above only after halving antipodal sets, and they may be far from N.
- **T6. Index conventions.** "Index p" (homogeneous degree p, projective) vs "degree p+1" (antipodal spherical formula) vs Reznick's s = p/2. Halve the point count when passing from an antipodal design to N.
- **T7. Secondary-source chains.** Many entries above (P\*) rely on [Fla25] or [LS14] quoting Rez92 or Shatalov's thesis, which were not read. Before a Lean statement cites a value, open the primary source.

## 6. Ranked candidates for certificate search or formalization

1. **(n, k) = (8, 2): N(8,4) ∈ [37, 51]; numerically ≤ 45.**
   - Smallest exponent, and the only p = 4 case with n ≤ 22 left open.
   - The gap of 14 is the largest relative gap at p = 4.
   - The real problem is explicitly distinct from Flavi's complex result (T3).
   - Numerical solutions exist with 45 terms (non-degenerate) and with 44 terms (special, non-generic configuration). Local search fails at m ≤ 43 (§4).
   - Immediate next steps:
     - an interval-arithmetic certificate for 45;
     - recovering the exact structure of the 44-term configuration, for example its stabiliser, which would give an algebraic certificate;
     - a check of whether Shatalov's thesis or later work already beats 51;
     - more intensive search at m = 37–43.
2. **(3, 5): N(3,10) ∈ [22, 31]; numerically ≤ 24.**
   - The upper bound 31 comes from an exact icosahedral certificate computed in this audit, possibly classical (?).
   - A non-degenerate 24-term numerical solution exists (§4), and 22 and 23 were not found.
   - The complex rank is also unknown ([Fla25] §5.2).
   - A Lean certificate for 31 needs √5 arithmetic only.
   - Smallest instance size of all candidates: 24 × 3 unknowns against 66 coefficients. The best first target for an interval or exact certificate, and for a Lean-checkable upper bound.
3. **(4, 3): N(4,6) ∈ [21, 23].**
   - A 30-year-old upper bound (Hardin–Sloane 1994) in only 4 variables.
   - Deciding 22 is a finite problem in moderate size: 22 × 4 unknowns against 84 sextic coefficients.
   - Local search fails at 21 and 22, which hints that 23 may be optimal. Proving it would need a new lower-bound technique beyond L2′, for example an SDP or Gram-matrix obstruction in the style of [Fla25] §5.3.
4. **(4, 5): N(4,10) ∈ [57, 60].**
   - A very small gap above the 600-cell.
   - It is a good test case for the Lyubich–Yudin bound L3, which has not been evaluated here.
5. **(5, 3), (6, 3), (7, 3):** ranges [36, 41], [57, 63], [85, 91]. These are natural follow-ups once tooling for (4,3) exists.

Formalization-ready exact cases, which are not open but are good next Lean milestones after ALG-003:

- The general lower bound N(n,2k) ≥ T(n,k) (linear algebra: a catalecticant or apolarity argument).
- N(3,4) = 6: an icosahedral identity over ℚ(√5), plus the lower bound.
- N(3,6) = 11, which needs the "no tight representation" argument for the lower bound.

## 7. Verification ledger

**Sources actually read (full text unless stated).**

- [Lyu08] (arXiv 0712.0214).
- [Lyu07] (arXiv math/0703569).
- [NS14] (arXiv 1204.1779).
- [LS14] (arXiv 1310.4562).
- [Fla25] (arXiv 2411.03161v2).
- [SX14] (arXiv 1108.3385, skimmed).
- [HS94]: abstract only (DIMACS TR 93-54).
- [Rez95]: zbMATH review via MaRDI portal.

**Not read; cited through the above.** Rez92, LV93, DGS77, BD79/BD80, Sha01, GS81, Sal75, dlHPV07, Kempner 1912, Stroud 1967/1971.

**Entry counts in the §3 table (28 cells: 7 values of n × 4 exponents).**

- The 4 cells with n = 2 come from E1, which is stated in [LS14] and [Lyu07]: P.
- Of the 24 cells with n = 3, …, 8:
  - **10 are P**: every number in the cell is stated in a source read here.
  - **13 are P\***: they rest on a primary source (mostly Rez92, DGS77, Sha01, Sal75 or dlHPV07) that is quoted by a source read here but was not opened.
  - **1 is C**: N(3,10) ≤ 31. This upper bound was computed here and its literature status is "?". The lower bound in that cell is P.
- **Exact recomputations in this audit (C).** 6 cells: the identities behind N(3,4) = 6, N(3,6) = 11, N(3,8) = 16, Kempner's 24 for (4,6), Stroud's 41 for (5,6), and the new 31 for (3,10). These scripts verify the upper-bound identities only, not the minimality claims.
- **Numerical only (N).** N(8,4) ≤ 45 (non-degenerate), N(8,4) ≤ 44 (special configuration) and N(3,10) ≤ 24 (non-degenerate). Each is a non-degenerate approximate solution, not yet certified.
- **Explicitly "à vérifier" (?), 5 items:**
  - whether 51 for N(8,4) matches Shatalov's thesis, and whether anything better is in the literature;
  - whether Rez92 or later work already lists N(3,10) ≤ 31 or better;
  - the Sawa–Xu counts for p = 8;
  - whether anything better than 60 is known for N(4,8);
  - whether N(4,6) ≤ 23 has been improved since 1994. This was only checked against [NS14] and [LS14], 2013–2014, which still use 23.

## References

- [BD79/BD80] E. Bannai, R. M. Damerell, Tight spherical designs I, J. Math. Soc. Japan 31 (1979); II, J. London Math. Soc. 21 (1980) 13–30.
- [DGS77] P. Delsarte, J. M. Goethals, J. J. Seidel, Spherical codes and designs, Geom. Dedicata 6 (1977) 363–388.
- [DJP98] F. Delbaen, H. Jarchow, A. Pełczyński, Subspaces of Lp isometric to subspaces of lp, Positivity 2 (1998) 339–367.
- [dlHPV07] P. de la Harpe, C. Pache, B. Venkov, Construction of spherical cubature formulas using lattices, St. Petersburg Math. J. 18 (2007) 119–139.
- [Fla25] C. Flavi, Decompositions of powers of quadrics, arXiv:2411.03161v2 (2025).
- [GS81] J. M. Goethals, J. J. Seidel, Cubature formulae, polytopes, and spherical designs, in: The Geometric Vein, Springer (1981) 203–218.
- [HS94] R. H. Hardin, N. J. A. Sloane, Expressing (a²+b²+c²+d²)³ as a sum of 23 sixth powers, J. Combin. Theory Ser. A 68 (1994) 481–485.
- [Kön95] H. König, Isometric imbeddings of Euclidean spaces into finite-dimensional ℓp-spaces, Banach Center Publ. 34 (1995) 79–87.
- [LS14] Yu. I. Lyubich, O. A. Shatalova, A recursive construction of projective cubature formulas and related isometric embeddings, arXiv:1310.4562v2 (2014).
- [LV93] Yu. I. Lyubich, L. N. Vaserstein, Isometric embeddings between classical Banach spaces, cubature formulas, and spherical designs, Geom. Dedicata 47 (1993) 327–362.
- [Lyu08] Yu. I. Lyubich, Upper bound for isometric embeddings ℓ₂ᵐ → ℓ_pⁿ, Proc. Amer. Math. Soc. 136 (2008) 3953–3956 (arXiv:0712.0214).
- [Lyu07] Yu. I. Lyubich, Lower bounds for projective designs, cubature formulas and related isometric embeddings, arXiv:math/0703569 (2007 preprint; journal version à vérifier).
- [NS14] H. Nozaki, M. Sawa, Remarks on Hilbert identities, isometric embeddings, and invariant cubature, St. Petersburg Math. J. 25 (2014) 615–646 (arXiv:1204.1779).
- [Rez92] B. Reznick, Sums of even powers of real linear forms, Mem. Amer. Math. Soc. 96 (1992), no. 463.
- [Rez95] B. Reznick, Some constructions of spherical 5-designs, Linear Algebra Appl. 226–228 (1995) 163–196.
- [Sal75] G. N. Salihov, Cubature formulas for a hypersphere that are invariant with respect to the group of the regular 600-face, Soviet Math. Dokl. 16 (1975) 1046–1050.
- [Sha01] O. Shatalov, Isometric embeddings ℓ₂ᵐ → ℓ_pⁿ and cubature formulas over classical fields, Doctoral thesis, Technion (2001).
- [SX14] M. Sawa, Y. Xu, On positive cubature rules on the simplex and isometric embeddings, Math. Comp. 83 (2014) 1251–1277 (arXiv:1108.3385).
