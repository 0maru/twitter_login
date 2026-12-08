import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:twitter_login_example/main.dart';

void main() {
  testWidgets('Shows both Twitter login buttons', (tester) async {
    await tester.pumpWidget(MyApp());

    for (final version in ['v1.1', 'v2.0']) {
      final button = find.widgetWithText(
        TextButton,
        'use Twitter API $version',
      );
      await tester.scrollUntilVisible(button, 300);
      expect(button, findsOneWidget);
    }
  });
}
