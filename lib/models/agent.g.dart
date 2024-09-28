// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'agent.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AgentImpl _$$AgentImplFromJson(Map<String, dynamic> json) => _$AgentImpl(
      account: json['account'] as String,
      agentNumber: json['agentNumber'] as String,
      code: json['code'] as String,
      id: (json['id'] as num).toInt(),
      mallId: (json['mallId'] as num).toInt(),
      name: json['name'] as String,
    );

Map<String, dynamic> _$$AgentImplToJson(_$AgentImpl instance) =>
    <String, dynamic>{
      'account': instance.account,
      'agentNumber': instance.agentNumber,
      'code': instance.code,
      'id': instance.id,
      'mallId': instance.mallId,
      'name': instance.name,
    };
