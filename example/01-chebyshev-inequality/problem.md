# Problem Statement

## Title
Classical Chebyshev's Inequality

## Configuration
- `lean4_post_check`: `true`

## Formal Statement
Let \(X\) be a real-valued random variable on a probability space \((\Omega, \mathcal{F}, \mathbb{P})\) with finite mean \(\mu = \mathbb{E}[X]\) and finite variance \(\sigma^2 = \operatorname{Var}(X)\). Then for every \(k > 0\),
\[
\mathbb{P}(|X - \mu| \ge k) \le \frac{\sigma^2}{k^2}.
\]

## Definitions & Notation
- \((\Omega, \mathcal{F}, \mathbb{P})\) is a probability space (\(\mathbb{P}(\Omega) = 1\)).
- \(X : \Omega \to \mathbb{R}\) is a measurable real-valued random variable.
- Finite mean: \(X\) is integrable (\(X \in L^1(\mathbb{P})\)), and \(\mu = \mathbb{E}[X] = \int_\Omega X \, d\mathbb{P} \in \mathbb{R}\).
- Finite variance: \(X - \mu \in L^2(\mathbb{P})\) (equivalently \(X \in L^2(\mathbb{P})\), or \((X - \mu)^2\) is integrable), and \(\sigma^2 = \operatorname{Var}(X) = \mathbb{E}[(X - \mu)^2] = \int_\Omega (X - \mu)^2 \, d\mathbb{P} \in [0, \infty)\).
- \(k > 0\) is an arbitrary positive real number.
- The event \(\{|X - \mu| \ge k\} = \{\omega \in \Omega : |X(\omega) - \mu| \ge k\}\) is \(\mathcal{F}\)-measurable because \(X\) is measurable and \(x \mapsto |x - \mu|\) is continuous/measurable.

## Acceptance Criteria
- Complete, self-contained natural-language proof of Chebyshev's inequality from measure-theoretic first principles (establishing or rigorously proving any intermediate inequality used, such as Markov's inequality and measurability/integrability steps).
- Must pass `cogentic-verifier` (isolated), `cogentic-comparator` (side-by-side), and `cogentic-auditor` Mode B (manuscript audit).
- Since `lean4_post_check` is `true`, run `cogentic-formalizer` post-acceptance with two-way triage (`VERIFIED` / `MATH_FLAW` / `TOOLING_BLOCKED`), followed by `cogentic-auditor` Mode C (Lean statement fidelity audit) if `VERIFIED`.
