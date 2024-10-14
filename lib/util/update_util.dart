import 'package:designer/common/version.dart';
import 'package:designer/dtos/update_version.dart';
import 'package:designer/util/http_util.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_xupdate/flutter_xupdate.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:universal_platform/universal_platform.dart';

class UpdateUtil {
  UpdateUtil._internal() {
    _init();
  }

  static final UpdateUtil _instance = UpdateUtil._internal();

  static UpdateUtil getInstance() => _instance;

  _init() {
    if (UniversalPlatform.isAndroid) {
      FlutterXUpdate.init();
    }
  }

  UpdateEntity _toEntity(UpdateVersion updateVersion) {
    return UpdateEntity(
      apkMd5: updateVersion.apkMd5,
      apkSize: updateVersion.apkSize,
      downloadUrl: updateVersion.downloadUrl,
      updateContent: updateVersion.instruction,
      hasUpdate: true,
      isForce: updateVersion.isForce,
      versionCode: updateVersion.versionCode,
      versionName: updateVersion.versionName,
    );
  }

  Future checkUpdate() async {
    var response = await HttpUtil.getInstance().post('/app-version/checkUpdate', queryParameters: {'type': 0});
    if (response != null) {
      UpdateVersion updateVersion = UpdateVersion.fromJson(response);
      PackageInfo packageInfo = await PackageInfo.fromPlatform();
      Version currentVersion = Version.parse(packageInfo.version);
      Version newVersion = Version.parse(updateVersion.versionName);
      if (newVersion > currentVersion) {
        if (UniversalPlatform.isAndroid) {
          FlutterXUpdate.updateByInfo(updateEntity: _toEntity(updateVersion));
        } else if (UniversalPlatform.isIOS) {
          // todo 跳转ios升级
        }
      } else {
        EasyLoading.showToast("已经是最新版本");
      }
    }
  }
}
