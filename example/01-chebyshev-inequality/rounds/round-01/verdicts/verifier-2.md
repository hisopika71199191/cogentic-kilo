# Verifier 2 — Round 01 Verdict on Prover 2 Draft

**Artifact audited:** `rounds/round-01/drafts/prover-2.md`
**Problem:** `problem.md` — Classical Chebyshev's Inequality
**Ledger:** `verified-ledger.md` is empty (no ledger items exist).
**Method:** line-by-line, step-by-step, zero-trust audit; all `verified-ledger.md`
citations checked (there are none); numerical falsification attempted with a
discrete-distribution harness (event identity, Markov, Chebyshev) over 504 distributions
plus degenerate/edge cases.

---

## 0. Statement / Hypothesis Fidelity Check

- Target statement (draft §Target, lines 10–15) matches `problem.md` **exactly**:
  probability space, \(X\) measurable real-valued, finite mean \(\mu=\mathbb{E}[X]\in\mathbb{R}\),
  finite variance \(\sigma^2=\mathbb{E}[(X-\mu)^2]\in[0,\infty)\), conclusion
  \(\mathbb{P}(|X-\mu|\ge k)\le \sigma^2/k^2\) for every \(k>0\), with the **non-strict**
  threshold \(|\cdot|\ge k\) and the exact right-hand side \(\sigma^2/k^2\) (not
  \(\ge \sigma^2/k^2\) slackened). No quantifier strengthening, no goal weakening.
- Hypotheses (H1)–(H5) (lines 38–43) are faithful: (H3) \(X\in L^1\); (H4) \((X-\mu)^2\in L^1\)
  and \(\sigma^2<\infty\); (H5) \(k>0\).
- **Confirmed**: no misapplication of any external theorem — the draft cites no
  `verified-ledger.md` entries (the ledger is empty), so the "assume every external
  citation is misapplied" concern is vacuous here; only first-principles facts are used.

## 1. Adversarial Step-by-Step Audit

The load-bearing chain is: **(F1), (F2), (F4) → Markov → specialize → event identity → Chebyshev.**

- **(F2)/(F4) are the true foundation and are sound.** (F4) (monotonicity for nonnegative
  measurable functions) is proved directly from the defining supremum (F2): for simple
  \(0\le s\le f\le g\), \(s\) is admissible in the supremum defining \(\int g\), so
  \(\int s\le\int g\), and taking sup gives \(\int f\le\int g\). **No circularity**: \(\int g\)
  is a supremum, hence an upper bound of its defining set, so \(\int s\le\int g\) is immediate.
  This step does **not** invoke (F3), so it is self-contained.
- **Markov (§2, lines 178–227) is correct.** Step 2.1: \(A=\{Y\ge a\}=Y^{-1}([a,\infty))\in\mathcal F\)
  since \([a,\infty)\) is closed/Borel. Step 2.2: pointwise \(a\mathbf 1_A\le Y\) — verified
  both on \(A\) (\(a\le Y\)) and off \(A\) (\(0\le Y\)). Step 2.3: \(a\mathbf 1_A\) simple,
  bounded; \(\int a\mathbf 1_A=a\mathbb P(A)\le a<\infty\) by (F1)/(F4). Step 2.4: (F4) with
  \(f=a\mathbf 1_A\), \(g=Y\) gives \(a\mathbb P(A)\le\mathbb E[Y]\). Step 2.5: divide by
  \(a>0\). All hypotheses of (F4) met (\(0\le f\le g\), both measurable, \(Y\in L^1\)).
  Remark 2.6 (bound may exceed 1) is correct and the proof never assumes \(\mathbb E[Y]/a\le1\).
- **Specialization (§3):** \(Y=(X-\mu)^2\), \(a=k^2>0\), \(\mathbb E[Y]=\sigma^2<\infty\).
  Needs \(Y\ge0\) measurable (M3 ✓), \(a>0\) (H5 ✓), \(\mathbb E[Y]<\infty\) (H4/M6 ✓). Valid.
- **Event identity (§4):** \(u\ge k\iff u^2\ge k^2\) for \(u\ge0,k>0\) is proved correctly in
  both directions (factorization for \(\Rightarrow\); strict monotonicity of \(\sqrt{\cdot}\)
  for \(\Leftarrow\), with an independent contradiction argument supplied). Applied pointwise
  with \(u=|X(\omega)-\mu|\), giving \(\{|X-\mu|\ge k\}=\{(X-\mu)^2\ge k^2\}\) exactly.
- **Conclusion (§5):** composition is correct and yields exactly \(\sigma^2/k^2\).
- **Measurability (M2)–(M5):** correct, including \((X-\mu)^{-1}(B)=X^{-1}(B+\mu)\) for Borel
  \(B\), and both events as Borel preimages of closed sets.
- **Edge cases (§6):** \(\sigma^2=0\) handled uniformly without dividing by \(\sigma^2\);
  division only by \(k^2>0\); no division by \(\mathbb P(A)\). These are correct.

**Numerical falsification:** a discrete harness tested the event identity, Markov
(\(Y=(X-\mu)^2\), \(a=k^2\)), and Chebyshev for \(k\) spanning \(10^{-6}\) to \(100\), across
uniform, Bernoulli, degenerate (\(\sigma^2=0\)), heavily skewed, and 500 random distributions.
**Total violations: 0.** No counterexample found to any step.

No false step, no counterexample, no circularity in the main chain, no sign/domain error
found. Measurability, integrability, non-negativity, and positivity are all discharged
before use.

## 2. Critical Flaws

**None.** The proof of Chebyshev's inequality is complete, correct, and self-contained:
its dependency chain is exactly (F1), (F2), (F4), the measurability/integrability facts
(M2)–(M7), and the elementary monotonicity-of-squaring lemma — every one of which is
either the definition of the Lebesgue integral or proved in place.

## 3. Minor Gaps / Clarity Issues (non-blocking; do not affect the result)

1. **(F3) invokes unproven "finite additivity of the simple integral."** Lines 87–91 write
   \(s=\sum_j s_j\) and \(\int s=\sum_j\int s_j\) "by finite additivity of the simple
   integral," but that additivity (for simple functions) is never established from (F1).
   The step is elementary but is a genuine unproven assertion as written. **Mitigating:**
   (F3) is **never used** anywhere in the draft (confirmed by full-text search: F3 appears
   only in its own statement/proof), and the monotonicity actually needed (F4) is proved
   independently without (F3). So this is dead weight, not a hole in the argument.
2. **(F6) is circular / vague.** Line 112–115 states "If \(h\in L^1\) and \(h\) is bounded,
   then \(h\in L^1\) automatically" (a tautology), then asserts "integrals of differences of
   \(L^1\) functions are computed by linearity" without proof. Linearity of the integral is
   never derived from first principles. **Mitigating:** (F6) is **never referenced**; the
   main proof integrates only nonnegative functions and never forms a difference integral.
3. **(F7) leans on the same unproven linearity** (line 120: "by (H3) and linearity,
   \(X-\mu\in L^1\)"). **Mitigating:** the claim that \(X-\mu\) is *integrable* is never used
   downstream; only its *measurability* (proved independently in (M2)) is needed. If (F7)
   is retained, it should be restricted to the measurability statement actually used.
4. **Header/mislabel:** line 45 says "Foundational Facts (F1)–(F4)" but F5–F7 are also listed.
5. The equality of the two events is asserted "at the level of subsets of \(\Omega\)"
   (line 300) — correct, but note both events' measurability is separately supplied by (M5),
   which is present.

These are presentational/self-containment blemishes in **unused** auxiliary material.
They do not open any gap in the proof of the target theorem, and the theorem proof remains
valid. Recommended (non-blocking) cleanup: either delete (F3) and (F6), or supply the
missing finite-additivity and linearity derivations and restate (F6) non-circularly.

## 4. Salvageable Lemmas / Partial Results (for `cogentic-auditor`)

The following sub-claims are sound as proved and worth extracting into `verified-ledger.md`:

- **Markov's inequality** (draft §2): for nonnegative measurable \(Y\) with \(\mathbb E[Y]<\infty\)
  and \(a>0\), \(\mathbb P(Y\ge a)\le\mathbb E[Y]/a\) — complete, first-principles proof.
- **Monotonicity of the Lebesgue integral for nonnegative measurable functions** (F4) —
  valid, self-contained from the defining supremum (F2).
- **Squaring order-isomorphism on \([0,\infty)\)** (draft §4 Lemma) — valid.
- **Event identity** \(\{|X-\mu|\ge k\}=\{(X-\mu)^2\ge k^2\}\) for \(k>0\) — valid.

## Verdict

The dependency chain establishes Chebyshev's inequality rigorously, from measure-theoretic
first principles, with every measurability, integrability, non-negativity, and positivity
obligation discharged, and all boundary/degenerate cases (\(\sigma^2=0\), small \(k\), \(k>0\))
explicitly addressed. No critical flaw, no counterexample, and no load-bearing gap. The only
issues found are contained in unused auxiliary facts (F3, F6, F7) and are non-blocking.

VERDICT: PASS
