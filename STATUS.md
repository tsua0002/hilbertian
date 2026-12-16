# Status

Register update (documentation only, no Lean change, not rebuilt): ALG-001 and ALG-002 now point to the theorems that already prove them, ALG-003 is marked classical as well as formally verified, and Reznick (1992) is added to the bibliography as the primary reference for ALG-004. The literature audit of exact minima that was listed as the next task is now done; see the next paragraph.

ALG-004 literature audit done (documentation and scratch experiments only, no Lean change, not rebuilt): see `docs/research/ALG-004-minima-audit.md` and `experiments/ALG-004/`. Exact values recorded for n ≤ 8, p ∈ {4,6,8,10} where known, e.g. N(4,4)=11, N(3,6)=11, N(3,8)=16, N(7,4)=28, N(8,6)=120. Open ranges include N(8,4) ∈ [37,51], N(4,6) ∈ [21,23], N(4,10) ∈ [57,60], and N(3,10) ∈ [22,31], where 31 is an exact icosahedral certificate computed in the audit. Numerical evidence only, not certified: N(8,4) ≤ 44 (a 45-term solution is non-degenerate) and N(3,10) ≤ 24. Local search finds nothing for N(4,6) at 21 or 22. Next task: certify the numerical N(8,4) ≤ 45 / 44 (top candidate) and N(3,10) ≤ 24 by interval or exact arithmetic, then attack N(4,6) ∈ [21,23]. In parallel, formalize the general lower bound N(n,2k) ≥ C(n+k−1,k) in Lean.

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
