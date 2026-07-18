import 'package:flutter_alog_app/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Number Grid App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the title is visible.
    expect(find.text('Number Grid'), findsOneWidget);
  });
}
