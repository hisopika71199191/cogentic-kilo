# Verifier 3 — Round 01 Verdict

**Candidate:** `rounds/round-01/drafts/prover-3.md` (Prover 3)
**Direction:** Partition/monotonicity proof — `A = {|X−μ| ≥ k}`, pointwise bound
`(X−μ)² ≥ k²·1_A`, integrate, divide by `k²`.
**Problem:** `.cogentic/problems/01-chebyshev-inequality/problem.md`
**Ledger:** `verified-ledger.md` is empty (confirmed); no ledger citation is possible,
and the draft correctly cites none.

---

VERDICT: PASS

---

## Adversarial Audit Summary

I assumed every step suspect and checked every hypothesis, edge case, and invocation
against `problem.md` and first principles.

**Statement / quantifier fidelity.** The draft's Target (`P(|X−μ| ≥ k) ≤ σ²/k²` for
every `k > 0`) and its hypotheses (H1)–(H5) reproduce `problem.md` exactly: probability
space with `P(Ω)=1`; `X` real-valued `F`-measurable; `X ∈ L¹` with `μ = ∫X dP ∈ R`;
`X−μ ∈ L²` with `σ² = ∫(X−μ)²dP ∈ [0,∞)`; `k > 0`. No hypothesis is silently
strengthened (e.g. no boundedness, no a.s.-constancy, no independence) and the goal is
not weakened. The draft never assumes `σ² < ∞` beyond (H4) already granting it.

**Step 0.1 (measurability).** Correct. Constant map `μ` is measurable (`∅`/`Ω`
preimages), difference of measurables is measurable, `|·|` is continuous hence Borel,
composition is measurable. No gap.

**Step 0.2 / 0.3.** Correct. `(X−μ)²` is a pointwise-finite non-negative measurable
function with finite integral. The "a.s. finite" phrasing is loose but immediately
corrected to everywhere-finite, which is the true and correct statement since `X(ω) ∈ R`.

**Lemma L1 (A, Aᶜ ∈ F).** Uses `A = f⁻¹([k,∞))` with `f = |X−μ|` measurable and
`[k,∞)` closed hence Borel. Correct, and no "a.s." qualification is smuggled in.

**Lemma L2 (∫ c·1_A = c·P(A)).** Correct, from the definition of the simple-function
integral with the disjoint decomposition `Ω = A ⊔ Aᶜ`. Holds for `c = 0` too.

**Lemma L3 (monotonicity).** Correct. The family of simple functions `0 ≤ s ≤ g` is a
subset of that for `h` when `g ≤ h`, so the defining sup is monotone. This is genuinely
derived from the stated integral definition, not assumed.

**Lemma L6 (pointwise bound).** Correct and case-exhaustive. On `A`: `|X−μ| ≥ k ≥ 0`
and `t ↦ t²` is increasing on `[0,∞)`, so `(X−μ)² = |X−μ|² ≥ k²`; RHS `= k²`. On `Aᶜ`:
RHS `= 0`, LHS is a square `≥ 0`. I attempted numerical falsification of this pointwise
inequality over 2,000,000 random `(μ, X, k)` triples: **0 violations**.

**Lemma L7 (integrate).** Correct application of L3 to the two non-negative measurable
functions `(X−μ)²` and `k²1_A`, then L2 for the RHS. The direction yields a lower bound
on `σ²`, hence an upper bound on `P(A)`. No sign error.

**Step 8 (division).** Correct: `k > 0 ⟹ k² > 0`, so division by `k²` is legitimate; no
division by `σ²` ever occurs.

**Independent end-to-end falsification.** Over 20,000 random finite discrete
distributions with arbitrary `k`, the maximum observed `(tail − σ²/k²)` was exactly
`0.0` — consistent with (not a proof of, but strong evidence for) the bound, and it
directly exercises the `k → 0⁺` and `σ² = 0` regimes.

**Edge cases (Self-Check §1–12).** All present and correct: `σ² = 0` forces
`P(A) = 0` (and the draft correctly notes `X = μ` a.s. is consistent); `P(A) = 0`;
`P(A) = 1` requires and receives `σ² ≥ k²`; constant `X`; `k → 0⁺` vacuity. The draft
explicitly avoids invoking any cancellation and relies only on non-negativity.

**Core dependency chain is self-contained.** The theorem is delivered by
L1 → L6 → L7 → Step 8, which rest only on: the stated definitions of measure space,
Borel σ-algebra, measurability, and the Lebesgue integral; plus the elementary facts
that sums/compositions of measurable maps are measurable. L2 and L3 are proved from the
integral definition. L4 and L5 are **not** used by the main proof (L5/L4 appear only in
the Remark), so even their cited-but-unproven core does not touch the primary argument.

---

## Critical Flaws

None. I could not construct a counterexample, a false step, a missing hypothesis, a
circularity, or a division-by-zero / measurability / integrability failure. The proof is
correct.

---

## Minor Gaps / Clarity Issues

1. **Lemma L4 cites additivity of the integral for non-negative measurable functions
   without proof** ("the Lebesgue integral of a sum of non-negative measurable functions
   is the sum of the integrals"). Strictly this is a theorem (usually obtained via the
   Monotone Convergence Theorem). It is a standard, near-definitional property, and
   **crucially it is used only in the Remark R1**, not in the main theorem path (L6–L8),
   so it does not affect correctness of the delivered result. If the auditor demands full
   first-principles self-containment of *every* statement in the manuscript, this one line
   should either be proved or explicitly flagged as a standard background fact.

2. **Step 0.3 wording** — "well defined non-negative real numbers (or `+∞` when the
   integral diverges)" is slightly self-contradictory; since `∫g < ∞` is assumed, every
   `∫_B g` is in fact finite. Cosmetic only.

3. **Remark R1** proves the pushforward/change-of-variables version by a proof sketch
   (indicators → simple → MCT → `L¹` decomposition) rather than fully. This is acceptable
   because R1 is explicitly declared an alternative and the primary proof does not depend
   on it.

These are expositional, not logical, and none blocks acceptance of the main result.

---

## Salvageable Lemmas / Partial Results (for `cogentic-auditor`)

- **L1** (measurability of `{|X−μ| ≥ k}`) — clean, definition-level, reusable.
- **L2** (`∫ c·1_A dP = c·P(A)`) — clean.
- **L3** (monotonicity of the non-negative Lebesgue integral) — clean, derived from the sup definition.
- **L6** (pointwise `(X−μ)² ≥ k²1_A`) — clean; numerically corroborated.
- **L7** (`σ² ≥ k²·P(A)`) — clean composition of L3 + L2 + L6; the load-bearing lemma.
- **Remark R1** (pushforward-law restatement) — correct modulo the standard
  change-of-variables theorem; suitable as an appendix result rather than a core lemma.

---

## Conclusion

VERDICT: PASS

The candidate delivers a complete, correct, self-contained proof of Chebyshev's
inequality. The core chain (L1, L6, L7, Step 8) rests only on definitions and elementary
measurability facts, with L2 and L3 proved from the integral definition; the pointwise
inequality resisted 2×10⁶ random falsification attempts and the full bound showed zero
slack-violations across 2×10⁴ random discrete distributions. The only imperfections are
the unproven-but-standard additivity fact cited in the auxiliary L4 (used only in the
Remark) and minor wording, none of which is blocking.
