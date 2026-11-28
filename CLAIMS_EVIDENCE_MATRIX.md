# Claims and evidence

| Claim | Evidence | Scope |
| --- | --- | --- |
| Global linear minimum at every J-invariant convex body | [Theorem 1](paper/manuscript.pdf) and [proof outline](proof/PROBLEM_AND_PROOF.md) | Compact, convex, nonempty interior, standard complex structure |
| Equality exactly for orthogonal symplectic maps | Strict conditional Jensen gap in [Theorem 1](paper/manuscript.pdf) | The full support of the standard Gaussian is essential to the given strictness argument |
| Toric and Lagrangian bidisk results | [Corollary](paper/manuscript.pdf), J-invariance of the relevant bodies | Linear symplectic orbit |
| Square stretch and special-linear contrast | [Worked examples](paper/manuscript.pdf), [exact replay](verification/src/replay.py) and [figure](visualization/squeezing-a-square.gif) | Finite fixtures and explicitly integrated widths |
| Exact source target and near matches | [Literature audit](audits/public_safe_reports/LITERATURE_AUDIT.md) | Bounded primary-source comparison |

**Partial formalization.** For a base measure positive on open sets, the integrated Jensen gap is strictly positive if a centered body supplies a positive-radius norm lower bound and the noise has positive first norm moment. The source states the integrability, continuity and pointwise Jensen hypotheses explicitly. The symplectic polar decomposition, Gaussian covariance identity, verification of these hypotheses for the support function and equality characterization are in the manuscript. [Lean source](formal/closing/Certificate.lean)
