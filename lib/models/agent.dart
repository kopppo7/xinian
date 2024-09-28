// To parse this JSON data, do
//
//     final agent = agentFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'agent.freezed.dart';
part 'agent.g.dart';

Agent agentFromJson(String str) => Agent.fromJson(json.decode(str));

String agentToJson(Agent data) => json.encode(data.toJson());


///代理商信息
@freezed
class Agent with _$Agent {
    const factory Agent({
        @JsonKey(name: "account")
        required String account,
        @JsonKey(name: "agentNumber")
        required String agentNumber,
        @JsonKey(name: "code")
        required String code,
        @JsonKey(name: "id")
        required int id,
        @JsonKey(name: "mallId")
        required int mallId,
        @JsonKey(name: "name")
        required String name,
    }) = _Agent;

    factory Agent.fromJson(Map<String, dynamic> json) => _$AgentFromJson(json);
}