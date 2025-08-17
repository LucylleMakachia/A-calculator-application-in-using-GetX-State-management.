import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../advanced_emi/advanced_controller.dart';

class AdvancedView extends GetView<AdvancedController> {
  const AdvancedView({Key? key}) : super(key: key);

  final LinearGradient _blueGradient = const LinearGradient(
    colors: [Color(0xFF4F46E5), Color(0xFF7C3AED)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              gradient: _blueGradient,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.arrow_back,
              color: Colors.white,
            ),
          ),
        ),
        title: const Text(
          'ADVANCE EMI CALCULATOR',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInputField('Loan Amount', controller.loanAmountController),
            const SizedBox(height: 16),
            _buildInputField('Interest %', controller.interestRateController),
            const SizedBox(height: 16),

            // Row for Time Duration label and radio buttons to the right
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text(
                  'Time Duration',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
                const SizedBox(width: 20),
                Obx(() {
                  return RadioGroup<bool>(
                    groupValue: controller.isYears.value,
                    onChanged: (bool? val) {
                      if (val != null) {
                        controller.toggleTimeUnit(val);
                      }
                    },
                    child: const Row(
                      children: [
                        Radio<bool>(value: true),
                        SizedBox(width: 4),
                        Text('Years'),
                        SizedBox(width: 16),
                        Radio<bool>(value: false),
                        SizedBox(width: 4),
                        Text('Month'),
                      ],
                    ),
                  );
                }),
              ],
            ),

            _buildInputField('', controller.timeDurationController, showLabel: false),
            const SizedBox(height: 16),
            _buildInputField('Fees and Charges %', controller.feesChargesController),
            const Spacer(),
            Container(
              width: double.infinity,
              height: 50,
              decoration: BoxDecoration(
                gradient: _blueGradient,
                borderRadius: BorderRadius.circular(8),
              ),
              child: TextButton(
                onPressed: controller.calculateEMI,
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'Calculate',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputField(String label, TextEditingController textController,
      {bool showLabel = true}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showLabel) ...[
          Text(
            label,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
        ],
        TextField(
          controller: textController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Colors.grey),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Color(0xFF4F46E5)),
            ),
          ),
        ),
      ],
    );
  }
}
