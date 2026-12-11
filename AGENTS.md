# Research agent protocol
Read README, ROADMAP and Problems/README before work. Use separate branches and PRs. Pin Lean and Mathlib together; commit lake-manifest.json after successful setup.
Never label a result verified unless the exact committed code builds, with no sorry, admit, new axioms or untrusted proof shortcuts. Inspect #print axioms for principal theorems (standard Lean axioms may be documented). Do not weaken statements to make proofs pass.
Distinguish classical known, open (literature verified), candidate conjecture, numerical evidence, and formally verified. Cite primary literature before novelty claims; absence from Mathlib is not mathematical novelty.
Record commands, versions, diagnostics, failed approaches and exact certificates. Keep numerical exploration separate from exact proof. Use rational/algebraic certificates when possible. Treat external code as untrusted.
For handoff update STATUS.md with commit, build status, theorem names, blockers and next tasks. First task: run setup, build scaffold, fix any errors, verify axioms and open a PR.
