<p align="center">
  <img src="docs/readme-hero.svg" alt="Arcveil. Play beyond the console. A native Xbox Cloud Gaming experience." width="100%" />
</p>

<p align="center">
  <a href="https://github.com/ITZproVenom/Gamestream/releases/tag/latest-ios-beta"><img alt="iOS Beta" src="https://img.shields.io/badge/iOS-BETA-8b5cf6?style=for-the-badge&amp;logo=apple&amp;logoColor=white" /></a>
  <a href="https://github.com/ITZproVenom/Gamestream/releases/tag/latest-ios"><img alt="iOS Stable" src="https://img.shields.io/badge/iOS-STABLE-182338?style=for-the-badge&amp;logo=apple&amp;logoColor=white" /></a>
  <a href="https://github.com/ITZproVenom/Gamestream/releases/tag/latest-android-beta"><img alt="Android Beta" src="https://img.shields.io/badge/Android-BETA-16a085?style=for-the-badge&amp;logo=android&amp;logoColor=white" /></a>
</p>

<p align="center">
  <a href="https://github.com/ITZproVenom/Gamestream/actions/workflows/build-ipa.yml"><img alt="iOS beta build" src="https://github.com/ITZproVenom/Gamestream/actions/workflows/build-ipa.yml/badge.svg?branch=main" /></a>
  <a href="LICENSE"><img alt="MIT License" src="https://img.shields.io/badge/license-MIT-8b5cf6?style=flat" /></a>
</p>

<p align="center">
  <a href="#downloads">Download</a> · <a href="#features">Explore</a> · <a href="#better-xcloud-compatibility">Better xCloud</a> · <a href="CHANGELOG.md">What's new</a> · <a href="#development">Build it</a>
</p>

---

## ✦ Meet Arcveil

**Arcveil** is a native, controller-first Xbox Cloud Gaming frontend. Liquid Glass, a personal game library, and a stream you can tune. Your games, your controls, your cloud.

Formerly GameStream. The project is taking on a new visual identity while its existing app identifiers and download URLs stay compatible.

**iOS 2.1.x** is the primary development line, built for iOS 26+ with native SwiftUI Liquid Glass. Android builds are maintained as a separate channel and may differ in features.

## Downloads

<table>
  <tr>
    <td width="50%">
      <h3>🧪 iOS Beta</h3>
      The newest features and experimental fixes.<br /><br />
      <a href="https://github.com/ITZproVenom/Gamestream/releases/download/latest-ios-beta/GameStream-unsigned.ipa"><img alt="Download beta IPA" src="https://img.shields.io/badge/↓_Download-IPA-8b5cf6?style=for-the-badge&amp;logo=apple" /></a><br />
      <sub><a href="https://github.com/ITZproVenom/Gamestream/releases/tag/latest-ios-beta">Release notes</a> · iOS 26+</sub>
    </td>
    <td width="50%">
      <h3>🛡️ iOS Stable</h3>
      The last manually promoted build.<br /><br />
      <a href="https://github.com/ITZproVenom/Gamestream/releases/download/latest-ios/GameStream-unsigned.ipa"><img alt="Download stable IPA" src="https://img.shields.io/badge/↓_Download-IPA-334155?style=for-the-badge&amp;logo=apple" /></a><br />
      <sub><a href="https://github.com/ITZproVenom/Gamestream/releases/tag/latest-ios">Release notes</a></sub>
    </td>
  </tr>
  <tr>
    <td>
      <h3>🤖 Android Beta</h3>
      <a href="https://github.com/ITZproVenom/Gamestream/releases/download/latest-android-beta/GameStream-release.apk">Download APK</a> · <a href="https://github.com/ITZproVenom/Gamestream/releases/tag/latest-android-beta">Release notes</a>
    </td>
    <td>
      <h3>🤖 Android Stable</h3>
      <a href="https://github.com/ITZproVenom/Gamestream/releases/download/latest-android/GameStream-release.apk">Download APK</a> · <a href="https://github.com/ITZproVenom/Gamestream/releases/tag/latest-android">Release notes</a>
    </td>
  </tr>
</table>

<sub>All builds are experimental, including stable. Beta never automatically replaces stable. <a href="https://github.com/ITZproVenom/Gamestream/releases">Browse release history ↗</a></sub>

<details>
<summary><strong>Installation & requirements</strong></summary>

### iOS

Download the IPA, sign and install using a compatible sideloading method (such as AltStore or Sideloadly), then sign in to Xbox. The iOS beta requires iOS 26 or later. GitHub Actions artifacts are ZIP archives; the release links above provide the actual IPA.

### Android

Download the signed APK and allow installation from the source. See [Android notes](android/README.md).

GameStream requires an eligible Microsoft account, access to Xbox Cloud Gaming and a supported game. It does not provide games or subscriptions.

</details>

---

## Features

<p align="center"><strong>Designed around the player, not the browser.</strong></p>

<table>
<tr>
<td width="50%">
<h3>🌌 01 / Make it yours</h3>
Native Liquid Glass, accent colours, custom backdrops, card surfaces, motion and responsive portrait/landscape layouts.
</td>
<td width="50%">
<h3>🎮 02 / Take control</h3>
Physical gamepad mirroring, native controller navigation, virtual touch controls, stick inversion, D-pad mapping and rumble.
</td>
</tr>
<tr>
<td>
<h3>⚡ 03 / Tune the stream</h3>
Server selection, resolution and bitrate preferences, reconnect, adaptive quality and H.265 when available.
</td>
<td>
<h3>📚 04 / Your own GameHub</h3>
Browse, search, discover, favourite, queue and revisit games with a native library and cached artwork.
</td>
</tr>
<tr>
<td>
<h3>🎥 05 / Capture the moment</h3>
In-game HUD, screenshots, clip recording, optional microphone input and Xbox guide access.
</td>
<td>
<h3>📊 06 / Know your connection</h3>
Live FPS, bitrate, RTT, jitter, dropped frames, connection tests, session limits and battery warnings.
</td>
</tr>
</table>

<sub>Features shown are from the current iOS development line. Availability depends on the game, device, controller and Xbox service.</sub>

<details>
<summary><strong>More under the hood</strong></summary>

- Regional catalogue, game details and direct launch by product ID.
- Recents, continue playing, lists and activity.
- GameStream-native sharpness, saturation and contrast controls.
- Physical rumble capability tests and optional phone vibration fallback.
- Shortcuts, Spotlight, deep links and diagnostics.

</details>

---

## Better xCloud compatibility

> [!IMPORTANT]
> The original Better xCloud menu requires the legacy Xbox site. The new player is not supported by Better xCloud 6.7.13.

GameStream integrates [Better xCloud](https://github.com/redphx/better-xcloud), an independent open-source userscript. The current integration pins **6.7.13** and verifies its SHA-256 digest before injection.

GameStream's default player uses the newer `play.xbox.com` site, so the real Better xCloud menu is unavailable there. GameStream's own enhancements are separate and do not replace the Better xCloud menu.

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

**Arcveil (formerly GameStream) is created and maintained by Bestin.**

Built with SwiftUI, WebKit, GameController, Jetpack Compose and the open-source ecosystem around Xbox Cloud Gaming. Better xCloud is developed by [redphx](https://github.com/redphx). See [Credits](CREDITS.md) for additional acknowledgements.

Xbox, Xbox Cloud Gaming and associated marks belong to their respective owners.

<p align="center">
  <strong>✦ ARCVEIL</strong><br />
  <sub>Play beyond the console.</sub>
</p>
