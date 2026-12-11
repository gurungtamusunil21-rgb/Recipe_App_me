import 'package:flutter_test/flutter_test.dart';
import 'package:recipe_app/main.dart';

void main() {
  testWidgets('dashboard renders demo finance content', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const FintechApp());

    expect(find.text('Good morning'), findsOneWidget);
    expect(find.text('\$12,486.50'), findsOneWidget);
    expect(find.text('Recent transactions'), findsOneWidget);
  });

  testWidgets('navigation opens stats page', (WidgetTester tester) async {
    await tester.pumpWidget(const FintechApp());

    await tester.tap(find.text('Stats'));
    await tester.pump();

    expect(find.text('Spending overview'), findsOneWidget);
  });
}
