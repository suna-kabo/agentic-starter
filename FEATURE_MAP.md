# FEATURE_MAP.md

Living verification map for empirical checks ("Prove It Works").
Update this table as each vertical slice is unlocked and verified.

## Global Verification Commands
- Windows: `.\verify.ps1`
- macOS / Linux: `./verify.sh`
- Setup check: `.\setup.ps1` (or `./setup.sh`)

## Slice & Release Verification Gates

| Slice | Scope & Acceptance Criteria | Status | Empirical Verification Gate |
| :--- | :--- | :--- | :--- |
| **Gate 0** | Complete 3-Round `kickoff-grill` + `refero-design` UI direction lock (`SPEC.md`, `DESIGN.md` unlocked) | Pending | `<!-- UNINITIALIZED -->` removed; `.\verify.ps1` passes Gate 0 |
| **Slice 1** | Core end-to-end loop (TBD in Kickoff Round 3) | Pending | Automated tests + live runtime/browser check |
