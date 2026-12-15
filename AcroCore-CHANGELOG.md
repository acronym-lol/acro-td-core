# Changelog

All notable changes to this project will be documented in this file.

## [1.11.4] - 2026-12-15
- The td-explore skill is now explore-scene, because Derivative's TDMCP uses td- for its own skills. In an existing project, replace the .claude/skills/td-explore folder by hand
- New projects' CLAUDE.md names tools AcroMCP 2.0.0 has. It had listed td_get_par and td_find_empty, which are gone: use td_op and td_layout. Projects created earlier need the same edit by hand
- New projects' CLAUDE.md says which MCP server to use when TDMCP is also connected
- Git ignores the td-scene-snapshot.md that explore-scene writes, here and in new projects

## [1.11.3] - 2026-12-02
- The dashboard's size expressions in table1 used the UI pane's old name, tddpui. They use acrocoreui now and read 0 while the pane is closed
- ToggleUI sizes /dashboard to the pane when it opens the UI. Opening it had failed, looking for a ui component that no longer exists
- Cleared the leftover warnings in AcroWidgets: a selection of a deleted component, PopWin's Macrocosm window path and the top menus' old callbacks name (AcroWidgets 1.2.24)
- AcroWidgets' parameter buttons work, Force Version Bump among them, and a leftover storage key is gone (AcroWidgets 1.2.25)
- The default theme loads in projects outside this repo (AcroThemeManager 1.2.1)
- The component creator's MQTT, Web Client, Web Server and WebSocket options make components that compile and reach their extension methods (AcroComponentCreator 1.0.20)
- Updated Jinja2 to 3.1.6, pip to 26.3, setuptools to 84.2.1 and the MCP server's cross-spawn to 7.1.2 for security fixes. An existing project's venv doesn't pick up the new versions by itself: run `acro-core\Scripts\python.exe -m pip install -r requirements.txt` from the project folder

## [1.11.2] - 2026-11-18
- On macOS, setup.sh installs a login agent, so apps opened from Finder or the Dock keep the setup variables after a restart. It's executable now and refuses to run with sudo

## [1.11.1] - 2026-11-04
- New projects' .gitignore ignores .env files and alpacka.local.yml again. The template had been replacing ALPACKA's baseline file without them. Projects created earlier need the lines added by hand

## [1.11.0] - 2026-11-03
- AcroMCP only answers local requests that carry the per-session token from the instance registry. The MCP server sends it automatically (AcroMCP 1.1.0)
- The Macros REST API requires an API key from the variable named in Apikeyenv, and adds Allowremote and Alloworigins (AcroMacros 2.5.0)
- Version checking reads its token from the environment variable named in Tokenenv. The saved Token parameter is removed (AcroVersionManager 1.2.0)
- The MCP server ships prebuilt, and .mcp.json points at ${ACRO_TD_MCP}/dist/index.js. Re-run setup.ps1 / setup.sh after updating
- Several TouchDesigner instances can run at once without taking each other's port (AcroMCP 1.2.0)
- Setup no longer writes TouchDesigner's pref.txt. Python packages come from the project venv
- Updated the MCP server's dependencies (npm audit is clean) and shipped their licenses in dist/THIRD_PARTY_LICENSES.txt (AcroMCP 1.2.1)
- New projects' .gitignore also ignores numbered saves

## [1.10.15] - 2026-10-27
- Added macro API

## [1.10.14] - 2026-10-27
- Fixed Widget and Components updating

## [1.10.13] - 2026-10-27
- Fixed widgets modifier keys

## [1.10.12] - 2026-06-09
- Fixed changelog and version naming scheme
