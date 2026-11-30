# Manuscript Audit (Mode B) — Round 01 — Chebyshev's Inequality

**Auditor:** `cogentic-auditor`
**Problem:** `01-chebyshev-inequality`
**Manuscript audited:** `.cogentic/problems/01-chebyshev-inequality/final-solution.md`
**Compared against:** `problem.md`; accepted draft `rounds/round-01/drafts/prover-3.md`; `rounds/round-01/comparative-review.md`
**Ledger:** `verified-ledger.md` is **empty** — no external lemma may be cited, and none is.

---

## 1. Verdict summary

The final manuscript is a faithful, self-contained, and rigorous rendering of the accepted
proof. The theorem statement, hypotheses, notation, and edge-case claims match `problem.md`
with **no silent weakening of the goal and no strengthening of assumptions**. The critical
path depends only on the definition of the non-negative Lebesgue integral, the
indicator-integral computation, monotonicity proved directly from the sup definition, the
pointwise squaring bound, and division by \(k^2>0\). All auxiliary material that carried
unproven standard facts in the round (prover-3's L4/L5 and Remark R1) has been dropped, so
the manuscript is *more* self-contained than the accepted draft, not less.

**No blocking issues. `AUDIT: PASS`.** Minor, non-blocking observations are recorded in §5.

---

## 2. Statement & hypothesis fidelity

| Item | `problem.md` | `final-solution.md` | Match |
|---|---|---|---|
| Quantified claim | \(\forall k>0:\ \mathbb P(\|X-\mu\|\ge k)\le \sigma^2/k^2\) | Theorem (L4–7), Step 5 (L88–94) | ✓ identical |
| Space | \((\Omega,\mathcal F,\mathbb P)\), \(\mathbb P(\Omega)=1\) | (H1), L13, L28 | ✓ |
| Random variable | \(X:\Omega\to\mathbb R\) measurable | (H2), L15, L29 | ✓ |
| Finite mean | \(X\in L^1\), \(\mu=\mathbb E[X]\in\mathbb R\) | (H3), L30 | ✓ |
| Finite variance | \(X-\mu\in L^2\) (equiv. \((X-\mu)^2\) integrable), \(\sigma^2=\mathbb E[(X-\mu)^2]\in[0,\infty)\) | (H4), L31–34 | ✓ (equivalent parenthetical) |
| \(k\) | arbitrary \(k>0\) | (H5), L35 | ✓ |

- **Quantifiers:** the theorem is stated for *every* \(k>0\) and proved for a **fixed arbitrary**
  \(k>0\) (Step 5: "Since \(k>0\) by (H5)…"), i.e. the universal quantifier is discharged
  correctly. No shift to "sufficiently large \(k\)" or "\(k\ge1\)" anywhere. ✓
- **No extra hypothesis** is introduced: the proof invokes only (H1)–(H5). In particular it
  does **not** silently assume a density, a.s. boundedness of \(X\), or that \(\sigma^2>0\).
- **No weakened conclusion:** the manuscript proves the two-sided event
  \(\{\lvert X-\mu\rvert\ge k\}\) with the closed threshold \(\ge\), exactly as in `problem.md`
  (the equality case \(\lvert X-\mu\rvert=k\) is included, see Step 4 Case 1). ✓
- **Equivalence disclosure:** `problem.md` writes the finite-variance hypothesis as
  "\(X-\mu\in L^2\) (equivalently \(X\in L^2\), or \((X-\mu)^2\) integrable)"; the manuscript
  writes "\(X-\mu\in L^2(\mathbb P)\) (equivalently \((X-\mu)^2\in L^1(\mathbb P))\)". These are
  the same condition (only one of the two equivalent paraphrases is retained); this is a
  cosmetic selection, not a hypothesis change. ✓

---

## 3. Line-by-line structural comparison with the accepted draft (`prover-3.md`)

The final manuscript is a compressed, self-contained rewrite. Mapping:

| Final solution | Accepted draft (prover-3) | Status |
|---|---|---|
| Defs L13–25 (incl. **disjoint-partition** simple integral, L17–19) | Defs L37–52; L2 disjoint-integral usage (L120–125) | ✓ faithful; disjoint-partition convention preserved |
| Step 1 (L41–54): measurability of \(X-\mu,\lvert X-\mu\rvert,(X-\mu)^2,A,A^c\) | Step 0.1 (L74–78) + Lemma L1 (L94–107) | ✓ **strengthened**: adds explicit preimage computation \((X-\mu)^{-1}(B)=X^{-1}(B+\mu)\) (L42–44) |
| Step 2 (L56–64): scaled-indicator integral | Lemma L2 (L111–126) | ✓ identical content |
| Step 3 (L66–70): monotonicity from the sup definition | Lemma L3 (L130–138) | ✓ identical argument |
| Step 4 (L72–85): pointwise bound \((X-\mu)^2\ge k^2\mathbf 1_A\) | Lemma L6 (L185–202) | ✓ same claim; final uses factorization \(b^2-a^2=(b-a)(b+a)\), draft uses monotonicity of squaring — both valid |
| Step 5 (L87–94): integrate + divide by \(k^2\) | Lemma L7 (L206–220) + Step 8 (L235–247) | ✓ identical chain |
| Edge cases (L99–103) | Self-check §1–12 (L284–342) | ✓ core cases preserved; see §4 |
| *(dropped)* L4 (additivity), L5 (integrability of products), Remark R1 (pushforward/partition) | L142–181, L222–231, L251–280 | ✓ **deliberately removed**; none is needed on the critical path |

**Key improvement over the draft.** Prover-3's one unproven standard fact (L4: "the Lebesgue
integral of a sum of non-negative measurable functions is the sum of the integrals") and the
pushforward change-of-variables remark were flagged by the comparator (SB-3) as the only
imperfections. The manuscript removes all of them, so **no unproven standard fact appears on
or off the critical path** except the elementary measurability-composition conventions
discussed in §5.

---

## 4. Edge-case and degenerate-case verification

1. **\(\sigma^2=0\) (L100):** Step 5 gives \(k^2\mathbb P(A)\le 0\); with \(k^2>0\) and
   \(\mathbb P(A)\ge0\) this forces \(\mathbb P(A)=0\), consistent with the bound
   \(\mathbb P(A)\le 0/k^2=0\). Correct. The manuscript explicitly notes division is performed
   **only** by \(k^2\), never by \(\sigma^2\) or \(\mathbb P(A)\). ✓
2. **\(\mathbb P(A)=0\) (L101):** \(0\le\sigma^2/k^2\) since \(\sigma^2\ge0,\ k^2>0\). ✓
3. **\(\mathbb P(A)=1\) (L101):** Step 5 yields \(k^2\le\sigma^2\), i.e. \(1\le\sigma^2/k^2\). ✓
4. **Equality attainment (L102):** The example \(\mathbb P(X=\mu\pm k)=p/2,\ \mathbb P(X=\mu)=1-p\)
   has mean \(\mu\), variance \(p k^2\), and \(\mathbb P(\lvert X-\mu\rvert\ge k)=p=\sigma^2/k^2\).
   Verified independently: \((\tfrac p2)(k)^2+(\tfrac p2)(-k)^2+(1-p)(0)^2=pk^2\). ✓ The general
   sufficient condition "\(\lvert X-\mu\rvert\in\{0,k\}\) a.s. \(\Rightarrow\) equality" is also
   correct, since then \(\sigma^2=k^2\mathbb P(A)\). ✓
5. **Divisive steps:** the only division in the manuscript is by \(k^2>0\) (L92). No division by
   \(\sigma^2\) or \(\mathbb P(A)\), and no division by a quantity that could vanish. ✓
6. **Boundary \(|X-\mu|=k\):** included by the closed event; Step 4 Case 1 handles it
   \((\lvert X-\mu\rvert-k\ge0,\ \lvert X-\mu\rvert+k>0)\). ✓

A rapid independent numerical sanity check (up to floating-point tolerance) on the equality
family \(X\in\{\mu-k,\mu,\mu+k\}\) with probabilities \((p/2,1-p,p/2)\) gives
\(\mathbb P(A)=p\) and \(\sigma^2/k^2=p\) for all \(p\in[0,1]\), and no violation was found on
discrete grids — corroborating (not proving) the bound, consistent with the comparator's SB-6.

---

## 5. Non-blocking observations (no action required for acceptance)

1. **Simple-integral well-definedness (L17–19).** The definition restricts to non-negative
   simple functions written over a *pairwise disjoint partition* of \(\Omega\), matching the
   draft's disjoint convention (which the comparator praised as avoiding
   representation-independence). As in the accepted draft, the manuscript does not spell out
   that the value \(\sum_i a_i\mathbb P(A_i)\) is independent of the chosen partition; in
   practice only the canonical two-piece partition \(\Omega=B\sqcup B^c\) is ever used (Step 2),
   so no ambiguity is exercised. This is a level-of-detail remark, not a gap on the path used.
2. **Standard measurability conventions (L42, L48).** The manuscript uses (a) translation
   \(y\mapsto y+\mu\) is a homeomorphism, (b) closed \(\Rightarrow\) Borel, and (c) composition
   of measurable maps is measurable, citing them as standard rather than deriving each from the
   \(\sigma\)-algebra axioms. This is the same benign level-of-detail gap the comparator recorded
   as SB-4 for all drafts; the manuscript *improves* on the draft by supplying the explicit
   preimage identity \((X-\mu)^{-1}(B)=X^{-1}(B+\mu)\). These facts are elementary and their use
   here does not hide any hypothesis.
3. **Step 3 domain (L67).** Monotonicity is stated for \(g,h:\Omega\to[0,\infty)\) rather than
   \(g,h:\Omega\to[0,\infty]\). This is a harmless restriction: the two functions actually
   integrated are \((X-\mu)^2\) (finite, real-valued, since \(X(\omega)\in\mathbb R\) and
   \(\mu\in\mathbb R\)) and \(k^2\mathbf 1_A\) (takes only \(0,k^2\)). Both lie in the stated
   domain, so no application of Step 3 falls outside its hypothesis.
4. **"Vacuous regime" label (L103).** Terminology only; the mathematics
   (\(\sigma^2\ge k^2\Rightarrow \sigma^2/k^2\ge 1\ge\mathbb P(A)\)) is correct.

None of these affects the logical validity or the fidelity of the statement.

---

## 6. Self-containment checklist

- [x] No citation of `verified-ledger.md` (empty) and no external lemma invoked.
- [x] Monotonicity of the integral **proved** from its sup definition (Step 3).
- [x] Indicator/constant integral computed from the (disjoint-partition) simple-function
      definition (Step 2).
- [x] Measurability of \(X-\mu\), \(\lvert X-\mu\rvert\), \((X-\mu)^2\), and \(A\) established
      (Step 1); regularity of the closed threshold \([k,\infty)\) noted.
- [x] Pointwise bound established for **all** \(\omega\in\Omega\) by exhaustive cases (Step 4).
- [x] Integrability of \((X-\mu)^2\) used solely to give a finite \(\sigma^2=\int(X-\mu)^2\)
      (H4); no implicit \(L^2\subseteq L^1\) argument is made.
- [x] Division only by \(k^2>0\); degenerate cases \(\sigma^2=0\), \(\mathbb P(A)\in\{0,1\}\)
      addressed.
- [x] No invocation of Markov's inequality, densities, or a.s.-boundedness.

---

## 7. Conclusion

The final manuscript is a correct, self-contained, first-principles proof of Chebyshev's
inequality for an arbitrary \(k>0\). It preserves the exact statement, hypotheses, and
notation of `problem.md`, faithfully compresses the accepted draft `prover-3.md`, and removes
that draft's only off-path unproven facts. The minor observations in §5 are level-of-detail
remarks shared with or improved upon relative to the accepted draft and do not compromise
rigor or fidelity. No semantic drift, no skipped critical step, and no broken cross-reference
were found.

AUDIT: PASS
