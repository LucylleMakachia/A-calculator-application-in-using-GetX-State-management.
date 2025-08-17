import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../basic_calculator/basic_controller.dart';

class BasicView extends GetView<BasicController> {
  const BasicView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF9800),
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: Container(
            margin: const EdgeInsets.all(8),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFFFF9800),
            ),
            child: const Icon(
              Icons.arrow_back,
              color: Colors.white,
            ),
          ),
        ),
        title: const Text(
          'Basic calculator',
          style: TextStyle(color: Colors.white),
        ),
      ),
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Display Area
          Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Obx(() => controller.expression.value.isNotEmpty
                    ? Text(
                        controller.expression.value,
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey[600],
                        ),
                      )
                    : const SizedBox.shrink()),
                const SizedBox(height: 10),
                Obx(() => Text(
                      controller.display.value,
                      style: const TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.w300,
                        color: Colors.black,
                      ),
                    )),
              ],
            ),
          ),

          Expanded(
            child: Container(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // First Row
                  Expanded(
                    child: Row(
                      children: [
                        _buildButton('C', const Color(0xFFE0E0E0), Colors.black),
                        _buildButton('1', const Color(0xFFE0E0E0), Colors.black),
                        _buildButton('2', const Color(0xFFE0E0E0), Colors.black),
                        _buildButton('3', const Color(0xFFE0E0E0), Colors.black),
                        _buildButton('+', const Color(0xFFE0E0E0), const Color(0xFFFF9800)),
                      ],
                    ),
                  ),
                  // Second Row
                  Expanded(
                    child: Row(
                      children: [
                        _buildButton('4', const Color(0xFFE0E0E0), Colors.black),
                        _buildButton('5', const Color(0xFFE0E0E0), Colors.black),
                        _buildButton('6', const Color(0xFFE0E0E0), Colors.black),
                        _buildButton('-', const Color(0xFFE0E0E0), const Color(0xFFFF9800)),
                      ],
                    ),
                  ),
                  // Third Row
                  Expanded(
                    child: Row(
                      children: [
                        _buildButton('7', const Color(0xFFE0E0E0), Colors.black),
                        _buildButton('8', const Color(0xFFE0E0E0), Colors.black),
                        _buildButton('9', const Color(0xFFE0E0E0), Colors.black),
                        _buildButton('×', const Color(0xFFE0E0E0), const Color(0xFFFF9800)),
                      ],
                    ),
                  ),
                  // Fourth Row
                  Expanded(
                    child: Row(
                      children: [
                        _buildButton('.', const Color(0xFFE0E0E0), Colors.black),
                        _buildButton('0', const Color(0xFFE0E0E0), Colors.black),
                        _buildButton('⌫', const Color(0xFFFF9800), Colors.white),
                        _buildButton('÷', const Color(0xFFE0E0E0), const Color(0xFFFF9800)),
                      ],
                    ),
                  ),
                  // Fifth Row - Equals Button
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(flex: 3, child: Container()),
                        Expanded(
                          flex: 2,
                          child: Container(
                            margin: const EdgeInsets.all(4),
                            child: ElevatedButton(
                              onPressed: () => controller.onButtonPressed('='),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFFF9800),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                padding: const EdgeInsets.all(20),
                              ),
                              child: const Text(
                                '=',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildButton(String text, Color backgroundColor, Color textColor) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(4),
        child: ElevatedButton(
          onPressed: () => controller.onButtonPressed(text),
          style: ElevatedButton.styleFrom(
            backgroundColor: backgroundColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.all(20),
          ),
          child: Text(
            text,
            style: TextStyle(
              color: textColor,
              fontSize: 20,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
