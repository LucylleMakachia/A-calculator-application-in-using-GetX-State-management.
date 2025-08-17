import 'package:get/get.dart';
import '../../routes/app_pages.dart';

class HomeController extends GetxController {
  void navigateToAdvancedEMI() {
    Get.toNamed(Routes.advancedEmi);
  }

  void navigateToBasicCalculator() {
    Get.toNamed(Routes.basicCalculator);
  }

  void navigateToCompareLoans() {
    Get.snackbar(
      'Coming Soon',
      'Compare Loans feature will be available soon!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void navigateToLoanTenure() {
    Get.snackbar(
      'Coming Soon',
      'Loan Tenure Calculator feature will be available soon!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void navigateToInterestLoan() {
    Get.snackbar(
      'Coming Soon',
      'Interest Loan feature will be available soon!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void navigateToLoanAmount() {
    Get.snackbar(
      'Coming Soon',
      'Loan Amount feature will be available soon!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}