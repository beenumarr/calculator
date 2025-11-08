import 'package:flutter_test/flutter_test.dart';
import 'package:calculator/calculator.dart';

void main() {
  test('addition works', () {
    final c = Calculator();
    c.inputDigit('1');
    c.inputDigit('2'); // 12
    c.setOperator('+');
    c.inputDigit('3');
    c.evaluate();
    expect(c.display, '15');
  });

  test('decimal and subtraction', () {
    final c = Calculator();
    c.inputDigit('5');
    c.inputDot();
    c.inputDigit('5'); // 5.5
    c.setOperator('-');
    c.inputDigit('2');
    c.inputDot();
    c.inputDigit('0'); // 2.0
    c.evaluate();
    expect(c.display, '3.5');
  });

  test('chaining multiplication', () {
    final c = Calculator();
    c.inputDigit('2');
    c.setOperator('×');
    c.inputDigit('3');
    c.setOperator('×'); // should compute 2×3
    c.inputDigit('4');
    c.evaluate();
    expect(c.display, '24');
  });

  test('divide by zero shows Error', () {
    final c = Calculator();
    c.inputDigit('9');
    c.setOperator('÷');
    c.inputDigit('0');
    c.evaluate();
    expect(c.display, 'Error');
  });
}
