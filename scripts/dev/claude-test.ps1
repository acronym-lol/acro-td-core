# Starts Claude Code in this checkout with ACRO_TD_* pointing here, so
# .mcp.json runs this checkout's MCP server (modules/acro-td-mcp/dist) and it
# picks the TouchDesigner that td-test.ps1 opened. Extra arguments go to claude.
#
#   powershell -File scripts\dev\claude-test.ps1
#
# Rebuild first (npm run build) if src/ changed: Claude runs the committed bundle.

. (Join-Path $PSScriptRoot 'dev-env.ps1')

Set-Location $Root
& claude @args
