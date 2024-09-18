import 'package:get/get.dart';

class AuthMiddleware extends GetMiddleware {
  @override
  Future<GetNavConfig?> redirectDelegate(GetNavConfig route) {
    // TODO: 权限验证中间件
    return super.redirectDelegate(route);
  }
}
