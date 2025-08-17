import 'package:get/get.dart';
import '../modules/home/home_binding.dart';
import '../modules/home/home_view.dart';
import '../modules/basic_calculator/basic_binding.dart';
import '../modules/basic_calculator/basic_view.dart';
import '../modules/advanced_emi/advanced_binding.dart';
import '../modules/advanced_emi/advanced_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const initial = Routes.home;

  static final routes = [
    GetPage(
      name: _Paths.home,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.basicCalculator,
      page: () => const BasicView(),
      binding: BasicBinding(),
    ),
    GetPage(
      name: _Paths.advancedEmi,
      page: () => const AdvancedView(),
      binding: AdvancedBinding(),
    ),
  ];
}