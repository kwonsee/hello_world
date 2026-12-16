import 'package:flutter_test/flutter_test.dart';
import 'package:hello_world/main.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('shows the home page and increments the count',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.widgetWithText(AppBar, 'Home'), findsOneWidget);
    expect(find.text('0'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    expect(find.text('1'), findsOneWidget);
  });
}
