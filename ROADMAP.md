# Kobo UI roadmap

A screen is a distinct navigable destination. Filters, overlays, theme variants and loading states do not increase the count. The 40 screens are a design target. Only the first three are implemented.

| Milestone | Screens in navigation order | Exit check |
| --- | --- | --- |
| 0.1 · Wallet (01–03) | 01 Home, 02 Activity, 03 Transaction details | Hide the balance, filter and open a record in both themes. |
| 0.2 · Transfers (04–09) | 04 Beneficiaries, 05 Bank selection, 06 Recipient details, 07 Amount, 08 Review, 09 Simulated result | Follow a fictional transfer from selection to receipt. Include invalid amount and insufficient balance states. |
| 0.3 · Everyday services (10–16) | 10 Services, 11 Airtime, 12 Data bundles, 13 Electricity, 14 TV subscriptions, 15 Bill review, 16 Payment result | Complete a mock purchase, handle failure and retry. |
| 0.4 · Funding and cards (17–22) | 17 Add funds, 18 Receive money, 19 Cards, 20 Card details, 21 Spending limits, 22 Card controls | Demonstrate a frozen virtual card and editable limits using invented values. |
| 0.5 · Planning (23–28) | 23 Insights, 24 Category breakdown, 25 Budget editor, 26 Savings goals, 27 New goal, 28 Goal detail | Show empty, partial and complete progress with accessible text equivalents. |
| 0.6 · Entry and identity (29–34) | 29 Welcome, 30 Sign in, 31 Create profile, 32 Verification code, 33 Verification overview, 34 Verification status | Simulate onboarding with predefined examples. No real passwords, IDs or uploads. |
| 1.0 · Account (35–40) | 35 Profile, 36 Preferences, 37 Notifications, 38 Notification detail, 39 Help centre, 40 Support conversation | Navigate the whole gallery, verify themes, review documentation and publish tested platform notes. |

See the [engineering handoff](docs/HANDOFF.md) for active contributions and screen-by-screen transfer acceptance checks.

## How we build it

The maintainer owns navigation, visual decisions, fixture conventions and reviews. Finish one usable flow before opening a new milestone. Contributors can take one screen, a component or a test. Each screen needs a route, a way back, fictional data, screenshots and a widget test. The maintainer can complete every unclaimed task. There is no dependency on volunteer availability.

Next, implement screens 04–09 with a shared draft transfer model. Start with saved recipients and amount validation, then add the bank picker and review. Keep the existing wallet accessible throughout. After that flow works, record a short walkthrough, share it where community rules permit and invite feedback on one specific task. Track successful setup reports, accepted contributions and repeat contributors alongside stars.

## Research notes · December 2026

- [Flutter Wallet](https://github.com/danilo62x/flutter-fintech) documents eight screens, local fixtures, two themes and a Brazilian Pix flow. Adopt the easy local setup. For Kobo, focus on naira, local transfers and prepaid services.
- [Flutter Banking App UI](https://github.com/amer-kriany/flutter_banking_app_ui) demonstrates a larger gallery including card management. Prioritize connected journeys over a gallery of disconnected pages.
- [Flutter accessibility testing](https://docs.flutter.dev/ui/accessibility/accessibility-testing) describes checks for labels, contrast and target sizes. Add these to the widget suite and separately test real screen readers.
- [GitHub contribution guidance](https://docs.github.com/en/nonprofit/contributing-to-open-source-for-good/contributing-to-an-open-source-for-good-project) describes beginner-friendly labels. Keep a few small, independently testable issues open and link them from the README.

These examples informed the scope. The implementation uses original Flutter widgets and fictional data. The comparison does not establish market demand.
