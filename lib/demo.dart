import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

final _naira = NumberFormat('#,##0.00', 'en_NG');
String money(int kobo) =>
    '${kobo < 0 ? '−' : ''}₦${_naira.format(kobo.abs() / 100)}';

class Entry {
  const Entry(
    this.title,
    this.category,
    this.date,
    this.kobo,
    this.icon,
    this.reference,
  );
  final String title, category, date, reference;
  final int kobo;
  final IconData icon;
}

const entries = [
  Entry(
    'Airtime top-up',
    'Mobile',
    '12 Dec 2026',
    -150000,
    Icons.phone_android_rounded,
    'KBT-1024',
  ),
  Entry(
    'Tomi Cole',
    'Transfer',
    '11 Dec 2026',
    4200000,
    Icons.south_west_rounded,
    'KBT-1025',
  ),
  Entry(
    'Electricity',
    'Bills',
    '10 Dec 2026',
    -1250000,
    Icons.bolt_rounded,
    'KBT-1026',
  ),
  Entry(
    'Market Square',
    'Shopping',
    '09 Dec 2026',
    -825050,
    Icons.shopping_bag_outlined,
    'KBT-1027',
  ),
  Entry(
    'Data bundle',
    'Mobile',
    '08 Dec 2026',
    -350000,
    Icons.wifi_rounded,
    'KBT-1028',
  ),
  Entry(
    'Ada Lane',
    'Transfer',
    '07 Dec 2026',
    -1800000,
    Icons.north_east_rounded,
    'KBT-1029',
  ),
];
