// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'soothsaying_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SoothsayingDetailImpl _$$SoothsayingDetailImplFromJson(
        Map<String, dynamic> json) =>
    _$SoothsayingDetailImpl(
      birthday: json['birthday'] as String,
      createTime: json['create_time'] as String?,
      createUserId: (json['create_user_id'] as num?)?.toInt(),
      createUserName: json['create_user_name'] as String?,
      gender: json['gender'] as String,
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      updateTime: json['update_time'] as String?,
      updateUserId: (json['update_user_id'] as num?)?.toInt(),
      updateUserName: json['update_user_name'] as String?,
    );

Map<String, dynamic> _$$SoothsayingDetailImplToJson(
        _$SoothsayingDetailImpl instance) =>
    <String, dynamic>{
      'birthday': instance.birthday,
      'create_time': instance.createTime,
      'create_user_id': instance.createUserId,
      'create_user_name': instance.createUserName,
      'gender': instance.gender,
      'id': instance.id,
      'name': instance.name,
      'update_time': instance.updateTime,
      'update_user_id': instance.updateUserId,
      'update_user_name': instance.updateUserName,
    };
