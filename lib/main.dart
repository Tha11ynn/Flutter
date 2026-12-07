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
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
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
  final Calculator _calculator = Calculator();

  void _update(VoidCallback action) {
    setState(action);
  }

  Widget _keyRow(List<_CalculatorKey> keys) {
    return Expanded(
      child: Row(
        children: [
          for (final key in keys)
            Expanded(
              flex: key.flex,
              child: Padding(
                padding: const EdgeInsets.all(5),
                child: FilledButton(
                  onPressed: key.onPressed,
                  style: FilledButton.styleFrom(
                    backgroundColor: key.isOperator
                        ? Theme.of(context).colorScheme.primary
                        : Theme.of(context).colorScheme.surfaceContainerHigh,
                    foregroundColor: key.isOperator
                        ? Theme.of(context).colorScheme.onPrimary
                        : Theme.of(context).colorScheme.onSurface,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  child: Text(
                    key.label,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  _CalculatorKey _digitKey(int digit) => _CalculatorKey(
        '$digit',
        () => _update(() => _calculator.inputDigit(digit)),
      );

  _CalculatorKey _operationKey(
    String label,
    CalculatorOperation operation,
  ) =>
      _CalculatorKey(
        label,
        () => _update(() => _calculator.setOperation(operation)),
        isOperator: true,
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calculator'), centerTitle: true),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 20),
          child: Column(
            children: [
              Expanded(
                flex: 2,
                child: Container(
                  alignment: Alignment.bottomRight,
                  padding: const EdgeInsets.all(24),
                  width: double.infinity,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerRight,
                    child: Text(
                      _calculator.display,
                      key: const ValueKey('calculator-display'),
                      textAlign: TextAlign.right,
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(
                            fontWeight: FontWeight.w300,
                          ),
                    ),
                  ),
                ),
              ),
              _keyRow([
                _CalculatorKey('AC', () => _update(_calculator.clear)),
                _CalculatorKey('+/-', () => _update(_calculator.toggleSign)),
                _CalculatorKey('%', () => _update(_calculator.applyPercent)),
                _operationKey('÷', CalculatorOperation.divide),
              ]),
              _keyRow([
                _digitKey(7),
                _digitKey(8),
                _digitKey(9),
                _operationKey('×', CalculatorOperation.multiply),
              ]),
              _keyRow([
                _digitKey(4),
                _digitKey(5),
                _digitKey(6),
                _operationKey('−', CalculatorOperation.subtract),
              ]),
              _keyRow([
                _digitKey(1),
                _digitKey(2),
                _digitKey(3),
                _operationKey('+', CalculatorOperation.add),
              ]),
              _keyRow([
                _CalculatorKey(
                  '0',
                  () => _update(() => _calculator.inputDigit(0)),
                  flex: 2,
                ),
                _CalculatorKey('.', () => _update(_calculator.inputDecimal)),
                _CalculatorKey(
                  '=',
                  () => _update(_calculator.calculate),
                  isOperator: true,
                ),
              ]),
            ],
          ),
        ),
      ),
    );
  }
}

class _CalculatorKey {
  const _CalculatorKey(
    this.label,
    this.onPressed, {
    this.flex = 1,
    this.isOperator = false,
  });

  final String label;
  final VoidCallback onPressed;
  final int flex;
  final bool isOperator;
}
