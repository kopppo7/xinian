// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LoginResultImpl _$$LoginResultImplFromJson(Map<String, dynamic> json) =>
    _$LoginResultImpl(
      accessToken: json['access_token'] as String,
      active: json['active'] as bool,
      clientId: json['client_id'] as String,
      expiresIn: (json['expires_in'] as num).toInt(),
      license: json['license'] as String,
      refreshToken: json['refresh_token'] as String,
      scope: json['scope'] as String,
      tokenType: json['token_type'] as String,
      userId: json['user_id'] as String,
      username: json['username'] as String,
    );

Map<String, dynamic> _$$LoginResultImplToJson(_$LoginResultImpl instance) =>
    <String, dynamic>{
      'access_token': instance.accessToken,
      'active': instance.active,
      'client_id': instance.clientId,
      'expires_in': instance.expiresIn,
      'license': instance.license,
      'refresh_token': instance.refreshToken,
      'scope': instance.scope,
      'token_type': instance.tokenType,
      'user_id': instance.userId,
      'username': instance.username,
    };
