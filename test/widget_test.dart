import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_1_calculator/main.dart';

void main() {
  testWidgets('adds two numbers and displays the result', (tester) async {
    await tester.pumpWidget(const CalculatorApp());

    await tester.tap(find.text('8'));
    await tester.tap(find.text('+'));
    await tester.tap(find.text('4'));
    await tester.tap(find.text('='));
    await tester.pumpAndSettle();

    expect(find.text('12'), findsOneWidget);
  });
}
