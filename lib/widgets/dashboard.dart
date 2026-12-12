import 'dart:ui' show ImageFilter;
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../demo.dart';
import 'wallet.dart';

const lime = Color(0xffc8f560);
const wallets = [
  (
    code: 'NGN',
    name: 'Naira',
    amount: '₦284,650.50',
    suffix: '4821',
    symbol: '₦',
    color: lime,
  ),
  (
    code: 'USD',
    name: 'US Dollar',
    amount: r'$1,250.00',
    suffix: '7392',
    symbol: r'$',
    color: Color(0xffc9c3ff),
  ),
  (
    code: 'GBP',
    name: 'Pound',
    amount: '£620.00',
    suffix: '6158',
    symbol: '£',
    color: Color(0xff98d6ff),
  ),
];

class Dashboard extends StatefulWidget {
  const Dashboard({
    super.key,
    required this.toggleTheme,
    required this.showActivity,
    required this.openRecord,
    this.openBeneficiaries,
  });
  final VoidCallback toggleTheme, showActivity;
  final VoidCallback? openBeneficiaries;
  final ValueChanged<Entry> openRecord;
  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  bool visible = true;
  int selected = 0;
  final scroll = ScrollController();
  @override
  void dispose() {
    scroll.dispose();
    super.dispose();
  }

  void panel(String title, List<Widget> content) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      useSafeArea: true,
      isScrollControlled: true,
      builder: (ctx) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(22, 0, 22, 26),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(title, style: Theme.of(ctx).textTheme.headlineSmall),
              const SizedBox(height: 16),
              ...content,
              const SizedBox(height: 16),
              const Text(
                'Demo only · No funds move',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void choose(int i) {
    setState(() => selected = i);
    scroll.animateTo(
      0,
      duration: const Duration(milliseconds: 340),
      curve: Curves.easeOut,
    );
  }

  void insights() {
    final incoming = entries
        .where((e) => e.kobo > 0)
        .fold<int>(0, (sum, e) => sum + e.kobo);
    final outgoing = entries
        .where((e) => e.kobo < 0)
        .fold<int>(0, (sum, e) => sum - e.kobo);
    panel('Naira activity', [
      Text('Across ${entries.length} sample transactions'),
      for (final item in [
        ('Money in', incoming),
        ('Money out', outgoing),
        ('Net change', incoming - outgoing),
      ])
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(item.$1),
          trailing: Text(visible ? money(item.$2) : '••••••'),
        ),
    ]);
  }

  void pickWallet() => panel('Choose wallet', [
    for (int i = 0; i < wallets.length; i++)
      ListTile(
        title: Text(wallets[i].name),
        subtitle: Text(wallets[i].code),
        trailing: i == selected ? const Icon(LucideIcons.check) : null,
        onTap: () {
          Navigator.pop(context);
          choose(i);
        },
      ),
  ]);
  void profile() => panel('Ada Lane', [
    const ListTile(
      leading: Icon(LucideIcons.user),
      title: Text('Personal profile'),
      subtitle: Text('Fictional demo account'),
    ),
    ListTile(
      leading: const Icon(LucideIcons.sunMoon),
      title: const Text('Appearance'),
      subtitle: const Text('Switch light and dark themes'),
      onTap: () {
        Navigator.pop(context);
        widget.toggleTheme();
      },
    ),
  ]);
  void action(String label) {
    final w = wallets[selected];
    if (label == 'Send') {
      if (widget.openBeneficiaries != null) {
        widget.openBeneficiaries!();
        return;
      }
      panel('Send from ${w.code}', [
        for (final name in ['Tomi Cole', 'Mira Day'])
          ListTile(
            leading: CircleAvatar(child: Text(name[0])),
            title: Text(name),
            subtitle: const Text('Demo recipient'),
            onTap: () {
              Navigator.pop(context);
              panel('Transfer preview', [
                Text('To $name'),
                Text('From ${w.name} •••• ${w.suffix}'),
                const Text('Amount entry is planned for the transfer release.'),
              ]);
            },
          ),
      ]);
    } else if (label == 'Convert') {
      panel('Currency preview', [
        Text('From ${w.code}'),
        for (final other in wallets)
          if (other != w)
            ListTile(
              leading: Icon(LucideIcons.arrowRightLeft),
              title: Text(other.name),
              subtitle: Text(
                '1 ${w.code} ≈ ${([1, 1500, 1900][selected] / [1, 1500, 1900][wallets.indexOf(other)]).toStringAsPrecision(4)} ${other.code}',
              ),
            ),
        const Text('Illustrative rates only.'),
      ]);
    } else {
      panel(label, [
        ListTile(
          leading: const Icon(LucideIcons.landmark),
          title: Text('${w.name} wallet'),
          subtitle: Text('Ada Lane •••• ${w.suffix}'),
        ),
        Text(
          label == 'Receive'
              ? 'This preview shows masked account details only.'
              : 'Funding preview · Bank transfer to your ${w.code} wallet.',
        ),
      ]);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    final w = wallets[selected];
    final dark = c.brightness == Brightness.dark;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Stack(
              children: [
                ListView(
                  controller: scroll,
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 125),
                  children: [
                    Row(
                      children: [
                        IconButton.filledTonal(
                          onPressed: profile,
                          tooltip: 'Profile',
                          style: IconButton.styleFrom(
                            backgroundColor: c.surfaceContainer,
                            foregroundColor: c.onSurface,
                          ),
                          icon: const Text(
                            'AL',
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ),
                        const Spacer(),
                        IconButton(
                          tooltip: 'Switch theme',
                          onPressed: widget.toggleTheme,
                          icon: Icon(
                            dark ? LucideIcons.sun : LucideIcons.moon,
                            size: 21,
                          ),
                        ),
                        const SizedBox(width: 8),
                        FilledButton.icon(
                          style: FilledButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 14),
                            backgroundColor: lime,
                            foregroundColor: Colors.black,
                          ),
                          onPressed: insights,
                          icon: const Icon(LucideIcons.chartPie, size: 18),
                          label: const Text('Insights'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 26),
                    Center(
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: c.outlineVariant),
                          foregroundColor: c.onSurface,
                        ),
                        onPressed: pickWallet,
                        icon: Text('${w.code} balance'),
                        label: const Icon(LucideIcons.chevronDown, size: 16),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Flexible(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: AnimatedSwitcher(
                              duration: const Duration(milliseconds: 220),
                              child: Text(
                                visible ? w.amount : '••••••',
                                key: ValueKey((selected, visible)),
                                style: const TextStyle(
                                  fontSize: 40,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: -1.8,
                                ),
                              ),
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () => setState(() => visible = !visible),
                          tooltip: visible ? 'Hide balance' : 'Show balance',
                          icon: Icon(
                            visible ? LucideIcons.eye : LucideIcons.eyeOff,
                            size: 21,
                            color: c.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 23),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (final a in [
                          ('Add money', LucideIcons.plus),
                          ('Send', LucideIcons.arrowUpRight),
                          ('Receive', LucideIcons.arrowDownLeft),
                          ('Convert', LucideIcons.refreshCw),
                        ])
                          Expanded(
                            child: InkWell(
                              borderRadius: BorderRadius.circular(22),
                              onTap: () => action(a.$1),
                              child: Column(
                                children: [
                                  Container(
                                    width: 56,
                                    height: 56,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: c.outlineVariant,
                                      ),
                                      color: c.surfaceContainer,
                                    ),
                                    child: Icon(a.$2, size: 25),
                                  ),
                                  const SizedBox(height: 9),
                                  Text(
                                    a.$1,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 26),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          for (int i = 0; i < wallets.length; i++)
                            Padding(
                              padding: const EdgeInsets.only(right: 12),
                              child: WalletCard(
                                index: i,
                                active: selected == i,
                                visible: visible,
                                onTap: () => choose(i),
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'Naira activity',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: widget.showActivity,
                          child: const Text('View all'),
                        ),
                      ],
                    ),
                    for (final item in entries.take(3))
                      ActivityTile(
                        entry: item,
                        onTap: () => widget.openRecord(item),
                      ),
                    const SizedBox(height: 12),
                    const Center(child: Text('Demo data only')),
                  ],
                ),
                Positioned(
                  left: 16,
                  right: 16,
                  bottom: 10,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(40),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(40),
                          border: Border.all(color: c.outlineVariant),
                          color: c.surfaceContainer.withValues(alpha: .9),
                        ),
                        child: Row(
                          children: [
                            for (final nav in [
                              (
                                'Home',
                                LucideIcons.house,
                                () => choose(selected),
                              ),
                              ('Wallets', LucideIcons.wallet, pickWallet),
                              (
                                'Activity',
                                LucideIcons.chartNoAxesCombined,
                                widget.showActivity,
                              ),
                              ('Me', LucideIcons.user, profile),
                            ])
                              Expanded(
                                child: InkWell(
                                  onTap: nav.$3,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 8,
                                    ),
                                    decoration: nav.$1 == 'Home'
                                        ? BoxDecoration(
                                            color: lime,
                                            borderRadius: BorderRadius.circular(
                                              35,
                                            ),
                                          )
                                        : null,
                                    child: Column(
                                      children: [
                                        Icon(
                                          nav.$2,
                                          size: 20,
                                          color: nav.$1 == 'Home'
                                              ? Colors.black
                                              : c.onSurface,
                                        ),
                                        Text(
                                          nav.$1,
                                          style: TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w600,
                                            color: nav.$1 == 'Home'
                                                ? Colors.black
                                                : c.onSurface,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class WalletCard extends StatelessWidget {
  const WalletCard({
    super.key,
    required this.index,
    required this.active,
    required this.visible,
    required this.onTap,
  });
  final int index;
  final bool active, visible;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    final w = wallets[index];
    final c = Theme.of(context).colorScheme;
    return Semantics(
      selected: active,
      button: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Container(
          width: 192,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: c.surfaceContainer,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: active ? c.primary : c.outlineVariant),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 15,
                    backgroundColor: w.color,
                    child: Text(
                      w.symbol,
                      style: const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      w.name,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                  Icon(
                    LucideIcons.arrowUpRight,
                    size: 16,
                    color: c.onSurfaceVariant,
                  ),
                ],
              ),
              const SizedBox(height: 22),
              FittedBox(
                child: Text(
                  visible ? w.amount : '••••••',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -.6,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${w.code}  •••• ${w.suffix}',
                style: TextStyle(color: c.onSurfaceVariant, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
