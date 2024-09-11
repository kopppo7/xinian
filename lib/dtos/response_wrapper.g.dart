// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_wrapper.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ResponseWrapperImpl _$$ResponseWrapperImplFromJson(
        Map<String, dynamic> json) =>
    _$ResponseWrapperImpl(
      code: (json['code'] as num?)?.toInt(),
      data: json['data'] as Map<String, dynamic>?,
      flag: json['flag'] as bool,
      message: json['message'] as String?,
      title: json['title'] as String?,
    );

Map<String, dynamic> _$$ResponseWrapperImplToJson(
        _$ResponseWrapperImpl instance) =>
    <String, dynamic>{
      'code': instance.code,
      'data': instance.data,
      'flag': instance.flag,
      'message': instance.message,
      'title': instance.title,
    };
