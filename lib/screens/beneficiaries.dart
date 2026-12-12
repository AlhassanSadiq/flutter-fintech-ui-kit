import 'package:flutter/material.dart';
import '../demo.dart';
import '../widgets/frame.dart';

class Beneficiaries extends StatefulWidget {
  const Beneficiaries({super.key});
  @override
  State<Beneficiaries> createState() => _BeneficiariesState();
}

class _BeneficiariesState extends State<Beneficiaries> {
  final _controller = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _clear() {
    _controller.clear();
    setState(() => _query = '');
  }

  @override
  Widget build(BuildContext context) {
    final query = _query.trim().toLowerCase();
    final matches = [
      for (final person in beneficiaries)
        if (person.name.toLowerCase().contains(query)) person,
    ];
    return Frame(
      title: 'Beneficiaries',
      children: [
        TextField(
          controller: _controller,
          textInputAction: TextInputAction.search,
          onChanged: (value) => setState(() => _query = value),
          decoration: InputDecoration(
            labelText: 'Search by name',
            hintText: 'Find a saved beneficiary',
            prefixIcon: const Icon(Icons.search),
            suffixIcon: _query.isEmpty
                ? null
                : IconButton(
                    tooltip: 'Clear search',
                    onPressed: _clear,
                    icon: const Icon(Icons.close),
                  ),
            border: const OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 18),
        if (matches.isEmpty)
          const _EmptyState()
        else
          for (final person in matches)
            Card.outlined(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: CircleAvatar(child: Text(person.initials)),
                title: Text(
                  person.name,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Text('${person.bank}\n${person.maskedAccount}'),
                isThreeLine: true,
              ),
            ),
        const SizedBox(height: 8),
        Text(
          'Fictional contacts for a simulated transfer. No money moves.',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 48),
      child: Column(
        children: [
          Icon(
            Icons.person_search_outlined,
            size: 48,
            color: theme.colorScheme.onSurfaceVariant,
          ),
          const SizedBox(height: 12),
          Text('No beneficiaries found', style: theme.textTheme.titleMedium),
          const SizedBox(height: 4),
          Text(
            'Try a different name.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
