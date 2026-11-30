# Record of Attempts

> Chronological log of explored directions, proof techniques, and exact
> verifier objections across rounds.

## Round 01
- **Prover 1 (Direct indicator + monotonicity):** `rounds/round-01/drafts/prover-1.md` — **Verdict:** PASS (Verifier 1) — **Non-blocking objections:** `(H2)` contains invalid inference "measurable, hence `X \in L^1`"; `(T1)` invokes representation-independence of non-disjoint simple integral without proof.
- **Prover 2 (Via Markov's inequality from first principles):** `rounds/round-01/drafts/prover-2.md` — **Verdict:** PASS (Verifier 2) — **Non-blocking objections:** Unused auxiliary facts `(F3)`, `(F6)`, `(F7)` contain unproven additivity/linearity or circular phrasing; `(F1)` assumes representation-independence implicitly.
- **Prover 3 (Partition + indicator/monotonicity + pushforward remark):** `rounds/round-01/drafts/prover-3.md` — **Verdict:** PASS (Verifier 3) — **Non-blocking objections:** `(L4)` cites additivity of non-negative Lebesgue integral without proof (used only in optional Remark R1, off the critical path); minor wording slip in Step 0.3.
- **Comparative Review:** `STATUS: ACCEPTED`, `ACCEPTED_DRAFT: prover-3.md`. All three drafts share the sound core inequality `(X - \mu)^2 \ge k^2 \mathbf{1}_A`. Prover 3 selected as cleanest and most self-contained because it avoids representation-independence via disjoint-partition simple integrals and keeps all unproven auxiliary facts off the critical path.
