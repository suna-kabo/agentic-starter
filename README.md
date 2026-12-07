# Agentic Starter

> **A stack-agnostic starter template for AI-assisted software engineering.**  
> Stops coding agents from rushing in blind, enforces a **3-Round Deep Kickoff Interview**, keeps every project visually distinct via **Refero MCP + custom `DESIGN.md`**, and ships mechanical verification guardrails out of the box.

---

## Why This Template Exists

Most AI starter kits fail in two predictable ways:
1. **Agents ignore setup instructions** and start generating boilerplate before understanding user decisions, failure modes, or visual direction.
2. **Every project ends up looking like the same blue-and-white SaaS dashboard**, or gets built with surface-level specs that cause 3–4 rewrites later.

**Agentic Starter fixes both mechanically:**
- All core skills are **committed directly inside `.agents/skills/`** (auto-discovered by Antigravity, Claude Code, Codex, Cursor, OpenCode).
- `SPEC.md` and `DESIGN.md` ship with a `<!-- UNINITIALIZED -->` hard-stop lock that **blocks coding** and fails `verify.ps1` / `verify.sh` until a **3-Round Deep Kickoff (`kickoff-grill`) + Refero visual direction pick** is completed and signed off.
- Visual style (**Art Direction**) and interaction polish (**UI Engineering**) are decoupled so every repo looks completely custom while remaining snappy and responsive.

---

## Kickoff & Delivery Flow

```mermaid
flowchart LR
  Clone["1. Use Template & Clone"] --> Gate{"SPEC.md / DESIGN.md<br/>UNINITIALIZED?"}
  Gate -- Yes --> R1["Round 1: Product Reality,<br/>Data Limits & Invariants"]
  R1 --> Ref["Query Refero MCP<br/>(150K+ Real App Screens)"]
  Ref --> R2["Round 2: Visual Direction,<br/>Nav, Card Metrics & Copy Rules"]
  R2 --> R3["Round 3: Stack, Vertical Slices<br/>& Verification Commands"]
  R3 --> Unlock["Unlock SPEC.md + DESIGN.md<br/>+ FEATURE_MAP.md"]
  Unlock --> Slice["Vertical Slice Build<br/>(TDD + Ponytail Restraint)"]
  Slice --> Verify[".\verify.ps1 + Code Review<br/>+ Real Browser Check"]
  Verify -->|Next Slice| Slice
```

---

## Quick Start

1. Click **Use this template** on GitHub to create your new repository and clone it locally.
2. Check skills and Refero MCP wiring:
   ```powershell
   .\setup.ps1     # Windows PowerShell
   ./setup.sh      # macOS / Linux
   ```
3. Open the repository in your AI coding agent and describe your idea.  
   Because `SPEC.md` and `DESIGN.md` are marked `<!-- UNINITIALIZED -->`, the agent will automatically trigger **`kickoff-grill`** (3 rounds of deep questions + Refero visual options) before writing code.
4. Once `SPEC.md`, `DESIGN.md`, and `FEATURE_MAP.md` are locked and `verify.ps1` / `verify.sh` are wired to your chosen Layer 3 stack, run:
   ```powershell
   .\verify.ps1    # Must pass after every slice
   ```

---

## Bundled `.agents/skills/` (Zero Manual Install Needed)

| Skill | Layer | Purpose |
| :--- | :--- | :--- |
| **`kickoff-grill`** | Workflow | Enforces a 3-round deep discovery + Refero UI direction lock before coding |
| **`tdd`** | Workflow | Test-first red-green-refactor cycle (`mattpocock/skills`) |
| **`implement-spec`** | Workflow | Vertical slice execution against `SPEC.md` (`mattpocock/skills`) |
| **`code-review`** | Workflow | Dual-axis Standards + Spec review in fresh context (`mattpocock/skills`) |
| **`ponytail`** | Workflow | Keeps complexity low — resists over-engineering (`DietrichGebert/ponytail`) |
| **`refero-design`** | UI Art Direction | Searches 150K+ real app screens & flows via `.mcp.json` (`referodesign/refero_skill`) |
| **`visual-taste-check`** | UI Gate | Anti-slop visual checks & mandatory Chromium/Playwright browser audit (inspired by `Leonxlnx/taste-skill`) |
| **`emil-design-eng`** | UI Craft | Style-agnostic micro-interactions, springs, press states, toasts (`emilkowalski/skills`) |

### Keeping Every Project Visually Distinct
- **Art Direction lives per project in `DESIGN.md`** (chosen during Kickoff Round 2 via `refero-design` or swapped from [`VoltAgent/awesome-design-md`](https://github.com/VoltAgent/awesome-design-md)).
- **`emil-design-eng`** handles tactile motion and feedback regardless of whether your project uses Editorial Serif, Apple Light Ceramic Bento, Neo-Swiss Monochrome, or Dark Telemetry.
- *Optional marketing-site full asset bundle:* If building a photography-heavy marketing landing site, you can optionally install the full [`Leonxlnx/taste-skill`](https://github.com/Leonxlnx/taste-skill) locally via its installer without bloating this clean template repo.

---

## License & Open-Source Attribution

- Template scaffolding, `AGENTS.md`, `kickoff-grill`, `visual-taste-check`, and verification scripts are released under the **MIT License** ([`LICENSE`](./LICENSE)).
- Upstream bundled skills keep their original MIT copyright notices inside [`THIRD_PARTY_NOTICES.md`](./THIRD_PARTY_NOTICES.md) (`mattpocock/skills`, `emilkowalski/skills`, `referodesign/refero_skill`, `DietrichGebert/ponytail`, and `Leonxlnx/taste-skill`).
