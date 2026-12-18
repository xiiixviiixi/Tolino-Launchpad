<p align="center">
  <img src="docs/assets/logo-color.png" alt="Tolino Launchpad logo" width="160">
</p>

<h1 align="center">Tolino Launchpad</h1>

<p align="center">A custom home launcher for the Tolino Page 2 e-reader.</p>

Tolino Launchpad is a modified build of the stock Tolino app (`de.telekom.epub`). It is rebuilt with apktool and Smali patches, and it installs side by side with the stock app. It keeps the stock library, reader, and book formats while replacing the home screen and adding integrated tools.

| Property | Value |
| :--- | :--- |
| Package | `com.tsswco.tolinolauncher` |
| Version | 16.2.2 (versionCode 36) |
| Platform | Android 4.4.2 (API 19), 32-bit `armeabi-v7a` |
| Display | 758 × 1024, 212 dpi |

## Screenshots

<table>
  <tr>
    <td align="center"><a href="docs/assets/screenshots/home.png"><img src="docs/assets/screenshots/home.png" width="220" alt="Home screen"></a><br><sub><b>Home</b> — bento bookshelf</sub></td>
    <td align="center"><a href="docs/assets/screenshots/reader.png"><img src="docs/assets/screenshots/reader.png" width="220" alt="Reader screen"></a><br><sub><b>Reader</b> — reading view with custom controls</sub></td>
    <td align="center"><a href="docs/assets/screenshots/apps.png"><img src="docs/assets/screenshots/apps.png" width="220" alt="Apps screen"></a><br><sub><b>Apps</b> — installed apps</sub></td>
  </tr>
  <tr>
    <td align="center"><a href="docs/assets/screenshots/notes.png"><img src="docs/assets/screenshots/notes.png" width="220" alt="Notes screen"></a><br><sub><b>Notes</b> — notes and checklists</sub></td>
    <td align="center"><a href="docs/assets/screenshots/menu.png"><img src="docs/assets/screenshots/menu.png" width="220" alt="Menu screen"></a><br><sub><b>Menu</b> — device and system controls</sub></td>
    <td align="center"><a href="docs/assets/screenshots/files.png"><img src="docs/assets/screenshots/files.png" width="220" alt="Files screen"></a><br><sub><b>Files</b> — file manager</sub></td>
  </tr>
</table>

## Current highlights

- The app label is **Tolino Launchpad** in all locales.
- Book covers show a **reading-progress percentage badge**.
- Sleep screen support is fixed for **Last book read** and **Own image**. High-resolution sleep covers load up to 768 × 1024.
- The **Local/Cloud mode button** stays hidden until setup is complete and the user is logged in. It shows only on Home and library pages while Wi-Fi is on.
- Legacy stock layouts and dormant launcher code were removed. Stock view IDs that stock code still binds are kept hidden to prevent crashes.

## Features

- **Home screen:** 3-page bento grid of up to 12 book covers with a fixed 2:3 aspect ratio and page dots.
- **Bottom navigation:** five tabs: Home, Library, Apps, Notes, and Menu.
- **Library:** opens the stock My Books page. A Local/Cloud toggle filters books, authors, and collections by local or cloud content and updates the counts.
- **Notes:** in-launcher text notes, checklists, and drawings, stored on the device in `notes.dat`.
- **Apps:** grid of installed apps, without system apps. The built-in browser is also listed.
- **Menu:** in-launcher page with Wi-Fi and flight mode, battery and memory info, File manager, Settings, My accounts, and Information & help. Stock shop, Skoobe, and browser rows are hidden.
- **Files:** file manager for `/sdcard` and `/storage/sdcard1`. Supports list and grid views, opening files, copy, move, and delete.
- **Hide items:** hide books, authors, or collections from library context menus and from the home screen.
- **Reader:** custom in-reader controls (`ReaderChrome`) and faster opening of local books (`ReaderFastOpen`).
- **Sleep screen:** supports the stock sleep-screen choices, including Last book read, Own image, and the high-resolution cover path.
- **Crash recovery:** `CrashGuard` catches main-thread errors, restarts `HomeActivity` in the same process, and shows a "Launcher recovered" dialog. The launcher stays open instead of falling back to the stock launcher.

## Download and install

Get the signed APK from the [latest release](https://github.com/xiiixviiixi/Tolino-Launchpad/releases/latest) (`TolinoLaunchpad.apk`). The signed build in this repository is `TolinoLaunchpad_aligned.apk`.

```bash
adb install TolinoLaunchpad.apk
```

For later updates, uninstall the old copy first. On this device `adb install -r` can keep old code:

```bash
adb uninstall com.tsswco.tolinolauncher
adb install TolinoLaunchpad.apk
```

A clean install wipes app data, including the launcher login and settings. The first start shows the setup steps (language and WLAN skip). Log in to Thalia to use cloud books.

After the first start, press Home and pick **Tolino Launchpad** as the home app.

The release APK is signed with the project key. A build signed with a different key needs an uninstall before install.

## Repository layout

| Path | Contents |
| :--- | :--- |
| `tolino_src/` | Build source: decompiled resources and Smali, plus custom code in `smali_classes2/`. This is the only build input. |
| `_stock_src/` | Pristine decompile of the stock Tolino app, kept for diffing. |
| `_res_v2_backup/` | API 21+ resources moved out of `tolino_src/res` so aapt2 accepts the API 19 build. |
| `docs/assets/` | Project logo and current UI screenshots. |
| `docs/archive/` | Historical engineering notes from earlier development sessions. |
| `TolinoStock.apk` | Stock source APK. |
| `TolinoLaunchpad_aligned.apk` | Signed build, same file as the release APK. |
| `_deploy.sh` | Build, sign, and clean-install on a connected device. |
| `_sign.ps1` | Zipalign and sign `TolinoLaunchpad_aligned.apk`. |
| `_setup.sh` | Start the launcher and finish the first-run flow (language, WLAN skip). |
| `_fix_build.ps1`, `_fix_manifest.ps1` | Build helpers: move API 21+ resources, prune `public.xml`, strip newer manifest attributes. |
| `tools/` | Local toolchain (JDK 17, apktool, Android build-tools). Not in the repo. |
| `tolino_custom.jks` | Signing key. Not in the repo. |

## Documentation

- [`tolino-agent-guide.md`](tolino-agent-guide.md) — engineering guide with features, implementation notes, layout math, Smali patterns, and verification steps.
- [`AGENTS.md`](AGENTS.md) — workspace rules, build steps, device checks, and product notes for developers and agents.
- [`docs/archive/HANDOFF-REPORT.md`](docs/archive/HANDOFF-REPORT.md) — historical handoff notes.
- [`docs/archive/REPORT_APPS_PAGE.md`](docs/archive/REPORT_APPS_PAGE.md) — historical Apps-page debugging notes.

## Build from source

No Gradle or Java project is used. All changes are Smali and XML inside `tolino_src/`.

Requirements:

- Windows with Git Bash, PowerShell, and ADB
- JDK 17, apktool 3.0.3, and Android build-tools 34 (`zipalign`, `apksigner`)

Place the tools in `tools/`:

```text
tools/jdk17/jdk-17.0.21.1+2/bin/java.exe
tools/apktool.jar
tools/build-tools/android-14/zipalign.exe
tools/build-tools/android-14/apksigner.bat
```

The scripts use the workspace path `X:/Documents/The Standard Software Company/Tolino/Launcher`. Change it at the top of the scripts if your copy is in another folder.

Build, sign, and install:

```bash
bash _deploy.sh
```

The script removes `tolino_src/build`, builds `TolinoLaunchpad_unsigned.apk`, checks that the build finished, signs `TolinoLaunchpad_aligned.apk` with `_sign.ps1`, then uninstalls and installs the APK. It prints `DEPLOY_OK (data wiped, run _setup.sh)` on success. Then run:

```bash
bash _setup.sh
```

The signing key is not in the repo. Put your own keystore in place and update `_sign.ps1`. Android 4.4.2 needs a v1 JAR signature; `_sign.ps1` passes `--min-sdk-version 19` so apksigner adds it.

## Notes

- There are no tests, lint, or CI. A build is valid only if apktool prints `Built apk into:` and the device checks pass.
- New classes go in `tolino_src/smali_classes2/`. `classes.dex` is at the 65,536 method-reference limit.
- The app label is `Tolino Launchpad` in both the default and German resources. The APK name is `TolinoLaunchpad_aligned.apk`.
- Stock view IDs that stock activities bind with `findViewById` must stay in the layouts, hidden with `visibility="gone"` and `0.0dp`.

## Disclaimer

This is an unofficial hobby mod. It is not affiliated with or endorsed by Tolino, Thalia, or Deutsche Telekom. Use it at your own risk.
