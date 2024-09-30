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
        String? account,
        @JsonKey(name: "agentNumber")
        String? agentNumber,
        @JsonKey(name: "code")
        String? code,
        @JsonKey(name: "id")
        String? id,
        @JsonKey(name: "mallId")
        String? mallId,
        @JsonKey(name: "name")
        String? name,
    }) = _Agent;

    factory Agent.fromJson(Map<String, dynamic> json) => _$AgentFromJson(json);
}
