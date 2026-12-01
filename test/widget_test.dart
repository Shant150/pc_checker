import 'package:flutter_test/flutter_test.dart';

import 'package:pc_checker/main.dart';

void main() {
  testWidgets('app opens on the My PC page', (WidgetTester tester) async {
    await tester.pumpWidget(const PcCheckerApp());

    expect(find.text('My PC'), findsOneWidget);
    expect(find.text('CPU model'), findsOneWidget);
    expect(find.text('NEXT'), findsOneWidget);
  });

  testWidgets('NEXT without choices shows a warning', (tester) async {
    await tester.pumpWidget(const PcCheckerApp());

    await tester.tap(find.text('NEXT'));
    await tester.pump();

    expect(find.text('Please choose all of your PC specs'), findsOneWidget);
  });
}
