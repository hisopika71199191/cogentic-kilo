# Prover 1 — Round 01 Draft

## Classical Chebyshev's Inequality via Indicators and Integral Monotonicity

**Assigned direction (per briefing):** Prove Chebyshev's inequality *directly* through the
indicator of the tail event and monotonicity of the Lebesgue integral, **without invoking
Markov's inequality as an external theorem**, and check all edge cases explicitly.

**Status:** Complete proof (natural-language mathematical prose; no Lean code).

---

## 1. Strategy Overview

Let \((\Omega, \mathcal F, \mathbb P)\) be a probability space, \(X\) a real-valued random
variable with finite mean \(\mu = \mathbb E[X]\) and finite variance
\(\sigma^2 = \operatorname{Var}(X) = \mathbb E[(X-\mu)^2]\). Fix \(k > 0\) and let

\[
A := \{\omega \in \Omega : |X(\omega)-\mu| \ge k\}.
\]

The proof has exactly three moves, each fully justified from first principles:

1. **Measurability of \(A\).** Show \(A \in \mathcal F\) by writing it as a Borel preimage
   of the measurable function \(|X-\mu|\).
2. **A pointwise bound.** Show that on *every* \(\omega \in \Omega\),
   \[
   (X(\omega)-\mu)^2 \;\ge\; k^2\,\mathbf 1_A(\omega).
   \]
   This is where the threshold \(k\) enters: the indicator "records" the tail, and the
   square of any quantity of magnitude at least \(k\) is at least \(k^2\).
3. **Integrate.** Both sides are nonnegative measurable functions, so monotonicity of the
   Lebesgue integral preserves the pointwise bound; evaluating
   \(\int k^2\mathbf 1_A \,d\mathbb P = k^2\,\mathbb P(A)\) and
   \(\int (X-\mu)^2\,d\mathbb P = \sigma^2\) yields \(k^2\mathbb P(A) \le \sigma^2\), and
   dividing by \(k^2 > 0\) gives the claim.

The two familiar facts "\(f \le g \Rightarrow \int f \le \int g\)" and
"\(\int \mathbf 1_A = \mathbb P(A)\)" are **not** imported; they are recorded as integral
tools and used only after being stated as the defining properties of the Lebesgue integral.
No use is made of Markov's inequality.

---

## 2. Definitions, Hypotheses, and Cited Facts

### 2.1 Standing hypotheses (from the problem statement)

- **(H1)** \((\Omega, \mathcal F, \mathbb P)\) is a probability space: \(\mathcal F\) is a
  \(\sigma\)-algebra on \(\Omega\), \(\mathbb P : \mathcal F \to [0,1]\) is a measure with
  \(\mathbb P(\Omega) = 1\).
- **(H2)** \(X : \Omega \to \mathbb R\) is \(\mathcal F\)-measurable (a real-valued random
  variable). Hence \(X \in L^1(\mathbb P)\) with finite mean
  \(\mu = \mathbb E[X] = \int_\Omega X\, d\mathbb P \in \mathbb R\).
- **(H3)** \(X\) has finite variance: \(X - \mu \in L^2(\mathbb P)\), i.e. \((X-\mu)^2\) is
  integrable, and
  \(\sigma^2 = \operatorname{Var}(X) = \mathbb E[(X-\mu)^2] = \int_\Omega (X-\mu)^2\, d\mathbb P \in [0,\infty)\).
- **(H4)** \(k > 0\) is an arbitrary fixed positive real number.

Only **(H1)–(H4)** are assumed. **No lemma is cited from `verified-ledger.md`**: the ledger is
empty (it contains only its header and a rule stating that nothing is yet entered), so there is
nothing whose hypotheses could be checked and nothing is invoked.

### 2.2 Basic tools (defining properties of the Lebesgue integral)

We work with the Lebesgue integral of extended-nonnegative measurable functions, defined as

\[
\int_\Omega f\, d\mathbb P \;=\; \sup\Big\{\textstyle\sum_{i=1}^n c_i\,\mathbb P(E_i)
\;:\; s=\sum_{i=1}^n c_i \mathbf 1_{E_i} \text{ simple},\ 0 \le s \le f,\
E_i \in \mathcal F,\ c_i \in [0,\infty)\Big\},
\]

the supremum taken in \([0,+\infty]\). From this definition we record the following facts,
each *proved* here so that nothing is imported.

- **(T1) Indicator integral.** For any \(A \in \mathcal F\),
  \[
  \int_\Omega \mathbf 1_A\, d\mathbb P = \mathbb P(A).
  \]
  *Proof.* \(\mathbf 1_A\) is itself a simple function admissible for \(f=\mathbf 1_A\), and by
  the definition of the integral of a simple function its value is
  \(1\cdot\mathbb P(A) + 0\cdot\mathbb P(A^c) = \mathbb P(A)\). So the supremum is
  \(\ge \mathbb P(A)\). Conversely, let \(s=\sum_{i=1}^n c_i\mathbf 1_{E_i}\) with
  \(c_i \in [0,\infty)\) and \(E_i \in \mathcal F\) be any admissible simple function, i.e.
  \(0 \le s \le \mathbf 1_A\) pointwise. Rewrite \(s\) in canonical (disjoint-level) form
  \(s = \sum_{j} d_j \mathbf 1_{F_j}\), where the \(F_j \in \mathcal F\) are pairwise disjoint
  and the \(d_j \ge 0\) are the distinct nonzero values of \(s\); this rewrite does not change
  the integral. Since \(s = 0\) on \(A^c\) (because \(s \le \mathbf 1_A = 0\) there) and
  \(s \le 1\) on \(A\), each level set \(F_j\) with \(d_j > 0\) lies in \(A\) and satisfies
  \(d_j \le 1\). Hence, using finite additivity of \(\mathbb P\) on the disjoint \(F_j\) and
  monotonicity of the measure for the inclusion \(\bigsqcup_{j: d_j>0} F_j \subseteq A\),
  \[
  \int s\, d\mathbb P = \sum_{j: d_j>0} d_j \mathbb P(F_j)
  \le \sum_{j: d_j>0} 1\cdot \mathbb P(F_j)
  = \mathbb P\!\Bigl(\bigsqcup_{j: d_j>0} F_j\Bigr)
  \le \mathbb P(A).
  \]
  As \(s\) was arbitrary admissible, the supremum is \(\le \mathbb P(A)\). Combining both
  directions, the supremum equals \(\mathbb P(A)\). ∎
  (This is exactly the standard identification of \(\mathbb P(A)\) with the integral of the
  indicator; it rests only on the definition of the simple-function integral and on finite
  additivity/monotonicity of the measure, and needs no separate axiom.)

- **(T2) Nonnegativity.** If \(f\) is a measurable function with \(f \ge 0\), then
  \(\int_\Omega f\, d\mathbb P \ge 0\). *Proof.* Immediate from the definition: every
  admissible simple \(s \ge 0\) has \(\sum_i c_i\mathbb P(E_i) \ge 0\) since \(c_i \ge 0\) and
  \(\mathbb P(E_i) \ge 0\); the supremum of nonnegative numbers is \(\ge 0\). ∎

- **(T3) Scaling by a nonnegative constant.** If \(f\) is measurable, \(f \ge 0\), and
  \(c \in [0,\infty)\), then
  \[
  \int_\Omega c\,f\, d\mathbb P = c \int_\Omega f\, d\mathbb P .
  \]
  *Proof.* For \(c=0\) both sides are \(0\). For \(c>0\): the map
  \(s \mapsto cs\) is a bijection between the admissible simple functions \(0\le s\le f\) and
  the admissible simple functions \(0 \le t \le cf\) (with inverse \(t \mapsto t/c\), which
  maps simple functions to simple functions). Moreover
  \(\int cs = \sum_i c\,c_i\mathbb P(E_i) = c\sum_i c_i\mathbb P(E_i) = c\int s\).
  Therefore the supremum defining \(\int cf\) is \(c\) times the supremum defining
  \(\int f\). ∎

- **(T4) Monotonicity.** If \(f,g\) are measurable with \(0 \le f \le g\) pointwise, then
  \[
  \int_\Omega f\, d\mathbb P \;\le\; \int_\Omega g\, d\mathbb P .
  \]
  *Proof.* Every admissible simple \(s\) for \(f\) (so \(0 \le s \le f\)) also satisfies
  \(0 \le s \le g\), hence is admissible for \(g\). Thus the supremum defining \(\int f\) is
  taken over a subset of the set of numbers whose supremum defines \(\int g\); a supremum over
  a subset is \(\le\) the supremum over the larger set. ∎

All four tools are stated for \([0,+\infty]\)-valued integrals; where a quantity is proved
finite we say so explicitly, and all quantities that appear below are in fact finite.

### 2.3 Measurability of the building blocks

Recall \(\mathcal B(\mathbb R)\) denotes the Borel \(\sigma\)-algebra and that
\(x \mapsto |x|\) and \(x \mapsto x^2\) are continuous, hence Borel measurable.

- \(\mu \in \mathbb R\) by **(H2)**; the constant map \(\omega \mapsto \mu\) is measurable.
  Since \(X\) is measurable **(H2)**, the difference \(X - \mu : \Omega \to \mathbb R\) is
  measurable (measurability is closed under subtraction of measurable real functions; here one
  summand is a constant). Consequently \((X-\mu)^2\) is measurable, being the composition of
  the measurable \(X-\mu\) with the continuous (Borel) map \(x\mapsto x^2\).
- Likewise \(|X-\mu|\) is measurable, being the composition of the measurable \(X-\mu\) with
  the continuous (Borel) map \(x \mapsto |x|\).
- \((X-\mu)^2 \ge 0\) pointwise (squares of reals are nonnegative), and it is integrable by
  **(H3)**.

---

## 3. Main Proof

Throughout, \(k>0\) is fixed as in **(H4)**.

### Step 1 — The tail event is measurable.

Define
\[
A := \{\omega \in \Omega : |X(\omega)-\mu| \ge k\}.
\]
Then
\[
A \;=\; (\,|X-\mu|\,)^{-1}\bigl([k,\infty)\bigr).
\]
The set \([k,\infty)\) is closed in \(\mathbb R\), hence a Borel set:
\([k,\infty) \in \mathcal B(\mathbb R)\). Since \(|X-\mu|\) is \(\mathcal F\)-measurable
(§2.3), the preimage of a Borel set is in \(\mathcal F\). Therefore \(A \in \mathcal F\).
In particular the indicator \(\mathbf 1_A\) is a measurable function, and \(\mathbb P(A)\) is
well defined. \(\quad\blacksquare\)

### Step 2 — Pointwise comparison with \(k^2\mathbf 1_A\).

We claim that for **every** \(\omega \in \Omega\),
\[
\tag{2.1}
(X(\omega)-\mu)^2 \;\ge\; k^2\,\mathbf 1_A(\omega).
\]

*Case \(\omega \in A\).* By definition of \(A\), \(|X(\omega)-\mu| \ge k\). Both
\(|X(\omega)-\mu| \ge 0\) and \(k \ge 0\). The map \(t \mapsto t^2\) is nondecreasing on
\([0,\infty)\) because for \(0 \le a \le b\),
\[
b^2 - a^2 = (b-a)(b+a) \ge 0 .
\]
Applying this with \(a = k\) and \(b = |X(\omega)-\mu|\) gives
\[
(X(\omega)-\mu)^2 = |X(\omega)-\mu|^2 \;\ge\; k^2 .
\]
Also \(\mathbf 1_A(\omega) = 1\), so \(k^2\mathbf 1_A(\omega) = k^2\). Hence
\((X(\omega)-\mu)^2 \ge k^2 = k^2\mathbf 1_A(\omega)\). This proves (2.1) at \(\omega \in A\).

*Case \(\omega \notin A\).* Then \(\mathbf 1_A(\omega) = 0\), so \(k^2\mathbf 1_A(\omega) = 0\).
Since a square is nonnegative, \((X(\omega)-\mu)^2 \ge 0 = k^2\mathbf 1_A(\omega)\). This
proves (2.1) at \(\omega \notin A\).

Since \(A \cup A^c = \Omega\), inequality (2.1) holds at every \(\omega \in \Omega\), i.e.
pointwise on \(\Omega\). \(\quad\blacksquare\)

Equivalently, in order notation,
\[
0 \;\le\; k^2\,\mathbf 1_A \;\le\; (X-\mu)^2 \quad\text{pointwise on }\Omega.
\]
(The left inequality \(k^2\mathbf 1_A \ge 0\) holds because \(k^2 \ge 0\) and
\(\mathbf 1_A \in \{0,1\}\).)

### Step 3 — Measurability and integrability of \(k^2\mathbf 1_A\).

\(A \in \mathcal F\) by Step 1, so \(\mathbf 1_A\) is measurable; multiplying by the constant
\(k^2\) gives a measurable function \(k^2\mathbf 1_A\), which is nonnegative. For integrability
compute the integral of its absolute value (equal to itself, being nonnegative):
\[
\int_\Omega |k^2\mathbf 1_A|\,d\mathbb P
= k^2 \int_\Omega \mathbf 1_A\, d\mathbb P
= k^2\,\mathbb P(A)
\;\le\; k^2 \cdot \mathbb P(\Omega)
= k^2 \cdot 1
= k^2 \;<\; \infty,
\]
where we used **(T3)** with \(c=k^2\), **(T1)** with the measurable set \(A\), and
monotonicity of the measure \(\mathbb P(A) \le \mathbb P(\Omega) = 1\) from **(H1)**. Hence
\(k^2\mathbf 1_A \in L^1(\mathbb P)\). In particular all integrals below are finite real
numbers, so no \(+\infty - \infty\) or \(0\cdot\infty\) ambiguity arises.

### Step 4 — Apply monotonicity, then scale and evaluate the indicator.

By Step 2, \(0 \le k^2\mathbf 1_A \le (X-\mu)^2\) pointwise. The functions \(k^2\mathbf 1_A\)
(Step 3) and \((X-\mu)^2\) (§2.3) are measurable and nonnegative. Applying the monotonicity
tool **(T4)** with \(f = k^2\mathbf 1_A\) and \(g = (X-\mu)^2\) gives
\[
\int_\Omega k^2\mathbf 1_A\, d\mathbb P \;\le\; \int_\Omega (X-\mu)^2\, d\mathbb P .
\]
Now evaluate each side:

- **Left side.** By **(T3)** with \(c=k^2 \ge 0\) and \(f=\mathbf 1_A\), followed by **(T1)**,
  \[
  \int_\Omega k^2\mathbf 1_A\, d\mathbb P
  = k^2 \int_\Omega \mathbf 1_A\, d\mathbb P
  = k^2\,\mathbb P(A).
  \]
- **Right side.** By **(H3)** (finite variance),
  \[
  \int_\Omega (X-\mu)^2\, d\mathbb P = \sigma^2 \in [0,\infty).
  \]

Substituting,
\[
\tag{4.1}
k^2\,\mathbb P(A) \;\le\; \sigma^2 .
\]

### Step 5 — Divide by \(k^2 > 0\) and conclude.

Since \(k>0\) by **(H4)**, we have \(k^2 > 0\), so division of (4.1) by the positive number
\(k^2\) preserves the inequality:
\[
\mathbb P(A) \;\le\; \frac{\sigma^2}{k^2}.
\]
Recalling \(A = \{|X-\mu| \ge k\}\) and \(\mathbb P(A) = \mathbb P(|X-\mu|\ge k)\), this is
exactly
\[
\boxed{\;\mathbb P\bigl(|X-\mu|\ge k\bigr) \;\le\; \frac{\sigma^2}{k^2}.\;}
\]
Since \(k>0\) was arbitrary, the inequality holds for every \(k>0\). \(\quad\blacksquare\)

---

## 4. Self-Check of Edge Cases and Assumptions

We verify every degenerate case and every hypothesis used, as required by the standing
instructions.

1. **Positivity of \(k\) (division step).** The entire argument requires \(k>0\); it is used in
   Step 1 (that \([k,\infty)\) is a legitimate target set — true for all real \(k\), so this is
   not really restrictive), in Step 2 (nonnegativity of \(k\); also true for \(k\ge 0\)), and
   critically in Step 5 to divide by \(k^2>0\). **Hypothesis (H4)** supplies exactly this. For
   \(k\le 0\) the statement as written would be vacuous or the bound trivial, and the problem
   does not ask for it.

2. **Boundary of \(A\): the equality case \(|X-\mu| = k\).** The event uses \(\ge\), not \(>\).
   If \(|X(\omega)-\mu| = k\) exactly, then \(\omega \in A\), and Step 2 gives
   \((X(\omega)-\mu)^2 = k^2 = k^2\mathbf 1_A(\omega)\), so the pointwise inequality holds with
   equality there. No strictness is needed anywhere: the nondecreasing (indeed nondecreasing
   suffices) argument via \(b^2-a^2 = (b-a)(b+a)\ge 0\) handles the equality case. The set
   \([k,\infty)\) is closed, hence Borel, so measurability is unaffected.

3. **Case \(\sigma^2 = 0\).** Then (4.1) reads \(k^2\,\mathbb P(A) \le 0\). Since
   \(k^2\mathbb P(A) \ge 0\) always, we get \(\mathbb P(A) = 0\), i.e.
   \(\mathbb P(|X-\mu|\ge k) = 0\) for every \(k>0\). The conclusion
   \(\mathbb P(A) \le 0/k^2 = 0\) holds, consistent with \(X = \mu\) almost surely. Nothing in
   Steps 1–4 divides by \(\sigma^2\); \(\sigma^2\) only appears as the (finite) upper bound on
   the right side. So the proof covers \(\sigma^2 = 0\) without modification.

4. **Case \(\mathbb P(A) = 0\) (which includes \(A = \emptyset\)).** Then (4.1) reads
   \(0 \le \sigma^2\), true by **(H3)** (\(\sigma^2 \ge 0\)). The conclusion
   \(0 \le \sigma^2/k^2\) holds. Step 2 still holds (for \(\omega\notin A\) the RHS is \(0\)), and
   Step 3 gives \(\int k^2\mathbf 1_A = 0\). Consistent.

5. **Case \(A = \Omega\) (i.e. \(|X-\mu|\ge k\) everywhere).** Then \(\mathbb P(A)=1\), and
   (4.1) becomes \(k^2 \le \sigma^2\), whose validity the proof establishes (it is not assumed).
   The conclusion \(1 \le \sigma^2/k^2 \iff k^2 \le \sigma^2\) is the same statement. Consistent.

6. **Extreme / limiting \(k\).** As \(k\to 0^+\) the right side \(\sigma^2/k^2 \to +\infty\) (when
   \(\sigma^2>0\)), so the bound is vacuous, as expected; as \(k\to\infty\),
   \(\sigma^2/k^2 \to 0\) and \(A\downarrow\varnothing\), matching \(\mathbb P(A)\to 0\). These are
   consistency remarks only; the proof does not take any limit, it holds for each fixed \(k>0\).

7. **Finiteness / integrability checks used.**
   - \((\mu \in \mathbb R)\) is needed so that \(X-\mu\) is a bona fide real-valued measurable
     function (not \(\pm\infty\)); supplied by **(H2)**.
   - \((X-\mu)^2\) measurable: from §2.3 (composition of measurable with continuous).
   - \((X-\mu)^2\) integrable with finite integral \(\sigma^2\): supplied by **(H3)**.
   - \(k^2\mathbf 1_A\) measurable and integrable: established explicitly in Step 3
     (\(\int|k^2\mathbf 1_A| = k^2\mathbb P(A) \le k^2 < \infty\)).
   - \(\mathbb P(A) \le 1\): from **(H1)**, \(\mathbb P(\Omega)=1\) and monotonicity of the
     measure.

8. **Nonnegativity used in monotonicity (T4).** The tool **(T4)** is stated for
   \(0 \le f \le g\). Step 2 supplies exactly this: \(0 \le k^2\mathbf 1_A \le (X-\mu)^2\).
   We never apply monotonicity to signed functions, avoiding integrability pitfalls.

9. **No circularity / no circumvention.** Markov's inequality is never stated or used;
   the "Markov-like" inequality is derived *in the single instance needed* directly from the
   indicator estimate and integral monotonicity. The tools **(T1)–(T4)** are properties of the
   Lebesgue integral's definition, not auxiliary probabilistic theorems, and each is proved
   in §2.2. The `verified-ledger.md` is empty, and no entry is cited.

10. **Degenerate (constant) random variable sanity check.** If \(X \equiv c\) is constant, then
    \(\mu = c\) and \(\sigma^2 = 0\); the conclusion gives
    \(\mathbb P(0 \ge k) = 0 \le 0\), correct for every \(k>0\), and covered by item 3.

All hypotheses **(H1)–(H4)** have been used where indicated, every inequality is justified, and
every measurability/integrability claim is verified. The proof is self-contained.
