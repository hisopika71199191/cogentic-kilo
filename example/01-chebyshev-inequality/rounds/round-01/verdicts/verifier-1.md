# Verifier 1 — Round 01 — Adversarial Audit of Prover 1

**Target draft:** `rounds/round-01/drafts/prover-1.md`
**Problem:** `01-chebyshev-inequality` — prove \(\mathbb{P}(|X-\mu|\ge k)\le \sigma^2/k^2\) for all \(k>0\).
**Method:** zero-trust, line-by-line, precondition-checking, boundary-case probing, plus a numerical falsification attempt.

---

## VERDICT: PASS

The argument is complete, self-contained (up to standard definitional facts of the Lebesgue
integral), correct, and free of blocking gaps. Several minor expository flaws are noted below;
none of them is load-bearing, because the definitive hypothesis (finite mean, finite variance) is
granted directly by `problem.md`. No declared theorem or ledger entry is misapplied (the ledger is
empty, and the draft correctly cites nothing from it).

---

## Critical Flaws

**None found.** In particular, the three load-bearing steps all survive adversarial attack:

- **Measurability of \(A\) (Step 1).** \(A=(|X-\mu|)^{-1}([k,\infty))\), \([k,\infty)\) is closed
  hence Borel, \(|X-\mu|\) is measurable (§2.3), so \(A\in\mathcal F\). Preconditions of the
  "preimage of Borel = measurable" fact are all met. ✔
- **Pointwise bound (Step 2).** For \(\omega\in A\), \(|X(\omega)-\mu|\ge k\) with both operands in
  \([0,\infty)\), and \(t\mapsto t^2\) nondecreasing on \([0,\infty)\) (justified by
  \(b^2-a^2=(b-a)(b+a)\ge0\)); for \(\omega\notin A\) the RHS is \(0\le\) square. This proves
  \(0\le k^2\mathbf 1_A\le (X-\mu)^2\) pointwise, including the equality case \(|X-\mu|=k\). ✔
- **Monotonicity + evaluation (Steps 3–5).** \(k^2\mathbf 1_A\) is measurable, nonnegative, and
  integrable (\(\int|k^2\mathbf 1_A|=k^2\mathbb P(A)\le k^2<\infty\)); (T3) with \(c=k^2\) and (T1)
  give \(\int k^2\mathbf 1_A=k^2\mathbb P(A)\); (H3) gives \(\int(X-\mu)^2=\sigma^2\); (T4) yields
  \(k^2\mathbb P(A)\le\sigma^2\); division by \(k^2>0\) gives the claim. All hypotheses of (T1)–(T4)
  (measurability, nonnegativity, \(c\ge0\), vector ordering \(0\le f\le g\)) are explicitly
  discharged. ✔

**Numerical falsification attempt (all negative — no counterexample found).** Checking
\(\mathbb P(|X-\mu|\ge k)\le\sigma^2/k^2\) on skewed, Bernoulli, heavy-tailed, and degenerate
(\(\sigma^2=0\)) discrete laws over a fine grid of \(k\), the minimum slack was \(\ge0\) in every
case; the tight case \(\mathrm{Unif}\{-1,0,1\}\) at \(k=1\) gives \(P=2/3\) vs. bound \(2/3\)
(equality, as expected). The pointwise inequality \(t^2\ge k^2\mathbf 1_{\{|t|\ge k\}}\) was checked
on a dense grid with zero violations.

---

## Minor Gaps / Clarity Issues

1. **(H2) contains an invalid inference (does not break the proof).** Line 53–55 reads
   “\(X\) is \(\mathcal F\)-measurable … **Hence** \(X\in L^1(\mathbb P)\).”
   Measurability does **not** imply integrability (e.g. \(X(\omega)=1/\omega\) on
   \(((0,1],\mathcal B,\text{Leb})\) is measurable but not integrable). The intended content —
   finite mean \(\mu\in\mathbb R\) — is granted directly by `problem.md`, so the proof is unharmed,
   but the word “Hence” is a genuine logical error and should be replaced by “Assume, as
   granted, \(X\in L^1(\mathbb P)\).” Note the proof never uses \(X\in L^1\) beyond \(\mu\in\mathbb R\).

2. **Imprecision in the displayed integral definition (§2.2).** The definition writes the
   supremum over \(\sum_i c_i\mathbb P(E_i)\) with \(c_i\in[0,\infty)\) and arbitrary (not
   necessarily disjoint) \(E_i\in\mathcal F\). Taken literally, \(\sum_i c_i\mathbb P(E_i)\) is not
   the integral of \(s\) for a non-canonical representation. The draft repairs this internally by
   always rewriting to canonical disjoint-level form (done explicitly in the proof of (T1)), and the
   supremum set is otherwise standard, so no error results — but the definition should restrict the
   summand to the canonical (disjoint) representation, or define the sup over \(\{\int s:
   s\text{ simple}, 0\le s\le f\}\).

3. **Well-definedness of the simple-function integral is invoked, not proved.** In the proof of
   (T1) the claim “this rewrite does not change the integral” is exactly the standard
   representation-independence lemma. It is true and elementary, but is asserted without proof while
   the draft otherwise takes pains to prove each tool. A one-line justification (or explicit
   attribution as a defining convention) would remove the only “imported-looking” step.

4. **Redundant case analysis in the self-check.** Items 5 and 6 argue \(A=\Omega\) and limiting
   \(k\) as “consistency” checks; item 6 uses \(A\downarrow\varnothing\) as \(k\to\infty\), which
   holds because \(X\) is finitely valued, but it is a heuristic remark that is not part of the proof
   and slightly overstates rigor. Harmless but should be labeled as informal.

5. **(H2)/(H3) overlap.** Finite variance as defined (H3) presupposes \(\mu=\mathbb E[X]\) exists;
   the role of (H2) beyond supplying measurability and \(\mu\in\mathbb R\) could be stated more
   crisply to avoid the appearance of circularity between (H2) and (H3). No actual circularity
   results (both are hypotheses).

---

## Salvageable Lemmas / Partial Results (candidates for `cogentic-auditor`)

The four “integral tools” in §2.2 are self-contained and appear sound; they are the reusable core
and are worth independently certifying for the ledger:

- **(T1) Indicator integral:** \(\int \mathbf 1_A\,d\mathbb P=\mathbb P(A)\) for \(A\in\mathcal F\).
  *Sound*, modulo Minor issue 3 (representation-independence of the simple integral). The two-sided
  sup argument (\(\ge\) from \(s=\mathbf 1_A\); \(\le\) via canonical form, finite additivity, and
  \(\mathbb P(\bigsqcup F_j)\le\mathbb P(A)\)) is correct.
- **(T2) Nonnegativity:** \(f\ge0\Rightarrow\int f\ge0\). *Sound.*
- **(T3) Nonnegative scaling:** \(\int cf=c\int f\) for \(c\ge0\), \(f\ge0\). *Sound*; the \(c>0\)
  bijection argument and the \(c=0\) case are both valid.
- **(T4) Monotonicity:** \(0\le f\le g\Rightarrow\int f\le\int g\). *Sound*; the “sup over a subset”
  argument is correct and does not require finiteness.

Also salvageable: the **pointwise bound lemma** \(0\le k^2\mathbf 1_{\{|X-\mu|\ge k\}}\le(X-\mu)^2\)
(Step 2) and the **measurability bookkeeping** of §2.3 / Step 1.

**Recommended repair for next round (non-blocking):** fix the “Hence \(X\in L^1\)” wording in (H2),
tighten the integral definition in §2.2 to the canonical form, and add one line discharging the
representation-independence of the simple integral. With those edits the draft is fully airtight.

---

VERDICT: PASS
