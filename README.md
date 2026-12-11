# Cogentic-Kilo

**Multi-Agent Prove–Verify Orchestration for Kilo Code**

`cogentic-kilo` brings the iterative multi-agent prove–verify architecture introduced in *Cogentic: Multi-Agent Orchestration for Automated Proof Discovery* ([arXiv:2609.40324](https://arxiv.org/abs/2609.40324)) into local [Kilo Code](https://kilo.ai) as a primary orchestrator mode (`cogentic`) backed by seven specialized subagents.

The discovery loop operates strictly in **natural-language mathematical prose**—separating macro-level search orchestration, independent context summarization, parallel proof generation, two-tier adversarial verification, isolated lemma auditing, and process-level adaptation across persistent on-disk memory. When formal mechanical checking is requested (or inside a Lean 4 workspace), an optional **post-acceptance Lean 4 formalizer** (`cogentic-formalizer`) runs **only after** a natural-language proof passes verification, with two-way triage distinguishing genuine mathematical flaws from Lean/Mathlib tooling bottlenecks.

> [!NOTE]
> Interactive architecture and system design documentation is available in [`architecture.html`](./architecture.html) (open directly in any browser; fully self-contained with zero external dependencies).

---

## Architecture Overview

Every run operates as a round-based **natural-language prove–verify loop** anchored by two persistent memory artifacts (`verified-ledger.md` and `record.md`) and a dynamic policy file (`standing-instructions.md`) inside `.cogentic/`:

```text
                         +-----------------------------------+
                         |   cogentic (Primary Orchestrator) |
                         |   Allocates K directions / round  |
                         +-----------------+-----------------+
                                           |
             +-----------------------------+-----------------------------+
             v                             v                             v
  +--------------------+        +--------------------+        +--------------------+
  | cogentic-summarizer|        | cogentic-summarizer|        | cogentic-summarizer|
  | (Briefing Slot 1)  |        | (Briefing Slot 2)  |        | (Briefing Slot K)  |
  +---------+----------+        +---------+----------+        +---------+----------+
            |                             |                             |
            v                             v                             v
  +--------------------+        +--------------------+        +--------------------+
  |  cogentic-prover   |        |  cogentic-prover   |        |  cogentic-prover   |
  | (Natural-Lang Draft|        | (Natural-Lang Draft|        | (Natural-Lang Draft|
  +---------+----------+        +---------+----------+        +---------+----------+
            |                             |                             |
            v                             v                             v
  +--------------------+        +--------------------+        +--------------------+
  | cogentic-verifier  |        | cogentic-verifier  |        | cogentic-verifier  |
  | (Zero-Trust Check) |        | (Zero-Trust Check) |        | (Zero-Trust Check) |
  +---------+----------+        +---------+----------+        +---------+----------+
            |                             |                             |
            +-----------------------------+-----------------------------+
                                          |
                                          v
                           +-----------------------------+
                           |    cogentic-comparator      |
                           | Side-by-Side Blind-Spot Gate|
                           +--------------+--------------+
                                          |
                       +------------------+------------------+
                       | PASS (Both Tiers)                   | CONTINUE (Rejected / Partial)
                       v                                     v
        +-----------------------------+       +-----------------------------+
        |      cogentic-auditor       |       |      cogentic-auditor       |
        | (Mode B: Manuscript Audit)  |       | (Mode A: Salvage Lemmas)    |
        +--------------+--------------+       +--------------+--------------+
                       |                                     |
                       v                                     v
           .cogentic/final-solution.md         .cogentic/verified-ledger.md
                       |                                     |
         [Optional: lean4_post_check]                        v
                       |                      +-----------------------------+
                       v                      |      cogentic-advisor       |
        +-----------------------------+       | Updates standing-instructions|
        |    cogentic-formalizer      |       +--------------+--------------+
        | Post-Acceptance Lean 4 Check|                      |
        +--------------+--------------+                      +---> Next Round (N + 1)
                       |
       +---------------+---------------+---------------+
       | VERIFIED                      | MATH_FLAW     | TOOLING_BLOCKED
       v                               v               v
  Mode C Fidelity Audit         Revoke & Log    Keep NL Accepted;
  (cogentic-auditor) -> Done    -> Round N+1    Report Lean Gap
```

### Agent Roles & Permission Boundaries

| Agent ID | Mode | Core Responsibility | Can Modify `.cogentic/` | `task` | `bash` |
| :--- | :--- | :--- | :---: | :---: | :---: |
| `cogentic` | `primary` | Central orchestrator: initializes state, allocates `K` directions, enforces gates, triages Lean results | Yes | Allowlist (`cogentic-*`, `explore`, `general`) | Inherited (`allow`) |
| `cogentic-summarizer` | `subagent` | Independently condenses `record.md`, `verified-ledger.md`, and verdicts into slot briefings | Yes (briefings) | `deny` | `deny` |
| `cogentic-prover` | `subagent` | Independently drafts natural-language proofs, constructions, bounds, or counterexamples | Yes (own draft) | `deny` | Inherited (`allow`) |
| `cogentic-verifier` | `subagent` | Zero-trust isolated verifier: assumes every step/citation is flawed until rigorously justified | Yes (verdicts) | `deny` | Inherited (`allow`) |
| `cogentic-comparator` | `subagent` | Side-by-side comparative verifier: catches shared blind spots across drafts and ranks passing proofs | Yes (reviews) | `deny` | Inherited (`allow`) |
| `cogentic-auditor` | `subagent` | Three modes: (A) salvages & verifies lemmas; (B) manuscript audit; (C) Lean statement fidelity audit | Yes (ledger) | `deny` | Inherited (`allow`) |
| `cogentic-formalizer` | `subagent` | Post-acceptance Lean 4 formalizer with two-way failure triage (`VERIFIED` / `MATH_FLAW` / `TOOLING_BLOCKED`) | Yes (`formalization/`) | `deny` | Inherited (`allow`) |
| `cogentic-advisor` | `subagent` | Process meta-agent: diagnoses systemic verifier/prover failure patterns and updates `standing-instructions.md` | Yes (instructions) | `deny` | `deny` |

---

## Repository Structure

```text
cogentic-kilo/
├── README.md                              # Project overview, setup, and usage guide
├── architecture.html                      # Interactive framework & architecture specification
├── install.sh                             # Global or project-local Kilo Code installer
├── LICENSE                                # MIT License
├── .gitignore
├── agents/                                # Kilo Code agent definitions (YAML frontmatter + prompts)
│   ├── cogentic.md                        # Primary Orchestrator
│   ├── cogentic-summarizer.md             # Independent Briefing Summarizer
│   ├── cogentic-prover.md                 # Parallel Natural-Language Prover
│   ├── cogentic-verifier.md               # Zero-Trust Individual Verifier
│   ├── cogentic-comparator.md             # Side-by-Side Comparative Verifier
│   ├── cogentic-auditor.md                # Ledger, Manuscript & Fidelity Auditor
│   ├── cogentic-formalizer.md             # Post-Acceptance Lean 4 Formalizer
│   └── cogentic-advisor.md                # Process-Level Adaptation Advisor
└── templates/                             # Starter schemas for .cogentic/ workspace state
    ├── problem.md
    ├── verified-ledger.md
    ├── record.md
    └── standing-instructions.md
```

---

## Quick Start

### 1. Install the Agents into Kilo Code

Install globally into `~/.config/kilo/agents/` (available across all projects):

```bash
./install.sh --global
```

Or install into a specific project's `.kilo/agents/` directory:

```bash
./install.sh --project /path/to/your/workspace
```

Verify registration with the Kilo CLI:

```bash
kilo agent list | grep '^cogentic'
```

Expected output:

```text
cogentic (primary)
cogentic-advisor (subagent)
cogentic-auditor (subagent)
cogentic-comparator (subagent)
cogentic-formalizer (subagent)
cogentic-prover (subagent)
cogentic-summarizer (subagent)
cogentic-verifier (subagent)
```

### 2. Run in CLI or VS Code

- **Kilo CLI / TUI:**
  ```bash
  kilo --agent cogentic
  ```
- **VS Code Extension:** Reload the VS Code window (`Developer: Reload Window`) if it was already open, then select **`cogentic`** from the mode picker.
- **Two entry workflows:**
  1. **Prove from scratch:** Give `cogentic` a theorem/conjecture (and optionally ask for post-acceptance Lean 4 verification).
  2. **Verify & repair your own proof (Round `00`):** Paste a problem alongside your draft proof and ask `cogentic` to verify it. It saves your draft to `rounds/round-00/drafts/user-proof.md`, runs zero-trust verification + second-pass blind-spot review, and—if rejected—salvages any valid lemmas into `verified-ledger.md` and launches Round `01` with Slot 1 repairing your proof, Slot 2 trying an independent approach, and Slot 3 searching for a counterexample.

### 3. Runtime Workspace State (`.cogentic/problems/<slug>/`)

Each distinct problem is isolated under its own slugged directory so you can solve multiple independent problems inside the same workspace without collisions:

```text
<workspace>/
└── .cogentic/
    └── problems/
        └── 01-auction-bound/
            ├── problem.md                 # Canonical problem statement, quantifiers, lean4_post_check flag
            ├── verified-ledger.md         # Confirmed self-contained lemmas & dead-end certificates
            ├── record.md                  # Chronological log of strategies tried & verifier objections
            ├── standing-instructions.md   # Dynamic rules tuned by cogentic-advisor after each round
            ├── final-solution.md          # Polished, manuscript-audited natural-language solution
            ├── formalization/             # Created only when post-acceptance Lean 4 check runs
            │   └── report.md              # VERIFIED / MATH_FLAW / TOOLING_BLOCKED triage report
            └── rounds/
                └── round-01/
                    ├── briefings/         # prover-1.md ... prover-K.md
                    ├── drafts/            # prover-1.md ... prover-K.md
                    ├── verdicts/          # verifier-1.md ... verifier-K.md
                    └── comparative-review.md
```

*(Starter templates for initializing `.cogentic/` manually are provided in [`templates/`](./templates/).)*

---

## Design Notes & Scope

### Why Natural-Language Discovery + Post-Acceptance Lean 4?
- **Preserves creative exploration:** In `arXiv:2609.40324`, provers reason in natural-language mathematical prose so open conjectures are not stalled by Lean tactic debugging or missing Mathlib definitions.
- **Hardened post-acceptance formalization (`cogentic-formalizer` + `cogentic-auditor` Mode C):** Incorporates strict formalization hygiene—search-before-defining (compatible with `Mathlib`, `PaperLib`, `TauCeti`, `cslib`, and `cslib-frontier` + `lake exe cache get`), zero `sorry`/`native_decide`, standard Lean axioms only (`propext`, `Classical.choice`, `Quot.sound`), guarded Mathlib totalizations (`/ 0`, `Nat.sub`, `Real.log`, `sSup`/`sInf`, `∫`), and mandatory non-vacuity witnesses for custom structures/predicates.
- **Two-way Lean failure triage:** When Lean 4 checking is enabled (`lean4_post_check: true`), `cogentic-formalizer` runs **only after** `final-solution.md` clears both adversarial verifiers and manuscript audit:
  - `MATH_FLAW` (Lean exposes an unstated hypothesis, edge case, or false lemma) → revokes acceptance, logs the plain-math flaw to `record.md`, updates `standing-instructions.md`, and re-enters the natural-language loop at Round `N+1`.
  - `TOOLING_BLOCKED` (Mathlib/PaperLib gap, tactic timeout, or environment limit on a sound proof) → preserves `final-solution.md` as **Natural-Language Accepted** and reports the exact formalization bottleneck without forcing provers to re-prove a valid theorem.
  - `VERIFIED` → triggers `cogentic-auditor` **Mode C** to verify `#print axioms` hygiene, totalization guards, non-vacuity witnesses, and 1-to-1 statement fidelity against `problem.md` before final delivery.
- **No runtime paper lookups:** All operational instructions are embedded directly in `agents/*.md` without external citations or URLs that could trigger unnecessary web fetches.

### Architectural Comparison with Standalone Python Harnesses
- **Native Kilo orchestration:** Each subagent runs in an **isolated Kilo Code session** with its own context window and enforced tool permissions (`task` and `bash` boundaries).
- **LLM-driven controller vs. external state machine:** Unlike a standalone Python runner that enforces fixed schedules and filesystem sandboxing outside the model, `cogentic` uses Kilo Code's native primary-agent loop and `task` delegation. Sibling draft isolation during a round is enforced by agent instructions rather than OS-level per-agent read ACLs.

---

## Reference & Citation

This configuration adapts the multi-agent proof-discovery architecture described in:

```bibtex
@article{cai2026cogentic,
  title   = {Cogentic: Multi-Agent Orchestration for Automated Proof Discovery},
  author  = {Cai, Yang and Gupta, Vineet and Jiang, Yanchen and Liaw, Christopher and Mehta, Aranyak and Velegkas, Grigoris and Wang, Di},
  journal = {arXiv preprint arXiv:2609.40324},
  year    = {2026},
  url     = {https://arxiv.org/abs/2609.40324}
}
```

## License

MIT License — see [`LICENSE`](./LICENSE).
