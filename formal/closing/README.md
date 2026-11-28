# Strictness of the Gaussian-noise comparison

For a base measure positive on open sets, the integrated Jensen gap is strictly positive if a centered body supplies a positive-radius norm lower bound and the noise has positive first norm moment. The source states the integrability, continuity and pointwise Jensen hypotheses explicitly.

The symplectic polar decomposition, Gaussian covariance identity, verification of these hypotheses for the support function and equality characterization are in the manuscript.

[Lean proof](Certificate.lean) · [Paper](../../paper/manuscript.pdf)

Run `python3 formal/closing/verify.py` from the repository root with the pinned Lean toolchain and mathlib dependencies available. The workflow sets up those versions, compiles the proof, and checks the names and axioms of the public declarations printed by the file.
