# Architecture and design

Kobo UI runs entirely inside a Flutter process. It has one demo persona, no sign-in, remote API, persistence, environment files or background jobs. Restarting the app resets local state. The app is marked `publish_to: none` in [pubspec.yaml](../pubspec.yaml). Reuse currently means adapting source widgets.

## Navigation and ownership

```mermaid
flowchart TD
  A[KoboApp] --> H[Home]
  H --> D[Dashboard]
  D -->|Activity or View all| L[Activity]
  D -->|Recent record| R[Receipt]
  L -->|Filtered record| R
  D -->|Wallets or balance pill| W[Wallet picker sheet]
  D -->|Avatar or Me| P[Profile sheet]
  D --> I[Insights sheet]
  D --> Q[Action sheets]
  Q -->|Send then recipient| T[Transfer preview]
```

| Owner | Responsibility | Where to change it |
| --- | --- | --- |
| KoboApp | Starts in system theme and stores the light or dark override. | [main.dart](../lib/main.dart) |
| Home | Connects dashboard callbacks to theme and navigation. The open helper pushes a MaterialPageRoute. | [main.dart](../lib/main.dart) |
| Dashboard | Owns selected wallet index, balance visibility and vertical scroll controller. Calls panel for modal sheets and disposes the controller. | [dashboard.dart](../lib/widgets/dashboard.dart) |
| WalletCard | Renders a fixture by index and receives active, visible and onTap. It depends on the wallets list. | [dashboard.dart](../lib/widgets/dashboard.dart) |
| ActivityTile | Formats one Entry and delegates taps to the parent. Used on Home and Activity. | [wallet.dart](../lib/widgets/wallet.dart) |
| Activity and Receipt | Activity owns the All, Incoming or Outgoing filter. Receipt receives the selected Entry. Frame supplies the secondary page layout. | [main.dart](../lib/main.dart) |
| Entry, entries and money | Define six transactions and naira formatting. | [demo.dart](../lib/demo.dart) |

The floating bar belongs to the dashboard. Home scrolls back to the top, Wallets and Me open sheets, and Activity pushes a page. There are no persistent tab stacks. Popping Receipt reveals the existing Activity state. Reopening Activity from Home creates a new filter set to All.

## Read a concrete data path

1. Home displays the first three elements of entries in source order. Activity uses the full list. Dates are display strings, so changing fixture order changes what appears recent.
2. Tomi Cole has a positive integer amount of 4200000 kobo. The list adds a plus sign. Receipt formats the same value as ₦42,000.00 and labels it Incoming.
3. Negative values use a Unicode minus. Activity treats a zero as outgoing while Insights excludes zero from both totals. Avoid zero fixtures until that rule is decided.
4. Insights sums all six entries. The current totals are ₦42,000.00 incoming, ₦43,750.50 outgoing and −₦1,750.50 net. They do not determine the displayed wallet balance.

### Wallet boundaries

Wallet records hold formatted strings, currency codes, display symbols, masked suffixes and accent colors. Selection updates the large balance and action sheets. The feed and Insights always refer to NGN. Masking hides the large balance, every card amount and Insights totals. Individual activity and receipt amounts remain visible.

The conversion preview indexes a fixed rate list in wallet order. Keep both lists aligned if adding a wallet. These values are illustrative. Send opens a recipient preview. Add money and Receive show masked details. None of these actions updates balances.

### Extension points

- **New transaction.** Add a fictional Entry in display order. Update totals, screenshots and tests that depend on the first three rows. Use integer kobo for amounts and format at display time.
- **New route.** Follow the Home callback and Activity pattern. Reuse Frame for a standard page, or extract it to a shared file after checking pending PRs. Keep navigation out of leaf tiles.
- **New action.** Dashboard.action currently branches on English labels and falls back to funding details. Add explicit handling when changing labels. Prefer typed action IDs before introducing localization.
- **New currency.** Move code, numeric minor units, precision and sample conversion metadata into one model before calculating with wallet values. The money helper only formats NGN.

## Design reference

[Dark wallet](dark.png) · [Light wallet](home.png) · [Activity](activity.png) · [Receipt](details.png)

Keep the balance centred, wallet cards horizontally scrollable and primary actions labeled. Use the existing Material color scheme rather than repeating the palette in each new widget.

| Token | Light | Dark |
| --- | --- | --- |
| Surface | #F8F9FA | #0D0F10 |
| Container | #FFFFFF | #191C1E |
| Main text | #141619 | #F6F7F8 |
| Theme primary | #426414 | #C8F560 |
| Outline variant | #DFE2E4 | #303337 |

- The fixed lime accent (#C8F560) uses dark foregrounds. Keep light-theme link text dark enough to read.
- The bundled Plus Jakarta Sans family is registered as Jakarta. Retain its [OFL license](../assets/fonts/OFL.txt). The dashboard uses Lucide icons and the transaction fixtures use Material icons.
- Dashboard and Frame cap content width at 560 logical pixels. The dashboard reserves bottom space for the floating bar. Check the final row remains reachable when changing that bar or scaling text.
- Use original visuals, mock identities and masked values in shared captures. Keep private design references out of Git.
