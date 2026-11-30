# Standing Instructions

> Dynamic process rules updated at the end of each non-terminal round by `cogentic-advisor`.

## Standing Rules for Provers
1. Verify all boundary and degenerate cases (`\sigma^2 = 0`, `k > 0`, measurability of sets, integrability of indicators) explicitly.
2. Check every hypothesis before citing any lemma from `verified-ledger.md`.
3. Keep the proof completely self-contained in natural-language mathematical prose (do NOT write Lean 4 code during discovery).

## Standing Rules for Verifiers & Comparators
1. Assume every step and citation is unproven until explicitly justified.
2. Check measurability, integrability, non-negativity, and edge cases (`\sigma = 0`) carefully.

## Orchestrator Allocation Advice for Next Round
- Maintain distinct, non-overlapping proof directions across prover slots.
