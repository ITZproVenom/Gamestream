<p align="center">
  <img src="docs/gamestream-icon.svg" alt="GameStream" width="128" height="128" />
</p>

<h1 align="center">GameStream</h1>

<p align="center">
  <strong>A native frontend for Xbox Cloud Gaming.</strong><br>
  SwiftUI · Liquid Glass · Controller-first · WebKit streaming
</p>

<p align="center">
  <a href="https://github.com/ITZproVenom/Gamestream/releases/tag/latest-ios-beta"><img alt="iOS Beta" src="https://img.shields.io/badge/iOS-Beta-6E56CF?style=for-the-badge&logo=apple" /></a>
  <a href="https://github.com/ITZproVenom/Gamestream/releases/tag/latest-ios"><img alt="iOS Stable" src="https://img.shields.io/badge/iOS-Stable-111111?style=for-the-badge&logo=apple" /></a>
  <a href="https://github.com/ITZproVenom/Gamestream/releases/tag/latest-android-beta"><img alt="Android Beta" src="https://img.shields.io/badge/Android-Beta-3DDC84?style=for-the-badge&logo=android&logoColor=111111" /></a>
</p>

<p align="center">
  <a href="https://github.com/ITZproVenom/Gamestream/actions/workflows/build-ipa.yml"><img alt="iOS beta build" src="https://github.com/ITZproVenom/Gamestream/actions/workflows/build-ipa.yml/badge.svg?branch=main" /></a>
  <a href="LICENSE"><img alt="MIT license" src="https://img.shields.io/badge/License-MIT-blue" /></a>
</p>

<p align="center">
  <a href="#downloads">Downloads</a> ·
  <a href="#features">Features</a> ·
  <a href="#better-xcloud-compatibility">Better xCloud</a> ·
  <a href="CHANGELOG.md">Changelog</a> ·
  <a href="CREDITS.md">Credits</a>
</p>

---

## Overview

GameStream brings a native library, discovery experience, and controller-friendly interface to Xbox Cloud Gaming. Xbox itself supplies authentication and the streamed game through a WebView; GameStream handles the surrounding experience.

The current iOS development line is **2.1.x**, targeting **iOS 26 and later** with SwiftUI and native Liquid Glass. The iOS beta is the primary development channel. Existing Android builds remain available separately; feature parity is not guaranteed.

GameStream is an independent, experimental project, not an official Microsoft or Xbox application. An eligible Microsoft account, Xbox Cloud Gaming access, and a supported game are required. GameStream does not provide games or a subscription.

## Downloads

| Platform / channel | Direct download | Release information |
| --- | --- | --- |
| iOS Beta | [IPA](https://github.com/ITZproVenom/Gamestream/releases/download/latest-ios-beta/GameStream-unsigned.ipa) | [Latest beta](https://github.com/ITZproVenom/Gamestream/releases/tag/latest-ios-beta) |
| iOS Stable | [IPA](https://github.com/ITZproVenom/Gamestream/releases/download/latest-ios/GameStream-unsigned.ipa) | [Latest stable](https://github.com/ITZproVenom/Gamestream/releases/tag/latest-ios) |
| Android Beta | [APK](https://github.com/ITZproVenom/Gamestream/releases/download/latest-android-beta/GameStream-release.apk) | [Latest Android beta](https://github.com/ITZproVenom/Gamestream/releases/tag/latest-android-beta) |
| Android Stable | [APK](https://github.com/ITZproVenom/Gamestream/releases/download/latest-android/GameStream-release.apk) | [Latest Android stable](https://github.com/ITZproVenom/Gamestream/releases/tag/latest-android) |

These channel links stay the same as new releases are published. See [all releases](https://github.com/ITZproVenom/Gamestream/releases) for previous builds.

> **Experimental software:** Even stable can contain bugs. Stable identifies a manually promoted build, not a guarantee of production readiness. Beta may contain regressions.

### Install on iOS

1. Download the IPA directly from the desired release above.
2. Sign and install it using a compatible sideloading method. The release IPA is unsigned for distribution; tools such as AltStore or Sideloadly can sign it. Other methods depend on your device and OS compatibility.
3. Open GameStream, sign into your Microsoft account, and choose a cloud-enabled game.

The iOS beta requires iOS 26+. GitHub Actions artifacts are ZIP archives for CI testing; the release downloads above are actual IPA files.

### Install on Android

Download the signed APK and permit installation from the source you use. See [Android notes](android/README.md) for platform-specific details.

## Features

The following describes the current iOS development branch, not necessarily every feature of the stable or Android binaries.

| Area | Features |
| --- | --- |
| Discovery | Native home, catalogue, search, game details, artwork cache, regional catalogue and direct launch by product ID |
| Library | Favourites, recents, continue playing, queues, lists and activity |
| Interface | Liquid Glass, portrait and landscape layouts, custom themes, accent colours, card surfaces, animated backdrops |
| Streaming | Xbox web player, resolution and bitrate preferences, server selection, automatic start, reconnection and optional adaptive quality |
| Enhancements | GameStream-native sharpness, saturation and contrast controls; H.265 preference when offered |
| Input | Physical gamepad mirroring, native controller navigation, on-screen virtual controls, stick inversion and optional D-pad mapping |
| Rumble | Physical controller vibration, capability testing, intensity controls and optional phone fallback |
| HUD | Xbox guide, reconnect, quit, stream statistics, screenshots and clip recording |
| Monitoring | FPS, bitrate, RTT, jitter, decode time, dropped frames, connection tests, battery warnings and session limits |
| System integration | Shortcuts, Spotlight, deep links and diagnostics |

Actual streaming quality, codec availability, input modes and rumble depend on the game, Xbox service, device, and controller.

## Better xCloud compatibility

GameStream integrates [Better xCloud](https://github.com/redphx/better-xcloud), an independent open-source userscript. The current integration pins **6.7.13** and verifies its SHA-256 digest before injection.

**Important:** Xbox's newer player at `play.xbox.com` is not supported by this upstream version. GameStream's default player uses that new site, so the real Better xCloud menu is unavailable there. GameStream's own enhancements are separate and do not replace the Better xCloud menu.

### Try the real Better xCloud menu in the current beta

1. In GameStream, open **Settings → Streaming**.
2. Enable **Legacy Xbox player (Better xCloud)**.
3. Launch a game. If Xbox redirects to its preview site and offers **Exit preview** in the account menu, use that option.
4. Once the legacy game stream starts, try the streaming enhancements button in the HUD.

If the old site is unavailable or redirects repeatedly, disable the legacy option and start the game again on the default player. Reinstall Better xCloud from Settings if the script is missing or fails integrity verification. Consult Diagnostics for startup errors.

This is an experimental recovery route, not a completed port of Better xCloud to the new Xbox site. Live device compatibility is not yet confirmed. See the [upstream compatibility notice](https://github.com/redphx/better-xcloud/releases/tag/v6.7.13).

## Controller and touch input

Connect a compatible controller using the device's supported connection method. GameStream mirrors controller input into the Xbox player and provides native navigation and rumble testing.

The iOS beta also includes native virtual touch controls. Touch preferences and the gamepad snapshot are reapplied across navigation and reconnects. You can configure whether touch controls hide when a physical controller is connected.

Open the in-game HUD using a double tap on the player or the configured controller shortcut. Rumble support varies by hardware and OS.

## Architecture

```text
GameStream/
├── App/           App entry point
├── Core/          Xbox auth, WebView, stream coordinator, page scripts, logs
├── Models/        Game model and launch URLs
├── Services/      Catalogue, library, settings, input, capture, enhancements
├── UI/            Native screens, HUD, touch controls, themes
└── Assets.xcassets/
android/           Kotlin / Jetpack Compose Android app
scripts/           Icon preparation, source checks and page-script tests
.github/workflows/ Build and release automation
project.yml        XcodeGen project definition
```

The iOS client keeps authentication, catalogue browsing and active streaming in separate WebView roles while sharing the website data store. Native services manage app state and communicate with the stream through scoped JavaScript bridges. Microsoft authentication is handled by the Xbox sign-in flow.

## Release channels and CI

| Event | iOS result |
| --- | --- |
| Pull request targeting main | Validate code, run page-script tests, build an IPA and upload a CI artifact. No release promotion. |
| Relevant push to main | Build and publish an iOS beta; refresh `latest-ios-beta`. |
| Manual iOS beta workflow | Build and publish a beta. |
| Manual stable promotion workflow | Promote a selected existing beta IPA to `latest-ios` without recompiling it. |

The stable pointer is not changed by automatic beta builds. Previous beta releases remain available, and the workflow attempts to preserve the previous beta as `ios-known-good` for rollback.

Versions and numeric build numbers are stamped by CI. Check the release notes or the app's About screen to identify the installed build and source commit.

- [iOS beta workflow](.github/workflows/build-ipa.yml)
- [Stable promotion workflow](.github/workflows/promote-stable.yml)
- [Android build workflow](.github/workflows/build-apk.yml)

## Development

### iOS

Requirements: macOS, Xcode 26 with the iOS 26 SDK, XcodeGen, Python 3 and Node.js for the page-script tests.

```bash
python3 -m venv .icon-venv
.icon-venv/bin/pip install pillow
.icon-venv/bin/python scripts/install_icons.py
xcodegen generate
open GameStream.xcodeproj
```

Run the repository checks:

```bash
python3 scripts/scan.py
node scripts/tests/run.js
```

The JavaScript tests extract the actual scripts from the Swift source, covering syntax, session configuration, server selection, gamepad mirroring, search and stream commands. Passing CI does not guarantee that Xbox's live web player behaves identically on a device.

### Android

```bash
cd android
./gradlew :app:assembleRelease
```

The Android project uses Kotlin, Jetpack Compose, Material 3 and WebView. See [Android notes](android/README.md) for its build details.

## Troubleshooting

- **Beta not showing:** Check [iOS build status](https://github.com/ITZproVenom/Gamestream/actions/workflows/build-ipa.yml). PR artifacts do not update the public beta release.
- **Better xCloud menu not opening:** See the compatibility section above. Reconnecting alone cannot make an unsupported Xbox site compatible.
- **Stream not starting:** Check account eligibility and connection, try another cloud server if available, and enable the option to show Xbox's page while connecting.
- **Touch controls missing:** Review the touch and controller settings and reconnect. Some input modes depend on the game.
- **Reporting bugs:** Include platform, app version, build/commit, reproduction steps and relevant Diagnostics output. Remove account details or sensitive information before sharing logs.

Report issues through [GitHub Issues](https://github.com/ITZproVenom/Gamestream/issues).

## Project documentation

- [Changelog](CHANGELOG.md)
- [Architecture notes](docs/ARCHITECTURE.md)
- [Android notes](android/README.md)
- [Credits](CREDITS.md)
- [MIT License](LICENSE)

## Credits

**GameStream is created and maintained by Bestin.**

Built with SwiftUI, WebKit, GameController, Jetpack Compose and the open-source ecosystem around Xbox Cloud Gaming. Better xCloud is developed by [redphx](https://github.com/redphx). See [Credits](CREDITS.md) for additional acknowledgements.

Xbox, Xbox Cloud Gaming and associated marks belong to their respective owners.

<p align="center">
  <sub>GameStream · built for cloud gaming, shaped like a real app.</sub>
</p>
