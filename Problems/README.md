# Research register
| ID | Statement | Status |
|---|---|---|
| ALG-001 | (x²+y²)² = (2/3)(x⁴+y⁴)+(1/6)((x+y)⁴+(x-y)⁴) | classical identity; formally verified by `Hilbertian.quartic_four` |
| ALG-002 | (x²+y²)² = (8/9)x⁴+(1/18)(x+√3 y)⁴+(1/18)(x-√3 y)⁴ | classical identity; formally verified by `Hilbertian.quartic_three` (with s² = 3) |
| ALG-003 | Minimum N for isometric ℓ₂² into ℓ₄^N is 3 | classical (see Reznick 1992, Lyubich–Vaserstein 1993); formally verified by `Hilbertian.least_l2_l4_dimension` |
| ALG-004 | Minimum N for isometric ℓ₂^n into ℓ_{2k}^N | research family; exact open instances require literature audit |
| ALG-005 | Any isometric ℓ₂^n into ℓ_{2k}^N has N ≥ C(n+k-1, k) | classical (see Reznick 1992, Lyubich–Vaserstein 1993); formally verified by `Hilbertian.choose_le_of_evenLp_embedding` |
| ALG-006 | Minimum N for isometric ℓ₂³ into ℓ₄^N is 6 | classical (icosahedron; see Reznick 1992); formally verified by `Hilbertian.least_l2_l4_dimension_three` |
| ALG-007 | Minimum N for isometric ℓ₂² into ℓ_{2k}^N is k+1, k ≥ 1 | classical (regular polygon); lower bound formally verified by `Hilbertian.succ_le_of_plane_evenLp_embedding`, upper bound pending (see `handoffs/ALG-007.md`) |
| ANA-001 | Linear forms on Euclidean balls have Lp norm proportional to Euclidean coefficient norm | classical; formalization pending |
| ANA-002 | Disk and ℓ_q-ball monomial moment formulas | classical; formalization pending |
| ANA-003 | Derivatives of log Gamma encode integer zeta values | classical; formalization pending |
| GEO-001 | Characterize centrally symmetric bodies whose Lp centroid body is an ellipsoid | classical rigidity for non-even p; even p moment conditions |
| GEO-002 | Classify homothetic fixed points of centroid operators | literature audit required; do not assume open |
| GEO-003 | Quantitative stability of Euclidean sections | literature audit required |
