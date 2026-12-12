import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

final _naira = NumberFormat('#,##0.00', 'en_NG');
String money(int kobo) =>
    '${kobo < 0 ? '−' : ''}₦${_naira.format(kobo.abs() / 100)}';

class Entry {
  const Entry(this.title, this.category, this.date, this.kobo, this.icon);
  final String title, category, date;
  final int kobo;
  final IconData icon;
}

class Beneficiary {
  const Beneficiary(this.name, this.bank, this.maskedAccount);
  final String name, bank, maskedAccount;

  String get initials {
    final parts = name.split(' ');
    return parts.length > 1 ? '${parts.first[0]}${parts.last[0]}' : name[0];
  }
}

const beneficiaries = [
  Beneficiary('Amina Bello', 'Greenline Bank', '•••• •••• 4821'),
  Beneficiary('Chinedu Okafor', 'Sahel Trust Bank', '•••• •••• 0937'),
  Beneficiary('Zainab Musa', 'Coastal Union Bank', '•••• •••• 7614'),
];

const entries = [
  Entry(
    'Airtime top-up',
    'Mobile',
    '12 Dec 2026',
    -150000,
    Icons.phone_android_rounded,
  ),
  Entry(
    'Tomi Cole',
    'Transfer',
    '11 Dec 2026',
    4200000,
    Icons.south_west_rounded,
  ),
  Entry('Electricity', 'Bills', '10 Dec 2026', -1250000, Icons.bolt_rounded),
  Entry(
    'Market Square',
    'Shopping',
    '09 Dec 2026',
    -825050,
    Icons.shopping_bag_outlined,
  ),
  Entry('Data bundle', 'Mobile', '08 Dec 2026', -350000, Icons.wifi_rounded),
  Entry(
    'Ada Lane',
    'Transfer',
    '07 Dec 2026',
    -1800000,
    Icons.north_east_rounded,
  ),
];
