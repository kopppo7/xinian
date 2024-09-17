part of 'app_pages.dart';

abstract class Routes {
  static const login = _Paths.login;

  static const home = _Paths.home;
  static const dashboard = _Paths.home + _Paths.dashboard;
  static const mine = _Paths.home + _Paths.mine;

  static const soothsaying = _Paths.soothsaying;
  static const soothsayingDetail = _Paths.soothsaying + _Paths.detail;
  static const improveLuck = _Paths.improveLuck;
  static const improveLuckDetail = _Paths.improveLuck + _Paths.detail;
  static const customerSelection = _Paths.improveLuck + _Paths.customerSelection;

  Routes._();
}

abstract class _Paths {
  static const login = '/login';
  static const home = '/home';
  static const dashboard = '/dashboard';
  static const mine = '/mine';
  static const soothsaying = '/soothsaying';
  static const improveLuck = '/improveLuck';
  static const customerSelection = '/customerSelection';
  static const detail = '/:id';
}
