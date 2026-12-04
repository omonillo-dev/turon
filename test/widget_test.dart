import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:cholpon/main.dart';

void main() {
  testWidgets('renders app screens on an iPhone-sized viewport', (
    WidgetTester tester,
  ) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(430, 932);
    addTearDown(() {
      tester.view
        ..resetPhysicalSize()
        ..resetDevicePixelRatio();
    });

    await tester.pumpWidget(const LinguaProApp());
    await tester.pumpAndSettle();

    expect(find.text('Bosh Sahifa'), findsOneWidget);

    await tester.tap(find.text('Tibbiyot Nemis Tili (Pflege Deutsch B2)'));
    await tester.pumpAndSettle();
    expect(find.byIcon(CupertinoIcons.chevron_left), findsOneWidget);
    await tester.tap(find.byIcon(CupertinoIcons.chevron_left));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(CupertinoIcons.book));
    await tester.pumpAndSettle();
    expect(find.text('Darsliklar'), findsOneWidget);
    await tester.tap(find.byIcon(CupertinoIcons.chart_bar));
    await tester.pumpAndSettle();
    expect(find.text('Tahlil & Statistika'), findsOneWidget);
    await tester.tap(find.byIcon(CupertinoIcons.person));
    await tester.pumpAndSettle();
    expect(find.text('Foydalanuvchi Profili'), findsOneWidget);
  });
}
