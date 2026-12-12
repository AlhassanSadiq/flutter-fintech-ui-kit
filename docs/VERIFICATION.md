# Verification and troubleshooting

## Reproduce the baseline

Use [the README setup](../README.md#run-the-demo). Flutter 3.44.8 with Dart 3.12.2 is the tested combination. The package declares Dart ^3.10.0. Use the committed lockfile for repeatable app builds. No backend, database, API key or account is needed. Initial tool installation and dependency downloads may require internet access.

Run these commands from the repository root.

```sh
flutter --version
flutter pub get
dart format --output=none --set-exit-if-changed lib test
flutter analyze
flutter test -r expanded
flutter build web --release --no-web-resources-cdn
git status --short
```

A clean checkout of app commit 4c6185c passed formatting, analysis and four tests, produced `build/web` and left no tracked changes. The production web build is a local artifact. No public deployment, Android build, iOS build or device sign-off is established by these checks.

To inspect the release bundle locally, run the following and open [localhost](http://127.0.0.1:8080/). Stop with Ctrl+C. Use another port if 8080 is occupied.

```sh
python3 -m http.server 8080 --bind 127.0.0.1 --directory build/web
```

For native work, start with `flutter doctor -v` and `flutter devices`, then use `flutter run -d DEVICE_ID` with a listed device. Keep local signing and provisioning changes out of the public repository.

## Automated coverage at the baseline

[widget_test.dart](../test/widget_test.dart) checks money formatting, balance masking and theme switching, the incoming filter through receipt navigation, and wallet masking at 320 × 700. Tests use in-memory fixtures. The narrow test does not exercise every sheet or font size.

Run one scenario while iterating.

```sh
flutter test test/widget_test.dart --plain-name 'filter incoming activity and inspect a receipt'
```

## Manual acceptance checklist

Use a fresh session and test light and dark themes. Repeat at 320 and 390 logical pixels wide. Increase text size, check keyboard navigation and use a screen reader when available. Record what was actually tested.

| Action | Expected behavior |
| --- | --- |
| Open Home and scroll to the end | The naira wallet is selected. The floating bar leaves the final row reachable. |
| Select USD from the picker and GBP from a card | The balance and active card change. Naira activity remains in NGN. |
| Hide balances and open Insights | The header, all wallet cards and Insights totals are masked. Receipts still display their amounts. |
| Show balances and open Insights again | The six sample records produce ₦42,000.00 in and ₦43,750.50 out. |
| Try Add money, Receive, Send and Convert | Preview sheets use the selected wallet. Choosing a recipient opens a preview. Dismissing sheets leaves balances unchanged. |
| Select Activity → Outgoing → Electricity, then Back | Receipt shows −₦12,500.00. Outgoing remains selected. All restores Tomi Cole. |
| Open Me → Appearance | The theme switches. The selected wallet remains unchanged. Restart resets the theme override. |

Refresh [README captures](../README.md) when visuals change. Use the demo alone at 390 × 820 logical pixels and 2× pixel density. Capture dark and light Home, dark Activity with All selected and the dark Airtime top-up receipt. Save them as dark.png, home.png, activity.png and details.png in this folder. Inspect each file for clipping and personal data before staging.

## Common problems

- **SDK or dependency mismatch.** Compare Flutter and Dart versions first. Restore dependencies with `flutter pub get`. Inspect any lockfile diff before committing.
- **A test misses View all.** The default test viewport can leave the control below the fold or behind the floating bar. Scroll the vertical ListView, settle the animation and confirm the target is visible.
- **Text matches more than once.** The selected amount appears in the header and its card. Scope the finder to the intended widget or check both copies.
- **Release UI appears stale.** Rebuild, confirm the serving directory and port, then retry in a fresh browser context. Serve the bundle through HTTP.
- **A PR no longer applies.** Compare its base with the current main branch. Check navigation callbacks and fixture constructors before resolving conflicts. Run the checks again on the combined result.

Before publishing, inspect `git diff --cached --check` and `git diff --cached --stat`. Keep build output, personal screenshots and signing files out of commits. If a merged change regresses behavior, reproduce it with a focused test and prepare a reviewed fix or revert that preserves unrelated work.
