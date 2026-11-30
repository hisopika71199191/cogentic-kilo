# Briefing for Prover 1 (Round 01)

## Assigned Direction
Prove Chebyshev's inequality **directly via indicator functions and integral monotonicity** (without invoking Markov's inequality as an external theorem):
1. Define the event \(A = \{\omega \in \Omega : |X(\omega) - \mu| \ge k\}\) and show it is \(\mathcal{F}\)-measurable.
2. Relate \((X - \mu)^2\) to \(k^2 \mathbf{1}_A\) pointwise on \(\Omega\).
3. Establish measurability and integrability of \(k^2 \mathbf{1}_A\), apply monotonicity of the Lebesgue integral, and derive \(\mathbb{P}(A) \le \sigma^2 / k^2\).
4. Explicitly check all edge cases (e.g., \(\sigma^2 = 0\), \(\mathbb{P}(A) = 0\), \(k > 0\)) and keep the proof purely in natural-language mathematical prose.
