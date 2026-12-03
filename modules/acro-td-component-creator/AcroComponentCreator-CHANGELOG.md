# Changelog

All notable changes to this project will be documented in this file.

## [1.0.20] - 2026-12-03
- The MQTT, Web Client, Web Server and WebSocket callback templates mixed tabs and spaces, so the DATs they made didn't compile. They use spaces now
- The Web Client, Web Server and WebSocket callbacks called extension methods that don't exist (`onConnect`, `onServerStart` and so on). They call the ones the component template defines now: `onConnectWebclient`, `onServerStartWebServer`, `onConnectWebsocket` and the rest
- The component template's WebSocket methods take `self`

## [1.0.19] - 2026-06-09
- 

## [1.0.17] - 2026-04-30
- Fixed always dirty on load

## [1.0.16] - 2026-04-28
- - Remove all var('SOFTWARE') references

## [1.0.15] - 2026-04-28
- Fixed Path Reference

## [1.0.2] - 2026-03-24
- Fixed mixin dat inclusion

## [1.0.1] - 2026-03-24
- Separate mixin options as toggles
- Added method and pulse to rebuild create dialog parameters

## [1.0.0] - 2026-03-19
- Initial release
- Dialog-based component scaffolding
- Support for extensions, callbacks, and network protocols
- Jinja2-based code generation templates
- Mixin support (TDToxExt, TDVersionExt)
