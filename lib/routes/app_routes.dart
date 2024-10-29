part of 'app_pages.dart';

abstract class Routes {
  static const root = _Paths.root;
  static const login = _Paths.login;
  static const home = _Paths.home;
  static const updatePassword = _Paths.updatePassword;

  static const soothsaying = _Paths.soothsaying;
  static const soothsayingDetail = _Paths.soothsaying + _Paths.detail;
  static const improveLuck = _Paths.improveLuck;
  static const improveLuckDetail = _Paths.improveLuck + _Paths.detail;
  static const houseTypeTest = _Paths.houseTypeTest;
  static const customerSelection =
      _Paths.improveLuck + _Paths.customerSelection;
  static const overallPlanDetail = _Paths.overallPlan + _Paths.detail;
  static const dayOverallPlanDetail =
      _Paths.overallPlan + _Paths.dayOverallPlanDetail;
  static const overallPlanInfoFill =
      _Paths.overallPlan + _Paths.dayOverallPlanDetail;
  static const luckOverallPlan =
      _Paths.overallPlan + _Paths.dayOverallPlanDetail;
  static const overallPlan = _Paths.overallPlan;

  Routes._();
}

abstract class _Paths {
  static const root = '/';
  static const login = '/login';
  static const home = '/home';
  static const fiveElements = AppConst.fiveElements;
  static const ninePalaces = AppConst.ninePalaces;
  static const overallPlan = AppConst.overallPlan;
  static const dayOverallPlanDetail = AppConst.dayOverallPlanDetail;
  static const luckOverallPlan = AppConst.luckOverallPlan;
  static const overallPlanInfoFill = AppConst.overallPlanInfoFill;
  static const mine = AppConst.mine;
  static const soothsaying = '/soothsaying';
  static const improveLuck = '/improveLuck';
  static const houseTypeTest = '/houseTypeTest';
  static const customerSelection = '/customerSelection';
  static const updatePassword = '/updatePassword';
  static const detail = '/:id';
}
