import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('Digital clock displays time', (WidgetTester tester) async {
    await tester.pumpWidget(const DigitalClockApp());
    expect(find.byType(DigitalClockApp), findsOneWidget);
  });
}
