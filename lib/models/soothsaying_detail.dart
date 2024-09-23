// To parse this JSON data, do
//
//     final soothsayingDetail = soothsayingDetailFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'soothsaying_detail.freezed.dart';
part 'soothsaying_detail.g.dart';

SoothsayingDetail soothsayingDetailFromJson(String str) => SoothsayingDetail.fromJson(json.decode(str));

String soothsayingDetailToJson(SoothsayingDetail data) => json.encode(data.toJson());

///预测结果
@freezed
class SoothsayingDetail with _$SoothsayingDetail {
  const factory SoothsayingDetail({
    @JsonKey(name: "birthday") String? birthday,
    @JsonKey(name: "eight_characters") String? eightCharacters,
    @JsonKey(name: "five_elements") String? fiveElements,
    @JsonKey(name: "gender") String? gender,
    @JsonKey(name: "goli") String? goli,
    @JsonKey(name: "lunar_calendar") String? lunarCalendar,
    @JsonKey(name: "name") String? name,
    @JsonKey(name: "riganlunming") Riganlunming? riganlunming,
    @JsonKey(name: "riganrenge") Riganrenge? riganrenge,
    @JsonKey(name: "wuxingliliang") Wuxingliliang? wuxingliliang,
    @JsonKey(name: "zonghemingpan") Zonghemingpan? zonghemingpan,
  }) = _SoothsayingDetail;

  factory SoothsayingDetail.fromJson(Map<String, dynamic> json) => _$SoothsayingDetailFromJson(json);
}

///日干论命
@freezed
class Riganlunming with _$Riganlunming {
  const factory Riganlunming({
    @JsonKey(name: "aiqingjiexi") required String aiqingjiexi,
    @JsonKey(name: "caiyunjiexi") required String caiyunjiexi,
    @JsonKey(name: "jiankangjiexi") required String jiankangjiexi,
    @JsonKey(name: "shiyejiexi") required String shiyejiexi,
    @JsonKey(name: "xinggejiexi") required String xinggejiexi,
  }) = _Riganlunming;

  factory Riganlunming.fromJson(Map<String, dynamic> json) => _$RiganlunmingFromJson(json);
}

///日干人格
@freezed
class Riganrenge with _$Riganrenge {
  const factory Riganrenge({
    @JsonKey(name: "ming") required String ming,
    @JsonKey(name: "mingjieguo") required String mingjieguo,
    @JsonKey(name: "riganfenxi") required String riganfenxi,
    @JsonKey(name: "riganrenge") required String riganrenge,
  }) = _Riganrenge;

  factory Riganrenge.fromJson(Map<String, dynamic> json) => _$RiganrengeFromJson(json);
}

///五行力量
@freezed
class Wuxingliliang with _$Wuxingliliang {
  const factory Wuxingliliang({
    @JsonKey(name: "jielun") required String jielun,
    @JsonKey(name: "rizhuwuxing") required String rizhuwuxing,
    @JsonKey(name: "shanyongshencankao") required String shanyongshencankao,
  }) = _Wuxingliliang;

  factory Wuxingliliang.fromJson(Map<String, dynamic> json) => _$WuxingliliangFromJson(json);
}

///综合命盘
@freezed
class Zonghemingpan with _$Zonghemingpan {
  const factory Zonghemingpan({
    @JsonKey(name: "shengxiaogexing") required String shengxiaogexing,
    @JsonKey(name: "wuxingzhixing") required String wuxingzhixing,
    @JsonKey(name: "yicongshihangye") required String yicongshihangye,
    @JsonKey(name: "yuerishimingli") required Yuerishimingli yuerishimingli,
    @JsonKey(name: "yunshi") required String yunshi,
  }) = _Zonghemingpan;

  factory Zonghemingpan.fromJson(Map<String, dynamic> json) => _$ZonghemingpanFromJson(json);
}

///月日时命理
@freezed
class Yuerishimingli with _$Yuerishimingli {
  const factory Yuerishimingli({
    @JsonKey(name: "ri") required String ri,
    @JsonKey(name: "shi") required String shi,
    @JsonKey(name: "yue") required String yue,
  }) = _Yuerishimingli;

  factory Yuerishimingli.fromJson(Map<String, dynamic> json) => _$YuerishimingliFromJson(json);
}
