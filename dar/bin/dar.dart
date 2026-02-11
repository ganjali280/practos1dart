import 'dart:io';
import 'dart:math';

void main() {
  print('Введите первый аргумент:');
  var input1 = stdin.readLineSync();

  print('Введите оператор:');
  print('+, -, *, /, ~/, %, pow');
  print('==, !=, >, <, >=, <=');
  print('&&, ||, !');
  var operator = stdin.readLineSync();

  print('Введите второй аргумент (если нужен):');
  var input2 = stdin.readLineSync();

  dynamic a;
  dynamic b;

  // Определяем тип данных (число или bool)
  if (input1 == 'true' || input1 == 'false') {
    a = input1 == 'true';
  } else {
    a = double.tryParse(input1 ?? '');
  }

  if (input2 == 'true' || input2 == 'false') {
    b = input2 == 'true';
  } else {
    b = double.tryParse(input2 ?? '');
  }

  switch (operator) {
    // Арифметические операции (оценка 3)
    case '+':
      print('Результат: ${a + b}');
      break;
    case '-':
      print('Результат: ${a - b}');
      break;
    case '*':
      print('Результат: ${a * b}');
      break;
    case '/':
      if (b != 0) {
        print('Результат: ${a / b}');
      } else {
        print('Ошибка: деление на ноль');
      }
      break;
    case '~/':
      if (b != 0) {
        print('Результат: ${a ~/ b}');
      } else {
        print('Ошибка: деление на ноль');
      }
      break;
    case '%':
      if (b != 0) {
        print('Результат: ${a % b}');
      } else {
        print('Ошибка: деление на ноль');
      }
      break;
    case 'pow':
      print('Результат: ${pow(a, b)}');
      break;

    // Операции сравнения (оценка 4)
    case '==':
      print('Результат: ${a == b}');
      break;
    case '!=':
      print('Результат: ${a != b}');
      break;
    case '>':
      print('Результат: ${a > b}');
      break;
    case '<':
      print('Результат: ${a < b}');
      break;
    case '>=':
      print('Результат: ${a >= b}');
      break;
    case '<=':
      print('Результат: ${a <= b}');
      break;

    // Логические операции (оценка 5)
    case '&&':
      if (a is bool && b is bool) {
        print('Результат: ${a && b}');
      } else {
        print('Ошибка: нужны логические значения (true/false)');
      }
      break;
    case '||':
      if (a is bool && b is bool) {
        print('Результат: ${a || b}');
      } else {
        print('Ошибка: нужны логические значения (true/false)');
      }
      break;
    case '!':
      if (a is bool) {
        print('Результат: ${!a}');
      } else {
        print('Ошибка: нужен один логический аргумент (true/false)');
      }
      break;

    default:
      print('Ошибка: неизвестный оператор');
  }
}
