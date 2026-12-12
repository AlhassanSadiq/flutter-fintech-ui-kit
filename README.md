# Kobo UI · Flutter fintech kit

Build a Nigerian wallet prototype with Flutter and Material 3. Explore a naira balance, filter transactions and inspect a receipt. All data is fictional and local. No API keys, sign-in or real money movement.

| Wallet · dark | Wallet · light | Activity | Transaction details |
| --- | --- | --- | --- |
| ![Dark wallet](docs/dark.png) | ![Wallet with a naira balance](docs/home.png) | ![Dark activity feed](docs/activity.png) | ![Airtime receipt](docs/details.png) |

**3 working screens · 40 planned in total** · [Roadmap and research](ROADMAP.md) · [Contribute](CONTRIBUTING.md) · [Starter issues](https://github.com/AlhassanSadiq/flutter-fintech-ui-kit/labels/good%20first%20issue)

## Continuing development

Start with the [engineering handoff](docs/HANDOFF.md) for the current review queue and proposed transfer flow. Check open work before starting screen 04.

- [Architecture and design](docs/ARCHITECTURE.md) explains navigation, state ownership, money formatting and the visual system.
- [Verification guide](docs/VERIFICATION.md) covers the clean build, manual scenarios and troubleshooting.
- [Agent instructions](AGENTS.md) describe how to resume work and keep the handoff current.

## Run the demo

Tested with Flutter 3.44.8 and Dart 3.12.2. Use a Flutter installation with Chrome available.

```sh
git clone https://github.com/AlhassanSadiq/flutter-fintech-ui-kit.git
cd flutter-fintech-ui-kit
flutter pub get
flutter run -d chrome
```

Select a wallet to switch between NGN, USD and GBP. Tap the eye to mask balances across all three wallets. Insights and the transaction feed cover the naira wallet only. Switch theme with the moon icon. Choose **View all**, filter by **Incoming** and open Tomi Cole’s transfer. Reload to reset the demo.

Android and iOS project files are included. Device testing is still pending.

## Reuse the UI

- [Dashboard and WalletCard](lib/widgets/dashboard.dart) handle currency selection, privacy and action sheets. [ActivityTile](lib/widgets/wallet.dart) takes a record and a tap callback.
- [Sample records and formatting](lib/demo.dart) use integer kobo. For example, 150000 renders as ₦1,500.00.
- [Screens and theme](lib/main.dart) use Flutter navigation and local widget state.

This is an early example app. Add money, Send, Receive and Convert open illustrative previews. No transfers are submitted. It does not implement payment processing or account security.

## Help build the next flow

The next release follows a simulated bank transfer from beneficiary selection to result. Pick one task, suggest an improvement or share a reproducible layout problem. See the [contribution guide](CONTRIBUTING.md).

[MIT license](LICENSE) · [Plus Jakarta Sans font license](assets/fonts/OFL.txt) · [Lucide icons](https://pub.dev/packages/lucide_icons_flutter)
