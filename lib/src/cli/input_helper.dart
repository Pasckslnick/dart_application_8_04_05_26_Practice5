import 'dart:io';

class InputHelper {
  static String askString(String prompt, bool Function(String value) validator,
      {String errorMessage = 'Некорректное значение'}) {
    while (true) {
      stdout.write('$prompt: ');
      final value = stdin.readLineSync();
      if (value != null && validator(value)) {
        return value;
      }
      print(errorMessage);
    }
  }

  static int askInt(String prompt, bool Function(int value) validator,
      {String errorMessage = 'Некорректное число'}) {
    while (true) {
      stdout.write('$prompt: ');
      final value = stdin.readLineSync();
      final parsed = int.tryParse(value ?? '');
      if (parsed != null && validator(parsed)) {
        return parsed;
      }
      print(errorMessage);
    }
  }

  static double askDouble(String prompt, bool Function(double value) validator,
      {String errorMessage = 'Некорректное число'}) {
    while (true) {
      stdout.write('$prompt: ');
      final value = stdin.readLineSync();
      final parsed = double.tryParse((value ?? '').replaceAll(',', '.'));
      if (parsed != null && validator(parsed)) {
        return parsed;
      }
      print(errorMessage);
    }
  }
}
