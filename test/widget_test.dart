import 'package:flutter_test/flutter_test.dart';
import 'package:lmp_flutter/main.dart';

void main() {
  testWidgets('LmpApp shows login', (WidgetTester tester) async {
    await tester.pumpWidget(const LmpApp());
    await tester.pumpAndSettle();
    expect(find.text('设备认证登录'), findsOneWidget);
  });
}
