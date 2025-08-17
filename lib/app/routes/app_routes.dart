part of 'app_pages.dart';

abstract class Routes {
  Routes._();
  static const home = _Paths.home;
  static const basicCalculator = _Paths.basicCalculator;
  static const advancedEmi = _Paths.advancedEmi;
}

abstract class _Paths {
  _Paths._();
  static const home = '/home';
  static const basicCalculator = '/basic-calculator';
  static const advancedEmi = '/advanced-emi';
}
