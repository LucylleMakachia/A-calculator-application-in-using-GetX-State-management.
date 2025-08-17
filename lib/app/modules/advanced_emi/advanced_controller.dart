import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:math';

class AdvancedController extends GetxController {
  final loanAmountController = TextEditingController(text: '10000');
  final interestRateController = TextEditingController(text: '6.2');
  final timeDurationController = TextEditingController(text: '4');
  final feesChargesController = TextEditingController(text: '1');
  
  final isYears = true.obs;
  
  void toggleTimeUnit(bool years) {
    isYears.value = years;
  }
  
  void calculateEMI() {
    try {
      double loanAmount = double.parse(loanAmountController.text);
      double interestRate = double.parse(interestRateController.text);
      double timeDuration = double.parse(timeDurationController.text);
      double feesCharges = double.parse(feesChargesController.text);
      
      // Convert time to months if in years
      double timeInMonths = isYears.value ? timeDuration * 12 : timeDuration;
      
      // Monthly interest rate
      double monthlyRate = interestRate / (12 * 100);
      
      // EMI calculation using formula: P * r * (1+r)^n / ((1+r)^n - 1)
      double emi;
      if (monthlyRate == 0) {
        emi = loanAmount / timeInMonths;
      } else {
        double factor = pow(1 + monthlyRate, timeInMonths).toDouble();
        emi = loanAmount * monthlyRate * factor / (factor - 1);
      }
      
      // Add fees and charges
      double totalFees = loanAmount * (feesCharges / 100);
      double totalAmount = (emi * timeInMonths) + totalFees;
      double totalInterest = totalAmount - loanAmount;
      
      // Show result in snackbar
      Get.snackbar(
        'EMI Calculation Result',
        '',
        messageText: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Monthly EMI: ₹${emi.toStringAsFixed(2)}',
                 style: const TextStyle(color: Colors.white)),
            Text('Total Amount: ₹${totalAmount.toStringAsFixed(2)}',
                 style: const TextStyle(color: Colors.white)),
            Text('Total Interest: ₹${totalInterest.toStringAsFixed(2)}',
                 style: const TextStyle(color: Colors.white)),
          ],
        ),
        duration: const Duration(seconds: 8),
        backgroundColor: Colors.green,
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Please enter valid numbers',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }
  
  @override
  void onClose() {
    loanAmountController.dispose();
    interestRateController.dispose();
    timeDurationController.dispose();
    feesChargesController.dispose();
    super.onClose();
  }
}