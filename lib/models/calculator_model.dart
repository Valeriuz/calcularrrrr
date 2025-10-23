class CalculatorModel {
  double _result = 0;

  double get result => _result;

  double add(double a, double b) {
    _result = a + b;
    return _result;
  }

  double subtract(double a, double b) {
    _result = a - b;
    return _result;
  }

  double multiply(double a, double b) {
    _result = a * b;
    return _result;
  }

  double divide(double a, double b) {
    if (b == 0) {
      throw ArgumentError('No se puede dividir por cero');
    }
    _result = a / b;
    return _result;
  }
}
