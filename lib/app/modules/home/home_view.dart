import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../home/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({Key? key}) : super(key: key);

  static const double cardHeight = 160.0; 
  static const double rightCardHeight = (2 * cardHeight) / 3;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'EMI CALCULATOR',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        leading: Container(
          padding: const EdgeInsets.all(8.0),
          child: const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 2, width: 14, child: DecoratedBox(decoration: BoxDecoration(color: Colors.black))),
              SizedBox(height: 3),
              SizedBox(height: 2, width: 18, child: DecoratedBox(decoration: BoxDecoration(color: Colors.black))),
              SizedBox(height: 3),
              SizedBox(height: 2, width: 12, child: DecoratedBox(decoration: BoxDecoration(color: Colors.black))),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF4F46E5), Color(0xFF7C3AED)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'EMI Loan Calculator',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12.0),
                        ElevatedButton(
                          onPressed: controller.navigateToAdvancedEMI,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: const Color(0xFF4F46E5),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                          ),
                          child: const Text('Start Now'),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 80.0,
                    height: 60.0,
                    child: Image.asset(
                      'assets/images/calculator_coins.png',
                      width: 50.0,
                      height: 50.0,
                      errorBuilder: (context, error, stackTrace) =>
                          const Icon(Icons.calculate, color: Colors.white, size: 30),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24.0),
            const Text(
              'Loan calculator',
              style: TextStyle(
                color: Colors.black87,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16.0),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    children: [
                      SizedBox(
                        height: cardHeight,
                        child: _buildLoanCalculatorCard(
                          'Advance\nEMI\nCalculator',
                          const Color(0xFFFFE4CC),
                          Colors.orange,
                          'assets/images/calculator.png',
                          'Check Now',
                          controller.navigateToAdvancedEMI,
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        height: cardHeight,
                        child: _buildLoanCalculatorCard(
                          'Loan\nTenure\nCalculator',
                          const Color(0xFFE0F2F1),
                          Colors.teal,
                          'assets/images/calculator1.png',
                          '',
                          controller.navigateToLoanTenure,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    children: [
                      SizedBox(
                        height: rightCardHeight,
                        child: _buildLoanCalculatorCard(
                          'Compare\nLoan',
                          const Color(0xFFE3F2FD),
                          Colors.blue,
                          'assets/images/scales.png',
                          '',
                          controller.navigateToCompareLoans,
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        height: rightCardHeight,
                        child: _buildLoanCalculatorCard(
                          'Interest\nLoan',
                          const Color(0xFFF3E5F5),
                          Colors.purple,
                          'assets/images/interest.png',
                          '',
                          controller.navigateToInterestLoan,
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        height: rightCardHeight,
                        child: _buildLoanCalculatorCard(
                          'Loan\nAmount',
                          const Color(0xFFE8F5E8),
                          Colors.green,
                          'assets/images/loan_amount.png',
                          '',
                          controller.navigateToLoanAmount,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24.0),
            const Text(
              'Loan Profile Calculator',
              style: TextStyle(
                color: Colors.black87,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16.0),
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 80.0,
                    padding: const EdgeInsets.all(8.0),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE3F2FD),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/images/loan_profile.png',
                          width: 30.0,
                          height: 30.0,
                          errorBuilder: (context, error, stackTrace) =>
                              const Icon(Icons.description, color: Colors.blue, size: 30),
                        ),
                        const SizedBox(height: 4.0),
                        const Text(
                          'Create Loan\nProfile',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.w600,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8.0),
                Expanded(
                  child: Container(
                    height: 80.0,
                    padding: const EdgeInsets.all(8.0),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF8E1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/images/profile.png',
                          width: 30.0,
                          height: 30.0,
                          errorBuilder: (context, error, stackTrace) =>
                              const Icon(Icons.person, color: Colors.amber, size: 30),
                        ),
                        const SizedBox(height: 4.0),
                        const Text(
                          'View Loan\nProfile',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.amber,
                            fontWeight: FontWeight.w600,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8.0),
                Expanded(
                  child: Container(
                    height: 80.0,
                    padding: const EdgeInsets.all(8.0),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF3E5F5),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/images/loan_eligibility.png',
                          width: 30.0,
                          height: 30.0,
                          errorBuilder: (context, error, stackTrace) =>
                              const Icon(Icons.fact_check, color: Colors.purple, size: 30),
                        ),
                        const SizedBox(height: 4.0),
                        const Text(
                          'Loan\nEligibility',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.purple,
                            fontWeight: FontWeight.w600,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24.0),
            const Text(
              'Banking Calculator',
              style: TextStyle(
                color: Colors.black87,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16.0),
            _buildCalculatorCard(
              'Basic Calculator',
              const Color(0xFFFFE4CC),
              Colors.orange,
              'assets/images/calculator.png',
              'Calculate',
              controller.navigateToBasicCalculator,
              isWide: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoanCalculatorCard(
    String title,
    Color backgroundColor,
    Color iconColor,
    String imagePath,
    String buttonText,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Stack(
          children: [
            Positioned(
              left: 8.0,
              bottom: 8.0,
              child: Image.asset(
                imagePath,
                width: 58.0,
                height: 58.0,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) =>
                    Icon(Icons.calculate, color: iconColor, size: 48),
              ),
            ),
            Positioned(
              right: 12.0,
              top: 16.0,
              left: 80.0,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    title,
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      color: iconColor,
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                    ),
                  ),
                  if (buttonText.isNotEmpty) ...[
                    const SizedBox(height: 12.0),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: iconColor,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        buttonText,
                        style: const TextStyle(color: Colors.white, fontSize: 10),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCalculatorCard(
    String title,
    Color backgroundColor,
    Color iconColor,
    String imagePath,
    String buttonText,
    VoidCallback onTap, {
    bool isWide = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: isWide ? double.infinity : null,
        height: isWide ? 80.0 : null,
        padding: const EdgeInsets.all(12.0),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: isWide
            ? Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          title,
                          style: TextStyle(
                            color: iconColor,
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
                        if (buttonText.isNotEmpty) ...[
                          const SizedBox(height: 6.0),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                            decoration: BoxDecoration(
                              color: iconColor,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              buttonText,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  Container(
                    width: 40.0,
                    height: 40.0,
                    decoration: BoxDecoration(
                      color: iconColor.withValues(alpha: 51),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      Icons.calculate,
                      color: iconColor,
                      size: 24,
                    ),
                  ),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: iconColor,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                  if (buttonText.isNotEmpty) ...[
                    const SizedBox(height: 6.0),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: iconColor,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        buttonText,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                        ),
                      ),
                    ),
                  ],
                  const Spacer(),
                  Align(
                    alignment: Alignment.bottomRight,
                    child: Container(
                      width: 35.0,
                      height: 35.0,
                      decoration: BoxDecoration(
                        color: iconColor.withValues(alpha: 51),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        Icons.calculate,
                        color: iconColor,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
