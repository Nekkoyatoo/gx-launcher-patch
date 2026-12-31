<div align="center">

# Nekkorinth Patch

<img src="assets/cat-mascot.png" width="96" alt="Nekkorinth cat mascot" />

**An unofficial source patch and build tool for Modrinth App v0.24.2.**

Offline and session accounts | Live wallpapers | Custom themes | Music effects

![Windows x64](https://img.shields.io/badge/platform-Windows_x64-0078D4)
![Zorin OS](https://img.shields.io/badge/platform-Zorin_OS_18.2_x86__64-7F4DD2)
![Tested base](https://img.shields.io/badge/tested_base-Modrinth_v0.24.2-8B5CF6)
![License](https://img.shields.io/badge/license-GPL--3.0--only-blue)

[Download source](https://github.com/Nekkoyatoo/gx-launcher-patch/archive/refs/heads/main.zip) | [Report an issue](https://github.com/Nekkoyatoo/gx-launcher-patch/issues) | [Contribute](CONTRIBUTING.md)

Independently maintained by **Nekkoyatoo**. Not affiliated with or endorsed by Modrinth or Rinth, Inc.

</div>

## What this downloads

This repository contains a source patch and build scripts. It does not include Minecraft game files. On Windows, run **Install-Nekkorinth.cmd**. On Zorin OS, use the Linux build artifact from [Actions](https://github.com/Nekkoyatoo/gx-launcher-patch/actions/workflows/build-zorin.yml) or build it from source with **Build-Nekkorinth-Zorin.sh**. Both scripts fetch the Modrinth App source, apply the patch, and build Nekkorinth. Installing the official Modrinth App first is not required, and this patch does not modify an existing app executable.

Offline profiles are intended for singleplayer and servers configured to accept offline accounts. They do not provide Minecraft ownership or access to servers that require Microsoft authentication.

## Features

### Themes and appearance

- Start with a custom Nekkorinth splash screen and animated loading bar. Directory moves show measured progress.
- Choose a theme preset or customize your launcher with CSS.
- Set your own accent color or match the accent to your wallpaper.
- Use glass-style cards and adjust surface and instance icon opacity.
- Import, export, and save stylesheets.
- Keep Play buttons and other accent-driven controls consistent with your theme.

### Festival effects

- Choose Christmas, Halloween, Easter, Diwali, St. Patrick's Day, or Thanksgiving in **Settings > Appearance > Festival effects**. Festival effects work with any launcher theme or wallpaper and do not change your saved theme colors.
- Each festival has its own edge decorations and particles across launcher pages. Christmas includes falling snow, a snowman, Santa, and a chimney; Halloween, Easter, Diwali, St. Patrick's Day, and Thanksgiving have distinct ornaments and particle shapes.
- Preview each festival in Settings. Toggle the whole scene, ornaments, particles, and motion independently. Adjust visibility and set the particle count from 0 to 100. Effects stay subtle over text and do not intercept clicks.

### Live wallpapers

- Import images, animated images, or video wallpapers.
- Set separate Home and right sidebar backgrounds.
- Choose cover, contain, fill, or full-bleed display.
- Adjust wallpaper blur and opacity.
- Control video playback and sound. Full-bleed controls sit in the title bar.
- Reuse imported wallpapers through the wallpaper gallery.
- Add a custom Home logo or banner.
- Toggle extra wallpaper zoom and beat motion independently.
- Inspect source resolution and dropped frames in Appearance settings.
- Explore three curated landscape video links under **Videos to try**.

### Music effects

- Show an animated wave along the bottom edge of the launcher.
- Let music notes rise, fade, and glisten when hovered.
- Choose classic notes, mixed notes, music symbols, or sparkles.
- Click a note to pop it into a short burst of sparks.
- Enable the wave and particles independently.
- Adjust the particle count from **1 to 60**.
- Set the note size and the number of sparks per click.
- Customize effect colors, glow, opacity, and outlines.
- Run decorative effects at 30 FPS to reduce rendering overhead.

### Library and navigation

- Choose compact, single-column, or showcase library layouts.
- Preview opacity and layout changes through Quick appearance.
- Hide navigation icons you do not use.
- Add and organize website shortcuts with custom icons and labels.
- Pin desktop applications for quick access.
- Restore a saved previous mod version when a rollback is available.
- Add and remove saved servers through **Manage servers** beside Jump in.
- Pin servers for quick access, including servers you have just added.

### Minecraft accounts

- Add and switch between Microsoft accounts, session-token accounts, and local offline profiles in the account picker.
- Add a session-token account with a Minecraft access token you already have. Session tokens can expire and must be replaced manually; Microsoft sign-in refreshes automatically. The Session option does not import browser cookies.
- Use offline profiles for singleplayer and servers that allow offline accounts.
- See clear guidance when Minecraft temporarily rate limits sign-in attempts.

### Local source updates

- Launch directly from the desktop or Start menu shortcut without a console window. Upstream release checks run hidden in the background.
- Check stable upstream releases when opening the launcher, at most once per day.
- Apply the customization patch and build the new version locally.
- Select a successful build for the next launch.
- Keep the current executable selected when patching or building fails.

The background source updater and desktop shortcut installer currently apply to Windows. Zorin packages are updated by installing a newer Linux build.

## Getting started

The Windows installer builds the launcher locally. The Zorin build runs on Ubuntu 24.04, the base of Zorin OS 18.2, and produces an x86_64 `.deb` and AppImage.

### Requirements

| Component | Requirement |
| --- | --- |
| Operating system | Windows x64 for the installer; Zorin OS 18.2 x86_64 for Linux packages |
| Git | Git for Windows |
| Node.js | 24.15 or newer |
| Package manager | pnpm 12.11.2 |
| Rust | 1.95.0 with the MSVC toolchain |
| Native build tools | Visual Studio C++ Build Tools and Windows SDK |
| Java | A JDK, with Java 17 available for Gradle |
| Webview | Microsoft Edge WebView2 |
| Resources | Internet access and enough space for source, dependencies, and native build output |

### Installation

1. Download the repository using **Code > Download ZIP** or the download link above.
2. Extract the entire archive to a folder.
3. Run **Install-Nekkorinth.cmd** and allow the build to finish.
4. Close any running Modrinth launcher before switching builds.
5. Open **Nekkorinth** from the desktop or Start menu.

The Windows custom launcher uses the same local Modrinth profiles. Keep a backup of your launcher data before switching between versions. The Linux build uses its own app ID, `io.github.nekkoyatoo.nekkorinth`, so its launcher data is stored separately from the official app.

Open **Settings > Appearance** to explore the theme, wallpaper, and visual effect controls.

### Zorin OS installation

The existing Actions artifact predates the instance-settings navigation fix. To include the fix, build from the current source using the instructions below.

1. Open the latest successful [Zorin build run](https://github.com/Nekkoyatoo/gx-launcher-patch/actions/workflows/build-zorin.yml) and download the **Nekkorinth-Zorin-x86_64** artifact.
2. Extract the ZIP and install the `.deb` with Zorin's software installer. Alternatively, make the AppImage executable and run it.
3. Open Nekkorinth from the application menu. Your existing official Modrinth installation is separate.

To build locally, install Git, Node.js 24.15, pnpm 12.11.2, Rust 1.95, Java 17, `libseccomp-dev`, and the [Tauri Linux prerequisites](https://v2.tauri.app/start/prerequisites/). Run `bash Build-Nekkorinth-Zorin.sh` from this repository. The packages are written to `dist/zorin`.

## Updating

Open Nekkorinth through its shortcut to launch the current build directly and check for a stable upstream release in the background. A successful new build becomes active the next time you open the launcher.

The patch is verified against **Modrinth v0.24.2**. Future upstream changes may require maintenance before the patch can apply or build successfully. To update the custom patch itself, download a newer copy of this repository and run Install-Nekkorinth.cmd again on Windows, or install the latest Linux package on Zorin.

The patch includes the `20261202120000` and `20261216120000` database migrations used by newer Modrinth App builds. This lets Nekkorinth open an existing shared Windows profile database after those migrations have run. If a later official build adds more migrations, update the patch before opening that database with Nekkorinth.

| Command | Purpose |
| --- | --- |
| `Install-Nekkorinth.cmd` | Fetch, patch, build, and install shortcuts |
| `Apply-GX.cmd -CheckOnly` | Print the latest stable upstream version |
| `Apply-GX.cmd -ApplyOnly` | Fetch and check patched source without building |

Update files stay in the existing `%LOCALAPPDATA%\GXLauncher` compatibility folder so previous builds remain available.

| File | Purpose |
| --- | --- |
| `update.log` | Build output and update errors |
| `current-build.json` | Selected executable, upstream version, and patch hash |
| `current-build.json.previous` | Previous build selection after replacement |

## Troubleshooting

**The patch cannot apply to a newer release**  
Keep using your current build and report the upstream version with the relevant log excerpt. Upstream source changes may require an updated patch.

**A dependency or build tool is missing**  
Check the requirements above. Build errors are recorded in update.log. A Developer Command Prompt can help when the MSVC linker is unavailable on your PATH.

**The launcher reports a missing database migration**  
Install the latest patch and rebuild Nekkorinth. If the migration number is newer than the two listed above, include it in your issue report. Keep a backup of your launcher data before switching builds.

**A wallpaper video does not play**  
Playback depends on WebView2 on Windows and WebKitGTK/GStreamer on Linux. Try another supported video file and include its format when reporting the issue.

## Verification

The initial v0.24.2 port applied cleanly to upstream source, passed the frontend type check, and produced Linux packages on Ubuntu 24.04 in GitHub Actions. The later instance-settings navigation fix was incorporated by source review from a Zorin user's patch. The migration update was checked against an existing Windows profile database, and the local Windows source build completed; the launcher was not started for this update. The earlier v0.24.1 port passed a Windows source build, an offline profile persistence test, and an authentication rate-limit classification test.

## Contributing

Bug reports and focused pull requests are welcome. Include your OS version, upstream version, reproduction steps, and a relevant log excerpt. Remove credentials and account information from logs before posting.

[Read the contribution guide](CONTRIBUTING.md) | [Open an issue](https://github.com/Nekkoyatoo/gx-launcher-patch/issues)

## License and credits

Distributed under **GPL-3.0-only**. Original modifications and accompanying scripts are maintained by Nekkoyatoo. Upstream contributors retain their copyrights.

Based on the Modrinth App and its shared libraries. AI coding tools assisted with implementation, debugging, and documentation.

Thanks to **FrostShodoww** (Discord) for providing the Zorin OS instance-settings navigation fix with AI assistance.

Nekkorinth uses a transparent cat mascot supplied by the maintainer, its own wordmark,
loading screen, app title, and API identification. The cat cutout was refined with AI image editing.

Modrinth branding carries separate restrictions. Review upstream copying guidelines before distributing a built application. Describing this project as a patch or tool does not change those requirements.

[License](LICENSE) | [Attribution and notices](NOTICE.md) | [Upstream source](https://github.com/modrinth/code/tree/v0.24.2) | [Upstream copying guidelines](https://github.com/modrinth/code/blob/v0.24.2/COPYING.md)
