import 'package:designer/common/app_const.dart';
import 'package:designer/common/exception/no_auth_exception.dart';
import 'package:designer/models/agent.dart';
import 'package:get_storage/get_storage.dart';

class StorageUtil {
  static Agent getAgent() {
    final box = GetStorage();
    Agent agent;
    var value = box.read(AppConst.agent);
    if (value != null) {
      if (value is Map<String, dynamic>) {
        agent = Agent.fromJson(value);
      } else {
        agent = value;
      }
    } else {
      throw NoAuthException();
    }
    return agent;
  }
}
