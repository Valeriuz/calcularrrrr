import 'dart:io';

class CalculatorView {
  void showMenu() {
    print('\n=== CALCULADORA ===');
    print('1. Sumar');
    print('2. Restar');
    print('3. Multiplicar');
    print('4. Dividir');
    print('5. Salir');
    print('===================');
    print('Seleccione una opción (1-5): ');
  }

  void showResult(double result) {
    print('\nResultado: $result');
  }

  void showError(String message) {
    print('\nError: $message');
  }

  void showMessage(String message) {
    print(message);
  }

  double getNumber(String prompt) {
    stdout.write(prompt);
    String input = stdin.readLineSync() ?? '0';
    return double.tryParse(input) ?? 0;
  }
}
