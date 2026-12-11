import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:cyberino/main.dart';

void main() {
  testWidgets('Cyberino login screen smoke test', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final preferences = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      CyberinoApp(
        preferences: preferences,
        initialRoute: '/login',
      ),
    );

    expect(find.text('CYBERINO'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
  });
}