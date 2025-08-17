import 'package:get/get.dart';
import '../advanced_emi/advanced_controller.dart';

class AdvancedBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AdvancedController>(() => AdvancedController());
  }
}