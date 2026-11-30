# Mode C — Lean Statement Fidelity Audit

**Problem:** `01-chebyshev-inequality` — Classical Chebyshev's Inequality
**Artifact under audit:** `.cogentic/problems/01-chebyshev-inequality/formalization/Chebyshev.lean`
**Main declaration:** `Chebyshev.chebyshev_inequality`
**Auditor:** `cogentic-auditor` (Mode C)
**Date:** 2026-11-30

---

## 1. Scope and artifacts reviewed

| Artifact | Path |
|---|---|
| Problem statement | `problem.md` |
| Accepted manuscript | `final-solution.md` |
| Formalization report | `formalization/report.md` |
| Lean source | `formalization/Chebyshev.lean` |
| Lean project config | `formalization/lakefile.toml`, `formalization/lake-manifest.json`, `formalization/lean-toolchain` |

Toolchain present and consistent: `leanprover/lean4:v4.36.0` (`lean --version` = 4.36.0).
`lake-manifest.json` pins `mathlib` at rev `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`
(inputRev `v4.36.0`), matching `report.md`.

---

## 2. Statement fidelity vs. `problem.md`

`problem.md` formal statement: *Let X be a real-valued random variable on a probability space
(Ω, F, P) with finite mean μ = E[X] and finite variance σ² = Var(X). Then for every k > 0,
P(|X − μ| ≥ k) ≤ σ²/k².*

The elaborated Lean type (from `#check`) is:

```
∀ {Ω : Type u_1} [inst : MeasurableSpace Ω] (P : MeasureTheory.Measure Ω)
  [MeasureTheory.IsProbabilityMeasure P] (X : Ω → ℝ),
  Measurable X →
    MeasureTheory.Integrable X P →
      MeasureTheory.Integrable (fun ω => (X ω - ∫ (ω : Ω), X ω ∂P) ^ 2) P →
        ∀ {k : ℝ},
          0 < k →
            P {ω | k ≤ |X ω - ∫ (ω : Ω), X ω ∂P|} ≤
              ENNReal.ofReal ((∫ (ω : Ω), (X ω - ∫ (ω : Ω), X ω ∂P) ^ 2 ∂P) / k ^ 2)
```

| `problem.md` requirement | Lean 4 encoding | Match |
|---|---|---|
| Probability space `(Ω, F, P)`, `P(Ω)=1` | `[MeasurableSpace Ω]` + `P : Measure Ω` + `[IsProbabilityMeasure P]` | ✅ |
| Real-valued r.v. `X : Ω → ℝ` | `(X : Ω → ℝ)` | ✅ |
| `X` measurable `(F, B(ℝ))` | `(hX : Measurable X)` | ✅ |
| Finite mean: `X ∈ L¹(P)`, `μ = E[X] = ∫ X dP ∈ ℝ` | `(hXint : Integrable X P)`, `μ := ∫ ω, X ω ∂P` | ✅ |
| Finite variance: `X − μ ∈ L²(P)` i.e. `(X−μ)² ∈ L¹(P)`, `σ² = ∫ (X−μ)² dP ∈ [0,∞)` | `(hvar : Integrable (fun ω => (X ω − μ)^2) P)`, σ² `:= ∫ ω, (X ω − μ)^2 ∂P` | ✅ |
| `k > 0` arbitrary real | `{k : ℝ} (hk : 0 < k)` | ✅ |
| Event `{|X − μ| ≥ k}` measurable | `{ω | k ≤ |X ω − μ|}` (same set), proved `MeasurableSet` in Step 1 | ✅ |
| Conclusion `P(|X − μ| ≥ k) ≤ σ²/k²` | `P {ω | k ≤ |X ω − μ|} ≤ ENNReal.ofReal (σ² / k²)` | ✅ |

**Conclusion encoding.** The two set descriptions `{|X ω − μ| ≥ k}` and `{ω | k ≤ |X ω − μ|}`
are definitionally the same (`≥` is `≤` with arguments swapped). The left side `P A` is an
`ENNReal` (measure value); the right side `σ²/k²` is a non-negative real (`σ² = ∫ (X−μ)² ≥ 0`,
`k² > 0`), injected via `ENNReal.ofReal`. Since the argument is `≥ 0`, `ofReal` is order- and
value-faithful here; no information is lost and the inequality is exactly the textbook one.
The Lean `k^2` equals the real square `k²`; `ENNReal.ofReal` of a non-negative real is the
canonical coercion for a real-valued bound against a measure. **No weakening, no
strengthening.**

**Hypotheses.** All five hypotheses of the problem (`H1`–`H5` in `final-solution.md`) appear
verbatim: probability measure (`IsProbabilityMeasure`, H1), measurability (H2), `Integrable X P`
(H3), `Integrable (X − μ)² P` (H4), `0 < k` (H5). No additional hypotheses (`Fintype`,
`Nonempty`, `MeasurableSingletonClass`, decidability, etc.) are introduced. `variable` supplies
only `{Ω : Type*} [MeasurableSpace Ω]` (the ambient measurable space), which is part of the
statement, not a hidden restriction. **No silent extra hypotheses; no hidden restrictions.**

**Observation (not a defect).** `hXint : Integrable X P` is retained as a statement hypothesis
but is not consumed by the proof body (the mechanized inequality only needs `(X−μ)² ∈ L¹`).
This is faithful — finite mean is part of `problem.md`/`final-solution.md` (H3) — and the
`set_option linter.unusedVariables false` at the top of the file is documented and scoped to
suppress that single warning. This does not weaken the statement, does not hide a gap, and does
not affect the conclusion.

---

## 3. Trust / cheating checks

| Check | Command | Result |
|---|---|---|
| `sorry` present | content scan | none ✅ |
| `admit` present | content scan | none ✅ |
| `axiom` declaration | content scan | none ✅ |
| `opaque` / `constant` / `unsafe` / `partial` | content scan | none ✅ |
| `native_decide` / `trustCompiler` | content scan | none ✅ |
| Custom axioms via `#print axioms` | `lake env lean CheckChebyshev.lean` | `'Chebyshev.chebyshev_inequality' depends on axioms: [propext, Classical.choice, Quot.sound]` ✅ |

The only axioms the main theorem depends on are Lean/Mathlib's three standard foundational
axioms (`propext`, `Classical.choice`, `Quot.sound`). There are **zero custom axioms**. The
theorem is a fully constructively-verified derivation — it does not cite any packaged
"Chebyshev" theorem; the proof performs the indicator/monotonicity/division argument directly
(matching `final-solution.md` Steps 1–5).

The `#check` output above was produced by a temporary `CheckChebyshev.lean` importing
`Chebyshev`; that scratch file has been deleted, leaving the formalization directory containing
only the intended artifacts.

---

## 4. Build and warning checks

```
$ lake build
Build completed successfully (18252 jobs).        # exit 0, no errors

$ lake env lean Chebyshev.lean
(no output)                                        # no warnings, no errors on re-elaboration
```

- `lake build` completes with zero errors (full 18252-job Mathlib build already cached/updated).
- Re-elaborating the source file directly yields **no output**, i.e. zero warnings and zero
  errors (the `unusedVariables` linter is intentionally and locally disabled for `hXint`, so no
  warning is emitted there either).
- No compiler errors or warnings anywhere in the build.

---

## 5. Verdict

1. The Lean type of `Chebyshev.chebyshev_inequality` matches `problem.md` faithfully:
   probability space, measurable real r.v., finite mean, finite variance, `k > 0`, and the
   conclusion `P(|X − μ| ≥ k) ≤ σ²/k²` — with no silent extra hypotheses, no hidden
   restrictions, and no weakened conclusion.
2. Zero `sorry`, zero `admit`, zero custom axioms. `#print axioms` reports only the three
   standard Lean/Mathlib axioms.
3. `lake build` succeeds with zero errors and zero warnings; direct re-elaboration of
   `Chebyshev.lean` emits no diagnostics.

**AUDIT: PASS**
