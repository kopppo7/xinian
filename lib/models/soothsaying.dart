// To parse this JSON data, do
//
//     final soothsaying = soothsayingFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'soothsaying.freezed.dart';
part 'soothsaying.g.dart';

Soothsaying soothsayingFromJson(String str) => Soothsaying.fromJson(json.decode(str));

String soothsayingToJson(Soothsaying data) => json.encode(data.toJson());

///预测记录
@freezed
class Soothsaying with _$Soothsaying {
  const factory Soothsaying({
    @JsonKey(name: "birthday") String? birthday,
    @JsonKey(name: "create_time") String? createTime,
    @JsonKey(name: "create_user_id") String? createUserId,
    @JsonKey(name: "create_user_name") String? createUserName,
    @JsonKey(name: "gender") String? gender,
    @JsonKey(name: "id") String? id,
    @JsonKey(name: "name") String? name,
    @JsonKey(name: "update_time") String? updateTime,
    @JsonKey(name: "update_user_id") String? updateUserId,
    @JsonKey(name: "update_user_name") String? updateUserName,
  }) = _Soothsaying;

  factory Soothsaying.fromJson(Map<String, dynamic> json) => _$SoothsayingFromJson(json);
}
