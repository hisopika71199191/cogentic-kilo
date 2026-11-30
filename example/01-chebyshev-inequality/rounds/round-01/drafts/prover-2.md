# Prover 2 — Round 01 Draft

## Direction
Prove **Chebyshev's inequality** via **Markov's inequality**, with Markov's inequality
proved from first principles (from the definition of the Lebesgue integral), and with
all measurability, integrability, non-negativity, and positivity hypotheses verified
explicitly.

## Target
Let \((\Omega, \mathcal{F}, \mathbb{P})\) be a probability space, \(X : \Omega \to \mathbb{R}\)
a measurable random variable with finite mean \(\mu = \mathbb{E}[X] \in \mathbb{R}\) and
finite variance \(\sigma^2 = \mathbb{E}[(X-\mu)^2] \in [0,\infty)\). Then for every \(k > 0\),
\[
\mathbb{P}(|X-\mu| \ge k) \le \frac{\sigma^2}{k^2}.
\]

---

## 0. Preliminaries and Notation

We work on a probability space \((\Omega,\mathcal{F},\mathbb{P})\), so that

\[
\mathbb{P}(\Omega) = 1, \qquad \mathbb{P}(A) \in [0,1] \text{ for every } A \in \mathcal{F}.
\]

(Monotonicity \(\mathbb{P}(A) \le 1\) for all measurable \(A\) follows from
\(A \subseteq \Omega\) and additivity: \(\mathbb{P}(\Omega) = \mathbb{P}(A) + \mathbb{P}(A^c)\)
with \(\mathbb{P}(A^c) \ge 0\).)

For a measurable \(f : \Omega \to \mathbb{R}\), we write \(\int_\Omega f \, d\mathbb{P}\)
for the Lebesgue integral and \(\mathbb{E}[f] = \int_\Omega f \, d\mathbb{P}\) when it
exists. For nonnegative measurable \(f\) the integral is always defined in
\([0,+\infty]\); for real-valued \(f\) we say \(f \in L^1(\mathbb{P})\) when
\(\int_\Omega |f| \, d\mathbb{P} < \infty\), and then \(\int_\Omega f \, d\mathbb{P}\) is a
well-defined real number.

**Hypotheses (H), used throughout.**
- (H1) \(\mathbb{P}(\Omega) = 1\) (probability space).
- (H2) \(X : \Omega \to \mathbb{R}\) is \(\mathcal{F}\)-measurable.
- (H3) \(X \in L^1(\mathbb{P})\), and \(\mu := \mathbb{E}[X] = \int_\Omega X \, d\mathbb{P} \in \mathbb{R}\).
- (H4) \((X - \mu)^2 \in L^1(\mathbb{P})\), and \(\sigma^2 := \mathbb{E}[(X-\mu)^2] = \int_\Omega (X-\mu)^2 \, d\mathbb{P} \in [0,\infty)\). In particular \(\sigma^2 < \infty\).
- (H5) \(k > 0\).

**Foundational Facts (F1)–(F4).** We record the standard properties of the Lebesgue
integral that we use; each is either the definition or a short consequence of it.

- **(F1) Definition for simple functions.** A *simple* function is a finite linear
  combination \(s = \sum_{i=1}^n c_i \mathbf{1}_{A_i}\) with \(c_i \in \mathbb{R}\) and
  \(A_i \in \mathcal{F}\). Its integral is \(\int_\Omega s \, d\mathbb{P} := \sum_{i=1}^n c_i \,\mathbb{P}(A_i)\).
  In particular, for \(A \in \mathcal{F}\) and \(c \ge 0\),
  \[
  \int_\Omega c\,\mathbf{1}_A \, d\mathbb{P} = c\,\mathbb{P}(A).
  \tag{F1}
  \]
  Nonnegativity: if \(c_i \ge 0\) for all \(i\) then \(\int_\Omega s \, d\mathbb{P} \ge 0\).

- **(F2) Definition for nonnegative measurable functions.** For measurable
  \(f : \Omega \to [0,+\infty]\),
  \[
  \int_\Omega f \, d\mathbb{P} := \sup\Big\{\int_\Omega s \, d\mathbb{P} \;:\; s \text{ simple},\; 0 \le s \le f \Big\} \in [0,+\infty].
  \]
  This supremum is well defined and the set is nonempty (it contains \(s \equiv 0\)).

- **(F3) Monotonicity for simple functions.** If \(s, t\) are simple functions with
  \(0 \le s \le t\) pointwise, then \(\int_\Omega s \, d\mathbb{P} \le \int_\Omega t \, d\mathbb{P}\).

  *Proof.* Write \(t = \sum_{j=1}^m b_j \mathbf{1}_{B_j}\) in **canonical form**: the
  \(B_j \in \mathcal{F}\) are pairwise disjoint with \(\bigsqcup_j B_j = \Omega\), the
  \(b_j\) are distinct (implicitly in \([0,\infty)\) since \(t \ge 0\)), and \(t = b_j\)
  on \(B_j\). For each \(j\), set \(s_j := s\,\mathbf{1}_{B_j}\), a simple function with
  \(0 \le s_j \le b_j\) supported in \(B_j\) (indeed on \(B_j\) we have
  \(s_j = s \le t = b_j\), and off \(B_j\) we have \(s_j = 0\)). Write \(s_j\) in
  canonical form \(s_j = \sum_{i} c_i^{(j)} \mathbf{1}_{A_i^{(j)}}\); here the
  \(A_i^{(j)}\) are pairwise disjoint subsets of \(B_j\) and \(0 \le c_i^{(j)} \le b_j$
  for all \(i\). Then, using (F1) and finitely many terms,
  \[
  \int_\Omega s_j \, d\mathbb{P}
  = \sum_i c_i^{(j)} \,\mathbb{P}\big(A_i^{(j)}\big)
  \le \sum_i b_j \,\mathbb{P}\big(A_i^{(j)}\big)
  = b_j \, \mathbb{P}\Big(\bigsqcup_i A_i^{(j)}\Big)
  = b_j \,\mathbb{P}\big(\operatorname{supp} s_j\big)
  \le b_j \, \mathbb{P}(B_j),
  \]
  where the last step uses \(A_i^{(j)} \subseteq B_j\) so the union (the support of
  \(s_j\)) is contained in \(B_j\), and monotonicity of \(\mathbb{P}\). Finally
  \(s = \sum_j s_j\) (the \(B_j\) partition \(\Omega\)) and \(t = \sum_j b_j\mathbf{1}_{B_j}\),
  so by finite additivity of the simple integral,
  \[
  \int_\Omega s \, d\mathbb{P} = \sum_j \int_\Omega s_j \, d\mathbb{P}
  \le \sum_j b_j \,\mathbb{P}(B_j) = \int_\Omega t \, d\mathbb{P}. \qquad \blacksquare
  \]

- **(F4) Monotonicity for nonnegative measurable functions.** If \(f, g\) are measurable
  with \(0 \le f \le g\) pointwise, then \(\int_\Omega f \, d\mathbb{P} \le \int_\Omega g \, d\mathbb{P}\).
  (Here \(g\) may be real-valued or extended-valued.)

  *Proof.* By (F2), \(\int_\Omega f \, d\mathbb{P} = \sup_S \int_\Omega s\,d\mathbb{P}\)
  over simple \(s\) with \(0 \le s \le f\). Every such \(s\) also satisfies \(0 \le s \le f \le g\),
  hence is admissible for the defining supremum of \(\int_\Omega g \, d\mathbb{P}\).
  Therefore each \(\int_\Omega s\,d\mathbb{P} \le \int_\Omega g\,d\mathbb{P}\). Taking the
  supremum over \(s\) yields \(\int_\Omega f\,d\mathbb{P} \le \int_\Omega g\,d\mathbb{P}\).
  \(\blacksquare\)

- **(F5) Linearity on scalar multiples of indicators.** For \(A \in \mathcal{F}\) and
  real \(c\), \(\int_\Omega c\,\mathbf{1}_A\,d\mathbb{P} = c\,\mathbb{P}(A)\) whenever the
  right side is defined and finite, and \(c\,\mathbf{1}_A \in L^1\) in that case. For
  \(c \ge 0\) and \(\mathbb{P}(A) \le 1\), \(c\,\mathbf{1}_A \in L^1\), and this is (F1).

We also use two elementary facts about the Lebesgue integral for \(L^1\) functions:

- **(F6) Real-valued integral of a bounded \(L^1\) function.** If \(h \in L^1(\mathbb{P})\)
  and \(h\) is bounded, then \(h \in L^1\) automatically and \(\int_\Omega h\,d\mathbb{P}\)
  is a real number; in particular integrals of differences of \(L^1\) functions are
  computed by linearity. (We only invoke this for the specific functions below.)

- **(F7) Constants are integrable on a probability space.** The constant function
  \(\mu\) (i.e. \(\omega \mapsto \mu\)) belongs to \(L^1(\mathbb{P})\) with
  \(\int_\Omega \mu \, d\mathbb{P} = \mu\,\mathbb{P}(\Omega) = \mu\). Hence, by (H3) and
  linearity, \(X - \mu \in L^1(\mathbb{P})\), and \(X-\mu\) is measurable (see (M2) below).

---

## 1. Measurability and Integrability Verifications

We verify the structural facts needed before applying any inequality.

**(M1) \(X\) is measurable (given, H2).**

**(M2) \(X - \mu\) is measurable.** The map \(\omega \mapsto -\mu\) is a constant, hence
measurable; adding the measurable function \(X\) to a measurable function gives a
measurable function. Explicitly, for any Borel set \(B \subseteq \mathbb{R}\),
\((X-\mu)^{-1}(B) = X^{-1}(B + \mu) \in \mathcal{F}\) because \(B+\mu\) is Borel and
\(X\) is measurable. Thus \(X - \mu\) is \(\mathcal{F}\)-measurable.

**(M3) \(Y := (X-\mu)^2\) is measurable and nonnegative.** The map \(t \mapsto t^2\) is
continuous on \(\mathbb{R}\), hence Borel measurable; composing with the measurable
\(X-\mu\) (M2), we get that \(Y\) is \(\mathcal{F}\)-measurable. Also \(Y(\omega) \ge 0\)
for every \(\omega\) by definition of the square of a real number. So \(Y : \Omega \to [0,\infty)\)
is a nonnegative measurable function.

**(M4) The map \(|\,\cdot\,|\) commutes with measurability: \(|X-\mu|\) is measurable.**
The map \(t \mapsto |t|\) is continuous, hence Borel measurable; composing with \(X-\mu\)
(M2) gives \(\mathcal{F}\)-measurability of \(|X-\mu|\). Also \(|X-\mu| \ge 0\) pointwise.

**(M5) Measurability of the events.** For \(k > 0\),
\[
\{|X-\mu| \ge k\} = (|X-\mu|)^{-1}\big([k,\infty)\big), \qquad
\{(X-\mu)^2 \ge k^2\} = (X-\mu)^{-1}\big((-\infty,-k]\cup[k,\infty)\big).
\]
Both \([k,\infty)\) and \((-\infty,-k]\cup[k,\infty)\) are closed, hence Borel subsets of
\(\mathbb{R}\). By (M4) and (M2) respectively, both preimages lie in \(\mathcal{F}\).
Therefore both events are measurable, and \(\mathbb{P}\) is defined on them.

**(M6) Integrability of \(Y = (X-\mu)^2\).** This is exactly hypothesis (H4):
\(\mathbb{E}[Y] = \sigma^2 < \infty\), so \(Y \in L^1(\mathbb{P})\).

**(M7) Integrability of \(k^2 \mathbf{1}_{\{(X-\mu)^2 \ge k^2\}}\) and of
\(k\,\mathbf{1}_{\{|X-\mu|\ge k\}}\).** Both indicators are indicators of measurable sets
(by (M5)); they take values in \([0,1]\), hence are bounded. For any bounded measurable
function \(h\) with \(|h| \le M\) on a probability space, \(|h| \le M\mathbf{1}_\Omega\) and
\(\int_\Omega M\,d\mathbb{P} = M\,\mathbb{P}(\Omega) = M < \infty\), so \(h \in L^1(\mathbb{P})\)
by (F4). Applying this with \(M = k^2\) (or \(M = k\)) shows the stated functions are in
\(L^1(\mathbb{P})\). In particular, by (F1),
\[
\int_\Omega k^2\,\mathbf{1}_{\{(X-\mu)^2 \ge k^2\}}\,d\mathbb{P}
= k^2\,\mathbb{P}\big((X-\mu)^2 \ge k^2\big),
\qquad
\int_\Omega k\,\mathbf{1}_{\{|X-\mu| \ge k\}}\,d\mathbb{P}
= k\,\mathbb{P}\big(|X-\mu| \ge k\big),
\]
and both left-hand sides are finite.

All measurability and integrability requirements are thus discharged.

---

## 2. Markov's Inequality (proved from first principles)

**Theorem (Markov's inequality).** Let \(Y : \Omega \to [0,\infty)\) be a nonnegative
\(\mathcal{F}\)-measurable random variable with \(\mathbb{E}[Y] = \int_\Omega Y\,d\mathbb{P} < \infty\).
Then for every \(a > 0\),
\[
\mathbb{P}(Y \ge a) \le \frac{\mathbb{E}[Y]}{a}.
\]

*Proof.*

**Step 2.1 (Measurability of the event).** For \(a > 0\), the set
\(A := \{Y \ge a\} = Y^{-1}([a,\infty)) \in \mathcal{F}\), since \([a,\infty)\) is closed
(hence Borel) and \(Y\) is measurable. Hence \(\mathbb{P}(A)\) is well defined, and the
indicator \(\mathbf{1}_A\) is measurable (preimages of Borel sets under \(\mathbf{1}_A\)
are among \(\emptyset, A, A^c, \Omega \in \mathcal{F}\)).

**Step 2.2 (Pointwise domination).** We claim
\[
a\,\mathbf{1}_A(\omega) \;\le\; Y(\omega) \qquad \text{for every } \omega \in \Omega.
\]
Indeed, if \(\omega \notin A\) then \(\mathbf{1}_A(\omega) = 0\), so the left side is \(0 \le Y(\omega)\)
(since \(Y \ge 0\)); if \(\omega \in A\) then \(Y(\omega) \ge a\) by definition of \(A\), so
\(a\,\mathbf{1}_A(\omega) = a \le Y(\omega)\). This proves the claim.

**Step 2.3 (Integrability of the left side).** The function \(a\,\mathbf{1}_A\) is
measurable (scalar multiple of a measurable function) and bounded below by \(0\). Since
\(\mathbb{P}(A) \le 1\),
\[
\int_\Omega a\,\mathbf{1}_A\,d\mathbb{P} = a\,\mathbb{P}(A) \le a < \infty
\]
by (F1) and (F4) (the integral converges because \(a\,\mathbf{1}_A \le a\,\mathbf{1}_\Omega\)
and \(\int_\Omega a\,\mathbf{1}_\Omega\,d\mathbb{P} = a\,\mathbb{P}(\Omega) = a < \infty\)).
Thus \(a\,\mathbf{1}_A \in L^1(\mathbb{P})\) and, by (F1),
\[
\int_\Omega a\,\mathbf{1}_A\,d\mathbb{P} = a\,\mathbb{P}(A). \tag{2.1}
\]

**Step 2.4 (Monotonicity).** Both \(a\,\mathbf{1}_A\) and \(Y\) are measurable, and
\(0 \le a\,\mathbf{1}_A \le Y\) pointwise by Step 2.2, with \(Y \in L^1(\mathbb{P})\) by
hypothesis. Applying the monotonicity of the integral (F4) and then (2.1),
\[
a\,\mathbb{P}(A) = \int_\Omega a\,\mathbf{1}_A\,d\mathbb{P} \;\le\; \int_\Omega Y\,d\mathbb{P}
= \mathbb{E}[Y]. \tag{2.2}
\]

**Step 2.5 (Divide by \(a > 0\)).** Dividing (2.2) by the positive number \(a\) gives
\[
\mathbb{P}(A) = \mathbb{P}(Y \ge a) \le \frac{\mathbb{E}[Y]}{a}. \qquad \blacksquare
\]

**Remark 2.6.** The conclusion holds even if the right-hand side exceeds \(1\); the bound
is then weaker than the trivial bound \(\mathbb{P}(Y \ge a) \le 1\) but remains true. The
proof above remains valid; we never needed \(\mathbb{E}[Y]/a \le 1\).

---

## 3. Application of Markov to \(Y = (X-\mu)^2\), \(a = k^2\)

Set
\[
Y := (X-\mu)^2, \qquad a := k^2.
\]
We check the hypotheses of Theorem (Markov):

1. \(Y\) is nonnegative and \(\mathcal{F}\)-measurable: (M3).
2. \(a = k^2 > 0\): by (H5), \(k>0\) so \(k^2 > 0\). (Also \(a \neq 0\), so it is a
   legitimate positive divisor.)
3. \(\mathbb{E}[Y] = \sigma^2 < \infty\): (H4), (M6).

Therefore Markov's inequality applies and yields
\[
\mathbb{P}\big((X-\mu)^2 \ge k^2\big) \;\le\; \frac{\mathbb{E}[(X-\mu)^2]}{k^2}
= \frac{\sigma^2}{k^2}. \tag{3.1}
\]

---

## 4. Equivalence of the Two Events

**Lemma (squaring is an order-isomorphism of \([0,\infty)\)).** For real numbers \(u\)
and \(k\) with \(u \ge 0\) and \(k > 0\),
\[
u \ge k \quad\Longleftrightarrow\quad u^2 \ge k^2.
\]

*Proof.*

(\(\Rightarrow\)) If \(u \ge k \ge 0\), then \(u \ge 0\) and \(k \ge 0\). The difference of
squares factors:
\[
u^2 - k^2 = (u-k)(u+k).
\]
Here \(u - k \ge 0\) (since \(u \ge k\)) and \(u + k \ge 0\) (since \(u \ge 0\), \(k \ge 0\);
in fact \(u+k \ge k > 0\)). A product of two nonnegative real numbers is nonnegative, so
\(u^2 - k^2 \ge 0\), i.e. \(u^2 \ge k^2\).

(\(\Leftarrow\)) Suppose \(u^2 \ge k^2\). Since \(u \ge 0\), the nonnegative square root
is defined and \(u = \sqrt{u^2}\). The square-root function is strictly increasing on
\([0,\infty)\). As \(k > 0\), we have \(k = \sqrt{k^2}\). From \(u^2 \ge k^2\) and strict
monotonicity of \(\sqrt{\cdot}\) on \([0,\infty)\) (which follows because \(\sqrt{\cdot}\)
is the inverse of the strictly increasing \(t \mapsto t^2\) on \([0,\infty)\)), we obtain
\[
u = \sqrt{u^2} \ge \sqrt{k^2} = k. \qquad \blacksquare
\]
(One may also argue directly: if \(0 \le u < k\), then \(u + k > 0\) and \(u - k < 0\),
so \(u^2 - k^2 = (u-k)(u+k) < 0\), contradicting \(u^2 \ge k^2\).)

**Corollary 4.1 (event identity).** With \(Y = (X-\mu)^2\), \(u(\omega) := |X(\omega)-\mu| \ge 0\),
and \(k > 0\),
\[
\{|X-\mu| \ge k\} = \{(X-\mu)^2 \ge k^2\}.
\]

*Proof.* For each fixed \(\omega\), applying the Lemma with \(u = |X(\omega)-\mu| \ge 0\)
and the given \(k > 0\), and noting \((X(\omega)-\mu)^2 = |X(\omega)-\mu|^2 = u^2\), we get
\[
\omega \in \{|X-\mu| \ge k\}
\iff |X(\omega)-\mu| \ge k
\iff (X(\omega)-\mu)^2 \ge k^2
\iff \omega \in \{(X-\mu)^2 \ge k^2\}.
\]
Hence the two sets are equal. (The equality is at the level of subsets of \(\Omega\); both
are in \(\mathcal{F}\) by (M5).) \(\blacksquare\)

---

## 5. Conclusion: Chebyshev's Inequality

Combining (3.1) with Corollary 4.1,
\[
\mathbb{P}(|X-\mu| \ge k)
= \mathbb{P}\big((X-\mu)^2 \ge k^2\big)
\le \frac{\sigma^2}{k^2}.
\]
Since \(k > 0\) was arbitrary, this holds for every \(k > 0\). This proves Chebyshev's
inequality. \(\blacksquare\)

---

## 6. Self-Check of Edge Cases and Assumptions

**(a) \(\sigma^2 = 0\).** Then \(Y = (X-\mu)^2\) has \(\mathbb{E}[Y] = 0\). Markov (Theorem 2)
applies with \(\mathbb{E}[Y] = 0 < \infty\), giving
\(\mathbb{P}((X-\mu)^2 \ge k^2) \le 0\), so by nonnegativity of the probability,
\(\mathbb{P}((X-\mu)^2 \ge k^2) = 0\). By Corollary 4.1,
\(\mathbb{P}(|X-\mu| \ge k) = 0 \le 0 = \sigma^2/k^2\). The inequality holds with equality.
The proof nowhere divides by \(\sigma^2\), only by \(a = k^2 > 0\), so the degenerate case
is covered uniformly and no separate argument is required. (Consistency: \(\sigma^2 = 0\)
means \(X = \mu\) a.s.; indeed \(\{|X-\mu| > 0\} = \bigcup_{n\ge 1}\{|X-\mu| \ge 1/n\}\)
is a countable union of \(\mathbb{P}\)-null sets by the result just derived.)
In Step 2.3, when \(\mathbb{P}(A) = 0\) we get \(\int a\mathbf{1}_A = 0\); Step 2.4 still
correctly gives \(0 \le \mathbb{E}[Y]\).

**(b) Positivity and division.** We divide only by \(a = k^2\), and \(k > 0\) guarantees
\(k^2 > 0\). We never divide by \(\sigma^2\) or by \(\mathbb{P}(A)\), so no division by
zero arises. When \(k\) is very small, \(\sigma^2/k^2\) may exceed \(1\) and the bound is
weaker than the trivial \(\mathbb{P} \le 1\); the inequality is still true (Remark 2.6).

**(c) Non-negativity is essential and used.** The forward direction of Lemma 4 uses
\(u \ge 0\) and \(k \ge 0\); the reverse direction uses \(u \ge 0\) (so that \(u = \sqrt{u^2}\))
and \(k > 0\). Both hold since \(u = |X-\mu|\) and \(k > 0\). Hence the equivalence of the
events is valid; in particular, the direction
\(\{|X-\mu| \ge k\} \subseteq \{(X-\mu)^2 \ge k^2\}\) and its converse are both established.

**(d) Measurability of all sets and functions.** \(X-\mu\) (M2), \(Y=(X-\mu)^2\) (M3),
\(|X-\mu|\) (M4), the events (M5), and the indicators are all measurable. No uncountable
or non-measurable union is taken.

**(e) Integrability.** \(Y = (X-\mu)^2 \in L^1\) by (H4). The comparison function
\(a\mathbf{1}_A\) (\(A = \{Y\ge a\}\)) is in \(L^1\) by Step 2.3, as it is bounded on a
probability space. The indicator functions in (M7) are in \(L^1\) by the same boundedness
argument, so all integrals in (2.1)–(2.2) and (3.1) are genuine real numbers.

**(f) Finite mean is used.** \(\mu = \mathbb{E}[X] \in \mathbb{R}\) is needed so that
\(X - \mu\) is a well-defined real-valued measurable function, and so that
\((X-\mu)^2\) is the function to which we apply Markov. (H3) and (F7) supply this.

**(g) No hidden limit exchange.** The proof uses only: measurability closure properties,
pointwise domination, the definition of the integral for nonnegative functions, and
monotonicity (F4). There is no interchange of limits, no dominated-convergence argument,
and no countable additivity beyond the definition of \(\mathbb{P}\) on measurable sets.
Every step is a finite or pointwise argument.

**(h) Monotonicity (F4) justifies the key step.** Step 2.4 invokes exactly (F4) with
\(f = a\mathbf{1}_A\) and \(g = Y\), both measurable, \(0 \le f \le g\) pointwise, and
\(g \in L^1\). The hypotheses of (F4) are met.

**(i) Summary of the logical chain.**
\[
\underbrace{(X-\mu)^2 \ge k^2 \mathbf{1}_{\{|X-\mu|\ge k\}}}_{\text{pointwise, via Lemma 4}}
\;\Longrightarrow\;
\int (X-\mu)^2 \,d\mathbb{P} \ge k^2\,\mathbb{P}(|X-\mu|\ge k)
\;\Longrightarrow\;
\mathbb{P}(|X-\mu|\ge k) \le \frac{\sigma^2}{k^2}.
\]
The first arrow is (F4) (monotonicity of the integral); the middle term uses (F1)/(M7);
the final step divides by \(k^2 > 0\). This is precisely Markov's inequality specialized to
\(Y = (X-\mu)^2\), \(a = k^2\), together with the event identity of Corollary 4.1.

*(Alternative direct route, equivalent to the above:)* From the Lemma, for every \(\omega\),
\((X(\omega)-\mu)^2 \ge k^2\,\mathbf{1}_{\{|X-\mu|\ge k\}}(\omega)\). Integrating both sides
with monotonicity (F4) and using (F1) gives \(\sigma^2 \ge k^2 \mathbb{P}(|X-\mu|\ge k)\);
divide by \(k^2>0\).
