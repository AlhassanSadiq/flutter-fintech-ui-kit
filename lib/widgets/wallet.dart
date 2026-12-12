import 'package:flutter/material.dart';
import '../demo.dart';

class BalanceCard extends StatelessWidget {
  const BalanceCard({
    super.key,
    required this.kobo,
    required this.visible,
    required this.onToggle,
  });
  final int kobo;
  final bool visible;
  final VoidCallback onToggle;
  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      color: const Color(0xff113f34),
      borderRadius: BorderRadius.circular(28),
    ),
    padding: const EdgeInsets.all(22),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Expanded(
              child: Text(
                'Available balance',
                style: TextStyle(color: Colors.white70),
              ),
            ),
            IconButton(
              color: Colors.white,
              tooltip: visible ? 'Hide balance' : 'Show balance',
              onPressed: onToggle,
              icon: Icon(
                visible
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
              ),
            ),
          ],
        ),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            visible ? money(kobo) : '••••••',
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 36,
              letterSpacing: -1.3,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(height: 28),
        const Row(
          children: [
            Icon(
              Icons.account_balance_wallet_outlined,
              color: Color(0xffd6fa84),
            ),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                'Personal wallet',
                style: TextStyle(color: Colors.white),
              ),
            ),
            Text(
              'NGN',
              style: TextStyle(
                color: Color(0xffd6fa84),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

class ActivityTile extends StatelessWidget {
  const ActivityTile({super.key, required this.entry, required this.onTap});
  final Entry entry;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(16),
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        children: [
          CircleAvatar(child: Icon(entry.icon, size: 20)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  entry.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
                Text(entry.date, style: const TextStyle(fontSize: 13)),
              ],
            ),
          ),
          Flexible(
            child: Align(
              alignment: Alignment.centerRight,
              child: Text(
                '${entry.kobo > 0 ? '+' : ''}${money(entry.kobo)}',
                textAlign: TextAlign.end,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: entry.kobo > 0
                      ? Theme.of(context).colorScheme.primary
                      : null,
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
