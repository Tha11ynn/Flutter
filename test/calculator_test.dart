import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_1_calculator/calculator.dart';

void main() {
  group('Calculator', () {
    test('calculates addition and chained operations', () {
      final calculator = Calculator();
      calculator.inputDigit(8);
      calculator.setOperation(CalculatorOperation.add);
      calculator.inputDigit(4);
      calculator.calculate();

      expect(calculator.display, '12');

      calculator.setOperation(CalculatorOperation.multiply);
      calculator.inputDigit(2);
      calculator.calculate();

      expect(calculator.display, '24');
    });

    test('calculates subtraction, multiplication, and division', () {
      final calculator = Calculator();
      calculator.inputDigit(8);
      calculator.setOperation(CalculatorOperation.subtract);
      calculator.inputDigit(3);
      calculator.calculate();

      expect(calculator.display, '5');

      calculator.setOperation(CalculatorOperation.divide);
      calculator.inputDigit(2);
      calculator.calculate();

      expect(calculator.display, '2.5');

      calculator.setOperation(CalculatorOperation.multiply);
      calculator.inputDigit(4);
      calculator.calculate();

      expect(calculator.display, '10');
    });

    test('handles decimal input and division by zero', () {
      final calculator = Calculator();
      calculator.inputDigit(7);
      calculator.inputDecimal();
      calculator.inputDigit(5);
      calculator.setOperation(CalculatorOperation.divide);
      calculator.inputDigit(0);
      calculator.calculate();

      expect(calculator.display, 'Error');
      expect(calculator.hasError, isTrue);

      calculator.inputDigit(6);
      expect(calculator.display, '6');
      expect(calculator.hasError, isFalse);
    });
  });
}
