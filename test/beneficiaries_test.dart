import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kobo_ui/demo.dart';
import 'package:kobo_ui/main.dart';
import 'package:kobo_ui/screens/beneficiaries.dart';

void main() {
  testWidgets('search filters beneficiaries and clearing restores them', (
    t,
  ) async {
    await t.pumpWidget(const KoboApp());
    await t.tap(find.text('NGN balance'));
    await t.pumpAndSettle();
    await t.tap(find.text('USD'));
    await t.pumpAndSettle();
    expect(find.text('USD balance'), findsOneWidget);
    await t.tap(find.text('Send'));
    await t.pumpAndSettle();
    expect(find.text('Beneficiaries'), findsOneWidget);
    for (final person in beneficiaries) {
      expect(find.text(person.name), findsOneWidget);
    }

    await t.enterText(find.byType(TextField), 'zainab');
    await t.pumpAndSettle();
    expect(find.text('Zainab Musa'), findsOneWidget);
    expect(find.text('Amina Bello'), findsNothing);
    expect(find.text('Chinedu Okafor'), findsNothing);

    await t.tap(find.byTooltip('Clear search'));
    await t.pumpAndSettle();
    for (final person in beneficiaries) {
      expect(find.text(person.name), findsOneWidget);
    }
    expect(find.text('zainab'), findsNothing);

    await t.pageBack();
    await t.pumpAndSettle();
    expect(find.text('Beneficiaries'), findsNothing);
    expect(find.text('Amina Bello'), findsNothing);
    expect(find.text('USD balance'), findsOneWidget);
    expect(find.text(r'$1,250.00'), findsWidgets);
  });

  testWidgets('empty state appears and clearing restores the list', (t) async {
    await t.pumpWidget(
      MaterialApp(
        theme: koboTheme(Brightness.light),
        home: const Beneficiaries(),
      ),
    );
    await t.enterText(find.byType(TextField), 'nobody');
    await t.pumpAndSettle();
    expect(find.text('No beneficiaries found'), findsOneWidget);
    expect(find.text('Amina Bello'), findsNothing);

    await t.tap(find.byTooltip('Clear search'));
    await t.pumpAndSettle();
    expect(find.text('No beneficiaries found'), findsNothing);
    expect(find.text('Amina Bello'), findsOneWidget);
  });

  for (final brightness in Brightness.values) {
    for (final width in [320.0, 390.0]) {
      testWidgets(
        'beneficiaries fits ${width.toInt()}px in ${brightness.name}',
        (t) async {
          await t.binding.setSurfaceSize(Size(width, 700));
          addTearDown(() => t.binding.setSurfaceSize(null));
          await t.pumpWidget(
            MaterialApp(
              theme: koboTheme(brightness),
              home: MediaQuery(
                data: MediaQueryData(
                  size: Size(width, 700),
                  textScaler: const TextScaler.linear(1.6),
                ),
                child: const Beneficiaries(),
              ),
            ),
          );
          await t.pumpAndSettle();
          expect(t.takeException(), isNull);
          expect(find.text('Amina Bello'), findsOneWidget);
        },
      );
    }
  }
}
