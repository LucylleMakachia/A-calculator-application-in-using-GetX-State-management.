import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BasicController extends GetxController {
  final display = '0'.obs;
  final expression = ''.obs;
  
  String _previousNumber = '';
  String _operation = '';
  bool _shouldResetDisplay = false;
  
  void onButtonPressed(String value) {
    if (value == 'C') {
      display.value = '0';
      expression.value = '';
      _previousNumber = '';
      _operation = '';
    } else if (value == '⌫') {
      if (display.value.length > 1) {
        display.value = display.value.substring(0, display.value.length - 1);
      } else {
        display.value = '0';
      }
    } else if (['+', '-', '×', '÷'].contains(value)) {
      _previousNumber = display.value;
      _operation = value;
      expression.value = '${display.value} $value';
      _shouldResetDisplay = true;
    } else if (value == '=') {
      _calculateResult();
    } else if (value == '.') {
      if (!display.value.contains('.')) {
        display.value += '.';
      }
    } else {
      if (_shouldResetDisplay || display.value == '0') {
        display.value = value;
        _shouldResetDisplay = false;
      } else {
        display.value += value;
      }
      if (_operation.isNotEmpty) {
        expression.value = '$_previousNumber $_operation $value';
      }
    }
  }
  
  void _calculateResult() {
    try {
      double num1 = double.parse(_previousNumber);
      double num2 = double.parse(display.value);
      double result = 0;
      
      switch (_operation) {
        case '+':
          result = num1 + num2;
          break;
        case '-':
          result = num1 - num2;
          break;
        case '×':
          result = num1 * num2;
          break;
        case '÷':
          if (num2 != 0) {
            result = num1 / num2;
          } else {
            display.value = 'Error';
            expression.value = '';
            return;
          }
          break;
      }
      
      // Format result
      if (result == result.roundToDouble()) {
        display.value = result.round().toString();
      } else {
        display.value = result.toStringAsFixed(1);
      }
      
      // Show calculation in snackbar
      Get.snackbar(
        'Calculation Result',
        '${expression.value} = ${display.value}',
        duration: const Duration(seconds: 2),
        backgroundColor: const Color(0xFF4F46E5),
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
      
      expression.value = '';
      _operation = '';
      _previousNumber = '';
      _shouldResetDisplay = true;
    } catch (e) {
      display.value = 'Error';
      expression.value = '';
    }
  }
}