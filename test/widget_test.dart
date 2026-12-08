
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kitu_bitu_ai/main.dart';

void main() {
  testWidgets('Kitu-Bitu opens language selection screen',
      (WidgetTester tester) async {
    await tester.pumpWidget(const KituBituApp());

    expect(find.text('Kitu Bitu'), findsOneWidget);
    expect(find.text('Choose your language'), findsOneWidget);
    expect(find.text('Select Language'), findsOneWidget);

    final dropdown = find.byType(DropdownButton<String>);

    await tester.ensureVisible(dropdown);
    await tester.pumpAndSettle();

    await tester.tap(dropdown);
    await tester.pumpAndSettle();

    expect(find.text('हिंदी'), findsOneWidget);
    expect(find.text('English'), findsOneWidget);
    expect(find.text('ଓଡ଼ିଆ'), findsOneWidget);
  });
}
