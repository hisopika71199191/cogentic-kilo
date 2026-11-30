FORMALIZATION_STATUS: VERIFIED

# Chebyshev's Inequality — Lean 4 Formalization Report

## Status
`FORMALIZATION_STATUS: VERIFIED`

The natural-language proof in `final-solution.md` was translated into a self-contained
Lean 4 + Mathlib development and **compiled successfully with zero errors, zero warnings,
zero `sorry`/`admit`, and zero custom axioms**. The only axioms the main theorem depends on
are Lean/Mathlib's three standard axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Artifacts
- Lean source: `.cogentic/problems/01-chebyshev-inequality/formalization/Chebyshev.lean`
- Main theorem: **`Chebyshev.chebyshev_inequality`**
- Build project: `formalization/lakefile.toml`, `formalization/lean-toolchain`
  (`leanprover/lean4:v4.36.0`)
- Mathlib dependency: `leanprover-community/mathlib4` @ tag **`v4.36.0`**
  (commit `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`), matching the installed
  Lean 4.36.0 toolchain; fetched and precompiled via `lake update` / cache (9117 files).

## Build / check commands and output
```
$ lake build
✔ [18250/18252] Built Chebyshev (2.1s)
Build completed successfully (18252 jobs).
```
```
$ lake env lean CheckChebyshev.lean     # #print axioms / #check
'Chebyshev.chebyshev_inequality' depends on axioms: [propext, Classical.choice, Quot.sound]
@Chebyshev.chebyshev_inequality : ∀ {Ω : Type u_1} [inst : MeasurableSpace Ω]
  (P : MeasureTheory.Measure Ω) [MeasureTheory.IsProbabilityMeasure P] (X : Ω → ℝ),
  Measurable X →
    MeasureTheory.Integrable X P →
      MeasureTheory.Integrable (fun ω => (X ω - ∫ (ω : Ω), X ω ∂P) ^ 2) P →
        ∀ {k : ℝ}, 0 < k →
            P {ω | k ≤ |X ω - ∫ (ω : Ω), X ω ∂P|} ≤
              ENNReal.ofReal ((∫ (ω : Ω), (X ω - ∫ (ω : Ω), X ω ∂P) ^ 2 ∂P) / k ^ 2)
```
No `sorry`, `admit`, `axiom`, `unsafe`, or `partial` occurs in `Chebyshev.lean`
(verified by content scan).

## Fidelity to `problem.md`
| `problem.md` | Lean 4 |
|---|---|
| Probability space `(Ω, F, P)`, `P(Ω)=1` | `[MeasurableSpace Ω]` + `P : Measure Ω` + `[IsProbabilityMeasure P]` |
| Measurable r.v. `X : Ω → ℝ` | `(X : Ω → ℝ) (hX : Measurable X)` |
| Finite mean `μ = E[X] = ∫ X dP ∈ ℝ` | `(hXint : Integrable X P)`, `μ` given by `∫ ω, X ω ∂P` |
| Finite variance `σ² = E[(X-μ)²] = ∫ (X-μ)² dP` | `(hvar : Integrable (fun ω => (X ω - μ)^2) P)`, `σ²` = `∫ ω, (X ω - μ)^2 ∂P` |
| `k > 0` | `{k : ℝ} (hk : 0 < k)` |
| `P(|X − μ| ≥ k) ≤ σ²/k²` | `P {ω | k ≤ |X ω - μ|} ≤ ENNReal.ofReal (σ² / k²)` |

The two side conditions that make the statement meaningful and match
`final-solution.md`'s hypotheses (H3)/(H4) are carried explicitly; the finite-mean
hypothesis `hXint` is retained verbatim even though the mechanized inequality does not
need to consume it (the unused-variable linter is disabled with an explanatory comment).

## Proof structure reproduced (faithful to `final-solution.md`)
The Lean proof follows the five steps of the accepted natural-language argument:

1. **Measurability (Step 1).** `A := {ω | k ≤ |X ω − μ|}` is proved `MeasurableSet` from
   `hX : Measurable X` via `measurableSet_le` and `Measurable.abs`
   (`(hX.sub measurable_const).abs`).
2. **Indicator integral (Step 2).** `∫⁻ ω, A.indicator (fun _ => ENNReal.ofReal (k^2)) ω ∂P
   = ENNReal.ofReal (k^2) * P A` via `MeasureTheory.lintegral_indicator_const`.
3. **Monotonicity (Step 3).** `MeasureTheory.lintegral_mono` applied to the pointwise
   bound of Step 4.
4. **Pointwise bound (Step 4).** For `ω ∈ A`, `k^2 ≤ |X ω − μ|^2 = (X ω − μ)^2`
   (`pow_le_pow_left₀` + `sq_abs`), then `ENNReal.ofReal_le_ofReal`; for `ω ∉ A` the
   indicator is `0`.
5. **Integration and division (Step 5).** Converting `∫⁻ ENNReal.ofReal ((X−μ)^2)` to
   `ENNReal.ofReal (∫ (X−μ)^2)` via `MeasureTheory.ofReal_integral_eq_lintegral_ofReal`
   (using `hvar`), then dividing by `k^2 > 0` with `ENNReal.ofReal_div_of_pos` and
   `ENNReal.le_div_iff_mul_le`.

## Infrastructure notes
Mathlib is used only for the standard, already-verified foundational infrastructure that
`final-solution.md` developed from first principles: measurability of compositions with
continuous maps (`Measurable.abs`, `measurableSet_le`), the Lebesgue integral of a scaled
indicator (`lintegral_indicator_const`), monotonicity of the non-negative integral for
non-negative measurable functions (`lintegral_mono`), the `ofReal`/`lintegral`
correspondence for integrable non-negative functions
(`ofReal_integral_eq_lintegral_ofReal`), and elementary `ENNReal` arithmetic. The proof
does not cite any packaged "Chebyshev's inequality" theorem; the inequality is derived
from the indicator argument exactly as in `final-solution.md`.

## Result
The accepted natural-language solution is machine-verified end-to-end. No mathematical gap
(`MATH_FLAW`) or infrastructure bottleneck (`TOOLING_BLOCKED`) was encountered. The
formalization is ready for `cogentic-auditor` Mode C (Lean statement fidelity audit).
