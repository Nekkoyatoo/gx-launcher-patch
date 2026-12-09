# GX Launcher Patch

An unofficial Windows customization patch for the Modrinth App, maintained by Nekkoyatoo.

## Features

- Custom CSS, accent colors, theme presets, and wallpaper color matching.
- Image, GIF, and video wallpapers with full-window display.
- Glass surfaces, adjustable opacity, and custom library layouts.
- Wave effects and floating music notes with hover glows.
- Independent effect switches and particle count controls.
- Website shortcuts and pinned desktop applications.
- Saved previous mod versions with restore controls.
- Local source updates that reapply the patch to stable upstream releases.

## Install

Download this repository as a ZIP, extract it, and run Apply-GX.cmd.
After building, open GX Modrinth from the desktop or Start menu.

Requires Git, Node.js 24.15+, pnpm 12.11.2, Rust 1.95.0 with the MSVC
toolchain, Visual Studio C++ Build Tools and Windows SDK, a JDK for Gradle,
and WebView2. The first build downloads dependencies and requires time and disk
space. Both launchers use the same local profiles.

## Updates and verification

The shortcut starts the current build and checks for stable upstream releases at
most once a day. New builds take effect on the next launch. Patch conflicts or
build failures retain the current executable. Future releases may require patch
maintenance.

Apply-GX.cmd -CheckOnly checks the upstream version.
Apply-GX.cmd -ApplyOnly fetches and checks the patch without building.
Logs and build selection live under %LOCALAPPDATA%/GXLauncher.

Tested against Modrinth v0.24.0. The Windows build, database migration history,
sidebar actions, and updater current-version and failure handling were checked
locally. Compatibility with future upstream releases depends on successful patch
application and building.

## License and credits

GPL-3.0-only. See LICENSE and NOTICE.md.
Based on [modrinth/code](https://github.com/modrinth/code/tree/v0.24.0).
Upstream contributors retain ownership of their work.

Independently maintained with no official affiliation with Modrinth or Rinth,
Inc. Modrinth branding has separate restrictions. Review upstream COPYING.md
before distributing a built application.

AI coding tools assisted with implementation, debugging, and documentation.

## Issues

Include your upstream version, Windows version, and relevant update.log excerpt.
Remove credentials, account information, and personal paths from shared logs.
