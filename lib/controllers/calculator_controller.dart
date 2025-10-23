import 'dart:io';
import '../models/calculator_model.dart';
import '../views/calculator_view.dart';

class CalculatorController {
  late CalculatorModel model;
  late CalculatorView view;

  CalculatorController() {
    model = CalculatorModel();
    view = CalculatorView();
  }

  void multiplyNumbers(double a, double b) {
    try {
      double result = model.multiply(a, b);
      view.showResult(result);
    } catch (e) {
      view.showError(e.toString());
    }
  }

  void addNumbers(double a, double b) {
    try {
      double result = model.add(a, b);
      view.showResult(result);
    } catch (e) {
      view.showError(e.toString());
    }
  }

  void subtractNumbers(double a, double b) {
    try {
      double result = model.subtract(a, b);
      view.showResult(result);
    } catch (e) {
      view.showError(e.toString());
    }
  }

  void divideNumbers(double a, double b) {
    try {
      double result = model.divide(a, b);
      view.showResult(result);
    } catch (e) {
      view.showError(e.toString());
    }
  }

  void run() {
    bool exit = false;

    while (!exit) {
      view.showMenu();
      String? input = stdin.readLineSync();

      switch (input) {
        case '1':
          double a = view.getNumber('Ingrese el primer número: ');
          double b = view.getNumber('Ingrese el segundo número: ');
          addNumbers(a, b);
          break;

        case '2':
          double a = view.getNumber('Ingrese el primer número: ');
          double b = view.getNumber('Ingrese el segundo número: ');
          subtractNumbers(a, b);
          break;

        case '3':
          double a = view.getNumber('Ingrese el primer número: ');
          double b = view.getNumber('Ingrese el segundo número: ');
          multiplyNumbers(a, b);
          break;

        case '4':
          double a = view.getNumber('Ingrese el primer número: ');
          double b = view.getNumber('Ingrese el segundo número: ');
          divideNumbers(a, b);
          break;

        case '5':
          view.showMessage('¡Hasta luego!');
          exit = true;
          break;

        default:
          view.showError('Opción no válida');
      }
    }
  }
}
