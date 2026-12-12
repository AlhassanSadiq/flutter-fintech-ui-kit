import 'package:flutter/material.dart';
import 'demo.dart';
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
    ThemeData theme(Brightness b) => ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xff00694e),
        brightness: b,
      ),
    );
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
  bool visible = true;
  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Frame(
      title: 'Kobo',
      action: IconButton(
        tooltip: 'Switch theme',
        onPressed: () => widget.toggle(dark),
        icon: Icon(dark ? Icons.light_mode_outlined : Icons.dark_mode_outlined),
      ),
      children: [
        const Text(
          'Welcome back, Ada',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            letterSpacing: -.7,
          ),
        ),
        const SizedBox(height: 18),
        BalanceCard(
          kobo: 28465050,
          visible: visible,
          onToggle: () => setState(() => visible = !visible),
        ),
        const SizedBox(height: 22),
        Row(
          children: [
            const Expanded(
              child: Text(
                'Recent activity',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
            ),
            TextButton(
              onPressed: () => open(context, const Activity()),
              child: const Text('View all'),
            ),
          ],
        ),
        for (final item in entries.take(3)) tile(context, item),
      ],
    );
  }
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
            ])
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(child: Text(row.$1)),
                    Flexible(
                      child: Text(
                        row.$2,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    ],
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
