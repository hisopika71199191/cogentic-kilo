# Comparative Review — Round 01 — Chebyshev's Inequality

**Comparator:** `cogentic-comparator`
**Problem:** `01-chebyshev-inequality` — prove \(\mathbb{P}(|X-\mu|\ge k)\le \sigma^2/k^2\) for all \(k>0\).
**Inputs:** drafts `prover-1.md`, `prover-2.md`, `prover-3.md`; verdicts `verifier-1.md`, `verifier-2.md`, `verifier-3.md` (all three: individual `VERDICT: PASS`).
**Ledger:** `verified-ledger.md` is empty — no lemma may be cited, and none is.

---

STATUS: ACCEPTED
ACCEPTED_DRAFT: prover-3.md

---

## Shared Blind Spots & Cross-Draft Findings

All three drafts are genuine proofs of the *same* correct core argument, differing only in packaging. Side-by-side comparison exposes **shared assumptions** that the individual (one-draft-at-a-time) verifiers each noticed only partially, and that no single verdict assembled into a cross-cutting picture.

### SB-1. All three rest on one and the same two-step skeleton (so a shared error would be invisible individually)
Every draft reduces to:
\[
(X-\mu)^2 \;\ge\; k^2\,\mathbf 1_A \ \text{ pointwise},\qquad A=\{|X-\mu|\ge k\},
\quad\Longrightarrow\quad
\sigma^2=\int (X-\mu)^2\,d\mathbb P \;\ge\; \int k^2\mathbf 1_A\,d\mathbb P = k^2\,\mathbb P(A)
\quad\Longrightarrow\quad
\mathbb P(A)\le \sigma^2/k^2 .
\]
Prover 2 embeds this inside a Markov theorem; Prover 3 frames it as a partition + monotonicity; Prover 1 states it directly. This is a **single point of failure**: if the underlying integral-theoretic fact ("monotonicity of the Lebesgue integral for nonnegative nonnegative measurable functions") were wrong, *all three* fall together. Stress-testing that fact (done below) confirms it is correct, so the shared skeleton is sound — but the shared-dependency structure is the main comparative risk and should be recorded.

### SB-2. Definitional foundation of the simple-function integral: representation-independence (the real shared soft spot)
This is the sharpest cross-draft finding, and it is *shared*:
- **Prover 1 (§2.2)** displays \(\int f=\sup\{\sum_i c_i\mathbb P(E_i): s=\sum c_i\mathbf 1_{E_i},\dots\}\) with \(E_i\) **not required disjoint**, then repairs the non-canonical sum by asserting in the proof of (T1) that rewriting to canonical form "does not change the integral." That statement is the standard representation-independence lemma — **asserted, not proved** (verifier-1, minor issue 3).
- **Prover 2 (F1)** defines the simple integral \(\sum c_i\mathbb P(A_i)\) for arbitrary \(A_i\) (and even allows real \(c_i\)), inheriting the same implicit representation-independence.
- **Prover 3** alone sidesteps it: **Lemma L2** defines the simple integral only on a *disjoint* decomposition and applies it to the genuine partition \(\Omega=A\sqcup A^c\). No representation-independence is ever invoked on the main path.

So the "representation-independence of simple integrals" concern is a *genuine shared assumption* in P1 and P2 (asserted without proof) and is **avoided** by P3. (It is in fact a true consequence of finite additivity + nonnegative linearity, so it is a *rigor/self-containment* blemish rather than a mathematical error — but the acceptance criteria demand self-containment, so it matters for ranking.)

### SB-3. Unproven additivity/linearity of the integral lurks in *auxiliary* material of every draft
- Prover 1: none on the main path (T1–T4 are all proved; the only soft spot is SB-2).
- Prover 2: (F3) invokes "finite additivity of the simple integral" unproven; (F6) is circular/vague; (F7) leans on unproven linearity. Crucially **all three are unused** (verifier-2 confirmed by full-text search).
- Prover 3: (L4) invokes "the Lebesgue integral of a sum of non-negative measurable functions is the sum of the integrals" (a MCT-level fact) unproven — but **L4/L5 are used only in Remark R1** (verifier-3 confirmed).

Cross-draft insight: **every draft carries an unproven standard integral property, but in P1's case it is on the critical path, in P2's and P3's cases it is off the critical path.** This asymmetry is decisive for the ranking and could not be seen from any single verdict.

### SB-4. Measurability of compositions / Borel details are handled by all, but at uneven explicitness
- Every draft correctly notes \(x\mapsto x^2\) and \(x\mapsto|x|\) are continuous hence Borel, and closed sets like \([k,\infty)\), \((-\infty,-k]\cup[k,\infty)\) are Borel.
- **Prover 2 (M2)** is the only draft giving an explicit set-level preimage computation \((X-\mu)^{-1}(B)=X^{-1}(B+\mu)\). Prover 1 (§2.3) and Prover 3 (0.1) state the composition rule informally ("composition of measurable with continuous"). Neither proves "closed \(\Rightarrow\) Borel," relying on the standard generation-by-open-sets definition. This is a **shared, benign level-of-detail gap**; no draft is wrong, but none is fully from-the-axioms either. Not blocking, because the *measurable sets* are correctly identified in every case.

### SB-5. Shared (correct) handling of the genuinely load-bearing edge cases
All three correctly: never divide by \(\sigma^2\) (only by \(k^2>0\)); handle the equality case \(|X-\mu|=k\) (event uses \(\ge\)); handle \(\sigma^2=0\) (forces \(\mathbb P(A)=0\)); handle \(\mathbb P(A)=0\) and \(\mathbb P(A)=1\). Prover 3 (§1–12) and Prover 1 (§1–10) are the most exhaustive; Prover 2 (§6) is adequate. No shared blind spot in edge-case coverage.

### SB-6. Numerical corroboration is corroboration only
Verdicts 1–3 each report independent falsification (0 violations over large discrete/random grids; equality attained by \(\mathrm{Unif}\{-1,0,1\}\) at \(k=1\)). This is **consistent** with the theorem and useful as sanity evidence, but it is *not* verification; the comparator does not treat it as proof.

---

## Per-Draft Comparative Assessment

| Criterion | Prover 1 (direct) | Prover 2 (via Markov) | Prover 3 (partition) |
|---|---|---|---|
| Core argument correct | ✓ | ✓ | ✓ |
| Main path fully self-contained | ✓ (modulo SB-2 assertion in T1) | ✓ but routes through an extra Markov layer | ✓ (L1→L6→L7→Step 8); L2, L3 proved from the definition |
| Representation-independence avoided? | ✗ (asserted in T1) | ✗ (implicit in F1) | ✓ (L2 uses only disjoint partition) |
| Unproven facts on the **critical path** | SB-2 assertion only | none (F3/F6/F7 off-path) | none (L4 off-path, only Remark) |
| Incorrect/loose statements | (H2) "**Hence** \(X\in L^1\)" is a genuine invalid inference (measurability \(\nRightarrow\) integrability); non-blocking since finite mean is a hypothesis. Integral definition displayed over non-disjoint sets. | (F3) unproven additivity; (F6) tautological/circular; (F7) unproven linearity; header mislabel "(F1)–(F4)". All off-path. | (Step 0.3) wording self-contradiction ("real numbers (or \(+\infty\)…)"); L4 additivity unproven (Remark only). |
| Edge cases | Exhaustive, incl. informal \(k\to\infty\) heuristic | Adequate, uniform | Exhaustive and precise |
| Lemma usage hygiene | good | cluttered with dead/erroneous auxiliary facts | best: explicitly demarcates used (L1,L2,L3,L6,L7) vs. auxiliary (L4,L5,R1) |

**Prover 1 — strongest single asset, one real blemish.** Clean direct proof that deliberately avoids Markov; T1–T4 are proved in place. But the displayed integral definition is non-canonical (SB-2), T1's key rewrite is asserted, and (H2) contains an outright invalid inference ("Hence \(X\in L^1\)"). All non-blocking, but they cost it self-containment points.

**Prover 2 — correct but the most cluttered.** Its Markov theorem is a correct first-principles proof and could be extracted for the ledger. However it adds an unnecessary intermediate theorem, and it carries the largest amount of **off-path, unproven or circular auxiliary material** (F3, F6, F7). The critical path is sound, but the manuscript is the least self-contained *as written* and the least economical.

**Prover 3 — cleanest, most rigorous, most self-contained.** The theorem path L1 → L6 → L7 → Step 8 depends only on: the measure-space/Borel/measurability definitions, the definition of the simple-function integral on a disjoint partition (L2), and monotonicity of the nonnegative integral proved directly from its sup definition (L3). It **avoids representation-independence entirely** and **confines its one unproven standard fact (L4) to a Remark** that the main proof does not need. Edge cases are the most precisely handled. Recommended as winner.

**Cross-draft complementarity (for the record / next round):** the strongest fragments across drafts are: Prover 3's disjoint-partition definition + direct monotonicity (L2/L3), Prover 2's explicit composition-measurability preimage computation (M2) and its fully proved Markov theorem (a clean ledger candidate), and Prover 1's two-sided two-sided-sup proof of the indicator-integral tool (T1). Combining these yields a maximally airtight manuscript, though it is not required since Prover 3 already stands.

---

## Stress-Testing the Passing Drafts (adversarial cross-examination)

Per mandate, the individually-passing drafts were attacked using insights from the others:

1. **Is the shared monotonicity step (SB-1) circular?** No. With \(\int f=\sup\{\int s: s \text{ simple}\le f\}\), for simple \(0\le s\le f\le g\) we have \(s\) admissible for \(g\), so \(\int s\le\int g\); taking \(\sup\) over \(s\) gives \(\int f\le\int g\). \(\int g\) is an upper bound of its own defining set, so there is no circularity (confirmed independently in verifier-1 and verifier-2). ✔
2. **Does Prover 3 secretly need additivity (L4)?** No — L7 uses only L3 + L2 + (H4). L4 is invoked solely in Remark R1. ✔
3. **Does Prover 2's event identity direction use nonnegativity correctly?** Yes; \(u=|X-\mu|\ge0\), \(k>0\), so \(u\ge k\iff u^2\ge k^2\) via factorization / strict monotonicity of \(\sqrt\cdot\). ✔
4. **Does Prover 1's pointwise bound survive the equality case \(|X-\mu|=k\)?** Yes — \(t\mapsto t^2\) is nondecreasing on \([0,\infty)\) via \(b^2-a^2=(b-a)(b+a)\ge0\). ✔
5. **Is any divisive step secreted?** All divide only by \(k^2>0\). No draft divides by \(\sigma^2\) or \(\mathbb P(A)\). ✔
6. **Would a shared counterexample exist?** None found; the tight case \(\mathrm{Unif}\{-1,0,1\}\), \(k=1\) gives \(2/3\) vs. \(2/3\). ✔

No passing draft collapsed under cross-examination. **Prover 3 survives cleanest**, with its only imperfection confined to auxiliary material.

---

## Recommended Directions / Repairs for Next Round

1. **Accept Prover 3 as the round's result.** If a single canonical manuscript is to be advanced to `cogentic-auditor` Mode B, use `prover-3.md`.
2. **Non-blocking repairs to fold in for the final manuscript (optional, for maximum self-containment):**
   - Restrict Prover 3's L2 definitional clause to the disjoint case explicitly (already done) and add one line that "closed \(\Rightarrow\) Borel" and the composition rule are used per the standard definitions.
   - Either delete prover-3's L4/L5 (Remark-only) or, if kept, prove the sum-additivity used there or label it a standard background fact.
   - If instead P1 or P2 is preferred for stylistic reasons, first: (P1) replace "**Hence** \(X\in L^1\)" in (H2) and prove the representation-independence rewrite in (T1); (P2) delete (F3)/(F6)/(F7) or supply the missing finite-additivity and linearity derivations and restate (F6) non-circularly.
3. **Ledger candidates for `cogentic-auditor` (independently certifiable fragments):** Prover 3's L1, L2, L3, L6, L7; Prover 2's fully proved Markov inequality and the squaring order-isomorphism; Prover 1's (T2), (T3), (T4) and the two-sided proof of (T1).
4. **No further prover round is required for correctness.** If the harness nevertheless continues, allocate a distinct direction (e.g., the pushforward-law route R1 fully proved via MCT) to avoid overlap, per the standing allocation advice.

---

**Comparator conclusion.** All three drafts are correct and individually passed. Cross-examination confirms the shared skeleton is sound and finds the only real *shared* self-containment blemish — implicit representation-independence (P1/P2) and off-path unproven additivity/linearity (all three) — none of which is a mathematical error. **Prover 3 is selected as the cleanest, most rigorous, and most self-contained proof**, with its unique advantages being the disjoint-partition definition (no representation-independence) and the confinement of its single unproven standard fact to an unused Remark.

VERDICT: ACCEPTED — ACCEPTED_DRAFT: prover-3.md
