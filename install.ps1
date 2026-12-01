# Departman ajanlarını Windows'ta ~/.claude altına kurar (tekrar çalıştırmak güvenli).
$ErrorActionPreference = "Stop"
$src = $PSScriptRoot
$claude = Join-Path $HOME ".claude"
$agents = Join-Path $claude "agents"
New-Item -ItemType Directory -Force -Path $agents | Out-Null
Copy-Item (Join-Path $src "agents\*.md") $agents -Force
$md = Join-Path $claude "CLAUDE.md"
$existing = if (Test-Path $md) { Get-Content $md -Raw -Encoding UTF8 } else { "" }
if ($existing -notmatch "(?m)^# Departman ajanları") {
  $block = Get-Content (Join-Path $src "claude-md\departmanlar.md") -Raw -Encoding UTF8
  $utf8 = New-Object System.Text.UTF8Encoding($false)
  [System.IO.File]::AppendAllText($md, "`n" + $block, $utf8)
}
Write-Host "Departman ajanlari kuruldu:" (Get-ChildItem (Join-Path $src "agents") -Name)
