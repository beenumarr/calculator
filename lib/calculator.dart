class Calculator {
  String _display = '0';
  double? _first;
  String? _operator;
  bool _shouldReset = false;

  String get display => _display;

  void inputDigit(String d) {
    if (_display == 'Error') clear();
    if (_shouldReset) {
      _display = d;
      _shouldReset = false;
      return;
    }
    if (_display == '0') {
      _display = d;
    } else {
      _display = '$_display$d';
    }
  }

  void inputDot() {
    if (_display == 'Error') clear();
    if (_shouldReset) {
      _display = '0.';
      _shouldReset = false;
      return;
    }
    if (!_display.contains('.')) {
      _display = '$_display.';
    }
  }

  void setOperator(String op) {
    if (_display == 'Error') return;
    if (_first == null) {
      _first = double.tryParse(_display) ?? 0.0;
    } else if (!_shouldReset) {
      _compute();
    }
    _operator = op;
    _shouldReset = true;
  }

  void _compute() {
    if (_operator == null || _first == null) return;
    final second = double.tryParse(_display) ?? 0.0;
    double result;
    switch (_operator) {
      case '+':
        result = _first! + second;
        break;
      case '-':
        result = _first! - second;
        break;
      case '×':
        result = _first! * second;
        break;
      case '÷':
        if (second == 0.0) {
          _display = 'Error';
          _first = null;
          _operator = null;
          _shouldReset = true;
          return;
        }
        result = _first! / second;
        break;
      default:
        return;
    }
    _display = _format(result);
    _first = result;
    _operator = null;
    _shouldReset = true;
  }

  void evaluate() {
    if (_display == 'Error') return;
    if (_operator != null && _first != null) {
      _compute();
    }
  }

  void clear() {
    _display = '0';
    _first = null;
    _operator = null;
    _shouldReset = false;
  }

  void percent() {
    if (_display == 'Error') return;
    final v = double.tryParse(_display) ?? 0.0;
    _display = _format(v / 100.0);
  }

  void toggleSign() {
    if (_display == 'Error') return;
    if (_display.startsWith('-')) {
      _display = _display.substring(1);
    } else if (_display != '0') {
      _display = '-$_display';
    }
  }

  String _format(double v) {
    if (v == v.toInt()) return v.toInt().toString();
    // Limit to 10 significant digits to avoid long doubles
    return double.parse(v.toStringAsPrecision(12)).toString();
  }
}
