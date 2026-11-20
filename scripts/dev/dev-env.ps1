# Points every ACRO_TD_* variable at THIS checkout, in the current PowerShell
# process only. td-test.ps1 and claude-test.ps1 call it before starting
# TouchDesigner or Claude Code, so what they start loads this checkout's modules
# and MCP server instead of the main checkout's.
#
# Never set at user level: the main TouchDesigner and other sessions keep using
# whatever setup.ps1 configured. Run the calling scripts normally (not dot-sourced)
# so these values die with that process.

$Root = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path

$env:ACRO_TD_CORE = $Root
$modules = @{
    ACRO_TD_COMPONENT_CREATOR = 'acro-td-component-creator'
    ACRO_TD_HOTKEY_MANAGER    = 'acro-td-hotkey-manager'
    ACRO_TD_MACROS            = 'acro-td-macros'
    ACRO_TD_MCP               = 'acro-td-mcp'
    ACRO_TD_THEME_MANAGER     = 'acro-td-theme-manager'
    ACRO_TD_VERSION_MANAGER   = 'acro-td-version-manager'
    ACRO_TD_WIDGETS           = 'acro-td-widgets'
}
foreach ($name in $modules.Keys) {
    Set-Item -Path "Env:$name" -Value (Join-Path $Root "modules\$($modules[$name])")
}

# The live tests refuse to run against a TouchDesigner without this marker,
# so they can never touch the main scene.
$env:ACRO_TD_TEST_INSTANCE = '1'
