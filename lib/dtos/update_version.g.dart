// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_version.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UpdateVersionImpl _$$UpdateVersionImplFromJson(Map<String, dynamic> json) =>
    _$UpdateVersionImpl(
      apkMd5: json['apkMd5'] as String,
      apkSize: (json['apkSize'] as num?)?.toInt(),
      downloadUrl: json['downloadUrl'] as String,
      instruction: json['instruction'] as String?,
      isForce: json['isForce'] as bool,
      versionCode: (json['versionCode'] as num).toInt(),
      versionName: json['versionName'] as String,
    );

Map<String, dynamic> _$$UpdateVersionImplToJson(_$UpdateVersionImpl instance) =>
    <String, dynamic>{
      'apkMd5': instance.apkMd5,
      'apkSize': instance.apkSize,
      'downloadUrl': instance.downloadUrl,
      'instruction': instance.instruction,
      'isForce': instance.isForce,
      'versionCode': instance.versionCode,
      'versionName': instance.versionName,
    };
