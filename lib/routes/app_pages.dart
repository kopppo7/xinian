import 'package:designer/common/app_const.dart';
import 'package:designer/components/img_bg.dart';
import 'package:designer/middleware/auth_middleware.dart';
import 'package:designer/modules/dashboard/index.dart';
import 'package:designer/modules/home/index.dart';
import 'package:designer/modules/improveLuck/index.dart';
import 'package:designer/modules/login/index.dart';
import 'package:designer/modules/mine/bindings/update_password_binding.dart';
import 'package:designer/modules/mine/index.dart';
import 'package:designer/modules/mine/views/update_password_view.dart';
import 'package:designer/modules/root/index.dart';
import 'package:designer/modules/soothsaying/index.dart';
import 'package:get/get.dart';

part 'app_routes.dart';

class AppPages {
  static const initial = '';

  static final routes = [
    GetPage(
      name: '/',
      page: () => const RootView(),
      binding: RootBinding(),
      participatesInRootNavigator: true,
      preventDuplicates: true,
      middlewares: [AuthMiddleware()],
      children: [
        GetPage(
          name: _Paths.login,
          page: () => const ImgBg(child: LoginView()),
          bindings: [LoginBinding()],
        ),
        GetPage(
          name: _Paths.home,
          page: () => const ImgBg(child: HomeView()),
          bindings: [HomeBinding()],
          children: [
            GetPage(
              name: _Paths.dashboard,
              page: () => const DashboardView(),
              bindings: [DashboardBinding()],
            ),
            GetPage(
              name: _Paths.mine,
              page: () => const MineView(),
              bindings: [MineBinding()],
            ),
          ],
        ),
        GetPage(
          name: _Paths.updatePassword,
          page: () => const ImgBg(child: UpdatePasswordView()),
          bindings: [UpdatePasswordBinding()],
        ),
        GetPage(
          name: _Paths.soothsaying,
          page: () => const ImgBg(child: SoothsayingView()),
          bindings: [SoothsayingBinding()],
          children: [
            GetPage(
              name: _Paths.detail,
              page: () => const ImgBg(child: SoothsayingDetailView()),
              bindings: [SoothsayingDetailBinding()],
            ),
          ],
        ),
        GetPage(
          name: _Paths.improveLuck,
          page: () => const ImgBg(child: ImproveLuckView()),
          bindings: [ImproveLuckBinding()],
          children: [
            GetPage(
              name: _Paths.customerSelection,
              page: () => const ImgBg(child: CustomerSelectionView()),
              bindings: [CustomerSelectionBinding()],
            ),
            GetPage(
              name: _Paths.detail,
              page: () => const ImgBg(child: ImproveLuckDetailView()),
              bindings: [ImproveLuckDetailBinding()],
            ),
          ],
        ),
      ],
    ),
  ];
}
