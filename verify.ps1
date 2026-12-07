$ErrorActionPreference = "Stop"

Write-Host "`n=== 0/4 Pre-Flight Kickoff Gate ===" -ForegroundColor Cyan
foreach ($doc in @("SPEC.md", "DESIGN.md")) {
    if (-not (Test-Path $doc)) {
        Write-Error "Missing required specification file: $doc"
        exit 1
    }
    $content = Get-Content $doc -Raw
    if ($content -match "<!--\s*UNINITIALIZED\s*-->") {
        Write-Host "BLOCKED: $doc is still UNINITIALIZED." -ForegroundColor Red
        Write-Host "Run .agents/skills/kickoff-grill/SKILL.md (3-Round Deep Interview + Refero UI check) before coding!" -ForegroundColor Yellow
        exit 1
    }
}
Write-Host "Pre-Flight Gate unlocked." -ForegroundColor Green

Write-Host "`n=== 1/4 Skills & MCP Wiring Check ===" -ForegroundColor Cyan
$requiredSkills = @("kickoff-grill", "refero-design", "visual-taste-check", "emil-design-eng", "tdd", "implement-spec", "code-review", "ponytail")
foreach ($sk in $requiredSkills) {
    if (-not (Test-Path ".agents\skills\$sk\SKILL.md")) {
        Write-Error "Missing bundled skill: .agents/skills/$sk/SKILL.md"
        exit 1
    }
}
Write-Host "All $($requiredSkills.Count) bundled skills verified." -ForegroundColor Green

Write-Host "`n=== 2/4 Stack Lint & Unit/Integration Tests ===" -ForegroundColor Cyan
# Replace this block during Kickoff Round 3 with your project's lint/test commands
Write-Host "No stack-specific test runner wired yet (update verify.ps1 in Kickoff Round 3)." -ForegroundColor DarkGray

Write-Host "`n=== 3/4 Typecheck & Production Build ===" -ForegroundColor Cyan
# Replace this block during Kickoff Round 3 with your project's build/typecheck commands
Write-Host "No stack-specific build command wired yet (update verify.ps1 in Kickoff Round 3)." -ForegroundColor DarkGray

Write-Host "`n=== 4/4 Empirical / Browser Verification Reminder ===" -ForegroundColor Cyan
Write-Host "Remember: run live service + browser check (.agents/skills/visual-taste-check) against FEATURE_MAP.md!" -ForegroundColor DarkGray

Write-Host "`nALL STARTER GATES PASSED!" -ForegroundColor Green
