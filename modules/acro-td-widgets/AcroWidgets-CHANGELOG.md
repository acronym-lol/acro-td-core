# Changelog

All notable changes to this project will be documented in this file.

## [1.2.25] - 2026-12-02
- Added the `parExecutes` DAT that passes the component's buttons to the extension, as the other components have. Force Version Bump, Reload Tox, Edit Callback DAT and Reload Widgets did nothing without it
- Reload Widgets runs `UpdateWidgets()`. It had no handler
- Removed the leftover `McWidgetsStored` storage key from `/AcroWidgets` itself. Nothing read it; the real storage is `AcroWidgetsStored` on `/AcroWidgets/data`

## [1.2.24] - 2026-12-02
- `EnsureValidSelections()` clears `SelectedComponent` when its component no longer exists, so the `Selected` parameters stop warning about a missing operator
- PopWin's window points at its own `widgetContainer` by default instead of a leftover `/Macrocosm/ui/snippets` path. `Open()` still sets it on every open
- Cleared the unused inner `Callbackdat` on both top menus in `widgetContainerSettings`. It still named `topMenuCallbacks` from before the split into `topMenuCallbacks1` and `2`

## [1.2.23] - 2026-10-27
- Fixed widget and component updates

## [1.2.22] - 2026-10-27
- Fixed widget drag copy hotkey

## [1.2.21] - 2026-08-28
- Removed the dead `McWidgetsStored` storage key, which still pointed at `/AcroMacrocosm`

## [1.2.20] - 2026-06-09
- Updated changelog and version paths 

## [1.2.18] - 2026-04-30
- incremental reload widgets

## [1.2.17] - 2026-04-30
- Manual Reload Widgets

## [1.2.16] - 2026-04-28
- Remove all var('SOFTWARE') references

## [1.2.15] - 2026-04-17
- Refactor UIMatrix and clean up widgetContainer styling

## [1.2.14] - 2026-04-13
- Fix component getter

## [1.2.10] - 2026-03-26
- Expose color parameters on themes page

## [1.2.7] - 2026-03-24
- Removed unused ui widgets

## [1.2.6] - 2026-03-19
- Remove Popwin in MCW. Default to op.TDResources.PopMenu

## [1.2.5] - 2026-03-18
- Refactor WidgetContainer extension

## [1.2.4] - 2026-03-18
- Fix Submenu Widget

## [1.2.3] - 2026-03-13
- Use default TD provided PopMenu for widget container context menu
