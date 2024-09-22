// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'soothsaying.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SoothsayingImpl _$$SoothsayingImplFromJson(Map<String, dynamic> json) =>
    _$SoothsayingImpl(
      birthday: json['birthday'] as String?,
      createTime: json['createTime'] as String?,
      createUserId: json['createUserId'] as String?,
      customerId: json['customerId'] as String?,
      deleted: (json['deleted'] as num?)?.toInt(),
      gender: json['gender'] as String?,
      id: json['id'] as String?,
      name: json['name'] as String?,
      updateTime: json['updateTime'] as String?,
      updateUserId: json['updateUserId'] as String?,
    );

Map<String, dynamic> _$$SoothsayingImplToJson(_$SoothsayingImpl instance) =>
    <String, dynamic>{
      'birthday': instance.birthday,
      'createTime': instance.createTime,
      'createUserId': instance.createUserId,
      'customerId': instance.customerId,
      'deleted': instance.deleted,
      'gender': instance.gender,
      'id': instance.id,
      'name': instance.name,
      'updateTime': instance.updateTime,
      'updateUserId': instance.updateUserId,
    };
