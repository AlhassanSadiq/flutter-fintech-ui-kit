import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kobo_ui/main.dart';
import 'package:kobo_ui/demo.dart';

void main() {
  test('formats kobo with two decimal places', () {
    expect(money(1), '₦0.01');
    expect(money(-825050), '−₦8,250.50');
  });
  testWidgets('balance privacy and theme toggle', (t) async {
    await t.pumpWidget(const KoboApp());
    expect(find.text('₦284,650.50'), findsNWidgets(2));
    await t.tap(find.byTooltip('Hide balance'));
    await t.pumpAndSettle();
    expect(find.text('₦284,650.50'), findsNothing);
    await t.tap(find.byTooltip('Switch theme'));
    await t.pumpAndSettle();
    expect(Theme.of(t.element(find.byType(Home))).brightness, Brightness.dark);
  });
  testWidgets('filter incoming activity and inspect a receipt', (t) async {
    await t.pumpWidget(const KoboApp());
    await t.drag(find.byType(ListView), const Offset(0, -230));
    await t.pumpAndSettle();
    await t.tap(find.text('View all'));
    await t.pumpAndSettle();
    await t.tap(find.text('Incoming'));
    await t.pumpAndSettle();
    expect(find.text('Electricity'), findsNothing);
    await t.tap(find.text('Tomi Cole'));
    await t.pumpAndSettle();
    expect(find.text('Completed'), findsOneWidget);
    expect(find.text('₦42,000.00'), findsOneWidget);
  });
  testWidgets('filter outgoing activity and return from a receipt', (t) async {
    await t.pumpWidget(const KoboApp());
    await t.drag(find.byType(ListView), const Offset(0, -230));
    await t.pumpAndSettle();
    await t.tap(find.text('View all'));
    await t.pumpAndSettle();
    await t.tap(find.text('Outgoing'));
    await t.pumpAndSettle();
    expect(find.text('Electricity'), findsOneWidget);
    expect(find.text('Tomi Cole'), findsNothing);
    await t.tap(find.text('Electricity'));
    await t.pumpAndSettle();
    expect(find.text('−₦12,500.00'), findsOneWidget);
    await t.pageBack();
    await t.pumpAndSettle();
    expect(find.text('Electricity'), findsOneWidget);
    expect(find.text('Tomi Cole'), findsNothing);
    expect(
      t
          .widget<ChoiceChip>(find.widgetWithText(ChoiceChip, 'Outgoing'))
          .selected,
      isTrue,
    );
    await t.tap(find.text('All'));
    await t.pumpAndSettle();
    expect(find.text('Tomi Cole'), findsOneWidget);
  });
  testWidgets('switch currency and mask all wallet values on a narrow screen', (
    t,
  ) async {
    await t.binding.setSurfaceSize(const Size(320, 700));
    addTearDown(() => t.binding.setSurfaceSize(null));
    await t.pumpWidget(const KoboApp());
    await t.tap(find.text('NGN balance'));
    await t.pumpAndSettle();
    await t.tap(find.text('USD'));
    await t.pumpAndSettle();
    expect(find.text('USD balance'), findsOneWidget);
    await t.tap(find.byTooltip('Hide balance'));
    await t.pumpAndSettle();
    expect(find.text(r'$1,250.00'), findsNothing);
    expect(find.text('₦284,650.50'), findsNothing);
    expect(find.text('£620.00'), findsNothing);
  });
  testWidgets('receipt shows reference and confirms copy', (t) async {
    await t.binding.setSurfaceSize(const Size(320, 700));
    addTearDown(() => t.binding.setSurfaceSize(null));
    await t.pumpWidget(const KoboApp());
    await t.tap(find.text('View all'));
    await t.pumpAndSettle();
    await t.tap(find.text('Tomi Cole'));
    await t.pumpAndSettle();
    expect(find.text('Reference'), findsOneWidget);
    expect(find.text('KBT-1025'), findsOneWidget);
    await t.tap(find.byTooltip('Copy reference'));
    await t.pumpAndSettle();
    expect(find.text('Reference copied'), findsOneWidget);
  });
}
