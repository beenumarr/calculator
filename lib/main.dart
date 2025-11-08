import 'package:flutter/material.dart';
import 'calculator.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const CalculatorPage(),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final Calculator _calc = Calculator();

  void _onButtonPressed(String value) {
    setState(() {
      if (RegExp(r'^[0-9]$').hasMatch(value)) {
        _calc.inputDigit(value);
      } else if (value == '.') {
        _calc.inputDot();
      } else if (value == 'C') {
        _calc.clear();
      } else if (value == '+/-') {
        _calc.toggleSign();
      } else if (value == '%') {
        _calc.percent();
      } else if (value == '=') {
        _calc.evaluate();
      } else {
        // operators
        _calc.setOperator(value);
      }
    });
  }

  Widget _buildButton(String label,
      {Color? bgColor, Color? textColor, double flex = 1}) {
    return Expanded(
      flex: flex.toInt(),
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: bgColor ?? Colors.grey[900],
            padding: const EdgeInsets.all(20),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          onPressed: () => _onButtonPressed(label),
          child: Text(label, style: TextStyle(fontSize: 24, color: textColor ?? Colors.white)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final display = _calc.display;
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                alignment: Alignment.bottomRight,
                child: Text(
                  display,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.right,
                  style: const TextStyle(color: Colors.white, fontSize: 56, fontWeight: FontWeight.w300),
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.only(bottom: 24),
              child: Column(
                children: [
                  Row(children: [
                    _buildButton('C', bgColor: Colors.grey, textColor: Colors.black),
                    _buildButton('+/-', bgColor: Colors.grey, textColor: Colors.black),
                    _buildButton('%', bgColor: Colors.grey, textColor: Colors.black),
                    _buildButton('÷', bgColor: Colors.orange),
                  ]),
                  Row(children: [
                    _buildButton('7'),
                    _buildButton('8'),
                    _buildButton('9'),
                    _buildButton('×', bgColor: Colors.orange),
                  ]),
                  Row(children: [
                    _buildButton('4'),
                    _buildButton('5'),
                    _buildButton('6'),
                    _buildButton('-', bgColor: Colors.orange),
                  ]),
                  Row(children: [
                    _buildButton('1'),
                    _buildButton('2'),
                    _buildButton('3'),
                    _buildButton('+', bgColor: Colors.orange),
                  ]),
                  Row(children: [
                    _buildButton('0', flex: 2),
                    _buildButton('.'),
                    _buildButton('=', bgColor: Colors.orange),
                  ]),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
