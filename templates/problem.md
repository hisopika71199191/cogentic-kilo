# Problem Statement

## Title
<!-- Short descriptive title -->

## Configuration
- `lean4_post_check`: `false` <!-- Set to true if post-acceptance Lean 4 formalization is requested or active in a Lean 4 workspace -->

## Formal Statement
<!-- Exact mathematical, algorithmic, or formal claim to prove or refute -->

## Definitions & Notation
<!-- Explicit domains, quantifiers, and ambient assumptions -->

## Acceptance Criteria
- Complete, self-contained natural-language proof (or explicit counterexample / impossibility proof).
- Must pass `cogentic-verifier` (isolated), `cogentic-comparator` (side-by-side), and `cogentic-auditor` Mode B (manuscript audit).
- If `lean4_post_check` is `true`, run `cogentic-formalizer` post-acceptance with two-way triage (`VERIFIED` / `MATH_FLAW` / `TOOLING_BLOCKED`).
