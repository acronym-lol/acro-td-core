# Opens this checkout's AcroCore.toe in a separate TouchDesigner whose modules
# (AcroMCP included) all load from this checkout. Use it for the MCP live tests,
# benchmark and trials. Your main TouchDesigner is untouched.
#
#   powershell -File scripts\dev\td-test.ps1
#   powershell -File scripts\dev\td-test.ps1 -TouchDesigner "C:\Program Files\Derivative\TouchDesigner.2025.33070\bin\TouchDesigner.exe"
#
# Official builds only: never point this at an alpha or experimental build.
#
# Don't save the project in that TouchDesigner: AcroCore.toe is committed, and the
# live runner fails if it changed.

param(
    [string]$TouchDesigner = 'C:\Program Files\Derivative\TouchDesigner\bin\TouchDesigner.exe',
    [string]$Project = ''
)

. (Join-Path $PSScriptRoot 'dev-env.ps1')

if (-not $Project) { $Project = Join-Path $Root 'AcroCore.toe' }
if (-not (Test-Path $TouchDesigner)) { throw "TouchDesigner not found: $TouchDesigner" }
if (-not (Test-Path $Project)) { throw "Project not found: $Project" }

Write-Host "Starting TouchDesigner with ACRO_TD_* -> $Root"
Write-Host "  $Project"
Start-Process -FilePath $TouchDesigner -ArgumentList "`"$Project`"" -WorkingDirectory $Root
