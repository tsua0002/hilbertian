# Hilbertian

Open research laboratory on Hilbertian structures in Banach spaces, combining Lean 4, computational experiments and AI-assisted mathematics.

## Starting point
For the Euclidean unit ball B in R^n, Lebesgue measure and 1 ≤ p < ∞, rotational invariance gives
||<a,x>||_{L^p(B)} = C(n,p)||a||₂,
where C(n,p)^p = π^((n-1)/2) Γ((p+1)/2)/Γ((n+p+2)/2).
Thus the space of linear forms is Hilbertian even for p ≠ 2.

In dimension two, ∫_B |xy|^p = Γ((p+1)/2)^2/Γ(p+2).
More generally over the unit ℓ_q ball, the monomial moment is
4 Γ((a+1)/q) Γ((b+1)/q)/(q² Γ(1+(a+b+2)/q)).
These are classical calculations, not novelty claims.

## Main research target
Determine or improve bounds for the minimum N such that ℓ₂^n embeds linearly and isometrically into ℓ_{2k}^N. Equivalently, find positive sums of even powers of real linear forms representing (X₁²+…+Xₙ²)^k. This connects cubature, projective designs and polynomial identities.

## Getting started
Read `AGENTS.md` and `ROADMAP.md`. Run `bash scripts/setup.sh` to install the pinned toolchain, fetch dependencies, and build the project.

If the Mathlib cache server is unreachable, run `bash scripts/setup.sh --from-source`. Lake still fetches the pinned Git dependencies when needed and builds the required modules locally.

See Problems/README.md for the research register. See literature/README.md for starting references. No new mathematical result is claimed at initialization.
