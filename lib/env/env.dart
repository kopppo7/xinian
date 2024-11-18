import 'package:designer/env/env_config.dart';
import 'package:designer/env/env_name.dart';

class Env {
  static const _appEnv = String.fromEnvironment(EnvName.envKey);

  static final EnvConfig _localConfig = EnvConfig(
    baseUrl: "http://127.0.0.1:4523/m1/5109482-4772275-default",
  );
  static final EnvConfig _uatConfig = EnvConfig(
    baseUrl: "https://xinian.feitu.biz/api",
  );
  static final EnvConfig _intranetConfig = EnvConfig(
    baseUrl: "http://192.168.3.58:8801/",
    // baseUrl: "http://192.168.3.58/api",
  );

  static EnvConfig get envConfig => _getEnvConfig();

  static EnvConfig _getEnvConfig() {
    switch (_appEnv) {
      case EnvName.local:
        return _localConfig;
      case EnvName.uat:
        return _uatConfig;
      case EnvName.intranet:
        return _intranetConfig;
      default:
        return _uatConfig;
    }
  }
}
