// To parse this JSON data, do
//
//     final updateVersion = updateVersionFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'update_version.freezed.dart';
part 'update_version.g.dart';

UpdateVersion updateVersionFromJson(String str) => UpdateVersion.fromJson(json.decode(str));

String updateVersionToJson(UpdateVersion data) => json.encode(data.toJson());

///更新明细
@freezed
class UpdateVersion with _$UpdateVersion {
  const factory UpdateVersion({
    @JsonKey(name: "apkMd5") required String apkMd5,
    @JsonKey(name: "apkSize") int? apkSize,
    @JsonKey(name: "downloadUrl") required String downloadUrl,
    @JsonKey(name: "instruction") String? instruction,
    @JsonKey(name: "isForce") required bool isForce,
    @JsonKey(name: "versionCode") required int versionCode,
    @JsonKey(name: "versionName") required String versionName,
  }) = _UpdateVersion;

  factory UpdateVersion.fromJson(Map<String, dynamic> json) => _$UpdateVersionFromJson(json);
}
