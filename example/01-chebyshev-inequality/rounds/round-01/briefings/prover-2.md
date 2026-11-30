# Briefing for Prover 2 (Round 01)

## Assigned Direction
Prove Chebyshev's inequality **via Markov's inequality proved from first principles**:
1. State and rigorously prove Markov's inequality for any non-negative integrable random variable \(Y : \Omega \to [0, \infty)\) and any \(a > 0\): \(\mathbb{P}(Y \ge a) \le \mathbb{E}[Y] / a\), verifying measurability of \(\{Y \ge a\}\) and integrability of \(a \mathbf{1}_{\{Y \ge a\}}\).
2. Apply Markov's inequality to \(Y = (X - \mu)^2\) and \(a = k^2\), explicitly proving the equivalence of events \(\{|X - \mu| \ge k\} = \{(X - \mu)^2 \ge k^2\}\) using \(k > 0\) and non-negativity of \(|X - \mu|\).
3. Verify all hypotheses (measurability, non-negativity, integrability of \((X - \mu)^2\), positivity of \(k^2\)) and edge cases (\(\sigma^2 = 0\)). Keep the proof purely in natural-language mathematical prose.
