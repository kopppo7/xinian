// To parse this JSON data, do
//
//     final soothsayingDetail = soothsayingDetailFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'soothsaying_detail.freezed.dart';
part 'soothsaying_detail.g.dart';

SoothsayingDetail soothsayingDetailFromJson(String str) => SoothsayingDetail.fromJson(json.decode(str));

String soothsayingDetailToJson(SoothsayingDetail data) => json.encode(data.toJson());

///预测记录
@freezed
class SoothsayingDetail with _$SoothsayingDetail {
  const factory SoothsayingDetail({
    @JsonKey(name: "birthday") required String birthday,
    @JsonKey(name: "create_time") String? createTime,
    @JsonKey(name: "create_user_id") int? createUserId,
    @JsonKey(name: "create_user_name") String? createUserName,
    @JsonKey(name: "gender") required String gender,
    @JsonKey(name: "id") required int id,
    @JsonKey(name: "name") required String name,
    @JsonKey(name: "update_time") String? updateTime,
    @JsonKey(name: "update_user_id") int? updateUserId,
    @JsonKey(name: "update_user_name") String? updateUserName,
  }) = _SoothsayingDetail;

  factory SoothsayingDetail.fromJson(Map<String, dynamic> json) => _$SoothsayingDetailFromJson(json);
}
