import 'package:flutter/material.dart';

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
