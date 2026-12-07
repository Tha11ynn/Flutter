enum CalculatorOperation { add, subtract, multiply, divide }

class Calculator {
  String _display = '0';
  double? _leftOperand;
  CalculatorOperation? _operation;
  bool _replaceDisplay = false;
  bool _hasError = false;

  String get display => _display;
  bool get hasError => _hasError;

  void inputDigit(int digit) {
    if (digit < 0 || digit > 9) {
      throw ArgumentError.value(digit, 'digit', 'Must be between 0 and 9.');
    }

    if (_hasError) clear();
    if (_replaceDisplay) {
      _display = '0';
      _replaceDisplay = false;
    }

    if (_display == '0') {
      _display = '$digit';
    } else {
      _display += '$digit';
    }
  }

  void inputDecimal() {
    if (_hasError) clear();
    if (_replaceDisplay) {
      _display = '0';
      _replaceDisplay = false;
    }
    if (!_display.contains('.')) _display += '.';
  }

  void setOperation(CalculatorOperation operation) {
    if (_hasError) clear();

    final current = double.parse(_display);
    if (_operation != null && !_replaceDisplay) {
      final result = _calculate(_leftOperand!, current, _operation!);
      if (result == null) {
        _setError();
        return;
      }
      _leftOperand = result;
      _display = _format(result);
    } else {
      _leftOperand = current;
    }

    _operation = operation;
    _replaceDisplay = true;
  }

  void calculate() {
    if (_operation == null || _leftOperand == null) return;

    final result = _calculate(
      _leftOperand!,
      double.parse(_display),
      _operation!,
    );
    if (result == null) {
      _setError();
      return;
    }

    _display = _format(result);
    _leftOperand = null;
    _operation = null;
    _replaceDisplay = true;
  }

  void toggleSign() {
    if (_hasError) clear();
    if (double.parse(_display) == 0) return;
    _display = _display.startsWith('-')
        ? _display.substring(1)
        : '-$_display';
  }

  void applyPercent() {
    if (_hasError) clear();
    _display = _format(double.parse(_display) / 100);
    _replaceDisplay = _operation == null;
  }

  void backspace() {
    if (_hasError || _replaceDisplay) {
      clear();
      return;
    }

    final shortened = _display.substring(0, _display.length - 1);
    _display = shortened.isEmpty || shortened == '-' ? '0' : shortened;
  }

  void clear() {
    _display = '0';
    _leftOperand = null;
    _operation = null;
    _replaceDisplay = false;
    _hasError = false;
  }

  double? _calculate(
    double left,
    double right,
    CalculatorOperation operation,
  ) {
    final result = switch (operation) {
      CalculatorOperation.add => left + right,
      CalculatorOperation.subtract => left - right,
      CalculatorOperation.multiply => left * right,
      CalculatorOperation.divide => right == 0 ? null : left / right,
    };
    return result?.isFinite == false ? null : result;
  }

  void _setError() {
    _display = 'Error';
    _leftOperand = null;
    _operation = null;
    _replaceDisplay = true;
    _hasError = true;
  }

  String _format(double value) {
    if (value == 0) return '0';
    return value
        .toStringAsFixed(8)
        .replaceFirst(RegExp(r'\.?0+$'), '');
  }
}
