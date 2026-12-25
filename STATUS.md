# Status

## ALG-005 and ALG-006

Branch `claude/dazzling-cerf-kcvj0f`, started from `1c3d20c`. `bash scripts/setup.sh` succeeded with the Mathlib cache (no HTTP 403 in this environment), with Lean v4.19.0 (`6caaee842e94`) and Mathlib `c44e0c8ee63c`. `lake build` succeeds on this branch.

- `Hilbertian.nonempty_evenLp_embedding_iff`: Mathlib linear isometries from `EuclideanSpace ℝ (Fin n)` to `PiLp (2k)` on `Fin N → ℝ` exist exactly when `‖x‖^(2k)` is a sum of N `2k`-th powers of linear forms (`IsPowerRepresentation`). This covers the equivalence of ROADMAP step 2.
- `Hilbertian.IsPowerRepresentation.choose_le` and `Hilbertian.choose_le_of_evenLp_embedding`: N ≥ C(n+k-1, k). The proof uses rotation invariance of the degree-2k moments and reflections, without integration.
- `Hilbertian.succ_le_of_plane_evenLp_embedding`: N ≥ k+1 when n = 2.
- `Hilbertian.least_l2_l4_dimension_three`: the least N for ℓ₂³ into ℓ₄^N is 6.

`#print axioms` reports only `propext`, `Classical.choice` and `Quot.sound` for all of them. All results are classical; no novelty is claimed.

The older `LpTwo.lean` still uses its own coordinate norms; the bridge to `EvenLp 2 N` is not written.

Next: independent review of this branch and the ALG-007 upper bound, both described in `handoffs/ALG-007.md`.

## Earlier work

Register update (documentation only, no Lean change, not rebuilt): ALG-001 and ALG-002 now point to the theorems that already prove them, ALG-003 is marked classical as well as formally verified, and Reznick (1992) is added to the bibliography as the primary reference for ALG-004. Next task unchanged: literature audit of exact minima before choosing an open (n,k).
The source build succeeded with Lean v4.19.0 (`6caaee842e94`) and Mathlib v4.19.0 (`c44e0c8ee63ca166450922a373c7409c5d26b00b`). The project checkout started from `94c008f` and includes the generated `lake-manifest.json`.

`bash scripts/setup.sh --from-source` completed successfully. The default cache download returned HTTP 403 for `lakecache.blob.core.windows.net` in the Cloud environment.

Lean compiled the classical identities `Hilbertian.quartic_four` and `Hilbertian.quartic_three`. `#print axioms` reported `propext`, `Classical.choice`, and `Quot.sound` for both. The source setup changes are in commit `7352eef` and [PR #1](https://github.com/tsua0002/hilbertian/pull/1).

## ALG-003

`lake build` succeeded on the milestone branch `codex/quartic-isometric-embedding`. The coordinate model uses real linear maps between `Fin n → ℝ` spaces with explicit ℓ₂ and ℓ₄ norms.

- `Hilbertian.quarticEmbedding` defines the map using fourth roots of the three quartic weights. `Hilbertian.quarticEmbedding_fourth_power` proves the quartic sum identity, and `Hilbertian.quarticEmbedding_isometric` proves norm preservation.
- `Hilbertian.IsL2L4Embedding.distance_eq` and `Hilbertian.IsL2L4Embedding.injective` prove distance preservation and injectivity for every map satisfying the predicate.
- `Hilbertian.l2Norm_parallelogram` and `Hilbertian.l4Norm_two_not_parallelogram` establish the obstruction used by `Hilbertian.no_l2_l4_embedding_two`. Injectivity into dimension two implies surjectivity, so the two coordinate unit vectors would satisfy the Euclidean parallelogram law.
- `Hilbertian.three_le_of_l2_l4_embedding` rules out every smaller dimension. `Hilbertian.least_l2_l4_dimension` proves that three is the least possible target dimension.

The axiom audit for `Hilbertian.quarticEmbedding_isometric`, `Hilbertian.no_l2_l4_embedding_two`, and `Hilbertian.least_l2_l4_dimension` reports only `propext`, `Classical.choice`, and `Quot.sound`. ALG-003 is fully proved and has no mathematical blockers. The general minimum-dimension problem (ALG-004) and the analytic formalizations (ANA-001 and ANA-002) remain outside this milestone. The HTTP 403 for the Mathlib cache remains an environment issue, and `bash scripts/setup.sh --from-source` is available.
