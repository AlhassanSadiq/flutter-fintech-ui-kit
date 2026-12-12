import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'demo.dart';
import 'widgets/dashboard.dart';
import 'widgets/wallet.dart';

void main() => runApp(const KoboApp());

class KoboApp extends StatefulWidget {
  const KoboApp({super.key});
  @override
  State<KoboApp> createState() => _KoboAppState();
}

class _KoboAppState extends State<KoboApp> {
  ThemeMode mode = ThemeMode.system;
  @override
  Widget build(BuildContext context) {
    ThemeData theme(Brightness b) {
      final dark = b == Brightness.dark;
      final scheme =
          ColorScheme.fromSeed(
            seedColor: const Color(0xff8caf39),
            brightness: b,
          ).copyWith(
            surface: Color(dark ? 0xff0d0f10 : 0xfff8f9fa),
            onSurface: Color(dark ? 0xfff6f7f8 : 0xff141619),
            primary: Color(dark ? 0xffc8f560 : 0xff426414),
            outlineVariant: Color(dark ? 0xff303337 : 0xffdfe2e4),
            surfaceContainer: Color(dark ? 0xff191c1e : 0xffffffff),
          );
      return ThemeData(
        fontFamily: 'Jakarta',
        colorScheme: scheme,
        scaffoldBackgroundColor: scheme.surface,
        appBarTheme: AppBarTheme(backgroundColor: scheme.surface),
      );
    }

    return MaterialApp(
      title: 'Kobo UI',
      debugShowCheckedModeBanner: false,
      theme: theme(Brightness.light),
      darkTheme: theme(Brightness.dark),
      themeMode: mode,
      home: Home(
        toggle: (dark) =>
            setState(() => mode = dark ? ThemeMode.light : ThemeMode.dark),
      ),
    );
  }
}

class Home extends StatefulWidget {
  const Home({super.key, required this.toggle});
  final ValueChanged<bool> toggle;
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) => Dashboard(
    toggleTheme: () =>
        widget.toggle(Theme.of(context).brightness == Brightness.dark),
    showActivity: () => open(context, const Activity()),
    openRecord: (entry) => open(context, Receipt(entry: entry)),
  );
}

void open(BuildContext context, Widget page) =>
    Navigator.push(context, MaterialPageRoute<void>(builder: (_) => page));
Widget tile(BuildContext context, Entry item) => ActivityTile(
  entry: item,
  onTap: () => open(context, Receipt(entry: item)),
);

class Activity extends StatefulWidget {
  const Activity({super.key});
  @override
  State<Activity> createState() => _ActivityState();
}

class _ActivityState extends State<Activity> {
  String filter = 'All';
  @override
  Widget build(BuildContext context) => Frame(
    title: 'Activity',
    children: [
      Wrap(
        spacing: 8,
        children: [
          for (final label in ['All', 'Incoming', 'Outgoing'])
            ChoiceChip(
              label: Text(label),
              selected: filter == label,
              onSelected: (_) => setState(() => filter = label),
            ),
        ],
      ),
      const SizedBox(height: 14),
      for (final item in entries)
        if (filter == 'All' || (filter == 'Incoming') == (item.kobo > 0))
          tile(context, item),
    ],
  );
}

class Receipt extends StatelessWidget {
  const Receipt({super.key, required this.entry});
  final Entry entry;
  @override
  Widget build(BuildContext context) => Frame(
    title: 'Transaction details',
    children: [
      const SizedBox(height: 24),
      Center(
        child: CircleAvatar(radius: 32, child: Icon(entry.icon, size: 30)),
      ),
      const SizedBox(height: 18),
      Text(
        entry.title,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.titleLarge,
      ),
      Text(
        money(entry.kobo),
        textAlign: TextAlign.center,
        style: Theme.of(
          context,
        ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 30),
      Card.outlined(
        child: Column(
          children: [
            for (final row in [
              ('Status', 'Completed'),
              ('Date', entry.date),
              ('Category', entry.category),
              ('Direction', entry.kobo > 0 ? 'Incoming' : 'Outgoing'),
              ('Reference', entry.reference),
            ])
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    if (row.$1 == 'Reference') ...[
                      Text(row.$1),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          row.$2,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      CopyReferenceButton(reference: row.$2),
                    ] else ...[
                      Expanded(child: Text(row.$1)),
                      Flexible(
                        child: Text(
                          row.$2,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
          ],
        ),
      ),
    ],
  );
}

class CopyReferenceButton extends StatelessWidget {
  const CopyReferenceButton({super.key, required this.reference});
  final String reference;
  @override
  Widget build(BuildContext context) => IconButton(
    onPressed: () {
      Clipboard.setData(ClipboardData(text: reference));
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Reference copied')));
    },
    tooltip: 'Copy reference',
    icon: const Icon(Icons.content_copy, size: 20),
  );
}

class Frame extends StatelessWidget {
  const Frame({
    super.key,
    required this.title,
    required this.children,
    this.action,
  });
  final String title;
  final List<Widget> children;
  final Widget? action;
  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Column(
            children: [
              AppBar(
                primary: false,
                title: Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                centerTitle: false,
                actions: [?action],
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    ...children,
                    const SizedBox(height: 24),
                    const Text(
                      'KOBO UI   /   DEMO DATA ONLY',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 11, letterSpacing: 1.4),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
