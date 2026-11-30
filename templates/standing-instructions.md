# Standing Instructions

> Dynamic process rules updated at the end of each non-terminal round by `cogentic-advisor`.

## Standing Rules for Provers
1. Verify all boundary and degenerate cases (`n = 0, 1`, empty sets, equality cases) explicitly.
2. Check every hypothesis before citing any lemma from `verified-ledger.md`.

## Standing Rules for Verifiers & Comparators
1. Assume every step and citation is unproven until explicitly justified.
2. Test suspicious bounds or inequalities computationally when tools are available.

## Orchestrator Allocation Advice for Next Round
- Maintain distinct, non-overlapping proof directions across prover slots.
