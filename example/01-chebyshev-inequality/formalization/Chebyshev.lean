module

public import Mathlib

/-!
# Classical Chebyshev's Inequality

This file formalizes, in Lean 4 + Mathlib, the verified natural-language proof of
Chebyshev's inequality found in `final-solution.md`.

Statement (matching `problem.md`):

Let `X` be a real-valued random variable on a probability space `(Ω, P)` with finite
mean `μ = ∫ ω, X ω ∂P` and finite variance `σ² = ∫ ω, (X ω - μ)² ∂P`. Then for every
`k > 0`,

`P(|X - μ| ≥ k) ≤ σ² / k²`.

The proof reproduces the five steps of the accepted natural-language argument:

1. Measurability of `X - μ`, `|X - μ|` and the event `A = {ω | k ≤ |X ω - μ|}`.
2. The integral of a scaled indicator: `∫⁻ k²·1_A = k² · P(A)`.
3. Monotonicity of the Lebesgue integral for non-negative measurable functions.
4. The pointwise bound `k²·1_A ≤ (X - μ)²`.
5. Integration and division by `k² > 0`.
-/

open MeasureTheory ENNReal Set
open scoped ENNReal

-- The finite-mean hypothesis `Integrable X P` is part of the problem statement's
-- hypotheses (H3). The inequality's proof does not need to invoke it, so the linter
-- would otherwise flag it as unused; it is intentionally kept in the statement.
set_option linter.unusedVariables false

namespace Chebyshev

variable {Ω : Type*} [MeasurableSpace Ω]

/-- **Classical Chebyshev's inequality.**

For a real-valued random variable `X` on a probability space `(Ω, P)` with finite mean
`μ = ∫ ω, X ω ∂P` and finite variance `σ² = ∫ ω, (X ω - μ)² ∂P`, and any `k > 0`,

`P {ω | k ≤ |X ω - μ|} ≤ ENNReal.ofReal (σ² / k²)`. -/
public theorem chebyshev_inequality
    (P : Measure Ω) [IsProbabilityMeasure P]
    (X : Ω → ℝ) (hX : Measurable X)
    (hXint : Integrable X P)
    (hvar : Integrable (fun ω => (X ω - ∫ ω, X ω ∂P) ^ 2) P)
    {k : ℝ} (hk : 0 < k) :
    P {ω | k ≤ |X ω - ∫ ω, X ω ∂P|}
      ≤ ENNReal.ofReal ((∫ ω, (X ω - ∫ ω, X ω ∂P) ^ 2 ∂P) / k ^ 2) := by
  -- Abbreviate the mean `μ` and the event `A`.
  set μ : ℝ := ∫ ω, X ω ∂P with hμdef
  set A : Set Ω := {ω | k ≤ |X ω - μ|} with hAdef
  -- Step 1: the event `A` is measurable (`X` is measurable, `k` is constant,
  -- `t ↦ |t|` is continuous).
  have hA : MeasurableSet A := by
    rw [hAdef]
    exact measurableSet_le measurable_const (hX.sub measurable_const).abs
  -- Step 4: the pointwise bound `k² · 1_A ≤ (X - μ)²`.
  have hpoint : A.indicator (fun _ => ENNReal.ofReal (k ^ 2))
      ≤ fun ω => ENNReal.ofReal ((X ω - μ) ^ 2) := by
    intro ω
    rw [Set.indicator_apply]
    split_ifs with hω
    · apply ENNReal.ofReal_le_ofReal
      calc k ^ 2 ≤ |X ω - μ| ^ 2 := pow_le_pow_left₀ hk.le hω 2
        _ = (X ω - μ) ^ 2 := by rw [sq_abs]
    · exact zero_le
  -- Steps 2 & 3: integrate the pointwise bound (indicator integral + monotonicity).
  have hmono : ENNReal.ofReal (k ^ 2) * P A
      ≤ ENNReal.ofReal (∫ ω, (X ω - μ) ^ 2 ∂P) := by
    have h1 : ∫⁻ ω, A.indicator (fun _ => ENNReal.ofReal (k ^ 2)) ω ∂P
        ≤ ∫⁻ ω, ENNReal.ofReal ((X ω - μ) ^ 2) ∂P := lintegral_mono hpoint
    rwa [lintegral_indicator_const hA,
      ← ofReal_integral_eq_lintegral_ofReal hvar
        (Filter.Eventually.of_forall fun ω => sq_nonneg (X ω - μ))] at h1
  -- Step 5: divide both sides by `k² > 0`.
  have hk2pos : (0 : ℝ) < k ^ 2 := by positivity
  have hk2_ne_zero : ENNReal.ofReal (k ^ 2) ≠ 0 := (ENNReal.ofReal_pos.mpr hk2pos).ne'
  have hk2_ne_top : ENNReal.ofReal (k ^ 2) ≠ ∞ := ENNReal.ofReal_ne_top
  rw [ENNReal.ofReal_div_of_pos hk2pos]
  exact (ENNReal.le_div_iff_mul_le (Or.inl hk2_ne_zero) (Or.inl hk2_ne_top)).2
    (by rw [mul_comm]; exact hmono)

end Chebyshev
