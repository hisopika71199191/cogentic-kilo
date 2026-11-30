# Briefing for Prover 3 (Round 01)

## Assigned Direction
Prove Chebyshev's inequality **via the pushforward probability distribution (law of \(X\) on \(\mathbb{R}\)) and conditional / partitioned expectation decomposition**:
1. Use either the law \(\nu = \mathbb{P}_X\) on \((\mathbb{R}, \mathcal{B}(\mathbb{R}))\) (via the change-of-variables formula \(\mathbb{E}[g(X)] = \int_{\mathbb{R}} g(x)\,d\nu(x)\)) or an explicit partition \(\Omega = A \sqcup A^c\) with \(A = \{|X-\mu| \ge k\}\) and \(A^c = \{|X-\mu| < k\}\) to decompose \(\operatorname{Var}(X) = \int_A (X-\mu)^2\,d\mathbb{P} + \int_{A^c} (X-\mu)^2\,d\mathbb{P}\).
2. Explicitly justify measurability of \(A\) and \(A^c\), integrability of \((X-\mu)^2 \mathbf{1}_A\) and \((X-\mu)^2 \mathbf{1}_{A^c}\), non-negativity of the integral over \(A^c\), and the lower bound on the integral over \(A\).
3. Check all edge cases (\(\mathbb{P}(A) = 0\), \(\mathbb{P}(A) = 1\), \(\sigma^2 = 0\)) without dividing by zero. Keep the proof purely in natural-language mathematical prose.
