# Installs or updates the agent team under ~/.claude on Windows (safe to re-run).
$ErrorActionPreference = "Stop"
$src = $PSScriptRoot
$claude = Join-Path $HOME ".claude"
$agents = Join-Path $claude "agents"
New-Item -ItemType Directory -Force -Path $agents | Out-Null
# Remove agents from the previous version (only these names)
foreach ($old in "ui","backend","database","tester","security") {
  $f = Join-Path $agents "$old.md"; if (Test-Path $f) { Remove-Item $f }
}
Copy-Item (Join-Path $src "agents\*.md") $agents -Force
# Replace the team section in CLAUDE.md with the current one
$md = Join-Path $claude "CLAUDE.md"
$utf8 = New-Object System.Text.UTF8Encoding($false)
$t = if (Test-Path $md) { [System.IO.File]::ReadAllText($md, $utf8) } else { "" }
$t = $t -replace "`r`n", "`n"
$t = [regex]::Replace($t, "(?ms)\n*^# (Departman ajanlar\u0131|Ajan ekibi)\n.*?(?=^# |\z)", "`n")
$block = [System.IO.File]::ReadAllText((Join-Path $src "claude-md\ekip.md"), $utf8).Trim()
$t = if ($t.Trim()) { $t.TrimEnd() + "`n`n" + $block + "`n" } else { $block + "`n" }
[System.IO.File]::WriteAllText($md, $t, $utf8)
Write-Host "Ajan ekibi kuruldu:" ((Get-ChildItem (Join-Path $src "agents") -Name) -replace '\.md$','')
