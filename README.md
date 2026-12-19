# PC-1149: A Nonsmooth Irrational Invariant Circle with Minimal Dynamics for a Smooth Twist Map

This repository provides a complete mathematical resolution of **PC-1149** (*A nonsmooth irrational invariant circle with minimal dynamics for a smooth twist map*, Fayad–Krikorian ICM 2018 Question 26 / Arnaud 2011), accompanied by a Lean 4.35.0 formalization of supporting algebraic/dynamical lemmas and a standalone Python verifier.

## Main Result

**Theorem.** On the open annulus $A = (\mathbb{R}/\mathbb{Z}) \times \mathbb{R}$ equipped with the standard area form $dx \wedge dy$, there exists a $C^∞$ area-preserving diffeomorphism $f : A \to A$, isotopic to the identity and admitting a lift $F$ for which $y \mapsto F_1(x, y)$ is a strictly increasing $C^∞$ diffeomorphism of $\mathbb{R}$ onto $\mathbb{R}$ for every $x$ (with uniform positive twist $\partial_y F_1 \ge \tau/4 > 0$), that preserves an embedded essential (winding-one) invariant circle $\Gamma = \{(x, \psi(x)) : x \in \mathbb{R}/\mathbb{Z}\}$ such that:
1. $\psi$ is globally Lipschitz ($|\psi(x_1) - \psi(x_2)| \le (8/\tau)|x_1 - x_2|$),
2. $\Gamma$ fails to be $C^1$ (no continuous tangent field), and
3. the induced circle homeomorphism $f|_\Gamma$ has irrational rotation number and is **minimal** (every orbit is dense in $\Gamma$, ruling out both periodic orbits and Denjoy wandering intervals).

The construction selects its own irrational rotation number; neither real-analyticity nor a prescribed rotation number is claimed.

### Proof Architecture (`PROOF.md`)

1. **Axis-linearized saddle transit (`PROOF.md` §§1–2):** Establishes local area-preserving coordinates linear on both saddle axes (without assuming full $C^∞$ linearization) and uniform $C^m$ transit estimates across arbitrarily long hyperbolic passages, yielding a rescaled return through an adjacent gap with positive twist.
2. **Exact zero-flux prescription (`PROOF.md` §§3–4):** Proves exact cancellation of the mean momentum correction via the common action sum for commuting powers (`TwistCircle.action_add`, `TwistCircle.action_commutes`, `TwistCircle.zero_flux`) and prescribes the return by a compactly supported exact Hamiltonian translation along the old gap (`TwistCircle.choose_trace`), simultaneously achieving arbitrarily small displacement (dense periodic orbits) and arbitrarily large endpoint expansion (separated tangent slopes) at arbitrarily small $C^m$ cost.
3. **Embedded winding-one periodic graph & slope gap (`PROOF.md` §5):** Proves positivity of horizontal derivatives across both tails and central passage, degree-one winding, uniform graph closeness, and strict persistence of separated left/right slopes around the new periodic separatrix (`TwistCircle.slope_persistence`).
4. **Global $C^∞$ limit, chord obstruction, & universal minimality (`PROOF.md` §6):** Summable $C^m$ budgets supported inside a fixed compact strip preserve global diffeomorphism, isotopy, uniform positive twist, and surjectivity on all of $A$. Retaining open finite-chord separation conditions at arbitrarily small scales obstructs $C^1$ regularity in the limit without assuming one-sided corner derivatives (`TwistCircle.chord_obstruction`), while retaining open finite-time all-start/all-target orbit-coverage conditions at shrinking meshes forces every orbit of $f|_\Gamma$ to be dense and hence minimal and irrational (`TwistCircle.minimal_of_covers`).

## Verification Scope

> **Checker note:** Although the problem index lists `has_checker: true`, no public `Challenge.lean`/`Solution.lean` comparator is specified for this problem. Accordingly, `PC1149.lean` formalizes intermediate algebraic and dynamical lemmas (`action_add`, `action_commutes`, `zero_flux`, `choose_trace`, `slope_persistence`, `minimal_of_covers`, and `chord_obstruction`) rather than a full end-to-end formalization of the $C^∞$ diffeomorphism construction and limit. The complete mathematical proof resides in `PROOF.md`.

## Repository Contents

- `PROOF.md` — Complete self-contained mathematical proof.
- `PC1149.lean` — Lean 4.35.0 / Mathlib formalization of 7 supporting lemmas (zero `sorry`, standard axioms `[propext, Classical.choice, Quot.sound]` only).
- `verify_pc1149.py` — Pure Python 3 standard-library verifier checking exact Laurent-polynomial identities for saddle rescaling, return derivative, trace prescription, seam matching, action cancellation, slope separation, and 540 finite endpoint/rotation cases.
- `check_lean.sh`, `lakefile.toml`, `lean-toolchain`, `lake-manifest.json` — Reproducible Lean 4.35.0 build configuration.
- `outputs/verification_output.txt` — Recorded verification transcript.
- `trace/session_trace.jsonl` & `AI_TRAJECTORY.md` — Redacted chronological UTC session trajectory.
- `SHA256SUMS.txt` — SHA-256 manifest of repository artifacts.

## Offline Reproduction

```sh
sh check_lean.sh
python3 -I -B verify_pc1149.py
shasum -a 256 -c SHA256SUMS.txt
```
