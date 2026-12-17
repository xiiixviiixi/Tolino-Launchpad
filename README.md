# Tolino Launchpad

A custom home launcher for the **Tolino Page 2** e-reader. It is built by modifying the stock Tolino app (`de.telekom.epub`) with apktool and Smali edits. It installs side by side with the stock app.

- **Package:** `com.tsswco.tolinolauncher`
- **Version:** 16.2.2 (versionCode 36)
- **Platform:** Android 4.4.2 (API 19), 32-bit `armeabi-v7a`
- **Screen:** 758 × 1024, 212 dpi

## Download and install

Get the signed APK from the [latest release](https://github.com/xiiixviiixi/Tolino-Launchpad/releases/latest) (`TolinoLaunchpad.apk`).

```bash
adb install TolinoLaunchpad.apk
```

For later updates, uninstall the old copy first. On this device `adb install -r` can keep old code:

```bash
adb uninstall com.tsswco.tolinolauncher
adb install TolinoLaunchpad.apk
```

A clean install wipes app data, including the launcher login and settings. The first start shows the setup steps (language and WLAN skip). Log in to Thalia to use cloud books.

After the first start, press Home and pick the launcher entry as the home app. It shows as `tolino` in the default locale, or `Tolino Custom` with the German locale.

The release APK is signed with the project key. A build signed with a different key needs an uninstall before install.

## Features

- **Home screen:** 3-page bento grid of up to 12 book covers with a fixed 2:3 aspect ratio, page dots, a library shortcut, and a full-height app drawer for user-installed apps.
- **Bottom navigation:** five tabs: Home, Notes, Apps, Library, and Menu.
- **Notes:** in-launcher notes with text, checklists, and drawings. Notes are stored on the device in `notes.dat`.
- **Apps:** grid of installed apps, without system apps (the built-in browser is also listed).
- **Library:** opens the stock My Books page. A Local/Cloud toggle filters books, authors, and collections by local or cloud content, and updates the counts.
- **Menu:** in-launcher page with WiFi and flight mode, battery and memory info, Settings, My accounts, Information, and Files. Stock shop, Skoobe, and browser rows are hidden.
- **Files:** file manager for `/sdcard` and `/storage/sdcard1`. Supports list and grid view, opening files, copy, move, and delete.
- **Hide items:** hide books, authors, or collections from library context menus and from the home screen.
- **Reader:** custom in-reader controls (`ReaderChrome`) and faster opening of local books (`ReaderFastOpen`).
- **Crash recovery:** `CrashGuard` catches main-thread errors, restarts `HomeActivity` in the same process, and shows a "Launcher recovered" dialog. The launcher stays open and does not fall back to the stock launcher.

## Repository layout

| Path | Contents |
| :--- | :--- |
| `tolino_src/` | Build source: decompiled resources and Smali, plus all custom code in `smali_classes2/`. This is the only build input. |
| `_stock_src/` | Pristine decompile of the stock Tolino app, kept for diffing. |
| `_res_v2_backup/` | API 21+ resources moved out of `tolino_src/res` so aapt2 accepts the API 19 build. |
| `TolinoStock.apk` | Stock source APK. |
| `TolinoLaunchpad_aligned.apk` | Signed build, same file as the release APK. |
| `_deploy.sh` | Build, sign, and clean-install on a connected device. |
| `_sign.ps1` | Zipalign and sign `TolinoLaunchpad_aligned.apk`. |
| `_setup.sh` | Start the launcher and finish the first-run flow (language, WLAN skip). |
| `_fix_build.ps1`, `_fix_manifest.ps1` | Build helpers: move API 21+ resources, prune `public.xml`, strip newer manifest attributes. |
| `tools/` | Local toolchain (JDK 17, apktool, Android build-tools). Not in the repo. |
| `tolino_custom.jks` | Signing key. Not in the repo. |

Documentation:

- [`AGENTS.md`](AGENTS.md) — workspace rules, build steps, device checks, and product notes for developers and agents.
- [`tolino-agent-guide.md`](tolino-agent-guide.md) — engineering guide with features, layout math, Smali patterns, and the crash guard.
- [`HANDOFF-REPORT.md`](HANDOFF-REPORT.md), [`REPORT_APPS_PAGE.md`](REPORT_APPS_PAGE.md) — historical session notes.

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
- The app label is still `Tolino Custom` in the German resources and `tolino` in the default resources. The APK name is `TolinoLaunchpad_aligned.apk`.

## Disclaimer

This is an unofficial hobby mod. It is not affiliated with or endorsed by Tolino, Thalia, or Deutsche Telekom. Use it at your own risk.
