import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lmp_flutter/views/login_view.dart';

void main() {
  testWidgets('LoginView renders', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginView()));
    expect(find.text('设备认证登录'), findsOneWidget);
    expect(find.byType(TextField), findsNWidgets(2));
  });
}

