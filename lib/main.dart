import 'controllers/calculator_controller.dart';

void main() {
  var controller = CalculatorController();

  // Ejecutar la operación específica que mencionaste
  print('Multiplicación específica:');
  controller.multiplyNumbers(8, 8);

  // Ejecutar el menú interactivo
  print('\nIniciando calculadora interactiva...');
  controller.run();
}
